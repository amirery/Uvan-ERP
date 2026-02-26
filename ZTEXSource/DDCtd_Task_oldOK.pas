unit DDCtd_Task;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxPC, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, StdCtrls, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, Math, DateUtils,
  cxGridBandedTableView, cxGridDBBandedTableView,cxGridDBTableView, cxClasses, cxGridLevel, cxGrid,
  ADODB, ComCtrls, cxLookAndFeelPainters, cxGridExportLink, Menus, cxCheckBox,
  RM_e_xls, RM_e_pdf, RM_class, RM_e_main, RM_e_rtf, RM_DCtrl, RMD_ADO, RM_BarC, cxDropDownEdit,
  cxCalendar, AutoGrpBox, cxMemo, cxDBEdit, cxButtons, Pgt_Controls, PgtPanel,
  cxSplitter, cxRadioGroup;

type
  TFrmCtdTask = class(TFrmBase)
    PnlTop: TAutoPanel;
    cxTab1: TcxTabControl;
    Label1: TLabel;
    BoxDDH: TcxButtonEdit;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    MsgPnl: TAutoPanel;
    pBar: TProgressBar;
    OpenTimer: TTimer;
    BtnExport: TBitBtn;
    dlgSave1: TSaveDialog;
    BtnPrnBar: TBitBtn;
    cdsMainBAGS: TIntegerField;
    cdsMainUUID: TStringField;
    cdsMainStringField2: TStringField;
    cdsMainStringField3: TStringField;
    cdsMainStringField4: TStringField;
    cdsMainDateTimeField: TDateTimeField;
    cdsMainStringField5: TStringField;
    cdsMainStringField6: TStringField;
    cdsMainStringField7: TStringField;
    cdsMainStringField8: TStringField;
    cdsMainStringField9: TStringField;
    cdsMainStringField10: TStringField;
    cdsMainStringField11: TStringField;
    cdsMainStringField12: TStringField;
    cdsMainStringField13: TStringField;
    cdsMainFloatField: TFloatField;
    cdsMainStringField14: TStringField;
    cdsMainFloatField2: TFloatField;
    cdsMainIntegerField: TIntegerField;
    cdsMainID: TAutoIncField;
    cdsMainStringField16: TStringField;
    cdsMainDateTimeField3: TDateTimeField;
    RMReport1: TRMReport;
    RMBarCodeObject1: TRMBarCodeObject;
    RMDADOComponents1: TRMDADOComponents;
    RMDialogControls1: TRMDialogControls;
    RMRTFExport1: TRMRTFExport;
    RMPDFExport1: TRMPDFExport;
    RMXLSExport1: TRMXLSExport;
    BtnunLock: TBitBtn;
    BtnExit: TBitBtn;
    cdsMainIntegerField2: TIntegerField;
    cdsMainFloatField3: TFloatField;
    cdsMainFloatField4: TFloatField;
    BtnAdjust: TBitBtn;
    Label2: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label3: TLabel;
    cxDateEdit2: TcxDateEdit;
    PnlMain: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    View1UUID: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1RQ: TcxGridDBBandedColumn;
    View1Fac: TcxGridDBBandedColumn;
    View1BH: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1HX: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1SCSL: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1DXS: TcxGridDBBandedColumn;
    View1MBS: TcxGridDBBandedColumn;
    View1BS: TcxGridDBBandedColumn;
    View1TMS: TcxGridDBBandedColumn;
    View1DYS: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1XD: TcxGridDBBandedColumn;
    View1GCJQ: TcxGridDBBandedColumn;
    View1MF: TcxGridDBBandedColumn;
    View1KZ: TcxGridDBBandedColumn;
    Lv1: TcxGridLevel;
    PnlBottom: TAutoPanel;
    GrpGXBox1: TAutoGrpBox;
    BoxSCGX: TcxDBMemo;
    cdsMainStringField: TStringField;
    GrpSCMBox1: TAutoGrpBox;
    cxGrid2: TcxGrid;
    cdsSCM: TADOQuery;
    dsSCM: TDataSource;
    Label4: TLabel;
    BoxSCM: TcxTextEdit;
    BtnSee: TcxButton;
    ClickTimer: TTimer;
    Lv2: TcxGridLevel;
    View2: TcxGridDBBandedTableView;
    View2SCM: TcxGridDBBandedColumn;
    View2BH: TcxGridDBBandedColumn;
    View2BBSL: TcxGridDBBandedColumn;
    View2MBSL: TcxGridDBBandedColumn;
    cdsMainIntegerField3: TIntegerField;
    PrnPanel: TPgtPanel;
    LblTMS: TLabel;
    Label5: TLabel;
    BoxMin: TcxTextEdit;
    Label6: TLabel;
    BoxMax: TcxTextEdit;
    Label7: TLabel;
    BtnPrn: TBitBtn;
    btnCancel: TBitBtn;
    View2SID: TcxGridDBBandedColumn;
    edtPanel: TPgtPanel;
    LblCL: TLabel;
    LblOld: TLabel;
    LblNew: TLabel;
    BoxOld: TcxTextEdit;
    BoxNew: TcxTextEdit;
    BtnOK: TBitBtn;
    btnCancel2: TBitBtn;
    LblscMan: TLabel;
    BoxMan: TcxComboBox;
    GrpEdtLog: TAutoGrpBox;
    cxLogMemo: TcxMemo;
    PopupMenu1: TPopupMenu;
    MneTop200: TMenuItem;
    MneTop10: TMenuItem;
    MneTop50: TMenuItem;
    mneN1: TMenuItem;
    MneTop100: TMenuItem;
    PopupMenu2: TPopupMenu;
    MnuFresh: TMenuItem;
    N1: TMenuItem;
    mnuEdtFld: TMenuItem;
    Label8: TLabel;
    BoxYY: TcxTextEdit;
    cxChk1: TcxCheckBox;
    cxChk2: TcxCheckBox;
    cxChk3: TcxCheckBox;
    cxChk4: TcxCheckBox;
    cxChk5: TcxCheckBox;
    PnlBRight: TAutoPanel;
    cxSplitterB: TcxSplitter;
    cxSplitterA: TcxSplitter;
    PnlAGrp: TAutoGrpBox;
    cxSplitterC: TcxSplitter;
    PnlcTop: TAutoPanel;
    SpeedButton1: TSpeedButton;
    cxChkAuto: TcxCheckBox;
    cxGrid3: TcxGrid;
    View3: TcxGridDBBandedTableView;
    Lv3: TcxGridLevel;
    cdsLog: TADOQuery;
    dsLog: TDataSource;
    View3RQ: TcxGridDBBandedColumn;
    View3ZT: TcxGridDBBandedColumn;
    View3Man: TcxGridDBBandedColumn;
    View3SCM: TcxGridDBBandedColumn;
    View3ID: TcxGridDBBandedColumn;
    OpenLogTimer: TTimer;
    Label9: TLabel;
    cxRb1: TcxRadioButton;
    cxRb2: TcxRadioButton;
    View2CS: TcxGridDBBandedColumn;
    View2DY: TcxGridDBBandedColumn;
    SMPrnBtn: TBitBtn;
    ChkSHowPrnDlg: TcxCheckBox;
    N2: TMenuItem;
    MnuUnLockAll: TMenuItem;
    N3: TMenuItem;
    mnuAddSCM: TMenuItem;
    cxChkDay: TcxCheckBox;
    reOpenScmTimer: TTimer;
    N4: TMenuItem;
    MnuChangeMbsl: TMenuItem;
    View1CJCC: TcxGridDBBandedColumn;
    cdsMainStringField15: TStringField;
    BtnSMLog: TBitBtn;
    View1SCGX: TcxGridDBBandedColumn;
    N5: TMenuItem;
    mnuAutoFresh: TMenuItem;
    chkReView: TcxCheckBox;
    View3DDH: TcxGridDBBandedColumn;
    N6: TMenuItem;
    mnudelScm: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxDDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BtnSeeClick(Sender: TObject);
    procedure cxTab1DblClick(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure cdsMainFetchProgress(DataSet: TCustomADODataSet; Progress,
      MaxProgress: Integer; var EventStatus: TEventStatus);
    procedure BtnExportClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1MBSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainCalcFields(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BtnPrnBarClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnunLockClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure BtnAdjustClick(Sender: TObject);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
    procedure BoxSCGXDblClick(Sender: TObject);
    procedure View2CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure BoxSCMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxSCMDblClick(Sender: TObject);
    procedure BoxSCMKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BoxSCMEnter(Sender: TObject);
    procedure ClickTimerTimer(Sender: TObject);
    procedure View2FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure BtnPrnClick(Sender: TObject);
    procedure btnCancel2Click(Sender: TObject);
    procedure View2FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
    procedure BtnOKClick(Sender: TObject);
    procedure View1MBSHeaderClick(Sender: TObject);
    procedure LblscManClick(Sender: TObject);
    procedure BoxManPropertiesCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MneTop200Click(Sender: TObject);
    procedure PopupMenu2Popup(Sender: TObject);
    procedure mnuEdtFldClick(Sender: TObject);
    procedure MnuFreshClick(Sender: TObject);
    procedure GrpSCMBox1DblClick(Sender: TObject);
    procedure cxChk1Click(Sender: TObject);
    procedure BoxYYEnter(Sender: TObject);
    procedure OpenLogTimerTimer(Sender: TObject);
    procedure cxChkAutoClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure View3CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View3ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View3ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure SMPrnBtnClick(Sender: TObject);
    procedure ChkSHowPrnDlgClick(Sender: TObject);
    procedure MnuUnLockAllClick(Sender: TObject);
    procedure mnuAddSCMClick(Sender: TObject);
    procedure cxChkDayClick(Sender: TObject);
    procedure View2ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View2ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cdsSCMAfterClose(DataSet: TDataSet);
    procedure reOpenScmTimerTimer(Sender: TObject);
    procedure edtPanelHide(Sender: TObject);
    procedure PrnPanelHide(Sender: TObject);
    procedure MnuChangeMbslClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BtnSMLogClick(Sender: TObject);
    procedure mnuAutoFreshClick(Sender: TObject);
    procedure mnudelScmClick(Sender: TObject);
  private
    { Private declarations }
    CtrlIsDown:Boolean;  //CTRL是否按下
    DisOpencdsSCM:Boolean;    //禁止打开关联生产码数据
    MustFreshData:Boolean;   //须重新刷新数据
    FOldCond:string;
    AllowOpenData:Boolean;    //允许打开数据
    TopSelKey:string;  //显示查询多少比例的数据
    LastLogMaxID:Integer;  //上次打开的日志最大ID号
    TimeSpcSecond:Integer;  //每隔几秒刷新数据
    LastColumnFlds:string;   //上次的生产码字段列表
    SCMInterval:Cardinal;    //生产码刷新间隔秒

    LastreOpenScmTimerEnable:Boolean;
    LastOpenLogTimerEnable:Boolean;

    procedure InitDDH;    //初始一下历史订单号

    function ChecAndAutoMakeSCM():Boolean; //检查选择的记录是否允许打印
    function GetSelIDs():string;  //返回选择的ID列表
    procedure DesignSCMRpt;  //设计生产码模板
    procedure PrintSCMBar(allIDs:string;bhMin,bhMax:Integer);  //打印生产码
    procedure UpdatePrintInfo(sID:string;bhMin,bhMax:Integer);  //更新打印任务信息
    procedure reFreshData; //重新刷新数据
    procedure MaintainBlankProductionQuantity(Cond:string);   //维护"生产数量"字段是空白的或小于订单数量的生产明细数据
    procedure OpencdsSCM(sUUID:string='');    //打开cdsSCM的生产码数据
    procedure reOpenScmData;  //重新打开生产码数据
    procedure UpdateBGSLBySCM(SCM,gxMC:string;vSL,ItmIdx:Integer;scMan:string='');   //根据生产码更新报工数量
    procedure FreshSCMColumn;  //刷新生产码的列
    procedure ShowEdtPanel;  //显示产量编辑面板
    procedure ShowSCMEdtLog;  //显示生产码的修改日志
    procedure OpenLogData;    //打开扫码日志数据
    function GetView1RowFldValue(SelRowIdx:Integer;FldName:string):string;    //获取选择行的字段对应值
    procedure CheckBHisOK(sUUID:string);    //检查生产码的编号是否有序并正确,否则修正
  public
    { Public declarations }
    CurItem:string;  //View1当前聚焦的字段
    View2Item:string;  //View2当前聚焦的字段
    CurBindSCM:string; //当前绑定的生产码
    CurBindLDuuid:string;  //当前绑定的LDuuid
    SelIDs:string;   //当前选择的ID列表
    procedure OpenData;  //打开数据
  end;

var
  FrmCtdTask: TFrmCtdTask;

function GetMaxSCM12(sLeft:string=''):string;  //获取生产表的生产码的前12位的最大码
function GetNextSCM13(sLeft:string='';AutoAdd:Boolean=False):string;  //获取生产表的下一个生产码的完整13位

function AutoMakeSCM(LDuuid,LDID,DDH:string;BgBH:Integer;ddSL,scSL:Double;mbSL,BGs,TMs:Integer;MsgPnl:TAutoPanel;mType:Integer;scGX:string):Integer; overload;  //自动生成生产码
function AutoMakeSCM(sRow:TcxCustomGridRow;MsgPnl:TAutoPanel;cdsSCM:TDataSet;mType:Integer):Integer; overload; //自动生成生产码
function AutoMakeSCM(dSet:TDataSet;MsgPnl:TAutoPanel;cdsSCM:TDataSet;mType:Integer):Integer; overload; //自动生成生产码

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH, PreviewForm, Ean13unit,CTD_AdjustSCSL,
  Gxgy_Define,Ctd_CJ_Scan,CTD_SM_Edt_SL,ImmKeybord, SCSM_Log;

{$R *.dfm}

function GetRowFldValue(sRow:TcxCustomGridRow;sFld:string):Variant;
var
  Kdx:Integer;
begin
  Result:=varNull;
  if sRow.GridView is TcxGridDBBandedTableView then begin
    Kdx:=TcxGridDBBandedTableView(sRow.GridView).GetItemIndex(sFld);
  end else
  if sRow.GridView is TcxGridDBTableView then begin
    Kdx:=TcxGridDBTableView(sRow.GridView).GetItemIndex(sFld);
  end else begin
    Kdx:=-1;
  end;

  if Kdx<>-1 then begin
    Result:=sRow.Values[Kdx];
  end;
end;


function GetMaxSCM12(sLeft:string):string;  //获取生产表的生产码的前12位的最大码
var
  QCP:TADOQuery;
  SCM,sNum:string;
  NumLen:Integer;
begin          //中国的「国家号码」为「690-699」范围
  if sLeft='' then begin
    sLeft:='69'+FormatDatetime('yy',Date);
  end else
  if Length(sLeft)<=2 then begin
    sLeft:=sLeft+FormatDatetime('yy',Date);
  end;
  numLen:=12-Length(sLeft);
  QCP:=CreateAdoQ();
  try
    QCP.SQL.Add('SELECT MAX(SUBSTRING(ISNULL(生产码,SPACE(0)),1,12)) as 生产码 FROM 生产_生产码表');
    QCP.SQL.Add('WHERE 生产码 LIKE '+AddYH(sLeft+'%'));
    QCP.Open;
    SCM:=GetSS(QCP,'生产码');
    if Length(SCM)>=Length(sLeft) then begin
      sNum:=Copy(SCM,Length(sLeft)+1,NumLen);
    end else begin
      sNum:='';
    end;
    if Length(sNum)<NumLen then begin
      sNum:=sNum+'111111111111';   //12个1
      sNum:=Copy(sNum,1,NumLen-1)+'0';
    end;
    SCM:=Copy(sLeft+sNum,1,12);
    Result:=SCM;
    QCP.Close;
  finally
    QCP.Free;
  end;
end;

function GetNextSCM13(sLeft:string='';AutoAdd:Boolean=False):string;  //获取生产表的下一个生产码的完整13位
var
  SCM,SCM12,sNum,Jym:string;
  NumLen:Integer;
  vNum:Int64;
begin
  if sLeft='' then begin
    sLeft:='69'+FormatDatetime('yy',Date);
  end;
  SCM12:=GetMaxSCM12(sLeft);  //获取生产表的流转码的前12位的最大码
  numLen:=12-Length(sLeft);
  sNum:=Copy(SCM12,Length(sLeft)+1,numLen);
  vNum:=StrToInt64Def(sNum,0);
  vNum:=vNum+1;
  SCM12:=Copy(sLeft+LeftWith0(vNum,NumLen),1,12);
  Jym := GetCode12Ean3JYM(SCM12);  //生成前12位数字的Ean13检验码
  SCM:=SCM12+Jym;    //13位
  if AutoAdd=True then begin
    //将生成的生产码注册至生产码表中,以避免重复
    DSQL.Clear;
    DSQL.Add('INSERT INTO 生产_生产码表 ');
    DSQL.Add('(生产码,申请人,申请日期,申请机器) ');
    DSQL.Add('VALUES (''#SCM#'',''#XM#'',GETDATE(),HOST_NAME()) ');

    DSQL.Text:=StringReplace(DSQL.Text,'#SCM#',SCM,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#XM#',PuserName,[rfReplaceAll]);

    RunSQL(DSQL);  //注册至生产码表中
  end;

  Result:=SCM;
end;


procedure DeleteDuoYuRec(QTM:TADOQuery;ddSL,scSL:Double;mbSL,BGs:Integer);  //删除多余的生产条码
var
  YeSL,BH:Integer;
begin
  while QTM.RecordCount>BGs do begin
    QTM.Last;
    QTM.Delete;
  end;
  YeSL:=Ceil(scSL); //生产数量
  BH:=0;
  QTM.First;          //编号,LDUUID,LDID,本包数量,每包数量,订单数量,包数
  while not QTM.Eof do begin
    Inc(BH);
    SampleData(QTM,'编号',BH);
    SampleData(QTM,'每包数量',mbSL);
    SampleData(QTM,'订单数量',ddSL);
    SampleData(QTM,'生产数量',scSL);
    SampleData(QTM,'包数',BGs);
    if YeSL>mbSL then begin
      SampleData(QTM,'本包数量',mbSL);
      YeSL:=YeSL-mbSL;
    end else begin
      SampleData(QTM,'本包数量',YeSL);
      YeSL:=0;
    end;
    QTM.Next;
  end;
  QTM.First;
end;

Function AutoMakeSCM(LDuuid,LDID,DDH:string;BgBH:Integer;ddSL,scSL:Double;mbSL,BGs,TMs:Integer;MsgPnl:TAutoPanel;mType:Integer;scGX:string):Integer;  //自动生成生产码
var
  QTM:TADOQuery;
  scM:string;
  sLeft,sTM,sNum,Jym:string;
  vNum:Int64;
  YeSL,BH,bbSL:Integer;
  Allow:Boolean;

  label redo;
begin         //mType:0默认; 1修改生产数量; 2修改每包数量
  if mbSL=0 then begin
    MessageError('错误:"每包数量"不能为0,请输入"每包数量"的值!');
    Result:=0;
    Exit;
  end;
  if BgBH<0 then BgBH:=0;
  QTM:=CreateAdoQ(ltOptimistic);
  try
    redo:;        //出错了从这里重新开始
    MsgPnl.ShowPnlCenter('正在自动生成生产码中,请稍候...');
    if QTM.Active then QTM.Close;
    QTM.SQL.Text:='SELECT * FROM 生产_生产码表 WHERE LDUUID='+addYH(LDuuid);
    QTM.SQL.Add('ORDER BY 编号');
    QTM.Open;
    yeSL:=Ceil(scSL); BH:=0;
    QTM.First;
    while not QTM.Eof do begin
      inc(BH);
      MsgPnl.ShowPnlCenter(Format('正在自动生成生产码中,请稍候... (%d)',[BH]));
      SampleData(QTM,'编号',BH);
      SampleData(QTM,'订单数量',ddSL);
      SampleData(QTM,'生产数量',scSL);
      if scGX>'' then SampleData(QTM,'生产工序',scGX);
      Allow:=True;
      if (GetBB(QTM,'打印')=True) and (bgBH=0) then begin
        Allow:=False;    //如果该生产码已经打印并且是从头开始更改的话,打印过的生产不允许修改每包数量
      end;
      if Allow and (BH>=BgBH) then begin   //mType=2表示需要修改每包数量
        SampleData(QTM,'每包数量',mbSL);
        if YeSL>=mbSL then begin
          SampleData(QTM,'本包数量',mbSL);
        end else begin
          SampleData(QTM,'本包数量',YeSL);
        end;
      end;
      bbSL:=GetII(QTM,'本包数量');
      if YeSL<=bbSL then begin
        SampleData(QTM,'本包数量',YeSL);
        YeSL:=0;
      end else begin
        yeSL:=yeSL-bbSL;
      end;
      if QTM.State in [dsInsert,dsEdit] then QTM.Post;
      QTM.Next;
    end;
    //删除"本包数量=0"的条码
//    QTM.First;
//    while not QTM.Eof do begin
//      bbSL:=GetII(QTM,'本包数量');
//      if bbSL<=0 then begin
//        QTM.Delete;
//        Continue;
//      end;
//      QTM.Next;
//    end;
    QTM.First;
    BH:=QTM.RecordCount;
    //以下处理多增加产量生成条码
    if yeSL>0 then begin
      sTM:=GetMaxSCM12();  //获取生产表的生产码的前12位的最大码
      sLeft:=Copy(sTM,1,3);
      sNum:=Copy(sTM,4,9);
      vNum:=StrToInt64Def(sNum,0);
      while YeSL>0 do begin
        vNum:=vNum+1;
        sTM:=sLeft+LeftWith0(vNum,9);
        Jym:=GetCode12Ean3JYM(sTM);  //生成前12位数字的Ean13检验码
        scM:=sTM+Jym;   //正式码
        Inc(BH);
        MsgPnl.ShowPnlCenter(Format('正在自动生成生产码中,请稍候... (%d)',[BH]));
        QTM.Append;          //编号,LDUUID,LDID,本包数量,每包数量,订单数量,包数 申请人,申请日期,申请机器
        SampleData(QTM,'LDUUID',LDuuid);
        SampleData(QTM,'LDID',LDID);
        SampleData(QTM,'订单号',DDH);
        SampleData(QTM,'生产码',SCM);
        SampleData(QTM,'申请人',PuserName);
        SampleData(QTM,'申请日期',Now,True);
        SampleData(QTM,'申请机器',GetComputerName);
        if scGX>'' then SampleData(QTM,'生产工序',scGX);

        SampleData(QTM,'编号',BH);
        SampleData(QTM,'每包数量',mbSL);
        SampleData(QTM,'订单数量',ddSL);
        SampleData(QTM,'生产数量',scSL);
        SampleData(QTM,'包数',BGs);
        if YeSL>mbSL then begin
          SampleData(QTM,'本包数量',mbSL);
          YeSL:=YeSL-mbSL;
        end else begin
          SampleData(QTM,'本包数量',YeSL);
          YeSL:=0;
        end;
        try
          QTM.Post;
        except on E: Exception do
          begin
            MessageError(E.Message);
          end;
        end;
      end;
    end;
    TMs:=QTM.RecordCount;
    //重新更新总包数
    DSQL.Text:=Format('UPDATE 生产_生产码表 SET 包数=%d WHERE LDID=%s',[TMs,LDID]);
    RunSQL(DSQL);
    Result:=TMs;
    QTM.Close;
  finally
    MsgPnl.HidePnl(500);
    QTM.Free;
  end;
end;

function AutoMakeSCM(sRow:TcxCustomGridRow;MsgPnl:TAutoPanel;cdsSCM:TDataSet;mType:Integer):Integer;  //自动生成生产码
var
  LDuuid,LDID,DDH,scGX:string;
  ddSL,scSL:Double;mbSL,BGs,TMs:Integer;
begin
  LDuuid:=toS(GetRowFldValue(sRow,'UUID'));
  LDID  :=toS(GetRowFldValue(sRow,'ID'));
  DDH   :=toS(GetRowFldValue(sRow,'订单号'));
  BGs   :=toI(GetRowFldValue(sRow,'BAGS'));
  TMs   :=toI(GetRowFldValue(sRow,'条码数'));
  mbSL  :=toI(GetRowFldValue(sRow,'每包数量'));
  ddSL  :=toF(GetRowFldValue(sRow,'数量'));
  scSL  :=toF(GetRowFldValue(sRow,'生产数量'));
  scGX  :=toS(GetRowFldValue(sRow,'生产工序'));
  if LDID='' then LDID:='0';
  Result:=AutoMakeSCM(LDuuid,LDID,DDH,0,ddSL,scSL,mbSL,BGs,TMs,MsgPnl,mType,scGX);
  if Assigned(cdsSCM) then begin
    cdsSCM.Close;
    cdsSCM.Open;
  end;
end;

function AutoMakeSCM(dSet:TDataSet;MsgPnl:TAutoPanel;cdsSCM:TDataSet;mType:Integer):Integer;  //自动生成生产码
var
  LDuuid,LDID,DDH,scGX:string;
  ddSL,scSL:Double;mbSL,BGs,TMs:Integer;
begin
  LDuuid:=GetSS(dSet,'UUID');      //   toS(GetRowFldValue(sRow,'UUID'));
  LDID  :=GetSS(dSet,'ID');        //  toS(GetRowFldValue(sRow,'ID'));
  DDH   :=GetSS(dSet,'订单号');
  BGs   :=GetII(dSet,'BAGS');      //    toI(GetRowFldValue(sRow,'BAGS'));
  TMs   :=GetII(dSet,'条码数');    //  toI(GetRowFldValue(sRow,'条码数'));
  mbSL  :=GetII(dSet,'每包数量');  //toI(GetRowFldValue(sRow,'每包数量'));
  ddSL  :=GetFF(dSet,'数量');      // toF(GetRowFldValue(sRow,'数量'));
  scSL  :=GetFF(dSet,'生产数量');  //toF(GetRowFldValue(sRow,'生产数量'));
  scGX  :=GetSS(dSet,'生产工序');
  if LDID='' then LDID:='0';
  Result:=AutoMakeSCM(LDuuid,LDID,DDH,0,ddSL,scSL,mbSL,BGs,TMs,MsgPnl,mType,scGX);
  if Assigned(cdsSCM) then begin
    cdsSCM.Close;
    cdsSCM.Open;
  end;
end;

{ TFrmDDHShzb }
procedure TFrmCtdTask.SMPrnBtnClick(Sender: TObject);
begin
  inherited;
  CtdCJPrnSCM(Self);  //裁剪打印生产码
end;

procedure TFrmCtdTask.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH:=SelDDH('');
  if DDH='' then Exit;
  BoxDDH.Text:=DDH;
  BtnSee.Click;
end;

procedure TFrmCtdTask.BoxDDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH:=VarToStr(DisplayValue);
  if DDH='' then Exit;
  BoxDDH.Text:=DDH;
  BtnSee.Click;
end;

procedure TFrmCtdTask.BoxManPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if BoxMan.Text=BoxMan.Hint then begin
    BoxMan.Style.Color:=clWindow;
  end else begin
    BoxMan.Style.Color:=clWebOrange;
  end;
end;

procedure TFrmCtdTask.BoxSCGXDblClick(Sender: TObject);
var
  sGX,DDH,vDDH:string;
  ApplyAll:Boolean;
  Mark:TBookmark;
  Cnt:Integer;
begin
  if HasRight('AllowAdjustPrdQty')=False then begin    //允许调整生产传递单生产数量
    MessageError('您没有"调整生产传递单生产数量"的权限,无法修改,请联系管理员!');
    Exit;
  end;
  if cdsMain.RecordCount=0 then Exit;
  ApplyAll:=False;
  sGx:=GetSS(cdsMain,'生产工序');
  sGx:=GetGXgyDefine(cdsMain,sGx,ApplyAll);   //获取工序工艺定义
  if sGx='' then Exit;
  if ApplyAll=False then begin
    SampleData(cdsMain,'生产工序',sGX);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end else begin  //应用于后续同一订单号
    MsgPnl.ShowPnlCenter('正在应用当前订单中...');
    Cnt:=0;
    Mark:=cdsMain.GetBookmark;
    DDH:=GetSS(cdsMain,'订单号');
    while not cdsMain.Eof do begin
      Inc(Cnt);
      vDDH:=GetSS(cdsMain,'订单号');
      MsgPnl.ShowPnlCenter(Format('正在应用当前订单中...(%s-%d).',[vDDH,Cnt]));
      if DDH<>vDDH then Break;
      SampleData(cdsMain,'生产工序',sGX);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
    if cdsMain.BookmarkValid(Mark) then cdsMain.GotoBookmark(Mark);
    MsgPnl.ShowPnlCenter('OK,应用修改已完成.');
    MsgPnl.HidePnl(2000);
  end;
end;

procedure TFrmCtdTask.BoxSCMDblClick(Sender: TObject);
begin
  inherited;
  BoxSCM.SelectAll;
end;

procedure TFrmCtdTask.BoxSCMEnter(Sender: TObject);
begin
  inherited;
  if BoxSCM.Tag=0 then begin
    BoxSCM.Tag:=1;
    SimulateRightShiftPress;   //模拟右SHIFT键
  end;
  BoxSCM.SelectAll;
end;

procedure TFrmCtdTask.BoxSCMKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (ssCtrl in Shift) and (Key in [Word('A'),Word('a')]) then begin
    BoxSCM.SelectAll;
  end;
end;

procedure TFrmCtdTask.BoxSCMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Scm:string;
begin
  inherited;
  Scm:=VarToStr(DisplayValue);
  if Scm='' then Exit;
  if (Pos('{',Scm)>0) and (Pos('}',Scm)>0) then begin
    BoxSCM.SelectAll;
    ClickTimer.Enabled:=True;
  end else
  if (Copy(Scm,1,2)='77') Or (Copy(Scm,1,2)='69') then begin
    BoxSCM.SelectAll;
    ClickTimer.Enabled:=True;
  end;
end;

procedure TFrmCtdTask.BoxYYEnter(Sender: TObject);
begin
  inherited;
  BoxYY.Style.Color:=clWhite;
end;

procedure TFrmCtdTask.BtnAdjustClick(Sender: TObject);
begin
  inherited;
  if HasRight('AllowAdjustPrdQty')=False then begin    //允许调整生产传递单生产数量
    MessageError('您没有"调整生产传递单生产数量"的权限,请联系管理员!');
    Exit;
  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('要调整传递单生产数量,请先选择一条记录!');
    Exit;
  end;
  AdjustSCSL(cdsMain,cdsSCM);   //调整传递单生产数量
end;

procedure TFrmCtdTask.btnCancel2Click(Sender: TObject);
begin
  inherited;
  edtPanel.Hide;
  DisOpencdsSCM:=False;
end;

procedure TFrmCtdTask.btnCancelClick(Sender: TObject);
begin
  inherited;
  PrnPanel.Hide;
  DisOpencdsSCM:=False;
end;

procedure TFrmCtdTask.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCtdTask.BtnExportClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  dlgSave1.InitialDir:=ExtractFilePath(ParamStr(0));
  dlgSave1.FileName := Format('%s-%s.xlsx', [Self.Caption, cxTab1.Tabs[cxTab1.TabIndex].Caption]);
  If dlgSave1.Execute = False Then Exit;
  sFile := dlgSave1.FileName;
  ExportGridToExcel(sFile, cxGrid1, True, True);
  MessageInformation('温馨提示：已导出至文件' + sFile);
end;

procedure TFrmCtdTask.BtnOKClick(Sender: TObject);
var
  mbSL,OldSL,NewSL,Idx,Kdx:Integer;
  SCGX,SCM,sGX,scMan,sYY,sBM:string;
  sSQL,sMsg:string;
begin
  inherited;
  mbSL :=StrToIntDef(GetSS(cdsSCM,'每包数量'),0);
  oldSL:=StrToIntDef(BoxOld.Text,0);
  NewSL:=StrToIntDef(BoxNew.Text,0);
  sYY:=Trim(BoxYY.Text);  //修改原因

  if NewSL>mbSL then begin
//    MessageError(Format('错误:新数量不允许超过本包数量(%d)',[mbSL]));
//    Exit;
  end;
  if (NewSL=OldSL) and (BoxMan.Hint=BoxMan.Text) then begin
    MessageError(Format('温馨提示:新数量(%d)与原数量(%d)相同,人员也相同,无需修改.',[NewSL,oldSL]));
    Exit;
  end;

  if sYY='' then begin
    MessageError('请输入修改原因,原因不能为空白.');
    BoxYY.Style.Color:=clRed;
    Exit;
  end;

  SCGX:=GetSS(cdsMain,'生产工序');
  SCGX:=StringReplace(SCGX,'->',';',[rfReplaceAll]);
  SetStrToList(SCGX,DList,';');
  SCM:=GetSS(cdsSCM,'生产码');
  if View2Item='本包数量' then begin
    SampleData(cdsSCM,'本包数量',NewSL,0);
    if cdsSCM.State in [dsInsert,dsEdit] then cdsSCM.Post;
    sMsg:=Format('%s于%s将%s从%d改为%d。原因:%s',[PUserName,Formatdatetime('m月d日hh:nn:ss',Now),View2Item,oldSL,NewSL,sYY]);
    sSQL:=Format('UPDATE 生产_生产码表 SET 本包数量=%d,修改日志=''%s''+CHAR(13)+ISNULL(CAST(修改日志 AS VARCHAR(500)),SPACE(0)) WHERE 生产码=''%s''',[newSL,sMsg,SCM]);
    RunSQL(sSQL);  //更新生产码修改日志
    UpdateBGSLBySCM(SCM,'所有工序',NewSL,0);   //根据生产码更新报工数量
    for Idx:=0 to DList.Count-1 do begin
      sGX:=DList.Strings[Idx];
      if GetFF(cdsSCM,sGX)>0 then SampleData(cdsSCM,sGX,NewSL,0);
      if cdsSCM.State in [dsInsert,dsEdit] then cdsSCM.Post;
    end;
  end else begin
    scMan:=BoxMan.Text;
    if BoxMan.Hint=BoxMan.Text then begin
      scMan:='';   //当scMan为空时,不会更新生产人员
    end;
    sGX:=View2Item;
    SampleData(cdsSCM,sGX,NewSL,0);
    if cdsSCM.State in [dsInsert,dsEdit] then cdsSCM.Post;

    sMsg:=Format('%s于%s将',[PUserName,Formatdatetime('m月d日hh:nn:ss',Now)]);
    if OldSL<>NewSL then begin
      sMsg:=sMsg+Format('%s从%d改为%d。',[View2Item,oldSL,NewSL]);
    end;
    if BoxMan.Hint<>BoxMan.Text then begin
      sMsg:=StringReplace(sMsg,'。',',',[rfReplaceAll]);
      sMsg:=sMsg+Format('生产人员从%s改为%s。',[BoxMan.Hint,BoxMan.Text]);
      
      if TblExistFld('生产_生产码表',sGx)=True then begin
        sSQL:=Format('UPDATE 生产_生产码表 SET %s=''%s'' WHERE 生产码=''%s''',[sGx,BoxMan.Text,SCM]);
        RunSQL(sSQL);  //更新生产码修改日志
      end else begin
        sBM:=GetFldValue('F_员工码表','所属部门','工序='+addYH(sGX)+' and 员工姓名='+addYH(BoxMan.Text));
        if TblExistFld('生产_生产码表',sBM)=True then begin
          sSQL:=Format('UPDATE 生产_生产码表 SET %s=''%s'' WHERE 生产码=''%s''',[sBM,BoxMan.Text,SCM]);
          RunSQL(sSQL);  //更新生产码修改日志
        end;
      end;
    end;
    sMsg:=sMsg+Format('原因:%s',[sYY]);
    sSQL:=Format('UPDATE 生产_生产码表 SET 本包数量=%d,修改日志=''%s''+CHAR(13)+ISNULL(CAST(修改日志 AS VARCHAR(500)),SPACE(0)) WHERE 生产码=''%s''',[newSL,sMsg,SCM]);
    RunSQL(sSQL);  //更新生产码修改日志

    UpdateBGSLBySCM(SCM,sGX,NewSL,0,scMan);   //根据生产码更新报工数量
    Kdx:=DList.IndexOf(sGX);
    if (Kdx<>-1) and (NewSL<>OldSL) then begin
      for Idx:=Kdx+1 to DList.Count-1 do begin
        sGX:=DList.Strings[Idx];
        if GetFF(cdsSCM,sGX)>NewSL then begin
          SampleData(cdsSCM,sGX,NewSL,0);
          if cdsSCM.State in [dsInsert,dsEdit] then cdsSCM.Post;
        end;
        UpdateBGSLBySCM(SCM,sGX,NewSL,Idx-Kdx);   //根据生产码更新报工数量
      end;
    end;
  end;
  edtPanel.Hide;
  MsgPnl.ShowPnlCenter('OK，数据已更改成功。');
  ShowSCMEdtLog;  //显示生产码的修改日志
  MsgPnl.HidePnl(800);
  DisOpencdsSCM:=False;
end;

procedure TFrmCtdTask.BtnPrnBarClick(Sender: TObject);
var
  sGX,sID,AllIDs,Cond,DDH,vDDH,scGX,sMbSL:string;
  Idx,cnt0:Integer;
  ApplyAll,HasErr:Boolean;
  Mark:TBookmark;
  ChkSCGX:Boolean;  //是否检查生产工序是否配置
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('要打印生产码,请先选择一条记录!');
    Exit;
  end;
  if Pos('ZTEX',DefaDataBase)>0 then begin
    ChkSCGX:=Get_Prop('必须检查生产工序是否配置','否')='是';
  end else begin
    ChkSCGX:=Get_Prop('必须检查生产工序是否配置','是')='是';
  end;

  ChkSHowPrnDlg.Checked:=Get_Prop('打印前显示打印对话框-'+GetComputerName,'否')='是';

  DisOpencdsSCM:=True;  //禁止
  try
    hasErr:=False;

    sGx:=GetSS(cdsMain,'生产工序');
    if (sGx='') and (ChkSCGX=True) then begin
      sGx:=GetGXgyDefine(cdsMain,sGx,ApplyAll);   //获取工序工艺定义
      if sGx='' then begin
        MessageError('要打印生产码,不允许工序工艺为空,请先选择至少一个工序!');
        HasErr:=True;
      end else begin
        if ApplyAll=False then begin
          SampleData(cdsMain,'生产工序',sGX);
          if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
        end else begin  //应用于后续同一订单号
          Mark:=cdsMain.GetBookmark;
          DDH:=GetSS(cdsMain,'订单号');
          while not cdsMain.Eof do begin
            vDDH:=GetSS(cdsMain,'订单号');
            if DDH<>vDDH then Break;
            SampleData(cdsMain,'生产工序',sGX);
            if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
            cdsMain.Next;
          end;
          if cdsMain.BookmarkValid(Mark) then cdsMain.GotoBookmark(Mark);
        end;
      end;
    end;

    AllIDs:='';
    if HasErr=False then begin
      for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
        sID:=GetView1RowFldValue(Idx,'ID');   //获取选择行的字段对应值
        scGX:=GetView1RowFldValue(Idx,'生产工序');
        sMbSL:=GetView1RowFldValue(Idx,'每包数量');
        if sID='' then sID:='0';
        if AllIDs>'' then AllIDs:=AllIDs+',';
        AllIDs:=AllIDs+sID;

        if (scGX='') and (ChkSCGX=True) then begin
          if (GetSS(cdsMain,'生产工序')='') and (ChkSCGX=True) then begin
            AllIDs:='';
            MessageError(Format('错误:第 %d 行没有配置生产工序,禁止打印!',[Idx+1]));
            Break;
          end;
        end;
        if StrToIntDef(sMbSL,0)=0 then begin
          AllIDs:='';
          MessageError(Format('错误:第 %d 行每包数量为0,禁止打印!',[Idx+1]));
          Break;
        end;
      end;
    end;
    if (AllIDs>'') and (HasErr=False) then begin
      PrnPanel.Hint:=AllIDs;  //记忆
      Cond:=Format('LDID IN (%s) AND ISNULL(打印,0)=0',[AllIDs]);
      cnt0:=GetRecCount('生产_生产码表','生产码',Cond);  //可打印条码个数
      LblTMS.Caption:=Format('本次共有 %d 个条码.',[cnt0]);

      BoxMin.Text:='1';
      BoxMax.Text:=IntToStr(cnt0);
      PrnPanel.Left:=(ClientWidth-PrnPanel.Width) div 2;
      PrnPanel.Top:=(ClientHeight-PrnPanel.Height) div 3;
      PrnPanel.Visible:=True;
      PrnPanel.BringToFront;
    end;
  finally
    DisOpencdsSCM:=False;
  end;
end;

procedure TFrmCtdTask.BtnPrnClick(Sender: TObject);
var
  allIDs:string;
  bhMin,bhMax:Integer;
begin
  inherited;
  allIDs:=PrnPanel.Hint;
  bhMin:=StrToIntDef(BoxMin.Text,0);
  bhMax:=StrToIntDef(BoxMax.Text,0);
  if bhMax<bhMin then begin
    MessageError('起始号必须小于结束号.');
    Exit;
  end;

  AddPrnTask('生产码打印人','');     
  AddPrnTask('打印生产码ID',allIDs);
  AddPrnTask('打印生产码Min',inttostr(bhMin));
  AddPrnTask('打印生产码Max',inttostr(bhMax));

  if CtrlIsDown then begin
    DesignSCMRpt; //设计生产码模板
    Exit;
  end;

  PrintSCMBar(allIDs,bhMin,bhMax);  //打印生产码

  chkReView.Checked:=False;

  OpencdsSCM(); //打开关联的生产码数据
  // reFreshData; //重新刷新数据
  DisOpencdsSCM:=False;
end;

procedure TFrmCtdTask.BtnSeeClick(Sender: TObject);
var
  DDH,SCM,LDuuid,sID:string;
begin
  inherited;          
  SCM:=Trim(BoxSCM.Text);
  if (SCM>'') and (Pos('{',SCM)>0) then begin
    Scm:=GetJSONKeyValue(BoxSCM.Text,'PPCODE');  //返回JSON中的生产码的值
    if Scm='' then Scm:=GetJSONKeyValue(Scm,'生产码');
    if SCM>'' then begin
      BoxSCM.Text:=SCM;
      BoxSCM.SelectAll;
    end;
  end;
  if (Copy(SCM,1,2)='77') and (Length(SCM)=13) then begin  //如果是ID码
    sID:=Copy(SCM,3,10);
    SCM:=GetFldValue('生产_生产码表','生产码','LDID='+IntToStr(StrtoIntDef(sID,0)));
  end;
  if SCM>'' then begin
    CurBindSCM:=SCM;
    LDuuid:=GetFldValue('生产_生产码表','LDUUID','生产码 LIKE '+addYH('%'+SCM+'%'));
    if LDuuid='' then MsgPnl.ShowPnlCenter('LDUUID 为空');
    DDH:=GetFldValue('生产_生产任务View','订单号','UUID='+addYH(LDuuid));
    CurBindLDuuid:=LDuuid;
    
    DisOpencdsSCM:=True;
    try
      if TopSelKey='' then TopSelKey:='TOP 200';
      cdsMain.Close;
      cdsMain.SQL.Clear;
      cdsMain.SQL.Add('SELECT '+TopSelKey+' * FROM 生产_生产任务View ');
      cdsMain.SQL.Add('WHERE 订单号='+AddYH(DDH));
      cdsMain.SQL.Add('ORDER BY 订单号,序号');
      cdsMain.Open;
      if cdsMain.Locate('UUID',LDuuid,[])=False then begin
        cdsMain.First;
      end;

      cdsSCM.Close;
      cdsSCM.SQL.Text:=Format('DBO.生产码报工情况 ''%s'' ',[LDuuid]);
      cdsSCM.Open;

    finally
      DisOpencdsSCM:=False;
    end;
  end else begin
    OpenData;
  end;
end;

procedure TFrmCtdTask.BtnSMLogClick(Sender: TObject);
begin
  inherited;
  OpenSCSMLog;   //打开生产扫码记录
end;

procedure TFrmCtdTask.cdsMainFetchProgress(DataSet: TCustomADODataSet; Progress,
  MaxProgress: Integer; var EventStatus: TEventStatus);
begin
  inherited;
  pBar.Position:=Progress;
  pBar.Update;
end;

procedure TFrmCtdTask.cdsSCMAfterClose(DataSet: TDataSet);
begin
  inherited;
  reOpenScmTimer.Enabled:=False;
end;

procedure TFrmCtdTask.cxChkAutoClick(Sender: TObject);
begin
  inherited;
  OpenLogTimer.Enabled:=TcxCheckBox(Sender).Checked;
end;

procedure TFrmCtdTask.cxChkDayClick(Sender: TObject);
begin
  inherited;
  OpenLogData;   //打开扫码日志数据
end;

procedure TFrmCtdTask.cxChk1Click(Sender: TObject);
var
  chk:TcxCheckBox;
  Txt,rTxt:string;
begin
  inherited;
  chk:=Sender as TcxCheckBox;
  Txt:=BoxYY.Text;
  if chk.Checked=True then begin
    if Pos(chk.Caption,Txt)=0 then begin
      if (Txt>'') and (RightStr(Txt,1)<>',') then
        Txt:=Txt+',';
      Txt:=Txt+Chk.Caption;
      BoxYY.Text:=Txt;
    end;
  end else begin
    rTxt:=','+chk.Caption;
    if Pos(rTxt,Txt)>0 then begin
      Txt:=StringReplace(Txt,rTxt,'',[rfReplaceAll]);
    end else begin
      rTxt:=chk.Caption;
      Txt:=StringReplace(Txt,rTxt,'',[rfReplaceAll]);
    end;
    if LeftStr(Txt,1)=',' then Delete(Txt,1,1);
    BoxYY.Text:=Txt;
  end;
end;

procedure TFrmCtdTask.cxTab1Change(Sender: TObject);
begin
  inherited;
  OpenData;  //切换标签时打开数据
end;

procedure TFrmCtdTask.cxTab1DblClick(Sender: TObject);
var
  Kdx:Integer;
begin
  inherited;
  Kdx:=cxTab1.TabIndex;
  if Kdx<=0 then Exit;
  cxTab1.Tabs.Delete(Kdx);
  cxTab1.TabIndex:=Kdx-1;
  OpenData;  //重新打开数据
end;

procedure TFrmCtdTask.FormActivate(Sender: TObject);
begin
  inherited;
  if LastreOpenScmTimerEnable=True then begin
    reOpenScmTimer.Enabled:=LastreOpenScmTimerEnable;
  end;
  if LastOpenLogTimerEnable=True then begin
    OpenLogTimer.Enabled:=LastOpenLogTimerEnable;
  end;
end;

procedure TFrmCtdTask.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmCtdTask.FormCreate(Sender: TObject);
begin
  inherited;
  TopSelKey:='TOP 200';  //默认
end;

procedure TFrmCtdTask.FormDeactivate(Sender: TObject);
begin
//  inherited;
  LastreOpenScmTimerEnable:=reOpenScmTimer.Enabled;
  LastOpenLogTimerEnable:=OpenLogTimer.Enabled;

  reOpenScmTimer.Enabled:=False;
  OpenLogTimer.Enabled:=False;
end;

procedure TFrmCtdTask.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  CtrlIsDown:=ssCtrl in Shift;    //CTRL是否按下
end;

procedure TFrmCtdTask.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  CtrlIsDown:=False;  //CTRL是否按下
end;

procedure TFrmCtdTask.FormShow(Sender: TObject);
var
  Clm:TcxGridDBBandedColumn;
begin
  inherited;
  cxDateEdit1.Date:=MonFirstDay(GoMonth(Date,-12));
  cxDateEdit2.Date:=Date;
  cxChkDay.Checked:=Pos('ZTEX',DefaDataBase)=0;
  
  Clm:=View1.GetColumnByFieldName('每包数量');
  if Assigned(Clm) then begin
    Clm.Options.Editing:=HasRight('AllowEditMGSL');  //允许修改生产排产的每包数量
    if Clm.Options.Editing=False then begin
      Clm.Styles.Content:=SvData.cxStyle1;
    end else begin
      Clm.Styles.Content:=SvData.cxStyle11;
    end;
  end;
  PnlBRight.Width:=PnlAGrp.Width;
end;

procedure TFrmCtdTask.InitDDH;  //初始一下历史订单号
var
  HisDDH:string;
begin
  HisDDH:=Get_Prop(Format('[%s]之生产任务订单号',[PuserName]),'');  //获取存储的历史订单号
  HisDDH:=StringReplace(HisDDH,'所有订单','',[]);
  BoxDDH.Text:=HisDDH;
end;

procedure TFrmCtdTask.LblscManClick(Sender: TObject);
begin
  inherited;
  BoxMan.Text:=BoxMan.Hint;
  BoxMan.Style.Color:=clWindow;
end;

procedure TFrmCtdTask.MaintainBlankProductionQuantity(Cond:string);   //维护"生产数量"字段是空白的或小于订单数量的生产明细数据
begin
//  DSQL.Clear;
//  DSQL.Add('UPDATE 生产_生产任务View ');
//  DSQL.Add('  SET 生产数量=数量 ');
//  DSQL.Add('WHERE (1=1) ');
//  DSQL.Add('  AND ISNULL(生产数量,0)<ISNULL(数量,0) ');
//  if Cond>'' then begin
//    DSQL.Add('  AND '+Cond);
//  end;
//  try
//    RunSQL(DSQL);
//  except
//    CopyTo(DSQL.Text);
//    MessageError('维护"生产数量"字段:'+DSQL.Text);
//  end;
end;


procedure TFrmCtdTask.MneTop200Click(Sender: TObject);
begin
  inherited;
  TopSelKey:=(Sender as TMenuItem).Hint;
  OpenData;  //重新打开数据
end;

procedure TFrmCtdTask.mnuAddSCMClick(Sender: TObject);
var
  sSL,LDUUID,DDH,Scm13:string;
  vSL,vBH,LDID,Cnt,scSL:Integer;
  QScm:TADOQuery;
begin
  inherited;
  LDUUID:=GetSS(cdsMain,'UUID');
  LDID:=GetII(cdsMain,'ID');
  DDH:=GetSS(cdsMain,'订单号');
  sSL:=GetSS(cdsSCM,'每包数量');
  Scm13:=GetNextSCM13();  //获取下一个生产码
  if InputQuery('新生产码','生产码',Scm13)=False then Exit;
  if InputQuery('新增一个生产码','本包数量',sSL)=False then Exit;
  vSL:=StrToIntDef(sSL,0);
  if vSL<=0 then begin
    MessageError('错误!请输入正确的数量!');
    Exit;
  end;

  QScm:=CreateAdoQ(ltOptimistic);
  QScm.SQL.Text:='SELECT * FROM 生产_生产码表 WHERE LDID='+inttostr(LDID);
  QScm.SQL.Add('ORDER BY 编号 ASC ');
  View2.BeginUpdate;
  try
    QScm.Open;
    QScm.Last;
    vBH:=GetII(QScm,'编号')+1;
    QScm.Append;
    SampleData(QScm,'生产码',Scm13);
    SampleData(QScm,'编号',vBH);
    SampleData(QScm,'LDUUID',LDUUID);
    SampleData(QScm,'LDID',LDID);
    SampleData(QScm,'本包数量',vSL);
    SampleData(QScm,'每包数量',cdsMain,'每包数量');
    SampleData(QScm,'订单数量',cdsMain,'数量');
    SampleData(QScm,'生产数量',cdsMain,'数量');
    SampleData(QScm,'包数',QScm.RecordCount);
    SampleData(QScm,'申请人',PuserName);
    SampleData(QScm,'申请日期',Now,True);
    SampleData(QScm,'申请机器',GetComputerName);
    QScm.Post;
    Cnt:=QScm.RecordCount;
    scSL:=0;
    QScm.First;
    while not QScm.Eof do begin
      scSL:=scSL+GetII(QScm,'本包数量');
      SampleData(QScm,'包数',Cnt);
      if QScm.State in [dsInsert,dsEdit] then QScm.Post;
      QScm.Next;
    end;
    QScm.Last;
    SampleData(cdsMain,'生产数量',scSL);
    SampleData(cdsMain,'BAGS',Cnt);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsSCM.Close;
    cdsSCM.Open;
    cdsSCM.Last;
  finally
    View2.EndUpdate;
  end;
  View2.DataController.GotoLast;
end;

procedure TFrmCtdTask.mnuAutoFreshClick(Sender: TObject);
begin
  inherited;
  reOpenScmTimer.Enabled:=not reOpenScmTimer.Enabled;
  LastreOpenScmTimerEnable:=reOpenScmTimer.Enabled;
  mnuAutoFresh.Checked:=reOpenScmTimer.Enabled;
end;

procedure TFrmCtdTask.MnuChangeMbslClick(Sender: TObject);
var
  sMbsl:string;
  BgBH:Integer;  //开始编号
  LDuuid,LDID,DDH,scGX:string;
  ddSL,scSL:Double;
  mbSL,BGs,TMs:Integer;
  label redo;
begin
  inherited;
  reOpenScmTimer.Enabled:=False;
  BgBH:=GetII(cdsSCM,'编号');
  sMbsl:=GetSS(cdsSCM,'每包数量');
  redo:
  if InputQuery('请输入新的每包数量','每包数量',sMbsl)=False then begin
    reOpenScmTimer.Enabled:=LastreOpenScmTimerEnable;
    Exit;
  end;
  mbSL:=StrToIntDef(sMbsl,0);
  if mbSL<=0 then goto redo;

  reOpenScmTimer.Enabled:=False;
  try
    LDuuid:=GetSS(cdsMain,'UUID');      //   toS(GetRowFldValue(sRow,'UUID'));
    LDID  :=GetSS(cdsMain,'ID');        //  toS(GetRowFldValue(sRow,'ID'));
    DDH   :=GetSS(cdsMain,'订单号');
    BGs   :=GetII(cdsMain,'BAGS');      //    toI(GetRowFldValue(sRow,'BAGS'));
    TMs   :=GetII(cdsMain,'条码数');    //  toI(GetRowFldValue(sRow,'条码数'));
    ddSL  :=GetFF(cdsMain,'数量');      // toF(GetRowFldValue(sRow,'数量'));
    scSL  :=GetFF(cdsMain,'生产数量');  //toF(GetRowFldValue(sRow,'生产数量'));
    scGX  :=GetSS(cdsMain,'生产工序'); 
    if LDID='' then LDID:='0';
    AutoMakeSCM(LDuuid,LDID,DDH,BgBH,ddSL,scSL,mbSL,BGs,TMs,MsgPnl,2,scGX);
    reOpenScmData;  //重新打开生产码数据
  finally
    reOpenScmTimer.Enabled:=LastreOpenScmTimerEnable;
  end;
end;

//procedure TFrmCtdTask.mnudelScmClick(Sender: TObject);
//var
//  Kdx,Idx,Cnt:Integer;
//  sID,allIDs:string;
//begin
//  inherited;
//  if View2.Controller.SelectedRowCount=0 then begin
//    MessageError('要删除,请先选择要删除的生产码.CTRL或SHIFT多选.');
//    Exit;
//  end;
//  Cnt:=View2.Controller.SelectedRowCount;
//  if MessageYesCancel(Format('确认要删除选择的 %d 个生产码吗?',[Cnt]))<>mrYes then Exit;
//  Kdx:=View2.GetItemIndex('SID');
//  if Kdx=-1 then raise Exception.Create('异常,表格没有"SID"列.');
//  allIDs:='';
//  for Idx:=0 to View2.Controller.SelectedRowCount-1 do begin
//    sID:=toS(View2.Controller.SelectedRows[Idx].Values[Kdx]);
//    if allIDs>'' then allIDs:=allIDs+',';
//    allIDs:=allIDs+sID;
//  end;
//  if allIDs='' then Exit;
//  DSQL.Text:=Format('DELETE FROM 生产_生产码表 WHERE ID IN (%s) ',[allIDs]);
//  try
//    RunSQL(DSQL);
//    View2.Controller.DeleteSelection;
//    MsgPnl.ShowPnlCenter('OK,已删除!',2000);
//  except on E: Exception do
//    CopyTo(DSQL.Text,E);
//  end;
//end;

procedure TFrmCtdTask.mnudelScmClick(Sender: TObject);
var
  Scm:string;
  Cnt:Integer;
begin
  if View2.Controller.SelectedRowCount>1 then begin
    MessageError('要删除生产码,仅允许一个一个地删除!,否则请联系系统管理员.');
    Exit;
  end;
  Scm:=GetSS(cdsSCM,'生产码');
  if Scm='' then begin
    MessageError('要删除,请先选择一行记录!');
    Exit;
  end;
  Cnt:=GetRecCount('生产传递单明细_生产','生产码','生产码='+addYH(Scm));
  if (Cnt>1) and (HasRight('AllowDelHasScanSCM')=False) then begin
    MessageError(Format('生产码"%s"已生产扫码 %d 次,您需要有权限才能删除!',[Scm,Cnt]));
    Exit;
  end;

  if MessageYesCancel(Format('确认要删除"%s"吗,该码已有效扫码 %d 次!',[Scm,Cnt]))<>mrYes then begin
    Exit;
  end;

  DSQL.Clear;
  DSQL.Add(Format('DELETE FROM 生产_生产码表 WHERE 生产码=''%s''; ',[Scm]));
  DSQL.Add(Format('DELETE FROM 生产传递单明细_生产 WHERE 生产码=''%s'' ',[Scm]));
  try
    RunSQL(DSQL);
    cdsSCM.Delete;
    MsgPnl.ShowPnlCenter('OK,已删除!',2000);
  except on E: Exception do
    CopyTo(DSQL.Text,E);
  end;
end;

procedure TFrmCtdTask.mnuEdtFldClick(Sender: TObject);
begin
  if HasRight('AllowAdjustPrdQty')=False then begin    //允许调整生产传递单生产数量
    MessageError('您没有"调整生产传递单生产数量"的权限,无法修改,请联系管理员!');
    Exit;
  end;
  if View2.Controller.SelectedRowCount=0 then Exit;

  if View2Item='' then Exit;
  if MyPos(View2Item,'编号,生产码,每包数量,订单数量,生产数量,打印,打印次数,LDUUID,LDID,SID')>0 then Exit;

  DisOpencdsSCM:=True;
  ShowEdtPanel;  //显示产量编辑面板
end;

procedure TFrmCtdTask.MnuFreshClick(Sender: TObject);
begin
  inherited;
  OpencdsSCM();  //打开cdsSCM的生产码数据
end;

procedure TFrmCtdTask.MnuUnLockAllClick(Sender: TObject);
begin
  inherited;
  if HasRight('AllowunLockSCPrn')=False then begin
    MessageError('您没有解锁生产排产的打印锁定的权限,请联系管理员.');
    Exit;
  end;
  View2.DataController.SelectAll;
  BtnunLock.Click;
end;

procedure TFrmCtdTask.FreshSCMColumn;    //刷新生产码的列
var
  Idx:Integer;
  sFld,ThisFlds:string;
  Clm:TcxGridDBBandedColumn;
begin      //LastColumnFlds
  if cdsSCM.Active=False then Exit;
  ThisFlds:='';
  for Idx:=0 to cdsSCM.FieldCount-1 do begin
    sFld:=cdsSCM.Fields[Idx].FieldName;
    if ThisFlds>'' then ThisFlds:=ThisFlds+',';
    ThisFlds:=ThisFlds+sFld;
  end;
  if SameText(ThisFlds,LastColumnFlds)=True then Exit;
  LastColumnFlds:=ThisFlds;   //记住本次字段列表
//  View2.BeginUpdate;
  try
    for Idx:=View2.ColumnCount-1 downto 0 do begin
      Clm:=View2.Columns[Idx];
      if Clm.Tag<>99 then Clm.Free;
    end;
    for Idx:=0 to cdsSCM.FieldCount-1 do begin
      sFld:=cdsSCM.Fields[Idx].FieldName;
      if MyPos(sFld,'LDUUID,LDID,ID,SID,订单数量,生产数量',',')>0 then Continue;
      Clm:=View2.GetColumnByFieldName(sFld);
      if Clm=nil then begin
        Clm:=View2.CreateColumnForFieldName(sFld,True);
        Clm.Position.BandIndex:=1;
        Clm.Options.Editing:=False;
      end;
    end;   
  finally
//    View2.EndUpdate;
  end;
  View2.LoadViewFromDB(SvData.ADOC,PuserName);
  View2.CreateDefaultFooter();
end;

procedure TFrmCtdTask.OpencdsSCM(sUUID: string);   //打开cdsSCM的生产码数据
var
  TranSQL:string;
begin
  if DisOpencdsSCM then Exit;  //禁止打开

  if cdsMain.Active=False then Exit;
  View2.BeginUpdate;
  try
    sUUID:=GetSS(cdsMain,'UUID');
    CheckBHisOK(sUUID);    //检查生产码的编号是否有序并正确,否则修正
    TranSQL:='DBO.生产码报工情况 '+addYH(sUUID);
    cdsSCM.SQL.Text:=TranSQL;
    try
      cdsSCM.Open;
      FreshSCMColumn;  //刷新生产码的列
      if cdsSCM.RecordCount>0 then begin
        ShowSCMEdtLog;   //显示生产码的修改日志
      end;
    except
      CopyTo(cdsSCM.SQL.Text);
      ShowADOCError(cdsSCM.SQL.Text);
    end;
  finally
    View2.EndUpdate;
  end;
end;

procedure TFrmCtdTask.reOpenScmData;  //重新打开生产码数据
var
  sSCM:string;
begin
  if DisOpencdsSCM then Exit;  //禁止打开
  sSCM:=GetSS(cdsSCM,'生产码');
  View2.BeginUpdate;
  try
    try
      cdsSCM.Close;
      cdsSCM.Open;
      if (sSCM>'') then begin
        if cdsSCM.Locate('生产码',sSCM,[])=False then begin
          cdsSCM.First;
        end;
      end;
      GrpSCMBox1.Caption:='关联的生产码   最新刷新:'+FormatDateTime('hh:nn:ss',Now) ;
    except
      CopyTo(cdsSCM.SQL.Text);
      ShowADOCError(cdsSCM.SQL.Text);
    end;
  finally
    View2.EndUpdate;
  end;
end;

procedure TFrmCtdTask.OpenData;  //打开数据
var
  DDH,Cond,sFmt:string;
  recCnt:Integer;
begin
  if AllowOpenData=False then Exit;

  DList.Text:='(1=1)';
  DDH:=Trim(BoxDDH.Text);
  if DDH>'' then begin
    if FldValueExist('生产传递单','订单号',DDH)=True then Begin
      DList.Add('AND 订单号='+AddYH(DDH));
    End else begin
      DDH:=StringReplace(DDH,'?','',[rfReplaceAll]);
      DList.Add('AND 订单号 LIKE '+addYH('%'+DDH+'%'));
    end;
  end else begin
    if YearOf(cxDateEdit1.Date)>1900 then begin
      DList.Add(' AND CONVERT(VARCHAR(8),日期,112)>='+addYH(cxDateEdit1.Date));
    end;
      if (YearOf(cxDateEdit2.Date)>1900) and (cxDateEdit2.Date<>Date) then begin
      DList.Add(' AND CONVERT(VARCHAR(8),日期,112)<='+addYH(cxDateEdit2.Date));
    end;
  end;
  Cond:=DList.Text;

  if cdsMain.Active and SameText(Cond,FOldCond) then Exit;  //如果是同一个历史查询条件,则略过

  if DDH='' then DDH:='所有订单';
  Set_Prop(Format('[%s]之生产任务订单号',[PuserName]),DDH);  //存储历史订单号

  //配置SQL
  if cdsMain.Active then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsMain.Close;
  end;

  MaintainBlankProductionQuantity(Cond);   //维护"生产数量"字段是空白的或小于订单数量的生产明细数据

  if TopSelKey='' then TopSelKey:='TOP 200';
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT '+TopSelKey+' * FROM 生产_生产任务View ');
  cdsMain.SQL.Add('WHERE '+Cond );
  cdsMain.SQL.Add('ORDER BY 日期 DESC,订单号,序号');

  //打开数据
  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter('正在打开数据,请稍候......');
    BtnSee.Enabled:=False;
    cxTab1.Enabled:=False;
    MsgPnl.ShowPnlCenter;
    try
      recCnt:=GetRecCount('生产_生产任务View','ID',Cond);
      cdsMain.Open;
      cdsMain.First;
      sFmt:=Format('共%d行',[recCnt]);
      sFmt:=StringReplace(sFmt,'0','θ',[rfReplaceAll]);
      View1.DataController.Summary.FooterSummaryItems.Items[0].Format:=sFmt;
      MsgPnl.ShowPnlCenter(Format('OK,获取数据成功,共 %d 行数据...',[cdsMain.RecordCount]));
    except
      MsgPnl.HidePnl();
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError;
    end;
  finally
    View1.EndUpdate;
    BtnSee.Enabled:=True;
    cxTab1.Enabled:=True;
    MsgPnl.HidePnl(300);
  end;
end;

procedure TFrmCtdTask.OpenLogData;   //打开扫码日志数据
var
  NowMaxID:Integer;
begin
  if (cxChkDay.Checked=True) and (cdsLog.Tag<>1) then begin
    cdsLog.Close;
    cdsLog.SQL.Clear;
    cdsLog.SQL.Add('SELECT SUBSTRING(CONVERT(varchar(19),ScanDate,120),6,14) as 扫码时间,SCM, ');
    cdsLog.SQL.Add('DealMsg AS 处理状态,EmpXM AS 扫码人,OrderNo AS 订单号,QRCode,ID FROM 生产_扫码已处理 ');
    cdsLog.SQL.Add('WHERE CONVERT(varchar(80),ScanDate,112)='+addYH(Date));
    cdsLog.SQL.Add('ORDER BY ID DESC ');
    cdsLog.Tag:=1;
  end else
  if (cxChkDay.Checked=False) and (cdsLog.Tag<>0) then begin
    cdsLog.Close;
    cdsLog.SQL.Clear;
    cdsLog.SQL.Add('SELECT TOP 200 SUBSTRING(CONVERT(varchar(19),ScanDate,120),6,14) as 扫码时间,SCM, ');
    cdsLog.SQL.Add('DealMsg AS 处理状态,EmpXM AS 扫码人,OrderNo AS 订单号,QRCode,ID FROM 生产_扫码已处理 ');
    cdsLog.SQL.Add('WHERE (1=1)');
    cdsLog.SQL.Add('ORDER BY ID DESC ');
    cdsLog.Tag:=0;
  end;

  if cdsLog.Active=False then begin
    View3.BeginUpdate;
    try
      cdsLog.Open;
      cdsLog.First;
      LastLogMaxID:=GetII(cdsLog,'ID'); //上次打开的日志最大ID号
    finally
      View3.EndUpdate;
    end;
  end else begin
    NowMaxID:=StrToIntDef(GetMaxValue('生产_扫码已处理','ID',''),0);
    if NowMaxID>LastLogMaxID then begin  //如果有新的ID号
      View3.BeginUpdate;
      try
        cdsLog.Close;
        cdsLog.Open;
        cdsLog.First;
        LastLogMaxID:=GetII(cdsLog,'ID'); //上次打开的日志最大ID号
      finally
        View3.EndUpdate;
      end;
    end;
  end;
end;

procedure TFrmCtdTask.OpenLogTimerTimer(Sender: TObject);
begin
  inherited;
  OpenLogTimer.Enabled:=cxChkAuto.Checked;
  if cxChkAuto.Style.Color<>clBlue then cxChkAuto.Style.Color:=clBlue
  else cxChkAuto.Style.Color:=clBlack;

  if TimeSpcSecond=0 then begin  //每隔几秒刷新数据
    TimeSpcSecond:=StrToIntDef(Get_Prop('每隔几秒刷新数据_'+PUserName,'3'),3);
  end;

  if OpenLogTimer.Tag=-1 then begin
    OpenLogTimer.Tag:=0;
    OpenLogData;    //打开扫码日志数据
    Exit;
  end;
  OpenLogTimer.Tag:=OpenLogTimer.Tag+integer(OpenLogTimer.Interval);
  if OpenLogTimer.Tag>(TimeSpcSecond*1000) then begin
    OpenLogTimer.Tag:=0;
    OpenLogData;    //打开扫码日志数据
  end;
end;

procedure TFrmCtdTask.OpenTimerTimer(Sender: TObject);
var
  YSClm,Clm:TcxGridDBBandedColumn;
begin
  inherited;
  SMPrnBtn.Visible:=Pos('ZTEX',DefaDataBase)>0;
  Clm:=View1.GetColumnByFieldName('裁剪尺寸');
  if (Clm<>nil) and (Pos('ZTEX',DefaDataBase)=0) then begin
    Clm.Visible:=True;
  end;
  
  SCMInterval:=Ceil(StrToFloatDef(Get_Prop(Format('生产刷新间隔-%s',[PuserName]),'2'),2)*1000);  //秒换算成毫秒
  if reOpenScmTimer.Enabled then begin
    GrpSCMBox1.Caption:=Format('关联的生产码   (刷新间隔-%d秒)',[CEIL(SCMInterval/1000)]);
  end else begin
    GrpSCMBox1.Caption:='关联的生产码';
  end;
  DisOpencdsSCM{禁止打开关联生产码数据}:=True;
  try
    OpenTimer.Enabled:=False;

    RunSQL('DBO.维护生产传递单明细UUID ');  //先维护一下"生产传递单明细UUID",如果UUID为空,则生成

    Self.ActiveControl:=BoxSCM;
    if BoxSCM.CanFocus then BoxSCM.SetFocus;
    
    BtnunLock.Enabled:=HasRight('AllowunLockSCPrn');    //允许解锁生产排产的打印锁定
    BtnAdjust.Enabled:=HasRight('AllowAdjustPrdQty');    //允许调整生产传递单生产数量

    View1.LoadViewFromDB(SvData.ADOC,PuserName);
    View3.LoadViewFromDB(SvData.ADOC,PuserName);

    InitDDH; //初始一下历史订单号
    AllowOpenData:=True;   //允许OPENData
    BtnSee.Click;

    YsClm:=View1.GetColumnByFieldName('颜色');
    if (cdsMain.FindField('大扣颜色')<>nil) and (YSClm<>nil) then begin
      Clm:=View1.ShowColumnForFieldName('大扣颜色');
      Clm.Position.BandIndex:=0;
      Clm.Position.ColIndex:=YSClm.Position.ColIndex+1;
    end;
    if (cdsMain.FindField('拼接颜色')<>nil) and (YSClm<>nil) then begin
      Clm:=View1.ShowColumnForFieldName('拼接颜色');
      Clm.Position.BandIndex:=0;
      Clm.Position.ColIndex:=YSClm.Position.ColIndex+1;
    end;
    if (cdsMain.FindField('面布颜色')<>nil) and (YSClm<>nil) then begin
      Clm:=View1.ShowColumnForFieldName('面布颜色');
      Clm.Position.BandIndex:=0;
      Clm.Position.ColIndex:=YSClm.Position.ColIndex+1;
    end;

    View1.CreateDefaultFooter();
  finally
    DisOpencdsSCM:=False;
    OpencdsSCM('');  //打开cdsSCM的生产码数据
  end;
end;

procedure TFrmCtdTask.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  DDH:string;
begin
  inherited;
  if View1.Controller.FocusedItemIndex=-1 then Exit;
  if CurItem='生产数量' then begin
    BtnAdjust.Click;
  end else
  if MyPos(CurItem,'订单号,日期,生产工厂,产品编号,中文名称,产品规格,颜色')>0 then begin
    DDH:=GetSS(cdsMain,'订单号');
    if DDH>'' then begin
      BoxDDH.Text:=DDH;
      BtnSee.Click;
    end;
  end;
end;

procedure TFrmCtdTask.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCtdTask.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx1,Kdx2:Integer;
  TMs,BGs,DYs:Double;
  UUID:string;
begin
  inherited;
  if MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'打印数',',')>0 then begin
    Kdx1:=View1.GetItemIndex('打印数');
    Kdx2:=View1.GetItemIndex('条码数');
    if (Kdx1<>-1) and (Kdx2<>-1) then begin
      DYs:=toF(AViewInfo.GridRecord.Values[Kdx1]);
      TMs:=toF(AViewInfo.GridRecord.Values[Kdx2]);
      if (DYs>0) and (DYs<TMs) then begin
        ACanvas.Brush.Color:=clWebLime;
      end else
      if (DYs>0) and (DYs>=TMs) then begin
        ACanvas.Brush.Color:=clWebOrangeRed;
      end;
      ACanvas.Font.Color:=clBlack;
    end;
  end else
  if MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'条码数,BAGS',',')>0 then begin
    Kdx1:=View1.GetItemIndex('条码数');
    Kdx2:=View1.GetItemIndex('BAGS');
    if (Kdx1<>-1) and (Kdx2<>-1) then begin
      TMs:=toF(AViewInfo.GridRecord.Values[Kdx1]);
      BGs:=toF(AViewInfo.GridRecord.Values[Kdx2]);
      if (TMs>0) and (TMs<>BGs) then begin
        ACanvas.Brush.Color:=clRed;
        ACanvas.Font.Color:=clBlack;
      end;
    end;
  end else
  if MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'生产数量',',')>0 then begin
    Kdx1:=View1.GetItemIndex('生产数量');
    Kdx2:=View1.GetItemIndex('数量');     //订单数量
    if (Kdx1<>-1) and (Kdx2<>-1) then begin
      TMs:=toF(AViewInfo.GridRecord.Values[Kdx1]);   //生产数量
      BGs:=toF(AViewInfo.GridRecord.Values[Kdx2]);   //订单数量
      if TMs<>BGs then begin
        ACanvas.Brush.Color:=clWebOrange;
        ACanvas.Font.Color:=clBlack;
      end;
    end;
  end;

  if MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'订单号,日期',',')>0 then begin
    Kdx1:=View1.GetItemIndex('UUID');
    UUID:=toS(AViewInfo.GridRecord.Values[Kdx1]);
    if UUID=CurBindLDuuid then begin
      ACanvas.Brush.Color:=clLime;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmCtdTask.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

procedure TFrmCtdTask.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Kdx:Integer;
  yDY:Boolean;
begin
  inherited;
  Kdx:=View1.GetItemIndex('打印');
  if (Kdx<>-1) then begin
    yDY:=toB(AItem.FocusedCellViewInfo.GridRecord.Values[Kdx]);
    if yDY=True then begin
      AAllow:=False;
    end;
  end;
end;

procedure TFrmCtdTask.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    CurItem:=AFocusedItem.DataBinding.FilterFieldName;
  end else begin
    CurItem:='';
  end;
end;

procedure TFrmCtdTask.View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if DisOpencdsSCM{禁止打开关联生产码数据} then Exit;
  if Assigned(AFocusedRecord)=False then Exit;
  PrnPanel.Hide;
  
  OpencdsSCM();  //打开cdsSCM的生产码数据
end;

procedure TFrmCtdTask.View1MBSHeaderClick(Sender: TObject);
var
  Fld,DDH,sMsg,vDDH:string;
  mbsl:Integer;
  mark:TBookmark;
begin
  inherited;
  if not (Sender is TcxGridDBBandedColumn) then Exit;
  DDH:=GetSS(cdsMain,'订单号');
  Fld:=TcxGridDBBandedColumn(Sender).DataBinding.FieldName;
  mbsl:=GetII(cdsMain,Fld);
  sMsg:=Format('确认要将订单号"%s"的产品的"%s"的批量修改为"%d"吗?',[DDH,Fld,mbsl]);
  if MessageYesCancel(sMsg)<>mrYes then Exit;
  mark:=cdsMain.GetBookmark;
  View1.BeginUpdate;
  try
    while not cdsMain.Eof do begin
      vDDH:=GetSS(cdsMain,'订单号');
      if vDDH<>DDH then Break;
      SampleData(cdsMain,Fld,mbsl);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
    if cdsMain.BookmarkValid(mark) then cdsMain.GotoBookmark(Mark);
    MsgPnl.ShowPnlCenter('OK,批量修改完成.');
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl(800);
  end;
end;

procedure TFrmCtdTask.View1MBSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  mbSL,oldMBSL:Integer;
begin
  inherited;
  oldMBSL:=GetII(cdsMain,'每包数量');
  mbSL:=toI(DisplayValue);
  SampleData(cdsMain,'每包数量',mbSL,0);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  if oldMBSL<>mbSL then begin
    AutoMakeSCM(cdsMain,MsgPnl,cdsSCM,2);  //自动生成生产码  2表示需要修改每包数量
  end;
end;

procedure TFrmCtdTask.UpdateBGSLBySCM(SCM,gxMC:string;vSL,ItmIdx:Integer;scMan:string='');   //根据生产码更新报工数量
var
  Qsc:TADOQuery;
  FgcMC,sGX,GxFld,LDuuid:string;
  GxList:TStrings;
  Idx:Integer;
  GXSL,GXSUM:string;
begin
  FgcMC:=gxMC;
  if (FgcMC='本包数量') OR (FgcMC='全部') OR (FgcMC='所有工序') then begin
    FgcMC:='';
  end;
  GxList:=TStringList.Create;
  Qsc:=CreateAdoQ(ltOptimistic);
  try
    Qsc.SQL.Add('SELECT * FROM 生产传递单明细_生产 ');
    Qsc.SQL.Add('WHERE 生产码='+addYH(SCM) );
    if FgcMC>'' then Qsc.SQL.Add('  AND 工序名称='+addYH(FgcMC));
    Qsc.SQL.Add('ORDER BY Edit_Date ');
    Qsc.Open;
    Qsc.First;
    LDuuid:=GetSS(Qsc,'LDUUID');
    while not Qsc.Eof do begin
      sGX:=GetSS(Qsc,'工序名称');
      GxFld:=sGx+'数';
      if GxList.IndexOf(GxFld)=-1 then GxList.Add(GxFld);
      if ItmIdx=0 then begin
        SampleData(Qsc,'报工数量',vSL);
        SampleData(Qsc,GxFld,vSL);
      end else begin
        if GetFF(Qsc,'报工数量')>vSL then begin
          SampleData(Qsc,'报工数量',vSL);
          SampleData(Qsc,GxFld,vSL);
        end;
      end;
      if (scMan>'') and (FgcMC>'') and (sGX=FgcMC) then begin
        SampleData(Qsc,'生产人员',scMan);
      end;
      if Qsc.State in [dsInsert,dsEdit] then Qsc.Post;
      Qsc.Next;
    end;
    Qsc.Close;

    //重新汇总报工数量至生产传递单明细
    if GxList.Count>0 then begin
      DSQL.Clear;
      DSQL.Add('UPDATE 生产传递单明细 ');
      DSQL.Add('  SET #GXSL# ');        //   热切数=B.热切数,电热丝数=B.电热丝数
      DSQL.Add('FROM 生产传递单明细 A, ');
      DSQL.Add('(SELECT LDUUID,#GXSUM# '); //SUM(ISNULL(热切数,0)) AS 热切数,SUM(ISNULL(电热丝数,0)) AS 电热丝数
      DSQL.Add(' FROM 生产传递单明细_生产 ');
      DSQL.Add(' WHERE LDUUID=''#LDUUID#'' ');
      DSQL.Add(' GROUP BY LDUUID) B ');
      DSQL.Add('WHERE A.UUID=''#LDUUID#'' ');
      DSQL.Add('  AND A.UUID=B.LDUUID ');

      GXSL:='';GXSUM:='';
      for Idx:=0 to GxList.Count-1 do begin
        GxFld:=GxList[Idx];
        if GXSL>''  then GXSL :=GXSL+',';
        if GXSUM>'' then GXSUM:=GXSUM+',';
        GXSL:=GXSL+Format('%s=B.%s',[GxFld,GxFld]);
        GXSUM:=GXSUM+Format('SUM(ISNULL(%s,0)) AS %s',[GxFld,GxFld]);
      end;

      DSQL.Text:=StringReplace(DSQL.Text,'#LDUUID#',LDuuid,[rfReplaceAll]);
      DSQL.Text:=StringReplace(DSQL.Text,'#GXSL#',GXSL,[rfReplaceAll]);
      DSQL.Text:=StringReplace(DSQL.Text,'#GXSUM#',GXSUM,[rfReplaceAll]);

      RunSQL(DSQL);  // 更新汇总数

    end;
    //更新生产码修改日志

  finally
    GxList.Free;
    Qsc.Free;
  end;
end;


procedure TFrmCtdTask.ShowEdtPanel;  //显示产量编辑面板
var
  OldSL,SCM,scMan,Cond:string;
begin
  BoxMan.Text:='';
  BoxMan.Hint:='';
  BoxMan.Style.Color:=clWindow;
  BoxMan.Visible:=False;
  LblscMan.Visible:=False;

  LblscMan.Visible:=View2Item<>'本包数量';
  BoxMan.Visible:=LblscMan.Visible;
  
  if View2Item<>'本包数量' then begin
    Cond:=Format('CHARINDEX(''%s'',工序)>0',[View2Item]);
    FreshComboBox(BoxMan,'F_车间员工表','员工姓名',Cond);
    SCM:=GetSS(cdsSCM,'生产码');
    Cond:=Format('生产码=''%s'' and 工序名称=''%s''',[SCM,View2Item]);
    scMan:=GetFldValue('生产传递单明细_生产','生产人员',Cond);
    BoxMan.Text:=scMan;
    BoxMan.Hint:=scMan;
  end;

  OldSL:=GetSS(cdsSCM,View2Item);
  LblCL.Caption:=Format('当前字段:%s',[View2Item]);
  LblCL.Left:=(edtPanel.Width-LblCL.Width) div 2;
  edtPanel.Caption:=Format('修改"%s"',[View2Item]);
  BoxOld.Text:=OldSL;
  BoxNew.Text:=OldSL;
  BoxYY.Text:='';
  cxChk1.Checked:=False;
  cxChk2.Checked:=False;
  cxChk3.Checked:=False;
  cxChk4.Checked:=False;
  cxChk5.Checked:=False;

  edtPanel.Top:=(ClientHeight-edtPanel.Height) div 3;
  edtPanel.Left:=cxGrid1.Width-edtPanel.Width;
  edtPanel.Visible:=True;
  edtPanel.BringToFront;
end;

procedure TFrmCtdTask.ShowSCMEdtLog;   //显示生产码的修改日志
var
  SCM,sLog:string;
begin
  if cdsSCM.Active=False then Exit;
  if cdsSCM.RecordCount=0 then Exit;

  try
    SCM:=GetSS(cdsSCM,'生产码');
    GrpEdtLog.Caption:=Format('[%s]修改日志',[SCM]);
    sLog:=GetFldValue('生产_生产码表','修改日志','生产码='+addYH(SCM));
    cxLogMemo.Text:=sLog;
  Except
  end;
end;

procedure TFrmCtdTask.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  cdsLog.Close;
  OpenLogData;   //打开扫码日志数据
end;

procedure TFrmCtdTask.View2CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  
  mnuEdtFld.Click;

end;

procedure TFrmCtdTask.View2ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View2.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCtdTask.View2ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View2.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCtdTask.View2CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx:Integer;
  SCM:string;
begin
  inherited;
  Kdx:=View2.GetItemIndex('生产码');
  if Kdx<>-1 then begin
    SCM:=toS(AViewInfo.GridRecord.Values[Kdx]);
    if SCM=CurBindSCM then begin
      ACanvas.Brush.Color:=clLime;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmCtdTask.View2FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    View2Item:=AFocusedItem.DataBinding.FilterFieldName;
    BoxOld.Text:=GetSS(cdsSCM,View2Item);
    BoxNew.Text:=BoxOld.Text;
    LblCL.Caption:=Format('当前字段:%s',[View2Item]);
    LblCL.Left:=(edtPanel.Width-LblCL.Width) div 2;
    edtPanel.Caption:=Format('修改"%s"',[View2Item]);
    BtnOK.Enabled:=MyPos(View2Item,'编号,生产码,每包数量,订单数量,生产数量,打印,LDUUID,LDID,SID')=0;

  end;
end;

procedure TFrmCtdTask.View2FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if Assigned(AFocusedRecord)=False then Exit;
  BoxOld.Text:=GetSS(cdsSCM,View2Item);
  BoxNew.Text:=BoxOld.Text;
  LblCL.Caption:=Format('当前字段:%s',[View2Item]);
  LblCL.Left:=(edtPanel.Width-LblCL.Width) div 2;
  edtPanel.Caption:=Format('修改"%s"',[View2Item]);
  BtnOK.Enabled:=MyPos(View2Item,'编号,生产码,每包数量,订单数量,生产数量,打印,LDUUID,LDID,SID')=0;

  ShowSCMEdtLog;  //显示生产码的修改日志
end;

procedure TFrmCtdTask.View3ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View3.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCtdTask.View3ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View3.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCtdTask.View3CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx:Integer;
  vStr:string;
begin
  if Assigned(AViewInfo)=False then Exit;
  if AViewInfo.GridRecord.Index=0 then begin
    ACanvas.Brush.Color:=clLime;
    ACanvas.Font.Color:=clBlue;
  end;
  if AViewInfo.Item.DataBinding.FilterFieldName='处理状态' then begin
    Kdx:=AViewInfo.Item.Index;
    vStr:=VarToStr(AViewInfo.GridRecord.Values[Kdx]);
    if (Pos('重复',vStr)>0) OR (Pos('无效',vStr)>0) then begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clWhite;
    end;
  end;
end;

procedure TFrmCtdTask.cdsMainCalcFields(DataSet: TDataSet);
var
  mbSL,BS:Integer;
  SL:Double;
begin
  inherited;  //BAGS
  mbSL:=GetII(DataSet,'每包数量');
  SL:=GetFF(DataSet,'生产数量');
  BS:=0;
  if mbSL<>0 then begin
    BS:=CEIL(SL/mbSL);
  end;
  DataSet.FieldByName('BAGS').AsInteger:=BS;
end;

function TFrmCtdTask.GetSelIDs():string;  //返回选择的ID列表
var
  IDs,ID:string;
  Idx,Kdx:Integer;
Begin
  Result:='';
  SelIDs:='';
  if View2.Controller.SelectedRowCount=0 then begin
    MessageError('要操作,View2请至少选择一条以上数据!');
    Exit;
  end;
  Kdx:=View2.GetItemIndex('SID');
  if Kdx=-1 then begin
    MessageError('表格View2未发现"SID"标识列!');
    Exit;
  end;
  IDs:='';
  for Idx:=0 to View2.Controller.SelectedRowCount-1 do begin
    ID:=VarToStr(View2.Controller.SelectedRows[Idx].Values[Kdx]);
    if ID='' then ID:='0';
    if IDs>'' then IDs:=IDs+',';
    IDs:=IDs+ID;
  end;
  SelIDs:=IDs;
  Result:=SelIDs;
End;


function TFrmCtdTask.GetView1RowFldValue(SelRowIdx: Integer; FldName: string): string;
var
  Rs:string;
  Kdx:Integer;
begin
  Result:='';
  if SelRowIdx>(View1.Controller.SelectedRowCount-1) then Exit; //超出选择行范围
  Kdx:=View1.GetItemIndex(FldName);
  if Kdx=-1 then Exit;
  Rs:=VarToStr(View1.Controller.SelectedRows[SelRowIdx].Values[Kdx]);
  Result:=Rs;
end;

procedure TFrmCtdTask.GrpSCMBox1DblClick(Sender: TObject);
var
  sTxt:string;
begin
  sTxt:=Get_Prop(Format('生产刷新间隔-%s',[PuserName]),'2');
  if inputQuery('生产码扫码情况刷新间隔','刷新间隔(秒)',sTxt)=False then Exit;
  Set_Prop(Format('生产刷新间隔-%s',[PuserName]),sTxt);
  SCMInterval:=Ceil(StrToFloatDef(sTxt,2)*1000);  //秒换算成毫秒
  GrpSCMBox1.Caption:=Format('关联的生产码   (刷新间隔-%d秒)',[CEIL(SCMInterval/1000)]);
end;

function TFrmCtdTask.ChecAndAutoMakeSCM():Boolean; //检查选择的记录是否允许打印,同时增加打印任务
var
  sRow:TcxCustomGridRow;
  ID,uuid,DDH:string;
  Idx:Integer;
  BGs:Integer;   //包数,条码数,每包数量
begin
  Result:=False;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('要操作,请至少选择一条以上数据!');
    Exit;
  end;

  MustFreshData:=False;   //须重新刷新数据
  MsgPnl.ShowPnlCenter('正在检查和自动生成生产码中,请稍候...');
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    sRow:=View1.Controller.SelectedRows[Idx];
    uuid:=toS(GetRowFldValue(sRow,'UUID'));
    ID  :=toS(GetRowFldValue(sRow,'ID'));
    DDH :=toS(GetRowFldValue(sRow,'订单号'));
    BGs :=toI(GetRowFldValue(sRow,'BAGS'));
    if ID='' then ID:='0';

    if BGs=0 then Continue;    //包数为0,每包数量可能未填写,将跳过打印!

//    if TMs<>Bgs then begin   //如果已生成的条码数小于包数
//      nTMs:=AutoMakeSCM(uuid,ID,DDH,0,ddSL,scSL,mbSL,BGs,TMs,MsgPnl,0);  //自动生成生产码
//      if nTMs<>TMs then begin
//        MustFreshData:=True;   //须重新刷新数据
//      end;
//    end;
  end;
  MsgPnl.HidePnl(100);
  Result:=True;
end;

procedure TFrmCtdTask.CheckBHisOK(sUUID: string);  //检查生产码的编号是否有序并正确,否则修正
var
  Qry:TADOQuery;
  CntA,CntB,MaxC:Integer;
begin
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Add('SELECT COUNT(DISTINCT 编号) AS CntA,COUNT(编号) AS CntB,MAX(编号) As MaxC FROM 生产_生产码表 ');
    Qry.SQL.Add('WHERE LDUUID='+addYH(sUUID));
    Qry.Open;
    CntA:=GetII(Qry,'CntA');
    CntB:=GetII(Qry,'CntB');
    MaxC:=GetII(Qry,'MaxC');
    if (CntA<>CntB) Or (CntA<>MaxC) then begin  //编号有问题,需要重新维护 
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT 生产码,编号,ID FROM 生产_生产码表 ');
      Qry.SQL.Add('WHERE LDUUID='+addYH(sUUID));
      Qry.SQL.Add('ORDER BY 生产码 ');
      Qry.Open;
      Qry.First;
      CntA:=0;
      while not Qry.Eof do begin
        CntA:=CntA+1;
        SampleData(Qry,'编号',CntA);
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
        Qry.Next;
      end;
      Qry.Close;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCtdTask.ChkSHowPrnDlgClick(Sender: TObject);
begin
  inherited;
  Set_Prop('打印前显示打印对话框-'+GetComputerName,IIF(ChkSHowPrnDlg.Checked,'是','否'));
end;

procedure TFrmCtdTask.ClickTimerTimer(Sender: TObject);
begin
  inherited;
  ClickTimer.Enabled:=False;
  if BtnSee.Enabled then BtnSee.Click;
  if BoxSCM.CanFocus then BoxSCM.SetFocus;
end;

procedure TFrmCtdTask.DesignSCMRpt;   //设计生产码模板
var
  sRpt,sDir:string;
begin
  sDir:=ExtractFilePath(ParamStr(0))+'Report\';
  sRpt:=sDir+IIF(cxRb1.Checked,'生产码单','生产码单B');
  if CurSrvArea='柬埔寨' then sRpt:=sRpt+'-'+CurSrvArea;
  sRpt:=sRpt+'.rmf';
  if FileExists(sRpt)=True then begin
    RMReport1.LoadFromFile(sRpt);
  end;
  RMReport1.DesignReport;
end;

procedure TFrmCtdTask.edtPanelHide(Sender: TObject);
begin
  inherited;
  DisOpencdsSCM:=False;
end;

procedure TFrmCtdTask.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  MneTop200.Checked:=TopSelKey='TOP 200';
  MneTop10.Checked:=TopSelKey='TOP 10 PERCENT';
  MneTop50.Checked:=TopSelKey='TOP 50 PERCENT';
  MneTop100.Checked:=TopSelKey='TOP 100 PERCENT';
end;

procedure TFrmCtdTask.PopupMenu2Popup(Sender: TObject);
var
  sBH:string;
begin
  inherited;
  sBH:=GetSS(cdsSCM,'编号');
  MnuChangeMbsl.Caption:=Format('从编号"%s"开始修改每包数量为xxx',[sBH]);
  mnuEdtFld.Caption:=Format('编辑"%s"',[View2Item]);
  mnuEdtFld.Enabled:=HasRight('AllowAdjustPrdQty');
  mnuAddSCM.Enabled:=HasRight('AllowAdjustPrdQty');
  mnuAutoFresh.Caption:=Format('每隔 %d 秒自动刷新生产码数据',[Ceil(SCMInterval/1000)]);
  mnuAutoFresh.Checked:=reOpenScmTimer.Enabled;
end;

procedure TFrmCtdTask.PrintSCMBar(allIDs:string;bhMin,bhMax:Integer);  //打印生产码
var
  sRpt,sDir:string;
begin
  if ChecAndAutoMakeSCM()=False then Exit;

  sDir:=ExtractFilePath(ParamStr(0))+'Report\';
  sRpt:=sDir+IIF(cxRb1.Checked,'生产码单','生产码单B');
  if CurSrvArea='柬埔寨' then sRpt:=sRpt+'-'+CurSrvArea;
  sRpt:=sRpt+'.rmf';

  if FileExists(sRpt)=False then begin
    MessageError(Format('文件不存在!%s',[sRpt]));
    RMReport1.DesignReport;
    Exit;
  end;
  RMReport1.LoadFromFile(sRpt);
  RMReport1.ShowPrintDialog:=ChkSHowPrnDlg.Checked;  //是否显示打印对话框
//  RMReport1.PrepareReport;
  if chkReView.Checked=False then begin
    if RMReport1.PrintReport()=True then begin
      UpdatePrintInfo(allIDs,bhMin,bhMax);  //更新打印任务信息
    end;
  end else begin
    RMReport1.ShowReport;
  end;
end;

procedure TFrmCtdTask.PrnPanelHide(Sender: TObject);
begin
  inherited;
  DisOpencdsSCM:=False;
end;

procedure TFrmCtdTask.reFreshData;  //重新刷新数据
var
  oldID:string;
begin
  oldID:=GetSS(cdsMain,'ID');
  View1.BeginUpdate;
  try
    cdsMain.Close;
    cdsMain.Open;
    if cdsMain.Locate('ID',oldID,[])=False then cdsMain.First;
    OpencdsSCM(); //打开关联的生产码数据
    MustFreshData:=False;   //须重新刷新数据
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCtdTask.reOpenScmTimerTimer(Sender: TObject);
begin
  inherited;
  reOpenScmTimer.Tag:=reOpenScmTimer.Tag+reOpenScmTimer.Interval;
  if reOpenScmTimer.Tag>SCMInterval then begin
    reOpenScmTimer.Tag:=-1;
    reOpenScmData;  //重新打开生产码数据
  end;
end;

procedure TFrmCtdTask.UpdatePrintInfo(sID:string;bhMin,bhMax:Integer);    //更新打印任务信息
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ(ltOptimistic);
  try
    MsgPnl.ShowPnlCenter('正在更新打印任务信息,请稍候...');
    AddPrnTask('生产码打印人',PUserName);
    Qry.SQL.Text:='DBO.打印生产码 ';
    Qry.ExecSQL;
    MsgPnl.ShowPnlCenter('更新打印任务信息已完成.');
  finally
    MsgPnl.HidePnl(200);
    Qry.Free;
  end;
end;

procedure TFrmCtdTask.BtnunLockClick(Sender: TObject);
var
  IDs,LastSCM:string;
  Cnt:Integer;
begin
  inherited;
  if HasRight('AllowunLockSCPrn')=False then begin
    MessageError('您没有解锁生产排产的打印锁定的权限,请联系管理员.');
    Exit;
  end;
  Cnt:=View2.Controller.SelectedRowCount;
  if View2.Controller.SelectedRowCount=0 then begin
    MessageError('要解锁,请在右侧表格中选择要解锁的行记录,至少一行.');
    Exit;
  end;
  IDs:=GetSelIDs;
  if IDs='' then Exit;

  if MessageYesCancel(Format('确认要解锁您选择的 %d 条记录吗?',[Cnt]),MbYes)<>mrYes Then Exit;

  IDs:=Format('(%s)',[IDs]);
  View2.BeginUpdate;
  try
    SetStrToList(IDs,DList,',');
    MsgPnl.ShowPnlCenter('正在解锁中,请稍候...');

    DSQL.Clear;
    DSQL.Add('UPDATE 生产_生产码表 SET 打印=0,打印人='+addYH(PuserName+'-解锁'));
    DSQL.Add('WHERE ID IN '+IDs);

    RunSQL(DSQL);

    if cdsSCM.Active then begin
      LastSCM:=GetSS(cdsSCM,'生产码');
      cdsSCM.Close;
      cdsSCM.Open;
      if cdsSCM.Locate('生产码',lastSCM,[])=False then cdsSCM.First;
    end;

    MsgPnl.ShowPnlCenter('OK,解锁操作已经完成.');
  finally
    View2.EndUpdate;
    MsgPnl.HidePnl(3000);
  end;
end;

end.
