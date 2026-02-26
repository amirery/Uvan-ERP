unit EditorRich;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxSpinEdit, cxSpinButton, cxMaskEdit, cxFontNameComboBox,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxDropDownEdit, cxColorComboBox,
  ComCtrls, ToolWin, ImgList, cxMemo, cxRichEdit, cxDBRichEdit, ActnList,
  StdCtrls, DBCtrls;

type
  TFMEditorRich = class(TFrame)
    ToolbarImages: TImageList;
    ControlBar: TCoolBar;
    StandardToolBar: TToolBar;
    CutButton: TToolButton;
    CopyButton: TToolButton;
    PasteButton: TToolButton;
    ToolButton10: TToolButton;
    BoldButton: TToolButton;
    ItalicButton: TToolButton;
    UnderlineButton: TToolButton;
    ToolButton16: TToolButton;
    LeftAlign: TToolButton;
    CenterAlign: TToolButton;
    RightAlign: TToolButton;
    ToolButton20: TToolButton;
    BulletsButton: TToolButton;
    cxColorComboBox: TcxColorComboBox;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    fcbFontName: TcxFontNameComboBox;
    meFontSize: TcxMaskEdit;
    cxSpinButton: TcxSpinButton;
    ToolButton9: TToolButton;
    ActionList: TActionList;
    actEditCut: TAction;
    actEditCopy: TAction;
    actEditPaste: TAction;
    actEditFont: TAction;
    actOpen: TAction;
    actPrint: TAction;
    actSaveFile: TAction;
    actBold: TAction;
    actItalic: TAction;
    actUnderline: TAction;
    actAlignLeft: TAction;
    actAlignRight: TAction;
    actAlignCenter: TAction;
    actBullets: TAction;
    actNewFile: TAction;
    PrintDialog: TPrintDialog;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ActInsertImg: TAction;
    OpenDialog: TOpenDialog;
    RichEdit: TDBRichEdit;
    procedure cxColorComboBoxPropertiesChange(Sender: TObject);
    procedure fcbFontNamePropertiesChange(Sender: TObject);
    procedure fcbFontNamePropertiesInitPopup(Sender: TObject);
    procedure meFontSizePropertiesChange(Sender: TObject);
    procedure actBoldExecute(Sender: TObject);
    procedure actItalicExecute(Sender: TObject);
    procedure actUnderlineExecute(Sender: TObject);
    procedure actAlignLeftExecute(Sender: TObject);
    procedure actAlignRightExecute(Sender: TObject);
    procedure actAlignCenterExecute(Sender: TObject);
    procedure actBulletsExecute(Sender: TObject);
    procedure actEditCutExecute(Sender: TObject);
    procedure actEditCopyExecute(Sender: TObject);
    procedure actEditPasteExecute(Sender: TObject);
    procedure ActInsertImgExecute(Sender: TObject);
  private
    { Private declarations }
    FUpdating: Boolean;
    FChanged: Boolean;
    function CurrText: TTextAttributes;
  public
    { Public declarations }
  end;

implementation

uses
   JPEG, InsRich;
   
{$R *.dfm}

function ConvertBitmapToRTF(const Bitmap: TBitmap): string;
var
   bi, bb: string;
   bis, bbs: Cardinal;
   achar: string[2];
   Buffer: string;
   I: Integer;
type
   PWord = ^Word;
begin
   GetDIBSizes(Bitmap.Handle, bis, bbs);
   SetLength(bi, bis);
   SetLength(bb, bbs);
   GetDIB(Bitmap.Handle, Bitmap.Palette, PChar(bi)^, PChar(bb)^);
   SetLength(Buffer, (Length(bb) + Length(bi)) * 2);
   i := 1;
   for bis := 1 to Length(bi) do
   begin
     achar := IntToHex(Integer(bi[bis]), 2);
     PWord(@Buffer[i])^ := PWord(@achar[1])^;
     inc(i, 2);
   end;
   for bbs := 1 to Length(bb) do
   begin
     achar := IntToHex(Integer(bb[bbs]), 2);
     PWord(@Buffer[i])^ := PWord(@achar[1])^;
     inc(i, 2);
   end;
   Result := '{\rtf1 {\pict\dibitmap ' + Buffer + ' }}';
end;

procedure InsertBitmapIntoRichEdit(const Bitmap: TBitmap; const RxRichEdit:
   TcxDBRichEdit); overload;
begin
   RxRichEdit.SelText := ConvertBitmapToRTF(Bitmap);
   RxRichEdit.SelLength := 0;
   RxRichEdit.SelStart := RxRichEdit.SelStart + 1;
end;

procedure InsertBitmapIntoRichEdit(const GraphicFileName: string; const
   RxRichEdit: TcxDBRichEdit); overload;
var
   Bitmap: TBitmap;

   Graphic: TPicture;
begin
   Graphic := TPicture.Create;
   try
     Graphic.LoadFromFile(GraphicFileName);

     if Graphic.Graphic is TBitmap then
       Bitmap := Graphic.Bitmap
     else
     begin
       Bitmap := TBitmap.Create;
       Bitmap.Assign(Graphic.Graphic);
     end;

     InsertBitmapIntoRichEdit(Bitmap, RxRichEdit);
   finally
     if Bitmap <> Graphic.Bitmap then
       FreeAndNil(Bitmap);

     FreeAndNil(Graphic);
   end;
end;

procedure TFMEditorRich.actAlignCenterExecute(Sender: TObject);
begin
  if FUpdating or (RichEdit = nil) then Exit;
  RichEdit.Paragraph.Alignment := TAlignment(TControl(Sender).Tag);
end;

procedure TFMEditorRich.actAlignLeftExecute(Sender: TObject);
begin
  if FUpdating or (RichEdit = nil) then Exit;
  RichEdit.Paragraph.Alignment := TAlignment(TControl(Sender).Tag);
end;

procedure TFMEditorRich.actAlignRightExecute(Sender: TObject);
begin
  if FUpdating or (RichEdit = nil) then Exit;
  RichEdit.Paragraph.Alignment := TAlignment(TControl(Sender).Tag);
end;

procedure TFMEditorRich.actBoldExecute(Sender: TObject);
begin
  if FUpdating then Exit;
  if BoldButton.Down then
    CurrText.Style := CurrText.Style + [fsBold]
  else
    CurrText.Style := CurrText.Style - [fsBold];
end;

procedure TFMEditorRich.actBulletsExecute(Sender: TObject);
begin
  if FUpdating or (RichEdit = nil) then Exit;
  RichEdit.Paragraph.Numbering := TNumberingStyle(BulletsButton.Down);
end;

procedure TFMEditorRich.actEditCopyExecute(Sender: TObject);
begin
  RichEdit.CopyToClipboard;
end;

procedure TFMEditorRich.actEditCutExecute(Sender: TObject);
begin
  RichEdit.CutToClipboard;
end;

procedure TFMEditorRich.actEditPasteExecute(Sender: TObject);
begin
  RichEdit.PasteFromClipboard;
end;

procedure TFMEditorRich.ActInsertImgExecute(Sender: TObject);
begin
  OpenDialog.InitialDir := ExtractFilePath(ParamStr(0));
  OpenDialog.Filter := 'BMP文件|*.Bmp|JPEG 文件|*.Jpg';
  if OpenDialog.Execute then begin
    InsertBitmap(RichEdit,OpenDialog.FileName);
//    InsertBitmapIntoRichEdit(OpenDialog.FileName,RichEdit);
  end;

//  InsertBmpToRich(
end;

procedure TFMEditorRich.actItalicExecute(Sender: TObject);
begin
  if FUpdating then Exit;
  if ItalicButton.Down then
    CurrText.Style := CurrText.Style + [fsItalic]
  else
    CurrText.Style := CurrText.Style - [fsItalic];
end;

procedure TFMEditorRich.actUnderlineExecute(Sender: TObject);
begin
  if FUpdating then Exit;
  if UnderlineButton.Down then
    CurrText.Style := CurrText.Style + [fsUnderline]
  else
    CurrText.Style := CurrText.Style - [fsUnderline];
end;

function TFMEditorRich.CurrText: TTextAttributes;
begin
  Result := RichEdit.SelAttributes;
end;

procedure TFMEditorRich.cxColorComboBoxPropertiesChange(Sender: TObject);
begin
  if FUpdating then Exit;
  if cxColorComboBox.ItemIndex <> -1 then
    CurrText.Color := cxColorComboBox.EditValue;
end;

procedure TFMEditorRich.fcbFontNamePropertiesChange(Sender: TObject);
begin
  if FUpdating then Exit;
  CurrText.Name := TcxFontNameComboBox(Sender).Text;
end;

procedure TFMEditorRich.fcbFontNamePropertiesInitPopup(Sender: TObject);
begin
  fcbFontName.Properties.FontPreview.FontStyle := CurrText.Style;
end;

procedure TFMEditorRich.meFontSizePropertiesChange(Sender: TObject);
begin
  if FUpdating then Exit;
  if meFontSize.EditText <> '' then
    CurrText.Size := StrToInt(meFontSize.EditText)
  else
    CurrText.Size := 0;
end;

end.
