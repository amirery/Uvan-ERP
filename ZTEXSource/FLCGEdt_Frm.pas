unit FLCGEdt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, DB, ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxGraphics, cxDBEdit, cxDropDownEdit, cxCalendar, cxMemo, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxCheckListBox, cxLookAndFeelPainters, TypePublic, Sign_RSFrame;

type
  TFrmFLCGEdt = class(TFrmBaseEdt)
    TopPnl: TAutoPanel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    Label5: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label6: TLabel;
    XDRBox: TcxDBComboBox;
    Label7: TLabel;
    AutoPanel3: TAutoPanel;
    AutoPanel4: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    View1CGBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1ZJE: TcxGridDBColumn;
    View1ZLYQ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Label8: TLabel;
    TTBox: TcxDBComboBox;
    SHDDBox: TcxDBComboBox;
    pnlBtm: TAutoPanel;
    GroupBox1: TGroupBox;
    cxDBMemo1: TcxDBMemo;
    GroupBox2: TGroupBox;
    ChkMemoItm: TcxCheckListBox;
    Splitter1: TSplitter;
    SCDWBox: TcxDBButtonEdit;
    Label9: TLabel;
    Label10: TLabel;
    LXRBox: TcxDBTextEdit;
    lXDHBox: TcxDBTextEdit;
    DDHBox: TcxDBButtonEdit;
    View1CPBH: TcxGridDBColumn;
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormShow(Sender: TObject);
    procedure SCDWBOxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure SCDWBOxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure ChkMemoItmClickCheck(Sender: TObject; AIndex: Integer; APrevState,
      ANewState: TcxCheckBoxState);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    procedure ValidSCDW(ss:string);
    procedure FreshMemoItem(AddItem:Boolean=True);
    procedure GetFLJHBMxData(CPID:string);  //从辅料计划表中获取记录数据
  public
    { Public declarations }
  end;

var
  FrmFLCGEdt: TFrmFLCGEdt;

procedure OpenFLCGEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses
  Sv_Data, Values, MyPublic, SelClient, DsetOpr, Sel_Tbl, Sel_DDH;

{$R *.dfm}

procedure OpenFLCGEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmFLCGEdt := TFrmFLCGEdt.Create(Application.MainForm);
  FrmFLCGEdt.OpenNo := sOpenNO;
  FrmFLCGEdt.BllState := aBllState;
  FrmFLCGEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmFLCGEdt, Application.MainForm);
end;

procedure TFrmFLCGEdt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  if DsetOpr.GetS(cdsMain,'订单号')='' then begin
    MessageWarning('请先输入订单号!');
    if DDHBox.CanFocus then DDHBox.SetFocus;
    Exit;
  end;
  if cdsDtl.Active then cdsDtl.Append;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmFLCGEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshMemoItem(False);
end;

procedure TFrmFLCGEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  DsetOpr.SampleData(cdsMain,'本公司抬头',GetDefaGsInfo('简称'));
  inherited;
end;

procedure TFrmFLCGEdt.ChkMemoItmClickCheck(Sender: TObject; AIndex: Integer;
  APrevState, ANewState: TcxCheckBoxState);
var
  ss:string;
  Selst:Integer;
begin
  inherited;
  if ANewState<>cbsChecked then Exit;
  if cdsMain.Active=False then Exit;
  if AIndex=-1 then Exit;
  ss := ChkMemoItm.Items[AIndex].Text;
  cdsMain.Edit;
  Selst := cxDBMemo1.SelStart;
  cxDBMemo1.SelText := ss + #13#10;
  Selst := Selst + Length(ss)+1;
  ss := cxDBMemo1.Text;
  DsetOpr.SampleData(cdsMain,'备注',ss);
  cxDBMemo1.SelStart := Selst;
  cxDBMemo1.SelLength := 0 ;
  if cxDBMemo1.CanFocus then cxDBMemo1.SetFocus;
end;

procedure TFrmFLCGEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:String;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  DsetOpr.SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmFLCGEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:String;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then Exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在,请检查或重新输入!';
    Error := True;
    Exit;
  end;
  DsetOpr.SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmFLCGEdt.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active and not(cdsDtl.IsEmpty) then  cdsDtl.Delete;
end;

procedure TFrmFLCGEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='辅料采购';  //主表名
  DtlTbl:='辅料采购明细';  //明细表名
  KeyFld:='采购编号';  //主表主键字段名
end;

procedure TFrmFLCGEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(TTBox.Properties.Items,'公司名称','简称');
  FreshComboBox(XDRBox.Properties.Items,'用户表','姓名');
  FreshComboBox(SHDDBox.Properties.Items,'F_送货地点','送货地点');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  FreshMemoItem(True);
end;

procedure TFrmFLCGEdt.FreshMemoItem(AddItem: Boolean);
var
  Qry:TADOQuery;
  ss,sMemo:string;
  Itm:TcxCheckListBoxItem;
  Idx:Integer;
begin
  if AddItem then begin
    Qry := TADOQuery.Create(Self);
    try
      Qry.Connection := SvData.ADOC;
      Qry.SQL.Text := 'Select Distinct 备注内容 From F_可选备注内容 ';
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        ss:=Trim(Qry.Fields[0].AsString);
        if ss<>'' then begin
          Itm := ChkMemoItm.Items.Add;
          Itm.Text := ss ;
          Itm.Checked := False;
        end;
        Qry.Next;
      end;
      Qry.Close;
    finally
      Qry.Free;
    end;
  end;
  if cdsMain.Active=False then Exit;
  sMemo := cdsMain.FieldByName('备注').AsString;
  for Idx := 0 to ChkMemoItm.Items.Count - 1 do begin
    Itm := ChkMemoItm.Items[Idx];
    ss := Itm.Text;
    Itm.Checked := Pos(ss,sMemo)>0 ;
  end;
end;

procedure TFrmFLCGEdt.GetFLJHBMxData(CPID: string);
var
  Qry:TADOQuery;
  sCPID:string;
  Cnt,Idx:Integer;
  sList:TStrings;
begin
  sList := TStringList.Create;
  SetStrToList(CPID,sList,',');
  sCPID := '';
  for Idx := 0 to sList.Count - 1 do begin
    if sCPID<>'' then sCPID := sCPID +',';
    sCPID := sCPID + addYH(sList[Idx]);
  end;
  sCPID := '(' + sCPID + ')';

  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Text := 'Select * From 辅料计划明细 ';
    Qry.SQL.Add('Where ID In ' + sCPID);
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt>1 then begin
        cdsDtl.Append;
      end;
      DsetOpr.SampleData(cdsDtl,'产品编号',Qry,'产品编号');
      DsetOpr.SampleData(cdsDtl,'产品名称',Qry,'品名');
      DsetOpr.SampleData(cdsDtl,'产品规格',Qry,'规格');
      DsetOpr.SampleData(cdsDtl,'数量',Qry,'下单总数量');
      DsetOpr.SampleData(cdsDtl,'数量单位',Qry,'数量单位');
      DsetOpr.SampleData(cdsDtl,'SourceID',Qry,'ID');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmFLCGEdt.SCDWBOxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  ss:string;
begin
  inherited;
  ss := MySelClient(True,'客户名称');
  if ss='' then Exit;
  DsetOpr.SampleData(cdsMain,'生产单位',ss);
  ValidSCDW(ss);
end;

procedure TFrmFLCGEdt.SCDWBOxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss := VariantAsString(DisplayValue);
  if ss='' then Exit;
  if ClientExist(ss)=False then begin
    ErrorText := '客户不存在,请重新输入!';
    Error := True;
    Exit;
  end;
  ValidSCDW(ss);
end;

procedure TFrmFLCGEdt.SortRecBtnClick(Sender: TObject);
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

procedure TFrmFLCGEdt.ValidSCDW(ss: string);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 客户表 ');
    Qry.SQL.Add('Where 客户编号='+addYH(ss));
    Qry.SQL.Add('   Or 客户简称='+addYH(ss));
    Qry.SQL.Add('   Or 客户名称='+addYH(ss));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      DsetOpr.SampleData(cdsMain,'工厂编号',Qry,'客户编号');
      DsetOpr.SampleData(cdsMain,'工厂简称',Qry,'客户简称');
      DsetOpr.SampleData(cdsMain,'生产单位',Qry,'客户名称');
      DsetOpr.SampleData(cdsMain,'联系人',Qry,'客户联系人');
      DsetOpr.SampleData(cdsMain,'联系电话',Qry,'客户电话');
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmFLCGEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH,CPID,sSQL:string;
begin
  inherited;
  DDH := DsetOpr.GetS(cdsMain,'订单号');
  if DDH='' then begin
    MessageError('请先输入订单号!');
    Exit;
  end;
  sSQL :='Select B.订单号,A.* From 辅料计划明细 A ';
  sSQL := sSQL + 'Left Join 辅料计划主表 B On A.计划号=B.计划号 ';
  sSQL := sSQL + 'Where B.订单号=' + addYH(DDH);
  CPID := SelTbl('辅料计划明细','ID','','',sSQL,True,True);
  if CPID='' then Exit;
  GetFLJHBMxData(CPID);  //从辅料计划表中获取记录数据
end;

procedure TFrmFLCGEdt.View1CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  //
end;

procedure TFrmFLCGEdt.View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '单价';
  vv:= VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  DsetOpr.SampleData(cdsDtl,'总金额','数量','单价',2);
end;

procedure TFrmFLCGEdt.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '数量';
  vv:= VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  DsetOpr.SampleData(cdsDtl,'总金额','数量','单价',2);
end;

end.
