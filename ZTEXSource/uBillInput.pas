unit uBillInput;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls,
  Forms, Dialogs, DateUtils, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxButtonEdit,
  cxCurrencyEdit, cxDropDownEdit, cxGridCustomPopupMenu, cxGridPopupMenu,
  ADODB, cxGridLevel, cxGridCustomTableView, cxGridTableView,
    cxGridDBBandedTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxTextEdit, cxMaskEdit, cxMRUEdit, cxDBEdit, ComCtrls, Tabs,
  StdCtrls, Buttons, rxToolEdit, RXDBCtrl, DBCtrls, Mask, ExtCtrls, AutoPnl,
  cxMemo, Menus, StdActns, ActnList, cxCalendar, cxCheckBox, cxBlobEdit,
  cxGridBandedTableView, siComp, siLngLnk, XLSReadWriteII5, cxGroupBox;

type
  TFrmBillInput = class(TForm)
    Panel1: TAutoPanel;
    Panel2: TAutoPanel;
    adsBill: TADODataSet;
    adsBillDetail1: TADODataSet;
    adsBillDetail2: TADODataSet;
    adsBillDetail3: TADODataSet;
    dsBill: TDataSource;
    dsBillDetail1: TDataSource;
    dsBillDetail2: TDataSource;
    dsBillDetail3: TDataSource;
    adsFreightPort: TADODataSet;
    dsFreightPort: TDataSource;
    adsFreight: TADODataSet;
    dsFreight: TDataSource;
    BtnNew: TBitBtn;
    BtnDelete: TBitBtn;
    BtnClose: TBitBtn;
    BtnOpen: TBitBtn;
    adqTemp: TADOQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Label6: TLabel;
    Label7: TLabel;
    DataSource1: TDataSource;
    adqExproduct: TADOQuery;
    adqBGTEMP: TADOQuery;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSet1: TTabSet;
    AdqSelect: TADOQuery;
    Panel3: TAutoPanel;
    Panel6: TAutoPanel;
    Bevel2: TBevel;
    InsRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    CopyRecBtn: TSpeedButton;
    Panel7: TAutoPanel;
    YfBtn: TSpeedButton;
    BgBtn: TSpeedButton;
    QtBtn: TSpeedButton;
    cxPopupMenu: TcxGridPopupMenu;
    BtnSave: TBitBtn;
    FPBtn: TBitBtn;
    Label8: TLabel;
    TabSheet3: TTabSheet;
    AppRecBtn: TSpeedButton;
    BtnCust: TSpeedButton;
    sbtnSelectFactory: TSpeedButton;
    adsBillDetail4: TADODataSet;
    dsBillDetail4: TDataSource;
    adsBillDetail5: TADODataSet;
    dsBillDetail5: TDataSource;
    YfZxBtn: TSpeedButton;
    BgZxBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    MsgPnl: TPanel;
    Label50: TLabel;
    SpeedButton1: TSpeedButton;
    PBar: TProgressBar;
    PopupMenu1: TPopupMenu;
    MnuA1: TMenuItem;
    MnuB1: TMenuItem;
    MnuB2: TMenuItem;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    Cut1: TMenuItem;
    Cut2: TMenuItem;
    Paste1: TMenuItem;
    Delete1: TMenuItem;
    Copy1: TMenuItem;
    Label59: TLabel;
    KHDDHBox: TcxDBTextEdit;
    N1: TMenuItem;
    StopBatchMnu: TMenuItem;
    DBEditInvoice: TcxButtonEdit;
    N2: TMenuItem;
    N3: TMenuItem;
    inportHtMnu: TMenuItem;
    inportBtn: TSpeedButton;
    siLangLinked1: TsiLangLinked;
    XlsInport: TSpeedButton;
    FPRQBox: TcxDBDateEdit;
    DBCBoxYWY: TcxDBComboBox;
    Panel4: TAutoPanel;
    Label10: TLabel;
    Label19: TLabel;
    LBLFHR: TLabel;
    LblZMT: TLabel;
    LBLTZR: TLabel;
    LblJGTK: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label57: TLabel;
    Label61: TLabel;
    LBLHDMC: TLabel;
    Label66: TLabel;
    Label68: TLabel;
    Label2: TLabel;
    LBLSHR: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    LblKCRQ: TLabel;
    Labeljcbh: TLabel;
    LblKhjc: TLabel;
    LBLBGR: TLabel;
    LBLSPMX: TLabel;
    LblDTRQ: TLabel;
    Label1: TLabel;
    TDHBox: TcxDBTextEdit;
    YSFSBox: TcxDBComboBox;
    HDMCBox: TcxDBMRUEdit;
    CMHCBox: TcxDBTextEdit;
    HYDBox: TcxDBTextEdit;
    XFHBox: TcxDBTextEdit;
    GXCCBox: TcxDBTextEdit;
    KCRQBox: TcxDBDateEdit;
    JCBHBox: TcxDBTextEdit;
    EditCID: TcxDBButtonEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    MYGBBox: TcxDBComboBox;
    BGRBox: TcxDBMemo;
    FHRBox: TcxDBMemo;
    SHRBox: TcxDBMemo;
    TZRBox: TcxDBMemo;
    ZMTBox: TcxDBMemo;
    SPMXBox: TcxDBMemo;
    QYGBox: TcxDBComboBox;
    MDGBox: TcxDBComboBox;
    TDRQBox: TcxDBDateEdit;
    JGTKBox: TcxDBComboBox;
    JHFSBox: TcxDBComboBox;
    MYFSBox: TcxDBComboBox;
    DBCBoxRate: TcxDBComboBox;
    LblDZTT: TLabel;
    DZTTBox: TcxDBComboBox;
    LBLTTDZ: TLabel;
    TTDZBox: TcxDBMemo;
    PnlAdd: TAutoPanel;
    Label5: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label51: TLabel;
    cxDBMemo1: TcxDBMemo;
    ZSLBox: TcxDBTextEdit;
    ZJEBox: TcxDBTextEdit;
    ZJSBox: TcxDBTextEdit;
    ZMZBox: TcxDBTextEdit;
    ZJZBox: TcxDBTextEdit;
    ZTJBox: TcxDBTextEdit;
    CBoxPackCn: TcxDBComboBox;
    CBoxPackEn: TcxDBComboBox;
    PrintBtn: TBitBtn;
    N4: TMenuItem;
    saveGridMnu: TMenuItem;
    cxGroupBox1: TcxGroupBox;
    cxDBMemo2: TcxDBMemo;
    cxGroupBox2: TcxGroupBox;
    cxDBMemo3: TcxDBMemo;
    lblBGTT: TLabel;
    BGTTBox: TcxDBComboBox;
    LoadGridMnu: TMenuItem;
    SetGridMnu: TMenuItem;
    GridPnl: TAutoPanel;
    SbysGrpBox: TGroupBox;
    SBysBox: TcxDBMemo;
    cxGrid: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1ZWMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1Color: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1HGBM: TcxGridDBColumn;
    View1HH: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1BZFS: TcxGridDBColumn;
    View1DXS: TcxGridDBColumn;
    View1JS: TcxGridDBColumn;
    View1JSDW: TcxGridDBColumn;
    View1XHAO: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1LEN: TcxGridDBColumn;
    View1WID: TcxGridDBColumn;
    View1HIGH: TcxGridDBColumn;
    View1DJTJ: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1DJMZ: TcxGridDBColumn;
    View1HJMZ: TcxGridDBColumn;
    View1DJJZ: TcxGridDBColumn;
    View1HJJZ: TcxGridDBColumn;
    View1GC: TcxGridDBColumn;
    View1SPMX: TcxGridDBColumn;
    View1CZ: TcxGridDBColumn;
    View1Cate: TcxGridDBColumn;
    View1PP: TcxGridDBColumn;
    View1TSL: TcxGridDBColumn;
    View1TSJE: TcxGridDBColumn;
    GridTBGHH: TcxGridDBColumn;
    View1BGJE: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    View1YF: TcxGridDBColumn;
    View1BF: TcxGridDBColumn;
    View1SLCE: TcxGridDBColumn;
    Level1: TcxGridLevel;
    Label3: TLabel;
    Label4: TLabel;
    BFJEBox: TcxDBTextEdit;
    YFJEBox: TcxDBTextEdit;
    Label9: TLabel;
    HxdhBox: TcxDBTextEdit;
    LblFHRQ: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label11: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtnCloseClick(Sender: TObject);
    procedure BtnNewClick(Sender: TObject);
    procedure BtnSaveClick(Sender: TObject);
    procedure BtnDeleteClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure adsBillDetail1AfterOpen(DataSet: TDataSet);
    procedure adsBillDetail1AfterClose(DataSet: TDataSet);
    procedure adsBillAfterEdit(DataSet: TDataSet);
    procedure adsBillNewRecord(DataSet: TDataSet);
    procedure BtnOpenClick(Sender: TObject);
    procedure sbtnSelForeintClientClick(Sender: TObject);
    procedure adsFreightPortNewRecord(DataSet: TDataSet);
    procedure adsFreightPortBeforePost(DataSet: TDataSet);
    procedure adsBillAfterOpen(DataSet: TDataSet);
    procedure GridTVDBColumn7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure YfBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure adsBillDetail1AfterDelete(DataSet: TDataSet);
    procedure TabSet1Change(Sender: TObject; NewTab: Integer;
      var AllowChange: Boolean);
    procedure sbtnSelectFactoryClick(Sender: TObject);
    procedure GridTVDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure CopyRecBtnClick(Sender: TObject);
    procedure InsRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure adsBillDetail1NewRecord(DataSet: TDataSet);
    procedure GridTVDBColumn17PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn20PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn25PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn26PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn27PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn28PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn29PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn30PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn31PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn32PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDBColumn33PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure DZTTBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure DBComboBox5PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure DBEditInvoicePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DBEditInvoicePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MnuB1Click(Sender: TObject);
    procedure MnuB2Click(Sender: TObject);
    procedure cxDBDateEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure adsBillDetail1BeforePost(DataSet: TDataSet);
    procedure DBMemo1DblClick(Sender: TObject);
    procedure cxEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cxEdit1PropertiesButtonClick(Sender: TObject);
    procedure GridTVSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVDXSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVJSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GridTVCPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure View1SLDWHeaderClick(Sender: TObject);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure GridTBGHHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure inportBtnClick(Sender: TObject);
    procedure GridTVSGDJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View2KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GridTVGCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GridTVGCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure GridTVYYFSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure adsBillDetail2BeforePost(DataSet: TDataSet);
    procedure GridTVTSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure XlsInportClick(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure EditCIDPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure inportHtMnuClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure DZTTBoxPropertiesCloseUp(Sender: TObject);
    procedure saveGridMnuClick(Sender: TObject);
    procedure cxDBMemo1DblClick(Sender: TObject);
    procedure BGTTBoxPropertiesCloseUp(Sender: TObject);
    procedure BGTTBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure LoadGridMnuClick(Sender: TObject);
    procedure SetGridMnuClick(Sender: TObject);
  private
    { Private; declarations }
    FHasLinkWxhth: string;
    FStopBatch: Boolean; //禁止批量复制
    FLocateXh: string;
    FDisRun: Boolean;
    FDataTag: Integer;
    FMaxXh1, FMaxXh2, FMaxXh3, FMaxXh4, FMaxXh5: string;
      //记录表的最大序号
    IsAppand: Boolean;
    DisRun: Boolean; //在某些情况下禁止运行某些程序代码
    FBillNo: string;
    FModiData: Boolean; //Add By PGT
    FIsNew: Boolean; //Add By Pgt
    FCanModi: Boolean; //Add By Pgt
    UpdateError: integer;
      //更新数据到服务器是否发生错误 -1 没有发生错误
    //  function GetNewInvoiceNo(CID:string):String; //得到新的发票号
    CanNotSave: Boolean; //标识对数据的更改是否需要保存到服务器

    procedure SetDataTag(const Value: Integer);
    procedure ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
    procedure HidePnl;

    procedure ZBGCopyTable(SourTbl, TargetTbl: TDataSet; Rate: Currency = 9.4);
      //对两个表进行记录拷贝
    procedure TotalBGTable; //对报关表进行数据汇总小计总计
    procedure WriteContractDetail(DataSet: TDataSet; CPBH: string; ZCount:
      integer);
      //根据产品编号,数量,从出口合同得到合同号及其它产品资料
    procedure CheckIfBillNOExist;
      //检查当前的号码是否存在,如存在,新号码
    procedure DelOneBill(DelNo: string); //删除一个单证数据  //Add By Pgt

    function GetModiData: Boolean; //Add By PGT
    procedure SetModiData(const Value: Boolean); //Add By Pgt
    procedure SetIsNew(const Value: Boolean); //Add By Pgt
    procedure SetCanModi(const Value: Boolean); //Add By Pgt
    procedure SetBillNo(const Value: string); //Add By Pgt
    procedure UpdateCommInfoFromContract(Hth, Cpbh: string; WriteDt: TDataSet =
      nil); //从合同中更新产品信息
    procedure UpDateBillFromContract(Hth: string);
      //从合同中更新单证数据
    procedure SortByXhColumn; //根据序号列排序
    procedure CalcTsJe(DSet: TDataSet); //计算退税金额
    procedure UpdateClientByKhJc(KhJc: string); //根据客户简称刷新数据
    procedure GetWxhtDataByWxID(WriSet: TDataSet; WxID: Integer); //根据外销ID获取数据
    procedure GetWxhtBaseInfo(Hth:string);  //获取外销合同的基础数据
    procedure CalcBGJE(DataSet: TDataSet; CalcAllRec: Boolean = False);
      //计算报关金额(False时仅当前记录)
    procedure GetBTHMXTOMxSJ4(aFPH: string);
      //将备妥货明细数据复制至明细数据四五
    procedure UpdateGfInfo(DwBH: string); //根据厂家编号更新资料
    procedure myTerminate(Sender: TObject; isSaveOK: Boolean);
    procedure BtnSaveClick2(Sender: TObject);
    procedure processBeforeSaveData; //保存前处理数据
    procedure processKHDDH(HList:Tstrings);  //处理客户订单号
    procedure InportFromExcel(sFile:string);  //从Excel中导入数据
    procedure ChangeBillNo(NewBillNo:string);   //修改单据号码
    procedure GetCurCPZwInfo(DataSet:TDataSet);  //获取当前记录的产品中文信息
    procedure VaildDzTT(BillTitle:string);  //单证抬头
    procedure VaildBGTT(BillTitle:string);  //单证抬头
  public
    { Public declarations }
    XhWid: Integer; //序号字段的宽度
    LinkTbl: TDataSet;
    function GetNewInvoiceNo(BTT: string = ''): string; //得到新的发票号
    function OpenBillDlg: string; //打开单证
    procedure OpenBillData(InvNo: string = '');
      //打开单证数据(信用证条款.统计资料.货运港口信息.明细数据)
    property ModiData: Boolean read FModiData write SetModiData; //Add By Pgt
    property IsNew: Boolean read FIsNew write SetIsNew; //Add By Pgt
    property CanModi: Boolean read FCanModi write SetCanModi; //Add By Pgt
    property BillNo: string read FBillNo write SetBillNo;
    property DataTag: Integer read FDataTag write SetDataTag ;
  end;

procedure OpenBill(aOpenNO: string; ALinkTbl: TdataSet = nil; ACanModi: Boolean
  = True; MdiChild: Boolean = True); //打开单证数据

var
  FrmBillInput: TFrmBillInput;

implementation

uses Sv_Data, Values, uSelectProduct, uCopyBillDetail, DbMemo,
  uOpenBill, uSelectContractDetail, uExportProductSelect, MyPublic,
  Set_Color, SelClient, Sel_Tbl, Move_Rec, Set_MustInput, CateCreateUnit,
  Get_Pswd, Wait, Sel_CommTbl, SaveThread, SelDzForm, MxEditGrid_Set, Product_New;

{$R *.dfm}

var
  BGRes: integer = 1; //报关资源

procedure TFrmBillInput.myTerminate(Sender: TObject; isSaveOK: Boolean);
var
  Proc: TDataSetNotifyEvent;
begin
  if isSaveOK then begin
    FModiData := False;
    FreeWait;
//    BtnSave.Enabled:=False;
//    Set_Prop(GetComputerName + '上次单证号码', BillNo);
//    if Assigned(LinkTbl) and LinkTbl.Active then begin
//      Proc := LinkTbl.AfterScroll;
//      LinkTbl.AfterScroll := nil;
//      if LinkTbl.Locate('发票号', BillNo, []) = False then begin
//        LinkTbl.Append;
//        CopyRecord(adsBill, LinkTbl);
//      end;
//      LinkTbl.AfterScroll := Proc;
//    end;
  end else begin
    FreeWait;
    BtnSaveClick2(BtnSave);
  end;
end;

procedure OpenBill(aOpenNO: string; ALinkTbl: TdataSet = nil; ACanModi: Boolean
  = True; MdiChild: Boolean = True); //打开单证数据
begin
  ShowWait('正在打开数据,请稍候...');
  FrmBillInput := TFrmBillInput.Create(Application.MainForm);
  FrmBillInput.BillNo := aOpenNo;
  FrmBillInput.CanModi := aCanModi;
  FrmBillInput.LinkTbl := aLinkTbl;
  if MdiChild then begin
    ShowMdiForm(FrmBillInput, Application.MainForm);
  end
  else begin
    FrmBillInput.ShowModal;
    FrmBillInput.Free;
  end;
  FreeWait;
end;

procedure TFrmBillInput.SetDataTag(const Value: Integer);
begin
  if FDataTag = Value then Exit;
  FDataTag := Value;
end;

procedure TFrmBillInput.SetGridMnuClick(Sender: TObject);
begin
  SetBillMxGrid(stBill,BillMxType[DataTag],View1);   //保存当前表格格式
end;

procedure TFrmBillInput.ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
begin
  if MsgPnl.Visible = False then begin
    MsgPnl.Visible := True;
    MsgPnl.Left := (Width - MsgPnl.Width) div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) div 2;
  end;
  MsgPnl.BringToFront;
  if aMax <> -1 then PBar.Max := aMax;
  if aPos <> -1 then begin
    if aPos = 1 then
      PBar.Position := PBar.Position + 1
    else
      PBar.Position := aPos;
  end;
  Application.ProcessMessages;
end;

procedure TFrmBillInput.HidePnl;
begin
  if MsgPnl.Visible = True then begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
    Label50.Caption := '正在导入商品数据,请等待....';
  end;
end;

procedure TFrmBillInput.inportBtnClick(Sender: TObject);
var
  CID, Id, SelIds: string;
  TS, Vs: TStrings;
  SQLlike: string;
  DataSet: TDataSet;
  Idx, j, WxID: integer;
  CjBh, Cond: string; //   KhJC,
  Qry: TADOQuery;
  MTbl, MxTbl, RQfld: string;
begin
  if AdsBill.Active = False then
    Exit;
  DataSet := View1.DataController.DataSet;

  if Assigned(DataSet) = False then Exit;
  if DataSet.Active = False then Exit;

  if DataTag in [0, 1, 2] then begin
    MTbl := '外销合同';
    MxTbl := '外销合同明细';
    RQfld := '日期';
  end else begin
    MTbl := '备妥货通知单';
    MxTbl := '备妥货通知单明细';
    RQfld := '日期';
  end;
  Cond := 'Where (1=1)';
  CID := SelTbl(MTbl, '合同号', Cond, RQfld, '合同号,日期,客户简称,外币币别,目的港口,业务员名称,品名简述', True);
  if CID <> '' then begin
    Vs := TStringList.Create;
    Ts := TStringList.Create;
    SetStrtoList(Cid, Vs); //将合同号转换为列表
    CjBh := '';
    for Idx := 0 to Vs.Count - 1 do begin
      Cid := Trim(Vs.Strings[Idx]); //发运单号
      Ts.Clear;
      SelIds := SelCommTbl(MxTbl, '合同号=' + addYH(CID));
      SetStrToList(SelIds, TS);
      if Assigned(Ts) and (Ts.Count > 0) then
        begin //导入合同明细数据数据
        SQLlike := ZConvertIDSQLFmt(TS);
        Qry := TADOQuery.Create(Self);
        Qry.Connection := SvData.ADOC;
        Qry.SQL.Text := 'Select * From ' + MXtbl;
        if TS.IndexOf('ALLID') = -1 then begin
          Qry.SQL.Add(' Where (ID in ' + SQLlike + ') and (合同号=' +
            addYH(CID) + ')');
          Qry.SQL.Add('Order By 序号');
        end
        else begin
          Qry.SQL.Add(' Where (合同号=' + AddYH(CID) + ')');
          Qry.SQL.Add('Order By 序号');
        end;
        try
          try
            CopyTo(Qry.SQL.Text);
            Qry.Open;
          except
            CopyTo(Qry.SQL.Text);
            ShowADOCError();
          end;
          Qry.First;
          ShowPnl(0, Qry.RecordCount);
          if TS.IndexOf('ALLID') = -1 then begin //部分数据
            for J := 0 to TS.Count - 1 do begin
              ShowPnl(1);
              Id := Trim(Ts.Strings[J]);
              if Qry.Locate('ID', StrtoIntDef(Id, 0), []) then begin
                DataSet.Append;
                CopyRecord(Qry,DataSet,'序号,ID');
                SampleData(DataSet, '外销ID', Qry, 'ID');
                SampleData(DataSet, '订单号', Qry, '合同号');
                SampleData(DataSet, '单价', Qry, '产品单价');
                SampleData(DataSet, '金额', Qry, '总金额');
                SampleData(DataSet, '件数', Qry, '包装件数');
                SampleData(DataSet, '数量', Qry, '产品数量');
                SampleData(DataSet, '合计毛重', Qry, '毛重');
                SampleData(DataSet, '合计净重', Qry, '净重');
                SampleData(DataSet, '换汇成本', '收购单价', '单价', 3, '/');
                CalcBGJE(DataSet, False); //计算报关金额(仅当前记录)
                GetCurCPZwInfo(DataSet);  //获取当前记录的产品中文信息
              end;
            end;
          end else begin //全拷贝
            while not Qry.Eof do begin
              ShowPnl(1);
              DataSet.Append;
              CopyRecord(Qry,DataSet,'序号,ID');
              SampleData(DataSet, '外销ID', Qry, 'ID');
              SampleData(DataSet, '订单号', Qry, '合同号');
              SampleData(DataSet, '单价', Qry, '产品单价');
              SampleData(DataSet, '金额', Qry, '总金额');
              SampleData(DataSet, '件数', Qry, '包装件数');
              SampleData(DataSet, '数量', Qry, '产品数量');
              SampleData(DataSet, '合计毛重', Qry, '毛重');
              SampleData(DataSet, '合计净重', Qry, '净重');
              SampleData(DataSet, '换汇成本', '收购单价', '单价', 3, '/');
              CalcBGJE(DataSet, False); //计算报关金额(仅当前记录)
              GetCurCPZwInfo(DataSet);  //获取当前记录的产品中文信息
              Qry.Next;
            end;
          end;
        finally
          Qry.Free;
        end;
      end;
    end;
    HidePnl;
    if Assigned(TS) then Ts.Free;
    if Assigned(VS) then Vs.Free;
  end;
end;

procedure TFrmBillInput.UpdateClientByKhJc(KhJc: string);
  //根据客户简称刷新数据
var
  Qry: TADOQuery;
  KhInfo: string;
begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Text := 'Select * From 客户表';
    Qry.SQL.Add('Where 客户简称=' + AddYH(KhJc));
    Qry.Open;
    if Qry.RecordCount > 0 then begin
      Khinfo := GetSS(Qry,'客户名称') + #13#10;
      KhInfo := KhInfo + GetSS(Qry,'客户地址') + #13#10;
      KhInfo := KhInfo + 'TEL:' + GetSS(Qry,'客户电话');
      SampleData(adsBill, '客户编号', Qry, '客户编号');
      SampleData(adsBill, '客户简称', Qry, '客户简称');
      SampleData(adsBill, '客户名称', Qry, '客户名称');
      SampleData(adsBill, '客户地址', Qry, '客户地址');
      SampleData(adsBill, '客户传真', Qry, '客户传真');
      SampleData(adsBill, '收货人', KhInfo);
      SampleData(adsBill, '抬头人', KhInfo);
      SampleData(adsBill, '通知人', KhInfo);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.UpDateBillFromContract(Hth: string);
  //从合同中更新单证数据
var
  Qry: TAdoQuery;
  i: integer;
  s: string;
  Jgtk, KhJc, Ysfs: string;
begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 外销合同';
  Qry.SQL.Add('Where 合同号=''' + Hth + '''');
  try
    Qry.Open;
    if Qry.RecordCount > 0 then begin
      adsBill.Edit;
      if (adsFreightPort.RecordCount = 0) then begin
        adsFreightPort.Append;
        SampleData(adsFreightPort,'发票号',adsBill,'发票号');
      end;
      adsFreightPort.Edit;
      adsFreight.Edit;
      adsFreight.FieldByName('运费金额').AsFloat :=
        Qry.FieldByName('海运运费').AsFloat;
      //      If Trim(adsBill.FieldByName('单证抬头').AsString) = '' Then Begin
      //        adsBill.FieldByName('单证抬头').AsString := Qry.FieldByName('本公司名称').AsString;
      //        adsBill.FieldByName('抬头地址').AsString := GetFldValue('公司名称','英文地址','英文名称='''+Trim(Qry.FieldByName('本公司名称').AsString)+'''');
      //      End;
      Jgtk := UpperCase(Trim(Qry.FieldByName('价格条款').AsString));
      if JGtk = 'FOB' then
        adsFreight.FieldByName('运费条款').AsString := 'FREIGHT COLLECT'
      else
        adsFreight.FieldByName('运费条款').AsString := 'FREIGHT PREPAID';
      adsBill.FieldByName('成交条件').AsString := JGTK; // 价格条款
      adsBill.FieldByName('结汇方式').AsString :=
        Qry.FieldByName('付款方式').AsString;
      adsBill.FieldByName('天数').AsString :=
        Qry.FieldByName('天数').AsString;
      adsBill.FieldByName('币制').AsString :=
        Qry.FieldByName('外币币别').AsString;
      adsBill.FieldByName('代理公司').AsString :=
        Qry.FieldByName('代理公司').AsString;
      adsBill.FieldByName('币制').AsString :=
        Qry.FieldByName('外币币别').AsString;

      Ysfs := UpperCase(Trim(Qry.FieldByName('运输方式').AsString));
      if Pos('AIR', YSFS) > 0 then begin
        adsFreightPort.FieldByName('提单份数New').AsString :=
          'ONE ORIGINAL';
      end
      else
        adsFreightPort.FieldByName('提单份数New').AsString := '3+3 COPIES';

      adsBill.FieldByName('贸易国别').AsString :=
        Qry.FieldByName('国别').AsString;
      adsBill.FieldByName('总唛头').AsString :=
        Qry.FieldByName('船唛').AsString;
      adsBill.FieldByName('汇率').AsString :=
        Qry.FieldByName('折人民币汇率').AsString;
      adsBill.FieldByName('贸易性质').AsString :=
        Qry.FieldByName('贸易方式').AsString;

      adsFreightPort.FieldByName('消费国').AsString :=
        Qry.FieldByName('国别').AsString;
      adsFreightPort.FieldByName('运抵国').AsString :=
        Qry.FieldByName('国别').AsString;
      adsFreightPort.FieldByName('起运港').AsString :=
        Qry.FieldByName('起运港口').AsString;
      adsFreightPort.FieldByName('目的港').AsString :=
        Qry.FieldByName('目的港口').AsString;
      adsFreightPort.FieldByName('转运港').AsString :=
        Qry.FieldByName('目的港口').AsString;
      adsFreightPort.FieldByName('运输方式').AsString := YSFS;
        //Qry.FieldByName('运输方式').AsString;
      adsFreightPort.FieldByName('特殊条款').AsString :=
        Qry.FieldByName('补充条款').AsString;
      adsFreightPort.FieldByName('装运期').AsDateTime :=
        Qry.FieldByName('装船时间').AsDateTime;

      KhJc := Trim(Qry.FieldByName('客户简称').AsString);
      UpdateClientByKhJc(KhJc); //根据客户简称刷新数据

      for i := 0 to qry.FieldCount - 1 do
        s := s + qry.Fields[i].FullName + #13;
      adsBill.Edit;
      adsBill.FieldByName('总唛头').AsString :=
        Qry.FieldByName('船唛').AsString;
      adsBill.FieldByName('业务员名称').AsString :=
        Qry.FieldByName('业务员名称').AsString;

    end;
    Qry.Close;

    with Qry do begin
      Close;
      Sql.Clear;
      Sql.Add('Select * from  装运记录 ');
      Sql.Add(' where 合同号=''' + Hth + '''');
      open;

      if not eof then begin
        AdsBill.Edit;
        AdsBill.FieldByName('发票号').AsString :=
          FieldByName('发票号码').AsString;
        if adsFreightPort.RecordCount = 0 then
          adsFreightPort.Append;
        adsFreightPort.FieldByName('发票号').AsString :=
          FieldByName('发票号码').AsString;
        adsFreightPort.Edit;
        adsFreightPort.FieldByName('装运期').AsDateTime :=
          FieldByName('拖柜').AsDateTime;
        adsFreightPort.FieldByName('提单号').AsString :=
          FieldByName('提单号').AsString;
        adsFreightPort.FieldByName('提单日期').AsDateTime :=
          FieldByName('提单日期').AsDateTime;
        adsFreightPort.FieldByName('ETA日期').AsDateTime :=
          FieldByName('提单日期').AsDateTime;

      end; {
      Else
        showmessage('在装运记录中没找到合同 [' + Hth + '] 对应的发票号码!'); }
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.CheckIfBillNOExist;
  //检查当前的号码是否存在,如存在,新号码
var
  Cid, NewNo: string;
  i: Integer;
  d: TDataSet;
  Mark: TBookMark;
begin
  if not IsNew then
    Exit; //如果不是新的发票,则不进行处理
  //CID := Trim(AdsBill.FieldByName('客户简称').AsString) ;

  Exit;
  CID := Trim(AdsBill.FieldByName('单证抬头').AsString);
  if Cid = '' then begin
    ShowMessage('对不起,您没有输入客户简称!,最好不要保存数据!');
  end;
  NewNo := Trim(GetNewInvoiceNo(CID));
  if NewNo = Trim(BillNo) then
    Exit;
  BillNo := NewNo;
  for i := 0 to ComponentCount - 1 do begin
    if Components[i] is TDataSet then begin
      d := Components[i] as TDataSet;
      if D.FindField('发票号') = nil then
        Continue;
      Mark := d.GetBookmark;
      d.First;
      while not d.Eof do begin
        d.Edit;
        d.FieldByName('发票号').AsString := NewNo;
        d.Post;
        d.Next;
      end;
      if (not d.IsEmpty) and d.BookmarkValid(Mark) then
        d.GotoBookmark(Mark);
      d.FreeBookmark(Mark);
    end;
  end;
end;

function TFrmBillInput.GetModiData: Boolean; //Add By PGT
begin
  Result := FModiData;
  BtnSave.Enabled := FModiData and CanModi;
  FpBtn.Enabled := BtnSave.Enabled;
end;

procedure TFrmBillInput.SetBillNo(const Value: string); //Add By Pgt
begin
  DBEditInvoice.Text := Value;
  BtnDelete.Enabled := (not IsNew) and CanModi and (Value <> '');
  FpBtn.Enabled := CanModi and (Value <> '');
  if FBillNo = Value then Exit;
  FBillNo := Value;
  if Value <> '' then begin
    Set_Prop(GetComputerName + '上次单证号码', FBillNo);
  end;
end;

procedure TFrmBillInput.SetModiData(const Value: Boolean); //Add By Pgt
var
  i: Integer;
  d: TDataSet;
begin
  if FModiData = Value then
    Exit;
  FModiData := Value;
  BtnSave.Enabled := FModiData and CanModi;
  FpBtn.Enabled := FModiData and CanModi;
  if not FModiData then begin //如果将之设为未修改状态
    for i := 0 to ComponentCount - 1 do begin
      if Components[i] is TDataSet then begin
        d := Components[i] as TDataSet;
        if d.Active and (d.State in [dsInsert, dsEdit]) then
          D.Post;
      end;
    end;
  end;
end;

procedure TFrmBillInput.SetIsNew(const Value: Boolean); //Add By Pgt
begin
  if FIsNew = Value then
    Exit;
  FIsNew := Value;
  BtnDelete.Enabled := (not FIsNew) and CanModi;
end;

procedure TFrmBillInput.SetCanModi(const Value: Boolean); //Add By Pgt
begin
  if FCanModi = Value then
    Exit;
  FCanModi := Value;
  if not FCanModi then begin
    SetColor(TForm(Self), False); //设置控件的只读属性;
    YfBtn.Enabled := True;
    BgBtn.Enabled := True;
    QtBtn.Enabled := True;
    YfZxBtn.Enabled := True;
    BgZxBtn.Enabled := True;
    BtnNew.Enabled := False;
    BtnSave.Enabled := False;
    BtnDelete.Enabled := False;
    CanNotSave := False;

   // SBtnSelContact.Enabled := False;
    InsRecBtn.Enabled := False;
    appRecBtn.Enabled := False; //fff
    DelRecBtn.Enabled := False;
    CopyRecBtn.Enabled := False;
    SortRecBtn.Enabled := False;
    UpRecBtn.Enabled := False;
    DnRecBtn.Enabled := False;

    FpBtn.Enabled := False;

    inportHtMnu.Enabled := False;
    inportBtn.Enabled := False;

    View1.OptionsData.Appending := False;
    View1.OptionsData.Inserting := False;
    View1.OptionsData.Deleting := False;
    View1.OptionsData.Editing := False;

  end;
end;

function TFrmBillInput.OpenBillDlg: string; //打开单证
begin
  Result := '';
  with TFrmOpenBill.Create(Self) do begin
    if ShowModal <> mrCancel then begin
      Result := lblBillNo.Caption;
    end;
    Free;
  end;
end;

function TFrmBillInput.GetNewInvoiceNo(BTT: string = ''): string;
  //得到新的发票号
var
  DefaLeft, NewNo, Yea: string;
begin
  Yea := FormatDateTime('yyyy', Date);
  Yea := Copy(Yea, 1, 1) + Copy(Yea, 4, 1);
  DefaLeft := Yea + 'OC';
  NewNO := GetNextMaxNo('信用证条款', '发票号', DefaLeft, 4);
  Result := NewNo;
end;

procedure TFrmBillInput.OpenBillData(InvNo: string = '');
  //打开单证数据(信用证条款.统计资料.货运港口信息.明细数据)
begin
  BillNo := Trim(InvNo); //记录当前的发票号码
  with adsBill do begin
    Close;
    CommandText := 'Select * from 信用证条款 Where 发票号=''' + InvNo +
      '''';
    Open;
  end;
  IsNew := AdsBill.RecordCount = 0;

  with adsFreightPort do begin
    Close;
    CommandText := 'Select * from 货运港口信息 Where 发票号=''' + InvNo
      + '''';
    Open;
  end;

  with adsFreight do begin
    Close;
    CommandText := 'Select * from 统计资料 Where 发票号=''' + InvNo +
      '''';
    Open;
  end;

  with adsBillDetail1 do begin
    Close;
    CommandText := 'Select * from 明细数据一 Where 发票号=''' + InvNo +
      '''  order by 序号,ID ';
    Open;
  end;

  with adsBillDetail2 do begin
    Close;
    CommandText := 'select * from 明细数据二 Where 发票号=''' + InvNo +
      '''  Order by 序号,ID ';
    Open;
  end;

  with adsBillDetail3 do begin
    Close;
    CommandText := 'select * from 明细数据三 Where 发票号=''' + InvNo +
      '''  order by 序号,ID ';
    Open;
  end;

  with adsBillDetail4 do begin
    Close;
    CommandText := 'select * from 明细数据四 Where 发票号=''' + InvNo +
      '''  Order by 序号,ID ';
    Open;
  end;

  with adsBillDetail5 do begin
    Close;
    CommandText := 'select * from 明细数据五 Where 发票号=''' + InvNo +
      '''  order by 序号,ID ';
    Open;
  end;

  FMaxXh1 := GetMaxXh('明细数据一', '发票号=''' + InvNo + '''');
  FMaxXh2 := GetMaxXh('明细数据二', '发票号=''' + InvNo + '''');
  FMaxXh3 := GetMaxXh('明细数据三', '发票号=''' + InvNo + '''');
  FMaxXh4 := GetMaxXh('明细数据四', '发票号=''' + InvNo + '''');
  FMaxXh5 := GetMaxXh('明细数据五', '发票号=''' + InvNo + '''');

  begin
    SetColor(TForm(Self), True); //设置控件的只读属性;
    BtnNew.Enabled := True;
    BtnSave.Enabled := False;
    FpBtn.Enabled := False;
    BtnDelete.Enabled := True and (InvNo <> '');
    CanNotSave := True;
   // SBtnSelContact.Enabled := True;

    View1.OptionsData.Appending := True;
    View1.OptionsData.Inserting := True;
    View1.OptionsData.Deleting := True;
    View1.OptionsData.Editing := True;

    if not FCanModi then begin
      SetColor(TForm(Self), False); //设置控件的只读属性;
      YfBtn.Enabled := True;
      BgBtn.Enabled := True;
      QtBtn.Enabled := True;
      YfZxBtn.Enabled := True;
      BgZxBtn.Enabled := True;
      BtnNew.Enabled := False;
      BtnSave.Enabled := False;
      BtnDelete.Enabled := False;
      CanNotSave := False;

    //  SBtnSelContact.Enabled := False;
      InsRecBtn.Enabled := False;
      AppRecBtn.Enabled := False; //fff
      DelRecBtn.Enabled := False;
      CopyRecBtn.Enabled := False;
      SortRecBtn.Enabled := False;
      UpRecBtn.Enabled := False;
      DnRecBtn.Enabled := False;
      sbtnSelectFactory.Enabled := False; //fff
      FpBtn.Enabled := False;

      View1.OptionsData.Appending := False;
      View1.OptionsData.Inserting := False;
      View1.OptionsData.Deleting := False;
      View1.OptionsData.Editing := False;

    end;

  end;
  if adsBill.RecordCount = 0 then
    AdsBill.Append;
  if AdsBill.State in [dsInsert, dsEdit] then
    AdsBill.Post;
  CanModi := (not adsBill.FieldByName('锁定').AsBoolean);
  PageControl1.ActivePageIndex := 0;
  TabSet1.TabIndex := 0;
  ModiData := False;
end;

procedure TFrmBillInput.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if FormStyle = fsMDIChild then
    Action := cafree;
end;

procedure TFrmBillInput.BGTTBoxPropertiesCloseUp(Sender: TObject);
var
  BillTitle: string;
begin
  BillTitle := BGTTBox.Text;
  VaildBGTT(BillTitle);
end;

procedure TFrmBillInput.BGTTBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BillTitle: string;
begin
  if varType(DisplayValue) = VarNull then Exit;
  if adsBill.Active = False then
    exit;
  BillTitle := Trim(VarAsType(DisplayValue, VarString));
  if BillTitle <> '' then begin
    AdsBill.Edit;
    AdsBill.FieldByName('报关抬头').AsString := BillTitle;
    VaildBGTT(BillTitle);
  end;
end;

procedure TFrmBillInput.BtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TFrmBillInput.BtnNewClick(Sender: TObject);
var
  w: Word;
begin
  if ModiData then begin
    w := Application.MessageBox('单证数据已改变,是否保存?',
      pchar(Caption), MB_YESNOCANCEL + MB_ICONINFORMATION);
    case w of
      IDYES: begin
          try
            BtnSave.Click;
          except
            raise;
            Exit;
          end;
        end;
      IDCANCEL: Exit;
      IDNo: BtnSave.Enabled := False;
    end;
  end;

  OpenBillData;
  if AdsBill.RecordCount = 0 then
    AdsBill.Append;
  if AdsBill.State in [dsInsert, dsEdit] then
    AdsBill.Post;
  if EditCid.CanFocus then
    EditCID.SetFocus;
  ModiData := False;
  IsAppand := True;
  ModiData := False;
  PageControl1.ActivePageIndex := 0;
  TabSet1.TabIndex := 0;
end;

procedure TFrmBillInput.DelOneBill(DelNo: string);
  //删除一个单证数据  //Add By Pgt
var
  Qry: TAdoQuery;
begin
  Exit;
  if CanNotSave = False then
    exit;
  if Trim(DelNo) = '' then
    Exit;
  Qry := TAdoQuery.Create(Self);
  try
    Qry.Connection := AdsBill.Connection;
    Qry.LockType := AdsBill.LockType;
    Qry.SQL.Text := '删除单张单证 ''' + DelNo + '''';
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.processKHDDH(HList:Tstrings);  //处理客户订单号
var
  DDHs,HTHs, DDH:string;
  Idx:Integer;
  Qry:TADOQuery;
begin
  Exit;
  HTHs:='';
  for Idx := 0 to HList.Count - 1 do begin
    if HTHs<>'' then HTHs:=HTHs+',';
    HTHs:=HTHs+addyh(HList.Strings[Idx]);
  end;
  if HTHs='' then Exit;
  HTHs:='('+HTHs+')';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select 客户订单号 From 外销合同';
  Qry.SQL.Add('Where 合同号 in '+ HTHs );
  try
    Qry.Open;
    DDHs:='';
    while not Qry.Eof do begin
      DDH:=Trim(Qry.Fields[0].AsString);
      if DDH<>'' then begin
        if DDHs<>'' then DDHs:=DDHs+';';
        DDHs:=DDHs+DDH;
      end;
      Qry.Next;
    end;
    SampleData(adsBill,'客户订单号',DDHs);
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.processBeforeSaveData; //保存前处理数据
var
  sn: integer;
  SumCount: array[1..7] of Currency;
    //总数量，总金额，总件数，总体积，总毛重，总净重
  aFPH, LastErr: string;
  List, PmList, SldwList, JsDwList: TStrings;
  Hth, Hths, BgPM, BgPms: string;
  Idx: Integer;
  Proc: TDataSetNotifyEvent;
  Sldw, FHSldw, Jsdw, FhJsDw: string;
begin
  if Trim(AdsBill.FieldByName('单证抬头').AsString) = '' then begin
    showmessage('单证抬头不允许为空!');
    Abort;
    Exit;
  end;
  if Trim(AdsBill.FieldByName('业务员名称').AsString) = '' then begin
    showmessage('业务员名称不允许为空!');
    Abort;
    Exit;
  end;

  if not CanNotSave then begin
    Abort;
    Exit;
  end;

  with AdsBill do begin
    First;
    Next;
    while not Eof do //删除多余的记录
      Delete;
  end;
  with adsFreightPort do begin
    First;
    Next;
    while not Eof do //删除多余的记录
      Delete;
  end;
  with adsFreight do begin
    First;
    Next;
    while not Eof do //删除多余的记录
      Delete;
  end;
  if trim(BillNo) = '' then begin
    BillNo := Trim(DBEditInvoice.Text);  //重新取号码
  end;
  if trim(BillNo) = '' then begin
    FreeWait;
    Showmessage('发票号不能为空,请输入发票号!');
    Abort;
    Exit;
  end;
  aFPH := BillNo;
  if IsNew then begin
    if FldValueExist('信用证条款', '发票号', aFPH) then begin
      showmessage('发票号 ' + aFPH +
        '已经被占用,请确认合同未出单,或者更改发票号.');
      Abort;
      Exit;
    end;
  end;
  if (AdsFreight.RecordCount = 0) then AdsFreight.Append;
  if AdsFreightPort.RecordCount = 0 then AdsFreightPort.Append;

  SampleData(adsBill, '发票号', BillNo);
  SampleData(AdsFreight, '发票号', BillNo);
  SampleData(AdsFreightPort, '发票号', BillNo);

  if CheckMustInput(Self, '信用证条款', adsBill, '发票号') = True then
  begin
    Abort;
    Exit;
  end;
  if CheckMustInput(Self, '货运港口信息', adsFreightPort, '发票号') =
    True then begin
    Abort;
    Exit;
  end;

  List := TStringList.Create;
  PMList := TStringList.Create;
  SldwList := TStringList.Create;
  JsDwList := TStringList.Create;
  try
    Screen.Cursor := CrHourGlass;

    with AdsBill do begin
      if AdsFreight.State in [dsInsert, dsEdit] then AdsFreight.Post;
      if AdsFreightPort.State in [dsInsert, dsEdit] then AdsFreightPort.Post;
      if AdsBillDetail1.State in [dsInsert, dsEdit] then AdsBillDetail1.Post;
      if AdsBillDetail2.State in [dsInsert, dsEdit] then AdsBillDetail2.Post;
      if AdsBillDetail3.State in [dsInsert, dsEdit] then AdsBillDetail3.Post;
      if AdsBillDetail4.State in [dsInsert, dsEdit] then AdsBillDetail4.Post;
      if AdsBillDetail5.State in [dsInsert, dsEdit] then AdsBillDetail5.Post;

      sn := 0;

      SumCount[1] := 0;
      SumCount[2] := 0;
      SumCount[3] := 0;
      SumCount[4] := 0;
      SumCount[5] := 0;
      SumCount[6] := 0;
      SumCount[7] := 0;

      List.Clear;
      PmList.Clear;
      SldwList.Clear;
      JsDwList.Clear;

      adsBillDetail1.First;
      adsBillDetail1.DisableControls;

      while not adsBillDetail1.Eof do begin
        {以下代码收集合同号和品名}
        if CheckMustInput(Self, '明细数据一', adsBillDetail1, '发票号')
          = True then begin
          adsBillDetail1.EnableControls;
          FreeWait;
          Abort;
          Break;
        end;
        Hth :=
          UpperCase(Trim(adsBillDetail1.FieldByName('合同号').AsString));
        BgPm :=
          UpperCase(Trim(adsBillDetail1.FieldByName('产品名称').AsString));
        if (Hth <> '') and (List.IndexOf(Hth) = -1) then
          List.Add(Hth);
        if (BgPM <> '') and (PmList.IndexOf(BgPm) = -1) then
          PmList.Add(BgPm);
        {以上代码收集合同号和品名}
        Sldw :=
          UpperCase(Trim(adsBillDetail1.FieldByName('数量单位').AsString));
        Jsdw :=
          UpperCase(Trim(adsBillDetail1.FieldByName('件数单位').AsString));
        if (SldwList.IndexOf(Sldw) = -1) and (Sldw <> '') then
          SldwList.Add(Sldw); //归集数量单位
        if (JsdwList.IndexOf(Jsdw) = -1) and (Jsdw <> '') then
          JsdwList.Add(Jsdw); //归集件数单位
        adsBillDetail1.Edit;
        inc(sn);
        adsBillDetail1.FieldByName('发票号').AsString := BillNo;
        adsBillDetail1.FieldByName('序号').AsString := LeftWith0(Sn, XhWid);
        SumCount[1] := SumCount[1] +
          adsBillDetail1.FieldByName('数量').AsCurrency;
        SumCount[2] := SumCount[2] +
          adsBillDetail1.FieldByName('金额').AsCurrency;
        SumCount[3] := SumCount[3] +
          adsBillDetail1.FieldByName('件数').AsCurrency;
        SumCount[4] := SumCount[4] +
          adsBillDetail1.FieldByName('体积').AsCurrency;
        SumCount[5] := SumCount[5] +
          adsBillDetail1.FieldByName('合计毛重').AsCurrency;
        SumCount[6] := SumCount[6] +
          adsBillDetail1.FieldByName('合计净重').AsCurrency;

        adsBillDetail1.Post;
        adsBillDetail1.Next;
      end;
      adsBillDetail1.EnableControls;
      {以下代码收集合同号和品名}
      processKHDDH(List);  //处理客户订单号
      Hths := '';
      for Idx := 0 to List.Count - 1 do begin
        if Hths <> '' then Hths := Hths + ',';
        if (Hths <> '') and ((Idx mod 2) = 0) then Hths := Hths + #13#10;
        Hths := Hths + List.Strings[Idx];
      end;
      BGPMs := '';
      for Idx := 0 to PMList.Count - 1 do begin
        if BgPMs <> '' then BgPMs := BgPMs + ',';
        BgPMs := BgPMs + PMList.Strings[Idx];
      end;

      FHSldw := '';
      FhJsDw := '';
      for Idx := 0 to SldwList.Count - 1 do begin
        if FHSldw <> '' then FHSldw := FHSldw + '/';
        FHSldw := FHSldw + SldwList.Strings[Idx];
      end;
      for Idx := 0 to JsdwList.Count - 1 do begin
        if FHJsdw <> '' then FHJsdw := FHJsdw + '/';
        FHJsdw := FHJsdw + JsdwList.Strings[Idx];
      end;
      SampleData(adsBill, '合同号', Hths);
//      SampleData(adsBill, '品名简述', BGPMs);
      {以上代码收集合同号和品名}
      SampleData(adsBill, '复合数量单位', FHSldw);
      SampleData(adsBill, '复合件数单位', FHJSdw);
      SampleData(adsBill, '复合报关数量单位', FHSldw);
      SampleData(adsBill, '复合报关件数单位', FHJSdw);
      SampleData(adsBill, '复合其他数量单位', FHSldw);
      SampleData(adsBill, '复合其他件数单位', FHJSdw);

      SampleData(AdsFreight, '总数量', SumCount[1]);
      SampleData(AdsFreight, '总金额', SumCount[2]);
      SampleData(AdsFreight, '总件数', SumCount[3]);
      if SumCount[5]>0 then
        SampleData(AdsFreight, '总毛重', SumCount[5]);
      if SumCount[6]>0 then
        SampleData(AdsFreight, '总净重', SumCount[6]);
      SampleData(AdsFreight, '发票金额', AdsFreight, '总金额');

      sn := 0;
      SumCount[1] := 0;
      SumCount[2] := 0;
      SumCount[3] := 0;
      SumCount[4] := 0;
      SumCount[5] := 0;
      SumCount[6] := 0;
      SumCount[7] := 0;

      List.Clear;
      PmList.Clear;
      SldwList.Clear;
      JsDwList.Clear;

      adsBillDetail2.First;
      adsBillDetail2.DisableControls;
      while not adsBillDetail2.Eof do begin
        {以下代码收集合同号和品名}
        Hth :=
          UpperCase(Trim(adsBillDetail2.FieldByName('合同号').AsString));
        BgPm :=
          UpperCase(Trim(adsBillDetail2.FieldByName('产品名称').AsString));
        if (Hth <> '') and (List.IndexOf(Hth) = -1) then
          List.Add(Hth);
        if (BgPM <> '') and (PmList.IndexOf(BgPm) = -1) then
          PmList.Add(BgPm);
        {以上代码收集合同号和品名}

        Sldw :=
          UpperCase(Trim(adsBillDetail2.FieldByName('数量单位').AsString));
        Jsdw :=
          UpperCase(Trim(adsBillDetail2.FieldByName('件数单位').AsString));
        if (SldwList.IndexOf(Sldw) = -1) and (Sldw <> '') then
          SldwList.Add(Sldw); //归集数量单位
        if (JsdwList.IndexOf(Jsdw) = -1) and (Jsdw <> '') then
          JsdwList.Add(Jsdw); //归集件数单位

        adsBillDetail2.Edit;
        inc(sn);
        adsBillDetail2.FieldByName('发票号').AsString := BillNo;
        adsBillDetail2.FieldByName('序号').AsString := LeftWith0(sn, XhWid);
        SumCount[1] := SumCount[1] +
          adsBillDetail2.FieldByName('数量').AsCurrency;
        SumCount[2] := SumCount[2] +
          adsBillDetail2.FieldByName('报关金额').AsCurrency;
        SumCount[3] := SumCount[3] +
          adsBillDetail2.FieldByName('件数').AsCurrency;
        SumCount[4] := SumCount[4] +
          adsBillDetail2.FieldByName('体积').AsCurrency;
        SumCount[5] := SumCount[5] +
          adsBillDetail2.FieldByName('合计毛重').AsCurrency;
        SumCount[6] := SumCount[6] +
          adsBillDetail2.FieldByName('合计净重').AsCurrency;
        SumCount[7] := SumCount[7] +
          adsBillDetail2.FieldByName('退税金额').AsCurrency;
        adsBillDetail2.Post;
        adsBillDetail2.Next;
      end;
      adsBillDetail2.EnableControls;

      SampleData(AdsFreight, '报关总数量', SumCount[1]);
      SampleData(AdsFreight, '报关总金额', SumCount[2]);
      SampleData(AdsFreight, '报关总件数', SumCount[3]);
      SampleData(AdsFreight, '报关总体积', SumCount[4]);
      SampleData(AdsFreight, '报关总毛重', SumCount[5]);
      SampleData(AdsFreight, '报关总净重', SumCount[6]);
      SampleData(AdsFreight, '应收出口退税', SumCount[7]);

      {以下代码收集合同号和品名}
      Hths := '';
      for Idx := 0 to List.Count - 1 do begin
        if Hths <> '' then Hths := Hths + ',';
        if (Hths <> '') and ((Idx mod 2) = 0) then Hths := Hths + #13#10;
        Hths := Hths + List.Strings[Idx];
      end;
      BGPMs := '';
      for Idx := 0 to PMList.Count - 1 do begin
        if BgPMs <> '' then BgPMs := BgPMs + ',';
        BgPMs := BgPMs + PMList.Strings[Idx];
      end;
      SampleData(AdsBill, '报关合同号', Hths);
      SampleData(AdsBill, '报关品名', BGPMs);
      {以上代码收集合同号和品名}

      FHSldw := '';
      FhJsDw := '';
      for Idx := 0 to SldwList.Count - 1 do begin
        if FHSldw <> '' then FHSldw := FHSldw + '/';
        FHSldw := FHSldw + SldwList.Strings[Idx];
      end;
      for Idx := 0 to JsdwList.Count - 1 do begin
        if FHJsdw <> '' then FHJsdw := FHJsdw + '/';
        FHJsdw := FHJsdw + JsdwList.Strings[Idx];
      end;
      SampleData(adsBill, '复合报关数量单位', FHSldw);
      SampleData(adsBill, '复合报关件数单位', FHJSdw);

      SldwList.Clear;
      JsDwList.Clear;
      sn := 0;
      adsBillDetail3.First;
      adsBillDetail3.DisableControls;
      while not adsBillDetail3.Eof do begin
        inc(sn);
        Sldw :=
          UpperCase(Trim(adsBillDetail3.FieldByName('数量单位').AsString));
        Jsdw :=
          UpperCase(Trim(adsBillDetail3.FieldByName('件数单位').AsString));
        if (SldwList.IndexOf(Sldw) = -1) and (Sldw <> '') then
          SldwList.Add(Sldw); //归集数量单位
        if (JsdwList.IndexOf(Jsdw) = -1) and (Jsdw <> '') then
          JsdwList.Add(Jsdw); //归集件数单位
        SampleData(adsBillDetail3, '发票号', BillNo);
        SampleData(adsBillDetail3, '序号', LeftWith0(sn, XhWid));
        adsBillDetail3.Next;
      end;
      adsBillDetail3.EnableControls;

      FHSldw := '';
      FhJsDw := '';
      for Idx := 0 to SldwList.Count - 1 do begin
        if FHSldw <> '' then FHSldw := FHSldw + '/';
        FHSldw := FHSldw + SldwList.Strings[Idx];
      end;
      for Idx := 0 to JsdwList.Count - 1 do begin
        if FHJsdw <> '' then FHJsdw := FHJsdw + '/';
        FHJsdw := FHJsdw + JsdwList.Strings[Idx];
      end;
      SampleData(adsBill, '复合其他数量单位', FHSldw);
      SampleData(adsBill, '复合其他件数单位', FHJSdw);

      sn := 0;
      adsBillDetail4.First;
      adsBillDetail4.DisableControls;
      while not adsBillDetail4.Eof do begin
        inc(sn);
        SampleData(adsBillDetail4, '发票号', BillNo);
        SampleData(adsBillDetail4, '序号', LeftWith0(sn, XhWid));
        adsBillDetail4.Next;
      end;
      adsBillDetail4.EnableControls;

      sn := 0;
      adsBillDetail5.First;
      adsBillDetail5.DisableControls;
      while not adsBillDetail5.Eof do begin
        inc(sn);
        SampleData(adsBillDetail5, '发票号', BillNo);
        SampleData(adsBillDetail5, '序号', LeftWith0(sn, XhWid));
        adsBillDetail5.Next;
      end;
      adsBillDetail5.EnableControls;

      //以下代码在是新的发票时更改发票号
      if IsNew then begin
        CheckIfBillNOExist;
      end;

      adqtemp.Close;
      adqtemp.SQL.Clear;
      adqtemp.SQL.Add('select 编号,姓名,部门编号,部门名称 from 用户表 where 姓名=''' + AdsBill.FieldByName('业务员名称').AsString + '''');
      adqtemp.Open;
      if adqtemp.RecordCount > 0 then begin
        SampleData(adsBill, '业务员编号', adqTemp, '编号');
        SampleData(adsBill, '部门编号', adqTemp, '部门编号');
        SampleData(adsBill, '部门名称', adqTemp, '部门名称');
        if AdsBill.State in [dsInsert, dsEdit] then
          AdsBill.Post;
      end;
    end;
  finally
    List.Free;
    PMList.Free;
    SldwList.Free;
    JsDwList.Free;
    Screen.Cursor := CrDefault;
  end;

end;

procedure TFrmBillInput.BtnSaveClick(Sender: TObject);
begin
  ShowWait('正在保存数据,请稍候...');
  try
    processBeforeSaveData; //保存前处理数据
    with TSaveThread.Create(myTerminate,BtnSave,adsBill,adsFreightPort,adsFreight,
       adsBillDetail1,adsBillDetail2,adsBillDetail3,adsBillDetail4,adsBillDetail5) do begin
    end;
  except

  end;
//  BtnSaveClick2(Sender);
end;

procedure TFrmBillInput.BtnSaveClick2(Sender: TObject);
var
  sn: integer;
  SumCount: array[1..7] of Currency;
    //总数量，总金额，总件数，总体积，总毛重，总净重
  aFPH, LastErr: string;
  List, PmList, SldwList, JsDwList: TStrings;
  Hth, Hths, BgPM, BgPms: string;
  Idx: Integer;
  Proc: TDataSetNotifyEvent;
  Sldw, FHSldw, Jsdw, FhJsDw: string;
begin
  if Trim(AdsBill.FieldByName('单证抬头').AsString) = '' then begin
    showmessage('单证抬头不允许为空!');
    Abort;
    Exit;
  end;
  if Trim(AdsBill.FieldByName('业务员名称').AsString) = '' then begin
    showmessage('业务员名称不允许为空!');
    Abort;
    Exit;
  end;

  if not CanNotSave then
    exit;

  ShowWait('正在保存数据,请稍候...');
  with AdsBill do begin
    First;
    Next;
    while not Eof do //删除多余的记录
      Delete;
  end;
  with adsFreightPort do begin
    First;
    Next;
    while not Eof do //删除多余的记录
      Delete;
  end;
  with adsFreight do begin
    First;
    Next;
    while not Eof do //删除多余的记录
      Delete;
  end;

  if trim(BillNo) = '' then begin
    FreeWait;
    Showmessage('发票号不能为空,请输入发票号!');
    UpdateError := 2; //发票号为空
    Exit;
  end;
  aFPH := BillNo;
  if IsNew then begin
    if FldValueExist('信用证条款', '发票号', aFPH) then begin
      FreeWait;
      showmessage('发票号 ' + aFPH +
        '已经被占用,请确认合同未出单,或者更改发票号.');
      Exit;
    end;
  end;
  if (AdsFreight.RecordCount = 0) then
    AdsFreight.Append;
  if AdsFreightPort.RecordCount = 0 then
    AdsFreightPort.Append;

  SampleData(adsBill, '发票号', aFPH);
  SampleData(AdsFreight, '发票号', aFPH);
  SampleData(AdsFreightPort, '发票号', aFPH);

  if CheckMustInput(Self, '信用证条款', adsBill, '发票号') = True then
    begin
    FreeWait;
    Abort;
    Exit;
  end;
  if CheckMustInput(Self, '货运港口信息', adsFreightPort, '发票号') =
    True then begin
    FreeWait;
    Abort;
    Exit;
  end;

  List := TStringList.Create;
  PMList := TStringList.Create;
  SldwList := TStringList.Create;
  JsDwList := TStringList.Create;
  try
    Screen.Cursor := CrHourGlass;

    with AdsBill do begin

      if AdsFreight.State in [dsInsert, dsEdit] then AdsFreight.Post;
      if AdsFreightPort.State in [dsInsert, dsEdit] then AdsFreightPort.Post;
      if AdsBillDetail1.State in [dsInsert, dsEdit] then AdsBillDetail1.Post;
      if AdsBillDetail2.State in [dsInsert, dsEdit] then AdsBillDetail2.Post;
      if AdsBillDetail3.State in [dsInsert, dsEdit] then AdsBillDetail3.Post;
      if AdsBillDetail4.State in [dsInsert, dsEdit] then AdsBillDetail4.Post;
      if AdsBillDetail5.State in [dsInsert, dsEdit] then AdsBillDetail5.Post;

      sn := 0;

      SumCount[1] := 0;
      SumCount[2] := 0;
      SumCount[3] := 0;
      SumCount[4] := 0;
      SumCount[5] := 0;
      SumCount[6] := 0;
      SumCount[7] := 0;

      List.Clear;
      PmList.Clear;
      SldwList.Clear;
      JsDwList.Clear;

      adsBillDetail1.First;
      adsBillDetail1.DisableControls;

      while not adsBillDetail1.Eof do begin
        {以下代码收集合同号和品名}
        if CheckMustInput(Self, '明细数据一', adsBillDetail1, '发票号')
          = True then begin
          adsBillDetail1.EnableControls;
          FreeWait;
          Abort;
          Break;
        end;
        Hth :=
          UpperCase(Trim(adsBillDetail1.FieldByName('合同号').AsString));
        BgPm :=
          UpperCase(Trim(adsBillDetail1.FieldByName('产品名称').AsString));
        if (Hth <> '') and (List.IndexOf(Hth) = -1) then
          List.Add(Hth);
        if (BgPM <> '') and (PmList.IndexOf(BgPm) = -1) then
          PmList.Add(BgPm);
        {以上代码收集合同号和品名}
        Sldw :=
          UpperCase(Trim(adsBillDetail1.FieldByName('数量单位').AsString));
        Jsdw :=
          UpperCase(Trim(adsBillDetail1.FieldByName('件数单位').AsString));
        if (SldwList.IndexOf(Sldw) = -1) and (Sldw <> '') then
          SldwList.Add(Sldw); //归集数量单位
        if (JsdwList.IndexOf(Jsdw) = -1) and (Jsdw <> '') then
          JsdwList.Add(Jsdw); //归集件数单位
        adsBillDetail1.Edit;
        inc(sn);
        adsBillDetail1.FieldByName('发票号').AsString := aFPH;
        adsBillDetail1.FieldByName('序号').AsString := LeftWith0(Sn, XhWid);
        SumCount[1] := SumCount[1] +
          adsBillDetail1.FieldByName('数量').AsCurrency;
        SumCount[2] := SumCount[2] +
          adsBillDetail1.FieldByName('金额').AsCurrency;
        SumCount[3] := SumCount[3] +
          adsBillDetail1.FieldByName('件数').AsCurrency;
        SumCount[4] := SumCount[4] +
          adsBillDetail1.FieldByName('体积').AsCurrency;
        SumCount[5] := SumCount[5] +
          adsBillDetail1.FieldByName('合计毛重').AsCurrency;
        SumCount[6] := SumCount[6] +
          adsBillDetail1.FieldByName('合计净重').AsCurrency;

        adsBillDetail1.Post;
        adsBillDetail1.Next;
      end;
      adsBillDetail1.EnableControls;
      {以下代码收集合同号和品名}
      Hths := '';
      for Idx := 0 to List.Count - 1 do begin
        if Hths <> '' then Hths := Hths + ',';
        if (Hths <> '') and ((Idx mod 2) = 0) then Hths := Hths + #13#10;
        Hths := Hths + List.Strings[Idx];
      end;
      BGPMs := '';
      for Idx := 0 to PMList.Count - 1 do begin
        if BgPMs <> '' then BgPMs := BgPMs + ',';
        BgPMs := BgPMs + PMList.Strings[Idx];
      end;

      FHSldw := '';
      FhJsDw := '';
      for Idx := 0 to SldwList.Count - 1 do begin
        if FHSldw <> '' then FHSldw := FHSldw + '/';
        FHSldw := FHSldw + SldwList.Strings[Idx];
      end;
      for Idx := 0 to JsdwList.Count - 1 do begin
        if FHJsdw <> '' then FHJsdw := FHJsdw + '/';
        FHJsdw := FHJsdw + JsdwList.Strings[Idx];
      end;
      SampleData(adsBill, '合同号', Hths);
      SampleData(adsBill, '品名简述', BGPMs);
      {以上代码收集合同号和品名}
      SampleData(adsBill, '复合数量单位', FHSldw);
      SampleData(adsBill, '复合件数单位', FHJSdw);
      SampleData(adsBill, '复合报关数量单位', FHSldw);
      SampleData(adsBill, '复合报关件数单位', FHJSdw);
      SampleData(adsBill, '复合其他数量单位', FHSldw);
      SampleData(adsBill, '复合其他件数单位', FHJSdw);

      SampleData(AdsFreight, '总数量', SumCount[1]);
      SampleData(AdsFreight, '总金额', SumCount[2]);
      SampleData(AdsFreight, '总件数', SumCount[3]);
      if SumCount[5]>0 then
        SampleData(AdsFreight, '总毛重', SumCount[5]);
      if SumCount[6]>0 then
        SampleData(AdsFreight, '总净重', SumCount[6]);
      SampleData(AdsFreight, '发票金额', AdsFreight, '总金额');

      sn := 0;
      SumCount[1] := 0;
      SumCount[2] := 0;
      SumCount[3] := 0;
      SumCount[4] := 0;
      SumCount[5] := 0;
      SumCount[6] := 0;
      SumCount[7] := 0;

      List.Clear;
      PmList.Clear;
      SldwList.Clear;
      JsDwList.Clear;

      adsBillDetail2.First;
      adsBillDetail2.DisableControls;
      while not adsBillDetail2.Eof do begin
        {以下代码收集合同号和品名}
        Hth :=
          UpperCase(Trim(adsBillDetail2.FieldByName('合同号').AsString));
        BgPm :=
          UpperCase(Trim(adsBillDetail2.FieldByName('产品名称').AsString));
        if (Hth <> '') and (List.IndexOf(Hth) = -1) then
          List.Add(Hth);
        if (BgPM <> '') and (PmList.IndexOf(BgPm) = -1) then
          PmList.Add(BgPm);
        {以上代码收集合同号和品名}

        Sldw :=
          UpperCase(Trim(adsBillDetail2.FieldByName('数量单位').AsString));
        Jsdw :=
          UpperCase(Trim(adsBillDetail2.FieldByName('件数单位').AsString));
        if (SldwList.IndexOf(Sldw) = -1) and (Sldw <> '') then
          SldwList.Add(Sldw); //归集数量单位
        if (JsdwList.IndexOf(Jsdw) = -1) and (Jsdw <> '') then
          JsdwList.Add(Jsdw); //归集件数单位

        adsBillDetail2.Edit;
        inc(sn);
        adsBillDetail2.FieldByName('发票号').AsString := BillNo;
        adsBillDetail2.FieldByName('序号').AsString := LeftWith0(sn, XhWid);
        SumCount[1] := SumCount[1] +
          adsBillDetail2.FieldByName('数量').AsCurrency;
        SumCount[2] := SumCount[2] +
          adsBillDetail2.FieldByName('报关金额').AsCurrency;
        SumCount[3] := SumCount[3] +
          adsBillDetail2.FieldByName('件数').AsCurrency;
        SumCount[4] := SumCount[4] +
          adsBillDetail2.FieldByName('体积').AsCurrency;
        SumCount[5] := SumCount[5] +
          adsBillDetail2.FieldByName('合计毛重').AsCurrency;
        SumCount[6] := SumCount[6] +
          adsBillDetail2.FieldByName('合计净重').AsCurrency;
        SumCount[7] := SumCount[7] +
          adsBillDetail2.FieldByName('退税金额').AsCurrency;
        adsBillDetail2.Post;
        adsBillDetail2.Next;
      end;
      adsBillDetail2.EnableControls;

      SampleData(AdsFreight, '报关总数量', SumCount[1]);
      SampleData(AdsFreight, '报关总金额', SumCount[2]);
      SampleData(AdsFreight, '报关总件数', SumCount[3]);
      SampleData(AdsFreight, '报关总体积', SumCount[4]);
      SampleData(AdsFreight, '报关总毛重', SumCount[5]);
      SampleData(AdsFreight, '报关总净重', SumCount[6]);
      SampleData(AdsFreight, '应收出口退税', SumCount[7]);

      {以下代码收集合同号和品名}
      Hths := '';
      for Idx := 0 to List.Count - 1 do begin
        if Hths <> '' then Hths := Hths + ',';
        if (Hths <> '') and ((Idx mod 2) = 0) then Hths := Hths + #13#10;
        Hths := Hths + List.Strings[Idx];
      end;
      BGPMs := '';
      for Idx := 0 to PMList.Count - 1 do begin
        if BgPMs <> '' then BgPMs := BgPMs + ',';
        BgPMs := BgPMs + PMList.Strings[Idx];
      end;
      SampleData(AdsBill, '报关合同号', Hths);
      SampleData(AdsBill, '报关品名', BGPMs);
      {以上代码收集合同号和品名}

      FHSldw := '';
      FhJsDw := '';
      for Idx := 0 to SldwList.Count - 1 do begin
        if FHSldw <> '' then FHSldw := FHSldw + '/';
        FHSldw := FHSldw + SldwList.Strings[Idx];
      end;
      for Idx := 0 to JsdwList.Count - 1 do begin
        if FHJsdw <> '' then FHJsdw := FHJsdw + '/';
        FHJsdw := FHJsdw + JsdwList.Strings[Idx];
      end;
      SampleData(adsBill, '复合报关数量单位', FHSldw);
      SampleData(adsBill, '复合报关件数单位', FHJSdw);

      SldwList.Clear;
      JsDwList.Clear;
      sn := 0;
      adsBillDetail3.First;
      adsBillDetail3.DisableControls;
      while not adsBillDetail3.Eof do begin
        inc(sn);
        Sldw :=
          UpperCase(Trim(adsBillDetail3.FieldByName('数量单位').AsString));
        Jsdw :=
          UpperCase(Trim(adsBillDetail3.FieldByName('件数单位').AsString));
        if (SldwList.IndexOf(Sldw) = -1) and (Sldw <> '') then
          SldwList.Add(Sldw); //归集数量单位
        if (JsdwList.IndexOf(Jsdw) = -1) and (Jsdw <> '') then
          JsdwList.Add(Jsdw); //归集件数单位
        SampleData(adsBillDetail3, '发票号', BillNo);
        SampleData(adsBillDetail3, '序号', LeftWith0(sn, XhWid));
        adsBillDetail3.Next;
      end;
      adsBillDetail3.EnableControls;

      FHSldw := '';
      FhJsDw := '';
      for Idx := 0 to SldwList.Count - 1 do begin
        if FHSldw <> '' then FHSldw := FHSldw + '/';
        FHSldw := FHSldw + SldwList.Strings[Idx];
      end;
      for Idx := 0 to JsdwList.Count - 1 do begin
        if FHJsdw <> '' then FHJsdw := FHJsdw + '/';
        FHJsdw := FHJsdw + JsdwList.Strings[Idx];
      end;
      SampleData(adsBill, '复合其他数量单位', FHSldw);
      SampleData(adsBill, '复合其他件数单位', FHJSdw);

      sn := 0;
      adsBillDetail4.First;
      adsBillDetail4.DisableControls;
      while not adsBillDetail4.Eof do begin
        inc(sn);
        SampleData(adsBillDetail4, '发票号', BillNo);
        SampleData(adsBillDetail4, '序号', LeftWith0(sn, XhWid));
        adsBillDetail4.Next;
      end;
      adsBillDetail4.EnableControls;

      sn := 0;
      adsBillDetail5.First;
      adsBillDetail5.DisableControls;
      while not adsBillDetail5.Eof do begin
        inc(sn);
        SampleData(adsBillDetail5, '发票号', BillNo);
        SampleData(adsBillDetail5, '序号', LeftWith0(sn, XhWid));
        adsBillDetail5.Next;
      end;
      adsBillDetail5.EnableControls;

      //以下代码在是新的发票时更改发票号
      if IsNew then begin
        CheckIfBillNOExist;
      end;

      adqtemp.Close;
      adqtemp.SQL.Clear;
      adqtemp.SQL.Add('select 编号,姓名,部门编号,部门名称 from 用户表 where 姓名=''' + AdsBill.FieldByName('业务员名称').AsString + '''');
      adqtemp.Open;
      if adqtemp.RecordCount > 0 then begin
        SampleData(adsBill, '业务员编号', adqTemp, '编号');
        SampleData(adsBill, '部门编号', adqTemp, '部门编号');
        SampleData(adsBill, '部门名称', adqTemp, '部门名称');
        if AdsBill.State in [dsInsert, dsEdit] then
          AdsBill.Post;
      end;

      //以上代码在是新的发票时更改发票号
      try

        Connection.BeginTrans;
        AdsBill.UpdateBatch(arCurrent);
        adsFreightPort.UpdateBatch(arCurrent);
        adsFreight.UpdateBatch(arCurrent);

        adsBillDetail1.UpdateBatch;
        adsBillDetail2.UpdateBatch;
        adsBillDetail3.UpdateBatch;
        adsBillDetail4.UpdateBatch;
        adsBillDetail5.UpdateBatch;
        Connection.CommitTrans;
        IsAppand := False;
        BtnSave.Enabled := False;

        PageControl1.ActivePageIndex := 0;
        TabSet1.TabIndex := 0;

        UpdateError := 0;
        IsNew := False;
        ModiData := False;
      except
        LastErr := GetADOCError;
        SvData.ADOC.RollbackTrans;
        if Pos('PRIMARY KEY', UpperCase(LastErr)) > 0 then begin
          MessageDlg('号码重复,请修改号码!', mtError, [mbOK], 0);
          Abort;
        end;
        DelOneBill(BillNo);
        if SaveAgain(AdsBill) and
          SaveAgain(adsFreightPort) and
          SaveAgain(adsFreight) and
          SaveAgain(adsBillDetail1) and
          SaveAgain(adsBillDetail2) and
          SaveAgain(adsBillDetail3) and
          SaveAgain(adsBillDetail4) and
          SaveAgain(adsBillDetail5) then begin
          IsAppand := False;
          BtnSave.Enabled := False;

          PageControl1.ActivePageIndex := 0;
          TabSet1.TabIndex := 0;
          UpdateError := 0;
          IsNew := False;
          ModiData := False;
          OpenBillData(BillNo);
        end
        else begin
          ShowMessage('不能保存数据,请重试!');
        end;
      end;
    end;
  finally
    List.Free;
    PMList.Free;
    SldwList.Free;
    JsDwList.Free;
    Screen.Cursor := CrDefault;
    FreeWait;
  end;
  Set_Prop(GetComputerName + '上次单证号码', BillNo);
  if Assigned(LinkTbl) and LinkTbl.Active then begin
    Proc := LinkTbl.AfterScroll;
    LinkTbl.AfterScroll := nil;
    LinkTbl.Close;
    LinkTbl.Open;
    LinkTbl.AfterScroll := Proc;
  end;
end;

procedure TFrmBillInput.BtnDeleteClick(Sender: TObject);
var
  w: word;
  Qry: TAdoQuery;
  DelNo: string;
  Proc: TDataSetNotifyEvent;
begin
  if CanNotSave = False then
    exit;
  DelNo := Trim(AdsBill.FieldByName('发票号').AsString);
  if (adsBill.IsEmpty) then
    exit;
  if (adsBill.RecordCount = 0) or (adsBill.RecNo = -1) then
    Exit;
  if (Get_Prop('打印过的数据必须管理员删除', '是') = '是') and
    (GetHasPrint('信用证条款', '发票号', DELNO)) then begin
    ShowMessage('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  end;
  w := Application.MessageBox(PansiChar('是否删除当前单证数据?[' +
    DelNo + ']'), pchar(Caption), MB_YESNO + MB_ICONQUESTION);
  if w = idYes then begin
    Qry := TAdoQuery.Create(Self);
    try
      try
        Qry.Connection := AdsBill.Connection;
        Qry.LockType := AdsBill.LockType;
        Qry.SQL.Text := '删除单张单证 ''' + DelNo + '''';
        Qry.ExecSQL;
        ModiData := False;
        OpenBillData('');
        ShowMessage('单证[' + DelNo + ']已经删除!');
        IsAppand := False;
      except
        raise;
      end;
    finally
      Qry.Free;
    end;
  end;
  if Assigned(LinkTbl) and LinkTbl.Active then begin
    Proc := LinkTbl.AfterScroll;
    LinkTbl.AfterScroll := nil;
    LinkTbl.Close;
    LinkTbl.Open;
    LinkTbl.AfterScroll := Proc;
  end;
end;

procedure TFrmBillInput.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  w: integer;
begin
  if (BtnSave.Enabled) and (BtnSave.Visible) then begin
    w := Application.MessageBox('单证数据已改变,是否保存?',
      pchar(Caption), MB_ICONQUESTION + MB_YESNOCANCEL);
    case w of
      MrYes: begin
          BtnSave.Click;
          if UpdateError <> 0 then
            CanClose := False
          else begin
            CanClose := True;
            Close;
          end;
        end;
      MrCanCel: CanClose := False;
    end;
  end
  else
    CanClose := True;

end;

procedure TFrmBillInput.FormCreate(Sender: TObject);
var
  tc: TcxComboBoxProperties; //TcxCustomEditProperties;
begin
  //**********************  // Add By PGT
  DataTag := 0;
  XhWid := 4;
  CanModi := True;
  IsNew := True;
  ModiData := False;
  GetModiData; //获取并刷新是否修改数据状态
  //********************** // Add By PGT

  PageControl1.Pages[0].TabVisible := False;
  PageControl1.Pages[1].TabVisible := False;
  PageControl1.Pages[2].TabVisible := False;

  IsAppand := False;

  UpdateError := 0;

  FreshComboBox(QYGBox.Properties.Items, 'F_起运港口', '港口');
  FreshComboBox(MDGBox.Properties.items, 'F_目的港口', '港口');
  FreshComboBox(YSFSBox.Properties.Items, 'F_运输方式表',
    '英文名称');

  FreshComboBox(MYGBBox.Properties.items, 'F_地区国别', '英文名',
    ' isChina<>1 ');
//  FreshComboBox(DBCBoxConsumeCountry.items, 'F_地区国别', '英文名',
//    ' isChina<>1 ');
  FreshComboBox(DBCBoxRate.Properties.items, 'F_外币汇率表', '英文名', '');

  tc := TcxComboBoxProperties(View1BZFS.properties);
  FreshComboBox((tc.Items), 'F_包装方式表', '英文名', '');

  FreshComboBox((MYFSBox.Properties.Items), 'F_贸易方式表', '贸易方式', '');
  FreshComboBox((JHFSBox.Properties.Items), 'F_收汇方式表', '英文', '');
  FreshComboBox((JGTKBox.Properties.Items), 'F_价格条款表', '价格条款', '');

  FreshComboBox(DzttBox.Properties.Items, '公司名称', '英文名称', '');
  FreshComboBox(BGttBox.Properties.Items, '公司名称', '英文名称', '');

  FreshComboBox(CBoxPackCn.Properties.items, 'F_包装方式表', '包装种类', '');
  FreshComboBox(CBoxPackEn.Properties.items, 'F_包装方式表', '英文名', '');

  FreshComboBox(DBCBoxYWY.Properties.items, '用户表', '姓名', '');

  FreshCombobox(HDMCBox.Properties.LookupItems, 'F_贷代公司','货代名称');

  PageControl1.ActivePageIndex := 0;

  AdqSelect.Prepared := True;
end;

procedure TFrmBillInput.adsBillDetail1AfterOpen(DataSet: TDataSet);
var
  i: Integer;
begin
  XhWid := 4;
  for i := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[i].SortOrder := TcxDataSortOrder(Ord(soNone));
  end;
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  InsRecBtn.Enabled := True;
  appRecBtn.Enabled := True;
  DelRecBtn.Enabled := True;
  CopyRecBtn.Enabled := True;
  SortRecBtn.Enabled := True;
  UpRecBtn.Enabled := True;
  DnRecBtn.Enabled := True;
  sbtnSelectFactory.Enabled := True;
end;

procedure TFrmBillInput.adsBillDetail1AfterClose(DataSet: TDataSet);
begin
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  InsRecBtn.Enabled := False;
  appRecBtn.Enabled := False; //fff
  DelRecBtn.Enabled := False;
  CopyRecBtn.Enabled := False;
  SortRecBtn.Enabled := False;
  UpRecBtn.Enabled := False;
  DnRecBtn.Enabled := False;
  sbtnSelectFactory.Enabled := False; //fff
end;

procedure TFrmBillInput.adsBillAfterEdit(DataSet: TDataSet);
begin
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  ModiData := True;
end;

procedure TFrmBillInput.adsBillNewRecord(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0 then begin
    DataSet.Cancel;
    DataSet.First;
    DataSet.Edit;
    Exit;
  end;
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  ModiData := True;
  with DataSet do begin
    FieldByName('单证抬头').AsString := GetDefaGsInfo();
    FieldByName('抬头地址').AsString := GetDefaGsInfo('英文地址');
    FieldByName('报关人').AsString := FieldByName('单证抬头').AsString + #13 + FieldByName('抬头地址').AsString;
    FieldByName('发货人').AsString := FieldByName('单证抬头').AsString + #13 + FieldByName('抬头地址').AsString;
    FieldByName('发票日期').AsDateTime := Date;
    FieldByName('制单部门编号').AsString := PbmBh;
    FieldByName('制单部门名称').AsString := Pbmmc;
    FieldByName('制单员编号').AsString := PuserId;
    FieldByName('制单员名称').AsString := PuserName;
    FieldByName('币制').AsString := 'USD';
    FieldByName('汇率').AsCurrency := 8.09;
    Post;
  end;

end;

procedure TFrmBillInput.BtnOpenClick(Sender: TObject);
var
  InvoiceNo: string;
  w: Word;
begin
  if (BtnSave.Enabled) and (not adsBill.FieldByName('发票号').IsNull) then
    begin
    w := Application.MessageBox('单证数据已改变,是否保存?',
      pchar(Caption), MB_YESNOCANCEL + MB_ICONINFORMATION);
    case w of
      IDYES: begin
          try
            BtnSave.Click;
          except
            raise;
            Exit;
          end;
        end;
      IDCANCEL: Exit;
      IDNo: BtnSave.Enabled := False;
    end;
  end;

  BtnSave.Enabled := False;
  //  NewOperate:=False;
  InvoiceNo := OpenBillDlg;
  if InvoiceNo <> '' then begin
    OpenBillData(InvoiceNo);
    if EditCid.CanFocus then
      EditCID.SetFocus;
    IsAppand := False;
    PageControl1.ActivePageIndex := 0;
    TabSet1.TabIndex := 0;
  end;
  ModiData := False;

end;

procedure TFrmBillInput.sbtnSelForeintClientClick(Sender: TObject);
begin 
end;

//根据产品编号,数量,从出口合同得到合同号及其它产品资料

procedure TFrmBillInput.WriteContractDetail(DataSet: TDataSet; CPBH: string;
  ZCount: integer);
var
  qry: TAdoQuery;
  C1: integer;
  IsFirst: Boolean;
begin
  qry := TAdoQuery.Create(Self);
  try
    with qry do begin
      Connection := SvData.AdoC;
      {
      Close;
      Sql.Clear;
      Sql.Add('Update 外销合同明细 Set 剩余数量=产品数量 where (剩余数量 is null)');
      ExecSql;
       }
      Close;
      Sql.Clear;
      Sql.Add('Select * from 外销合同明细 ');
      Sql.Add(' Where 产品编号=''' + CPBH + ''' and  (剩余数量>0) ');
      Open;

      if Eof then begin
        showmessage('该产品已经没有订单数!');
      end;

      IsFirst := True;
      while (not eof) or (ZCount <> 0) do begin //   or ContinueWhile
        C1 := FieldByName('剩余数量').AsInteger;
        if IsFirst then begin
          DataSet.Edit;
          IsFirst := False;
        end
        else
          DataSet.Append;
        DataSet.Edit;
        CopyRecord(TDataSet(qry), DataSet);
        if (C1 >= ZCount) then begin
          DataSet.FieldByName('数量').AsInteger := C1 - ZCount;
          ZCount := 0;
        end
        else begin
          ZCount := ZCount - C1;
          DataSet.FieldByName('数量').AsInteger :=
            adqtemp.FieldByName('产品数量').AsInteger;
        end;
        DataSet.FieldByName('件数').AsInteger :=
          adqtemp.FieldByName('包装件数').AsInteger;
        DataSet.Post;
        Next;
      end;
    end;
  finally
    qry.Free;
  end;

end;


procedure TFrmBillInput.adsFreightPortNewRecord(DataSet: TDataSet);
var
  Hth: string;
begin
  if DataSet.RecordCount > 0 then begin
    DataSet.Cancel;
    DataSet.First;
    DataSet.Edit;
    Exit;
  end;
  SetNull(DataSet);
  Hth := Trim(AdsBill.FieldByName('合同号').AsString);
  DataSet.Edit;
  if DataSet.FindField('发票号') <> nil then
    DataSet.FieldByName('发票号').AsString :=
      AdsBill.FieldByName('发票号').AsString;
  ;
  if DataSet.FindField('合同号') <> nil then
    DataSet.FieldByName('合同号').AsString := Hth;
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  BtnSave.Enabled := True;
  DataSet.Post;
  DataSet.Edit;
end;

procedure TFrmBillInput.adsFreightPortBeforePost(DataSet: TDataSet);
begin
  with DataSet do begin
    Edit;
    FieldByName('发票号').AsString :=
      trim(AdsBill.FieldByName('发票号').AsString);
  end;
end;

procedure TFrmBillInput.adsBillAfterOpen(DataSet: TDataSet);
begin
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  IsNew := AdsBill.IsEmpty;
  if (DataSet.RecordCount > 0) and (Trim(DataSet.FieldByName('币制').AsString)
    = '') then begin
    DataSet.Edit;
    DataSet.FieldByName('币制').AsString := 'USD';
    DataSet.Post;
  end;
  ModiData := False;
end;

procedure TFrmBillInput.GridTVDBColumn7PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
//  TT: TStrings;
//  SQLlike: string;
  DataSet: TDataSet;
//  Flag: Boolean;
begin
  DataSet := View1.DataController.DataSet;
  SelProduct(DataSet,False,True);
//  TT := ShowSelProduct(Self);
//  if Assigned(TT) then begin
//    if TT.Count > 0 then begin
//      SQLlike := ZConvertSQLFmt(TT);
//      with adqTemp do begin
//        Close;
//        Sql.Clear;
//        Sql.Add(' Select * From 产品表 ');
//        Sql.Add(' Where 产品编号 in ' + SQLlike);
//        Open;
//        Flag := True;
//        DataSet := View1.DataController.DataSet;
//        while not eof do begin
//          if Flag then
//            DataSet.Edit
//          else
//            DataSet.Append;
//          DataSet.Edit;
//          CopyRecord(adqTemp, DataSet);
//          DataSet.Post;
//          Flag := False;
//          Next;
//        end;
//      end;
//    end;
//    TT.Free;
//  end;

end;

procedure TFrmBillInput.YfBtnClick(Sender: TObject);
var
  nTag: Integer;
begin
  if adsBillDetail1.State in [dsInsert, dsEdit] then
    adsBillDetail1.Post;
  if adsBillDetail2.State in [dsInsert, dsEdit] then
    adsBillDetail2.Post;
  if adsBillDetail3.State in [dsInsert, dsEdit] then
    adsBillDetail3.Post;
  if adsBillDetail4.State in [dsInsert, dsEdit] then
    adsBillDetail4.Post;
  if adsBillDetail5.State in [dsInsert, dsEdit] then
    adsBillDetail5.Post;

  nTag := (Sender as TSpeedButton).Tag;
  DataTag := nTag;
//  View1BGFPH.Visible := nTag = 1;
//  View1YYFSL.Visible := nTag = 1;
  View1SLCE.Visible := nTag = 1;
  SbysGrpBox.Visible := nTag = 1;
  case nTag of
    0: begin
        View1.DataController.DataSource := dsBillDetail1;
        if not Assigned(dsBillDetail1.DataSet) then
          dsBillDetail1.DataSet := adsBillDetail1;
        if adsBillDetail1.Active = False then
          adsBillDetail1.Open;
      end;
    1: begin
        View1.DataController.DataSource := dsBillDetail2;
        if not Assigned(dsBillDetail2.DataSet) then
          dsBillDetail2.DataSet := adsBillDetail2;
        if adsBillDetail2.Active = False then
          adsBillDetail2.Open;
      end;
    2: begin
        View1.DataController.DataSource := dsBillDetail3;
        if not Assigned(dsBillDetail3.DataSet) then
          dsBillDetail3.DataSet := adsBillDetail3;
        if adsBillDetail3.Active = False then
          adsBillDetail3.Open;
      end;
    3: begin
        View1.DataController.DataSource := dsBillDetail4;
        if not Assigned(dsBillDetail4.DataSet) then
          dsBillDetail4.DataSet := adsBillDetail4;
        if adsBillDetail4.Active = False then
          adsBillDetail4.Open;
      end;
    4: begin
        View1.DataController.DataSource := dsBillDetail5;
        if not Assigned(dsBillDetail5.DataSet) then
          dsBillDetail5.DataSet := adsBillDetail5;
        if adsBillDetail5.Active = False then
          adsBillDetail5.Open;
      end;
  end;
  LoadMxGridView(stBill,BillMxType[DataTag],View1);
//  if nTag=1 then begin   //如果是报关数据
//    if View1.GetColumnByFieldName('申报要素')<>nil then begin
//       View1.GetColumnByFieldName('申报要素').Visible := True;
//    end;
//  end;
end;

procedure TFrmBillInput.FormDestroy(Sender: TObject);
begin
  AdqSelect.Prepared := False;
  SaveMxGridView(stBill,BillMxType[DataTag],View1);
end;

procedure TFrmBillInput.FormShow(Sender: TObject);
begin
  HidePnl;
  View1.DataController.DataSource := dsBillDetail1;
  OpenBillData(BillNo);
  if EditCid.CanFocus then
    EditCID.SetFocus;
  ModiData := False;

  ModiData := False;
  if IsAdmin then Self.PopupMenu := PopupMenu1;
  DataTag := 0;
  LoadMxGridView(stBill,BillMxType[DataTag],View1);
end;

procedure TFrmBillInput.GetWxhtBaseInfo(Hth: string);  //获取外销合同的基础数据
var
  Qry:TADOQuery;
  KhInfo:string;
begin
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 外销合同 ');
    Qry.SQL.Add('Where 合同号='+addYH(Hth));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(adsBill,'合同号',Qry,'合同号');
      SampleData(adsBill,'客户订单号',Qry,'客户订单号');
      SampleData(adsBill,'贸易性质',Qry,'贸易方式');
      SampleData(adsBill,'贸易国别',Qry,'国别');
      SampleData(adsBill,'客户编号',Qry,'客户编号');
      SampleData(adsBill,'客户简称',Qry,'客户简称');
      SampleData(adsBill,'客户名称',Qry,'客户名称');
      SampleData(adsBill,'客户地址',Qry,'客户地址');
      SampleData(adsBill,'客户传真',Qry,'客户传真');
      SampleData(adsBill,'成交条件',Qry,'价格条款');
      SampleData(adsBill,'结汇方式',Qry,'付款方式');
      SampleData(adsBill,'中文包装单位',Qry,'包装方式');
      SampleData(adsBill,'币制',Qry,'外币币别');
      SampleData(adsBill,'代理公司',Qry,'代理公司');
      SampleData(adsBill,'品名简述',Qry,'品名简述');
      SampleData(adsFreightPort,'开船日期',Qry,'装船时间');
      SampleData(adsFreightPort,'运输方式',Qry,'运输方式');
      SampleData(adsFreightPort,'起运港',Qry,'起运港口');
      SampleData(adsFreightPort,'目的港',Qry,'目的港口');

      Khinfo := Trim(Qry.FieldByName('客户地址').AsString) + #13#10;
      KhInfo := KhInfo + 'TEL:' +
        Trim(Qry.FieldByName('客户电话').AsString);
      SampleData(adsBill, '收货人', KhInfo);
      SampleData(adsBill, '抬头人', KhInfo);
      SampleData(adsBill, '通知人', KhInfo);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.GetWxhtDataByWxID(WriSet: TDataSet; WxID: Integer);
  //根据外销ID获取数据
var
  Qry: TADOQuery;
  CID: string; //合同号
begin
  if WxID = 0 then Exit;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From 外销合同明细';
  Qry.SQL.Add('Where ID=' + Inttostr(WxID));
  try
    Qry.Open;
    if Qry.RecordCount > 0 then begin
      if FHasLinkWxhth = '' then begin
        CID := Trim(Qry.FieldByName('合同号').AsString);
        FHasLinkWxhth := CID;
        UpDateBillFromContract(CID);
      end;
      CopyRecord(Qry, WriSet, '序号');
      SampleData(WriSet, '单价', Qry, '产品单价');
      SampleData(WriSet, '金额', Qry, '总金额');
      SampleData(WriSet, '件数', Qry, '包装件数');
      SampleData(WriSet, '数量', Qry, '产品数量');
      SampleData(WriSet, '合计毛重', Qry, '毛重');
      SampleData(WriSet, '合计净重', Qry, '净重');
      SampleData(WriSet, '换汇成本', '收购单价', '单价', 3, '/');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.CalcBGJE(DataSet: TDataSet; CalcAllRec: Boolean = False);
  //计算报关金额(False时仅当前记录)
var
  BGJE, CGJE, BGFH: Double;
begin //报关金额：    ＝采购金额/1.17/报关换汇
  if DataSet.Active = False then Exit;
  if not (DataTag in [0, 1, 2]) then Exit;
  with DataSet do begin
    if CalcAllRec then First;
    while not Eof do begin
      CGJE := FieldByName('收购金额').AsFloat;
      BGFH := FieldByName('报关换汇').AsFloat;
      if BGFH <> 0 then begin
        BGJE := CGJE / 1 / BGFH
      end else begin
        BGJE := 0;
      end;
      BGJE := StrToFloatDef(FormatFloat('0.000', BGJE), 0);
      SampleData(DataSet, '报关金额', BGJE);
      if CalcAllRec = False then begin
        Break;
      end else begin
        Next;
      end;
    end;
  end;
end;

procedure TFrmBillInput.GetBTHMXTOMxSJ4(aFPH: string);
  //将备妥货明细数据复制至明细数据四五
var
  Qry: TADOQuery;
begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From 备妥货通知单明细 ';
  Qry.SQL.Add('Where 发票号=' + addYH(aFPH));
  Qry.SQL.Add(' Order By 序号,ID');
  try
    try
      Qry.Open;
      ShowPnl(0, Qry.RecordCount);
      Qry.First;
      while not Qry.Eof do begin
        ShowPnl();
        adsBillDetail4.Append;
        CopyRecord(Qry, adsBillDetail4, '发票号,ID');
        adsBillDetail5.Append;
        CopyRecord(Qry, adsBillDetail5, '发票号,ID');
        Qry.Next;
      end;
      adsBillDetail4.First;
      adsBillDetail5.First;
      Qry.Close;
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
    HidePnl;
  end;
end;

procedure TFrmBillInput.GetCurCPZwInfo(DataSet: TDataSet);    //获取当前记录的产品中文信息
var
  CpBH,CPMC:string;
  Qry:TADOQuery;
begin
  CpBH := DataSet.FieldByName('产品编号').AsString;
  CPMC := DataSet.FieldByName('产品编号').AsString;
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 中文名称,海关编码 from 产品表 ';
    if CpBH<>'' then Qry.SQL.Add('Where 产品编号='+addYH(CpBH))
    else Qry.SQL.Add('Where 产品名称='+addYH(CpBH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,DataSet);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

procedure TFrmBillInput.UpdateGfInfo(DwBH: string);
  //根据厂家编号更新资料
var
  Qry: TAdoQuery;
  Dt: TDataSet;
begin
  if not Assigned(View1.DataController.DataSet) then
    Exit;
  Dt := View1.DataController.DataSet;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where 客户编号=' + AddYH(DWBH) + ' Or 客户简称=' +
    AddYH(DWBH));
  Qry.SQL.Add(' Or 客户名称=' + AddYH(DWBH));
  try
    Qry.Open;
    if Qry.RecordCount > 0 then begin
      SampleData(Dt, '厂家名称', Qry, '客户名称');
      SampleData(Dt, '工厂', Qry, '客户名称');
      SampleData(Dt, '厂家编号', Qry, '客户编号');
      SampleData(Dt, '厂家简称', Qry, '客户简称');
    end else begin
      CopyTo(Qry.SQL.text);
      ShowMessage('工厂[' + DWBH + ']不存在');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.GridTVGCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  CID, WhereStr: string;
  Dt: TDataSet;
begin
  if not Assigned(View1.DataController.DataSet) then
    Exit;
  Dt := View1.DataController.DataSet;
  WhereStr := ' (国别=''中国'') ';
  case ViewDataType of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName +
      ';%'')';
  end;
  CID := MySelClient(True, '客户名称');
  SampleData(Dt, '厂家名称', CID);
  SampleData(Dt, '工厂', CID);
  UpdateGfInfo(Cid); //根据厂家编号更新资料  //
end;

procedure TFrmBillInput.GridTVGCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv: string;
begin
  vv := VariantAsString(DisplayValue);
  UpdateGfInfo(vv);
end;

//===========报关数据复制=============

procedure TFrmBillInput.ZBGCopyTable(SourTbl, TargetTbl: TDataSet; Rate: Currency
  = 9.4); //对两个表进行记录拷贝
var
  i: integer;
  FieldName: string;
  SavePlace: TBookMark;
  FldType: TFieldType;
begin
  if SourTbl.IsEmpty then
    exit;
  SavePlace := SourTbl.GetBookmark;
  try
    SourTbl.DisableControls;
    SourTbl.First;
    while not SourTbl.Eof do begin
      TargetTbl.Append;
      TargetTbl.Edit;
      for i := 0 to SourTbl.FieldCount - 1 do begin
        FieldName := SourTbl.Fields[i].FullName;
        if TargetTbl.Fields.FindField(FieldName) <> nil then begin
          FldType := TargetTbl.FieldByName(FieldName).DataType;
          case FldType of
            ftString, ftSmallint, ftInteger, ftWord,
              ftBoolean, ftFloat, ftCurrency, ftDate, ftTime, ftDateTime,
              ftBytes, ftMemo, ftFmtMemo, ftWideString, ftFixedChar, ftLargeint,
              ftBCD, ftBlob:
              //  ftParadoxOle, ftDBaseOle, ftTypedBinary, ftCursor,
              //  ftADT, ftArray, ftReference, ftDataSet, ftOraBlob, ftOraClob,
              //  ftGraphic,ftAutoInc,ftVarBytes,ftUnknown,ftVariant,
              //  ftInterface, ftIDispatch, ftGuid, ftTimeStamp, ftFMTBcd
              TargetTbl.FieldByName(FieldName).Value :=
                SourTbl.FieldByName(FieldName).Value;
          end;
        end;
      end;
      TargetTbl.Edit;
      TargetTbl.FieldByName('单价').AsCurrency :=
        TargetTbl.FieldByName('收购单价').AsCurrency / Rate;
      TargetTbl.FieldByName('金额').AsCurrency :=
        TargetTbl.FieldByName('单价').AsCurrency *
        TargetTbl.FieldByName('数量').AsCurrency;
      TargetTbl.Post;
      SourTbl.Next;
    end;
  finally
    SourTbl.EnableControls;
    SourTbl.GotoBookmark(SavePlace);
    SourTbl.FreeBookmark(SavePlace);
  end;
end;

procedure TFrmBillInput.TotalBGTable;
  //对报关表进行数据汇总小计总计
var
  FPH, sqlstr: string;
  R: Currency;
begin
  //=========================处理报关数据=========================

  FPH := trim(AdsBill.fieldbyname('发票号').AsString);
  with adqTemp do begin
    Close;
    Sql.Text := 'Delete 报关临时表 ';
    ExecSql;
  end;

  with AdqBGTemp do begin
    Close;
    Sql.Text := 'select * from 报关临时表 Where 发票号=''' + FPH +
      '''  order by 序号 ';
    Open;
  end;

  R := AdsBill.fieldbyname('汇率').ascurrency;
  ZBGCopyTable(TDataSet(AdsBillDetail1), TDataSet(AdqBGTemp), R);
  with AdqBGTemp do begin
    try
      Connection.BeginTrans;
      UpdateBatch;
      Connection.CommitTrans;
    except
      raise;
      Connection.RollbackTrans;
      Exit;
    end;
  end;
  with adqtemp do begin
    Close;
    Sqlstr :=
      'Select 产品名称,数量小计=Sum(数量),件数小计=Sum(件数),毛重小计=Sum(合计毛重), ';
    Sqlstr := SqlStr +
      ' 净重小计=Sum(合计净重),体积小计=Sum(体积),金额小计=Sum(金额) ';
    Sqlstr := SqlStr +
      ' from 报关临时表 group by 产品名称 order by 产品名称';
    Sql.Text := SqlStr;
    Open;
  end;

  BGRes := 0;
  with Adqtemp do begin
    AdsBillDetail2.First;
    while not eof do begin
      AdsBillDetail2.Append;
      AdsBillDetail2.Edit;
      AdsBillDetail2.FieldByName('发票号').AsString :=
        AdsBill.FieldByName('发票号').AsString;
      AdsBillDetail2.FieldByname('产品名称').AsString :=
        FieldByname('产品名称').AsString;
      AdsBillDetail2.FieldByname('数量').AsString :=
        FieldByname('数量小计').AsString;
      AdsBillDetail2.FieldByname('件数').AsString :=
        FieldByname('件数小计').AsString;
      AdsBillDetail2.FieldByname('合计毛重').AsString :=
        FieldByname('毛重小计').AsString;
      AdsBillDetail2.FieldByname('合计净重').AsString :=
        FieldByname('净重小计').AsString;
      AdsBillDetail2.FieldByname('体积').AsString :=
        FieldByname('体积小计').AsString;
      AdsBillDetail2.FieldByname('金额').AsString :=
        FieldByname('金额小计').AsString;
      AdsBillDetail2.FieldByname('单价').AsCurrency :=
        FieldByname('金额小计').AsCurrency /
        FieldByname('数量小计').AsCurrency;
      AdsBillDetail2.Post;
      Next;
    end;
  end;
  BGRes := 1;

  //===============================报关数据处理完毕=====================

end;

procedure TFrmBillInput.adsBillDetail1AfterDelete(DataSet: TDataSet);
begin
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  ModiData := True;
end;

procedure TFrmBillInput.UpdateCommInfoFromContract(Hth, Cpbh: string; WriteDt:
  TDataSet);
//从合同中更新产品信息
var
  Qry, Qry2: TAdoQuery;
begin
  if WriteDt = nil then
    WriteDt := AdsBillDetail1 as TDataSet;
  if not Assigned(WriteDt) then
    Exit;
  if not WriteDt.active then
    Exit;
  if not WriteDt.CanModify then
    Exit;
  Qry := TAdoQuery.Create(Self);
  Qry2 := TAdoQuery.Create(Self);
  try
    Qry.Connection := AdsBillDetail1.Connection;
    Qry.SQL.Text := 'Select * From 外销合同明细';
    Qry.SQL.Add('Where 合同号=''' + Hth + ''' And 产品编号=''' + Cpbh +
      '''');
    Qry2.Connection := AdsBillDetail1.Connection;
    Qry2.SQL.Text := 'Select * From 产品表 Where 产品编号=''' + Cpbh +
      '''';
    Qry.Open;
    Qry2.Open;
    if not Qry.IsEmpty then begin
      if not Qry2.IsEmpty then begin
        CopyRecord(Qry2, WriteDt);
      end;
      CopyRecord(Qry, WriteDt,
        '单箱数;单件净重;单件毛重;单件体积;长;宽;高;');
      SampleData(WriteDt, '单价', Qry, '产品单价');
      SampleData(WriteDt, '换汇成本', '收购单价', '单价', 3, '/');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmBillInput.TabSet1Change(Sender: TObject; NewTab: Integer;
  var AllowChange: Boolean);
begin
  PageControl1.ActivePageIndex := NewTab;
end;

procedure TFrmBillInput.saveGridMnuClick(Sender: TObject);
begin
  SaveMxGridView(stBill,BillMxType[DataTag],View1);   //保存当前表格格式
end;

procedure TFrmBillInput.sbtnSelectFactoryClick(Sender: TObject);
var
  Dt: TDataSet;
  ds: TDataSource;
  FactoryName: string;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;

  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;

  FactoryName := SelTbl('客户表', '客户简称', '国别=''中国''', '',
    '客户名称,客户简称,客户地址,客户国别,客户编号,客户电话,客户传真,客户联系人');
  if FactoryName = '' then
    Exit;

  if Dt.FindField('工厂') <> nil then begin
    Dt.First;
    while not Dt.Eof do begin
      Dt.Edit;
      Dt.FieldByName('工厂').AsString := FactoryName;
      Dt.Post;
      Dt.Next;
    end;
  end;
end;

procedure TFrmBillInput.GridTVDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  Zsl, Zjs, Zje, Zsgje, Ztj, Zmz, Zjz, Ztsje, BgZje: Double;
begin
  if not (adsFreight.Active and adsBillDetail1.Active) then Exit;
  if (View1.DataController.DataSource = dsBillDetail1) and
    adsBillDetail1.Active then begin //处理议付合计数
    View1.GetFooterSumItemValue(Zsl, '数量');
    View1.GetFooterSumItemValue(Zjs, '件数');
    View1.GetFooterSumItemValue(Zje, '金额');
    View1.GetFooterSumItemValue(Zsgje, '收购金额');
    View1.GetFooterSumItemValue(Ztj, '体积');
    View1.GetFooterSumItemValue(ZMz, '合计毛重');
    View1.GetFooterSumItemValue(ZJz, '合计净重');

    SampleData(adsFreight, '总数量', Zsl);
    SampleData(adsFreight, '总件数', Zjs);
    SampleData(adsFreight, '总金额', ZJe);
    SampleData(adsFreight, '销售成本', ZSgje);
    if ZTj <> 0 then
      SampleData(adsFreight, '总体积', ZTj);
    if ZMz>0 then
      SampleData(adsFreight, '总毛重', ZMz);
    if ZJz>0 then
      SampleData(adsFreight, '总净重', ZJz);
    SampleData(adsFreight, '发票金额', '总金额', '折扣金额', 2, '-');
  end;
  if (View1.DataController.DataSource = dsBillDetail2) and
    adsBillDetail2.Active then begin //处理报关合计数
    View1.GetFooterSumItemValue(Zsl, '数量');
    View1.GetFooterSumItemValue(Zjs, '件数');
    View1.GetFooterSumItemValue(BgZje, '报关金额');
    View1.GetFooterSumItemValue(Zsgje, '收购金额');
    View1.GetFooterSumItemValue(Ztj, '体积');
    View1.GetFooterSumItemValue(ZMz, '合计毛重');
    View1.GetFooterSumItemValue(ZJz, '合计净重');

    SampleData(adsFreight, '报关总数量', Zsl);
    SampleData(adsFreight, '报关总件数', Zjs);
    SampleData(adsFreight, '报关总金额', BgZje);
    if ZTj <> 0 then
      SampleData(adsFreight, '报关总体积', ZTj);
    SampleData(adsFreight, '报关总毛重', ZMz);
    SampleData(adsFreight, '报关总净重', ZJz);
  end;
end;

procedure TFrmBillInput.CopyRecBtnClick(Sender: TObject);
var
  sIdx, dIdx: Integer;
  sTbl, dTbl: string;
  sDt, dDt: TDataSet;
  t: TComponent;
  Mark: TBookmark;
begin
  with TFrmCopyBillDetail.Create(Self) do begin
    SouBox.ItemIndex := DataTag - 1;
    DesBox.ItemIndex := DataTag;
    if DesBox.ItemIndex = 0 then
      DesBox.ItemIndex := 1;
    if ShowModal = mrOk then begin
      try
        sIdx := SouBox.ItemIndex + 1;
        dIdx := DesBox.ItemIndex + 1;
        sTbl := 'AdsBillDetail' + InttoStr(sIdx);
        dTbl := 'AdsBillDetail' + InttoStr(dIdx);
        sDt := nil;
        dDt := nil;
        t := Self.FindComponent(sTbl);
        if assigned(t) then sDt := T as TDataSet;
        t := Self.FindComponent(dTbl);
        if assigned(t) then dDt := T as TDataSet;
        if Assigned(sDt) and Assigned(dDt) then begin
          if sDt.RecordCount > 0 then begin
            if CheckBox1.Checked then begin
              dDt.First;
              while not dDt.Eof do
                dDt.Delete;
            end;
            ShowPnl(0, sDt.RecordCount);
            sDt.DisableControls;
            dDt.DisableControls;
            Mark := sDt.GetBookmark;
            sDt.First;
            while not sDt.Eof do begin
              ShowPnl(1);
              dDt.Append;
              CopyRecord(sDt, dDt, '序号,ID');
              dDt.Post;
              sDt.Next;
            end;
            if sDt.BookmarkValid(Mark) and (sDt.RecordCount > 0) then
              sDt.GotoBookmark(Mark)
            else
              sDt.First;
            dDt.First;
            sDt.EnableControls;
            dDt.EnableControls;
            ShowMessage('数据复制成功!!!');
          end
          else begin
            ShowMessage('源数据记录数为空,没有复制数据!');
          end;
        end;
      finally
        HidePnl;
        BtnSave.Enabled := True;
      end;
    end;
    Free;
  end;
end;

procedure TFrmBillInput.SortRecBtnClick(Sender: TObject);
var
  Xh: string;
  Idx: Integer;
  Dt: TDataSet;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;

  if MessageDlg('确实想排序吗?', mtWarning, [MbYes, MbCancel], 0) <> MrYes
    then Exit;
  Dt := GRID.DataController.DataSource.DataSet;
  Grid.BeginUpdate;
  Dt.DisableControls;
  ShowPnl(0, Dt.RecordCount);
  try
    SortRecBtn.Enabled := False;
    FDisRun := True;
    Idx := 0;
    Dt.First;
    while not Dt.Eof do begin
      ShowPnl(1);
      Inc(Idx);
      Xh := LeftWith0(Idx, xhWid);
      Dt.Edit;
      Dt.FieldByName('序号').AsString := Xh;
      Dt.Post;
      case DataTag of
        0: FMaxXh1 := Xh;
        1: FMaxXh2 := Xh;
        2: FMaxXh3 := Xh;
        3: FMaxXh4 := Xh;
        4: FMaxXh5 := Xh;
      end;
      Dt.Next;
    end;
    Dt.First;
  finally
    HidePnl;
    Dt.EnableControls;
    SortRecBtn.Enabled := True;
    FDisRun := False;
    Grid.EndUpdate;
  end;
end;

procedure TFrmBillInput.InsRecBtnClick(Sender: TObject);
var
  CurLine, XhIdx, IDx: Integer;
  Dt: TDataSet;
  sXh, GoToXh: string;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;

  XhIdx := GRID.GetItemIndex('序号');
  if XhIdx = -1 then begin
    ShowMessage('不能定位序号列!');
    Exit;
  end;
  CurLine := GRID.DataController.RecNo;
  if CurLine < 1 then CurLine := 1;
  ShowPnl(0, Dt.RecordCount);
  Label50.Caption := '正在刷新序号,请等待...';
  GRID.BeginUpdate;
  Dt.DisableControls;
  try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    while not Dt.Eof do begin
      ShowPnl(1);
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      if IDx < CurLine then begin
        sXh := LeftWith0(Idx, XhWid);
      end
      else begin
        sXh := LeftWith0(Idx + 1, XhWid);
      end;
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    end;
    sXh := LeftWith0(CurLine, XhWid);
    Dt.Append;
    SampleData(Dt, '序号', sXh);
    if Dt.State in [dsInsert, dsEdit] then Dt.Post;

    Grid.DataController.ClearSelection;
    GoToXh := LeftWith0(CurLine, XhWid);
    FLocateXh := GoToXh;
    SaveAgain(TADODataSet(Dt));
    if Dt.Locate('序号', GoToXh, []) = False then
      Dt.First;
  finally
    Dt.EnableControls;
    Grid.EndUpdate;
    HidePnl;
  end;
end;

procedure TFrmBillInput.LoadGridMnuClick(Sender: TObject);
begin
  LoadMxGridView(stBill,BillMxType[DataTag],View1);   //保存当前表格格式
end;

procedure TFrmBillInput.AppRecBtnClick(Sender: TObject);
var
  Dt: TDataSet;
  MaxXh: string;
  Idx, Cnt: Integer;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;
  MaxXh := '000';
  case DataTag of
    0: MaxXh := FMaxxh1;
    1: MaxXh := FMaxxh2;
    2: MaxXh := FMaxxh3;
    3: MaxXh := FMaxxh4;
    4: MaxXh := FMaxxh5;
  end;
  Cnt := Dt.RecordCount;
  Idx := StrtoIntDef(MaxXh, 1);
  if Cnt > Idx then Idx := Cnt;
  Inc(Idx);
  MaxXh := LeftWith0(Idx, xhWid);
  Grid.BeginUpdate;
  try
    AppRecBtn.Enabled := False;
    FDisRun := True;
    Dt.Append;
    Dt.FieldByName('序号').AsString := MaxXh;
    Dt.Post;
    case DataTag of
      0: FMaxxh1 := MaxXh;
      1: FMaxxh2 := MaxXh;
      2: FMaxxh3 := MaxXh;
      3: FMaxxh4 := MaxXh;
      4: FMaxxh5 := MaxXh;
    end;
    Dt.Locate('序号', MaxXh, []);
  finally
    AppRecBtn.Enabled := True;
    FDisRun := False;
    Grid.EndUpdate;
  end;
end;

procedure TFrmBillInput.DelRecBtnClick(Sender: TObject);
var
  Idx: Integer;
  Dt: TDataSet;
  Xh: string;
  Mark: TBookMark;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;

  with Dt do begin
    if Active and (RecordCount > 0) then begin
      if Application.MessageBox('是否删除产品明细数据?',
        pchar(Caption), MB_YESNO + MB_ICONQUESTION) = idYes then begin
        try
          DelRecBtn.Enabled := False;
          //          GridTv.BeginUpdate;
          //          Delete ;
          Grid.DataController.DeleteSelection;
          Mark := GetBookmark;
          Idx := 0;
          First;
          while not Eof do begin
            Inc(Idx);
            Xh := LeftWith0(Idx, xhWid);
            Edit;
            FieldByName('序号').AsString := Xh;
            Post;
            case DataTag of
              0: FMaxXh1 := Xh;
              1: FMaxXh2 := Xh;
              2: FMaxXh3 := Xh;
              3: FMaxXh4 := Xh;
              4: FMaxXh5 := Xh;
            end;
            Next;
          end;
          if BookmarkValid(Mark) and (RecordCount > 0) then
            GotoBookMark(Mark)
          else
            First;
        finally
          DelRecBtn.Enabled := True;
          //          GridTv.EndUpdate;
        end;
      end;
    end;
  end;
end;

procedure TFrmBillInput.SortByXhColumn; //根据序号列排序
var
  Kdx: Integer;
  Mark: TBookmark;
  Dt: TDataSet;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;
  Grid.BeginUpdate;
  TCustomADODataSet(Dt).Sort := '';
  TCustomADODataSet(Dt).Sort := '序号 ASC ';
  GRID.EndUpdate;

  Exit;

end;

procedure TFrmBillInput.UpRecBtnClick(Sender: TObject);
var
  CurLine, Cnt, ToRow, XhIdx, IDx: Integer;
  Dt: TDataSet;
  sXh, GoToXh: string;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;

  XhIdx := GRID.GetItemIndex('序号');
  if XhIdx = -1 then begin
    ShowMessage('不能定位序号列!');
    Exit;
  end;
  CurLine := GRID.DataController.RecNo;
  Cnt := Grid.DataController.RecordCount;
  if Cnt = 0 then begin
    ShowMessage('没有记录!');
    Exit;
  end;
  if CurLine = -1 then begin
    ShowMessage('请先选择一条记录!');
    Exit;
  end;
  ToRow := GetMoveTOLine(CurLine, Cnt, -1); //获取要移动至的行号
  if ToRow = -9999 then Exit;
  if ToRow > Cnt then ToRow := Cnt;
  if ToRow <= 0 then ToRow := 1;

  //Label50.Caption := IntToStr(Dt.RecordCount);
  ShowPnl(0, Dt.RecordCount);
  View1.BeginUpdate;
  Dt.DisableControls;
  try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    while not Dt.Eof do begin
      ShowPnl(1);
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      if IDx < ToRow then begin
        sXh := LeftWith0(Idx, XhWid);
      end
      else begin
        if (IDx < CurLine) then begin
          sXh := LeftWith0(Idx + 1, XhWid);
        end
        else begin
          if IDx = CurLine then begin
            sXh := LeftWith0(ToRow, XhWid);
          end
          else begin
            sXh := LeftWith0(Idx, XhWid);
          end;
        end
      end;
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    end;
    Grid.DataController.ClearSelection;
    GoToXh := LeftWith0(ToRow, XhWid);
    FLocateXh := GoToXh;
    SaveAgain(TADODataSet(Dt));
    if Dt.Locate('序号', GoToXh, []) = False then
      Dt.First;
  finally
    //   TCustomADODataSet(Dt).Sort := '序号 ASC';
    Dt.EnableControls;
    Grid.EndUpdate;
    HidePnl;
  end;
end;

procedure TFrmBillInput.VaildDzTT(BillTitle: string);
begin
  with adqtemp do begin
    Close;
    Sql.Clear;
    Sql.Add('Select * from 公司名称 ');
    Sql.Add(' Where 英文名称=''' + BillTitle + '''');
    Open;
    if not eof then begin
      AdsBill.Edit;
      AdsBill.FieldByName('抬头地址').AsString :=
        FieldByName('英文地址').AsString;
        FieldByName('英文地址').AsString ;
      AdsBill.FieldByName('发货人').AsString :=
        FieldByName('英文名称').AsString +#13 +
        FieldByName('英文地址').AsString ;
    end;
  end;
end;

procedure TFrmBillInput.VaildBGTT(BillTitle: string);
begin
  with adqtemp do begin
    Close;
    Sql.Clear;
    Sql.Add('Select * from 公司名称 ');
    Sql.Add(' Where 英文名称=''' + BillTitle + '''');
    Open;
    if not eof then begin
      AdsBill.Edit;
      AdsBill.FieldByName('报关人').AsString :=
        FieldByName('英文名称').AsString +#13 +
        FieldByName('英文地址').AsString ;
    end;
  end;
end;

procedure TFrmBillInput.View2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

end;

{Procedure TFrmBillInput.UpRecBtnClick(Sender: TObject);
Var
  vv:Variant;
  Xh,xh0,OLdXH:String;
  Kdx,recNo:Integer;
  Mark:TBookmark ;
  Dt: TDataSet;
Begin
  If Not (Assigned(GridTv.DataController.DataSource) And
    Assigned(GridTv.DataController.DataSource.DataSet) And
    GridTv.DataController.DataSource.DataSet.Active) Then Exit;

  Dt := GridTv.DataController.DataSource.DataSet;
  Kdx:=GridTv.GetItemIndex('序号');
  If Kdx=-1 Then Exit;
  recNo:=GridTv.DataController.RecNo;
  if recNo<=1 Then Exit;
  vv:=GridTv.DataController.Values[recNo-1,Kdx];
  if VarType(vv) in [varNULL,varEmpty] Then vv:='';
  Xh := Trim(VarAsType(vv,varString));
  if Xh='' then begin
    ShowMessage('没有序号,请先点击排序按钮进行排序!');
    Exit;
  End;
  With Dt Do begin
    DisableControls ;
    Mark:=GetBookmark;
    xh0:= LeftWith0(StrToIntDef(Xh,recNo)-1,XhWid);
    if Locate('序号',xh0,[])=False Then begin
      ShowMessage(Format('打不到序号[s%],请击排序按钮重新排列!',[xh0]));
      If BookmarkValid(Mark) then GotoBookmark(Mark)
      Else First;
      EnableControls;
      Exit;
    end;
  End;
  OLdXH:='!@#';
  GridTv.BeginUpdate ;
  try
    With Dt Do begin
      If Locate('序号',xh,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=OLdXH;
        Post;
      End;
      If Locate('序号',xh0,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=XH;
        Post;
      end;
      If Locate('序号',OldXh,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=Xh0;
        Post;
      end;
      FLocateXh:=xh0;
      If State in [dsInsert,dsEdit] then Post ;
      SortByXhColumn;
      If Locate('序号',xh0,[])=False Then
        First;
    end;
  finally
    Dt.EnableControls;
    GridTv.EndUpdate ;
  End;
End;   }

procedure TFrmBillInput.DnRecBtnClick(Sender: TObject);
var
  CurLine, Cnt, ToRow, XhIdx, IDx: Integer;
  Dt: TDataSet;
  sXh, GoToXh: string;
  GRID: TcxGridDBTableView;
begin
  Dt := View1.DataController.DataSource.DataSet;
  GRID := View1;
  if (Assigned(Dt) = False) or (Dt.Active = False) then Exit;

  XhIdx := Grid.GetItemIndex('序号');
  if XhIdx = -1 then begin
    ShowMessage('不能定位序号列!');
    Exit;
  end;
  CurLine := Grid.DataController.RecNo;
  Cnt := Grid.DataController.RecordCount;
  if Cnt = 0 then begin
    ShowMessage('没有记录!');
    Exit;
  end;
  if CurLine = -1 then begin
    ShowMessage('请先选择一条记录!');
    Exit;
  end;
  ToRow := GetMoveTOLine(CurLine, Cnt, 1); //获取要移动至的行号
  if ToRow = -9999 then Exit;
  if ToRow > Cnt then ToRow := Cnt;
  if ToRow <= 0 then ToRow := 1;

  // Label50.Caption := IntToStr(Dt.RecordCount);
  ShowPnl(0, Dt.RecordCount);
  Grid.BeginUpdate;
  Dt.DisableControls;
  try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    while not Dt.Eof do begin
      ShowPnl(1);
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      if Idx < CurLine then begin
        sXh := LeftWith0(Idx, XhWid);
      end
      else
        if IDx = CurLine then begin
        sXh := LeftWith0(ToRow, XhWid);
      end
      else
        if (IDx > CurLine) and (IDx <= ToRow) then begin
        sXh := LeftWith0(Idx - 1, XhWid);
      end
      else
        sXh := LeftWith0(Idx, XhWid);
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    end;
    Grid.DataController.ClearSelection;
    GoToXh := LeftWith0(ToRow, XhWid);
    FLocateXh := GoToXh;
    SaveAgain(TADODataSet(Dt));
    if Dt.Locate('序号', GoToXh, []) = False then
      Dt.First;
  finally
    //   TCustomADODataSet(Dt).Sort := '序号 ASC';
    Dt.EnableControls;
    Grid.EndUpdate;
    HidePnl;
  end;
end;

procedure TFrmBillInput.SpeedButton1Click(Sender: TObject);
begin
  MsgPnl.Visible := False;
end;

procedure TFrmBillInput.adsBillDetail1NewRecord(DataSet: TDataSet);
var
  Hth, MaxXh: string;
  Idx: Integer;
begin
  Idx := DataSet.RecordCount;
  Inc(Idx);
  MaxXh := LeftWith0(Idx, XhWid);
  SetNull(DataSet);
  Hth := Trim(AdsBill.FieldByName('合同号').AsString);
  DataSet.Edit;
  if DataSet.FindField('发票号') <> nil then
    DataSet.FieldByName('发票号').AsString :=
      AdsBill.FieldByName('发票号').AsString;
  if DataSet.FindField('合同号') <> nil then
    DataSet.FieldByName('合同号').AsString := Hth;
  if DataSet.FindField('序号') <> nil then
    DataSet.FieldByName('序号').AsString := MaxXh;
  if DisRun then
    Exit; //在某些情况下禁止运行某些程序代码
  BtnSave.Enabled := True;
  DataSet.Post;
  DataSet.Edit;
end;

procedure TFrmBillInput.adsBillDetail2BeforePost(DataSet: TDataSet);
begin
  CalcTsJe(DataSet); //计算退税金额
  CalcBGJE(DataSet, False); //计算报关金额(仅当前记录)
  SampleData(DataSet, '换汇成本', '收购单价', '单价', 3, '/');
  WtDetailLB(DataSet);
  if DataSet.Name = adsBillDetail1.Name then begin
    SampleData(DataSet, '原议付数量', DataSet, '数量');
  end;
  if DataSet.Name = adsBillDetail2.Name then begin
    SampleData(DataSet, '数量差额', '原议付数量', '数量', 0, '-');
  end;
end;

procedure TFrmBillInput.GridTVDBColumn17PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Dj, Sl: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  Dj := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Sl := FieldByName('数量').AsFloat;
    FieldByName('单价').AsFloat := Dj;
    FieldByName('金额').AsCurrency := Sl * Dj;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn20PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Je, Sl, Dj: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  Je := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Sl := FieldByName('数量').AsFloat;
    FieldByName('金额').AsCurrency := Je;
    if Sl <> 0 then
      Dj := Je / Sl
    else
      Dj := 0;
    FieldByName('单价').AsFloat := Dj;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn25PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  L, W, H, OneTj, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  L := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Js := FieldByName('件数').AsFloat;
    W := FieldByName('宽').AsFloat;
    H := FieldByName('高').AsFloat;
    FieldByName('长').AsFloat := L;
    OneTj := L * W * H / 1000000;
    FieldByName('单件体积').AsCurrency := OneTj;
    FieldByName('体积').AsCurrency := OneTj * Js;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn26PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  L, W, H, OneTj, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  W := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    L := FieldByName('长').AsFloat;
    H := FieldByName('高').AsFloat;
    OneTj := L * W * H / 1000000;
    FieldByName('宽').AsFloat := W;
    FieldByName('单件体积').AsCurrency := OneTj;
    Js := FieldByName('件数').AsFloat;
    FieldByName('体积').AsCurrency := OneTj * Js;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn27PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  L, W, H, OneTj, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  H := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    L := FieldByName('长').AsFloat;
    W := FieldByName('宽').AsFloat;
    OneTj := L * W * H / 1000000;
    FieldByName('高').AsFloat := H;
    FieldByName('单件体积').AsCurrency := OneTj;
    Js := FieldByName('件数').AsFloat;
    FieldByName('体积').AsCurrency := OneTj * Js;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn28PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  OneTj, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  OneTj := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    FieldByName('单件体积').AsCurrency := OneTj;
    Js := FieldByName('件数').AsFloat;
    FieldByName('体积').AsCurrency := OneTj * Js;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn29PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Tj, OneTj, Js: Double;
  Dt: TDataSet;
begin
  Exit;
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  Tj := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Js := FieldByName('件数').AsFloat;
    FieldByName('体积').AsCurrency := Tj;
    if Js <> 0 then
      OneTj := Tj / Js
    else
      OneTj := 0;
    FieldByName('单件体积').AsCurrency := OneTj;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn30PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  MZ, OneMz, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  OneMz := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Js := FieldByName('件数').AsFloat;
    FieldByName('单件毛重').AsCurrency := OneMz;
    Mz := OneMz * Js;
    if MZ <> 0 then
      FieldByName('合计毛重').AsCurrency := Mz;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn31PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  MZ, OneMz, Js: Double;
  Dt: TDataSet;
begin
  Exit;
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  Mz := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Js := FieldByName('件数').AsFloat;
    FieldByName('合计毛重').AsCurrency := Mz;
    if Js <> 0 then
      OneMz := Mz / Js
    else
      OneMz := 0;
    FieldByName('单件毛重').AsCurrency := OneMz;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn32PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JZ, OneJz, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  OneJz := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Js := FieldByName('件数').AsFloat;
    FieldByName('单件净重').AsCurrency := OneJz;
    Jz := OneJz * Js;
    FieldByName('合计净重').AsCurrency := Jz;
  end;
end;

procedure TFrmBillInput.GridTVDBColumn33PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JZ, OneJz, Js: Double;
  Dt: TDataSet;
begin
  Exit;
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  Jz := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  with Dt do begin
    Edit;
    Js := FieldByName('件数').AsFloat;
    FieldByName('合计净重').AsCurrency := Jz;
    if Js <> 0 then
      OneJz := Jz / Js
    else
      OneJz := 0;
    FieldByName('单件净重').AsCurrency := OneJz;
  end;
end;

procedure TFrmBillInput.DZTTBoxPropertiesCloseUp(Sender: TObject);
var
  BillTitle: string;
begin
  BillTitle := DZTTBox.Text;
  VaildDzTT(BillTitle);
end;

procedure TFrmBillInput.DZTTBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BillTitle: string;
begin
  if varType(DisplayValue) = VarNull then Exit;
  if adsBill.Active = False then
    exit;
  BillTitle := Trim(VarAsType(DisplayValue, VarString));
  if BillTitle <> '' then begin
    AdsBill.Edit;
    AdsBill.FieldByName('单证抬头').AsString := BillTitle;
    VaildDzTT(BillTitle);
  end;
end;

procedure TFrmBillInput.EditCIDPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  CID, WhereStr: string;
begin
  if AdsBill.Active = False then
    exit;

  WhereStr := ' (国别<>''中国'') ';
  case ViewClientType of
    0: ; //全部数据
    1: begin //部门经理
        WhereStr := WhereStr + ' And ((CHARINDEX(' + AddYH(PBmmc) +
          ',使用部门)>0)';
        WhereStr := WhereStr + ' OR (注册人=' + AddYH(PuserName) + ')';
        WhereStr := WhereStr + ' OR (CHARINDEX(' + AddYH(PuserName) +
          ',使用人员)>0))';
      end;
    2: begin //业务员
        WhereStr := WhereStr + ' And ((注册人=' + AddYH(PuserName) + ')';
        WhereStr := WhereStr + ' OR (CHARINDEX(' + AddYH(PuserName) +
          ',使用人员)>0))';
      end;
  end;

  CID := MySelClient(False, '客户简称', WhereStr);
  if CID <> '' then begin
    UpdateClientByKhJc(CID); //根据客户简称刷新数据
  end;

end;

procedure TFrmBillInput.DBComboBox5PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  s: string;
begin
  if VarType(DisplayValue) = varNull then Exit;
  s := UpperCase(VarAsType(DisplayValue, varString));
  DisplayValue := s;
  if S = 'BY AIR' then begin
    adsFreightPort.Edit;
    adsFreightPort.FieldByName('提单份数New').AsString := 'ONE ORIGINAL';
  end
  else begin
    adsFreightPort.Edit;
    adsFreightPort.FieldByName('提单份数New').AsString := '3+3 COPIES';
  end;

end;

procedure TFrmBillInput.DBEditInvoicePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  NewString, OldNo: string;
  ClickedOK: Boolean;
begin
  if not AdsBill.Active then
    exit;

  NewString := trim(AdsBill.FieldByName('发票号').AsString);
  OldNo := NewString;
  ClickedOK := InputQuery('修改发票号', '请输入新的发票号:',
    NewString);
  if ClickedOK then begin { NewString contains new input string }
    NewString := trim(NewString);
    if Uppercase(NewString) = UpperCase(OldNo) then
      exit;
    if FldValueExist('信用证条款', '发票号=', NewString) then begin
      Showmessage('发票号 [' + NewString + '] 已经存在!!!');
      Exit;
    end;
    BillNo := NewString;

    ChangeBillNo(BillNo);  //修改单据号码

  end;
end;

procedure TFrmBillInput.DBEditInvoicePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BN: string;
begin
  BN := VariantAsString(DisplayValue);
  if FldValueExist('信用证条款', '发票号', BN) then begin
    ErrorText := '发票号 ' + BN +
      '已经被占用,请确认合同未出单,或者更改发票号.';
    Error := True;
    Exit;
  end;
  if BN <> BillNo then begin
    if FldValueExist('统计资料', '发票号', BN) then begin
      adsFreight.Close;
      adsFreight.Open;
      if adsFreight.RecordCount = 0 then
        adsFreight.Append;
    end;
  end;
  ChangeBillNo(BN);  //修改单据号码
end;

procedure TFrmBillInput.PopupMenu1Popup(Sender: TObject);
begin
  inportHtMnu.Enabled := CanModi;
  MnuA1.Enabled := IsAdmin;
  MnuB1.Enabled := IsAdmin;
  MnuB2.Enabled := IsAdmin;
  StopBatchMnu.Checked := FStopBatch;
end;

procedure TFrmBillInput.PrintBtnClick(Sender: TObject);
begin
  if ModiData then begin
    MessageConfirmation('要打印,请先保存数据!');
    Exit;
  end;
  OpenAsMdiForm(TFrmSelDz, FrmSelDz, Self, False);
end;

procedure TFrmBillInput.MnuB1Click(Sender: TObject);
begin
  SetMustFld('信用证条款');
end;

procedure TFrmBillInput.MnuB2Click(Sender: TObject);
begin
  SetMustFld('货运港口信息');
end;

procedure TFrmBillInput.cxDBButtonEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CID: string;
begin
  if AdsBill.Active = False then
    exit;
  CID := vartostr(DisplayValue);
  if CID = '' then Exit;
  if FldValueExist('客户表', '客户简称', CID) = False then begin
    ErrorText :=
      '没有在数据库中找到这个简称的客户,请确认客户简称的录入正确!';
    Error := True;
    Exit;
  end;
  UpdateClientByKhJc(CID);

end;

procedure TFrmBillInput.cxDBDateEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  dt: TDateTime;
begin
  if VarType(DisplayValue) in [varNULL, varEmpty] then Exit;
  dt := VarAsType(DisplayValue, varDate);
  SampleData(adsFreightPort, '提单日期', dt);
  SampleData(adsFreightPort, '装运期', dt);
end;

procedure TFrmBillInput.cxDBMemo1DblClick(Sender: TObject);
begin
  ZMZBox.Height := 20 ;
end;

procedure TFrmBillInput.adsBillDetail1BeforePost(DataSet: TDataSet);
begin
  CalcBGJE(DataSet, False); //计算报关金额(仅当前记录)
  SampleData(DataSet, '换汇成本', '收购单价', '单价', 3, '/');
  WtDetailLB(DataSet);
  if DataSet.Name = adsBillDetail1.Name then begin
    SampleData(DataSet, '原议付数量', DataSet, '数量');
  end;
  if DataSet.Name = adsBillDetail2.Name then begin
    SampleData(DataSet, '数量差额', '原议付数量', '数量', 0, '-');
  end;
end;

procedure TFrmBillInput.DBMemo1DblClick(Sender: TObject);
begin
  ModiDBMemo(Sender);
end;

procedure TFrmBillInput.CalcTsJe(DSet: TDataSet); //计算退税金额
var
  vv: Double;
begin
  with DSet do begin
    if (FindField('退税金额') <> nil) and (FindField('收购金额')<>nil)
       and (FindField('退税率') <> nil) then begin
      vv := FieldByName('收购金额').AsCurrency / 1.17 *
        FieldByName('退税率').AsFloat / 100;
      SampleData(Dset, '退税金额', vv,2);
    end;
  end;
end;

procedure TFrmBillInput.cxEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss: string;
  Qry: TADOQuery;
  Exist: Boolean;
begin
  if VarType(DisplayValue) in [varNULL, varEmpty] then Exit;
  ss := VarAsType(DisplayValue, varString);
  if ss = '' then Exit;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From F_贷代公司';
  Qry.SQL.Add('Where 编码=' + AddYH(ss));
  Qry.SQL.Add(' Or 简称=' + AddYH(ss));
  Qry.SQL.Add(' Or 货代名称=' + AddYH(ss));
  try
    Qry.Open;
    Exist := (Qry.RecordCount > 0);
    if Exist then begin
      ss := Trim(Qry.FieldByName('货代名称').AsString);
      SampleData(adsFreight, '货代名称', Qry, '货代名称');
      DisplayValue := ss;
    end;
  finally
    Qry.Free;
  end;
  if Exist = False then begin
    ErrorText := '警告:货代[' + ss + ']不存在,请重输入或选择!';
    Error := True;
    Exit;
  end;
end;

procedure TFrmBillInput.cxEdit1PropertiesButtonClick(Sender: TObject);
var
  ss: string;
begin
  ss := SelTbl('F_贷代公司', '货代名称', '', '',
    '编码,简称,货代名称,地址,联系人,电话,传真');
  if ss <> '' then begin
    SampleData(adsBill, '货代名称', SS);
  end;
end;

procedure TFrmBillInput.GridTVSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Sl, Dxs, Js, Dj, Ye: Double;
  Dt: TDataSet;
  Hth, Cpbh, sYe: string;
  aCGID:Integer;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  Sl := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  if DataTag = 0 then begin //如果是议付数据,检查数量的最大值
    Hth := Trim(Dt.FieldByName('合同号').AsString);
    Cpbh := Trim(Dt.FieldByName('产品编号').AsString);
    sYe := GetFldValue('外销单证数量余额', '数量余额', '合同号='
      + AddYH(Hth) + ' and 产品编号=' + AddYH(Cpbh));
    ye := StrToFloatDef(sYe, 0);
    if Sl > Ye then begin
      if Get_Prop('单证录入检查产品最大余额', '否') = '是' then
        begin
        if MessageDlg('产品编号[' + Cpbh + ']的最大余额为[' + sYe +
          '],您确认要输入吗?', mtConfirmation, [mbCancel, mbYes], 0) = MrYes
          then begin
          if ChkPswd('管理员') = False then begin
            ErrorText := '产品编号[' + Cpbh + ']的最大余额为[' + sYe +
              ']';
            Error := True;
            Exit;
          end;
        end
        else begin
          ErrorText := '产品编号[' + Cpbh + ']的最大余额为[' + sYe +
            ']';
          Error := True;
          Exit;
        end;
      end
      else begin
        if Get_Prop('单证录入警告产品超出余额', '否') = '是' then
          begin
          ShowMessage('产品编号[' + Cpbh + ']的最大余额为[' + sYe +
            ']');
        end;
      end;
    end;
  end;
  if DataTag = 0 then begin //如果是议付数据,替换报关数据中原议付数量，并计算差额
    aCGID:=Dt.FieldByName('采购ID').asinteger;
    if adsBillDetail2.Active then begin
      if adsBillDetail2.Locate('采购ID',aCGID,[])=True then begin
        SampleData(adsBillDetail2,'原议付数量',Sl);
        SampleData(adsBillDetail2, '数量差额', '原议付数量', '数量', 0, '-');
      end;
    end;
  end;
  with Dt do begin
    SampleData(Dt,'数量',Sl);
    SampleData(Dt,'金额','数量','单价',2,'*');
    SampleData(Dt,'收购金额','数量','收购单价',2,'*');
    Dxs := GetFF(Dt,'单箱数',0,False);
    if Dxs <> 0 then
      Js := Sl / Dxs
    else
      Js := 0;
    if (Dxs>0) and (Js>0) then begin
      SampleData(Dt,'件数',Js);
      SampleData(Dt,'体积','件数','单件体积');
      SampleData(Dt,'合计毛重','件数','单件毛重');
      SampleData(Dt,'合计净重','件数','单件净重');
    end;
    CalcTsJe(Dt); //计算退税金额
  end;
end;

procedure TFrmBillInput.GridTVTSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
  Dt: TDataSet;
begin
  Fld:='退税率';
  vv:=VariantAsNumber(DisplayValue);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  SampleData(Dt,Fld,vv);
  CalcTsJe(Dt); //计算退税金额

end;

procedure TFrmBillInput.GridTVYYFSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SL:Double;
  Fld:string;
  Dt: TDataSet;
begin
  SL:=VariantAsNumber(DisplayValue);
  Fld:='原议付数量';
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  SampleData(Dt,Fld,SL);
  SampleData(Dt, '数量差额', '原议付数量', '数量', 0, '-');
end;

procedure TFrmBillInput.GridTVDXSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Sl, Dxs, Js: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) in [varNULL, varEmpty] then Exit;
  if not (Assigned(View1.DataController.DataSource) and
    Assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then Exit;
  Dt := View1.DataController.DataSource.DataSet;
  Dxs := VarAsType(DisplayValue, VarDouble);
  Sl := GetFF(Dt,'数量');
  SampleData(Dt,'单箱数',Dxs);
  if Dxs <> 0 then begin
    Js := Sl / Dxs;
    SampleData(Dt, '件数', Js, 3);
  end;
end;

procedure TFrmBillInput.GridTVJSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Sl, Dxs, Js, vv: Double;
  Dt: TDataSet;
begin
  if not (Assigned(View1.DataController.DataSource) and
    Assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then Exit;
  Dt := View1.DataController.DataSource.DataSet;
  if VarType(DisplayValue) = VarNull then Exit;
  Js := VarAsType(DisplayValue, VarDouble);
  Sl := GetFF(Dt,'数量',0,False);
  SampleData(Dt,'件数',Js);
  if Js <> 0 then begin
    Dxs := Sl / Js;
    SampleData(Dt,'单箱数',Dxs);
    SampleData(Dt,'体积','件数','单件体积');
    SampleData(Dt,'合计毛重','件数','单件毛重');
    SampleData(Dt,'合计净重','件数','单件净重');
  end;
end;

procedure TFrmBillInput.GridTVCPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Cpbh: string;
begin
  Cpbh := VariantAsString(DisplayValue);
  if Cpbh = '' then Exit;
  if FldValueExist('产品表', '产品编号', Cpbh) = False then Exit;
  WrtComm(Cpbh, View1.DataController.DataSet);
end;

procedure TFrmBillInput.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssAlt in Shift) and (Key = vk_F4) then begin
    Key := 0;
    Close;
  end;
  if (Key in [word('a'), word('A')]) then begin
    if (ssCtrl in Shift) then begin
      View1.DataController.SelectAll;
    end;
  end;
end;

procedure TFrmBillInput.GridTVSGDJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld: string;
  vv: Double;
  DataSet: TDataSet;
begin
  DataSet := View1.DataController.DataSet;
  Fld := '收购单价';
  vv := VariantAsNumber(DisplayValue);
  SampleData(DataSet, Fld, vv);
  SampleData(DataSet, '收购金额', '数量', '收购单价', 2, '*');
  CalcTsJe(DataSet); //计算退税金额
end;

procedure TFrmBillInput.View1SLDWHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
//  if CtrlisDown=False then Exit;
  if FStopBatch then Exit; //禁止批量复制
  if (Sender is TcxGridDBBandedColumn) then begin
    Fld := (Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
  end else if (Sender is TcxGridDBColumn) then begin
    Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
  end else begin
    Exit;
  end;
  Grid := (Sender as TcxGridDBColumn).GridView as TcxGridDBTableView;
  Dt := Grid.DataController.DataSet;
  if not (Assigned(Dt) and Dt.Active) then Exit;
  if Dt.FindField(Fld) = nil then Exit;
  if MessageDlg('此操作将批量填写[' + Fld +
    '],您确实想批量填写吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes
    then Exit;
  Mark := Dt.GetBookmark;
  Grid.BeginUpdate;
  try
    Dt.First;
    Oldss := '';
    dType := Dt.FieldByName(Fld).DataType;
    while not Dt.Eof do begin
      case dType of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            if StrToFloatDef(ss, 0) <> 0 then begin
              Oldss := ss;
            end;
            if StrToFloatDef(ss, 0) = 0 then begin
              SampleData(Dt, Fld, OLDss);
            end;
          end
      else begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          if (ss <> '') then begin
            Oldss := ss;
          end;
          if (ss = '') then begin
            SampleData(Dt, Fld, OLDss);
          end;
        end;
      end;
      if SameText('单箱数',Fld) then begin
        SampleData(Dt, '件数', '数量', '单箱数',3,'/');
        SampleData(Dt,'体积','件数','单件体积');
        SampleData(Dt,'合计毛重','件数','单件毛重');
        SampleData(Dt,'合计净重','件数','单件净重');
      end;
      if SameText('数量',Fld) then begin
        SampleData(Dt,'金额','数量','单价',2,'*');
        SampleData(Dt,'收购金额','数量','收购单价',2,'*');
        If GetFF(Dt,'单箱数',0,False)>0 then begin
          SampleData(Dt, '件数', '数量', '单箱数',3,'/');
          SampleData(Dt,'体积','件数','单件体积');
          SampleData(Dt,'合计毛重','件数','单件毛重');
          SampleData(Dt,'合计净重','件数','单件净重');
        end;
        CalcTsJe(Dt); //计算退税金额
      end;
      if SameText('单价',Fld) then begin
        SampleData(Dt,'金额','数量','单价',2,'*');
      end;
      Dt.Next;
    end;
    if Dt.BookmarkValid(Mark) and (Dt.RecordCount > 0) then
      Dt.GotoBookmark(Mark)
    else
      Dt.First;
  finally
    Grid.EndUpdate;
  end;
end;

procedure TFrmBillInput.StopBatchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmBillInput.N2Click(Sender: TObject);
begin
  SetMustFld('明细数据一');
end;

procedure TFrmBillInput.GridTBGHHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BGFH: Double;
  Dt: TDataSet;
begin
  if VarType(DisplayValue) = VarNull then begin
    DisplayValue := '0';
    Exit;
  end;
  BGFH := VarAsType(DisplayValue, VarDouble);
  if not (Assigned(View1.DataController.DataSource) and
    assigned(View1.DataController.DataSource.DataSet) and
    View1.DataController.DataSource.DataSet.Active) then
    Exit;
  Dt := View1.DataController.DataSource.DataSet;
  SampleData(Dt, '报关换汇', BGFH);
  CalcBGJE(Dt);
end;

procedure TFrmBillInput.XlsInportClick(Sender: TObject);
var
  Dlg:TOpenDialog;
  sFile:string;
begin
  Dlg := TOpenDialog.Create(nil);
  Dlg.InitialDir := ExtractFilePath(ParamStr(0));
  Dlg.Filter :='Excle文件(*.xls)|*.xls';
  try
    if Dlg.Execute then begin
      sFile := Dlg.FileName;
      InportFromExcel(sFile);  //从Excel中导入数据
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmBillInput.InportFromExcel(sFile: string);  //从Excel中导入数据
var
  FldList:TStrings;
  Col,Row:Integer;
  sFld,sValue:string;
  DSet:TDataSet;
  XLSRW:TXLSReadWriteII5;
begin
  DSet := View1.DataController.DataSource.DataSet;
  FldList := TStringList.Create;
  XLSRW := TXLSReadWriteII5.Create(Self);
  try
    XLSRW.Filename := sFile;
    XLSRW.Read;
    for Col := 0 to XLSRW[0].LastCol do begin
      sFld := XLSRW[0].AsString[Col,0];
      FldList.Add(sFld);
    end;
    for Row := 1 to XlsRW[0].LastRow -1 do begin
      DSet.Append;
      for Col := 0 to XlsRW[0].LastCol do begin
        sValue := XlsRW[0].AsString[Col,Row];
        sFld := FldList.Strings[Col];
        if Copy(sValue,1,1)='$' then begin
          Delete(sValue,1,1);
        end;
        if Copy(sValue,1,1)='¥' then begin
          Delete(sValue,1,1);
        end;
        if DSet.FindField(sFld)<>nil then begin
          SampleData(DSet,sFld,sValue);
        end;
      end;
      DSet.CheckBrowseMode;
    end;
  finally
    XLSRW.Free;
    FldList.Free;
  end;
end;

procedure TFrmBillInput.inportHtMnuClick(Sender: TObject);
Var
  Hth,Cond:string;
begin
  Cond:='';
  Hth := SelTbl('外销合同','合同号',Cond,'日期','合同号,日期,客户简称,外币币别,目的港口,业务员名称,品名简述');
  if Hth='' then Exit;
  GetWxhtBaseInfo(Hth);  //获取外销合同的基础数据
end;

procedure TFrmBillInput.ChangeBillNo(NewBillNo: string);  //修改单据号码
begin
  BillNo := NewBillNo;
  SampleData(adsBill, '发票号', BillNo);
  SampleData(AdsFreight, '发票号', BillNo);
  SampleData(AdsFreightPort, '发票号', BillNo);
  adsBillDetail1.First;
  while not adsBillDetail1.Eof do begin
    SampleData(adsBillDetail1,'发票号', BillNo);
    adsBillDetail1.CheckBrowseMode;
    adsBillDetail1.Next;
  end;
  adsBillDetail1.First;
  adsBillDetail2.First;
  while not adsBillDetail2.Eof do begin
    SampleData(adsBillDetail2,'发票号', BillNo);
    adsBillDetail2.CheckBrowseMode;
    adsBillDetail2.Next;
  end;
  adsBillDetail2.First;
  adsBillDetail3.First;
  while not adsBillDetail3.Eof do begin
    SampleData(adsBillDetail3,'发票号', BillNo);
    adsBillDetail3.CheckBrowseMode;
    adsBillDetail3.Next;
  end;
  adsBillDetail3.First;
  adsBillDetail4.First;
  while not adsBillDetail4.Eof do begin
    SampleData(adsBillDetail4,'发票号', BillNo);
    adsBillDetail4.CheckBrowseMode;
    adsBillDetail4.Next;
  end;
  adsBillDetail4.First;
  adsBillDetail5.First;
  while not adsBillDetail5.Eof do begin
    SampleData(adsBillDetail5,'发票号', BillNo);
    adsBillDetail5.CheckBrowseMode;
    adsBillDetail5.Next;
  end;
  adsBillDetail5.First;
end;


end.

