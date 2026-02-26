Unit Get_Pswd;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DB, ADODB;

Type
  TFrmGetPswd = Class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    OkBtn: TBitBtn;
    CanCelBtn: TBitBtn;
    Procedure FormShow(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
  Private
    { Private declarations }
  Public
    { Public declarations }
    UserName:String;     //检查密码是否正确的用户名
    MustConf: Boolean;   //是否必须确认密码
    MustCheck:Boolean;   //是否检查密码是否正确
  End;

Var
  FrmGetPswd: TFrmGetPswd;

Function GetPswd(MustConf: Boolean = False): String;   //获取输入的密码
Function ChkPswd(UserName:String):Boolean;            //检查输入的密码是否正确

Implementation

uses Sv_Data, Values, MyPublic;

{$R *.dfm}

Function ChkPswd(UserName:String):Boolean;   //检查输入的密码是否正确
Begin
  Result := False ;
  FrmGetPswd := TFrmGetPswd.Create(Application);
  FrmGetPswd.MustConf := False ;   {不需要确认密码}
  FrmGetPswd.UserName := UserName ;          {检查密码是否正确的用户名}
  FrmGetPswd.MustCheck:= True ;   //无需检查密码是否正确
  If Trim(UserName)<>'' Then
    FrmGetPswd.Caption := '请输入['+UserName+']的密码.';
  If FrmGetPswd.ShowModal = MrOk Then
  Begin
    Result:=True;
  End;
  FrmGetPswd.Free;
End;

Function GetPswd(MustConf: Boolean = False): String;
Begin
  Result := '';
  FrmGetPswd := TFrmGetPswd.Create(Application);
  FrmGetPswd.MustConf := MustConf;   {是否必须确认密码}
  FrmGetPswd.UserName :='';          {检查密码是否正确的用户名}
  FrmGetPswd.MustCheck:=False;   //无需检查密码是否正确
  If FrmGetPswd.ShowModal = MrOk Then
  Begin
    If Trim(FrmGetPswd.Edit1.Text) = '' Then
      Result := ' '
    Else
      Result := Trim(FrmGetPswd.Edit1.Text);
  End;
  FrmGetPswd.Free;
End;

Procedure TFrmGetPswd.FormShow(Sender: TObject);
Begin
  Edit1.Text := '';
  Edit2.Text := '';
  OkBtn.Tag := 0 ;
  Label2.Visible := MustConf;
  Edit2.Visible := MustConf;
End;

Procedure TFrmGetPswd.OkBtnClick(Sender: TObject);
Var
  Qry:TAdoQuery;
  Vs:String;
Begin
  If MustConf Then
  Begin
    If Trim(Edit1.Text) <> Trim(Edit2.Text) Then
    Begin
      ShowMessage('确认密码输入不正确,请重输!');
      If Edit1.CanFocus Then
        Edit1.SetFocus;
      Exit;
    End;
  End;
  If MustCheck{是否检查密码是否正确} Then Begin
    Qry:=TAdoQuery.Create(Self);
    Qry.Connection := SvData.ADOC ;
    Qry.SQL.Text := 'Select 密码 From 用户表';
    Qry.SQL.Add('Where 姓名='''+UserName+'''');
    Try
      Qry.Open ;
      If Qry.RecordCount>0 Then Begin
        Vs:=Trim(Qry.FieldByName('密码').AsString);
        If Vs<>'' Then
          Vs:=DeCode(Vs);
        If UpperCase(Trim(Edit1.Text))=UpperCase(Vs) Then Begin
          ModalResult:=MrOk ;
        End Else Begin
          OkBtn.Tag := OkBtn.Tag + 1 ;
          ShowMessage('密码不正确,请重新输入!');
          If Edit1.CanFocus Then Edit1.SetFocus ;
          If OkBtn.Tag >3 Then
            ModalResult := MrCancel ;
        End;
      End;
    Finally
      Qry.Free ;
    End;
  End Else
    ModalResult := MrOk;
End;

procedure TFrmGetPswd.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  If Key=#13 Then Begin
    If MustConf Then Begin
      If Edit2.CanFocus Then Edit2.SetFocus ;
    End Else Begin
      OkBtn.Click ;
    End;
  End;
end;

procedure TFrmGetPswd.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  If Key=#13 Then Begin
    OkBtn.Click ;
  End;
end;

End.
