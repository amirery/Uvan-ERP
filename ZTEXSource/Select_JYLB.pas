Unit Select_JYLB;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, CheckLst, DB, ADODB;

Type
  TFrmSelectJYLB = Class(TForm)
    chkboxJYLB: TCheckListBox;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    adqtemp: TADOQuery;
    Procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    OldSelect: String;
  End;

Function SelectJYLB(AOwner: TComponent = Nil; OldJYLB: String = ''): String;

Var
  FrmSelectJYLB: TFrmSelectJYLB;

Implementation

Uses Sv_Data;

{$R *.dfm}

Function SelectJYLB(AOwner: TComponent = Nil; OldJYLB: String = ''): String;
Var
  NewForm: TFrmSelectJYLB;
  R: String;
  i: integer;
Begin
  R := '';
  NewForm := TFrmSelectJYLB.Create(AOwner);
  Try
    With NewForm Do Begin
      OldSelect := OldJYLB;
      If ShowModal = mrOk Then Begin
        R := ';';
        For i := 0 To chkboxJYLB.Items.Count - 1 Do
          If chkboxJYLB.Checked[i] Then
            R := R + chkboxJYLB.Items[i] + ';';
      End;
    End;
  Finally
    NewForm.Free;
  End;
  Result := R;
End;

Procedure TFrmSelectJYLB.FormShow(Sender: TObject);
Var
  i: integer;
Begin
  chkboxJYLB.items.Clear;
  With adqtemp Do Begin
    If Active Then Close;
    SQL.Clear ;
    SQL.Text := 'Select Distinct 经营类别 from F_经营类别 order by 经营类别';
    Open;
    While Not eof Do Begin
      chkboxJYLB.items.Add(trim(Fields[0].Asstring));
      next;
    End;
  End;
  If OldSelect = '' Then
    exit;
  For i := 0 To chkboxJYLB.Items.Count - 1 Do
    If Pos(';' + chkboxJYLB.Items[i] + ';', OldSelect) > 0 Then
      chkboxJYLB.Checked[i] := True;
End;

End.

