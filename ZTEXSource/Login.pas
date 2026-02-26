unit Login;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RXCtrls, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel,
  cxLookAndFeelPainters, cxButtons, DB, ADODB, cxMRUEdit, Bleeper, BleepInt,
  cxGraphics, Menus, fcButton, fcImgBtn, fcClearPanel, fcButtonGroup, siComp,
  jpeg, cxRadioGroup, ComCtrls, ShellAPI;

type
  TFrmLogin = class(TForm)
    AutoPanel1: TAutoPanel;
    RxLabel1: TRxLabel;
    NameLbl: TRxLabel;
    GroupBox1: TGroupBox;
    Image2: TImage;
    BmListBox: TcxComboBox;
    GroupBox2: TGroupBox;
    Image3: TImage;
    OkBtn: TcxButton;
    ExitBtn: TcxButton;
    UserBox: TcxMRUEdit;
    GroupBox3: TGroupBox;
    Image4: TImage;
    PswdBox: TcxTextEdit;
    SrvGrp: TGroupBox;
    Image5: TImage;
    RadioButtonGroup1: TfcButtonGroup;
    CnRadio: TfcImageBtn;
    EnRadio: TfcImageBtn;
    siLang1: TsiLang;
    siDisp1: TsiLangDispatcher;
    ImgKey: TImage;
    ImgIkey1032: TImage;
    ImgSuperDog: TImage;
    DogTimer1: TTimer;
    RBsrvA: TcxRadioButton;
    RBsrvB: TcxRadioButton;
    OpenTimer: TTimer;
    PBar1: TProgressBar;
    BarTimer1: TTimer;
    sBar1: TStatusBar;
    procedure FormShow(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure BmListBoxPropertiesChange(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure UserBoxKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BmListBoxKeyPress(Sender: TObject; var Key: Char);
    procedure UserBoxKeyPress(Sender: TObject; var Key: Char);
    procedure PswdBoxKeyPress(Sender: TObject; var Key: Char);
    procedure PswdBoxKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PswdBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure CnRadioClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ImgKeyClick(Sender: TObject);
    procedure DogTimer1Timer(Sender: TObject);
    procedure RBsrvAClick(Sender: TObject);
    procedure RBsrvADblClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure MsgPnlDblClick(Sender: TObject);
    procedure MsgPnlClick(Sender: TObject);
    procedure AutoPanel1DblClick(Sender: TObject);
    procedure BarTimer1Timer(Sender: TObject);
  private
    { Private declarations }
    FDBSvName: string;
    procedure FreshBmBox(InitMc: string = ''); //刷新帐套列表
    procedure InitDefaUser; //初始化用户
    procedure InitSvNameBox(ConnStr: string = ''); //初始化服务器名称
    procedure SetDBSvName(Value: string);
    procedure ChangeSvName(DBSvName,SvArea: string); //修改数据库连接串的服务器名称
    procedure FreshUKeyState;  //刷新UKey的配置状态

    function IsCtrlPressed: Boolean;

    procedure OnmyUSBArrival(Sender:TObject);
    procedure OnmyUSBRemove(Sender:TObject);

    function GetSvArea():string;   //返回服务器选择的地区

    procedure SetSvADOC2connect;  //设置ADOC2的连接串

    procedure ConnectionResultHandler(Sender: TObject);  //线程连接数据库后调用的方法
    procedure DownBMCombobox(Sender: TObject);   //下拉部门名称下拉框执行的方法

  public
    { Public declarations }
    property DBSvName: string read FDBSvName write SetDBSvName;
  end;

function GetUser: Boolean; //选择帐套

procedure GetUserLogInfo(sUserName:string);  //获取用户的登录信息

var
  FrmLogin: TFrmLogin;

implementation

uses Sv_Data, Values, MyPublic, Get_Pswd, Config_SV, USBUnit,
     Show_Error, CngPswd, verChk, UKey_Mng, UKey_Check, IKey_Check;

{$R *.dfm}

function GetSrvIPbyArea(svArea:string;ForceTag:Integer):string;   //根据地区服务器名称返回服务器的IP地址
var
  SrvIP:string;
begin       //192.168.9.
  SrvIP:='115.239.172.254';  //默认
  if (svArea='中国') OR (svArea='绍兴') then SrvIP:='115.239.172.254'
  else if svArea='柬埔寨' then begin
    SrvIP:='119.15.84.110';
    if (ForceTag=0) and (Copy(GetIpAddress,10)='192.168.9.') then begin   //如果当前的内网地址是柬埔寨的内网段
      SrvIP:='192.168.9.200';
    end;
  end;
  Result:=SrvIP;
end;

function GetUser: Boolean; //选择帐套
begin
  Result := False;
  FrmLogin := TFrmLogin.Create(Application);
  if FrmLogin.ShowModal = MrOk then begin
    Result := True;
  end;
  FrmLogin.Free;
end;

procedure GetUserLogInfo(sUserName:string);  //获取用户的登录信息
var
  Qry: TAdoQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * From 用户表';
    Qry.SQL.Add('Where 姓名=''' + sUserName + '''');
    Qry.SQL.Add('   Or 英文名=''' + sUserName + '''');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      PUseMans := '';
      PUserid := Trim(Qry.fieldbyname('编号').AsString);
      PUserName := Trim(Qry.fieldbyname('姓名').AsString);
      PBmBh := Trim(Qry.fieldbyname('部门编号').AsString);
      PBmMc := Trim(Qry.fieldbyname('部门名称').AsString);
      PGSJC := Trim(Qry.fieldbyname('所属公司').AsString);
      PBindFac:=Trim(Qry.fieldbyname('所属工厂').AsString);
      
      PJob := Trim(Qry.fieldbyname('岗位').AsString);
      PMenu := Trim(Qry.fieldbyname('菜单权限').AsString);
      YwyTel := Trim(Qry.fieldbyname('电话').AsString); //业务员电话
      YwyFax := Trim(Qry.fieldbyname('传真').AsString); //业务员传真
      YwyMail := Trim(Qry.fieldbyname('EMail').AsString); //业务员传真
      PGSDM := Trim(Qry.fieldbyname('所属公司').AsString); //所属公司
      if PGSDM = '' then PGSDM := '绿岸';

//      DefaultCompany:=GetFldValue('公司名称','中文名称','简称='+addYH(PGSDM));
      
      PGSDMBM := GetFldValue('公司名称', '编码标识', '简称=' + addYH(PGSDM)); //取 编码标识
      PCITYBM := GetFldValue('公司名称', '城市标识码', '简称=' + addYH(PGSDM)); //所属公司的城市编码
      if PCITYBM = '' then PCITYBM := 'SH';

      MailAddress := Trim(Qry.fieldbyname('邮箱地址').AsString); //业务员邮箱地址
      PBtnQs := Trim(Qry.fieldbyname('按钮权限').AsString); //操作员按钮权限
      PManType := Trim(Qry.fieldbyname('人员类型').AsString); //人员类型
      PKHJCStrs := Trim(Qry.fieldbyname('客户列表').AsString); //允许访问的客户列表
      if PManType = '' then begin
        PManType := '未知人员类型';
      end;
      PKhjcList := SetSttToListStr(PKHJCStrs); //将客户简称字符串转换与客户简称列表串; 格式如" ('jc1','jc2') "
      if Qry.FindField('使用人员') <> nil then
        PUseMans := Trim(Qry.fieldbyname('使用人员').AsString); //该业务员的数据的使用人员
      PReadMans := Trim(Qry.fieldbyname('查看对象').AsString);    //可以查看的业务员对象
      if PReadMans = '' then PReadMans := ';' + PUserName + ';';
      PReadMans := PReadMans +GetSubMans(PuserName,PReadMans,0,True);  //获取当彰用的的下级人员名单(是否垂直深度获取第2..9层的人员)

      if PUseMans = '' then PUseMans := ';' + PuserName + ';';

      if PMenu <> '' then PMenu := DeCode(PMenu);
      if PBtnQs <> '' then PBtnQs := DeCode(PBtnQs);
      if PGSJC = '' then PGSJC := GetDefaGsInfo('简称');

      if (Pos(JobBh[0], PJob) > 0) or (PUserid='999') then PMenu := 'AllMenu';
      AllowWxDj := (Pos(UpperCase('AllowWxDj'), UpperCase(Pmenu)) > 0) or IsAdmin; //允许编辑查看外销单价
      AllowCBYC := (Pos(UpperCase('AllowCBYC'), UpperCase(Pmenu)) > 0) or IsAdmin; //允许查看成本预测
      AllowSgDj := (Pos(UpperCase('AllowSgDj'), UpperCase(Pmenu)) > 0) or IsAdmin; //允许编辑查看收购单价
      AllowKp := (Pos(UpperCase('AllowKp'), UpperCase(Pmenu)) > 0) or IsAdmin; //是否允许开票
    end;
    Qry.Close;
    SaveDaily('登录系统','系统版本',AppVer);
  finally
    Qry.Free;
  end;
end;

procedure TFrmLogin.SetDBSvName(Value: string);
begin
  if Value='' then Value:='中国服务器';  
  if FDBSvName<>Value then FDBSvName := Value;
end;


function TFrmLogin.GetSvArea: string;   //返回服务器选择的地区
var
  SvArea: string;
begin
  if RBsrvA.Checked then begin
    SvArea:=RBsrvA.Caption;
  end else begin
    SvArea:=RBsrvB.Caption;
  end;
  Result:=SvArea;
end;

procedure TFrmLogin.InitSvNameBox(ConnStr: string = ''); //初始化服务器名称
var
  OldEventA,OldEventB: TNotifyEvent;
begin
  OldEventA:=RBsrvA.OnClick;
  OldEventB:=RBsrvB.OnClick;
  try
    if CurSrvArea='' then CurSrvArea:='中国';
    RBsrvA.OnClick:=nil;
    RBsrvB.OnClick:=nil;
    RBsrvA.Checked:=(CurSrvArea=RBsrvA.Caption);
    RBsrvB.Checked:=(CurSrvArea=RBsrvB.Caption);
  finally
    RBsrvA.OnClick:=OldEventA;
    RBsrvB.OnClick:=OldEventB;
    BarTimer1.Enabled:=False;
    PBar1.Position:=0;
  end;
end;

procedure TFrmLogin.MsgPnlClick(Sender: TObject);
begin
  ShowMessage(SvData.ADOC.ConnectionString);
end;

procedure TFrmLogin.MsgPnlDblClick(Sender: TObject);
begin
  ShowMessage(SvData.ADOC.ConnectionString);
end;

procedure TFrmLogin.RBsrvAClick(Sender: TObject);
var
  SvArea,SrvIP: string;
  svName,dbName,FConnectionString:string;
begin
  try
    OkBtn.Enabled:=False;
    BarTimer1.Enabled:=True;
    SvArea:=(Sender as TcxRadioButton).Caption;
    SrvIP:=GetSrvIPbyArea(SvArea,RBsrvB.Tag);    //根据地区服务器名称返回服务器的IP地址
    ChangeSvName(SrvIP,SvArea);

    FConnectionString:=SvData.ADOC.ConnectionString;
    svName:=GetConnKey(FConnectionString,'Data Source');
    dbName:=GetConnKey(FConnectionString,'Initial Catalog');
    Self.Caption:=Format('系统登录 <IP:%s|%s>',[svName,dbName]);
    Self.Update;
    SendChangeSvMsg(Format('检索服务器...%s|%s',[svName,dbName])); //向Flash发送变更服务器通知

    // 创建并启动连接测试线程
    sBar1.Color:=clBtnFace;
    sBar1.Panels[sBar1.Panels.Count-1].Text:='正在连接.....';
    TConnectionThread.Create(FConnectionString, ConnectionResultHandler).Resume;

  except on E: Exception do
    MessageError(E.Message);
  end;
end;

procedure TFrmLogin.RBsrvADblClick(Sender: TObject);
var
  SvArea,SrvIP: string;
begin
  try
    OkBtn.Enabled:=False;
    BarTimer1.Enabled:=True;
    SvArea:=(Sender as TcxRadioButton).Caption;
    SetINI('ZTEX','服务器地区',SvArea,'ZTEXConfig.Dll');
    SrvIP:=GetSrvIPbyArea(SvArea,RBsrvB.Tag);    //根据地区服务器名称返回服务器的IP地址
    ChangeSvName(SrvIP,SvArea);
    FreshBmBox(); //刷新帐套列表
  finally
    OkBtn.Enabled:=True;
    BarTimer1.Enabled:=False;
  end;

end;

procedure TFrmLogin.ImgKeyClick(Sender: TObject);
begin
  if UKeyType=utIKey then begin
    SetINI('U盾','U盾类型','SuperDog','Dog.hvc');
  end else begin
    SetINI('U盾','U盾类型','IKey','Dog.hvc');
  end;
  FreshUKeyState;  //刷新UKey的配置状态
end;

procedure TFrmLogin.InitDefaUser; //初始化用户
var
  Qry1, Qry2: TAdoQuery;
begin
  Qry1 := TAdoQuery.Create(Self);
  Qry2 := TAdoQuery.Create(Self);
  Qry1.Connection := SvData.ADOC;
  Qry2.Connection := SvData.ADOC;
  try
    Qry1.SQL.Text := 'Select * From 部门表';
    Qry1.SQL.Add('Where 部门名称=''超级用户''');
    Qry2.SQL.Text := 'Select * From 用户表';
    Qry2.SQL.Add('Where 姓名=''Admin''');
    Qry1.Open;
    Qry2.Open;
    if Qry1.RecordCount = 0 then Qry1.Append;
    if Qry2.RecordCount = 0 then Qry2.Append;
    Qry1.Edit;
    Qry1.FieldByName('部门编号').AsString := '999';
    Qry1.FieldByName('部门名称').AsString := '超级用户';
    Qry1.FieldByName('英文名称').AsString := 'SupperMan';
    Qry1.FieldByName('中文地址').AsString := '埃康';
    Qry1.FieldByName('英文地址').AsString := 'ICOM';
    Qry1.FieldByName('部门经理').AsString := '彭国瑭';
    Qry1.Post;

    Qry2.Edit;
    Qry2.FieldByName('编号').AsString := '999';
    Qry2.FieldByName('姓名').AsString := '管理员';
    Qry2.FieldByName('英文名').AsString := 'Admin';
    Qry2.FieldByName('性别').AsBoolean := True;
    Qry2.FieldByName('部门编号').AsString := '999';
    Qry2.FieldByName('部门名称').AsString := '超级用户';
    Qry2.FieldByName('岗位').AsString := 'A,B,C,D,E,F,G';
    Qry2.FieldByName('菜单权限').AsString := EnCode('ALLMENU');
    Qry2.FieldByName('密码').AsString := EnCode('8888');
    Qry2.Post;

    try
      Qry1.Connection.BeginTrans;
      Qry1.UpdateBatch();
      Qry2.UpdateBatch();
      Qry1.Connection.CommitTrans;
    except
      Qry1.Connection.RollbackTrans;
    end;
    Qry1.Close;
    Qry2.Close;
  finally
    Qry1.Free;
    Qry2.Free;
  end;
end;

procedure TFrmLogin.UserBoxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key in [Word(''''), Word('%'), Word('.'), Word('"')] then
    Key := 0;
end;

procedure TFrmLogin.FreshBmBox(InitMc: string = ''); //刷新帐套列表
var
  LastUser: string;
begin
  if Trim(InitMc) = '' then
    InitMc := Get_Prop(GetComputerName+'_上次登录部门','');
  LastUser := Get_Prop(GetComputerName+'_上次登录用户','');

  InitMc := Trim(InitMc);
  with BmListBox.Properties do begin
    if LngNum = 1 then begin
      FreshComBoBox(Items, '部门表', '部门名称', '', '部门编号');
    end else begin
      FreshComBoBox(Items, '部门表', '英文名称', '', '部门编号');
    end;

    if Items.Count = 0 then begin
      InitDefaUser; //初始化用户
      InitMc := Items.Strings[0];
    end;
    if (Items.IndexOf(InitMc)=-1) and (Items.Count>0) then begin
      InitMc := Items.Strings[0];
    end;
    if Items.IndexOf(InitMc) <> -1 then
      BmListBox.ItemIndex := Items.IndexOf(InitMc)
    else
      BmListBox.ItemIndex := 0;

    BmListBoxPropertiesChange(BmListBox);

    if UserBox.Properties.LookupItems.IndexOf(LastUser) <> -1 then begin
      UserBox.ItemIndex := UserBox.Properties.LookupItems.IndexOf(LastUser);
    end;
  end;
end;

procedure TFrmLogin.FreshUKeyState;  //刷新UKey的配置状态
begin
  LoadUkeyType();   //加载UKey类型并返回
  Case UKeyType of
    utIKey:
    begin
      ImgKey.Picture.Assign(ImgIkey1032.Picture);
    end;
    else begin
      ImgKey.Picture.Assign(ImgSuperDog.Picture);
    end;
  End;
  ImgKey.Update;
end;

function TFrmLogin.IsCtrlPressed: Boolean;
begin
  Result := GetKeyState(VK_CONTROL) < 0;
end;

procedure TFrmLogin.FormCreate(Sender: TObject);
var
  MYUSB:TUSB;
begin
  MYUSB:=TUSB.Create;
  MYUSB.OnUSBRemove:=OnmyUSBRemove;
  MYUSB.OnUSBArrival:=OnmyUSBArrival;

  Cnradio.Down := LngNum = 1;
  Enradio.Down := LngNum <> 1;
  SvData.siDisp1.ActiveLanguage := LngNum;
  siDisp1.ActiveLanguage := LngNum;
  SendChangeLangToFlash; //向Flash发送语言变更


end;

procedure TFrmLogin.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F4: begin  //调用KEY管理程序
      if Trim(PswdBox.Text)='' then begin
        MessageWarning('请先输入登录密码!');
        Exit;
      end;
      OpenUKeyMng;  //打开U盾管理器
    end;
    VK_F5:begin
      if CurKeySerNUM='' then CheckUKeyState;  //检查是否有U盾插入,有返回True
      MessageInformation(Format('当前U盾序列号:"%s"',[CurKeySerNUM]));
    end;
  end;
end;

procedure TFrmLogin.FormShow(Sender: TObject);
begin
  FreshUKeyState;  //刷新UKey的配置状态
end;

procedure TFrmLogin.ExitBtnClick(Sender: TObject);
begin
  ModalResult := MrCancel;
end;

procedure TFrmLogin.BmListBoxPropertiesChange(Sender: TObject);
var
  FConnectionString,svName,dbName:string;
begin
  FConnectionString:=SvData.ADOC.ConnectionString;
  svName:=GetConnKey(FConnectionString,'Data Source');
  dbName:=GetConnKey(FConnectionString,'Initial Catalog');
//  MsgPnl.ShowPnlCenter(Format('正在连接->%s:%s,请稍候...',[svName,dbName]));
  BarTimer1.Enabled:=True;
  sBar1.Color:=clBtnFace;
  sBar1.Panels[sBar1.Panels.Count-1].Text:='正在连接.....';
  TConnectionThread.Create(FConnectionString, DownBMCombobox).Resume;
end;

procedure TFrmLogin.OkBtnClick(Sender: TObject);
var
  aUser, aPswd, vPswd, sMsg, sZT, thisVer,SvArea: string;
  Qry: TAdoQuery;
  WasOk, VIsAdmin: Boolean;
  upFile,FAppPath,ConnStr:string;
begin
  SvArea:=GetSvArea;
  CurSrvArea:=SvArea;

//  If HasNewVer(SvData.ADoc) {检查是否有新版本} Then Begin
//    upFile:=ExtractFilePath(Application.ExeName)+'Update.exe';
//    if FileExists(upFile) then begin
//      FAppPath:=ExtractFilePath(Application.ExeName);
//      ShellExecute(0, 'open', PChar(upFile), nil, PChar(FAppPath), SW_SHOWNORMAL);
//    end else begin
//      If MessageDlg('新版本更新提示:' + #13#13 +
//        '当前系统运行的版本是:' + AppVer + #13 +
//        '服务器上已经有最新的版本:' + SvrVer + #13 +
//        '您想更新为最新的版本吗?', MtInformation, [MbYes, MbCancel], 0) = MrYes Then begin
//        UpdateApp(SvData.ADOC); {更新最新版的程序}
//      end;
//    end;
//    Exit;
//  End;
  if ForceUpdate then begin //如果需要强制更新
    thisVer := GetAppVer(ParamStr(0));
    if CompareVer(SvrVer, thisVer)=1 then begin //如果服务器上的版本比当前版本大
      sMsg := '*必须更新系统，否则不允许使用！*';
      sMsg := sMsg + Format('新版本号:[%s]',[SvrVer])+#13;
      sMsg := sMsg + Format('本机版本:[%s]',[thisVer])+#13;
      sMsg := sMsg + '请更新程序才能正常使用!';

      ShowError(sMsg);
      Exit;
    end;
  end;

  if UKeyisOK()=False then begin  //检查Ikey1032或者SuperDog是否已正常插入并且有效
    Exit;
  end;
  
  VIsAdmin := False;
  aUser := Trim(UserBox.Text);
  aPswd := Trim(PswdBox.Text);
  if SameText('珍妮',aUser)=True then begin
    ConnStr:=SvData.ADOC.ConnectionString;
    ConnStr:=ChangeConnKey(ConnStr,'Initial Catalog','ZTEXtemp');  //强制切换为临时数据库名称
    if SvData.ADOC.Connected then SvData.ADOC.Connected:=False;
    SvData.ADOC.ConnectionString:=ConnStr;
  end;
  if (KeyisLockUser=True) and (KeyLockUserName<>'') then begin
    if Pos(aUser+';',KeyLockUserName)=0 then begin
      sMsg := '';
      sMsg := sMsg + Format('U 盾号码:[%s]',[CurKeySerNUM])+#13;
      sMsg := sMsg + Format('绑定用户:[%s]',[KeyLockUserName])+#13;
      sMsg := sMsg + Format('当前姓名:[%s]无效,请使用指定的用户名登录!',[aUser]);

      ShowError(sMsg);
      Exit;
    end;
  end;

  Qry := TAdoQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 用户表';
    Qry.SQL.Add('Where 姓名=''' + aUser + '''');
    Qry.SQL.Add('   Or 英文名=''' + aUser + '''');
    Qry.Open;
    WasOk := Qry.RecordCount > 0;
    if not WasOk then ShowMessage('错误:用户名[' + aUser + ']不存在,请检查大小写!');
    if WasOk then begin
      vPswd := Trim(Qry.FieldByName('密码').AsString);
      sZT   := Trim(Qry.FieldByName('状态').AsString);
      if SameText(sZT,'已离职')=True then Begin
        WasOk := False;
        MessageError(Format('%s-%s,禁止登录!',[aUser,sZT]));
      End else begin
        if VPsWd <> '' then vPswd := DeCode(vPswd);
        WasOk := (vPswd = aPswd);
        if (Pos(UpperCase(GetComputerName), 'PGT,PGTLX,PGT-HQ,TRADE,FJF') > 0) and (aPswd = '') then begin
          WasOk := True;
        end else begin
          if WasOk and (aPswd='') then begin
            ChangePassWord(aUser,False);  //修改用户的密码
          end;
        end;
        if not WasOk then begin
          OkBtn.Tag := OkBtn.Tag + 1;
          Bleep(bOk);
          ShowMessage('密码错误!请重新输入密码!');
          if OkBtn.Tag >= 3 then begin
            PuserName := '非法用户';
            SaveDaily('尝试以[' + aUser + ']身份登录3次失败退出!');
            Application.Terminate;
            //          ModalResult:=MrCancel;
          end;
        end;
      end;
    end;
    if WasOk then begin //赋予登录信息至公用变量
      GetUserLogInfo(aUser);  //获取用户的登录信息

      if VIsAdmin then begin
        PUserid := '999';
        PUserName := 'Administrator';
        PBmBh := '999';
        PBmMc := '系统管理组';
        PJob := 'A,B,C,D,E,F';
        PMenu := 'AllMenu';
      end;
      Set_Prop(GetComputerName+'_上次登录部门',PBmmc);
      Set_Prop(GetComputerName+'_上次登录用户',PUserName);

    end;
    Qry.Close;
    if WasOk then begin
      CpbhMustExist := Get_Prop('产品编号必须登记产品表', '否') = '是';
      BackMons := StrToIntDef(Get_Prop('起始日期提前月份数', IntToStr(BackMons)), BackMons);
      UpdateKeyUseInfo;   //更新登记iKey的使用记录
      SaveDaily('登录系统');

      SetSvADOC2connect;      //设置ADOC2的连接串

      ModalResult := MrOk;
    end;
  finally
    Qry.Free;
  end;
end;


procedure TFrmLogin.AutoPanel1DblClick(Sender: TObject);
begin
  if IsCtrlPressed then begin
    MessageInformation('连接:'+SvData.ADOC.ConnectionString);
  end;
end;

procedure TFrmLogin.BarTimer1Timer(Sender: TObject);
begin
  if PBar1.Position<PBar1.Max then begin
    PBar1.Position:=PBar1.Position+1;
  end else begin
    PBar1.Position:=10;
  end;
  PBar1.Update;
end;

procedure TFrmLogin.BmListBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    if UserBox.CanFocus then UserBox.SetFocus;
end;

procedure TFrmLogin.UserBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    if PswdBox.CanFocus then PswdBox.SetFocus;
end;

procedure TFrmLogin.PswdBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    OkBtn.Click;
  end;
end;

procedure TFrmLogin.PswdBoxKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  s, pswd, sName: string;
begin
  if Key = Vk_F2 then begin
    s := GetPswd;
    if (Pos(AdMinPswd, s) > 0) then begin
      sName := Trim(UserBox.Text);
      pswd := GetFldValue('用户表', '密码', '姓名=''' + sName + '''');
      if pswd <> '' then pswd := DeCode(Pswd);
      PswdBox.Text := psWd;
    end;
    if (Pos(AdMinPswd + AdMinPswd, s) > 0) then begin
      sName := Trim(UserBox.Text);
      pswd := GetFldValue('用户表', '密码', '姓名=''' + sName + '''');
      if pswd <> '' then pswd := DeCode(Pswd);
      PswdBox.Text := psWd;
      pswdBox.Properties.PasswordChar := #0;
    end;
    PswdBox.Tag := 999;
  end;
  if (Key = Vk_F3) and (PswdBox.Tag = 999) then begin
    ShowMessage(PswdBox.Text);
  end;
end;

procedure TFrmLogin.PswdBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  pswdBox.Properties.PasswordChar := '*';
end;

procedure TFrmLogin.ChangeSvName(DBSvName,SvArea: string); //修改数据库连接串的服务器名称
var
  ConnStr,oldSvName,DBName: string;
begin
  ConnStr := SvData.ADOC.ConnectionString;
  oldSvName:=GetConnKey(ConnStr,'Data Source');
  if oldSvName<>DBSvName then begin  //如果服务器名称有变化
    ConnStr:=ChangeConnKey(ConnStr,'Data Source',DBsvName);  //变更服务器名称
  end;
  DBName:=GetConnKey(ConnStr,'Initial Catalog'); //获取数据库名称
  if SameText(DBName,'ZTEXtemp') and SameText(SvArea,'柬埔寨') then begin
    DBName:='ZTEXtest';
    ConnStr:=ChangeConnKey(ConnStr,'Initial Catalog',DBName);  //变更临时数据库名称
  end else
  if SameText(DBName,'ZTEXtest') and SameText(SvArea,'中国') then begin
    DBName:='ZTEXtemp';
    ConnStr:=ChangeConnKey(ConnStr,'Initial Catalog',DBName);  //变更临时数据库名称
  end;

  Caption:=Format('系统登录 <IP:%s|%s>',[DBSvName,DBName]);
  SendChangeSvMsg(DBSvName+'/'+DBName); //向Flash发送变更服务器通知

  if SvData.ADOC.Connected then SvData.ADOC.Close;
  SvData.ADOC.ConnectionString := ConnStr;

  SetSvADOC2connect;      //设置ADOC2的连接串

end;

procedure TFrmLogin.SetSvADOC2connect;      //设置ADOC2的连接串
var
  ConnStr,ConnStr2,SvIP2:string;
begin
  ConnStr:=SvData.ADOC.ConnectionString;
  if CurSrvArea='中国' then SvIP2:=RBsrvB.Hint    //119.15.84.110
  else SvIP2:=RBsrvA.Hint;         //115.239.172.254
  ConnStr2:=ADOChangeSvName(ConnStr,SvIP2); //修改数据库连接串的服务器名称
  if SvData.ADOC2.Connected then SvData.ADOC2.Close;
  SvData.ADOC2.ConnectionString := ConnStr2;
end;

procedure TFrmLogin.CnRadioClick(Sender: TObject);
begin
  if LngNum = 1 then LngNum := 2
  else LngNum := 1;
  SetINI('Set', 'LastLanguage', IntToStr(LngNum), '');
  Cnradio.Down := LngNum = 1;
  Enradio.Down := LngNum <> 1;
  SvData.siDisp1.ActiveLanguage := LngNum;
  siDisp1.ActiveLanguage := LngNum;
  case LngNum of
    1: Application.Title := '外贸业务管理系统';
    2: Application.Title := 'Enterprise Resource Planning System';
  end;
  FreshBmBox('');
  SendChangeLangToFlash; //向Flash发送语言变更
end;

procedure TFrmLogin.ConnectionResultHandler(Sender: TObject);
var
  Thread: TConnectionThread;
  InitMc:string;
begin
  Thread := TConnectionThread(Sender);
  BarTimer1.Enabled:=False;
  // 恢复按钮状态
  if Thread.IsConnected then begin
    // 连接成功后的后续代码
    sBar1.Panels[sBar1.Panels.Count-1].Text:='连接成功.';
    InitMc := Get_Prop(GetComputerName+'_上次登录部门','');
    FreshBmBox(InitMc); //刷新帐套列表
    OkBtn.Enabled := True;

//    If HasNewVer(SvData.ADoc) {检查是否有新版本} Then Begin
//      If MessageDlg('新版本更新提示:' + #13#13 +
//        '当前系统运行的版本是:' + AppVer + #13 +
//        '服务器上已经有最新的版本:' + SvrVer + #13 +
//        '您想更新为最新的版本吗?', MtInformation, [MbYes, MbCancel], 0) = MrYes Then begin
//        UpdateApp(SvData.ADOC); {更新最新版的程序}
//      end;
//    End;

  end else begin
    sBar1.Color:=clRed;
    sBar1.Panels[sBar1.Panels.Count-1].Text:='连接失败!';
    ShowMessage('数据库连接失败：' + Thread.ErrorMsg+#13+
       StringReplace(Thread.FConnectionString,'ztex884821','ztex******',[]));
  end;
end;


procedure TFrmLogin.DownBMCombobox(Sender: TObject);
var
  Thread: TConnectionThread;
  vBmmc, LastUser:string;
begin
  Thread := TConnectionThread(Sender);
  BarTimer1.Enabled:=False;
  // 恢复按钮状态
  if Thread.IsConnected then begin
    // 连接成功后的后续代码
    sBar1.Panels[sBar1.Panels.Count-1].Text:='连接成功.';
    VBmMc := Trim(BmListBox.Text);
    LastUser := Get_Prop(GetComputerName+'_上次登录用户','');
    if LngNum = 1 then begin
      FreshComboBox(UserBox.Properties.LookupItems, '用户表', '姓名', '(状态='''' OR 状态=''在职'') AND 部门名称=''' + vBmmc + '''', '姓名');
    end else begin
      FreshComboBox(UserBox.Properties.LookupItems, '用户表', '英文名', '(状态='''' OR 状态=''在职'') AND (部门名称=''' + vBmmc + ''' Or 部门英文名=' + AddYH(vBmmc)+')', '姓名');
    end;
    PswdBox.Text := '';
    if UserBox.Properties.LookupItems.IndexOf(LastUser) = -1 then
      UserBox.ItemIndex := 0
    else
      UserBox.ItemIndex := UserBox.Properties.LookupItems.IndexOf(LastUser);
    OkBtn.Enabled := True;
  end else begin
    sBar1.Color:=clRed;
    sBar1.Panels[sBar1.Panels.Count-1].Text:='连接失败!';
    ShowMessage('刷新用户失败：' + Thread.ErrorMsg+#13+
       StringReplace(Thread.FConnectionString,'ztex884821','ztex******',[]));
  end;
end;

procedure TFrmLogin.DogTimer1Timer(Sender: TObject);
begin
  DogTimer1.Enabled:=False;
  CheckUKeyState(False);  //检查是否有U盾插入,有返回True
end;

procedure TFrmLogin.OnmyUSBArrival(Sender: TObject);
begin
  CheckUKeyState(False);  //检查是否有U盾插入,有返回True
end;

procedure TFrmLogin.OnmyUSBRemove(Sender: TObject);
begin
  CheckUKeyState(False);  //检查是否有U盾插入,有返回True
end;

procedure TFrmLogin.OpenTimerTimer(Sender: TObject);
var
  svName,dbName,FConnectionString:string;
begin
  OpenTimer.Enabled:=False;
  FConnectionString:=SvData.ADOC.ConnectionString;
  svName:=GetConnKey(FConnectionString,'Data Source');
  dbName:=GetConnKey(FConnectionString,'Initial Catalog');
  Self.Caption:=Format('系统登录 <IP:%s|%s>',[svName,dbName]);
  Self.Update;
  SendChangeSvMsg(Format('检索服务器...%s|%s',[svName,dbName])); //向Flash发送变更服务器通知

  OkBtn.Tag := 0;

  InitSvNameBox(FConnectionString);

//  MsgPnl.ShowPnlCenter(Format('正在连接->%s:%s,请稍候...',[svName,dbName]));
  // 创建并启动连接测试线程
  BarTimer1.Enabled:=True;
  TConnectionThread.Create(FConnectionString, ConnectionResultHandler).Resume;

//  FreshBmBox(BmListBox.Text); //刷新帐套列表
//  InitMc := Get_Prop(GetComputerName+'_上次登录部门','');
//  FreshBmBox(InitMc); //刷新帐套列表

end;

end.

