unit View_Pic;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxImage, ComCtrls, ToolWin, ImgList, DB,
  ExtDlgs, Math, ExtCtrls, jpeg, IdHTTP;

type
  TFrmViewPic = class(TForm)
    ScrollBox1: TScrollBox;
    cxImg1: TcxImage;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    btnAuto: TToolButton;
    ImageList1: TImageList;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    ToolButton12: TToolButton;
    ToolButton13: TToolButton;
    OpenPictureDialog1: TOpenPictureDialog;
    TimerZoomIn: TTimer;
    TimerZoomOut: TTimer;
    procedure FormShow(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure btnAutoClick(Sender: TObject);
    procedure ToolButton12Click(Sender: TObject);
    procedure TimerZoomOutTimer(Sender: TObject);
    procedure TimerZoomInTimer(Sender: TObject);
    procedure ToolButton3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ToolButton3MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ToolButton4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ToolButton4MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ToolButton7Click(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ScrollBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ScrollBox1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ScrollBox1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormResize(Sender: TObject);
    procedure ScrollBox1MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure ScrollBox1MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
  private
    { Private declarations }
    OldX,OldY:Integer;
    isDown:Boolean;
    procedure LoadPicture;  //装载图片
    procedure rePostionPic(reAutoSize:Boolean=True);  //排版图片
    procedure ZoomInPic;  //缩小图片
    procedure ZoomOutPic;  //放大图片
    Procedure ZoomPicByFromWidth;  //根据窗体表单尺寸放大或缩小图片
    procedure rePosToolbar;
  public
    { Public declarations }
    DataSet:TDataSet;
    PicFld:string;
  end;

procedure ViewPic(aDataSet:TDataSet;aPicFld:string); overload;//根据数据集查询数据
procedure ViewPic(SouPic:TPicture); overload;
procedure ShowHttpPic(PicUrl:string;cxImg:TcxImage;ForceDown:Boolean=False);   //从HTTP网站上获取并下载图片并显示

var
  FrmViewPic: TFrmViewPic;

implementation

{$R *.dfm}

procedure ViewPic(aDataSet:TDataSet;aPicFld:string); //根据数据集查询数据
begin
  With TFrmViewPic.Create(Application) do begin
    DataSet := aDataSet;
    PicFld  := aPicFld;
    ShowModal;
    Free;
  end;
end;

procedure ViewPic(SouPic:TPicture);
begin
  With TFrmViewPic.Create(Application) do begin
    cxImg1.Picture.Assign(SouPic);
    ShowModal;
    Free;
  end;
end;

function TranURLtoFileName(Url:string):string;  //将网址转换为有效的文件名
var
  Idx:Integer;
  toss:String;
begin
  toss := '';
  for Idx := 1 to Length(Url) do begin
    if Word(Url[Idx]) in [Word('\'),Word('/'),Word(':'),Word('*'),Word('?'),Word('"'),Word('<'),Word('>'),Word('|')]  then begin
      toss := toss +' ';
    end else begin
      toss := toss + Url[Idx];
    end;
  end;
  Result := toss;

end;

procedure ShowHttpPic(PicUrl:string;cxImg:TcxImage;ForceDown:Boolean=False);   //从HTTP网站上获取并下载图片并显示
var
  IDHttp1:TIdHTTP;
  ImgStream:TMemoryStream;
  jpg:TJpegImage;
  sFile,cache:string;
begin
  if PicUrl='' then Exit;
  sFile := TranURLtoFileName(PicUrl);  //将网址转换为有效的文件名
  cache := '.\cache\'+sFile;
  if ForceDown=False then begin
    if FileExists(cache) then begin
      cxImg.Picture.LoadFromFile(cache);
      Exit;
    end;
  end;

  IDHttp1 := TIdHTTP.Create;
  ImgStream := TMemoryStream.Create();
  jpg:=TJpegImage.Create;
  try
    try
      idhttp1.Get(PicUrl,ImgStream);
      ImgStream.Position:=0;
      jpg.LoadFromStream(ImgStream);
      cxImg.Picture.Assign(Jpg);
      cxImg.Properties.Stretch := (jpg.Width>cxImg.Width) or (jpg.Height>cxImg.Height);   //是否缩放
      if DirectoryExists('.\cache')=False then begin
        MkDir('.\cache');
      end;
      jpg.SaveToFile(cache);
    except

    end;
  finally
    IDHttp1.Free;
    ImgStream.Free;
    jpg.Free;
  end;
end;


procedure TFrmViewPic.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ssCtrl in Shift then begin
    case Key of
      word('+'),word('='): ZoomOutPic;
      word('-'),word('_'): ZoomInPic;
      word('0'): rePostionPic();
    end;
  end;
end;

procedure TFrmViewPic.FormResize(Sender: TObject);
begin
  rePostionPic(False);
  rePosToolbar;
end;

procedure TFrmViewPic.FormShow(Sender: TObject);
begin
  LoadPicture;   //装载图片
  rePostionPic;  //排版图片
  rePosToolbar;
  ZoomPicByFromWidth;   //根据窗体表单尺寸放大或缩小图片
end;

procedure TFrmViewPic.LoadPicture;
var
  sFile:string;
begin
  if Assigned(DataSet)=False then Exit;
  if DataSet.Active = False then Exit;
  if DataSet.FindField(PicFld)=nil then Exit;
  if DataSet.FindField(PicFld).IsNull then Exit;
  try
    sFile := ExtractFilePath(ParamStr(0))+'tmp'+inttostr(GetTickCount)+'.jpg';
    TBlobField(DataSet.FindField(PicFld)).SaveToFile(sFile);
    cxImg1.Picture.LoadFromFile(sFile);
  finally
    DeleteFile(sFile);
  end;
end;

procedure TFrmViewPic.rePostionPic(reAutoSize:Boolean=True);
var
  SpcLeft,SpcTop:Integer;
begin
  LockWindowUpdate(Self.Handle);
  try
    if reAutoSize then begin
      cxImg1.Properties.Stretch := False;
      cxImg1.AutoSize := True;
    end;
    SpcLeft := (ScrollBox1.Width - cxImg1.Width) div 2 ;
    SpcTop  := (ScrollBox1.Height - cxImg1.Height) div 2 ;
    if SpcLeft < 0 then SpcLeft := 0;
    if SpcTop <0 then SpcTop := 0 ;
    cxImg1.Left := SpcLeft;
    cxImg1.Top := SpcTop;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmViewPic.rePosToolbar;
begin
  ToolBar1.Indent := Max(0,((ToolBar1.Width - (23 * 9 + 8 * 4)) div 2)); ;
end;

procedure TFrmViewPic.ScrollBox1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  OldX := X ;
  OldY := Y;
  isDown := True;
  Screen.Cursor := crSizeAll;
end;

procedure TFrmViewPic.ScrollBox1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if isDown then begin
//    LockWindowUpdate(Self.Handle);
    try
      ScrollBox1.HorzScrollBar.Position := ScrollBox1.HorzScrollBar.Position - X + OldX;
      ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - Y + OldY;
      OldX := X ;
      OldY := Y ;
    finally
//      LockWindowUpdate(0);
    end;
  end;
end;

procedure TFrmViewPic.ScrollBox1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  isDown := False;
  Screen.Cursor := crDefault;
end;

procedure TFrmViewPic.ScrollBox1MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  ZoomInPic;
end;

procedure TFrmViewPic.ScrollBox1MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  ZoomOutPic;
end;

procedure TFrmViewPic.TimerZoomInTimer(Sender: TObject);
begin
  ZoomInPic;
end;

procedure TFrmViewPic.TimerZoomOutTimer(Sender: TObject);
begin
  ZoomOutPic;
end;

procedure TFrmViewPic.ToolButton12Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmViewPic.ToolButton1Click(Sender: TObject);
begin
  if OpenPictureDialog1.Execute then begin
    cxImg1.Picture.LoadFromFile(OpenPictureDialog1.FileName);
    rePostionPic;
  end;
end;

procedure TFrmViewPic.ToolButton2Click(Sender: TObject);
var
  sFile:String;
begin
  if OpenPictureDialog1.Execute then begin
    sFile := OpenPictureDialog1.FileName;
    sFile := ChangeFileExt(sFile,'.jpg');
    cxImg1.Picture.SaveToFile(sFile);
  end;
end;

procedure TFrmViewPic.ToolButton3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  TimerZoomOut.Enabled := True;
end;

procedure TFrmViewPic.ToolButton3MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  TimerZoomOut.Enabled := False;
end;

procedure TFrmViewPic.ToolButton4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  TimerZoomIn.Enabled := True;
end;

procedure TFrmViewPic.ToolButton4MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  TimerZoomIn.Enabled := False;
end;

procedure TFrmViewPic.ToolButton5Click(Sender: TObject);
begin
  rePostionPic();
end;

procedure TFrmViewPic.btnAutoClick(Sender: TObject);
var
  orgW,orgH:Integer;
  RateW,RateH:Double;
begin
  try
    LockWindowUpdate(Self.Handle);

    cxImg1.Properties.Stretch := False;
    cxImg1.AutoSize := True;

    orgW:=cxImg1.Width;
    orgH:=cxImg1.Height;

    RateW := ScrollBox1.Width/orgW;
    RateH := ScrollBox1.Height/orgH;
    if RateW>RateH then RateW := RateH;

    orgW := Trunc(orgW * RateW);
    orgH := Trunc(orgH * RateW);
    
    cxImg1.AutoSize := False;
    cxImg1.Properties.Stretch := True;
    cxImg1.Width := orgW;
    cxImg1.Height := orgH;
    rePostionPic(False);
  finally
    LockWindowUpdate(0);
  end;

end;

procedure TFrmViewPic.ToolButton7Click(Sender: TObject);
begin
  if Assigned(DataSet)=False then Exit;
  if DataSet.Active=False then Exit;
  if not DataSet.Bof then begin
    DataSet.Prior;
    LoadPicture;
  end;
end;

procedure TFrmViewPic.ToolButton8Click(Sender: TObject);
begin
  if Assigned(DataSet)=False then Exit;
  if DataSet.Active=False then Exit;
  if not DataSet.Eof then begin
    DataSet.Next;
    LoadPicture;
  end;
end;

procedure TFrmViewPic.ZoomInPic; //缩小图片
var
  addW,addH:Integer;
begin
  addW := Trunc(cxImg1.Width/100);
  if addW<=0 then addW := 1 ;
  addH := Trunc(cxImg1.Height/cxImg1.Width * addW);
  if addH<=0 then addH := 1 ;
  try
    LockWindowUpdate(Self.Handle);
    cxImg1.AutoSize := False;
    cxImg1.Properties.Stretch := True;
    cxImg1.Width := Max(1,cxImg1.Width - addW);
    cxImg1.Height := Max(1,cxImg1.Height - addH);
    rePostionPic(False);
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmViewPic.ZoomOutPic;  //放大图片
var
  addW,addH:Integer;
begin
  addW := Trunc(cxImg1.Width/100);
  if addW<=0 then addW := 1 ;
  addH := Trunc(cxImg1.Height/cxImg1.Width * addW);
  if addH<=0 then addH := 1 ;
  try
    LockWindowUpdate(Self.Handle);
    cxImg1.AutoSize := False;
    cxImg1.Properties.Stretch := True;
    cxImg1.Width := cxImg1.Width + addW;
    cxImg1.Height := cxImg1.Height + addH;
    rePostionPic(False);
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmViewPic.ZoomPicByFromWidth;   //根据窗体表单尺寸放大或缩小图片
var
  PicW,PicH:Integer;
  Rate:Double;
begin
  if Assigned(cxImg1.Picture.Graphic) then begin
    PicW := cxImg1.Picture.Graphic.Width;
    PicH := cxImg1.Picture.Graphic.Height;
  end else begin
    PicW := cxImg1.Width;
    PicH := cxImg1.Height;
  end;
  Rate := Self.Width/PicW;

  PicW := Trunc(PicW * Rate);
  PicH := Trunc(PicH * Rate);

  try
    LockWindowUpdate(Self.Handle);
    cxImg1.AutoSize := False;
    cxImg1.Properties.Stretch := True;
    cxImg1.Width := PicW;
    cxImg1.Height := PicH;
    rePostionPic(False);
  finally
    LockWindowUpdate(0);
  end;
end;

end.
