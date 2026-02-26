Unit CPCkdEdt;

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
  TFrmCPCkdEdt = Class(TFrmBaseDtlEdt)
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
    View1CPQX: TcxGridDBColumn;
    View1SLC: TcxGridDBColumn;
    View1CPTM: TcxGridDBColumn;
    btnScan: TSpeedButton;
    btnFromRkd: TSpeedButton;
    btnFromKW: TSpeedButton;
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
    procedure View1CPTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPTMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure PrintBtnClick(Sender: TObject);
    procedure btnScanClick(Sender: TObject);
    procedure btnFromRkdClick(Sender: TObject);
    procedure btnFromKWClick(Sender: TObject);
    procedure View1LZMPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1LZMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  Private
    { Private declarations }
    FLastDDH:string;  //最新订单号
    FLastYWY:string;  //业务员
    FLastDPT:string;  //生产部门

    procedure RemoveNoRightColumn;   //移除没有权限查看或无效的列
    procedure CalcMxSlJe(Fld:string;DisplayValue:Variant);  //计算明细的数量与金额的关系
    procedure CalcCKPrice;  //计算出库价格
  Public
    { Public declarations }
    InitLoadRkdh:string;  //初始导入入库单号的明细数据
    procedure ImportMxFromRKD(RKdh:string);  //从入库单中导入明细数据
  End;

Var
  FrmCPCkdEdt: TFrmCPCkdEdt;

procedure OpenCPCkdEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');

Implementation

Uses
  Sv_Data, MyPublic, Values, Sel_DDH, Product_New, Grid_Style, BarcodeScanner, BaseMng_Frm, CPRkdMng, KwKcSel,CK_RCK_SM;

{$R *.dfm}

procedure OpenCPCkdEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmCPCkdEdt := TFrmCPCkdEdt.Create(Application.MainForm);
  FrmCPCkdEdt.OpenNo := sOpenNO;
  FrmCPCkdEdt.BllState := aBllState;
  FrmCPCkdEdt.LinkTbl := ALinkTbl;
  FrmCPCkdEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmCPCkdEdt, Application.MainForm);
end;

procedure TFrmCPCkdEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FLastDDH:=GetSS(cdsDtl,'订单号');  //最新订单号
  FLastYWY:=GetSS(cdsDtl,'业务员');  //业务员
  FLastDPT:=GetSS(cdsDtl,'生产部门');  //生产部门
end;

procedure TFrmCPCkdEdt.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  FLastDDH:=GetSS(cdsDtl,'订单号');  //最新订单号
  FLastYWY:=GetSS(cdsDtl,'业务员');  //业务员
  FLastDPT:=GetSS(cdsDtl,'生产部门');  //生产部门
end;

procedure TFrmCPCkdEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsDtl,'CKUUID',GetUUID);
  SampleData(cdsDtl,'日期',Date);
  SampleData(cdsDtl,'订单号',FLastDDH);
  SampleData(cdsDtl,'业务员',FLastYWY);
  SampleData(cdsDtl,'生产部门',FLastDPT);
end;

Procedure TFrmCPCkdEdt.cdsMainNewRecord(DataSet: TDataSet);
Begin
  Inherited;
  SampleData(cdsMain, '日期', Date, True);
  SampleData(cdsMain, '出库日期', Date, True);
  SampleData(cdsMain, '产品类型', '成品');
  SampleData(cdsMain, '公司抬头', PGSDM);
  SampleData(cdsMain, '仓库名称', GetINI(PUserName,'成品仓库', ''));
End;

Procedure TFrmCPCkdEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '仓库_成品出库单';  //主表名
  DtlTbl := '仓库_成品出库单明细';  //明细表名
  KeyFld := '出库单号';  //主表主键字段名
End;

Procedure TFrmCPCkdEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  Grid_Style.LoadGridStyle(View1,'流转码,存放区');
  View1.CreateDefaultFooter();

  RemoveNoRightColumn;  //移除没有权限查看或无效的列

  FreshComboBox(GSTTBox.Properties.Items, '公司名称', '简称');
  FreshComboBox(StockBox.Properties.Items, 'F_仓库列表', '仓库名称', '类型=' + AddYH('成品'));
  FreshComboBox(View1YWY,'用户表','姓名');
  FreshComboBox(View1SCBM,'F_生产部门','生产部门');
  FreshComboBox(View1SLDW,'F_数量单位','数量单位');
  FreshComboBox(View1CFQ,'F_库位条形码','库位名称');

  btnScan.Left := Image1.Left+ Image1.Width+ QSImg.Width + 20;

  if InitLoadRkdh<>'' then begin
    ImportMxFromRKD(InitLoadRkdh);   //从入库单中导入明细数据
  end;
End;

procedure TFrmCPCkdEdt.PrintBtnClick(Sender: TObject);
begin
  if GetFldValue('仓库_成品出库单明细','含税单价','出库单号='+addYH(OpenNo)+' and ISNULL(含税单价,0)=0',varDouble)=0 then begin
    CalcCKPrice;  //计算出库价格
  end;
  inherited;
end;

procedure TFrmCPCkdEdt.RemoveNoRightColumn;  //移除没有权限查看或无效的列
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

procedure TFrmCPCkdEdt.SaveBtnClick(Sender: TObject);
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
  CalcCKPrice;  //计算出库价格
  inherited;
  SetINI(PUserName,'成品仓库',GetSS(cdsMain,'仓库名称'),'');
end;

procedure TFrmCPCkdEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
//  inherited;
  InportRecBtn.Click;
end;

procedure TFrmCPCkdEdt.View1CPMCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
//  inherited;
  InportRecBtn.Click;
end;

procedure TFrmCPCkdEdt.View1CPTMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  RCKBarScanner(cdsDtl,bsCK,Self);     //入出库条码扫描
end;

procedure TFrmCPCkdEdt.View1CPTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
//var
//  TM:string;
begin
  inherited;
//  TM := VariantAsString(DisplayValue);
//  if TM='' then Exit;
//  SampleData(cdsDtl,'产品条码',TM);
//  RCKBarScanner(cdsDtl,bsCK,Self,TM);     //入出库条码扫描
end;

procedure TFrmCPCkdEdt.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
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

procedure TFrmCPCkdEdt.View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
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

procedure TFrmCPCkdEdt.ImportMxFromRKD(RKdh: string);   //从入库单中导入明细数据
var
  cdsRKMx:TADOQuery;
  Cnt:Integer;
begin
  inherited;
  if RKdh='' then Exit;
  cdsRKMx:=CreateAdoQ();
  View1.BeginUpdate;
  try
    cdsRKMx.SQL.Add('SELECT * FROM 仓库_成品入库单明细 ');
    cdsRKMx.SQL.Add('WHERE 入库单号='+ADDYH(RKdh) );
    cdsRKMx.SQL.Add('ORDER BY 序号 ');
    cdsRKMx.Open;
    Cnt:=0;
    while not cdsRKMx.Eof do begin
      if GetFF(cdsDtl,'结算数量')>0 then begin
        cdsDtl.Append;
      end else begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append
        else if Cnt>0 then cdsDtl.Append;
      end;
      CopyRecord(cdsRKMx,cdsDtl,'序号,ID');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      cdsRKMx.Next;
      inc(Cnt);
    end;
  finally
    View1.EndUpdate;
    cdsRKMx.Free;
  end;
end;

procedure TFrmCPCkdEdt.btnFromKWClick(Sender: TObject);
begin
  inherited;
  SelKWKc(cdsDtl);  //选择库位库存
end;

procedure TFrmCPCkdEdt.btnFromRkdClick(Sender: TObject);
var
  RKdh:string;
begin
  inherited;
  RKdh:= BaseMngSel(TFrmCPRkdMng,FrmCPRkdMng); //打开选择窗口
  if RKdh='' then Exit;
  ImportMxFromRKD(RKdh);   //从入库单中导入明细数据
end;

procedure TFrmCPCkdEdt.btnScanClick(Sender: TObject);
begin
  inherited;
  CKRCKSCan(smCPCK);  //仓库入出库扫码
//  RCKBarScanner(cdsDtl,bsCK,Self);     //入出库条码扫描
end;

procedure TFrmCPCkdEdt.CalcCKPrice;   //计算出库价格
var
  DDH,TM,BH:string;
  Price:Double;
  oldModi:Boolean;
begin
  oldModi := Modi;
  View1.BeginUpdate;
  try
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      DDH:=GetSS(cdsDtl,'订单号');
      TM :=GetSS(cdsDtl,'流转码');
      BH :=GetSS(cdsDtl,'产品编号');
      Price:=GetFldValue('销售合同明细VIEW','单价','订单号 LIKE '+addYH(DDH+'%')+' AND 流转码='+ADDYH(TM),varDouble);
      if Price=0 then begin
        Price:=GetFldValue('销售合同明细VIEW','单价','订单号 LIKE '+addYH(DDH+'%')+' AND 产品编号='+ADDYH(BH),varDouble);
      end;
      SampleData(cdsDtl,'含税单价',Price,2);
      SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      cdsDtl.Next;
    end;
    if (oldModi=False) and (Modi=True) then begin
      SaveBtn.Click;
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCPCkdEdt.CalcMxSlJe(Fld: string; DisplayValue: Variant);  //计算明细的数量与金额的关系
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
  if SameText('含税金额',Fld)=False then begin
    if GetFF(cdsDtl,'结算数量')*GetFF(cdsDtl,'含税单价')<>0 then
      SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end else begin
    SampleData(cdsDtl,'含税单价','含税金额','结算数量',4,'/');  //反向计算单价
  end;
end;

procedure TFrmCPCkdEdt.View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('箱数',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPCkdEdt.View1MXSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
begin
  inherited;
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,'装箱数量',vv);
  SampleData(cdsDtl,'每箱数量',vv);
  CalcMxSlJe('装箱数量',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPCkdEdt.View1JSSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  thisJXSL,RKuuidSL,CKuuidSL,CanOutSL:Double;  //本次录入的数量；本行RKuuid库存结余；本行出库UUID占用的数量; 理论可出库数量
  RKuuid,CKuuid:string;
begin
  inherited;
  RKuuid   := GetSS(cdsDtl,'RKuuid');
  CKuuid   := GetSS(cdsDtl,'CKuuid');
  thisJXSL := VariantAsNumber(DisplayValue); //本次录入的数量
  RKuuidSL := GetFldValue('成品入库单明细结余VIEW','库存结余','RKuuid='+addYH(RKuuid),varDouble);  //本数据行RKuuid库存结余
  CKuuidSL := GetFldValue('仓库_成品出库单明细','结算数量','CKuuid='+addYH(CKuuid),varDouble);  //本数据行出库UUID占用的数量,用于反冲
  CanOutSL := RKuuidSL + CKuuidSL;            //理论可出库数量
  if thisJXSL>CanOutSL then begin
    ErrorText := Format('数量超出范围，最大可出库数量为 < %g > ！',[CanOutSL]);
    Error := True;
    Exit;
  end;
  CalcMxSlJe('结算数量',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPCkdEdt.View1LZMPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  RCKBarScanner(cdsDtl,bsCK,Self);     //入出库条码扫描
end;

procedure TFrmCPCkdEdt.View1LZMPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  TM:string;
begin
  inherited;
  TM := VariantAsString(DisplayValue);
  if TM='' then Exit;
  SampleData(cdsDtl,'流转码',TM);
  LoadBaseProductInfo(TM,cdsDtl);
//  RCKBarScanner(cdsDtl,bsCK,Self,TM);     //入出库条码扫描
end;

procedure TFrmCPCkdEdt.View1PricePropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('含税单价',DisplayValue);  //计算明细的数量与金额的关系
end;

procedure TFrmCPCkdEdt.View1AmountPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CalcMxSlJe('含税金额',DisplayValue);  //计算明细的数量与金额的关系
end;

End.

