unit uProgress;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls;

type
  TFrmZProgress = class(TForm)
    ProgressBar: TProgressBar;
    BtnCancel: TButton;
    lblState: TLabel;
    lblProgress: TLabel;
    Timer: TTimer;
    procedure BtnCancelClick(Sender: TObject);
    procedure FormDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ShowState(sState:String);//ÏÔÊ¾×´Ì¬

  end;

var
  FrmZProgress: TFrmZProgress;

implementation

{$R *.dfm}

procedure TFrmZProgress.ShowState(sState:String);//ÏÔÊ¾×´Ì¬
begin
   lblState.Caption:=sState;
   lblState.Update;
end;

procedure TFrmZProgress.BtnCancelClick(Sender: TObject);
begin
   Timer.Enabled:=False;
   Close;
end;

procedure TFrmZProgress.FormDblClick(Sender: TObject);
begin
//  Timer1.Enabled:=True;
end;



procedure TFrmZProgress.FormShow(Sender: TObject);
begin
  //Timer.Enabled:=True;
end;

procedure TFrmZProgress.TimerTimer(Sender: TObject);
begin
   if ProgressBar.Position=100 then ProgressBar.Position:=0;
   ProgressBar.Position:=ProgressBar.Position+1;
end;

end.
