Unit Flash;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcImage, fcimageform, jpeg, ExtCtrls, RXCtrls, StdCtrls,
  PGTLabel, Bleeper, BleepInt, siComp;

Type
  TFrmFlash = Class(TForm)
    fcImg: TfcImageForm;
    Timer1: TTimer;
    VerLbl: TRxLabel;
    Label1: TLabel;
    rxlbl1: TRxLabel;
    siLang1: TsiLang;
    siDisp1: TsiLangDispatcher;
    Procedure Timer1Timer(Sender: TObject);
    Procedure fcImgDblClick(Sender: TObject);
    Procedure FormKeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure LinkAdoc;
    Procedure WndProc(Var Message: tMessage); Override;
  End;

Function ShowFresh: Integer; //显示启动封面   {-1;取消登录0:返回正常登录;1:需要更新程序}

Var
  FrmFlash: TFrmFlash;
  FrmFlashHandle:HWND;

Implementation

Uses Sv_Data, MyPublic, Login, Config_SV, VerChk, Values;

{$R *.dfm}

Function ShowFresh: Integer {-1;取消登录0:返回正常登录;1:需要更新程序}; //显示启动封面
Var
  FFree: Boolean;
Begin
  Result := -1; {-1;取消登录0:返回正常登录;1:需要更新程序}
  FFree := GetiniDef('启动', '选择用户时关闭启动封面', '', '否') = '是';
  FrmFlash := TFrmFlash.Create(Application);
  FrmFlash.Show;
  FrmFlash.Update;
  FrmFlash.LinkAdoc;
  If FFree Then FrmFlash.Free;
  While FrmFlash.Timer1.Enabled Do
    Application.ProcessMessages;
  If Assigned(SvData) And Assigned(SvData.ADoc) Then Begin
    If HasNewVer(SvData.ADoc) {检查是否有新版本} Then Begin
//      If MessageDlg('新版本更新提示:' + #13#13 +
//        '当前系统运行的版本是:' + AppVer + #13 +
//        '服务器上已经有最新的版本:' + SvrVer + #13 +
//        '您想更新为最新的版本吗?', MtInformation, [MbYes, MbCancel], 0) = MrYes Then
        Result := 1;
    End;
  End;
  If Result = -1 Then Begin
    If GetUser {登录用户} Then
      Result := 0
    Else
      Result := -1;
  End;
  If Not FFree Then FrmFlash.Free;
End;

Procedure TFrmFlash.LinkAdoc;
//Var
//  sConn: String;
Begin
//  Try
//    If assigned(SvData) Then
//      SvData.ADOC.Open;
//  Except
//    Bleep(bOk);
//    Bleep(bOk);
//    If MessageDlg('错误:不能连接软件系统数据库!' + #13 + #13 + '您需要重新配置吗?', mtInformation, [MbYes, MbCancel], 0) = MrYes Then Begin
//      SConn := Trim(InitConnectstring); //返回初始化数据连接字符串
//      If GetLinkConfig(sConn) Then Begin
//        Bleep(bOk);
//        ShowMessage('您已经重新配置了数据库连接属性,请重新启动程序!');
//      End;
//    End;
//  End;
End;

Procedure TFrmFlash.WndProc(Var Message: tMessage);
Var
  MyString: PChar;
  Info:string;
Begin
  Case Message.Msg Of
    LogChangeSvName: Begin //改变了服务器名称
        if message.WParam=0 then begin
          MyString := PChar(Message.LParam);
          Info:=Trim(string(MyString));
          StrDispose(MyString);
          rxlbl1.caption:= iif(LngNum=1,'服务器：','SERVER:')+Info;
          rxLbl1.Update;
        end;
      End;
    LogChangeLang: begin  // = WM_USER + $776;  //变改语言
        siDisp1.ActiveLanguage := LngNum;
      end;
  End;
  Inherited;
End;


Procedure TFrmFlash.Timer1Timer(Sender: TObject);
Begin
  //注: 设立Timer1控件的目的是使 封面 显示时间超过指定的 interval 秒数
  Timer1.Enabled := False;
End;

Procedure TFrmFlash.fcImgDblClick(Sender: TObject);
Begin
  Timer1.Enabled := False;
End;

procedure TFrmFlash.FormCreate(Sender: TObject);
var
  LastLng:string;
begin
  FrmFlashHandle := Self.Handle;
  LastLng:=GetINIDef('Set','LastLanguage','','2');
  LngNum:=StrToIntDef(LastLng,1);
  if not (LngNum in [1..2]) then begin
    LngNum:=1;
  end;
  siDisp1.ActiveLanguage:=LngNum;
  case LngNum of
    1: Application.Title := '外贸业务管理系统';
    2: Application.Title := 'Enterprise Resource Planning System';
  end;
end;

Procedure TFrmFlash.FormKeyDown(Sender: TObject; Var Key: Word;
  Shift: TShiftState);
Begin
  If Key = 27 Then
    Timer1.Enabled := False;
End;

Procedure TFrmFlash.FormShow(Sender: TObject);
var
  svName,dbName:string;
Begin
  svName:=GetConnKey(SvData.ADOC.ConnectionString,'Data Source');
  dbName:=GetConnKey(SvData.ADOC.ConnectionString,'Initial Catalog');
  rxlbl1.Caption:=Format('正在连接:%s | %s',[svName,dbName]);
  rxlbl1.Update;
  VerLbl.Caption := 'Version ' + GetAppVer(Application.ExeName);
  VerLbl.Update;
End;

End.

