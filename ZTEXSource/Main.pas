Unit Main;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, BarMenus, StdActns, ActnList, BcDrawModule, BcRectUtilities,
  BcCustomDrawModule, ImgList, ComCtrls, jpeg, cxControls, cxContainer, cxEdit,
  cxImage, Just1_32, TB97Tlbr, TB97Ctls, TB97, AppEvnts, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, StdCtrls, ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, BleepInt, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Grids, DBGridEh, ExtCtrls, Math,
  ShellApi, DateUtils, siComp, siLngLnk, Pgt_Controls, PgtPanel, cxPC,
  TypePublic;

Type
  TFrmMain = Class(TForm)
    ImageList1: TImageList;
    CustomDrawMenu: TBcCustomDrawModule;
    ActionList1: TActionList;
    WindowTileHorizontal1: TWindowTileHorizontal;
    WindowTileVertical1: TWindowTileVertical;
    WindowMinimizeAll1: TWindowMinimizeAll;
    WindowArrange1: TWindowArrange;
    MainMenu1: TBcBarMainMenu;
    WinMenu: TMenuItem;
    VArrange1: TMenuItem;
    HArrange1: TMenuItem;
    PnZtMnu: TMenuItem;
    HtGlMnu: TMenuItem;
    BjGlMnu: TMenuItem;
    BjdLrMnu: TMenuItem;
    N3: TMenuItem;
    SpkGlMnu: TMenuItem;
    GwKhMnu: TMenuItem;
    GnKhMnu: TMenuItem;
    N7: TMenuItem;
    ExitMnu: TMenuItem;
    WxhtLrMnu: TMenuItem;
    N9: TMenuItem;
    YpKjMnu: TMenuItem;
    KjLrMnu: TMenuItem;
    KjCxMnu: TMenuItem;
    N11: TMenuItem;
    YpJxLrMnu: TMenuItem;
    YpJxCxMnu: TMenuItem;
    DzGlMnu: TMenuItem;
    NewDzMnu: TMenuItem;
    OpenDzMnu: TMenuItem;
    DyDzMnu: TMenuItem;
    N18: TMenuItem;
    DDCBMnu: TMenuItem;
    DzLockMnu: TMenuItem;
    XtCxMnu: TMenuItem;
    ZjlCxMnu: TMenuItem;
    BmJlCxMnu: TMenuItem;
    YwyCxMnu: TMenuItem;
    N23: TMenuItem;
    DxZxMnu: TMenuItem;
    N24: TMenuItem;
    TxrwMnu: TMenuItem;
    SysMnu: TMenuItem;
    GxttMnu: TMenuItem;
    N25: TMenuItem;
    YhyQxMnu: TMenuItem;
    XgMmMnu: TMenuItem;
    N26: TMenuItem;
    DmkGlMnu: TMenuItem;
    HlpMnu: TMenuItem;
    HlpConMnu: TMenuItem;
    ZxWjMnu: TMenuItem;
    N27: TMenuItem;
    LoadNewMnu: TMenuItem;
    N28: TMenuItem;
    AbtMnu: TMenuItem;
    WindowClose1: TWindowClose;
    WindowCascade1: TWindowCascade;
    CdPlMnu: TMenuItem;
    MinAllMnu: TMenuItem;
    StatusBar: TStatusBar;
    ReLoginMnu: TMenuItem;
    JustOne321: TJustOne32;
    Dock971: TDock97;
    Toolbar1: TToolbar97;
    BjdLrBtn: TToolbarButton97;
    BjdCxBtn: TToolbarButton97;
    NewBillBtn: TToolbarButton97;
    OpenBillBtn: TToolbarButton97;
    ToolbarSep971: TToolbarSep97;
    ToolbarSep972: TToolbarSep97;
    PrintBillBtn: TToolbarButton97;
    InDepotBtn: TToolbarButton97;
    ToolbarSep973: TToolbarSep97;
    NMHTBtn: TToolbarButton97;
    NMjlQSBtn: TToolbarButton97;
    DepotSearchBtn: TToolbarButton97;
    ToolbarButton971: TToolbarButton97;
    ToolbarSep976: TToolbarSep97;
    ToolbarSep977: TToolbarSep97;
    QuitBtn: TToolbarButton97;
    WxZGJLQSBtn: TToolbarButton97;
    QDWXHTBtn: TToolbarButton97;
    ToolbarButton973: TToolbarButton97;
    ToolbarSep974: TToolbarSep97;
    ToolbarButton972: TToolbarButton97;
    ToolbarButton974: TToolbarButton97;
    ToolbarButton975: TToolbarButton97;
    ToolbarSep975: TToolbarSep97;
    ApplicationEvents1: TApplicationEvents;
    Image1: TImage;
    imgBGPic: TImage;
    NetImg: TImage;
    SkMnu: TMenuItem;
    N4: TMenuItem;
    FkMnu: TMenuItem;
    YsZkCxMnu: TMenuItem;
    UpdRptMnu: TMenuItem;
    N12: TMenuItem;
    DailyMnu: TMenuItem;
    N13: TMenuItem;
    DataRtMnu: TMenuItem;
    N14: TMenuItem;
    N29: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    ImageList2: TImageList;
    PopupMenu1: TPopupMenu;
    QuitMnu: TMenuItem;
    BjdTimer1: TTimer;
    N34: TMenuItem;
    ListBjMnu: TMenuItem;
    N36: TMenuItem;
    N37: TMenuItem;
    QxMnu: TMenuItem;
    N35: TMenuItem;
    MyInfoMnu: TMenuItem;
    tbSign: TToolbarButton97;
    LockTimer: TTimer;
    N39: TMenuItem;
    YfQcmnu: TMenuItem;
    N41: TMenuItem;
    HtzfMnu: TMenuItem;
    GCXjdMnu: TMenuItem;
    N44: TMenuItem;
    HdzlMnu: TMenuItem;
    RegMnu: TMenuItem;
    N42: TMenuItem;
    N45: TMenuItem;
    gzltjMnu: TMenuItem;
    N20: TMenuItem;
    VerChkTimer: TTimer;
    bgtsCeMnu: TMenuItem;
    siLangLinked1: TsiLangLinked;
    MnuDDHSQ: TMenuItem;
    N22: TMenuItem;
    N6: TMenuItem;
    MnuHJDMx: TMenuItem;
    N33: TMenuItem;
    MycgBj_Mnu: TMenuItem;
    ProdMngMnu: TMenuItem;
    OrderTransferMnu: TMenuItem;
    FLJHMnu: TMenuItem;
    MLJHMnu: TMenuItem;
    CGJGHTMnu: TMenuItem;
    R1: TMenuItem;
    R2: TMenuItem;
    O1: TMenuItem;
    KCCXMnu: TMenuItem;
    EmpMnu: TMenuItem;
    CphxmxMnu: TMenuItem;
    N8: TMenuItem;
    DDYFMngMnu: TMenuItem;
    MsgPnl: TPgtPanel;
    N15: TMenuItem;
    N5: TMenuItem;
    cxTab1: TcxTabControl;
    ToolbarSep978: TToolbarSep97;
    U1: TMenuItem;
    tsQRDJMnu: TMenuItem;
    N16: TMenuItem;
    CashFlowMnu: TMenuItem;
    YhzHzbMnu: TMenuItem;
    SKRecMnu: TMenuItem;
    G1: TMenuItem;
    J1: TMenuItem;
    K1: TMenuItem;
    N2: TMenuItem;
    gzdMnu: TMenuItem;
    N19: TMenuItem;
    N21: TMenuItem;
    N32: TMenuItem;
    OthYFRecMnu: TMenuItem;
    NetPrtMnu: TMenuItem;
    W1: TMenuItem;
    changeDatemnu: TMenuItem;
    N43: TMenuItem;
    MnuN46: TMenuItem;
    MnuN47: TMenuItem;
    N46: TMenuItem;
    kccxnew: TMenuItem;
    DzddMnu: TMenuItem;
    N49: TMenuItem;
    MnuXPREC: TMenuItem;
    ExamTimer: TTimer;
    mnuxsckmng: TMenuItem;
    N1: TMenuItem;
    KHTrackMnu: TMenuItem;
    N48: TMenuItem;
    FPOutMnu: TMenuItem;
    N40: TMenuItem;
    DfsqMnu: TMenuItem;
    cgsqMnu: TMenuItem;
    bcpjyMnu: TMenuItem;
    mnuNewHJD: TMenuItem;
    MnuSCCLBG: TMenuItem;
    MnuScddGZD: TMenuItem;
    N51: TMenuItem;
    N52: TMenuItem;
    wwjgrkmnu: TMenuItem;
    wwjgckmnu: TMenuItem;
    thdmnu: TMenuItem;
    N50: TMenuItem;
    cjsjtjbMnu: TMenuItem;
    mnuMLJDB: TMenuItem;
    cgtclMnu: TMenuItem;
    yszkgnMnu: TMenuItem;
    N53: TMenuItem;
    FKSQDMnu: TMenuItem;
    N54: TMenuItem;
    CPRkdMnu: TMenuItem;
    N55: TMenuItem;
    CPCkdMnu: TMenuItem;
    N56: TMenuItem;
    BCPinMnu: TMenuItem;
    BCPoutMnu: TMenuItem;
    N59: TMenuItem;
    N57: TMenuItem;
    N58: TMenuItem;
    mnuDDreview: TMenuItem;
    TbMsg: TToolbarButton97;
    ToolbarSep979: TToolbarSep97;
    N60: TMenuItem;
    MnyGYSin: TMenuItem;
    N61: TMenuItem;
    Nkhkfgz: TMenuItem;
    mnucjkl: TMenuItem;
    tpgj1: TMenuItem;
    BankFlowMnu: TMenuItem;
    cltjbMnu: TMenuItem;
    wkplanMnu: TMenuItem;
    fhsqdMnu: TMenuItem;
    N62: TMenuItem;
    N38: TMenuItem;
    N47: TMenuItem;
    DfddMnu: TMenuItem;
    mnuBlSQB: TMenuItem;
    DhtzMnu: TMenuItem;
    csynMnu: TMenuItem;
    sxjfmnu: TMenuItem;
    N1688DF: TMenuItem;
    N63: TMenuItem;
    MnuYPKF: TMenuItem;
    JhddMnu: TMenuItem;
    H1RkHxHzb: TMenuItem;
    tmKccxMnu: TMenuItem;
    Mnukgchtzd: TMenuItem;
    N64: TMenuItem;
    mnuTmKCB: TMenuItem;
    mnuclbg: TMenuItem;
    MnuFHD: TMenuItem;
    N65: TMenuItem;
    mnuAMBSL: TMenuItem;
    DscpKcMnu: TMenuItem;
    N66: TMenuItem;
    mnuscTask: TMenuItem;
    TbFontSize: TToolbarButton97;
    MnuMaterialLib: TMenuItem;
    mnuSCSMRK: TMenuItem;
    MnuRckSM: TMenuItem;
    mnuPMC1: TMenuItem;
    mnuPMCchjh: TMenuItem;
    mnuPMCscjh: TMenuItem;
    mnuPMCZscjh: TMenuItem;
    mnuPMCcjzjh: TMenuItem;
    mnuPMFRjzjh: TMenuItem;
    N67: TMenuItem;
    mnuPMCKKzjh: TMenuItem;
    mnuPMCBZzjh: TMenuItem;
    N68: TMenuItem;
    mnuSMEdt: TMenuItem;
    mnuKCkwCX: TMenuItem;
    mnuSCSMLog: TMenuItem;
    mnuYWchd: TMenuItem;
    N69: TMenuItem;
    PMCmlyjh: TMenuItem;
    PmcFLyjh: TMenuItem;
    PMCmlgxWkJH: TMenuItem;
    PMCFlZjh: TMenuItem;
    mnuAMZ1: TMenuItem;
    N70: TMenuItem;
    MnuJCwkrjh: TMenuItem;
    N71: TMenuItem;
    N72: TMenuItem;
    MnuFhJH: TMenuItem;
    mnuSync: TMenuItem;
    N73: TMenuItem;
    mnuFJCHD: TMenuItem;
    mnuCBHSB: TMenuItem;
    N74: TMenuItem;
    mnumlcrkrpt: TMenuItem;
    AMZ1: TMenuItem;
    N10: TMenuItem;
    mnuPriceSQ: TMenuItem;
    KMN17: TMenuItem;
    Procedure CustomDrawMenuDrawMenuItem(Sender: TObject; AMenuItem: TMenuItem; ACanvas: TCanvas; ARect: TRect; State: TOwnerDrawState; ABarVisible: Boolean; Var DefaultDraw: Boolean);
    Procedure CustomDrawMenuMeasureMenuItem(Sender: TObject; AMenuItem: TMenuItem; ACanvas: TCanvas; Var Width, Height: Integer; ABarVisible: Boolean; Var DefaultMeasure: Boolean);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormCreate(Sender: TObject);
    Procedure QuitBtnClick(Sender: TObject);
    Procedure WxhtLrMnuClick(Sender: TObject);
    Procedure ApplicationEvents1Message(Var Msg: tagMSG; Var Handled: Boolean);
    Procedure SpkGlMnuClick(Sender: TObject);
    Procedure JlHxdMnuClick(Sender: TObject);
    Procedure DjHxdMnuClick(Sender: TObject);
    Procedure HxdThMnuClick(Sender: TObject);
    Procedure WjTsMnuClick(Sender: TObject);
    Procedure DjHxMnuClick(Sender: TObject);
    Procedure CxHxdMnuClick(Sender: TObject);
    Procedure YhyQxMnuClick(Sender: TObject);
    Procedure ToolbarButton971Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure ExitMnuClick(Sender: TObject);
    Procedure ReLoginMnuClick(Sender: TObject);
    Procedure GwKhMnuClick(Sender: TObject);
    Procedure GnKhMnuClick(Sender: TObject);
    Procedure NewDzMnuClick(Sender: TObject);
    Procedure OpenDzMnuClick(Sender: TObject);
    Procedure DyDzMnuClick(Sender: TObject);
    Procedure ZyJlMnuClick(Sender: TObject);
    Procedure GxttMnuClick(Sender: TObject);
    Procedure TdCyMnuClick(Sender: TObject);
    Procedure BjdLrMnuClick(Sender: TObject);
    Procedure NxHtLrMnuClick(Sender: TObject);
    Procedure KjLrMnuClick(Sender: TObject);
    Procedure KjCxMnuClick(Sender: TObject);
    Procedure MjhtMnuClick(Sender: TObject);
    Procedure DDCBMnuClick(Sender: TObject);
    Procedure ZjlCxMnuClick(Sender: TObject);
    Procedure BmJlCxMnuClick(Sender: TObject);
    Procedure YwyCxMnuClick(Sender: TObject);
    Procedure NetImgClick(Sender: TObject);
    Procedure YpJxLrMnuClick(Sender: TObject);
    Procedure YpJxCxMnuClick(Sender: TObject);
    Procedure WxhtQsMnuClick(Sender: TObject);
    Procedure NxHtQsMnuClick(Sender: TObject);
    Procedure WxHtDyMnuClick(Sender: TObject);
    Procedure NxHtJlSPMnuClick(Sender: TObject);
    Procedure DmkGlMnuClick(Sender: TObject);
    Procedure XgMmMnuClick(Sender: TObject);
    Procedure HlpConMnuClick(Sender: TObject);
    Procedure ZxWjMnuClick(Sender: TObject);
    Procedure AbtMnuClick(Sender: TObject);
    Procedure YldDjMnuClick(Sender: TObject);
    Procedure YldCxMnuClick(Sender: TObject);
    Procedure BjdCxMnuClick(Sender: TObject);
    Procedure SkMnuClick(Sender: TObject);
    Procedure FkMnuClick(Sender: TObject);
    Procedure LoadNewMnuClick(Sender: TObject);
    Procedure YsZkCxMnuClick(Sender: TObject);
    Procedure BjdLrBtnClick(Sender: TObject);
    Procedure BjdCxBtnClick(Sender: TObject);
    Procedure QDWXHTBtnClick(Sender: TObject);
    Procedure WxZGJLQSBtnClick(Sender: TObject);
    Procedure NMHTBtnClick(Sender: TObject);
    Procedure NMjlQSBtnClick(Sender: TObject);
    Procedure NewBillBtnClick(Sender: TObject);
    Procedure OpenBillBtnClick(Sender: TObject);
    Procedure PrintBillBtnClick(Sender: TObject);
    Procedure DepotSearchBtnClick(Sender: TObject);
    Procedure InDepotBtnClick(Sender: TObject);
    Procedure UpdRptMnuClick(Sender: TObject);
    Procedure DjFindMnuClick(Sender: TObject);
    Procedure DailyMnuClick(Sender: TObject);
    Procedure DataRtMnuClick(Sender: TObject);
    Procedure MailMnuClick(Sender: TObject);
    Procedure WxhtNxhtMnuClick(Sender: TObject);
    Procedure CashFlowMnuClick(Sender: TObject);
    Procedure N30Click(Sender: TObject);
    Procedure N32Click(Sender: TObject);
    Procedure CGBjMnuClick(Sender: TObject);
    Procedure QuitMnuClick(Sender: TObject);
    Procedure BjdTimer1Timer(Sender: TObject);
    Procedure N37Click(Sender: TObject);
    Procedure ListBjMnuClick(Sender: TObject);
    Procedure MyInfoMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure YhzHzbMnuClick(Sender: TObject);
    Procedure LockTimerTimer(Sender: TObject);
    Procedure N39Click(Sender: TObject);
    Procedure YfQcmnuClick(Sender: TObject);
    Procedure HtzfMnuClick(Sender: TObject);
    Procedure KHXJDMnuClick(Sender: TObject);
    Procedure GCXjdMnuClick(Sender: TObject);
    Procedure HdzlMnuClick(Sender: TObject);
    Procedure GcXjQRMnuClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure G1Click(Sender: TObject);
    Procedure CHDMnuClick(Sender: TObject);
    Procedure ckjctzMnuClick(Sender: TObject);
    Procedure RkdMnuClick(Sender: TObject);
    Procedure D1Click(Sender: TObject);
    Procedure BankFlowMnuClick(Sender: TObject);
    Procedure LockDDzxmnuClick(Sender: TObject);
    Procedure gzltjMnuClick(Sender: TObject);
    Procedure KPTz1Click(Sender: TObject);
    Procedure VerChkTimerTimer(Sender: TObject);
    Procedure bgtsCeMnuClick(Sender: TObject);
    Procedure ApplicationEvents1Exception(Sender: TObject; E: Exception);
    Procedure tbSignClick(Sender: TObject);
    Procedure MnuDDHSQClick(Sender: TObject);
    Procedure MnuHJDMxClick(Sender: TObject);
    Procedure MycgBj_MnuClick(Sender: TObject);
    Procedure OrderTransferMnuClick(Sender: TObject);
    Procedure FLJHMnuClick(Sender: TObject);
    Procedure MLJHMnuClick(Sender: TObject);
    Procedure CGJGHTMnuClick(Sender: TObject);
    Procedure FLCGMnuClick(Sender: TObject);
    Procedure MLDGMnuClick(Sender: TObject);
    Procedure MLJGMnuClick(Sender: TObject);
    Procedure R2Click(Sender: TObject);
    Procedure O1Click(Sender: TObject);
    Procedure KCCXMnuClick(Sender: TObject);
    Procedure EmpMnuClick(Sender: TObject);
    Procedure FormResize(Sender: TObject);
    Procedure CphxmxMnuClick(Sender: TObject);
    Procedure DDYFMngMnuClick(Sender: TObject);
    Procedure MsgPnlMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure MsgPnlMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure MsgPnlMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    Procedure U1Click(Sender: TObject);
    Procedure tsQRDJMnuClick(Sender: TObject);
    Procedure XJZMnuClick(Sender: TObject);
    Procedure YHZMnuClick(Sender: TObject);
    Procedure SKRecMnuClick(Sender: TObject);
    Procedure gzdMnuClick(Sender: TObject);
    Procedure N19Click(Sender: TObject);
    Procedure OthYFRecMnuClick(Sender: TObject);
    Procedure NetPrtMnuClick(Sender: TObject);
    Procedure W1Click(Sender: TObject);
    Procedure changeDatemnuClick(Sender: TObject);
    Procedure MnuN46Click(Sender: TObject);
    Procedure MnuN47Click(Sender: TObject);
    Procedure N46Click(Sender: TObject);
    Procedure kccxnewClick(Sender: TObject);
    Procedure DzddMnuClick(Sender: TObject);
    Procedure MnuXPRECClick(Sender: TObject);
    Procedure ExamTimerTimer(Sender: TObject);
    Procedure mnuxsckmngClick(Sender: TObject);
    Procedure N1Click(Sender: TObject);
    Procedure KHTrackMnuClick(Sender: TObject);
    Procedure FPOutMnuClick(Sender: TObject);
    Procedure DfsqMnuClick(Sender: TObject);
    Procedure cgsqMnuClick(Sender: TObject);
    Procedure bcpjyMnuClick(Sender: TObject);
    Procedure mnuNewHJDClick(Sender: TObject);
    Procedure MnuSCCLBGClick(Sender: TObject);
    Procedure MnuScddGZDClick(Sender: TObject);
    Procedure wwjgrkmnuClick(Sender: TObject);
    Procedure wwjgckmnuClick(Sender: TObject);
    Procedure thdmnuClick(Sender: TObject);
    Procedure N50Click(Sender: TObject);
    Procedure cjsjtjbMnuClick(Sender: TObject);
    Procedure mnuMLJDBClick(Sender: TObject);
    Procedure cgtclMnuClick(Sender: TObject);
    Procedure yszkgnMnuClick(Sender: TObject);
    Procedure FKSQDMnuClick(Sender: TObject);
    Procedure N54Click(Sender: TObject);
    Procedure CPRkdMnuClick(Sender: TObject);
    Procedure CPCkdMnuClick(Sender: TObject);
    Procedure BCPinMnuClick(Sender: TObject);
    Procedure BCPoutMnuClick(Sender: TObject);
    Procedure mnuDDreviewClick(Sender: TObject);
    Procedure TbMsgClick(Sender: TObject);
    Procedure N60Click(Sender: TObject);
    Procedure MnyGYSinClick(Sender: TObject);
    Procedure NkhkfgzClick(Sender: TObject);
    Procedure mnucjklClick(Sender: TObject);
    Procedure cltjbMnuClick(Sender: TObject);
    Procedure wkplanMnuClick(Sender: TObject);
    Procedure fhsqdMnuClick(Sender: TObject);
    procedure DfddMnuClick(Sender: TObject);
    procedure mnuBlSQBClick(Sender: TObject);
    procedure DhtzMnuClick(Sender: TObject);
    procedure MsgPnlDblClick(Sender: TObject);
    procedure csynMnuClick(Sender: TObject);
    procedure sxjfmnuClick(Sender: TObject);
    procedure N1688DFClick(Sender: TObject);
    procedure StatusBarDblClick(Sender: TObject);
    procedure MnuYPKFClick(Sender: TObject);
    procedure JhddMnuClick(Sender: TObject);
    procedure H1RkHxHzbClick(Sender: TObject);
    procedure tmKccxMnuClick(Sender: TObject);
    procedure MnukgchtzdClick(Sender: TObject);
    procedure mnuTmKCBClick(Sender: TObject);
    procedure mnuclbgClick(Sender: TObject);
    procedure MnuFHDClick(Sender: TObject);
    procedure mnuAMBSLClick(Sender: TObject);
    procedure DscpKcMnuClick(Sender: TObject);
    procedure mnuscTaskClick(Sender: TObject);
    procedure TbFontSizeClick(Sender: TObject);
    procedure MnuMaterialLibClick(Sender: TObject);
    procedure mnuSCSMRKClick(Sender: TObject);
    procedure MnuRckSMClick(Sender: TObject);
    procedure mnuPMCchjhClick(Sender: TObject);
    procedure mnuPMCscjhClick(Sender: TObject);
    procedure mnuPMCZscjhClick(Sender: TObject);
    procedure mnuSMEdtClick(Sender: TObject);
    procedure mnuPMCcjzjhClick(Sender: TObject);
    procedure mnuKCkwCXClick(Sender: TObject);
    procedure mnuSCSMLogClick(Sender: TObject);
    procedure mnuYWchdClick(Sender: TObject);
    procedure PMCmlyjhClick(Sender: TObject);
    procedure PmcFLyjhClick(Sender: TObject);
    procedure PMCmlgxWkJHClick(Sender: TObject);
    procedure PMCFlZjhClick(Sender: TObject);
    procedure mnuAMZ1Click(Sender: TObject);
    procedure MnuJCwkrjhClick(Sender: TObject);
    procedure MnuFhJHClick(Sender: TObject);
    procedure mnuSyncClick(Sender: TObject);
    procedure mnuFJCHDClick(Sender: TObject);
    procedure mnuCBHSBClick(Sender: TObject);
    procedure mnumlcrkrptClick(Sender: TObject);
    procedure AMZ1Click(Sender: TObject);
    procedure mnuPriceSQClick(Sender: TObject);
    procedure KMN17Click(Sender: TObject);
  Private
    { Private declarations }
  //  HasLoadPic: Boolean; //是否已经导入图片
//    HasNoteNewVer:Boolean;  //是否已通知有新的版本
    FisMouseDown: Boolean;
    FOldMouseX, FoldMouseY: Integer;
    Hotkeyid: integer;
    verChkSpc: Int64; //版本检查的时间间隔

    FClientInstance: TFarProc;
    FPrevClientProc: TFarProc;
    FDrawBuffer: TBitmap;
    FErrorLst: TStrings; //已经确认的错误列表

    Procedure WMhotkeyhandle(Var msg: Tmessage); Message wm_hotkey;
      //响应敏感键按键消息

    Function GetDrawBuffer: TBitmap;
    Procedure SetMyRights;
    Procedure ClientWndProc(Var Message: TMessage);
    Procedure FreshRight; //刷新权限
    Procedure SaveMenuClick(Sender: TObject); //保存操作菜单日志
    Function TranText(Sender: TObject {默认菜单项}): String; //返回菜单项的纯文字
    Procedure RePosMsgPnl; //重新刷新消息框的位置
    procedure LoadimgBGPic;  //从公司数据库加载背景图片
    procedure AddAppMctoPic(var sTrm:TStream;appMc:string);  //给图片添加文字水印
    procedure SelAndChangeDB;  //选择并切换数据库
    procedure SetInterfaceFontSize(FSize:Integer);  //设置界面字体字号
  Public
    { Public declarations }
    Procedure DrawGradient(Canvas: TCanvas; ARect: TRect; StartingColor, EndingColor: TColor; Style: TGradientStyle);
    Property DrawBuffer: TBitmap Read GetDrawBuffer;
  End;

  //Open an object with the shell (url or something like that)
Procedure OpenObject(Value: PChar); Overload;
{$EXTERNALSYM OpenObject}

Procedure OpenObject(Value: String); Overload;
{$EXTERNALSYM OpenObject}

Var
  FrmMain: TFrmMain;
  PaintBMP: integer = 0;

Implementation

Uses
  Show_Error, Values, MyPublic, WxHt, Sv_Data, WxhtMng, HtQs, Wait, HXD_CX,
  HXD_LR, HXD_REG, UserMng, Login, ClientAdv, LockBill, SelDzForm, uBillInput,
  uShippingRecord, Trade_GN, CompanyInfoSetup, HYGKXX, bjd, express, model,
  Query, Trade_GNMng, CbcsNew, HtCx, uJCDGL, uCCDGL, uStockQuery, Post,
  uPostSearch, CodeSetup, PrintGxht, PrintWxht, CngPswd, ReadMe, uAboutBox,
  YLDDj, YldCx, BjdCx, InMoney_Mng, OutMoney, Print, BjdMng, YszkCx, Product_New,
  HtEcho, VerChk, uOpenBill, SeeDaily, Set_HtRight, Sample, SampleMng,
  Sample_See, NxHt, Wxht_NxHt, BillMng, LKBXMng, BillEdtMng, BjdBjMng,
  BjdNoticeUnit, WxStatus, YFZKHZ, Yfzk_qc, HtZFMng, Rkd_Mng, KhXJDMng, GCXJDMng,
  HdzlMng, KhGCXJDMng, HxdMng, Reg_Input, PreviewForm, GcxjdCx, DD_ZXQK,
  Chd_WjhMx, Jcd_Mng, SJFY_Mng, TFHD_Mng, QTHT_Mng, LockDDzx, GZL_TJ,
  Kptz_Mng, Tsb_Mng, FKRec_Mng, Dict_assistant, Base_Frm, DDHMng, HjdMng_Frm,
  MYCGBJMng, DDScCTD_Mng, FLJH_Mng, MLJH_Mng, CGJGHT_Mng, FLCGMng_Frm,
  MLDGHTMng_Frm, MLJGDMng_Frm, Ckd_Mng, KCCX_Frm, Emplo_Mng, DDGjBMng, WGD_Mng,
  Product_HXPIC, WGD_Query, WGD_Total, BillYF_Mng, Msg_Center, IKey_Check,
  UKey_Mng, TSQR_Mng, XJZ_Mng, YHZ_Mng, QCYEB_Mng, SKRec_Mng, Mxz_XJYH_View,
  GZD_Mng, WGD_Qry_Edt, FPKPMng, RCKD_Qry_Edt, QtYFRecMng, Product_net,
  WfJgd_Mng, Change_Date, Sel_PdtRptType, KCCX2_frm, Dzdd_Mng, XpRecMng,
  SignTask_Mng, YHBG_Mng, KHTrackMng, FPOutMng, DFSQMng, CGSQMng, BCPJYMng,
  Hjd2Mng_Frm, CLHZB_Mng, SCDDGzd, KCCX3_frm, GZDXZ_Mng, DDHscMng, MlJDB,
  Sales_Mng, NxYszk_HZB, XshtMng, PayRequestMng, CPRkdMng, CPCkdMng, BCPRkdMng,
  BCPCkdMng, DDreviewMng, BDRequestMng, GYSinquireMng, ClientTrackMng, CJKLDMng,
  CashAcc_Mng, BankAcc_Mng, BankHzb_Mng, ClTjbMng, WeekPlanMng, FhSqdMng, DFDDMng,
  BLsqdMng, DHTZMng,CSYLMng,SXJFMng,Y1688DfmxMng, Sel_DataBase, Config_sv,
  YPKfdMng, GysBjbMng, JhddspmxMng, ScRkHxHZB, CpTMKCSearch, KGchTzdMng,TMKccx,
  CTDtoExcel_Mng, FhdMng,SC_AMBslb, DscpKCmng, DDCtd_Task,Material_Library,
  SC_RK_SM,CK_RCK_SM,PMC_CHJH,PMC_MonSCJH,PMC_WeekSCJH,PMC_WeekGxSCJH,CTD_SM_Edt_SL,
  CPkckwCx, SCSM_Log, YwChd_KWPP,PMC_MLmonJH,PMC_FLmonJH,PMC_MLgxWeekJH,PMC_FLWeekJH,
  AmzOrder_Mng, Fac_Work_Plan, FHJHMng, Data_Sync, JChdMng, Cost_Chk, CRK_mlrpt,
  AmzOrderTrack, Price_SQ, KmML_Mng;

{$R *.dfm}

{*****************************************************}

Procedure OpenObject(Value: String);
Begin
  ShellExecute(0, nil, PChar(Value), nil, nil, SW_NORMAL);
End;
{*****************************************************}

Procedure OpenObject(Value: PChar);
Begin
  ShellExecute(0, nil, Value, nil, nil, SW_NORMAL);
End;
{**************************************************}

Procedure TFrmMain.WMhotkeyhandle(Var msg: Tmessage); //响应敏感键按键消息
Begin
  If (msg.LParamHi = $58) And (msg.lparamLo = mod_Alt) Then Begin
    msg.Result := 1; //该消息已经处理
    QuitBtn.Click;
  End;
End;

Procedure TFrmMain.wwjgckmnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCKDMng, FrmCKDMng, Self);
  FrmCKDMng.MYDocType := '委外加工出库单';
  FrmCKDMng.CKD_LX := NM_CKD;
  FreeWait;
End;

Procedure TFrmMain.wwjgrkmnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmRKDMng, FrmRKDMng, Self);
  FrmRKDMng.MYDocType := '委外加工入库单';
  FreeWait;
End;

Procedure TFrmMain.SaveMenuClick(Sender: TObject); //保存操作菜单日志
Begin                            
  if (DefaDataBase<>'ZTEX') and (SameText('珍妮',PUserName)=False) then begin
    MessageConfirmation(Format('温馨提示:目前的数据库[%s]不是正式数据库,请注意!',[DefaDataBase]));
  end;
  If Not RecMnuClick {记录每次的菜单操作} Then
    Exit;
  If Not (Sender Is TMenuItem) Then
    Exit;
  SaveDaily('运行[' + TranText(Sender) + ']菜单');
End;

procedure TFrmMain.SelAndChangeDB;   //选择并切换数据库
var
  toDB:string;
  Idx:Integer;
begin
  if SameText('珍妮',PuserName)=True then Exit;
  toDB := SelDataBase();  //切换数据库，返回切换后的数据库名称
  if toDB=DefaDataBase then Exit;
  DefaDataBase:=toDB;
  StatusBar.Panels[4].Text := GetConnIPDBName(SvData.ADOC.ConnectionString);   //返回连接的服务器+数据库名称
  if toDB<>'' then begin    //关闭所有打开的窗口
    For Idx := Screen.FormCount - 1 downto 0 do Begin
      if Screen.Forms[Idx].Name<>Application.MainForm.Name then begin
        Screen.Forms[Idx].Close;
      end;
    End;
  end;
end;

procedure TFrmMain.SetInterfaceFontSize(FSize: Integer);  //设置界面字体字号
begin
  if Fsize<9 then Exit;
  SysFontSize:=FSize;
  Self.Font.Size:=Fsize;
  MainMenu1.MenuFont.Size:=Fsize;
end;

Function TFrmMain.TranText(Sender: TObject {默认菜单项}): String;
  //返回菜单项的纯文字
Var
  Kdx: Integer;
  Txt: String;
Begin
  Result := Sender.ClassName;
  If Not (Sender Is TMenuItem) Then
    Exit;
  Txt := (Sender As TMenuItem).Caption;
  If Pos('(&', Txt) > 0 Then Begin
    Kdx := Pos('(&', Txt);
    Delete(Txt, Kdx, 4);
  End
  Else If Pos('&', Txt) > 0 Then Begin
    Kdx := Pos('&', Txt);
    Delete(Txt, Kdx, 2);
  End
  Else If Pos('(', Txt) > 0 Then Begin
    Kdx := Pos('(', Txt);
    Delete(Txt, Kdx, 3);
  End;
  Result := Txt;
End;

Procedure TFrmMain.tsQRDJMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmTSQRMng, FrmTSQRMng, Self);
  FreeWait;
End;

Procedure TFrmMain.FreshRight; //刷新权限
Var
  aStopDate: String;
  VStopDate: TDateTime;
  VerJM, VerMC: String;
Begin
  VerJM := GetFldValue('公司名称', '简码', '版权=1');
  VerMC := GetFldValue('公司名称', '中文名称', '版权=1');
  Self.Caption := '外贸业务管理系统(' + VerJM + ')';
  DateSeparator := GetDateSeparator();  //获取当前操作系统默认的日期分隔符
  VStopDate := YearFirstDay(GoMonth(Date, -24));
  aStopDate := FormatDateTime(Format('yyyy"%s"mm"%s"dd',[DateSeparator,DateSeparator]), VStopDate);
  StopDate := Get_Prop('终止使用的数据截止日期', aStopDate); //终止使用的日期

  SetMyRights;
  StatusBar.Panels[1].Text := PBmMc + '[' + PBmbh + ']';
  StatusBar.Panels[2].Text := PUserName + '[' + PUserId + ']';
  StatusBar.Panels[3].Text := '日期:' + FormatDateTime('yyyy"年"mm"月"dd"日"', Date);
  StatusBar.Panels[4].Text := GetConnIPDBName(SvData.ADOC.ConnectionString);   //返回连接的服务器+数据库名称
  StatusBar.Panels[5].Text := Format('版本:%s',[AppVer]);
  StatusBar.Panels[6].Text := '版权所有:(1998-' + FormatDateTime('yyyy', Date) + ') ' + VerMC;
  ReLoginMnu.Enabled := True;
  ExitMnu.Enabled := True;
  BjdLrBtn.Enabled := BjdLrMnu.Enabled;
//  BjdCxBtn.Enabled := BjdCxMnu.Enabled;
  QDWXHTBtn.Enabled := WxhtLrMnu.Enabled;
//  WxZGJLQSBtn.Enabled := WxHtDyMnu.Enabled;
//  NMHTBtn.Enabled := NxHtLrMnu.Enabled;
//  NMjlQSBtn.Enabled := NxHtJlSPMnu.Enabled;
  NewBillBtn.Enabled := NewDzMnu.Enabled;
  OpenBillBtn.Enabled := OpenDzMnu.Enabled;
  PrintBillBtn.Enabled := DyDzMnu.Enabled;
  DepotSearchBtn.Enabled := ZjlCxMnu.Enabled;
  XgMmMnu.Visible := True;
//  InDepotBtn.Enabled := WxhtNxhtMnu.Enabled;
End;

Procedure TFrmMain.SetMyRights;
Var
  i: integer;
  DisVisble: Boolean;

  Function GetManType: Integer; //根据 PManType 变型获取 ManType 的值
  Var
    Idx: Integer;
  Begin
    Result := -1;
    For Idx := Low(ManTypes) To High(ManTypes) Do Begin
      If SameText(PManType, ManTypes[Idx]) Then Begin
        Result := Idx;
        Break;
      End;
    End;
  End;

  Procedure SetSubMenu(mnuSub: TMenuItem);
  Var
    i: integer;
  Begin
    If pos(';' + UpperCase(mnuSub.Name) + ';', PMenu) > 0 Then
      mnuSub.Enabled := True
    Else
      mnuSub.Enabled := False Or IsAdmin;

    For i := 0 To mnuSub.Count - 1 Do Begin
      If mnuSub[i].Tag >= 99 Then
        Continue;
      If WinMenu = mnuSub[i] Then
        Continue;
      If pos(';' + UpperCase(mnuSub[i].Name) + ';', UpperCase(PMenu)) > 0 Then
        mnuSub[i].Enabled := True
      Else
        mnuSub[i].Enabled := False Or isAdmin;
      If DisVisble {禁止时可见} Then Begin
        mnuSub[i].Visible := True;
      End
      Else Begin
        mnuSub[i].Visible := mnuSub[i].Enabled;
      End;
      If mnuSub[i].Count > 0 Then
        SetSubMenu(mnuSub[i]);
    End;
    XgMmMnu.Visible := GetManType = 0;
  End;

  Function GetMnuVisiBleCount(mnuSub: TMenuItem): Integer; //获取菜单的可见数
  Var
    k, Vn: Integer;
  Begin
    Vn := 0;
    For k := 0 To mnuSub.Count - 1 Do Begin
      If mnuSub[k].Caption = '-' Then
        Continue;
      If mnuSub[k].Enabled Then
        Inc(Vn);
    End;
    Result := Vn;
  End;

Begin
  LockWindowUpdate(Self.Handle);
  MainMenu1.BeginUpdate;
  Try
    DisVisble := Get_Prop('菜单无权限时可见', '否') = '是';
    For i := 0 To MainMenu1.Items.Count - 1 Do Begin
      If WinMenu = MainMenu1.Items[i] Then
        Continue;
      SetSubMenu(MainMenu1.Items[i]);
      MainMenu1.Items[i].Enabled := True;
      MainMenu1.Items[i].Visible := GetMnuVisiBleCount(MainMenu1.Items[i]) > 0;
    End;
  Finally
    MainMenu1.EndUpdate;
    LockWindowUpdate(0);
  End;
  KHTrackMnu.Visible := SameText('ZTEX', DefaDataBase);  //客户跟踪管理菜单
End;

Function TFrmMain.GetDrawBuffer: TBitmap;
Begin
  If Not Assigned(FDrawBuffer) Then
    FDrawBuffer := TBitmap.Create;
  Result := FDrawBuffer;
End;

Procedure TFrmMain.DrawGradient(Canvas: TCanvas; ARect: TRect; StartingColor, EndingColor: TColor; Style: TGradientStyle);
Begin
  DrawBuffer.Height := RectHeight(ARect);
  DrawBuffer.Width := RectWidth(ARect);
  BarMenus.DrawGradient(DrawBuffer, nil, BitmapRect(DrawBuffer), StartingColor, EndingColor, Style);
  Canvas.Draw(ARect.Left, ARect.Top, DrawBuffer); // copy the buffer
  DrawBuffer.Height := 0;
  DrawBuffer.Width := 0;
End;

procedure TFrmMain.DscpKcMnuClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDscpKC, FrmDscpKC, Self);
  FreeWait;
end;

Procedure TFrmMain.ClientWndProc(Var Message: TMessage);
Var
  MyDc: hDC;
  Ro, Co: Word;
  InitTop, InitLeft: Integer;
  Rect: TRect;
  BkPic, GroundPic: TbitMap;
Begin
  Rect.Left := 0;
  Rect.Top := 0;
  Rect.Bottom := ClientHeight;
  Rect.Right := ClientWidth;

  With Message Do
    Case msg Of
      WM_ERASEBKGND:
        Begin
          If PaintBMP < 0 Then Begin
            Result := 0;
            Exit;
          End;

          BkPic := TBitMap.Create;
          GroundPic := TbitMap.Create;
          If Image1.Picture.Graphic <> nil Then Begin
            BkPic.Assign(Image1.Picture.Graphic);
          End;
          if imgBGPic.Tag=0 then begin
            LoadimgBGPic;  //从公司数据库加载背景图片
          end;
          If imgBGPic.Picture.Graphic <> nil Then Begin
            GroundPic.Assign(imgBGPic.Picture.Graphic);
          End;

          MyDc := TWMEraseBkGnd(Message).Dc;

          For Ro := 0 To ClientHeight Div BkPic.Height Do
            For Co := 0 To ClientWidth Div BkPic.Width Do
              BitBlt(MyDc, Co * BkPic.Width, Ro * BkPic.Height, BkPic.Width, BkPic.Height, BkPic.Canvas.Handle, 0, 0, SRCCOPY); //画上背景

          InitLeft := Max((ClientWidth - GroundPic.Width) Div 2, 0) - 7;
          InitTop := Max((ClientHeight - GroundPic.Height - 20 - 20) Div 2, 0);
          BitBlt(MyDc, InitLeft, InitTop, GroundPic.Width, GroundPic.Height, GroundPic.Canvas.Handle, 0, 0, SRCCOPY);
          Result := 1;
          BkPic.free;
          GroundPic.Free;
        End;
    Else
      Result := CallWindowProc(FPrevClientProc, ClientHandle, msg, wParam, lParam);
    End;
End;

Procedure TFrmMain.cltjbMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCLtjbMng, FrmCLtjbMng, Self);
  FreeWait;
End;

Procedure TFrmMain.CPCkdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCPCkdMng, FrmCPCkdMng, Self);
  FreeWait;
End;

Procedure TFrmMain.CphxmxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmProductHXPIC, FrmProductHXPIC, Self);
  FreeWait;
End;

Procedure TFrmMain.CPRkdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCPRkdMng, FrmCPRkdMng, Self);
  FreeWait;
End;

procedure TFrmMain.csynMnuClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCSYLMng, FrmCSYLMng, Self);
  FreeWait;
end;

Procedure TFrmMain.CustomDrawMenuDrawMenuItem(Sender: TObject; AMenuItem: TMenuItem; ACanvas: TCanvas; ARect: TRect; State: TOwnerDrawState; ABarVisible: Boolean; Var DefaultDraw: Boolean);
Var
  R: TRect;
  ImageList: TCustomImageList;

  Procedure DrawCheckedPattern(Inflate: Boolean);
  Begin
    If odChecked In State Then Begin
      If Inflate Then
        InflateRect(R, -2, -2);
      ACanvas.Brush.Color := clBlack;
      ACanvas.FrameRect(R);
      If Inflate Then
        InflateRect(R, 2, 2);
    End;
  End;

Begin
  DefaultDraw := False;
  { menuitem drawing }
  If (AMenuItem.Caption = cLineCaption) Then Begin
    { background }
    DrawGradient(ACanvas, ARect, clWhite, clBtnFace, gsHorizontal);

    { align the text and draw it }
    R := ARect;
    R.Left := R.Right - ACanvas.TextWidth(AMenuItem.Hint) - 15;
    ACanvas.Brush.Style := bsClear;
    Windows.DrawText(ACanvas.Handle, PChar(AMenuItem.Hint), Length(AMenuItem.Hint), R, 0);

    { draw the line so that it won't draw over text }
    R := ARect;
    Inc(R.Top, (R.Bottom - R.Top) Div 2);
    R.Bottom := R.Top + 1;
    Dec(R.Right, ACanvas.TextWidth(AMenuItem.Hint) + 10 + 10);
    ACanvas.Brush.Color := clGray;
    ACanvas.FillRect(R);
  End
  Else Begin
    { use default drawing for mainmenu top items }
    If IsInTopMainMenu(AMenuItem) Then Begin
      DefaultDraw := True;
      Exit;
    End;
    With ACanvas Do Begin
      R := ARect;
      If odSelected In State Then Begin
        { draw frame and selection gradient }
        Brush.Color := clGray;
        FrameRect(R);
        InflateRect(R, -2, -2);
        DrawGradient(ACanvas, R, clWhite, AMenuItem.Tag, gsDiagonalLeftRight);
        DrawCheckedPattern(False);
        { adjust rect so that text will be aligned to right }
        R.Left := R.Right - TextWidth(AMenuItem.Caption) - 5;
        Font.Color := clWhite; // caption color
      End
      Else Begin
        { draw background gradient }
        DrawGradient(ACanvas, R, clWhite, clBtnFace, gsHorizontal);
        DrawCheckedPattern(True);
        { leave space for menuitem image }
        Inc(R.Left, 38);
        Font.Color := clBlack; // caption color
      End;
      If (odDisabled In State) Or (odGrayed In State) Then
        Font.Color := clGrayText;

      { draw caption }
      InflateRect(R, 0, -((R.Bottom - R.Top - TextHeight(AMenuItem.Caption) - 1) Div 2));
      Brush.Style := bsClear;
      Windows.DrawText(Handle, PChar(AMenuItem.Caption), Length(AMenuItem.Caption), R, 0);

      { draw menuitem image }
      With AMenuItem Do Begin
        ImageList := GetImageList;
        If (ImageIndex <> -1) And Assigned(ImageList) Then
          ImageList.Draw(ACanvas, ARect.Left + 11, ARect.Top + (ARect.Bottom - ARect.Top - ImageList.Height) Div 2, ImageIndex);
      End;
    End;
  End;
End;

Procedure TFrmMain.CustomDrawMenuMeasureMenuItem(Sender: TObject; AMenuItem: TMenuItem; ACanvas: TCanvas; Var Width, Height: Integer; ABarVisible: Boolean; Var DefaultMeasure: Boolean);
Begin
  If Not IsInTopMainMenu(AMenuItem) Then Begin
    DefaultMeasure := False;
    If Not (AMenuItem.Caption = cLineCaption) Then Begin
      Height := 22;
      Width := Width + 32;
    End;
  End;
End;

Procedure TFrmMain.FormDestroy(Sender: TObject);
Begin
  FreeAndNil(FDrawBuffer);
  FreeAndNil(FErrorLst);
End;

Procedure TFrmMain.FormResize(Sender: TObject);
Begin
  if WindowState=wsNormal then begin
    if Width<Trunc(Screen.Width/2) then begin
      Width:=Trunc(Screen.Width/2);
    end;
    if Height<Trunc(Screen.Height/2) then begin
      Height:=Trunc(Screen.Height/2);
    end;
  end;
  NetImg.Top := 60;
  NetImg.Left := ClientWidth - NetImg.Width - 10;
  cxTab1.Width := ClientWidth - QuitBtn.Left - QuitBtn.Width - 10;
  RePosMsgPnl;
End;

Procedure TFrmMain.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  CanClose := MessageDlg('您确实想退出-' + Application.Title, MtWarning, [MbYes, MbCancel], 0) = MrYes;
  If CanClose Then Begin
    SaveDaily('退出系统');
  End;
End;

Procedure TFrmMain.FormCreate(Sender: TObject);
Begin
  if imgBGPic.Tag=0 then begin
    LoadimgBGPic;  //从公司数据库加载背景图片
  end;

  FErrorLst := TStringList.Create;
  NetImg.Top := 60;
  NetImg.Left := ClientWidth - NetImg.Width - 10;
  FClientInstance := MakeObjectInstance(ClientWndProc);
  FPrevClientProc := Pointer(GetWindowLong(ClientHandle, GWL_WNDPROC));
  SetWindowLong(ClientHandle, GWL_WNDPROC, LongInt(FClientInstance));
  ClientHeight := Height - ToolBar1.Height - (StatusBar.Height * 2) - 10;
  ClientWidth := Width - 10;
//  SetLocaleInfo(LOCALE_USER_DEFAULT, LOCALE_SCURRENCY , PChar('$')); //设置本地货币符号
//  SendMessageTimeout(HWND_BROADCAST, WM_SETTINGCHANGE, 0, 0, SMTO_ABORTIFHUNG, 10, p);

End;

Procedure TFrmMain.QuitBtnClick(Sender: TObject);
Var
  CloseOption: String;
  TopForm, aForm: TForm;
Begin
  CloseOption := Trim(GetIni('配置', '关闭时按层次', ''));
  If CloseOption = '' Then Begin
    CloseOption := '是';
    SetIni('ConFig', '关闭时按层次', CloseOption, '');
  End;
  If Pos('否', CloseOption) > 0 Then
    Close
  Else Begin
    TopForm := Screen.ActiveForm;
    If TopForm <> nil Then Begin
      aForm := nil;
      If TopForm Is TFrmPreview Then Begin
        aForm := FindForm(TFrmSelDz);
      End;
      TopForm.Close;
      If Assigned(aForm) Then Begin
        aForm.BringToFront;
        aForm.SetFocus;
      End;
    End
    Else
      Close;
  End;
End;

Procedure TFrmMain.WxhtLrMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  If Get_Prop('外销合同打开时的方式', '列表方式') = '列表方式' Then
    OpenAsMdiForm(TFrmWxhtMng, FrmWxhtMng, Self)
  Else
    OpenAsMdiForm(TFrmWxht, FrmWxht, Self);
  FreeWait;
End;

procedure TFrmMain.AddAppMctoPic(var sTrm: TStream; appMc: string);  //给图片添加文字水印
var
  Bmp:TBitmap;
  Jpg:TJPEGImage;
  vW,vH,toX,toY:Integer;
begin
  Try
    Jpg:=TJPEGImage.Create;
    sTrm.Position:=0;
    Jpg.LoadFromStream(sTrm); //需要加水印的图片
    Bmp:=TBitmap.Create;
    Bmp.Assign(Jpg);
    Bmp.Transparent := True;
    Bmp.Canvas.Pen.Style:=psClear;
    Bmp.Canvas.Brush.Style := bsClear;
    Bmp.Canvas.Font.Name := 'System';
    Bmp.Canvas.Font.Size:=36;
    Bmp.Canvas.Font.Color:=clRed;
    vW := Bmp.Canvas.TextWidth(appMc);
    vH := Bmp.Canvas.TextHeight(appMc);
    toX := Bmp.Width - vW -30;
    toY := Bmp.Height - vH -20;
    Bmp.Canvas.Brush.Color:=Bmp.Canvas.Pixels[toX,toY];    //        clWhite;
    Bmp.Canvas.TextOut(toX,toY,appMc); //0,0 x,y
    jpg.Assign(Bmp);
    sTrm.Position:=0;
    Jpg.SaveToStream(sTrm);
  Finally
    FreeAndNil(Jpg);
    FreeAndNil(Bmp);
  End;
end;

procedure TFrmMain.AMZ1Click(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmAmzOdTrack, FrmAmzOdTrack, Self);
  FreeWait;
end;

Procedure TFrmMain.ApplicationEvents1Exception(Sender: TObject; E: Exception);
Var
  sErr: String;
Begin
  sErr := E.Message;
  If FErrorLst.IndexOf(sErr) <> -1 Then
    Exit; //如果错误已经确认显示过,不再显示
  If ShowError(E, 30) = True Then Begin
    FErrorLst.Add(sErr); //登记错误,只有人工点击确认的错误,才会记载.
  End;
//  MessageDlg(e.Message,mtError,[mbOK],0);
End;

Procedure TFrmMain.ApplicationEvents1Message(Var Msg: tagMSG; Var Handled: Boolean);
Var
  t: TWinControl;
  MustSkip: Boolean;
Begin
  //让回车键变成TAB键
  If Msg.Message = WM_KEYDOWN Then Begin
    If Msg.wParam = VK_RETURN Then Begin
      MustSkip := False;
      t := Screen.ActiveControl;
      if Assigned(t) then begin
        If Pos('TcxCustom', t.ClassName) * Pos('Inner', t.ClassName) > 0 Then Begin
          // TcxCustomInnerTextEdit  TcxCustomComboBoxInnerEdit  TcxCustomInnerMemo
          //碰到上述几个内部控件时,模拟按键向下键
          If Assigned(t.Parent) And Assigned(t.Parent.Parent) Then Begin
            If Pos('TcxDBVerticalGrid', t.Parent.Parent.ClassName) > 0 Then Begin
              Keybd_event(VK_DOWN, 0, 0, 0);
              Exit;
            End;
          End;
        End;
        If t.Tag = 98 Then
          Exit;
        If (t Is TDBGridEh) Then
          Exit;
        While True Do Begin
          If (t Is TCustomMemo) Or (t Is TCxGrid) Then Begin
            MustSkip := True;
            Break;
          End;
          t := t.Parent;
          If t = nil Then
            Break;
        End;
      end;
      If Not MustSkip Then Begin
        Keybd_event(VK_TAB, 0, 0, 0);
        If Assigned(Screen.ActiveControl) and (Screen.ActiveControl.Tag = 100) Then
          Handled := True;
      End;
    End;
  End;
End;

Procedure TFrmMain.SpkGlMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmProductNew, FrmProductNew, Self);
End;

procedure TFrmMain.StatusBarDblClick(Sender: TObject);
begin
  if MyPos(GetComputerName,'PGT,PGTHOME',',')=0 then Begin
    if HasRight('AllowChnageDB')=False then Exit; //是否有“允许切换数据库”权限
  end;
  SelAndChangeDB;   //选择并切换数据库
end;

procedure TFrmMain.sxjfmnuClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmSXJFMng, FrmSXJFMng, Self);
  FreeWait;
end;

procedure TFrmMain.TbFontSizeClick(Sender: TObject);
var
  sFsize:string;
begin
  sFsize:=IntToStr(Self.Font.Size);
  if InputQuery('设置字体尺寸','字号',sFsize)=False then Exit;
  if StrToIntDef(sFsize,0)<9 then begin
    MessageError('显示字体字号大小不能小于 9 号!');
    Exit;
  end;
  SetINI('配置','字体显示字号',sFsize,'System.Ini');
  SetInterfaceFontSize(StrToIntDef(sFsize,9));

end;

Procedure TFrmMain.TbMsgClick(Sender: TObject);
Begin
//  OpenAsMdiForm(TFrmBase, FrmBase, Self);
//  FrmBase.Caption := '（未领料）领料单消息';
//  LoadMsgCenter(FrmBase, True, True);   //装载消息中心(父窗口控件；是否强制显示；是否仅显示（未领料）领料单消息)
  MsgPnl.Visible:=not MsgPnl.Visible;
  TbMsg.Down:=MsgPnl.Visible;
End;

procedure TFrmMain.JhddMnuClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmJhddspmxMng, FrmJhddspmxMng, Self);
  FreeWait;
end;

Procedure TFrmMain.JlHxdMnuClick(Sender: TObject);
Var
  frmHXD: TFrmHXD_LR;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  frmHXD := TFrmHXD_LR.Create(self);
  With frmHXD Do Begin
    showmodal;
    Free;
  End;
End;

Procedure TFrmMain.DjHxdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmHxdMng, FrmHxdMng, Self);
//Var
//  hxddj: TfrmHXD_REG;
//Begin
//  SaveMenuClick(Sender); //保存操作菜单日志
//  hxddj := TFrmHXD_Reg.Create(self);
//  With hxddj Do Begin
//    ZDepth := 1;
//    showmodal;
//    Free;
//  End;
End;

Procedure TFrmMain.HxdThMnuClick(Sender: TObject);
Var
  hxddj: TfrmHXD_REG;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  hxddj := TFrmHXD_Reg.Create(self);
  With hxddj Do Begin
    Caption := '核销单退回';
    ZDepth := 2;
    Showmodal;
    Free;
  End;
End;

Procedure TFrmMain.W1Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmWfJGDMng, FrmWfJGDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.WjTsMnuClick(Sender: TObject);
Var
  hxddj: TfrmHXD_REG;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  hxddj := TFrmHXD_Reg.Create(self);
  With hxddj Do Begin
    Caption := '登记退税资料';
    ZDepth := 4;
    showmodal;
    Free;
  End;
End;

Procedure TFrmMain.wkplanMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenWeekPlanMng;  //打开周生产计划
  FreeWait;
End;

Procedure TFrmMain.DjHxMnuClick(Sender: TObject);
Var
  hxddj: TfrmHXD_REG;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  hxddj := TFrmHXD_Reg.Create(self);
  With hxddj Do Begin
    Caption := '核销登记';
    ZDepth := 3;
    showmodal;
    Free;
  End;
End;

Procedure TFrmMain.CxHxdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmHXD_CX, frmHXD_CX, Self);
End;

Procedure TFrmMain.YhyQxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  MyUserMng(MainMenu1);
End;

Procedure TFrmMain.YHZMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenMXZXjYh(ytBank); //打开现金/银行的明细账
  FreeWait;
End;

Procedure TFrmMain.ToolbarButton971Click(Sender: TObject);
Begin
  If GetUser Then Begin //更换用户
    FreshRight; //刷新权限
  End;
End;

Procedure TFrmMain.tbSignClick(Sender: TObject);
Begin
//  MsgPnl.Show;
  ShowSignTaskMng(True);  //显示签审任务（是否强制显示）
End;

Procedure TFrmMain.FormShow(Sender: TObject);
Var
  aRegID: Integer;
  sFsize:string;
Begin
  sFsize:=GetINI('配置','字体显示字号','System.Ini');
  if StrToIntDef(sFsize,0)>9 then begin
    SetInterfaceFontSize(StrToIntDef(sFsize,9));  //设置界面字体字号
  end;
  SvData.siLang1.ActiveLanguage := LngNum;
  VerChkTimer.Enabled := GetINIDef('配置', '升级提示', '', '是') = '是';
//  CIcon1.Hint := Application.Title;
  FreshRight; //刷新权限
  RecMnuClick := Get_Prop('记录每次的菜单操作', '是') = '是';
    //记录每次的菜单操作
  MyInfoMnu.Caption := '我不需要报价提醒(&N) [' + PUserName + ']';
  MyInfoMnu.Checked := Get_Prop(PuserName + '需报价提醒', '否') <> '是';

  aRegID := ChkYearRegist; //检查注册数据
  If (RegistOK = False) Or (aRegID <= 0) Then Begin
    getRegInput;
    aRegID := ChkYearRegist; //检查注册数据
    If (RegistOK = False) Or (aRegID <= 0) Then Begin
      regMnu.Visible := True;
      LockTimer.Enabled := True;
    End;
  End
  Else Begin
    LoadMsgCenter(MsgPnl); //装载消息中心
  End;
  cxTab1.Tabs.Clear;
  RePosMsgPnl; //重新刷新消息框的位置
End;

Procedure TFrmMain.FPOutMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFPOutMng, FrmFPOutMng, Self);
  FreeWait;
End;

Procedure TFrmMain.EmpMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmEmploMng, FrmEmploMng, Self);
  FreeWait;
End;

Procedure TFrmMain.ExamTimerTimer(Sender: TObject);
var
  AutoFrmClass:string;
Begin
  ExamTimer.Enabled := False;
  ShowSignTaskMng(False);  //显示签审任务（是否强制显示）
  if DefaDataBase<>'ZTEX' then begin
    SelAndChangeDB;   //选择并切换数据库
  end;
  AutoFrmClass:=GetINI('启动后','自动打开的模块','');
  if SameText('TFrmSMedtSL',AutoFrmClass)=True then begin
    CtdSMEdtSL(Self);  //扫码修改数量
  end else
  if SameText('TFrmSCRKSM',AutoFrmClass)=True then begin
    SCRKSCan(Self);  //生产入库扫码
  end else
  if SameText('TFrmCKRCKSM',AutoFrmClass)=True then begin
    CKRCKSCan();  //仓库入出库扫码
  end;
End;

Procedure TFrmMain.ExitMnuClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmMain.fhsqdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFhSqdMng, FrmFhSqdMng, Self);
  FreeWait;
End;

Procedure TFrmMain.R2Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmRKDMng, FrmRKDMng, Self);
  FrmRKDMng.MyDocType := '入库单';
  FreeWait;
End;

Procedure TFrmMain.ReLoginMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  If GetUser Then Begin //更换用户
    FreshRight; //刷新权限
  End;
End;

Procedure TFrmMain.RePosMsgPnl;
Var
  toLeft, toTop: Integer;
Begin
  toLeft := Self.Width - MsgPnl.Width - Self.BorderWidth * 2 - 30;
  toTop := Self.Height - MsgPnl.Height - StatusBar.Height - Self.BorderWidth * 2 - 60;

  MsgPnl.Left := toLeft;
  MsgPnl.Top := toTop;
End;

Procedure TFrmMain.GwKhMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmAdvClient, FrmAdvClient, Self);
End;

Procedure TFrmMain.GnKhMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmAdvClient := TFrmAdvClient.Create(Self);
  With FrmAdvClient Do Begin
    IsChina := True;
    FormStyle := FsMdiChild;
    ShowMdiForm(FrmAdvClient, Self);
  End;
End;

Procedure TFrmMain.NewDzMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  If Get_Prop('外销合同打开时的方式', '列表方式') = '列表方式' Then
    OpenAsMdiForm(TFrmBillEdtMng, FrmBillEdtMng, Self)
  Else
    OpenBill('');
  FreeWait;
End;

Procedure TFrmMain.NkhkfgzClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmClientTrackMng, FrmClientTrackMng, Self);
  FreeWait;
End;

Procedure TFrmMain.OpenDzMnuClick(Sender: TObject);
Var
  OpenIvc: String;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenIvc := Trim(SelBillDlg); //打开的单证号
  If OpenIvc <> '' Then Begin
    OpenBill(OpenIvc);
  End;
End;

Procedure TFrmMain.OrderTransferMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDDScCTDMng, FrmDDScCTDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.OthYFRecMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmQtYfMng, FrmQtYfMng, Self);
End;

Procedure TFrmMain.DyDzMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  { TODO -o蔡永良 : 修改单证打印为MDI }
  //  OpenFormModal(TFrmSelDz, FrmSelDz, Self);
  //  FrmSelDz:=TFrmSelDz.Create(Application);
  //  FrmSelDz.FormStyle := fsMdiChild ;
  //  FrmSelDz.Show ;
  OpenAsMdiForm(TFrmSelDz, FrmSelDz, Self, False);
End;

Procedure TFrmMain.DzddMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDzddMng, FrmDzddMng, Self);
  FreeWait;
End;

Procedure TFrmMain.ZyJlMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmShippingRecord, FrmShippingRecord, Self);
End;

Procedure TFrmMain.GxttMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmCompanyInfo, FrmCompanyInfo, Self);
End;

Procedure TFrmMain.gzdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmGZDMng, FrmGZDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.TdCyMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmHYGKXX, FrmHYGKXX, Self);
End;

Procedure TFrmMain.thdmnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCKDMng, FrmCKDMng, Self);
  FrmCKDMng.MyDocType := '退货单';
  FrmCKDMng.CKD_LX := NM_CKD;
  FreeWait;
End;

procedure TFrmMain.tmKccxMnuClick(Sender: TObject);
begin
  ShowTMKC('');  //显示条码库存
end;

Procedure TFrmMain.BjdLrMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  If Get_Prop('报价单打开时的方式', '列表方式') = '列表方式' Then
    OpenAsMdiForm(TFrmBjdMng, FrmBjdMng, Self)
  Else
    OpenAsMdiForm(TFrmbjd, Frmbjd, Self);
  FreeWait;
End;

Procedure TFrmMain.NxHtLrMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  If Get_Prop('内销合同打开时的方式', '列表方式') = '列表方式' Then
    OpenAsMdiForm(TFrmTradeGNMng, FrmTradeGNMng, Self)
  Else
    OpenAsMDIForm(TFrmNxHt, FrmNxHt, self);
  FreeWait;
End;

Procedure TFrmMain.KjLrMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFExpress, FExpress, Self);
End;

procedure TFrmMain.KMN17Click(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmKmMLMng, FrmKmMLMng, Self);
end;

Procedure TFrmMain.KPTz1Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmKptzMng, FrmKptzMng, Self);
End;

Procedure TFrmMain.KjCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFQuery, FQuery, Self);
End;

Procedure TFrmMain.MjhtMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmQTHTMng, FrmQTHTMng, Self);

 // OpenAsMdiForm(TFModel, FModel, Self);
End;

Procedure TFrmMain.CGJGHTMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenCGJGHTMng((Sender As TMenuItem).Hint); //打开采购加工合同列表
  FreeWait;
End;

Procedure TFrmMain.cgsqMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCGSQMng, FrmCGSQMng, Self);
  FreeWait;
End;

Procedure TFrmMain.cgtclMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenCGJGHTMng((Sender As TMenuItem).Hint); //打开采购加工合同列表
  FreeWait;
End;

Procedure TFrmMain.changeDatemnuClick(Sender: TObject);
Begin
  OpenFormModal(TFrmChangeDate, FrmChangeDate, Self);
End;

Procedure TFrmMain.MLDGMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmMLDGHTMng, FrmMLDGHTMng, Self);
  FreeWait;
End;

Procedure TFrmMain.MLJGMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmMLJGDMng, FrmMLJGDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.MLJHMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmMLJHMng, FrmMLJHMng, Self);
  FreeWait;
End;

procedure TFrmMain.mnuAMBSLClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmAMBslb, FrmAMBslb, Self);
  FreeWait;
end;

procedure TFrmMain.mnuAMZ1Click(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmAmzOrderMng, FrmAmzOrderMng, Self);
  FreeWait;
end;

procedure TFrmMain.mnuBlSQBClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmBLsqdMng, FrmBLsqdMng, Self);
  FreeWait;
end;

procedure TFrmMain.mnuCBHSBClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCostChk, FrmCostChk, Self);
  FreeWait;
end;

Procedure TFrmMain.mnucjklClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCJKLDMng, FrmCJKLDMng, Self);
  FreeWait;
End;

procedure TFrmMain.mnuclbgClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCTDtoExcelMng, FrmCTDtoExcelMng, Self);
  FreeWait;
end;

Procedure TFrmMain.MnuDDHSQClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDDHMng, FrmDDHMng, Self);
  FreeWait;
End;

Procedure TFrmMain.mnuDDreviewClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDDreviewMng, FrmDDreviewMng, Self);
  FreeWait;
End;

procedure TFrmMain.MnuFHDClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFhdMng, FrmFhdMng, Self);
  FreeWait;
end;

procedure TFrmMain.MnuFhJHClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFHJHMng, FrmFHJHMng, Self);
  FreeWait;
end;

procedure TFrmMain.mnuFJCHDClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmJCHDMng, FrmJCHDMng, Self);
  FreeWait;
end;

Procedure TFrmMain.MnuHJDMxClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmHJDMng, FrmHJDMng, Self);
  FreeWait;
End;

procedure TFrmMain.MnuJCwkrjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFacWorkPlan,FrmFacWorkPlan,Self);
end;

procedure TFrmMain.mnuKCkwCXClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCPKCkwCx,FrmCPKCkwCx,Self);
end;

procedure TFrmMain.MnukgchtzdClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmKGchTzdMng, FrmKGchTzdMng, Self);
end;

procedure TFrmMain.MnuMaterialLibClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmMaterialLibrary, FrmMaterialLibrary, Self);
end;

procedure TFrmMain.mnumlcrkrptClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCRKmlrpt, FrmCRKmlrpt, Self);
  FreeWait;
end;

Procedure TFrmMain.mnuMLJDBClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmMLJDB, FrmMLJDB, Self);
  FreeWait;
End;

Procedure TFrmMain.MnuN46Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCKDMng, FrmCKDMng, Self);
  FrmCKDMng.CKD_LX := ML_LLD;
  FreeWait;
End;

Procedure TFrmMain.MnuN47Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCKDMng, FrmCKDMng, Self);
  FrmCKDMng.CKD_LX := FL_LLD;
  FreeWait;
End;

Procedure TFrmMain.mnuNewHJDClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmHJD2Mng, FrmHJD2Mng, Self);
  FreeWait;
End;

procedure TFrmMain.mnuPMCchjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPMCCHJH;  //打开PMC出货计划
end;

procedure TFrmMain.mnuPMCcjzjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPMCWeekGxSCJH(TMenuItem(Sender).Hint);  //打开PMC工序周生产计划
end;

procedure TFrmMain.mnuPMCscjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPMCMonSCJH;  //打开PMC月生产计划
end;

procedure TFrmMain.mnuPMCZscjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPMCWeekSCJH;  //打开PMC周生产计划
end;

procedure TFrmMain.mnuPriceSQClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmPriceSQ, FrmPriceSQ, Self);
  FreeWait;
end;

procedure TFrmMain.MnuRckSMClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  CKRCKSCan();  //仓库入出库扫码
end;

Procedure TFrmMain.MnuSCCLBGClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCLHZB, FrmCLHZB, Self);
  FreeWait;
End;

Procedure TFrmMain.MnuScddGZDClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmSCDDGzd, FrmSCDDGzd, Self);
  FreeWait;
End;

procedure TFrmMain.mnuSCSMLogClick(Sender: TObject);
begin
  OpenSCSMLog;   //打开生产扫码记录
end;

procedure TFrmMain.mnuSCSMRKClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  SCRKSCan(Self);  //生产入库扫码
end;

procedure TFrmMain.mnuscTaskClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCtdTask, FrmCtdTask, Self);
  FreeWait;
end;

procedure TFrmMain.mnuSMEdtClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  CtdSMEdtSL(Self);  //扫码修改数量
end;

procedure TFrmMain.mnuSyncClick(Sender: TObject);
begin
  FrmDataSync:=TFrmDataSync.Create(Application);
  FrmDataSync.ShowModal;
  FrmDataSync.Free;
end;

procedure TFrmMain.mnuTmKCBClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmTMKccx, FrmTMKccx, Self);
  FreeWait;
end;

Procedure TFrmMain.MnuXPRECClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmXPRecMng, FrmXPRecMng, Self);
  FreeWait;
End;

Procedure TFrmMain.mnuxsckmngClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmSalesMng, FrmSalesMng, Self);
  FreeWait;
End;

procedure TFrmMain.MnuYPKFClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmYPKfdMng, FrmYPKfdMng, Self);
  FreeWait;
end;

procedure TFrmMain.mnuYWchdClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmYWchdKWPP, FrmYWchdKWPP, Self);
  FreeWait;
end;

Procedure TFrmMain.MnyGYSinClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmGYSinquireMng, FrmGYSinquireMng, Self);
  FreeWait;
End;

procedure TFrmMain.MsgPnlDblClick(Sender: TObject);
begin
  MsgPnl.Hide;
end;

Procedure TFrmMain.MsgPnlMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  If Button = mbLeft Then Begin
    FisMouseDown := True;
    FOldMouseX := X;
    FoldMouseY := Y;
  End;
End;

Procedure TFrmMain.MsgPnlMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Begin
  If FisMouseDown = False Then
    Exit;
//  MsgPnl.Left := MsgPnl.Left + X - FOldMouseX;
//  MsgPnl.Top := MsgPnl.Top + Y - FoldMouseY;
End;

Procedure TFrmMain.MsgPnlMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  FisMouseDown := False;
//  SetReg('', 'MsgPanelLeft', IntToStr(MsgPnl.Left));
//  SetReg('', 'MsgPanelTop', IntToStr(MsgPnl.Top));
End;

Procedure TFrmMain.DDCBMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmCbCsNew, FrmCbCsNew, Self);
End;

Procedure TFrmMain.ZjlCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtCx := TFrmHtCx.Create(Self);
  FrmHtCx.FInnerManType := 0; // InnerManType ;       //总经理查询
  ShowMdiForm(FrmHtCx, Self);
End;

Procedure TFrmMain.BmJlCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtCx := TFrmHtCx.Create(Self);
  FrmHtCx.FInnerManType := 1; // InnerManType ;       //部门经理查询
  ShowMdiForm(FrmHtCx, Self);
End;

Procedure TFrmMain.YwyCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtCx := TFrmHtCx.Create(Self);
  FrmHtCx.FInnerManType := 2; // InnerManType ;       //业务员查询
  ShowMdiForm(FrmHtCx, Self);
End;

Procedure TFrmMain.NetImgClick(Sender: TObject);
Var
  Tempstring: Array[0..79] Of char;
  CallTo: String;
Begin
  CallTo := 'CallTo://61.175.196.166';
  StrPCopy(Tempstring, CallTo);
  OpenObject(Tempstring);
End;

Procedure TFrmMain.NetPrtMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmProductNet, FrmProductNet, Self);
End;

Procedure TFrmMain.YpJxLrMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmSampleMng, FrmSampleMng, Self);
End;

Procedure TFrmMain.YpJxCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmSampleSee, FrmSampleSee, Self);
End;

Procedure TFrmMain.WxhtQsMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtQs := TFrmHtQs.Create(Self);
  FrmHtQs.FSpTyp := 0; {审批类型 如0:外销合同;1:内销合同}
  FrmHtQs.FSpJb := 2; {审批级别  1:主管;2:经理;3:总经理}
  ShowMdiForm(FrmHtQs, Self);
End;

Procedure TFrmMain.WxHtDyMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtQs := TFrmHtQs.Create(Self);
  FrmHtQs.FSpTyp := 0; {审批类型 如0:外销合同;1:内销合同}
  FrmHtQs.FSpJb := 3; {审批级别  1:主管;2:经理;3:总经理}
  ShowMdiForm(FrmHtQs, Self);
End;

Procedure TFrmMain.NxHtQsMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtQs := TFrmHtQs.Create(Self);
  FrmHtQs.FSpTyp := 1; {审批类型 如0:外销合同;1:内销合同}
  FrmHtQs.FSpJb := 2; {审批级别  1:主管;2:经理;3:总经理}
  ShowMdiForm(FrmHtQs, Self);
End;

Procedure TFrmMain.NxHtJlSPMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmHtQs := TFrmHtQs.Create(Self);
  FrmHtQs.FSpTyp := 1; {审批类型 如0:外销合同;1:内销合同}
  FrmHtQs.FSpJb := 3; {审批级别  1:主管;2:经理;3:总经理}
  ShowMdiForm(FrmHtQs, Self);
End;

Procedure TFrmMain.DmkGlMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmDictassistant, FrmDictassistant, Self);
//  OpenAsMdiForm(TfrmCodeSetup, frmCodeSetup, Self);
End;

Procedure TFrmMain.XgMmMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ChangePassWord(PUserName, IsAdmin);
End;

Procedure TFrmMain.XJZMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenMXZXjYh(ytCash); //打开现金/银行的明细账
  FreeWait;
End;

Procedure TFrmMain.HlpConMnuClick(Sender: TObject);
{Var
  HelpFile:String;   }
Begin
  {  HelpFile:=ExtractFilePath(Application.ExeName)+'Help\Etrade.Hlp';
    If Not FileExists(HelpFile) Then
    Begin
       MessageDlg('帮助文件'+HelpFile+'不存在!',mtError,[MbOk],0);
       Exit;
    End;
    Application.HelpFile := HelpFile;
    Application.HelpCommand(HELP_FINDER, 0);     }
End;

Procedure TFrmMain.ZxWjMnuClick(Sender: TObject);
Begin
  OpenAsMdiForm(TFrmReadMe, FrmReadMe, Self);
End;

Procedure TFrmMain.AbtMnuClick(Sender: TObject);
Begin
  With TAboutBox.Create(Self) Do Begin
    ShowModal;
    Free;
  End;
End;

Procedure TFrmMain.YldDjMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  With TFrmYLDNew.Create(Self) Do Begin
    Showmodal;
    Free;
  End;
End;

Procedure TFrmMain.YldCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmYldCx, FrmYldCx, Self);
End;

Procedure TFrmMain.BjdCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmBjdCx := TFrmBjdCx.Create(Self);
  FrmBjdCx.FInnerManType := InnerManType; //总经理查询
  ShowMdiForm(FrmBjdCx, Self);
End;

Procedure TFrmMain.SkMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmInMoneyMng, FrmInMoneyMng, Self);
End;

Procedure TFrmMain.SKRecMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmSKRecMng, FrmSKRecMng, Self);
  FreeWait;
End;

Procedure TFrmMain.FkMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFKRecMng, FrmFKRecMng, Self);
  FreeWait;
End;

Procedure TFrmMain.FLCGMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFLCGMng, FrmFLCGMng, Self);
  FreeWait;
End;

Procedure TFrmMain.FLJHMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFLJHMng, FrmFLJHMng, Self);
  FreeWait;
End;

procedure TFrmMain.LoadimgBGPic;    //从公司数据库加载背景图片
var
  Qry:TAdoQuery;
  sTrm:TStream;
  appMc:string;
begin
  Qry:=CreateAdoQ();
  sTrm:=TMemoryStream.Create;
  try
    imgBGPic.Tag:=1;  //标记已经获取过图片数据
    Qry.SQL.Text:='SELECT TOP 1 APP名称,APP壁纸 FROM 公司名称 WHERE 版权=1 ';
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Close;
      Qry.SQL.Text:='SELECT TOP 1 APP名称,APP壁纸 FROM 公司名称 WHERE 默认=1 ';
      Qry.Open;
      if Qry.IsEmpty then begin
        Qry.Close;
        Qry.SQL.Text:='SELECT TOP 1 APP名称,APP壁纸 FROM 公司名称 ORDER BY ID ';
        Qry.Open;
      end;
    end;
    appMc := GetSS(Qry,'APP名称');
    if appMc<>'' then PAppName := appMc;
    if (Qry.RecordCount>0) and (Qry.FieldByName('APP壁纸').IsNull=False) then begin
      TBlobField(Qry.FieldByName('APP壁纸')).SaveToStream(Strm);
      if appMc<>'' then begin
        PicDrawText(Strm,appMc,4);  //给图片添加文字水印
      end;
      sTrm.Position:=0;
      imgBGPic.Picture.Graphic.LoadFromStream(Strm);
    end;
    Qry.Close;
  finally
    sTrm.Free;
    Qry.Free;
  end;
end;

Procedure TFrmMain.LoadNewMnuClick(Sender: TObject);
Var
  RunApp: String;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  RunApp := 'UploadFile.exe';
  If Not FileExists(RunApp) Then
    RunApp := ExtractFilePath(Application.ExeName) + RunApp;
  If Not FileExists(RunApp) Then Begin
    ShowMessage('上传程序:' + RunApp + '不存在!');
    Exit;
  End;
  WinExec(pAnsiChar(RunApp), 0);
End;

Procedure TFrmMain.YsZkCxMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmYszkCx, FrmYszkCx, Self);
End;

Procedure TFrmMain.yszkgnMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmNxYszkHzb, FrmNxYszkHzb, Self);
End;

Procedure TFrmMain.BjdLrBtnClick(Sender: TObject);
Begin
  If BjdLrMnu.Enabled Then
    BjdLrMnu.Click;
End;

Procedure TFrmMain.BjdCxBtnClick(Sender: TObject);
Begin
//  If BjdCxMnu.Enabled Then
//    BjdCxMnu.Click;
End;

Procedure TFrmMain.QDWXHTBtnClick(Sender: TObject);
Begin
  If WxhtLrMnu.Enabled Then
    WxhtLrMnu.Click;
End;

Procedure TFrmMain.WxZGJLQSBtnClick(Sender: TObject);
Begin
//  If WxHtDyMnu.Enabled Then
//    WxHtDyMnu.Click;
End;

Procedure TFrmMain.NMHTBtnClick(Sender: TObject);
Begin
//  If NxHtLrMnu.Enabled Then
//    NxHtLrMnu.Click;
End;

Procedure TFrmMain.NMjlQSBtnClick(Sender: TObject);
Begin
//  If NxHtJlSPMnu.Enabled Then
//    NxHtJlSPMnu.Click;
End;

Procedure TFrmMain.NewBillBtnClick(Sender: TObject);
Begin
  If NewDzMnu.Enabled Then
    NewDzMnu.Click;
End;

Procedure TFrmMain.O1Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCKDMng, FrmCKDMng, Self);
  FrmCKDMng.MYDocType := '出库单';
  FrmCKDMng.CKD_LX := NM_CKD;
  FreeWait;
End;

Procedure TFrmMain.OpenBillBtnClick(Sender: TObject);
Begin
  If OpenDzMnu.Enabled Then
    OpenDzMnu.Click;
End;

Procedure TFrmMain.PrintBillBtnClick(Sender: TObject);
Begin
  If DyDzMnu.Enabled Then
    DyDzMnu.Click;
End;

Procedure TFrmMain.DepotSearchBtnClick(Sender: TObject);
Begin
  If ZjlCxMnu.Enabled Then
    ZjlCxMnu.Click;
End;

procedure TFrmMain.DfddMnuClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDFDDMng, FrmDFDDMng, Self);
  FreeWait;
end;

Procedure TFrmMain.DfsqMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDFSQMng, FrmDFSQMng, Self);
  FreeWait;
End;

procedure TFrmMain.DhtzMnuClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDHTZMng, FrmDHTZMng, Self);
  FreeWait;
end;

Procedure TFrmMain.InDepotBtnClick(Sender: TObject);
Begin
//  If WxhtNxhtMnu.Enabled Then
//    WxhtNxhtMnu.Click;
End;

Procedure TFrmMain.U1Click(Sender: TObject);
Begin
  OpenUKeyMng; //打开U盾管理器
End;

Procedure TFrmMain.UpdRptMnuClick(Sender: TObject);
Var
  ChkVer: String;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ChkVer := GetAppVer(Application.ExeName);
  UpdateReport(SvData.ADOC, ChkVer); {更新最新版报表}
End;

Procedure TFrmMain.VerChkTimerTimer(Sender: TObject);
Begin
  verChkSpc := verChkSpc + VerChkTimer.Interval;
  If verChkSpc > 10 * 60 * 1000 Then Begin //每隔10分钟检查一次
    verChkSpc := 0;
    If HasNewVer(SvData.ADOC) = True Then Begin
      VerChkTimer.Enabled := False;
      MessageDlg('提示:服务器发现新版本(' + SvrVer + '),请退出系统进行更新', mtInformation, [mbOK], 0);
    End;
  End;
  VerChkTimer.Enabled := False;    //怕影响系统运行，停止中间定时版本检查
End;

Procedure TFrmMain.DjFindMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmHtEcho, FrmHtEcho, Self);
End;

Procedure TFrmMain.DailyMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmSeeDaily, FrmSeeDaily, Self);
End;

Procedure TFrmMain.DataRtMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmSetRight, FrmSetRight, Self);
End;

Procedure TFrmMain.DDYFMngMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenAsMdiForm(TFrmBillYFMng, FrmBillYFMng, Self);
End;

Procedure TFrmMain.MailMnuClick(Sender: TObject);
Var
  RunApp: String;
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  RunApp := 'Mail.exe';
  If Not FileExists(RunApp) Then
    RunApp := ExtractFilePath(Application.ExeName) + RunApp;
  If Not FileExists(RunApp) Then Begin
    ShowMessage('邮件管理程序:' + RunApp + '不存在!');
    Exit;
  End;
  WinExec(pAnsiChar(RunApp + ' /user:' + PuserName), 0);
End;

Procedure TFrmMain.WxhtNxhtMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDDZXQK, FrmDDZXQK, Self);
  FreeWait;
End;

Procedure TFrmMain.CashFlowMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  //OpenQCYEBMng(ytCash); //打开现金账汇总表
  OpenCashAccMng;   //打开现金流水账
  FreeWait;
End;

procedure TFrmMain.N1688DFClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmY1688DfmxMng, FrmY1688DfmxMng, Self);
  FreeWait;
end;

Procedure TFrmMain.N19Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmFPKPMng, FrmFPKPMng, Self);
  FreeWait;
End;

Procedure TFrmMain.N1Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmYHBGMng, FrmYHBGMng, Self);
  FreeWait;
End;

Procedure TFrmMain.N30Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmSampleMng := TFrmSampleMng.Create(Self);
  With FrmSampleMng Do Begin
    FRSta := rsQs;
    ShowMdiForm(FrmSampleMng, Self);
  End;
End;

Procedure TFrmMain.N32Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenRCkQryEdit(); //打开出入库单查询编辑
  FreeWait;
End;

Procedure TFrmMain.CGBjMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmBjdBjMng, FrmBjdBjMng, Self);
  FreeWait;
End;

Procedure TFrmMain.QuitMnuClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmMain.BjdTimer1Timer(Sender: TObject);
Var
  NewCnt: Integer;
  Txt: String;

  Function GetManType: Integer; //根据 PManType 变型获取 ManType 的值
  Var
    Idx: Integer;
  Begin
    Result := -1;
    For Idx := Low(ManTypes) To High(ManTypes) Do Begin
      If SameText(PManType, ManTypes[Idx]) Then Begin
        Result := Idx;
        Break;
      End;
    End;
  End;

Begin
  BjdTimer1.Enabled := False;
  Exit;
  If GetManType <> 0 Then
    Exit;

  BjdTimer1.Enabled := False;
  If Get_Prop(PuserName + '需报价提醒', '否') <> '是' Then Begin
    Exit;
  End;
  If IsBjdInfoMan = False Then Begin //报价单提示信息人员
    Exit;
  End;
  BjdTimer1.Interval := Trunc(1.5 * 60 * 1000);
  NewCnt := GetBjdBjNewIdCount; //发现新的报价记录数
  Try
    If BjdTimer1.Tag = 0 Then Begin
      BjdTimer1.Tag := 1;
      NewCnt := 0;
      If (Get_Prop('仅采购显示报价提示信息', '否') = '是') And (IsCGMan = False) Then Begin
        BjdTimer1.Enabled := True;
        Exit;
      End;
      ShowWait('正在打开[待报价清单]的数据,请等待...');
      OpenAsMdiForm(TFrmBjdBjMng, FrmBjdBjMng, Self);
    End;
    Txt := '时间:' + FormatDatetime('hh":"mm":"ss', Now);
    Txt := Txt + #13#10 + '有 [' + Inttostr(BjdNoOkCnt) + ']条报价单未完成报价';
    If NewCnt > 0 Then Begin
//      CIcon1.CycleIcons := True;
      Txt := Txt + #13#10 + '有[' + Inttostr(NewCnt) + ']条新的报价单等待报价!';
    End;
    If (QxMnu.Checked = False) And (NewCnt > 0) Then
      Bleep(bOK); //声音提示
//    CIcon1.Hint := Txt;
//    If QxMnu.Checked = False Then Begin
//      If NewCnt > 0 Then
//        CIcon1.ShowBalloonHint('新报价通知', Txt, bitInfo, 60)
//      Else
//        CIcon1.ShowBalloonHint('信息', Txt, bitInfo, 60);
//    End;
  Finally
    BjdTimer1.Enabled := True;
    FreeWait;
  End;
//  ShowMessage('Show BJD Timer END');

End;

Procedure TFrmMain.N37Click(Sender: TObject);
Var
  NewCnt: Integer;
  Txt: String;
Begin
  Try
    BjdTimer1.Enabled := False;
    NewCnt := GetBjdBjNewIdCount; //发现新的报价记录数
    Txt := '时间:' + FormatDatetime('hh":"mm":"ss', Now);
    Txt := Txt + #13#10 + '有 [' + Inttostr(BjdNoOkCnt) + ']条报价单未完成报价';
    If NewCnt > 0 Then Begin
      Txt := Txt + #13#10 + '有[' + Inttostr(NewCnt) + ']条新的报价单等待报价!';
      Bleep(bOK);
    End;
//    CIcon1.CycleIcons := True;
//    CIcon1.Hint := Txt;
//    If NewCnt > 0 Then
//      CIcon1.ShowBalloonHint('新报价通知', Txt, bitInfo, 60)
//    Else
//      CIcon1.ShowBalloonHint('信息', Txt, bitInfo, 60);
  Finally
    BjdTimer1.Interval := Trunc(1.5 * 60 * 1000);
    BjdTimer1.Enabled := True;
  End;
End;

Procedure TFrmMain.ListBjMnuClick(Sender: TObject);
Begin
  ShowWait('正在打开数据,请等待...');
  OpenAsMdiForm(TFrmBjdBjMng, FrmBjdBjMng, Self);
  FreeWait;
End;

Procedure TFrmMain.MycgBj_MnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmMYCGBJMng, FrmMYCGBJMng, Self);
  FreeWait;
End;

Procedure TFrmMain.MyInfoMnuClick(Sender: TObject);
Var
  Sets: String;
Begin
  MyInfoMnu.Checked := Not MyInfoMnu.Checked;
  If MyInfoMnu.Checked Then Begin
    Sets := '否';
    BjdTimer1.Enabled := False;
//    CIcon1.Hint := application.Title;
  End
  Else Begin
    Sets := '是';
    BjdTimer1.Enabled := True;
  End;
  Set_Prop(PuserName + '需报价提醒', Sets);
End;

procedure TFrmMain.PmcFLyjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPmcFLMonJH;  //打开PMC面料月计划
end;

procedure TFrmMain.PMCFlZjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPmcFLWeekJH('');  //打开PMC辅料周计划
end;

procedure TFrmMain.PMCmlgxWkJHClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPmcMLGxWeekJH;  //打开PMC面料工序周计划
end;

procedure TFrmMain.PMCmlyjhClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  OpenPmcMlMonJH;  //打开PMC面料月计划
end;

Procedure TFrmMain.PopupMenu1Popup(Sender: TObject);
Begin
  MyInfoMnu.Caption := '我不需要报价提醒(&N) [' + PUserName + ']';
  MyInfoMnu.Checked := Get_Prop(PuserName + '需报价提醒', '是') <> '是';
End;

Procedure TFrmMain.YhzHzbMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenBankHzbMng;   //打开出纳报告单
  FreeWait;
End;

Procedure TFrmMain.LockTimerTimer(Sender: TObject);
Begin
  LockTimer.Tag := LockTimer.Tag + 1;
  LockTimer.Enabled := False;
  Try
    Raise ERangeError.CreateFmt('not within the valid range . ', []);
  Finally
    LockTimer.Enabled := True;
    If LockTimer.Tag > 10 Then Begin
      Application.Terminate;
    End;
  End;
End;

Procedure TFrmMain.N39Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmYfzkHz, FrmYfzkHz, Self);
  FreeWait;
End;

Procedure TFrmMain.N46Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmCKDMng, FrmCKDMng, Self);
  FrmCKDMng.CKD_LX := NET_LLD;
  FreeWait;
End;

Procedure TFrmMain.N50Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmGZDXZMng, FrmGZDXZMng, Self);
  FreeWait;
End;

Procedure TFrmMain.N54Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmXSHTMng, FrmXSHTMng, Self);
  FreeWait;
End;

Procedure TFrmMain.N60Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmBDRequestMng, FrmBDRequestMng, Self);
  FreeWait;
End;

Procedure TFrmMain.FKSQDMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  If SameText('PHDATA', DefaDataBase) Then Begin
    OpenAsMdiForm(TFrmLKBXMng, FrmLKBXMng, Self);
  End
  Else Begin
    OpenAsMdiForm(TFrmPayRequestMng, FrmPayRequestMng, Self);
  End;
  FreeWait;
End;

Procedure TFrmMain.YfQcmnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmYFZKQCYE, FrmYFZKQCYE, Self);
  FreeWait;
End;

Procedure TFrmMain.HtzfMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmHTZFMng, FrmHTZFMng, Self);
  FreeWait;
End;

Procedure TFrmMain.KCCXMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmKCCx, FrmKCCx, Self);
  FreeWait;
End;

Procedure TFrmMain.kccxnewClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  If SameText('ZTEX', DefaDataBase) = True Then Begin
    OpenAsMdiForm(TFrmKccx2, FrmKccx2, Self);
  End
  Else Begin
    OpenAsMdiForm(TFrmKccx3, FrmKccx3, Self);
  End;
  FreeWait;
End;

Procedure TFrmMain.KHTrackMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmKHTrackMng, FrmKHTrackMng, Self);
  FreeWait;
End;

Procedure TFrmMain.KHXJDMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmKhXJDMng, FrmKhXJDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.GCXjdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmGysBjbMng, FrmGysBjbMng, Self);
//  OpenAsMdiForm(TFrmGCXJDMng, FrmGCXJDMng, Self);
  FreeWait;
End;

procedure TFrmMain.H1RkHxHzbClick(Sender: TObject);
begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmScRkHxHZB, FrmScRkHxHZB, Self);
  FreeWait;

end;

Procedure TFrmMain.HdzlMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmHdzlMng, FrmHdzlMng, Self);
  FreeWait;
End;

Procedure TFrmMain.GcXjQRMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmKhGCXJDMng, FrmKhGCXJDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  UnRegisterhotkey(handle, hotkeyid);
  DeleteAtom(HotKeyID);
End;

Procedure TFrmMain.G1Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  FrmGcxjdCx := TFrmGcxjdCx.Create(Self);
  FrmGcxjdCx.FInnerManType := InnerManType; //总经理查询
  ShowMdiForm(FrmGcxjdCx, Self);
End;

Procedure TFrmMain.CHDMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmChd_Wjh, FrmChd_Wjh, Self);
  FreeWait;
End;

Procedure TFrmMain.cjsjtjbMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDDHscMng, FrmDDHscMng, Self);
  FreeWait;
End;

Procedure TFrmMain.ckjctzMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmJcdMng, FrmJcdMng, Self);
  FreeWait;
End;

Procedure TFrmMain.RkdMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmRkdMng, FrmRkdMng, Self);
  FreeWait;
End;

Procedure TFrmMain.D1Click(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmSJFYQDMng, FrmSJFYQDMng, Self);
  FreeWait;
End;

Procedure TFrmMain.BankFlowMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
//  OpenAsMdiForm(TFrmTFHDMng, FrmTFHDMng, Self);
  OpenBankAccMng;   //打开银行流水账
  FreeWait;
End;

Procedure TFrmMain.BCPinMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmBCPRkdMng, FrmBCPRkdMng, Self);
  FreeWait;
End;

Procedure TFrmMain.bcpjyMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmBCPJYMng, FrmBCPJYMng, Self);
  FreeWait;
End;

Procedure TFrmMain.BCPoutMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmBCPCkdMng, FrmBCPCkdMng, Self);
  FreeWait;
End;

Procedure TFrmMain.bgtsCeMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmTSBMng, FrmTSBMng, Self);
  FreeWait;
End;

Procedure TFrmMain.LockDDzxmnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmDDzxLock, FrmDDzxLock, Self);
  FreeWait;
End;

Procedure TFrmMain.gzltjMnuClick(Sender: TObject);
Begin
  SaveMenuClick(Sender); //保存操作菜单日志
  ShowWait('正在打开[' + TranText(Sender) + ']的数据,请等待...');
  OpenAsMdiForm(TFrmGZLTJ, FrmGZLTJ, Self);
  FreeWait;
End;

End.

