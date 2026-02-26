unit SC_RK_CX;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxButtonEdit, StdCtrls, Menus, cxLookAndFeelPainters, cxButtons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ADODB, RM_e_pdf, RM_e_rtf, RM_class, RM_e_main, RM_e_xls, RM_DCtrl, RMD_ADO, RM_BarC,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, cxCalendar, DateUtils,
  cxDropDownEdit;

type
  TFrmSCRKCX = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    BoxDDH: TcxButtonEdit;
    Label2: TLabel;
    BoxLZM: TcxTextEdit;
    BtnSee: TcxButton;
    Label3: TLabel;
    BoxPCH: TcxTextEdit;
    BtnPrn: TcxButton;
    cxButton2: TcxButton;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1LZM: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1ZX: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SM: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1ZJ: TcxGridDBColumn;
    View1PCH: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    BtnDEL: TcxButton;
    RMReport1: TRMReport;
    RMBarCodeObject1: TRMBarCodeObject;
    RMDADOComponents1: TRMDADOComponents;
    RMDialogControls1: TRMDialogControls;
    RMXLSExport1: TRMXLSExport;
    RMRTFExport1: TRMRTFExport;
    RMPDFExport1: TRMPDFExport;
    MsgPnl: TAutoPanel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    BtnExport: TcxButton;
    Label4: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label5: TLabel;
    cxDateEdit2: TcxDateEdit;
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure BtnPrnClick(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BtnSeeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnDELClick(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure View1ZXPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
    procedure BtnExportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    isKM:Boolean;  //是否是柬埔寨
    procedure OpenData(InitCond:string='');
  end;

var
  FrmSCRKCX: TFrmSCRKCX;

procedure OpenSCRKCX(vDDH,vLZM,vPCH:string;visKM:Boolean;MdiShow:Boolean=True); overload; //打开生产扫码入库查询
procedure OpenSCRKCX(vLZM:string;visKM:Boolean;MdiShow:Boolean=True); overload; //打开生产扫码入库查询

implementation

uses
  Sv_Data,MyPublic,Values,PrintGrid,Sel_DDH, PreviewForm;

{$R *.dfm}

procedure OpenSCRKCX(vDDH,vLZM,vPCH:string;visKM:Boolean;MdiShow:Boolean=True);  //打开生产扫码入库查询
begin
  if Assigned(FrmSCRKCX)=True then begin
    FrmSCRKCX.Free;
  end;
  FrmSCRKCX:=TFrmSCRKCX.Create(Application.MainForm);
  FrmSCRKCX.BoxDDH.Text:=vDDH;
  FrmSCRKCX.BoxLZM.Text:=vLZM;
  FrmSCRKCX.BoxPCH.Text:=vPCH;
  FrmSCRKCX.isKM:=visKM;
  if MdiShow=True then begin
    ShowMdiForm(FrmSCRKCX,Application.MainForm,True);
    FrmSCRKCX.Top:=Application.MainForm.Height-FrmSCRKCX.Height-80;
    FrmSCRKCX.Left:=Application.MainForm.Width-FrmSCRKCX.Width-80;
    FrmSCRKCX.BringToFront;
  end else begin
    FrmSCRKCX.ShowModal;
    FrmSCRKCX.Free;
  end;
end;

procedure OpenSCRKCX(vLZM:string;visKM:Boolean;MdiShow:Boolean=True);  //打开生产扫码入库查询
begin
  OpenSCRKCX('',vLZM,'',visKM,MdiShow);  //打开生产扫码入库查询
end;

procedure TFrmSCRKCX.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH,vLikeDDH:string;
begin
  inherited;
  vLikeDDH := Trim(BoxDDH.Text);
  if Length(vLikeDDH)>3 then vLikeDDH := '';
  
  DDH := SelDDH(vLikeDDH);
  if DDH='' then Exit;
  BoxDDH.Text := DDH;

end;

procedure TFrmSCRKCX.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData('');
end;

procedure TFrmSCRKCX.cdsMainBeforePost(DataSet: TDataSet);
var
  sID,sHis,sNew,sMsg:string;
  Qry:TADOQuery;
begin
  inherited;
  sID:=IntToStr(GetII(cdsMain,'ID'));
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text:='SELECT 装箱数量,箱数,合计数量 FROM 生产_入库扫码 WHERE ID='+sID;
    Qry.Open;
    sHis:=Format('原数据:装箱数量:%s,箱数:%s,合计数量:%s;',[GetSS(Qry,'装箱数量'),GetSS(Qry,'箱数'),GetSS(Qry,'合计数量')]);
    sNew:=Format('修改为:装箱数量:%s,箱数:%s,合计数量:%s',[GetSS(cdsMain,'装箱数量'),GetSS(cdsMain,'箱数'),GetSS(cdsMain,'合计数量')]);
    sMsg:=PuserName+'于'+FormatDateTime('yyyy-mm-dd hh:nn:ss',Now);
    sMsg:=sHis+sMsg+sNew;
    SampleData(cdsMain,'修改记录',sMsg);
  finally
    Qry.Free;
  end;
end;

procedure TFrmSCRKCX.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;
  View1.CreateDefaultFooter('装箱数量');
end;

procedure TFrmSCRKCX.BtnDELClick(Sender: TObject);
var
  Idx,Kdx,Cnt:Integer;
  sID,AllIDs,Cond:string;
begin
  inherited;
  Cnt:=View1.Controller.SelectedRowCount;
  if Cnt=0 then begin
    MessageError('要删除,请先选择至少1行以上的记录!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('表格中未发现 ID 列,请联系管理员!');
    Exit;
  end;
  if MessageYesCancel(Format('确认要删除选择的 %d 行数据吗?',[Cnt]))<>mrYes then Exit;
  AllIDs:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    sID:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then sID:='0';
    if AllIDs<>'' then AllIDs:=AllIDs+',';
    AllIDs:=AllIDs+sID;
  end;
  if AllIDs='' then Exit;
  Cond:=Format('ID in (%s) and 扫码人<>''%s''',[AllIDs,PUserName]);
  Cnt:=GetRecCount('生产_入库扫码','ID',Cond);
  if Cnt>0 then begin
    MessageError(Format('错误:仅允许删除扫码人为"%s"的记录,有 %d 行无权删除的记录.',[PuserName,Cnt]));
    Exit;
  end;

  DSQL.Clear;
  DSQL.Add('DELETE FROM 生产_入库扫码 ');
  DSQL.Add(Format('WHERE ID IN (%s)',[AllIDs]));
  try
    RunSQL(DSQL);
    View1.Controller.DeleteSelection;
  except on E: Exception do
    CopyTo(DSQL.Text+#13+E.Message,False,True);
  end;
end;

procedure TFrmSCRKCX.BtnExportClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  sFile:='生产入库扫码.xls';
  ExportGridToExcel(sFile,cxGrid1,True,True);
end;

procedure TFrmSCRKCX.BtnPrnClick(Sender: TObject);
var
  sRpt,BatchNo:string;
begin
  BatchNo:=GetSS(cdsMain,'批次号');
  if BatchNo='' then begin
    MessageError('要打印,请先选择要打印的批次号');
    Exit;
  end;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  
  AddPrnTask('生产_入库扫码',BatchNo);
  sRpt:='Report\入库扫码码单.rmf';
  if isKm=True then begin
    sRpt:='Report\入库扫码码单-柬埔寨.rmf';
  end;
  ViewReport(Self,ChangeFileExt(ExtractFileName(sRpt),''),sRpt);
end;

procedure TFrmSCRKCX.cxButton2Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmSCRKCX.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FrmSCRKCX:=nil;
end;

procedure TFrmSCRKCX.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmSCRKCX.FormShow(Sender: TObject);
begin
  inherited;
  if isKm=False then begin
    if CurSrvArea='柬埔寨' then begin
      isKm:=True;
    end;
  end;
end;

procedure TFrmSCRKCX.OpenData(InitCond: string);
var
  HasCond:Boolean;
begin
  HasCond:=False;
  if InitCond='' then begin
    InitCond:='(1=1)';
    if YearOf(cxDateEdit1.Date)>1900 then begin
      InitCond:=InitCond+'  AND CONVERT(VARCHAR(8),日期,112)>='+addYH(cxDateEdit1.Date);
      HasCond:=True;
    end;
    if YearOf(cxDateEdit2.Date)>1900 then begin
      InitCond:=InitCond+'  AND CONVERT(VARCHAR(8),日期,112)<='+addYH(cxDateEdit2.Date);
      HasCond:=True;
    end;

//    if BoxMC.Text>'' then begin
//      InitCond:=InitCond+'  AND (花型中文名称 LIKE ''%#MC#%'' OR 产品规格 LIKE ''%#MC#%'' OR 颜色 LIKE ''%#MC#%'') ';
//      InitCond:=StringReplace(InitCond,'#MC#',BoxMC.Text,[rfReplaceAll]);
//      HasCond:=True;
//    end;

    if BoxDDH.Text>'' then begin
      InitCond:=InitCond+' and 订单号 LIKE '+addYH('%'+BoxDDH.Text+'%');
      HasCond:=True;
    end;
    if BoxLZM.Text>'' then begin
      InitCond:=InitCond+' and 流转码 LIKE '+addYH('%'+COPY(BoxLZM.Text,1,13)+'%');
      HasCond:=True;
    end;
    if BoxPCH.Text>'' then begin
      InitCond:=InitCond+' and 批次号 LIKE '+addYH('%'+BoxPCH.Text+'%');
      HasCond:=True;
    end;
  end;

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  if HasCond=True then begin
    cdsMain.SQL.Add('SELECT * FROM 生产_入库扫码');
  end else begin
    cdsMain.SQL.Add('SELECT TOP 2000 * FROM 生产_入库扫码');
  end;
  if InitCond>'' then begin
    cdsMain.SQL.Add('WHERE '+InitCond);
  end;
  cdsMain.SQL.Add('ORDER BY ID DESC ');
  try
    cdsMain.Open;
  except on E: Exception do
    CopyTo(cdsMain.SQL.Text+#13+E.Message,False,True);
  end;
end;

procedure TFrmSCRKCX.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  smMan:string;
begin
  inherited;
  smMan:=GetSS(cdsMain,'扫码人');
  if SameText(smMan,PuserName)=True then begin
    View1.OptionsData.Editing:=True;  //双击可以修改 装箱数量,箱数,合计数量
    MsgPnl.ShowPnlCenter('已允许修改: 装箱数量,箱数,合计数量',1000);
  end else begin
    View1.OptionsData.Editing:=False;
    MsgPnl.ShowPnlCenter('仅允许修改本人('+PUserName+')扫码入的数据.',1000);
  end;
end;

procedure TFrmSCRKCX.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmSCRKCX.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmSCRKCX.View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  View1.OptionsData.Editing:=False;
end;

procedure TFrmSCRKCX.View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
begin
  inherited;
  vv:=toF(DisplayValue);
  SampleData(cdsMain,'箱数',vv,0);
  SampleData(cdsMain,'合计数量','箱数','装箱数量',0);
end;

procedure TFrmSCRKCX.View1ZXPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
begin
  inherited;
  vv:=toF(DisplayValue);
  SampleData(cdsMain,'装箱数量',vv,0);
  SampleData(cdsMain,'合计数量','箱数','装箱数量',0);
end;

end.
