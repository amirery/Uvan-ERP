unit CngPswd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, RXCtrls, StdCtrls, jpeg, Buttons, DB, ADODB;

type
  TFrmCngPswd = class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Image1: TImage;
    Label1: TLabel;
    OldPswd: TEdit;
    Label2: TLabel;
    Edit1: TEdit;
    Label3: TLabel;
    Edit2: TEdit;
    MsgLbl: TRxLabel;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure MsgLblDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CngName:String;   //修改的用户名称
    vIsAdMin:Boolean;  //是否是系统管理员
  end;

Procedure ChangePassWord(CName:String;avIsAdMin:Boolean=False);  //修改用户的密码

var
  FrmCngPswd: TFrmCngPswd;

implementation

uses MyPublic, Sv_Data, Values, Sel_Tbl;

{$R *.dfm}

Procedure ChangePassWord(CName:String;avIsAdMin:Boolean=False);  //修改用户的密码
Begin
  FrmCngPswd:=TFrmCngPswd.Create(Application);
  FrmCngPswd.CngName := CName ;
  FrmCngPswd.vIsAdMin := avIsAdMin ;
  FrmCngPswd.ShowModal ;
  FrmCngPswd.Free ;
End;

procedure TFrmCngPswd.FormShow(Sender: TObject);
begin
  MsgLbl.Caption :='修改用户['+CngName+']的密码';
end;

procedure TFrmCngPswd.MsgLblDblClick(Sender: TObject);
var
  vUser:string;
begin
  if IsAdmin=False then Exit;
  vUser := SelTbl('用户表','姓名','','','编号,姓名,英文名,部门名称');
  if vUser='' then Exit;
  CngName := vUser;
  MsgLbl.Caption := '修改用户['+ CngName+']的密码';
end;

procedure TFrmCngPswd.OkBtnClick(Sender: TObject);
Var
  OldPs,Ps1,Ps2,sOld:String;
  Qry:TAdoQuery;
begin
  OldPs:=Trim(OldPswd.Text);
  Ps1:=Trim(Edit1.Text);
  Ps2:=Trim(Edit2.Text);
  If Ps1<>Ps2 Then Begin
    ShowMessage('两次密码输入不一致,不能修改密码!');
    Exit;
  End;
  If OldPs=Ps1 Then Begin
    ShowMessage('新旧密码一致,无需修改密码!');
    Exit;
  End;
  sOld:=GetFldValue('用户表','密码','姓名='''+CngName+'''');
  If sOld<>'' Then sOld:=DeCode(sOld);
  If (IsAdmin=False) and (sOld<>OldPs) Then Begin
    ShowMessage('原始密码错误,不能修改密码!');
    Exit;
  End;
  If (Ps1='') Then Begin
    ShowMessage('错误:新密码不能为空!');
    Exit;
  End;
  If Ps1<>'' Then Ps1:=EnCode(Ps1);
  Qry:=TAdoQuery.Create(Application);
  Qry.Connection := SvData.Adoc ;
  Qry.SQL.Text :='Update 用户表';
  Qry.SQL.Add('Set 密码='''+Ps1+''',');
  Qry.SQL.Add('密码日期='''+FormatDateTime('yyyy"-"mm"-"dd',Date)+'''');
  Qry.SQL.Add('Where 姓名='''+CngName+'''');
  Try
    Qry.ExecSQL ;
    ShowMessage('恭喜:密码已经修改成功!请记住您的新密码。');
    ModalResult:=MrOk;
  Finally
    Qry.Free ;
  End;
end;

end.
