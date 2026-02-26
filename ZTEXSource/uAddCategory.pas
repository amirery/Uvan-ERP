Unit uAddCategory;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, MyEdit;

Type
  TFrmAddCategory = Class(TForm)
    Label1: TLabel;
    Edit1: TMyEdit;
    Label2: TLabel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    Memo1: TMemo;
    Label3: TLabel;
    BoxBH: TMyEdit;
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    PPath:string;
  End;

Var
  FrmAddCategory: TFrmAddCategory;

Function ShowAddCategory(ParentPath: String = ''; AOwner: TComponent = Nil; OldName: String = ''): String;

Implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

Function ShowAddCategory(ParentPath: String = ''; AOwner: TComponent = Nil; OldName: String = ''): String;
Var
  FrmNewCategory: TFrmAddCategory;
Begin
  Result := '';
  FrmNewCategory := TFrmAddCategory.Create(AOwner);
  Try
    With FrmNewCategory Do Begin
      PPath := StringReplace(ParentPath,'上级目录:','',[]);
      Edit1.Text := OldName;
      Memo1.lines.Text := trim(ParentPath);
      If ShowModal = mrOk Then
        Result := Trim(Edit1.Text)+'|'+trim(BoxBH.Text);
    End;
  Finally
    FrmNewCategory.Free;
  End;
End;

procedure TFrmAddCategory.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  If Key='\' Then Key:=#0;
end;

procedure TFrmAddCategory.FormShow(Sender: TObject);
var
  sBH:string;
begin
  if (PPath='') or (PPath='<顶级目录>') then begin
    sBH := GetNextMaxNo('产品类别','类别编号','',1);
  end else begin
    sBH := GetNextMaxNo('产品类别','类别编号','',2);
  end;
  BoxBH.Text := sBH;
end;

procedure TFrmAddCategory.Edit1Change(Sender: TObject);
begin
  OkBtn.Enabled := Trim(Edit1.Text)<>'';
end;

End.

