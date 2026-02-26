Unit Config_SV;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Db, ADODB, OLEDB, DBLogDlg, ADOConEd, Buttons,
  ComCtrls, ExtCtrls, Values, MyPublic, Bleeper, BleepInt, GWBleep,
  registry;

Type
  TConfigSv = Class(TForm)
    Adoc: TADOConnection;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    ComboBox1: TComboBox;
    TestBtn: TBitBtn;
    SaveBtn: TBitBtn;
    BitBtn2: TBitBtn;
    Image1: TImage;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Sel1: TRadioButton;
    Sel2: TRadioButton;
    Panel2: TPanel;
    Cstring: TEdit;
    BtnC: TSpeedButton;
    Panel3: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ComboBox2: TComboBox;
    ComboBox3: TComboBox;
    Edit1: TEdit;
    ComboBox4: TComboBox;
    Procedure TestBtnClick(Sender: TObject);
    Procedure Sel1Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure BtnCClick(Sender: TObject);
    Procedure FormPaint(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure BitBtn2Click(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure CstringChange(Sender: TObject);
    Procedure ComboBox1KeyPress(Sender: TObject; Var Key: Char);
    Procedure ComboBox1Exit(Sender: TObject);
    Procedure FormClick(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure ComboBox4ContextPopup(Sender: TObject; MousePos: TPoint;
      var Handled: Boolean);
  Private
    { Private declarations }
    Procedure CheckSvBox;
    procedure GetDbNameList;  //获取数据库名称列表
  Public
    WasOk: Boolean;
    InitStr:string;
    Procedure SplitStr(s: String);
    { Public declarations }
  End;

Function InitConnectstring(SvArea:string;var InitCStr:string): String; overload;//返回初始化数据连接字符串 ;
Function InitConnectstring(SvArea:string): String; overload;//返回初始化数据连接字符串 ;

Function GetConnKey(Sou: String; Sub: String = 'Initial Catalog'): String; //默认为取得数据库名称
function ChangeConnKey(ConnStr,connKey,KeyNewValue:string):string; //修改数据库连接串的KEY名称

Function GetKey(Sou: String; Sub: String): String;
Procedure SetSQLReg(SQLSvMachine: String); //配置SQL服务器
Function GetLinkConfig(Var GetStr: String): Boolean;
Procedure SendChangeSvMsg(svName:string);  //向Flash发送
Procedure SendChangeLangToFlash;  //向Flash发送
Function GetConnDBName(ConnStr:string):string;   //返回连接的数据库名称
Function GetConnIPDBName(ConnStr:string):string;   //返回连接的服务器+数据库名称
function ADOChangeSvName(ConnStr,DBSvName:string):string; //修改数据库连接串的服务器名称

Var
  ConfigSv: TConfigSv;
  SysPath: PCHAR;
  MainKey: String;
  SvSetFile: String; //保存配置的文件

Implementation

Uses Set_Color, Flash;

{$R *.DFM}

Function GetConnKey(Sou: String; Sub: String = 'Initial Catalog'): String; //默认为取得数据库名称
Var
  i, At: Integer;
  bg: Boolean;
  Us, Key: String;
Begin
  Us := UpperCase(Sou);
  Bg := False;
  At := Pos(UpperCase(Sub), Us);
  Key := '';
  If at > 0 Then Begin
    For i := At To Length(sou) Do Begin
      If Sou[i] = '=' Then Begin
        Bg := True;
        Continue;
      End;
      If Sou[i] = ';' Then Break;
      If Bg Then Key := Key + Sou[i];
    End;
    Key := Trim(Key);
  End;
  Result := Trim(Key);
End;

function ChangeConnKey(ConnStr,connKey,KeyNewValue:string):string; //修改数据库连接串的KEY名称
var
  Idx, Pat, NameLen:Integer;
begin
  if Copy(connKey,Length(connKey),1)<>'=' then connKey:=connKey+'=';
  NameLen:=0;
  Pat:=Pos(connKey,ConnStr);
  if Pat>0 then begin
    Pat:=Pat+length(connKey);
    for Idx:=Pat to Length(ConnStr) do begin
      if ConnStr[Idx]=';' then Break;
      Inc(NameLen);
    end;
  end;
  if NameLen>0 then begin
    ConnStr:=Copy(ConnStr,1,Pat-1)+ KeyNewValue + Copy(ConnStr,Pat+NameLen,Length(ConnStr));
  end;
  Result:=ConnStr;
end;

Function GetConnDBName(ConnStr:string):string;   //返回连接的数据库名称
var
  DbName:string;
begin
  DbName := GetKey(ConnStr,'Initial Catalog');
  Result := DbName;
end;

Function GetConnIPDBName(ConnStr:string):string;   //返回连接的服务器+数据库名称
var
  SvName,DbName:string;
begin
  SvName := GetKey(ConnStr,'Data Source');
  DbName := GetKey(ConnStr,'Initial Catalog');
  Result := Format('%s:%s',[SvName,DbName]);
end;


Function GetKey(Sou: String; Sub: String): String;
Var
  i, At: Integer;
  bg: Boolean;
  Us, Key: String;
Begin
  Us := UpperCase(Sou);
  Bg := False;
  At := Pos(UpperCase(Sub), Us);
  Key := '';
  If at > 0 Then Begin
    For i := At To Length(sou) Do Begin
      If Sou[i] = '=' Then Begin
        Bg := True;
        Continue;
      End;
      If Sou[i] = ';' Then
        Break;
      If Bg Then
        Key := Key + Sou[i];
    End;
    Key := Trim(Key);
  End;
  Result := Trim(Key);
End;

function ADOChangeSvName(ConnStr,DBSvName:string):string; //修改数据库连接串的服务器名称
var
  Idx, Pat, NameLen:Integer;
begin
  NameLen:=0;
  Pat:=Pos('Data Source=',ConnStr);
  if Pat>0 then begin
    Pat:=Pat+length('Data Source=');
    for Idx:=Pat to Length(ConnStr) do begin
      if ConnStr[Idx]=';' then Break;
      Inc(NameLen);
    end;
  end;
  if NameLen>0 then begin
    ConnStr:=Copy(ConnStr,1,Pat-1)+ DBSvName + Copy(ConnStr,Pat+NameLen,Length(ConnStr));
  end;
  Result:=ConnStr;
end;

//Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=True;ArithAbort=True;
//User ID=sa;Initial Catalog=ZTEX;Data Source=192.168.9.200;Use Procedure for Prepare=1;
//Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Encryption for Data=False;
//Tag with column collation when possible=False
const
  DefaConnStr:string='Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=True;ArithAbort=True;'+
                     'User ID=sa;Initial Catalog=ZTEX;Data Source=115.239.172.254;Packet Size=4096;';

Function InitConnectstring(SvArea:string;var InitCStr:string): String;//返回初始化数据连接字符串 ;
Var
  ConnStr,CnIP,CnDB,CnQIP,KmIP,KmDB,KmQIP: String;
  SvName,ThisIP: String;
Begin
  ThisIP:=GetIpAddress;  //获取本地的IP地址
  ConnStr := Trim(GetIniDef(MainKey, '数据库连接串', svSetFile, ''));
  If (ConnStr>'') And (Pos(UpperCase('Provider'), UpperCase(ConnStr))=0) Then begin
    ConnStr := DeCode(ConnStr);
  end;
  CnIP :=GetINIDef('ZTEX','中国IP',svSetFile,'115.239.172.254');
  CnDB :=GetINIDef('ZTEX','中国DB',svSetFile,'ZTEX');
  CnQIP:=GetINIDef('ZTEX','中国强制IP',svSetFile,'自动');
  KmIP :=GetINIDef('ZTEX','柬埔寨IP',svSetFile,'119.15.84.110');
  KmDB :=GetINIDef('ZTEX','柬埔寨DB',svSetFile,'ZTEX');
  KmQIP:=GetINIDef('ZTEX','柬埔寨强制IP',svSetFile,'自动');
  if SvArea='' then begin
    if Pos('192.168.9.',ThisIP)>0 then begin  //如果是柬埔寨内网
      SvArea:=GetINIDef('ZTEX','服务器地区',svSetFile,'柬埔寨');
    end else begin
      SvArea:=GetINIDef('ZTEX','服务器地区',svSetFile,'中国');
    end;
    SetINI('ZTEX','服务器地区',SvArea,svSetFile);
  end;
  InitCStr:=DefaConnStr;
  if SvArea='中国' then begin
    if (CnQIP>'') and (CnQIP<>'自动') then begin  //使用强制IP
      CnIP:=CnQIP;
    end;
    if CnIP>'' then begin
      ConnStr:=ChangeConnKey(ConnStr,'Data Source',CnIP);  //变更服务器IP
      InitCStr:=ChangeConnKey(InitCStr,'Data Source',CnIP);  //变更服务器IP
    end;
    if CnDB>'' then begin
      ConnStr:=ChangeConnKey(ConnStr,'Initial Catalog',CnDB);   //变更数据库名称
      InitCStr:=ChangeConnKey(InitCStr,'Initial Catalog',CnDB);   //变更数据库名称
    end;

  end else begin   //柬埔寨
    if Pos('192.168.9.',ThisIP)>0 then begin  //如果是柬埔寨内网
      KmIP:='192.168.9.200';
    end;
    if (KmQIP>'') and (KmQIP<>'自动') then begin  //使用强制IP
      KmIP:=KmQIP;
    end;
    if KmIP>'' then begin
      ConnStr:=ChangeConnKey(ConnStr,'Data Source',KmIP);  //变更服务器IP
      InitCStr:=ChangeConnKey(InitCStr,'Data Source',KmIP);  //变更服务器IP
    end;
    if KmDB>'' then begin
      ConnStr:=ChangeConnKey(ConnStr,'Initial Catalog',KmDB);   //变更数据库名称
      InitCStr:=ChangeConnKey(InitCStr,'Initial Catalog',KmDB);   //变更数据库名称
    end;
  end;
  CurSrvArea:=SvArea;
  if (ConnStr>'') and (Pos('ArithAbort=',ConnStr)=0) then begin
    ConnStr:=ConnStr+';ArithAbort=True';
  end;
  if (InitCStr>'') and (Pos('ArithAbort=',InitCStr)=0) then begin
    InitCStr:=InitCStr+';ArithAbort=True';
  end;

  SvName := Trim(GetKey(ConnStr, 'Data Source'));
  If SvName>'' Then begin
    SetSqlReg(SvName);
    SendChangeSvMsg(SvName);  //向Flash发送变更服务器通知
  end;
  Result := Trim(ConnStr);
End;

Function InitConnectstring(SvArea:string): String;//返回初始化数据连接字符串 ;
var
  InitConnStr:string;
begin
  Result:=InitConnectstring(SvArea,InitConnStr);//返回初始化数据连接字符串 ;
end;

procedure SendChangeSvMsg(svName:string);  //向FaxManager发送签审成功的消息
var
  MyMessage: PChar;
begin
  MyMessage := StrNew(PChar(svName));
  if Assigned(FrmFlash) then begin
    PostMessage(FrmFlashHandle, LogChangeSvName, 0, Integer(MyMessage));
  end else begin
    PostMessage(HWND_BROADCAST, LogChangeSvName, 0, Integer(MyMessage));
  end;
end;

Procedure SendChangeLangToFlash;  //向Flash发送
//var
//  MyMessage: PChar;
begin
//  MyMessage := StrNew(PChar('Change Language'));
//  if Assigned(FrmFlash) then begin
//    PostMessage(FrmFlashHandle, LogChangeLang, 0, Integer(MyMessage));
//  end else begin
//    PostMessage(HWND_BROADCAST, LogChangeLang, 0, Integer(MyMessage));
//  end;
end;

Procedure SetSQLReg(SQLSvMachine: String); //配置SQL服务器
Var
  Reg: Tregistry;
  MustCreate: Boolean;
Begin
  Exit;
  SQLSvMachine := Trim(SQLSvMachine);
  If SQLSvMachine = '' Then
    SQLSvMachine := '.';
  Reg := Tregistry.Create;
  With Reg Do Begin
    RootKey := HKEY_LOCAL_MACHINE;
    If KeyExists('Software\Microsoft\MSSQLServer\Client\ConnectTo') Then Begin
      OpenKey('Software\Microsoft\MSSQLServer\Client\ConnectTo', True);
      MustCreate := ValueExists(SQLSvMachine);
      CloseKey;
    End
    Else
      MustCreate := True;
    If MustCreate Then Begin
      If Not KeyExists('Software\Microsoft\MSSQLServer\Client\DB-Lib') Then
        CreateKey('Software\Microsoft\MSSQLServer\Client\DB-Lib');
      OpenKey('Software\Microsoft\MSSQLServer\Client\DB-Lib', True);
      If Not ValueExists('AutoAnsiToOem') Then
        WriteString('AutoAnsiToOem', 'ON');
      If Not ValueExists('UseIntlSettings') Then
        WriteString('UseIntlSettings', 'ON');
      CloseKey;
      If KeyExists('Software\Microsoft\MSSQLServer\Client\ConnectTo') Then
        Reg.DeleteKey('Software\Microsoft\MSSQLServer\Client\ConnectTo');
      If Not KeyExists('Software\Microsoft\MSSQLServer\Client\ConnectTo') Then
        CreateKey('Software\Microsoft\MSSQLServer\Client\ConnectTo');
      OpenKey('Software\Microsoft\MSSQLServer\Client\ConnectTo', True);
      WriteString(SQLSvMachine, 'DBMSSOCN,' + SQLSvMachine + ',1433');
      CloseKey;
    End;
  End;
  Reg.Free;
End;

Function GetLinkConfig(Var GetStr: String): Boolean;
Var
  SvName: String;
Begin
  Result := False;
  ConfigSv := TConfigSv.Create(Application);
  ConfigSv.InitStr:=GetStr;
  If Trim(GetStr) <> '' Then Begin
    ConfigSv.Cstring.Text := GetStr;
    SvName := Trim(GetKey(GetStr, 'Data Source'));
    if Trim(SvName)<>'' then 
    ConfigSv.ComboBox1.Text := SvName;
    If SvName <> '' Then
      ConfigSv.CheckSvBox;
  End;
  If ConfigSv.ShowModal = MrOK Then Begin
    GetStr := Trim(ConfigSv.Cstring.Text);
    Result := True;
  End;
  ConfigSv.Free;
End;

Procedure TConfigSv.CheckSvBox;
Var
  SvName: String;
  ConStr: String;
  DbCate: String;
Begin
  SvName := Trim(ComBoBox1.Text);
  SetColor(Panel1, SvName <> '');
  If SvName <> '' Then Begin
    SetColor(Panel2, Sel1.Checked);
    SetColor(Panel3, Not Sel1.Checked);
  End;
  Sel1.Color := ClBtnFace;
  Sel2.Color := ClBtnFace;
  SetSQLReg(Trim(ComBoBox1.Text));
  begin
    ConStr := 'Persist Security Info=True;';
    If ComBoBox2.ItemIndex = -1 Then ComBoBox2.ItemIndex := 0;
    If ComBoBox2.ItemIndex = 0 Then
      DbCate := 'SQLOLEDB.1'
    Else
      DbCate := ComBoBox2.Items[ComBoBox2.ItemIndex];
    ConStr := ConStr + 'Provider=' + DbCate + ';'; //数据库种类
    ConStr := ConStr + 'Password=' + Trim(Edit1.Text) + ';'; //密码
    ConStr := ConStr + 'User ID=' + Trim(ComBoBox3.Text) + ';'; //操作员
    ConStr := ConStr + 'Initial Catalog=' + Trim(ComBoBox4.Text) + ';'; //数据库名
    ConStr := ConStr + 'Data Source=' + Trim(ComBoBox1.Text); //服务器名称
    Cstring.Text := ConStr;
  end;
  TestBtn.Enabled := True And (SvName <> '');
  SaveBtn.Enabled := True And (SvName <> '');
End;

Procedure TConfigSv.SplitStr(S: String);
Var
  SvName, DbCate, DBMan, Pass, DBName: String;
Begin

  //检查服务器名称
  If Trim(s) = '' Then Exit;
  SvName := GetKey(s, 'Data Source');
  if Trim(SvName)<>'' then
//  ComBoBox1.Text := SvName;
  If ComBoBox1.Items.IndexOf(SvName) = -1 Then
    ComBoBox1.Items.Add(Svname);
  ComBobox1.ItemIndex := ComBoBox1.Items.IndexOf(SvName);
  //检查数据种类
  DbCate := GetKey(s, 'Provider');
  ComBoBox2.Text := DbCate;
  If ComBoBox2.Items.IndexOf(DbCate) <> -1 Then
    ComBobox2.ItemIndex := ComBoBox2.Items.IndexOf(DbCate);
  //检查管理员名称
  DbMan := GetKey(s, 'User ID');
  ComBoBox3.Text := DbMan;
  If ComBoBox3.Items.IndexOf(DbMan) <> -1 Then
    ComBobox3.ItemIndex := ComBoBox3.Items.IndexOf(DbMan);
  //检查数据库密码
  Pass := GetKey(s, 'Password');
  Edit1.Text := Pass;
  //检查数据库名称
  DbName := GetKey(s, 'Initial Catalog');
  ComBoBox4.Text := DbName;
  If ComBoBox4.Items.IndexOf(DbName) = -1 Then
    ComBoBox4.Items.Add(DbName);
  ComBobox4.ItemIndex := ComBoBox4.Items.IndexOf(DbName);

End;

Procedure TConfigSv.TestBtnClick(Sender: TObject);
Var
  ConStr: String;
  DbCate: String;
  SvName,DBName:string;
Begin
  WasOk := False;
  If Sel1.Checked Then Begin
    ConStr := CString.Text;
  End
  Else Begin
    ConStr := 'Persist Security Info=True;';
    If ComBoBox2.ItemIndex = -1 Then ComBoBox2.ItemIndex := 0;
    If ComBoBox2.ItemIndex = 0 Then
      DbCate := 'SQLOLEDB.1'
    Else
      DbCate := ComBoBox2.Items[ComBoBox2.ItemIndex];
    ConStr := ConStr + 'Provider=' + DbCate + ';'; //数据库种类
    If Trim(Edit1.Text) <> '' Then
      ConStr := ConStr + 'Password=' + Trim(Edit1.Text) + ';'; //密码
    ConStr := ConStr + 'User ID=' + Trim(ComBoBox3.Text) + ';'; //操作员
    ConStr := ConStr + 'Initial Catalog=' + Trim(ComBoBox4.Text) + ';'; //数据库名
    ConStr := ConStr + 'Data Source=' + Trim(ComBoBox1.Text); //服务器名称
    Cstring.Text := ConStr;
  End;
  SvName := GetKey(ConStr, 'Data Source');
  DbName := GetKey(ConStr, 'Initial Catalog');
  if SvName='' then begin
    ShowMessage('错误:没有输入[服务器名称]!,不能继续...!');
    Exit;
  end;
  if DBName='' then begin
    ShowMessage('错误:没有输入连接的[数据库名称]!,不能继续...!');
    Exit;
  end;
  Try
    Adoc.Connected := False;
    Adoc.ConnectionString := ConStr;
    StatusBar1.Panels[1].Text := '正在连接,请等待...';
    Adoc.Connected := True;
    StatusBar1.Panels[1].Text := '连接成功!';
    WasOk := True;
    Bleep(bOk);
    ShowMessage('成功连接到数据服务器!')
  Except
    StatusBar1.Panels[1].Text := '连接错误!';
    WasOk := False;
    Bleep(bOk);
    Bleep(bOk);
    ShowMessage('不能联接到数据库!');
  End;
End;

Procedure TConfigSv.Sel1Click(Sender: TObject);
Var
  Ntag: integer;
  C1, C2: Tcolor;
  ConStr, DbCate: String;
Begin
  If Sel1.Checked Then
    Ntag := 1
  Else
    Ntag := 2;
  If Ntag = 1 Then Begin
    C1 := clWhite;
    C2 := clBtnFace;
  End
  Else Begin
    C2 := clWhite;
    C1 := clBtnFace;
  End;
  Btnc.Enabled := Ntag = 1;
  Cstring.Enabled := Ntag = 1;
  ComBoBox2.Enabled := Ntag = 2;
  ComBoBox3.Enabled := Ntag = 2;
  ComBoBox4.Enabled := Ntag = 2;
  Edit1.Enabled := Ntag = 2;
  Edit1.Readonly := Not (Ntag = 2);
  Cstring.Color := C1;
  ComBoBox2.Color := C2;
  ComBoBox3.Color := C2;
  ComBoBox4.Color := C2;
  Edit1.Color := C2;
  If Ntag = 2 Then
    SplitStr(Cstring.Text)
  Else Begin
    If Trim(ComBoBox1.Text) <> '' Then Begin
      ConStr := 'Persist Security Info=True;';
      If ComBoBox2.ItemIndex = -1 Then ComBoBox2.ItemIndex := 0;
      If ComBoBox2.ItemIndex = 0 Then
        DbCate := 'SQLOLEDB.1'
      Else
        DbCate := ComBoBox2.Items[ComBoBox2.ItemIndex];
      ConStr := ConStr + 'Provider=' + DbCate + ';'; //数据库种类
      ConStr := ConStr + 'Password=' + Trim(Edit1.Text) + ';'; //密码
      ConStr := ConStr + 'User ID=' + Trim(ComBoBox3.Text) + ';'; //操作员
      ConStr := ConStr + 'Initial Catalog=' + Trim(ComBoBox4.Text) + ';'; //数据库名
      ConStr := ConStr + 'Data Source=' + Trim(ComBoBox1.Text); //服务器名称
      Cstring.Text := ConStr;
    End;
  End;
  Paint;
End;

Procedure TConfigSv.FormShow(Sender: TObject);
Begin
  if Trim(InitStr)<>'' then
    Cstring.Text := InitStr
  else
    Cstring.Text := InitConnectstring('');
  SplitStr(Cstring.Text);
  TestBtn.Enabled := False;
  SaveBtn.Enabled := False;
  Sel1.OnClick(Sel1);
  ComBoBox2.ItemIndex := 0;
  ComBoBox3.ItemIndex := 0;
  CheckSvBox;
End;

Procedure TConfigSv.BtnCClick(Sender: TObject);
Begin
  Adoc.Close;
  Adoc.ConnectionString := CString.Text;
  CString.Text := PromptDataSource(Handle, CString.Text);
  SplitStr(CString.Text);
  WasOk := False;
  Paint;
End;

Procedure TConfigSv.FormPaint(Sender: TObject);
Var
  bat, i: Integer;
  HasPswd: Boolean;
  s: String;
Begin
  If Trim(ComBoBox1.Text) = '' Then Exit;
  HasPswd := False;
  Bat := Pos(UpperCase('Password'), UpperCase(Trim(Cstring.Text)));
  If Bat > 0 Then Begin
    s := Trim(Cstring.text);
    For i := Bat + 8 To Length(S) Do Begin
      If s[i] = '=' Then
        Continue
      Else
        If s[i] = ';' Then
        Break
      Else
        If Trim(s[i]) = '' Then
        Break
      Else Begin
        HasPswd := True;
        Break;
      End;
    End;
  End;
  If HasPswd Then Begin
    Cstring.PasswordChar := '*';
    CString.ReadOnly := True;
    CString.Color := clInfoBk;
    Cstring.Hint := '连接串含有密码,不显示!';
  End
  Else Begin
    CString.PasswordChar := #0;
    CString.ReadOnly := False;
    CString.Color := clWhite;
    Cstring.Hint := Cstring.Text;
  End;
End;

Procedure TConfigSv.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If Adoc.Connected Then Adoc.Connected := False;
End;

Procedure TConfigSv.BitBtn2Click(Sender: TObject);
Begin
  ModalResult := MrCanCel;
End;

Procedure TConfigSv.SaveBtnClick(Sender: TObject);
Var
  SaveFile, CStr, vStr: String;
  w: Word;
  ConFile: String; {程序上传时的配置文件}
  Ts: TStrings;
Begin
  If WasOk = False Then Begin
    W := MessageDlg('您需要测试配置吗?', mtWarning, [MbYes, MbNo, MbCanCel], 0);
    Case W Of
      MrYes: TestBtn.OnClick(Nil);
      MrCanCel: Exit;
    End;
  End;

  SaveFile:=SvSetFile;
  CStr := Trim(Cstring.Text);
  vStr := CStr;
  vStr := EnCode(vStr);
  If CStr <> '' Then Begin
    If Pos(UpperCase('Password='), UpperCase(CStr)) <> 0 Then
      CStr := EnCode(CStr);
  End;
  SetIni(MainKey, '数据库连接串', Cstr, SaveFile);
  SetIni(MainKey, CurSrvArea+'IP', GetKey(Cstring.Text, 'Data Source'), SaveFile);
  SetIni(MainKey, CurSrvArea+'DB', GetKey(Cstring.Text, 'Initial Catalog'), SaveFile);
  
  If Not FileExists(SaveFile) Then Begin
    Bleep(bError);
    ShowMessage('保存文件时不成功,可能目录无可写权限!');
    Exit;
  End;
  ConFile := ExtractFilePath(Application.ExeName) + 'Connection.dll'; {程序上传时的配置文件}
  Ts := TStringList.Create;
  ts.Text := vStr;
  Ts.SaveToFile(ConFile);
  Ts.Free;
  If WasOk Then Begin
    ShowMessage('配置文件保存成功!');
  End;
  ModalResult := MrOk;
End;

Procedure TConfigSv.CstringChange(Sender: TObject);
Begin
  WasOk := False;
End;

procedure TConfigSv.Edit1Exit(Sender: TObject);
begin
  GetDbNameList;  //获取数据库名称列表
end;

Procedure TConfigSv.ComboBox1KeyPress(Sender: TObject; Var Key: Char);
Begin
  If Key = #13 Then Begin
    CheckSvBox;
  End;
End;

procedure TConfigSv.ComboBox4ContextPopup(Sender: TObject; MousePos: TPoint;
  var Handled: Boolean);
begin
  GetDbNameList;  //获取数据库名称列表
end;

Procedure TConfigSv.ComboBox1Exit(Sender: TObject);
Begin
  CheckSvBox;
End;

Procedure TConfigSv.FormClick(Sender: TObject);
Begin
  If ActiveControl = ComBoBox1 Then CheckSvBox;
End;

procedure TConfigSv.GetDbNameList;  //获取数据库名称列表
Var
  ConStr: String;
  DbCate: String;
  Qry:TADOQuery;
begin
  ConStr := 'Persist Security Info=True;';
  If ComBoBox2.ItemIndex = -1 Then ComBoBox2.ItemIndex := 0;
  DbCate := 'SQLOLEDB.1';
  ConStr := ConStr + 'Provider=' + DbCate + ';'; //数据库种类
  ConStr := ConStr + 'Password=' + Trim(Edit1.Text) + ';'; //密码
  ConStr := ConStr + 'User ID=' + Trim(ComBoBox3.Text) + ';'; //操作员
  ConStr := ConStr + 'Initial Catalog=master;'; //数据库名
  ConStr := ConStr + 'Data Source=' + Trim(ComBoBox1.Text); //服务器名称
  if Adoc.Connected then Adoc.Close;
  Adoc.ConnectionString:=ConStr;

  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=Adoc;
  Qry.SQL.Text:='select name from master.dbo.sysdatabases ';
  Qry.SQL.Add(' where has_dbaccess(name) = 1');
  try
    try
      Qry.Open;
      ComboBox4.Items.Clear;
      Qry.First;
      while not Qry.Eof do begin
        DbCate:=Trim(Qry.Fields[0].AsString);
        if Pos(LowerCase(DbCate),LowerCase('master model msdb Northwind pubs tempdb'))=0 then begin
          ComboBox4.Items.Add(DbCate);
        end;
        Qry.Next;
      end;
      Qry.Close;
    except
    end;
  finally
    Qry.Free;
    if Adoc.Connected then Adoc.Close;
  end;
end;

initialization
  MainKey:='ZTEX';
  SvSetFile:=ExtractFilePath(ParamStr(0))+'ZTEXConfig.Dll';

End.

