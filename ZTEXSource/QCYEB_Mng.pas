unit QCYEB_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB,
  cxCurrencyEdit, cxCheckBox;

type
  TYeType=(ytCash,ytBank);  //现金账,银行账

type
  TFrmQCYEBMng = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlHdr: TAutoPanel;
    LblGsYH: TLabel;
    Label2: TLabel;
    BoxBank: TcxComboBox;
    BoxYea: TcxComboBox;
    Bevel1: TBevel;
    SeeBtn: TSpeedButton;
    BtnInit: TSpeedButton;
    BtnCalc: TSpeedButton;
    BtnJZ: TSpeedButton;
    BtnUnJZ: TSpeedButton;
    BtnPrint: TSpeedButton;
    ExitBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxMenu1: TcxGridPopupMenu;
    OpenTimer: TTimer;
    View1Mon: TcxGridDBColumn;
    View1QcYE: TcxGridDBColumn;
    View1BQSR: TcxGridDBColumn;
    View1BQZC: TcxGridDBColumn;
    View1QMYE: TcxGridDBColumn;
    View1JZ: TcxGridDBColumn;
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
    procedure BtnCalcClick(Sender: TObject);
    procedure BtnJZClick(Sender: TObject);
    procedure BtnUnJZClick(Sender: TObject);
    procedure BtnPrintClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
  private
    { Private declarations }
    FYeType:TYeType;
    procedure SetYeType(const Value:TYeType);
    procedure FreshGSItems;   //刷新公司条目
    procedure FreshMonBox;    //刷新年度条目
    procedure OpenData;       //打开数据
    procedure SetInitBtnStatus(GS,Yea:string);  //设置初始化按钮的状态
    procedure SetOtherBtnStatus; //设置其他按钮的状态
    procedure CalcBQSrZC(GS,Mon:string);  //计算本期收入支出汇总
    procedure CalcBQSrZCForCash(GS,Mon:string);  //计算现金本期收入支出汇总
    procedure CalcBQSrZCForBank(GS,Mon:string);  //计算银行本期收入支出汇总
    procedure LockLinkDataBill(Gs,Mon:string;Lock:Boolean);  //设置关联单据的锁定状态
  public
    { Public declarations }
    MainTbl:string;  //主表
    property YeType:TYeType read FYeType write SetYeType;
  end;

var
  FrmQCYEBMng: TFrmQCYEBMng;

procedure OpenQCYEBMng(aYeType:TYeType);  //打开余额汇总表
function GetNextMon(sMon:string):string;  //获取当前会计月份的下一个月份
function GetPrevMon(sMon:string):string;  //获取当前会计月份的上一个月份

implementation

uses MyPublic, Values, Sv_Data, QCYE_Init, Show_Error, PrintGrid, Mxz_XJYH_View;

{$R *.dfm}

function GetNextMon(sMon:string):string;  //获取当前会计月份的下一个月份
var
  Yea,Mon,nMon:string;
  vYea,vMon:Integer;
begin
  ShowError(Length(sMon)<>6,'会计年月'+sMon+'"格式不正确,应该是6位长度的数字字符串');
  Yea := Copy(sMon,1,4);
  Mon := Copy(sMon,5,2);
  vYea := StrToInt(Yea);
  vMon := StrToInt(Mon);
  vMon := vMon + 1;
  if vMon>12 then begin
    vMon := 1;
    vYea := vYea + 1;
  end;
  nMon := LeftWith0(vYea,4)+LeftWith0(vMon,2);
  Result := nMon;
end;

function GetPrevMon(sMon:string):string;  //获取当前会计月份的上一个月份
var
  Yea,Mon,nMon:string;
  vYea,vMon:Integer;
begin
  ShowError(Length(sMon)<>6,'会计年月'+sMon+'"格式不正确,应该是6位长度的数字字符串');
  Yea := Copy(sMon,1,4);
  Mon := Copy(sMon,5,2);
  vYea := StrToInt(Yea);
  vMon := StrToInt(Mon);
  vMon := vMon - 1;
  if vMon<1 then begin
    vMon := 12;
    vYea := vYea - 1;
  end;
  nMon := LeftWith0(vYea,4)+LeftWith0(vMon,2);
  Result := nMon;
end;

procedure OpenQCYEBMng(aYeType:TYeType);  //打开余额汇总表
begin
  FrmQCYEBMng:= TFrmQCYEBMng.Create(Application.MainForm);
  FrmQCYEBMng.YeType := aYeType;
  ShowMdiForm(FrmQCYEBMng);
end;

{ TFrmQCYEBMng }

procedure TFrmQCYEBMng.BoxGCPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmQCYEBMng.BoxYeaPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmQCYEBMng.CalcBQSrZC(GS,Mon:string);  //计算本期收入支出汇总
begin
  case YeType of
    ytCash: CalcBQSrZCForCash(GS,Mon); //计算现金本期收入支出汇总
    ytBank: CalcBQSrZCForBank(GS,Mon);  //计算银行本期收入支出汇总
  end;
end;

procedure TFrmQCYEBMng.CalcBQSrZCForCash(GS,Mon:string);  //计算现金本期收入支出汇总
var
  Qry:TADOQuery;
  QCYE,BQSR,BQZC,QMYE:Double;
begin
  ShowError(Mon='','请先选择会计年月!');

  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 年月,''全部'' as 公司, ');
    Qry.SQL.add('  SUM(本期收入) as 本期收入, ');
    Qry.SQL.add('   SUM(本期支出) as 本期支出 ');
    Qry.SQL.add('FROM ( ');
    Qry.SQL.add('	Select CONVERT(VarChar(6),日期,112) as 年月,');
    Qry.SQL.add('	   SUM(ISNULL(收款金额,0)) as 本期收入,');
    Qry.SQL.add('	   0.00 as 本期支出 ');
    Qry.SQL.add('	  From 收款记录 ');
     Qry.SQL.add('	Where 账目类别=''现金'' ');
    Qry.SQL.add('	  and CONVERT(VarChar(6),日期,112)=' +addYH(Mon) );
    Qry.SQL.add('	Group By CONVERT(VarChar(6),日期,112) ');
    Qry.SQL.add(' ');
    Qry.SQL.add('    UNION ALL ');
    Qry.SQL.add(' ');
    Qry.SQL.add('	Select CONVERT(VarChar(6),日期,112) as 年月, ');
    Qry.SQL.add('		0.00 as 本期收入, ');
    Qry.SQL.add('		SUM(ISNULL(付款金额,0)) as 本期支出 ');
    Qry.SQL.add('	  From 付款记录 ');
    Qry.SQL.add('	Where 账目类别=''现金'' ');
    Qry.SQL.add('	  and CONVERT(VarChar(6),日期,112)='+addYH(Mon) );
    Qry.SQL.add('	Group By CONVERT(VarChar(6),日期,112)');
    Qry.SQL.add(') Tbl  ');
    Qry.SQL.add('Group By 年月 ');
    Qry.Open;
    BQSR := GetFF(Qry,'本期收入');
    BQZC := GetFF(Qry,'本期支出');
    SampleData(cdsMain,'本期收入',BQSR);
    SampleData(cdsMain,'本期支出',BQZC);
    QCYE := GetFF(cdsMain,'期初余额');
    QMYE := QCYE + BQSR - BQZC;
    SampleData(cdsMain,'期末余额',QMYE);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmQCYEBMng.CalcBQSrZCForBank(GS,Mon:string);  //计算银行本期收入支出汇总
var
  Qry:TADOQuery;
  QCYE,BQSR,BQZC,QMYE:Double;
begin
  ShowError(Mon='','请先选择会计年月!');
  ShowError(GS='','请先选择公司银行!');

  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 年月, 银行 As 公司, ');
    Qry.SQL.add('   SUM(本期收入) as 本期收入, ');
    Qry.SQL.add('   SUM(本期支出) as 本期支出 ');
    Qry.SQL.add('FROM ( ');
    Qry.SQL.add('	Select CONVERT(VarChar(6),日期,112) as 年月, ');
    Qry.SQL.add('	   收款银行 as 银行, ');
    Qry.SQL.add('	   SUM(ISNULL(收款金额,0)) as 本期收入, ');
    Qry.SQL.add('	   0.00 as 本期支出 ');
    Qry.SQL.add('	  From 收款记录 ');
    Qry.SQL.add('	Where 账目类别=''银行'' ');
    Qry.SQL.add('	  and CONVERT(VarChar(6),日期,112)='+addYH(Mon) );
    Qry.SQL.add('	  and 收款银行='+addYH(GS) );
    Qry.SQL.add('	Group By CONVERT(VarChar(6),日期,112),收款银行 ');
    Qry.SQL.add(' ');
    Qry.SQL.add('    UNION ALL ');
    Qry.SQL.add(' ');
    Qry.SQL.add('	Select CONVERT(VarChar(6),日期,112) as 年月, ');
    Qry.SQL.add('	    付款银行 As 银行, ');
    Qry.SQL.add('		0.00 as 本期收入, ');
    Qry.SQL.add('		SUM(ISNULL(付款金额,0)) as 本期支出 ');
    Qry.SQL.add('	  From 付款记录 ');
    Qry.SQL.add('	Where 账目类别=''银行'' ');
    Qry.SQL.add('	  and CONVERT(VarChar(6),日期,112)=' + AddYH(Mon) );
    Qry.SQL.add('	  and 付款银行='+addYH(GS) );
    Qry.SQL.add('	Group By CONVERT(VarChar(6),日期,112),付款银行 ');
    Qry.SQL.add(') Tbl ');
    Qry.SQL.add('Group By 年月,银行 ');

    Qry.Open;
    BQSR := GetFF(Qry,'本期收入');
    BQZC := GetFF(Qry,'本期支出');
    SampleData(cdsMain,'本期收入',BQSR);
    SampleData(cdsMain,'本期支出',BQZC);
    QCYE := GetFF(cdsMain,'期初余额');
    QMYE := QCYE + BQSR - BQZC;
    SampleData(cdsMain,'期末余额',QMYE);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmQCYEBMng.BtnCalcClick(Sender: TObject);
var
  GS,Mon:string;
begin
  inherited;
  GS := GetSS(cdsMain,'公司');
  Mon := GetSS(cdsMain,'年月');
  ShowError(GS='','请先选择所属公司!');
  ShowError(Mon='','请先选择会计年月!');

  if MessageYesCancel(Format('确定要计算"%s"的"%s"的收入支出吗?',[GS,Mon]),mbYes)<>mrYes then Exit;

  CalcBQSrZC(GS,Mon);    //计算本期收入支出汇总
  SaveDataSet(cdsMain);  //保存数据
  MessageInformation('计算完成.');
end;

procedure TFrmQCYEBMng.BtnInitClick(Sender: TObject);
var
  GS,Mon,sYe:String;
begin
  inherited;
  GS := BoxBank.Text;
  Mon := GetSS(cdsMain,'年月','',False);
  sYe := GetSS(cdsMain,'期初余额','0',False);
  if GetInitQC(GS,Mon,sYe)=False then Exit;
  InitQcYE(MainTbl,GS,Mon,sYe);  //登录初始余额
  OpenData;
  if cdsMain.Locate('公司;年月',VarArrayOf([GS,Mon]),[])=False then
    cdsMain.First;
end;

procedure TFrmQCYEBMng.BtnJZClick(Sender: TObject);
var
  GS,Mon,nMon,sYe:string;
  isJZ:Boolean;
  QMYE:Double;
begin
  inherited;
  GS := GetSS(cdsMain,'公司');
  Mon := GetSS(cdsMain,'年月');
  ShowError(GS='','请先选择所属公司!');
  ShowError(Mon='','请先选择会计年月!');

  isJZ := GetBB(cdsMain,'结账');
  ShowError(isJZ,Mon+'已经结账.');   //如果已结账,报错退出

  if MessageYesCancel(Format('确定要结转"%s"的"%s"的数据吗?',[GS,Mon]),mbYes)<>mrYes then Exit;

  CalcBQSrZC(GS,Mon);    //计算本期收入支出汇总
  SampleData(cdsMain,'结账',True);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  nMon := GetNextMon(Mon); //获取下一个会计年度
  QMYE := GetFF(cdsMain,'期末余额');
  sYE := FormatFloat('0.00',QMYE);
  InitQcYE(MainTbl,GS,nMon,sYe);  //登记期初余额 下一个月的
  LockLinkDataBill(Gs, Mon,True);     //设置关联单据的锁定状态
  SaveDataSet(cdsMain);  //保存数据
  OpenData;  //重新打开数据
  MessageInformation(Mon+'结账完成.');
end;

procedure TFrmQCYEBMng.BtnPrintClick(Sender: TObject);
var
  MainTitle,subTitle:string;
begin
  inherited;
  MainTitle := PnlTop.Caption;
  subTitle := '打印日期:'+ FormatDateTime('yyyy"年"mm"月"dd"日"',Date);
  PrintGridView(View1,nil,MainTitle,subTitle);
end;

procedure TFrmQCYEBMng.BtnUnJZClick(Sender: TObject);
var
  GS,Mon,nMon,sYe:string;
  isJZ:Boolean;
  QMYE:Double;
begin
  inherited;
  GS := GetSS(cdsMain,'公司');
  Mon := GetSS(cdsMain,'年月');
  ShowError(GS='','请先选择所属公司!');
  ShowError(Mon='','请先选择会计年月!');

  isJZ := GetBB(cdsMain,'结账');
  ShowError(isJZ=False,Mon+'还没有结账.');   //如果已结账,报错退出

  if CanUnJzBQ(MainTbl,GS,Mon,True)=False then Exit;  //判断本期是否能取消结账
  
  if MessageYesCancel(Format('确定要取消结转"%s"的"%s"的数据吗?',[GS,Mon]))<>mrYes then Exit;

  SampleData(cdsMain,'结账',False);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  nMon := GetNextMon(Mon); //获取下一个会计年度
  DeleteQcYE(MainTbl,GS,nMon);  //删除表的余额记录
  LockLinkDataBill(Gs, Mon,False);     //设置关联单据的锁定状态
  SaveDataSet(cdsMain);  //保存数据
  OpenData;  //重新打开数据
  MessageInformation(Mon+'已经取消结账.');
end;

procedure TFrmQCYEBMng.cdsMainAfterClose(DataSet: TDataSet);
begin
  inherited;
  SetOtherBtnStatus; //设置其他按钮的状态
end;

procedure TFrmQCYEBMng.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  SetOtherBtnStatus; //设置其他按钮的状态
end;

procedure TFrmQCYEBMng.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmQCYEBMng.FreshGSItems;
begin
  case YeType of
    ytCash: begin
              MainTbl := '现金账余额表';
              BoxBank.Properties.Items.Clear;
              BoxBank.Properties.Items.Add('全部');
            end;
    ytBank: begin
              MainTbl := '银行账余额表';
              FreshComboBox(BoxBank.Properties.Items,'F_开户银行','银行简称');
            end;
  end;
  BoxBank.ItemIndex := 0 ;
end;

procedure TFrmQCYEBMng.FreshMonBox;
var
  Yea,Idx:Integer;
  sYea:string;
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
end;

procedure TFrmQCYEBMng.LockLinkDataBill(Gs, Mon: string; Lock: Boolean);     //设置关联单据的锁定状态
var
  Qry:TADOQuery;
begin
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('UPdate 收款记录 ');
    Qry.SQL.add('   Set 财务锁定='+IIF(Lock,'1','0'));
    Qry.SQL.add('Where 账目类别='+addYH(IIF(YeType=ytCash,'现金','银行')) );
    Qry.SQL.add('  and CONVERT(VarChar(6),日期,112)='+ AddYH(Mon));
    if YeType=ytBank then
    Qry.SQL.add('  and 收款银行=' + AddYH(GS) );
    Qry.SQL.add(' ; ');
    Qry.SQL.add('Update 付款记录 ');
    Qry.SQL.add('  Set 财务锁定='+IIF(Lock,'1','0'));
    Qry.SQL.add('Where 账目类别='+addYH(IIF(YeType=ytCash,'现金','银行')) );
    Qry.SQL.add('  and CONVERT(VarChar(6),日期,112)='+ AddYH(Mon));
    if YeType=ytBank then
    Qry.SQL.add('  and 付款银行=' + AddYH(GS) );

    Qry.ExecSQL;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmQCYEBMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshGSItems;
  FreshMonBox;
  OpenData;
end;

procedure TFrmQCYEBMng.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmQCYEBMng.SetYeType(const Value: TYeType);
begin
  LblGsYH.Visible := (Value= ytBank);
  BoxBank.Visible := LblGsYH.Visible;
  case Value of
    ytCash: begin
              Caption := '现金账汇总表';
              PnlTop.Caption := Caption;
            end;
    ytBank: begin
              Caption := '银行账汇总表';
              PnlTop.Caption := Caption;
            end;
  end;
  if FYeType=Value then Exit;
  FYeType := Value;
end;

procedure TFrmQCYEBMng.View1DblClick(Sender: TObject);
var
  YeaMon,sBank:string;
begin
  inherited;
  YeaMon := GetSS(cdsMain,'年月');
  sBank := GetSS(cdsMain,'公司');
  OpenMXZXjYh(YeType,YeaMon,sBank);  //打开现金/银行的明细账
end;

procedure TFrmQCYEBMng.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  SetOtherBtnStatus; //设置其他按钮的状态
end;

procedure TFrmQCYEBMng.View1MonGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  inherited;
  AText := Copy(AText,1,4)+'年'+Copy(AText,5,2)+'月';
end;

procedure TFrmQCYEBMng.OpenData;
var
  GS,Yea,cGS,cMon:string;
begin
  if cdsMain.Active then begin
    cGS := GetSS(cdsMain,'公司');
    cMon := GetSS(cdsMain,'年月');
  end;
  GS := BoxBank.Text;
  Yea := BoxYea.Text;
  Yea := Copy(Yea,1,4);
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From '+ MainTbl );
  cdsMain.SQL.Add('Where 公司=' + addYH(GS));
  cdsMain.SQL.Add('  and SubString(年月,1,4)='+addYH(Yea));
  cdsMain.SQL.Add('Order By 年月 ');
  try
    cdsMain.Open;
    if (cGS<>'') and (cMon<>'') then begin
      if cdsMain.Locate('公司;年月',VarArrayOf([cGS,cMon]),[])=False then begin
        cdsMain.First;
      end;
    end;
    SetInitBtnStatus(GS,Yea); //设置初始化按钮的状态
  except
    ShowADOCError();
  end;
end;

procedure TFrmQCYEBMng.SetInitBtnStatus(GS,Yea:string); //设置初始化按钮的状态
var
  Qry:TADOQuery;
  sYea,cYea:string;
begin
  BtnInit.Enabled := False;
  BtnInit.Visible := False;
  if GS='' then Exit;
  if Yea='' then Exit;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select MIN(年月) as 年月 From '+ MainTbl);
    Qry.SQL.add('Where 公司='+ AddYH(GS));
    Qry.SQL.add('  and SubString(年月,1,4)<='+addYH(Yea));
    Qry.Open;
    sYea := GetSS(Qry,'年月');
    if sYea='' then begin
      BtnInit.Enabled := True;
      BtnInit.Visible := True;
    end else begin
      if Qry.Active then Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('Select 年月,结账 From '+MainTbl );
      Qry.SQL.add('Where 公司='+ AddYH(GS));
      Qry.SQL.add('  and SubString(年月,1,4)>='+addYH(sYea));
      Qry.SQL.add(' and ISNULL(结账,0)=1');
      Qry.Open;
      if Qry.RecordCount=0 then begin
        BtnInit.Enabled := True;
        BtnInit.Visible := True;
      end;
      if cdsMain.Active then begin
        cYea := GetSS(cdsMain,'年月');
        if SameText(sYea,cYea)=False then begin
          BtnInit.Enabled := False;
        end;
      end;
    end;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmQCYEBMng.SetOtherBtnStatus; //设置其他按钮的状态
var
  isJZ:Boolean;
  sMon:string;
begin
  BtnCalc.Enabled := cdsMain.Active;
  BtnJZ.Enabled := cdsMain.Active;
  BtnUnJZ.Enabled := cdsMain.Active;
  BtnPrint.Enabled := cdsMain.Active;
  if cdsMain.Active then begin
    sMon := GetSS(cdsMain,'年月');
    isJZ := GetBB(cdsMain,'结账');
    BtnCalc.Enabled := (not isJz) and (sMon<>'');
    BtnJZ.Enabled := (not isJz) and (sMon<>'');
    BtnUnJZ.Enabled := (isJz) and (sMon<>'');
  end;
end;


end.
