unit Btn_Set;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, AutoPnl, CheckLst;

type
  TFrmBtnSet = class(TForm)
    ChkBox: TCheckListBox;
    AutoPanel1: TAutoPanel;
    OkBtn: TBitBtn;
    NoBtn: TBitBtn;
    procedure OkBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    ABtn:String;
  end;

Function GetBtn(Var Btn:String):Boolean;

var
  FrmBtnSet: TFrmBtnSet;

implementation

uses Values;


{$R *.dfm}

Function GetBtn(Var Btn:String):Boolean;
Begin
  Result:=False;
  FrmBtnSet:=TFrmBtnSet.Create(Application);
  FrmBtnSet.ABtn := Btn ;
  If FrmBtnSet.ShowModal = MrOk Then Begin
    Btn:=Trim(FrmBtnSet.ABtn);
    Result:=True;
  End;
  FrmBtnSet.Free ;
End;

procedure TFrmBtnSet.FormShow(Sender: TObject);
Var
  i,Idx:Integer;
begin
  aBtn:=Trim(UpperCase(aBtn));
  For i:=0 to High(BtnQx) DO Begin
    Idx:=ChkBox.Items.Add(BtnQx[i]);
    ChkBox.Checked[Idx]:=Pos(';'+UpperCase(BtnQx[i])+';',aBtn)>0;
  End;
end;

procedure TFrmBtnSet.OkBtnClick(Sender: TObject);
Var
  i,Idx:Integer;
begin
  aBtn:=';';
  For i:=0 To ChkBox.Items.Count-1 Do Begin
    If (ChkBox.Checked[i]) And (i<=High(BtnQx)) Then Begin
      aBtn:=aBtn+BtnQx[i]+';';
    End;
  End;
  ModalResult := MrOk ;
end;

end.
