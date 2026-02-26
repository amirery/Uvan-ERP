Unit DbMemo;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, AutoPnl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMemo, cxDBEdit, DBCtrls;

Type
  TFrmDbMemo = Class(TForm)
    EditMemo: TcxDBMemo;
    AutoPanel1: TAutoPanel;
    BitBtn1: TBitBtn;
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Procedure ModiDBMemo(SouDbMemo: TObject);

Var
  FrmDbMemo: TFrmDbMemo;

Implementation

{$R *.dfm}

Procedure ModiDBMemo(SouDbMemo: TObject);
Begin
  If (SouDbMemo Is TcxDBMemo) Then Begin
    With TFrmDbMemo.Create(Application) Do Begin
      EditMemo.DataBinding.DataSource := (SouDbMemo As TcxDBMemo).DataBinding.DataSource;
      EditMemo.DataBinding.DataField := (SouDbMemo As TcxDBMemo).DataBinding.DataField;
      EditMemo.Properties.ReadOnly := (SouDbMemo As TcxDBMemo).Properties.ReadOnly;
      EditMemo.Style.Color := (SouDbMemo As TcxDBMemo).Style.Color;
      Caption := '±à¼­±¸×¢  -- ÕýÔÚ±à¼­×Ö¶Î[' + EditMemo.DataBinding.DataField + ']';
      ShowModal;
      Free;
    End;
  End;
  If (SouDbMemo Is TDBMemo) Then Begin
    With TFrmDbMemo.Create(Application) Do Begin
      EditMemo.DataBinding.DataSource := (SouDbMemo As TDBMemo).DataSource;
      EditMemo.DataBinding.DataField := (SouDbMemo As TDBMemo).DataField;
      EditMemo.Properties.ReadOnly := (SouDbMemo As TDBMemo).ReadOnly;
      EditMemo.Style.Color := (SouDbMemo As TDBMemo).Color;
      Caption := '±à¼­±¸×¢  -- ÕýÔÚ±à¼­×Ö¶Î[' + EditMemo.DataBinding.DataField + ']';
      ShowModal;
      Free;
    End;
  End;
End;

End.

