unit ScanMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, jpeg, ExtCtrls, AutoPnl,
  Grids, ValEdit, TntExtCtrls, StdCtrls, TntStdCtrls, ComCtrls, RMD_ADO,
  RM_dset, RM_dbset, RM_Desgn, RM_class, DB, ADODB, ScanUnit, Imm, Menus,
  TntMenus, CheckConnectionThread,Math;

type
  TFrmScanMain = class(TForm)
    sBar: TStatusBar;
    GrpHistory: TTntGroupBox;
    Bevel1: TBevel;
    PnlDYRB: TTntPanel;
    ValueList1: TValueListEditor;
    PnlQR: TAutoPanel;
    PnlEMPinfo: TAutoPanel;
    cxLbEmpMC: TTntPanel;
    cxEmpMC: TTntPanel;
    cxLbEmpGX: TTntPanel;
    cxEmpGX: TTntPanel;
    PnlSCMinfo: TAutoPanel;
    cxLbSCM1: TTntPanel;
    cxSCM: TTntPanel;
    cxLbSCM2: TTntPanel;
    cxDDH: TTntPanel;
    cxLbSCM3: TTntPanel;
    cxPM: TTntPanel;
    cxLbSCM4: TTntPanel;
    cxGG: TTntPanel;
    cxLbSCM5: TTntPanel;
    cxDDSL: TTntPanel;
    cxLbSCM6: TTntPanel;
    cxBBSL: TTntPanel;
    cxBtnEdt: TTntPanel;
    TntPanel1: TTntPanel;
    cxYSGX: TTntPanel;
    PnlBarcode: TAutoPanel;
    ImgBarHead: TImage;
    ImgBackDel: TImage;
    PnlInfo: TTntPanel;
    PnlResult: TTntPanel;
    cxSMTJ: TTntPanel;
    OpenTimer: TTimer;
    RMReport1: TRMReport;
    RMDesigner1: TRMDesigner;
    RMDBDataSet1: TRMDBDataSet;
    RMDADOComponents1: TRMDADOComponents;
    MsgPnl: TAutoPanel;
    TntMainMenu1: TTntMainMenu;
    BoxBarcode: TTntEdit;
    FocusTimer1: TTimer;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxBarcodeKeyPress(Sender: TObject; var Key: Char);
    procedure BoxBarcodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ImgBackDelClick(Sender: TObject);
    procedure PnlDYRBClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BoxBarcodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FocusTimer1Timer(Sender: TObject);
    procedure PnlBarcodeDblClick(Sender: TObject);
    procedure ImgBarHeadClick(Sender: TObject);
  private
    { Private declarations }
    FCurEmpCode:string;  //当前员工码
    FCurEmpMc:string;    //当前员工姓名
    FCurGxMC:string;     //当前工序名称
    FCurGunID:string;    //当前扫码枪编码
    FisExamer:Boolean;   //是否有检验权限,是否是检验员工
    FCheckThread: TCheckConnectionThread;

    FAppWasActive: Boolean;
    procedure CheckAndSetFocus;
    procedure CheckAndBringToFront;
    
    procedure SetCurEmpCode(Value:string);
    procedure SetCurEmpMc(Value:string);
    procedure SetCurGxMC(Value:string);
    procedure SetCurGunID(Value:string);
    procedure SetisExamer(Value:Boolean);

    procedure StartMonitoring;
    procedure StopMonitoring;

    procedure ClearSCMInfo;  //清除生产码的信息
    procedure FreshEMPInfo(EmpCode:string);  //根据员工码刷新员工及产量统计信息
    procedure SaveLastEmpInfo(QRCode,GunID:string);       //储存员工信息
    procedure LoadLastEmpInfo(GunID:string);       //恢复员工信息
    procedure FreshEmpTodayWkQty(EmpMc:string); //刷新员工今日报工产量

    procedure DealWithQRCode(QRCode:string);  //处理扫入的二维码
    procedure DealWithEMPCode(QRCode:string);  //处理员工码
    procedure DealWithSCMCode(QRCode:string);  //处理生产码

    procedure ShowSCMInfo(QryOK,QrySM:TADOQuery;sSL:string);  //显示生产码的相关信息
    procedure ShowErrMsg(ErrMsg:string);       //显示红色错误信息
    procedure ShowInfoMsg(infoMsg,ZDMsg:string;FontSize:Integer);     //显示蓝色提示信息
    procedure WriteIntoQrySM(QrySM:TADOQuery;GxMC,sSL:string);  //向生产_生产码表写入数据
    procedure WriteIntoQrySC(QrySC,QryOK,QrySM:TADOQuery;SCM,GunID,EmpCode,EmpMC,GxMC,EmpFac,FacRoom,Depart,sSL:string);  //向生产传递单明细_生产写入数据
    procedure WriteIntoQryLG(QryLG,QryOK,QrySM:TADOQuery;SCM,GunID,EmpCode,EmpMC,GxMC,EmpFac,FacRoom,Depart,sSL,QRCode:string);  //向生产_扫码已处理写入数据
  public
    { Public declarations }
    curFacMc,curFacRoom,CurDepart:string;

    procedure WMAdoConnInfo(var Msg: TMessage); message WM_ADOCONN_INFO;

    property CurEmpCode:string read FCurEmpCode write SetCurEmpCode;
    property CurEmpMc:string read FCurEmpMc write SetCurEmpMc;
    property CurGxMC:string read FCurGxMC write SetCurGxMC;
    property CurGunID:string read FCurGunID write SetCurGunID;
    property isExamer:Boolean read FisExamer write SetisExamer;
  end;

var
  FrmScanMain: TFrmScanMain;

implementation

uses
  sv_DataB, SQLThreadUnit, TextToSpeechUnit, QuitAsk, LogUnit;

{$R *.dfm}

procedure SetSogouWubiEnglishMode(Handle: HWND);     // 设置输入法为英文状态
//var
//  vImc:HIMC;
begin
//  vImc := ImmGetContext(Handle);
//  if vImc <> 0 then
//  try
//    // 强制关闭输入法（英文状态）
//    ImmSetOpenStatus(vImc, False);
//
//    // 搜狗五笔特定：设置输入法为英文标点
//    ImmSetConversionStatus(vImc, IME_CMODE_ALPHANUMERIC, 0);
//  finally
//    ImmReleaseContext(Handle, vImc);
//  end;
end;

procedure ToggleSogouWubiToEnglish;      // 模拟搜狗五笔的切换快捷键（分号键）
begin
  // 按下分号键（搜狗五笔默认切换键）
//  keybd_event(VK_OEM_1, 0, 0, 0);      // 分号键按下
//  keybd_event(VK_OEM_1, 0, KEYEVENTF_KEYUP, 0); // 分号键释放
end;


procedure TFrmScanMain.BoxBarcodeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Cnt:Integer;
  sCode,sLine:string;
begin
  if Key=VK_RETURN then begin
    Cnt:=ValueList1.Strings.Count+1;
    sCode:=BoxBarcode.Text;
    if sCode='' then Exit;

    sLine:=Format('%d=%s',[Cnt,sCode]);
    ValueList1.Strings.Insert(0,sLine);
    GrpHistory.Caption:=Format('今日扫码 %d 次',[Cnt]);

    BoxBarcode.Text:='';
    PnlInfo.Caption:='状态:等待扫码中...';
    PnlInfo.Update;
    DealWithQRCode(sCode);  //处理扫入的二维码
  end;

end;

procedure TFrmScanMain.BoxBarcodeKeyPress(Sender: TObject; var Key: Char);
begin
  PnlInfo.Caption:='状态:正在扫码中......';
  PnlInfo.Update;
end;

procedure TFrmScanMain.BoxBarcodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Cnt:Integer;
  sCode,sLine:string;
begin
  if Key=VK_RETURN then begin
    Cnt:=ValueList1.Strings.Count+1;
    sCode:=BoxBarcode.Text;
    if sCode='' then Exit;

    sLine:=Format('%d=%s',[Cnt,sCode]);
    ValueList1.Strings.Insert(0,sLine);
    GrpHistory.Caption:=Format('今日扫码 %d 次',[Cnt]);

    BoxBarcode.Text:='';
    PnlInfo.Caption:='状态:等待扫码中...';
    PnlInfo.Update;
    DealWithQRCode(sCode);  //处理扫入的二维码
  end;

end;

procedure TFrmScanMain.CheckAndBringToFront;
var
  AppActive: Boolean;
  ForegroundWnd: HWND;
  ProcessId: DWORD;
begin
  // 获取当前前景窗口
  ForegroundWnd := GetForegroundWindow;
  
  // 检查前景窗口是否属于当前应用程序
  if ForegroundWnd <> 0 then
  begin
    GetWindowThreadProcessId(ForegroundWnd, ProcessId);
    AppActive := (ProcessId = GetCurrentProcessId);
  end
  else
  begin
    AppActive := Application.Active;
  end;
  
  // 如果应用程序失去焦点
  if not AppActive then
  begin
    // 记录状态
    FAppWasActive := False;
    
    // 只有当Tag不等于-1时才激活窗口
    if BoxBarcode.Tag <> -1 then
    begin
      // 强行将窗口置前
      if WindowState = wsMinimized then
        WindowState := wsNormal;
        
      SetForegroundWindow(Handle);
      BringToFront;
      
      // 设置BoxBarcode获得焦点
      BoxBarcode.SetFocus;
      BoxBarcode.SelStart := Length(BoxBarcode.Text);
    end;
  end
  else
  begin
    FAppWasActive := True;
  end;
end;

procedure TFrmScanMain.CheckAndSetFocus;
begin
  // 只有当Tag不等于-1时才强制设置焦点
  if BoxBarcode.Tag <> -1 then begin
    // 检查BoxBarcode是否获得焦点
    if not BoxBarcode.Focused then begin
      BoxBarcode.SetFocus;
      // 将光标定位到文本末尾，方便查看
      BoxBarcode.SelStart := Length(BoxBarcode.Text);
    end;
  end;
end;

procedure TFrmScanMain.ClearSCMInfo;
begin
  cxSCM.Caption:='-';
  cxDDH.Caption:='-';
  cxPM.Caption:='-';
  cxGG.Caption:='-';
  cxDDSL.Caption:='-';
  cxBBSL.Caption:='-';
  cxYSGX.Caption:='-';
  cxBtnEdt.Font.Color:=clMaroon;  //褐紫红色
end;

procedure TFrmScanMain.DealWithEMPCode(QRCode: string);
var
  EmpCode,Ewm,GunID,sSL:string;
begin
  EmpCode:=GetJSONKeyValue(QRCode,'EMPCODE','员工码');
  if EmpCode='' then begin
    PlayTextVoice('无效的员工码');
    ShowErrMsg('无效的员工码:'+QRCode);
    Exit;
  end;
  CurEmpCode:=EmpCode;
  GetMsgPart(QRCode,Ewm,sSL,GunID);  //返回扫码枪ID
  CurGunID:=GunID;
  PlayTextVoice('员工码:'+CurEmpMC+',工序:'+CurGxMC);
  SaveLastEmpInfo(QRCode,GunID);       //储存员工信息
  SaveEMPScanLog(QRCode,GunID);   //保存员工码扫码日志

end;

procedure TFrmScanMain.DealWithQRCode(QRCode: string);
var
  Ewm,sSL,GunID:string;
begin
  if Trim(QRCode)='' then Exit;
  GetMsgPart(QRCode,Ewm,sSL,GunID);  //返回扫码枪ID
  CurGunID:=GunID;
  sBar.Panels[5].Text:=FormatDateTime('hh:nn:ss',now);
  if Pos('"EMP"',UpperCase(QRCode))>0 then begin
    WriteLog(QRCode);
    DealWithEMPCode(QRCode);  //处理员工码
    WriteLog(Format('员工码:%s,姓名:%s,工序:%s,枪号:%s',[CurEmpCode,CurEmpMc,CurGxMc,CurGunID]));
    ShowInfoMsg(QRCode,CurEmpMc,100);
    ClearSCMInfo;  //清除生产码的信息
    PnlResult.Caption:='';
    FreshEmpTodayWkQty(CurEmpMc); //刷新员工今日报工产量
  end else
  if Pos('"SCM"',UpperCase(QRCode))>0 then begin
    PnlResult.Caption:='';
    WriteLog(Format('生产码:%s,姓名:%s,工序:%s,枪号:%s',[QRCode,CurEmpMc,CurGxMc,CurGunID]));
    DealWithSCMCode(QRCode);  //处理生产码
  end else begin
    WriteLog('无效的条码:'+QRCode);
    PlayTextVoice('无效的条码!请扫其他有效码');
    ShowErrMsg('无效的条码!请扫其他有效码');
  end;
end;

procedure TFrmScanMain.DealWithSCMCode(QRCode: string);
var
  SCM,sID,SCEwm,sSL,GunID:string;
  QryOK,QrySM,QrySC,QryLG:TADOQuery;
  sKey,EmpCode,EmpMC,GxMC,EmpFac,FacRoom,Depart,ExTag:string;
  vSL:Double;
  nSL:Integer;
begin  //{"TYP":"SCM","PPCODE":"6925112294700","ORDERNO":"16148","PKQTY":"21","ID":"128470"},22,918
  GetMsgPart(QRCode,SCEwm,sSL,GunID);    //获取GunID  //获取人工输入的数量
  WriteLog('生产码:'+SCEwm);
  WriteLog('数量:'+sSL);
  WriteLog('枪编码:'+GunID);

  vSL:=StrToFloatDef(sSL,0);
  nSL:=Ceil(vSL);
  sSL:=IntToStr(nSL);

  if nSL=0 then begin
    MsgPnl.ShowPnlCenter('问题码:'+QRCode);
    MsgPnl.Color:=clRed;
    WriteLog('扫码输入的数量为0,请注意!'+QRCode);
    sSL:='0';
  end;

  sKey:=Format('扫码枪%s信息',[GunID]);
  EmpCode:=GetINIDef(sKey,'员工码');
  EmpMC  :=GetINIDef(sKey,'员工姓名');
  GxMC   :=GetINIDef(sKey,'工序名称');
  EmpFac :=GetINIDef(sKey,'工厂名称');
  FacRoom :=GetINIDef(sKey,'车间名称');
  Depart :=GetINIDef(sKey,'生产部门');

  ExTag  :=GetINIDef(sKey,'检验标识','否');
  SetINI(sKey,'最新生产码',QRCode);

  sBar.Panels[3].Text:=GunID;
  sBar.Panels[5].Text:=FormatDateTime('hh:nn:ss',Now);
  sBar.Panels[6].Text:=EmpCode;
  sBar.Panels[7].Text:=EmpMC;
  sBar.Panels[8].Text:=GxMC;
  sBar.Panels[9].Text:=ExTag;

  if (EmpCode='') or (EmpMC='') then begin
    ShowErrMsg('错误:扫码枪号[%s]未找到员工码,请先扫员工码!');
    Exit;
  end;
  if (GxMC='') then begin
    ShowErrMsg('错误:扫码枪号[%s]没有工序名称,请先扫员工码!');
    Exit;
  end;
  if ExTag='是' then begin
    cxBtnEdt.Hint:='当前用户允许修改数量';
    cxBtnEdt.Tag:=1;
  end else begin
    cxBtnEdt.Hint:='当前用户禁止修改数量';
    cxBtnEdt.Tag:=-1;
  end;

  SCM:=GetJSONKeyValue(QRCode,'PPCODE');
  sID:=GetJSONKeyValue(QRCode,'ID');
  if (SCM='') or (sID='') then begin
    ShowErrMsg('码格式不正确:'+QRCode);
    Exit;
  end;
  QryOK:=CreateADOQ(ltOptimistic);                 //生产传递单明细OkView
  QrySM:=CreateADOQ(ltOptimistic);     //生产_生产码表
  QrySC:=CreateADOQ(ltOptimistic);                 //生产传递单明细_生产
  QryLG:=CreateADOQ(ltOptimistic);                 //生产_扫码已处理
  try
    QryOK.SQL.Add('SELECT UUID,订单号,生产传递单号,序号,产品编号,花型中文名称,中文名称,产品规格,颜色,门幅,克重,数量,ID');
    QryOK.SQL.Add(' FROM 生产传递单明细OkView WHERE ID='+sID);
    QrySM.SQL.Add('SELECT * FROM 生产_生产码表 WHERE 生产码='+addYH(SCM));
    QrySC.SQL.Add(Format('SELECT * FROM 生产传递单明细_生产 WHERE 生产码=''%s'' AND 工序名称=''%s''',[SCM,GxMC]));
    QryLG.SQL.Add('SELECT * FROM 生产_扫码已处理 WHERE ID=0');
    try
      QryOK.Open;
      QrySM.Open;
      QrySC.Open;
      QryLG.Open;
      if QryOK.IsEmpty then begin
        ShowErrMsg(Format('生产传递单明细OkView ID:%s不存在!',[sID]));
        Exit;
      end;
      if QrySM.IsEmpty then begin
        ShowErrMsg(Format('生产码:%s不存在!',[SCM]));
        Exit;
      end;

      if StrToFloatDef(sSL,0)=0 then begin
        sSL:=IntToStr(GetII(QrySM,'本包数量'));
//        MessageError(Format('已切换使用"本包数量:%s"',[sSL]));
      end;

      ShowSCMInfo(QryOK,QrySM,sSL);  //显示生产码的相关信息

      WriteIntoQrySM(QrySM,GxMC,sSL);  //向生产_生产码表写入数据

      WriteIntoQrySC(QrySC,QryOK,QrySM,SCM,GunID,EmpCode,EmpMC,GxMC,EmpFac,FacRoom,Depart,sSL);  //向生产传递单明细_生产写入数据

      WriteIntoQryLG(QryLG,QryOK,QrySM,SCM,GunID,EmpCode,EmpMC,GxMC,EmpFac,FacRoom,Depart,sSL,QRCode);  //向生产_扫码已处理写入数据

      ShowInfoMsg(Format('%s,生产码:%s,%s,数量:%s',[EmpMC,SCM,GxMC,sSL]),sSL,240);

      FreshEmpTodayWkQty(EmpMc);   //刷新员工今日报工产量

      PlayTextVoice(Format('%s:%s条',[GxMc,sSL]));    //播放语音

    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    QryOK.Free;
    QrySM.Free;
    QrySC.Free;
    QryLG.Free;
  end;

end;

procedure TFrmScanMain.FocusTimer1Timer(Sender: TObject);
begin
  // 检查并设置焦点
  CheckAndSetFocus;
  
  // 检查并激活窗口
  CheckAndBringToFront;

end;

procedure TFrmScanMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if ConfirmQuit()=False then begin
    CanClose:=False;
  end;
  if CanClose then begin
    StopMonitoring;
  end;
end;

procedure TFrmScanMain.FormCreate(Sender: TObject);
begin
  FCheckThread := nil;
  cxEmpMC.Caption:='-';
  cxEmpGX.Caption:='-';
  cxSMTJ.Caption:='== == == == == == == == ==';
end;

procedure TFrmScanMain.FormShow(Sender: TObject);
begin
  ValueList1.Strings.Clear;
  // 初始设置
//  BoxBarcode.Properties.ImeMode := imDisable;
//  BoxBarcode.Properties.ImeName := '';

  SetSogouWubiEnglishMode(BoxBarcode.Handle);      //设置输入法为英文状态

  sBar.Panels[10].Text:='版本号:'+GetAppVer(ParamStr(0));
end;

procedure TFrmScanMain.FreshEMPInfo(EmpCode: string);
var
  Qry:TADOQuery;
begin
  Qry:=CreateADOQ();
  try
    Qry.SQL.Text:=Format('SELECT * FROM F_员工码表 WHERE 员工码=''%s''',[EmpCode]);
    try
      Qry.Open;
      CurEmpMc:=GetSS(Qry,'员工姓名');
      CurGxMC:=GetSS(Qry,'工序');
      curFacMc:=GetSS(Qry,'工厂');
      curFacRoom:=GetSS(Qry,'车间');          
      CurDepart:=GetSS(Qry,'所属部门');
      isExamer:=True;  //GetBB(Qry,'检验标识');

      sBar.Panels[6].Text:=EmpCode;
      sBar.Panels[7].Text:=CurEmpMc;
      sBar.Panels[8].Text:=CurGxMC;
      sBar.Panels[9].Text:=IIF(isExamer,'是','否');

      cxEmpMC.Caption:=CurEmpMc;
      cxEmpGX.Caption:=Format('%s (%s)',[CurGxMC,IIF(isExamer,'√ 检验','非检验')]);

      FreshEmpTodayWkQty(CurEmpMc);

      Qry.Close;
    except on E: Exception do
      MessageError('刷新员工错误:'+E.Message);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmScanMain.FreshEmpTodayWkQty(EmpMc: string);
var
  Qry:TADOQuery;
  Pkg,Qty:Integer;
begin
  Qry:=CreateADOQ();
  try
    Qry.SQL.Add('SELECT COUNT(1) as 包数,ROUND(SUM(ISNULL(报工数量,0)),0) as 产量 ');
    Qry.SQL.Add('FROM 生产传递单明细_生产 ');
    Qry.SQL.Add('WHERE 生产人员='+addYH(EmpMc));
    Qry.SQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)='+addYH(Date));
    try
      Qry.Open;
      Pkg:=GetII(Qry,'包数');
      Qty:=GetII(Qry,'产量');
      cxSMTJ.Caption:=Format('%s, 今日扫码数: %d条 / %d包。',[EmpMc,Qty,Pkg]);
      cxSMTJ.Update;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmScanMain.ImgBackDelClick(Sender: TObject);
begin
  BoxBarcode.Text:='';
end;

procedure TFrmScanMain.ImgBarHeadClick(Sender: TObject);
begin
  PnlBarcode.OnDblClick(PnlBarcode);
end;

procedure TFrmScanMain.LoadLastEmpInfo(GunID: string);
var
  sKey:string;
begin
  GunID:=Trim(GunID);
  if GunID='' then begin
    GunID:=GetINIDef('最新扫码枪','扫码枪号');
  end;
  CurGunID:=GunID;
  sKey:=Format('扫码枪%s信息',[GunID]);
  CurEmpCode:=GetINIDef(sKey,'员工码');
  FreshEmpTodayWkQty(CurEmpMc); //刷新员工今日报工产量
end;

procedure TFrmScanMain.OpenTimerTimer(Sender: TObject);
begin
   OpenTimer.Enabled:=False;
   
   LoadLastEmpInfo('');       //恢复员工信息

   FisExamer:=True;
   
   ClearSCMInfo;  //清除生产码的信息
   
   sbar.Panels[1].Text:=svDataB.GetSrvIPDBName + IIF(svDataB.ADOC.Connected,' (已连接)','(已断开)');

   StartMonitoring;
end;

procedure TFrmScanMain.PnlBarcodeDblClick(Sender: TObject);
begin
  if PnlBarcode.Tag=0 then PnlBarcode.Tag:=-1
  else PnlBarcode.Tag:=0;
  FocusTimer1.Tag:=PnlBarcode.Tag;
  if PnlBarcode.Tag=-1 then PnlBarcode.Color:=clSilver
  eLse PnlBarcode.Color:=clBtnFace;
end;

procedure TFrmScanMain.PnlDYRBClick(Sender: TObject);
var
  sRpt,sAsk:string;
begin
  FocusTimer1.Tag:=-1;
  try
    AddPrnTask('扫码工作站员工',CurEmpMc);
    sRpt:=ExtractFilePath(ParamStr(0))+'日报.rmf';
    if (CtrlisDown=False) and FileExists(sRpt) then begin
      sAsk:=GetINIDef('ZTEX','显示打印对话框','否');
      RMReport1.LoadFromFile(sRpt);
      RMReport1.ShowPrintDialog:=(sAsk='是');
      RMReport1.PrepareReport;
      RMReport1.PrintReport;
    end else begin
      RMReport1.FileName:=ExtractFileName(sRpt);
      if FileExists(sRpt) then RMReport1.LoadFromFile(sRpt);
      RMReport1.DesignReport;
    end;
  finally
    FocusTimer1.Tag:=0;
  end;
end;

procedure TFrmScanMain.SaveLastEmpInfo(QRCode, GunID: string);
var
  sKey:string;
begin
  GunID:=Trim(GunID);
  sKey:=Format('扫码枪%s信息',[GunID]);
  SetINI('最新扫码枪','扫码枪号',GunID);
  SetINI(sKey,'员工码',CurEmpCode);
  SetINI(sKey,'员工姓名',CurEmpMC);
  SetINI(sKey,'工序名称',CurGxMC);
  SetINI(sKey,'工厂名称',CurFacMc);
  SetINI(sKey,'车间名称',CurFacRoom);
  SetINI(sKey,'生产部门',CurDepart);

  //GetEmpInfo(EmpCode:string;out EmpXM,EmpFac,FacRoom,Depart,GxmMC,ErrStr:string);   //根据工序码获取员工相关信息
  
  SetINI(sKey,'检验标识',IIF(isExamer,'是','否'));
  SetINI(sKey,'最新员工码',QRCode);

end;

procedure TFrmScanMain.SetCurEmpCode(Value: string);
begin
  if FCurEmpCode<>Value then FCurEmpCode:=Value;
  FreshEMPInfo(FCurEmpCode);  //根据员工码刷新员工信息
end;

procedure TFrmScanMain.SetCurEmpMc(Value: string);
begin
  if FCurEmpMc<>Value then FCurEmpMc:=Value;
  cxEmpMC.Caption:=FCurEmpMc;
end;

procedure TFrmScanMain.SetCurGunID(Value: string);
begin
  if FCurGunID<>Value then FCurGunID:=Value;
  sBar.Panels[3].Text:=Value;
end;

procedure TFrmScanMain.SetCurGxMC(Value: string);
begin
  if FCurGxMC<>Value then FCurGxMC:=Value;
  cxEmpGX.Caption:=Format('%s (%s)',[FCurGxMC,IIF(isExamer,'√ 检验','非检验')]);
end;

procedure TFrmScanMain.SetisExamer(Value: Boolean);
begin
  if FisExamer<>Value then FisExamer:=Value;
  cxEmpGX.Caption:=Format('%s (%s)',[CurGxMC,IIF(FisExamer,'√ 检验','非检验')]);
end;

procedure TFrmScanMain.ShowErrMsg(ErrMsg: string);
begin
  sBar.Panels[sBar.Panels.Count-1].Text:=ErrMsg;
  MsgPnl.Color:=clRed;
  MsgPnl.Font.Color:=clWhite;
  MsgPnl.ShowPnlCenter(ErrMsg,2000);
  PnlResult.Caption:=ErrMsg;
  PnlResult.Color:=clRed;
  PnlResult.Font.Color:=clWhite;
end;

procedure TFrmScanMain.ShowInfoMsg(infoMsg,ZDMsg: string;FontSize:Integer);
begin
  if FontSize<30 then FontSize:=200;
  sBar.Panels[sBar.Panels.Count-1].Text:=infoMsg;
  MsgPnl.Color:=clLime;
  MsgPnl.Font.Color:=clBlue;
  MsgPnl.Font.Size:=FontSize;
  MsgPnl.ShowPnlCenter(ZDMsg,1000);
  PnlResult.Caption:=infoMsg;
  PnlResult.Color:=clLime;
  PnlResult.Font.Color:=clBlue;
end;

procedure TFrmScanMain.ShowSCMInfo(QryOK, QrySM: TADOQuery; sSL: string);
var
  slCap:string;
  bbSL:Integer;
begin
  cxSCM.Caption  :=GetSS(QrySM,'生产码');
  cxDDH.Caption  :=GetSS(QryOK,'订单号');
  cxPM.Caption   :=GetSS(QryOK,'花型中文名称')+' '+GetSS(QryOK,'颜色');
  cxGG.Caption   :=GetSS(QryOK,'产品规格');
  cxDDSL.Caption :=GetSS(QryOK,'数量');
  cxYSGX.Caption :=GetSS(QrySM,'已扫工序');
  bbSL:=GetII(QrySM,'本包数量');
  slCap:=Format('本包数量:%d/报工数量:%s',[bbSL,sSL]);
  cxBBSL.Caption :=slCap;
  cxBtnEdt.Font.Color:=clBlue;
end;

procedure TFrmScanMain.StartMonitoring;
begin
  // 创建线程，设置20秒检测间隔
  FCheckThread := TCheckConnectionThread.Create(svDataB.ADOC, Handle, 20000);
  FCheckThread.ResumeCheck;
  FCheckThread.Resume;
  sBar.Panels[sBar.Panels.Count-1].Text:='状态: 线程已启动';
end;

procedure TFrmScanMain.StopMonitoring;
begin
  // 确保线程已停止
  if Assigned(FCheckThread) then
  begin
    FCheckThread.StopThread;
    FCheckThread.Free;
  end;
end;

procedure TFrmScanMain.WMAdoConnInfo(var Msg: TMessage);
begin
  sbar.Panels[1].Text:=svDataB.GetSrvIPDBName + IIF(svDataB.ADOC.Connected,' (已连接)','(已断开)');
end;

procedure TFrmScanMain.WriteIntoQryLG(QryLG, QryOK, QrySM: TADOQuery; SCM,
  GunID, EmpCode, EmpMC, GxMC, EmpFac, FacRoom, Depart, sSL, QRCode: string);
begin
  QryLG.Append;
  SampleData(QryLG,'uuid',GetUUID);
  SampleData(QryLG,'SCM',SCM);
  SampleData(QryLG,'ScanDate',Now,True);
  SampleData(QryLG,'DealDate',Now,True);
  SampleData(QryLG,'QRHost',GetComputerName());
  SampleData(QryLG,'GxMC',GxMC);
  SampleData(QryLG,'EmpXM',EmpMC);
  SampleData(QryLG,'GunID',GunID);
  SampleData(QryLG,'EmpFac',EmpFac);
  SampleData(QryLG,'Depart',Depart);
  SampleData(QryLG,'FacRoom',FacRoom);
  SampleData(QryLG,'QRCode',QRCode);
  SampleData(QryLG,'OrderNo',QryOK,'订单号');
  SampleData(QryLG,'Qty',StrToIntDef(sSL,0));
  SampleData(QryLG,'DealMsg',Format('已报工,%s:%s',[GxMC,sSL]));
  if QryLG.State in [dsInsert,dsEdit] then QryLG.Post;
end;

procedure TFrmScanMain.WriteIntoQrySC(QrySC, QryOK, QrySM: TADOQuery; SCM,
  GunID, EmpCode, EmpMC, GxMC, EmpFac, FacRoom, Depart, sSL: string);
var
  vSL,vID:Integer;
  SqlThread: TSqlThread;
begin
  vSL:=StrToIntDef(sSL,0);
  if QrySC.RecordCount=0 then begin
    QrySC.Append;
    SampleData(QrySC,'SysID',GetUUID);
    SampleData(QrySC,'LDUUID',QryOK,'UUID');
    SampleData(QrySC,'FROM_ID',QryOK,'ID');
    SampleData(QrySC,'订单号',QryOK,'订单号');
    SampleData(QrySC,'生产传递单号',QryOK,'生产传递单号');
    SampleData(QrySC,'序号',QryOK,'序号');
    SampleData(QrySC,'产品编号',QryOK,'产品编号');
    SampleData(QrySC,'花型中文名称',QryOK,'花型中文名称');
    SampleData(QrySC,'产品规格',QryOK,'产品规格');
    SampleData(QrySC,'颜色',QryOK,'颜色');
    SampleData(QrySC,'门幅',QryOK,'门幅');
    SampleData(QrySC,'克重',QryOK,'克重');
  end;
  SampleData(QrySC,'生产工厂',EmpFac);
  SampleData(QrySC,'生产部门',Depart);
  SampleData(QrySC,'Edit_Date',Now);
  SampleData(QrySC,'报工人员',EmpMC);
  SampleData(QrySC,'生产人员',EmpMC);
  SampleData(QrySC,'生产日期',Date,True);
  SampleData(QrySC,'工序名称',GxMC);
  SampleData(QrySC,'生产码',SCM);
  SampleData(QrySC,'报工数量',vSL);
  if QrySC.FindField(GxMC+'数')<>nil then begin
    SampleData(QrySC,GxMC+'数',vSL);
  end;
  if QrySC.State in [dsInsert,dsEdit] then QrySC.Post;
  //汇总报工数
  if QrySC.FindField(GxMC+'数')<>nil then begin
    vID:=GetII(QryOK,'ID');
    SqlThread := TSqlThread.Create(svDataB.ADOC, GxMC+'数', vID);
    SqlThread.Resume;
  end;

end;

procedure TFrmScanMain.WriteIntoQrySM(QrySM: TADOQuery; GxMC, sSL: string);
var
  ysGX:string;
begin
  ysGX:=GetSS(QrySM,'已扫工序');
  SetStrToList(ysGX,GList,';');
  if GList.IndexOf(GxMC)=-1 then begin
    if ysGX>'' then ysGX:=ysGX+';';
    ysGX:=ysGX+GxMC;
    SampleData(QrySM,'已扫工序',ysGX);
  end;
  if QrySM.FindField(GxMC)<>nil then begin
    SampleData(QrySM,GxMC,StrToIntDef(sSL,0));
  end;
  if QrySM.State in [dsInsert,dsEdit] then QrySM.Post;
end;

end.
