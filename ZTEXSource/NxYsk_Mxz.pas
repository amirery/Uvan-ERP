unit NxYsk_Mxz;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxButtonEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxMaskEdit, cxDropDownEdit, Buttons, StdCtrls, AutoPnl,
  cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, Menus, ImgList, cxDBEdit,
  TypePublic, Printers, cxGridExportLink, cxCalendar, ShellAPI, cxLookAndFeelPainters;

type
  TFrmNxYskMxz = class(TFrmBase)
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxMenu1: TcxGridPopupMenu;
    PnlTop: TAutoPanel;
    PnlHdr: TAutoPanel;
    Bevel1: TBevel;
    SeeBtn: TSpeedButton;
    BtnPrint: TSpeedButton;
    ExitBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    PopupMenu1: TPopupMenu;
    autodzmnu: TMenuItem;
    custdzmnu: TMenuItem;
    N3: TMenuItem;
    noDzMnu: TMenuItem;
    N5: TMenuItem;
    othdzMnu: TMenuItem;
    Mnu01: TMenuItem;
    ImageList1: TImageList;
    N1: TMenuItem;
    E1: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    BoxGS: TcxComboBox;
    Label8: TLabel;
    BoxKHJC: TcxButtonEdit;
    BtnExport: TSpeedButton;
    View1JC: TcxGridDBColumn;
    View1Mon: TcxGridDBColumn;
    View1Day: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    View1BNo: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1LY: TcxGridDBColumn;
    View1FX: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    procedure ExitBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure BtnPrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure OpenData;
  public
    { Public declarations }
    DefassGS,DefaKhjc:string;
    DefaDay1,DefaDay2:TDateTime;
  end;

var
  FrmNxYskMxz: TFrmNxYskMxz;

procedure OpenNxYskMxz(ssGS,Khjc:string;Day1,Day2:TDateTime);  //打开内销应收款明细账

implementation

uses Sv_Data, MyPublic, Values, Show_Error, DsetOpr, PrintGrid, SelClient;

{$R *.dfm}

procedure OpenNxYskMxz(ssGS,Khjc:string;Day1,Day2:TDateTime);  //打开内销应收款明细账
begin
  FrmNxYskMxz:=TFrmNxYskMxz.Create(Application);
  FrmNxYskMxz.DefassGS := ssGS;
  FrmNxYskMxz.DefaKhjc := Khjc ;
  FrmNxYskMxz.DefaDay1 := Day1;
  FrmNxYskMxz.DefaDay2 := Day2;
  ShowMdiForm(FrmNxYskMxz);
end;

procedure TFrmNxYskMxz.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmNxYskMxz.FormShow(Sender: TObject);
begin
  inherited;
  View1.LoadGridSet();
  FreshComboBox(BoxGS.Properties.Items,'公司名称','简称','','默认 DESC');
  if DefassGS<>'' then BoxGS.Text := DefassGS
  else BoxGS.ItemIndex := 0;
  if DefaKhjc<>'' then begin
    BoxKHJC.Text := DefaKhjc;
  end;
  if DefassGS<>'' then begin
    cxDateEdit1.Date := DefaDay1;
    cxDateEdit2.Date := DefaDay2;
  end;
end;

procedure TFrmNxYskMxz.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  if DefassGS<>'' then OpenData;  //打开数据
end;

procedure TFrmNxYskMxz.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmNxYskMxz.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx1,Kdx2:Integer;
  FX,YE:Double;
begin
  inherited;
  Kdx1:=View1.GetItemIndex('方向');
  if Kdx1<>-1 then begin
    FX := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx1]);
    if FX=-1 then begin
      ACanvas.Font.Color := clRed;
    end;
  end;
  Kdx2:=View1.GetItemIndex('余额');
  if (Kdx2<>-1) and (AViewInfo.Item.Index=Kdx2) then begin
    YE := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx2]);
    if YE<0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clBlack;
    end;
  end;
end;

procedure TFrmNxYskMxz.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmNxYskMxz.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:string;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := Format('%s-%s-%s.xls',[PnlTop.Caption,BoxKHJC.Text,FormatDateTime('yyyymmdd',Date)]);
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

procedure TFrmNxYskMxz.BtnPrintClick(Sender: TObject);
var
  subttl:string;
begin
  inherited;
  subttl := Format('客户简称：%s',[BoxKhJC.Text]);
  PrintGridView(View1,nil,'内销应收账款明细账',subttl,poLandscape);
end;

procedure TFrmNxYskMxz.OpenData;
var
  ssGS,Khjc,Day1,Day2:string;
begin
  if BoxGS.ItemIndex=-1 then BoxGS.ItemIndex:=0;
  ssGS := BoxGS.Properties.Items[BoxGS.ItemIndex];
  Khjc := BoxKHJC.Text;
  Day1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  Day2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);

  AddPrnTask('内销应收明细所属公司',ssGS);
  AddPrnTask('内销应收明细客户简称',Khjc);
  AddPrnTask('内销应收明细开始日期',Day1);
  AddPrnTask('内销应收明细终止日期',Day2);

  try
    if cdsMain.Active then cdsMain.Close;
    cdsMain.SQL.Text := ' DBO.内销应收账款明细账 ';
    cdsMain.Open;
  except on E: Exception do
    ShowADOCError(cdsMain,E);
  end;


end;

end.
