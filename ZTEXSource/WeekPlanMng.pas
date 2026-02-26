Unit WeekPlanMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Buttons,
  StdCtrls, AutoPnl, ADODB, cxLookAndFeelPainters, cxGridExportLink, cxGridDBTableView, cxButtonEdit, cxPC, cxSpinEdit;

Type
  TFrmWeekPlanMng = Class(TFrmBase)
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
    BtnAdd: TSpeedButton;
    BtnInsert: TSpeedButton;
    BtnDel: TSpeedButton;
    cxTab1: TcxTabControl;
    BoxYea: TcxSpinEdit;
    Label3: TLabel;
    BoxWk: TcxSpinEdit;
    Label4: TLabel;
    View1: TcxGridDBBandedTableView;
    View1XH: TcxGridDBBandedColumn;
    View1GRP: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1HX: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1RQ: TcxGridDBBandedColumn;
    View1Day1: TcxGridDBBandedColumn;
    View1Day2: TcxGridDBBandedColumn;
    View1Day3: TcxGridDBBandedColumn;
    View1Day4: TcxGridDBBandedColumn;
    View1Day5: TcxGridDBBandedColumn;
    View1Day6: TcxGridDBBandedColumn;
    View1Day7: TcxGridDBBandedColumn;
    View1MEMO: TcxGridDBBandedColumn;
    View1WkHJ: TcxGridDBBandedColumn;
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
    procedure cxTab1Change(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure BoxWkPropertiesChange(Sender: TObject);
    procedure BoxYeaPropertiesChange(Sender: TObject);
  Private
    { Private declarations }
    oldWkNo:Integer;
    oldGxLX:string;
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);
    Procedure OpenData;  //打开数据
    procedure SetPnlTitleCaption;  //设置标题
    Function GxLX():String;  //获取工序类型
    function WkNo():Integer;  //获取第几周
  Public
    { Public declarations }
    property Modi:Boolean read FModi write SetModi;
  End;

Var
  FrmWeekPlanMng: TFrmWeekPlanMng;

procedure OpenWeekPlanMng;  //打开周生产计划

Implementation

Uses
  Sv_Data, MyPublic, Values, DateUtils, Sel_DDH, Sel_CommTbl, Set_Color;

{$R *.dfm}

procedure OpenWeekPlanMng;  //打开周生产计划
begin
  FrmWeekPlanMng := TFrmWeekPlanMng.Create(Application.MainForm);
  ShowMdiForm(FrmWeekPlanMng);
end;

procedure TFrmWeekPlanMng.BoxWkPropertiesChange(Sender: TObject);
var
  Yea,Wk:Integer;
begin
  inherited;
  Yea := BoxYea.Value;
  Wk  := BoxWk.Value;

  cxDateEdit1.Date := StartOfAWeek(Yea,Wk,1);
  cxDateEdit2.Date := StartOfAWeek(Yea,Wk,7);

  OpenData;
end;

procedure TFrmWeekPlanMng.BoxYeaPropertiesChange(Sender: TObject);
var
  Yea,Wk:Integer;
begin
  inherited;
  Yea := BoxYea.Value;
  Wk  := BoxWk.Value;

  cxDateEdit1.Date := StartOfAWeek(Yea,Wk,1);
  cxDateEdit2.Date := StartOfAWeek(Yea,Wk,7);

  OpenData;
end;

procedure TFrmWeekPlanMng.BtnAddClick(Sender: TObject);
var
  oldDDH:string;
begin
  inherited;
  oldDDH := GetSS(cdsMain,'订单号');
  cdsMain.Append;
  SampleData(cdsMain,'订单号',oldDDH);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmWeekPlanMng.BtnDelClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要删除选择的记录吗？')<>mrYes then Exit;
  View1.Controller.DeleteSelection;
end;

procedure TFrmWeekPlanMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmWeekPlanMng.BtnExportClick(Sender: TObject);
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

procedure TFrmWeekPlanMng.BtnInsertClick(Sender: TObject);
var
  oldDDH,aRQ,bRQ:string;
  ThisXH:Integer;
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  oldDDH := GetSS(cdsMain,'订单号');
  ThisXH := GetII(cdsMain,'项号');
  aRQ := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDateEdit1.Date);
  bRQ := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDateEdit2.Date);

  //批量增大项号
  RunSQL('UPDATE 周生产计划 SET 项号=项号+1 WHERE 项号>='+inttostr(ThisXH)+' AND 周='+inttostr(WkNo) );
  //插入一条当前新项号
  DSQL.Text := 'INSERT INTO 周生产计划 (uuid,类型,周,起始日期,结束日期,) ';
  DSQL.Add(Format(' VALUES (''%s'',''%s'',%d,''%s'',''%s'',项号,订单号) ',[GetUUID,GxLX,WkNo,aRQ,bRQ,ThisXH,oldDDH]) );
  RunSQL(DSQL);

  //重新打开数据
  OpenData;  //打开数据
  if cdsMain.Locate('项号',ThisXH,[])=False then cdsMain.First;
  if cxGrid1.CanFocus then cxGrid1.SetFocus;
end;

procedure TFrmWeekPlanMng.BtnSaveClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

Procedure TFrmWeekPlanMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;  //打开数据
End;

procedure TFrmWeekPlanMng.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmWeekPlanMng.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmWeekPlanMng.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmWeekPlanMng.cdsMainBeforePost(DataSet: TDataSet);
var
  WkHJ:Double;
begin
  inherited;
  SampleData(cdsMain,'更新人',PUserName);
  SampleData(cdsMain,'更新时间',Now,True);
  WkHJ := GetFF(cdsMain,'星期一') + GetFF(cdsMain,'星期二') + GetFF(cdsMain,'星期三') + GetFF(cdsMain,'星期四') +
          GetFF(cdsMain,'星期五') + GetFF(cdsMain,'星期六') + GetFF(cdsMain,'星期日');
  SampleData(cdsMain,'周合计',WkHJ,2);
end;

procedure TFrmWeekPlanMng.cdsMainNewRecord(DataSet: TDataSet);
var
  MaxXH:Integer;
  Cond:string;
begin
  inherited;
  Cond := Format('周=%d and 类型=''%s''',[wkNo,GxLX]);
  MaxXH := GetMaxXHID('周生产计划','项号',Cond) + 1;   //获取最大的整数项号
  SampleData(cdsMain,'uuid',GetUUID);
  SampleData(cdsMain,'项号',MaxXH);
  SampleData(cdsMain,'周',wkNo);
  SampleData(cdsMain,'类型',GxLX);
  SampleData(cdsMain,'起始日期',cxDateEdit1.Date,True);
  SampleData(cdsMain,'结束日期',cxDateEdit2.Date,True);
  SampleData(cdsMain,'更新人',PUserName);
  SampleData(cdsMain,'更新时间',Now,True);
end;

procedure TFrmWeekPlanMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
var
  Yea,Wk:Integer;
  aDate:TDateTime;
begin
  inherited;
  aDate := cxDateEdit1.Date;
  Yea := YearOf(aDate);
  Wk  := WeekOf(aDate);
  BoxYea.Value := Yea;
  BoxWk.Value := Wk;

  cxDateEdit1.Date := StartOfAWeek(Yea,Wk,1);
  cxDateEdit2.Date := StartOfAWeek(Yea,Wk,7);

  SetPnlTitleCaption;  //设置标题
  OpenData;  //打开数据
end;

procedure TFrmWeekPlanMng.cxDateEdit1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
end;

procedure TFrmWeekPlanMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
var
  Yea,Wk:Integer;
  aDate:TDateTime;
begin
  inherited;
  aDate := cxDateEdit2.Date;
  Yea := YearOf(aDate);
  Wk  := WeekOf(aDate);
  BoxYea.Value := Yea;
  BoxWk.Value := Wk;

  cxDateEdit1.Date := StartOfAWeek(Yea,Wk,1);
  cxDateEdit2.Date := StartOfAWeek(Yea,Wk,7);

  SetPnlTitleCaption;  //设置标题
  OpenData;  //打开数据
end;

procedure TFrmWeekPlanMng.cxDateEdit2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SetPnlTitleCaption;  //设置标题
end;

procedure TFrmWeekPlanMng.cxTab1Change(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmWeekPlanMng.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

function TFrmWeekPlanMng.GxLX: String;   //获取工序类型
begin
  if cxTab1.TabIndex=-1 then cxTab1.TabIndex := 0;
  Result := cxTab1.Tabs[cxTab1.TabIndex].Caption;
end;

Procedure TFrmWeekPlanMng.OpenData;  //打开数据
Begin
  if (oldWkNo=WkNo) and (oldGxLX=GxLX) and cdsMain.Active then Exit;  //如果是同一个查询条件，则不打开
  
  If cdsMain.Active Then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;  //如果有修改，先保存数据
    cdsMain.Close;
  end;
  SetPnlTitleCaption;  //设置标题
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT * FROM 周生产计划 ');
  cdsMain.SQL.Add('WHERE 周='+inttostr(wkNo) );
  cdsMain.SQL.Add('  AND 类型=' + addYH(GxLX));
  cdsMain.SQL.Add('ORDER BY 项号 ');

  MsgPnl.ShowPnlCenter();
  View1.BeginUpdate;
  Try
    Try
      oldWkNo := WkNo;  //记忆
      oldGxLX := GxLX;  //记忆
      cdsMain.Open;
      case cxTab1.TabIndex of
        0: View1.Styles.Content := SvData.cxStyle13;
        1: View1.Styles.Content := SvData.cxStyle11;
        2: View1.Styles.Content := SvData.cxStyle12;
      end;
    Except
      On E: Exception Do
        ShowADOCError(cdsMain, E);
    End;
  Finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
  End;
End;

Procedure TFrmWeekPlanMng.OpenTimerTimer(Sender: TObject);
var
  AllowEdt:Boolean;
Begin
  Inherited;
  OpenTimer.Enabled := False;
  cxTab1.TabIndex := 0;
  BoxYea.Value := YearOf(Date);
  BoxWk.Value := WeekOf(Date);
  
  cxDateEdit1.Date := StartOfTheWeek(Date);
  cxDateEdit2.Date := EndOfTheWeek(Date);

  SetPnlTitleCaption;  //设置标题
  View1.LoadGridSet();  //恢复表格格式
  OpenData;  //打开数据

  AllowEdt := HasRight('AllowEdtWeekPlan') or isAdmin;  //允许修改周生产计划
  if AllowEdt=False then begin
    Caption := Caption+' 【只读】';
    SetColor(PnlTop,AllowEdt);
  end;
  View1.OptionsData.Editing := AllowEdt;  //是否只读
End;

procedure TFrmWeekPlanMng.SetModi(const Value: Boolean);
begin
  if FModi<>Value then begin
    FModi := Value;
  end;
  if (FModi=False) and cdsMain.Active then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  BtnSave.Enabled := FModi;  //设置保存按钮的状态
end;

procedure TFrmWeekPlanMng.SetPnlTitleCaption;  //设置标题
var
  sLX:string;
begin
  sLX := GxLX;
  PnlTitle.Caption := Format('%s第 %d 周生产计划',[sLx,WkNo]);
  View1.Bands[1].Caption := Format('第 %d 周生产计划',[wkNo]);
end;

procedure TFrmWeekPlanMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmWeekPlanMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmWeekPlanMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  KdxSL,KdxHJ:Integer;
  SL,HJ:Double;
begin
  inherited;
  KdxSL:=View1.GetItemIndex('数量');
  KdxHJ:=View1.GetItemIndex('周合计');
  if (KdxSL<>-1) and (KdxHJ<>-1) then begin
    if AViewInfo.Item.Index=KdxSL then begin
      SL := VariantAsNumber(AViewInfo.GridRecord.Values[KdxSL]);
      HJ := VariantAsNumber(AViewInfo.GridRecord.Values[KdxHJ]);
      if HJ>SL then begin
        ACanvas.Brush.Color := clRed;
        ACanvas.Font.Color  := clWhite;
      end;
    end;
  end;
end;

Procedure TFrmWeekPlanMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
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

procedure TFrmWeekPlanMng.View1DDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmWeekPlanMng.View1DDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH:=VarToStr(DisplayValue);
  if DDH='' then Exit;
  DDH := GetRealDDH(DDH);
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmWeekPlanMng.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Modi then begin   //切换单元时自动保存数据
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
end;

procedure TFrmWeekPlanMng.View1HXPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := GetSS(cdsMain,'订单号');
  if DDH='' then begin
    MessageError('请先输入订单号！');
    Exit;
  end;
  ImportDataFromCTDMXView(cdsMain);  //从 生产传递单明细 引入数据
end;

function TFrmWeekPlanMng.WkNo: Integer;  //获取第几周
var
  aWk:Integer;
begin
  aWk:= BoxWk.Value;
  Result := aWk;
end;

End.

