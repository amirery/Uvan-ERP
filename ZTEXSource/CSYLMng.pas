unit CSYLMng;   //长沙浴帘贴纸订单管理

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxGroupBox, cxRadioGroup, Buttons,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, ADODB, DateUtils,
  cxLookAndFeelPainters, cxGridExportLink, ShellAPI, Menus;

type
  TFrmCSYLMng = class(TFrmBase)
    pnlTop: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    RBGrp1: TcxRadioGroup;
    BtnSee: TBitBtn;
    BtnInPort: TBitBtn;
    BtnPrint: TBitBtn;
    BtnExport: TBitBtn;
    BtnExit: TBitBtn;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    OpenDlg1: TOpenDialog;
    PopupMenu1: TPopupMenu;
    MnuOK: TMenuItem;
    MnuNo: TMenuItem;
    N3: TMenuItem;
    MnuDel: TMenuItem;
    View1RQ: TcxGridDBBandedColumn;
    View1BM: TcxGridDBBandedColumn;
    View1CZ: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1CC: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1ZXS: TcxGridDBBandedColumn;
    View1GY: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure RBGrp1Click(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure BtnSeeClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnInPortClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure BtnExportClick(Sender: TObject);
    procedure MnuOKClick(Sender: TObject);
    procedure MnuDelClick(Sender: TObject);
    procedure MnuNoClick(Sender: TObject);
    procedure BtnPrintClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    MainTbl:string;   //主表名称
    FoldCond:string;
    procedure OpenData(sBatch:string='');  //打开数据
    function GetSelIDs():string;  //获取表格中已选择的记录的ID列表，用，分隔
    procedure LoadGridVisColumn(ForceInit:Boolean=False);  //根据Excel导入格式装载表格可见列  (是否强制初始化)
  public
    { Public declarations }
  end;

var
  FrmCSYLMng: TFrmCSYLMng;

implementation

uses
  Sv_Data, MyPublic, Values, CSYL_XLS, PreviewForm;

{$R *.dfm}

{ TFrmDFDDMng }

procedure TFrmCSYLMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCSYLMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  LastDir,mFile,sFile:string;
begin

  mFile := ExtractFilePath(ParamStr(0))+'Report\'+MainTbl+'模板.xls';
  sFile := Format('%s %s-%s.xls',[MainTbl,FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    LastDir := GetINI(MainTbl,MainTbl+'输出路径','');
    if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

    Dlg.InitialDir := LastDir; 
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      sFile:= Dlg.FileName;
      LastDir := ExtractFilePath(sFile);
      SetINI(MainTbl,MainTbl+'输出路径',LastDir,'');
      
      if FileExists(mFile)=True then begin
        ExportViewToExcelByTemplate(sFile,mFile,View1);   //根据模板文件导出数据
      end else begin
        ExportGridToExcel(sFile, cxGrid1, True, True);
      end;
      if FileExists(sFile) then begin
        if MessageYesCancel('已导出至文件:'+sFile+#13+sFile+#13+'需要打开文件吗?')=mrYes then begin
           shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
        end;
      end;
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmCSYLMng.BtnInPortClick(Sender: TObject);
var
  sFile,sBatch:string;
begin
  inherited;
  if OpenDlg1.Execute=False then Exit;
  sFile := OpenDlg1.FileName;
  SetINI(MainTbl,'文件路径',ExtractFilePath(sFile),'');
  sBatch := LoadODDataToServer(sFile,MsgPnl);   //从文件中装载数据至服务器
  FoldCond := '!@#$';
  OpenData();
  FoldCond:='!@#$';
  LoadGridVisColumn(True);    //根据Excel导入格式装载表格可见列
  View1.SaveGridSet();
end;

procedure TFrmCSYLMng.BtnPrintClick(Sender: TObject);
var
  Nos,RptS:string;
begin
  inherited;
  Nos := GetSelIDs();
  AddPrnTask(MainTbl,Nos);
  RptS := GetRptList(MainTbl,'长沙浴帘贴纸');
  ViewReport(TForm(Self),RptS,RptS,'',MainTbl,'','',True);
end;

procedure TFrmCSYLMng.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmCSYLMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmCSYLMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmCSYLMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='长沙浴帘贴纸';   //主表名称
end;

function TFrmCSYLMng.GetSelIDs: string;   //获取表格中已选择的记录的ID列表，用，分隔
var
  Kdx,Idx:Integer;
  sID,SelIDs:string;
begin
  Result := '';
  if View1.Controller.SelectedRowCount<=0 then Exit;
  SelIDs := '';
  Kdx := View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    sID := GetSS(cdsMain,'ID');
    SelIDs := sID;
  end else begin
    for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
      sID := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
      if sID='' then sID := '0';
      if SelIDs<>'' then SelIDs := SelIDs +',';
      SelIDs := SelIDs + sID;
    end;
  end;
  Result := SelIDs;
end;

procedure TFrmCSYLMng.LoadGridVisColumn(ForceInit:Boolean=False);    //根据Excel导入格式装载表格可见列
var
  VisFlds:string;
  Idx:Integer;
  Fld:string;
  Col:TcxGridDBBandedColumn;
begin
  VisFlds := Get_Prop('CSYL可见列');
  if VisFlds='' then Exit;
  SetStrToList(VisFlds,DSQL,',');
  if DSQL.Count=0 then Exit;
  if ForceInit=True then begin
    for Idx := View1.ColumnCount -1 downto 0 do begin
      if View1.Columns[Idx].Position.BandIndex=1 then begin
        View1.Columns[Idx].Free;         //删除原有的列
      end;
    end;
  end;
  
  for Idx := 0 to DSQL.Count - 1 do begin
    Fld := DSQL.Strings[Idx];
    if Fld='' then Continue;
    if View1.GetColumnByFieldName(Fld)=nil then begin
      Col := View1.CreateColumnForFieldName(Fld);
      Col.Position.BandIndex := 1 ;
    end;
  end;
end;

procedure TFrmCSYLMng.MnuDelClick(Sender: TObject);
var
  DelIDs:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要删除选择的数据吗？')<>mrYes then Exit;
  DelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if DelIDs='' then Exit;

  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('DELETE FROM '+MainTbl);
    Qry.SQL.Add(Format('WHERE ID IN (%s)',[DelIDs]));
    try
      Qry.ExecSQL;
      View1.Controller.DeleteSelection;
      MessageConfirmation('数据已删除！');
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCSYLMng.MnuNoClick(Sender: TObject);
var
  SelIDs,toID:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要设选择的数据为【处理中】吗？')<>mrYes then Exit;
  toID := GetSS(cdsMain,'ID');
  SelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if SelIDs='' then Exit;

  Qry := CreateAdoQ();
  View1.BeginUpdate;
  try
    Qry.SQL.Add('UPDATE '+MainTbl);
    Qry.SQL.Add('  SET 已完成 = 0 ');
    Qry.SQL.Add(Format('WHERE ID IN (%s)',[SelIDs]));
    try
      Qry.ExecSQL;
      cdsMain.Close;
      cdsMain.Open;  //重新打开
      if toID<>'' then begin
        if cdsMain.Locate('ID',toID,[])=False then begin
          cdsMain.First;
        end;
      end;
      MessageConfirmation('设置已成功！');
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmCSYLMng.MnuOKClick(Sender: TObject);
var
  SelIDs,toID:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要设选择的数据为【已完成】吗？')<>mrYes then Exit;
  toID := GetSS(cdsMain,'ID');
  SelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if SelIDs='' then Exit;

  Qry := CreateAdoQ();
  View1.BeginUpdate;
  try
    Qry.SQL.Add('UPDATE '+MainTbl);
    Qry.SQL.Add('  SET 已完成 = 1 ');
    Qry.SQL.Add(Format('WHERE ID IN (%s)',[SelIDs]));
    try
      Qry.ExecSQL;
      cdsMain.Close;
      cdsMain.Open;  //重新打开
      if toID<>'' then begin
        if cdsMain.Locate('ID',toID,[])=False then begin
          cdsMain.First;
        end;
      end;
      MessageConfirmation('设置已成功！');
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmCSYLMng.OpenData(sBatch:string='');   //打开数据
var
  Cond:string;
begin
  Cond := '(1=1)';
  if sBatch='' then begin
    if YearOf(cxDateEdit1.Date)>1990 then begin
      Cond := Cond +' and CONVERT(varchar(8),日期,112)>='+addYH(cxDateEdit1.Date);
    end;
    if (YearOf(cxDateEdit2.Date)>1990) and (cxDateEdit2.Date<>Date) then begin
      Cond := Cond +' and CONVERT(varchar(8),日期,112)<='+addYH(cxDateEdit2.Date);
    end;
    case RBGrp1.ItemIndex of
      0: Cond := Cond +' and ISNULL(已完成,0)=0 ';
      1: Cond := Cond +' and ISNULL(已完成,0)=1 ';
    end;
  end else begin
    Cond := Cond +' and 批次号='+addYH(sBatch);
  end;
  if cdsMain.Active and SameText(Cond,FoldCond) then Exit;
  FoldCond := Cond;
  if cdsMain.Active then cdsMain.Close;
  ReplaceSQLSet(cdsMain,Cond);
  try
    MsgPnl.ShowPnlCenter();
    View1.BeginUpdate;
    BtnSee.Enabled := False;
    try
      cdsMain.Open;
    except on E: Exception do
      ShowADOCError(cdsMain,E);
    end;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
    BtnSee.Enabled := True;
  end;
end;

procedure TFrmCSYLMng.OpenTimerTimer(Sender: TObject);
var
  LastDir:string;
begin
  inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := GoMonth(Date,-3);
  cxDateEdit2.Date := Date;
  RBGrp1.ItemIndex := 0;
  LastDir := GetINI(MainTbl,'文件路径','');
  if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));
  OpenDlg1.InitialDir := LastDir;

  OpenData;   //打开数据

  View1.LoadGridSet();
  LoadGridVisColumn(False);    //根据Excel导入格式装载表格可见列
end;

procedure TFrmCSYLMng.RBGrp1Click(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmCSYLMng.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  BtnPrint.Click;
end;

procedure TFrmCSYLMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmCSYLMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmCSYLMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx:Integer;
  isOK:Boolean;
begin
  inherited;
  Kdx := View1.GetItemIndex('已完成');
  if Kdx<>-1 then begin
    isOK := VartoBoolean(AViewInfo.GridRecord.Values[Kdx]);
    if isOk then begin
      if AViewInfo.Selected then begin
        ACanvas.Brush.Color := clBlue;
        ACanvas.Font.Color := clWhite;
      end else begin
        ACanvas.Brush.Color := clGray;
        ACanvas.Font.Color := clMaroon;
      end;
    end;
  end;
end;

procedure TFrmCSYLMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

end.
