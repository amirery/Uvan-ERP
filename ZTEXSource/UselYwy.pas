unit UselYwy;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit;

type
  TFrmSelYwy = class(TForm)
    Label1: TLabel;
    Memo1: TMemo;
    Label2: TLabel;
    NewYwyBox: TcxComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

Function SelYwy(OldYwy:String=''):String;   //选择业务员

var
  FrmSelYwy: TFrmSelYwy;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function SelYwy(OldYwy:String=''):String;   //选择业务员
begin
  Result:='';
  With TFrmSelYwy.Create(Application) Do Begin
    Memo1.Text := OldYwy;
    If ShowModal=MrOk Then Begin
      Result:=Trim(NewYwyBox.Text);
    End;
    Free;
  End;
End;

procedure TFrmSelYwy.FormShow(Sender: TObject);
begin
  FreshComboBox(NewYwyBox.Properties.Items, '用户表', '姓名');
end;

procedure TFrmSelYwy.BitBtn1Click(Sender: TObject);
begin
  If NewYwyBox.ItemIndex=-1 Then Begin
    ShowMessage('请先选择业务员名称');
    Exit;
  End;
  ModalResult:=MrOk;
end;

end.
