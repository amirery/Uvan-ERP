Unit CGJGHT_Edt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, DB, ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxGraphics, cxDropDownEdit, cxDBEdit, cxCalendar, cxMemo, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxCurrencyEdit, Menus, StdActns, ActnList,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxImage, RM_dset, RM_dbset, TypePublic,
  cxBlobEdit, Grids, DBGrids, Sign_RSFrame;

Type
  TFrmCGJGHTEdt = Class(TFrmBaseEdt)
    PnlTop: TAutoPanel;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label3: TLabel;
    GFJCBox: TcxDBButtonEdit;
    Label4: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label7: TLabel;
    XFJCBox: TcxDBComboBox;
    Label8: TLabel;
    XFDBBox: TcxDBComboBox;
    PnlMx: TAutoPanel;
    AutoPanel3: TAutoPanel;
    GroupBox1: TGroupBox;
    TKMemo: TcxDBMemo;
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
    View1PM: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1HSDJ: TcxGridDBColumn;
    View1HSJE: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    PopupMenu1: TPopupMenu;
    X1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    A1: TMenuItem;
    U1: TMenuItem;
    D1: TMenuItem;
    N1: TMenuItem;
    LoadTKMainMnu: TMenuItem;
    SaveTKMnu: TMenuItem;
    N2: TMenuItem;
    F1: TMenuItem;
    FontDialog1: TFontDialog;
    Label9: TLabel;
    JHRQBox: TcxDBDateEdit;
    Label10: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label11: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label12: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    LblHtLx: TLabel;
    htLxBox: TcxDBComboBox;
    View1WXCC: TcxGridDBColumn;
    View1HXTP: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Splitter1: TSplitter;
    Label14: TLabel;
    FlashTimer: TTimer;
    LoadTkMnu: TMenuItem;
    SetGridBtn: TSpeedButton;
    N3: TMenuItem;
    SetViewMnu: TMenuItem;
    N5: TMenuItem;
    SaveViewMnu: TMenuItem;
    LoadViewMnu: TMenuItem;
    StopBatchMnu: TMenuItem;
    cdsPics: TADOQuery;
    RMPics: TRMDBDataSet;
    cdsHXMX: TADOQuery;
    dsHXMX: TDataSource;
    RMHXMX: TRMDBDataSet;
    View1JJFS: TcxGridDBColumn;
    InportRecBtn: TSpeedButton;
    View1TPSL: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1RKSL: TcxGridDBColumn;
    View1SH: TcxGridDBColumn;
    View1SHL: TcxGridDBColumn;
    View1YGSHL: TcxGridDBColumn;
    View1PBSL: TcxGridDBColumn;
    View1DJHL: TcxGridDBColumn;
    Label13: TLabel;
    GCPOHBox: TcxDBTextEdit;
    View1GX: TcxGridDBColumn;
    View1GYLSH: TcxGridDBColumn;
    View1JGLX: TcxGridDBColumn;
    PMJXbox: TcxDBTextEdit;
    Label15: TLabel;
    BBBox: TcxDBComboBox;
    Procedure FormCreate(Sender: TObject);
    Procedure AppRecBtnClick(Sender: TObject);
    Procedure DelRecBtnClick(Sender: TObject);
    Procedure SortRecBtnClick(Sender: TObject);
    Procedure View1SLPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure View1HSDJPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure FormShow(Sender: TObject);
    Procedure GFJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure GFJCBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure XFJCBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure SaveTKMnuClick(Sender: TObject);
    Procedure F1Click(Sender: TObject);
    Procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure DDHBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure View1GetCellHeight(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem; ACellViewInfo: TcxGridTableDataCellViewInfo; Var AHeight: Integer);
    Procedure View1PMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure cdsMainAfterOpen(DataSet: TDataSet);
    Procedure htLxBoxPropertiesCloseUp(Sender: TObject);
    Procedure htLxBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure FlashTimerTimer(Sender: TObject);
    Procedure htLxBoxEnter(Sender: TObject);
    Procedure LoadTkMnuClick(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure GroupBox1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure cdsMainNewRecord(DataSet: TDataSet);
    Procedure SetGridBtnClick(Sender: TObject);
    Procedure SetViewMnuClick(Sender: TObject);
    Procedure SaveViewMnuClick(Sender: TObject);
    Procedure LoadViewMnuClick(Sender: TObject);
    Procedure StopBatchMnuClick(Sender: TObject);
    Procedure POPMustInPutPopup(Sender: TObject);
    Procedure View1XHHeaderClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; Var AHandled: Boolean);
    Procedure UpRecBtnClick(Sender: TObject);
    Procedure DnRecBtnClick(Sender: TObject);
    Procedure cdsDtlNewRecord(DataSet: TDataSet);
    Procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; Var AAllow: Boolean);
    Procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
    Procedure View1YGSHLPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure SaveBtnClick(Sender: TObject);
    procedure InportRecBtnClick(Sender: TObject);
    procedure QSBtnClick(Sender: TObject);
    procedure BBBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure View1HSJEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  Private
    { Private declarations }
    FHtlx: String;
    FCpmcLst: TStrings;  //明细产品名称列表
    FStopBatch: Boolean;
    Procedure SetHtlx(Const Value: String);
    Procedure UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
    Procedure GetXfInfo(sTxt: String = ''); //根据中文名称获取本公司的资料
    Procedure LoadDefaultData(Cate: String;Force:Boolean=False);  //装载默认内容
    Procedure SaveAsDefaultData; //保存为默认内容
    Procedure CreateTKMenu;  //创建条款菜单
    Procedure SetColumnHeaderClick; Virtual;   //设置列标题点击事件
    Procedure PrepareHxmxData;   //准备花型明细的数据
    Procedure JMPriceAmount;   //加密单价金额显示
    Procedure ApplyHtlxMxFld(sHTLX: String);   //应用合同类型配置的明细字段列表与顺序

    Procedure SelDtlMxFromMLJH(DDH: String);  //从面料计划中导入明细数据
    Procedure SelDtlMxFromFLJH(DDH: String);  //从辅料计划中导入明细数据
    Procedure SelDtlMxFromSCCDD(DDH: String);  //从生产传递单中导入明细数据
    Procedure SelDtlMxFromWXHT(DDH: String);  //从外销合同中导入明细数据
    Procedure SetOpenNoByDDH(DDH: String); //根据订单号生成合同号
  Public
    { Public declarations }
    DefHTCate: String;  //默认的合同大类
    MustJMPrice: Boolean;  //单价金额是否必须加密

    procedure FreshWBSymbol(wbbb:string='');  //刷新外币符号

    Procedure BeforeReWriteDtlKey; Override;   //在重写明细主键前执行的事务
    Procedure OnReWriteDtlKey; Override;   //在重写明细主键时执行的事务
    Procedure AfterReWriteDtlKey; Override;  //在重写明细主键后执行的事务

    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
    Procedure OnMxChangeFldValue(Fld: String); Override;  //当明细改变字段的值时,执行的事件
    Procedure OpenData(sOpenNo: String); Override;   //打开数据
    Property HtLx: String Read FHtlx Write SetHtlx;
  End;

Var
  FrmCGJGHTEdt: TFrmCGJGHTEdt;

Procedure OpenCGJGHTEdt(HTCate: String; sOpenNo: String; ALinkTbl: TDataSet = Nil;
               aBllState: TBllState = btEdit;sExTaskID:string='');

procedure UpdateDDHcgjhrq(DDH:string);  //更新订单号的采购交货日期


Implementation

Uses
  Sv_Data, Values, MyPublic, SelClient, Sel_Tbl, Sel_CommTbl, Set_Color,
  MxEditGrid_Set, PreviewForm, Pic_Stretch, View_Pic, Show_Error, Product_New,
  ShowMemou, Sel_DDH, QsTxt, Sign_unit;

{$R *.dfm}

Procedure OpenCGJGHTEdt(HTCate: String; sOpenNo: String; ALinkTbl: TDataSet = Nil;
          aBllState: TBllState = btEdit;sExTaskID:string='');
Begin
  if HTCate='' then begin
    HTCate := GetFldValue('采购加工合同','合同类型','合同号='+addYH(sOpenNo));
  end;
  FrmCGJGHTEdt := TFrmCGJGHTEdt.Create(Application.MainForm);
  FrmCGJGHTEdt.DefHTCate := HTCate;
  FrmCGJGHTEdt.BllName := GetBllNameByHtCate(HTCate);  //根据合同类型返回单据名称  --采购加工合同
  FrmCGJGHTEdt.OpenNo := sOpenNo;
  FrmCGJGHTEdt.BllState := aBllState;
  FrmCGJGHTEdt.LinkTbl := ALinkTbl;
  FrmCGJGHTEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmCGJGHTEdt, Application.MainForm);
End;

procedure UpdateDDHcgjhrq(DDH:string);  //更新订单号的采购交货日期
var
  Qry:TADOQuery;
  sJQ,sLX,sRQ:string;
begin
  if Trim(DDH)='' then Exit;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT 合同类型,MAX(交货日期) as 交货日期 FROM 采购加工合同 ');
    Qry.SQL.Add('WHERE 订单号='+addYH(DDH));
    Qry.SQL.Add('GROUP BY 合同类型 ');
    Qry.SQL.Add('ORDER BY 交货日期 ');
    Qry.Open;
    sJQ:='';
    Qry.First;
    while not Qry.Eof do begin
      sLX:=GetSS(Qry,'合同类型');
      sRQ:=FormatDateTime('m/d',GetDD(Qry,'交货日期'));
      if sJQ>'' then sJQ:=sJQ+' ';
      sJQ:=sJQ+Format('%s-%s',[sLX,sRQ]);
      Qry.Next;
    end;
    Qry.Close;
    if sJQ>'' then begin
      DSQL.Clear;
      DSQL.Add('UPDATE 订单号表 SET 面料情况='+addYH(sJQ));
      DSQL.Add('WHERE 订单号='+addYH(DDH));
      RunSQL(DSQL);
      SaveDaily(Format('更新订单"%s"面料情况:%s',[DDH,sJQ]));
    end;
  finally
    Qry.Free;
  end;
end;

Procedure TFrmCGJGHTEdt.ApplyHtlxMxFld(sHTLX: String);   //应用合同类型配置的明细字段列表与顺序
Var
  sFldList, sFld: String;
  Idx, Col: Integer;
  Clm: TcxGridDBColumn;
Begin
  If Trim(sHTLX) = '' Then
    Exit;
  sFldList := GetFldValue('F_采购加工合同类型', '采购明细编辑字段', '合同类型=' + addYH(sHTLX));
  If sFldList = '' Then
    Exit;
  DSQL.Clear;
  SetStrToList(sFldList, DSQL, ',');
  If DSQL.Count = 0 Then
    Exit;
  Col := 0;
  For Idx := 0 To DSQL.Count - 1 Do Begin
    sFld := DSQL.Strings[Idx];
    If sFld = '' Then
      Continue;
    Clm := View1.GetColumnByFieldName(sFld);
    If Clm = nil Then Begin
      Clm := View1.CreateColumnForFieldName(sFld);
    End;
    Clm.Index := Col;
    Clm.Visible := True;
    inc(Col);
  End;
End;

Procedure TFrmCGJGHTEdt.AppRecBtnClick(Sender: TObject);
Var
  Dt: TDataSet;
Begin
//  inherited;
  If cxGrid1.ActiveView = nil Then
    Raise Exception.Create('cxGrid1.ActiveView is NULL');
  If Not (cxGrid1.ActiveView Is TcxGridDBTableView) Then
    Raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  If Assigned(Dt) = False Then
    Raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  If Dt.Active = False Then
    Exit;

  If Dt.Active Then
    Dt.Append;
  If Dt.State In [dsInsert, dsEdit] Then
    Dt.Post;
End;

Procedure TFrmCGJGHTEdt.cdsDtlNewRecord(DataSet: TDataSet);
Begin
  Inherited;
  SampleData(cdsDtl, '计价方式', '按数量');
  SampleData(cdsDtl, '单件耗料', 1);
End;

Procedure TFrmCGJGHTEdt.cdsMainAfterOpen(DataSet: TDataSet);
Begin
  Inherited;
  HtLx := GetSS(cdsMain, '合同类型');
  FreshWBSymbol(); //刷新外币符号
End;

procedure TFrmCGJGHTEdt.cdsMainBeforePost(DataSet: TDataSet);
var
  BB:string;
begin
  inherited;
  BB:=GetSS(cdsMain,'币别');
  if BB='' then begin
    SampleData(cdsMain,'币别','RMB');
  end;
end;

Procedure TFrmCGJGHTEdt.cdsMainNewRecord(DataSet: TDataSet);
Var
  sCity: String;
Begin
  Inherited;
  sCity := GetDefaGsmc(True, '城市标识码');
  SampleData(cdsMain, '签订地址', sCity);
  SampleData(cdsMain, '币别', 'RMB');
End;

Procedure TFrmCGJGHTEdt.CreateTKMenu;  //创建条款菜单
Var
  Qry: TADOQuery;
  Mnu: TMenuItem;
  Lx: String;
Begin
  Qry := TADOQuery.Create(Self);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select 合同类型 From F_采购加工合同类型 ');
    Qry.SQL.Add('Order By 编号 ');
    Qry.Open;
    LoadTKMainMnu.Clear;
    Qry.First;
    While Not Qry.Eof Do Begin
      Lx := GetSS(Qry, '合同类型');
      Mnu := TMenuItem.Create(LoadTKMainMnu);
      Mnu.Caption := Lx + '-合同条款';
      Mnu.Hint := Lx;
      Mnu.OnClick := LoadTkMnuClick;
      Mnu.Visible := True;
      LoadTKMainMnu.Add(Mnu);
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH: String;
Begin
  Inherited;
  if TcxDBButtonEdit(Sender).Properties.ReadOnly then Exit;   //如果只读
  
  DDH := SelDDH('');
  If DDH = '' Then
    Exit;
  SampleData(cdsMain, '订单号', DDH);
  SetOpenNoByDDH(DDH); //根据订单号生成合同号
  if SameText('辅料',DefHTCate)=True then begin
    InportRecBtn.Click;
  end;
End;

Procedure TFrmCGJGHTEdt.DDHBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  DDH: String;
Begin
  Inherited;
  DDH := VarToStr(DisplayValue);
  If DDH = '' Then
    exit;
  DDH := GetRealDDH(DDH);
  If FldValueExist('订单号表', '订单号', DDH) = False Then Begin
    MessageError(Format('订单号 %s 不存在!', [DDH]));
  End;
  SampleData(cdsMain, '订单号', DDH);
  SetOpenNoByDDH(DDH); //根据订单号生成合同号
End;

Procedure TFrmCGJGHTEdt.DelRecBtnClick(Sender: TObject);
Var
  Dt: TDataSet;
Begin
//  inherited;
  If cxGrid1.ActiveView = nil Then
    Raise Exception.Create('cxGrid1.ActiveView is NULL');
  If Not (cxGrid1.ActiveView Is TcxGridDBTableView) Then
    Raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  If Assigned(Dt) = False Then
    Raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  If Dt.Active = False Then
    Exit;
  If Dt.Active And Not (Dt.IsEmpty) Then
    Dt.Delete;
End;

Procedure TFrmCGJGHTEdt.DnRecBtnClick(Sender: TObject);
Var
  Dt: TDataSet;
Begin
//  inherited;
  If cxGrid1.ActiveView = nil Then
    Raise Exception.Create('cxGrid1.ActiveView is NULL');
  If Not (cxGrid1.ActiveView Is TcxGridDBTableView) Then
    Raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  If Assigned(Dt) = False Then
    Raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  If Dt.Active = False Then
    Exit;
  MoveDnRecord(Dt As TCustomADODataSet);
End;

Procedure TFrmCGJGHTEdt.F1Click(Sender: TObject);
Begin
  Inherited;
  FontDialog1.Font.Assign(TKMemo.Style.Font);
  If FontDialog1.Execute Then Begin
    TKMemo.Style.Font.Assign(FontDialog1.Font);
    Set_Prop('面料合同字体', FontDialog1.Font.Name);
    Set_Prop('面料合同字号', IntToStr(FontDialog1.Font.Size));
  End;
End;

Procedure TFrmCGJGHTEdt.FlashTimerTimer(Sender: TObject);
Begin
  Inherited;
  If HtLxBox.Text <> '' Then
    FlashTimer.Enabled := False;
  If (FlashTimer.Tag Mod 2) = 0 Then Begin
    HtLxBox.Style.BorderStyle := ebsNone;
    LblHtLx.Font.Color := clBlue;
  End
  Else Begin
    HtLxBox.Style.BorderStyle := ebsUltraFlat;
    LblHtLx.Font.Color := clBlack;
  End;
  FlashTimer.Tag := FlashTimer.Tag + 1;
End;

Procedure TFrmCGJGHTEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
//  SetLength(AdvDataSet,1);
//  AdvDataSet[0] := cdsFLMX;

  FCpmcLst := TStringList.Create;
  MainTbl := '采购加工合同';  //主表名
  DtlTbl := '采购加工合同明细';  //明细表名
  KeyFld := '合同号';  //主表主键字段名
End;

Procedure TFrmCGJGHTEdt.FormDestroy(Sender: TObject);
Begin
  FCpmcLst.Free;
  SaveMxGridView(stCGJGHT, HtLx, View1);  //加载表格格式
  Inherited;
End;

Procedure TFrmCGJGHTEdt.FormShow(Sender: TObject);
Var
  sCond: String;
Begin
  Inherited;
  sCond := '合同大类=' + ADDYH(DefHTCate);
  If DefHTCate = '' Then
    sCond := '';

  FreshComboBox(XFJCBox, '公司名称', '简称');
  FreshComboBox(XFDBBox, '用户表', '姓名');
  FreshComboBox(htLxBox, 'F_采购加工合同类型', '合同类型', sCond, 'Order By 编号');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items, 'F_数量单位', '数量单位');
  FreshComboBox(bbBox, 'F_外币汇率表', '简写');
End;

procedure TFrmCGJGHTEdt.FreshWBSymbol(wbbb: string);    //刷新外币符号
var
  Symbol:String;
begin
  if (wbbb='') and cdsMain.Active then begin
    wbbb := GetSS(cdsMain,'币别');
  end;
  if wbbb='' then wbbb := 'RMB';
  Symbol := GetFldValue('F_外币汇率表','符号','简写='+ADDYH(wbbb));
  if Symbol='' then  Symbol := wbbb;
  TcxCurrencyEditProperties(View1HSDJ.Properties).DisplayFormat := Symbol+'0.0000';  //单价格式
  TcxCurrencyEditProperties(View1HSJE.Properties).DisplayFormat := Symbol+'0.00';  //总金额显示格式
end;

Procedure TFrmCGJGHTEdt.GFJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  if TcxDBButtonEdit(Sender).Properties.ReadOnly then Exit;   //如果只读
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  CID := MySelClient('客户编号', 2, WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  If CID = '' Then
    Exit;
  SampleData(cdsMain, '客户编号', CID);
  UpdateGfInfo(CID); //根据厂家编号更新资料
End;

Procedure TFrmCGJGHTEdt.GFJCBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  Inherited;
  ss := VarToStrDef(DisplayValue, '');
  SampleData(cdsMain, '供方简称', ss);
  UpdateGfInfo(ss); //根据厂家编号更新资料
End;

Procedure TFrmCGJGHTEdt.GroupBox1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Var
  Pt: TPoint;
Begin
  Inherited;
  If TKMemo.Properties.ReadOnly Or (TKMemo.Enabled = False) Then
    Exit;
  If Y > 15 Then
    Exit;

  Pt.X := X + GroupBox1.Left + Self.Left;
  Pt.Y := Y + GroupBox1.Top + Self.Top;
  Pt := ClientToScreen(Pt);
  PopupMenu1.Popup(Pt.X, Pt.Y);
End;

Procedure TFrmCGJGHTEdt.htLxBoxEnter(Sender: TObject);
Begin
  Inherited;
  FlashTimer.Enabled := False;
  HtLxBox.Style.BorderStyle := ebsUltraFlat;
  LblHtLx.Font.Color := clBlack;
End;

Procedure TFrmCGJGHTEdt.htLxBoxPropertiesCloseUp(Sender: TObject);
Var
  sHtLx: String;
Begin
  Inherited;
  sHtLx := htLxBox.Text;
  If SameText(sHtLx, HtLx) = False Then Begin
    HtLx := sHtLx;
//    LoadDefaultData(sHtLx);  //装载对应的合同条款
  End;
End;

Procedure TFrmCGJGHTEdt.htLxBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Begin
  Inherited;
  HtLx := VarToStrDef(DisplayValue, '');
End;

procedure TFrmCGJGHTEdt.InportRecBtnClick(Sender: TObject);
var
  MxSource,BindDDH,KHJC:string;
begin
  inherited;
  MxSource := BillMxDataSource(DefHTCate+'采购合同','');   //单据的商品明细配置的数据源，默认为“生产传递单_定额单”
  if SameText('产品表',MxSource) then Begin
    SelProduct(cdsDtl,True);   //从产品表选择数据
  End else
  if SameText('生产传递单明细View',MxSource) then Begin
    ImportDataFromCTDMXView(cdsDtl);  //从 生产传递单明细 引入数据
  End else
  if SameText('成品入库单明细结余VIEW',MxSource) then Begin
    ImportDataFromCPRKDMXJY(cdsDtl);  //从 成品入库单明细结余VIEW 引入数据
  End else
  if SameText('采购加工合同明细VIEW',MxSource) then Begin
    ImportDataFromJGHTMX(cdsDtl,MxSource);  //从 采购加工合同明细VIEW 引入数据
  End else
  if SameText('销售合同明细VIEW',MxSource) then Begin
    KHJC := GetSS(cdsMain,'买方简称');
    ImportDataFromXSHTMX(cdsDtl,MxSource,KHJC);  //从 销售合同明细VIEW 引入数据
  End else
  if SameText('生产传递单_定额单',MxSource) then Begin
    BindDDH := GetSS(cdsMain,'订单号');
    KHJC    := GetSS(cdsMain,'供方简称');
    ImportDataFromDED(cdsDtl,BindDDH,KHJC);  //从 生产传递单_定额单 引入数据
  End else
  if SameText('生产传递单明细',MxSource) then Begin
    if cdsDtl.FindField('订单号')<>nil then BindDDH := GetSS(cdsDtl,'订单号')
    else if cdsMain.FindField('订单号')<>nil then BindDDH := GetSS(cdsMain,'订单号')
    else BindDDH:='';
    InportFromSCCTD(cdsDtl,True,BindDDH);  //从生产传递单导入数据
  End else begin
    ImportDataFromBillMX(cdsDtl,MxSource);  //从 指定数据源 引入数据
  end;
end;

Procedure TFrmCGJGHTEdt.JMPriceAmount;   //加密单价金额显示
Var
  ClmDJ, ClmJE: TcxGridDBColumn;
  ClmSum: TcxGridDbTableSummaryItem;
Begin
  MustJMPrice := True;
  If cdsMain.Active Then Begin
    If DataCanEdit(Self, GetSS(cdsMain, '业务员名称')) = True Then Begin
      MustJMPrice := False;
    End;
  End;
  If BllState In [btExamine] Then Begin
//    MustJMPrice := False;
  End;
  If IsManager Then
    MustJMPrice := False;
  If Pos('AllowSgDj', PMenu) > 0 Then Begin     //允许查看采购单价权限
    MustJMPrice := False;
  End;

  If MustJMPrice = True Then Begin
    ClmDJ := View1.GetColumnByFieldName('含税单价');
    ClmJE := View1.GetColumnByFieldName('含税金额');
    If Assigned(ClmDJ) Then Begin
      If ClmDJ.Properties Is TcxTextEditProperties Then Begin
        TcxTextEditProperties(ClmDJ.Properties).EchoMode := eemPassword;
        TcxTextEditProperties(ClmDJ.Properties).PasswordChar := '*';
      End
      Else If ClmDJ.Properties Is TcxCurrencyEditProperties Then Begin
        TcxCurrencyEditProperties(ClmDJ.Properties).EchoMode := eemPassword;
        TcxCurrencyEditProperties(ClmDJ.Properties).PasswordChar := '*';
      End;
    End;
    If Assigned(ClmJE) Then Begin
      If ClmJE.Properties Is TcxTextEditProperties Then Begin
        TcxTextEditProperties(ClmJE.Properties).EchoMode := eemPassword;
        TcxTextEditProperties(ClmJE.Properties).PasswordChar := '*';
      End
      Else If ClmJE.Properties Is TcxCurrencyEditProperties Then Begin
        TcxCurrencyEditProperties(ClmJE.Properties).EchoMode := eemPassword;
        TcxCurrencyEditProperties(ClmJE.Properties).PasswordChar := '*';
      End;
    End;
    ClmSum := View1.GetFooterSumItem('含税金额', skSum);
    If Assigned(ClmSum) Then Begin
      ClmSum.Format := '********.**';
    End;
  End;
End;

Procedure TFrmCGJGHTEdt.SortRecBtnClick(Sender: TObject);
Var
  Dt: TDataSet;
  Idx, Cnt: Integer;
Begin
//  inherited;
  If cxGrid1.ActiveView = nil Then
    Raise Exception.Create('cxGrid1.ActiveView is NULL');
  If Not (cxGrid1.ActiveView Is TcxGridDBTableView) Then
    Raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  If Assigned(Dt) = False Then
    Raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  If Dt.Active = False Then
    Exit;
  Dt.CheckBrowseMode;
  TcxGridDBTableView(cxGrid1.ActiveView).ApplyDataSetFilterandOrder;
  Dt.First;
  Cnt := Dt.RecordCount;
  For Idx := 1 To Cnt Do Begin
    SampleData(Dt, '序号', LeftWith0(Idx, 4));
    Dt.CheckBrowseMode;
    Dt.Next;
  End;
  Dt.First;
End;

Procedure TFrmCGJGHTEdt.StopBatchMnuClick(Sender: TObject);
Begin
  Inherited;
  FStopBatch := Not FStopBatch;
End;

Procedure TFrmCGJGHTEdt.UpdateGfInfo(DwBH: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where (1=1) ');
  Qry.SQL.Add('  and (ISNULL(删除,0)=0) ');
  Qry.SQL.Add('  and (客户编号=''' + DwBH + ''' Or 客户简称=''' + DwBH + ''')');
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      SampleData(cdsMain, '供方编号', Qry, '客户编号');
      SampleData(cdsMain, '供方简称', Qry, '客户简称');
      SampleData(cdsMain, '供方名称', Qry, '客户名称');
      SampleData(cdsMain, '供方代表人', Qry, '客户联系人');
      SampleData(cdsMain, '供方传真', Qry, '客户传真');
      SampleData(cdsMain, '供方电话', Qry, '客户电话');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.UpRecBtnClick(Sender: TObject);
Var
  Dt: TDataSet;
Begin
//  inherited;
  If cxGrid1.ActiveView = nil Then
    Raise Exception.Create('cxGrid1.ActiveView is NULL');
  If Not (cxGrid1.ActiveView Is TcxGridDBTableView) Then
    Raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  If Assigned(Dt) = False Then
    Raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  If Dt.Active = False Then
    Exit;

  MoveUpRecord(Dt As TCustomADODataSet);
End;

function TFrmCGJGHTEdt.GetNewKeyNo(OthTbl: string): string;
var
  sPY,sNo,oldNO,sLeft:string;
begin
  if OthTbl='' then OthTbl := MainTbl;
  if SameText('ZTEX',DefaDataBase)=True then Begin
    sPY := Copy(SearchPY(OthTbl),1,1);
    sPY := sPY + FormatDateTime('yymm',Date);
    sNo := GetNextMaxNo(OthTbl,KeyFld,sPY,4);
    Result := sNo;
  End else begin
    sPY := 'CG';  //PGSDMBM;  //当前用户所在公司的编码标识
    sPY := sPY + FormatDateTime('yy',Date);
    sNo := GetNextMaxNo(OthTbl,KeyFld,sPY,4);

    if cdsMain.Active then begin
      oldNO := GetSS(cdsMain,KeyFld);
      if Length(oldNO)<5 then oldNO := sNo;
      if Pos('-',oldNO)=0 then oldNO := oldNO+'-';
      sLeft := Copy(oldNO,1,Pos('-',oldNO));
      sNo := GetNextMaxNo(MainTbl,KeyFld,sLeft,1);
    end;
    Result := sNo;
  end;
end;

Procedure TFrmCGJGHTEdt.GetXfInfo(sTxt: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 公司名称';
  Qry.SQL.Add('Where 中文名称=' + AddYH(sTxt));
  Qry.SQL.Add(' or 简称=' + AddYH(sTxt));
  Qry.SQL.Add(' or 英文名称=' + AddYH(sTxt));
  Try
    Qry.Open;
    If Qry.RecordCount = 0 Then Begin
      Qry.Close;
      Qry.SQL.Text := 'Select top 1 * from 公司名称';
      Qry.Open;
    End;
    SampleData(cdsMain, '需方简称', Qry, '简称');
    SampleData(cdsMain, '需方名称', Qry, '中文名称');
    If Trim(cdsMain.FieldByName('需方代表人').AsString) = '' Then
      SampleData(cdsMain, '需方代表人', Qry, '法人代表');
    SampleData(cdsMain, '需方传真', Qry, '传真');
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; Var AHandled: Boolean);
Begin
  Inherited;
  If SameText('花型图片', ACellViewInfo.Item.DataBinding.FilterFieldName) = True Then Begin
    ViewPic(cdsDtl, '花型图片');
  End;
  if MyPos(GetSS(cdsMain,'签审状态'),'已通过,审批中')>0 then begin
    if DataCanEdit(TForm(Self),GetSS(cdsMain,'制单员名称'),PUserName)=False then begin
      MessageError(Format('您无权修改”%s"制单的数据！',[GetSS(cdsMain,'制单员名称')]));
      Exit;
    end;
    if MessageYesCancel('您确认想重新修改当前数据并重新提交吗？')<>mrYes then Exit;
    SetColor(Self,True);
    SampleData(cdsMain,'提交',False);
    SubmitBtn.Enabled := True;
    SubmitBtn.Caption := '提交(&M)';
    SampleData(cdsMain,'签审状态','变更');
    SetQsImgGraphicAndVisible('变更',QsImg);  //设置QsImag的图形和是否可见
    Self.Caption := StringReplace(Self.Caption,'只读','变更',[]);
  end;
End;

Procedure TFrmCGJGHTEdt.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
Var
  JJfs: String;
  Kdx: Integer;
Begin
  Inherited;
  Kdx := View1.GetItemIndex('计价方式');
  If Kdx = -1 Then
    Exit;
  If SameText('含税金额', AViewInfo.Item.DataBinding.FilterFieldName) = True Then Begin
    JJfs := VarToStrDef(AViewInfo.GridRecord.Values[Kdx], '');
    If SameText(JJfs, '按数量') = True Then Begin    //按数量，金额列不允许修改
      ACanvas.Brush.Color := $00EBC4A4;
    End;
  End;
End;

Procedure TFrmCGJGHTEdt.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; Var AAllow: Boolean);
Begin
  Inherited;
  If SameText('含税金额', AItem.DataBinding.FilterFieldName) = True Then Begin
    AAllow := Not SameText('按数量', GetSS(cdsDtl, '计价方式'));
  End;
End;

Procedure TFrmCGJGHTEdt.View1GetCellHeight(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem; ACellViewInfo: TcxGridTableDataCellViewInfo; Var AHeight: Integer);
Begin
  Inherited;
  If View1.GetItemIndex('花型图片') <> -1 Then Begin
    If View1.GetColumnByFieldName('花型图片').Visible = True Then Begin
      AHeight := 40;
    End;
  End;
End;

Procedure TFrmCGJGHTEdt.View1HSDJPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  Inherited;
  Fld := '含税单价';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl, Fld, vv,4);
  If SameText(GetSS(cdsDtl, '计价方式'), '按数量') = True Then Begin
    SampleData(cdsDtl, '含税金额', '数量', '含税单价', 2, '*');
  End;
End;

procedure TFrmCGJGHTEdt.View1HSJEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  Inherited;
  Fld := '含税金额';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl, Fld, vv,4);
  If SameText(GetSS(cdsDtl, '计价方式'), '按数量') OR (GetSS(cdsDtl, '计价方式')='') Then Begin
    SampleData(cdsDtl,'含税单价','含税金额', '数量',4, '/');
  End;
end;

Procedure TFrmCGJGHTEdt.SelDtlMxFromMLJH(DDH: String);  //从面料计划中导入明细数据
Var
  JHH, IDS, sHdr, sDtl: String;
  Qry: TADOQuery;
  Cnt: Integer;
Begin
  ShowError(DDH = '', '请先输入订单号');
  sHdr := '面料计划';
  sDtl := '面料计划明细';
  Cnt := GetRecCount(sHdr, '计划号', '订单号=' + addYH(DDH));
  Case Cnt Of
    0:
      Begin
        MessageError('订单号' + DDH + '在"' + sHdr + '"表中没有数据.');
        Exit;
      End;
    1:
      Begin
        JHH := GetFldValue(sHdr, '计划号', '订单号=' + addYH(DDH));
      End;
  Else
    Begin
      JHH := SelTbl(sHdr, '计划号', '订单号=' + addYH(DDH));
      If JHH = '' Then
        Exit;
    End;
  End;
  IDS := SelCommTbl(sDtl, '计划号=' + addYH(JHH));
  If IDS = '' Then
    Exit;
  IDS := '(' + IDS + ')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Add('Select * From ' + sDtl);
    Qry.SQL.Add('Where ID in ' + IDS);
    Qry.SQL.Add('Order By 计划号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0;
    While Not Qry.Eof Do Begin
      Inc(Cnt);
      If Cnt = 1 Then Begin
        If cdsDtl.RecordCount = 0 Then
          cdsDtl.Append;
      End
      Else Begin
        cdsDtl.Append;
      End;
      CopyRecord(Qry, cdsDtl, '序号;ID');
      If SameText('ZTEX', DefaDataBase) = False Then Begin
        WrtProductInfo(GetSS(cdsDtl, '产品编号'), cdsDtl, True); //写入产品信息
      End;
      SampleData(cdsDtl, 'FromID', Qry, 'ID');
      SampleData(cdsDtl, '数量', Qry, '计划用量');
      If GetFF(Qry, '产品数量') <> 0 Then
        SampleData(cdsDtl, '数量', Qry, '产品数量');

      GetHXPiC(cdsDtl, '花型图片', GetSS(cdsDtl, '花型编号'));  //获取产品的图片
      If cdsDtl.State In [dsInsert, dsEdit] Then
        cdsDtl.Post;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.SelDtlMxFromFLJH(DDH: String);  //从辅料计划中导入明细数据
Var
  JHH, IDS, sHdr, sDtl: String;
  Qry: TADOQuery;
  Cnt: Integer;
Begin
  ShowError(DDH = '', '请先输入订单号');
  sHdr := '辅料计划主表';
  sDtl := '辅料计划明细';
  Cnt := GetRecCount(sHdr, '计划号', '订单号=' + addYH(DDH));
  Case Cnt Of
    0:
      Begin
        MessageError('订单号' + DDH + '在"' + sHdr + '"表中没有数据.');
        Exit;
      End;
    1:
      Begin
        JHH := GetFldValue(sHdr, '计划号', '订单号=' + addYH(DDH));
      End;
  Else
    Begin
      JHH := SelTbl(sHdr, '计划号', '订单号=' + addYH(DDH));
      If JHH = '' Then
        Exit;
    End;
  End;
  IDS := SelCommTbl(sDtl, '计划号=' + addYH(JHH));
  If IDS = '' Then
    Exit;
  IDS := '(' + IDS + ')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Add('Select * From ' + sDtl);
    Qry.SQL.Add('Where ID in ' + IDS);
    Qry.SQL.Add('Order By 计划号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0;
    While Not Qry.Eof Do Begin
      Inc(Cnt);
      If Cnt = 1 Then Begin
        If cdsDtl.RecordCount = 0 Then
          cdsDtl.Append;
      End
      Else Begin
        cdsDtl.Append;
      End;
      CopyRecord(Qry, cdsDtl, '序号;ID');
      If SameText('ZTEX', DefaDataBase) = False Then Begin
        WrtProductInfo(GetSS(cdsDtl, '产品编号'), cdsDtl, True); //写入产品信息
      End;
      SampleData(cdsDtl, 'FromID', Qry, 'ID');
      SampleData(cdsDtl, '数量', Qry, '下单总数量');
      GetHXPiC(cdsDtl, '花型图片', GetSS(cdsDtl, '花型编号'));  //获取产品的图片
      If cdsDtl.State In [dsInsert, dsEdit] Then
        cdsDtl.Post;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.SelDtlMxFromSCCDD(DDH: String);  //从生产传递单中导入明细数据
Var
  JHH, IDS, sHdr, sDtl, Cpbh: String;
  Qry: TADOQuery;
  Cnt: Integer;
Begin
  ShowError(DDH = '', '请先输入订单号');
  sHdr := '生产传递单';
  sDtl := '生产传递单明细';
  Cnt := GetRecCount(sHdr, '生产传递单号', '订单号=' + addYH(DDH));
  Case Cnt Of
    0:
      Begin
        MessageError('订单号' + DDH + '在"' + sHdr + '"表中没有数据.');
        Exit;
      End;
    1:
      Begin
        JHH := GetFldValue(sHdr, '生产传递单号', '订单号=' + addYH(DDH));
      End;
  Else
    Begin
      JHH := SelTbl(sHdr, '生产传递单号', '订单号=' + addYH(DDH));
      If JHH = '' Then
        Exit;
    End;
  End;
  IDS := SelCommTbl(sDtl, '生产传递单号=' + addYH(JHH));
  If IDS = '' Then
    Exit;
  IDS := '(' + IDS + ')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Add('Select * From ' + sDtl);
    Qry.SQL.Add('Where ID in ' + IDS);
    Qry.SQL.Add('Order By 生产传递单号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0;
    While Not Qry.Eof Do Begin
      Inc(Cnt);
      If Cnt = 1 Then Begin
        If cdsDtl.RecordCount = 0 Then
          cdsDtl.Append;
      End
      Else Begin
        cdsDtl.Append;
      End;
      CopyRecord(Qry, cdsDtl, '序号;ID');
      If SameText('ZTEX', DefaDataBase) Then Begin
        SampleData(cdsDtl, '产品名称', Qry, '花型中文名称');
      End
      Else Begin
        Cpbh := GetSS(Qry, '产品编号');
        WrtProductInfo(Cpbh, cdsDtl, True); //写入产品信息
      End;
      SampleData(cdsDtl, '花型编号', Qry, '客户产品编号');
      SampleData(cdsDtl, 'FromID', Qry, 'ID');
      SampleData(cdsDtl, '花型图片', Qry, '花型稿图');
//      GetHXPiC(cdsDtl,'花型图片',GetSS(cdsDtl,'花型编号'));  //获取产品的图片
      If cdsDtl.State In [dsInsert, dsEdit] Then
        cdsDtl.Post;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;

End;

Procedure TFrmCGJGHTEdt.SelDtlMxFromWXHT(DDH: String);
Var
  JHH, IDS, sHdr, sDtl, CpCnName: String;
  Qry: TADOQuery;
  Cnt: Integer;
Begin
  ShowError(DDH = '', '请先输入订单号');
  sHdr := '外销合同';
  sDtl := '外销合同明细';
  Cnt := GetRecCount(sHdr, '合同号', '订单号=' + addYH(DDH));
  Case Cnt Of
    0:
      Begin
        MessageError('订单号' + DDH + '在"' + sHdr + '"表中没有数据.');
        Exit;
      End;
    1:
      Begin
        JHH := GetFldValue(sHdr, '合同号', '订单号=' + addYH(DDH));
      End;
  Else
    Begin
      JHH := SelTbl(sHdr, '合同号', '订单号=' + addYH(DDH));
      If JHH = '' Then
        Exit;
    End;
  End;
  IDS := SelCommTbl(sDtl, '合同号=' + addYH(JHH));
  If IDS = '' Then
    Exit;
  IDS := '(' + IDS + ')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Add('Select * From ' + sDtl);
    Qry.SQL.Add('Where ID in ' + IDS);
    Qry.SQL.Add('Order By 合同号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0;
    While Not Qry.Eof Do Begin
      Inc(Cnt);
      If Cnt = 1 Then Begin
        If cdsDtl.RecordCount = 0 Then
          cdsDtl.Append;
      End
      Else Begin
        cdsDtl.Append;
      End;
      CopyRecord(Qry, cdsDtl, '序号;ID');
      SampleData(cdsDtl, '数量', Qry, '产品数量');
      SampleData(cdsDtl, '产品名称', Qry, '花型中文名称');
      CpCnName := GetFldValue('产品表', '中文名称', '产品编号=' + ADDYH(GetSS(Qry, '产品编号')));    //获取产品中文名称
      SampleData(cdsDtl, '产品名称', CpCnName);

      SampleData(cdsDtl, '花型编号', Qry, '客户产品编号');
      SampleData(cdsDtl, 'FromID', Qry, 'ID');
      SampleData(cdsDtl, '花型图片', Qry, '花型稿图');
//      GetHXPiC(cdsDtl,'花型图片',GetSS(cdsDtl,'花型编号'));  //获取产品的图片
      If cdsDtl.State In [dsInsert, dsEdit] Then
        cdsDtl.Post;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.View1PMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH, FromLx: String;
Begin
  Inherited;
  DDH := Trim(cdsMain.FieldByName('订单号').AsString);
  If DDH = '' Then Begin
    MessageWarning('请先输入订单号');
    Exit;
  End;
  FromLx := GetFldValue('F_采购加工合同类型', '数据来源', '合同类型=' + AddYH(HtLx));
  If FromLx = '' Then
    FromLx := '';  //'面料计划';
  If SameText(FromLx, '生产传递单') = True Then Begin
    SelDtlMxFromSCCDD(DDH);  //从生产传递单中导入明细数据
  End
  Else If SameText(FromLx, '面料计划') = True Then Begin
    SelDtlMxFromMLJH(DDH);  //从面料计划中导入明细数据
  End
  Else If SameText(FromLx, '辅料计划') = True Then Begin
    SelDtlMxFromFLJH(DDH);  //从辅料计划中导入明细数据
  End
  Else If SameText(FromLx, '外销合同') = True Then Begin
    SelDtlMxFromWXHT(DDH);  //从外销合同中导入明细数据
  End
  Else Begin
    SelProduct(cdsDtl, True, False);
  End;
End;

Procedure TFrmCGJGHTEdt.View1SLPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  Inherited;
  Fld := '数量';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl, Fld, vv);
  If SameText(GetSS(cdsDtl, '计价方式'), '按数量') = True Then Begin
    SampleData(cdsDtl, '含税金额', '数量', '含税单价', 2, '*');
  End;
End;

Procedure TFrmCGJGHTEdt.View1XHHeaderClick(Sender: TObject);
Var
  Fld: String;
  ss, Oldss: String;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
Begin
  If CtrlisDown = False Then
    Exit;
  If FStopBatch Then
    Exit; //禁止批量复制
  If (Sender Is TcxGridDBColumn) Then Begin
    Fld := (Sender As TcxGridDBColumn).DataBinding.FieldName;
  End
  Else Begin
    Exit;
  End;
  If SameText('序号', Fld) = True Then
    Exit;
  Grid := (Sender As TcxGridDBColumn).GridView As TcxGridDBTableView;
  Dt := Grid.DataController.DataSet;
  If Not (Assigned(Dt) And Dt.Active) Then
    Exit;
  If Dt.FindField(Fld) = nil Then
    Exit;
  If MessageDlg('此操作将批量填写[' + Fld + '],您确实想批量填写吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes Then
    Exit;
  Mark := Dt.GetBookmark;
  Grid.BeginUpdate;
  Try
    Dt.First;
    Oldss := '';
    dType := Dt.FieldByName(Fld).DataType;
    While Not Dt.Eof Do Begin
      Case dType Of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          Begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            If StrToFloatDef(ss, 0) <> 0 Then Begin
              Oldss := ss;
            End;
            If StrToFloatDef(ss, 0) = 0 Then Begin
              SampleData(Dt, Fld, Oldss);
            End;
          End
      Else
        Begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          If (ss <> '') Then Begin
            Oldss := ss;
          End;
          If (ss = '') Then Begin
            SampleData(Dt, Fld, Oldss);
          End;
        End;
      End;
      If SameText('数量', Fld) = True Then Begin
        If SameText(GetSS(cdsDtl, '计价方式'), '按数量') = True Then Begin
          SampleData(cdsDtl, '含税金额', '数量', '含税单价', 2, '*');
        End;
      End
      Else If SameText('含税单价', Fld) = True Then Begin
        If SameText(GetSS(cdsDtl, '计价方式'), '按数量') = True Then Begin
          SampleData(cdsDtl, '含税金额', '数量', '含税单价', 2, '*');
        End;
      End;
      Dt.Next;
    End;
    If Dt.BookmarkValid(Mark) And (Dt.RecordCount > 0) Then
      Dt.GotoBookmark(Mark)
    Else
      Dt.First;
  Finally
    Grid.EndUpdate;
  End;
End;

Procedure TFrmCGJGHTEdt.View1YGSHLPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  Inherited;
  ss := VarToStr(DisplayValue);

  SampleData(cdsDtl, '预估损耗率', StrToFloatDef(ss, 00));

  SampleData(cdsDtl, '坯布数量', '数量', '预估损耗率', 2);

End;

Procedure TFrmCGJGHTEdt.XFJCBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  Inherited;
  ss := VarToStrDef(DisplayValue, '');
  SampleData(cdsMain, '需方简称', ss);
  GetXfInfo(ss);  //获取其他信息
End;

Procedure TFrmCGJGHTEdt.LoadDefaultData(Cate: String;Force:Boolean=False);
Var
  Qry: TADOQuery;
  TKTxt:string;
Begin
  if (isNew=False) and (Force=False) then begin
    Exit;   //如果不是新合同,并且不是强制更新的话
  end;
  Qry := TADOQuery.Create(nil);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From F_采购加工合同类型 ');
    Qry.SQL.Add('Where 合同类型=' + AddYH(Cate));
    Qry.Open;
    If Qry.IsEmpty = False Then Begin
      TKTxt:=Qry.FieldByName('合同条款').AsString;
      TKTxt:=StringReplace(TKTxt,'[当前日期]',FormatDateTime('yyyy/mm/dd',Date),[rfReplaceAll]);

      SampleData(cdsMain, '合同条款',TKTxt);
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.LoadTkMnuClick(Sender: TObject);
Var
  Cate: String;
Begin
  Inherited;
  Cate := (Sender As TMenuItem).Hint;
  If Cate = '' Then Exit;
  If MessageYesCancel('确实要装载"' + Cate + '"的合同条款吗?') <> mrYes Then Exit;
  LoadDefaultData(Cate,True);
End;

Procedure TFrmCGJGHTEdt.LoadViewMnuClick(Sender: TObject);
Begin
  Inherited;
  If HtLx = '' Then Begin
    MessageConfirmation('请先确定当前合同类型');
    Exit;
  End;
  LoadMxGridView(stCGJGHT, HtLx, View1);
End;

Procedure TFrmCGJGHTEdt.OnMxChangeFldValue(Fld: String);
Begin
  Inherited;
  If SameText('数量', Fld) Then Begin
    If SameText(GetSS(cdsDtl, '计价方式'), '按数量') = True Then Begin
      SampleData(cdsDtl, '含税金额', '数量', '含税单价', 2, '*');
    End;
  End
  Else If SameText('含税单价', Fld) Then Begin
    If SameText(GetSS(cdsDtl, '计价方式'), '按数量') = True Then Begin
      SampleData(cdsDtl, '含税金额', '数量', '含税单价', 2, '*');
    End;
  End;
End;

Procedure TFrmCGJGHTEdt.OpenData(sOpenNo: String);
Var
  sFont, sSize: String;
Begin
  Inherited;
  If isNew Then
    LoadDefaultData('成品面料');
  sFont := Get_Prop('面料合同字体');
  sSize := Get_Prop('面料合同字号');
  If sFont <> '' Then Begin
    TKMemo.Style.Font.Name := sFont;
  End;
  If StrToIntDef(sSize, 0) > 0 Then Begin
    TKMemo.Style.Font.Size := StrToIntDef(sSize, 11);
  End;
  If isNew Then Begin
    FreeAndNil(View1RKSL);
    FreeAndNil(View1SH);
    FreeAndNil(View1SHL);
  End;
End;

Procedure TFrmCGJGHTEdt.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  CreateTKMenu;  //创建条款菜单
  SetColumnHeaderClick;
//  BtnExam.Enabled := (AllowZJLSP or AllowJLSP) and (IsNew=False) ;
//  BtnExam.Visible := (AllowZJLSP or AllowJLSP) and (IsNew=False);
  If isNew Then Begin
    If htLxBox.Properties.Items.Count >= 1 Then Begin
      HtLx := htLxBox.Properties.Items.Strings[0];
      htLxBox.Text := HtLx;
      LoadDefaultData(HtLx);  //装载对应的合同条款
    End;
  End;
  If GetSS(cdsMain, '合同条款') = '' Then Begin
    LoadDefaultData(HtLx);  //装载对应的合同条款
  End;
  If GetSS(cdsMain, '工厂PO号') = '' Then Begin
    SetColor(GCPOHBox, True);
  End;
  SampleData(cdsMain, '合同类型', HTLX);
  //加密单价金额
  JMPriceAmount;   //加密单价金额显示
  Modi:=False;
End;

Procedure TFrmCGJGHTEdt.POPMustInPutPopup(Sender: TObject);
Begin
  Inherited;
  StopBatchMnu.Checked := FStopBatch;
End;

Procedure TFrmCGJGHTEdt.PrepareHxmxData;
Var
  Hxbh: String;
  Mark: TBookmark;
  HxBhLst: TStrings;
  Cnt, FldIdx: Integer;
  Fld1, Fld2, Fld3, Fld4: String;
Begin
  If cdsHXMX.Active Then
    cdsHXMX.Close;
  cdsHXMX.Open;
  Mark := cdsDtl.GetBookmark;
  HxBhLst := TStringList.Create;
  Try
    Cnt := 0;
    cdsDtl.First;
    While Not cdsDtl.Eof Do Begin
      Hxbh := GetSS(cdsDtl, '花型编号');
      If Hxbh = '' Then Begin                 //空白
        cdsDtl.Next;
        Continue;
      End;
      If cdsDtl.FieldByName('花型图片').IsNull Then Begin   //空白
        cdsDtl.Next;
        Continue;
      End;
      If HxBhLst.IndexOf(Hxbh) <> -1 Then Begin //重复
        cdsDtl.Next;
        Continue;
      End;
      Inc(Cnt);
      HxBhLst.Add(Hxbh);
      FldIdx := Cnt Mod 3;
      If FldIdx = 0 Then
        FldIdx := 3;
      If FldIdx = 1 Then
        cdsHXMX.Append;
      Fld1 := '客户产品编号' + Inttostr(FldIdx);
      Fld2 := '花型中文名称' + Inttostr(FldIdx);
      Fld3 := '花型稿图' + Inttostr(FldIdx);
      Fld4 := '图片备注' + Inttostr(FldIdx);
      SampleData(cdsHXMX, Fld1, cdsDtl, '花型编号');
      SampleData(cdsHXMX, Fld2, cdsDtl, '产品名称');
      SampleData(cdsHXMX, Fld3, cdsDtl, '花型图片');
      SampleData(cdsHXMX, Fld4, cdsDtl, '图片备注');
      If cdsHXMX.State In [dsInsert, dsEdit] Then
        cdsHXMX.Post;
      cdsDtl.Next;
    End;
    cdsHXMX.First;
    If cdsDtl.BookmarkValid(Mark) And (cdsDtl.IsEmpty = False) Then Begin
      cdsDtl.GotoBookmark(Mark);
    End
    Else Begin
      cdsDtl.First;
    End;
  Finally
    HxBhLst.Free;
    cdsDtl.FreeBookmark(Mark);
  End;

End;

Procedure TFrmCGJGHTEdt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, DDH, SKey, Cate,sDir, sFile, sTdFile: String;
  yFile,toFile:string;
begin
  If cdsMain.Active = False Then
    Exit;
  If Modi Then
    SaveBtn.Click;
  cdsPics.Open;
  StretchPicMoreToOne(cdsDtl, '花型图片', cdsPics, '花型预览图');

  Cate := DefHTCate;
  if Cate='' then Cate:='面料';
  sDir := ExtractFilePath(ParamStr(0))+'Report\';
  sFile := Format('采购加工合同-%s',[HtLx]);
  if FileExists(sDir+sFile+'.rmf')=False then begin
    sFile := Format('采购加工合同-%s',[Cate]);
    if FileExists(sDir+sFile+'.rmf')=False then begin     //如果不存在,则复制一份标准的合同模板[面料加工]
      sTdFile:= Format('采购加工合同-%s',['面料加工']);
      if FileExists(sDir+sTdFile+'.rmf')=True then begin
        yFile := sDir+ sTdFile+'.rmf';
        toFile:= sDir+ sFile+'.rmf';
        CopyFile(PChar(yFile), PChar(toFile), True);  //直接复制一份文件
      end;
    end;
  end;

  AddPrnTask('采购合同类型', Cate);
  AddPrnTask(MainTbl, OpenNo);
  AddPrnTask('采购合同加密', IIF(MustJMPrice, '加密', '不加密'));
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  SetIni('中文名', cdsDtl.Name, DtlTbl, '');
  vGsMc := '';
  If cdsMain.FindField('本公司名称') <> nil Then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  SKey := MainTbl + '-' + Cate;
  vCap := GetRptList(SKey, sFile);
  if Pos(sFile,vCap)=0 then begin
    vCap := sFile+';'+vCap;
  end;

  PrepareHxmxData;   //准备花型明细的数据
  DDH := GetSS(cdsMain, '订单号');
  ViewReport(Self, vCap, vCap, '', MainTbl, KeyFld, OpenNo, True);
End;

procedure TFrmCGJGHTEdt.QSBtnClick(Sender: TObject);
var
  DDH:string;
begin
  inherited;
  DDH:=GetSS(cdsMain,'订单号');
  UpdateDDHcgjhrq(DDH);  //更新订单号的采购交货日期
end;

Procedure TFrmCGJGHTEdt.SaveAsDefaultData;
Var
  Qry: TADOQuery;
  Cate: String;
Begin
  Cate := GetSS(cdsMain, '合同类型');
  If Cate = '' Then Begin
    MessageError('无法保存,请先确认合同类型!');
    Exit;
  End;
  If MessageYesCancel('确认要将当前的合同条款设置为"' + Cate + '"的默认合同条款吗?') <> mrYes Then
    Exit;
  Qry := TADOQuery.Create(nil);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * from F_采购加工合同类型 ');
    Qry.SQL.Add('Where 合同类型=' + AddYH(Cate));
    Qry.Open;
    If Qry.IsEmpty Then Begin
      Qry.Append;
      SampleData(Qry, '合同类型', Cate);
      Qry.Post;
    End;
    If Not (Qry.State In [dsInsert, dsEdit]) Then
      Qry.Edit;
    SampleData(Qry, '合同条款', cdsMain, '合同条款');
    If Qry.State In [dsInsert, dsEdit] Then
      Qry.Post;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmCGJGHTEdt.SaveBtnClick(Sender: TObject);
Begin
  If GetSS(cdsMain, '合同类型') = '' Then Begin
    MessageError('要保存合同,必须先选择[合同类型]<' + Htlx + '>');
  End;
  If Getss(cdsMain, '品名简述') = '' Then Begin
    cdsDtl.First;
    SampleData(cdsMain, '品名简述', GetSS(cdsDtl, '产品名称'));
  End;
  SaveChangeRecord;  //如果单据状态为“变更”,则存储数据变更记录
  Inherited;
//  ShowMessage(GetSS(cdsMain,'订单号'));
End;

Procedure TFrmCGJGHTEdt.SaveTKMnuClick(Sender: TObject);
Begin
  Inherited;
  SaveAsDefaultData; //保存为默认内容
End;

Procedure TFrmCGJGHTEdt.SaveViewMnuClick(Sender: TObject);
Begin
  Inherited;
  If HtLx = '' Then Begin
    MessageConfirmation('请先确定当前合同类型');
    Exit;
  End;
  SaveMxGridView(stCGJGHT, HtLx, View1);
End;

Procedure TFrmCGJGHTEdt.SetColumnHeaderClick;
Var
  Idx: Integer;
Begin
  For Idx := 0 To View1.ColumnCount - 1 Do Begin
    View1.Columns[Idx].OnHeaderClick := View1XHHeaderClick;
  End;
End;

Procedure TFrmCGJGHTEdt.SetGridBtnClick(Sender: TObject);
Begin
  Inherited;
  SetBillMxGrid(stCGJGHT, HtLx, View1);  //设置合同类型字段显示
End;

Procedure TFrmCGJGHTEdt.SetHtlx(Const Value: String);
Begin
  If Value = '' Then Begin    //如果没定义合同类型,全部不允许操作
    SetColor(Self, False);
    FlashTimer.Enabled := True;
  End
  Else Begin
    If (BllState In [btReadOnly]) Or (DataCanEdit(Self, GetSS(cdsMain, '业务员名称')) = False) Then Begin
      SetColor(Self, False);
    End
    Else Begin
      SetColor(Self, True);
    End;
  End;
  if FHtlx<>Value then begin
    FHtlx := Value;
    LoadMxGridView(stCGJGHT, Value, View1);  //加载表格格式
    ApplyHtlxMxFld(Value);   //应用合同类型配置的明细字段列表与顺序
    View1TPSL.Visible := SameText(Value, '面料加工');
    If View1TPSL.Visible Then
      View1TPSL.Index := View1SL.Index + 1;

    LoadDefaultData(Value);    //加载默认的合同条款
  end;
  ExamTblKeyName := MainTbl + '-' + FHtlx;
End;

Procedure TFrmCGJGHTEdt.SetOpenNoByDDH(DDH: String);  //根据订单号生成合同号
Var
  Qry: TADOQuery;
  Idx: Integer;
  sHth, ThisID: String;
  HthList: TStrings;
Begin
  If (SameText(DefaDataBase, 'YINTEX') = FALSE) And (SameText(DefaDataBase, 'XIESH') = False) Then Begin
    Exit;
  End;
  If isNew = False Then
    Exit;   //如果不是新单,不更改合同号
  HthList := TStringList.Create;
  Qry := TAdoQuery.Create(nil);
  Try
    If cdsMain.Active Then Begin
      ThisID := GetSS(cdsMain, 'ID');
    End
    Else Begin
      ThisID := '0';
    End;
    Qry.Connection := SvData.Adoc;
    Qry.SQL.add('Select 订单号,合同号 From 采购加工合同 ');
    Qry.SQL.add('Where 订单号=' + addYH(DDH));
    Qry.SQL.Add('  and ID<>' + addYH(ThisID));  //排除当前的记录
    Qry.SQL.Add('Order By 合同号 ');
    Qry.Open;
    Qry.First;
    While Not Qry.Eof Do Begin
      HthList.Add(GetSS(Qry, '合同号'));
      Qry.Next;
    End;
    For Idx := 0 To 9999 Do Begin
      If Idx = 0 Then
        sHth := DDH
      Else Begin
        sHth := DDH + '-' + Inttostr(Idx);
      End;
      If HthList.IndexOf(sHth) = -1 Then Begin
        OpenNo := sHth;
        Break;
      End;
    End;
    Qry.Close;
  Finally
    HthList.Free;
    Qry.Free;
  End;

End;

Procedure TFrmCGJGHTEdt.SetViewMnuClick(Sender: TObject);
Begin
  Inherited;
  SetGridBtn.Click;
End;

procedure TFrmCGJGHTEdt.BBBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BB:string;
begin
  BB:=VarToStr(DisplayValue);
  SampleData(cdsMain,'币别',BB);
  FreshWBSymbol(BB); //刷新外币符号
end;

Procedure TFrmCGJGHTEdt.BeforeReWriteDtlKey;
Begin
  Inherited;
  FCpmcLst.Clear;
End;

Procedure TFrmCGJGHTEdt.OnReWriteDtlKey;
Var
  ss: String;
Begin
  Inherited;
  ss := GetSS(cdsDtl, '产品名称');
  If (ss <> '') And (FCpmcLst.IndexOf(ss) = -1) Then Begin
    FCpmcLst.Add(ss);
  End;
End;

Procedure TFrmCGJGHTEdt.AfterReWriteDtlKey;
Var
  allCPMC: String;
Begin
  Inherited;
  If FCpmcLst.Count = 0 Then
    Exit;
  If SameText('ZTEX', DefaDataBase) = True Then Begin
    SetListToStr(allCPMC, FCpmcLst);
    SampleData(cdsMain, '品名简述', allCPMC);
    If cdsMain.State In [dsInsert, dsEdit] Then
      cdsMain.Post;
  End;
End;

End.

