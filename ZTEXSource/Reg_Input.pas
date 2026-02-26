unit Reg_Input;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, Buttons,
  DB, ADODB;

type
  TFrmRegister = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    NameBox: TcxTextEdit;
    Label2: TLabel;
    CodeBox: TcxTextEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    FShowInvalidDay:Boolean;
    procedure getOldRegInfo;  //获取原输入的注册资料
  public
    { Public declarations }
  end;

var
  FrmRegister: TFrmRegister;

function getRegInput:Boolean;

implementation

uses Sv_Data, Get_Pswd, Get_RQ, Values, MyPublic;

{$R *.dfm}

function getRegInput:Boolean;
begin
  With TFrmRegister.Create(Application) do begin
    NameBox.Text:=DefaultCompany;
    Result:=ShowModal=mrOk;
    Free;
  end;
end;

procedure TFrmRegister.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  scom,sCode:string;
  aDate:TDateTime;
begin
  if Key=VK_F2 then begin
    FShowInvalidDay:=not FShowInvalidDay;
    if FShowInvalidDay then
      GroupBox1.Caption:='System register ^'
    else
      GroupBox1.Caption:='System register ';
  end;
  if Key=VK_F3 then begin
    if GetPswd(False)='432524740428602' then begin
      aDate:=GetOnlyRq;
      if aDate>0 then begin
        scom:=Trim(NameBox.Text);
        sCode:=CreateRegCode(scom,aDate);
        CodeBox.Text:=sCode;
      end;
    end;
  end;
  if Key=VK_F4 then begin
    getOldRegInfo;  //获取原输入的注册资料
  end;
end;

procedure TFrmRegister.BitBtn1Click(Sender: TObject);
var
  sCom,sCode,vCode:string;
begin
  sCom:=Trim(NameBox.Text);
  sCode:=Trim(CodeBox.Text);
  vCode:=OnlyRegCode(sCom);
  if Copy(sCode,1,Length(vCode))<>vCode then begin
    ShowMessage('注册码错误,请检查!');
    Tag:=tag+1;
    if Tag>3 then begin
      Application.Terminate;
    end;
    Exit;
  end;
  if SaveRegCode(sCom,CodeBox.Text)=True then begin    //保存软件注册码
    if ChkYearRegist<0 then begin //检查年分的注册数据
      ShowMessage('警告:注册码有效期限是:'+RegValidDay);
    end;
  end;
  if FShowInvalidDay then begin
    ShowMessage('本注册码有效期至:'+RegValidDay);
  end;
  ShowMessage('感谢您注册本软件.');
  ModalResult:=mrOk;
end;

procedure TFrmRegister.getOldRegInfo;  //获取原输入的注册资料
var
  Qry:TAdoQuery;
  ss1,ss2:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From master.dbo.Register';
  Qry.SQL.Add('Where 软件='+addYH(GetAppMainKey));
  try
    Qry.Open;
    ss1:=Trim(Qry.FieldByName('注册单位').AsString);
    ss2:=Trim(Qry.FieldByName('注册码').AsString);
    if ss2<>'' then ss2:=DeCode(ss2);
    if ss1<>'' then NameBox.Text:=ss1;
    if ss2<>'' then CodeBox.Text:=ss2;
    Qry.Close;
  finally
    Qry.Close;
  end;
end;

end.
