unit Move_Rec;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxSpinEdit, Buttons;

type
  TFrmMoveRec = class(TForm)
    Label1: TLabel;
    LineLbl: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ToBox: TcxSpinEdit;
    Label4: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

Function GetMoveTOLine(CurLine:Integer;MaxRow:Integer=-1;typ:Integer=-1):Integer;  //获取要移动至的行号

var
  FrmMoveRec: TFrmMoveRec;

implementation

{$R *.dfm}

Function GetMoveTOLine(CurLine:Integer;MaxRow:Integer=-1;Typ:Integer=-1):Integer;  //获取要移动至的行号
begin
  Result:=-9999;
  With TFrmMoveRec.Create(Application) Do begin
    LineLbl.Caption := IntToStr(CurLine);
    ToBox.Properties.MaxValue := 0 ;
    If MaxRow<>-1 Then ToBox.Properties.MaxValue := MaxRow;
    ToBox.Value := CurLine+typ ;
    If ShowModal=MrOK Then begin
      Result:=ToBox.Value ;
    End;
    Free;
  End;
End;

end.
