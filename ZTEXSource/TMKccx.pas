unit TMKccx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxTextEdit, cxButtonEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxControls, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, DB, ADODB, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu,
  Printers, cxLookAndFeelPainters, ComCtrls, cxCurrencyEdit, cxCalendar,
  cxCheckBox, cxGridExportLink, Menus, jpeg, cxGridBandedTableView, cxGridDBBandedTableView,
  TypePublic, Pgt_Controls, PgtPanel;

type TFrmTMKccx = class(TFrmBase)
    pnlTop: TAutoPanel;
    pnlTop2: TAutoPanel;
    Label1: TLabel;
    BHBox: TcxButtonEdit;
    Label4: TLabel;
    MCBox: TcxTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    TMBox: TcxTextEdit;
    Label3: TLabel;
    SeeBtn: TBitBtn;
    exitBtn: TBitBtn;
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGridPopupMenu1: TcxGridPopupMenu;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    PBAR: TProgressBar;
    ExportBtn: TBitBtn;
    cxDateEdit1: TcxDateEdit;
    Label5: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label8: TLabel;
    YSBox: TcxTextEdit;
    GGBox: TcxTextEdit;
    btnClearbtn1: TSpeedButton;
    pm1: TPopupMenu;
    MnuE1: TMenuItem;
    N1: TMenuItem;
    MnuInitSet: TMenuItem;
    imgTMBar: TImage;
    View1: TcxGridDBBandedTableView;
    View1TM: TcxGridDBBandedColumn;
    View1BM: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1GY: TcxGridDBBandedColumn;
    View1XG: TcxGridDBBandedColumn;
    View1QCXS: TcxGridDBBandedColumn;
    View1QCSL: TcxGridDBBandedColumn;
    View1BQRXS: TcxGridDBBandedColumn;
    View1BQRSL: TcxGridDBBandedColumn;
    View1BQCXS: TcxGridDBBandedColumn;
    View1BQCSL: TcxGridDBBandedColumn;
    View1QMXS: TcxGridDBBandedColumn;
    View1QMSL: TcxGridDBBandedColumn;
    PgtPanel1: TPgtPanel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBBandedTableView;
    Lv2: TcxGridLevel;
    cdsKWKC: TADOQuery;
    dsKwKC: TDataSource;
    View2TM: TcxGridDBBandedColumn;
    View2KW: TcxGridDBBandedColumn;
    View2XS: TcxGridDBBandedColumn;
    View2SL: TcxGridDBBandedColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure SeeBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure ExportBtnClick(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure btnClearbtn1Click(Sender: TObject);
    procedure MnuInitSetClick(Sender: TObject);
    procedure pm1Popup(Sender: TObject);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure View1DblClick(Sender: TObject);
    procedure View1QMXSPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1QMSLPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
  private
    { Private declarations }
    LastWarnInfo:string;
    LastTM:string;

    procedure ShowKWKCInfo(TM:string);  //显示库位库存信息
  public
    { Public declarations }
  end;

var
  FrmTMKccx: TFrmTMKccx;


implementation

uses
  Sv_Data, MyPublic, Values, Product_New, STRBarcodeFun, Kcsl_Mxz;

{$R *.dfm}

procedure TFrmTMKccx.BoxCPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  BHBox.Text := SelProduct();
  SeeBtn.Click;
end;

procedure TFrmTMKccx.btnClearbtn1Click(Sender: TObject);
begin
  inherited;
  TMBox.Text := '';
  BHBox.Text := '';
  MCBox.Text := '';
  GGBox.Text := '';
  YSBox.Text := '';
  SeeBtn.Click;
end;

procedure TFrmTMKccx.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;

procedure TFrmTMKccx.exitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmTMKccx.MnuInitSetClick(Sender: TObject);
var
  ZERODay:string;
begin
  inherited;
  ZERODay := Get_Prop('条码库存初始清零日期','20000101');
  if HasRight('AllowSetTMZERODay')=False then begin
    MessageInformation('条码库存初始清零日期:'+ZERODay);
    Exit;
  end;

  ZERODay := Copy(ZERODay,1,4)+'-'+Copy(ZERODay,5,2)+'-'+Copy(ZERODay,7,2);

  if InputQuery('条码库存初始清零日期','清零日期',ZERODay)=False then Exit;
  ZERODay:=StringReplace(ZERODay,'-','',[rfReplaceAll]);
  ZERODay:=StringReplace(ZERODay,'/','',[rfReplaceAll]);
  if (StrToIntDef(Copy(ZERODay,1,4),0)<1910) or
     (StrToIntDef(Copy(ZERODay,5,2),0)<1) or (StrToIntDef(Copy(ZERODay,5,2),0)>12) or
     (StrToIntDef(Copy(ZERODay,7,2),0)<1) or (StrToIntDef(Copy(ZERODay,7,2),0)>31) then begin
     MessageError('清零日期必须是8位数字，4位年份+2位月度+2位日期，如：'+formatDatetime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',Date));
     MnuInitSetClick(Sender);
     Exit;
  end;
  Set_Prop('条码库存初始清零日期',ZERODay);

end;

procedure TFrmTMKccx.OpenTimerTimer(Sender: TObject);
var
  opr:string;
begin
  inherited;
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := YearFirstDay(Date);
  cxDateEdit2.Date := Date;
  
  SeeBtn.Click;

  View1.LoadGridSet();

end;

procedure TFrmTMKccx.pm1Popup(Sender: TObject);
begin
  inherited;
  if HasRight('AllowSetTMZERODay')=True then begin
    MnuInitSet.Caption := '设置"条码库存初始清零日期"(&I)';
  end else begin
    MnuInitSet.Caption := '查看"条码库存初始清零日期"';
  end;
end;

procedure TFrmTMKccx.SeeBtnClick(Sender: TObject);
var
  Day1,Day2,sTM,sBH,sMC,sGG,sYS:string;
  sInfo:string;
begin
  Day1  := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  Day2  := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sTM := Trim(TMBox.Text);
  sBH := Trim(BHBox.Text);
  sMC := Trim(MCBox.Text);
  sGG := Trim(GGBox.Text);
  sYS := Trim(YSBox.Text);

  AddPrnTask('条码库存开始',Day1);
  AddPrnTask('条码库存终止',Day2);
  AddPrnTask('条码库存条码',sTM);
  AddPrnTask('条码库存编码',sBH);
  AddPrnTask('条码库存名称',sMC);
  AddPrnTask('条码库存规格',sGG);
  AddPrnTask('条码库存颜色',sYS);

  try
    msgPnl.ShowPnlCenter;
    if cdsMain.Active then cdsMain.Close;
    cdsMain.Open;
    msgPnl.HidePnl;
 except
    msgPnl.HidePnl;
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError('');
  end;
end;


procedure TFrmTMKccx.ShowKWKCInfo(TM: string);  //显示库位库存信息
var
  TranSQL:String;
begin
  if (TM='') and (cdsMain.Active) then begin
    TM := GetSS(cdsMain,'产品条码');
  end;
  if TM='' then Exit;

  if LastTM=TM then Exit;
  LastTM := TM;

  PgtPanel1.Caption := Format('条码[%s]库位库存详情',[TM]);
  TranSQL:='产品条码='+ADDYH(TM);
  ReplaceSQLSet(cdsKWKC,TranSQL);
  cdsKWKC.Open;

  PgtPanel1.Left := Self.Width - PgtPanel1.Width - 20;
  PgtPanel1.Top := Mouse.CursorPos.Y-80;
  PgtPanel1.Show;
  PgtPanel1.Visible := True;
  PgtPanel1.BringToFront;
end;

procedure TFrmTMKccx.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmTMKccx.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmTMKccx.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
//CustomDrawIndictor    代码   单元 cxLookAndFeelPainters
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

procedure TFrmTMKccx.View1DblClick(Sender: TObject);
var
  TM,sYM:string;
begin
  inherited;
  sYM:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  TM:=GetSS(cdsMain,'产品条码');
  OpenKcslMxz(sYM,TM,kcTM);
end;

procedure TFrmTMKccx.View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  TM:String;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  TM:=GetSS(cdsMain,'产品条码');
  if TM='' then Exit;
  DrawCodeBar(imgTMBar,TM,ctEAN13,2,True,80);
  if PgtPanel1.Visible then ShowKWKCInfo(TM);  //显示库位库存信息
  
end;

procedure TFrmTMKccx.View1QMSLPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  ShowKWKCInfo('');  //显示库位库存信息
end;

procedure TFrmTMKccx.View1QMXSPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  ShowKWKCInfo('');  //显示库位库存信息
end;

procedure TFrmTMKccx.ExportBtnClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  if msgPnl.Visible then msgPnl.Visible := False;
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

end.
