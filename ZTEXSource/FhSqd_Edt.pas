Unit FhSqd_Edt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, Sign_RSFrame, cxDropDownEdit, cxDBEdit, cxCalendar, cxCurrencyEdit,
  TypePublic;

Type
  TFrmFhSqdEdt = Class(TFrmBaseDtlEdt)
    Label2: TLabel;
    RQBox: TcxDBDateEdit;
    Label3: TLabel;
    KHJCBox: TcxDBButtonEdit;
    Label4: TLabel;
    KHMCBox: TcxDBTextEdit;
    Label7: TLabel;
    GSJCBox: TcxDBComboBox;
    View1DDH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1CHSL: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Label5: TLabel;
    SQRBox: TcxDBComboBox;
    Procedure FormCreate(Sender: TObject);
    Procedure KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure View1DDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure InportRecBtnClick(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1CHSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  Private
    { Private declarations }
  Public
    { Public declarations }
    function AllowPrint():Boolean; override;   //是否允许打印
  End;

Var
  FrmFhSqdEdt: TFrmFhSqdEdt;

Procedure OpenFHSQDEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit);
function GetXSHTMxCanOutSL(HtmxUUID,ThisID:string):Double;  //获取销售合同明细允许发货申请出货的数量

Implementation

Uses
  Sv_Data, MyPublic, Values, SelClient, Sel_DDH, Sel_Tbl;

{$R *.dfm}

Procedure OpenFHSQDEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit);
Begin
  FrmFhSqdEdt := TFrmFhSqdEdt.Create(Application.MainForm);
  FrmFhSqdEdt.OpenNo := sOpenNo;
  FrmFhSqdEdt.BllState := aBllState;
  FrmFhSqdEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmFhSqdEdt, Application.MainForm);
End;

function GetXSHTMxCanOutSL(HtmxUUID,ThisID:string):Double;  //获取销售合同明细允许发货申请出货的数量
var
  Qry:TADOQuery;
  canOutSL:Double;
begin              //注：可出数量，可以溢出10%，即1.1倍
  if ThisID='' then ThisID:='0';
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT MX.htmxuuid,MX.数量,FH.出货数量,ISNULL(MX.数量,0)*1.1-ISNULL(FH.出货数量,0) as 可出数量 ');
    Qry.SQL.Add('FROM 销售合同明细 MX ');
    Qry.SQL.Add('LEFT JOIN ');
    Qry.SQL.Add('  (SELECT htmxuuid,SUM(ISNULL(出货数量,0)) AS 出货数量 FROM 发货申请单明细 ');
    Qry.SQL.Add('    WHERE  htmxuuid='+addYH(HtmxUUID) );
    Qry.SQL.Add('    AND ID<>'+ThisID );
    Qry.SQL.Add('   GROUP BY htmxuuid) FH ON MX.htmxuuid=FH.htmxuuid ');
    Qry.SQL.Add('WHERE MX.htmxuuid='+addYH(HtmxUUID) );

    Qry.Open;
    canOutSL := GetFF(Qry,'可出数量');
    Result := canOutSL;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function TFrmFhSqdEdt.AllowPrint: Boolean;
var
  QsZT:string;
begin
  QsZT := GetSS(cdsMain,'签审状态');
  Result := SameText('已通过',QsZT);
end;

procedure TFrmFhSqdEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'申请人',PuserName);
  SampleData(cdsMain,'卖方简称',GetDefaGsmc(True,'简称'));
end;

Procedure TFrmFhSqdEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '发货申请单';  //主表名
  DtlTbl := '发货申请单明细';  //明细表名
  KeyFld := '申请单号';  //主表主键字段名
End;

Procedure TFrmFhSqdEdt.InportRecBtnClick(Sender: TObject);
Var
  JC: String;
Begin
  JC := GetSS(cdsMain, '买方简称');
  If JC = '' Then Begin
    MessageError('要选择商品，请先录入买方简称！');
    Exit;
  End;
  Inherited;
End;

Procedure TFrmFhSqdEdt.KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  JC, MC: String;
Begin
  JC := SelTbl('销售合同','买方简称','','','DISTINCT 买方简称,买方名称');
//  WhereStr := ' (ISNULL(删除,0)=0)';   //  and (国别=''中国'')
//  JC := MySelClient('客户简称', 2, WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  If JC = '' Then
    Exit;
  MC := GetFldValue('客户表', '客户名称', '客户简称=' + addYH(JC));
  SampleData(cdsMain, '买方简称', JC);
  SampleData(cdsMain, '买方名称', MC);
End;

procedure TFrmFhSqdEdt.KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC,MC:string;
begin
  inherited;
  JC := VarToStr(DisplayValue);
  MC := GetFldValue('客户表','客户名称','客户简称='+addYH(JC));
  SampleData(cdsMain,'买方简称',JC);
  SampleData(cdsMain,'买方名称',MC);
end;

Procedure TFrmFhSqdEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  FreshComboBox(GSJCBox.Properties.Items, '公司名称', '简称');
  FreshComboBox(SQRBox.Properties.Items, '用户表', '姓名');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items, 'F_数量单位', '数量单位');
End;

procedure TFrmFhSqdEdt.View1CHSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CHSL,CanSL:Double;
  HtmxUUID,thisID:string;
begin
  inherited;
  HtmxUUID := GetSS(cdsDtl,'HtmxUUID');
  thisID := GetSS(cdsDtl,'ID');
  if HtmxUUID='' then begin
    ErrorText := '当前数据行商品信息非法，请从销售合同明细中导入！';
    Error:=True;
    Exit;
  end;
  CHSL:=VariantAsNumber(DisplayValue);
  CanSL := GetXSHTMxCanOutSL(HtmxUUID,ThisID);  //获取销售合同明细允许发货申请出货的数量
  if CHSL>CanSL then begin
    ErrorText := Format('当前行商品目前可出最大数量为%0f,出货数量已达%0f,已超限,请检查！',[CanSL,CHSL]);
    Error:=True;
    Exit;
  end;
  SampleData(cdsDtl,'出货数量',CHSL);
  SampleData(cdsDtl,'金额','出货数量','单价',2,'*');
end;

procedure TFrmFhSqdEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

Procedure TFrmFhSqdEdt.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH: String;
Begin
  Inherited;
  DDH := SelDDH('');
  If DDH = '' Then
    Exit;
  SampleData(cdsDtl, '订单号', DDH);

End;

Procedure TFrmFhSqdEdt.View1DDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  DDH: String;
Begin
  Inherited;
  DDH := VarToStr(DisplayValue);
  If DDH = '' Then
    Exit;
  DDH := GetRealDDH(DDH);
  SampleData(cdsDtl, '订单号', DDH);
End;

End.

