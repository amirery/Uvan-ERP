unit UseDlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, Buttons;

type
  TFrmGlg = class(TForm)
    AutoPanel1: TAutoPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    ReInt:Integer;
  end;

Function GetDlgType:Integer;

var
  FrmGlg: TFrmGlg;

implementation

{$R *.dfm}

Function GetDlgType:Integer;
Begin
  FrmGlg:=TFrmGlg.Create(Application);
  FrmGlg.ShowModal ;
  Result:=FrmGlg.ReInt;
  FrmGlg.Free ;
End;

procedure TFrmGlg.FormCreate(Sender: TObject);
begin
  ReInt:=0;
end;

procedure TFrmGlg.BitBtn1Click(Sender: TObject);
begin
  ReInt:=1;
  ModalResult:=MrOk;
end;

procedure TFrmGlg.BitBtn2Click(Sender: TObject);
begin
  ReInt:=2;
  ModalResult:=MrOk;
end;

procedure TFrmGlg.BitBtn3Click(Sender: TObject);
begin
  ReInt:=0;
  ModalResult:=MrCancel;
end;

end.
