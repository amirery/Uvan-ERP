unit Warn_KPTDZH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TfrmWarnkptzdh = class(TForm)
    grp1: TGroupBox;
    lbl1: TLabel;
    btn1: TBitBtn;
    btn2: TBitBtn;
    btn3: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

function WarnKPTZDHType:Integer;

var
  frmWarnkptzdh: TfrmWarnkptzdh;

implementation

{$R *.dfm}

function WarnKPTZDHType:Integer;
begin
  with TfrmWarnkptzdh.Create(Application) do begin
    Result:=ShowModal;
    Free;
  end;
end;

end.
