unit Scan_Cfg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxGraphics, cxMaskEdit, cxDropDownEdit, cxImage, cxMemo, AutoGrpBox;

type
  TFrmScanCFG = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    BoxIP: TcxTextEdit;
    Label2: TLabel;
    BoxPort: TcxTextEdit;
    Label3: TLabel;
    BoxWIFI: TcxComboBox;
    Label4: TLabel;
    Label5: TLabel;
    BoxJmfs: TcxComboBox;
    GroupBox2: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BoxPswd: TcxTextEdit;
    Img1: TcxImage;
    BtnFresh: TSpeedButton;
    AutoGrpBox1: TAutoGrpBox;
    cxMemo1: TcxMemo;
    SpeedButton1: TSpeedButton;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BoxIPPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxWIFIPropertiesCloseUp(Sender: TObject);
    procedure BoxJmfsPropertiesCloseUp(Sender: TObject);
    procedure BtnFreshClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitBoxValue;  //刷新Box的值
    procedure FreshQRCode;   //刷新连接配置二维码
  public
    { Public declarations }
  end;

var
  FrmScanCFG: TFrmScanCFG;

procedure OpenScanCFG;  //打开扫描枪配置

implementation

{$R *.dfm}

uses DogPublic, ValuesConst, RM_QRCode;

procedure OpenScanCFG;  //打开扫描枪配置
begin
  FrmScanCFG:=TFrmScanCFG.Create(Application);
  FrmScanCFG.ShowModal;
  FrmScanCFG.Free;
end;

{ TFrmScanCFG }

procedure TFrmScanCFG.BitBtn1Click(Sender: TObject);
var
  sIP,sPort,sWifi,sPswd,sJMFS,QRCode:string;
begin
  sIP:=BoxIP.Text;
  sPort:=BoxPort.Text;
  sWifi:=BoxWIFI.Text;
  sPswd:=BoxPswd.Text;
  sJMFS:=BoxJmfs.Text;

  SetINI('ScanQRcode','ServerIP',sIP,Dogini);
  SetINI('ScanQRcode','Port',sPort,Dogini);
  SetINI('ScanQRcode','WIFI名称',sWifi,Dogini);
  SetINI('ScanQRcode','WIFI密码',sPswd,Dogini);
  SetINI('ScanQRcode','WIFI加密',sJMFS,Dogini);

  ModalResult:=mrOk;
end;

procedure TFrmScanCFG.BoxIPPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  FreshQRCode;   //刷新连接配置二维码
end;

procedure TFrmScanCFG.BoxJmfsPropertiesCloseUp(Sender: TObject);
begin
  FreshQRCode;   //刷新连接配置二维码
end;

procedure TFrmScanCFG.BoxWIFIPropertiesCloseUp(Sender: TObject);
begin
  FreshQRCode;   //刷新连接配置二维码
end;

procedure TFrmScanCFG.BtnFreshClick(Sender: TObject);
begin
  FreshQRCode;   //刷新连接配置二维码
end;

procedure TFrmScanCFG.FormShow(Sender: TObject);
begin
  InitBoxValue;  //刷新Box的值
end;

procedure TFrmScanCFG.FreshQRCode;     //刷新连接配置二维码
var
  sIP,sPort,sWifi,sPswd,sJMFS,QRCode:string;
  QRCodeBitmap:TBitmap;
begin             // AT+SOCK=TCPC,9100,192.168.0.6969,9100;AT+RAP=PGT-WIFI_5G,13588855417,WPA2
  sIP:=BoxIP.Text;
  sPort:=BoxPort.Text;
  sWifi:=BoxWIFI.Text;
  sPswd:=BoxPswd.Text;
  sJMFS:=BoxJmfs.Text;

//  QRCode:=Format('AT+SOCK=TCPC,%s,%s;AT+RAP=%s,%s,%s',[sPort,sIP,sWifi,sPswd,sJMFS]);
//  QRCode:=Format('AT+SOCK=TCPC,%s,%s,%s;AT+RAP=%s,%s,%s',[sPort,sIP,sPort,sWifi,sPswd,sJMFS]);
  QRCode:=Format('AT+SOCK=TCPC,%s,%s,%s;AT+RAP=%s,%s',[sPort,sIP,sPort,sWifi,sPswd]);

  cxMemo1.Lines.Text:=QRCode;
  QRCodeBitmap:=TBitmap.Create;
  try
    GenerateQRCodeBitmap(QRCode, qrAuto, 4, QRCodeBitmap);  //生成二维码图片
    Img1.Picture.Assign(QRCodeBitmap);
  finally
    QRCodeBitmap.free;
  end;
end;

procedure TFrmScanCFG.InitBoxValue;  //刷新Box的值
var
  sIP,sPort,sWifi,sPswd,sJMFS:string;
begin
  sIP:=GetINI('ScanQRcode','ServerIP',Dogini);
  sPort:=GetINI('ScanQRcode','Port',Dogini);
  sWifi:=GetINI('ScanQRcode','WIFI名称',Dogini);
  sPswd:=GetINI('ScanQRcode','WIFI密码',Dogini);
  sJMFS:=GetINI('ScanQRcode','WIFI加密',Dogini);
  if sIP=''   then sIP:=GetIpAddress; //获取本机IP地址
  if sPort='' then sPort:='9100';
  if sJMFS='' then sJMFS:='WPA2';
  
  BoxIP.Text:=sIP;
  BoxPort.Text:=sPort;
  BoxWIFI.Text:=sWifi;
  BoxPswd.Text:=sPswd;
  BoxJmfs.Text:=sJMFS;

  FreshQRCode;  //刷新连接配置二维码

end;

procedure TFrmScanCFG.SpeedButton1Click(Sender: TObject);
begin
  if BoxPswd.Properties.EchoMode<>eemPassword then begin
    BoxPswd.Properties.EchoMode:=eemPassword;
    BoxPswd.Properties.PasswordChar:='*';
  end else begin
    BoxPswd.Properties.EchoMode:=eemNormal;
    BoxPswd.Properties.PasswordChar:=#0;
  end;
end;

end.
