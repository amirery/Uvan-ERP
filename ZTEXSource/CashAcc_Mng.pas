Unit CashAcc_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, TypePublic, AutoPnl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons,
  DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCurrencyEdit, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeelPainters, cxGridExportLink, Printers, cxButtonEdit;

Type
  TFrmCashAccMng = Class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlTop: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    BoxTxt: TcxTextEdit;
    BtnSee: TSpeedButton;
    BtnPrint: TSpeedButton;
    BtnExport: TSpeedButton;
    BtnExit: TSpeedButton;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    View1Day: TcxGridDBColumn;
    View1IN: TcxGridDBColumn;
    View1OUT: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1LY: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    Label4: TLabel;
    BoxTT: TcxButtonEdit;
    Procedure BtnExitClick(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    Procedure BtnSeeClick(Sender: TObject);
    Procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    Procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure BtnPrintClick(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure BoxTTPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
  Private
    { Private declarations }
    Procedure OpenData;
    procedure LoadDefaTT;  //装载默认的抬头
  Public
    { Public declarations }
  End;

Var
  FrmCashAccMng: TFrmCashAccMng;

Procedure OpenCashAccMng;   //打开现金流水账

Implementation

Uses
  Sv_Data, MyPublic, Values, FKRec_Edit, SKRec_Edit, PrintGrid, Sel_Bank;

{$R *.dfm}

Procedure OpenCashAccMng;   //打开现金流水账
Begin
  FrmCashAccMng := TFrmCashAccMng.Create(Application.MainForm);
  ShowMdiForm(FrmCashAccMng);
End;

procedure TFrmCashAccMng.BoxTTPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTT,sBK:string;
begin
  inherited;
  sTT:=BoxTT.Text;
  sBK:= '现金';
  if SelBank(sTT,sBK)=True then begin
    BoxTT.Text := sTT;
    SetINI('财务与出纳','现金账抬头',sTT,'');
    BtnSee.Click;
  end;
end;

Procedure TFrmCashAccMng.BtnExitClick(Sender: TObject);
Begin
  Inherited;
  Close;
End;

procedure TFrmCashAccMng.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:string;
begin
  sFile := Format('%s %s-%s.xls',[PnlTitle.Caption,FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmCashAccMng.BtnPrintClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,PnlTitle.Caption,'',poPortrait);
end;

Procedure TFrmCashAccMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;
End;

Procedure TFrmCashAccMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
Begin
  Inherited;
  cxDateEdit2.Date := MonEndDay(cxDateEdit1.Date);
End;

procedure TFrmCashAccMng.LoadDefaTT;  //装载默认的抬头
var
  sTT:string;
begin
  sTT := GetINI('财务与出纳','现金账抬头','');
  if sTT='' then sTT := GetDefaGsmc(True,'简称');
  BoxTT.Text := sTT;
end;

Procedure TFrmCashAccMng.OpenData;
Var
  sDay1, sDay2, sTT, sTxt: String;
Begin
  MsgPnl.ShowPnlCenter();
  Try
    BtnSee.Enabled := False;
    sDay1 := FormatDateTime('yyyymmdd', cxDateEdit1.Date);
    sDay2 := FormatDateTime('yyyymmdd', cxDateEdit2.Date);
    sTT   := Trim(BoxTT.Text);
    sTxt  := Trim(BoxTxt.Text);
    AddPrnTask('现金开始日期', sDay1);
    AddPrnTask('现金终止日期', sDay2);
    AddPrnTask('现金账户名称', sTT);
    AddPrnTask('现金查询文本', sTxt);

    If cdsMain.Active Then
      cdsMain.Close;
    cdsMain.SQL.Text := 'DBO.现金流水账 ';
    Try
      cdsMain.Open;
    Except
      On E: Exception Do
        ShowADOCError(cdsMain, E);
    End;
  Finally
    BtnSee.Enabled := True;
    MsgPnl.HidePnl;
  End;

End;

Procedure TFrmCashAccMng.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
  LoadDefaTT;  //装载默认的抬头
  View1.LoadGridSet();  //恢复本地存储的表格格式
  OpenData;  //打开数据
End;

Procedure TFrmCashAccMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

Procedure TFrmCashAccMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

procedure TFrmCashAccMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx:Integer;
  YE:Double;
begin
  inherited;
  Kdx := View1.GetItemIndex('期末余额');
  if (Kdx>-1) and (AViewInfo.Item.Index=Kdx) then begin
    YE := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
    if YE<0 then begin
      if AViewInfo.Selected then begin
        ACanvas.Font.Color := clRed;
      end else begin
        ACanvas.Font.Color := clRed;
      end;
    end;
  end;
end;

Procedure TFrmCashAccMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
Var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
Begin
  If Not (AViewInfo Is TcxGridIndicatorRowItemViewInfo) Then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo As TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  If AIndicatorViewInfo.GridRecord.Selected Then
    AStyle := SvData.styleSelected
  Else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds, ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter, False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1), AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
End;

procedure TFrmCashAccMng.View1DblClick(Sender: TObject);
var
  BH,LY:string;
begin
  inherited;
  LY:=GetSS(cdsMain,'来源');
  BH:=GetSS(cdsMain,'单据编号');
  if Pos('收款',LY)>0 then Begin
    OpenSKRecEdit(BH,nil,btReadOnly);
  End else
  if Pos('付款',LY)>0 then Begin
    OpenFKRecEdit(BH,nil,btReadOnly);
  End;
end;

End.

