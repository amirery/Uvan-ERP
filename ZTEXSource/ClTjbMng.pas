Unit ClTjbMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Buttons,
  StdCtrls, AutoPnl, ADODB, cxLookAndFeelPainters, cxGridExportLink, cxGridDBTableView, cxButtonEdit;

Type
  TFrmCLtjbMng = Class(TFrmBase)
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    PnlTitle: TAutoPanel;
    PnlTop: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    BtnSee: TSpeedButton;
    BtnExport: TSpeedButton;
    BtnExit: TSpeedButton;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxGrid1: TcxGrid;
    Level1: TcxGridLevel;
    MsgPnl: TAutoPanel;
    OpenTimer: TTimer;
    BtnSave: TSpeedButton;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1CJSL: TcxGridDBColumn;
    View1FRSL: TcxGridDBColumn;
    View1BZSL: TcxGridDBColumn;
    View1DXSL: TcxGridDBColumn;
    BtnAdd: TSpeedButton;
    BtnInsert: TSpeedButton;
    BtnDel: TSpeedButton;
    Procedure BtnSeeClick(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure BtnSaveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDateEdit1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure BtnDelClick(Sender: TObject);
    procedure BtnAddClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure BtnInsertClick(Sender: TObject);
    procedure View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HXPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1GGPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  Private
    { Private declarations }
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);
    Procedure OpenData;  //打开数据
    procedure SetPnlTitleCaption;  //设置标题
  Public
    { Public declarations }
    property Modi:Boolean read FModi write SetModi;
  End;

Var
  FrmCLtjbMng: TFrmCLtjbMng;

procedure OpenCLtjbMng;  //打开产量统计表管理

Implementation

Uses
  Sv_Data, MyPublic, Values, DateUtils, Sel_DDH, Sel_CommTbl;

{$R *.dfm}

procedure OpenCLtjbMng;  //打开产量统计表管理
begin
  FrmCLtjbMng := TFrmCLtjbMng.Create(Application.MainForm);
  ShowMdiForm(FrmCLtjbMng);
end;

procedure TFrmCLtjbMng.BtnAddClick(Sender: TObject);
var
  oldDDH:string;
begin
  inherited;
  oldDDH := GetSS(cdsMain,'订单号');
  cdsMain.Append;
  SampleData(cdsMain,'订单号',oldDDH);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmCLtjbMng.BtnDelClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要删除选择的记录吗？')<>mrYes then Exit;
  View1.Controller.DeleteSelection;
end;

procedure TFrmCLtjbMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCLtjbMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:string;
begin
  sFile := Format('%s %s-%s.xls',[PnlTitle.Caption,FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmCLtjbMng.BtnInsertClick(Sender: TObject);
var
  oldDDH,thisRQ:string;
  ThisXH:Integer;
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  oldDDH := GetSS(cdsMain,'订单号');
  ThisXH := GetII(cdsMain,'项号');
  thisRQ := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',GetDD(cdsMain,'日期'));

  //批量增大项号
  RunSQL('UPDATE 产量统计表 SET 项号=项号+1 WHERE 项号>='+inttostr(ThisXH));
  //插入一条当前新项号
  DSQL.Text := 'INSERT INTO 产量统计表 (uuid,项号,日期,订单号) ';
  DSQL.Add(Format(' VALUES (''%s'',%d,''%s'',''%s'') ',[GetUUID,ThisXH,thisRQ,oldDDH]) );
  RunSQL(DSQL);

  //重新打开数据
  OpenData;  //打开数据
  if cdsMain.Locate('项号',ThisXH,[])=False then cdsMain.First;
  if cxGrid1.CanFocus then cxGrid1.SetFocus;
end;

procedure TFrmCLtjbMng.BtnSaveClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

Procedure TFrmCLtjbMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;  //打开数据
End;

procedure TFrmCLtjbMng.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmCLtjbMng.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmCLtjbMng.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmCLtjbMng.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'更新人',PUserName);
  SampleData(cdsMain,'更新时间',Now,True);
end;

procedure TFrmCLtjbMng.cdsMainNewRecord(DataSet: TDataSet);
var
  MaxXH:Integer;
begin
  inherited;
  MaxXH := GetMaxXHID('产量统计表','项号') + 1;   //获取最大的整数项号
  SampleData(cdsMain,'uuid',GetUUID);
  SampleData(cdsMain,'项号',MaxXH);
  SampleData(cdsMain,'日期',Date,True);
  SampleData(cdsMain,'更新人',PUserName);
  SampleData(cdsMain,'更新时间',Now,True);
end;

procedure TFrmCLtjbMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if cxDateEdit2.Date<cxDateEdit1.Date then begin
    cxDateEdit2.Date := MonEndDay(cxDateEdit1.Date);
  end;
  SetPnlTitleCaption;  //设置标题
  OpenData;  //打开数据
end;

procedure TFrmCLtjbMng.cxDateEdit1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
end;

procedure TFrmCLtjbMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
  OpenData;  //打开数据
end;

procedure TFrmCLtjbMng.cxDateEdit2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
end;

procedure TFrmCLtjbMng.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

Procedure TFrmCLtjbMng.OpenData;  //打开数据
Var
  sCond: String;
Begin
  If cdsMain.Active Then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;  //如果有修改，先保存数据
    cdsMain.Close;
  end;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT * FROM 产量统计表 ');
  cdsMain.SQL.Add('WHERE (1=1) ');
  cdsMain.SQL.Add('  AND CONVERT(VARCHAR(8),日期,112)>=' + addYH(cxDateEdit1.Date));
  cdsMain.SQL.Add('  AND CONVERT(VARCHAR(8),日期,112)<=' + addYH(cxDateEdit2.Date));
  cdsMain.SQL.Add('ORDER BY 项号 ');

  MsgPnl.ShowPnlCenter();
  View1.BeginUpdate;
  Try
    Try
      cdsMain.Open;
    Except
      On E: Exception Do
        ShowADOCError(cdsMain, E);
    End;
  Finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
  End;
End;

Procedure TFrmCLtjbMng.OpenTimerTimer(Sender: TObject);
var
  AllowEdt:Boolean;
Begin
  Inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := MonFirstDay(GoMonth(Date,-2));
  cxDateEdit2.Date := MonEndDay(Date);
  SetPnlTitleCaption;  //设置标题
  View1.LoadGridSet();  //恢复表格格式
  OpenData;  //打开数据

  AllowEdt := HasRight('AllowEdtCLTJB') or isAdmin;  //允许修改产量统计表
  View1.OptionsData.Editing := AllowEdt;  //是否只读
  if AllowEdt=False then begin
    Caption := Caption+' 【只读】';
    BtnAdd.Enabled := AllowEdt;
    BtnInsert.Enabled := AllowEdt;
    BtnDel.Enabled := AllowEdt;
  end;
End;

procedure TFrmCLtjbMng.SetModi(const Value: Boolean);
begin
  if FModi<>Value then begin
    FModi := Value;
  end;
  if (FModi=False) and cdsMain.Active then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  BtnSave.Enabled := FModi;  //设置保存按钮的状态
end;

procedure TFrmCLtjbMng.SetPnlTitleCaption;  //设置标题
var
  sGSMC,Mon1,Mon2,sMon:string;
begin
  sGSMC := GetDefaGsmc(True,'中文名称');
  if sGSMC='' then sGSMC := DefaultCompany;
  Mon1 := IntToStr(MonthOf(cxDateEdit1.Date));
  Mon2 := IntToStr(MonthOf(cxDateEdit2.Date));
  if Mon1=Mon2 then sMon := Format('%s',[Mon1])
  else sMon := Format('%s-%s',[Mon1,Mon2]);
  PnlTitle.Caption := Format('%s %s 月份产量统计表',[sGsMC,sMon]);
end;

procedure TFrmCLtjbMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmCLtjbMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

Procedure TFrmCLtjbMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
Var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
Begin
  If Not (AViewInfo Is TcxGridIndicatorRowItemViewInfo) Then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo As TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  If AIndicatorViewInfo.GridRecord.Selected Then
    AStyle := SvData.styleSelected
  Else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds, ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter, False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1), AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
End;

procedure TFrmCLtjbMng.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmCLtjbMng.View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH:=VarToStr(DisplayValue);
  if DDH='' then Exit;
  DDH := GetRealDDH(DDH);
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmCLtjbMng.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Fld:string;
  Kdx:Integer;
  cjSL:Double;
begin
  inherited;
  Fld := AItem.DataBinding.FilterFieldName;
  if SameText(Fld,'缝纫数量') Or SameText(Fld,'包装数量') or SameText(Fld,'打箱数量') then begin
    Kdx := View1.GetItemIndex('裁剪数量');
    if Kdx=-1 then Exit;
    cjSL := GetFF(cdsMain,'裁剪数量');
    AAllow := cjSL>0;
  end;
end;

procedure TFrmCLtjbMng.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Modi then begin   //切换单元时自动保存数据
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
end;

procedure TFrmCLtjbMng.View1GGPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  ImportDataFromCJKLD(cdsMain);  //从 裁剪开料单明细 引入数据
end;

procedure TFrmCLtjbMng.View1HXPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := GetSS(cdsMain,'订单号');
  if DDH='' then begin
    MessageError('请先输入订单号！');
    Exit;
  end;
  ImportDataFromCJKLD(cdsMain);  //从 裁剪开料单明细 引入数据
end;

End.

