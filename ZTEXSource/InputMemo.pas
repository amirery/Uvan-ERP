unit InputMemo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, fcButton, fcImgBtn, Buttons;

type
  TzypNeoBorderIcons=Array [1..4] of Boolean;

  TFrmInputMemo = class(TForm)
    ImageActiveLeftTop: TImage;
    ImageDeactiveLeftTop: TImage;
    ImageActiveTop: TImage;
    ImageDeactiveTop: TImage;
    ImageActiveRightTop: TImage;
    ImageDeactiveRightTop: TImage;
    ImageLeft: TImage;
    ImageRight: TImage;
    ImageLeftBottom: TImage;
    ImageRightBottom: TImage;
    ImageBottom: TImage;
    MainPanel: TPanel;
    ImageIcon: TImage;
    ImageMin: TImage;
    ImageMax: TImage;
    ImageNormal: TImage;
    ImageClose: TImage;
    LabelCaption: TLabel;
    ImgHelp: TImage;
    Memo1: TMemo;
    SBtnOK: TSpeedButton;
    SBtnCancel: TSpeedButton;
    procedure FormCreate(Sender: TObject);

    procedure SetCanResize(value:Boolean);
    function  GetcanResize:Boolean;
    procedure SetBorderIcons;
    procedure ImageCloseClick(Sender: TObject);
    procedure ImageMinClick(Sender: TObject);
    procedure ImageIconDblClick(Sender: TObject);
    procedure ImageMaxClick(Sender: TObject);
    procedure ImageNormalClick(Sender: TObject);
    procedure ImageActiveTopMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ImageActiveTopMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure ImageActiveTopMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SBtnOKClick(Sender: TObject);
    procedure SBtnCancelClick(Sender: TObject);

  private
    { Private declarations }
    FP,FOldP:TPoint;
    FDetax,FDetaY:Integer;
    FCanResize,FisDown:Boolean;
    FzypNeoBorderIcons:TZypNeoBorderIcons;

  public
    { Public declarations }
    procedure WndProc(var Msg:TMessage);override;
    procedure WMNCHitTest(var Msg:TWMNCHitTest);message WM_NCHITTEST;

  end;

function ZGetMemoValue(Var RValue:string;OldValue:string='';FormCaption:String=''):Boolean;//得到Memo字段的值


var
  FrmInputMemo: TFrmInputMemo;

implementation

{$R *.DFM}
const
  cIconTop=6;

function ZGetMemoValue(Var RValue:string;OldValue:string='';FormCaption:String=''):Boolean;//得到Memo字段的值
var InputMemoDlg:TFrmInputMemo;
    R:string;
begin
   R:=OldValue;
   Result:=False;
   InputMemoDlg:=TFrmInputMemo.Create(nil);
   try
      with InputMemoDlg do begin
         if FormCaption<>'' then
         LabelCaption.Caption:=FormCaption;
         Memo1.Text:=R;
         if ShowModal=mrOk then begin
            Result:=True;
            R:=Memo1.Text;
            RValue:=R;
         end;
      end;
   finally
      InputMemoDlg.Free;
   end;
end;


procedure TFrmInputMemo.WndProc(var Msg:TMessage);
begin
inherited WndProc(Msg);

if Msg.Msg=WM_ACTIVATE then
  begin
  MainPanel.Visible := True ;
  case Msg.WParamLo of
    WA_ACTIVE,WA_CLICKACTIVE:
      begin
        ImageActiveLeftTop.Visible := True ;
        ImageActiveTop.Visible := True ;
        ImageActiveRightTop.Visible := True ;
        ImageDeactiveLeftTop.Visible := False ;
        ImageDeactiveTop.Visible := False ;
        ImageDeactiveRightTop.Visible := False ;
      end;
    WA_INACTIVE:
      begin
        ImageActiveLeftTop.Visible := False ;
        ImageActiveTop.Visible := False ;
        ImageActiveRightTop.Visible := False ;
        ImageDeactiveLeftTop.Visible := True ;
        ImageDeactiveTop.Visible := True ;
        ImageDeactiveRightTop.Visible := True ;
      end;
    end;
  end;
end;

procedure TFrmInputMemo.WMNCHitTest(var Msg:TWMNCHitTest);
var
  pt:TPoint;
begin
  if (GetCanReSize=False) or (WindowState<>wsNormal) then begin
    inherited;
    exit;
  end;
  pt:=Point(Msg.xPos,Msg.yPos);
  pt:=ScreenToClient(pt);
  if (pt.x<5) and (pt.y<5) then Msg.Result:=htTopLeft
  else if (pt.x>width-5) and (pt.y<5) then Msg.Result:=htTopRight
  else if (pt.x>width-5) and (pt.y>height-5) then Msg.Result:=htBottomRight
  else if (pt.x<5) and (pt.y>height-5) then Msg.Result:=htBottomLeft
  else if (pt.x<5) then Msg.Result:=htLeft
  else if (pt.y<5) then Msg.Result:=htTop
  else if (pt.x>width-5) then Msg.Result:=htRight
  else if (pt.y>height-5) then Msg.Result:=htBottom
  else inherited;
end;

procedure TFrmInputMemo.SetCanResize(value:Boolean);
begin
  if FCanResize<>value then FCanResize:=value;
end;

function TFrmInputMemo.GetcanResize;
begin
  Result:=FCanResize;
end;

procedure TFrmInputMemo.SetBorderIcons;
Var
  SetRight:Integer;
begin
  FzypNeoBorderIcons[1] := biSystemMenu in BorderIcons ;
  ImageIcon.Visible:= FzypNeoBorderIcons[1];
  ImageIcon.Enabled:= FzypNeoBorderIcons[1];
  ImageIcon.Top := cIconTop ;
  ImageIcon.Left := 6 ;
  FzypNeoBorderIcons[2]:= biMaximize in BorderIcons ;
  FzypNeoBorderIcons[3]:= biMinimize in BorderIcons ;
  FzypNeoBorderIcons[4]:= biHelp in BorderIcons ;

  ImageClose.Visible:=FzypNeoBorderIcons[1];
  ImageClose.Enabled:=FzypNeoBorderIcons[1];
  ImageMax.Visible:=FzypNeoBorderIcons[2];
  ImageMax.Enabled:=FzypNeoBorderIcons[2];
  ImageMin.Visible:=FzypNeoBorderIcons[3];
  ImageMin.Enabled:=FzypNeoBorderIcons[3];
  ImgHelp.Visible :=FzypNeoBorderIcons[4];
  ImgHelp.Enabled :=FzypNeoBorderIcons[4];

  SetRight:=Width ;
  With ImageClose Do Begin
    If Visible Then Begin
      Left := SetRight - Width -6 ;
      Top := cIconTop ;
      SetRight := SetRight - Width-2 ;
    End;
  End;
  With ImageMax Do Begin
    If Visible Then Begin
      Left := SetRight - Width -2 ;
      Top := cIconTop ;
      SetRight := SetRight - Width-2 ;
    End;
  End;
  With ImageMin Do Begin
    If Visible Then Begin
      Left := SetRight - Width -2 ;
      Top := cIconTop ;
    End;
  End;
  With ImgHelp Do Begin
    If Visible Then Begin
      Left := SetRight - Width -2 ;
      Top := cIconTop ;
    End;
  End;
End;

procedure TFrmInputMemo.FormCreate(Sender: TObject);
begin
  Color:=TColor($00CFCFCF);
  MainPanel.Color:=TColor($00CFCFCF);

  LabelCaption.Visible := Trim(Caption)<>'';
  LabelCaption.Caption := Self.Caption ;
  LabelCaption.Left := ImageActiveLeftTop.Width - 20 ;
  LabelCaption.Top := 10 ;
  Width := ImageLeft.Width + MainPanel.Width + ImageRight.Width ;
  Height := ImageActiveLeftTop.Height+MainPanel.Height+ ImageBottom.Height ;

  ImageActiveLeftTop.Visible := True ;
  ImageActiveLeftTop.Left :=0 ;
  ImageActiveLeftTop.Top :=0 ;
  ImageDeactiveLeftTop.Visible := False ;
  ImageDeactiveLeftTop.Left := 0 ;
  ImageDeactiveLeftTop.Top := 0 ;

  ImageActiveRightTop.Visible := True ;
  ImageActiveRightTop.Top := 0 ;
  ImageActiveRightTop.Left := Width - ImageActiveRightTop.Width ;
  ImageDeactiveRightTop.Visible := False ;
  ImageDeactiveRightTop.Top := 0 ;
  ImageDeactiveRightTop.Left := ImageActiveRightTop.Left ;

  ImageActiveTop.Visible := True ;
  ImageActiveTop.Left := ImageActiveLeftTop.Left + ImageActiveLeftTop.Width ;
  ImageActiveTop.Top := 0 ;
  ImageActiveTop.Width := Width - ImageActiveLeftTop.Width -ImageActiveRightTop.Width ;
  ImageDeactiveTop.Visible := False ;
  ImageDeactiveTop.Left := ImageDeactiveLeftTop.Left +ImageDeactiveLeftTop.Width  ;
  ImageDeactiveTop.Top := 0 ;
  ImageDeactiveTop.Width := Width - ImageDeactiveLeftTop.Width - ImageDeactiveRightTop.Width ;

  ImageLeft.Left := 0 ;
  ImageLeft.Height := MainPanel.Height ;
  ImageLeft.Top := ImageActiveLeftTop.Height ;

  ImageRight.Height := MainPanel.Height ;
  ImageRight.Left := Width - ImageRight.Width ;
  ImageRight.Top := ImageActiveRightTop.Height ;

  ImageLeftBottom.Left := 0;
  ImageLeftBottom.Top := Height -ImageLeftBottom.Height ;
  ImageRightBottom.Left := Width - ImageRightBottom.Width ;
  ImageRightBottom.Top := Height -ImageLeftBottom.Height ;
  ImageBottom.Left := ImageLeftBottom.Left+ImageLeftBottom.Width ;
  ImageBottom.Top := ImageLeftBottom.Top ;
  ImageBottom.Width := MainPanel.Width+2 ;
  MainPanel.Left := ImageLeft.Left + ImageLeft.Width ;
  MainPanel.Top := ImageActiveTop.Height ;
  SetBorderIcons;
  MainPanel.Visible := True ;
  MainPanel.BringToFront ;
  Top := (Screen.Height - Height) Div 2 ;
  Left := (Screen.Width - Width) Div 2 ;
end;

procedure TFrmInputMemo.ImageCloseClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmInputMemo.ImageMinClick(Sender: TObject);
begin
  if Application.MainForm=Self then
    Application.Minimize   //Change here!!!
  else
    WindowState:=wsMinimized;
end;

procedure TFrmInputMemo.ImageIconDblClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmInputMemo.ImageMaxClick(Sender: TObject);
begin
  WindowState:=wsMaximized;
end;

procedure TFrmInputMemo.ImageNormalClick(Sender: TObject);
begin
  WindowState:=wsNormal;
end;

procedure TFrmInputMemo.ImageActiveTopMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crHandPoint ;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crHandPoint ;
  End;
  FisDown:=True;
  GetCursorPos(FOldP);
end;

procedure TFrmInputMemo.ImageActiveTopMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if not FisDown then exit;
  GetCursorPos(Fp);
  FDetaX:=Fp.x-Foldp.x;
  FDetaY:=FP.y-FOldP.y;
  SetBounds(Left+FDetaX,Top+FDetaY,Width,Height);
  GetCursorPos(FOldP);
end;

procedure TFrmInputMemo.ImageActiveTopMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FisDown:=false;
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crDefault ;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crDefault ;
  End;
end;

procedure TFrmInputMemo.SBtnOKClick(Sender: TObject);
begin
  Self.ModalResult:=mrOk;
end;

procedure TFrmInputMemo.SBtnCancelClick(Sender: TObject);
begin
  Self.ModalResult:=mrCancel;
end;

end.
