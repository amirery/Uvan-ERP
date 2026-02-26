Unit FHJH_Edt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, Sign_RSFrame, cxDropDownEdit, cxDBEdit, cxCalendar, cxCurrencyEdit,
  TypePublic, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox, cxMemo;

Type
  TFrmFHJHEdt = Class(TFrmBaseDtlEdt)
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
    View1SL: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Label5: TLabel;
    YWYBox: TcxDBComboBox;
    View1MF: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    lbl1: TLabel;
    XSLXBox: TcxDBComboBox;
    lbl2: TLabel;
    cxDBMemo1: TcxDBMemo;
    lbl4: TLabel;
    FPHBox: TcxDBButtonEdit;
    lbl3: TLabel;
    RQBox: TcxDBDateEdit;
    lbl5: TLabel;
    FHRQBox: TcxDBDateEdit;
    lbl6: TLabel;
    BBBox: TcxDBComboBox;
    View1ZWMC: TcxGridDBColumn;
    View1KB: TcxGridDBColumn;
    View1HH: TcxGridDBColumn;
    View1TM: TcxGridDBColumn;
    View1DXS: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1XG: TcxGridDBColumn;
    View1DT: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1DGW: TcxGridDBColumn;
    View1GW: TcxGridDBColumn;
    View1DNW: TcxGridDBColumn;
    View1NW: TcxGridDBColumn;
    lbl7: TLabel;
    boxXX: TcxDBComboBox;
    lbl8: TLabel;
    BoxFP: TcxDBComboBox;
    lbl9: TLabel;
    BoxYDZ: TcxDBComboBox;
    View1dwTS: TcxGridDBColumn;
    View1dtSL: TcxGridDBColumn;
    Bevel1: TBevel;
    Label2: TLabel;
    Label6: TLabel;
    YHZTBox: TcxDBComboBox;
    YHRBox: TcxDBComboBox;
    Label8: TLabel;
    YHRQBox: TcxDBDateEdit;
    Label9: TLabel;
    cxDBMemo2: TcxDBMemo;
    View1KHPO: TcxGridDBColumn;
    GridPopMenu: TPopupMenu;
    SKU1: TMenuItem;
    SKU2: TMenuItem;
    SKU3: TMenuItem;
    N1: TMenuItem;
    SKU4: TMenuItem;
    SKU5: TMenuItem;
    SKU6: TMenuItem;
    N2: TMenuItem;
    SKUSet: TMenuItem;
    N3spc: TMenuItem;
    MnuFreshPrice: TMenuItem;
    N3: TMenuItem;
    ExportMnu: TMenuItem;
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
    procedure View1DJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure FPHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure View1DXSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XGPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DTPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1TJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DGWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DNWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1GWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1NWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1dwTSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1dtSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SLDWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveBtnClick(Sender: TObject);
    procedure cxDBMemo1DblClick(Sender: TObject);
    procedure cxDBMemo2DblClick(Sender: TObject);
    procedure SKU1Click(Sender: TObject);
    procedure GridPopMenuPopup(Sender: TObject);
    procedure SKUSetClick(Sender: TObject);
    procedure MnuFreshPriceClick(Sender: TObject);
    procedure ExportMnuClick(Sender: TObject);
  Private
    { Private declarations }
    SkuKBJC,SkuPOJC:string;  //SKU使用客编的客户简称,使用客PO的客户简称

    procedure GetDDHInfo(DDH:string);  //获取订单号相关的信息
  Public
    { Public declarations }
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    function AllowPrint():Boolean; override;   //是否允许打印
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
    procedure OnMxChangeFldValue(Fld:string);  override;  //当明细改变字段的值时,执行的事件
  End;

Var
  FrmFHJHEdt: TFrmFHJHEdt;

Procedure OpenFHJHEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;vSignLv:Integer=1);
function GetXSHTMxCanOutSL(HtmxUUID,ThisID:string):Double;  //获取销售合同明细允许发货申请出货的数量

Implementation

Uses
  Sv_Data, MyPublic, Values, SelClient, Sel_DDH, Sel_Tbl,Sel_CommTbl,CTD_Progress, Set_Color, ShowMemou,
  Sign_unit, Sel_PdtRptType;

{$R *.dfm}

Procedure OpenFHJHEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;vSignLv:integer=1);
Begin
  FrmFHJHEdt := TFrmFHJHEdt.Create(Application.MainForm);
  FrmFHJHEdt.OpenNo := sOpenNo;
  FrmFHJHEdt.BllState := aBllState;
  FrmFHJHEdt.LinkTbl := ALinkTbl;
  FrmFHJHEdt.SignLv:=vSignLv;
  ShowMdiForm(FrmFHJHEdt, Application.MainForm);
End;

function GetXSHTMxCanOutSL(HtmxUUID,ThisID:string):Double;  //获取销售合同明细允许发货计划出货的数量
var
  Qry:TADOQuery;
  canOutSL:Double;
begin              //注：可出数量，可以溢出10%，即1.1倍
  if ThisID='' then ThisID:='0';
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT MX.htmxuuid,MX.数量,FH.出货数量,ISNULL(MX.数量,0)*1.1-ISNULL(FH.出货数量,0) as 可出数量 ');
    Qry.SQL.Add('FROM 内外销合同明细VIEW MX  ');
    Qry.SQL.Add('LEFT JOIN ');
    Qry.SQL.Add('  (SELECT htmxuuid,SUM(ISNULL(数量,0)) AS 出货数量 FROM 发货计划明细 ');
    Qry.SQL.Add('    WHERE  htmxuuid='+addYH(HtmxUUID) );
    Qry.SQL.Add('    AND ID<>'+ThisID );
    Qry.SQL.Add('   GROUP BY htmxuuid) FH ON MX.htmxuuid=FH.htmxuuid ');
    Qry.SQL.Add('WHERE MX.htmxuuid='+addYH(HtmxUUID) );

    try
      Qry.Open;
      canOutSL := GetFF(Qry,'可出数量');
      Result := canOutSL;
      Qry.Close;
    except
      Result:=0;
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

function TFrmFHJHEdt.AllowPrint: Boolean;
var
  QsZT:string;
begin
  QsZT := GetSS(cdsMain,'签审状态');
  Result := SameText('已通过',QsZT);
end;

procedure TFrmFHJHEdt.cdsDtlBeforePost(DataSet: TDataSet);
var
  sXG:string;
  vLen,vWid,vHgt:Integer;
begin
  if cdsDtl.State in [dsInsert] then begin
    sXG:=GetSS(cdsDtl,'箱规');
    if sXG>'' then begin
      TranSizeToCBM(sXG,1,vLen,vWid,vHgt);
      SampleData(cdsDtl,'长',vLen);
      SampleData(cdsDtl,'宽',vWid);
      SampleData(cdsDtl,'高',vHgt);
    end;
  end;
  SampleData(cdsDtl,'金额','数量','单价',2,'*');
//  SampleData(cdsDtl,'箱数','数量','单箱数',1,'/');
  SampleData(cdsDtl,'单条数量','数量','单位条数',0,'*');
  if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
  if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
  if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
end;

procedure TFrmFHJHEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'FHJHuuid',GetUUID);
end;

procedure TFrmFHJHEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'业务员',PuserName);
  SampleData(cdsMain,'所属公司',GetDefaGsmc(True,'简称'));
end;

procedure TFrmFHJHEdt.cxDBMemo1DblClick(Sender: TObject);
begin
  inherited;
  ShowDBMemo(Sender as TcxDBMemo,'备注1',not (Sender as TcxDBMemo).Properties.ReadOnly);
end;

procedure TFrmFHJHEdt.cxDBMemo2DblClick(Sender: TObject);
begin
  inherited;
  ShowDBMemo(Sender as TcxDBMemo,'备注2',not (Sender as TcxDBMemo).Properties.ReadOnly);
end;

procedure TFrmFHJHEdt.ExportMnuClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsDtl,'',TtlLbl.Caption,MsgPnl,View1);
end;

Procedure TFrmFHJHEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '发货计划';  //主表名
  DtlTbl := '发货计划明细';  //明细表名
  KeyFld := '计划号';  //主表主键字段名
End;

procedure TFrmFHJHEdt.FPHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  FPH,Cond:string;
begin
  inherited;
  Cond:='';
  if GetSS(cdsMain,'买方简称')>'' then begin
    Cond:='客户简称='+addYH(GetSS(cdsMain,'买方简称'));
  end;
  FPH:=SelTbl('信用证条款','发票号',Cond,'','发票号,发票日期,客户简称,客户名称,品名简述,制单员名称');
  if FPH='' then Exit;
  SampleData(cdsMain,'发票号',FPH);
end;

procedure TFrmFHJHEdt.GetDDHInfo(DDH: string);   //获取订单号相关的信息
var
  JC,MC:string;
  Qry:TADOQuery;
begin
  JC:=GetFldValue('订单号表','客户简称','订单号='+addYH(DDH));
  MC:=GetFldValue('客户表','客户名称','客户简称='+addYH(JC));
  SampleData(cdsMain,'买方简称',JC);
  SampleData(cdsMain,'买方名称',MC);
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT TOP 2 * FROM 外销合同 WHERE 订单号='+addYH(DDH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,cdsMain,'ID');
      SampleData(cdsMain,'销售类型','外销');
      SampleData(cdsMain,'发货日期',Qry,'装船时间');
      SampleData(cdsMain,'币别',Qry,'外币币别');
      SampleData(cdsMain,'所属公司',Qry,'本公司名称');

    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmFHJHEdt.GridPopMenuPopup(Sender: TObject);
var
  AllowEditJHSKU:Boolean;
begin
  inherited;
  AllowEditJHSKU:=HasRight('AllowEditJHSKU') or DataCanEdit(Self,cdsMain,'发货计划');
  SKU1.Enabled:=AllowEditJHSKU;
  SKU2.Enabled:=AllowEditJHSKU;
  SKU3.Enabled:=AllowEditJHSKU;
  SKU4.Enabled:=AllowEditJHSKU;
  SKU5.Enabled:=AllowEditJHSKU;
  SKU6.Enabled:=AllowEditJHSKU;

  SKUSet.Enabled:=HasRight('AllowEditJHSKU');
end;

Procedure TFrmFHJHEdt.InportRecBtnClick(Sender: TObject);    
Var
  JC,MC,initCond,htmxuuid,sBB,DDH,LX,XX: String;
Begin
  initCond:='';
  JC := GetSS(cdsMain, '买方简称');
  If JC>'' Then Begin
    initCond:=' and 客户简称='+addYH(JC);
  End;
  DDH:=GetSS(cdsDtl,'订单号');
  if DDH>'' then begin
    initCond:=initCond+' and 订单号='+addYH(DDH);
  end;
  InportRecBtn.Hint:=initCond;
  Inherited;
  htmxuuid:='';
  cdsDtl.First;
  while not cdsDtl.Eof do begin
    htmxuuid:=GetSS(cdsDtl,'htmxuuid');
    if htmxuuid>'' then begin
      Break;
    end;
    cdsDtl.Next;
  end;
  cdsDtl.First;

  if (GetSS(cdsMain,'币别')='') and (htmxuuid>'') then begin
    sBB:=GetFldValue('内外销合同明细VIEW','币别','htmxuuid='+addYH(htmxuuid));
    if sBB>'' then begin
      SampleData(cdsMain,'币别',sBB);
    end;
  end;
  if (JC='') and (htmxuuid>'') then begin
    JC:=GetFldValue('内外销合同明细VIEW','客户简称','htmxuuid='+addYH(htmxuuid));
    MC:=GetFldValue('内外销合同明细VIEW','客户名称','htmxuuid='+addYH(htmxuuid));
    if JC>'' then begin
      SampleData(cdsMain,'买方简称',JC);
    end;
    if MC>'' then begin
      SampleData(cdsMain,'买方名称',MC);
    end;
  end;
  LX:=GetSS(cdsMain,'销售类型');
  if (LX='') and (htmxuuid>'') then begin
    LX:=GetFldValue('内外销合同明细VIEW','类型','htmxuuid='+addYH(htmxuuid));
    SampleData(cdsMain,'销售类型',LX);
  end;
  XX:=GetSS(cdsMain,'装箱箱型');
  if (XX='') and (htmxuuid>'') then begin
    XX:=GetFldValue('内外销合同明细VIEW','装箱箱型','htmxuuid='+addYH(htmxuuid));
    SampleData(cdsMain,'装箱箱型',XX);
    XX:=GetFldValue('内外销合同明细VIEW','是否分批装运','htmxuuid='+addYH(htmxuuid));
    SampleData(cdsMain,'是否分批装运',XX);
    XX:=GetFldValue('内外销合同明细VIEW','溢短装','htmxuuid='+addYH(htmxuuid));
    SampleData(cdsMain,'溢短装',XX);
  end;
End;

//Procedure TFrmFHJHEdt.InportRecBtnClick(Sender: TObject);
//Var
//  JC,MC,initCond,htmxuuid,sBB,DDH,LX: String;
//Begin
//  initCond:='';
//  JC := GetSS(cdsMain, '买方简称');
//  If JC>'' Then Begin
//    initCond:=' and 客户简称='+addYH(JC);
//  End;
//  DDH:=GetSS(cdsDtl,'订单号');
//  if DDH>'' then begin
//    initCond:=initCond+' and 订单号='+addYH(DDH);
//  end;
//  InportRecBtn.Hint:=initCond;
//  Inherited;
//  if GetSS(cdsMain,'币别')='' then begin
//    htmxuuid:=GetSS(cdsDtl,'htmxuuid');
//    if htmxuuid>'' then begin
//      sBB:=GetFldValue('内外销合同明细VIEW','币别','htmxuuid='+addYH(htmxuuid));
//      if sBB>'' then begin
//        SampleData(cdsMain,'币别',sBB);
//      end;
//    end;
//  end;
//  if JC='' then begin
//    htmxuuid:=GetSS(cdsDtl,'htmxuuid');
//    if htmxuuid>'' then begin
//      JC:=GetFldValue('内外销合同明细VIEW','客户简称','htmxuuid='+addYH(htmxuuid));
//      MC:=GetFldValue('内外销合同明细VIEW','客户名称','htmxuuid='+addYH(htmxuuid));
//      if JC>'' then begin
//        SampleData(cdsMain,'买方简称',JC);
//      end;
//      if MC>'' then begin
//        SampleData(cdsMain,'买方名称',MC);
//      end;
//    end;
//  end;
//  LX:=GetSS(cdsMain,'销售类型');
//  if LX='' then begin
//    htmxuuid:=GetSS(cdsDtl,'htmxuuid');
//    if htmxuuid>'' then begin
//      LX:=GetFldValue('内外销合同明细VIEW','类型','htmxuuid='+addYH(htmxuuid));
//      SampleData(cdsMain,'销售类型',LX);
//    end;
//  end;
//End;

Procedure TFrmFHJHEdt.KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  JC, MC,GB,BZ: String;
Begin
  JC := MySelClient('客户简称',1);
  MC := GetFldValue('客户表', '客户名称', '客户简称=' + addYH(JC));
  GB := GetFldValue('客户表', '国别', '客户简称=' + addYH(JC));
  BZ := GetFldValue('客户表', '备注', '客户简称=' + addYH(JC));

  SampleData(cdsMain, '买方简称', JC);
  SampleData(cdsMain, '买方名称', MC);
  SampleData(cdsMain, '备注', BZ);
  if SameText(GB,'China') then SampleData(cdsMain, '销售类型', '内销')
  else SampleData(cdsMain, '销售类型', '外销');
End;

procedure TFrmFHJHEdt.KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC,MC,BZ:string;
begin
  inherited;
  JC := VarToStr(DisplayValue);
  if FldValueExist('客户表','客户简称',JC)=False then begin
    ErrorText:=Format('"%s"简称不存在!',[JC]);
    Error:=True;
    Exit;
  end;

  MC := GetFldValue('客户表','客户名称','客户简称='+addYH(JC));
  BZ := GetFldValue('客户表', '备注', '客户简称=' + addYH(JC));
  SampleData(cdsMain,'买方简称',JC);
  SampleData(cdsMain,'买方名称',MC);
  SampleData(cdsMain,'备注',BZ);
end;

procedure TFrmFHJHEdt.MnuFreshPriceClick(Sender: TObject);
var
  ZdyMc,htmxuuid:string;
  vDJ,vOld:Double;
  Cnt:Integer;
begin
  inherited;
  ZdyMc:=GetSS(cdsMain,'制单员名称');
  if ZdyMc='' then ZdyMc:=PuserName;
  if ZdyMc<>PuserName then begin
    MessageError('刷新价格的功能仅允许制单员本人使用!再见.');
    Exit;
  end;
  if MessageYesCancel('确认要重新获取单价吗?')<>mrYes then Exit;

  Cnt:=0;
  cdsDtl.First;
  while not cdsDtl.Eof do begin
    htmxuuid:=GetSS(cdsDtl,'htmxuuid');
    vOld:=GetFF(cdsDtl,'单价');
    if htmxuuid>'' then begin
      vDJ:=GetFldValue('内外销合同明细VIEW','单价','htmxuuid='+addYH(htmxuuid),varDouble);
      if (vDJ<>0) and (vDJ<>vOld) then begin
        SampleData(cdsDtl,'单价',vDJ);
        SampleData(cdsDtl,'金额','数量','单价',2,'*');
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
        Inc(Cnt);
      end;
    end;
    cdsDtl.Next;
  end;
  cdsDtl.First;
  MessageInformation(Format('OK,共更新了 %d 个单价!',[Cnt]));
end;

procedure TFrmFHJHEdt.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  if BllState<>btEdit then Exit;
  if MyPos(PuserName,GetSS(cdsMain,'制单员名称,业务员'),',')>0 then begin
    SetColor(YHZTBox,True);
    SetColor(YHRBox,True);
    SetColor(YHRQBox,True);
    isReadOnly:=False;
  end;

end;

procedure TFrmFHJHEdt.OnMxChangeFldValue(Fld: string);
var
  SL,CanSL,vCBM:Double;        //vCBM:单件体积
  HtmxUUID,thisID,ErrorText,sXG:string;
begin
  inherited;
  if Fld='数量' then begin
    HtmxUUID := GetSS(cdsDtl,'HtmxUUID');
    thisID := GetSS(cdsDtl,'ID');
    if HtmxUUID='' then begin
      ErrorText := '当前数据行商品信息非法，请从内外销合同明细中导入！';
      MessageError(ErrorText);
    end;
    SL:=GetFF(cdsDtl,'数量');
    CanSL := GetXSHTMxCanOutSL(HtmxUUID,ThisID);  //获取销售合同明细允许发货申请出货的数量
    if SL>CanSL then begin
      ErrorText := Format('当前商品目前可出最大数量为%0f,出货数量已达%0f,已超限,请检查！',[CanSL,SL]);
      MessageConfirmation(ErrorText);
    end;
    SampleData(cdsDtl,'数量',SL);
    SampleData(cdsDtl,'金额','数量','单价',2,'*');
    SampleData(cdsDtl,'箱数','数量','单箱数',1,'/');
    SampleData(cdsDtl,'单条数量','数量','单位条数',0,'*');
    if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
    if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
    if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
  end else
  if Fld='单价' then begin
    SampleData(cdsDtl,'金额','数量','单价',2,'*');
  end else
  if Fld='金额' then begin
    SampleData(cdsDtl,'单价','金额','数量',2,'/');
  end else
  if Fld='箱数' then begin
    SampleData(cdsDtl,'单箱数','数量','箱数',0,'/');
    if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
    if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
    if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
  end else
  if Fld='单箱数' then begin
    SampleData(cdsDtl,'箱数','数量','单箱数',1,'/');
    if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
    if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
    if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
  end else
  if Fld='箱规' then begin
    sXG:=Getss(cdsDtl,Fld);
    vCBM:=TranSizeToCBM(sXG,1);    //根据纸箱尺寸换算成体积
    if vCBM>0 then begin
      SampleData(cdsDtl,'单件体积',vCBM);
      SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
    end;
  end else
  if Fld='单件体积' then begin
    SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
  end else
  if Fld='体积' then begin
    SampleData(cdsDtl,'单件体积','体积','箱数',3,'/');
  end else
  if Fld='单件毛重' then begin
    SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
  end else
  if Fld='单件净重' then begin
    SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
  end else
  if Fld='毛重' then begin
    SampleData(cdsDtl,'单件毛重','毛重','箱数',3,'/');
  end else
  if Fld='净重' then begin
    SampleData(cdsDtl,'单件净重','净重','箱数',3,'/');
  end else
  if Fld='单位条数' then begin
    SampleData(cdsDtl,'单条数量','数量','单位条数',0,'*');
  end else
  if Fld='单条数量' then begin
    SampleData(cdsDtl,'单位条数','单条数量','数量',0,'/');
    if GetII(cdsDtl,'单位条数')=0 then begin
      SampleData(cdsDtl,'单位条数',1);
    end;
  end else
  if Fld='数量单位' then begin
     CalcDTdlSL(cdsDtl);  //计算数据集的单条数量
  end;
end;

procedure TFrmFHJHEdt.OnReWriteDtlKey;  //在重写明细主键时执行的事务
var
  SKU,KHJC:string;
begin
  inherited;
  SKU:=GetSS(cdsDtl,'SKU');
  if SKU='' then begin
    if SkuKBJC='' then SkuKBJC:=Get_Prop('SKU使用客编的客户','GT,PG,WS,CARRFOUR');
    if SkuPOJC='' then SkuPOJC:=Get_Prop('SKU使用客PO的客户','RCL');
    KHJC:=GetSS(cdsMain,'买方简称');
    if cdsDtl.FindField('SKU')<>nil then begin
      if MyPos(KHJC,SkuKBJC,',')>0 then begin  //SKU使用客编的客户简称
        SampleData(cdsDtl,'SKU',cdsDtl,'客户产品编号');
      end else
      if MyPos(KHJC,SkuPOJC,',')>0 then begin  //SKU使用客PO的客户简称
        SampleData(cdsDtl,'SKU',cdsDtl,'客户PO号');
      end else begin
        SampleData(cdsDtl,'SKU',cdsDtl,'货号');
      end;
    end;
  end;
end;

Procedure TFrmFHJHEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  FreshComboBox(GSJCBox.Properties.Items, '公司名称', '简称');
  FreshComboBox(YWYBox.Properties.Items, '用户表', '姓名');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items, 'F_数量单位', '数量单位');
  FreshComboBox(BBBox,'F_外币汇率表', '简写');
  YHRBox.Properties.Items.Assign(YWYBox.Properties.Items);
  YHRBox.Properties.Items.Insert(0,'第三方');

  View1.ShowColumnAfterFieldName('货号','产品编号');
//  View1.ShowColumnAfterFieldName('SKU','产品编号');
  View1.ShowColumnAfterFieldName('客户PO号','产品规格');

End;

procedure TFrmFHJHEdt.SaveBtnClick(Sender: TObject);
var
  QsState:string;
begin
  MsgPnl.ShowPnlCenter('正在保存数据，请稍候。。。');
  try
    if BillIsOpenSign(BllName,ClassName) and (GetSS(cdsMain,'业务员')=PUserName) then begin
      MessageConfirmation(Format('业务员确认是“%s"吗？注意，您提交的单据将默认给”%s“审核！',[PuserName,PuserName]));
    end;
    QsState:=GetSS(cdsMain,'签审状态');
    if MyPos(QsState,'已通过',';')>0 then begin
      SaveDataSet(cdsMain);
      Modi:=False;
    end else begin
      inherited;
    end;
    UpdateCtdDCJHProgress(OpenNo);  // 更新传递单中订仓计划的进度
  finally
    MsgPnl.ShowPnlCenter('保存数据，完成。。。');
    MsgPnl.HidePnl(500);
  end;
end;

procedure TFrmFHJHEdt.SKU1Click(Sender: TObject);
var
  Item:TMenuItem;
  sCap,Fld,Sku,sBH:string;
  isAddTo:Boolean;
  Mark:TBookmark;
begin
  inherited;
  Item:=Sender as TMenuItem;
  sCap:=Item.Caption;
  if MessageYesCancel(Format('确认要"%s"吗?',[sCap]))<>mrYes then Exit;
  isAddTo:=Pos('追加',sCap)>0;
  Fld:=Item.Hint;
  if Fld='' then begin
    Fld:=sCap;
    Fld:=StringReplace(Fld,'SKU=','',[rfReplaceAll]);
    Fld:=StringReplace(Fld,'SKU-追加-','',[rfReplaceAll]);
    if Pos('(',Fld)>0 then begin
      Fld:=Copy(Fld,1,Pos('(',Fld)-1);
    end;
  end;
  if cdsDtl.FindField(Fld)=nil then begin
    MessageError(Format('cdsDtl表中未发现字段"%s"!',[Fld]));
    Exit;
  end;
  if cdsDtl.FindField('SKU')=nil then begin
    MessageError(Format('cdsDtl表中未发现字段"%s"!',['SKU']));
    Exit;
  end;

  Mark:=cdsDtl.GetBookmark;
  View1.BeginUpdate;
  try
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      sBH:=Getss(cdsDtl,Fld);
      if (isAddTo=True) and (sBH>'') then begin //如果是追加模式
       Sku:=GetSS(cdsDtl,'SKU');
       if (Sku>'') and (RightStr(Sku,1)<>'/') then Sku:=Sku+'/';
       sBH:=Sku+sBH;
      end;
      SampleData(cdsDtl,'SKU',sBH);
      if cdsDtl.State in [dsInsert,dsEdit] then begin
        cdsDtl.Post;
        SaveBtn.Enabled:=True;
      end;
      cdsDtl.Next;
    end;
    if cdsDtl.BookmarkValid(Mark) and (cdsDtl.IsEmpty=False) then begin
      cdsDtl.GotoBookmark(MArk);
    end else begin
      cdsDtl.First;
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmFHJHEdt.SKUSetClick(Sender: TObject);
var
  SkuKBJC,SkuPOJC:string;  //SKU使用客编的客户简称,使用客PO的客户简称
begin
  inherited;
  SkuKBJC:=Get_Prop('SKU使用客编的客户','GT,PG,WS,CARRFOUR');
  SkuPOJC:=Get_Prop('SKU使用客PO的客户','RCL');
  if InputQuery('SKU使用客编的客户','客户列表:',SkuKBJC)=True then begin
    Set_Prop('SKU使用客编的客户',SkuKBJC);
  end;
  if InputQuery('SKU使用客PO的客户','客户列表:',SkuPOJC)=True then begin
    Set_Prop('SKU使用客PO的客户',SkuPOJC);
  end;
  SkuKBJC:=Get_Prop('SKU使用客编的客户','GT,PG,WS,CARRFOUR');
  SkuPOJC:=Get_Prop('SKU使用客PO的客户','RCL');
end;

procedure TFrmFHJHEdt.View1CHSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SL,CanSL:Double;
  HtmxUUID,thisID:string;
begin
  inherited;
  HtmxUUID := GetSS(cdsDtl,'HtmxUUID');
  thisID := GetSS(cdsDtl,'ID');
  if HtmxUUID='' then begin
    ErrorText := '当前数据行商品信息非法，请从内外销合同明细中导入,(HtmxUUID为空)！';
    MessageConfirmation(ErrorText);
  end;
  SL:=VariantAsNumber(DisplayValue);
  CanSL := GetXSHTMxCanOutSL(HtmxUUID,ThisID);  //获取销售合同明细允许发货申请出货的数量
  if SL>CanSL then begin
    ErrorText := Format('当前商品目前可出最大数量为%0f,出货数量已达%0f,已超限,请检查！',[CanSL,SL]);
    MessageConfirmation(ErrorText);
  end;
  SampleData(cdsDtl,'数量',SL);
  SampleData(cdsDtl,'金额','数量','单价',2,'*');
  SampleData(cdsDtl,'箱数','数量','单箱数',1,'/');
  SampleData(cdsDtl,'单条数量','数量','单位条数',0,'*');
  if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
  if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
  if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
end;

procedure TFrmFHJHEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

Procedure TFrmFHJHEdt.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH: String;
Begin
  Inherited;
  DDH := SelDDH('');
  If DDH = '' Then
    Exit;
  SampleData(cdsDtl, '订单号', DDH);

  if (GetSS(cdsMain,'买方简称')='') OR (GetSS(cdsMain,'买方名称')='') then Begin
    GetDDHInfo(DDH);  //获取订单号相关的信息
  End;
End;

Procedure TFrmFHJHEdt.View1DDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  DDH: String;
Begin
  Inherited;
  DDH := VarToStr(DisplayValue);
  If DDH = '' Then
    Exit;
  DDH := GetRealDDH(DDH);
  SampleData(cdsDtl, '订单号', DDH);
  if (GetSS(cdsMain,'买方简称')='') OR (GetSS(cdsMain,'买方名称')='') then Begin
    GetDDHInfo(DDH);  //获取订单号相关的信息
  End;
End;

procedure TFrmFHJHEdt.View1DGWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='单件毛重';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
end;

procedure TFrmFHJHEdt.View1DJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='单价';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'金额','数量','单价',2,'*');
end;

procedure TFrmFHJHEdt.View1DNWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='单件净重';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
end;

procedure TFrmFHJHEdt.View1DTPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='单件体积';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
end;

procedure TFrmFHJHEdt.View1dtSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,sVV:string;
  dtSL:Integer;
begin
  inherited;
  Fld:='单条数量';
  sVV:=VarToStr(DisplayValue);
  dtSL:=StrToIntDef(sVV,1);
  SampleData(cdsDtl,Fld,dtSL);
  SampleData(cdsDtl,'单位条数','单条数量','数量',0,'/');
  if GetII(cdsDtl,'单位条数')=0 then begin
    SampleData(cdsDtl,'单位条数',1);
  end;
end;

procedure TFrmFHJHEdt.View1dwTSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,sVV:string;
  dwTS:Integer;
begin
  inherited;
  Fld:='单位条数';
  sVV:=VarToStr(DisplayValue);
  dwTS:=StrToIntDef(sVV,1);
  if dwTS<=0 then dwTs:=1;
  SampleData(cdsDtl,Fld,dwTS);
  SampleData(cdsDtl,'单条数量','数量','单位条数',0,'*');
end;

procedure TFrmFHJHEdt.View1DXSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='单箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'箱数','数量','单箱数',1,'/');
  if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
  if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
  if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
end;

procedure TFrmFHJHEdt.View1GWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='毛重';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'单件毛重','毛重','箱数',3,'/');
end;

procedure TFrmFHJHEdt.View1JEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='金额';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'单价','金额','数量',2,'/');
end;

procedure TFrmFHJHEdt.View1NWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='净重';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'单件净重','净重','箱数',3,'/');
end;

procedure TFrmFHJHEdt.View1SLDWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DW:string;
begin
  inherited;
  DW:=VarToStr(DisplayValue);
  SampleData(cdsDtl,'数量单位',DW);
  CalcDTdlSL(cdsDtl);  //计算数据集的单条数量
end;

procedure TFrmFHJHEdt.View1TJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='体积';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'单件体积','体积','箱数',3,'/');
end;

procedure TFrmFHJHEdt.View1XGPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,sXG:string;
  vCBM:Double;  //单件体积
  vLen,vWid,vHgt:Integer;
begin
  inherited;
  Fld:='箱规';
  sXG:=VarToStr(DisplayValue);
  SampleData(cdsDtl,Fld,sXG);
  vCBM:=TranSizeToCBM(sXG,1,vLen,vWid,vHgt);    //根据纸箱尺寸换算成体积
  SampleData(cdsDtl,'长',vLen);
  SampleData(cdsDtl,'宽',vWid);
  SampleData(cdsDtl,'高',vHgt);
  if vCBM>0 then begin
    SampleData(cdsDtl,'单件体积',vCBM);
    SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
  end;
end;

procedure TFrmFHJHEdt.View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'单箱数','数量','箱数',0,'/');
  if Getff(cdsDtl,'单件体积')>0 then SampleData(cdsDtl,'体积','箱数','单件体积',3,'*');
  if Getff(cdsDtl,'单件毛重')>0 then SampleData(cdsDtl,'毛重','箱数','单件毛重',3,'*');
  if Getff(cdsDtl,'单件净重')>0 then SampleData(cdsDtl,'净重','箱数','单件净重',3,'*');
end;

End.

