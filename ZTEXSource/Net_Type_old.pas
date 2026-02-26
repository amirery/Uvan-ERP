Unit Net_Type;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RXCtrls, ExtCtrls, AutoPnl, StdCtrls, Buttons, Menus, fcButton,
  fcImgBtn, fcClearPanel, fcButtonGroup, siComp;

Type
  TFrmNetType = Class(TForm)
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    RxLabel1: TRxLabel;
    NameLbl: TRxLabel;
    AutoPanel2: TAutoPanel;
    RNet1: TRadioButton;
    RNet2: TRadioButton;
    Chk1: TCheckBox;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    RxLabel2: TRxLabel;
    RxLabel3: TRxLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    PopupMenu2: TPopupMenu;
    MenuItem1: TMenuItem;
    RadioButtonGroup1: TfcButtonGroup;
    CnRadio: TfcImageBtn;
    EnRadio: TfcImageBtn;
    siLang1: TsiLang;
    siLangDispatcher1: TsiLangDispatcher;
    procedure N1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RNet1Click(Sender: TObject);
    procedure CnRadioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Function GetNetType(Force:Boolean=False;ChkAppCaption:string=''): Boolean; //获取连接数据库的方式

Var
  FrmNetType: TFrmNetType;
  CheckCopy:Boolean;
  NetType:string='局域网';

Implementation

Uses MyPublic, Values, Flash, MyDialog, Config_SV;

{$R *.dfm}

Function GetNetType(Force:Boolean=False;ChkAppCaption:string=''): Boolean; //获取连接数据库的方式
Var
  Ask: Boolean;
  SaveType,para1,sTyp: String;
Begin
  if (Trim(ChkAppCaption)='') and (CheckCopy=True) then begin
    ChkAppCaption:=Application.Title;
  end;
  if (Trim(ChkAppCaption)<>'') and
     (GetAppIsRuning(ChkAppCaption)=True) then begin   //返回应用程序是否运行
    MyShowMsg('['+ChkAppCaption+'] 已经运行,请在任务栏打开程序!',3);
    Result:=False;    //应运程序已经运行
    Exit;
  end;

//  ShowMessage(IntToStr(ParamCount)+#13#10+paramstr(1)+#13#10+paramstr(2));

  if ParamCount>=1 then begin      //如果应用程序传递参数
    para1:=Trim(paramstr(1));
    if (Pos('/',para1)>0) and (Pos('网',para1)>0) then begin
      Result := True;
      if para1='/局域网' then begin
        NetType:='局域网';
      end else begin
        NetType:='广域网';
      end;
      Exit;
    end;
  end;

  if GetReg(GetAppMainKey,'自动登录')='是' then begin
    sTyp:=GetReg(GetAppMainKey,'网络类型');
    Result := True;
    if sTyp='局域网' then begin
      NetType:='局域网';
    end else begin
      NetType:='广域网';
    end;
    Exit;
  end;

  Result := True;
  If UpperCase(GetComputerName)='CXJIBM' Then Begin
    Ask := GetInidef('连接方式', '询问数据库连接方式', '', '是') = '是';
  End Else Begin
    Ask := GetInidef('连接方式', '询问数据库连接方式', '', '否') = '是';
  End;
  SaveType := GetIniDef('连接方式', '数据库连接类型', '', '局域网');
  If Ask = False Then NetType := SaveType;
  If Ask Or Force Then Begin
    FrmFlash := TFrmFlash.Create(Application);
    FrmFlash.Show;
    FrmFlash.Update;
    With TFrmNetType.Create(Application) Do Begin
      RNet1.Checked := (SaveType = '局域网');
      RNet2.Checked := (Not RNet1.Checked);
      Chk1.Checked := not Ask ;
      If ShowModal = MrOk Then Begin
        Result := True;
        If RNet1.Checked Then Begin
          NetType := '局域网';
          SetIni('连接方式', '数据库连接类型', '局域网', '');
        End
        Else Begin
          NetType := '互联网';
          SetIni('连接方式', '数据库连接类型', '互联网', '');
        End;
        If Chk1.Checked Then
          SetIni('连接方式', '询问数据库连接方式', '否', '')
        Else
          SetIni('连接方式', '询问数据库连接方式', '是', '');
      End
      Else
        Result := False;
      Free;
    End;
    FrmFlash.Free;
  End;
End;

procedure TFrmNetType.N1Click(Sender: TObject);
var
  GetStr:string;
begin
  GetStr:=InitConnectstring('');
  GetLinkConfig(GetStr,'局域网');
end;

procedure TFrmNetType.RNet1Click(Sender: TObject);
begin
  if RNet1.Checked then begin
    InitConnectstring('');
  end else begin
    InitConnectstring('');
  end;
end;

procedure TFrmNetType.MenuItem1Click(Sender: TObject);
var
  GetStr:string;
begin
  GetStr:=InitConnectstring('');
  GetLinkConfig(GetStr,'互联网');
end;

procedure TFrmNetType.CnRadioClick(Sender: TObject);
Begin
  if LngNum=1 then LngNum:=2
  else LngNum:=1;
  SetINI('Set','LastLanguage',IntToStr(LngNum),'');
  Cnradio.Down := LngNum=1;
  Enradio.Down := LngNum<>1;
  siLangDispatcher1.ActiveLanguage := LngNum;
  case LngNum of
    1: Application.Title := '外贸业务管理系统';
    2: Application.Title := 'Enterprise Resource Planning System';
  end;
  SendChangeLangToFlash;  //向Flash发送语言变更
end;

procedure TFrmNetType.FormCreate(Sender: TObject);
begin
  Cnradio.Down := LngNum=1;
  Enradio.Down := LngNum<>1;
  siLangDispatcher1.ActiveLanguage:=LngNum;
end;

procedure TFrmNetType.FormShow(Sender: TObject);
var
  GetStr,sName:string;
begin
  GetStr:=InitConnectstring('');
  if Trim(GetStr)<>'' then begin
    sName:=GetKey(GetStr,'Data Source');
    if sName<>'' then begin
      Bevel1.Hint:='服务器:'+sName;
      RNet1.Hint:=Bevel1.Hint;
      RxLabel2.Hint:=Bevel1.Hint;
    end;
  end;
  GetStr:=InitConnectstring('');
  if Trim(GetStr)<>'' then begin
    sName:=GetKey(GetStr,'Data Source');
    if sName<>'' then begin
      SendChangeSvMsg(sName);  //向Flash发送变更服务器通知
      Bevel2.Hint:='服务器:'+sName;
      RNet2.Hint:=Bevel2.Hint;
      RxLabel3.Hint:=Bevel2.Hint;
    end;
  end;
  if (RNet1.Checked) then begin
    InitConnectstring('');
  end;
end;

End.

