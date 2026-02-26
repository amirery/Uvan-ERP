Unit KCCX2_frm;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxTextEdit, cxButtonEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxControls, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, DB, ADODB, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu, Printers, cxLookAndFeelPainters,
  ComCtrls, cxCurrencyEdit, cxPC, cxRadioGroup, cxCalendar, cxCheckBox, TypePublic,
  cxGridExportLink;

Type
  TFrmKccx2 = Class(TFrmBase)
    pnlTop: TAutoPanel;
    pnlTop2: TAutoPanel;
    Label1: TLabel;
    BoxCPBH: TcxButtonEdit;
    Label4: TLabel;
    BoxCPMC: TcxTextEdit;
    Label6: TLabel;
    CPGGBox: TcxComboBox;
    Label7: TLabel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    exitBtn: TBitBtn;
    OpenTimer: TTimer;
    cdsML: TADOQuery;
    dsML: TDataSource;
    cxMenu1: TcxGridPopupMenu;
    JZBtn: TBitBtn;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    PBAR: TProgressBar;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    Label2: TLabel;
    cxRB1: TcxRadioButton;
    cxRadioButton1: TcxRadioButton;
    cxRadioButton2: TcxRadioButton;
    cxRadioButton3: TcxRadioButton;
    Label3: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label5: TLabel;
    cxDateEdit2: TcxDateEdit;
    Bevel1: TBevel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Lv2: TcxGridLevel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    Lv3: TcxGridLevel;
    cxGrid4: TcxGrid;
    View4: TcxGridDBTableView;
    Lv4: TcxGridLevel;
    DDHBox: TcxButtonEdit;
    Label16: TLabel;
    BoxGCJC: TcxButtonEdit;
    chkdy0: TcxCheckBox;
    Label18: TLabel;
    BoxColor: TcxTextEdit;
    Label15: TLabel;
    BoxHXMC: TcxTextEdit;
    lbl1: TLabel;
    BoxSCBM: TcxTextEdit;
    Label17: TLabel;
    boxYWY: TcxTextEdit;
    btnClearbtn1: TSpeedButton;
    ExportBtn: TBitBtn;
    cdsFL: TADOQuery;
    dsFL: TDataSource;
    cdsBCP: TADOQuery;
    dsBCP: TDataSource;
    cdsCP: TADOQuery;
    dsCP: TDataSource;
    View4CPBH: TcxGridDBColumn;
    View4CPMC: TcxGridDBColumn;
    View4CPGG: TcxGridDBColumn;
    View4QCXS: TcxGridDBColumn;
    View4QCSL: TcxGridDBColumn;
    View4BQRKXS: TcxGridDBColumn;
    View4BQRKSL: TcxGridDBColumn;
    View4QMXS: TcxGridDBColumn;
    View4QMSL: TcxGridDBColumn;
    View4BQCKXS: TcxGridDBColumn;
    View4BQCKSL: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1QCPS: TcxGridDBColumn;
    View1QCSL: TcxGridDBColumn;
    View1BQRKPS: TcxGridDBColumn;
    View1BQRKSL: TcxGridDBColumn;
    View1BQCKPS: TcxGridDBColumn;
    View1BQCKSL: TcxGridDBColumn;
    View1QMPS: TcxGridDBColumn;
    View1QMSL: TcxGridDBColumn;
    View2CPBH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2QCSL: TcxGridDBColumn;
    View2BQRKSL: TcxGridDBColumn;
    View2BQCKSL: TcxGridDBColumn;
    View2QMSL: TcxGridDBColumn;
    View3CPBH: TcxGridDBColumn;
    View3CPMC: TcxGridDBColumn;
    View3CPGG: TcxGridDBColumn;
    View3QCXS: TcxGridDBColumn;
    View3QCSL: TcxGridDBColumn;
    View3BQRKXS: TcxGridDBColumn;
    View3BQRKSL: TcxGridDBColumn;
    View3BQCKXS: TcxGridDBColumn;
    View3BQCKSL: TcxGridDBColumn;
    View3QMXS: TcxGridDBColumn;
    View3QMSL: TcxGridDBColumn;
    View3WFGC: TcxGridDBColumn;
    SetBtn: TSpeedButton;
    View1CIPIN: TcxGridDBColumn;
    View1CIPOUT: TcxGridDBColumn;
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure BoxCPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure exitBtnClick(Sender: TObject);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
    Procedure View1DblClick(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure JZBtnClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxRB1Click(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxGCJCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btnClearbtn1Click(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure SetBtnClick(Sender: TObject);
  Private
    { Private declarations }
    LastWarnInfo: String;
    FCPLX: TkcCPLX;    //产品类型
    procedure OpenML;    //打开 面料 查询数据
    procedure OpenFL;    //打开 辅料 查询数据
    procedure OpenBCP;  //打开 半成品 查询数据
    procedure OpenCP;    //打开 成品 查询数据
    Function hasOtherCond: Boolean;  //是不有其他查询条件，并清除
    Procedure setCPLX(Const Value: TkcCPLX);
    function GetCPLXName(vLX:TkcCPLX):string;   //返回产品类型对应的中文名称
    Procedure JZKCtoNextMon(thisMon, NextMon: String);  //结转库存至下一个月份
    Procedure unJZthisMonKC(thisMon, NextMon: String);  //取消结转库存至下一个月份
  Public
    { Public declarations }
    Property CPLX:TkcCPLX Read FCPLX Write setCPLX;
  End;

Var
  FrmKccx2: TFrmKccx2;

Implementation

Uses
  Sv_Data, MyPublic, Values, CK_QCYE, Product_New, PrintGrid, Kcsl_Mxz, Sel_DDH, SelClient;

{$R *.dfm}

{ TFrmKccx2 }

Procedure TFrmKccx2.BoxCPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Begin
  Inherited;
  BoxCPBH.Text := SelProduct();
End;

procedure TFrmKccx2.BoxGCJCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  BoxGCJC.Text := MySelClient('客户简称');
end;

procedure TFrmKccx2.btnClearbtn1Click(Sender: TObject);
begin
  inherited;
  DDHBox.Text := '';
  BoxGCJC.Text := '';
  BoxCPBH.Text := '';
  BoxCPMC.Text := '';
  CPGGBox.Text := '';
  BoxColor.Text := '';
  BoxHXMC.Text := '';
  BoxSCBM.Text := '';
  boxYWY.Text := '';
  SeeBtn.Click;
end;

Procedure TFrmKccx2.cxDateEdit1PropertiesCloseUp(Sender: TObject);
Begin
  Inherited;
  cxDateEdit2.Date := MonEndDay(cxDateEdit1.Date);
End;

procedure TFrmKccx2.cxRB1Click(Sender: TObject);
begin
  inherited;
  case (Sender as TcxRadioButton).Tag of
    1: CPLX := kcML;
    2: CPLX := kcFL;
    3: CPLX := kcBCP;
    4: CPLX := kcCP;
  end;
  case CPLX of
    kcML:  if cdsML.Active=False then SeeBtn.Click;
    kcFL:  if cdsFL.Active=False then SeeBtn.Click;
    kcBCP: if cdsBCP.Active=False then SeeBtn.Click;
    kcCP:  if cdsCP.Active=False then SeeBtn.Click;
  end;
end;

procedure TFrmKccx2.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  DDHBox.Text := SelDDH('');
end;

Procedure TFrmKccx2.exitBtnClick(Sender: TObject);
Begin
  Inherited;
  Close;
End;

procedure TFrmKccx2.ExportBtnClick(Sender: TObject);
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
      case CPLX of
        kcML:  ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
        kcFL:  ExportGridToExcel(Dlg.FileName,cxGrid2,True,True);
        kcBCP: ExportGridToExcel(Dlg.FileName,cxGrid3,True,True);
        kcCP:  ExportGridToExcel(Dlg.FileName,cxGrid4,True,True);
      end;
      MessageConfirmation('恭喜,数据已导出！'+#13+'文件:'+Dlg.FileName);
    end;
  finally
    Dlg.Free;
  end;
end;

Procedure TFrmKccx2.FormCreate(Sender: TObject);
Begin
  Inherited;
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
  CPLX := kcML;   //初始界面为面料查询
End;

Procedure TFrmKccx2.FormShow(Sender: TObject);
Begin
  Inherited;
  JZBtn.Enabled := (Pos('AllowJZKC', PMenu) > 0) Or IsAdmin;
End;


Function TFrmKccx2.hasOtherCond: Boolean;
Begin
  Result := False;
  If DDHBox.Text <> '' Then Begin
    DDHBox.Text := '';
    Result := True;
  End;
  If BoxCPBH.Text <> '' Then Begin
    BoxCPBH.Text := '';
    Result := True;
  End;
  If BoxCPMC.Text <> '' Then Begin
    BoxCPMC.Text := '';
    Result := True;
  End;
  If CPGGBox.Text <> '' Then Begin
    CPGGBox.ItemIndex := -1;
    CPGGBox.Text := '';
    Result := True;
  End;
End;

Procedure TFrmKccx2.JZBtnClick(Sender: TObject);
Var
  hsJZ: Boolean;
  thisMon, NextMon: String;
Begin
  Inherited;
  If Not ((Pos('AllowJZKC', PMenu) > 0) Or IsAdmin) Then Begin
    MessageError('失败：你没有结转库存在权限，请联系系统管理员。');
    Exit;
  End;
  thisMon := FormatDateTime('yyyymm',cxDateEdit1.Date);
  If (thisMon = '') Then Begin
    MessageError('请选择库存月份！');
    Exit;
  End;
  hsJZ := hasNextMonKcData(thisMon);
  NextMon := getNextMon(thisMon);
  If hsJZ = False Then Begin
    //执行结转操作
    JZKCtoNextMon(thisMon, NextMon);  //结转库存至下一个月份
  End
  Else Begin
    //执行取消结转操作
    unJZthisMonKC(thisMon, NextMon);  //取水结转库存至下一个月份
  End;

End;

procedure TFrmKccx2.OpenML;     //打开 面料 查询数据
begin
  if View1.Tag=0 then begin
    View1.Tag := 1 ;
    View1.LoadGridSet();    //恢复历史表格格式
  end;
  if cdsML.Active then cdsML.Close;
  try
    cdsML.Open;
    if View1.DataController.Summary.FooterSummaryItems.Count=0 then
      View1.CreateDefaultFooter();
  except on E: Exception do begin
      CopyTo(cdsML.SQL.Text);
      MessageError(e.Message+#13+cdsML.SQL.Text);
    end;
  end;
end;

procedure TFrmKccx2.OpenFL;     //打开 辅料 查询数据
begin
  if View2.Tag=0 then begin
    View2.Tag := 1 ;
    View2.LoadGridSet();    //恢复历史表格格式
  end;
  if cdsFL.Active then cdsFL.Close;
  try
    cdsFL.Open;
    if View2.DataController.Summary.FooterSummaryItems.Count=0 then
      View2.CreateDefaultFooter();
  except on E: Exception do begin
      CopyTo(cdsFL.SQL.Text);
      MessageError(e.Message+#13+cdsFL.SQL.Text);
    end;
  end;
end;

procedure TFrmKccx2.OpenBCP;    //打开 半成品 查询数据
begin
  if View3.Tag=0 then begin
    View3.Tag := 1 ;
    View3.LoadGridSet();    //恢复历史表格格式
  end;
  if cdsBCP.Active then cdsBCP.Close;
  try
    cdsBCP.Open;
    if View3.DataController.Summary.FooterSummaryItems.Count=0 then
      View3.CreateDefaultFooter();
  except on E: Exception do begin
      CopyTo(cdsBCP.SQL.Text);
      MessageError(e.Message+#13+cdsBCP.SQL.Text);
    end;
  end;
end;

procedure TFrmKccx2.OpenCP;     //打开 成品 查询数据
begin
  if View4.Tag=0 then begin
    View4.Tag := 1 ;
    View4.LoadGridSet();    //恢复历史表格格式
  end;
  if cdsCP.Active then cdsCP.Close;
  try
    cdsCP.Open;
    if View4.DataController.Summary.FooterSummaryItems.Count=0 then
      View4.CreateDefaultFooter();
  except on E: Exception do begin
      CopyTo(cdsCP.SQL.Text);
      MessageError(e.Message+#13+cdsCP.SQL.Text);
    end;
  end;
end;

function TFrmKccx2.GetCPLXName(vLX: TkcCPLX): string; //返回产品类型对应的中文名称
var
  sLx:string;
begin
  case vLX of
    kcML:  sLx := '面料';
    kcFL:  sLx := '辅料';
    kcBCP: sLx := '半成品';
    kcCP:  sLx := '成品';
    else sLx := '未知产品类型';
  end;
  Result := sLx;
end;

Procedure TFrmKccx2.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  FreshComboBox(CPGGBox.Properties.Items, '产品表', '产品规格');
  SeeBtn.Click;
End;

Procedure TFrmKccx2.PrintBtnClick(Sender: TObject);
Begin
  Inherited;
  case CPLX of
    kcML: PrintGridView(View1, nil, '面料库存汇总表', '', poLandscape);
    kcFL: PrintGridView(View2, nil, '辅料库存汇总表', '', poLandscape);
    kcBCP: PrintGridView(View3, nil, '半成品库存汇总表', '', poLandscape);
    kcCP: PrintGridView(View4, nil, '成品库存汇总表', '', poLandscape);
  end;
End;

Procedure TFrmKccx2.SeeBtnClick(Sender: TObject);
var
  Day1,Day2,sDDH,sGCJC,sCPBH,sCPMC,sCPGG,sColor,sHXMC,sSCBM,sYWY,sYedy0:string;
  sCPLX,sInfo:string;
begin
  Application.ProcessMessages;
  Day1  := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  Day2  := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDDH  :=  Trim(DDHBox.Text);
  sGCJC :=  Trim(BoxGCJC.Text);
  sCPBH :=  Trim(BoxCPBH.Text);
  sCPMC :=  Trim(BoxCPMC.Text);
  sCPGG :=  Trim(CPGGBox.Text);
  sColor:=  Trim(BoxColor.Text);
  sHXMC :=  Trim(BoxHXMC.Text);
  sSCBM :=  Trim(BoxSCBM.Text);
  sYWY  :=  Trim(BoxYWY.Text);
  if chkdy0.Checked then sYedy0:='是'
  else sYedy0:='否';
  case CPLX of
    kcML: sCPLX:='面料';
    kcFL: sCPLX:='辅料';
    kcBCP: sCPLX:='半成品';
    kcCP: sCPLX:='成品';
  end;

  if sDDH+sHXMC+sGCJC+sSCBM+sYWY<>'' then begin
    sInfo := '温馨提示：根据“订单号、花型名称、工厂简称、生产部门、业务员”等条件查询时，库存为非完成数据。'+#13+
             '请注意，“期初数、期末数”合计数不一定是正确的，有效的数据应该是本期数'+#13#13+
             '库存正确的查询方式：日期范围，产品编号。';
    If SameText(sInfo,LastWarnInfo)=False then begin
      LastWarnInfo := sInfo;
    end;
  end;

  AddPrnTask('KC开始日期',Day1);
  AddPrnTask('KC终止日期',Day2);
  AddPrnTask('KC订单号',sDDH);
  AddPrnTask('KC工厂简称',sGCJC);
  AddPrnTask('KC产品编号',sCPBH);
  AddPrnTask('KC产品名称',sCPMC);
  AddPrnTask('KC产品规格',sCPGG);
  AddPrnTask('KC花型名称',sHXMC);
  AddPrnTask('KC产品颜色',sColor);
  AddPrnTask('KC生产部门',sSCBM);
  AddPrnTask('KC业务员',sYWY);
  AddPrnTask('KC产品类型',sCPLX);
  AddPrnTask('KC余额非零',sYedy0);

  msgPnl.ShowPnlCenter;
  try
    lblMsg.Caption := '正在查询数据，请稍候。。。';
    lblMsg.Update;
    case CPLX of
      kcML: OpenML;    //打开 面料 查询数据
      kcFL: OpenFL;    //打开 辅料 查询数据
      kcBCP: OpenBCP;  //打开 半成品 查询数据
      kcCP: OpenCP;    //打开 成品 查询数据
    end;
  finally
    msgPnl.HidePnl;
  end;
End;


procedure TFrmKccx2.SetBtnClick(Sender: TObject);
begin
  inherited;
  if IsAdmin=False then begin
    MessageWarning('失败！您无权操作！此操作需要管理员权限。');
    Exit;
  end;
  FrmCkQcYE := TFrmCkQcYE.Create(Application.MainForm);
  ShowMdiForm(FrmCkQcYE);
end;

//Procedure TFrmKccx2.SeeBtnClick(Sender: TObject);
//Var
//  sYea, SStr: String;
//  hsJZ: Boolean;
//Begin
////  inherited;
//  sYea := BoxMon.Text;
//  If sYea = '' Then Begin
//    MessageError('警告：要查询库存，必须选择年月！');
//    Exit;
//  End;
//  If hasThisMonKcData(sYea) = False Then Begin  //检查是否存在本月的库存数据(是否有期初数据) then
//    SStr := '警告：' + sYea + '还没有期初数，请从上月结转数据！！！';
//    If SameText(LastWarnInfo, SStr) = False Then Begin
//      LastWarnInfo := SStr;
//      MessageError(SStr);
//    End;
////    Exit;
//  End;
//  hsJZ := hasNextMonKcData(sYea);
//  JZBtn.Caption := IIF(hsJZ = False, '期末结转', '取消结转');
//  If cdsMain.Active Then
//    cdsMain.Close;
//  cdsMain.SQL.Clear;
//  With cdsMain.SQL Do Begin
//    Add('Select AA.产品编号,CP.中文名称,CP.产品规格,CP.外型尺寸,CP.门幅,CP.数量单位,CP.颜色,CP.产品类别, ');
//    Add('       CP.花型中文名称,CP.花型英文名称,CP.客户产品编号, ');
//    Add('       AA.期初匹数,AA.期初数量,AA.本期入库匹数,AA.本期入库数量,AA.本期出库匹数,AA.本期出库数量, ');
//    Add('       AA.本期出库金额, ');
//    Add('       CAST(AA.期末匹数 as numeric(18,1)) AS 期末匹数, ');
//    Add('       CAST(AA.期末数量 as numeric(18,1)) AS 期末数量 ');
//    Add('  FROM ');
//    Add('	(Select 产品编号,SUM(ISNULL(TB.期初匹数,0)) as 期初匹数, ');
//    Add('		   SUM(ISNULL(TB.期初数量,0)) as 期初数量, ');
//    Add('		   SUM(ISNULL(TB.本期入库匹数,0)) as 本期入库匹数, ');
//    Add('		   SUM(ISNULL(TB.本期入库数量,0)) as 本期入库数量, ');
//    Add('		   SUM(ISNULL(TB.本期出库匹数,0)) as 本期出库匹数, ');
//    Add('		   SUM(ISNULL(TB.本期出库数量,0)) as 本期出库数量, ');
//    Add('		   SUM(ISNULL(TB.本期出库金额,0)) as 本期出库金额, ');
//    Add('		   SUM(ISNULL(TB.期初匹数,0)+ISNULL(TB.本期入库匹数,0)-ISNULL(TB.本期出库匹数,0)) as 期末匹数, ');
//    Add('		   SUM(ISNULL(TB.期初数量,0)+ISNULL(TB.本期入库数量,0)-ISNULL(TB.本期出库数量,0)) as 期末数量 ');
//    Add('	 FROM ');
//    Add('	   (Select ye.产品编号,ye.期初匹数,ye.期初数量, ');
//    Add('			   0 as 本期入库匹数,0 as 本期入库数量, ');
//    Add('			   0 as 本期出库匹数,0 as 本期出库数量,0 as 本期出库金额 ');
//    Add('			FROM 库存余额表 ye ');
//    Add('			WHERE YE.年月=' + addYH(sYea));
//    Add('		UNION ALL ');
//    Add('		Select 产品编号,0 as 期初匹数,0 as 期初数量, ');
//    Add('			   SUM(ISNULL(匹数,0)) as 本期入库匹数,SUM(ISNULL(结算数量,0)) as 本期入库数量, ');
//    Add('			   0 as 本期出库匹数,0 as 本期出库数量,0 as 本期出库金额 ');
//    Add(' 			From 入库单明细 Dtl ');
//    Add('			left join 入库单 Hdr on Hdr.入库单号=Dtl.入库单号 ');
//    Add('			where CONVERT(varchar(6),Hdr.日期,112)=' + addYH(sYea));
//    If Trim(DDHBox.Text) <> '' Then Begin
//      Add(' AND Dtl.订单号 LIKE ' + ADDYH('%' + Trim(DDHBox.Text) + '%'));
//    End;
//    Add('			Group by 产品编号 ');
//    Add('		UNION ALL ');
//    Add('		Select 产品编号,0 as 期初匹数,0 as 期初数量, ');
//    Add('			   0 as 本期入库匹数,0 as 本期入库数量, ');
//    Add('			   SUM(ISNULL(匹数,0)) as 本期出库匹数,SUM(ISNULL(结算数量,0)) as 本期出库数量, ');
//    Add('			   SUM(ISNULL(含税金额,0)) as 本期出库金额 ');
//    Add('			From 出库单明细 Dtl ');
//    Add('			left join 出库单 Hdr on Hdr.出库单号=Dtl.出库单号 ');
//    Add('			where CONVERT(varchar(6),Hdr.日期,112)=' + addYH(sYea));
//    If Trim(DDHBox.Text) <> '' Then Begin
//      Add(' AND Dtl.订单号 LIKE ' + ADDYH('%' + Trim(DDHBox.Text) + '%'));
//    End;
//    Add('			Group by 产品编号 ');
//    Add('		) TB ');
//    Add('		GROUP By 产品编号 ');
//    Add('	) AA ');
//    Add('  LEFT JOIN 产品表VIEW CP ON AA.产品编号=CP.产品编号 ');
//    Add('  WHERE ISNULL(AA.产品编号,'''')>''''  ');
//
//    If Trim(BoxCPBH.Text) <> '' Then Begin
//      Add(' AND AA.产品编号 LIKE ' + ADDYH(Trim(BoxCPBH.Text) + '%'));
//    End;
//    If Trim(BoxCPLX.Text) <> '' Then Begin
//      Add(' AND CP.产品类别 LIKE ' + ADDYH('%' + Trim(BoxCPLX.Text) + '%'));
//    End;
//
//    If Trim(BoxCPMC.Text) <> '' Then Begin
//      Add(' AND CP.中文名称 LIKE ' + ADDYH('%' + Trim(BoxCPMC.Text) + '%'));
//    End;
//    If Trim(CPGGBox.Text) <> '' Then Begin
//      Add(' AND CP.产品规格 LIKE ' + ADDYH('%' + Trim(CPGGBox.Text) + '%'));
//    End;
//
//  End;
//
//  Try
//    cdsMain.Open;
//  Except
//    CopyTo(cdsMain.SQL.Text);
//    ShowADOCError('');
//  End;
//End;


//procedure TFrmKccx2.SeeBtnClick(Sender: TObject);
//var
//  sYea:string;
//  hsJZ:Boolean;
//begin
////  inherited;
//  sYea := BoxMon.Text;
//  if sYea='' then begin
//    MessageError('警告：要查询库存，必须选择年月！');
//    Exit;
//  end;
//  if hasThisMonKcData(sYea)=False then begin  //检查是否存在本月的库存数据(是否有期初数据) then
//    MessageError('警告：'+sYea+'还没有期初数，请从上月结转数据！！！');
//    Exit;
//  end;
//  hsJZ := hasNextMonKcData(sYea);
//  JZBtn.Caption := IIF(hsJZ=False,'期末结转','取消结转');
//  if cdsMain.Active then cdsMain.Close;
//  cdsMain.SQL.Clear;
//  with cdsMain.SQL do begin
//
//    Add('Select TB.产品编号,CP.中文名称,CP.产品规格,CP.外型尺寸,CP.门幅,CP.数量单位,CP.颜色,CP.产品类别, ');
//    Add('       CP.花型名称 as 花型中文名称,CP.花型英文名称,CP.客户产品编号,');
//    Add('       SUM(ISNULL(TB.期初匹数,0)) as 期初匹数, ');
//    Add('       SUM(ISNULL(TB.期初数量,0)) as 期初数量, ');
//    Add('       SUM(ISNULL(TB.本期入库匹数,0)) as 本期入库匹数,');
//    Add('       SUM(ISNULL(TB.本期入库数量,0)) as 本期入库数量,');
//    Add('       SUM(ISNULL(TB.本期出库匹数,0)) as 本期出库匹数,');
//    Add('       SUM(ISNULL(TB.本期出库数量,0)) as 本期出库数量,');
//    Add('       SUM(ISNULL(TB.期初匹数,0)+ISNULL(TB.本期入库匹数,0)-ISNULL(TB.本期出库匹数,0)) as 期末匹数,');
//    Add('       SUM(ISNULL(TB.期初数量,0)+ISNULL(TB.本期入库数量,0)-ISNULL(TB.本期出库数量,0)) as 期末数量 ');
//    Add('FROM  ');
//    Add('  ( Select ye.产品编号,ye.期初匹数,ye.期初数量, ');
//    Add('		   0 as 本期入库匹数,0 as 本期入库数量, ');
//    Add('		   0 as 本期出库匹数,0 as 本期出库数量 ');
//    Add('		FROM 库存余额表 ye ');
//    Add('		WHERE YE.年月=' + addYH(sYea) );
//    Add('	UNION ALL ');
//    Add('	Select 产品编号,0 as 期初匹数,0 as 期初数量, ');
//    Add('		   SUM(ISNULL(匹数,0)) as 本期入库匹数,SUM(ISNULL(结算数量,0)) as 本期入库数量, ');
//    Add('		   0 as 本期出库匹数,0 as 本期出库数量 ');
//    Add(' 		From 入库单明细 Dtl ');
//    Add('		left join 入库单 Hdr on Hdr.入库单号=Dtl.入库单号 ');
//    Add('		where CONVERT(varchar(6),Hdr.日期,112)=' + addYH(sYea) );
//    if Trim(DDHBox.Text)<>'' then begin
//      Add(' AND Dtl.订单号 LIKE ' + ADDYH('%'+Trim(DDHBox.Text)+'%') );
//    end;
//
//    Add('		Group by 产品编号 ');
//    Add('	UNION ALL  ');
//    Add('	Select 产品编号,0 as 期初匹数,0 as 期初数量, ');
//    Add('		   0 as 本期入库匹数,0 as 本期入库数量, ');
//    Add('		   SUM(ISNULL(匹数,0)) as 本期出库匹数,SUM(ISNULL(结算数量,0)) as 本期出库数量 ');
//    Add('		From 出库单明细 Dtl ');
//    Add('		left join 出库单 Hdr on Hdr.出库单号=Dtl.出库单号 ');
//    Add('		where CONVERT(varchar(6),Hdr.日期,112)=' + addYH(sYea) );
//    if Trim(DDHBox.Text)<>'' then begin
//      Add(' AND Dtl.订单号 LIKE ' + ADDYH('%'+Trim(DDHBox.Text)+'%') );
//    end;
//
//    Add('		Group by 产品编号 ');
//    Add('   ) TB ');
//    Add('LEFT JOIN 产品表 CP ON TB.产品编号=CP.产品编号 ');
//    Add('WHERE ISNULL(TB.产品编号,'''')>'''' ');
//
//    if Trim(BoxCPBH.Text)<>'' then begin
//      Add(' AND TB.产品编号 LIKE ' + ADDYH(Trim(BoxCPBH.Text)+'%') );
//    end;
//    if Trim(BoxCPLX.Text)<>'' then begin
//      Add(' AND CP.产品类别 LIKE ' + ADDYH('%'+Trim(BoxCPLX.Text)+'%') );
//    end;
//
//    if Trim(BoxCPMC.Text)<>'' then begin
//      Add(' AND CP.中文名称 LIKE ' + ADDYH('%'+Trim(BoxCPMC.Text)+'%') );
//    end;
//    if Trim(CPGGBox.Text)<>'' then begin
//      Add(' AND CP.产品规格 LIKE ' + ADDYH('%'+Trim(CPGGBox.Text)+'%') );
//    end;
//
//    Add('GROUP BY TB.产品编号,CP.中文名称,CP.产品规格,CP.外型尺寸,CP.门幅,CP.数量单位,CP.颜色,CP.产品类别,');
//    Add('       CP.花型名称,CP.花型英文名称,CP.客户产品编号  ');
//
//  end;
//
//  try
//    cdsMain.Open;
//  except
//    CopyTo(cdsMain.SQL.Text);
//    ShowADOCError('');
//  end;
//end;
//

Procedure TFrmKccx2.setCPLX(Const Value: TkcCPLX);
var
  Idx:Integer;
Begin
  If FCPLX <> Value Then Begin
    FCPLX := Value;
  End;
  case FCPLX of
    kcML:  begin cxPage1.ActivePageIndex := 0; cxMenu1.Grid := cxGrid1;  end;
    kcFL:  begin cxPage1.ActivePageIndex := 1; cxMenu1.Grid := cxGrid1;  end;
    kcBCP: begin cxPage1.ActivePageIndex := 2; cxMenu1.Grid := cxGrid1;  end;
    kcCP:  begin cxPage1.ActivePageIndex := 3; cxMenu1.Grid := cxGrid1;  end;
  end;
  for Idx := 0 to cxPage1.PageCount - 1 do begin
    cxPage1.Pages[Idx].TabVisible := (cxPage1.ActivePageIndex=Idx);
  end;
End;

procedure TFrmKccx2.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  TcxGridDBTableView(Sender).SaveGridSet();
end;

procedure TFrmKccx2.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  TcxGridDBTableView(Sender).SaveGridSet();
end;

procedure TFrmKccx2.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Fld:string;
  Kdx:Integer;
  vv:Double;
begin
  inherited;
  Fld := AViewInfo.Item.DataBinding.FilterFieldName;
  Kdx := AViewInfo.Item.Index;
  if SameText('期末数量',Fld) then Begin
    vv := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
    if vv<0 then begin
      ACanvas.Brush.Color := clRed;
    end;
  End;
end;

Procedure TFrmKccx2.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
//CustomDrawIndictor    代码   单元 cxLookAndFeelPainters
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

Procedure TFrmKccx2.View1DblClick(Sender: TObject);
Var
  YeaMon, CPBH: String;
  DT:TDataSet;
Begin
  Inherited;
  YeaMon := FormatDateTime('yyyymm',cxDateEdit1.Date);
  case CPLX of
    kcML:  DT := cdsML;
    kcFL:  DT := cdsFL;
    kcBCP: DT := cdsBCP;
    kcCP:  DT := cdsCP;
    else Exit;
  end;
  CPBH := GetSS(DT, '产品编号');
  OpenKcslMxz(YeaMon,CPBH,CPLX);
End;

Procedure TFrmKccx2.JZKCtoNextMon(thisMon, NextMon: String);  //结转库存至下一个月份
Var
  QryN: TADOQuery;
  RSTA: String;
Begin
  If MessageYesCancel(Format('确认要将本月【%s】的期末库存结转至【%s】月份吗?', [thisMon, NextMon])) <> mrYes Then
    Exit;
  QryN := CreateAdoQ();
  msgPnl.ShowPnlCenter();
  Try
    lblMsg.Caption := '正在结转数据，请稍候。。。';
    Try
      QryN.SQL.Text := '[dbo].[仓库_结转库存] '+addYH(ThisMon)+','+AddYH(NextMon);
      QryN.ExecSQL;
      JZBtn.Caption := '取消结转';
      MessageConfirmation(Format('库存数据已经结转至【%s】', [NextMon]));
    Except
      ShowADOCError('结转失败！');
    End;
  Finally
    msgPnl.HidePnl;
    QryN.Free;
  End;
End;

Procedure TFrmKccx2.unJZthisMonKC(thisMon, NextMon: String);  //取消结转库存至下一个月份
Var
  Qry: TADOQuery;
Begin
  If hasNextMonKcData(thisMon) = False Then Begin
    MessageConfirmation(Format('没有结转至【%s】月的数据，无需取消结转！', [NextMon]));
    Exit;
  End;
  If hasNextMonKcData(NextMon) = True Then Begin
    MessageError(Format('库存已经结转至【%s】月了，不能再取消【%s】月结转的数据！', [NextMon, thisMon]));
    Exit;
  End;
  If MessageYesCancel(Format('确认要取消【%s】月的库存结转数据吗?', [thisMon])) <> mrYes Then
    Exit;
  Qry := CreateAdoQ();
  Try
    Qry.SQL.Text := 'Delete From 仓库_期初余额表 where 年月=' + addYH(NextMon);
    Qry.SQL.Add('UPDATE 仓库_期初余额表 SET 本月已结账=0 WHERE 年月=' + addYH(thisMon));
    Try
      Qry.ExecSQL;
      JZBtn.Caption := '期末结转';
      MessageConfirmation(Format('恭喜：【%s】月的库存数据已经取消结转', [thisMon]));
    Except
      ShowADOCError('取消结转失败！');
    End;
  Finally
    Qry.Free;
  End;
End;

End.

