unit ExportProgress;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Excel97, OleServer,DB, ADODB, Excel2000 ;

type
  TFrmProgress = class(TForm)
    BtnCancel: TBitBtn;
    ProgressBar1: TProgressBar;
    ExcelApp: TExcelApplication;
    ExcelSheet: TExcelWorksheet;
    ExcelBook: TExcelWorkbook;
    Label1: TLabel;
    procedure BtnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

Procedure ShowProgress(Msg:String);
Procedure CloseProgress;

var
  FrmProgress: TFrmProgress;
  ErrorBreak:Boolean=False ;

implementation

uses Sv_Data, Values ;

{$R *.DFM}


Procedure ShowProgress(Msg:String);
Begin
  If Not Assigned(FrmProgress) Then Begin
     FrmProgress:=TFrmProgress.Create(Application);
//     FrmProgress.adoQry.Free ;
     FrmProgress.Caption := '信息';
     FrmProgress.BtnCancel.Caption :='取消';
     FrmProgress.ProgressBar1.Visible := False ;
     FrmProgress.Show;
     FrmProgress.Update ;
  End;
  If Msg<>'' Then
    FrmProgress.Label1.Caption := Msg ;
  Application.ProcessMessages ;
End;

Procedure CloseProgress;
Begin
  If Assigned(FrmProgress) Then Begin
    FrmProgress.Free ;
  End;
  FrmProgress := Nil ;

End;

procedure TFrmProgress.BtnCancelClick(Sender: TObject);
begin
  ErrorBreak:=True ;
  BtnCancel.Tag:=1;
  Hide ;
end;

procedure TFrmProgress.FormShow(Sender: TObject);
begin
  with Self do
      SetWindowPos(Handle,
                   HWND_TOPMOST,
                   Left,
                   Top,
                   Width,
                   Height,
                   SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);

end;


End.
