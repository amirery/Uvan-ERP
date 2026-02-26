unit MyDialog;

interface


Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Consts, BleepInt, Menus, StdCtrls, Buttons, mmSystem ;

Type
  TMsgForm = class(TForm)
    procedure Timer1Timer(Sender: TObject); 
  private
    { Private declarations }
  public
    { Public declarations }
    OldCaption:String;
    FWaitTime:Integer;    //当前已经等待的时间
    FWaitTotal:Integer;   //总共可以待的时间
  end;

  Procedure MsgSound(WaveFile:String='');   //播放声音文件

    //自定义对话框
  Function CreateMsgDlg(const Msg: string; DlgType: TMsgDlgType;
    Buttons: TMsgDlgButtons;WaitTime:Integer=9): TMsgForm;
  Procedure MyShowMsg(Msg:String;WaitTime:Integer=9);  //显示对话框
  Function MyMsgDlg(const Msg: string; DlgType: TMsgDlgType=MtWarning;
    Buttons: TMsgDlgButtons=[MbYes,MbCancel];WaitTime:Integer=0): Integer;
  Function LoadBtnCaption(BtnType:TMsgDlgBtn):String;
  Function LoadDlgCaption(DlgType:TmsgDlgType):String;
  //自定义对话框

  function MyInputQuery(const ACaption, APrompt: string;
  var Value: string): Boolean;


implementation

{ Begin Of Message dialog -> }

function Max(I, J: Integer): Integer;
begin
  if I > J then Result := I else Result := J;
end;


function GetAveCharSize(Canvas: TCanvas): TPoint;
var
  I: Integer;
  Buffer: array[0..51] of Char;
begin
  for I := 0 to 25 do Buffer[I] := Chr(I + Ord('A'));
  for I := 0 to 25 do Buffer[I + 26] := Chr(I + Ord('a'));
  GetTextExtentPoint(Canvas.Handle, Buffer, 52, TSize(Result));
  Result.X := Result.X div 52;
end;

var
  Captions: array[TMsgDlgType] of Pointer = (@SMsgDlgWarning, @SMsgDlgError,
    @SMsgDlgInformation, @SMsgDlgConfirm, nil);
  IconIDs: array[TMsgDlgType] of PChar = (IDI_EXCLAMATION, IDI_HAND,
    IDI_ASTERISK, IDI_QUESTION, nil);
  ButtonNames: array[TMsgDlgBtn] of string = (
    'Yes', 'No', 'OK', 'Cancel', 'Abort', 'Retry', 'Ignore', 'All', 'NoToAll',
    'YesToAll', 'Help');
  ButtonCaptions: array[TMsgDlgBtn] of Pointer = (
    @SMsgDlgYes, @SMsgDlgNo, @SMsgDlgOK, @SMsgDlgCancel, @SMsgDlgAbort,
    @SMsgDlgRetry, @SMsgDlgIgnore, @SMsgDlgAll, @SMsgDlgNoToAll, @SMsgDlgYesToAll,
    @SMsgDlgHelp);
  ModalResults: array[TMsgDlgBtn] of Integer = (
    mrYes, mrNo, mrOk, mrCancel, mrAbort, mrRetry, mrIgnore, mrAll, mrNoToAll,
    mrYesToAll, 0);


var
  ButtonWidths : array[TMsgDlgBtn] of integer;  // initialized to zero

Function LoadDlgCaption(DlgType:TmsgDlgType):String;
Begin
  Case DlgType Of
    mtWarning: Result:='警告';
    mtError: Result:='错误';
    mtInformation: Result:='信息';
    mtConfirmation: Result:='确认';
    mtCustom: Result:='系统信息';
    Else  Result:='系统信息';
  end;
End;

Function LoadBtnCaption(BtnType:TMsgDlgBtn):String;
Begin
   Case BtnType Of
     mbYes: Result:='是(&Y)';
     mbNo: Result:='否(&N)';
     mbOK: Result:='确认(&O)';
     mbCancel: Result:='取消(&C)';
     mbAbort: Result:='中止(&A)';
     mbRetry: Result:='重试(&R)';
     mbIgnore: Result:='忽略(&I)';
     mbAll: Result:='全部';
     mbNoToAll: Result:='全部否';
     mbYesToAll: Result:='全部是';
     mbHelp: Result:='帮助(&H)';
   Else  Result:='确认(&O)';
   End;
End;

procedure TMsgForm.Timer1Timer(Sender: TObject);
Begin
  FWaitTime:=FWaitTime+1; ;    //当前已经等待的时间
  If FWaitTime>FWaitTotal Then Close ;
  If OldCaption='' Then OldCaption:=Caption ;
  Caption := OldCaption +'   [在'+Inttostr(FWaitTotal-FWaitTime+1)+'秒后自动关闭]';
  Application.ProcessMessages ;
  Refresh ;
End;


Function CreateMsgDlg(const Msg: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons;WaitTime:Integer): TMsgForm;
const
  mcHorzMargin = 8;
  mcVertMargin = 8;
  mcHorzSpacing = 10;
  mcVertSpacing = 10;
  mcButtonWidth = 50;
  mcButtonHeight = 14;
  mcButtonSpacing = 4;
var
  DialogUnits: TPoint;
  HorzMargin, VertMargin, HorzSpacing, VertSpacing, ButtonWidth,
  ButtonHeight, ButtonSpacing, ButtonCount, ButtonGroupWidth,
  IconTextWidth, IconTextHeight, X, ALeft: Integer;
  B, DefaultButton, CancelButton: TMsgDlgBtn;
  IconID: PChar;
  TextRect: TRect;
begin
  Result := TMsgForm.CreateNew(Application);
  with Result do
  begin
    Font.Name :='宋体';
    Font.Size := 9 ;
    BiDiMode := Application.BiDiMode;
    BorderStyle := bsDialog;
    Canvas.Font := Font;
    DialogUnits := GetAveCharSize(Canvas);
    HorzMargin := MulDiv(mcHorzMargin, DialogUnits.X, 4);
    VertMargin := MulDiv(mcVertMargin, DialogUnits.Y, 8);
    HorzSpacing := MulDiv(mcHorzSpacing, DialogUnits.X, 4);
    VertSpacing := MulDiv(mcVertSpacing, DialogUnits.Y, 8);
    ButtonWidth := MulDiv(mcButtonWidth, DialogUnits.X, 4);

    If WaitTime>0 Then Begin
      With TTimer.Create(Result) Do Begin
        FWaitTime := 1 ;
        FWaitTotal := WaitTime ;
        Interval := 1000 ;
        OnTimer := Timer1Timer ;
        Enabled := True ;
      End;
    End;

    for B := Low(TMsgDlgBtn) to High(TMsgDlgBtn) do
    begin
      if B in Buttons then
      begin
        if ButtonWidths[B] = 0 then
        begin
          TextRect := Rect(0,0,0,0);
          Windows.DrawText( canvas.handle,
            PChar(LoadResString(ButtonCaptions[B])), -1,
            TextRect, DT_CALCRECT or DT_LEFT or DT_SINGLELINE or
            DrawTextBiDiModeFlagsReadingOnly);
          with TextRect do ButtonWidths[B] := Right - Left + 8;
        end;
        if ButtonWidths[B] > ButtonWidth then
          ButtonWidth := ButtonWidths[B];
      end;
    end;
    ButtonHeight := MulDiv(mcButtonHeight, DialogUnits.Y, 8);
    ButtonSpacing := MulDiv(mcButtonSpacing, DialogUnits.X, 4);
    SetRect(TextRect, 0, 0, Screen.Width div 2, 0);
    DrawText(Canvas.Handle, PChar(Msg), Length(Msg)+1, TextRect,
      DT_EXPANDTABS or DT_CALCRECT or DT_WORDBREAK or
      DrawTextBiDiModeFlagsReadingOnly);
    IconID := IconIDs[DlgType];
    IconTextWidth := TextRect.Right;
    IconTextHeight := TextRect.Bottom;
    if IconID <> nil then
    begin
      Inc(IconTextWidth, 32 + HorzSpacing);
      if IconTextHeight < 32 then IconTextHeight := 32;
    end;
    ButtonCount := 0;
    for B := Low(TMsgDlgBtn) to High(TMsgDlgBtn) do
      if B in Buttons then Inc(ButtonCount);
    ButtonGroupWidth := 0;
    if ButtonCount <> 0 then
      ButtonGroupWidth := ButtonWidth * ButtonCount +
        ButtonSpacing * (ButtonCount - 1);
    ClientWidth := Max(IconTextWidth, ButtonGroupWidth) + HorzMargin * 2;
    ClientHeight := IconTextHeight + ButtonHeight + VertSpacing +
      VertMargin * 2;
    Left := (Screen.Width div 2) - (Width div 2);
    Top := (Screen.Height div 2) - (Height div 2);
    if DlgType <> mtCustom then
      Caption := LoadDlgCaption(DlgType) else
      Caption := '信息';  //Application.Title;
    if IconID <> nil then
      with TImage.Create(Result) do
      begin
        Name := 'Image';
        Parent := Result;
        Picture.Icon.Handle := LoadIcon(0, IconID);
        SetBounds(HorzMargin, VertMargin, 32, 32);
      end;
    with TLabel.Create(Result) do
    begin
      Name := 'Message';
      Parent := Result;
      WordWrap := True;
      Caption := Msg;
      BoundsRect := TextRect;
      BiDiMode := Result.BiDiMode;
      ALeft := IconTextWidth - TextRect.Right + HorzMargin;
      if UseRightToLeftAlignment then
        ALeft := Result.ClientWidth - ALeft - Width;
      SetBounds(ALeft, VertMargin,
        TextRect.Right, TextRect.Bottom);
    end;
    if mbOk in Buttons then DefaultButton := mbOk else
      if mbYes in Buttons then DefaultButton := mbYes else
        DefaultButton := mbRetry;
    if mbCancel in Buttons then CancelButton := mbCancel else
      if mbNo in Buttons then CancelButton := mbNo else
        CancelButton := mbOk;
    X := (ClientWidth - ButtonGroupWidth) div 2;
    for B := Low(TMsgDlgBtn) to High(TMsgDlgBtn) do
      if B in Buttons then
        with TButton.Create(Result) do
        begin
          Name := ButtonNames[B];
          Parent := Result;
          Cursor := crHandPoint ;
          Caption := LoadBtnCaption(B);
          ModalResult := ModalResults[B];
          if B = DefaultButton then Default := True;
          if B = CancelButton then Cancel := True;
          SetBounds(X, IconTextHeight + VertMargin + VertSpacing,
            ButtonWidth, ButtonHeight);
          Inc(X, ButtonWidth + ButtonSpacing);
        end;
  end;
end;

Procedure MyShowMsg(Msg:String;WaitTime:Integer);  //显示对话框
Var
  fm:TMsgForm;
Begin
  MsgSound;
  fm:=CreateMsgDlg(Msg,MtInformation,[MbOk],WaitTime);
  Fm.ShowModal ;
  Fm.Free ;
End;

Function MyMsgDlg(const Msg: string; DlgType: TMsgDlgType;
    Buttons: TMsgDlgButtons;WaitTime:Integer): Integer;
Var
  Fm:TMsgForm ;
Begin
  MsgSound;
  fm:=CreateMsgDlg(Msg,DlgType,Buttons,WaitTime);
  Result := Fm.ShowModal ;
  Fm.Free ;
End;

{ <-  End Of Message dialog }

Procedure MsgSound(WaveFile:String);   //播放声音文件
Var
  i:Integer;
  Dir:String;
Begin
  If Trim(WaveFile)='' Then
    WaveFile:='Folder.wav';
  i:=AuxGetNumDevs();
  If I<0 Then Bleep(bInterrupt)  //如果没有声卡
  Else Begin
    If Not FileExists(WaveFile) Then Begin
      WaveFile:=ExtractFileName(WaveFile);
      Dir:=ExtractFilePath(Application.ExeName)+'Media\';
      If Not FileExists(Dir+WaveFile) Then Begin
        Dir:=ExtractFilePath(Application.ExeName);
      End;
      WaveFile:=Dir+WaveFile;
    End;
    If Not FileExists(WaveFile) Then
      WaveFile:=ExtractFilePath(Application.ExeName)+'Folder.wav';
    If FileExists(WaveFile) Then Begin
        //播放声音文件
      SndPlaySound(PAnsiChar(WaveFile),SND_ASYNC);
    End Else Bleep(bInterrupt)  //如果没有声卡
  End;
End;

function MyInputQuery(const ACaption, APrompt: string;
  var Value: string): Boolean;
var
  Form: TForm;
  Prompt: TLabel;
  Edit: TEdit;
  DialogUnits: TPoint;
  ButtonTop, ButtonWidth, ButtonHeight: Integer;
begin
  Result := False;
  Form := TForm.Create(Application);
  with Form do
    try
      Font.Name := '宋体';
      Font.Size := 9 ;
      Canvas.Font := Font;
      DialogUnits := GetAveCharSize(Canvas);
      BorderStyle := bsDialog;
      Caption := ACaption;
      ClientWidth := MulDiv(180, DialogUnits.X, 4);
      Position := poScreenCenter;
      Prompt := TLabel.Create(Form);
      with Prompt do
      begin
        Parent := Form;
        Caption := APrompt;
        Left := MulDiv(8, DialogUnits.X, 4);
        Top := MulDiv(8, DialogUnits.Y, 8);
        Constraints.MaxWidth := MulDiv(164, DialogUnits.X, 4);
        WordWrap := False ;
        AutoSize:=True;
      end;
      Edit := TEdit.Create(Form);
      with Edit do
      begin
        Parent := Form;
        Left := Prompt.Left;
        Top := Prompt.Top + Prompt.Height + 5;
        Width := MulDiv(164, DialogUnits.X, 4);
        MaxLength := 255;
        Text := Value;
        SelectAll;
      end;
      ButtonTop := Edit.Top + Edit.Height + 15;
      ButtonWidth := MulDiv(50, DialogUnits.X, 4);
      ButtonHeight := MulDiv(14, DialogUnits.Y, 8);
      with TButton.Create(Form) do
      begin
        Parent := Form;
        Caption := '确认(&O)';
        ModalResult := mrOk;
        Default := True;
        SetBounds(MulDiv(38, DialogUnits.X, 4), ButtonTop, ButtonWidth,
          ButtonHeight);
      end;
      with TButton.Create(Form) do
      begin
        Parent := Form;
        Caption := '取消(&C)';
        ModalResult := mrCancel;
        Cancel := True;
        SetBounds(MulDiv(92, DialogUnits.X, 4), Edit.Top + Edit.Height + 15,
          ButtonWidth, ButtonHeight);
        Form.ClientHeight := Top + Height + 13;          
      end;
      MsgSound('');   //播放声音文件
      if ShowModal = mrOk then
      begin
        Value := Edit.Text;
        Result := True;
      end;
    finally
      Form.Free;
    end;
end;


end.
