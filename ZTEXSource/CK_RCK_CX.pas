unit CK_RCK_CX;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxButtonEdit, StdCtrls, Menus, cxLookAndFeelPainters, cxButtons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ADODB, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TFrmCKRCKCX = class(TFrmBase)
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
    View1LX0: TcxGridDBColumn;
    View1HM: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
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
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenData(InitCond:string='');
  end;

var
  FrmCKRCKCX: TFrmCKRCKCX;

procedure OpenCKRCKCX(vDDH,vLZM,vPCH:string;MdiShow:Boolean=True); overload; //打开生产扫码入库查询
procedure OpenCKRCKCX(vLZM:string;MdiShow:Boolean=True); overload; //打开生产扫码入库查询

implementation

uses
  Sv_Data,MyPublic,Values,PrintGrid,Sel_DDH,CPRkdEdt,CPCkdEdt;

{$R *.dfm}

procedure OpenCKRCKCX(vDDH,vLZM,vPCH:string;MdiShow:Boolean=True);  //打开生产扫码入库查询
begin
  if Assigned(FrmCKRCKCX)=True then begin
    FrmCKRCKCX.Free;
  end;
  FrmCKRCKCX:=TFrmCKRCKCX.Create(Application.MainForm);
  FrmCKRCKCX.BoxDDH.Text:=vDDH;
  FrmCKRCKCX.BoxLZM.Text:=vLZM;
  FrmCKRCKCX.BoxPCH.Text:=vPCH;
  if MdiShow=True then begin
    ShowMdiForm(FrmCKRCKCX,Application.MainForm,False);
    FrmCKRCKCX.Top:=Application.MainForm.Height-FrmCKRCKCX.Height-80;
    FrmCKRCKCX.Left:=Application.MainForm.Width-FrmCKRCKCX.Width-80;
    FrmCKRCKCX.BringToFront;
  end else begin
    FrmCKRCKCX.ShowModal;
    FrmCKRCKCX.Free;
  end;
end;

procedure OpenCKRCKCX(vLZM:string;MdiShow:Boolean=True);  //打开生产扫码入库查询
begin
  OpenCKRCKCX('',vLZM,'',MdiShow);  //打开生产扫码入库查询
end;

procedure TFrmCKRCKCX.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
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

procedure TFrmCKRCKCX.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData('');
end;

procedure TFrmCKRCKCX.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;
  View1.CreateDefaultFooter('装箱数量');
end;

procedure TFrmCKRCKCX.BtnDELClick(Sender: TObject);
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
  Cnt:=GetRecCount('仓库_扫码日志','ID',Cond);
  if Cnt>0 then begin
    MessageError(Format('错误:仅允许删除扫码人为"%s"的记录,有 %d 行无权删除的记录.',[PuserName,Cnt]));
    Exit;
  end;

  DSQL.Clear;
  DSQL.Add('DELETE FROM 仓库_扫码日志 ');
  DSQL.Add(Format('WHERE ID IN (%s)',[AllIDs]));
  try
    RunSQL(DSQL);
    View1.Controller.DeleteSelection;
  except on E: Exception do
    CopyTo(DSQL.Text+#13+E.Message,False,True);
  end;
end;

procedure TFrmCKRCKCX.BtnPrnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,'仓库入出库扫码查询');
end;

procedure TFrmCKRCKCX.cxButton2Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCKRCKCX.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FrmCKRCKCX:=nil;
end;

procedure TFrmCKRCKCX.OpenData(InitCond: string);
begin
  if InitCond='' then begin
    InitCond:='(1=1)';
    if BoxDDH.Text>'' then begin
      InitCond:=InitCond+' and 订单号 LIKE '+addYH('%'+BoxDDH.Text+'%');
    end;
    if BoxLZM.Text>'' then begin
      InitCond:=InitCond+' and 流转码 LIKE '+addYH('%'+COPY(BoxLZM.Text,1,13)+'%');
    end;
    if BoxPCH.Text>'' then begin
      InitCond:=InitCond+' and 批次号 LIKE '+addYH('%'+BoxPCH.Text+'%');
    end;
  end;
  ReplaceSQLSet(cdsMain,InitCond);
  try
    cdsMain.Open;
  except on E: Exception do
    CopyTo(cdsMain.SQL.Text+#13+E.Message,False,True);
  end;
end;

procedure TFrmCKRCKCX.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  sLX,BllNo:string;
begin
  inherited;
  sLX:=GetSS(cdsMain,'类型');
  BllNo:=GetSS(cdsMain,'单据号码');
  if BllNo='' then Exit;
  if sLX='成品入库' then begin
    OpenCPRkdEdt(BllNo);
  end else
  if sLX='成品出库' then begin
    OpenCPCkdEdt(BllNo);
  end;
end;

procedure TFrmCKRCKCX.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCKRCKCX.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

end.
