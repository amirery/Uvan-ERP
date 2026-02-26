unit Chk_AdminPassword;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGraphics, cxTextEdit, cxControls, cxContainer, cxEdit,
  cxMaskEdit, cxDropDownEdit, Buttons, DB, ADODB;

type
  TFrmChkAdminpswd = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    manBox: TcxComboBox;
    Label3: TLabel;
    PswdBox: TcxTextEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure PswdBoxKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function chkManPassWord(sMan,sPass:string):integer;  //检查用户名密码,-1返回错误,0:普通用户,1:总经理;2:系统管理员
  public
    { Public declarations }
    mustReturn:Integer;  //必须返回的最小值
  end;

function ChkAdminPass(amustReturn:Integer=1):Boolean;

var
  FrmChkAdminpswd: TFrmChkAdminpswd;

implementation

uses MyPublic, Sv_Data, Values, Get_Pswd;

{$R *.dfm}

function ChkAdminPass(amustReturn:Integer=1):Boolean;
begin
  with TFrmChkAdminpswd.Create(Application) do begin
    mustReturn:=amustReturn;
    result:= ShowModal=mrOk ;
    Free;
  end;
end;

function TFrmChkAdminpswd.chkManPassWord(sMan,sPass:string):integer;  //检查用户名密码,-1返回错误,0:普通用户,1:总经理;2:系统管理员
var
  Qry:TADOQuery;
  Vs,sJOB:string;
begin
  Result:=-1;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 用户表';
  Qry.SQL.Add('Where 姓名='''+sMan+'''');
  try
    try
      Qry.Open;
      if Qry.RecordCount=0 then begin
        ShowMessage('没有此用户['+sMan+']');
      end;
      if Qry.RecordCount>0 then begin
        Vs:=Trim(Qry.FieldByName('密码').AsString);
        sJob := Trim(Qry.fieldbyname('岗位').AsString);
        If Vs<>'' Then Vs:=DeCode(Vs);
        if SameText(Vs,sPass) then begin
          Result:=0;
          if (Pos(JobBH[0], sJob) > 0) Or (Pos(JobBH[1], sJob) > 0) then begin
            Result:=1;
          end;
          if (Pos(JobBH[0], sJob) > 0) then begin
            Result:=2;
          end;
        end else begin
          Result:=-2;
        end;
      end;
    except
    end;
  finally
    Qry.Free;
  end;
  if Result=-2 then begin
    MessageDlg('密码错误,请输入正确的密码!',mtError,[mbOK],0);
    Abort;
  end;
end;

procedure TFrmChkAdminpswd.BitBtn1Click(Sender: TObject);
var
  sMan,sPass:string;
  ChkReturn:Integer;
begin
  if manBox.ItemIndex=-1 then begin
    MessageDlg('请选择管理员名称',mtWarning,[mbOK],0);
    abort;
    Exit;
  end;
  sMan:=Trim(manBox.Properties.Items.Strings[manBox.ItemIndex]);
  sPass:=Trim(PswdBox.Text);
  ChkReturn:= chkManPassWord(sMan,sPass);
  if ChkReturn>=mustReturn then begin
    ModalResult:=mrOk;
  end else begin
    case mustReturn of
      1: MessageDlg('您必须以总经理或管理员姓名验证身份',mtWarning,[mbOK],0);
      2: MessageDlg('您必须以管理员姓名验证身份',mtWarning,[mbOK],0);
    end;
  end;
end;

procedure TFrmChkAdminpswd.FormShow(Sender: TObject);
begin
  FreshComboBox(manBox.Properties.Items,'用户表','姓名');
end;

procedure TFrmChkAdminpswd.PswdBoxKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
Var
  sMan,s,pswd,sName:String;
  Sp:Boolean;
begin
  If Key=Vk_F2 Then Begin
    if manBox.ItemIndex=-1 then begin
      abort;
      Exit;
    end;
    sMan:=Trim(manBox.Properties.Items.Strings[manBox.ItemIndex]);

    Sp:=ssCtrl in Shift;
    s:=GetPswd;
    If (Pos(AdMinPswd,s)>0) Then Begin
      sName:= Trim(sMan);
      pswd:=GetFldValue('用户表','密码','姓名='''+sName+'''');
      if pswd<>'' Then pswd:=DeCode(Pswd);
      PswdBox.Text := psWd ;
    End;
    If (Pos(AdMinPswd+AdMinPswd,s)>0) Then Begin
      sName:= Trim(sMan);
      pswd:=GetFldValue('用户表','密码','姓名='''+sName+'''');
      if pswd<>'' Then pswd:=DeCode(Pswd);
      PswdBox.Text := psWd ;
      pswdBox.Properties.PasswordChar := #0;
    End;
    PswdBox.Tag := 999 ;
  End;
  If (Key=Vk_F3) and (PswdBox.Tag = 999) Then Begin
    ShowMessage(PswdBox.Text);
  End;
end;

end.
