Unit BankHzb_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, TypePublic, AutoPnl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons,
  DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCurrencyEdit, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeelPainters, cxGridExportLink, cxButtonEdit, Printers, cxGridBandedTableView,
  cxGridDBBandedTableView, ShellAPI;

Type
  TFrmBankHzbMng = Class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlTop: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    BtnSee: TSpeedButton;
    BtnExport: TSpeedButton;
    BtnExit: TSpeedButton;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxGrid1: TcxGrid;
    Level1: TcxGridLevel;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    Label3: TLabel;
    Chk1: TcxCheckBox;
    Chk2: TcxCheckBox;
    Chk3: TcxCheckBox;
    Chk4: TcxCheckBox;
    Label4: TLabel;
    BoxTT: TcxButtonEdit;
    View1: TcxGridDBTableView;
    View1TT: TcxGridDBColumn;
    View1BK: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1QC: TcxGridDBColumn;
    View1IN: TcxGridDBColumn;
    View1OUT: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    BtnMx: TSpeedButton;
    Procedure BtnExitClick(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure BtnSeeClick(Sender: TObject);
    Procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    Procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure BtnExportClick(Sender: TObject);
    procedure Chk1Click(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure BoxTTPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BtnMxClick(Sender: TObject);
  Private
    { Private declarations }
    Procedure OpenData;
    procedure HideColumnByChk;  //根据CHK显示隐藏列
    procedure LoadChkState;  //刷新保存的ChK状态
  Public
    { Public declarations }
  End;

Var
  FrmBankHzbMng: TFrmBankHzbMng;

Procedure OpenBankHzbMng;   //打开出纳报告单

Implementation

Uses
  Sv_Data, MyPublic, Values, FKRec_Edit, SKRec_Edit, PrintGrid, Sel_Bank, BankAcc_Mng, CashAcc_Mng;

{$R *.dfm}

Procedure OpenBankHzbMng;   //打开出纳报告单
Begin
  FrmBankHzbMng := TFrmBankHzbMng.Create(Application.MainForm);
  ShowMdiForm(FrmBankHzbMng);
End;

procedure TFrmBankHzbMng.BoxTTPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTT,sBK:string;
begin
  inherited;
  sTT:=BoxTT.Text;
  sBK:= '现金';
  if SelBank(sTT,sBK)=True then begin
    BoxTT.Text := sTT;
    BtnSee.Click;
  end;
end;

Procedure TFrmBankHzbMng.BtnExitClick(Sender: TObject);
Begin
  Inherited;
  Close;
End;

procedure TFrmBankHzbMng.BtnExportClick(Sender: TObject);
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
      sFile:= Dlg.FileName;
      ExportGridToExcel(sFile,cxGrid1,True,True);
      shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmBankHzbMng.BtnMxClick(Sender: TObject);
var
  sTT,sBK,Date1,Date2:string;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageWarning('要查看明细，请先选择一条记录!');
  end;

  sTT := Trim(GetSS(cdsMain,'账户抬头'));
  sBK := Trim(GetSS(cdsMain,'银行名称'));

  Date1 := DateToStr(cxDateEdit1.Date);
  Date2 := DateToStr(cxDateEdit2.Date);

  OpenBankAccMng(sTT,sBK,Date1,Date2); //打开银行流水账
  
end;

Procedure TFrmBankHzbMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;
End;

procedure TFrmBankHzbMng.LoadChkState;  //刷新保存的ChK状态
var
  sChk1,sChk2,sChk3,sChk4:string;
begin
  sChk1 := GetINIDef('出纳报告单','Chk1','','1');
  sChk2 := GetINIDef('出纳报告单','Chk2','','1');
  sChk3 := GetINIDef('出纳报告单','Chk3','','1');
  sChk4 := GetINIDef('出纳报告单','Chk4','','1');

  Chk1.Checked := SameText(sChk1,'1');
  Chk2.Checked := SameText(sChk2,'1');
  Chk3.Checked := SameText(sChk3,'1');
  Chk4.Checked := SameText(sChk4,'1');
  
end;

procedure TFrmBankHzbMng.Chk1Click(Sender: TObject);
begin
  inherited;
  if (Chk1.Checked=False) and (Chk2.Checked=False) and (Chk3.Checked=False) and (Chk4.Checked=False) then begin
    Chk4.Checked:=True;  //必须保持有一个必选
  end;

  SetINI('出纳报告单','Chk1',IIF(Chk1.Checked,'1','0'),'');
  SetINI('出纳报告单','Chk2',IIF(Chk2.Checked,'1','0'),'');
  SetINI('出纳报告单','Chk3',IIF(Chk3.Checked,'1','0'),'');
  SetINI('出纳报告单','Chk4',IIF(Chk4.Checked,'1','0'),'');

  HideColumnByChk;  //根据CHK显示隐藏列

end;


procedure TFrmBankHzbMng.HideColumnByChk; //根据CHK显示隐藏列
var
  Idx:Integer;
  sFld:string;
  Clm:TcxGridDBColumn;
begin
  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter();
    for Idx := 0 to View1.ColumnCount - 1 do begin
      Clm := View1.Columns[Idx];
      sFld := Clm.DataBinding.FieldName;
      if Pos('期初',sFld)>0 then begin
        Clm.Visible := Chk1.Checked;
      end;
      if Pos('收入',sFld)>0 then begin
        Clm.Visible := Chk2.Checked;
      end;
      if Pos('支出',sFld)>0 then begin
        Clm.Visible := Chk3.Checked;
      end;
      if Pos('余额',sFld)>0 then begin
        Clm.Visible := Chk4.Checked;
      end;
    end;
  finally
    MsgPnl.HidePnl;
    View1.EndUpdate;
  end;

end;

Procedure TFrmBankHzbMng.OpenData;
Var
  sDay1, sDay2, sTT: String;
Begin
  MsgPnl.ShowPnlCenter();
  Try
    BtnSee.Enabled := False;

    sDay1 := FormatDateTime('yyyymmdd', cxDateEdit1.Date);
    sDay2 := FormatDateTime('yyyymmdd', cxDateEdit2.Date);
    sTT   := Trim(BoxTT.Text);
    AddPrnTask('出纳开始日期', sDay1);
    AddPrnTask('出纳终止日期', sDay2);
    AddPrnTask('出纳账户抬头', sTT);

    If cdsMain.Active Then
      cdsMain.Close;
    cdsMain.SQL.Text := 'DBO.出纳报告单格式二 ';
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

Procedure TFrmBankHzbMng.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
  LoadChkState;  //刷新保存的ChK状态
  View1.LoadGridSet();
  OpenData;  //打开数据
End;

procedure TFrmBankHzbMng.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  BtnMx.Click;
end;

Procedure TFrmBankHzbMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

Procedure TFrmBankHzbMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

procedure TFrmBankHzbMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Fld:string;
  Kdx:Integer;
  YE:Double;
begin
  inherited;
  Fld := AViewInfo.Item.DataBinding.FilterFieldName;
  Kdx := AViewInfo.Item.Index;
  if (Pos('期初',Fld)>0) or (Pos('收入',Fld)>0) or (Pos('支出',Fld)>0) or (Pos('余额',Fld)>0) then begin
    YE := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
    if YE<0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end;
  end;
end;

Procedure TFrmBankHzbMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
Var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
Begin
  Exit;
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

End.

