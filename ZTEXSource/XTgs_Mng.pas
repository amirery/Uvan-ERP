unit XTgs_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxPC, cxControls, AutoPnl, StdCtrls, TntStdCtrls,
  TntExtCtrls, DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  XLSSheetData5, XLSReadWriteII5, RM_dset, RM_dbset, Xc12Utils5;

type
  TFrmXTgsMng = class(TFrmBase)
    PnlTop: TAutoPanel;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    TntLabel1: TTntLabel;
    BtnImport: TTntButton;
    BtnPrn: TTntButton;
    BtnClose: TTntButton;
    TntLabel2: TTntLabel;
    TntLabel3: TTntLabel;
    TntButton1: TTntButton;
    TntPOBox: TTntLabeledEdit;
    cdsXT1: TADOQuery;
    dsXT1: TDataSource;
    cdsXT2: TADOQuery;
    dsXT2: TDataSource;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1PONumber: TcxGridDBColumn;
    View1ProductCode: TcxGridDBColumn;
    View1DESC: TcxGridDBColumn;
    View1Qty: TcxGridDBColumn;
    View1Weight: TcxGridDBColumn;
    View1DBColumn: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Lv2: TcxGridLevel;
    View2PONumber: TcxGridDBColumn;
    View2SentFrom: TcxGridDBColumn;
    View2Dept: TcxGridDBColumn;
    View2Stores: TcxGridDBColumn;
    View2Carton: TcxGridDBColumn;
    View2ID: TcxGridDBColumn;
    MsgPnl: TAutoPanel;
    OpenTimer: TTimer;
    XLSR: TXLSReadWriteII5;
    ODlg1: TOpenDialog;
    RMXT1: TRMDBDataSet;
    RMXT2: TRMDBDataSet;
    procedure BtnCloseClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure TntButton1Click(Sender: TObject);
    procedure cxPage1Change(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View2ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View2ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure BtnImportClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure TntLabel2Click(Sender: TObject);
    procedure TntLabel3Click(Sender: TObject);
    procedure BtnPrnClick(Sender: TObject);
  private
    { Private declarations }

    FldList:TStringList;
    function GetTblName():string;
    function GetCurDT():TADOQuery;

    procedure OpenData;  //打开数据
    
    procedure LoadXTDataFromExcel(sFile:string);
    procedure GetFldList;  //读取字段列表
  public
    { Public declarations }
    property TblName:string read GetTblName;
    property CurDT:TADOQuery read GetCurDT;
  end;

var
  FrmXTgsMng: TFrmXTgsMng;


implementation

uses
  Sv_Data,MyPublic,Values,PreviewForm;

{$R *.dfm}

procedure TFrmXTgsMng.BtnCloseClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmXTgsMng.BtnImportClick(Sender: TObject);
begin
  inherited;
  if ODlg1.Execute=False then Exit;
  LoadXTDataFromExcel(ODlg1.FileName);
end;

procedure TFrmXTgsMng.BtnPrnClick(Sender: TObject);
var
  sRpt:string;
begin
  inherited;
  sRpt:=cxPage1.ActivePage.Caption;
  ViewReport(Self,sRpt,sRpt);
end;

procedure TFrmXTgsMng.cxPage1Change(Sender: TObject);
begin
  inherited;
  if CurDT.Active then Exit;
  OpenData;
end;

procedure TFrmXTgsMng.FormCreate(Sender: TObject);
begin
  inherited;
  FldList:=TStringList.Create;
end;

procedure TFrmXTgsMng.FormDestroy(Sender: TObject);
begin
  FldList.Free;
  inherited;

end;

function TFrmXTgsMng.GetCurDT: TADOQuery;
var
  sDtName:string;
  Cmp:TComponent;
  cdsDT:TADOQuery;
begin
  Result:=nil;
  sDtName:=Format('cdsXT%d',[cxPage1.ActivePageIndex+1]);
  Cmp:=FindComponent(sDtName);
  if Cmp=nil then begin
    MessageError(Format('错误:未发现数据集"%s",请联系管理员!',[sDtName]));
    Exit;
  end;
  if not (Cmp is TADOQuery) then begin
    MessageError(Format('错误:"%s"并非TAdoQuery,请联系管理员!',[sDtName]));
    Exit;
  end;
  cdsDt:=TADOQuery(Cmp);
  Result:=cdsDT;
end;


function TFrmXTgsMng.GetTblName: string;
var
  sTbl:string;
begin
  sTbl:=Format('生产_箱贴格式%d',[cxPage1.ActivePageIndex+1]);
  Result:=sTbl;
end;

procedure TFrmXTgsMng.OpenData;   //打开数据
var
  sPO,sTbl:string;
  cdsDT:TADOQuery;
begin
  sPO:=Trim(TntPOBox.Text);
  sTbl:=TblName;

  cdsDT:=GetCurDT();
  if cdsDT=nil then Exit;
  if cdsDt.Active then cdsDt.Close;
  cdsDt.SQL.Clear;
  cdsDt.SQL.Add('SELECT * FROM '+sTbl);
  cdsDt.SQL.Add('WHERE (1=1)');
  if sPO>'' then begin
    if FldValueExist(sTbl,'PONumber',sPO)=True then begin
      cdsDt.SQL.Add('  AND PONumber='+addYH(sPO));
    end else begin
      cdsDt.SQL.Add('  AND PONumber LIKE '+addYH('%'+sPO+'%'));
    end;
  end;
  cdsDt.SQL.Add('ORDER BY PONumber,ID ');

  MsgPnl.ShowPnlCenter('正在打开数据,请稍候......');
  View1.BeginUpdate;
  try
    try
      cdsDt.Open;
      MsgPnl.ShowPnlCenter('恭喜,数据已打开...',1500);
    except on E: Exception do
      ShowADOCError(cdsDt,E);
    end;
  finally
    View1.EndUpdate;
    MsgPnl.Hide;
  end;
end;

procedure TFrmXTgsMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled:=False;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  View2.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;
end;

procedure TFrmXTgsMng.TntButton1Click(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmXTgsMng.TntLabel2Click(Sender: TObject);
begin
  inherited;
  if CurDT.Active=False then Exit;
  CurDT.Append;
  CurDT.Post;
end;

procedure TFrmXTgsMng.TntLabel3Click(Sender: TObject);
var
  View:TcxGridDBTableView;
  cmp:TComponent;
begin
  inherited;
  cmp:=FindComponent(Format('View%d',[cxPage1.ActivePageIndex+1]));
  if cmp=nil then Exit;
  View:=TcxGridDBTableView(cmp);
  if View.Controller.SelectedRowCount=0 then begin
    MessageError('要删除,请先选择要删除的数据!');
    Exit;
  end;
  if MessageYesCancel('确认要删除选择的记录吗?')<>mrYes then Exit;
  View.Controller.DeleteSelection;
end;

procedure TFrmXTgsMng.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmXTgsMng.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmXTgsMng.View2ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View2.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmXTgsMng.View2ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View2.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmXTgsMng.GetFldList; //读取字段列表
var
  Col:Integer;
  sTxt,sFld:string;
begin
  FldList.Clear;
  for Col:= 0 to XLSR[0].LastCol do begin
    sTxt:=XLSR[0].AsString[Col,0];
    sTxt:=StringReplace(sTxt,' ','',[rfReplaceAll]);
    sTxt:=StringReplace(sTxt,'#','',[rfReplaceAll]);
    sTxt:=StringReplace(sTxt,'''','',[rfReplaceAll]);
    sTxt:=StringReplace(sTxt,'[','',[rfReplaceAll]);
    sTxt:=StringReplace(sTxt,']','',[rfReplaceAll]);

    sFld:=sTxt;
    if SameText('DESC',sFld) then sFld:=Format('[%s]',[sFld]);
    if SameText('PO',sFld) then sFld:='PONumber';
    FldList.Add(sFld);
  end;
end;

procedure TFrmXTgsMng.LoadXTDataFromExcel(sFile: string);
var
  cdsDT:TADOQuery;
  Row,Col:Integer;
  sTxt,sFld:string;
begin
  cdsDT:=CurDT;
  cdsDT.SQL.Clear;
  cdsDT.SQL.Text:=Format('SELECT * FROM %s WHERE ID=0',[TblName]);
  cdsDT.Open;

  MsgPnl.ShowPnlCenter(Format('正在导入"%s",请稍候....',[ExtractFileName(sFile)]));
  try
    XLSR.Filename:=sFile;
    XLSR.Read;
    XLSR.CalcDimensions;
    GetFldList; //读取字段列表
    for Row:=1 to XLSR[0].LastRow do begin
      cdsDT.Append;
      for Col:=0 to XLSR[0].LastCol do begin
        sFld:=FldList.Strings[Col];
        sFld:=StringReplace(sFld,'[','',[rfReplaceAll]);
        sFld:=StringReplace(sFld,']','',[rfReplaceAll]);
        if sFld='' then Continue;
        if SameText(sFld,'ID') then Continue;
        sTxt:=XLSR[0].AsString[Col,Row];
        MsgPnl.ShowPnlCenter(Format('正在导入"%s",请稍候....',[sTxt]));
        if cdsDT.FindField(sFld)=nil then Continue;
        SampleData(cdsDT,sFld,sTxt);
      end;
      if cdsDT.State in [dsInsert,dsEdit] then cdsDT.Post;
    end;
    cdsDT.First;
  finally
    MsgPnl.Hide;
  end;
end;

end.
