unit ReadMe;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls;

type
  TFrmReadMe = class(TForm)
    ReadBox: TRichEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmReadMe: TFrmReadMe;

implementation

{$R *.dfm}

procedure TFrmReadMe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then Action := CaFree ;
end;

procedure TFrmReadMe.FormShow(Sender: TObject);
Var
  ReadFile:String;
begin
  ReadFile:=ExtractFilePath(Application.ExeName);
  ReadFile:=ReadFile+'×ÔÊöÎÄ¼þ.txt';
  ReadBox.Lines.LoadFromFile(ReadFile);
end;

end.
