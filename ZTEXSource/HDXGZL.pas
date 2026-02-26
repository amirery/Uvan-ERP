unit HDXGZL;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, Buttons, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxLookAndFeelPainters, ADODB,
  cxCurrencyEdit, DateUtils;

type
  TFrmHDxgzl = class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    HdmcLbl: TLabel;
    Chk1: TCheckBox;
    cxDateEdit1: TcxDateEdit;
    Chk2: TCheckBox;
    cxDateEdit2: TcxDateEdit;
    SeeBtn: TSpeedButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    HDInfo: TADOQuery;
    HDinfos: TDataSource;
    View1FPH: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    View1HDMC: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1ZYQ: TcxGridDBColumn;
    View1YSFS: TcxGridDBColumn;
    View1QYG: TcxGridDBColumn;
    View1MDG: TcxGridDBColumn;
    View1FPSL: TcxGridDBColumn;
    View1FPJE: TcxGridDBColumn;
    View1YFJE: TcxGridDBColumn;
    View1RMBYF: TcxGridDBColumn;
    View1YFWBZFRQ: TcxGridDBColumn;
    View1YFBBZFRQ: TcxGridDBColumn;
    View1YFTK: TcxGridDBColumn;
    View1FPRQ: TcxGridDBColumn;
    Timer1: TTimer;
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure SeeBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDateEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure Chk1Click(Sender: TObject);
    procedure Chk2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FHDMC,FHDJC:String;
    procedure SetHdMc(const value:String);
  public
    { Public declarations }
    property HDMC:String read FHDMC write SetHdMc;
  end;

procedure OpenHDInfo(aHDMC:string;aHDJC:string='');  //打开货代相关信息

var
  FrmHDxgzl: TFrmHDxgzl;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

procedure OpenHDInfo(aHDMC:string;aHDJC:string='');  //打开货代相关信息
begin
  with TFrmHDxgzl.Create(Application) do begin
    HDMC:=aHDMC;
    FHDJC:=aHDMC;
    ShowModal;
    Free;
  end;
end;

procedure TFrmHDxgzl.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:= MonFirstDay(GoMonth(Date,-1));
  cxDateEdit2.Date:= MonEndDay(Date);
end;

procedure TFrmHDxgzl.SetHdMc(const value:String);
begin
  HdmcLbl.Caption:=Value;
  if FHDMC=value then Exit;
  FHDMC:=value;
end;

procedure TFrmHDxgzl.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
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

procedure TFrmHDxgzl.SeeBtnClick(Sender: TObject);
var
  TranSQL:string;
begin
  if SeeBtn.Enabled=False then Exit;
  FHDJC:=Trim(FHDJC);

  TranSQL:='Where (a.发票号=b.发票号 and a.发票号=c.发票号 and b.发票号=c.发票号)';
  TranSQL:=TranSQL+' and ((a.货代名称='+ADDYH(FHDMC)+')';
  if FHDJC<>'' then begin
    TranSQL:=TranSQL+' or (a.货代名称='+ADDYH(FHDJC)+')';
  end;
  TranSQL:=TranSQL+')';

  if Chk1.Checked and (Yearof(cxDateEdit1.Date)>1910) then begin
    TranSQL:=TranSQL+' and (convert(varchar(8),a.发票日期,112)>='+addyh(cxDateEdit1.Date)+')';
  end;
  if Chk2.Checked and (Yearof(cxDateEdit2.Date)>1910) then begin
    TranSQL:=TranSQL+' and (convert(varchar(8),a.发票日期,112)<='+addyh(cxDateEdit2.Date)+')';
  end;
  ReplaceSQLSet(HDInfo,TranSQL);
  try
    Screen.Cursor:=crSQLWait;
    SeeBtn.Enabled := False ;
    HDInfo.Open;
  finally
    Screen.Cursor:=crDefault;
    SeeBtn.Enabled := True ;
  end;
end;

procedure TFrmHDxgzl.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := False;
  SeeBtn.Click;
end;

procedure TFrmHDxgzl.cxDateEdit1PropertiesEditValueChanged(
  Sender: TObject);
begin
  SeeBtn.Click;
end;

procedure TFrmHDxgzl.cxDateEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  SeeBtn.Click;
end;

procedure TFrmHDxgzl.Chk1Click(Sender: TObject);
begin
  cxDateEdit1.Enabled:=Chk1.Checked;
  SeeBtn.Click;
end;

procedure TFrmHDxgzl.Chk2Click(Sender: TObject);
begin
  cxDateEdit2.Enabled:=Chk2.Checked;
  SeeBtn.Click;
end;

procedure TFrmHDxgzl.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle=fsMdiChild then Action:=caFree;
end;

end.
