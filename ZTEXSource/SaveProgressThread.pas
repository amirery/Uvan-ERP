unit SaveProgressThread;

interface

Uses
  Windows, Forms, Classes, Graphics, ExtCtrls,
  SysUtils, Sv_Data, Dialogs, ComCtrls, Messages,
  DB,ADODB, StdCtrls;

Type
  TSaveProessThread = Class(TThread)
  Private
    PBar:TProgressBar;
    FForm:TForm;
    procedure CreateStausForm;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  Protected
    Procedure execute; Override;
  Public
    Constructor Create; Virtual;
    procedure DoTerminate; override;
  End;

var
  EndSaveProssThread:Boolean;  //结束保存进度线程

implementation

procedure TSaveProessThread.DoTerminate;
begin
//  if Assigned(FForm) then FForm.Free;
end;

procedure TSaveProessThread.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  EndSaveProssThread:=True;    //结束保存进度线程
end;

procedure TSaveProessThread.CreateStausForm;
begin
  FForm:=TForm.Create(nil);
  with FForm do begin
    Name:='FForm';
    Caption:='正在保存数据';
    Height:=108;
    Width:=271;
    BorderIcons:=[biSystemMenu];
    Position:=poScreenCenter;
    OnCloseQuery:=FormCloseQuery;
     with TLabel.Create(FForm) do begin
      Parent:=FForm;
      Caption:='正在保存数据,请稍候...';
      Left:=1;
      Top:=8;
      AutoSize:=True;
      Width:=FForm.Width;
      Visible:=True;
    end;
 end;
  PBar:=TProgressBar.Create(FForm);
  with PBar do begin
    Parent:=FForm;
    Top:=30;
    Left:=0;
    Width:=FForm.Width;
    Height:=11;
    Max:=100;
    Position:=0;
    Visible:=True;
  end;
  FForm.Show;
end;

Constructor TSaveProessThread.Create;
begin
  EndSaveProssThread:=False;
  FreeOnTerminate := True;
  Inherited Create(False);
end;

Procedure TSaveProessThread.Execute;
begin
  try
    CreateStausForm;
    while True do begin
      if EndSaveProssThread then Break;
      if PBar.Position>=99 then PBar.Position:=0;
      PBar.Position:=PBar.Position+1;
      PBar.Update;
      Sleep(100);
    end;
  finally
    FreeAndNil(FForm);
  end;
end;


end.
