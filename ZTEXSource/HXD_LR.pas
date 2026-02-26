Unit HXD_LR;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, fcButton, fcImgBtn, Buttons, Db, ADODB, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxGraphics;

Type
  TzypNeoBorderIcons = Array[1..4] Of Boolean;

  TFrmHXD_LR = Class(TForm)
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
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Image1: TImage;
    Bevel1: TBevel;
    Label3: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label4: TLabel;
    TTBox: TcxComboBox;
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
    Procedure BitBtn1Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure Edit1Change(Sender: TObject);

  Private
    { Private declarations }
    FP, FOldP: TPoint;
    FDetax, FDetaY: Integer;
    FCanResize, FisDown: Boolean;
    FzypNeoBorderIcons: TZypNeoBorderIcons;

    MaxHXD: String;

    Function GetMaxHXDNo: String; //得到最大核销单号

  Public
    { Public declarations }
    Procedure WndProc(Var Msg: TMessage); Override;
    Procedure WMNCHitTest(Var Msg: TWMNCHitTest); Message WM_NCHITTEST;

  End;

Var
  FrmHXD_LR: TFrmHXD_LR;

Implementation

Uses Sv_Data, MyPublic, Values;

{$R *.DFM}
Const
  cIconTop = 6;

Procedure TFrmHXD_LR.WndProc(Var Msg: TMessage);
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

Procedure TFrmHXD_LR.WMNCHitTest(Var Msg: TWMNCHitTest);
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

Procedure TFrmHXD_LR.SetCanResize(value: Boolean);
Begin
  If FCanResize <> value Then FCanResize := value;
End;

Function TFrmHXD_LR.GetcanResize;
Begin
  Result := FCanResize;
End;

Procedure TFrmHXD_LR.SetBorderIcons;
Var
  SetRight: Integer;
Begin
  FzypNeoBorderIcons[1] := biSystemMenu In BorderIcons;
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

Procedure TFrmHXD_LR.FormCreate(Sender: TObject);
Begin
  Bevel1.Align := alClient;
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

Procedure TFrmHXD_LR.ImageCloseClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHXD_LR.ImageMinClick(Sender: TObject);
Begin
  If Application.MainForm = Self Then
    Application.Minimize //Change here!!!
  Else
    WindowState := wsMinimized;
End;

Procedure TFrmHXD_LR.ImageIconDblClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHXD_LR.ImageMaxClick(Sender: TObject);
Begin
  WindowState := wsMaximized;
End;

Procedure TFrmHXD_LR.ImageNormalClick(Sender: TObject);
Begin
  WindowState := wsNormal;
End;

Procedure TFrmHXD_LR.ImageActiveTopMouseDown(Sender: TObject;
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

Procedure TFrmHXD_LR.ImageActiveTopMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  If Not FisDown Then exit;
  GetCursorPos(Fp);
  FDetaX := Fp.x - Foldp.x;
  FDetaY := FP.y - FOldP.y;
  SetBounds(Left + FDetaX, Top + FDetaY, Width, Height);
  GetCursorPos(FOldP);
End;

Procedure TFrmHXD_LR.ImageActiveTopMouseUp(Sender: TObject;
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

Procedure TFrmHXD_LR.BitBtn1Click(Sender: TObject);
Var
  sTT, E1, E2, tt,DLeft: String;
  i: integer;
  Haved: Boolean;
  NoList: TStrings;
  Idx:Integer;
  StB,stE:String;
  Qry:TAdoQuery;
Begin
  sTT := Trim(TTBox.Text);
  if sTT='' then begin
    Showmessage('错误!请选择抬头.');
    Exit;
  end;
  E1 := UpperCase(Trim(Edit1.Text));
  E2 := UpperCase(Trim(Edit2.Text));
  If E2 <> '' Then Begin
    If E2 < E1 Then Begin
      Showmessage('错误!终止单号应该大于起始单号.');
      Exit;
    End;
  End;

  If E2 = '' Then Edit2.text := E1;
  If Length(E1)<>Length(E2) Then Begin
    Showmessage('错误!起终止单号长度不一致.');
      Exit;
  End;
  Idx:=1;
  For i:=1 to Length(E1) Do Begin
    If E1[i]<>E2[i] Then Begin
      Idx:=i-1;
      Break;
    End;
  End;
  If Idx in [0..5] Then Begin
    ShowMessage('起终止号码空间太大,请缩小!');
    Exit;
  End;
  DLeft:=Copy(E1,1,Idx);
  StB:=Copy(E1,Idx+1,Length(E1));
  StE:=Copy(E2,Idx+1,Length(E2));

  Try
    Nolist := TStringList.Create;
    FreshComboBox(NoList, '核销单', '核销单号');
    Haved := False;
    For i := StrToIntDef(Stb,1) To StrToIntDef(StE,9) Do Begin
      tt := LeftWith0(i, Length(Stb));
      If Nolist.IndexOf(DLeft+tt) > -1 Then Begin
        Haved := True;
        Break;
      End;
    End;

    If Haved Then Begin
      Showmessage('不能领用! 单号[' + DLeft+tt + ']已经被领用。');
      Edit1.Text := MaxHXD;
      Exit;
    End;

    NoList.Free;
  Except
    Showmessage('数据格式错误!');
    Edit1.Text := MaxHXD;
    exit;
  End;

  Qry:=TAdoQuery.Create(Self);
  Try
    With Qry Do Begin
      Connection := SvData.ADOC ;
      LockType := ltBatchOptimistic ;
      SQL.Text := 'Select * From 核销单';
      SQL.Add('Where ID<0');
      Open ;
      For i := StrToIntDef(StB,1) To StrToIntDef(StE,9) Do Begin
        Append;
        FieldByName('抬头简称').AsString := sTT;
        FieldByName('核销单号').Asstring := DLeft+LeftWith0(i, Length(StB));
        FieldByName('买入日期').AsDateTime := CxDateEdit1.Date ;
        FieldByName('买入人').Asstring := PUserName ;
        FieldByName('使用情况').AsBoolean := False;
        FieldByName('是否退回').AsBoolean := False;
        FieldByName('是否核销').AsBoolean := False;
        FieldByName('是否退税').AsBoolean := False;
        Post;
      End;
      Try
        If State in [dsInsert,dsEdit] Then Post;
        SvData.Adoc.BeginTrans;
        Qry.UpdateBatch;
        SvData.Adoc.CommitTrans;
        Qry.Close;
        MaxHXD := GetMaxHXDNo;
        Edit1.Text := MaxHXD;
      Except
        SvData.Adoc.RollbackTrans;
        Raise;
      End;
    End;
  Finally
    Qry.Free ;
  End;

End;

Function TFrmHXD_LR.GetMaxHXDNo: String; //得到最大核销单号
Var
  MaxNo, No, DLeft: String;
  i,Idx:integer;
  Qry:TAdoQuery;
Begin
  Qry:=TAdoQuery.Create(Self);
  MaxNo := '0';
  Try
    With Qry Do Begin
      Connection := SvData.ADOC ;
      LockType := ltBatchOptimistic ;
      SQL.Text := 'Select Max(核销单号) As 最大核销单号 From 核销单';
      Open;
      MaxNO:=Trim(FieldByName('最大核销单号').AsString);
      Close;
    End;
    If MaxNo='' Then MaxNo:='0';
    Result:=MaxNo;
    Idx:=Length(MaxNO) ;
    For i:=Length(MaxNO) Downto 1 Do Begin
      If (Word(MaxNo[i]) in [Word('0')..Word('9')]) Then Begin
        Idx:=i;
      End Else
        Break;
    End;
    If Idx=Length(MaxNO) Then Exit;
    DLeft:=Copy(MaxNO,1,Idx);
    No:=Copy(MaxNO,Idx+1,Length(MaxNO));
    MaxNO:=DLeft+LeftWith0(StrToIntDef(No,1)+1,Length(No));
    Result := MaxNo;
  Finally
    Qry.Free ;
  End;
End;

Procedure TFrmHXD_LR.FormShow(Sender: TObject);
Begin
  MaxHXD := GetMaxHXDNo;
  Edit1.Text := MaxHXD;
  Edit2.Text := Edit1.text;
  CxDateEdit1.Date := Date ;
  FreshComboBox(TTBox.Properties.Items,'公司名称','简称');
End;

Procedure TFrmHXD_LR.Edit1Change(Sender: TObject);
Begin
  Edit2.Text := Edit1.Text;
End;

End.

