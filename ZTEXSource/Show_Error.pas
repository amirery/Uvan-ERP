unit Show_Error;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, dxGDIPlusClasses, StdCtrls, Buttons;

type
  TFrmShowErr = class(TForm)
    ImgErr: TImage;
    Bevel1: TBevel;
    LblErr: TStaticText;
    OKBtn: TBitBtn;
    CloseTimer: TTimer;
    procedure FormShow(Sender: TObject);
    procedure CloseTimerTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    AErrMsg:string;
    Err: Exception;
    WaitTime:Integer;
  end;

var
  FrmShowErr: TFrmShowErr;

Function ShowError(E: Exception;aWaitTime:Integer=9):Boolean; overload;  //显示错误,如果错误已经显示,不再显示
function ShowError(ExpisOK:Boolean;ErrMsg:string):Boolean;  overload;
function ShowError(ErrMsg:string):Boolean;  overload;

implementation

uses
  Sv_Data;

{$R *.dfm}

Function FindErrForm(E: Exception): TForm; //寻找显示错误的窗体
Var
  i: Integer;
Begin
  Result := Nil;
  For i := 0 To Screen.FormCount - 1 Do Begin
    If Screen.Forms[i].ClassType = TFrmShowErr Then Begin
      if Screen.Forms[i].Visible then begin
        Result := Screen.Forms[i];
        Break;
      end;
    End;
  End;
End;

Function ShowError(E: Exception;aWaitTime:Integer):Boolean; overload; //显示错误,如果错误已经显示,不再显示
begin
  if FindErrForm(E)<>nil then Exit;
  FrmShowErr := TFrmShowErr.Create(Application.MainForm);
  FrmShowErr.Err := E ;
  FrmShowErr.WaitTime := aWaitTime;
  FrmShowErr.AErrMsg := E.Message;
  Result := FrmShowErr.ShowModal=mrOk;
  FrmShowErr.Free;
end;

function ShowError(ExpisOK:Boolean;ErrMsg:string):Boolean;  overload;
begin
  Result := False;
  if ExpisOK=True then begin
    Result := True;
    raise Exception.Create(ErrMsg);
//    Result := MessageDlg(ErrMsg,mtError,[mbOK],0)=mrOk;
  end;
end;

function ShowError(ErrMsg:string):Boolean;  overload;
begin
  Result := MessageDlg(ErrMsg,mtError,[mbOK],0)=mrOk;
end;

procedure TFrmShowErr.CloseTimerTimer(Sender: TObject);
begin
  CloseTimer.Tag := CloseTimer.Tag -1 ;
  if CloseTimer.Tag<0 then ModalResult := mrCancel;
  OKBtn.Caption := Format('确认(&%d)',[CloseTimer.Tag]);
end;

procedure TFrmShowErr.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(SvData) and Assigned(SvData.ADOC) then begin
    if Pos('连接失败',AErrMsg)>0 then begin
      try
        SvData.ADOC.Close;
        SvData.ADOC.Connected := False;
        SvData.ADOC.Connected := True;
      finally
      end;
    end;
  end;
end;

procedure TFrmShowErr.FormShow(Sender: TObject);
begin
  if Assigned(Err) then begin
    LblErr.Caption := Err.Message;
  end;
  if WaitTime>0 then begin
    CloseTimer.Tag := WaitTime;
    CloseTimer.Enabled := True;
  end;
end;

end.
