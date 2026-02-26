unit JChdMng;   //发柬埔寨出货单管理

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
  TFrmJCHDMng = class(TFrmBase)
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
    View1PCH: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1LX: TcxGridDBBandedColumn;
    View1FHRQ: TcxGridDBBandedColumn;
    View1FHFS: TcxGridDBBandedColumn;
    View1DHRQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1WXCC: TcxGridDBBandedColumn;
    View1MF: TcxGridDBBandedColumn;
    View1JS: TcxGridDBBandedColumn;
    View1JSDW: TcxGridDBBandedColumn;
    View1LLYS: TcxGridDBBandedColumn;
    View1MLYS: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1SLDW: TcxGridDBBandedColumn;
    View1BZ: TcxGridDBBandedColumn;
    View1XJBM: TcxGridDBBandedColumn;
    View1XJR: TcxGridDBBandedColumn;
    View1XJRQ: TcxGridDBBandedColumn;
    View1KBJR: TcxGridDBBandedColumn;
    View1GXR: TcxGridDBBandedColumn;
    View1GXRQ: TcxGridDBBandedColumn;
    View1GS: TcxGridDBBandedColumn;
    View1TJ: TcxGridDBBandedColumn;
    View1DY: TcxGridDBBandedColumn;
    View1WC: TcxGridDBBandedColumn;
    View1WJMC: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1UUID: TcxGridDBBandedColumn;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cdsMainAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FoldCond:string;
    procedure OpenData(sBatch:string='');  //打开数据
    function GetSelIDs():string;  //获取表格中已选择的记录的ID列表，用，分隔
  public
    { Public declarations }
  end;

var
  FrmJCHDMng: TFrmJCHDMng;

implementation

uses
  Sv_Data, MyPublic, Values, JCHD_XLS, PreviewForm, PrintGrid;

{$R *.dfm}

{ TFrmDFDDMng }

procedure TFrmJCHDMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmJCHDMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  LastDir,mFile,sFile:string;
begin
  mFile := ExtractFilePath(ParamStr(0))+'Report\发柬埔寨出货单.xls';
  sFile := Format('发柬埔寨出货单 %s-%s.xls',[FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    LastDir := GetINI('发柬埔寨','发柬埔寨出货单输出路径','');
    if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

    Dlg.InitialDir := LastDir; 
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      sFile:= Dlg.FileName;
      LastDir := ExtractFilePath(sFile);
      SetINI('发柬埔寨','发柬埔寨出货单输出路径',LastDir,'');
      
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

procedure TFrmJCHDMng.BtnInPortClick(Sender: TObject);
var
  sFile,sBatch:string;
begin
  inherited;
  if OpenDlg1.Execute=False then Exit;
  sFile := OpenDlg1.FileName;
  SetINI('发柬埔寨','文件路径',ExtractFilePath(sFile),'');
  sBatch := LoadJCDataToServer(sFile,MsgPnl);   //从文件中装载数据至服务器
  FoldCond:='!@#$';
  OpenData();
  FoldCond:='!@#$';
end;

procedure TFrmJCHDMng.BtnPrintClick(Sender: TObject);
//var
//  Nos,RptS:string;
begin
//  inherited;
//  Nos := GetSelIDs();
//  AddPrnTask('发柬埔寨出货单',Nos);
//  RptS := GetRptList('发柬埔寨出货单','发柬埔寨出货单;尺寸贴纸');
//  ViewReport(TForm(Self),RptS,RptS,'','发柬埔寨出货单','','',True);
 
end;

procedure TFrmJCHDMng.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmJCHDMng.cdsMainAfterPost(DataSet: TDataSet);
var
  BindUUID:string;
begin
  BindUUID:=GetSS(DataSet,'UUID');
  if BindUUID='' then begin
    BindUUID:=GetUUID;
    SampleData(DataSet,'UUID',BindUUID);
    if DataSet.State in [dsInsert,dsEdit] then DataSet.Post;
    Exit;  //避免陷入死循环
  end;
  SyncJChdToServerB(TADOQuery(DataSet),BindUUID,MsgPnl);  //同步一行数据至第二服务器
end;

procedure TFrmJCHDMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmJCHDMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmJCHDMng.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

function TFrmJCHDMng.GetSelIDs: string;   //获取表格中已选择的记录的ID列表，用，分隔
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

procedure TFrmJCHDMng.MnuDelClick(Sender: TObject);
var
  DelIDs,Cond,uuid,Deluuid:string;
  Qry1,Qry2:TADOQuery;
  Cnt,Kdx,Idx:Integer;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要删除选择的数据吗？')<>mrYes then Exit;
  DelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if DelIDs='' then Exit;

  Cond:=Format('(ID IN (%s)) And (新建人<>''%s'')',[DelIDs,PUserName]);
  Cnt:=GetRecCount('发柬埔寨出货单','ID',Cond);
  if Cnt>0 then begin
    MessageError(Format('有 %d 行数据不是您新建的数据,禁止删除,请检查!',[Cnt]));
    Exit;
  end;

  Kdx:=View1.GetItemIndex('UUID');
  if Kdx=-1 then begin
    MessageError('表格中没有UUID列,删除失败,请联系管理员!');
    Exit;
  end;
  Deluuid:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    uuid:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if Deluuid>'' then Deluuid:=Deluuid+',';
    Deluuid:=Deluuid+addYH(uuid);
  end;
  if Deluuid='' then Exit;

  Qry1 := CreateAdoQ();
  Qry2 := CreateAdoQ();
  try
    Qry1.SQL.Add('DELETE FROM 发柬埔寨出货单 ');
    Qry1.SQL.Add(Format('WHERE UUID IN (%s)',[Deluuid]));
    Qry2.Connection:=SvData.ADOC2;
    Qry2.SQL.Add('DELETE FROM 发柬埔寨出货单 ');
    Qry2.SQL.Add(Format('WHERE UUID IN (%s)',[Deluuid]));
    try
      Qry1.ExecSQL;
      Qry2.ExecSQL;
      cdsMain.Close;
      cdsMain.Open;
      MessageConfirmation('数据已删除！');
    except on E: Exception do
      ShowADOCError(E.Message);
    end;
  finally
    Qry1.Free;
    Qry2.Free;
  end;
end;

procedure TFrmJCHDMng.MnuNoClick(Sender: TObject);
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
    Qry.SQL.Add('UPDATE 发柬埔寨出货单 ');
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

procedure TFrmJCHDMng.MnuOKClick(Sender: TObject);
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
    Qry.SQL.Add('UPDATE 发柬埔寨出货单 ');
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

procedure TFrmJCHDMng.OpenData(sBatch:string='');   //打开数据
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

procedure TFrmJCHDMng.OpenTimerTimer(Sender: TObject);
var
  LastDir:string;
begin
  inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := GoMonth(Date,-3);
  cxDateEdit2.Date := Date;
  RBGrp1.ItemIndex := 0;

  OpenData;   //打开数据

  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  LastDir := GetINI('发柬埔寨','文件路径','');
  if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));
  OpenDlg1.InitialDir := LastDir;
end;

procedure TFrmJCHDMng.RBGrp1Click(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmJCHDMng.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  BtnPrint.Click;
end;

procedure TFrmJCHDMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmJCHDMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmJCHDMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  KdxWc,KdxXjr,KdxBjr:Integer;
  isWC,isReadOnly:Boolean;
  Xjr,Bjr:string;
begin
  inherited;
  KdxWc := View1.GetItemIndex('已完成');
  KdxXjr:=View1.GetItemIndex('新建人');
  KdxBjr:=View1.GetItemIndex('可编辑人员');
  if (KdxXjr<>-1) and (KdxBjr<>-1) and (KdxWc<>-1) then begin
    isWC := VartoBoolean(AViewInfo.GridRecord.Values[KdxWc]);
    Xjr:=VarToStr(AViewInfo.GridRecord.Values[KdxXjr]);
    Bjr:=VarToStr(AViewInfo.GridRecord.Values[KdxBjr]);
    isReadOnly:=isWC or (MyPos(PuserName,Xjr+';'+Bjr,';')=0);
    if isReadOnly then begin
      if AViewInfo.Selected then begin
        ACanvas.Brush.Color := clInfoBk;
        ACanvas.Font.Color := clBlack;
      end else begin
        ACanvas.Brush.Color := clBtnFace;
        if isWC then ACanvas.Brush.Color := clGray;
        ACanvas.Font.Color := clBlack;
      end;
    end;
  end;
end;

procedure TFrmJCHDMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmJCHDMng.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Xjr,Bjr:string;
begin
  inherited;
  Xjr:=Getss(cdsMain,'新建人');
  Bjr:=Getss(cdsMain,'可编辑人员');
  AAllow:=MyPos(PuserName,Xjr+';'+Bjr)>0;
end;

end.
