unit Y1688DfmxMng;   //Y1688代发明细管理

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxGroupBox, cxRadioGroup, Buttons,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, ADODB, DateUtils,
  cxLookAndFeelPainters, cxGridExportLink, ShellAPI, Menus, cxButtonEdit, Pgt_Controls, PgtPanel, cxImage, cxDBEdit;

type
  TFrmY1688DfmxMng = class(TFrmBase)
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
    View1RQ: TcxGridDBBandedColumn;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    OpenDlg1: TOpenDialog;
    PopupMenu1: TPopupMenu;
    MnuOK: TMenuItem;
    MnuNo: TMenuItem;
    N3: TMenuItem;
    MnuDel: TMenuItem;
    View1DDH: TcxGridDBBandedColumn;
    View1S1688: TcxGridDBBandedColumn;
    View1WWH: TcxGridDBBandedColumn;
    View1SJR: TcxGridDBBandedColumn;
    View1TEL: TcxGridDBBandedColumn;
    View1Addr: TcxGridDBBandedColumn;
    View1HXBH: TcxGridDBBandedColumn;
    View1SIZE: TcxGridDBBandedColumn;
    View1TS: TcxGridDBBandedColumn;
    View1ZG: TcxGridDBBandedColumn;
    View1MEMO: TcxGridDBBandedColumn;
    View1KDYDH: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1XB: TcxGridDBBandedColumn;
    HxPnl: TPgtPanel;
    HxImg: TcxDBImage;
    cdsHXImg: TADOQuery;
    dsHXImg: TDataSource;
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
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure HxPnlDblClick(Sender: TObject);
  private
    { Private declarations }
    FoldCond:string;
    FoldHxbh:string;
    procedure OpenData(sBatch:string='');  //打开数据
    function GetSelIDs():string;  //获取表格中已选择的记录的ID列表，用，分隔
    procedure OpenHxImg;  //打开花型图片
  public
    { Public declarations }
  end;

var
  FrmY1688DfmxMng: TFrmY1688DfmxMng;

implementation

uses
  Sv_Data, MyPublic, Values, Y1688DF_XLS, PreviewForm;

{$R *.dfm}

{ TFrmDFDDMng }

procedure TFrmY1688DfmxMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmY1688DfmxMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  LastDir,mFile,sFile:string;
begin
  mFile := ExtractFilePath(ParamStr(0))+'Report\Y1688代发明细模板.xls';
  sFile := Format('1688代发明细 %s-%s.xls',[FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    LastDir := GetINI('Y1688代发','Y1688代发明细输出路径','');
    if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

    Dlg.InitialDir := LastDir;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      sFile:= Dlg.FileName;
      LastDir := ExtractFilePath(sFile);
      SetINI('Y1688代发','Y1688代发明细输出路径',LastDir,'');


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

procedure TFrmY1688DfmxMng.BtnInPortClick(Sender: TObject);
var
  sFile,sBatch:string;
begin
  inherited;
  if OpenDlg1.Execute=False then Exit;
  sFile := OpenDlg1.FileName;
  SetINI('Y1688代发','文件路径',ExtractFilePath(sFile),'');
  sBatch := LoadODDataToServer(sFile,MsgPnl);   //从文件中装载数据至服务器
  FoldCond:='!@#$';
  OpenData();
  FoldCond:='!@#$';
end;

procedure TFrmY1688DfmxMng.BtnPrintClick(Sender: TObject);
var
  Nos,RptS:string;
begin
  inherited;
  Nos := GetSelIDs();
  AddPrnTask('Y1688代发明细',Nos);
  RptS := GetRptList('Y1688代发明细','Y1688代发明细;Y1688尺寸贴纸');
  ViewReport(TForm(Self),RptS,RptS,'','Y1688代发明细','','',True);
end;

procedure TFrmY1688DfmxMng.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmY1688DfmxMng.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  OpenHxImg;  //打开花型图片
end;

procedure TFrmY1688DfmxMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmY1688DfmxMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmY1688DfmxMng.FormResize(Sender: TObject);
begin
  inherited;
  HxPnl.Left := Self.Width - HxPnl.Width -40;
  HxPnl.Top := ((Self.Height - HxPnl.Height) div 2) + 20 ;
end;

procedure TFrmY1688DfmxMng.FormShow(Sender: TObject);
begin
  inherited;
  Self.OnResize(Self);
end;

function TFrmY1688DfmxMng.GetSelIDs: string;   //获取表格中已选择的记录的ID列表，用，分隔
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

procedure TFrmY1688DfmxMng.HxPnlDblClick(Sender: TObject);
var
  vTag,toWid,toHet:Integer;
begin
  inherited;
  vTag := HxPnl.Tag;
  if vTag<4 then begin
    if vTag=0 then begin
      HxPnl.Width := HxPnl.Width * 2 ;
      HxPnl.Height := HxPnl.Height * 2 ;
    end else
    if vTag=1 then begin
      HxPnl.Width := HxPnl.Width + (HxPnl.Width div 2);
      HxPnl.Height := HxPnl.Height + (HxPnl.Height div 2) ;
    end else
    if vTag=2 then begin
      HxPnl.Width := HxPnl.Width + (HxPnl.Width div 3);
      HxPnl.Height := HxPnl.Height + (HxPnl.Height div 3) ;
    end else
    if vTag=3 then begin
      HxPnl.Width := HxPnl.Width + (HxPnl.Width div 4);
      HxPnl.Height := HxPnl.Height + (HxPnl.Height div 4) ;
    end;
    HxPnl.Tag := vTag + 1;
  end else begin
    HxPnl.Tag := 0;
    HxPnl.Width := 250;
    HxPnl.Height := 200;
  end;
  Self.OnResize(Self);
end;

procedure TFrmY1688DfmxMng.MnuDelClick(Sender: TObject);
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
    Qry.SQL.Add('DELETE FROM Y1688代发明细 ');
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

procedure TFrmY1688DfmxMng.MnuNoClick(Sender: TObject);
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
    Qry.SQL.Add('UPDATE Y1688代发明细 ');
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

procedure TFrmY1688DfmxMng.MnuOKClick(Sender: TObject);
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
    Qry.SQL.Add('UPDATE Y1688代发明细 ');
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

procedure TFrmY1688DfmxMng.OpenData(sBatch:string='');   //打开数据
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

procedure TFrmY1688DfmxMng.OpenHxImg;  //打开花型图片
var
  Hxbh,TranSQL:string;
begin
  if cdsMain.Active=False then Exit;
  Hxbh:=GetSS(cdsMain,'花型编号');
  if SameText(FoldHxbh,Hxbh) and cdsHXImg.Active then Exit;

  TranSQL := '花型编号='+addYH(Hxbh);

  ReplaceSQLSet(cdsHXImg,TranSQL);
  try
    cdsHXImg.Open;
    CopyTo(cdsHXImg.SQL.Text);
    HxPnl.Caption := Format('%s(%s)',[GetSS(cdsHXImg,'花型中文名称'),Hxbh]);
    FoldHxbh := Hxbh;
  except
    CopyTo(cdsHXImg.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmY1688DfmxMng.OpenTimerTimer(Sender: TObject);
var
  LastDir:string;
begin
  inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := GoMonth(Date,-3);
  cxDateEdit2.Date := Date;
  RBGrp1.ItemIndex := 0;

  OpenData;   //打开数据

  View1.LoadGridSet();
  LastDir := GetINI('Y1688代发','文件路径','');
  if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));
  OpenDlg1.InitialDir := LastDir;
end;

procedure TFrmY1688DfmxMng.RBGrp1Click(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmY1688DfmxMng.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  BtnPrint.Click;
end;

procedure TFrmY1688DfmxMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmY1688DfmxMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmY1688DfmxMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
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

procedure TFrmY1688DfmxMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmY1688DfmxMng.View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if AFocusedRecord=nil then Exit;
  OpenHxImg;  //打开花型图片
end;

end.
