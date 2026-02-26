unit Show_Progress;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, DB, ADODB ;

type
  TFrmProgress = class(TForm)
    BtnCancel: TBitBtn;
    ProgressBar1: TProgressBar;
    Label1: TLabel;
    procedure BtnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

Procedure ShowProgress(Caption: String; Position, MaxPosition: Integer); //显示进度窗口
Procedure FreeProgress; //释放进度窗口

var
  FrmProgress: TFrmProgress;
  ErrorBreak:Boolean=False ;

implementation

uses Sv_Data, Values ;

{$R *.DFM}

Procedure ShowProgress(Caption: String; Position, MaxPosition: Integer); //显示进度窗口
Begin
  If Not Assigned(FrmProgress) Then
    FrmProgress := TFrmProgress.Create(Application);
  If Trim(Caption) <> '' Then
    FrmProgress.Label1.Caption := Caption;
  If MaxPosition <> 0 Then
    FrmProgress.ProgressBar1.Max := MaxPosition;
  FrmProgress.ProgressBar1.Position := Position;
  If Not FrmProgress.Visible Then
  Begin
    FrmProgress.Show;
    FrmProgress.Update;
  End;
  Application.ProcessMessages;
End;

Procedure FreeProgress; //释放进度窗口
Begin
  If Assigned(FrmProgress) Then
  Begin
    FrmProgress.Close;
  End;
  FrmProgress := Nil;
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
