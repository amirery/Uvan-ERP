unit uProgressForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, ComCtrls;

type
  RunWay=(rwFree,rwWaiting,rwProgress);
  TProgressForm = class(TForm)
    ProgressBar1: TProgressBar;
    BtnCancel: TBitBtn;
    Timer1: TTimer;
    Label1: TLabel;
    procedure BtnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
    PWay:RunWay;
  end;

  function CreateProgressFrom(Aowner:TComponent=nil;RunWay:integer=0):TProgressForm;
  function SetProgress(PForm:TProgressForm;i:integer):Boolean;

var
  ProgressForm: TProgressForm;

implementation

{$R *.dfm}

function CreateProgressFrom(Aowner:TComponent=nil;RunWay:integer=0):TProgressForm;
var Form:TProgressForm;
begin
   Result:=nil;
   Form:=TProgressForm.Create(Aowner);
   Form.PWay:=RunWay;
   Form.Show;
   Result:=Form;
end;

function SetProgress(PForm:TProgressForm;i:integer):Boolean;
begin
   Result:=False;
   if Assigned(PForm) then exit;
   with PForm do begin
      ProgressBar1.Position:=i;
      Label1.Caption:='½ø¶È:' + inttostr(ProgressBar1.Position div ProgressBar1.Max)+'%';
   end;
   Result:=True;
end;



procedure TProgressForm.BtnCancelClick(Sender: TObject);
begin
   Timer1.Enabled:=False;
   close;
end;

procedure TProgressForm.FormCreate(Sender: TObject);
begin
   PWay:=rwWaiting;
end;

procedure TProgressForm.Timer1Timer(Sender: TObject);
begin
   ProgressBar1.Position:=ProgressBar1.Position+1;
   if  ProgressBar1.Position>=ProgressBar1.Max then begin
       ProgressBar1.Position:=0;
   end;
end;

procedure TProgressForm.FormShow(Sender: TObject);
begin
  case PWay of
    rwWaiting:begin
      Label1.Caption:='ÇëµÈ´ý';
      Timer1.Enabled:=true;
      ProgressBar1.Max:=30;
    end;
    rwProgress:begin

    end;
    rwfree:   ;
  end;
end;

end.
