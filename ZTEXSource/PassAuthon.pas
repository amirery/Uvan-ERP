unit PassAuthon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, StdCtrls, AutoGrpBox, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMemo, cxLabel, Buttons, DB, ADODB;

type
  TFrmPassAuthon = class(TFrmBase)
    MsgMemo: TcxMemo;
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    BoxName: TcxTextEdit;
    LblDbl: TcxLabel;
    Label2: TLabel;
    BoxPass: TcxTextEdit;
    cxLabel2: TcxLabel;
    btn1: TBitBtn;
    btn2: TBitBtn;
    procedure BoxNameDblClick(Sender: TObject);
    procedure LblDblClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
    FNameKey:string;
    NameKeyUsers:string;  //有NameKey权限的手户列表;分隔
    procedure SetNameKey(const Value:string);
    procedure GetNameKeyUsers;  //获取列表
  public
    { Public declarations }
    property NameKey:string read FNameKey Write SetNameKey;     //姓名列表KEY，不是NameKey就是用户名
  end;

var
  FrmPassAuthon: TFrmPassAuthon;

function GetPassAuthon(vNameKey,vMsg:string):Boolean;    //获取主管身份认证是否通过

implementation

uses
  Sv_Data, MyPublic, Values, Sel_Tbl;

{$R *.dfm}

function GetPassAuthon(vNameKey,vMsg:string):Boolean;    //获取主管身份认证是否通过
begin
  FrmPassAuthon := TFrmPassAuthon.Create(Application.MainForm);
  FrmPassAuthon.NameKey := vNameKey;
  FrmPassAuthon.MsgMemo.Text := vMsg;
  Result := FrmPassAuthon.ShowModal=mrOk;   //mrOK,mrRetry,mrCancel
  FrmPassAuthon.Free;
end;

{ TFrmPassAuthon }

procedure TFrmPassAuthon.BoxNameDblClick(Sender: TObject);
begin
  inherited;
  if LblDbl.Visible then LblDbl.OnClick(LblDbl);
end;

procedure TFrmPassAuthon.btn1Click(Sender: TObject);
var
  sName,sPass:string;
begin
  inherited;
  sName:=Trim(BoxName.Text);
  sPass:=Trim(BoxPass.Text);
  if sName='' then Exit;
  if sPass='' then begin
    MessageError('主管密码不能为空!');
    Exit;
  end;
  if PassWordIsValid(sName,sPass)=True then begin  //检查用户对应的密码是否正确有效
    ModalResult := mrOk;
  end else begin
    MessageError(Format('输入的密码与[%s]的密码不匹配!',[sName]));
  end;
end;

procedure TFrmPassAuthon.GetNameKeyUsers;  //获取列表
var
  Qry:TAdoQuery;
  sName,ERt,DRt:string;
begin
  NameKeyUsers:=';';
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'Select 姓名,菜单权限 From 用户表 ORDER BY 姓名';
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sName := GetSS(Qry,'姓名');
      ERt := GetSS(Qry,'菜单权限');
      DRt := DeCode(Ert);
      if HasRight(NameKey,Drt)=True then begin
        NameKeyUsers := NameKeyUsers+sName+';';
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmPassAuthon.LblDblClick(Sender: TObject);
var
  sName,sCond:string;
begin
  inherited;
  if FldValueExist('用户表','姓名',FNameKey)=False then Begin
    if NameKeyUsers='' then GetNameKeyUsers;  //获取列表
    sCond := 'CHARINDEX(姓名,'+addYH(NameKeyUsers)+')>0';
    sName := SelTbl('用户表','姓名',sCond,'','部门名称,编号,姓名');
    if sName<>'' then begin
      BoxName.Text := sName;
    end;
  end;
end;

procedure TFrmPassAuthon.SetNameKey(const Value: string);
var
  sName:string;
begin
  if FNameKey=Value then Exit;
  FNameKey := Value;
  if FNameKey<>'' then begin
    if FldValueExist('用户表','姓名',FNameKey)=True then Begin
      LblDbl.Visible := False;
      BoxName.Text := FNameKey;
    End else begin
      LblDbl.Visible := True;
      if NameKeyUsers='' then GetNameKeyUsers;  //获取列表
      SetStrToList(NameKeyUsers,DSQL,';');
      if DSQL.Count=0 then DSQL.Add('<未设置主管>');
      sName := DSQL.Strings[0];
      BoxName.Text := sName;
    end;
  end;
end;

end.
