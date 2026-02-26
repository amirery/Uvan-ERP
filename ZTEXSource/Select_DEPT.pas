Unit Select_DEPT;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, CheckLst, DB, ADODB;

Type
  TFrmSelectDept = Class(TForm)
    chkboxDept: TCheckListBox;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    adqtemp: TADOQuery;
    Procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    VType: Integer;
    OldSelect: String;
  End;

Function SelectDept(AOwner: TComponent = Nil; OldDept: String = ''; AType: Integer = 0): String;

Var
  FrmSelectDept: TFrmSelectDept;

Implementation

Uses Sv_Data;

{$R *.dfm}

Function SelectDept(AOwner: TComponent = Nil; OldDept: String = ''; AType: Integer = 0): String;
Var
  NewForm: TFrmSelectDept;
  R: String;
  i: integer;
Begin
  R := '';
  NewForm := TFrmSelectDept.Create(AOwner);
  Try
    With NewForm Do Begin
      vType := Atype;
      OldSelect := OldDept;
      If ShowModal = mrOk Then Begin
        R := ';';
        For i := 0 To chkboxDept.Items.Count - 1 Do
          If chkboxDept.Checked[i] Then
            R := R + chkboxDept.Items[i] + ';';
      End;
    End;
  Finally
    NewForm.Free;
  End;
  Result := R;
End;

Procedure TFrmSelectDept.FormShow(Sender: TObject);
Var
  i: integer;
Begin
  chkboxDept.items.Clear;
  With adqtemp Do Begin
    If Active Then Close;
    SQL.Clear ;
    If VType = 0 Then Begin
      SQL.Text := 'Select Distinct 部门名称 from 部门表 order by 部门名称';
    End Else Begin
      SQL.Text := 'Select Distinct 姓名 from 用户表 order by 姓名';
    End;
    Open;
    While Not eof Do Begin
      chkboxDept.items.Add(trim(Fields[0].Asstring));
      next;
    End;
  End;
  If OldSelect = '' Then
    exit;
  For i := 0 To chkboxDept.Items.Count - 1 Do
    If Pos(';' + chkboxDept.Items[i] + ';', OldSelect) > 0 Then
      chkboxDept.Checked[i] := True;
End;

End.

