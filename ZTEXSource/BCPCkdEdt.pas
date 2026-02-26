Unit BCPCkdEdt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDropDownEdit,
  cxDBEdit, cxCalendar, TypePublic, cxCurrencyEdit, Sign_RSFrame, ComCtrls,
  ActnList, StdActns, cxListView, AutoGrpBox;

Type
  TFrmBCPCkdEdt = Class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    LabelCK: TLabel;
    ZDRQBox: TcxDBDateEdit;
    SHRQBox: TcxDBDateEdit;
    GSTTBox: TcxDBComboBox;
    StockBox: TcxDBComboBox;
    View1DDH: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1SCBM: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1MXSL: TcxGridDBColumn;
    View1JSSL: TcxGridDBColumn;
    View1Price: TcxGridDBColumn;
    View1Amount: TcxGridDBColumn;
    View1CFQ: TcxGridDBColumn;
    View1NW: TcxGridDBColumn;
    View1PKNW: TcxGridDBColumn;
    View1PKSIZE: TcxGridDBColumn;
    View1MT: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1SLC: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure cdsDtlAfterPost(DataSet: TDataSet);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1MXSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JSSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1PricePropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1AmountPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure SaveBtnClick(Sender: TObject);
    procedure View1SCBMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
  Private
    { Private declarations }
    FLastDDH:string;  //最新订单号
    FLastYWY:string;  //业务员
    FLastDPT:string;  //外发工厂

    procedure CalcMxSlJe(Fld:string;DisplayValue:Variant);  //计算明细的数量与金额的关系
  Public
    { Public declarations }
  End;

Var
  FrmBCPCkdEdt: TFrmBCPCkdEdt;

procedure OpenBCPCkdEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');

Implementation

Uses
  Sv_Data, MyPublic, Values, Sel_DDH, Product_New, SelClient;

{$R *.dfm}

procedure OpenBCPCkdEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmBCPCkdEdt := TFrmBCPCkdEdt.Create(Application.MainForm);
  FrmBCPCkdEdt.OpenNo := sOpenNO;
  FrmBCPCkdEdt.BllState := aBllState;
  FrmBCPCkdEdt.LinkTbl := ALinkTbl;
  FrmBCPCkdEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmBCPCkdEdt, Application.MainForm);
end;

procedure TFrmBCPCkdEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FLastDDH:=GetSS(cdsDtl,'订单号');  //最新订单号
  FLastYWY:=GetSS(cdsDtl,'业务员');  //业务员
  FLastDPT:=GetSS(cdsDtl,'外发工厂');  //外发工厂
end;

procedure TFrmBCPCkdEdt.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  FLastDDH:=GetSS(cdsDtl,'订单号');  //最新订单号
  FLastYWY:=GetSS(cdsDtl,'业务员');  //业务员
  FLastDPT:=GetSS(cdsDtl,'外发工厂');  //外发工厂
end;

procedure TFrmBCPCkdEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsDtl,'CKUUID',GetUUID);
  SampleData(cdsDtl,'日期',Date);
  SampleData(cdsDtl,'订单号',FLastDDH);
  SampleData(cdsDtl,'业务员',FLastYWY);
  SampleData(cdsDtl,'外发工厂',FLastDPT);
end;

Procedure TFrmBCPCkdEdt.cdsMainNewRecord(DataSet: TDataSet);
Begin
  Inherited;
  SampleData(cdsMain, '日期', Date, True);
  SampleData(cdsMain, '出库日期', Date, True);
  SampleData(cdsMain, '产品类型', '半成品');
  SampleData(cdsMain, '公司抬头', PGSDM);
  SampleData(cdsMain, '仓库名称', GetINI(PUserName,'半成品仓库', ''));
End;

Procedure TFrmBCPCkdEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '仓库_半成品出库单';  //主表名
  DtlTbl := '仓库_半成品出库单明细';  //明细表名
  KeyFld := '出库单号';  //主表主键字段名
End;

Procedure TFrmBCPCkdEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  FreshComboBox(GSTTBox.Properties.Items, '公司名称', '简称');
  FreshComboBox(StockBox.Properties.Items, 'F_仓库列表', '仓库名称', '类型=' + AddYH('成品'));
  FreshComboBox(View1YWY,'用户表','姓名');
  FreshComboBox(View1SLDW,'F_数量单位','数量单位');
  FreshComboBox(View1CFQ,'仓库_成品入库单明细','存放区');
End;

procedure TFrmBCPCkdEdt.SaveBtnClick(Sender: TObject);
begin
  inherited;
  SetINI(PUserName,'半成品仓库',GetSS(cdsMain,'仓库名称'),'');
end;

procedure TFrmBCPCkdEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmBCPCkdEdt.View1CPMCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmBCPCkdEdt.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH,YWY:string;
begin
  inherited;
  DDH:=SelDDH('');
  if DDH='' then Exit;
  YWY := GetFldValue('订单号表','业务员名称','订单号='+addYH(DDH));
  SampleData(cdsDtl,'订单号',DDH);
  SampleData(cdsDtl,'业务员',YWY);
end;

procedure TFrmBCPCkdEdt.View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,YWY:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then Exit;
  DDH := GetRealDDH(DDH);
  if DDH='' then Exit;
  YWY := GetFldValue('订单号表','业务员名称','订单号='+addYH(DDH));
  SampleData(cdsDtl,'订单号',DDH);
  SampleData(cdsDtl,'业务员',YWY);
end;

procedure TFrmBCPCkdEdt.CalcMxSlJe(Fld: string; DisplayValue: Variant);  //计算明细的数量与金额的关系
var
  vNum:Double;
begin
  vNum := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vNum);
  if SameText('箱数',Fld) or SameText('每箱数量',Fld) then Begin
    if GetFF(cdsDtl,'箱数')*GetFF(cdsDtl,'每箱数量')<>0 then
      SampleData(cdsDtl,'结算数量','箱数','每箱数量',2,'*');
  End;
  if SameText('含税金额',Fld)=False then begin
    if GetFF(cdsDtl,'结算数量')*GetFF(cdsDtl,'含税单价')<>0 then
      SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end else begin
    SampleData(cdsDtl,'含税单价','含税金额','结算数量',4,'/');  //反向计算单价
  end;
end;

procedure TFrmBCPCkdEdt.View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('箱数',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmBCPCkdEdt.View1MXSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('每箱数量',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmBCPCkdEdt.View1JSSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  thisJXSL,HTuuidSL,CKuuidSL,CanOutSL:Double;  //本次录入的数量；本行RKuuid库存结余；本行出库UUID占用的数量; 理论可出库数量
  HTMXUUID,CKuuid:string;
begin
  inherited;
  HTMXUUID   := GetSS(cdsDtl,'HTMXUUID');
  CKuuid   := GetSS(cdsDtl,'CKuuid');
  thisJXSL := VariantAsNumber(DisplayValue); //本次录入的数量
  HTuuidSL := GetFldValue('采购加工合同明细VIEW','数量','HTMXUUID='+addYH(HTMXUUID),varDouble);  //本数据行对应的合同明细的数量 
  CKuuidSL := GetFldValue('仓库_半成品出库单明细','结算数量','CKuuid='+addYH(CKuuid),varDouble);  //本数据行出库UUID占用的数量,用于反冲
  CanOutSL := HTuuidSL + CKuuidSL;            //理论可出库数量
  if thisJXSL>CanOutSL then begin
    ErrorText := Format('数量超出范围，合同规定最大可出库数量为 < %g > ！',[CanOutSL]);
    Error := True;
    Exit;
  end;
  CalcMxSlJe('结算数量',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmBCPCkdEdt.View1PricePropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('含税单价',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmBCPCkdEdt.View1SCBMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  JC:string;
begin
  inherited;
  JC := MySelClient('客户简称',2);
  SampleData(cdsDtl,'外发工厂',JC);
end;

procedure TFrmBCPCkdEdt.View1AmountPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('含税金额',DisplayValue);  //计算明细的数量与金额的关系
end;

End.

