unit DDScCTDEdt;

interface
                      
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, cxImage, DB, ADODB, cxPC,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxBlobEdit,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Menus, DateUtils,
  cxGridCustomPopupMenu, cxGridPopupMenu, RM_dset, RM_dbset, cxGroupBox,
  cxRichEdit, cxDBRichEdit, EditorRich, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, ExtDlgs, Grids, DBGrids, TypePublic, ShellAPI, Sign_RSFrame, ComCtrls,
  ActnList, StdActns, Math, cxGridExportLink, XLSSheetData5, XLSReadWriteII5;

type
  TFrmDDScCTDEdt = class(TFrmBaseEdt)
    cdsHXMX: TADOQuery;
    dsHXMX: TDataSource;
    RMHXMX: TRMDBDataSet;
    cxPage1: TcxPageControl;
    cxSheet1: TcxTabSheet;
    cxSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1HXBH: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1KKSL: TcxGridDBColumn;
    View1MXBZ: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AutoPanel4: TAutoPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    InportBtn: TBitBtn;
    View1XB: TcxGridDBColumn;
    View1TM: TcxGridDBColumn;
    View1DZ: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    View1JGT: TcxGridDBColumn;
    View1CBCC: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    PnlHdr: TAutoPanel;
    StaticText15: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    StaticText16: TLabel;
    XDRBox: TcxDBComboBox;
    StaticText17: TLabel;
    MCBox: TcxDBTextEdit;
    StaticText18: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    StaticText19: TLabel;
    StaticText20: TLabel;
    xdrqBox: TcxDBDateEdit;
    jhrqBox: TcxDBDateEdit;
    View1CPBH: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    StaticText1: TLabel;
    DDHBox: TcxDBButtonEdit;
    PopPrnMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    StopBatchMnu: TMenuItem;
    StaticText2: TLabel;
    cxDBMemo1: TcxDBMemo;
    SetGridBtn: TSpeedButton;
    FlashTimer: TTimer;
    LblHtLx: TLabel;
    N4: TMenuItem;
    SetGridMnu: TMenuItem;
    N6: TMenuItem;
    LoadGridMnu: TMenuItem;
    SaveGridMnu: TMenuItem;
    View1FHGB: TcxGridDBColumn;
    GslxBox: TcxDBLookupComboBox;
    cdsGSLX: TADOQuery;
    dsGSLX: TDataSource;
    ScrollBox1: TScrollBox;
    PnlZGYQJSL: TAutoPanel;
    Splitter3: TSplitter;
    PnlE: TPanel;
    Panel4: TPanel;
    BoxZGYQPic: TcxDBImage;
    BoxZGYQ: TcxDBMemo;
    PnlHLMX: TAutoPanel;
    PnlB: TPanel;
    PnlBZYQ: TAutoPanel;
    PnlD: TPanel;
    BoxBZYQ: TcxDBMemo;
    PnlXBT: TAutoPanel;
    PnlF: TPanel;
    ImgXBT: TcxDBImage;
    Panel8: TPanel;
    addPicBtn: TSpeedButton;
    Add2PicBtn: TSpeedButton;
    Del2PicBtn: TSpeedButton;
    Bevel1: TBevel;
    cxGroupBox1: TcxGroupBox;
    BoxXBTPic: TcxDBImage;
    BZMemo: TcxDBMemo;
    OpenPicDlg: TOpenPictureDialog;
    BoxHXGTPic: TcxDBImage;
    LblHXGT: TStaticText;
    LblXBT: TStaticText;
    View1YL: TcxGridDBColumn;
    View1SH: TcxGridDBColumn;
    View1SouLiu: TcxGridDBColumn;
    cdsSXB: TADOQuery;
    dsSXB: TDataSource;
    RmSXB: TRMDBDataSet;
    View1MLLX: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1MLGG: TcxGridDBColumn;
    cxTabSheet1: TcxTabSheet;
    pnl1: TPanel;
    mlmxMemo: TcxDBMemo;
    PnlOther: TAutoPanel;
    pnl2: TPanel;
    cxDBMemo5: TcxDBMemo;
    pnl3: TPanel;
    cxTabAttach: TcxTabSheet;
    PnlAttach: TAutoPanel;
    pnlTool: TAutoPanel;
    btnaddattach: TSpeedButton;
    btndelattach: TSpeedButton;
    btndownattach: TSpeedButton;
    lstAttach: TListBox;
    dlgOpen1: TOpenDialog;
    dlgSave1: TSaveDialog;
    spl1: TSplitter;
    cxDBImage1: TcxDBImage;
    PnlXM: TAutoPanel;
    spl2: TSplitter;
    pnl4: TPanel;
    cxDBMemo7: TcxDBMemo;
    cxDBImage2: TcxDBImage;
    cdsFLMx: TADOQuery;
    dsFLMx: TDataSource;
    cxGridFL: TcxGrid;
    vFLMX: TcxGridDBTableView;
    LV2: TcxGridLevel;
    vCPMC: TcxGridDBColumn;
    vCPGG: TcxGridDBColumn;
    vGYYQ: TcxGridDBColumn;
    vSL: TcxGridDBColumn;
    vSLDW: TcxGridDBColumn;
    vGYS: TcxGridDBColumn;
    vJHDCDATE: TcxGridDBColumn;
    vMEMO: TcxGridDBColumn;
    vFLPIC: TcxGridDBColumn;
    vCPBH: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    cxDBMemoFLMX: TcxDBMemo;
    CopyAndNewBtn: TBitBtn;
    LblYQ: TLabel;
    cxDBMemo3: TcxDBMemo;
    cxDBMemo6: TcxDBMemo;
    Panel1: TPanel;
    Label2: TLabel;
    LDRYBox: TcxDBComboBox;
    btnMax: TSpeedButton;
    View1sfdw: TcxGridDBColumn;
    View1BoxSize: TcxGridDBColumn;
    View1Cweght: TcxGridDBColumn;
    View1NetWeight: TcxGridDBColumn;
    View1FLB: TcxGridDBColumn;
    View1GY: TcxGridDBColumn;
    View1HXPic: TcxGridDBColumn;
    View1XBT: TcxGridDBColumn;
    pbar1: TProgressBar;
    View1CPTM: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1YWGJ: TcxGridDBColumn;
    Label3: TLabel;
    Label4: TLabel;
    pbrqBox: TcxDBDateEdit;
    sprqBox: TcxDBDateEdit;
    Label5: TLabel;
    flrqBox: TcxDBDateEdit;
    LabMB: TLabel;
    BoxMB: TcxDBTextEdit;
    LabPJ: TLabel;
    BoxPJ: TcxDBTextEdit;
    LabNL: TLabel;
    BoxNL: TcxDBTextEdit;
    View1MBYS: TcxGridDBColumn;
    View1PJYS: TcxGridDBColumn;
    View1DKSL: TcxGridDBColumn;
    View1DKYS: TcxGridDBColumn;
    View1KYSL: TcxGridDBColumn;
    View1KS: TcxGridDBColumn;
    View1GJHDKS: TcxGridDBColumn;
    Label9: TLabel;
    yhrqBox: TcxDBDateEdit;
    View1SLDW: TcxGridDBColumn;
    View1LZM: TcxGridDBColumn;
    cxTabBOM: TcxTabSheet;
    cdsBom: TADOQuery;
    dsBom: TDataSource;
    PnlBomTool: TAutoPanel;
    SeeBomBtn: TSpeedButton;
    SpeedButton3: TSpeedButton;
    ViewBom: TcxGridDBTableView;
    LvBom: TcxGridLevel;
    cxGBom: TcxGrid;
    BomSKU: TcxGridDBColumn;
    BomLB: TcxGridDBColumn;
    BomBM: TcxGridDBColumn;
    BomMC: TcxGridDBColumn;
    BomGX: TcxGridDBColumn;
    BomDH: TcxGridDBColumn;
    BomDW: TcxGridDBColumn;
    BomSL: TcxGridDBColumn;
    BomZYL: TcxGridDBColumn;
    BomMTuuid: TcxGridDBColumn;
    View1FZH: TcxGridDBColumn;
    BtnEdtBOM: TSpeedButton;
    View1CJcc: TcxGridDBColumn;
    View1DjYL: TcxGridDBColumn;
    N5: TMenuItem;
    mnuAddAllCC: TMenuItem;
    View1ID: TcxGridDBColumn;
    N7: TMenuItem;
    mnuSelCjcc: TMenuItem;
    N8: TMenuItem;
    mnuExcel1: TMenuItem;
    View1GBKD: TcxGridDBColumn;
    FxBtn: TSpeedButton;
    N9: TMenuItem;
    mnuYmx: TMenuItem;
    PMenuFX: TPopupMenu;
    mnuOpenFx: TMenuItem;
    N10: TMenuItem;
    mnuNewFx: TMenuItem;
    ZZMBox: TcxDBTextEdit;
    LblZZM: TLabel;
    BomYS: TcxGridDBColumn;
    BomMF: TcxGridDBColumn;
    BomKZ: TcxGridDBColumn;
    BomWXCC: TcxGridDBColumn;
    BomCPGG: TcxGridDBColumn;
    BomMLMC: TcxGridDBColumn;
    BomCL: TcxGridDBColumn;
    BomWLBZ: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure PrintBtnClick(Sender: TObject);
    procedure View3Color1HeaderClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1HXBHHeaderClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure InportBtnClick(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PrintBtnMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure N2Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure POPMustInPutPopup(Sender: TObject);
    procedure BoxXBTPicDblClick(Sender: TObject);
    procedure FlashTimerTimer(Sender: TObject);
    procedure GslxBoxEnter(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure CPLxBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SetGridBtnClick(Sender: TObject);
    procedure SetGridMnuClick(Sender: TObject);
    procedure LoadGridMnuClick(Sender: TObject);
    procedure SaveGridMnuClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure GslxBoxPropertiesCloseUp(Sender: TObject);
    procedure BoxZGYQPicDblClick(Sender: TObject);
    procedure addPicBtnClick(Sender: TObject);
    procedure Add2PicBtnClick(Sender: TObject);
    procedure Del2PicBtnClick(Sender: TObject);
    procedure View1XBPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1XBPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PushToBtnClick(Sender: TObject);
    procedure btnaddattachClick(Sender: TObject);
    procedure btndelattachClick(Sender: TObject);
    procedure btndownattachClick(Sender: TObject);
    procedure lstAttachDblClick(Sender: TObject);
    procedure NoBoxDblClick(Sender: TObject);
    procedure cdsFLMxNewRecord(DataSet: TDataSet);
    procedure vCPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure vGYSPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure CopyAndNewBtnClick(Sender: TObject);
    procedure pnl1Click(Sender: TObject);
    procedure btnMaxClick(Sender: TObject);
    procedure cdsDtlBeforeDelete(DataSet: TDataSet);
    procedure cxPage1Change(Sender: TObject);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure SubmitBtnClick(Sender: TObject);
    procedure View1HXBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1HXBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HXPicPropertiesCustomClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1CPTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DXSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure View1CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ZXSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ViewBomCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure SeeBomBtnClick(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure BtnEdtBOMClick(Sender: TObject);
    procedure View1SLDWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DjYLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure mnuAddAllCCClick(Sender: TObject);
    procedure mnuSelCjccClick(Sender: TObject);
    procedure View1CJccPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure mnuExcel1Click(Sender: TObject);
    procedure QSBtnClick(Sender: TObject);
    procedure mnuYmxClick(Sender: TObject);
    procedure FxBtnMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure mnuNewFxClick(Sender: TObject);
    procedure mnuOpenFxClick(Sender: TObject);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure View1CJccPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveBtnClick(Sender: TObject);
  private
    { Private declarations }
    FGridType:string;
    FStopBatch:Boolean;
    canReadAttach:Boolean;   //是否有权限查看传递单附件
    FDWList:TStrings;        //数量单位的列表
    FSLList:TStrings;        //数量单位对应的数量列表

    procedure SetGridType(const Value:string);
    procedure SetPicBoxVisible;    //设置图片展示框的可见
    procedure PrepareHxmxData;   //准备花型明细的数据
    procedure PrepareSXBData;   //准备水洗标明细的数据
    procedure VaildXbBh(XbBh:string);  //获取洗标的数据
    procedure ValidKHDDH(DDH:string);   //获取客户订单号的相关数据
    procedure ValidHXBH(HxBH:string);   //获取花型编号数据
    procedure CTDValidCPTM(TM:string);   //传递单产品条码关联产品库数据
    procedure LoadMxViewByDBConfig(sLX:string);  //根据"F_传递单格式类型"的配置显示表格的字段顺序
    procedure CalccdsDtlXS; //计算箱数

    procedure OpencdsBOM;  //打开BOM清单表

    procedure AutoCalcGBKD(reCalcAll:Boolean=False);  //自动计算割边宽度
  public
    { Public declarations }
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;       //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;    //在重写明细主键后执行的事务
    procedure OnAfterSaveData;  override;      //保存后执行的代码
    procedure SetBllLockState; override;       //设置单据锁定状态

    procedure OpenData(sOpenNo:string); override;     //打开数据
    procedure SetPushColumn(canEdit:Boolean=True);  //设置下推相关列
    property GridType:string read FGridType write SetGridType;
  end;

var
  FrmDDScCTDEdt: TFrmDDScCTDEdt;

procedure OpenDDScCTDEdt(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       sExTaskID:string='';vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);

function PushToMLPlan(Scctdh:string;AddBaiPei:Boolean=False{是否生成白坏}):Boolean;   //从生产传递单下推至面料计划
function PushToFLPlan(Scctdh:string):Boolean;   //从生产传递单下推至辅料计划

implementation

uses
  MyPublic, Sv_Data, Values, PreviewForm, Grid_Style, Sel_Tbl, Sel_CommTbl, PrintGrid,
  View_Pic, MxEditGrid_Set, Set_Color, jpeg, Product_HXPIC, MLJH_Edt,FLJH_Edt, uAttach,
  Product_New, SelClient, Sel_DDH, Sign_unit,uProductEdit, Dict_assistant,
  FX_Auto, Import_YMXddHT;

{$R *.dfm}

procedure OpenDDScCTDEdt(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       sExTaskID:string='';vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
begin
  FrmDDScCTDEdt := TFrmDDScCTDEdt.Create(Application.MainForm);
  FrmDDScCTDEdt.OpenNo := sOpenNO;
  FrmDDScCTDEdt.BllState := aBllState;
  FrmDDScCTDEdt.LinkTbl := ALinkTbl;
  FrmDDScCTDEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmDDScCTDEdt, Application.MainForm);
end;

procedure TFrmDDScCTDEdt.UpRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin
  inherited;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;
end;

procedure TFrmDDScCTDEdt.BitBtn1Click(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
end;

procedure TFrmDDScCTDEdt.BitBtn2Click(Sender: TObject);
var
  sID:string;
begin
  inherited;
  sID := GetSS(cdsDtl,'ID');    // Added by pengguotang 2019/6/11 23:48:15
  if sID='' then sID:='0';
  if StrToIntDef(sID,0)>0 then begin
    if FldValueExist('生产传递单明细_生产','FROM_ID',sID)=True then begin
      MessageError(Format('当前记录[ID:%s]已经被报工，不能删除!!!',[sID]));
      Abort;
      Exit;
    end;
  end;
  View1.DataController.DeleteSelection;
end;

procedure TFrmDDScCTDEdt.BoxZGYQPicDblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmDDScCTDEdt.btnaddattachClick(Sender: TObject);
begin
  inherited;
  AddAttachFile(lstAttach,'生产传递单',OpenNo);
  cxTabAttach.Caption := Format('附件(%d)',[GetAttachCount('生产传递单',OpenNo)]);
  Self.Refresh;
end;

procedure TFrmDDScCTDEdt.btndelattachClick(Sender: TObject);
begin
  inherited;
  DelAttachFile(lstAttach,'生产传递单',OpenNo);
  cxTabAttach.Caption := Format('附件(%d)',[GetAttachCount('生产传递单',OpenNo)]);
  Self.Refresh;
end;

procedure TFrmDDScCTDEdt.btndownattachClick(Sender: TObject);
begin
  inherited;
  if canReadAttach=False then begin
    MessageInformation('非本人订单，无权查看附件内容。');
    Exit;
  end;
  DownAttachFile(lstAttach,'生产传递单',OpenNo,False);
  Self.Refresh;
end;

procedure TFrmDDScCTDEdt.BtnEdtBOMClick(Sender: TObject);
begin
  inherited;
  if HasRight('MnuMaterialLib')=False then begin
    MessageError('要从此编辑BOM,您须有"物料编码库"管理的权限!,请联系主管.');
    Exit;
  end;
  
end;

procedure TFrmDDScCTDEdt.btnMaxClick(Sender: TObject);
begin
  inherited;
  if PnlHLMX.Height=161 then begin
    PnlHLMX.Height := 500;
    btnMax.Caption := '缩小表格《';
  end else begin
    PnlHLMX.Height := 161;
    btnMax.Caption := '放大表格》';
  end;
  PnlHLMX.BringToFront;
end;

procedure TFrmDDScCTDEdt.CalccdsDtlXS;  //计算箱数
var
  CPbh:string;
  SL,zxSL,XS:Double;
begin
  SL:=GetFF(cdsDtl,'数量');
  zxSL:=GetFF(cdsDtl,'装箱数量');
  if zxSL=0 then begin
    CPBH:=GetSS(cdsDtl,'产品编号');
    zxSL:=GetFldValue('产品表','装箱数量','产品编号='+addYH(CPBH),varDouble);
    SampleData(cdsDtl,'装箱数量',zxSL);
  end;
  if zxSL<>0 then begin
    XS:=Ceil(Sl/zxSL);
  end else begin
    XS:=0;
  end;
  SampleData(cdsDtl,'箱数',XS,0);
end;

procedure TFrmDDScCTDEdt.cdsDtlBeforeDelete(DataSet: TDataSet);
var
  sID:string;
begin
  inherited;
  sID := GetSS(cdsDtl,'ID');    // Added by pengguotang 2019/6/11 23:48:15
  if sID='' then sID:='0';
  if StrToIntDef(sID,0)>0 then begin
    if FldValueExist('生产传递单明细_生产','FROM_ID',sID)=True then begin
      MessageError(Format('当前记录[ID:s%]已经被报工，不能删除!!!',[sID]));
      Abort;
      Exit;
    end;
  end;
end;

procedure TFrmDDScCTDEdt.cdsDtlBeforePost(DataSet: TDataSet);
var
  ID:Integer;
  svIDSL,ThisSL:Double;
  SLDW:string;
begin
  inherited;
  ID:=GetII(DataSet,'ID');
  SlDW:=GetSS(cdsDtl,'数量单位');
  ThisSL:=GetFF(DataSet,'数量');
  if ID>0 then begin
    svIDSL:=GetFldValue('生产传递单明细','数量','ID='+inttostr(ID),varDouble);
    if ThisSL<>svIDSL then begin
      if SameText('PAIRS',SLDW) OR SameText('对',SLDW) then begin
        SampleData(DataSet,'生产数量',ThisSL*2);
      end else begin
        SampleData(DataSet,'生产数量',ThisSL);
      end;
    end;
  end else begin
    if SameText('PAIRS',SLDW) OR SameText('对',SLDW) then begin
      SampleData(DataSet,'生产数量',ThisSL*2);
    end else begin
      SampleData(DataSet,'生产数量',ThisSL);
    end;
  end;
end;

procedure TFrmDDScCTDEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  if GetSS(cdsDtl,'UUID')='' then SampleData(cdsDtl,'UUID',GetUUID);
  SampleData(cdsDtl,'流转码',GetCTDNextLZM13(''));    //生成新的流转码
  cdsDtl.CheckBrowseMode;
end;

procedure TFrmDDScCTDEdt.cdsFLMxNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsFLMx,'生产传递单号',OpenNo);
  SampleData(cdsFLMx,'序号',LeftWith0(cdsFLMx.RecordCount+1,4));
end;

procedure TFrmDDScCTDEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  GridType := GetSS(cdsMain,'格式类型');
  FreshAttachList(lstAttach,'生产传递单',OpenNo);
  cxTabAttach.Caption := Format('附件(%d)',[GetAttachCount('生产传递单',OpenNo)]);
end;

procedure TFrmDDScCTDEdt.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'更新日期',Now);
end;

procedure TFrmDDScCTDEdt.cdsMainNewRecord(DataSet: TDataSet);
var
  LastLx:string;
begin
  inherited;
  LastLx:=Get_Prop(Format('%s-传递单格式',[PuserName]),'01');
  GridType:=LastLx;
  SampleData(cdsMain,'格式类型',GridType);
  SampleData(cdsMain,'提交时间',Now,True);
  SampleData(cdsMain,'下单日期',Now,True);
  SampleData(cdsMain,'日期',Date,True);
end;

procedure TFrmDDScCTDEdt.GslxBoxEnter(Sender: TObject);
begin
  inherited;
  FlashTimer.Enabled := False;
  GSLxBox.Style.BorderStyle := ebsUltraFlat;
  LblHtLx.Font.Color := clBlack;
end;

procedure TFrmDDScCTDEdt.GslxBoxPropertiesCloseUp(Sender: TObject);
var
  sXH:String;
begin
  inherited;
  sXH := VarToStrDef(GslxBox.EditValue,'');
  GridType := sXH;
  Set_Prop(Format('%s-传递单格式',[PuserName]),GridType);
end;

procedure TFrmDDScCTDEdt.CopyAndNewBtnClick(Sender: TObject);
begin
  inherited;
  CopyRecordAndAppend(cdsDtl,'ID,流转码'); //复制一条记录，并追加至最后
end;

procedure TFrmDDScCTDEdt.CPLxBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt, sXH:String;
begin
  inherited;
  sTxt := VarToStrDef(DisplayValue,'');
  if FldValueExist('F_传递单格式类型','序号',sTxt)=False then begin
    sXH := GetFldValue('F_传递单格式类型','序号','格式类型='+addYH(sTxt));
  end else begin
    sXH := sTxt;
  end;
  GridType := sXH;
end;

procedure TFrmDDScCTDEdt.CTDValidCPTM(TM:string);  //传递单产品条码关联产品库数据
var
  Qry:TADOQuery;
  HxBH:string;
begin
  if TM='' then Exit;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'SELECT TOP 1 * FROM 产品表 ';
    Qry.SQL.Add('WHERE 产品条码='+addYH(TM));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,cdsDtl,'ID');
      HxBH:=GetSS(Qry,'客户产品编号');
      ValidHXBH(HxBH);     //获取花型编号数据
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmDDScCTDEdt.cxPage1Change(Sender: TObject);
var
  YwyMC,Xdr,Ldr,Spr,Leader:string;
begin
  inherited;
  if cxPage1.ActivePageIndex=3 then begin    //如果是附件页
    if cdsMain.Active=False then Exit;
    YwyMC := GetSS(cdsMain,'业务员名称');
    Xdr := GetSS(cdsMain,'下单人');
    Ldr := GetSS(cdsMain,'理单人员');
    Spr := '';  // GetSS(cdsMain,'审批领导');
    Leader := GetFldValue('用户表','上级领导','姓名='+addYH(YwyMC));
    canReadAttach := False;
    if pos('|'+PuserName+'|','|'+YwyMC+'|'+Xdr+'|'+Ldr+'|'+Spr+'|'+Leader+'|')>0 then begin
      canReadAttach := True;
    end else begin
      if IsManager or IsAdmin then begin    //如果是总经理或管理员
        canReadAttach := True;
      end;
    end;

    btnaddattach.Enabled := canReadAttach;
    btndelattach.Enabled := IsAdmin  or (YwyMC=PuserName);
    btndownattach.Enabled := canReadAttach;
  end else
  if cxPage1.ActivePage=cxTabBOM then begin  //如果是BOM清单Sheet
    OpencdsBOM;  //打开BOM清单表
  end;
end;

procedure TFrmDDScCTDEdt.BoxXBTPicDblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmDDScCTDEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH,KhDDH,sID:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  sID := GetSS(cdsMain,'ID');
  if sID='' then sID:='0';
  if FldValueExist('生产传递单','订单号',DDH,'ID<>'+sID)=True then begin
    MessageError(Format('订单号[%s]已被其他生产传递单占用！(%s)'+#13+'温馨提示：一个订单号只能建一个生产传递单！',[DDH,sID]));
    Exit;
  end;

  SampleData(cdsMain,'订单号',DDH);
  KhDDH := GetFldValue('订单号表','客户订单号','订单号='+addYH(DDH));
  SampleData(cdsMain,'客户订单号',KhDDH);
  ValidKHDDH(DDH);   //获取客户订单号的相关数据
end;

procedure TFrmDDScCTDEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,KhDDH,sID:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在!';
    Error := True;
    Exit;
  end;
  sID := GetSS(cdsMain,'ID');
  if sID='' then sID:='0';
  if FldValueExist('生产传递单','订单号',DDH,'ID<>'+sID)=True then begin
    ErrorText := Format('订单号[%s]已被其他生产传递单占用！(%s)'+#13+'温馨提示：一个订单号只能建一个生产传递单！',[DDH,sID]);
    Error := True;
    Exit;
  end;

  SampleData(cdsMain,'订单号',DDH);
  KhDDH := GetFldValue('订单号表','客户订单号','订单号='+addYH(DDH));
  SampleData(cdsMain,'客户订单号',KhDDH);
  ValidKHDDH(DDH);   //获取客户订单号的相关数据
end;

procedure TFrmDDScCTDEdt.Del2PicBtnClick(Sender: TObject);
begin
  inherited;
  cdsMain.Edit;
  cdsMain.FieldByName('洗标图').Clear;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmDDScCTDEdt.DnRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=cdsDtl.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;   
end;

procedure TFrmDDScCTDEdt.FlashTimerTimer(Sender: TObject);
begin
  inherited;
  if GSLxBox.Text<>'' then FlashTimer.Enabled := False;
  if (FlashTimer.Tag mod 2)=0 then begin
    GSLxBox.Style.BorderStyle:= ebsNone ;
    LblHtLx.Font.Color := clBlue;
  end else begin
    GSLxBox.Style.BorderStyle := ebsUltraFlat;
    LblHtLx.Font.Color := clBlack;
  end;
  FlashTimer.Tag := FlashTimer.Tag + 1;
end;

procedure TFrmDDScCTDEdt.FormCreate(Sender: TObject);
begin
  inherited;
  SetLength(AdvDataSet,1);
  AdvDataSet[0] := cdsFLMx;
  cxPage1.ActivePageIndex := 0 ;
  ScrollBox1.VertScrollBar.Position := 0 ;
  ScrollBox1.HorzScrollBar.Position := 0;
  MainTbl := '生产传递单'; //主表名,
  DtlTbl :='生产传递单明细' ;  //明细表名
  KeyFld :='生产传递单号';  //主表主键字段名

  if SameText('ZTEX',DefaDataBase)=True then begin
    cxGridFL.Visible := False;
    cxDBMemoFLMX.Visible := True;
    cxDBMemoFLMX.Align := alClient;
  end else begin
    cxDBMemoFLMX.Visible := False;
    cxGridFL.Visible := True;
    cxGridFL.Align := alClient;
  end;
end;

procedure TFrmDDScCTDEdt.FormDestroy(Sender: TObject);
begin
  inherited;
  if Assigned(FDWList) then FDWList.Free;
  if Assigned(FSLList) then FSLList.Free;
  SaveMxGridView(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(GSLxBox.Properties.Items,'F_传递单格式类型','格式类型','','序号');
  FreshComboBox(TcxComboBoxProperties(XDRBox.Properties).Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(LDRYBox.Properties).Items,'用户表','姓名');
  if View1.GetItemIndex('数量单位')<>-1 then begin
    View1.GetColumnByFieldName('数量单位').PropertiesClass := TcxComboBoxProperties;
    FreshComboBox(TcxComboBoxProperties(View1.GetColumnByFieldName('数量单位').Properties).Items,'F_数量单位','数量单位');
  end;
  FreshComboBox(vSLDW,'F_数量单位','数量单位');
end;

procedure TFrmDDScCTDEdt.FxBtnMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  CurDDH,toFile,Cond:string;
  Pt:TPoint;
begin
  inherited;
  CurDDH:=GetSS(cdsMain,'订单号');
  toFile:=CurDDH+'自动分箱Flist.Xlsx';
  Cond:=Format('单据名称=''生产传递单'' AND 单据号码=''%s''',[CurDDH]);
  if FldValueExist('S_Attach','文件名称',toFile,Cond)=False then begin
    mnuNewFx.Click;
  end else begin
    Pt.X:=cxPage1.Left+Autopanel4.Left+FxBtn.Left;
    Pt.Y:=cxPage1.Top+Autopanel4.Top+FxBtn.Top+FxBtn.Height;
    Pt:=ClientToScreen(Pt);
    PMenuFX.Popup(Pt.X,Pt.Y);
  end;
end;

procedure TFrmDDScCTDEdt.InportBtnClick(Sender: TObject);
var
  DDH,HTH,IDs,Cond,CPBH:string;
  Pat,Cnt:Integer;
  Qry:TADOQuery;
begin
  inherited;
  DDH := Trim(cdsMain.FieldByName('订单号').AsString);
  Cnt := GetRecCount('内外销合同VIEW','订单号','订单号 like '+addYH('%'+DDH+'%'));
  Cond:='';
  if Cnt=1 then begin
    HTH:=GetFldValue('内外销合同VIEW','合同号','订单号 like '+addYH('%'+DDH+'%'));
  end else begin
    if Cnt>0 then Begin
      Cond := '订单号 like '+addYH('%'+DDH+'%');
    end;
    HTH := SelTbl('内外销合同VIEW','合同号',Cond,'日期','类型,合同号,订单号,日期,客户简称,品名简述,合计数量,合计金额,签审状态,部门名称,业务员名称');
    if HTH='' then Exit;
  end;
//  if BillIsOpenSign('外销合同','')=TRUE then begin     //2025-03-20注释
//    if GetFldValue('内外销合同VIEW','签审状态','合同号='+addYH(HTH))<>'已通过' then begin
//      if HasRight('AllowYYWSPWXHT')=False then Begin
//        MessageError(Format('合同[%s]还未批完成审批(主管),禁止使用!'+#13+'审批状态必须为"已通过"状态',[HTH]));
//        Exit;
//      End else begin
//        MessageInformation(Format('提示,请注意，合同[%s]还未批完成审批(主管).'+#13+'暂时允许使用，请注意后续签审状态。',[HTH]));
//      end;
//    end;
//  end;
  IDs := SelCommTbl('内外销合同明细VIEW','合同号='+addYH(HTH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  View1.BeginUpdate;
  cdsDtl.DisableControls;
  MsgPnl.ShowPnlCenter(Format('请稍候...,正在导入数据 %d of %d。',[0,100]));
  try
    Qry.SQL.Add('Select * from 内外销合同明细VIEW aa ');
    Qry.SQL.Add('Where aa.ID in '+IDs);
    Qry.SQL.Add('Order By aa.合同号,aa.序号');
    Qry.Open;
    Qry.First;
    Pat := Qry.RecordCount;
    pbar1.Max := Pat;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      pbar1.Position := Cnt;
      MsgPnl.ShowPnlCenter(Format('请稍候...,正在导入数据 %d of %d。',[Cnt,Pat]));
      pbar1.Update;

      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CPBH:=GetSS(Qry,'产品编号');
      LoadBaseProductInfo(CPBH,cdsDtl);  //从产品库中导入产品的基本信息
      CopyRecord(Qry,cdsDtl,'序号;ID;流转码');
      SampleData(cdsDtl,'htmxuuid',Qry,'htmxuuid');
      SampleData(cdsDtl,'WXID',Qry,'ID');
      SampleData(cdsDtl,'花型名称',Qry,'花型名称');
      SampleData(cdsDtl,'花型中文名称',Qry,'花型名称');
      SampleData(cdsDtl,'花型英文名称',Qry,'花型英文名称');
      SampleData(cdsDtl,'外型尺寸',Qry,'产品规格');
      SampleData(cdsDtl,'花型编号',Qry,'客户产品编号');
      SampleData(cdsDtl,'客户产品编号',Qry,'客户产品编号');
      GetHXPiC(cdsDtl,'花型稿图',GetSS(Qry,'客户产品编号'));  //获取产品的图片
      CalccdsDtlXS;  //计算箱数
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    View1.EndUpdate;
    cdsDtl.EnableControls;
    MsgPnl.HidePnl;
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.LoadGridMnuClick(Sender: TObject);
begin
  inherited;
  LoadMxGridView(stSCCTD,GridType,View1,'产品条码');
  SetPicBoxVisible;    //设置图片展示框的可见
end;

procedure TFrmDDScCTDEdt.lstAttachDblClick(Sender: TObject);
var sFile:string;
begin
  inherited;

  if canReadAttach=False then begin
    MessageInformation('非本人订单，无权查看附件内容。');
    Exit;
  end;

  sFile := DownAttachFile(lstAttach,'生产传递单',OpenNo,True);

  LockWindowUpdate(Self.Handle);
  try
    shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
  finally
    LockWindowUpdate(0);
  end;
  Self.Refresh;
end;

function CpGGtoCjCC(CpGG:string):string; //将英吋的规格转换为厘米裁剪尺寸
var
  CjCC,sWid,sHgt:string;
  Pat,vWid,vHgt:Integer;
begin    //英吋转厘米裁剪尺寸, 宽=W*2.54+6;高=H*2.54+9
  Result:='';
  CpGG:=StringReplace(CpGG,'(','',[rfReplaceAll]);
  CpGG:=StringReplace(CpGG,')','',[rfReplaceAll]);
  CpGG:=StringReplace(CpGG,'（','',[rfReplaceAll]);
  CpGG:=StringReplace(CpGG,'）','',[rfReplaceAll]);
  CpGG:=StringReplace(CpGG,'"','',[rfReplaceAll]);

  Pat:=Pos('x',CpGG);
  if Pat=0 then Pat:=Pos('X',CpGG);
  if Pat=0 then Exit;
  sWid:=Copy(CpGG,1,Pat-1);
  sHgt:=Copy(CpGG,Pat+1,Length(CpGG));
  vWid:=Ceil(StrToIntDef(sWid,0)*2.54);
  vHgt:=Ceil(StrToIntDef(sHgt,0)*2.54);
  if vWid>0 then vWid:=vWid+6;
  if vHgt>0 then vHgt:=vHgt+9;
  CjCC:=Format('%dx%d',[vWid,vHgt]);
  Result:=CjCC;
end;

function CutHxMCColor(HxMC:string):string;   //去年花型名称中的颜色
var
  Idx:Integer;
  sYS,aYS,bYS,cYS,dYS:string;
begin
  for Idx:=0 to GList.Count-1 do begin
    sYS:=GList.Strings[Idx];
    aYS:=sYS+'色';
    bYS:='深'+sYS;
    cYS:=bYS+'色';
    dYS:='浅'+sYS;
    HxMC:=StringReplace(HxMC,dYS,'',[rfReplaceAll]);
    HxMC:=StringReplace(HxMC,cYS,'',[rfReplaceAll]);
    HxMC:=StringReplace(HxMC,bYS,'',[rfReplaceAll]);
    HxMC:=StringReplace(HxMC,aYS,'',[rfReplaceAll]);
    HxMC:=StringReplace(HxMC,sYS,'',[rfReplaceAll]);
  end;
  Result:=HxMC;
end;

procedure TFrmDDScCTDEdt.mnuAddAllCCClick(Sender: TObject);
var
  Mark:TBookmark;
  DDH,khJC,HxMC,CpGG,sBH,sLeft,CjCC:string;
  Qry:TADOQuery;
begin
  inherited;
  if MessageYesCancel('确认要将所有尺寸加入裁剪尺寸用料表吗?')<>mrYes then Exit;
  FreshComboBox(GList,'F_颜色','颜色');
  DDH:=GetSS(cdsMain,'订单号');
  khJC:=GetFldValue('订单号表','客户简称','订单号='+addYH(DDH));
  Mark:=cdsDtl.GetBookmark;
  View1.BeginUpdate;
  Qry:=CreateAdoQ(ltOptimistic);
  try
    sLeft:=Copy(FormatDateTime('yyyymm',Date),3,4);
    DList.Clear;
    Qry.SQL.Text:='SELECT * FROM F_裁剪尺寸用料表 ORDER BY 客户,花型名称,尺寸 ';
    Qry.Open;
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      HxMC:=GetSS(cdsDtl,'花型中文名称');
      HxMC:=CutHxMCColor(HxMC);   //去年花型名称中的颜色
      CpGG:=GetSS(cdsDtl,'产品规格');
      if DList.IndexOf(HxMC+'|'+CpGG)<>-1 then begin
        cdsDtl.Next;
        Continue;
      end;
      DList.Add(HxMC+'|'+CpGG);
      if Qry.Locate('客户;花型名称;尺寸',VarArrayOf([khJC,HxMC,CpGG]),[loCaseInsensitive])=False then begin
        CjCC:=CpGGtoCjCC(CpGG); //将英吋的规格转换为厘米裁剪尺寸
        sBH:=GetNextMaxNo('F_裁剪尺寸用料表','编码',sLeft,5);
        Qry.Append;
        SampleData(Qry,'编码',sBH);    
        SampleData(Qry,'客户',khJC);
        SampleData(Qry,'花型名称',HxMC);
        SampleData(Qry,'尺寸',CpGG);
        SampleData(Qry,'订单号',DDH);
        SampleData(Qry,'裁剪尺寸',CjCC);
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      end;
      cdsDtl.Next;
    end;
    if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark);
  finally
    View1.EndUpdate;
    Qry.Free;
  end;

  if HxMC>'' then begin
    OpenDict('裁剪尺寸用料表',True); //打开数据词典
  end;
end;

procedure TFrmDDScCTDEdt.mnuExcel1Click(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';             
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmDDScCTDEdt.mnuNewFxClick(Sender: TObject);
var
  canMan:string;
begin
  inherited;
  if cdsDtl.FindField('装箱明细')=nil then begin
    MessageError('明细表缺少"装箱明细"字段,请检查!');
    Exit;
  end;
  canMan:=GetSS(cdsMain,'业务员名称')+';'+GetSS(cdsMain,'下单人')+';'+GetSS(cdsMain,'理单人员');
  if (MyPos(PuserName,canMan)=0) and (IsAdmin=False) and (HasRight('AllowOprCtdFx')=False) then begin
    MessageError('非本人的单据,不允许执行自动分箱操作!');
    Exit;
  end;
  AutoFxDlg(cdsDtl,GetSS(cdsMain,'订单号'),View1,MainTbl); //自动分箱对话框
end;

procedure TFrmDDScCTDEdt.mnuOpenFxClick(Sender: TObject);
var
  CurDDH,toDir,toFile,Cond:string;
begin
  inherited;
  CurDDH:=GetSS(cdsMain,'订单号');
  toDir:=ExtractFilePath(ParamStr(0))+'Temp\';
  if DirectoryExists(toDir)=False then MkDir(toDir);
  toFile:=CurDDH+'自动分箱Flist.Xlsx';
  Cond:=Format('单据名称=''生产传递单'' AND 单据号码=''%s''',[CurDDH]);
  if FldValueExist('S_Attach','文件名称',toFile,Cond)=False then begin
    mnuNewFx.Click;
  end else begin
    OpenAttachFile('生产传递单',CurDDH,toFile);
  end;

end;

procedure TFrmDDScCTDEdt.mnuSelCjccClick(Sender: TObject);
var
  sID,sMxID,Hxmc,Khmc,sGG:string;
  Qry:TADOQuery;
  Mark:TBookmark;
  KdxID,KdxGG,Idx:Integer;
begin         //此操作将自动填写同一花型的所有尺寸的数据
  inherited;
  KdxID:=View1.GetItemIndex('ID');
  if KdxID=-1 then Exit;
  KdxGG:=View1.GetItemIndex('产品规格');
  if KdxGG=-1 then raise Exception.Create('错误,表格中未发现"产品规格"列!');

  sID:=SelTbl('F_裁剪尺寸用料表','ID');
  if sID='' then Exit;
  Hxmc:=GetFldValue('F_裁剪尺寸用料表','花型名称','ID='+sID);
  KhMc:=GetFldValue('F_裁剪尺寸用料表','客户','ID='+sID);

  Mark:=cdsDtl.GetBookmark;
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Text:='SELECT * FROM F_裁剪尺寸用料表 ';
    Qry.SQL.Add('WHERE 花型名称='+addYH(Hxmc));
    Qry.SQL.Add('  AND ISNULL(客户,SPACE(0))='+addYH(KhMc));
    Qry.SQL.Add('Order By 尺寸');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
        sMxID:=VarToStr(View1.Controller.SelectedRows[Idx].Values[KdxID]);
        sGG:=VarToStr(View1.Controller.SelectedRows[Idx].Values[KdxGG]);
        if (sMxID='') or (sMxID='0') then Continue;        //新建或未保存的数据不在修改范围内
        if cdsDtl.Locate('ID',sMxID,[loCaseInsensitive])=True then begin    //定位到选择的行
          if Qry.Locate('尺寸',sGG,[loCaseInsensitive])=True then begin
            SampleData(cdsDtl,'裁剪尺寸ID',Qry,'ID');
            SampleData(cdsDtl,'门幅',Qry,'门幅');
            SampleData(cdsDtl,'单件用料',Qry,'单件用料');
            SampleData(cdsDtl,'裁剪尺寸',Qry,'裁剪尺寸');
            SampleData(cdsDtl,'割边宽度',Qry,'割边宽度');
            SampleData(cdsDtl,'用料','数量','单件用料',3,'*');
            if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          end;
        end;
      end;
      if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark)
      else cdsDtl.First;
    end;  //编码,客户,花型名称,尺寸
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.mnuYmxClick(Sender: TObject);
var
  sFile,qsZT,Mans:string;
begin
//  inherited;
  qsZT:=GetSS(cdsMain,'签审状态');
  if MyPos(qsZT,'已通过,审批中,O',',')>0 then begin
    MessageWarning('当前单据已审批,不允许此操作!');
    Exit;
  end;
  Mans:=GetSS(cdsMain,'业务员名称')+';'+Getss(cdsMain,'下单人')+';'+Getss(cdsMain,'理单人员');
  if MyPos(PuserName,Mans,';')=0 then begin
    MessageWarning('非本人单据,不允许此操作!');
    Exit;
  end;
  if dlgOpen1.Execute=False then Exit;
  sFile:=dlgOpen1.FileName;
  ImportYMXddHT(cdsDtl,sFile);  //买入亚马逊订单合同
end;

procedure TFrmDDScCTDEdt.N1Click(Sender: TObject);
var
  Ttl:string;
begin
  inherited;
  Ttl := Format('[%s]订单花型数量明细',[cdsMain.FieldByName('订单号').AsString]);
  PrintGridView(View1,nil,Ttl);
end;

procedure TFrmDDScCTDEdt.N2Click(Sender: TObject);
begin
  inherited;
  PrintBtn.Click;
end;

procedure TFrmDDScCTDEdt.NoBoxDblClick(Sender: TObject);
begin
  inherited;
  NoBox.Properties.ReadOnly := not NoBox.Properties.ReadOnly;
  if NoBox.Properties.ReadOnly then NoBox.Style.Color := clMoneyGreen
  else NoBox.Style.Color := clWhite;
end;

procedure TFrmDDScCTDEdt.OpencdsBOM;     //打开BOM清单表
begin
  cdsBom.Close;
  cdsBom.SQL.Text:=Format('DBO.获取订单BOM清单 ''%s''',[OpenNo]);
  try
    cdsBom.Open;
  except on E: Exception do
    CopyTo(cdsBom.SQL.Text+#13+E.Message,False,True);
  end;
end;

procedure TFrmDDScCTDEdt.OpenData(sOpenNo: string);
begin
  inherited;
  ReplaceSQLSet(cdsFLMx,'生产传递单号='+addYH(OpenNo));
  cdsFLMx.Open;
  if cdsFLMx.RecordCount=0 then begin
    cdsFLMx.Append;
    SampleData(cdsFLMx,'产品名称','请选择辅料名称...');
  end;
end;

procedure TFrmDDScCTDEdt.OpenTimerTimer(Sender: TObject);
begin
  cdsGSLX.Open;
  inherited;
  if SameText('ZTEX',DefaDataBase)=True then begin
    LblYQ.Caption := '做工要求及示例';
  end;
  View1.ShowColumnAfterFieldName('混装号','装箱数量');
  View1.CreateDefaultFooter();
end;

procedure TFrmDDScCTDEdt.pnl1Click(Sender: TObject);
var
  sDDH,sCond,IDs,sStr:string;
  Qry:TADOQuery;
  sList:TStringList;
begin
  inherited;
  if (mlmxMemo.Enabled=False) or (mlmxMemo.Properties.ReadOnly=True) then Exit;

  sDDH:= GetSS(cdsMain,'订单号');
  if sDDH='' then begin
    MessageError('请先输入订单号！');
    Exit;
  end;
  sCond := '订单号='+addYH(sDDH);
  IDs := SelTbl('面料计划明细View','ID',sCond,'日期',
     '订单号,计划号,产品名称,产品规格,门幅,颜色,克重,花型编号,花型名称,计划用量,数量单位,日期,部门名称,业务员名称,产品类别,工序,工厂简称,ID',
     True);
  if IDs='' then Exit;
  IDs := '('+IDs+')';
  sList:=TStringList.Create;
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text:='Select * from 面料计划明细View';
    Qry.SQL.add('Where ID in '+IDs);
    Qry.SQL.Add('Order By ID DESC ');
    Qry.Open;
    Qry.First;
    sList.Text := mlmxMemo.Lines.Text;
    while not Qry.Eof do begin
       sStr:=GetSS(Qry,'产品名称')+' ';
       sStr:=sStr+GetSS(Qry,'克重')+' ';
       sStr:=sStr+GetSS(Qry,'门幅')+' ';
       sStr:=sStr+GetSS(Qry,'颜色');
       if GetSS(Qry,'花型名称')<>'' then begin
         sStr:=sStr+'/'+GetSS(Qry,'花型名称')+' ';
       end else begin
         sStr:=sStr+' ';
       end;
       sStr:=sStr+GetSS(Qry,'计划用量')+GetSS(Qry,'数量单位');
       sList.Insert(0,sStr);
       Qry.Next;
    end;
    sList.Insert(0,'产品名称    克重  门幅   颜色/花型    数量(单位)');
    SampleData(cdsMain,'面料明细',sList.Text);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Qry.Close;
  finally
    sList.Free;
    Qry.Free;
  end;


end;

procedure TFrmDDScCTDEdt.POPMustInPutPopup(Sender: TObject);
begin
  inherited;
  StopBatchMnu.Checked := FStopBatch;
  mnuAddAllCC.Enabled:=HasRight('AllowEdtCJCCData'); //只读时允许修改裁剪员工修改裁剪尺寸
  mnuSelCjcc.Enabled:=mnuAddAllCC.Enabled;
end;

procedure TFrmDDScCTDEdt.PrepareHxmxData;
var
  Hxbh:string;
  Mark:TBookmark;
  HxBhLst:TStrings;
  Cnt,FldIdx:Integer;
  Fld1,Fld2,Fld3:string;
begin
  if cdsHXMX.Active then cdsHXMX.Close;
  cdsHXMX.Open;
  Mark := cdsDtl.GetBookmark;
  HxBhLst := TStringList.Create;
  try
    Cnt:=0;
    cdsDtl.First;
    While not cdsDtl.Eof do begin
      Hxbh := GetSS(cdsDtl,'客户产品编号');
//      if Hxbh='' then begin                 //空白
//        cdsDtl.Next;
//        Continue;
//      end;
      if cdsDtl.FieldByName('花型稿图').IsNull then begin   //空白
        cdsDtl.Next;
        Continue;
      end;
//      if HxBhLst.IndexOf(Hxbh)<>-1 then begin //重复
//        cdsDtl.Next;
//        Continue;
//      end;
      Inc(Cnt);
      HxBhLst.Add(Hxbh);
      FldIdx := Cnt mod 3;
      if FldIdx=0 then FldIdx := 3 ;
      if FldIdx=1 then cdsHXMX.Append;
      Fld1 := '客户产品编号'+Inttostr(FldIdx);
      Fld2 := '花型中文名称'+Inttostr(FldIdx);
      Fld3 := '花型稿图'+Inttostr(FldIdx);
      SampleData(cdsHXMX,Fld1,cdsDtl,'客户产品编号');
      SampleData(cdsHXMX,Fld2,cdsDtl,'花型中文名称');
      SampleData(cdsHXMX,Fld3,cdsDtl,'花型稿图');
      if cdsHXMX.State in [dsInsert,dsEdit] then cdsHXMX.Post;
      cdsDtl.Next;
    end;
    cdsHXMX.First;
    if cdsDtl.BookmarkValid(Mark) and (cdsDtl.IsEmpty=False) then begin
      cdsDtl.GotoBookmark(Mark);
    end else begin
      cdsDtl.First;
    end;
  finally
    HxBhLst.Free;
    cdsDtl.FreeBookmark(Mark);
  end;

end;

procedure TFrmDDScCTDEdt.PrepareSXBData;   //准备水洗标明细的数据
var
  Hxbh:string;
  Mark:TBookmark;
  HxBhLst:TStrings;
  Cnt,FldIdx:Integer;
  Fld1,Fld2,Fld3:string;
begin
  if cdsSXB.Active then cdsSXB.Close;
  cdsSXB.Open;
  Mark := cdsDtl.GetBookmark;
  HxBhLst := TStringList.Create;
  try
    Cnt:=0;
    cdsDtl.First;
    While not cdsDtl.Eof do begin
      Hxbh := GetSS(cdsDtl,'客户产品编号');
      if Hxbh='' then begin                 //空白
        cdsDtl.Next;
        Continue;
      end;
      if cdsDtl.FieldByName('洗标图').IsNull then begin   //空白
        cdsDtl.Next;
        Continue;
      end;
      if HxBhLst.IndexOf(Hxbh)<>-1 then begin //重复
        cdsDtl.Next;
        Continue;
      end;
      Inc(Cnt);
      HxBhLst.Add(Hxbh);
      FldIdx := Cnt mod 3;
      if FldIdx=0 then FldIdx := 3 ;
      if FldIdx=1 then cdsSXB.Append;
      Fld1 := '客户产品编号'+Inttostr(FldIdx);
      Fld2 := '花型中文名称'+Inttostr(FldIdx);
      Fld3 := '洗标图'+Inttostr(FldIdx);
      SampleData(cdsSXB,Fld1,cdsDtl,'客户产品编号');
      SampleData(cdsSXB,Fld2,cdsDtl,'花型中文名称');
      SampleData(cdsSXB,Fld3,cdsDtl,'洗标图');
      if cdsSXB.State in [dsInsert,dsEdit] then cdsSXB.Post;
      cdsDtl.Next;
    end;
    if cdsMain.FieldByName('洗标图').IsNull=False then begin
      Inc(Cnt);
      FldIdx := Cnt mod 3;
      if FldIdx=0 then FldIdx := 3 ;
      if FldIdx=1 then cdsSXB.Append;
      Fld1 := '客户产品编号'+Inttostr(FldIdx);
      Fld2 := '花型中文名称'+Inttostr(FldIdx);
      Fld3 := '洗标图'+Inttostr(FldIdx);
      SampleData(cdsSXB,Fld1,OpenNo);
      SampleData(cdsSXB,Fld2,'洗标图');
      SampleData(cdsSXB,Fld3,cdsMain,'洗标图');
      if cdsSXB.State in [dsInsert,dsEdit] then cdsSXB.Post;
    end;

    cdsSXB.First;
    if cdsDtl.BookmarkValid(Mark) and (cdsDtl.IsEmpty=False) then begin
      cdsDtl.GotoBookmark(Mark);
    end else begin
      cdsDtl.First;
    end;
  finally
    HxBhLst.Free;
    cdsDtl.FreeBookmark(Mark);
  end;
end;

procedure TFrmDDScCTDEdt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, sDef,Ywy: String;
  sLst:TStrings;
  Idx:Integer;
Begin
  If Modi Then SaveBtn.Click;
  If cdsMain.Active=False Then begin
    MessageError('cdsMain.Active=False');
    Exit;
  end;
  AddPrnTask(MainTbl,OpenNo);
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  SetIni('中文名', cdsDtl.Name, DtlTbl, '');
  vGsMc := '';
  if cdsMain.FindField('本公司名称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  PrepareHxmxData;   //准备花型明细的数据
  PrepareSXBData;   //准备水洗标明细的数据
  if FldValueExist('生产传递单明细','生产传递单号',OpenNo,'ISNULL(割边宽度,SPACE(0))=SPACE(0)')=True then begin
    AutoCalcGBKD(True);  //自动计算割边宽度
    if Modi then SaveBtn.Click;
  end;
  vCap := GetRptList(MainTbl,MainTbl);
  Ywy:=GetSS(cdsMain,'业务员名称')+';'+GetSS(cdsMain,'下单人')+';'+GetSS(cdsMain,'理单人员');
  if MyPos(PuserName,Ywy,';')=0 then begin
    vCap:=StringReplace(vCap,'生产-装箱单','',[]);
  end;
  sLst := TStringList.Create;
  try
    SetStrToList(vCap,sLst);
    sDef := '明细-'+GridType;
    sLst.Strings[1] := sDef;
    vCap :='';
    for Idx := 0 to sLst.Count - 1 do begin
      if vCap<>'' then vCap := vCap +';';
      vCap := vCap + sLst[Idx];
    end;
  finally
    sLst.Free;
  end;    
  ViewReport(Self, vCap, vCap, '', MainTbl, KeyFld, OpenNo,True);
end;

procedure TFrmDDScCTDEdt.PrintBtnMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Pt:TPoint;
begin
  inherited;
  Pt.X := PrintBtn.Left + AutoPanel2.Left + Self.Left ;
  Pt.Y := PrintBtn.Top + AutoPanel2.Top + Self.Top ;
  Pt := ClientToScreen(Pt);
  if Button = mbRight then begin
    PopPrnMenu1.Popup(Pt.X,Pt.Y);
  end;
end;

procedure TFrmDDScCTDEdt.PushToBtnClick(Sender: TObject);
begin
  inherited;
  if Modi then begin
    MessageWarning('数据已经修改,请先保存数据!');
    exit;
  end;
  if MessageYesCancel('您确实要下推至面辅料计划吗?')<>mrYes then Exit;
  
  PushToMLPlan(OpenNo,False); //从生产传递单下推至面料计划
//  PushToFLPlan(OpenNo); //从生产传递单下推至辅料计划

end;

procedure TFrmDDScCTDEdt.QSBtnClick(Sender: TObject);
var
  DDH,QSstate,sMC:string;
begin
  DDH:=Copy(GetSS(cdsMain,'订单号'),1,5);        
  QSstate:=GetFldValue('内外销合同VIEW','签审状态','签审状态=''已通过'' AND 订单号 Like '+addYH(DDH+'%'));
  if (MyPos(QSstate,'已通过;О',';')=0) and (Pos('-',DDH)>0) then begin
    DDH:=Copy(DDH,Pos('-',DDH)-1);
    QSstate:=GetFldValue('内外销合同VIEW','签审状态','订单号='+addYH(DDH));
  end;
  if MyPos(QSstate,'已通过;О',';')=0 then begin
    sMC:=Getss(cdsMain,'产品名称');
    if Pos('包',sMC)=0 then begin
      MessageError('合同还没有审批通过,禁止审批生产传递单,请先等待外销合同审批通过!');
      Exit;
    end;
  end;
  inherited;
end;

procedure TFrmDDScCTDEdt.SaveBtnClick(Sender: TObject);
begin
  if YearOf(GetDD(cdsMain,'日期'))<1999 then begin
    SampleData(cdsMain,'日期',Date,True);
  end;
  inherited;
end;

procedure TFrmDDScCTDEdt.SaveGridMnuClick(Sender: TObject);
begin
  inherited;
  SaveMxGridView(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdt.SeeBomBtnClick(Sender: TObject);
begin
  inherited;
  OpencdsBOM;     //打开BOM清单表
end;

procedure TFrmDDScCTDEdt.SetBllLockState;     //设置单据锁定状态
var
  KdxcpGG:Integer;
  ColCJcc:TcxGridDBColumn;
  ViewisReadOnly:Boolean;
  Idx:Integer;
begin
  inherited;
  if HasRight('AllowEdtCJCCData')=True then begin //只读时允许修改裁剪员工修改裁剪尺寸
    KdxcpGG:=View1.GetItemIndex('产品规格');
    ColCJcc:=View1.GetColumnByFieldName('裁剪尺寸');
    if ColCJcc=nil then begin
      ColCJcc:=View1.CreateColumnForFieldName('裁剪尺寸');
    end;
    ColCJcc.PropertiesClass:=TcxButtonEditProperties;
    TcxButtonEditProperties(ColCJcc.Properties).OnButtonClick:=View1CJccPropertiesButtonClick;
    ColCJcc.Index:=KdxcpGG+1;
    ColCJcc.Visible:=True;
    View1.ShowColumnAfterFieldName('单件用料','裁剪尺寸');
    View1.ShowColumnAfterFieldName('割边宽度','单件用料');

    ViewisReadOnly:=(View1.OptionsData.Editing=False);
    if ViewisReadOnly then begin
      isReadOnly:=False;
      ReadOnly:=False;
      View1.OptionsData.Editing:=True;
      for Idx:=0 to View1.ColumnCount-1 do begin
        if MyPos(View1.Columns[Idx].DataBinding.FieldName,'裁剪尺寸,单件用料',',')=0 then begin
          View1.Columns[Idx].Options.Editing:=False;
        end else begin
          View1.Columns[Idx].Options.Editing:=True;
        end;
      end;
    end;
  end;
end;

procedure TFrmDDScCTDEdt.SetGridBtnClick(Sender: TObject);
begin
  inherited;
  SetBillMxGrid(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdt.SetGridMnuClick(Sender: TObject);
begin
  inherited;
  SetBillMxGrid(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdt.SetGridType(const Value: string);
begin
  FlashTimer.Enabled := (Value='');
  if Value='' then begin    //如果没定义合同类型,全部不允许操作
    SetColor(Self,False,-1,True);
    FlashTimer.Enabled := True;
  end else begin
    if (BllState in [btReadOnly]) or (DataCanEdit(Self,GetSS(cdsMain,'业务员名称'))=False) then begin
      ReadOnly := True;
      cdsMain.DisableControls;
      SetColor(Self,False,-1,True);
    end else begin
      ReadOnly := False;
      SetColor(Self,True,-1,True);
    end;
  end;
  GslxBox.Enabled := True;
  LoadMxGridView(stSCCTD,Value,View1,'产品条码');  //根据产品类型刷新表格
  View1.ShowColumnAfterFieldName('袋子','洗标');
  LoadMxViewByDBConfig(Value);  //根据"F_传递单格式类型"的配置显示表格的字段顺序
  View1.ChangeColumnCaption('产品条码','条形码');
  View1.ChangeColumnCaption('数量单位','单位');
  View1.ChangeColumnCaption('产品规格','规格');
  View1.ChangeColumnCaption('裁剪数','裁剪数量');
  View1.ChangeColumnCaption('包装数','包装数量');
  View1.CreateDefaultFooter();
  SetPicBoxVisible;    //设置图片展示框的可见

  LabMB.Visible:=(Value='12');
  LabNL.Visible:=LabMB.Visible;
  LabPJ.Visible:=LabMB.Visible;
  BoxMb.Visible:=LabMB.Visible;
  BoxNL.Visible:=LabMB.Visible;
  BoxPJ.Visible:=LabMB.Visible;
  if LabMB.Visible then begin
    PnlHdr.Height:=142;
  end else begin
    PnlHdr.Height:=120;
  end;

  if FGridType=Value then Exit;
  FGridType := Value;
end;

procedure TFrmDDScCTDEdt.SetPicBoxVisible;    //设置图片展示框的可见
begin
  BoxHXGTPic.Visible :=  Assigned(View1.GetColumnByFieldName('花型稿图')) and View1.GetColumnByFieldName('花型稿图').Visible;
  BoxXBTPic.Visible :=  Assigned(View1.GetColumnByFieldName('洗标图')) and View1.GetColumnByFieldName('洗标图').Visible;
  LblHXGT.Visible := BoxHXGTPic.Visible ;
  LblHXGT.Left := BoxHXGTPic.Left;
  LblHXGT.top := BoxHXGTPic.top;
  LblXBT.Visible := BoxXBTPic.Visible ;
  LblXBT.Left := BoxXBTPic.Left;
  LblXBT.top := BoxXBTPic.top;
end;


procedure TFrmDDScCTDEdt.SetPushColumn(canEdit: Boolean);  //设置下推相关列
var
  Idx:Integer;
  Fld,canEditFlds:string;
  Clm:TcxGridDBColumn;
  fldLst:TStrings;
begin
  if canEdit=False then Exit;

  View1.OptionsData.Editing := canEdit;
  for Idx := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[Idx].Options.Editing := not canEdit;
  end;

  canEditFlds := Get_Prop('生产传递单下推计划时可编辑字段','面料类型,用料,损耗,'+
     '缩率,门幅,颜色,面料类型,面料规格');
  fldLst := TStringList.Create;
  SetStrToList(canEditFlds,fldLst,',');
  for Idx:=0 to fldLst.Count-1 do begin
    Fld := fldLst.Strings[Idx];
    Clm := View1.CreateColumnForFieldName(Fld,True);
    Clm.Options.Editing := True;
  end;

end;

procedure TFrmDDScCTDEdt.SpeedButton3Click(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('',cxGBom);
end;

procedure TFrmDDScCTDEdt.StopBatchMnuClick(Sender: TObject);
begin
  inherited;
  FStopBatch := not FStopBatch;
end;

procedure TFrmDDScCTDEdt.SubmitBtnClick(Sender: TObject);
var
  vXdRQ:TDateTime;
  vHour:Integer;
  TJ:Boolean;
  sSQL,sTime:string;
begin
  inherited;
  TJ := GetBB(cdsMain,'提交');
  if TJ=True then begin
    vXdRQ := GetFF(cdsMain,'下单日期');
    vHour := HourOf(vXdRQ);
    if vHour =0 then begin
      sTime := Formatdatetime('yyyy-mm-dd hh:nn:ss',Now);
      sSQL := Format('UPDATE 生产传递单 SET 下单日期=''%s'',提交时间=''%s'' Where 生产传递单号=''%s''',[sTime,sTime,OpenNo]);
      RunSQL(sSQL);
    end;
  end;
end;

procedure TFrmDDScCTDEdt.Add2PicBtnClick(Sender: TObject);
var
  sFile:string;
  BMP, BTmp:TBitmap;
  Jpg,Jpg2:TJPEGImage;
  ToLeft:Integer;
  Stm:TMemoryStream;
begin
  inherited;
  if OpenPicDlg.Execute = False then Exit;
  sFile := OpenPicDlg.FileName;
  BMP  := TBitmap.Create;
  BTmp := TBitmap.Create;
  Jpg  := TJPEGImage.Create;
  Jpg2 := TJPEGImage.Create;
  Stm  := TMemoryStream.Create;
  try
    if Assigned(ImgXBT.Picture.Graphic)=True then begin
      BMP.Assign(ImgXBT.Picture.Graphic);
    end;
    Jpg.LoadFromFile(sFile);
    if Jpg.Height>BMP.Height then BMP.Height := Jpg.Height;
    if BMP.Width=0 then ToLeft := 0
    else ToLeft := BMP.Width + 10 ;
    BMP.Width := BMP.Width + Jpg.Width + 10;
    BTmp.Assign(Jpg);
    BMP.Canvas.Draw(ToLeft,0,Jpg);
    Jpg2.Assign(BMP);
    Jpg2.SaveToStream(Stm);
    Stm.Position := 0 ;
    cdsMain.Edit;
    TBlobField(cdsMain.FieldByName('洗标图')).LoadFromStream(Stm);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  finally
    BMP.Free;
    BTmp.Free;
    Jpg.Free;
    Jpg2.Free;
    Stm.Free;
  end;
end;

procedure TFrmDDScCTDEdt.addPicBtnClick(Sender: TObject);
begin
  inherited;
  if cdsMain.FieldByName('洗标图').IsNull=False then begin
    if MessageYesCancel('"洗标图"图片已经有内容,此操作将覆盖原有内容,'+#13+'您需要继续导入图片吗?')<>mrYes then Exit;
  end;
  if OpenPicDlg.Execute then begin
    cdsMain.Edit;
    TBlobField(cdsMain.FieldByName('洗标图')).LoadFromFile(OpenPicDlg.FileName);
  end;
end;

procedure TFrmDDScCTDEdt.VaildXbBh(XbBh: string);
var
  Qry:TADOQuery;
  PicFld:string;
begin
  PicFld := '洗标图';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Text := 'Select * From 产品表花型图片库 ';
    Qry.SQL.Add('Where 花型编号='+addYH(XbBh));
    Qry.SQL.Add('   Or 花型中文名称='+addYH(XbBh));
    Qry.SQL.Add('   Or 花型英文名称='+addYH(XbBh));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if Qry.FieldByName('花型图片').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'花型图片');
      end else
      if Qry.FieldByName('产品图1').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'产品图1');
      end else
      if Qry.FieldByName('产品图2').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'产品图2');
      end else
      if Qry.FieldByName('彩卡图').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'彩卡图');
      end;
      SampleData(cdsDtl,'洗标',Qry,'花型中文名称');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.ValidHXBH(HxBH: string);     //获取花型编号数据
var
  hxzwmc:string;
begin
  hxzwmc := GetFldValue('产品表花型图片库','花型中文名称','花型编号='+AddYH(HxBH));
  SampleData(cdsDtl,'花型中文名称',hxzwmc);
  GetHXPiC(cdsDtl,'花型稿图',HxBH);  //获取产品的图片
end;

procedure TFrmDDScCTDEdt.ValidKHDDH(DDH: string);   //获取客户订单号的相关数据
var
  Qry:TADOQuery;
begin
  OpenNo := DDH;
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * from 订单号表 Where 订单号=' + AddYH(DDH);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsMain,'订单号',Qry,'订单号');
      SampleData(cdsMain,'客户订单号',Qry,'客户订单号');
      SampleData(cdsMain,'下单人',Qry,'业务员名称');
      SampleData(cdsMain,'产品名称',Qry,'产品名称');
      SampleData(cdsMain,'总数量',Qry,'数量');
      SampleData(cdsMain,'下单日期',Qry,'下单日期');
      SampleData(cdsMain,'交货日期',Qry,'工厂交期');
      SampleData(cdsMain,'理单人员',Qry,'理单人员');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

procedure TFrmDDScCTDEdt.vCPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsFLMx,True,False);
end;

procedure TFrmDDScCTDEdt.vGYSPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin

  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient('客户简称',0,WhereStr);
  if CID='' then Exit;
  SampleData(cdsFLMx,'供应商简称',CID);
end;

procedure TFrmDDScCTDEdt.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  TFld:TField;
begin
  inherited;
  if GridFocusField='' then Exit;
  TFld:=cdsDtl.FindField(GridFocusField);
  if TFld=nil then Exit;
  if TFld.DataType in [ftBlob,ftGraphic] then begin
    ViewPic(cdsDtl,GridFocusField);
  end;
end;

procedure TFrmDDScCTDEdt.View1CJccPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sID,CpGG,sFilter:string;
  Qry:TADOQuery;
  Mark:TBookmark;
begin
  inherited;
  sID:=SelTbl('F_裁剪尺寸用料表','ID');
  if sID='' then Exit;
  Mark:=cdsDtl.GetBookmark;
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Text:='SELECT * FROM F_裁剪尺寸用料表 WHERE ID='+sID;
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CpGG:=GetSS(cdsDtl,'产品规格');
      sFilter:=Format('产品规格=''%s''',[CpGG]);
      cdsDtl.Filtered:=False;
      cdsDtl.Filter:=sFilter;
      cdsDtl.Filtered:=True;
      cdsDtl.First;
      while not cdsDtl.Eof do begin
        SampleData(cdsDtl,'裁剪尺寸ID',Qry,'ID');
        SampleData(cdsDtl,'门幅',Qry,'门幅');
        SampleData(cdsDtl,'单件用料',Qry,'单件用料');
        SampleData(cdsDtl,'裁剪尺寸',Qry,'裁剪尺寸');
        SampleData(cdsDtl,'割边宽度',Qry,'割边宽度');
        if GetSS(cdsDtl,'割边宽度')='' then begin
          AutoCalcGBKD;  //自动计算割边宽度
        end;

        SampleData(cdsDtl,'用料','数量','单件用料',3,'*');
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
        cdsDtl.Next;
      end;
      cdsDtl.Filtered:=False;
      if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark)
      else cdsDtl.First;
    end;  //编码,客户,花型名称,尺寸

    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.View1CJccPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CJcc:string;
begin
  inherited;
  CJcc:=VarToStr(DisplayValue);
  SampleData(cdsDtl,'裁剪尺寸',CJcc);
  if CJcc='' then Exit;
  AutoCalcGBKD;  //自动计算割边宽度
end;

procedure TFrmDDScCTDEdt.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  SetPicBoxVisible;    //设置图片展示框的可见
end;

procedure TFrmDDScCTDEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportBtn.Click;
end;

procedure TFrmDDScCTDEdt.View1CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CPBH:string;
begin
  inherited;
  CPBH:=VarToStr(DisplayValue);
  SampleData(cdsDtl,'产品编号',CPBH);
  if (GridType='11') and FldValueExist('产品表花型图片库','花型编号',CPBH) then begin  //电商-专属
    GetHXPiC(cdsDtl,'花型稿图',CPBH);  //获取花型相关信息即可
  end else begin
    LoadBaseProductInfo(CPBH,cdsDtl);
  end;
end;

procedure TFrmDDScCTDEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportBtn.Click;
end;

procedure TFrmDDScCTDEdt.View1CPTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  TM:string;
begin
  inherited;
  TM:=VariantAsString(DisplayValue);
  if TM='' then Exit;
  CTDValidCPTM(TM);   //传递单产品条码关联产品库数据
end;

procedure TFrmDDScCTDEdt.View1DjYLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  djYL:Double;
begin
  inherited;
  djYL:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,'单件用料',djYL);
  SampleData(cdsDtl,'用料','数量','单件用料',3,'*');
end;

procedure TFrmDDScCTDEdt.View1DXSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='单箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,0);
  SampleData(cdsDtl,'箱数','数量','单箱数',0,'/');
end;

procedure TFrmDDScCTDEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  GridFocusField:=AFocusedItem.DataBinding.FilterFieldName;   //表格当前焦点字段
end;

procedure TFrmDDScCTDEdt.View1HXBHHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
  if CtrlisDown=False then Exit;
  if FStopBatch then Exit; //禁止批量复制
  if (Sender is TcxGridDBColumn) then begin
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

procedure TFrmDDScCTDEdt.View1HXBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  HxBH:string;
begin
  HxBH := SelHxPic;
  if HxBH='' then Exit;
  SampleData(cdsDtl,'客户产品编号',HXBH);
  ValidHXBH(HxBH);
end;

procedure TFrmDDScCTDEdt.View1HXBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  HxBH:string;
begin
  inherited;
  HxBH := VarToStr(DisplayValue);
  SampleData(cdsDtl,'客户产品编号',HxBH);
  ValidHXBH(HxBH);     //获取花型编号数据
end;

procedure TFrmDDScCTDEdt.View1HXPicPropertiesCustomClick(Sender: TObject);
var
  HxBH:string;
begin
  HxBH := SelHxPic;
  if HxBH='' then Exit;
//  SampleData(cdsDtl,'客户产品编号',HXBH);
  ValidHXBH(HxBH);
end;

procedure TFrmDDScCTDEdt.View1SLDWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  slDW:string;
begin
  inherited;
  slDW:=toS(DisplayValue);
  SampleData(cdsDtl,'数量单位',slDW);
  if SameText('PAIRS',slDW) OR SameText('对',slDW) then begin
    SampleData(cdsDtl,'生产数量',GetFF(cdsDtl,'数量')*2,0);
  end else begin
    SampleData(cdsDtl,'生产数量',GetFF(cdsDtl,'数量'),0);
  end;
end;

procedure TFrmDDScCTDEdt.View1SLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,SLDW:string;
  SL:Double;
begin
  inherited;
  SlDW:=GetSS(cdsDtl,'数量单位');   //PAIRS
  Fld:='数量';
  SL:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,SL,0);
  SampleData(cdsDtl,'用料','数量','单件用料',3,'*');
  if SameText('PAIRS',SLDW) OR SameText('对',SLDW) then begin
    SampleData(cdsDtl,'生产数量',SL*2,0);
  end else begin
    SampleData(cdsDtl,'生产数量',SL,0);
  end;
  CalccdsDtlXS;  //计算箱数
end;

procedure TFrmDDScCTDEdt.View1XBPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  XbBh:string;
begin
  inherited;
  XbBh := SelHxPic('水洗标');
  VaildXbBh(XbBh);
end;

procedure TFrmDDScCTDEdt.View1XBPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  VaildXbBh(VarToStr(DisplayValue));
end;

procedure TFrmDDScCTDEdt.View1XSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:='箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,0);
  SampleData(cdsDtl,'装箱数量','数量','箱数',0,'/');
end;

procedure TFrmDDScCTDEdt.View1ZXSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  zxSL:Double;
begin
  Fld:='装箱数量';
  zxSL:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,zxSL,0);
  CalccdsDtlXS;  //计算箱数
end;

procedure TFrmDDScCTDEdt.View3Color1HeaderClick(Sender: TObject);
var
  Col:TcxGridDBColumn;
  sCap,NewCap, sFld:string;
  Qry:TADOQuery;
begin
  if CtrlisDown=False then Exit;
  inherited;
  if not (Sender is TcxGridDBColumn) then Exit;
  Col := (Sender as TcxGridDBColumn);
  sCap := Col.Caption;
  NewCap := sCap;
  if InputQuery('修改标题','列标题',NewCap)=False then Exit;
  if NewCap=sCap then Exit;
  sFld := Col.DataBinding.FieldName;

  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Add('Select * From 生产传递单列标题表 ');
  Qry.SQL.Add('Where 生产传递单号='+AddYH(OpenNo));
  Qry.SQL.Add('  and 颜色字段='+addYH(sFld) );
  try
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'生产传递单号',OpenNo);
      SampleData(Qry,'颜色字段',sFld);
    end;
    SampleData(Qry,'字段标题',NewCap);
    Qry.CheckBrowseMode;
    Col.Caption := NewCap;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.ViewBomCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  sTxt:string;
begin
  inherited;
  if AViewInfo.Item.DataBinding.FilterFieldName='物料名称' then begin
    sTxt:=VarToStr(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if Pos('SKU无BOM',sTxt)>0 then begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

function PushToMLPlan(Scctdh:string;AddBaiPei:Boolean=False):Boolean;   //从生产传递单下推至面料计划
var
  CtdM,ctdMx:TADOQuery;
  JhM,JhMx:TADOQuery;
  NewJhh,DefaLeft:string;
  CPmll,PByl:Double;
  MLLX,CPMc,CpGG,MF,YS:string;
begin
  Result:=True;
  DefaLeft := 'ML'+FormatDateTime('yymm',Date);

  CtdM := TADOQuery.Create(nil);
  CtdMX := TADOQuery.Create(nil);
  JhM := TADOQuery.Create(nil);
  JhMX := TADOQuery.Create(nil);
  try
    CtdM.Connection := SvData.ADOC;
    CtdMX.Connection := SvData.ADOC;
    JhM.Connection := SvData.ADOC;
    JhMX.Connection := SvData.ADOC;

    JhM.SQL.Text := 'Select * From 面料计划 ';
    JhM.SQL.Add('Where 来源传递单号='+addYH(Scctdh));
    JhM.Open;
    NewJhh := GetSS(JhM,'计划号','');
    if NewJhh='' then begin
      NewJhh := GetNextMaxNo('面料计划','计划号',DefaLeft,4);
    end;
    if JhM.Active then JhM.Close;

    CtdM.SQL.Text := 'Select * From 生产传递单 ';
    CtdM.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Text := 'Select * From 生产传递单明细 ';
    ctdMx.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Add('Order By 序号 ');

    JhM.SQL.Text := 'Select * From 面料计划 ';
    JhM.SQL.Add('Where 计划号='+addYH(NewJhh));
    JhMX.SQL.Text := 'Select * From 面料计划明细 ';
    JhMX.SQL.Add('Where 计划号='+addYH(NewJhh));

    CtdM.Open;
    ctdMx.Open;
    JhM.Open;
    JhMx.Open;
    Assert(JhM.RecordCount<=1,'错误:出现意外,已经存在多条面料计划号['+newJhh+']');
    if JhM.RecordCount=0 then begin
      JhM.Append;
    end;
    JhMx.First;
    while not JhMx.Eof do JhMx.Delete;
    
    SampleData(JhM,'计划号',NewJhh);
    SampleData(JhM,'订单号',CtdM,'订单号');
    SampleData(JhM,'日期',Date);
    SampleData(JhM,'部门编号',PbmBh);
    SampleData(JhM,'部门名称',Pbmmc);
    SampleData(JhM,'业务员编号',PuserId);
    SampleData(JhM,'业务员名称',PuserName);
    SampleData(JhM,'使用人员',PUseMans);
    SampleData(JhM,'提交',True);
    SampleData(JhM,'来源传递单号',Scctdh);
    if JhM.State in [dsInsert,dsEdit] then JhM.Post;

    //面料用量(色坯)=用料 X 数量 X 损耗(3%);
    //坯布用量(白坯)=面料用量(色坯) X (缩率+100)/100;

    if AddBaiPei=True then begin
      //计算白坯用量 (不含颜色)
      ctdMx.First;
      while not ctdMx.Eof do begin
        MLLX := GetSS(ctdMx,'面料类型');
        CPMc := GetSS(ctdMx,'花型中文名称','-');
        CpGG := GetSS(ctdMx,'面料规格','-');
        MF :=  GetSS(ctdMx,'门幅','-');
        if MLLX='' then begin
          MLLX := CPMc;
          MessageWarning(Format('请输入产品[%s]的面料类型!',[CPMc]));
        end;

        CPmll{面料用量(色坯)} := GetFF(ctdMx,'用料') * GetFF(ctdMx,'数量') * ((GetFF(ctdMx,'损耗')+100) / 100) ;
        PByl{坯布用量(白坯)} := CPmll * (GetFF(ctdMx,'缩率')+100)/100;

        if JhMx.Locate('工序;产品名称;产品规格;门幅',VarArrayOf(['白坯',MLLX,CpGG,MF]),[loCaseInsensitive])=False then begin
          JhMx.Append;
          SampleData(JhMx,'计划号',NewJhh);
          SampleData(JhMx,'序号',GetNext_XHNO(JhMx,'序号',4));
          SampleData(JhMx,'产品编号',ctdMx,'产品编号');
          SampleData(JhMx,'工序','白坯');
          SampleData(JhMx,'产品名称',MLLX);
          SampleData(JhMx,'产品规格',CPGG);
          SampleData(JhMx,'门幅',MF);
        end;
        //计划用量;坯布需用量
        SampleData(JhMx,'计划用量',PByl+GetFF(JhMx,'计划用量'),0);    //累加
        if JhMx.State in [dsInsert,dsEdit] then JhMx.Post;
        ctdMx.Next;
      end;
    end;

    //计算面料用量(含颜色,同时计算白坯用量)
    ctdMx.First;
    while not ctdMx.Eof do begin
      CPMc := GetSS(ctdMx,'花型中文名称','-');
      YS :=  GetSS(ctdMx,'颜色','-');
      MF :=  GetSS(ctdMx,'门幅','-');
      MLLX := GetSS(ctdMx,'面料类型','-');
      CpGG := GetSS(ctdMx,'面料规格','-');
      if (MLLX='-') or (MLLX='') then begin
        MLLX := '-';
        MessageWarning(Format('请输入产品[%s]的面料类型!',[CPMc]));
      end;

      CPmll{面料用量(色坯)} := GetFF(ctdMx,'用料') * GetFF(ctdMx,'数量') * ((GetFF(ctdMx,'损耗')+100) / 100) ;
      PByl{坯布用量(白坯)} := CPmll * (GetFF(ctdMx,'缩率')+100)/100;

      if JhMx.Locate('工序;产品名称;颜色;门幅;面料类型;产品规格',VarArrayOf(['染色',CPMc,YS,MF,MLLX,CpGG]),[loCaseInsensitive])=False then begin
        JhMx.Append;
        SampleData(JhMx,'计划号',NewJhh);
        SampleData(JhMx,'序号',GetNext_XHNO(JhMx,'序号',4));
        SampleData(JhMx,'产品编号',ctdMx,'产品编号');
        SampleData(JhMx,'工序','染色');
        SampleData(JhMx,'产品名称',CPMc);
        SampleData(JhMx,'颜色',YS);
        SampleData(JhMx,'门幅',MF);
        SampleData(JhMx,'面料类型',MLLX);
        SampleData(JhMx,'产品规格',CPGG);
        SampleData(JhMx,'生产传递单明细ID',ctdMx,'ID');
      end;
      //计划用量;坯布需用量
      SampleData(JhMx,'计划用量',CPmll+GetFF(JhMx,'计划用量'),0);    //累加
      SampleData(JhMx,'坯布需用量',PByl+GetFF(JhMx,'坯布需用量'),0);
      if JhMx.State in [dsInsert,dsEdit] then JhMx.Post;
      ctdMx.Next;
    end;
    SampleData(CtdM,'计划号',NewJhh);
    if CtdM.State in [dsInsert,dsEdit] then CtdM.Post;
    OpenMLJHEdt(NewJhh);
  finally
    CtdM.Free;
    CtdMX.Free;
    JhM.Free;
    JhMX.Free;
  end;   
end;

function PushToFLPlan(Scctdh:string):Boolean;   //从生产传递单下推至辅料计划
var
  CtdM,ctdMx:TADOQuery;
  JhM,JhMx:TADOQuery;
  NewJhh,DefaLeft:string;
  CPmll,PByl:Double;
  CPMc,CpGG,MF:string;
begin
  Result:=True;
  DefaLeft := 'FL'+FormatDateTime('yymm',Date);

  CtdM := TADOQuery.Create(nil);
  CtdMX := TADOQuery.Create(nil);
  JhM := TADOQuery.Create(nil);
  JhMX := TADOQuery.Create(nil);
  try
    CtdM.Connection := SvData.ADOC;
    CtdMX.Connection := SvData.ADOC;
    JhM.Connection := SvData.ADOC;
    JhMX.Connection := SvData.ADOC;
    CtdM.SQL.Text := 'Select * From 生产传递单 ';
    CtdM.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Text := 'Select * From 生产传递单明细 ';
    ctdMx.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Add('Order By 序号 ');
    NewJhh := GetNextMaxNo('辅料计划主表','计划号',DefaLeft,4);
    JhM.SQL.Text := 'Select * From 辅料计划主表 ';
    JhM.SQL.Add('Where 计划号='+addYH(NewJhh));
    JhMX.SQL.Text := 'Select * From 辅料计划明细 ';
    JhMX.SQL.Add('Where 计划号='+addYH(NewJhh));

    CtdM.Open;
    ctdMx.Open;
    JhM.Open;
    JhMx.Open;
    Assert(JhM.IsEmpty,'错误:出现意外,已经存在辅料计划号['+newJhh+']');
    JhM.Append;
    SampleData(JhM,'计划号',NewJhh);
    SampleData(JhM,'订单号',CtdM,'订单号');
    SampleData(JhM,'日期',Date);
    SampleData(JhM,'部门编号',PbmBh);
    SampleData(JhM,'部门名称',Pbmmc);
    SampleData(JhM,'业务员编号',PuserId);
    SampleData(JhM,'业务员名称',PuserName);
    SampleData(JhM,'使用人员',PUseMans);
    SampleData(JhM,'提交',True);
    SampleData(JhM,'来源传递单号',Scctdh);
    if JhM.State in [dsInsert,dsEdit] then JhM.Post;




    //先计算用料量
    ctdMx.First;
    while not ctdMx.Eof do begin
      //用料 X 数量 X 损耗(3%) = 成品面料量 X 缩率 = 坯布用量
      CPmll := GetFF(ctdMx,'用料') * GetFF(ctdMx,'数量') * (GetFF(ctdMx,'损耗') / 100) ;
      PByl := CPmll * GetFF(ctdMx,'缩率');
      SampleData(CtdMx,'成品面料量',CPmll,2);
      SampleData(CtdMx,'坯布用量',PByl,2);
      if ctdMx.State in [dsInsert,dsEdit] then ctdMx.Post;
      CPMc := GetSS(ctdMx,'花型中文名称');
      CpGG := GetSS(ctdMx,'产品规格');
      MF :=  GetSS(ctdMx,'门幅');
      if JhMx.Locate('产品名称;产品规格;门幅',VarArrayOf([CPMc,CpGG,MF]),[loCaseInsensitive])=False then begin
        JhMx.Append;
        SampleData(JhMx,'计划号',NewJhh);
        SampleData(JhMx,'序号',GetNext_XHNO(JhMx,'序号',4));
        SampleData(JhMx,'产品编号',ctdMx,'产品编号');
        SampleData(JhMx,'工序','白坯');
        SampleData(JhMx,'产品名称',CPMc);
        SampleData(JhMx,'产品规格',CPGG);
        SampleData(JhMx,'门幅',MF);
      end;
      SampleData(JhMx,'坯布需用量',PByl+GetFF(JhMx,'坯布需用量'),0);
      if JhMx.State in [dsInsert,dsEdit] then JhMx.Post;
      ctdMx.Next;
    end;
    SampleData(CtdM,'计划号',NewJhh);
    if CtdM.State in [dsInsert,dsEdit] then CtdM.Post;
    OpenMLJHEdt(NewJhh);
  finally
    CtdM.Free;
    CtdMX.Free;
    JhM.Free;
    JhMX.Free;
  end;   
end;

procedure TFrmDDScCTDEdt.LoadMxViewByDBConfig(sLX:string);  //根据"F_传递单格式类型"的配置显示表格的字段顺序
var
  Flds,Fld:string;
  Idx:Integer;
  Clm:TcxGridDBColumn;
begin
  Flds:=GetFldValue('F_传递单格式类型','显示字段','序号='+addYH(sLX));
  if Flds='' then Exit;

  SetStrToList(Flds,DList,',');
  if DList.Count=0 then Exit;
  View1.BeginUpdate;
  try
    for Idx:=0 to View1.ColumnCount-1 do begin
      View1.Columns[Idx].Visible:=False;
    end;
    for Idx:=0 to DList.Count-1 do begin
      Fld:=DList.Strings[Idx];
      Clm:=View1.GetColumnByFieldName(Fld);
      if Clm=nil then begin
        Clm:=View1.CreateColumnForFieldName(Fld);
      end;
      Clm.Visible:=True;
      Clm.Index:=Idx;
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmDDScCTDEdt.BeforeReWriteDtlKey;
begin
  if Assigned(FDWList)=False then FDWList:=TStringList.Create;
  if Assigned(FSLList)=False then FSLList:=TStringList.Create;
  inherited;
  FDWList.Clear;
  FSLList.Clear;
end;

procedure TFrmDDScCTDEdt.OnReWriteDtlKey;
var
  DW,LZM:string;
  SL,oSL,Kdx:Integer;
begin
  inherited;
  DW:='PCS';  //GetSS(cdsDtl,'数量单位');    //本代码强制使用同一单位
  SL:=Ceil(GetFF(cdsDtl,'数量'));
  Kdx:=FDWList.IndexOf(DW);
  if Kdx=-1 then begin
    Kdx:=FDWList.Add(DW);
    FSLList.Add('0');
  end;
  oSL:=StrToIntDef(FSLList.Strings[Kdx],0);
  oSL:=oSL+SL;
  FSLList.Strings[Kdx]:=IntToStr(oSL);

  LZM:=GetSS(cdsDtl,'流转码');
  if (LZM='') OR (Pos('流转码-',LZM)>0) then begin
    LZM:=GetCTDNextLZM13();      //重新生成流转码
    SampleData(cdsDtl,'流转码',LZM);
  end;
end;

procedure TFrmDDScCTDEdt.AfterReWriteDtlKey;
var
  sZSL,DW,SL:string;
  Idx:Integer;
begin
  inherited;
  sZSL:='';
  for Idx:=0 to FSLList.Count-1 do begin
    SL:=FSLList.Strings[Idx];
    DW:=FDWList.Strings[Idx];
    if sZSL>'' then sZSL:=sZSL+'+';
    sZSL:=Format('%s%s',[sZSL,SL]);     //20240828不带单位了
  end;
  SampleData(cdsMain,'总数量',sZSL);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

function CalcGbkdByCJCC(Cjcc,sMF:string):string;   //根据裁剪尺寸和门幅计算割边宽度
var
  Idx:Integer;
  Gbkd:string;
begin
  Cjcc:=StringReplace(Cjcc,'x','*',[rfReplaceAll, rfIgnoreCase]);
  DList.Clear;
  SetStrToList(Cjcc,DList,'*');
  while DList.Count>3 do begin
    DList.Delete(DList.Count-1);
  end;
  if DList.Count=3 then DList.Delete(1);   //删除中间的一个
  for Idx:=0 to DList.Count-1 do begin
    if DList.Strings[Idx]=sMF then begin
      DList.Delete(Idx);          //去掉门幅后就是割边宽度
      Break;
    end;
  end;
  if DList.Count=0 then DList.Add('');
  Gbkd:=DList[0];
  Result:=Gbkd;
end;

procedure TFrmDDScCTDEdt.AutoCalcGBKD(reCalcAll: Boolean);    //自动计算割边宽度
var
  CJcc,Gbkd,sMF:string;
  Mark:TBookmark;
begin
  Mark:=cdsDtl.GetBookmark;
  if reCalcAll then cdsDtl.First;
  while not cdsDtl.Eof do begin
    CJcc:=GetSS(cdsDtl,'裁剪尺寸');
    sMF:=GetSS(cdsDtl,'门幅');
    Gbkd:=CalcGbkdByCJCC(Cjcc,sMF);   //根据裁剪尺寸和门幅计算割边宽度
    if Gbkd>'' then begin
      SampleData(cdsDtl,'割边宽度',StrToFloatDef(Gbkd,0));
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    end;
    if reCalcAll=True then cdsDtl.Next
    else Break;
  end;
  if reCalcAll then begin
    if cdsdtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark)
    else cdsDtl.First;
  end;
end;

procedure TFrmDDScCTDEdt.OnAfterSaveData;     //保存后执行的代码
var
  sDDH,sZSL,sSQL:string;
begin
  sDDH:=GetSS(cdsMain,'订单号');
  sZSL:=GetSS(cdsMain,'总数量');
  sZSL:=StringReplace(sZSL,'''','',[rfReplaceAll]);
  if (sDDH>'') and (sZSL>'') then begin
    sSQL:='UPDATE 订单号表 SET 数量=''#ZSL#'' WHERE 订单号=''#DDH#'' ';
    sSQL:=StringReplace(sSQL,'#ZSL#',sZSL,[rfReplaceAll]);
    sSQL:=StringReplace(sSQL,'#DDH#',sDDH,[rfReplaceAll]);
    RunSQL(sSQL);
  end;
  inherited;
end;


end.
