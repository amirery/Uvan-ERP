unit QueryThread;

interface

Uses
  Windows, Forms, Classes, Graphics, ExtCtrls, Buttons,
  SysUtils, Sv_Data, Dialogs, ComCtrls, Messages,
  DB,ADODB, AutoPnl;

type
  TQryNotifyEvent = procedure(Sender: TObject;QryisOk:Boolean) of object;

Type
  TQryThread = Class(TThread)
  Private
    FOnTerminate:TQryNotifyEvent;
    MsgPnl: TAutoPanel;
    PBar: TProgressBar;
    Qry:TADOQuery;
    OpenIT:Boolean;
    procedure CallTerminate;
  Protected
    Procedure execute; Override;
  Public
    Constructor Create(aQry:TADOQuery;aMsgPnl: TAutoPanel;aPBar: TProgressBar;aOpenIt:Boolean=False;aOnTerminate:TQryNotifyEvent=nil); Virtual;
    procedure DoTerminate; override;
  End;

procedure OpenQryThread(aQry:TADOQuery;aMsgPnl: TAutoPanel;aPBar: TProgressBar;aOpenIt:Boolean=False;aOnTerminate:TQryNotifyEvent=nil);

var
  QryisOK:Boolean;

implementation

uses TimeThread;

procedure OpenQryThread(aQry:TADOQuery;aMsgPnl: TAutoPanel;aPBar: TProgressBar;aOpenIt:Boolean=False;aOnTerminate:TQryNotifyEvent=nil);
begin
  with TQryThread.Create(aQry,aMsgPnl,aPBar,aOpenIt,aOnTerminate) do begin

  end;
end;

procedure TQryThread.CallTerminate;
begin
  if Assigned(FOnTerminate) then FOnTerminate(Self,QryisOK);
end;

procedure TQryThread.DoTerminate;
begin
  Synchronize(CallTerminate);
end;

Constructor TQryThread.Create(aQry:TADOQuery;aMsgPnl: TAutoPanel;aPBar: TProgressBar;aOpenIt:Boolean=False;aOnTerminate:TQryNotifyEvent=nil);
begin
  QryisOK:=False;
  Qry:=aQry;
  MsgPnl:=aMsgPnl;
  PBar:=aPBar;
  OpenIT:=aOpenIt;
  FOnTerminate:=aOnTerminate;
  FreeOnTerminate := True;
  Inherited Create(False);
end;

Procedure TQryThread.Execute;
begin
  try
    if Assigned(MsgPnl) then begin
      if MsgPnl.Visible=False then begin
        MsgPnl.ShowPnlCenter;
      end;
    end;
    if Assigned(Qry) then begin
      try
        if OpenIT then begin
          Qry.Open;
        end else begin
          Qry.ExecSQL;
        end;
        QryisOK:=True;
      except
      end;
    end;
  finally
    EndTimeThread:=True;
    Sleep(50);
  end;
end;

end.
