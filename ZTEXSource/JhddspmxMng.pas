unit JhddspmxMng;   //拣货订单商品明细管理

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
  TFrmJhddspmxMng = class(TFrmBase)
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
    View1DBBandedColumn2: TcxGridDBBandedColumn;
    View1DBBandedColumn3: TcxGridDBBandedColumn;
    View1DBBandedColumn4: TcxGridDBBandedColumn;
    View1DBBandedColumn5: TcxGridDBBandedColumn;
    View1DBBandedColumn6: TcxGridDBBandedColumn;
    View1DBBandedColumn7: TcxGridDBBandedColumn;
    View1DBBandedColumn8: TcxGridDBBandedColumn;
    View1DBBandedColumn9: TcxGridDBBandedColumn;
    View1DBBandedColumn10: TcxGridDBBandedColumn;
    View1Email: TcxGridDBBandedColumn;
    View1DBBandedColumn11: TcxGridDBBandedColumn;
    View1DBBandedColumn12: TcxGridDBBandedColumn;
    View1DBBandedColumn13: TcxGridDBBandedColumn;
    View1DBBandedColumn14: TcxGridDBBandedColumn;
    View1DBBandedColumn15: TcxGridDBBandedColumn;
    View1DBBandedColumn16: TcxGridDBBandedColumn;
    View1DBBandedColumn17: TcxGridDBBandedColumn;
    View1DBBandedColumn18: TcxGridDBBandedColumn;
    View1DBBandedColumn19: TcxGridDBBandedColumn;
    View1DBBandedColumn20: TcxGridDBBandedColumn;
    View1DBBandedColumn21: TcxGridDBBandedColumn;
    View1DBBandedColumn22: TcxGridDBBandedColumn;
    View1DBBandedColumn23: TcxGridDBBandedColumn;
    View1DBBandedColumn24: TcxGridDBBandedColumn;
    View1DBBandedColumn25: TcxGridDBBandedColumn;
    View1DBBandedColumn26: TcxGridDBBandedColumn;
    View1DBBandedColumn27: TcxGridDBBandedColumn;
    View1DBBandedColumn28: TcxGridDBBandedColumn;
    View1DBBandedColumn29: TcxGridDBBandedColumn;
    View1DBBandedColumn30: TcxGridDBBandedColumn;
    View1DBBandedColumn31: TcxGridDBBandedColumn;
    View1DBBandedColumn32: TcxGridDBBandedColumn;
    View1DBBandedColumn33: TcxGridDBBandedColumn;
    View1Column1: TcxGridDBBandedColumn;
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
  private
    { Private declarations }
    FoldCond:string;
    procedure OpenData(sBatch:string='');  //打开数据
    function GetSelIDs():string;  //获取表格中已选择的记录的ID列表，用，分隔
  public
    { Public declarations }
  end;

var
  FrmJhddspmxMng: TFrmJhddspmxMng;

implementation

uses
  Sv_Data, MyPublic, Values, Jhddspmx_XLS, PreviewForm;

{$R *.dfm}

{ TFrmDFDDMng }

procedure TFrmJhddspmxMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmJhddspmxMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  LastDir,mFile,sFile:string;
begin
  mFile := ExtractFilePath(ParamStr(0))+'Report\拣货订单商品明细模板.xls';
  sFile := Format('拣货订单商品明细 %s-%s.xls',[FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    LastDir := GetINI('拣货订单','拣货订单商品明细输出路径','');
    if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

    Dlg.InitialDir := LastDir;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      sFile:= Dlg.FileName;
      LastDir := ExtractFilePath(sFile);
      SetINI('拣货订单','拣货订单商品明细输出路径',LastDir,'');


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

procedure TFrmJhddspmxMng.BtnInPortClick(Sender: TObject);
var
  sFile,sBatch:string;
begin
  inherited;
  if OpenDlg1.Execute=False then Exit;
  sFile := OpenDlg1.FileName;
  SetINI('拣货订单','文件路径',ExtractFilePath(sFile),'');
  sBatch := LoadODDataToServer(sFile,MsgPnl);   //从文件中装载数据至服务器
  FoldCond:='!@#$';
  OpenData();
  FoldCond:='!@#$';
end;

procedure TFrmJhddspmxMng.BtnPrintClick(Sender: TObject);
var
  Nos,RptS:string;
begin
  inherited;
  Nos := GetSelIDs();
  AddPrnTask('拣货订单商品明细',Nos);
  RptS := GetRptList('拣货订单商品明细','拣货订单商品明细');
  ViewReport(TForm(Self),RptS,RptS,'','拣货订单商品明细','','',True);
end;

procedure TFrmJhddspmxMng.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmJhddspmxMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmJhddspmxMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

function TFrmJhddspmxMng.GetSelIDs: string;   //获取表格中已选择的记录的ID列表，用，分隔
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

procedure TFrmJhddspmxMng.MnuDelClick(Sender: TObject);
var
  DelIDs:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要删除选择的数据吗？')<>mrYes then Exit;
  DelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if DelIDs='' then Exit;

  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('DELETE FROM 拣货订单商品明细 ');
    Qry.SQL.Add(Format('WHERE ID IN (%s)',[DelIDs]));
    try
      CopyTo(Qry.SQL.Text);
      Cnt := Qry.ExecSQL;
      View1.Controller.DeleteSelection;
      MessageConfirmation(Format('恭喜，共 %d 行数据已删除！',[Cnt]));
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmJhddspmxMng.MnuNoClick(Sender: TObject);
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
    Qry.SQL.Add('UPDATE 拣货订单商品明细 ');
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

procedure TFrmJhddspmxMng.MnuOKClick(Sender: TObject);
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
    Qry.SQL.Add('UPDATE 拣货订单商品明细 ');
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

procedure TFrmJhddspmxMng.OpenData(sBatch:string='');   //打开数据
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

procedure TFrmJhddspmxMng.OpenTimerTimer(Sender: TObject);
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
  LastDir := GetINI('拣货订单','文件路径','');
  if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));
  OpenDlg1.InitialDir := LastDir;
end;

procedure TFrmJhddspmxMng.RBGrp1Click(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmJhddspmxMng.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  BtnPrint.Click;
end;

procedure TFrmJhddspmxMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmJhddspmxMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmJhddspmxMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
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

procedure TFrmJhddspmxMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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
