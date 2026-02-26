unit BgtsCeb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxCurrencyEdit,cxLookAndFeelPainters, Buttons, RM_dset, RM_dbset, cxBlobEdit,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  DateUtils, ComCtrls, siComp, siLngLnk ;

type
  TFrmBGTSCEB = class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxMenu1: TcxGridPopupMenu;
    CEHZB: TADOQuery;
    CEHZBs: TDataSource;
    View1FPH: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SGDJ: TcxGridDBColumn;
    View1TSL: TcxGridDBColumn;
    View1TSCE: TcxGridDBColumn;
    Timer1: TTimer;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    RMCEHZB: TRMDBDataSet;
    View1BZ: TcxGridDBColumn;
    View1CLYJ: TcxGridDBColumn;
    View1YFSL: TcxGridDBColumn;
    View1BGSL: TcxGridDBColumn;
    View1FPRQ: TcxGridDBColumn;
    Label2: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    GoBtn: TSpeedButton;
    CalcBtn: TSpeedButton;
    MsgPnl: TAutoPanel;
    Label4: TLabel;
    PBar: TProgressBar;
    QryCEHZB: TADOQuery;
    siLangLinked1: TsiLangLinked;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure CEHZBAfterPost(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure GoBtnClick(Sender: TObject);
    procedure CalcBtnClick(Sender: TObject);
  private
    { Private declarations }
    procedure OpenData;
    procedure EndOpenQryHzb(Sender: TObject;QryisOk:Boolean);
  public
    { Public declarations }
  end;

var
  FrmBGTSCEB: TFrmBGTSCEB;

implementation

uses MyPublic, Sv_Data, Values, PreviewForm, QueryThread, TimeThread;

{$R *.dfm}

procedure TFrmBGTSCEB.CalcBtnClick(Sender: TObject);
begin
  MsgPnl.ShowPnlCenter;
  MsgPnl.BringToFront;
  OpenTimeThread(PBar);
  OpenQryThread(QryCEHZB,MsgPnl,PBar,False,EndOpenQryHzb);
end;

procedure TFrmBGTSCEB.EndOpenQryHzb(Sender: TObject;QryisOk:Boolean);
begin
  MsgPnl.HidePnl;
  if QryisOk then begin
    OpenData;
  end;
end;

procedure TFrmBGTSCEB.CEHZBAfterPost(DataSet: TDataSet);
//var
//  FPH,CPGG,CLYJ:string;
//  Qry:TADOQuery;
begin
//  FPH:=Trim(DataSet.FieldByName('发票号').AsString);
//  CPGG:=Trim(DataSet.FieldByName('产品规格').AsString);
//  CLYJ:=Trim(DataSet.FieldByName('处理意见').AsString);
//  Qry:=TADOQuery.Create(Self);
//  Qry.Connection:=SvData.ADOC;
//  Qry.SQL.Text:='Update 明细数据二';
//  Qry.SQL.Add('  Set 处理意见='+addYH(CLYJ));
//  Qry.SQL.Add('Where 发票号='+AddYH(FPH));
//  Qry.SQL.Add(' and 产品规格='+addYH(CPGG));
//  Qry.SQL.Add(' ;');
//  Qry.SQL.Add('Update 明细数据一');
//  Qry.SQL.Add('  Set 处理意见='+addYH(CLYJ));
//  Qry.SQL.Add('Where 发票号='+AddYH(FPH));
//  Qry.SQL.Add(' and 产品规格='+addYH(CPGG));
//  try
//    try
//      Qry.ExecSQL;
//    except
//      CopyTo(Qry.SQL.Text);
//      ShowADOCError();
//    end;
//  finally
//    Qry.Free;
//  end;
end;

procedure TFrmBGTSCEB.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmBGTSCEB.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle=fsMDIChild then Action:=caFree;
end;

procedure TFrmBGTSCEB.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if CEHZB.State in [dsInsert,dsEdit] then CEHZB.Post;
end;

procedure TFrmBGTSCEB.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  OpenData;
end;

procedure TFrmBGTSCEB.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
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

procedure TFrmBGTSCEB.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:=Date - 30 ;
  cxDateEdit2.Date:=Date ;
  View1.CustRestoreFromIni();
end;

procedure TFrmBGTSCEB.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

procedure TFrmBGTSCEB.GoBtnClick(Sender: TObject);
begin
  OpenData;
end;

procedure TFrmBGTSCEB.OpenData;
var
  TranSQL:string;
begin
  TranSQL:='';
  if YearOf(cxDateEdit1.Date)>1910 then begin
    TranSQL:='(Convert(varchar(8),发票日期,112)>='+AddYH(cxDateEdit1.Date)+')';
  end;
  if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
    if TranSQL<>'' then TranSQL:=TranSQL+' and ';
    TranSQL:= TranSQL+ '(Convert(varchar(8),发票日期,112)<='+AddYH(cxDateEdit2.Date)+')';
  end;
  ReplaceSQLSet(CEHZB,TranSQL);
  try
    CEHZB.Filter:='';
    CEHZB.Filtered:=False;
    CEHZB.Open;
  except
    CopyTo(CEHZB.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmBGTSCEB.PrintBtnClick(Sender: TObject);
begin
  View1.ApplyDataSetFilterandOrder;
  ViewReport(Self,'报关退税差额表','报关退税差额表.RMF','');
end;

end.
