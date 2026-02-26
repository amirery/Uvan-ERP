Unit Fhd_Edt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, Sign_RSFrame, cxDropDownEdit, cxDBEdit, cxCalendar, cxCurrencyEdit,
  TypePublic, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox, cxMemo,Math;

Type
  TFrmFhdEdt = Class(TFrmBaseDtlEdt)
    Label2: TLabel;
    RQBox: TcxDBDateEdit;
    Label3: TLabel;
    KHJCBox: TcxDBButtonEdit;
    Label4: TLabel;
    KHMCBox: TcxDBTextEdit;
    Label7: TLabel;
    GSJCBox: TcxDBComboBox;
    View1DDH: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Label5: TLabel;
    ShdzBox: TcxDBTextEdit;
    Label6: TLabel;
    PPBox: TcxDBTextEdit;
    Label8: TLabel;
    YwyBox: TcxDBComboBox;
    Label9: TLabel;
    CHRQBox: TcxDBDateEdit;
    GrpMemo1: TAutoGrpBox;
    MemoBox: TcxDBMemo;
    View1CPTM: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1XZ: TcxGridDBColumn;
    View1ZXZ: TcxGridDBColumn;
    View1XG: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1XIANH: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
    Procedure KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure View1DDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HXMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1ZXSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XZPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ZXZPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XGPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure InportRecBtnClick(Sender: TObject);
  Private
    { Private declarations }
    procedure CalcByField(Fld:string);  //根据字段计算数据
  Public
    { Public declarations }
    function AllowPrint():Boolean; override;   //是否允许打印
  End;

Var
  FrmFhdEdt: TFrmFhdEdt;

Procedure OpenFHDEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit);

Implementation

Uses
  Sv_Data, MyPublic, Values, SelClient, Sel_DDH, Sel_Tbl;

{$R *.dfm}

Procedure OpenFHDEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit);
Begin
  FrmFhdEdt := TFrmFhdEdt.Create(Application.MainForm);
  FrmFhdEdt.OpenNo := sOpenNo;
  FrmFhdEdt.BllState := aBllState;
  FrmFhdEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmFhdEdt, Application.MainForm);
End;

function TFrmFhdEdt.AllowPrint: Boolean;
var
  QsZT:string;
begin
  QsZT := GetSS(cdsMain,'签审状态');
  Result := SameText('已通过',QsZT);
end;

procedure TFrmFhdEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'申请人',PuserName);
  SampleData(cdsMain,'卖方简称',GetDefaGsmc(True,'简称'));
end;

Procedure TFrmFhdEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '发货单';  //主表名
  DtlTbl := '发货单明细';  //明细表名
  KeyFld := '发货单号';  //主表主键字段名
End;

procedure TFrmFhdEdt.InportRecBtnClick(Sender: TObject);
begin
  inherited;
  //
end;

Procedure TFrmFhdEdt.KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  JC,MC,DZ:String;
Begin
  JC := SelTbl('销售合同','买方简称','','','DISTINCT 买方简称,买方名称');
  If JC = '' Then
    Exit;
  MC := GetFldValue('客户表', '客户名称', '客户简称=' + addYH(JC));
  DZ := GetFldValue('客户表', '客户地址', '客户简称=' + addYH(JC));
  SampleData(cdsMain, '客户简称', JC);
  SampleData(cdsMain, '客户名称', MC);
  SampleData(cdsMain, '收货地址', DZ);
End;

procedure TFrmFhdEdt.KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC,MC,DZ:String;
begin
  inherited;
  JC := VarToStr(DisplayValue);
  MC := GetFldValue('客户表', '客户名称', '客户简称=' + addYH(JC));
  DZ := GetFldValue('客户表', '客户地址', '客户简称=' + addYH(JC));
  SampleData(cdsMain, '客户简称', JC);
  SampleData(cdsMain, '客户名称', MC);
  SampleData(cdsMain, '收货地址', DZ);
end;

Procedure TFrmFhdEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  FreshComboBox(GSJCBox.Properties.Items, '公司名称', '简称');
  FreshComboBox(YwyBox.Properties.Items, '用户表', '姓名');
  View1.CreateDefaultFooter();
End;

procedure TFrmFhdEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

Procedure TFrmFhdEdt.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH: String;
Begin
  Inherited;
  DDH := SelDDH('');
  If DDH = '' Then
    Exit;
  SampleData(cdsDtl, '订单号', DDH);

End;

Procedure TFrmFhdEdt.View1DDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  DDH: String;
Begin
  Inherited;
  DDH := VarToStr(DisplayValue);
  If DDH = '' Then Exit;
  DDH := GetRealDDH(DDH);
  SampleData(cdsDtl, '订单号', DDH);
End;

procedure TFrmFhdEdt.View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='单价';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,3);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.View1HXMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmFhdEdt.View1JEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='金额';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,3);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.View1XGPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
  Fld:string;
begin
  inherited;
  Fld:='箱规';
  ss:=VarToStr(DisplayValue);
  SampleData(cdsDtl,Fld,ss);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.View1XSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,3);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.View1XZPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='箱重';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,3);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.CalcByField(Fld:string);  //根据字段计算数据
var
  vCBM:Double;  //单件体积
  XS:Integer;
begin
  if Fld='装箱数量' then begin
    if GetFF(cdsDtl,'箱数')*GetFF(cdsDtl,'装箱数量')<>0 then begin
      SampleData(cdsDtl,'数量','箱数','装箱数量',0,'*');
    end;
    SampleData(cdsDtl,'总箱重','箱数','箱重',3,'*');
    vCBM:=TranSizeToCBM(Getss(cdsDtl,'箱规'),1);    //根据纸箱尺寸换算成体积
    SampleData(cdsDtl,'体积',GetFF(cdsDtl,'箱数')*vCBM,3);
  end else
  if Fld='箱数' then begin
    if GetFF(cdsDtl,'箱数')*GetFF(cdsDtl,'装箱数量')<>0 then begin
      SampleData(cdsDtl,'数量','箱数','装箱数量',0,'*');
    end;
    SampleData(cdsDtl,'总箱重','箱数','箱重',3,'*');
    vCBM:=TranSizeToCBM(Getss(cdsDtl,'箱规'),1);    //根据纸箱尺寸换算成体积
    SampleData(cdsDtl,'体积',GetFF(cdsDtl,'箱数')*vCBM,3);
  end else
  if Fld='箱重' then begin
    SampleData(cdsDtl,'总箱重','箱数','箱重',3,'*');
  end else
  if Fld='数量' then begin
    if GetFF(cdsDtl,'装箱数量')<>0 then begin
      XS:=Ceil(GetFF(cdsDtl,'数量')/GetFF(cdsDtl,'装箱数量'));  //箱数,向上取整
      SampleData(cdsDtl,'箱数',XS,0);
      SampleData(cdsDtl,'总箱重','箱数','箱重',3,'*');
      vCBM:=TranSizeToCBM(Getss(cdsDtl,'箱规'),1);    //根据纸箱尺寸换算成体积
      SampleData(cdsDtl,'体积',GetFF(cdsDtl,'箱数')*vCBM,3);
    end;
    SampleData(cdsDtl,'金额','数量','单价',2,'*');
  end else
  if Fld='单价' then begin
    SampleData(cdsDtl,'金额','数量','单价',2,'*');
  end else
  if Fld='金额' then begin
    SampleData(cdsDtl,'单价','金额','数量',2,'/');
  end else
  if Fld='箱规' then begin
    vCBM:=TranSizeToCBM(Getss(cdsDtl,'箱规'),1);    //根据纸箱尺寸换算成体积
    SampleData(cdsDtl,'体积',GetFF(cdsDtl,'箱数')*vCBM,3);
  end;
end;

procedure TFrmFhdEdt.View1ZXSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='装箱数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,3);
  CalcByField(Fld);  //根据字段计算数据
end;

procedure TFrmFhdEdt.View1ZXZPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='总箱重';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,3);
  CalcByField(Fld);  //根据字段计算数据
end;

End.

