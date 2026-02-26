Unit BankHzbMore_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, TypePublic, AutoPnl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons,
  DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCurrencyEdit, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeelPainters, cxGridExportLink, cxButtonEdit, Printers, cxGridBandedTableView, cxGridDBBandedTableView;

Type
  TFrmBankHzbMoreMng = Class(TFrmBase)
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
    View1: TcxGridDBBandedTableView;
    View1TT: TcxGridDBBandedColumn;
    View1_BG: TcxGridDBBandedColumn;
    View1_IN: TcxGridDBBandedColumn;
    View1_OUT: TcxGridDBBandedColumn;
    View1_YE: TcxGridDBBandedColumn;
    Label3: TLabel;
    Chk1: TcxCheckBox;
    Chk2: TcxCheckBox;
    Chk3: TcxCheckBox;
    Chk4: TcxCheckBox;
    Label4: TLabel;
    BoxTT: TcxButtonEdit;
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
  Private
    { Private declarations }
    Procedure OpenData;
    procedure DropColumn;   //删除列
    procedure FreshColumn;  //刷新列
    procedure HideColumnByChk;  //根据CHK显示隐藏列
    procedure LoadChkState;  //刷新保存的ChK状态
  Public
    { Public declarations }
  End;

Var
  FrmBankHzbMoreMng: TFrmBankHzbMoreMng;

Procedure OpenBankHzbMoreMng;   //打开出纳报告单,分栏格式

Implementation

Uses
  Sv_Data, MyPublic, Values, FKRec_Edit, SKRec_Edit, PrintGrid, Sel_Bank, BankAcc_Mng, CashAcc_Mng;

{$R *.dfm}

Procedure OpenBankHzbMoreMng;   //打开出纳报告单,分栏格式
Begin
  FrmBankHzbMoreMng := TFrmBankHzbMoreMng.Create(Application.MainForm);
  ShowMdiForm(FrmBankHzbMoreMng);
End;

procedure TFrmBankHzbMoreMng.BoxTTPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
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

Procedure TFrmBankHzbMoreMng.BtnExitClick(Sender: TObject);
Begin
  Inherited;
  Close;
End;

procedure TFrmBankHzbMoreMng.BtnExportClick(Sender: TObject);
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

Procedure TFrmBankHzbMoreMng.BtnSeeClick(Sender: TObject);
Begin
  Inherited;
  OpenData;
End;

procedure TFrmBankHzbMoreMng.LoadChkState;  //刷新保存的ChK状态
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

procedure TFrmBankHzbMoreMng.Chk1Click(Sender: TObject);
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

procedure TFrmBankHzbMoreMng.DropColumn;  //删除列
var
  Idx:Integer;
begin
  for Idx := View1.ColumnCount-1 downto 1 do Begin
    View1.Columns[Idx].Free;
  End;
  for Idx := View1.Bands.Count -1 downto 1 do Begin
    View1.Bands[Idx].Free;
  End;
end;

procedure TFrmBankHzbMoreMng.FreshColumn;  //刷新列
var
  Qry:TADOQuery;
  YH:string;
  Band:TcxGridBand;
  Clm:TcxGridDBBandedColumn;
begin
  Qry:=CreateAdoQ();
  View1.BeginUpdate;
  try
    DropColumn;  //删除列

    Qry.SQL.Add('SELECT '' 现金 '' AS 银行名称 ');
    Qry.SQL.Add('		UNION  ');
    Qry.SQL.Add('   SELECT DISTINCT 银行名称 From F_开户银行 WHERE 银行名称>SPACE(0) ');
    Qry.SQL.Add('		UNION  ');
    Qry.SQL.Add('		SELECT DISTINCT 付款银行 as 银行名称 FROM 付款记录 WHERE 付款银行>SPACE(0) ');
    Qry.SQL.Add('		UNION  ');
    Qry.SQL.Add('		SELECT DISTINCT 收款银行 as 银行名称 FROM 收款记录 WHERE 收款银行>SPACE(0) ');
    Qry.SQL.Add('		ORDER BY 银行名称 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      YH := Trim(GetSS(Qry,'银行名称'));
      Band := View1.Bands.Add;
      Band.Caption := YH;
      if True then begin   // Chk1.Checked
        Clm := View1.CreateColumn;
        Clm.DataBinding.FieldName := Format('%s_BG',[YH]);
        Clm.Caption := '期初';
        Clm.Width := 80;
        Clm.HeaderAlignmentHorz := taCenter;
        Clm.HeaderAlignmentVert := vaCenter;
        Clm.PropertiesClass := TcxCurrencyEditProperties;
        TcxCurrencyEditProperties(Clm.Properties).DisplayFormat := ',0.00';
        Clm.Visible := Chk1.Checked;
        Clm.Position.BandIndex := Band.Index;
      end;
      if True then begin   // Chk2.Checked
        Clm := View1.CreateColumn;
        Clm.DataBinding.FieldName := Format('%s_IN',[YH]);
        Clm.Caption := '收入';
        Clm.Width := 80;
        Clm.HeaderAlignmentHorz := taCenter;
        Clm.HeaderAlignmentVert := vaCenter;
        Clm.PropertiesClass := TcxCurrencyEditProperties;
        TcxCurrencyEditProperties(Clm.Properties).DisplayFormat := ',0.00';
        Clm.Visible := Chk2.Checked;
        Clm.Position.BandIndex := Band.Index;
      end;
      if True then begin   // Chk3.Checked
        Clm := View1.CreateColumn;
        Clm.DataBinding.FieldName := Format('%s_OUT',[YH]);
        Clm.Caption := '支出';
        Clm.Width := 80;
        Clm.HeaderAlignmentHorz := taCenter;
        Clm.HeaderAlignmentVert := vaCenter;
        Clm.PropertiesClass := TcxCurrencyEditProperties;
        TcxCurrencyEditProperties(Clm.Properties).DisplayFormat := ',0.00';
        Clm.Visible := Chk3.Checked;
        Clm.Position.BandIndex := Band.Index;
      end;
      if True then begin   // Chk4.Checked
        Clm := View1.CreateColumn;
        Clm.DataBinding.FieldName := Format('%s_YE',[YH]);
        Clm.Caption := '余额';
        Clm.Width := 80;
        Clm.HeaderAlignmentHorz := taCenter;
        Clm.HeaderAlignmentVert := vaCenter;
        Clm.PropertiesClass := TcxCurrencyEditProperties;
        TcxCurrencyEditProperties(Clm.Properties).DisplayFormat := ',0.00';
        Clm.Visible := Chk4.Checked;
        Clm.Position.BandIndex := Band.Index;
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmBankHzbMoreMng.HideColumnByChk; //根据CHK显示隐藏列
var
  Idx:Integer;
  sFld:string;
  Clm:TcxGridDBBandedColumn;
begin
  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter();
    for Idx := 0 to View1.ColumnCount - 1 do begin
      Clm := View1.Columns[Idx];
      sFld := Clm.DataBinding.FieldName;
      if Pos('_BG',sFld)>0 then begin
        Clm.Visible := Chk1.Checked;
      end;
      if Pos('_IN',sFld)>0 then begin
        Clm.Visible := Chk2.Checked;
      end;
      if Pos('_OUT',sFld)>0 then begin
        Clm.Visible := Chk3.Checked;
      end;
      if Pos('_YE',sFld)>0 then begin
        Clm.Visible := Chk4.Checked;
      end;
    end;
  finally
    MsgPnl.HidePnl;
    View1.EndUpdate;
  end;

end;

Procedure TFrmBankHzbMoreMng.OpenData;
Var
  sDay1, sDay2: String;
Begin
  MsgPnl.ShowPnlCenter();
  Try
    BtnSee.Enabled := False;

    sDay1 := FormatDateTime('yyyymmdd', cxDateEdit1.Date);
    sDay2 := FormatDateTime('yyyymmdd', cxDateEdit2.Date);
    AddPrnTask('出纳开始日期', sDay1);
    AddPrnTask('出纳终止日期', sDay2);

    If cdsMain.Active Then
      cdsMain.Close;
    cdsMain.SQL.Text := 'DBO.出纳报告单 ';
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

Procedure TFrmBankHzbMoreMng.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
  LoadChkState;  //刷新保存的ChK状态
  FreshColumn;  //刷新列
  View1.CreateDefaultFooter();
  OpenData;  //打开数据
End;

procedure TFrmBankHzbMoreMng.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  sFld,sTT,sBK,Date1,Date2:string;
begin
  inherited;
  if Assigned(ACellViewInfo)=False then Exit;
  sFld := ACellViewInfo.Item.DataBinding.FilterFieldName ;
  if Pos('_',sFld)<=0 then Exit;
  sTT := Trim(GetSS(cdsMain,'账户抬头'));
  sBK := sFld;
  sBK:= StringReplace(sBK,'_BG','',[rfIgnoreCase]);
  sBK:= StringReplace(sBK,'_IN','',[rfIgnoreCase]);
  sBK:= StringReplace(sBK,'_OUT','',[rfIgnoreCase]);
  sBK:= StringReplace(sBK,'_YE','',[rfIgnoreCase]);

  Date1 := DateToStr(cxDateEdit1.Date);
  Date2 := DateToStr(cxDateEdit2.Date);
  
  OpenBankAccMng(sTT,sBK,Date1,Date2); //打开银行流水账

end;

Procedure TFrmBankHzbMoreMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

Procedure TFrmBankHzbMoreMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
Begin
  Inherited;
  View1.SaveGridSet();
End;

procedure TFrmBankHzbMoreMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Fld:string;
  Kdx:Integer;
  YE:Double;
begin
  inherited;
  Fld := AViewInfo.Item.DataBinding.FilterFieldName;
  Kdx := AViewInfo.Item.Index;
  if (Pos('_BG',Fld)>0) or (Pos('_IN',Fld)>0) or (Pos('_OUT',Fld)>0) or (Pos('_YE',Fld)>0) then begin
    YE := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
    if YE<0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end;
  end;
end;

Procedure TFrmBankHzbMoreMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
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

End.

