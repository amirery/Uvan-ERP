unit CngCpName;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, MyEdit;

type
  TFrmCngCpName = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Edit1: TEdit;
    Edit2: TMyEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure Edit2Click(Sender: TObject);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCngCpName: TFrmCngCpName;

implementation

{$R *.DFM}

procedure TFrmCngCpName.Edit2Click(Sender: TObject);
begin
  If Edit2.SelLength =0 Then Edit2.SelectAll ;
end;

procedure TFrmCngCpName.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  Case Word(Key) Of
    Word(''''),
    Word('\'):Key:=#0;
  End;
end;

end.
