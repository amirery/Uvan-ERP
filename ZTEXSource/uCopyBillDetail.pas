Unit uCopyBillDetail;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, fcButton, fcImgBtn, Buttons;

Type
  TzypNeoBorderIcons = Array[1..4] Of Boolean;

  TFrmCopyBillDetail = Class(TForm)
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
    Label1: TLabel;
    Label2: TLabel;
    DesBox: TComboBox;
    SCopyBtn: TBitBtn;
    BitBtn2: TBitBtn;
    CheckBox1: TCheckBox;
    SouBox: TComboBox;
    Procedure FormCreate(Sender: TObject);

    Procedure SetCanResize(value: Boolean);
    Function GetcanResize: Boolean;
    Procedure SetBorderIcons;
    Procedure ImageCloseClick(Sender: TObject);
    Procedure ImageMinClick(Sender: TObject);
    Procedure ImageIconDblClick(Sender: TObject);
    Procedure ImageMaxClick(Sender: TObject);
    Procedure ImageNormalClick(Sender: TObject);
    Procedure ImageActiveTopMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure ImageActiveTopMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    Procedure ImageActiveTopMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    procedure SouBoxChange(Sender: TObject);
    procedure SCopyBtnClick(Sender: TObject);
    procedure DesBoxChange(Sender: TObject);

  Private
    { Private declarations }
    FP, FOldP: TPoint;
    FDetax, FDetaY: Integer;
    FCanResize, FisDown: Boolean;
    FzypNeoBorderIcons: TZypNeoBorderIcons;

  Public
    { Public declarations }
    Procedure WndProc(Var Msg: TMessage); Override;
    Procedure WMNCHitTest(Var Msg: TWMNCHitTest); Message WM_NCHITTEST;
    Procedure InitForm;

  End;

Var
  FrmCopyBillDetail: TFrmCopyBillDetail;

Implementation

{$R *.DFM}
Const
  cIconTop = 6;

Procedure TFrmCopyBillDetail.WndProc(Var Msg: TMessage);
Begin
  Inherited WndProc(Msg);

  If Msg.Msg = WM_ACTIVATE Then Begin
    MainPanel.Visible := True;
    Case Msg.WParamLo Of
      WA_ACTIVE, WA_CLICKACTIVE: Begin
          ImageActiveLeftTop.Visible := True;
          ImageActiveTop.Visible := True;
          ImageActiveRightTop.Visible := True;
          ImageDeactiveLeftTop.Visible := False;
          ImageDeactiveTop.Visible := False;
          ImageDeactiveRightTop.Visible := False;
        End;
      WA_INACTIVE: Begin
          ImageActiveLeftTop.Visible := False;
          ImageActiveTop.Visible := False;
          ImageActiveRightTop.Visible := False;
          ImageDeactiveLeftTop.Visible := True;
          ImageDeactiveTop.Visible := True;
          ImageDeactiveRightTop.Visible := True;
        End;
    End;
  End;
End;

Procedure TFrmCopyBillDetail.WMNCHitTest(Var Msg: TWMNCHitTest);
Var
  pt: TPoint;
Begin
  If (GetCanReSize = False) Or (WindowState <> wsNormal) Then Begin
    Inherited;
    exit;
  End;
  pt := Point(Msg.xPos, Msg.yPos);
  pt := ScreenToClient(pt);
  If (pt.x < 5) And (pt.y < 5) Then
    Msg.Result := htTopLeft
  Else
    If (pt.x > width - 5) And (pt.y < 5) Then
    Msg.Result := htTopRight
  Else
    If (pt.x > width - 5) And (pt.y > height - 5) Then
    Msg.Result := htBottomRight
  Else
    If (pt.x < 5) And (pt.y > height - 5) Then
    Msg.Result := htBottomLeft
  Else
    If (pt.x < 5) Then
    Msg.Result := htLeft
  Else
    If (pt.y < 5) Then
    Msg.Result := htTop
  Else
    If (pt.x > width - 5) Then
    Msg.Result := htRight
  Else
    If (pt.y > height - 5) Then
    Msg.Result := htBottom
  Else
    Inherited;
End;

Procedure TFrmCopyBillDetail.SetCanResize(value: Boolean);
Begin
  If FCanResize <> value Then FCanResize := value;
End;

Function TFrmCopyBillDetail.GetcanResize;
Begin
  Result := FCanResize;
End;

Procedure TFrmCopyBillDetail.SetBorderIcons;
Var
  SetRight: Integer;
Begin
  FzypNeoBorderIcons[1] := biSystemMenu In BorderIcons;
  If FormStyle = FsMDIChild Then FzypNeoBorderIcons[1] := True;
  ImageIcon.Visible := FzypNeoBorderIcons[1];
  ImageIcon.Enabled := FzypNeoBorderIcons[1];
  ImageIcon.Top := cIconTop;
  ImageIcon.Left := 6;
  FzypNeoBorderIcons[2] := biMaximize In BorderIcons;
  FzypNeoBorderIcons[3] := biMinimize In BorderIcons;
  FzypNeoBorderIcons[4] := biHelp In BorderIcons;

  ImageClose.Visible := FzypNeoBorderIcons[1];
  ImageClose.Enabled := FzypNeoBorderIcons[1];
  ImageMax.Visible := FzypNeoBorderIcons[2];
  ImageMax.Enabled := FzypNeoBorderIcons[2];
  ImageMin.Visible := FzypNeoBorderIcons[3];
  ImageMin.Enabled := FzypNeoBorderIcons[3];
  ImgHelp.Visible := FzypNeoBorderIcons[4];
  ImgHelp.Enabled := FzypNeoBorderIcons[4];

  SetRight := Width;
  With ImageClose Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 6;
      Top := cIconTop;
      SetRight := SetRight - Width - 2;
    End;
  End;
  With ImageMax Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 2;
      Top := cIconTop;
      SetRight := SetRight - Width - 2;
    End;
  End;
  With ImageMin Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 2;
      Top := cIconTop;
    End;
  End;
  With ImgHelp Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 2;
      Top := cIconTop;
    End;
  End;
End;

Procedure TFrmCopyBillDetail.InitForm;
Begin
  Color := TColor($00CFCFCF);
  MainPanel.Color := TColor($00CFCFCF);

  LabelCaption.Visible := Trim(Caption) <> '';
  LabelCaption.Caption := Self.Caption;
  LabelCaption.Left := ImageActiveLeftTop.Width - 20;
  LabelCaption.Top := 10;
  Width := ImageLeft.Width + MainPanel.Width + ImageRight.Width;
  Height := ImageActiveLeftTop.Height + MainPanel.Height + ImageBottom.Height;

  ImageActiveLeftTop.Visible := True;
  ImageActiveLeftTop.Left := 0;
  ImageActiveLeftTop.Top := 0;
  ImageDeactiveLeftTop.Visible := False;
  ImageDeactiveLeftTop.Left := 0;
  ImageDeactiveLeftTop.Top := 0;

  ImageActiveRightTop.Visible := True;
  ImageActiveRightTop.Top := 0;
  ImageActiveRightTop.Left := Width - ImageActiveRightTop.Width;
  ImageDeactiveRightTop.Visible := False;
  ImageDeactiveRightTop.Top := 0;
  ImageDeactiveRightTop.Left := ImageActiveRightTop.Left;

  ImageActiveTop.Visible := True;
  ImageActiveTop.Left := ImageActiveLeftTop.Left + ImageActiveLeftTop.Width;
  ImageActiveTop.Top := 0;
  ImageActiveTop.Width := Width - ImageActiveLeftTop.Width - ImageActiveRightTop.Width;
  ImageDeactiveTop.Visible := False;
  ImageDeactiveTop.Left := ImageDeactiveLeftTop.Left + ImageDeactiveLeftTop.Width;
  ImageDeactiveTop.Top := 0;
  ImageDeactiveTop.Width := Width - ImageDeactiveLeftTop.Width - ImageDeactiveRightTop.Width;

  ImageLeft.Left := 0;
  ImageLeft.Height := MainPanel.Height;
  ImageLeft.Top := ImageActiveLeftTop.Height;

  ImageRight.Height := MainPanel.Height;
  ImageRight.Left := Width - ImageRight.Width;
  ImageRight.Top := ImageActiveRightTop.Height;

  ImageLeftBottom.Left := 0;
  ImageLeftBottom.Top := Height - ImageLeftBottom.Height;
  ImageRightBottom.Left := Width - ImageRightBottom.Width;
  ImageRightBottom.Top := Height - ImageLeftBottom.Height;
  ImageBottom.Left := ImageLeftBottom.Left + ImageLeftBottom.Width;
  ImageBottom.Top := ImageLeftBottom.Top;
  ImageBottom.Width := MainPanel.Width + 2;
  MainPanel.Left := ImageLeft.Left + ImageLeft.Width;
  MainPanel.Top := ImageActiveTop.Height;
  SetBorderIcons;
  MainPanel.Visible := True;
  MainPanel.BringToFront;
  Top := (Screen.Height - Height) Div 2;
  Left := (Screen.Width - Width) Div 2;
End;

Procedure TFrmCopyBillDetail.ImageCloseClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmCopyBillDetail.ImageMinClick(Sender: TObject);
Begin
  If Application.MainForm = Self Then
    Application.Minimize //Change here!!!
  Else
    WindowState := wsMinimized;
End;

Procedure TFrmCopyBillDetail.ImageIconDblClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmCopyBillDetail.ImageMaxClick(Sender: TObject);
Begin
  WindowState := wsMaximized;
End;

Procedure TFrmCopyBillDetail.ImageNormalClick(Sender: TObject);
Begin
  WindowState := wsNormal;
End;

Procedure TFrmCopyBillDetail.ImageActiveTopMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crHandPoint;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crHandPoint;
  End;
  FisDown := True;
  GetCursorPos(FOldP);
End;

Procedure TFrmCopyBillDetail.ImageActiveTopMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  If Not FisDown Then exit;
  GetCursorPos(Fp);
  FDetaX := Fp.x - Foldp.x;
  FDetaY := FP.y - FOldP.y;
  SetBounds(Left + FDetaX, Top + FDetaY, Width, Height);
  GetCursorPos(FOldP);
End;

Procedure TFrmCopyBillDetail.ImageActiveTopMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  FisDown := false;
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crDefault;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crDefault;
  End;
End;

Procedure TFrmCopyBillDetail.FormCreate(Sender: TObject);
Begin
  InitForm; //初始界面
  SouBox.ItemIndex := 0;
  DesBox.ItemIndex := 1;
End;

Procedure TFrmCopyBillDetail.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMDIChild Then Action := CaFree;
End;

procedure TFrmCopyBillDetail.SouBoxChange(Sender: TObject);
begin
  SCopyBtn.Enabled := (SouBox.ItemIndex <> DesBox.ItemIndex);
end;

procedure TFrmCopyBillDetail.SCopyBtnClick(Sender: TObject);
begin
  If (SouBox.ItemIndex = DesBox.ItemIndex) Then Begin
    ShowMessage('不能自已复制自己的数据!');
    Exit;
  End;
  ModalResult:=MrOk;
end;

procedure TFrmCopyBillDetail.DesBoxChange(Sender: TObject);
begin
  SCopyBtn.Enabled := (SouBox.ItemIndex <> DesBox.ItemIndex);
end;

End.

