unit Fac_wkplanEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ActnList, StdActns, cxGridCustomPopupMenu, TypePublic,
  cxGridPopupMenu, Menus, DB, ADODB, ExtCtrls, Sign_RSFrame, StdCtrls, Buttons,
  cxTextEdit, cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, DateUtils,
  cxLabel, AutoPnl, Grids, DBGrids, TntDBGrids, cxDropDownEdit, cxCalendar,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxGridBandedTableView,
  cxGridDBBandedTableView;

type
  TFrmFacwkplanedt = class(TFrmBaseEdt)
    PnlHdr: TAutoPanel;
    PnlWork: TAutoPanel;
    PnlTool: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    InportRecBtn: TSpeedButton;
    LblWkDate: TLabel;
    WkDateEdit1: TcxDateEdit;
    btnExport: TSpeedButton;
    SaveDialog1: TSaveDialog;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    View1XH: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1XZ: TcxGridDBBandedColumn;
    View1SKU: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1KS: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1CL: TcxGridDBBandedColumn;
    View1LLYS: TcxGridDBBandedColumn;
    View1SB: TcxGridDBBandedColumn;
    View1XIANH: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1SB2: TcxGridDBBandedColumn;
    View1SB3: TcxGridDBBandedColumn;
    View1SB4: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1PCS: TcxGridDBBandedColumn;
    View1JHS: TcxGridDBBandedColumn;
    View1LJS: TcxGridDBBandedColumn;
    View1DayWCS: TcxGridDBBandedColumn;
    procedure AppRecBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure InportRecBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure DelRecBtnClick(Sender: TObject);
    procedure TntDBGrid1EditButtonClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure WkDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure View1DDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1SKUPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1MCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1SKUPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    FBllDate:TDateTime;  //当前单据日期
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
    procedure ReWriteKeyNo; override; //保存里重新写主表关键值
    procedure OnAfterSaveData;  override;  //保存后执行的代码
  end;

var
  FrmFacwkplanedt: TFrmFacwkplanedt;

procedure OpenFacwkplan(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit);

implementation

uses
  Sv_Data, MyPublic, Values, Product_New, Sel_DDH, Sel_CommTbl, Sel_PdtRptType;

{$R *.dfm}

procedure OpenFacwkplan(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit);
begin
  FrmFacwkplanedt := TFrmFacwkplanedt.Create(Application.MainForm);
  FrmFacwkplanedt.OpenNo := sOpenNO;
  FrmFacwkplanedt.BllState := aBllState;
  FrmFacwkplanedt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmFacwkplanedt, Application.MainForm);
end;

{ TFrmFacwkplanedt }

procedure TFrmFacwkplanedt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  cdsMain.Append;
end;

procedure TFrmFacwkplanedt.btnExportClick(Sender: TObject);
var
  toFile:string;
begin
  inherited;
  if SaveDialog1.Execute=False then Exit;
  toFile:=SaveDialog1.FileName;
  ExportDataSetToExcel(cdsMain,toFile,Caption,MsgPnl,View1);

//  FacWKExportToXls(cdsMain,toFile);  //将数据导出至Excel
  
end;

procedure TFrmFacwkplanedt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmFacwkplanedt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FBllDate:=GetDD(cdsMain,'日期');
  if YearOf(FBllDate)<1901 then begin
    FBllDate:=Date;
  end;
  WkDateEdit1.Date:=FBllDate;
end;

procedure TFrmFacwkplanedt.cdsMainNewRecord(DataSet: TDataSet);
var
  XH:string;
begin
  inherited;
  XH:=GetNextXHNo(cdsMain,4,'项号');
  SampleData(cdsMain,'项号',strtointdef(xh,0));
end;

procedure TFrmFacwkplanedt.DelRecBtnClick(Sender: TObject);
begin
  if View1.Controller.SelectedRowCount>0 then
    View1.Controller.DeleteSelection;
end;

procedure TFrmFacwkplanedt.DnRecBtnClick(Sender: TObject);
var
  Mark1:TBookmark;
  Xh1,Xh2:Integer;
begin
  if cdsMain.Eof or cdsMain.Bof then Exit;
  Mark1:=cdsMain.GetBookmark;
  Xh1:=GetII(cdsMain,'项号');
  cdsMain.Next;
  if cdsMain.Eof then Exit;
  Xh2:=GetII(cdsMain,'项号');
  SampleData(cdsMain,'项号',Xh1);
  cdsMain.GotoBookmark(Mark1);
  SampleData(cdsMain,'项号',Xh2);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  cdsMain.Sort:='';
  cdsMain.Sort:='项号';
  cdsMain.GotoBookmark(Mark1);
end;

procedure TFrmFacwkplanedt.FormCreate(Sender: TObject);
begin
  inherited;
  BllName:='车间工作日计划';
  MainTbl:='J_车间工作日计划';
  KeyFld:='批次号';
end;

procedure TFrmFacwkplanedt.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=VK_F4 then begin
    CopyTo(cdsMain.SQL.Text);
    MessageInformation(cdsMain.SQL.Text);
  end;
end;

function TFrmFacwkplanedt.GetNewKeyNo(OthTbl: string): string;
var
  sNo:string;
begin
  sNo:=FormatDateTime('yyyymmdd',Date);
  if FldValueExist('J_车间工作日计划','批次号',sNo)=True then begin
    sNo:=GetNextMaxNo('J_车间工作日计划','批次号',sNo+'-',1);
  end;
  Result:=sNo;
end;

procedure TFrmFacwkplanedt.InportRecBtnClick(Sender: TObject);
var
  uuid:string;
begin
  uuid:=GetSS(cdsMain,'UUID');
  ImportDataFromCTDMXView(cdsMain,'中文名称');  //从生产传递单明细导入数据
  if Modi then begin
    SaveBtn.Click;
    OpenData(OpenNo);
    if cdsMain.Locate('UUID',uuid,[])=False then cdsMain.First;
  end;
end;

procedure TFrmFacwkplanedt.OnAfterSaveData;
var
  vID:Integer;
begin
  inherited;
  if Assigned(LinkTbl) and LinkTbl.Active then begin
    vID:=GetII(LinkTbl,'ID');
    LinkTbl.Close;
    LinkTbl.Open;
    if LinkTbl.Locate('ID',vID,[])=False then LinkTbl.First;
  end;
end;

procedure TFrmFacwkplanedt.OpenData(sOpenNo: string);
var
  TranSQL:string;
begin
  if sOpenNo='' then sOpenNo:=GetNewKeyNo();
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT A.*,B.绣片数 AS 计划绣片数,B.入库绣片数 AS 绣片累计完成数,C.当天检验完成数 ');
  cdsMain.SQL.Add('FROM J_车间工作日计划 A ');
  cdsMain.SQL.Add('LEFT JOIN 生产传递单明细绣片View B ON B.LDuuid=A.LDuuid ');
  cdsMain.SQL.Add('LEFT JOIN 生产_绣片每日数View C ON C.LDuuid=A.LDuuid AND C.入库日期=A.日期 ');
  cdsMain.SQL.Add('WHERE A.批次号='+addYH(sOpenNo));
  cdsMain.SQL.Add('ORDER BY A.项号 ');
  try
    OpenNo:=sOpenNo;
    cdsMain.Open;
    if cdsMain.RecordCount=0 then cdsMain.Append;
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;    
  except on E: Exception do
    ShowADOCError(cdsMain,E);
  end;
end;

procedure TFrmFacwkplanedt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  View1.CreateDefaultFooter();
  FreshComboBox(View1KS,'F_产品款式','产品款式');
  FreshComboBox(View1XZ,'F_小组','小组');
end;

procedure TFrmFacwkplanedt.ReWriteKeyNo;  //保存里重新写主表关键值
var
  Mark:TBookmark;
begin
//  inherited;
  Mark:=cdsMain.GetBookmark;
  cdsMain.DisableControls;
  try
    cdsMain.First;
    while not cdsMain.Eof do begin
      SampleData(cdsMain,'批次号',OpenNo);
      SampleData(cdsMain,'日期',wkDateEdit1.Date,True);
      SampleData(cdsMain,'签审状态','');
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
    cdsMain.GotoBookmark(Mark);
  finally
    cdsMain.EnableControls;
  end;
end;

procedure TFrmFacwkplanedt.SaveBtnClick(Sender: TObject);
var
  Mark:TBookmark;
begin
  if OpenNo='' then OpenNo:=GetNewKeyNo();
  Mark:=cdsMain.GetBookmark;
  cdsMain.First;
  while not cdsMain.Eof do begin
    SampleData(cdsMain,'批次号',OpenNo);
    SampleData(cdsMain,'日期',FBllDate);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsMain.Next; 
  end;
  cdsMain.GotoBookmark(Mark);
  
  inherited;

end;

procedure TFrmFacwkplanedt.TntDBGrid1EditButtonClick(Sender: TObject);
var
  sFld,sDDH:string;
begin
  inherited;
  if Assigned(Sender)=False then Exit;
  sFld:=TTntDBGrid(Sender).SelectedField.FieldName;
  if sFld='订单号' then begin
    sDDH:=SelDDH(cdsMain);
    SampleData(cdsMain,'订单号',sDDH);
  end else
  if sFld='产品编号' then begin
    
  end;
end;

procedure TFrmFacwkplanedt.UpRecBtnClick(Sender: TObject);
var
  Mark1:TBookmark;
  Xh1,Xh2:Integer;
begin
  if cdsMain.Eof or cdsMain.Bof then Exit;
  Mark1:=cdsMain.GetBookmark;
  Xh1:=GetII(cdsMain,'项号');
  cdsMain.Prior;
  if cdsMain.Bof then Exit;
  Xh2:=GetII(cdsMain,'项号');
  SampleData(cdsMain,'项号',Xh1);
  cdsMain.GotoBookmark(Mark1);
  SampleData(cdsMain,'项号',Xh2);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  cdsMain.Sort:='';
  cdsMain.Sort:='项号';
  cdsMain.GotoBookmark(Mark1);
end;

procedure TFrmFacwkplanedt.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmFacwkplanedt.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmFacwkplanedt.View1DDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelDDH(cdsMain);
end;

procedure TFrmFacwkplanedt.View1MCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
  //  SelProduct(cdsMain);
end;

procedure TFrmFacwkplanedt.View1SKUPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
  //  SelProduct(cdsMain);
end;

procedure TFrmFacwkplanedt.View1SKUPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SKU:string;
begin
  inherited;
  SKU:=VarToStr(DisplayValue);
  SampleData(cdsMain,'产品编号',SKU);
  WrtProductInfo(SKU,cdsMain,True);

end;

procedure TFrmFacwkplanedt.WkDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FBllDate:=WkDateEdit1.Date;
end;

end.
