unit KGchTzdMng;   //客供出货通知单管理

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxGroupBox, cxRadioGroup, Buttons,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, ADODB, DateUtils,
  cxLookAndFeelPainters, cxGridExportLink, ShellAPI, Menus, cxButtonEdit, Pgt_Controls, PgtPanel, cxImage, cxDBEdit, cxPC, ComCtrls;

type
  TFrmKGchTzdMng = class(TFrmBase)
    pnlTop: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    RBGrp1: TcxRadioGroup;
    BtnSee: TBitBtn;
    BtnInPort: TBitBtn;
    BtnExport: TBitBtn;
    BtnExit: TBitBtn;
    cdsCHD: TADOQuery;
    dsCHD: TDataSource;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    OpenDlg1: TOpenDialog;
    PopupMenu1: TPopupMenu;
    MnuOK: TMenuItem;
    MnuNo: TMenuItem;
    N3: TMenuItem;
    MnuDel: TMenuItem;
    btn1: TBitBtn;
    cxTab1: TcxTabControl;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    View1PCH: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1RQ: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1BM: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1XG: TcxGridDBBandedColumn;
    View1JS: TcxGridDBBandedColumn;
    View1CHSL: TcxGridDBBandedColumn;
    View1YWC: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    Lv1: TcxGridLevel;
    View1KCSL: TcxGridDBBandedColumn;
    View1KCKW: TcxGridDBBandedColumn;
    View1BHSL: TcxGridDBBandedColumn;
    View1NHDD: TcxGridDBBandedColumn;
    pbar2: TProgressBar;
    pbar1: TProgressBar;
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
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure btn1Click(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
  private
    { Private declarations }
    FoldCond:string;
    cdsKC,cdsWSC:TADOQuery;
    procedure OpenData(sBatch:string='');  //打开数据
    function GetSelIDs():string;  //获取表格中已选择的记录的ID列表，用，分隔
    procedure FreshViewByType(TabIndex:Integer);   //根据类型刷新表格列
    procedure MakeBhTZD;  //生成补货通知单
    procedure GetTMKCInfo(TM:string;XG:Double;var KcSL:Double;var KWInfo:string); //获取条码库存数量库位信息
    procedure GetTMWSCInfo(TM:string;WscSL:Double;var ODInfo:string); //获取条码库未生产入库的订单信息
  public
    { Public declarations }
  end;

var
  FrmKGchTzdMng: TFrmKGchTzdMng;

implementation

uses
  Sv_Data, MyPublic, Values, KgChTzd_XLS, PreviewForm;

{$R *.dfm}

{ TFrmDFDDMng }

procedure TFrmKGchTzdMng.btn1Click(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要生成补货通知单吗？',mbYes)<>MrYes then Exit;
  MakeBhTZD;    //生成补货通知单
  cxTab1.TabIndex := 1;
  FreshViewByType(cxTab1.TabIndex);
end;

procedure TFrmKGchTzdMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmKGchTzdMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  LastDir,sName,mFile,sFile:string;
begin
  sName := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  mFile := ExtractFilePath(ParamStr(0))+FOrmat('Report\%s模板.xls',[sName]);
  sFile := Format('%s %s-%s.xls',[sName,FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    LastDir := GetINI('客供出货通知单','客供出货通知单输出路径','');
    if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

    Dlg.InitialDir := LastDir;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      sFile:= Dlg.FileName;
      LastDir := ExtractFilePath(sFile);
      SetINI('客供出货通知单','客供出货通知单输出路径',LastDir,'');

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

procedure TFrmKGchTzdMng.BtnInPortClick(Sender: TObject);
var
  sFile,sBatch:string;
begin
  inherited;
  if OpenDlg1.Execute=False then Exit;
  sFile := OpenDlg1.FileName;
  SetINI('客供出货通知单','文件路径',ExtractFilePath(sFile),'');
  sBatch := LoadODDataToServer(sFile,MsgPnl);   //从文件中装载数据至服务器
  FoldCond:='!@#$';
  OpenData();
  FoldCond:='!@#$';
end;

procedure TFrmKGchTzdMng.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmKGchTzdMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmKGchTzdMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmKGchTzdMng.cxTab1Change(Sender: TObject);
begin
  inherited;
  FreshViewByType(cxTab1.TabIndex);  //根据类型刷新表格列
end;

procedure TFrmKGchTzdMng.FreshViewByType(TabIndex: Integer);  //根据类型刷新表格列
begin
  View1KCSL.Visible := (TabIndex=1);
  View1KCKW.Visible := (TabIndex=1);
  View1BHSL.Visible := (TabIndex=1);
  View1NHDD.Visible := (TabIndex=1);
  View1KCSL.Position.ColIndex := View1CHSL.Position.ColIndex+1;
  View1KCKW.Position.ColIndex := View1CHSL.Position.ColIndex+2;
  View1BHSL.Position.ColIndex := View1CHSL.Position.ColIndex+3;
  View1NHDD.Position.ColIndex := View1CHSL.Position.ColIndex+4;
end;

function TFrmKGchTzdMng.GetSelIDs: string;   //获取表格中已选择的记录的ID列表，用，分隔
var
  Kdx,Idx:Integer;
  sID,SelIDs:string;
begin
  Result := '';
  if View1.Controller.SelectedRowCount<=0 then Exit;
  SelIDs := '';
  Kdx := View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    sID := GetSS(cdsCHD,'ID');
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

procedure TFrmKGchTzdMng.MnuDelClick(Sender: TObject);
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
    Qry.SQL.Add('DELETE FROM 客供出货通知单 ');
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

procedure TFrmKGchTzdMng.MnuNoClick(Sender: TObject);
var
  SelIDs,toID:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要设选择的数据为【处理中】吗？')<>mrYes then Exit;
  toID := GetSS(cdsCHD,'ID');
  SelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if SelIDs='' then Exit;

  Qry := CreateAdoQ();
  View1.BeginUpdate;
  try
    Qry.SQL.Add('UPDATE 客供出货通知单 ');
    Qry.SQL.Add('  SET 已完成 = 0 ');
    Qry.SQL.Add(Format('WHERE ID IN (%s)',[SelIDs]));
    try
      Qry.ExecSQL;
      cdsCHD.Close;
      cdsCHD.Open;  //重新打开
      if toID<>'' then begin
        if cdsCHD.Locate('ID',toID,[])=False then begin
          cdsCHD.First;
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

procedure TFrmKGchTzdMng.MnuOKClick(Sender: TObject);
var
  SelIDs,toID:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then Exit;
  if MessageYesCancel('确认要设选择的数据为【已完成】吗？')<>mrYes then Exit;
  toID := GetSS(cdsCHD,'ID');
  SelIDs := GetSelIDs();   //获取表格中已选择的记录的ID列表，用，分隔
  if SelIDs='' then Exit;

  Qry := CreateAdoQ();
  View1.BeginUpdate;
  try
    Qry.SQL.Add('UPDATE 客供出货通知单 ');
    Qry.SQL.Add('  SET 已完成 = 1 ');
    Qry.SQL.Add(Format('WHERE ID IN (%s)',[SelIDs]));
    try
      Qry.ExecSQL;
      cdsCHD.Close;
      cdsCHD.Open;  //重新打开
      if toID<>'' then begin
        if cdsCHD.Locate('ID',toID,[])=False then begin
          cdsCHD.First;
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

procedure TFrmKGchTzdMng.OpenData(sBatch:string='');   //打开数据
var
  Cond:string;
begin
  Cond := '(1=1)';
  if sBatch='' then begin
    if YearOf(cxDateEdit1.Date)>1990 then begin
      Cond := Cond +' and CONVERT(varchar(8),A.日期,112)>='+addYH(cxDateEdit1.Date);
    end;
    if (YearOf(cxDateEdit2.Date)>1990) and (cxDateEdit2.Date<>Date) then begin
      Cond := Cond +' and CONVERT(varchar(8),A.日期,112)<='+addYH(cxDateEdit2.Date);
    end;
    case RBGrp1.ItemIndex of
      0: Cond := Cond +' and ISNULL(A.已完成,0)=0 ';
      1: Cond := Cond +' and ISNULL(A.已完成,0)=1 ';
    end;
  end else begin
    Cond := Cond +' and A.批次号='+addYH(sBatch);
  end;
  if cdsCHD.Active and SameText(Cond,FoldCond) then Exit;
  FoldCond := Cond;
  if cdsCHD.Active then cdsCHD.Close;
  ReplaceSQLSet(cdsCHD,Cond);

  try
    MsgPnl.ShowPnlCenter();
    View1.BeginUpdate;
    BtnSee.Enabled := False;
    try
      cdsCHD.Open;
    except on E: Exception do
      ShowADOCError(cdsCHD,E);
    end;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
    BtnSee.Enabled := True;
  end;
end;

procedure TFrmKGchTzdMng.OpenTimerTimer(Sender: TObject);
var
  LastDir:string;
begin
  inherited;
  OpenTimer.Enabled := False;
  cxTab1.TabIndex := 0 ;
  cxDateEdit1.Date := GoMonth(Date,-12);
  cxDateEdit2.Date := Date;
  RBGrp1.ItemIndex := 0;

  OpenData;   //打开数据

  View1.LoadGridSet();
  LastDir := GetINI('客供出货通知单','文件路径','');
  if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));
  OpenDlg1.InitialDir := LastDir;
  
  FreshViewByType(cxTab1.TabIndex);  //根据类型刷新表格列
end;

procedure TFrmKGchTzdMng.RBGrp1Click(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmKGchTzdMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmKGchTzdMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmKGchTzdMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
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

procedure TFrmKGchTzdMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmKGchTzdMng.GetTMKCInfo(TM: string;XG:Double; var KcSL: Double; var KWInfo: string);   //获取条码 库存 数量库位信息
var
  KW:string;   //库位
  JS:Integer;  //箱数/件数
begin
  if Assigned(cdsKC)=False then cdsKC:=CreateAdoQ();
  if cdsKC.Active then cdsKC.Close;
  cdsKC.SQL.Clear;
  cdsKC.SQL.Add('SELECT 产品条码,库位名称,库存箱数,库存数量 FROM 成品条码库位库存VIEW ');
  cdsKC.SQL.Add('WHERE 产品条码='+addYH(TM));

  KcSL:=0;
  KWInfo:='';

  cdsKC.Open;
  cdsKC.First;
  while not cdsKC.Eof do begin
    KcSL:=KcSL+GetFF(cdsKC,'库存数量');   //累加
    if KWInfo<>'' then KWInfo:=KWInfo+';';
    KW:=GetSS(cdsKC,'库位名称');
    JS:=GetII(cdsKC,'库存箱数');
    if KW='' then KW:='库位未知';
    if (JS=0) and (XG<>0) then JS :=Round(Kcsl/XG);
    KWInfo:=KWInfo+Format('%s(%d件)',[KW,JS]);
    cdsKC.Next;
  end;
  cdsKC.Close;
end;

procedure TFrmKGchTzdMng.GetTMWSCInfo(TM: string; WscSL: Double; var ODInfo: string);    //获取条码库 未生产 入库的订单信息
var
  OD:string;   //订单号
  Wwc,ThisSC:Integer;
begin
  if Assigned(cdsWSC)=False then cdsWSC:=CreateAdoQ();
  if cdsWSC.Active then cdsWSC.Close;
  cdsWSC.SQL.Clear;
  cdsWSC.SQL.Add('SELECT 产品条码,订单号,下单日期,未完成数 FROM 生产传递单明细View ');
  cdsWSC.SQL.Add('WHERE 产品条码='+addYH(TM));
  cdsWSC.SQL.Add('  AND ISNULL(未完成数,0)>0 ');
  cdsWSC.SQL.Add('ORDER BY 下单日期 ');

  ODInfo:='';

  cdsWSC.Open;
  cdsWSC.First;
  while not cdsWSC.Eof do begin
    OD:=GetSS(cdsWSC,'订单号');
    Wwc:=GetII(cdsWSC,'未完成数');
    if WscSL>=Wwc then begin
      thisSC:=Wwc;
      WscSL:=WscSL-thisSC;
    end else begin
      ThisSC:=Round(WscSL);
      WscSL:=WscSL-thisSC;
    end;
    if ODInfo<>'' then ODInfo:=ODInfo+';';
    ODInfo:=ODInfo+Format('%s(%d)',[OD,ThisSC]);
    if WscSL<=0 then Break;    //已排产完成
    cdsWSC.Next;
  end;
  cdsWSC.Close;

end;


procedure TFrmKGchTzdMng.MakeBhTZD;    //生成补货通知单
var
  TM,KWInfo,ODInfo:string;
  ChSL,KcSL,WscSL,XG:Double;   //出货数量，库存数量，未完成数量
begin
  try
    View1.BeginUpdate;
    MsgPnl.ShowPnlCenter('正在计算数据中，请稍候。。。');
    if cdsCHD.Active=False then OpenData();
    pbar1.Max := cdsCHD.RecordCount+1;
    pbar2.Max := cdsCHD.RecordCount+1;
    pbar1.Position:=0;
    pbar2.Position:=0;
    cdsCHD.First;
    while not cdsCHD.Eof do begin
      TM:=GetSS(cdsCHD,'条码');
      XG:=GetFF(cdsCHD,'箱规');

      MsgPnl.ShowPnlCenter(Format('正在计算 %s 数据中，请稍候。。。',[TM]));
      pbar1.Position:=pbar1.Position+1;
      pbar2.Position:=pbar2.Position+1;
      Application.ProcessMessages;

      ChSL:=GetFF(cdsCHD,'出货数量');
      GetTMKCInfo(TM,XG,KcSL,KWInfo);   //获取条码 库存 数量库位信息
      SampleData(cdsCHD,'库存数量',KcSL);
      SampleData(cdsCHD,'库存库位',KWInfo);

      WscSL:=ChSL-KcSL;         //未完成数量=出货数量-库存数量
      if WscSL>0 then begin
        GetTMWSCInfo(TM,WscSL,ODInfo);    //获取条码库 未生产 入库的订单信息
        SampleData(cdsCHD,'补货数量',WscSL);
        SampleData(cdsCHD,'补货订单',ODInfo);
      end;
      SampleData(cdsCHD,'更新日期',Now);
      if cdsCHD.State in [dsInsert,dsEdit] then cdsCHD.Post;
      cdsCHD.Next;
    end;
    cdsCHD.First;
    MsgPnl.ShowPnlCenter('正在保存计算所得数据，请稍候。。。');
    SaveDataSet(cdsCHD);
    MsgPnl.ShowPnlCenter('恭喜，恭喜，数据保存成功！');
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
  end;
end;


end.
