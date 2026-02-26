unit EditFClient;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, FClientEditFrame, StdCtrls, Buttons;

type
  TFrmEditFClient = class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    FmFClientEdit1: TFmFClientEdit;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    procedure ExitBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEditFClient: TFrmEditFClient;

implementation

{$R *.dfm}

procedure TFrmEditFClient.ExitBtnClick(Sender: TObject);
begin
  Close ;
end;

end.
