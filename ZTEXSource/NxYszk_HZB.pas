unit NxYszk_HZB;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons, RXCtrls, AutoPnl,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridCustomView,
  cxGrid, ADODB, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridDBTableView, cxGridExportLink,
  ShellAPI;

type
  TFrmNxYszkHzb = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Bevel4: TBevel;
    rxlbl1: TRxLabel;
    Label1: TLabel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    cxGrid1: TcxGrid;
    Level1: TcxGridLevel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    OpenTimer: TTimer;
    View1: TcxGridDBTableView;
    View1KHJC: TcxGridDBColumn;
    View1QCYE: TcxGridDBColumn;
    View1BQYS: TcxGridDBColumn;
    View1BQIN: TcxGridDBColumn;
    View1QMYS: TcxGridDBColumn;
    View1GS: TcxGridDBColumn;
    View1MON: TcxGridDBColumn;
    ExportBtn: TBitBtn;
    LblInit: TLabel;
    LblSET: TLabel;
    Label3: TLabel;
    BoxGS: TcxComboBox;
    mxzBtn: TBitBtn;
    procedure SeeBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure BoxGSPropertiesCloseUp(Sender: TObject);
    procedure LblSETClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure mxzBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    InitMon:string;
    procedure FreshLblInit;   //刷新初始年月标签
    function GetSSGS():string;   //获取所属公司
  public
    { Public declarations }
  end;

var
  FrmNxYszkHzb: TFrmNxYszkHzb;

function GetNxYSInitMon(SSGS:string;aLbl:TLabel=nil):string;  //获取所属公司的内销应收的初始年月

implementation

uses Sv_Data, Values, MyPublic, PrintGrid, NxYsk_YE_Mng, NxYsk_Mxz;

{$R *.dfm}

function GetNxYSInitMon(SSGS:string;aLbl:TLabel=nil):string;  //获取所属公司的内销应收的初始年月
var
  Qry:TADOQuery;
  sMon:string;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'SELECT Min(年月) as 年月 FROM 内销应收款期初余额表 WHERE ISNULL(停用,0)=0 AND 所属公司='+addYH(SSGS);
    Qry.Open;
    sMon := GetSS(Qry,'年月');
    if sMon='' then sMon := '202108';
    if Assigned(aLbl) then
      aLbl.Caption := Format('应收初始年月：%s月',[sMon]);
    Result := sMon;
  finally
    Qry.Free;
  end;
end;

procedure TFrmNxYszkHzb.BoxGSPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;

procedure TFrmNxYszkHzb.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Date := MonEndDay(cxDateEdit1.Date);
  SeeBtn.Click;
end;

procedure TFrmNxYszkHzb.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;

procedure TFrmNxYszkHzb.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmNxYszkHzb.ExportBtnClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:string;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := Format('%s-%s.xls',[rxlbl1.Caption,FormatDateTime('yyyymmdd',Date)]);
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
      sFile := Dlg.FileName;
      LockWindowUpdate(Self.Handle);
      try
        shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
      finally
        LockWindowUpdate(0);
      end;
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmNxYszkHzb.FreshLblInit;     //刷新初始年月标签
var
  SSGS:string;
begin
  SSGS := GetSSGS();    //获取所属公司
  InitMon := GetNxYSInitMon(SSGS,LblInit);  //获取所属公司的内销应收的初始年月
end;

function TFrmNxYszkHzb.GetSSGS: string;    //获取所属公司
var
  SSGS:string;
begin
  if BoxGS.ItemIndex=-1 then BoxGS.ItemIndex:=0;
  if BoxGS.ItemIndex>=0 then begin
    SSGS := BoxGS.Properties.Items[BoxGS.ItemIndex];
  end else begin
    SSGS := PGSJC;
  end;
  Result := SSGS;
end;

procedure TFrmNxYszkHzb.LblSETClick(Sender: TObject);
begin
  inherited;
  OpenNxyskQCYE;  //打开内销应收期初余额
end;

procedure TFrmNxYszkHzb.mxzBtnClick(Sender: TObject);
var
  ssGS,Khjc:string;
  Day1,Day2:TDateTime;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('请先选择一行数据！');
    Exit;
  end;
  ssGS := GetSSGS;
  Khjc := GetSS(cdsMain,'客户简称');
  Day1 := cxDateEdit1.Date;
  Day2 := cxDateEdit2.Date;
  OpenNxYskMxz(ssGS,Khjc,Day1,Day2);  //打开内销应收款明细账

end;

procedure TFrmNxYszkHzb.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  View1.LoadGridSet();
  FreshComboBox(BoxGS.Properties.Items,'公司名称','简称','','默认 DESC');
  BoxGS.ItemIndex:=0;
  FreshLblInit;  //刷新初始年月标签
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
  SeeBtn.Click;
end;

procedure TFrmNxYszkHzb.PrintBtnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,'内销应收账款汇总表');
end;

procedure TFrmNxYszkHzb.SeeBtnClick(Sender: TObject);
var
  sDate1,sDate2, sSQL, SSGS:string;
begin
  inherited;
  SSGS := GetSSGS(); //获取所属公司
  sDate1:= FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2:= FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  AddPrnTask('内销应收所属公司',SSGS);
  AddPrnTask('内销应收开始日期',sDate1);
  AddPrnTask('内销应收终止日期',sDate2);

  sSQL := 'DBO.内销应收账款汇总表 ';

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text := sSQL;
  try
    cdsMain.Open;
  except on E: Exception do begin
      CopyTo(sSQL);
      ShowADOCError(sSQL);
    end;
  end;
end;

procedure TFrmNxYszkHzb.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  mxzBtn.Click;
end;

procedure TFrmNxYszkHzb.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmNxYszkHzb.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmNxYszkHzb.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx2:Integer;
  YE:Double;
begin
  inherited;
  Kdx2:=View1.GetItemIndex('期末应收');
  if (Kdx2<>-1) and (AViewInfo.Item.Index=Kdx2) then begin
    YE := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx2]);
    if YE<0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clBlack;
    end;
  end;
end;

end.
