unit MLDGHTEdt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, DB, ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxGraphics, cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxImage, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, TypePublic, Sign_RSFrame;

type
  TFrmMLDGHTEdt = class(TFrmBaseEdt)
    PnlTop: TAutoPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    GFJCBox: TcxDBButtonEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    XFJCBox: TcxDBComboBox;
    XFDBBox: TcxDBComboBox;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    GroupBox1: TGroupBox;
    cxDBMemo1: TcxDBMemo;
    PnlMx: TAutoPanel;
    AutoPanel3: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    View1HTH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1HXBH: TcxGridDBColumn;
    View1HXTP: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1YQ: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GFJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GFJCBoxPropertiesValidate(Sender: TObject;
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
  FrmMLDGHTEdt: TFrmMLDGHTEdt;

procedure OpenMLDGHTEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);


implementation

uses
  Sv_Data, Values, MyPublic, SelClient, Product_New, DsetOpr;


{$R *.dfm}

procedure OpenMLDGHTEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmMLDGHTEdt := TFrmMLDGHTEdt.Create(Application.MainForm);
  FrmMLDGHTEdt.OpenNo := sOpenNO;
  FrmMLDGHTEdt.BllState := aBllState;
  FrmMLDGHTEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmMLDGHTEdt, Application.MainForm);
end;

procedure TFrmMLDGHTEdt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmMLDGHTEdt.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active and not(cdsDtl.IsEmpty) then  cdsDtl.Delete;
end;

procedure TFrmMLDGHTEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='面料订购合同';  //主表名
  DtlTbl:='面料订购合同明细';  //明细表名
  KeyFld:='合同号';  //主表主键字段名
end;

procedure TFrmMLDGHTEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(XFJCBox.Properties.Items,'公司名称','简称');
  FreshComboBox(XFDBBox.Properties.Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
end;

procedure TFrmMLDGHTEdt.GFJCBoxPropertiesButtonClick(Sender: TObject;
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
  CID := MySelClient(True,'客户简称');
  if CID='' then Exit;
  DsetOpr.SampleData(cdsMain,'供方简称',CID);
  UpdateGfInfo(Cid); //根据厂家编号更新资料

end;

procedure TFrmMLDGHTEdt.GFJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss:=VarToStrDef(DisplayValue,'');
  DsetOpr.SampleData(cdsMain,'供方简称',ss);
  UpdateGfInfo(SS); //根据厂家编号更新资料
end;

procedure TFrmMLDGHTEdt.SortRecBtnClick(Sender: TObject);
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

procedure TFrmMLDGHTEdt.SpeedButton1Click(Sender: TObject);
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

procedure TFrmMLDGHTEdt.UpdateGfInfo(DwBH: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where 客户编号=''' + DWBH + ''' Or 客户简称=''' + DwBH + '''');
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      DsetOpr.SampleData(cdsMain,'供方编号',Qry,'客户编号');
      DsetOpr.SampleData(cdsMain,'供方简称',Qry,'客户简称');
      DsetOpr.SampleData(cdsMain,'供方名称',Qry,'客户名称');
      DsetOpr.SampleData(cdsMain,'供方联系人',Qry,'客户联系人');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmMLDGHTEdt.View1HXBHPropertiesButtonClick(Sender: TObject;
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
    Qry.SQL.Text := 'Select 产品编号,产品名称,中文名称,产品规格,数量单位,花型名称, From 产品表 ';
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

procedure TFrmMLDGHTEdt.View1HXBHPropertiesValidate(Sender: TObject;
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
