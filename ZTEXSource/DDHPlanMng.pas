Unit DDHPlanMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Buttons,
  StdCtrls, AutoPnl, ADODB, cxLookAndFeelPainters, cxGridExportLink;

Type
  TFrmDDHPlanMng = Class(TFrmBase)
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
    View1: TcxGridDBBandedTableView;
    Level1: TcxGridLevel;
    MsgPnl: TAutoPanel;
    OpenTimer: TTimer;
    View1LY: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1XDRQ: TcxGridDBBandedColumn;
    View1GCJQ: TcxGridDBBandedColumn;
    View1PSJQ: TcxGridDBBandedColumn;
    View1PBSJ: TcxGridDBBandedColumn;
    View1YRSJ: TcxGridDBBandedColumn;
    View1FRSJ: TcxGridDBBandedColumn;
    View1BZSJ: TcxGridDBBandedColumn;
    View1WCSJ: TcxGridDBBandedColumn;
    View1CJSXSJ: TcxGridDBBandedColumn;
    View1CJWGSJ: TcxGridDBBandedColumn;
    View1FRSXSJ: TcxGridDBBandedColumn;
    View1FRWGSJ: TcxGridDBBandedColumn;
    View1BZSXSJ: TcxGridDBBandedColumn;
    View1BZWGSJ: TcxGridDBBandedColumn;
    View1MEMO: TcxGridDBBandedColumn;
    BtnSave: TSpeedButton;
    View1YWY: TcxGridDBBandedColumn;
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
  FrmDDHPlanMng: TFrmDDHPlanMng;

procedure OpenDDHPlanMng;  //打开生产计划管理

Implementation

Uses
  Sv_Data, MyPublic, Values, DateUtils;

{$R *.dfm}

procedure OpenDDHPlanMng;  //打开生产计划管理
begin
  FrmDDHPlanMng := TFrmDDHPlanMng.Create(Application.MainForm);
  ShowMdiForm(FrmDDHPlanMng);
end;

procedure TFrmDDHPlanMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmDDHPlanMng.BtnExportClick(Sender: TObject);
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

procedure TFrmDDHPlanMng.BtnSaveClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

Procedure TFrmDDHPlanMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;  //打开数据
End;

procedure TFrmDDHPlanMng.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmDDHPlanMng.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmDDHPlanMng.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmDDHPlanMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if cxDateEdit2.Date<cxDateEdit1.Date then begin
    cxDateEdit2.Date := MonEndDay(cxDateEdit1.Date);
  end;
  SetPnlTitleCaption;  //设置标题
  OpenData;  //打开数据
end;

procedure TFrmDDHPlanMng.cxDateEdit1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
end;

procedure TFrmDDHPlanMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
  OpenData;  //打开数据
end;

procedure TFrmDDHPlanMng.cxDateEdit2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
end;

procedure TFrmDDHPlanMng.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

Procedure TFrmDDHPlanMng.OpenData;  //打开数据
Var
  sCond: String;
Begin
  If cdsMain.Active Then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;  //如果有修改，先保存数据
    cdsMain.Close;
  end;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT * FROM 订单号表 ');
  cdsMain.SQL.Add('WHERE (1=1) ');
  cdsMain.SQL.Add('  AND CONVERT(VARCHAR(8),工厂交期,120)>=' + addYH(FormatDatetime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd', cxDateEdit1.Date)));
  cdsMain.SQL.Add('  AND CONVERT(VARCHAR(8),工厂交期,120)<=' + addYH(FormatDatetime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd', cxDateEdit2.Date)));
  cdsMain.SQL.Add('  AND 工厂交期 like ''20%'' ');
  cdsMain.SQL.Add('Order By ISNULL(工厂已完成,0) DESC,订单号 DESC ');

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

Procedure TFrmDDHPlanMng.OpenTimerTimer(Sender: TObject);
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

  AllowEdt := HasRight('AllowEdtDDHPlanDate') or isAdmin;  //允许修改月度生产计划数据
  View1.OptionsData.Editing := AllowEdt;  //是否只读
  if AllowEdt=False then begin
    Caption := Caption+' 【只读】';
  end;
End;

procedure TFrmDDHPlanMng.SetModi(const Value: Boolean);
begin
  if FModi<>Value then begin
    FModi := Value;
  end;
  if (FModi=False) and cdsMain.Active then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  BtnSave.Enabled := FModi;  //设置保存按钮的状态
end;

procedure TFrmDDHPlanMng.SetPnlTitleCaption;  //设置标题
var
  sGSMC,Mon1,Mon2,sMon:string;
begin
  sGSMC := GetDefaGsmc(True,'中文名称');
  if sGSMC='' then sGSMC := DefaultCompany;
  Mon1 := IntToStr(MonthOf(cxDateEdit1.Date));
  Mon2 := IntToStr(MonthOf(cxDateEdit2.Date));
  if Mon1=Mon2 then sMon := Format('%s',[Mon1])
  else sMon := Format('%s-%s',[Mon1,Mon2]);
  PnlTitle.Caption := Format('%s %s 月份生产计划',[sGsMC,sMon]);
end;

procedure TFrmDDHPlanMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmDDHPlanMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

Procedure TFrmDDHPlanMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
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

procedure TFrmDDHPlanMng.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Modi then begin   //切换单元时自动保存数据
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
end;

End.

