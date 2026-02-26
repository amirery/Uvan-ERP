unit TimeThread;

interface

Uses
  Windows, Forms, Classes, Graphics, ExtCtrls, Buttons,
  SysUtils, Sv_Data, Dialogs, ComCtrls, Messages, AutoPnl;


Type
  TTimeThread = Class(TThread)
  Private
    PBar: TProgressBar;
  Protected
    Procedure execute; Override;
  Public
    Constructor Create(aPBar: TProgressBar); Virtual;
  End;

procedure OpenTimeThread(aPBar: TProgressBar);

var
  EndTimeThread:Boolean;   //终止时间计算器

implementation

procedure OpenTimeThread(aPBar: TProgressBar);
begin
  with TTimeThread.Create(aPBar) do begin
  
  end;
end;

Constructor TTimeThread.Create(aPBar: TProgressBar);
begin
  EndTimeThread:=False;   //终止时间计算器
  PBar:=aPBar;
  FreeOnTerminate := True;
  Inherited Create(False);
end;

Procedure TTimeThread.Execute;
var
  DelNo:string;
begin
  try
    if Assigned(PBar) then begin
      PBar.Position:=0;
      PBar.Max:=100;
      while EndTimeThread=False do begin
        if PBar.Position<100 then begin
          PBar.Position:=PBar.Position+1;
        end else begin
          PBar.Position:=0;
        end;
        if PBar.Visible and (Assigned(PBar.Parent) and PBar.Parent.Visible) then begin
          PBar.Update;
        end;
        Sleep(10);
      end;
    end;
  except
  end;
end;

end.
