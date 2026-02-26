Unit BankAcc_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, TypePublic, AutoPnl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons,
  DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCurrencyEdit, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeelPainters, cxGridExportLink, cxButtonEdit, Printers;

Type
  TFrmBankAccMng = Class(TFrmBase)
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
    Label5: TLabel;
    BoxTT: TcxButtonEdit;
    BoxBK: TcxButtonEdit;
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
  Public
    { Public declarations }
    TT:string;
    BK:string;
    Date1:string;
    Date2:string;
  End;

Var
  FrmBankAccMng: TFrmBankAccMng;

Procedure OpenBankAccMng(vTT:string='';vBK:string='';vDate1:string='';vDate2:string='');   //打开银行流水账

Implementation

Uses
  Sv_Data, MyPublic, Values, FKRec_Edit, SKRec_Edit, PrintGrid, Sel_Bank;

{$R *.dfm}

Procedure OpenBankAccMng(vTT:string='';vBK:string='';vDate1:string='';vDate2:string='');   //打开银行流水账
Begin
  FrmBankAccMng := TFrmBankAccMng.Create(Application.MainForm);
  FrmBankAccMng.TT := vTT;
  FrmBankAccMng.BK := vBK;
  FrmBankAccMng.Date1 := vDate1;
  FrmBankAccMng.Date2 := vDate2;
  ShowMdiForm(FrmBankAccMng);
End;

procedure TFrmBankAccMng.BoxTTPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTT,sBK:string;
begin
  inherited;
  sTT:=BoxTT.Text;
  sBK:= BoxBK.Text;
  if SelBank(sTT,sBK)=True then begin
    BoxTT.Text := sTT;
    BoxBK.Text := sBK;
  end;
end;

Procedure TFrmBankAccMng.BtnExitClick(Sender: TObject);
Begin
  Inherited;
  Close;
End;

procedure TFrmBankAccMng.BtnExportClick(Sender: TObject);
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

procedure TFrmBankAccMng.BtnPrintClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,PnlTitle.Caption,'',poPortrait);
end;

Procedure TFrmBankAccMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;
End;

Procedure TFrmBankAccMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
Begin
  Inherited;
  cxDateEdit2.Date := MonEndDay(cxDateEdit1.Date);
End;

Procedure TFrmBankAccMng.OpenData;
Var
  sTT,sBK,sDay1, sDay2, sTxt: String;
Begin
  sTT := Trim(BoxTT.Text);
  sBK := Trim(BoxBK.Text);
  if sTT='' then begin
    MessageError('错误：要查询银行账，请先选择一个账户抬头!');
    Exit;
  end;
  if sBK='' then begin
    MessageError('错误：要查询银行账，请先选择一个银行名称!');
    Exit;
  end;
  
  MsgPnl.ShowPnlCenter();
  Try
    BtnSee.Enabled := False;

    sDay1 := FormatDateTime('yyyymmdd', cxDateEdit1.Date);
    sDay2 := FormatDateTime('yyyymmdd', cxDateEdit2.Date);
    sTxt := Trim(BoxTxt.Text);
    AddPrnTask('银行账户抬头', sTT);
    AddPrnTask('银行账户名称', sBK);
    AddPrnTask('银行开始日期', sDay1);
    AddPrnTask('银行终止日期', sDay2);
    AddPrnTask('银行查询文本', sTxt);

    If cdsMain.Active Then
      cdsMain.Close;
    cdsMain.SQL.Text := 'DBO.银行流水账 ';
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

Procedure TFrmBankAccMng.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  BoxTT.Text := TT;
  BoxBK.Text := BK;
  if Date1>'' then begin
    cxDateEdit1.Date := StrToDate(Date1);
  end else begin
    cxDateEdit1.Date := MonFirstDay(Date);
  end;
  if Date2>'' then begin
    cxDateEdit2.Date := StrToDate(Date2);
  end else begin
    cxDateEdit2.Date := MonEndDay(Date);
  end;
  View1.LoadGridSet();  //恢复本地存储的表格格式
  if Trim(BoxTT.Text)>'' then begin
    OpenData;  //打开数据
  end;
End;

Procedure TFrmBankAccMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

Procedure TFrmBankAccMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

procedure TFrmBankAccMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  sFld:string;
  Kdx:Integer;
  JE:Double;
begin
  inherited;
  if Assigned(AViewInfo)=False then Exit;
  sFld := AViewInfo.Item.DataBinding.FilterFieldName;
  if SameText(sFld,'本期收入') Or SameText(sFld,'本期支出') Or SameText(sFld,'期末余额') then begin
    Kdx := AViewInfo.Item.Index;
    JE := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
    if JE<0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end;
  end;
end;

Procedure TFrmBankAccMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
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

procedure TFrmBankAccMng.View1DblClick(Sender: TObject);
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

