Unit YszkCx;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, cxDBData, cxCurrencyEdit, ExtCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, xpPanel, RXCtrls, StdCtrls,
  cxGridCustomPopupMenu, cxGridPopupMenu, ImgList, Buttons, AutoPnl, cxBlobEdit,
  cxGridBandedTableView, cxGridDBBandedTableView, cxContainer, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxPC, cxGridExportLink, Base_Frm, cxCheckBox;

Type
  TFrmYszkCx = Class(TFrmBase)
    Khwlz: TADOQuery;
    Khwlzs: TDataSource;
    AutoPanel1: TAutoPanel;
    ImageList1: TImageList;
    Bevel4: TBevel;
    SeeBtn: TBitBtn;
    ExitBtn: TBitBtn;
    MsgPnl: TPanel;
    GridMenu: TcxGridPopupMenu;
    KhWlzMx: TADOQuery;
    KhWlzMxs: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGridPopupMenu2: TcxGridPopupMenu;
    rxlbl1: TRxLabel;
    xpPanel1: TxpPanel;
    cxGrid2: TcxGrid;
    Level2: TcxGridLevel;
    spl1: TSplitter;
    OpenTimer: TTimer;
    View2: TcxGridDBBandedTableView;
    View2FPH: TcxGridDBBandedColumn;
    View2FPRQ: TcxGridDBBandedColumn;
    View2ZXJHRQ: TcxGridDBBandedColumn;
    View2KHJC: TcxGridDBBandedColumn;
    View2RMBYSK: TcxGridDBBandedColumn;
    View2USDYSK: TcxGridDBBandedColumn;
    View2RMBFPJE: TcxGridDBBandedColumn;
    View2USDFPJE: TcxGridDBBandedColumn;
    View2RMBJHJE: TcxGridDBBandedColumn;
    View2USDJHJE: TcxGridDBBandedColumn;
    View2RMBKF: TcxGridDBBandedColumn;
    View2USDKF: TcxGridDBBandedColumn;
    View2RMBYSZK: TcxGridDBBandedColumn;
    View2USDYSZK: TcxGridDBBandedColumn;
    View2TDRQ: TcxGridDBBandedColumn;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    View1KHJC: TcxGridDBBandedColumn;
    View1KHMC: TcxGridDBBandedColumn;
    View1RMBFPJE: TcxGridDBBandedColumn;
    View1USDFPJE: TcxGridDBBandedColumn;
    View1RMBYSK: TcxGridDBBandedColumn;
    View1USDYSK: TcxGridDBBandedColumn;
    View1RMBJHJE: TcxGridDBBandedColumn;
    View1USDJHJE: TcxGridDBBandedColumn;
    View1RMBKF: TcxGridDBBandedColumn;
    View1USDKF: TcxGridDBBandedColumn;
    View1RMBYSZK: TcxGridDBBandedColumn;
    View1USDYSZK: TcxGridDBBandedColumn;
    Level1: TcxGridLevel;
    cxGrid3: TcxGrid;
    ViewC: TcxGridDBBandedTableView;
    LvC: TcxGridLevel;
    cxGridPopupMenu3: TcxGridPopupMenu;
    cdsMonHZ: TADOQuery;
    dsMonHZ: TDataSource;
    ViewCDKH: TcxGridDBBandedColumn;
    ViewCDYFK: TcxGridDBBandedColumn;
    ViewCD30: TcxGridDBBandedColumn;
    ViewCD60: TcxGridDBBandedColumn;
    ViewCD90: TcxGridDBBandedColumn;
    ViewCD120: TcxGridDBBandedColumn;
    ViewCD120up: TcxGridDBBandedColumn;
    ViewCDFKFS: TcxGridDBBandedColumn;
    cxTabSheet3: TcxTabSheet;
    Label1: TLabel;
    BtnExport: TBitBtn;
    ChkNoZero: TcxCheckBox;
    Procedure SeeBtnClick(Sender: TObject);
    Procedure CheckBox1Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    procedure KhwlzBeforeOpen(DataSet: TDataSet);
    procedure KhwlzAfterOpen(DataSet: TDataSet);
    procedure KhwlzAfterScroll(DataSet: TDataSet);
    procedure xpPanel1AfterMinimized(Sender: TxpPanel;
      ASizeRestored: Boolean);
    procedure ExitBtnClick(Sender: TObject);
    procedure chkBindClientBoxClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View2KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure spl1Moved(Sender: TObject);
    procedure View2DblClick(Sender: TObject);
    procedure View2KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxPage1Change(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View2ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View2ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnExportClick(Sender: TObject);
    procedure ChkNoZeroClick(Sender: TObject);
  Private
    { Private declarations }
    FatChange:Boolean;
    PendDate:string;
    Procedure ShowMsg(Msg: String = ''); //显示信息
    Procedure HideMsg; //隐藏信息
    Procedure OpenKhYsk; //立即查询客户应收款
    Procedure OpenWlzMx(Khmc:String;ForceReOpen:Boolean=False);   //打开往来帐的详细
    procedure OpenALLYZK;   
  Public
    { Public declarations }
  End;

Var
  FrmYszkCx: TFrmYszkCx;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values, PrintGrid, uBillInput, InMoney, Grid_Style, DsetOpr, DateUtils;

{$R *.dfm}

Procedure TFrmYszkCx.ShowMsg(Msg: String = ''); //显示信息
Begin
  Screen.Cursor := crSQLWait;
  If MsgPnl.Tag < 1 Then Begin
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
    MsgPnl.Tag := 1;
    MsgPnl.BringToFront;
  End;
  If Not MsgPnl.Visible Then MsgPnl.Visible := True;
  If Msg <> '' Then
    MsgPnl.Caption := Msg;
  Application.ProcessMessages;
End;

procedure TFrmYszkCx.spl1Moved(Sender: TObject);
begin
  SetINI(Self.ClassName,'xpPanel1Height',IntToStr(xpPanel1.Height),'');
end;

procedure TFrmYszkCx.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled:=False;
  cxPage1.ActivePageIndex := 0;
  OpenKhYsk;
end;

procedure TFrmYszkCx.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  View1.CustSaveToIni();
end;

procedure TFrmYszkCx.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  View1.CustSaveToIni();
end;

procedure TFrmYszkCx.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxYs1,KdxYs2:Integer;
  Ys1,Ys2:Double;
begin
  KdxYs1 := View1.GetItemIndex('RMB应收帐款');
  KdxYs2 := View1.GetItemIndex('USD应收账款');
  if (KdxYs1<>-1) and (AViewInfo.Item.Index=KdxYs1) then begin
    Ys1 := toF(AViewInfo.GridRecord.Values[KdxYs1]);
    if Ys1<0 then begin
      ACanvas.Brush.Color := clRed;
    end;
  end;
  if (KdxYs2<>-1) and (AViewInfo.Item.Index=KdxYs2) then begin
    Ys2 := toF(AViewInfo.GridRecord.Values[KdxYs2]);
    if Ys2<0 then begin
      ACanvas.Brush.Color := clRed;
    end;
  end;
end;

procedure TFrmYszkCx.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    if Assigned(View1.DataController.DataSet) then begin
      if (View1.DataController.DataSet is TADOQuery) then begin
        CopyTo((View1.DataController.DataSet as TADOQuery).SQL.Text);
        ShowMessage((View1.DataController.DataSet as TADOQuery).SQL.Text);
      end;
      if (View1.DataController.DataSet is TADODataSet) then begin
        CopyTo((View1.DataController.DataSet as TADODataSet).CommandText);
        ShowMessage((View1.DataController.DataSet as TADODataSet).CommandText);
      end;
    end;
  end;
end;

procedure TFrmYszkCx.View1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F4: begin
             CopyTo(KhWlz.SQL.Text);
             MessageInformation(KhWlz.SQL.Text);
           end;
  end;
end;

procedure TFrmYszkCx.View2ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  View2.CustSaveToIni();
end;

procedure TFrmYszkCx.View2ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  View2.CustSaveToIni();
end;

procedure TFrmYszkCx.View2CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxYs1,KdxYs2:Integer;
  Ys1,Ys2:Double;
begin
  KdxYs1 := View2.GetItemIndex('RMB应收账款');
  KdxYs2 := View2.GetItemIndex('USD应收账款');
  if (KdxYs1<>-1) then begin
    Ys1 := toF(AViewInfo.GridRecord.Values[KdxYs1]);
    if Ys1<0 then begin
      ACanvas.Brush.Color := clRed;
    end;
  end;
  if (KdxYs2<>-1) then begin
    Ys2 := toF(AViewInfo.GridRecord.Values[KdxYs2]);
    if Ys2<0 then begin
      ACanvas.Brush.Color := clRed;
    end;
  end;
end;

procedure TFrmYszkCx.View2DblClick(Sender: TObject);
var
  FPH:String;       // ,TS
begin
  FPH := GetSS(KhWlzMx,'发票号');
//  TS := GetSS(KhWlzMx,'提示');
//  if SameText('收款',TS)=True then begin
////    OpenInMoney(
//  end else begin
    OpenBill(FPH,nil,False);
//  end;

end;

procedure TFrmYszkCx.View2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    if Assigned(View2.DataController.DataSet) then begin
      if (View2.DataController.DataSet is TADOQuery) then begin
        CopyTo((View2.DataController.DataSet as TADOQuery).SQL.Text);
        ShowMessage((View2.DataController.DataSet as TADOQuery).SQL.Text);
      end;
      if (View2.DataController.DataSet is TADODataSet) then begin
        CopyTo((View2.DataController.DataSet as TADODataSet).CommandText);
        ShowMessage((View2.DataController.DataSet as TADODataSet).CommandText);
      end;
    end;
  end;
end;

procedure TFrmYszkCx.View2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F4: begin
             CopyTo(KhWlzMx.SQL.Text);
             MessageInformation(KhWlzMx.SQL.Text);
           end;
  end;
end;

Procedure TFrmYszkCx.HideMsg; //隐藏信息
Begin
  Screen.Cursor := crDefault;
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

procedure TFrmYszkCx.chkBindClientBoxClick(Sender: TObject);
var
  KhMc:string;
begin
  KhMc:= Trim(Khwlz.FieldByName('客户简称').AsString);
  OpenWlzMx(KhMc);
end;

procedure TFrmYszkCx.ChkNoZeroClick(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;

procedure TFrmYszkCx.cxPage1Change(Sender: TObject);
begin
  case cxPage1.ActivePageIndex of
    0,1: cxGrid2.Parent := xpPanel1;
    2: begin
         cxGrid2.Parent := cxTabSheet3;
         xpPanel1.Minimized := True;
       end;
  end;
  SeeBtn.Click;
end;

procedure TFrmYszkCx.BtnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:string;
begin
  sFile := Format('%s-%s.xls',[rxlbl1.Caption,cxPage1.ActivePage.Caption]);
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      case cxPage1.ActivePageIndex of
        0: ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
        1: ExportGridToExcel(Dlg.FileName,cxGrid3,True,True);
        2: ExportGridToExcel(Dlg.FileName,cxGrid2,True,True);
      end;
    end;
    if FileExists(Dlg.FileName) then begin
      MessageInformation('数据已导出至文件：'+#13+Dlg.FileName);
    end;
  finally
    Dlg.Free;
  end;
end;

Procedure TFrmYszkCx.CheckBox1Click(Sender: TObject);
Begin
  SeeBtn.Click; {重新查询数据}
End;

Procedure TFrmYszkCx.FormShow(Sender: TObject);
var
  sHgt:string;
Begin
  sHgt := GetINI(Self.ClassName,'xpPanel1Height','');
  if StrToIntDef(sHgt,0)>0 then begin
    xpPanel1.Height := StrToIntDef(sHgt,0);
  end;
  View1.CustRestoreFromIni();
  View2.CustRestoreFromIni();
End;

Procedure TFrmYszkCx.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If Formstyle = FsMdiChild Then Action := CaFree;
End;

procedure TFrmYszkCx.OpenALLYZK;
begin
  OpenWlzMx('所有客户',True);
end;

Procedure TFrmYszkCx.OpenKhYsk; //立即查询客户应收款
Begin
  Try
    ShowMsg(); //显示信息
    AddPrnTask('应收帐款余额非零',IIF(ChkNoZero.Checked,'1','0'));

    If KhWlz.Active Then KhWlz.Close;
    PendDate:='';
    if Khwlz.Active then Khwlz.Close;
    Khwlz.SQL.Text := '应收帐款余额 '+addYH(PendDate);
    KhWlz.Open;
    OpenWlzMx(GetSS(Khwlz,'客户简称'));
  Finally
    HideMsg; //隐藏信息
  End;
End;

Procedure TFrmYszkCx.SeeBtnClick(Sender: TObject);
Begin
  Try
    SeeBtn.Enabled := False;
    BtnExport.Enabled := False;
    case cxPage1.ActivePageIndex of
      0: OpenKhYsk; //立即查询客户应收款
      1: cdsMonHZ.Open;
      2: OpenALLYZK;
    end;
    
  Finally
    SeeBtn.Enabled := True;
    BtnExport.Enabled := True;
  End;
End;

Procedure TFrmYszkCx.OpenWlzMx(Khmc:String;ForceReOpen:Boolean=False);   //打开往来帐的详细
Begin
  Try
    ShowMsg(); //显示信息
    With KhWlzMx Do Begin
      If Active Then Close;
      SQL.Clear;
      SQL.Add('dbo.应收帐款余额明细 '+addYH(Khmc)+','+addYH(PendDate) );
      Try
        Open;
      Except
        CopyTo(SQL.Text);
      End;
    End;
  Finally
    HideMsg; //隐藏信息
  End;
End;

procedure TFrmYszkCx.KhwlzBeforeOpen(DataSet: TDataSet);
begin
  FatChange:=True;
end;

procedure TFrmYszkCx.KhwlzAfterOpen(DataSet: TDataSet);
begin
  FatChange:=False;
  OpenWlzMx(GetSS(DataSet,'客户简称'));
end;

procedure TFrmYszkCx.KhwlzAfterScroll(DataSet: TDataSet);
Var
  KhMc:String;
begin
  If FatChange Then Exit;
  If xpPanel1.Minimized Then Exit;
  KhMc:=Trim(DataSet.FieldByName('客户简称').AsString);
  OpenWlzMx(Khmc);   //打开往来帐的详细
end;

procedure TFrmYszkCx.xpPanel1AfterMinimized(Sender: TxpPanel;
  ASizeRestored: Boolean);
Var
  KhMc:String;
begin
  If Not KhWlz.Active Then Exit;
  If xpPanel1.Minimized Then Exit;
  KhMc:=Trim(KhWlz.FieldByName('客户简称').AsString);
  OpenWlzMx(Khmc,True);   //打开往来帐的详细
end;

procedure TFrmYszkCx.ExitBtnClick(Sender: TObject);
begin
  Close ;
end;

End.

