unit Show_DBMemo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, AutoPnl;

type
  TFrmShowMemo = class(TForm)
    Memo1: TMemo;
    AutoPanel1: TAutoPanel;
    BitBtn1: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

Procedure ShowMemo(MemoTxt:String='';Memo:TMemo=Nil);

var
  FrmShowMemo: TFrmShowMemo;

implementation

{$R *.dfm}

Procedure ShowMemo(MemoTxt:String='';Memo:TMemo=Nil);
Begin
  FrmShowMemo:=TFrmShowMemo.Create(Application);
  FrmShowMemo.Memo1.Text := MemoTxt ;
  If Assigned(Memo) Then
    FrmShowMemo.Memo1.Lines.Assign(Memo.Lines);
  FrmShowMemo.ShowModal ;
  FrmShowMemo.Free ;
End;

end.
