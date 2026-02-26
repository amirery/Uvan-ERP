Unit uAboutBox;

Interface

Uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, Pgt_controls, PgtPanel;

Type
  TAboutBox = Class(TForm)
    Panel1: TPanel;
    ProgramIcon: TImage;
    ProductName: TLabel;
    Version: TLabel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Edit1: TEdit;
    Label4: TLabel;
    Edit2: TEdit;
    Label5: TLabel;
    PgtPanel1: TPgtPanel;
    Copyright: TLabel;
    Comments: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    OKButton: TButton;
    Label1: TLabel;
    Label6: TLabel;
    SetBtn: TButton;
    Procedure FormShow(Sender: TObject);
    Procedure PgtPanel1CaptionClick(Sender: TObject);
    Procedure PgtPanel1Rollup(Sender: TObject);
    procedure SetBtnClick(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Var
  AboutBox: TAboutBox;

Implementation

Uses MyPublic, SetSys, Values;

{$R *.dfm}

Procedure TAboutBox.FormShow(Sender: TObject);
Var
  f: integer;
  fd: TDatetime;
  s: String;
Begin
  SetBtn.Enabled := IsAdmin ;
  SetBtn.Visible := IsAdmin ;
  PgtPanel1.Rolled := True;
  VerSion.Caption := GetAppVer(Application.ExeName);
  Edit1.Text := Application.ExeName;
  f := FileOpen(Application.ExeName, fmOpenRead);
  fd := FileDateToDateTime(FileGetDate(f));
  FileClose(f);
  s := FormatDateTime('yyyy"Äê"mm"ÔÂ"dd"ÈÕ "hh":"mm":"ss', fd);
  Edit2.Text := s;
End;

Procedure TAboutBox.PgtPanel1CaptionClick(Sender: TObject);
Begin
  PgtPanel1.Rolled := Not PgtPanel1.Rolled;
End;

Procedure TAboutBox.PgtPanel1Rollup(Sender: TObject);
Begin
  If PgtPanel1.Rolled Then
    Height := 212
  Else
    Height := 212 + 115 - 22;
End;

procedure TAboutBox.SetBtnClick(Sender: TObject);
begin
  FrmSet:=TFrmSet.Create(Application);
  FrmSet.ShowModal ;
  FrmSet.Free ;
end;

End.
