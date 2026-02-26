unit RCKD_Qry_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxGraphics,
  cxButtonEdit, Buttons, cxStyles, cxInplaceContainer, cxVGrid, cxDBVGrid,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxMRUEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, ADODB, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCurrencyEdit, cxCheckBox, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGroupBox, cxRadioGroup, cxGridExportLink, TypePublic,
  cxLookAndFeelPainters;


type
  TFrmRCKDQryEdt = class(TFrmBase)
    PnlTop1: TAutoPanel;
    PnlHdr: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    GCJCBox: TcxComboBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    WGGXBox: TcxComboBox;
    SeeBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    MsgPnl: TAutoPanel;
    OpenTimer: TTimer;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    Label8: TLabel;
    CPGGBox: TcxTextEdit;
    Label9: TLabel;
    MFBox: TcxTextEdit;
    Label10: TLabel;
    YSBox: TcxTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    BZBox: TcxTextEdit;
    lblMain: TLabel;
    ZDBMBox: TcxComboBox;
    cxGridPopupMenu1: TcxGridPopupMenu;
    PrintBtn: TSpeedButton;
    lbl2: TLabel;
    CKMCBox: TcxComboBox;
    RbGrp1: TcxRadioGroup;
    RbGrp2: TcxRadioGroup;
    Label7: TLabel;
    CPBHBox: TcxButtonEdit;
    DDHBox: TcxButtonEdit;
    CPMCBox: TcxTextEdit;
    ExportBtn: TSpeedButton;
    View1FX: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1HP: TcxGridDBColumn;
    View1DJH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1CP: TcxGridDBColumn;
    View1CKM: TcxGridDBColumn;
    View1JCRQ: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GC: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    CPBH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1CC: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1KHH: TcxGridDBColumn;
    View1PS: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1JSSL: TcxGridDBColumn;
    View1JJFS: TcxGridDBColumn;
    View1HSDJ: TcxGridDBColumn;
    View1HSJE: TcxGridDBColumn;
    View1CFQ: TcxGridDBColumn;
    View1ZL: TcxGridDBColumn;
    View1ZX: TcxGridDBColumn;
    View1MT: TcxGridDBColumn;
    View1BZZL: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1TT: TcxGridDBColumn;
    View1BM: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    LLCHK: TcxCheckBox;
    View1QXDDH: TcxGridDBColumn;
    View1CLC: TcxGridDBColumn;
    View1MChi: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    View1KW: TcxGridDBColumn;
    procedure SeeBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View1JSSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HSDJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PrintBtnClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure RbGrp1Click(Sender: TObject);
    procedure RbGrp2Click(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure CPBHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure ExportBtnClick(Sender: TObject);
    procedure View1SLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HSJEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1BZPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure View1KHHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    FModi:Boolean;
    procedure OpenData;  //打开数据
    procedure SetModi(const Value:Boolean);
    procedure FreshTitle;  //刷新标题
  public
    { Public declarations }
    DisOpen:Boolean; //是否禁止打开数据模式
    OpenMode:TRCKOpenMode;  //默认为omAuto
    AutoOpenData:Boolean;
    KeyFld:string;
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmRCKDQryEdt: TFrmRCKDQryEdt;

procedure OpenRCkQryEdit(vOpenMode:TRCKOpenMode=omAuto);  //打开出入库单查询编辑
procedure OpenJCSMx(CPLx,GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,ZDBM:string);  //打开进仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,备注,外型尺寸
procedure OpenCCSMx(CPLx,GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,ZDBM:string);  //打开出仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,备注,外型尺寸
procedure UpdateRCKSLDJJE(cdsMain:TADOQuery;mPnl:TAutoPanel);  //更新入出库数量单价金额
procedure UpdateRCKReMark(cdsMain:TADOQuery;mPnl:TAutoPanel);  //更新入出库明细备注


implementation

uses Sv_Data, Values, MyPublic, DateUtils, RKD_Edit, CKDEdt_Frm,
     SelClient, PrintGrid, Sel_DDH, Product_New;

{$R *.dfm}

procedure OpenRCkQryEdit(vOpenMode:TRCKOpenMode=omAuto);  //打开出入库单查询编辑
begin
  FrmRCKDQryEdt := TFrmRCKDQryEdt.Create(Application);
  FrmRCKDQryEdt.OpenMode := vOpenMode;
  ShowMdiForm(FrmRCKDQryEdt);
end;

procedure OpenJCSMx(CPLx,GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,ZDBM:string);  //打开进仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
begin
  FrmRCKDQryEdt := TFrmRCKDQryEdt.Create(Application);
  With FrmRCKDQryEdt do begin
    DisOpen:=True; //是否禁止打开数据模式
    OpenMode := omJCCX;
    AutoOpenData := True;
    RbGrp2.ItemIndex := 0;  //入库单模式
    WGGXBox.EditValue := GX;
    DDHBox.EditValue := DDH;
    GCJCBox.EditValue := GCJC;
    CPMCBox.EditValue := CPMC;
    CPGGBox.EditValue := CPGG;
    MFBox.EditValue := MF;
    YSBox.EditValue := YS;
    BZBox.EditValue := BZ;
    ZDBMBox.EditValue := ZDBM;
    DisOpen:=False; //是否禁止打开数据模式
  end;
  ShowMdiForm(FrmRCKDQryEdt);
end;

procedure OpenCCSMx(CPLx,GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,ZDBM:string);  //打开出仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
begin
  FrmRCKDQryEdt := TFrmRCKDQryEdt.Create(Application);
  With FrmRCKDQryEdt do begin
    DisOpen:=True; //是否禁止打开数据模式
    OpenMode := omCCCX;
    AutoOpenData := True;
    RbGrp2.ItemIndex := 1;  //出库单模式
    WGGXBox.EditValue := GX;
    DDHBox.EditValue := DDH;
    GCJCBox.EditValue := GCJC;
    CPMCBox.EditValue := CPMC;
    CPGGBox.EditValue := CPGG;
    MFBox.EditValue := MF;
    YSBox.EditValue := YS;
    BZBox.EditValue := BZ;
    ZDBMBox.EditValue := ZDBM;
    DisOpen:=False; //是否禁止打开数据模式
  end;
  ShowMdiForm(FrmRCKDQryEdt);

end;

procedure UpdateRCKSLDJJE(cdsMain:TADOQuery;mPnl:TAutoPanel);  //更新入出库数量单价金额
var
  LX,MxTbl,sID,sSQL:string;
  SL,JSSL,DJ,JE:string;
begin
  LX := GetSS(cdsMain,'类型');
  sID := GetSS(cdsMain,'ID');
  if SameText('',LX) then MxTbl:=''
  else if SameText('CLRK',LX) then MxTbl:='入库单明细'
  else if SameText('CLCK',LX) then MxTbl:='出库单明细'
  else if SameText('CPRK',LX) then MxTbl:='仓库_成品入库单明细'
  else if SameText('CPCK',LX) then MxTbl:='仓库_成品出库单明细'
  else if SameText('BCPRK',LX) then MxTbl:='仓库_半成品入库单明细'
  else if SameText('BCPCK',LX) then MxTbl:='仓库_半成品出库单明细'
  else begin
    MessageError(Format('类型"%s"未知,请检查代码或数据!(方法:更新入出库数量单价金额)',[LX]));
    Exit;
  end;
  SL := FloatToStr(GetFF(cdsMain,'数量'));
  JSSL := FloatToStr(GetFF(cdsMain,'结算数量'));
  DJ := FloatToStr(GetFF(cdsMain,'含税单价'));
  JE := FloatToStr(GetFF(cdsMain,'含税金额'));

  if SL='' then SL:='0';
  if JSSL='' then JSSL:='0';
  if DJ='' then DJ:='0';
  if JE='' then JE:='0';

  sSQL := Format('UPDATE %s SET 数量=%s,结算数量=%s,含税单价=%s,含税金额=%s WHERE ID=%s',[MxTbl,SL,JSSL,DJ,JE,sID]);

  mPnl.ShowPnlCenter('正在更新入出库 数量单价金额,请稍候...');
  try
    RunSQL(sSQL);
  finally
    mPnl.HidePnl;
  end;

end;

procedure UpdateRCKReMark(cdsMain:TADOQuery;mPnl:TAutoPanel);  //更新入出库明细备注
var
  LX,MxTbl,sID,sSQL1:string;
  sKHH,sMemo:string;
begin
  LX := GetSS(cdsMain,'类型');
  sID := GetSS(cdsMain,'ID');
  if SameText('',LX) then MxTbl:=''
  else if SameText('CLRK',LX) then MxTbl:='入库单明细'
  else if SameText('CLCK',LX) then MxTbl:='出库单明细'
  else if SameText('CPRK',LX) then MxTbl:='仓库_成品入库单明细'
  else if SameText('CPCK',LX) then MxTbl:='仓库_成品出库单明细'
  else if SameText('BCPRK',LX) then MxTbl:='仓库_半成品入库单明细'
  else if SameText('BCPCK',LX) then MxTbl:='仓库_半成品出库单明细'
  else begin
    MessageError(Format('类型"%s"未知,请检查代码或数据!(方法:更新入出库数量单价金额)',[LX]));
    Exit;
  end;
  sKHH  := StringReplace(GetSS(cdsMain,'客户产品编号'),'''','`',[rfReplaceAll]);
  sMemo := StringReplace(GetSS(cdsMain,'备注'),'''','`',[rfReplaceAll]);

  sSQL1 := Format('UPDATE %s SET 客户产品编号=''%s'',备注=''%s'' WHERE ID=%s',[MxTbl,sKHH,sMemo,sID]);

  mPnl.ShowPnlCenter('正在更新入出库 明细备注,请稍候...');
  try
    RunSQL(sSQL1);       //更新备注
  finally
    mPnl.HidePnl;
  end;

end;


procedure TFrmRCKDQryEdt.SetModi(const Value: Boolean);
begin
//  saveBtn.Enabled := Value;
  if Value=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmRCKDQryEdt.View1BZPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:string;
  Fld:string;
begin
  inherited;
  Fld:='备注';
  vv:=VarToStr(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  UpdateRCKReMark(cdsMain,MsgPnl);  //更新入出库明细备注
end;

procedure TFrmRCKDQryEdt.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmRCKDQryEdt.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmRCKDQryEdt.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  LX:Double;
begin
  inherited;
  Kdx := View1.GetItemIndex('方向');
  if Kdx<>-1 then begin
    if AViewInfo.Selected=False then begin
      LX := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
      if LX=-1 then begin   //出库记录
        ACanvas.Brush.Color := clLtGray;
        ACanvas.Font.Color := clRed;
      end;
    end;
  end;
end;

procedure TFrmRCKDQryEdt.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

procedure TFrmRCKDQryEdt.View1HSDJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='含税单价';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  SampleData(cdsMain,'含税金额','结算数量','含税单价',2,'*');
  UpdateRCKSLDJJE(cdsMain,MsgPnl);  //更新入出库数量单价金额
end;

procedure TFrmRCKDQryEdt.View1HSJEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='含税金额';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,0);
  SampleData(cdsMain,'含税单价','含税金额','结算数量',4,'/');
  UpdateRCKSLDJJE(cdsMain,MsgPnl);  //更新入出库数量单价金额
end;

procedure TFrmRCKDQryEdt.View1JSSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='结算数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,0);
  SampleData(cdsMain,'含税金额','结算数量','含税单价',2,'*');
  UpdateRCKSLDJJE(cdsMain,MsgPnl);  //更新入出库数量单价金额
end;

procedure TFrmRCKDQryEdt.View1KHHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:string;
  Fld:string;
begin
  inherited;
  Fld:='客户产品编号';
  vv:=VarToStr(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  UpdateRCKReMark(cdsMain,MsgPnl);  //更新入出库明细备注
end;

procedure TFrmRCKDQryEdt.View1SLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,0);
  SampleData(cdsMain,'结算数量',vv,0);
  SampleData(cdsMain,'含税金额','结算数量','含税单价',2,'*');
  UpdateRCKSLDJJE(cdsMain,MsgPnl);  //更新入出库数量单价金额
end;

procedure TFrmRCKDQryEdt.CPBHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  BH:string;
begin
  inherited;
  BH := SelProduct();
  if BH>'' then begin
    CPBHBox.Text := BH;
  end;
end;

procedure TFrmRCKDQryEdt.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH>'' then DDHBox.Text := DDH;
  
end;

procedure TFrmRCKDQryEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmRCKDQryEdt.ExportBtnClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:String;
begin
  sFile := Format('%s.xlsx',[lblMain.Caption]);
  if msgPnl.Visible then msgPnl.Visible := False;
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.FileName := sFile;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmRCKDQryEdt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
//  if Modi then begin
//    Case MessageYesNo('数据已经修改,需要保存数据吗?') of
//      mrYes: saveBtn.Click;
//      mrNo:;
//      mrCancel: CanClose := False;
//    End;
//  end;
end;

procedure TFrmRCKDQryEdt.FormCreate(Sender: TObject);
begin
  inherited;
  OpenMode := omAuto;
end;

procedure TFrmRCKDQryEdt.FreshTitle;   //刷新标题
var
  R1,R2:string;
begin
  if RbGrp1.ItemIndex=-1 then RbGrp1.ItemIndex:=0;
  if RbGrp2.ItemIndex=-1 then RbGrp2.ItemIndex:=0;
  R1 := RbGrp1.Properties.Items[RbGrp1.ItemIndex].Caption;
  R2 := RbGrp2.Properties.Items[RbGrp2.ItemIndex].Caption;
  lblMain.Caption:=Format('%s-%s-编辑查询',[R1,R2]);
end;

procedure TFrmRCKDQryEdt.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  if OpenMode=omAuto then begin
    if DayOf(Date)<=10 then begin
      cxDateEdit1.Date := MonFirstDay(GoMonth(Date,-1));
      cxDateEdit2.Date := MonEndDay(GoMonth(Date,-1));
    end else begin
      cxDateEdit1.Date := MonFirstDay(Date);
      cxDateEdit2.Date := MonEndDay(Date);
    end;
  end;
  View1.LoadGridSet();
  FreshTitle;   //刷新标题
  FreshComboBox(CKMCBox.Properties.Items,'F_仓库列表','仓库名称','','编码');
  FreshComboBox(ZDBMBox.Properties.Items,'入库单','部门名称');
  DisOpen:=False; //是否禁止打开数据模式
  if AutoOpenData then OpenData;
end;

procedure TFrmRCKDQryEdt.PrintBtnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,lblMain.Caption,'');
end;

procedure TFrmRCKDQryEdt.RbGrp1Click(Sender: TObject);
begin
  inherited;
  FreshTitle;   //刷新标题
  OpenData;
end;

procedure TFrmRCKDQryEdt.RbGrp2Click(Sender: TObject);
begin
  inherited;
  FreshTitle;   //刷新标题
  OpenData;
end;

procedure TFrmRCKDQryEdt.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmRCKDQryEdt.OpenData;   //打开数据
begin
  if DisOpen then Exit;
  DSQL.Clear;
  DSQL.Add('AND 货品类型='+addYH(RbGrp1.Properties.Items[RbGrp1.ItemIndex].Caption));
  case RbGrp2.ItemIndex of
    0: DSQL.Add('AND 方向=1');   //入库
    1: DSQL.Add('AND 方向=-1');  //出库
  end;
  if YearOf(cxDateEdit1.Date)>1990 then begin
    DSQL.Add('AND CONVERT(varchar(8),日期,112)>='+addYH(cxDateEdit1.Date)); 
  end;
  if YearOf(cxDateEdit2.Date)>1990 then begin
    DSQL.Add('AND CONVERT(varchar(8),日期,112)<='+addYH(cxDateEdit2.Date));
  end;
  if DDHBox.Text>'' then begin
    DSQL.Add('AND 订单号 Like '+addYH('%'+DDHBox.Text+'%'));
  end;
  if GCJCBox.Text>'' then begin
    DSQL.Add('AND 工厂简称 Like '+addYH('%'+GCJCBox.Text+'%'));
  end;
  if CKMCBox.Text>'' then begin
    DSQL.Add('AND 仓库名称='+addYH(CKMCBox.Text));
  end;
  if CPBHBox.Text>'' then begin
    DSQL.Add('AND 产品编号='+addYH(CPBHBox.Text));
  end;
  if CPMCBox.Text>'' then begin
    DSQL.Add('AND 产品名称 Like '+addYH('%'+CPMCBox.Text+'%'));
  end;
  if CPGGBox.Text>'' then begin
    DSQL.Add('AND 产品规格 Like '+addYH('%'+CPGGBox.Text+'%'));
  end;
  if ZDBMBox.Text>'' then begin
    DSQL.Add('AND 部门名称='+addYH(ZDBMBox.Text));
  end;
  if MFBox.Text>'' then begin
    DSQL.Add('AND 门幅='+addYH(MFBox.Text));
  end;
  if YSBox.Text>'' then begin
    DSQL.Add('AND 颜色 Like '+addYH('%'+YSBox.Text+'%'));
  end;
  if WGGXBox.Text>'' then begin
    DSQL.Add('AND 工序='+addYH(WGGXBox.Text));
  end;
  if BZBox.Text>'' then begin
    DSQL.Add('AND 备注 Like '+addYH('%'+BZBox.Text+'%'));
  end;
  if LLCHK.Checked then begin
    DSQL.Add('AND ISNULL(可领料,0)=1');
  end;

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text := 'SELECT * FROM 入出库单明细VIEW ';
  cdsMain.SQL.Add('WHERE (1=1) ');
  cdsMain.SQL.AddStrings(DSQL);
  cdsMain.SQL.Add('ORDER BY 货品类型,日期,类型 DESC');

  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter();
    try
      cdsMain.Open;
    except on E: Exception do
      ShowADOCError(cdsMain,E);
    end;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
  end;
end;

end.
