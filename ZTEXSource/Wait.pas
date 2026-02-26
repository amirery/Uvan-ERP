Unit Wait;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, ExtCtrls;

Type
  TFrmWait = Class(TForm)
    MsgLbl: TLabel;
    BitBtn1: TBitBtn;
    Pbar: TProgressBar;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormDestroy(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Type
  TWaitThread = Class(TThread)
  Private
    FBar:TProgressBar;
    FLastTick:Cardinal;
    FSpc:Integer;
  Protected
    Procedure Execute; Override;
  Public
    Constructor Create(aBar: TProgressBar); Virtual;
  End;


//Procedure CreateWait; //创建等待窗口
Procedure ShowWait(WaitMsg: String = '');
Procedure FreeWait;

Var
  FrmWait: TFrmWait;
  WaitBreak:Boolean;

Implementation

{$R *.dfm}

Constructor TWaitThread.Create(aBar: TProgressBar);
Begin
  FSpc:=50;
  FLastTick:=GetTickCount-FSpc;
  FBar:=aBar;
  FBar.Position:=0;
  Inherited Create(False);
  FreeOnTerminate := True;
End;

Procedure TWaitThread.Execute;
var
  NowTick:Cardinal;
begin
  while True do begin
    NowTick:=GetTickCount;
    if (NowTick- FLastTick)>FSpc then begin
      FLastTick:=NowTick;
      if (FBar.Position+1)>FBar.Max then begin
        FBar.Position:=1;
      end;
      FBar.Position:=FBar.Position+1;
      FBar.Update;
      Application.ProcessMessages;
      Sleep(FSpc-1);
    end;
    if WaitBreak then Break;
  end;
end;

//Procedure CreateWait; //创建等待窗口
//Begin
//  WaitBreak:=False;
//  If Not Assigned(FrmWait) Then Begin
//    If Assigned(Application.MainForm) Then
//      FrmWait := TFrmWait.Create(Application.MainForm)
//    Else
//      FrmWait := TFrmWait.Create(Application);
//  End;
//  If FrmWait.Visible Then
//    FrmWait.Hide;
//End;

Procedure ShowWait(WaitMsg: String = '');
Begin
  WaitBreak:=False;
  FrmWait := TFrmWait.Create(Application);
  If Trim(WaitMsg) <> '' Then begin
    FrmWait.MsgLbl.Caption := WaitMsg;
  end;
  if FrmWait.Visible=False then begin
    FrmWait.Show;
    FrmWait.BringToFront;
    FrmWait.UpDate;
  end;
  Application.ProcessMessages;
End;

Procedure FreeWait;
Begin
  WaitBreak:=True;
  If Assigned(FrmWait)  Then Begin
    FreeAndNil(FrmWait);
  End;
End;

procedure TFrmWait.FormCreate(Sender: TObject);
begin
  Pbar.Position:=0;
  Pbar.Max:=100;
  with TWaitThread.Create(Pbar) do begin

  end;
end;

procedure TFrmWait.FormDestroy(Sender: TObject);
begin
  FrmWait:=nil;
end;

procedure TFrmWait.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  WaitBreak:=True;
end;

End.

