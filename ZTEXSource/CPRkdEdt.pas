Unit CPRkdEdt;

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
  ActnList, StdActns, cxListView, AutoGrpBox, DateUtils;

Type
  TFrmCPRkdEdt = Class(TFrmBaseDtlEdt)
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
    View1ZXSL: TcxGridDBColumn;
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
    View1CPTM: TcxGridDBColumn;
    N1: TMenuItem;
    hxscMnu: TMenuItem;
    btnScan: TSpeedButton;
    btn4: TSpeedButton;
    View1LZM: TcxGridDBColumn;
    View1MXSL: TcxGridDBColumn;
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
    procedure hxscMnuClick(Sender: TObject);
    procedure View1CPTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPTMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btnScanClick(Sender: TObject);
    procedure btn4Click(Sender: TObject);
    procedure View1LZMPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1LZMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure InportRecBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FLastDDH:string;  //最新订单号
    FLastYWY:string;  //业务员
    FLastDPT:string;  //生产部门

    procedure RemoveNoRightColumn;   //移除没有权限查看或无效的列
    procedure CalcMxSlJe(Fld:string;DisplayValue:Variant);  //计算明细的数量与金额的关系
    function GetCTDCanInSL(FromID,ThisID:string):Double;  //获取传递单可允许入的数量
  Public
    { Public declarations }
    procedure OnAfterSaveData;  override;  //保存后执行的代码
  End;

Var
  FrmCPRkdEdt: TFrmCPRkdEdt;

procedure OpenCPRkdEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');

Implementation

Uses
  Sv_Data, MyPublic, Values, Sel_DDH, Product_New, PassAuthon, ScRkHx, Grid_Style, BarcodeScanner, BaseMng_Frm, CPRkdMng, CPCkdEdt,CK_RCK_SM;

{$R *.dfm}

procedure OpenCPRkdEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmCPRkdEdt := TFrmCPRkdEdt.Create(Application.MainForm);
  FrmCPRkdEdt.OpenNo := sOpenNO;
  FrmCPRkdEdt.BllState := aBllState;
  FrmCPRkdEdt.LinkTbl := ALinkTbl;
  FrmCPRkdEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmCPRkdEdt, Application.MainForm);
end;

procedure TFrmCPRkdEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FLastDDH:=GetSS(cdsDtl,'订单号');  //最新订单号
  FLastYWY:=GetSS(cdsDtl,'业务员');  //业务员
  FLastDPT:=GetSS(cdsDtl,'生产部门');  //生产部门
end;

procedure TFrmCPRkdEdt.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  FLastDDH:=GetSS(cdsDtl,'订单号');  //最新订单号
  FLastYWY:=GetSS(cdsDtl,'业务员');  //业务员
  FLastDPT:=GetSS(cdsDtl,'生产部门');  //生产部门
end;

procedure TFrmCPRkdEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsDtl,'RKUUID',GetUUID);
  SampleData(cdsDtl,'日期',Date);
  SampleData(cdsDtl,'订单号',FLastDDH);
  SampleData(cdsDtl,'业务员',FLastYWY);
  SampleData(cdsDtl,'生产部门',FLastDPT);
end;

Procedure TFrmCPRkdEdt.cdsMainNewRecord(DataSet: TDataSet);
Begin
  Inherited;
  SampleData(cdsMain, '日期', Date, True);
  SampleData(cdsMain, '送货日期', Date, True);
  SampleData(cdsMain, '产品类型', '成品');
  SampleData(cdsMain, '公司抬头', PGSDM);
  SampleData(cdsMain, '仓库名称', GetINI(PUserName,'成品仓库', ''));
End;

Procedure TFrmCPRkdEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '仓库_成品入库单';  //主表名
  DtlTbl := '仓库_成品入库单明细';  //明细表名
  KeyFld := '入库单号';  //主表主键字段名
End;

procedure TFrmCPRkdEdt.OnAfterSaveData;
var
  Cnt:Integer;
begin
  inherited;
  Cnt := ScRkHxOne(cdsDtl);   //单一入库单-生产入库核销
  if Cnt>0 then begin
    OpenData(OpenNo);    //重新打开数据
  end;
end;

Procedure TFrmCPRkdEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  Grid_Style.LoadGridStyle(View1,'流转码,存放区');
  View1.CreateDefaultFooter();
  RemoveNoRightColumn;   //移除没有权限查看或无效的列
  
  FreshComboBox(GSTTBox.Properties.Items, '公司名称', '简称');
  FreshComboBox(StockBox.Properties.Items, 'F_仓库列表', '仓库名称', '类型=' + AddYH('成品'));
  FreshComboBox(View1YWY,'用户表','姓名');
  FreshComboBox(View1SCBM,'F_生产部门','生产部门');
  FreshComboBox(View1SLDW,'F_数量单位','数量单位');
  FreshComboBox(View1CFQ,'F_库位条形码','库位名称');

  btnScan.Left := Image1.Left+ Image1.Width+ QSImg.Width + 20;
End;

procedure TFrmCPRkdEdt.RemoveNoRightColumn;   //移除没有权限查看或无效的列
var
  Clm1,Clm2:TcxGridDBColumn;
begin
  Clm1:=View1.GetColumnByFieldName('每箱数量');
  Clm2:=View1.GetColumnByFieldName('装箱数量');
  if Assigned(Clm1) and Assigned(Clm2) then Clm2.Free;
  if HasRight('AllowRCKDDJJE')=False then begin
    Clm1:=View1.GetColumnByFieldName('含税单价');
    if Assigned(Clm1) then Clm1.Free;
    Clm2:=View1.GetColumnByFieldName('含税金额');
    if Assigned(Clm2) then Clm2.Free;
  end;
end;

procedure TFrmCPRkdEdt.SaveBtnClick(Sender: TObject);
var
  Yd,Yd1,Yd2:Word;
begin
  Yd:= YearOf(GetDD(cdsMain,'日期'));
  Yd1:=Yearof(Date)-1;
  Yd2:=Yearof(Date);
  if (Yd<Yd1) or (Yd>Yd2) then Begin
    MessageError(Format('日期范围无效，制单日期必须包含在%d年->%d年范围！',[Yd1,Yd2]));
    if ZDRQBox.CanFocus then ZDRQBox.SetFocus;
    Exit;
  End;
  inherited;
  SetINI(PUserName,'成品仓库',GetSS(cdsMain,'仓库名称'),'');
end;

procedure TFrmCPRkdEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmCPRkdEdt.View1CPMCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmCPRkdEdt.View1CPTMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
//  RCKBarScanner(cdsDtl,bsRK,Self);     //入出库条码扫描
end;

procedure TFrmCPRkdEdt.View1CPTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
//var
//  TM:string;
begin
  inherited;
//  TM := VariantAsString(DisplayValue);
//  if TM='' then Exit;
//  SampleData(cdsDtl,'产品条码',TM);
//  RCKBarScanner(cdsDtl,bsRK,Self,TM);     //入出库条码扫描
end;

procedure TFrmCPRkdEdt.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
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

procedure TFrmCPRkdEdt.View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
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

procedure TFrmCPRkdEdt.btn4Click(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要全部生成出库数据吗?',mbYes)<>mrYes then Exit;
  OpenCPCkdEdt('');
  FrmCPCkdEdt.InitLoadRkdh := OpenNo;  //从入库单中导入明细数据
end;

procedure TFrmCPRkdEdt.btnScanClick(Sender: TObject);
begin
  inherited;
  CKRCKSCan(smCPRK);  //仓库入出库扫码
//  RCKBarScanner(cdsDtl,bsRK,Self);     //入出库条码扫描
end;

procedure TFrmCPRkdEdt.CalcMxSlJe(Fld: string; DisplayValue: Variant);  //计算明细的数量与金额的关系
var
  vNum:Double;
begin
  vNum := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vNum);
  if SameText('箱数',Fld) or SameText('装箱数量',Fld) then Begin
    if GetFF(cdsDtl,'装箱数量')=0 then SampleData(cdsDtl,'装箱数量',cdsDtl,'每箱数量');
    if GetFF(cdsDtl,'箱数')*GetFF(cdsDtl,'装箱数量')<>0 then
      SampleData(cdsDtl,'结算数量','箱数','装箱数量',2,'*');
  End;
  if SameText('结算数量',Fld) then begin
    SampleData(cdsDtl,'箱数','结算数量','装箱数量',0,'/');
  end;
  if SameText('含税金额',Fld)=False then begin
    if GetFF(cdsDtl,'结算数量')*GetFF(cdsDtl,'含税单价')<>0 then
      SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end else begin
    SampleData(cdsDtl,'含税单价','含税金额','结算数量',4,'/');  //反向计算单价
  end;
end;

procedure TFrmCPRkdEdt.View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('箱数',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPRkdEdt.View1MXSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
begin
  inherited;
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,'装箱数量',vv);
  SampleData(cdsDtl,'每箱数量',vv);
  CalcMxSlJe('装箱数量',DisplayValue);  //计算明细的数量与金额的关系
end;

function TFrmCPRkdEdt.GetCTDCanInSL(FromID,ThisID:string):Double;  //获取传递单可允许入的数量
var
  Qry:TADOQuery;
  CanOut,KRsl,YCSL:Double;  //可出数量,可入数量,可溢出数量
begin
  Result := 0 ;
  if StrToIntDef(FromID,0)=0 then begin   //如果没有来源，则无限制
    Result := 9999999999;
    Exit;
  end;
  if StrToIntDef(FromID,0)=0 then FromID :='0';
  if StrToIntDef(ThisID,0)=0 then ThisID :='0';
  Qry:=TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select SUM(排单数量) as 排单数量,SUM(已生产数量) as 已生产数量,SUM(排单数量-已生产数量) as 可入数量 From ( ');
    Qry.SQL.Add('	Select  SUM(ISNULL(数量,0)) as 排单数量,0 as 已生产数量 From 生产传递单明细 Where ID='+ FromID);
    Qry.SQL.Add('	union all ');
    Qry.SQL.Add('	Select 0 as 排单数量,SUM(ISNULL(结算数量,0)) as 已生产数量 From 仓库_成品入库单明细 ');
    Qry.SQL.Add('	Where FromID='+ FromID );
    Qry.SQL.Add('	and ID<>' + ThisID );
    Qry.SQL.Add(') Tbl ');

    try
      Qry.Open;
      KRSL := Qry.FieldByName('可入数量').AsFloat;
      YCSL := 0;   //允许溢出的数量
      CanOut := KRsl + YCSL;    //可出数量
      Qry.Close;
      Result := CanOut;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError('获取传递单可允许入的数量时出错:');
    end;  
  finally
    Qry.Free;
  end;
end;

procedure TFrmCPRkdEdt.hxscMnuClick(Sender: TObject);
var
  Cnt:Integer;
begin
  inherited;
  Cnt := ScRkHxOne(cdsDtl);   //单一入库单-生产入库核销
  MessageConfirmation(Format('共 %d 条入库数据已核销!',[Cnt]));
  
end;

procedure TFrmCPRkdEdt.InportRecBtnClick(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCPRkdEdt.View1JSSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FromID,ThisID,sMsg:string;
  ThisSL,AllowSL,OutSL:Double;
begin
  inherited;
  ThisSL:= VariantAsNumber(DisplayValue);
  FromID := GetSS(cdsDtl,'FROMID');
  ThisID := GetSS(cdsDtl,'ID');
  AllowSL := GetCTDCanInSL(FromID,ThisID);  //获取传递单可允许入的数量
  if AllowSL<ThisSL then begin
    OutSL := ThisSL- AllowSL;
    sMsg := '('+FromID+')[传递单]目前最大允许成品入库数量为 ' + FloatToStr(AllowSL);
    sMsg := sMsg + #13 +'超出生产排单数量为:' + FloatToStr(OutSL);
    If GetPassAuthon('AllowSHCPCLRK',sMsg)=False then begin    //获取主管身份认证是否通过 of
      ErrorText := sMsg;
      Error := True;
      Exit;
    end;
  end;
  CalcMxSlJe('结算数量',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPRkdEdt.View1LZMPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  RCKBarScanner(cdsDtl,bsRK,Self);     //入出库条码扫描
end;

procedure TFrmCPRkdEdt.View1LZMPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  TM:string;
begin
  inherited;
  TM := VariantAsString(DisplayValue);
  if TM='' then Exit;
  SampleData(cdsDtl,'流转码',TM);
  LoadBaseProductInfo(TM,cdsDtl);
//  RCKBarScanner(cdsDtl,bsRK,Self,TM);     //入出库条码扫描
end;

procedure TFrmCPRkdEdt.View1PricePropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('含税单价',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPRkdEdt.View1AmountPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('含税金额',DisplayValue);  //计算明细的数量与金额的关系
end;

End.

