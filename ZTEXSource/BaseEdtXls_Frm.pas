unit BaseEdtXls_Frm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, StdCtrls, Buttons, Menus, ExtCtrls, ToolWin, ComCtrls,
  ImgList, cxSSheet, cxSSTypes, cxSSUtils, cxSSRes, cxGraphics,
  cxExcelAccess, StdActns, ActnList, BaseEdt_Frm, TB97Tlbr, TB97Ctls, TB97, DB,
  ADODB, cxTextEdit, cxMaskEdit, cxButtonEdit, cxContainer, cxEdit, cxLabel,
  AutoPnl, cxGridCustomPopupMenu, cxGridPopupMenu, Sign_RSFrame;

type
  TStyleValue = (svAlign, svFontName, svSize, svBold, svItalic, svUnderline, svStrikeOut);
  TStyleValueSet = set of TStyleValue;
  
type
  TFrmBaseEdtXls = class(TFrmBaseEdt)
    imgBordersImages: TImageList;
    imgFormatting: TImageList;
    imgStandart: TImageList;
    imgHistory: TImageList;
    AutoPanel3: TAutoPanel;
    alMain: TActionList;
    actNew: TAction;
    actDeleteCells: TAction;
    actOpenSpreadSheet: TAction;
    actSaveSpeadSheet: TAction;
    actInsertCells: TAction;
    actExit: TAction;
    actAutomaticCalc: TAction;
    actRecalcFormulas: TAction;
    actCut: TAction;
    actCopy: TAction;
    actPaste: TAction;
    actBeveledLookandFeel: TAction;
    actBufferedpaint: TAction;
    actShowcaptions: TAction;
    actShowgrid: TAction;
    actShowheaders: TAction;
    actShowformulas: TAction;
    actR1C1Referencestyle: TAction;
    actCells: TAction;
    actRow: TAction;
    actColumn: TAction;
    actSheet: TAction;
    actWindowClose: TWindowClose;
    actWindowCascade: TWindowCascade;
    actWindowTileHorizontal: TWindowTileHorizontal;
    actWindowTileVertical: TWindowTileVertical;
    actWindowMinimizeAll: TWindowMinimizeAll;
    actWindowArrange: TWindowArrange;
    actCellLeftAlign: TAction;
    actCellRightAlign: TAction;
    actCellCenterAlign: TAction;
    actBold: TAction;
    actItalic: TAction;
    actUnderline: TAction;
    actStrikeOut: TAction;
    actMergeCells: TAction;
    actSplitCells: TAction;
    actSortAscending: TAction;
    actSortDescending: TAction;
    actSum: TAction;
    actFont: TAction;
    actFontSize: TAction;
    actAverage: TAction;
    actCount: TAction;
    actMax: TAction;
    actMin: TAction;
    actFormatCells: TAction;
    actHideCells: TAction;
    actShowCells: TAction;
    actHideCol: TAction;
    actShowCol: TAction;
    actHideRow: TAction;
    actShowRow: TAction;
    actUndo: TAction;
    actRedo: TAction;
    Dock971: TDock97;
    Toolbar971: TToolbar97;
    tbsCut: TToolbarButton97;
    TbsCopy: TToolbarButton97;
    tbsPaste: TToolbarButton97;
    cbxFont: TComboBox;
    cbxSize: TComboBox;
    ToolbarSep971: TToolbarSep97;
    ToolbarSep972: TToolbarSep97;
    tbLeftAlign: TToolbarButton97;
    tbCenterAlign: TToolbarButton97;
    tbRightAlign: TToolbarButton97;
    ToolbarSep973: TToolbarSep97;
    tbBold: TToolbarButton97;
    tbItalic: TToolbarButton97;
    tbUnderline: TToolbarButton97;
    tbStrikeOut: TToolbarButton97;
    ToolbarSep974: TToolbarSep97;
    tbMerge: TToolbarButton97;
    tgSplit: TToolbarButton97;
    ToolbarSep975: TToolbarSep97;
    tbSummary: TToolbarButton97;
    tbSortAscending: TToolbarButton97;
    tbSortDescending: TToolbarButton97;
    ToolbarSep976: TToolbarSep97;
    tbBorderStyle: TToolbarButton97;
    ToolbarSep977: TToolbarSep97;
    tbUndo: TToolbarButton97;
    tbRedo: TToolbarButton97;
    cxSpreadBook: TcxSpreadSheetBook;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    pnCell: TPanel;
    edtCellEdit: TEdit;
    pnCellText: TPanel;
    pnCellRect: TPanel;
    pmSheetPopup: TPopupMenu;
    pmiCut: TMenuItem;
    pmiCopy: TMenuItem;
    pmiPaste: TMenuItem;
    N6: TMenuItem;
    actMerge1: TMenuItem;
    actSplitCells1: TMenuItem;
    N9: TMenuItem;
    pmiDelete: TMenuItem;
    pmiInsert: TMenuItem;
    pmiCols: TMenuItem;
    pmiColsHide: TMenuItem;
    pmiColsShow: TMenuItem;
    pmiRows: TMenuItem;
    pmiRowsHide: TMenuItem;
    pmiRowsShow: TMenuItem;
    Show1: TMenuItem;
    Hide1: TMenuItem;
    pmiFormatCells: TMenuItem;
    pmSummary: TPopupMenu;
    Sum1: TMenuItem;
    Average1: TMenuItem;
    Count1: TMenuItem;
    Max1: TMenuItem;
    Min1: TMenuItem;
    pmBorders: TPopupMenu;
    N21: TMenuItem;
    N31: TMenuItem;
    N41: TMenuItem;
    N51: TMenuItem;
    N61: TMenuItem;
    N71: TMenuItem;
    N81: TMenuItem;
    N91: TMenuItem;
    N101: TMenuItem;
    N111: TMenuItem;
    N121: TMenuItem;
    mnuBorders: TMenuItem;
    N2: TMenuItem;
    ExcelXLS1: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    PmInsertlCol: TMenuItem;
    PmDelCol: TMenuItem;
    PmInsertRow: TMenuItem;
    PmDelRow: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    PmInsertSheet: TMenuItem;
    PmDelSheet: TMenuItem;
    procedure actCellLeftAlignExecute(Sender: TObject);
    procedure actCutExecute(Sender: TObject);
    procedure actCopyExecute(Sender: TObject);
    procedure actPasteExecute(Sender: TObject);
    procedure actCellCenterAlignExecute(Sender: TObject);
    procedure actCellRightAlignExecute(Sender: TObject);
    procedure actBoldExecute(Sender: TObject);
    procedure actItalicExecute(Sender: TObject);
    procedure actUnderlineExecute(Sender: TObject);
    procedure actStrikeOutExecute(Sender: TObject);
    procedure actSumExecute(Sender: TObject);
    procedure actSortAscendingExecute(Sender: TObject);
    procedure actSortDescendingExecute(Sender: TObject);
    procedure actMergeCellsExecute(Sender: TObject);
    procedure actSplitCellsExecute(Sender: TObject);
    procedure tbBorderStyleClick(Sender: TObject);
    procedure actFormatCellsExecute(Sender: TObject);
    procedure actHideCellsExecute(Sender: TObject);
    procedure actShowCellsExecute(Sender: TObject);
    procedure actHideColExecute(Sender: TObject);
    procedure actShowColExecute(Sender: TObject);
    procedure actBufferedpaintExecute(Sender: TObject);
    procedure actShowcaptionsExecute(Sender: TObject);
    procedure actShowgridExecute(Sender: TObject);
    procedure actShowheadersExecute(Sender: TObject);
    procedure actShowformulasExecute(Sender: TObject);
    procedure actR1C1ReferencestyleExecute(Sender: TObject);
    procedure actAutomaticCalcExecute(Sender: TObject);
    procedure actRecalcFormulasExecute(Sender: TObject);
    procedure actUndoExecute(Sender: TObject);
    procedure actRedoExecute(Sender: TObject);
    procedure actCellsExecute(Sender: TObject);
    procedure actRowExecute(Sender: TObject);
    procedure actColumnExecute(Sender: TObject);
    procedure actSheetExecute(Sender: TObject);
    procedure actFontExecute(Sender: TObject);
    procedure actFontSizeExecute(Sender: TObject);
    procedure actHideRowExecute(Sender: TObject);
    procedure actShowRowExecute(Sender: TObject);
    procedure cbxFontKeyPress(Sender: TObject; var Key: Char);
    procedure cbxSizeKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure mnuBordersClick(Sender: TObject);
    procedure mnuBordersDrawItem(Sender: TObject; ACanvas: TCanvas;
      ARect: TRect; Selected: Boolean);
    procedure mnuBordersMeasureItem(Sender: TObject; ACanvas: TCanvas;
      var Width, Height: Integer);
    procedure cxSpreadBookContextPopup(Sender: TObject; MousePos: TPoint;
      var Handled: Boolean);
    procedure cxSpreadBookEditing(Sender: TcxSSBookSheet; const ACol,
      ARow: Integer; var CanEdit: Boolean);
    procedure cxSpreadBookEndEdit(Sender: TObject);
    procedure cxSpreadBookSheetPopupMenu(Sender: TObject; X, Y: Integer);
    procedure cxSpreadBookSetSelection(Sender: TObject; ASheet: TcxSSBookSheet);
    procedure edtCellEditChange(Sender: TObject);
    procedure edtCellEditExit(Sender: TObject);
    procedure edtCellEditKeyPress(Sender: TObject; var Key: Char);
    procedure ExcelXLS1Click(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure PmInsertSheetClick(Sender: TObject);
    procedure PmDelSheetClick(Sender: TObject);
    procedure PmInsertlColClick(Sender: TObject);
    procedure PmDelRowClick(Sender: TObject);
    procedure PmDelColClick(Sender: TObject);
    procedure actInsertCellsExecute(Sender: TObject);
  private
    { Private declarations }
    FIsUpdate: Boolean;
    FSummaryItemHeight: Integer;
    FIsEditorMode : Boolean;
    procedure SetTokenStyle(AToolButton: TToolbarButton97; AStyleValue: TStyleValue; AFontStyle: TFontStyle);
    function GetCellText(SelectionRect: TRect; R1C1: Boolean): String;
  protected
    procedure CalculateSummary(AType: Byte);
    procedure OpenSpreadSheet;
    procedure SaveSpreadSheet;
    procedure SetCellsStyle(AValuesSet: TStyleValueSet; AAlign: TcxHorzTextAlign;
      AFontSize: Integer; const AFontName: string; AStyles: TFontStyles);
    procedure SetStates;
    property IsUpdate: Boolean read FIsUpdate write FIsUpdate;
  public
    { Public declarations }
  end;

var
  FrmBaseEdtXls: TFrmBaseEdtXls;

implementation

uses
  FeatureModify, ShellAPI;

{$R *.dfm}

procedure TFrmBaseEdtXls.actAutomaticCalcExecute(Sender: TObject);
begin
TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.AutoRecalc := TCustomAction(Sender).Checked;
  if cxSpreadBook.AutoRecalc then
  begin
    cxSpreadBook.Recalc;
    cxSpreadBook.UpdateControl;
  end;
end;

procedure TFrmBaseEdtXls.actBoldExecute(Sender: TObject);
begin
  inherited;
  SetTokenStyle(tbBold, svBold, fsBold);
end;

procedure TFrmBaseEdtXls.actBufferedpaintExecute(Sender: TObject);
begin
  inherited;
  if IsUpdate then Exit;
  TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.BufferedPaint := TCustomAction(Sender).Checked;
end;

procedure TFrmBaseEdtXls.actCellCenterAlignExecute(Sender: TObject);
begin
  inherited;
  SetCellsStyle([svAlign], haCenter, 0, cbxFont.Text, []);
end;

procedure TFrmBaseEdtXls.actCellLeftAlignExecute(Sender: TObject);
begin
  inherited;
  SetCellsStyle([svAlign], haLeft, 0, cbxFont.Text, []);
end;

procedure TFrmBaseEdtXls.actCellRightAlignExecute(Sender: TObject);
begin
  inherited;
  SetCellsStyle([svAlign], haRight, 0, cbxFont.Text, []);
end;

procedure TFrmBaseEdtXls.actCellsExecute(Sender: TObject);
var
  AForm :TFeatureModifyForm;
const
  AFormType: array[Boolean] of TcxSSModifyType = (mtDelete, mtInsert);
begin
   if IsUpdate then Exit;
   AForm := TFeatureModifyForm.Create(Self);
   AForm.Top := (Top + Height) shr 1;
   AForm.Left := (Left + Width) shr 1;
   try
     if AForm.Execute(AFormType[TCustomAction(Sender).Tag = 1]) then
       with cxSpreadBook.ActiveSheet do
         case TCustomAction(Sender).Tag of
           0:
             DeleteCells(SelectionRect, AForm.Modify);
           1:
             InsertCells(SelectionRect, AForm.Modify);
         end;
   finally
     AForm.Free;
   end;
end;

procedure TFrmBaseEdtXls.actColumnExecute(Sender: TObject);
begin
  with cxSpreadBook do
    ActiveSheet.InsertCells(ActiveSheet.SelectionRect, msAllCol);
end;

procedure TFrmBaseEdtXls.actCopyExecute(Sender: TObject);
begin
  inherited;
  with cxSpreadBook.ActiveSheet do
    Copy(SelectionRect, False);
end;

procedure TFrmBaseEdtXls.actCutExecute(Sender: TObject);
begin
  inherited;
  with cxSpreadBook.ActiveSheet do
    Copy(SelectionRect, True);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actFontExecute(Sender: TObject);
begin
  inherited;
  SetCellsStyle([svFontName], haGeneral, 0, cbxFont.Text, []);
end;

procedure TFrmBaseEdtXls.actFontSizeExecute(Sender: TObject);
var
  ASize: Integer;
begin
  if cxTryStrToInt(cbxSize.Text, ASize) then
    SetCellsStyle([svSize], haGeneral, ASize, cbxFont.Text, []);
end;

procedure TFrmBaseEdtXls.actFormatCellsExecute(Sender: TObject);
begin
  inherited;
  with cxSpreadBook.ActiveSheet do
    FormatCells(SelectionRect);
end;

procedure TFrmBaseEdtXls.actHideCellsExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  with cxSpreadBook.ActiveSheet do
    SetVisibleState(SelectionRect, True, True, False);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actHideColExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  with cxSpreadBook.ActiveSheet do
    SetVisibleState(SelectionRect, True, False, False);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actHideRowExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  with cxSpreadBook.ActiveSheet do
    SetVisibleState(SelectionRect, False, True, False);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actInsertCellsExecute(Sender: TObject);
var
  AForm :TFeatureModifyForm;
const
  AFormType: array[Boolean] of TcxSSModifyType = (mtDelete, mtInsert);
begin
   if IsUpdate then Exit;
   AForm := TFeatureModifyForm.Create(Self);
   AForm.Top := (Top + Height) shr 1;
   AForm.Left := (Left + Width) shr 1;
   try
     if AForm.Execute(AFormType[TCustomAction(Sender).Tag = 1]) then
       with cxSpreadBook.ActiveSheet do
         case TCustomAction(Sender).Tag of
           0:
             DeleteCells(SelectionRect, AForm.Modify);
           1:
             InsertCells(SelectionRect, AForm.Modify);
         end;
       Modi := True;
   finally
     AForm.Free;
   end;

end;

procedure TFrmBaseEdtXls.actItalicExecute(Sender: TObject);
begin
  inherited;
  SetTokenStyle(tbItalic, svItalic, fsItalic);
end;

procedure TFrmBaseEdtXls.actMergeCellsExecute(Sender: TObject);
begin
  inherited;
  with cxSpreadBook.ActiveSheet do
    SetMergedState(SelectionRect, True);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actPasteExecute(Sender: TObject);
begin
  inherited;
  with cxSpreadBook.ActiveSheet do
    Paste(SelectionRect.TopLeft);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actR1C1ReferencestyleExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.R1C1ReferenceStyle := TCustomAction(Sender).Checked;
  pnCellRect.Caption := GetCellText(cxSpreadBook.ActiveSheet.SelectionRect, cxSpreadBook.R1C1ReferenceStyle);
end;

procedure TFrmBaseEdtXls.actRecalcFormulasExecute(Sender: TObject);
begin
  cxSpreadBook.Recalc();
  cxSpreadBook.UpdateControl;
end;

procedure TFrmBaseEdtXls.actRedoExecute(Sender: TObject);
begin
  inherited;
  cxSpreadBook.History.Redo(1);
end;

procedure TFrmBaseEdtXls.actRowExecute(Sender: TObject);
begin
  with cxSpreadBook do
    ActiveSheet.InsertCells(ActiveSheet.SelectionRect, msAllRow);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actSheetExecute(Sender: TObject);
begin
  with cxSpreadBook do
    PageCount := PageCount + 1;
end;

procedure TFrmBaseEdtXls.actShowcaptionsExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.ShowCaptionBar := TCustomAction(Sender).Checked;
end;

procedure TFrmBaseEdtXls.actShowCellsExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  with cxSpreadBook.ActiveSheet do
    SetVisibleState(SelectionRect, True, True, True);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actShowColExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  with cxSpreadBook.ActiveSheet do
    SetVisibleState(SelectionRect, True, False, True);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actShowformulasExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.ShowFormulas := TCustomAction(Sender).Checked;
end;

procedure TFrmBaseEdtXls.actShowgridExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.ShowGrid := TCustomAction(Sender).Checked;
end;

procedure TFrmBaseEdtXls.actShowheadersExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  TCustomAction(Sender).Checked := not TCustomAction(Sender).Checked;
  cxSpreadBook.ShowHeaders := TCustomAction(Sender).Checked;
end;

procedure TFrmBaseEdtXls.actShowRowExecute(Sender: TObject);
begin
  if IsUpdate then Exit;
  with cxSpreadBook.ActiveSheet do
    SetVisibleState(SelectionRect, False, True, True);
  Modi := True;
end;

procedure TFrmBaseEdtXls.actSortAscendingExecute(Sender: TObject);
const
  ASortType: array[0..1] of TcxSortType = (stAscending, stDescending);
begin
  with cxSpreadBook.ActiveSheet do
    Sort(SelectionRect, [ASortType[TCustomAction(Sender).Tag]]);
end;

procedure TFrmBaseEdtXls.actSortDescendingExecute(Sender: TObject);
const
  ASortType: array[0..1] of TcxSortType = (stAscending, stDescending);
begin
  with cxSpreadBook.ActiveSheet do
    Sort(SelectionRect, [ASortType[TCustomAction(Sender).Tag]]);
end;

procedure TFrmBaseEdtXls.actSplitCellsExecute(Sender: TObject);
begin
  inherited;
  with cxSpreadBook.ActiveSheet do
    SetMergedState(SelectionRect, False);
end;

procedure TFrmBaseEdtXls.actStrikeOutExecute(Sender: TObject);
begin
  inherited;
  SetTokenStyle(tbStrikeOut, svStrikeOut, fsStrikeOut);
end;

procedure TFrmBaseEdtXls.actSumExecute(Sender: TObject);
begin
  inherited;
  CalculateSummary(TComponent(Sender).Tag);
end;

procedure TFrmBaseEdtXls.actUnderlineExecute(Sender: TObject);
begin
  inherited;
  SetTokenStyle(tbUnderline, svUnderline, fsUnderline);
end;

procedure TFrmBaseEdtXls.actUndoExecute(Sender: TObject);
begin
  inherited;
  cxSpreadBook.History.Undo(1);
end;

procedure TFrmBaseEdtXls.CalculateSummary(AType: Byte);
  function SelRect(const ARect: TRect): string;
  begin
    Result := cxSpreadBook.CellsNameByRef(cxSpreadBook.ActivePage, ARect, False);
  end;
var
  S: string;
  ARect: TRect;
  ACell: TcxssCellObject;
const
  AFunc: array[0..4] of string = (sxlfSum, sxlfAverage, sxlfCount, sxlfMax, sxlfMin);
begin
  with cxSpreadBook do
  try
    ARect := SelectionRect;
    S := SelRect(ARect);
    ACell := ActiveSheet.GetCellObject(ARect.Right, ARect.Bottom + 1);
    try
      ACell.Text := '=' + AFunc[AType] + '(' + S + ')';
    finally
      ACell.Free;
    end;
  finally
    UpdateControl;
  end;
end;

procedure TFrmBaseEdtXls.cbxFontKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #13 then
    Windows.SetFocus(cxSpreadBook.Handle);
end;

procedure TFrmBaseEdtXls.cbxSizeKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #13 then
    Windows.SetFocus(cxSpreadBook.Handle)
  else
    if not (Key in ['0'..'9']) then
      Key := #0;
end;

procedure TFrmBaseEdtXls.cxSpreadBookContextPopup(Sender: TObject;
  MousePos: TPoint; var Handled: Boolean);
begin
  inherited;
  if (MousePos.X = -1) and (MousePos.Y = -1) then
    MousePos := ClientToScreen(Point(0, 0))
  else
    MousePos := Mouse.CursorPos;
  pmSheetPopup.Popup(MousePos.X, MousePos.Y);
  Handled := True;
end;

procedure TFrmBaseEdtXls.cxSpreadBookEditing(Sender: TcxSSBookSheet; const ACol,
  ARow: Integer; var CanEdit: Boolean);
begin
  inherited;
  FIsEditorMode := True;
end;

procedure TFrmBaseEdtXls.cxSpreadBookEndEdit(Sender: TObject);
begin
  inherited;
  FIsEditorMode := False;
  Modi := True;
end;

procedure TFrmBaseEdtXls.cxSpreadBookSetSelection(Sender: TObject;
  ASheet: TcxSSBookSheet);
begin
  inherited;
  try
    FIsUpdate := True;
    SetStates;
    pnCellRect.Caption := GetCellText(ASheet.SelectionRect, cxSpreadBook.R1C1ReferenceStyle);
  finally
    FIsUpdate := False;
  end;
end;

procedure TFrmBaseEdtXls.cxSpreadBookSheetPopupMenu(Sender: TObject; X,
  Y: Integer);
begin
  inherited;
  pmSheetPopup.Popup(X, Y);
end;

procedure TFrmBaseEdtXls.edtCellEditChange(Sender: TObject);
begin
  if FIsUpdate then Exit;
  with cxSpreadBook do
  begin
    with ActiveSheet.GetCellObject(ActiveSheet.SelectionRect.Left, ActiveSheet.SelectionRect.Top) do
      SetCellText((Sender as TEdit).Text);
    UpdateControl;
  end;
end;

procedure TFrmBaseEdtXls.edtCellEditExit(Sender: TObject);
begin
with cxSpreadBook do
  begin
    with ActiveSheet.GetCellObject(ActiveSheet.SelectionRect.Left, ActiveSheet.SelectionRect.Top) do
    begin
      Text := Text;
      Free;
    end;
    UpdateControl;
    SetFocus;
  end;
  cxSpreadBookSetSelection(Self, cxSpreadBook.ActiveSheet);
end;

procedure TFrmBaseEdtXls.edtCellEditKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Windows.SetFocus(cxSpreadBook.Handle);
    edtCellEditExit(Sender);
  end;
end;

procedure TFrmBaseEdtXls.ExcelXLS1Click(Sender: TObject);
begin
  inherited;
  SaveSpreadSheet;
end;

procedure TFrmBaseEdtXls.FormCreate(Sender: TObject);
begin
  inherited;
  cbxFont.Items.Assign(Screen.Fonts);
  cbxFont.Text := '宋体';
  cbxSize.Text := '11';
  FSummaryItemHeight := 20;
end;

function TFrmBaseEdtXls.GetCellText(SelectionRect: TRect;
  R1C1: Boolean): String;
begin
  Result := cxSpreadBook.CellsNameByRef(cxSpreadBook.ActivePage, SelectionRect);
end;

procedure TFrmBaseEdtXls.OpenSpreadSheet;
begin
  if OpenDialog.Execute then begin
    try
      try
        cxSpreadBook.LoadFromFile(OpenDialog.FileName);
      except
        raise ESpreadSheetError.CreateFmt('Invalid data in file %s',
          [OpenDialog.FileName])
      end;
    finally
      actShowGrid.Checked := cxSpreadBook.ShowGrid;
    end;
  end;
end;

procedure TFrmBaseEdtXls.PrintBtnClick(Sender: TObject);
var
  sDir, sFile:string;
begin
//  inherited;
  sDir := ExtractFilePath(ParamStr(0))+'temp\';
  if DirectoryExists(sDir)=False then MkDir(sDir);
  sFile := sDir + 'tmp'+FormatDatetime('yyyymmddhhnnss',Now)+'.xls';
  try
    cxSpreadBook.SaveToFile(sFile);
    ShellExecute(Handle,'print',PAnsiChar(sFile),nil,nil,SW_HIDE);
  finally
//    DeleteFile(sFile);
  end;
end;

procedure TFrmBaseEdtXls.SaveSpreadSheet;
var
  AFileName: string;
begin
  if SaveDialog.Execute then
  begin
    AFileName := ChangeFileExt(SaveDialog.FileName, '.xls');
    cxSpreadBook.SaveToFile(AFileName );
//    Self.Caption := AFileName;
  end;
end;

procedure TFrmBaseEdtXls.SetCellsStyle(AValuesSet: TStyleValueSet;
  AAlign: TcxHorzTextAlign; AFontSize: Integer; const AFontName: string;
  AStyles: TFontStyles);

  procedure SetValue(AFlag: TStyleValue; ANeedStyle: TFontStyle;
  var ASetStyles: TFontStyles);
  begin
    if AFlag in AValuesSet then
    begin
      if ANeedStyle in AStyles then
        Include(ASetStyles, ANeedStyle)
      else
        Exclude(ASetStyles, ANeedStyle);
    end;
  end;

var
  I, J: Integer;
  AStyle: TFontStyles;

begin
  with cxSpreadBook do
  try
    BeginUpdate;
    with ActiveSheet do
    begin
      for I := SelectionRect.Left to SelectionRect.Right do
        for J := SelectionRect.Top to SelectionRect.Bottom do
        with GetCellObject(I, J) do
        try
          with Style do
          begin
            AStyle := Font.Style;
            if svFontName in AValuesSet then
              Font.Name := AFontName;
            if svSize in AValuesSet then
              Font.Size := AFontSize;
            if svAlign in AValuesSet then
              HorzTextAlign := AAlign;
            SetValue(svBold, fsBold, AStyle);
            SetValue(svItalic, fsItalic, AStyle);
            SetValue(svUnderline, fsUnderline, AStyle);
            SetValue(svStrikeOut, fsStrikeOut, AStyle);
            Font.Style := AStyle;
          end;
        finally
          Free;
        end;
    end;
  finally
    EndUpdate;
    UpdateControl;
  end;

end;

procedure TFrmBaseEdtXls.SetStates;
var
  AStyle: TFontStyles;
begin
  with cxSpreadBook do
  begin
    with ActiveSheet.GetCellObject(ActiveSheet.SelectionRect.Left,
      ActiveSheet.SelectionRect.Top) do
    try
      tbLeftAlign.Down := DisplayTextAlignment in [dtaLEFT, dtaFILL, dtaJUSTIFY];
      tbCenterAlign.Down := DisplayTextAlignment in [dtaCenter];
      tbRightAlign.Down := DisplayTextAlignment in [dtaRight];
      AStyle := Style.Font.Style;
      tbBold.Down := fsBold in AStyle;
      tbItalic.Down := fsItalic in AStyle;
      tbUnderline.Down := fsUnderline in AStyle;
      tbStrikeOut.Down := fsStrikeOut in AStyle;
      edtCellEdit.Text := Text;
      cbxFont.Text := Style.Font.Name;
      cbxSize.Text := IntToStr(Style.Font.Size);
    finally
      Free;
    end;
    actBeveledLookandFeel.Checked := PainterType = ptOfficeXPStyle;
    actBufferedpaint.Checked := BufferedPaint;
    actShowcaptions.Checked := ShowCaptionBar;
    actShowgrid.Checked := ShowGrid;
    actShowheaders.Checked := ShowHeaders;
    actShowformulas.Checked := ShowFormulas;
    actR1C1Referencestyle.Checked := R1C1ReferenceStyle;
    actAutomaticcalc.Checked := AutoRecalc;
  end;
end;

procedure TFrmBaseEdtXls.SetTokenStyle(AToolButton: TToolbarButton97;
  AStyleValue: TStyleValue; AFontStyle: TFontStyle);
begin
  if AToolButton.Down then
    SetCellsStyle([AStyleValue], haGeneral, 0, '', [AFontStyle])
  else
    SetCellsStyle([AStyleValue], haGeneral, 0, '', []);
end;

procedure TFrmBaseEdtXls.tbBorderStyleClick(Sender: TObject);
var
  ARect: TRect;
begin
  ARect := tbBorderStyle.BoundsRect;
  ARect.TopLeft := Toolbar971.ClientToScreen(ARect.TopLeft);
  ARect.BottomRight := Toolbar971.ClientToScreen(ARect.BottomRight);
  tbBorderStyle.Down := True;
  pmBorders.Popup(ARect.Left, ARect.Bottom);
  tbBorderStyle.Down := False;
end;

procedure TFrmBaseEdtXls.mnuBordersClick(Sender: TObject);
var
  ARect: TRect;
  AKey, I: Integer;
const
  AOutBorders: array[0..11, TcxSSEdgeBorder] of TcxSSEdgeLineStyle =
    ((lsDefault, lsDefault, lsDefault, lsDefault),
     (lsNone, lsNone, lsNone, lsDouble),
     (lsNone, lsThin, lsNone, lsThick),
     (lsNone, lsNone, lsNone, lsThin),
     (lsNone, lsNone, lsNone, lsThick),
     (lsThin, lsThin, lsThin, lsThin),
     (lsThin, lsNone, lsNone, lsNone),
     (lsNone, lsThin, lsNone, lsThin),
     (lsThin, lsThin, lsThin, lsThin),
     (lsNone, lsNone, lsThin, lsNone),
     (lsNone, lsThin, lsNone, lsDouble),
     (lsThick, lsThick, lsThick, lsThick));

  AInBorders: array[Boolean] of TcxSSEdgeLineStyle = (lsDefault, lsThin);

  procedure SetHorzStyle(ARow: Integer; AStyle: TcxSSEdgeLineStyle);
  var
    I: Integer;
  begin
    if AStyle <> lsNone then
    begin
      for I := ARect.Left to ARect.Right do
      begin
        with cxSpreadBook.ActiveSheet.GetCellObject(I, ARow) do
        try
          if (AKey = 0) or (AStyle <> lsDefault) then
            Style.Borders[eTop].Style := AStyle;
        finally
          Free;
        end;
      end;
    end;
  end;

  procedure SetVertStyle(ACol: Integer; AStyle: TcxSSEdgeLineStyle);
  var
    I: Integer;
  begin
    if AStyle <> lsNone then
    begin
      for I := ARect.Top to ARect.Bottom do
      begin
        with cxSpreadBook.ActiveSheet.GetCellObject(ACol, I) do
        try
          if (AKey = 0) or (AStyle <> lsDefault) then
            Style.Borders[eLeft].Style := AStyle;
        finally
          Free;
        end;
      end;
    end;
  end;

begin
  cxSpreadBook.BeginUpdate;
  try
    ARect := cxSpreadBook.ActiveSheet.SelectionRect;
    AKey := (Sender as TMenuItem).ImageIndex;
    SetVertStyle(ARect.Left, AOutBorders[AKey, eLeft]);
    SetHorzStyle(ARect.Top, AOutBorders[AKey, eTop]);
    SetVertStyle(ARect.Right + 1, AOutBorders[AKey, eRight]);
    SetHorzStyle(ARect.Bottom + 1, AOutBorders[AKey, eBottom]);
    for I := ARect.Top + 1 to ARect.Bottom do
      SetHorzStyle(I, AInBorders[AKey = 5]);
    for I := ARect.Left + 1 to ARect.Right do
      SetVertStyle(I, AInBorders[AKey = 5]);
  finally
    cxSpreadBook.EndUpdate;
    cxSpreadBook.UpdateControl;
  end;

end;

procedure TFrmBaseEdtXls.mnuBordersDrawItem(Sender: TObject; ACanvas: TCanvas;
  ARect: TRect; Selected: Boolean);
begin
  if Selected then
    ACanvas.Brush.Color := clHighLight
  else
    ACanvas.Brush.Color := clMenu;
  ACanvas.Brush.Style := bsSolid;
  ACanvas.FillRect(ARect);
  imgBordersImages.Draw(ACanvas, ARect.Left + 2, ARect.Top + 2, (Sender as TMenuItem).ImageIndex);
end;

procedure TFrmBaseEdtXls.mnuBordersMeasureItem(Sender: TObject;
  ACanvas: TCanvas; var Width, Height: Integer);
begin
  Width := 14;
  Height := 24;
end;

procedure TFrmBaseEdtXls.PmDelColClick(Sender: TObject);
begin
  inherited;
  with cxSpreadBook do
    ActiveSheet.DeleteCells(ActiveSheet.SelectionRect, msAllCol);
  Modi := True;
end;

procedure TFrmBaseEdtXls.PmDelRowClick(Sender: TObject);
begin
  inherited;
  with cxSpreadBook do
    ActiveSheet.DeleteCells(ActiveSheet.SelectionRect, msAllRow);
  Modi := True;
end;

procedure TFrmBaseEdtXls.PmInsertSheetClick(Sender: TObject);
begin
  inherited;
  with cxSpreadBook do
    PageCount := PageCount + 1;
  Modi := True;
end;

procedure TFrmBaseEdtXls.PmDelSheetClick(Sender: TObject);
begin
  inherited;
  if cxSpreadBook.PageCount=1 then Exit;
  if MessageDlg('确实想删除当前工作表吗?',mtWarning,[mbYes,mbCancel],0,mbCancel)<>mrYes then Exit;
  cxSpreadBook.DeleteSheet(cxSpreadBook.ActivePage);
  Modi := True;
end;

procedure TFrmBaseEdtXls.PmInsertlColClick(Sender: TObject);
begin
  inherited;
  with cxSpreadBook do
    ActiveSheet.InsertCells(ActiveSheet.SelectionRect, msAllCol);
  Modi := True;
end;

end.
