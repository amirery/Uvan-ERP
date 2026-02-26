unit Waitforupdate;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, PgtMeter, ComCtrls;

type
  TFrmWaitforupdate = class(TForm)
    PgtMeter1: TPgtMeter;
    lbl1: TLabel;
    pb1: TProgressBar;
    tmr1: TTimer;
    procedure FormDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tmr1Timer(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FMaxNum:Integer;
    procedure SetMaxNum(Value:Integer);
  public
    { Public declarations }
    property MaxNum:Integer read FMaxNum write SetMaxNum;
  end;

var
  FrmWaitforupdate: TFrmWaitforupdate;

procedure WaitUpdate(MaxSecond:Integer=100); //默认等待100秒，双击可以关闭

implementation

{$R *.dfm}

procedure WaitUpdate(MaxSecond:Integer=100); //默认等待100秒
begin
  FrmWaitforupdate := TFrmWaitforupdate.Create(nil);
  FrmWaitforupdate.ShowModal;
  FrmWaitforupdate.Free;
end;

procedure TFrmWaitforupdate.FormCreate(Sender: TObject);
begin
  PgtMeter1.Value := 0;
  pb1.Position := 0;
  tmr1.Tag := 0;
  tmr1.Enabled := True;
end;

procedure TFrmWaitforupdate.FormDblClick(Sender: TObject);
begin
  Close;
end;


procedure TFrmWaitforupdate.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 27 then  begin
    Close;
  end;
end;

procedure TFrmWaitforupdate.SetMaxNum(Value: Integer);
begin
  PgtMeter1.Max := Value;
  pb1.Max := Value;
  if FMaxNum=Value then Exit;
  FMaxNum:=Value;
end;

procedure TFrmWaitforupdate.tmr1Timer(Sender: TObject);
begin
  PgtMeter1.Value := PgtMeter1.Value + 1;
  pb1.Position := pb1.Position + 1;
  if (tmr1.Tag mod 2)=0 then
    lbl1.Font.Color := clBlue
  else
    lbl1.Font.Color := clGreen;
  PgtMeter1.Update;
  pb1.Update;
  lbl1.Update;
  tmr1.Tag := tmr1.Tag + 1;
  if tmr1.Tag > MaxNum then begin
    Close;
  end;
end;

end.
