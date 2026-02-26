unit Gw_Set;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, AutoPnl, CheckLst;

type
  TFrmGwSet = class(TForm)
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
    AGw:String;
  end;

Function GetGw(Var Gw:String):Boolean;

var
  FrmGwSet: TFrmGwSet;

implementation

uses Values;

{$R *.dfm}

Function GetGw(Var Gw:String):Boolean;
Begin
  Result:=False;
  FrmGwSet:=TFrmGwSet.Create(Application);
  FrmGwSet.AGw := Gw ;
  If FrmGwSet.ShowModal = MrOk Then Begin
    Gw:=Trim(FrmGwSet.AGw);
    Result:=True;
  End;
  FrmGwSet.Free ;
End;

procedure TFrmGwSet.FormShow(Sender: TObject);
Var
  i,Idx:Integer;
begin
  aGw:=Trim(UpperCase(aGw));
  For i:=0 to High(JobMc) DO Begin
    Idx:=ChkBox.Items.Add(JobMc[i]);
    ChkBox.Checked[Idx]:=Pos(UpperCase(JobBh[i]),aGw)>0;
  End;
end;

procedure TFrmGwSet.OkBtnClick(Sender: TObject);
Var
  i,Idx:Integer;
begin
  aGw:='';
  For i:=0 To ChkBox.Items.Count-1 Do Begin
    If (ChkBox.Checked[i]) And (i<=High(JobBh)) Then Begin
      If aGw<>'' Then aGw:=aGw+',';
      aGw:=aGw+JobBh[i];
    End;
  End;
  ModalResult := MrOk ;
end;

end.
