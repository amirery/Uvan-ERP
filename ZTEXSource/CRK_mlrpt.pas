unit CRK_mlrpt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxButtonEdit, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Buttons, StdCtrls, AutoPnl,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxCurrencyEdit, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses,
  cxGridCustomView, cxGrid, ADODB, DateUtils, ComCtrls, cxMemo, cxDBEdit;

type
  TFrmCRKmlrpt = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlCond: TAutoPanel;
    LblRQ: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    BtnSee: TSpeedButton;
    BtnEpt: TSpeedButton;
    BtnPrn: TSpeedButton;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    BoxDDH: TcxButtonEdit;
    BtnImport: TSpeedButton;
    cdsRCK: TADOQuery;
    dsRCK: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    Lv1: TcxGridLevel;
    MsgPnl: TAutoPanel;
    View1RQ: TcxGridDBBandedColumn;
    View1LX: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1PM: TcxGridDBBandedColumn;
    View1MF: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1CKPS: TcxGridDBBandedColumn;
    View1CKMS: TcxGridDBBandedColumn;
    View1BZ: TcxGridDBBandedColumn;
    View1XJRQ: TcxGridDBBandedColumn;
    View1XJR: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    opDlg1: TOpenDialog;
    PBar: TProgressBar;
    RB1: TRadioButton;
    Label3: TLabel;
    RB2: TRadioButton;
    RB3: TRadioButton;
    cxDBMemo1: TcxDBMemo;
    Splitter1: TSplitter;
    View1BDDH: TcxGridDBBandedColumn;
    procedure BtnImportClick(Sender: TObject);
    procedure BtnSeeClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnEptClick(Sender: TObject);
    procedure BtnPrnClick(Sender: TObject);
    procedure RB1Click(Sender: TObject);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure View1CKPSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CKMSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
  private
    { Private declarations }
    procedure SetPnlTitle; //设置面板标题
    procedure OpenData;  //打开数据
  public
    { Public declarations }
  end;

var
  FrmCRKmlrpt: TFrmCRKmlrpt;

implementation

uses
  Sv_Data, MyPublic, Values, CRK_ImportXls, OrderNumberUtils, Sel_DDH, Sel_PdtRptType, PrintGrid;

{$R *.dfm}

procedure TFrmCRKmlrpt.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;    //打开数据
end;

procedure TFrmCRKmlrpt.ClassTimerTimer(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Date:=MonFirstDay(Date);
  cxDateEdit2.Date:=MonEndDay(Date);
  SetPnlTitle;  //设置面板标题
  BtnSee.Click;
  View1.LoadViewFromDB(SvData.ADOC,PUserName);
  View1.CreateDefaultFooter();
end;

procedure TFrmCRKmlrpt.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if YearOf(cxDateEdit1.Date)>1910 then begin
    cxDateEdit2.Date:=MonEndDay(cxDateEdit1.Date);
  end;
  SetPnlTitle;  //设置面板标题
  BtnSee.Click;
end;

procedure TFrmCRKmlrpt.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SetPnlTitle;  //设置面板标题
  BtnSee.Click;
end;

procedure TFrmCRKmlrpt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  try
    if cdsRCK.State in [dsInsert,dsEdit] then cdsRCK.Post;
  except on E: Exception do
    ShowADOCError(cdsRCK,E);
  end;
end;

procedure TFrmCRKmlrpt.OpenData;    //打开数据
var
  sDDH,TranSQL:string;
begin
  BtnSee.Enabled:=False;
  MsgPnl.ShowPnlCenter('正在查询数据中,请稍候......');
  try
    sDDH:=Trim(BoxDDH.Text);
    if cdsRCK.Active then cdsRCK.Close;
    TranSQL:='(1=1)';
    if YearOf(cxDateEdit1.Date)>1910 then begin
      TranSQL:=TranSQL+' AND CONVERT(VARCHAR(8),日期,112)>='+addYH(cxDateEdit1.Date);
    end;
    if YearOf(cxDateEdit2.Date)>1910 then begin
      TranSQL:=TranSQL+' AND CONVERT(VARCHAR(8),日期,112)<='+addYH(cxDateEdit2.Date);
    end;
    if sDDH>'' then begin
      TranSQL:=TranSQL+' AND 订单号 LIKE '+addYH('%'+sDDH+'%');
    end;
    if RB1.Checked then begin
      TranSQL:=TranSQL+' AND 出入库=''出库''';
    end else
    if RB2.Checked then begin
      TranSQL:=TranSQL+' AND 出入库=''入库''';
    end;
    ReplaceSQLSet(cdsRCK,TranSQL);
    try
      cdsRCK.Open;
      MsgPnl.ShowPnlCenter('恭喜,数据已打开.',1000);
    except on E: Exception do
      ShowADOCError(cdsRCK,E);
    end;
  finally
    MsgPnl.HidePnl();
    BtnSee.Enabled:=True;
  end;

end;

procedure TFrmCRKmlrpt.RB1Click(Sender: TObject);
begin
  inherited;
  BtnSee.Click;
end;

procedure TFrmCRKmlrpt.SetPnlTitle;   //设置面板标题
var
  vYea,vMon1,vMon2:Integer;
begin
  vYea:=YearOf(cxDateEdit1.Date);
  if vYea=0 then vYea:=YearOf(Date);
  vMon1:=MonthOf(cxDateEdit1.Date);
  vMon2:=MonthOf(cxDateEdit2.Date);
  if vMon1=vMon2 then begin
    PnlTitle.Caption:=Format('%d年%d月出入库报表',[vYea,vMon1]);
  end else begin
    PnlTitle.Caption:=Format('%d年%d-%d月出入库报表',[vYea,vMon1,vMon2]);
  end;

end;

procedure TFrmCRKmlrpt.View1CKMSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  oldVV,newVV:Double;
  Fld,Cngss,oldss,sTime:string;
begin
  inherited;
  Fld:='出库米数';
  oldVV:=GetFF(cdsRCK,Fld);
  newVV:=VariantAsNumber(DisplayValue);
  sTime:=FormatDateTime('yyyy-mm-dd hh:nn:ss',Now);
  Cngss:=Format('%s于%s修改%s:%.1f -> %.1f。',[PuserName,sTime,Fld,oldVV,newVV]);
  oldss:=GetSS(cdsRCK,'修改记录');
  if oldss>'' then oldss:=oldss+#13;
  oldss:=oldss+Cngss;
  SampleData(cdsRCK,Fld,newVV,3);
  SampleData(cdsRCK,'修改记录',oldss);
  if cdsRCK.State in [dsInsert,dsEdit] then cdsRCK.Post;
end;

procedure TFrmCRKmlrpt.View1CKPSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  oldVV,newVV:Double;
  Fld,Cngss,oldss,sTime:string;
begin
  inherited;
  Fld:='出库匹数';
  oldVV:=GetFF(cdsRCK,Fld);
  newVV:=VariantAsNumber(DisplayValue);
  sTime:=FormatDateTime('yyyy-mm-dd hh:nn:ss',Now);
  Cngss:=Format('%s于%s修改%s:%.1f -> %.1f。',[PuserName,sTime,Fld,oldVV,newVV]);
  oldss:=GetSS(cdsRCK,'修改记录');
  if oldss>'' then oldss:=oldss+#13;
  oldss:=oldss+Cngss;
  SampleData(cdsRCK,Fld,newVV,3);
  SampleData(cdsRCK,'修改记录',oldss);
  if cdsRCK.State in [dsInsert,dsEdit] then cdsRCK.Post;
end;

procedure TFrmCRKmlrpt.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCRKmlrpt.View1DDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDDH,FullDDH:string;
begin
  inherited;
  sDDH:=VarToStr(DisplayValue);
  FullDDH:=SmartCombineOrderNumbers(sDDH);  //转换为完整的订单号列表
  SampleData(cdsRCK,'订单号',sDDH);
  SampleData(cdsRCK,'完整订单号',FullDDH);
end;

procedure TFrmCRKmlrpt.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Xjr:string;
begin
  inherited;
  Xjr:=GetSS(cdsRCK,'新建人');
  AAllow:=SameText(Xjr,PuserName) or HasRight('AllowEdtMLCRKrpt');
end;

procedure TFrmCRKmlrpt.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sDDH:string;
begin
  inherited;
  sDDH:=SelDDH('');
  if sDDH='' then Exit;
  BoxDDH.Text:=sDDH;
  BtnSee.Click;
end;

procedure TFrmCRKmlrpt.BtnEptClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsRCK,'',PnlTitle.Caption,MsgPnl,View1);
end;

procedure TFrmCRKmlrpt.BtnImportClick(Sender: TObject);
begin
  inherited;
  LoadExcelFile(cdsRCK, MsgPnl);  //引入Excel文件数据
end;

procedure TFrmCRKmlrpt.BtnPrnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,PnlTitle.Caption);
end;

end.
