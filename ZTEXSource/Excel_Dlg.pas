unit Excel_Dlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxButtonEdit, StdCtrls, cxPC, Buttons, ComCtrls, XLSSheetData5,
  DB, ADODB, XLSReadWriteII5;

type
  TFrmExcelDlg = class(TForm)
    Image1: TImage;
    PnlExcel: TPanel;
    PnlPic: TPanel;
    Label1: TLabel;
    BoxFile: TcxButtonEdit;
    cxTab1: TcxTabControl;
    Label2: TLabel;
    PBar1: TProgressBar;
    OKBtn: TBitBtn;
    ExitBtn: TBitBtn;
    OpenDialog1: TOpenDialog;
    procedure BoxFilePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OKBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
  private
    { Private declarations }
    procedure initCxTab1(sFile:string);
    procedure LoadDataFromExcel(sFile:string);
    procedure LoadDataFromXlsSheet(Sht:TXLSWorksheet);   //从Sheet引入数据
  public
    { Public declarations }
    EDlgType:Integer;       //对话框类型
    AxlsFile:string;
    ASheetIdx:Integer;
    WrtSet:TDataSet;
  end;

var
  FrmExcelDlg: TFrmExcelDlg;

procedure OpenExcelDlg(aWrtSet:TDataSet);
function GetExcelFileSheet(var xlsFile:string;var SheetIdx:Integer):Boolean;

implementation

uses Sv_Data,MyPublic,Values;

{$R *.dfm}

procedure OpenExcelDlg(aWrtSet:TDataSet);
begin
  FrmExcelDlg:=TFrmExcelDlg.Create(Application.MainForm);
  FrmExcelDlg.WrtSet:=aWrtSet;
  FrmExcelDlg.EDlgType:=0;
  FrmExcelDlg.ShowModal;
  FrmExcelDlg.Free;
end;

function GetExcelFileSheet(var xlsFile:string;var SheetIdx:Integer):Boolean;
begin
  Result:=False;
  FrmExcelDlg:=TFrmExcelDlg.Create(Application.MainForm);
  FrmExcelDlg.AxlsFile:=xlsFile;
  FrmExcelDlg.ASheetIdx:=SheetIdx;
  FrmExcelDlg.EDlgType:=1;
  if FrmExcelDlg.ShowModal=mrOk then begin
    xlsFile:=FrmExcelDlg.AxlsFile;
    SheetIdx:=FrmExcelDlg.ASheetIdx;
    Result:=True;
  end;
  FrmExcelDlg.Free;
end;

procedure TFrmExcelDlg.BoxFilePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sFile:String;
begin
  if OpenDialog1.InitialDir='' then begin
    OpenDialog1.InitialDir:=GetEnvironmentVariable('USERPROFILE') + '\Desktop';
  end;
  if OpenDialog1.Execute=False then Exit;
  sFile:=OpenDialog1.FileName;
  BoxFile.Hint:=sFile;
  BoxFile.Text:=ExtractFileName(sFile);
  initCxTab1(sFile);
end;

procedure TFrmExcelDlg.ExitBtnClick(Sender: TObject);
begin
  ModalResult:=mrCancel;
end;

procedure TFrmExcelDlg.initCxTab1(sFile:string);
var
  XLSR:TXLSReadWriteII5;
  Idx:Integer;
begin
  XLSR:=TXLSReadWriteII5.Create(Self);
  try
    try
      XLSR.Filename:=sFile;
      XLSR.Read;
      cxTab1.Tabs.Clear;
      for Idx:= 0 to XLSR.Count-1 do begin
        cxTab1.Tabs.Add(XLSR[Idx].Name);
      end;
      cxTab1.TabIndex:=0;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    XLSR.Free;
  end;
end;

procedure TFrmExcelDlg.OKBtnClick(Sender: TObject);
var
  sFile:string;
begin
  OKBtn.Enabled:=False;
  try
    sFile:=BoxFile.Hint;
    if sFile='' then sFile:=Trim(BoxFile.Text);
    if sFile='' then begin
      MessageError('请选择需要导入的 Excel 文件名称!');
      Exit;
    end;
    if FileExists(sFile)=False then begin
      MessageError('文件不存在!'+#13+sFile);
      Exit;
    end;
    AxlsFile:=sFile;
    ASheetIdx:=cxTab1.TabIndex;
    if ASheetIdx=-1 then begin
      MessageError('请选择要导入的工作表!');
      Exit;
    end;
    if EDlgType=0 then begin
      LoadDataFromExcel(sFile);
      MessageConfirmation('OK,导入数据完成.');
    end;
  except on E: Exception do begin
    OKBtn.Enabled:=True;
    MessageError(E.Message);
  end;
  end;
  ModalResult:=mrOk;
end;

procedure TFrmExcelDlg.LoadDataFromExcel(sFile: string);
var
  XLSR:TXLSReadWriteII5;
  Kdx:Integer;
  Sht:TXLSWorksheet;
begin
  Kdx:=cxTab1.TabIndex;
  if Kdx=-1 then begin
    MessageError('请选择要导入的工作表!');
    Exit;
  end;
  XLSR:=TXLSReadWriteII5.Create(Self);
  try
    try
      XLSR.Filename:=sFile;
      XLSR.Read;
      Sht:=XLSR[Kdx];
      LoadDataFromXlsSheet(Sht);   //从Sheet引入数据
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    XLSR.Free;
  end;
end;

procedure TFrmExcelDlg.LoadDataFromXlsSheet(Sht: TXLSWorksheet);  //从Sheet引入数据
var
  Row,Col:Integer;
  FldList:TStrings;
  sTxt,sFld:string;
  TFld:TField;
begin
  if Assigned(WrtSet)=False then raise Exception.Create('WrtSet无法访问!');
  if WrtSet.Active then WrtSet.Open;
  FldList:=TStringList.Create;
  try
    PBar1.Position:=0;
    PBar1.Max:=Sht.LastRow*Sht.LastCol;
    PBar1.Update;
    for Col:=0 to Sht.LastCol do begin
      sTxt:=Sht.AsString[Col,0];
      FldList.Add(sTxt);
    end;
    for Row:=1 to Sht.LastRow do begin
      if Row>1 then WrtSet.Append;
      for Col:=0 to Sht.LastCol do begin
        PBar1.Position:=PBar1.Position+1;
        PBar1.Update;
        if Col>=FldList.Count then Continue;
        sFld:=FldList.Strings[Col];
        sTxt:=Sht.AsString[Col,Row];
        TFld:=WrtSet.FindField(sFld);
        if Assigned(TFld)=False then Continue;
        try
          if TFld.DataType in [ftSmallint, ftInteger, ftWord] then begin
            SampleData(WrtSet,sFld,StrToIntDef(sTxt,0));
          end else
          if TFld.DataType in [ftFloat, ftCurrency, ftBCD] then begin
            SampleData(WrtSet,sFld,StrToFloatDef(sTxt,0));
          end else
          if TFld.DataType in [ftBoolean] then begin
            SampleData(WrtSet,sFld,StrToBoolDef(sTxt,False));
          end else
          if TFld.DataType in [ftDate, ftTime, ftDateTime] then begin
            SampleData(WrtSet,sFld,Sht.AsDateTime[Col,Row],True);
          end else begin
            SampleData(WrtSet,sFld,sTxt);
          end;
        except on E: Exception do
          MessageError(E.Message);
        end;
      end;
      try
        if WrtSet.State in [dsInsert,dsEdit] then WrtSet.Post;
      except on E: Exception do
        WrtSet.Cancel;
      end;
    end;
  finally
    FldList.Free;
  end;
end;

end.
