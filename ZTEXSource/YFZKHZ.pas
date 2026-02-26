unit YFZKHZ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB,
  cxCurrencyEdit, cxCheckBox, Menus, cxPC, ComCtrls;

type
  TFrmYfzkHz = class(TFrmBase)
    PnlTop: TAutoPanel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxMenu1: TcxGridPopupMenu;
    OpenTimer: TTimer;
    PopupMenu1: TPopupMenu;
    nStopMnu: TMenuItem;
    N1: TMenuItem;
    nExportMnu: TMenuItem;
    N2: TMenuItem;
    nShowAll: TMenuItem;
    nOkMnu: TMenuItem;
    cxTab1: TcxTabControl;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    PnlHdr: TAutoPanel;
    Bevel1: TBevel;
    SeeBtn: TSpeedButton;
    BtnInit: TSpeedButton;
    BtnJZ: TSpeedButton;
    BtnUnJZ: TSpeedButton;
    BtnPrint: TSpeedButton;
    ExitBtn: TSpeedButton;
    Label2: TLabel;
    Label1: TLabel;
    BtnCalc: TSpeedButton;
    BoxYea: TcxComboBox;
    BoxMon: TcxComboBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1GCJC: TcxGridDBColumn;
    View1KHLX: TcxGridDBColumn;
    View1QCYE: TcxGridDBColumn;
    View1BQYFJE: TcxGridDBColumn;
    View1BQFKJE: TcxGridDBColumn;
    View1QMYE: TcxGridDBColumn;
    View1QCWKPJE: TcxGridDBColumn;
    View1BQYKPJE: TcxGridDBColumn;
    View1QMWKPJE: TcxGridDBColumn;
    View1KPWF: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AutoPanel1: TAutoPanel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Lv2: TcxGridLevel;
    seeBtn2: TSpeedButton;
    cdsYFZ: TADOQuery;
    dsYFZ: TDataSource;
    View2JSDW: TcxGridDBColumn;
    View2YFK: TcxGridDBColumn;
    View2KPRQ: TcxGridDBColumn;
    View2JeAll: TcxGridDBColumn;
    View2Je30: TcxGridDBColumn;
    View2Je60: TcxGridDBColumn;
    View2Je90: TcxGridDBColumn;
    View2Je120: TcxGridDBColumn;
    View2Je120over: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    MsgPnl: TAutoPanel;
    pbar1: TProgressBar;
    procedure View1MonGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxGCPropertiesCloseUp(Sender: TObject);
    procedure BoxYeaPropertiesCloseUp(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure cdsMainAfterClose(DataSet: TDataSet);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure BtnInitClick(Sender: TObject);
    procedure BtnJZClick(Sender: TObject);
    procedure BtnUnJZClick(Sender: TObject);
    procedure BtnPrintClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure BoxMonPropertiesCloseUp(Sender: TObject);
    procedure BtnCalcClick(Sender: TObject);
    procedure nStopMnuClick(Sender: TObject);
    procedure nExportMnuClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure nShowAllClick(Sender: TObject);
    procedure nOkMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxTab1Change(Sender: TObject);
    procedure seeBtn2Click(Sender: TObject);
    procedure cxPage1Change(Sender: TObject);
  private
    { Private declarations }
    LastCalcMon:string;
    PCurMon:string;   //当前的年月
    HideStop:Boolean;     //隐藏停用的单位
    procedure FreshMonBox;    //刷新年度条目
    procedure OpenData;       //打开数据
    procedure SetBtnStatus(ThisMon:string);  //设置按钮的状态
    procedure CalcBQSrZCForCash(YeaMon:string;WrtSet:TDataSet);  //计算本期收入支出汇总
    procedure LockLinkDataBill(Gs,Mon:string;Lock:Boolean);  //设置关联单据的锁定状态
  public
    { Public declarations }
    MainTbl:string;  //主表
  end;

var
  FrmYfzkHz: TFrmYfzkHz;

implementation

uses MyPublic, Values, Sv_Data, Yfzk_qc, Show_Error, PrintGrid, YFzk_Mxz, DsetOpr, cxGridExportLink;

{$R *.dfm}


{ TFrmQCYEBMng }

procedure TFrmYfzkHz.BoxGCPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmYfzkHz.BoxMonPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmYfzkHz.BoxYeaPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmYfzkHz.CalcBQSrZCForCash(YeaMon:string;WrtSet:TDataSet);  //计算本期收入支出汇总
var
  Gcjc:String;
begin
  ShowError(Length(YeaMon)<>6,'请先选择会计年月!');
  if Assigned(WrtSet)=False then Exit;
  if WrtSet.Active=False then Exit;
  WrtSet.First;
  while not WrtSet.Eof do begin
    DsetOpr.SampleData(WrtSet,'选择',True);
    if WrtSet.State in [dsInsert,dsEdit] then WrtSet.Post;
    WrtSet.Next;
  end;
  WrtSet.First;
  cdsMain.First;
  while not cdsMain.Eof do begin
    Gcjc := GetSS(cdsMain,'工厂简称');
    if WrtSet.Locate('年月;工厂简称',VarArrayOf([YeaMon,Gcjc]),[])=False then begin
      WrtSet.Append;
      DsetOpr.SampleData(WrtSet,'年月',YeaMon);
      DsetOpr.SampleData(WrtSet,'工厂简称',Gcjc);
      DsetOpr.SampleData(WrtSet,'所属公司',PGSJC);
    end;
    DsetOpr.SampleData(WrtSet,'应付金额',cdsMain,'本期应付金额');
    DsetOpr.SampleData(WrtSet,'已付金额',cdsMain,'本期已付金额');
    DsetOpr.SampleData(WrtSet,'期末余额',cdsMain,'期末余额');
    DsetOpr.SampleData(WrtSet,'本期已开票金额',cdsMain,'本期已开票金额');
    DsetOpr.SampleData(WrtSet,'期末未开票金额',cdsMain,'期末未开票金额');
    DsetOpr.SampleData(WrtSet,'开票未付',cdsMain,'开票未付');
    DsetOpr.SampleData(WrtSet,'选择',False);
    if WrtSet.State in [dsInsert,dsEdit] then WrtSet.Post;
    cdsMain.Next;
  end;

  WrtSet.First;
  while not WrtSet.Eof do begin
    if GetBB(WrtSet,'选择')=True then begin
      WrtSet.Delete;
      Continue;
    end;
    WrtSet.Next;
  end;
  WrtSet.First;
end;

procedure TFrmYfzkHz.BtnCalcClick(Sender: TObject);
var
  prevMon, ThisMon, NextMon, Gcjc:string;
  QCyeHzb : TADOQuery;
begin
  inherited;
  if cdsMain.RecordCount=0 then begin
    MessageError('请先刷新数据');
    Exit;
  end;
  ThisMon := GetSS(cdsMain,'年月');
  if Length(ThisMon)<>6 then begin
    MessageError('年月必须是6位长度.');
    Exit;
  end;
  prevMon := GetPrevMon(ThisMon);
  NextMon := GetNextMon(ThisMon);
  if FldValueExist('应付帐款期初余额表','年月',NextMon,'所属公司='+addYH(PGSJC) )=True then begin
    MessageError('数据已结转至下期['+NextMon+'],不能再次计算.');
    Exit;
  end;
  if MessageYesCancel('确实要将计算'+ThisMon+'的数据吗?')<>mrYes then Exit;

  LastCalcMon := ThisMon;
  
  QCyeHzb := TADOQuery.Create(Self);
  MsgPnl.ShowPnlCenter();
  View1.BeginUpdate;
  try
    QCyeHzb.Connection := SvData.ADOC;
    QCyeHzb.LockType := ltBatchOptimistic;
    QCyeHzb.SQL.Add('Select * From 应付帐款期初余额表 ');
    QCyeHzb.SQL.Add('Where 年月='+addYH(ThisMon));
    QCyeHzb.SQL.Add('  And 所属公司='+addYH(PGSJC));
    QCyeHzb.Open;
    CalcBQSrZCForCash(ThisMon,QCyeHzb);  //计算本期收入支出汇总

    try
      if SaveDataSet(QCyeHzb) then begin
        MessageInformation(ThisMon+'计算完成.');
      end;
    except
      ShowADOCError();
    end;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
    QCyeHzb.Free;
  end;
end;

procedure TFrmYfzkHz.BtnInitClick(Sender: TObject);
begin
  inherited;
  FrmYFZKQCYE := TFrmYFZKQCYE.Create(Application);
  FrmYFZKQCYE.BoxYea.Text := Self.BoxYea.Text;
  FrmYFZKQCYE.BoxMon.Text := Self.BoxMon.Text;
  ShowMdiForm(FrmYFZKQCYE);
end;

procedure TFrmYfzkHz.BtnJZClick(Sender: TObject);
var
  prevMon, ThisMon, NextMon, Gcjc:string;
  QCyeHzb : TADOQuery;
begin
  inherited;
  if PGSJC='' then begin
    MessageError(Format('当前用户[]没有指定所属公司，不允许操作！',[PUserName]));
    Exit;
  end;
  if cdsMain.RecordCount=0 then begin
    MessageError('请先刷新数据');
    Exit;
  end;
  ThisMon := GetSS(cdsMain,'年月');
  if SameText(ThisMon,LastCalcMon)=False then begin
    MessageError('要结转本期数据，请先计算本期收支！！！');
    Exit;
  end;
  if Length(ThisMon)<>6 then begin
    MessageError('年月必须是6位长度.');
    Exit;
  end;
  
  prevMon := GetPrevMon(ThisMon);
  NextMon := GetNextMon(ThisMon);
  if FldValueExist('应付帐款期初余额表','年月',NextMon,'所属公司='+addYH(PGSJC) )=True then begin
    MessageError('数据已结转至下期['+NextMon+'],不能再次结账,请先取消结转.');
    Exit;
  end;
  if MessageYesCancel('确实要将结转'+ThisMon+'的数据吗?')<>mrYes then Exit;


  QCyeHzb := TADOQuery.Create(Self);
  MsgPnl.ShowPnlCenter();
  View1.BeginUpdate;
  try
    QCyeHzb.Connection := SvData.ADOC;
    QCyeHzb.LockType := ltBatchOptimistic;
    QCyeHzb.SQL.Add('Select * From 应付帐款期初余额表 ');
    QCyeHzb.SQL.Add('Where (年月='+addYH(ThisMon));
    QCyeHzb.SQL.Add('   Or 年月='+addYH(NextMon)+')');
    QCyeHzb.SQL.Add('  And 所属公司='+addYH(PGSJC) );

    QCyeHzb.Open;
    CalcBQSrZCForCash(ThisMon,QCyeHzb);  //计算本期收入支出汇总

    //结转至下期
    QCyeHzb.First;
    cdsMain.First;
    while not cdsMain.Eof do begin
      Gcjc := GetSS(cdsMain,'工厂简称');
      if QCyeHzb.Locate('年月;工厂简称',VarArrayOf([NextMon,Gcjc]),[])=False then begin
        QCyeHzb.Append;
        DsetOpr.SampleData(QCyeHzb,'年月',NextMon);
        DsetOpr.SampleData(QCyeHzb,'工厂简称',Gcjc);
        DsetOpr.SampleData(QCyeHzb,'所属公司',PGSJC);
      end;
      DsetOpr.SampleData(QCyeHzb,'期初余额',cdsMain,'期末余额');
      DsetOpr.SampleData(QCyeHzb,'期初未开票金额',cdsMain,'期末未开票金额');
      DsetOpr.SampleData(QCyeHzb,'选择',False);
      if QCyeHzb.State in [dsInsert,dsEdit] then QCyeHzb.Post;
      cdsMain.Next;
    end;
    QCyeHzb.First;
    try
      if SaveDataSet(QCyeHzb) then begin
        MessageInformation(ThisMon+'结账完成.');
      end;
    except
      ShowADOCError();
    end;
    SetBtnStatus(thisMon); //设置按钮的状态
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
    QCyeHzb.Free;
  end;

end;

procedure TFrmYfzkHz.BtnPrintClick(Sender: TObject);
var
  MainTitle,subTitle:string;
begin
  inherited;
  MainTitle := PnlTop.Caption;
  subTitle := '打印日期:'+ FormatDateTime('yyyy"年"mm"月"dd"日"',Date);
  PrintGridView(View1,nil,MainTitle,subTitle);
end;

procedure TFrmYfzkHz.BtnUnJZClick(Sender: TObject);
var
  ThisMon, NextMon:string;
  QCyeHzb : TADOQuery;
begin
  inherited;
  if cdsMain.RecordCount=0 then begin
    MessageError('请先刷新数据');
    Exit;
  end;
  if PGSJC='' then begin
    MessageError(Format('当前用户[]没有指定所属公司，不允许操作！',[PUserName]));
    Exit;
  end;
  ThisMon := GetSS(cdsMain,'年月');
  if Length(ThisMon)<>6 then begin
    MessageError('要取消本期结转,当前时间必须具体至月份.');
    Exit;
  end;
  NextMon := GetNextMon(ThisMon);
  if FldValueExist('应付帐款期初余额表','年月',NextMon,'所属公司='+addYH(PGSJC) )=False then begin
    MessageError('数据从未结转至下期['+NextMon+'],无数据可取消结转.');
    Exit;
  end;
  if MessageYesCancel(Format('您确实要取消结转至%s的数据吗?',[NextMon]))<>mrYes then Exit;

  QCyeHzb := TADOQuery.Create(Self);
  try
    QCyeHzb.Connection := SvData.ADOC;
    QCyeHzb.SQL.Add('Delete From 应付帐款期初余额表 ');
    QCyeHzb.SQL.Add('Where 年月='+addYH(NextMon));
    QCyeHzb.SQL.Add('  And 所属公司='+addYH(PGSJC));
    try
      QCyeHzb.ExecSQL;
      MessageInformation('取消'+ThisMon+'->'+NextMon+'的结转完成.');
    except
      ShowADOCError();
    end;
    SetBtnStatus(thisMon); //设置按钮的状态
  finally
    QCyeHzb.Free;
  end;
end;

procedure TFrmYfzkHz.cdsMainAfterClose(DataSet: TDataSet);
begin
  inherited;
  SetBtnStatus(PCurMon); //设置按钮的状态
end;

procedure TFrmYfzkHz.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  SetBtnStatus(PCurMon); //设置按钮的状态
end;

procedure TFrmYfzkHz.cxPage1Change(Sender: TObject);
begin
  inherited;
  case cxPage1.ActivePageIndex of
    0: SeeBtn.Click;
    1: seeBtn2.Click;
  end;
end;

procedure TFrmYfzkHz.cxTab1Change(Sender: TObject);
begin
  inherited;
  cxPage1.ActivePageIndex := cxTab1.TabIndex;
end;

procedure TFrmYfzkHz.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmYfzkHz.FormCreate(Sender: TObject);
begin
  inherited;
  HideStop := True;
  cxTab1.TabIndex := 0;
  cxPage1.ActivePageIndex := cxTab1.TabIndex;
  cxPage1.HideTabs := True;
end;

procedure TFrmYfzkHz.FreshMonBox;
var
  Yea,Idx:Integer;
  sYea:string;
  MaxYeaMon:string;
begin
  BoxYea.Properties.Items.Clear;
  Yea := Year(Date);
  For Idx := Yea-5 to Yea+5 do begin    
    sYea := LeftWith0(Idx,4)+'年';
    BoxYea.Properties.Items.Add(sYea);
  end;
  sYea := FormatDateTime('yyyy',Date)+'年';
  Idx := BoxYea.Properties.Items.IndexOf(sYea);
  BoxYea.ItemIndex := Idx;
  BoxYea.Text := sYea;
  BoxMon.Text := FormatDateTime('mm',Date)+'月';
  MaxYeaMon := GetMaxValue('应付帐款期初余额表','年月','所属公司='+ADDYH(PGSJC));
  if MaxYeaMon<>'' then begin
    BoxYea.Text := Copy(MaxYeaMon,1,4)+'年';
    BoxMon.Text :=  Copy(MaxYeaMon,5,2)+'月';
  end;
  
end;

procedure TFrmYfzkHz.LockLinkDataBill(Gs, Mon: string; Lock: Boolean);     //设置关联单据的锁定状态
//var
//  Qry:TADOQuery;
begin
//  Qry:=TAdoQuery.Create(nil);
//  Try
//    Qry.Connection:=SvData.Adoc;
//    Qry.SQL.add('UPdate 收款记录 ');
//    Qry.SQL.add('   Set 财务锁定='+IIF(Lock,'1','0'));
//    Qry.SQL.add('Where 账目类别='+addYH(IIF(YeType=ytCash,'现金','银行')) );
//    Qry.SQL.add('  and CONVERT(VarChar(6),日期,112)='+ AddYH(Mon));
//    if YeType=ytBank then
//    Qry.SQL.add('  and 收款银行=' + AddYH(GS) );
//    Qry.SQL.add(' ; ');
//    Qry.SQL.add('Update 付款记录 ');
//    Qry.SQL.add('  Set 财务锁定='+IIF(Lock,'1','0'));
//    Qry.SQL.add('Where 账目类别='+addYH(IIF(YeType=ytCash,'现金','银行')) );
//    Qry.SQL.add('  and CONVERT(VarChar(6),日期,112)='+ AddYH(Mon));
//    if YeType=ytBank then
//    Qry.SQL.add('  and 付款银行=' + AddYH(GS) );
//
//    Qry.ExecSQL;
//  Finally
//    Qry.Free;
//  End;
end;

procedure TFrmYfzkHz.nExportMnuClick(Sender: TObject);
var
  sFile:string;
  Dlg:TOpenDialog;
begin
  inherited;
  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Filter := 'Excel文件(*.Xls)|*.Xls';
    if Dlg.Execute then begin
      sFile := Dlg.FileName;
      sFile := ChangeFileExt(sFile,'.Xls');
      ExportGridToExcel(sFile,cxGrid1,False);
      MessageInformation('导出文件成功! '+#13+'文件名:'+sFile);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmYfzkHz.nOkMnuClick(Sender: TObject);
var
  Kdx:Integer;
  GcJC:string;
begin
  inherited;
  if View1.Controller.SelectedRowCount<>1 then Exit;
  Kdx := View1.GetItemIndex('工厂简称');
  if Kdx=-1 then Exit;
  GcJC := VariantAsString(View1.Controller.SelectedRows[0].Values[Kdx]);
  if MessageYesCancel(Format('确实要启用工厂【%s】吗？',[GcJC]))<>mrYes then Exit;
  DSQL.Clear;
    DSQL.Text := 'UPDATE 客户表 SET 停用=0 ';
  DSQL.Add('WHERE 客户简称=' + ADDYH(GcJC)+';');
  DSQL.Add('UPDATE 应付帐款期初余额表 SET 停用=0 ');
  DSQL.Add('WHERE 工厂简称=' + ADDYH(GcJC));

  try
    RunSQL(DSQL.Text);
    OpenData;
  except
    ShowADOCError();
  end;
end;

procedure TFrmYfzkHz.nShowAllClick(Sender: TObject);
begin
  inherited;
  HideStop := not HideStop;
  OpenData;
end;

procedure TFrmYfzkHz.nStopMnuClick(Sender: TObject);
var
  Kdx:Integer;
  GcJC:string;
begin
//  inherited;
  if View1.Controller.SelectedRowCount<>1 then Exit;
  Kdx := View1.GetItemIndex('工厂简称');
  if Kdx=-1 then Exit;
  GcJC := VariantAsString(View1.Controller.SelectedRows[0].Values[Kdx]);
  if MessageYesCancel(Format('确实要停用工厂【%s】吗？',[GcJC]))<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Text := 'UPDATE 客户表 SET 停用=1 ';
  DSQL.Add('WHERE 客户简称=' + ADDYH(GcJC)+';');
  DSQL.Add('UPDATE 应付帐款期初余额表 SET 停用=1 ');
  DSQL.Add('WHERE 工厂简称=' + ADDYH(GcJC));
  try
    if SameText('PGT',GetComputerName)=True then begin
      CopyTo(DSQL.Text);
      ShowMessage(DSQL.Text);
    end;
    RunSQL(DSQL.Text);
    View1.Controller.DeleteSelection;
  except
    ShowADOCError();
  end;

end;

procedure TFrmYfzkHz.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshMonBox;
  cxPage1.ActivePageIndex := 0;
  OpenData;
end;

procedure TFrmYfzkHz.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  nShowAll.Checked := not HideStop;
end;

procedure TFrmYfzkHz.seeBtn2Click(Sender: TObject);
begin
  inherited;
  cdsYFZ.Open;
end;

procedure TFrmYfzkHz.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmYfzkHz.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  ss:string;
begin
  inherited;
  Kdx := View1.GetItemIndex('客户类型');
  if Kdx<>-1 then begin
    ss := VarToStr(AViewInfo.GridRecord.Values[Kdx]);
    if SameText('<已停用>',ss) then begin
      ACanvas.Brush.Color := clBtnFace;
    end;
  end;
end;

procedure TFrmYfzkHz.View1DblClick(Sender: TObject);
var
  YeaMon,sGcjc:string;
begin
  inherited;
  if cxPage1.ActivePageIndex=0 then begin 
    YeaMon := GetSS(cdsMain,'年月');
    sGcjc := GetSS(cdsMain,'工厂简称');
    OpenYfzkMXZ(YeaMon,sGcjc); //打开工厂的应付账款明细账
  end else begin
    YeaMon := FormatDateTime('yyyymm',Date);
    sGcjc := GetSS(cdsYFZ,'结算单位');
    OpenYfzkMXZ(YeaMon,sGcjc); //打开工厂的应付账款明细账
  end;
end;

procedure TFrmYfzkHz.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  SetBtnStatus(PCurMon); //设置按钮的状态
end;

procedure TFrmYfzkHz.View1MonGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  inherited;
  AText := Copy(AText,1,4)+'年'+Copy(AText,5,2)+'月';
end;

procedure TFrmYfzkHz.OpenData;
var
  Yea,Mon,YeaMon,GCJC:string;
begin
  if cdsMain.Active then begin
    GCJC := GetSS(cdsMain,'工厂简称');
  end;
  Yea := Copy(BoxYea.Text,1,4);
  if SameText('<全年>',BoxMon.Text)=False then begin
    Mon := Copy(BoxMon.Text,1,2);
  end else begin
    Mon := '';
  end;
  YeaMon := Yea+Mon;
  PCurMon := YeaMon;   //记住当前的年月

  AddPrnTask('应付帐款汇总查询',PGSJC);

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  if SameText('益泰翔',PGSJC)=True then Begin
    cdsMain.SQL.Add('dbo.应付帐款汇总查询_从开票记录 '+addYH(YeaMon)+','+ IIF(HideStop,'1','0') );
  End else begin
    cdsMain.SQL.Add('dbo.应付帐款汇总查询 '+addYH(YeaMon)+','+ IIF(HideStop,'1','0') );
  end;

  try
    cdsMain.Open;
    if (GCJC<>'')then begin
      if cdsMain.Locate('工厂简称',GCJC,[])=False then begin
        cdsMain.First;
      end;
    end;
    SetBtnStatus(PCurMon); //设置按钮的状态
    if Mon='' then begin
      YeaMon := Yea +'01';
    end;
    if (FldValueExist('应付帐款期初余额表','年月',YeaMon)=False) and
       (YeaMon>='201303') then begin
       MessageWarning('敬告:'+YeaMon+'没有期初余额,请先结转上期数据或初始化余额');
    end;
  except
    ShowADOCError();
  end;
end;

procedure TFrmYfzkHz.SetBtnStatus(ThisMon:string); //设置初始化按钮的状态
var
  prevMon,NextMon,NNextMon:string;      //上月,下月,下下月
begin
  BtnInit.Caption := '查看期初余额';
  BtnCalc.Enabled := False;
  BtnJZ.Enabled := False;
  BtnUnJZ.Enabled := False;
  if Length(ThisMon)<>6 then begin
    Exit;
  end;
  prevMon := GetPrevMon(ThisMon);
  NextMon := GetNextMon(ThisMon);
  NNextMon := GetNextMon(NextMon);
  if FldValueExist('应付帐款期初余额表','年月',NextMon,'所属公司='+AddYH(PGSJC))=False then begin
    BtnCalc.Enabled := True;
    BtnJZ.Enabled := True;
    BtnUnJZ.Enabled := False;
    BtnUnJZ.Hint := Format('无需取消结转，不存在[%s]的结转数据！',[NextMon]);
  end else begin
    BtnUnJZ.Enabled := True;
    BtnUnJZ.Hint := Format('存在[%s]的结转数据！',[NextMon]);
    if FldValueExist('应付帐款期初余额表','年月',NextMon,'所属公司='+AddYH(PGSJC))=False then begin
      BtnUnJZ.Enabled := False;
      BtnUnJZ.Hint := Format('本月无数据，不能反结转[%s]的数据！',[NextMon]);
    end;
  end;
  if FldValueExist('应付帐款期初余额表','年月',ThisMon,'所属公司='+AddYH(PGSJC))=False then begin
    BtnUnJZ.Enabled := False;
    BtnUnJZ.Hint := Format('禁止取消结转，[%s]没有数据记录！',[ThisMon]);
  end;

end;



end.
