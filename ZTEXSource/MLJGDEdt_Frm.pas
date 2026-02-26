unit MLJGDEdt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, DB, ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxGraphics, cxDropDownEdit, cxDBEdit, cxCalendar, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxImage, Menus, cxGridCustomPopupMenu, cxGridPopupMenu, TypePublic, Sign_RSFrame;

type
  TFrmMLJGDEdt = class(TFrmBaseEdt)
    AutoPanel3: TAutoPanel;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label7: TLabel;
    JJTKBox: TcxDBComboBox;
    Label8: TLabel;
    YSFSBox: TcxDBComboBox;
    Label9: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label12: TLabel;
    JGDWBox: TcxDBButtonEdit;
    Label13: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label14: TLabel;
    GSTTBox: TcxDBComboBox;
    PnlMx: TAutoPanel;
    AutoPanel4: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    SpeedButton1: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    View1JGDH: TcxGridDBColumn;
    View1JGNY: TcxGridDBColumn;
    View1MLGG: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1HXTP: TcxGridDBColumn;
    View1HXYS: TcxGridDBColumn;
    View1BCPMF: TcxGridDBColumn;
    View1CPMF: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1SLFDFW: TcxGridDBColumn;
    View1MXBZ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    cxDBImage1: TcxDBImage;
    View1HXBH: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure JGDWBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HXBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1HXBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    Procedure UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
  public
    { Public declarations }
  end;

var
  FrmMLJGDEdt: TFrmMLJGDEdt;

procedure OpenMLJGDEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses
  Sv_Data, Values, MyPublic, SelClient, Product_New, DsetOpr;

{$R *.dfm}

procedure OpenMLJGDEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmMLJGDEdt := TFrmMLJGDEdt.Create(Application.MainForm);
  FrmMLJGDEdt.OpenNo := sOpenNO;
  FrmMLJGDEdt.BllState := aBllState;
  FrmMLJGDEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmMLJGDEdt, Application.MainForm);
end;


procedure TFrmMLJGDEdt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmMLJGDEdt.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(True,'客户名称');
  if CID='' then Exit;
  DsetOpr.SampleData(cdsMain,'加工单位',CID);
  UpdateGfInfo(Cid); //根据厂家编号更新资料
end;

procedure TFrmMLJGDEdt.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active and not(cdsDtl.IsEmpty) then  cdsDtl.Delete;
end;

procedure TFrmMLJGDEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='面料加工单';  //主表名
  DtlTbl:='面料加工单明细';  //明细表名
  KeyFld:='加工单号';  //主表主键字段名
end;

procedure TFrmMLJGDEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(GSTTBox.Properties.Items,'公司名称','简称');
  FreshComboBox(JJTKBox.Properties.Items,'F_价格条款表','价格条款');
  FreshComboBox(YSFSBox.Properties.Items,'F_运输方式表','运输方式');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
end;

procedure TFrmMLJGDEdt.JGDWBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss:=VarToStrDef(DisplayValue,'');
  DsetOpr.SampleData(cdsMain,'加工单位',ss);
  UpdateGfInfo(SS); //根据厂家编号更新资料
end;

procedure TFrmMLJGDEdt.SortRecBtnClick(Sender: TObject);
var
  Idx,Cnt:Integer;
begin
  inherited;
  if cdsDtl.Active=False then Exit;
  cdsDtl.CheckBrowseMode;
  View1.ApplyDataSetFilterandOrder;
  cdsDtl.First;
  Cnt := cdsDtl.RecordCount;
  for Idx := 1 to Cnt do begin
    DsetOpr.SampleData(cdsDtl,'序号',LeftWith0(Idx,4));
    cdsDtl.CheckBrowseMode;
    cdsDtl.Next;
  end;
  cdsDtl.First;
end;

procedure TFrmMLJGDEdt.SpeedButton1Click(Sender: TObject);
var
  Qry:TADOQuery;
begin
  inherited;
  if cdsDtl.Active=False then Exit;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  if cdsDtl.RecordCount>0 then begin
    Qry := TADOQuery.Create(nil);
    try
      Qry.Connection := SvData.ADOC;
      Qry.LockType := ltBatchOptimistic;
      Qry.SQL.Text := 'Select * From '+ DtlTbl ;
      Qry.SQL.Add('Where 1=2');
      Qry.Open;
      Qry.Append;
      CopyRecord(cdsDtl,Qry,'ID');
      cdsDtl.Append;
      CopyRecord(Qry,cdsDtl, KeyFld+',序号,ID');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    finally
      Qry.Free;
    end;
  end else begin
    cdsDtl.Append;
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  end;
end;

procedure TFrmMLJGDEdt.UpdateGfInfo(DwBH: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where 客户编号=''' + DWBH + ''' Or 客户简称=''' + DwBH + ''' OR 客户名称='''+DWBH+'''' );
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      DsetOpr.SampleData(cdsMain,'加工单位',Qry,'客户名称');
      DsetOpr.SampleData(cdsMain,'加工单位电话',Qry,'客户电话');
      DsetOpr.SampleData(cdsMain,'加工单位传真',Qry,'客户传真');
      DsetOpr.SampleData(cdsMain,'送货地址联系人',Qry.FieldByName('客户地址').AsString +' '+ Qry.FieldByName('客户联系人').AsString);
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmMLJGDEdt.View1HXBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  CPBH:string;
  Qry:TADOQuery;
begin
  inherited;
  CPBH := SelProduct(cdsDtl);
  if CPBH='' then Exit;
  Qry := TADOQuery.Create(self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 产品编号,产品名称,中文名称,产品规格,数量单位,花型名称 From 产品表 ';
    Qry.SQL.Add('Where 产品编号='+addYH(CPBH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      DsetOpr.SampleData(cdsDtl,'花型编号',Qry,'产品编号');
      DsetOpr.SampleData(cdsDtl,'名称',Qry,'产品名称');
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmMLJGDEdt.View1HXBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  HXBH:string;
  Qry:TADOQuery;
begin
  inherited;
  HXBH := VarToStr(DisplayValue);
  if HXBH='' then Exit;
  if FldValueExist('产品表','产品编号',HXBH)=False then begin
    ErrorText := '花型编号不存在!,请重新输入.';
    Error := True;
    Exit;
  end;
  Qry := TADOQuery.Create(self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 产品编号,产品名称,中文名称,产品规格,数量单位,花型名称 From 产品表 ';
    Qry.SQL.Add('Where 产品编号='+addYH(HXBH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      DsetOpr.SampleData(cdsDtl,'花型编号',Qry,'产品编号');
      DsetOpr.SampleData(cdsDtl,'名称',Qry,'产品名称');
    end;
  finally
    Qry.Free;
  end;
end;

end.
