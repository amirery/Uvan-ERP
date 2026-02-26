Unit HtCx;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, Buttons, dxPageControl, ComCtrls,
  cxControls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, cxCurrencyEdit, cxCheckBox,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtonEdit, cxDropDownEdit,
  cxPC, cxTextEdit, cxMRUEdit, cxBlobEdit, cxCalendar, cxContainer, cxMaskEdit,
  DateUtils, Base_Frm, TypePublic;

Type
  TFrmHtCx = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    GroupBox1: TGroupBox;
    DataChk1: TRadioButton;
    DataChk2: TRadioButton;
    DataChk3: TRadioButton;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    TotalBtn: TBitBtn;
    ExitBtn: TBitBtn;
    dxPage: TdxPageControl;
    SBar1: TStatusBar;
    TabM1: TdxTabSheet;
    TabM2: TdxTabSheet;
    TabM3: TdxTabSheet;
    Wxht: TADOQuery;
    Wxhts: TDataSource;
    Timer1: TTimer;
    MxPage1: TdxPageControl;
    Tab11: TdxTabSheet;
    Tab12: TdxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1KHBH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1WBBB: TcxGridDBColumn;
    View1ZMYJE: TcxGridDBColumn;
    View1ZRMBJE: TcxGridDBColumn;
    View1XSML: TcxGridDBColumn;
    View1HYYF: TcxGridDBColumn;
    View1SGJE: TcxGridDBColumn;
    View1BXFE: TcxGridDBColumn;
    View1GSFY: TcxGridDBColumn;
    View1KHYJ: TcxGridDBColumn;
    View1QTFY: TcxGridDBColumn;
    View1HJJS: TcxGridDBColumn;
    View1ZTJ: TcxGridDBColumn;
    View1BGSMC: TcxGridDBColumn;
    View1DLGS: TcxGridDBColumn;
    View1MYFS: TcxGridDBColumn;
    View1HJZL: TcxGridDBColumn;
    View1ZMYHL: TcxGridDBColumn;
    View1ZRMBHL: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1SPOK: TcxGridDBColumn;
    View1ZCSJ: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1YDZBL: TcxGridDBColumn;
    View1ZXS: TcxGridDBColumn;
    View1MJFL: TcxGridDBColumn;
    View1ZXFS: TcxGridDBColumn;
    View1KHLXR: TcxGridDBColumn;
    View1KHDZ: TcxGridDBColumn;
    View1KHDH: TcxGridDBColumn;
    View1KHCZ: TcxGridDBColumn;
    View1DZYJ: TcxGridDBColumn;
    View1JGTK: TcxGridDBColumn;
    View1SHFS: TcxGridDBColumn;
    View1SHSM: TcxGridDBColumn;
    View1BJDH: TcxGridDBColumn;
    View1TS: TcxGridDBColumn;
    View1BZFS: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1QYGK: TcxGridDBColumn;
    View1MDGK: TcxGridDBColumn;
    View1SCH: TcxGridDBColumn;
    View1CZ: TcxGridDBColumn;
    View1BXF: TcxGridDBColumn;
    View1BXBL: TcxGridDBColumn;
    View1XZ: TcxGridDBColumn;
    View1ZJYXBH: TcxGridDBColumn;
    View1ZJYXMC: TcxGridDBColumn;
    View1ZJYXZH: TcxGridDBColumn;
    View1BGSKHX: TcxGridDBColumn;
    View1SYR: TcxGridDBColumn;
    View1BCTK: TcxGridDBColumn;
    View1BMBH: TcxGridDBColumn;
    View1YWYBH: TcxGridDBColumn;
    View1SPJL: TcxGridDBColumn;
    View1ZGQM: TcxGridDBColumn;
    View1ZGRQ: TcxGridDBColumn;
    View1ZGYJ: TcxGridDBColumn;
    View1ZGSH: TcxGridDBColumn;
    View1JLQM: TcxGridDBColumn;
    View1JLRQ: TcxGridDBColumn;
    View1JLYJ: TcxGridDBColumn;
    View1JLSH: TcxGridDBColumn;
    View1ZJLQM: TcxGridDBColumn;
    View1ZJLRQ: TcxGridDBColumn;
    View1ZJLYJ: TcxGridDBColumn;
    View1ZJLSH: TcxGridDBColumn;
    View1SYRY: TcxGridDBColumn;
    View1DYCS: TcxGridDBColumn;
    View1DYNR: TcxGridDBColumn;
    View1HTBH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    MxGrid1: TcxGrid;
    MxView1: TcxGridDBTableView;
    MxLevel1: TcxGridLevel;
    WxhtMx: TADOQuery;
    WxhtMxs: TDataSource;
    MxPage2: TdxPageControl;
    Tab21: TdxTabSheet;
    Tab22: TdxTabSheet;
    MxPage3: TdxPageControl;
    Tab31: TdxTabSheet;
    Tab32: TdxTabSheet;
    GridMenu: TcxGridPopupMenu;
    NxHt: TADOQuery;
    NxHts: TDataSource;
    NxHtMx: TADOQuery;
    NxHtMxs: TDataSource;
    dxTabSheet1: TdxTabSheet;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    MxGrid2: TcxGrid;
    MxView2: TcxGridDBTableView;
    MxLevel2: TcxGridLevel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    Level3: TcxGridLevel;
    Bill: TADOQuery;
    Bills: TDataSource;
    BillMx1: TADOQuery;
    BillMx1s: TDataSource;
    BillMx2: TADOQuery;
    BillMx2s: TDataSource;
    MxGrid3: TcxGrid;
    MxView3: TcxGridDBTableView;
    MxLevel3: TcxGridLevel;
    MxGrid4: TcxGrid;
    MxView4: TcxGridDBTableView;
    MxLevel4: TcxGridLevel;
    Label1: TLabel;
    cpggBox: TcxTextEdit;
    GoBtn: TSpeedButton;
    MsgPnl: TAutoPanel;
    pBar: TProgressBar;
    RqChk: TCheckBox;
    KhChK: TCheckBox;
    BmChk: TCheckBox;
    YwyChk: TCheckBox;
    LBChk: TCheckBox;
    CpChk: TCheckBox;
    GbChk: TCheckBox;
    ZdyChk: TCheckBox;
    Label2: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    View2HTLX: TcxGridDBColumn;
    View2HTH: TcxGridDBColumn;
    View2RQ: TcxGridDBColumn;
    View2DDH: TcxGridDBColumn;
    View2GFJC: TcxGridDBColumn;
    View2PMJX: TcxGridDBColumn;
    View2ZSL: TcxGridDBColumn;
    View2ZJE: TcxGridDBColumn;
    View2JHRQ: TcxGridDBColumn;
    View2BMMC: TcxGridDBColumn;
    View2YWYMC: TcxGridDBColumn;
    MxView2HTLX: TcxGridDBColumn;
    MxView2HTH: TcxGridDBColumn;
    MxView2RQ: TcxGridDBColumn;
    MxView2DDH: TcxGridDBColumn;
    MxView2GFJC: TcxGridDBColumn;
    MxView2CPBH: TcxGridDBColumn;
    MxView2CPMC: TcxGridDBColumn;
    MxView2CPGG: TcxGridDBColumn;
    MxView2MF: TcxGridDBColumn;
    MxView2YS: TcxGridDBColumn;
    MxView2HXBH: TcxGridDBColumn;
    MxView2WXCC: TcxGridDBColumn;
    MxView2SL: TcxGridDBColumn;
    MxView2SLDW: TcxGridDBColumn;
    MxView2HSDJ: TcxGridDBColumn;
    MxView2HSJE: TcxGridDBColumn;
    MxView2BZ: TcxGridDBColumn;
    MxView2JHRQ: TcxGridDBColumn;
    MxView2BMMC: TcxGridDBColumn;
    MxView2YWYMC: TcxGridDBColumn;
    MxView2ID: TcxGridDBColumn;
    View3FPH: TcxGridDBColumn;
    View3DBColumn1: TcxGridDBColumn;
    View3DBColumn2: TcxGridDBColumn;
    View3DBColumn3: TcxGridDBColumn;
    View3DBColumn4: TcxGridDBColumn;
    View3DBColumn5: TcxGridDBColumn;
    View3DBColumn6: TcxGridDBColumn;
    View3DBColumn7: TcxGridDBColumn;
    View3DBColumn8: TcxGridDBColumn;
    View3DBColumn9: TcxGridDBColumn;
    View3FPSL: TcxGridDBColumn;
    View3FPJE: TcxGridDBColumn;
    View3BGSL: TcxGridDBColumn;
    View3BGJE: TcxGridDBColumn;
    View3DBColumn14: TcxGridDBColumn;
    View3DBColumn15: TcxGridDBColumn;
    View3DBColumn16: TcxGridDBColumn;
    View3DBColumn17: TcxGridDBColumn;
    View3DBColumn18: TcxGridDBColumn;
    View3DBColumn19: TcxGridDBColumn;
    View3DBColumn20: TcxGridDBColumn;
    MxView3FPH: TcxGridDBColumn;
    MxView3DBColumn1: TcxGridDBColumn;
    MxView3DBColumn2: TcxGridDBColumn;
    MxView3DBColumn3: TcxGridDBColumn;
    MxView3DBColumn4: TcxGridDBColumn;
    MxView3DBColumn5: TcxGridDBColumn;
    MxView3DBColumn6: TcxGridDBColumn;
    MxView3DBColumn7: TcxGridDBColumn;
    MxView3DBColumn8: TcxGridDBColumn;
    MxView3DBColumn9: TcxGridDBColumn;
    MxView3DBColumn10: TcxGridDBColumn;
    MxView3DBColumn11: TcxGridDBColumn;
    MxView3DBColumn12: TcxGridDBColumn;
    MxView3SL: TcxGridDBColumn;
    MxView3DBColumn14: TcxGridDBColumn;
    MxView3DBColumn15: TcxGridDBColumn;
    MxView3JE: TcxGridDBColumn;
    MxView3JS: TcxGridDBColumn;
    MxView3DBColumn18: TcxGridDBColumn;
    MxView3DBColumn19: TcxGridDBColumn;
    MxView3DBColumn20: TcxGridDBColumn;
    MxView3DBColumn21: TcxGridDBColumn;
    MxView3DBColumn22: TcxGridDBColumn;
    MxView3DBColumn23: TcxGridDBColumn;
    MxView3DBColumn24: TcxGridDBColumn;
    MxView3DBColumn25: TcxGridDBColumn;
    MxView3DBColumn26: TcxGridDBColumn;
    MxView3DBColumn27: TcxGridDBColumn;
    MxView4FPH: TcxGridDBColumn;
    MxView4DBColumn1: TcxGridDBColumn;
    MxView4DBColumn2: TcxGridDBColumn;
    MxView4DBColumn3: TcxGridDBColumn;
    MxView4DBColumn4: TcxGridDBColumn;
    MxView4DBColumn5: TcxGridDBColumn;
    MxView4DBColumn6: TcxGridDBColumn;
    MxView4DBColumn7: TcxGridDBColumn;
    MxView4DBColumn8: TcxGridDBColumn;
    MxView4DBColumn9: TcxGridDBColumn;
    MxView4DBColumn10: TcxGridDBColumn;
    MxView4DBColumn11: TcxGridDBColumn;
    MxView4DBColumn12: TcxGridDBColumn;
    MxView4DBColumn13: TcxGridDBColumn;
    MxView4SL: TcxGridDBColumn;
    MxView4DBColumn15: TcxGridDBColumn;
    MxView4DBColumn16: TcxGridDBColumn;
    MxView4JE: TcxGridDBColumn;
    MxView4JS: TcxGridDBColumn;
    MxView4DBColumn19: TcxGridDBColumn;
    MxView4DBColumn20: TcxGridDBColumn;
    MxView4DBColumn21: TcxGridDBColumn;
    MxView4DBColumn22: TcxGridDBColumn;
    MxView4DBColumn23: TcxGridDBColumn;
    MxView4DBColumn24: TcxGridDBColumn;
    MxView4DBColumn25: TcxGridDBColumn;
    MxView4DBColumn26: TcxGridDBColumn;
    MxView4DBColumn27: TcxGridDBColumn;
    MxView4DBColumn28: TcxGridDBColumn;
    MxView1HTH: TcxGridDBColumn;
    MxView1DBColumn1: TcxGridDBColumn;
    MxView1DBColumn2: TcxGridDBColumn;
    MxView1DBColumn3: TcxGridDBColumn;
    MxView1DBColumn4: TcxGridDBColumn;
    MxView1DBColumn5: TcxGridDBColumn;
    MxView1DBColumn6: TcxGridDBColumn;
    MxView1DBColumn7: TcxGridDBColumn;
    MxView1DBColumn8: TcxGridDBColumn;
    MxView1DBColumn9: TcxGridDBColumn;
    MxView1DBColumn10: TcxGridDBColumn;
    MxView1DBColumn11: TcxGridDBColumn;
    MxView1DBColumn12: TcxGridDBColumn;
    MxView1DBColumn13: TcxGridDBColumn;
    MxView1DBColumn14: TcxGridDBColumn;
    MxView1DBColumn15: TcxGridDBColumn;
    MxView1CPSL: TcxGridDBColumn;
    MxView1DBColumn17: TcxGridDBColumn;
    MxView1DBColumn18: TcxGridDBColumn;
    MxView1ZJE: TcxGridDBColumn;
    MxView1DBColumn20: TcxGridDBColumn;
    MxView1DBColumn21: TcxGridDBColumn;
    MxView1DBColumn22: TcxGridDBColumn;
    MxView1DBColumn23: TcxGridDBColumn;
    MxView1DBColumn24: TcxGridDBColumn;
    MxView1DBColumn25: TcxGridDBColumn;
    Procedure RqChkClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure DataChk1Click(Sender: TObject);
    Procedure KhChKClick(Sender: TObject);
    Procedure BmChkClick(Sender: TObject);
    Procedure YwyChkClick(Sender: TObject);
    Procedure LBChkClick(Sender: TObject);
    Procedure CpChkClick(Sender: TObject);
    Procedure GbChkClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure ZdyChkClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure Timer1Timer(Sender: TObject);
    Procedure MxPage1Change(Sender: TObject);
    Procedure dxPageChange(Sender: TObject);
    Procedure MxPage2Change(Sender: TObject);
    Procedure MxPage3Change(Sender: TObject);
    Procedure WxhtBeforeOpen(DataSet: TDataSet);
    Procedure WxhtAfterClose(DataSet: TDataSet);
    Procedure WxhtAfterScroll(DataSet: TDataSet);
    Procedure WxhtAfterOpen(DataSet: TDataSet);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure TotalBtnClick(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure MxView1DblClick(Sender: TObject);
    Procedure View2DblClick(Sender: TObject);
    Procedure MxView2DblClick(Sender: TObject);
    Procedure View3DblClick(Sender: TObject);
    Procedure MxView3DblClick(Sender: TObject);
    Procedure MxView4DblClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure View1DataControllerFilterChanged(Sender: TObject);
    procedure View2DataControllerFilterChanged(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  Private
    { Private declarations }
    FWxHtMxSQL: String;
    FNxHtMxSQL: String;
    FAl: String; //定义查询条件时字段的左边附加内容 如 a.
    FDisRun: Boolean; {是否禁止运行代码}
    FDisScrollRun: Boolean; {禁止数据滚动时执行代码}
    FDataType: Integer; {查询的数据范围 0:外销合同;1:采购合同;2:单证数据;}
    FRq: String; {日期的查询条件}
    FKh: String; {客户的查询条件}
    FBM: String; {部门的查询条件}
    FYwy: String; {业务员的查询条件}
    FLB: String; {大类的查询条件}
    FCP: String; {产品的查询条件}
    FGB: String; {国别的查询条件}
    FZdy: String; {自定义的查询条件}

    Procedure ShowMsg(Msg: String = ''); //显示信息
    Procedure HideMsg; //隐藏信息
    Procedure FreshMenu; //切换表格的菜单

    Procedure QueryWxht; //查询外销合同数据
    Procedure QueryNxht; //查询采购加工合同数据
    Procedure QueryBill; //查询单证数据
  Public
    { Public declarations }
    FInnerManType: Integer; {0:总经理;1:部门经理;2:业务员}
  End;

Var
  FrmHtCx: TFrmHtCx;

Implementation

Uses Get_RQ, Get_Client, Get_Dept, Get_User, Get_Lb, Get_Comm, Get_Gb,
  MyPublic, Sv_Data, Values, Get_Cond, Total, PrintGrid, WxHt, Trade_GN,
  uBillInput, CGJGHT_Edt;

{$R *.dfm}

Procedure TFrmHtCx.FreshMenu; //切换表格的菜单
Begin
  Case DxPage.ActivePageIndex Of
    0: Begin
        Case MxPage1.ActivePageIndex Of
          0: GridMenu.Grid := CxGrid1;
          1: GridMenu.Grid := MxGrid1;
        End;
      End;
    1: Begin
        Case MxPage2.ActivePageIndex Of
          0: GridMenu.Grid := CxGrid2;
          1: GridMenu.Grid := MxGrid2;
        End;
      End;
    2: Begin
        Case MxPage2.ActivePageIndex Of
          0: GridMenu.Grid := CxGrid3;
          1: GridMenu.Grid := MxGrid3;
          2: GridMenu.Grid := MxGrid4;
        End;
      End;
  End;
End;

Procedure TFrmHtCx.ShowMsg(Msg: String = ''); //显示信息
Begin
  If MsgPnl.Tag < 1 Then Begin
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
    MsgPnl.Tag := 1;
    MsgPnl.BringToFront;
  End;
  If Not MsgPnl.Visible Then MsgPnl.Visible := True;
  If Msg <> '' Then
    MsgPnl.Caption := Msg;
  Application.ProcessMessages;
End;

Procedure TFrmHtCx.HideMsg; //隐藏信息
Begin
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

Procedure TFrmHtCx.FormCreate(Sender: TObject);
Begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  FInnerManType := -1; {0:总经理;1:部门经理;2:业务员}
  View1.CustRestoreFromIni();
  View2.CustRestoreFromIni();
  View3.CustRestoreFromIni();
  MxView1.CustRestoreFromIni();
  MxView2.CustRestoreFromIni();
  MxView3.CustRestoreFromIni();
  MxView4.CustRestoreFromIni();
  HideDBField;
End;

Procedure TFrmHtCx.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHtCx.FormShow(Sender: TObject);
Begin
  FDisRun {禁止运行代码} := True;
  Case FInnerManType Of
    0: Caption := '数据查询:<总经理查询>';
    1: Caption := '数据查询:<部门经理查询>';
    2: Caption := '数据查询:<业务员查询>';
  End;
  Case FDataType Of
    0: FAl := ''; //定义查询条件时字段的左边附加内容 如 a.
    1: Fal := '';
    2: Fal := 'C.';
    Else
      Fal := '';
  End;
  DxPage.HideTabs := True;
  DxPage.ActivePageIndex := 0;
  MxPage1.ActivePageIndex := 0;
  MxPage2.ActivePageIndex := 0;
  MxPage3.ActivePageIndex := 0;
  If FInnerManType {0:总经理;1:部门经理;2:业务员} = -1 Then FInnerManType := InnerManType;
  FDisRun {禁止运行代码} := False;
  Timer1.Enabled := True;
End;

Procedure TFrmHtCx.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmHtCx.DataChk1Click(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TRadioButton).Tag;
  If FDataType = aTag Then Exit;
  Try
    FDisRun {禁止运行代码} := True;
    FDataType := aTag;
    DxPage.ActivePageIndex := FDataType;
    FRq := ''; {日期的查询条件}
    FKh := ''; {客户的查询条件}
    FBM := ''; {部门的查询条件}
    FYwy := ''; {业务员的查询条件}
    FLB := ''; {大类的查询条件}
    FCP := ''; {产品的查询条件}
    FGB := ''; {国别的查询条件}
    FZdy := ''; {自定义的查询条件}
    RqChk.Checked := False;
    KhChk.Checked := False;
    BmChk.Checked := False;
    YwyChk.Checked := False;
    LBChk.Checked := False;
    CpChk.Checked := False;
    GbChk.Checked := False;
    ZdyChk.Checked := False;
    FDisRun {禁止运行代码} := False;
    SeeBtn.Click;
  Finally
    FDisRun {禁止运行代码} := False;
  End;
End;

Procedure TFrmHtCx.RqChkClick(Sender: TObject);
Var
  OldFrq: String;
Begin
  OldFrq := FRq;
  If RqChk.Checked Then Begin
    FRq := GetRqCond(FDataType, Self, FAl {定义查询条件时字段的左边附加内容 如 a.});
    If Trim(FRq) = '' Then RqChk.Checked := False;
  End
  Else
    FRq := '';
  If FRq = '' Then
    RqChk.Hint := '按日期范围查询数据'
  Else
    RqChk.Hint := FRQ;
  If OldFrq <> FRq Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.KhChKClick(Sender: TObject);
Var
  OldFKh: String;
Begin
  OldFKh := FKh;
  If KhChk.Checked Then Begin
    FKh := GetClient(FDataType, Self, FAl {定义查询条件时字段的左边附加内容 如 a.});
    If Trim(FKh) = '' Then KhChk.Checked := False;
  End
  Else
    FKh := '';
  If FKh = '' Then
    KhChk.Hint := '按客户名称查询数据'
  Else
    KhChk.Hint := FKh;
  If OldFKh <> FKh Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.BmChkClick(Sender: TObject);
Var
  OldFBM: String;
Begin {FBM: 部门的查询条件}
  OldFBm := FBm;
  If BmChk.Checked Then Begin
    FBm := GetDept(Self, FAl {定义查询条件时字段的左边附加内容 如 a.}); {返回定义的部门条件}
    If Trim(FBm) = '' Then BmChk.Checked := False;
  End
  Else
    FBm := '';
  If FBm = '' Then
    BmChk.Hint := '按部门查询数据'
  Else
    BmChk.Hint := FBm;
  If OldFBm <> FBm Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.YwyChkClick(Sender: TObject);
Var
  OldYwy: String;
Begin {FYwy: 业务员的查询条件}
  OldYwy := FYwy;
  If YwyChk.Checked Then Begin
    FYwy := GetUser(Self, FAl {定义查询条件时字段的左边附加内容 如 a.}); {返回定义的业务员条件}
    If Trim(FYwy) = '' Then YwyChk.Checked := False;
  End
  Else
    FYwy := '';
  If FYwy = '' Then
    YwyChk.Hint := '分业务查询数据'
  Else
    YwyChk.Hint := FYwy;
  If OldYwy <> FYwy Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.LBChkClick(Sender: TObject);
Var
  OldFLb: String;
  sAl: String;
Begin
  OldFLb := FLb;
  If fDataType in [1,2] Then
    sal := 'B.'
  Else
    sAl := '';
  If LBChk.Checked Then Begin
    FLB := GetLb(Self, sAl {定义查询条件时字段的左边附加内容 如 a.}); {返回定义类别条件}
    If Trim(FLB) = '' Then LBChk.Checked := False;
  End
  Else
    FLB := '';
  If FLB = '' Then
    LBChk.Hint := '按产品大类查询数据'
  Else
    LBChk.Hint := FLB;
  If OldFLb <> FLb Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.CpChkClick(Sender: TObject);
Var
  OldFCp: String;
  sAl: String;
Begin {FCP: String; 产品的查询条件}
  OldFCp := FCp;
  If fDataType = 2 Then
    sal := 'B.'
  Else
    sAl := '';
  If CPChk.Checked Then Begin
    FCP := GetComm(FDataType, Self, sAl {定义查询条件时字段的左边附加内容 如 a.}); {产品的查询条件}
    If Trim(FCP) = '' Then CPChk.Checked := False;
  End
  Else
    FCP := '';
  If FCP = '' Then
    CPChk.Hint := '按产品名称查询数据'
  Else
    CPChk.Hint := FCP;
  If OldFCp <> FCp Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.GbChkClick(Sender: TObject);
Var
  OldFGb: String;
Begin
  OldFGb := FGb;
  If GbChk.Checked Then Begin
    FGb := GetGb(FDataType, Self, FAl {定义查询条件时字段的左边附加内容 如 a.}); {产品的查询条件}
    If Trim(FGb) = '' Then GbChk.Checked := False;
  End
  Else
    FGb := '';
  If FGb = '' Then
    GbChk.Hint := '按国别查询数据'
  Else
    GbChk.Hint := FGB;
  If OldFGb <> FGb Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.ZdyChkClick(Sender: TObject);
Var
  Tbl, OldZdy: String;
Begin
  OldZdy := FZdy;
  Case FDataType Of {查询的数据范围 0:外销合同;1:采购合同;2:单证数据;}
    0: Tbl := '外销合同';
    1: Tbl := '采购加工合同View';
    2: Tbl := '信用证条款';
    Else Begin
        ZdyChk.Checked := False;
        Exit;
      End;
  End;
  If ZdyChk.Checked Then Begin
    FZdy := GetCond(Tbl, Self, FAl {定义查询条件时字段的左边附加内容 如 a.}); {自定义的查询条件}
    If Trim(FZdy) = '' Then ZdyChk.Checked := False;
  End
  Else
    FZdy := '';
  If FZdy = '' Then
    ZdyChk.Hint := '根据自定义查询条件查询数据'
  Else
    ZdyChk.Hint := FZdy;
  If OldZdy <> FZdy Then SeeBtn.Click; //立即执行查询
End;

Procedure TFrmHtCx.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  SeeBtn.Click;
End;

Procedure TFrmHtCx.MxPage1Change(Sender: TObject);
Begin
  FreshMenu; //切换表格的菜单
  If FDisRun {禁止运行代码} Then Exit;
  Try
    ShowMsg('正在查询数据,请等待...'); //显示信息
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    TotalBtn.Enabled := False;
    Case MxPage1.ActivePageIndex Of
      0:
        If Not WxHt.Active Then WxHt.Open;
      1:
        If Not WxHtMx.Active Then WxHtMx.Open;
    End;
  Finally
    HideMsg;
    SeeBtn.Enabled := True;
    PrintBtn.Enabled := True;
    TotalBtn.Enabled := True;
  End;
End;

Procedure TFrmHtCx.dxPageChange(Sender: TObject);
Begin
  FreshMenu; //切换表格的菜单
  If FDisRun {禁止运行代码} Then Exit;
End;

Procedure TFrmHtCx.MxPage2Change(Sender: TObject);
Begin
  FreshMenu; //切换表格的菜单
  If FDisRun {禁止运行代码} Then Exit;
  Try
    ShowMsg('正在查询数据,请等待...'); //显示信息
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    TotalBtn.Enabled := False;
    Case MxPage2.ActivePageIndex Of
      0:
        If Not NxHt.Active Then NxHt.Open;
      1:
        If Not NxHtMx.Active Then NxHtMx.Open;
    End;
  Finally
    HideMsg;
    SeeBtn.Enabled := True;
    PrintBtn.Enabled := True;
    TotalBtn.Enabled := True;
  End;
End;

Procedure TFrmHtCx.MxPage3Change(Sender: TObject);
Begin
  FreshMenu; //切换表格的菜单
  If FDisRun {禁止运行代码} Then Exit;
  Try
    ShowMsg('正在查询数据,请等待...'); //显示信息
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    TotalBtn.Enabled := False;
    Case MxPage3.ActivePageIndex Of
      0:
        If Not Bill.Active Then Bill.Open;
      1:
        If Not BillMx1.Active Then BillMx1.Open;
      2:
        If Not BillMx2.Active Then BillMx2.Open;
    End;
  Finally
    HideMsg;
    SeeBtn.Enabled := True;
    PrintBtn.Enabled := True;
    TotalBtn.Enabled := True;
  End;
End;

Procedure TFrmHtCx.WxhtBeforeOpen(DataSet: TDataSet);
Begin
  FDisScrollRun := True; {禁止数据滚动时执行代码}
End;

Procedure TFrmHtCx.WxhtAfterOpen(DataSet: TDataSet);
Begin
  FDisScrollRun := False; {禁止数据滚动时执行代码}
End;

Procedure TFrmHtCx.WxhtAfterClose(DataSet: TDataSet);
Begin
  FDisScrollRun := False; {禁止数据滚动时执行代码}
End;

Procedure TFrmHtCx.WxhtAfterScroll(DataSet: TDataSet);
Var
  Hth: String;
Begin
  If FDisScrollRun {禁止数据滚动时执行代码} Then Exit;
  If Not WxHtMx.Active Then Exit;
  Hth := Trim(WxHt.FieldByName('合同号').AsString);
  WxHtMx.Locate('合同号', Hth, [loCaseInsensitive]);
End;

Procedure TFrmHtCx.SeeBtnClick(Sender: TObject);
Begin
  Try
    ShowMsg('正在查询数据,请等待...'); //显示信息
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    TotalBtn.Enabled := False;
    Case FDataType Of
      0: QueryWxht; //查询外销合同数据
      1: QueryNxht; //查询采购加工合同数据
      2: QueryBill; //查询单证数据
    End;
  Finally
    HideMsg;
    SeeBtn.Enabled := True;
    PrintBtn.Enabled := True;
    TotalBtn.Enabled := True;
  End;
End;

Procedure TFrmHtCx.QueryWxht; //查询外销合同数据
Var
  MCond, CpGG: String;
Begin
  CpGG:=Trim(cpggBox.Text);
  With WxHt Do Begin {以下处理主表条件}
    If Active Then Close;
    SQL.Clear;
    Case FInnerManType {0:总经理;1:部门经理;2:业务员} Of
      0: SQL.Add('Where ((ID>0)');
      1: SQL.Add('Where ((部门名称=''' + PBmMC + ''')');
      2: SQL.Add('Where ((业务员名称=''' + PuserName + ''')');
      Else Begin
          ShowMessage('人员权限超出设定范围,请联系系统开发人员!');
          Exit;
        End;
    End;
    SQL.Add(' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )');
    SQL.Add(' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )');
    SQL.Add(' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 ))');
    if YearOf(cxDateEdit1.Date)>1910 then begin
      SQL.Add(' and (Convert(varchar(8),日期,112)>='+AddYH(cxDateEdit1.Date)+')');
    end;
    if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
      SQL.Add(' and (Convert(varchar(8),日期,112)<='+AddYH(cxDateEdit2.Date)+')');
    end;

    If FKh {客户的查询条件} <> '' Then SQL.Add(' And ' + FKh);
    If FBM {部门的查询条件} <> '' Then SQL.Add(' And ' + FBM);
    If FYwy {业务员的查询条件} <> '' Then SQL.Add(' And ' + FYwy);
    If FGB {国别的查询条件} <> '' Then SQL.Add(' And ' + FGb);
    If FZdy {自定义的查询条件} <> '' Then SQL.Add(' And ' + FZdy);
    SQL.Add(AddKhJcLimitCond('.',''));
    MCond := Trim(SQL.Text); {记忆主表的条件}
    If FLB {大类的查询条件} <> '' Then Begin
      SQL.Add(' And (合同号 In (Select 合同号 From 外销合同明细 Where ' + FLb + '))');
    End;
    If FCP {产品的查询条件} <> '' Then Begin
      SQL.Add(' And (合同号 In (Select 合同号 From 外销合同明细 Where ' + FCP + '))');
    End;
    if CpGG<>'' then begin
      SQL.Add(' And (合同号 In (Select 合同号 From 外销合同明细 Where 产品规格 like ''%'+CpGG + '%''))');
    end;

    SQL.Insert(0, 'Select 合同号,日期,客户编号,客户简称,客户名称,客户订单号,国别,价格条款,付款方式,包装方式,合计件数,合计数量,外币币别,合计金额,收购金额,保险费额,公司费用,海运运费,');
    SQL.Insert(1, '客户佣金,其他费用,销售毛利,装箱方式,本公司名称,装船时间,运输方式,起运港口,目的港口,部门名称,业务员名称,业务提示,采购数量,采购完成');
    SQL.Insert(2, ' From 外销合同');
    SQL.Add('Order By 日期 DESC ');
  End;

  With WxHtMx Do Begin {以下处理从表条件}
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From 外销合同明细';
    SQL.Add('Where (ID>0)');
    If FLB {大类的查询条件} <> '' Then SQL.Add(' And ' + FLb);
    If FCP {产品的查询条件} <> '' Then SQL.Add(' And ' + FCp);
    if Trim(CpGG)<>'' then begin
      SQL.Add('and 产品规格 like ''%'+CpGG+'%''');
    end;

    If Trim(MCond) <> '' Then Begin
      SQL.Add(' And 合同号 in (Select 合同号 From 外销合同 ' + MCond + ')');
    End;
    FWxHtMxSQL := SQL.Text;
    SQL.Add('Order By 合同号,产品编号');
  End;
  Try
    Screen.Cursor := crSQLWait;
    Try
      If (FLB <> '') Or (FCp <> '') Then
        MxPage1.ActivePageIndex := 1
      Else
        MxPage1.ActivePageIndex := 0;
      Case MxPage1.ActivePageIndex Of
        0: Begin
            Wxht.Open;
            Wxht.Last;
            Wxht.First;
          End;
        1: Begin
            WxhtMx.Open;
            WxhtMx.Last;
            WxhtMx.First;
          End;
      End;
    Except
      CopyTo(Wxht.SQL.Text + #13 + WxhtMx.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmHtCx.QueryNxht; //查询采购加工合同数据
Var
  MCond, CpGG: String;
Begin
  CpGG:=Trim(cpggBox.Text);
  With NxHt Do Begin {以下处理主表条件}
    If Active Then Close;
    SQL.Clear;
    Case FInnerManType {0:总经理;1:部门经理;2:业务员} Of
      0: SQL.Add('Where ((ID>0)');
      1: SQL.Add('Where ((部门名称=''' + PBmMC + ''')');
      2: SQL.Add('Where ((业务员名称=''' + PuserName + ''')');
      Else Begin
          ShowMessage('人员权限超出设定范围,请联系系统开发人员!');
          Exit;
        End;
    End;
    SQL.Add(' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )');
    SQL.Add(' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )');
    SQL.Add(' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 ))');
    if YearOf(cxDateEdit1.Date)>1910 then begin
      SQL.Add(' and (Convert(varchar(8),日期,112)>='+AddYH(cxDateEdit1.Date)+')');
    end;
    if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
      SQL.Add(' and (Convert(varchar(8),日期,112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    If FKh {客户的查询条件} <> '' Then SQL.Add(' And ' + FKh);
    If FBM {部门的查询条件} <> '' Then SQL.Add(' And ' + FBM);
    If FYwy {业务员的查询条件} <> '' Then SQL.Add(' And ' + FYwy);
    If FGB {国别的查询条件} <> '' Then SQL.Add(' And ' + FGb);
    If FZdy {自定义的查询条件} <> '' Then SQL.Add(' And ' + FZdy);
    SQL.Add(AddKhJcLimitCond('.',''));
    MCond := Trim(SQL.Text); {记忆主表的条件}
    If FLB {大类的查询条件} <> '' Then Begin
      SQL.Add(' And (合同号 In (Select 合同号 From 采购加工合同明细 Where ' + FLb + '))');
    End;
    If FCP {产品的查询条件} <> '' Then Begin
      SQL.Add(' And (合同号 In (Select 合同号 From 采购加工合同明细 Where ' + FCP + '))');
    End;
    if CpGG<>'' then begin
      SQL.Add(' And (合同号 In (Select 合同号 From 采购加工合同明细 Where 产品规格 like ''%'+CpGG + '%''))');
    end;

    SQL.Insert(0, 'Select * From 采购加工合同View');
    SQL.Add('Order By 日期 DESC ');
  End;

  With NxHtMx Do Begin {以下处理从表条件}
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From  采购加工合同明细View ';
    SQL.Add('Where ID>0 ');
    If FLB {大类的查询条件} <> '' Then SQL.Add(' And ' + FLb);
    If FCP {产品的查询条件} <> '' Then SQL.Add(' And ' + FCp);
    if Trim(CpGG)<>'' then begin
      SQL.Add('and 产品规格 like ''%'+CpGG+'%''');
    end;

    If Trim(MCond) <> '' Then Begin
      SQL.Add(' And 合同号 in (Select 合同号 From 采购加工合同 ' + MCond + ')');
    End;
    FNxHtMxSQL := SQL.Text;
    SQL.Add('Order By 合同号,产品编号');
  End;
  Try
    Screen.Cursor := crSQLWait;
    Try
      If (FLB <> '') Or (FCp <> '') Then
        MxPage2.ActivePageIndex := 1
      Else
        MxPage2.ActivePageIndex := 0;
      Case MxPage2.ActivePageIndex Of
        0: Begin
            NxHt.Open;
            NxHt.Last;
            NxHt.First;
          End;
        1: Begin
            NxHtMx.Open;
            NxHtMx.Last;
            NxHtMx.First;
          End;
      End;
    Except
      CopyTo(NxHt.SQL.Text + #13 + NxHtMx.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmHtCx.QueryBill; //查询单证数据
Var
  MCond, CpGG: String;
Begin
  CpGG:=Trim(cpggBox.Text);
  With Bill Do Begin {以下处理主表条件}
    If Active Then Close;
    SQL.Clear;
    SQL.Add('Where (1=1) ');
    if not (IsManager or IsAdmin) then begin
      Case FInnerManType {0:总经理;1:部门经理;2:业务员} Of
        0: SQL.Add(' and ((1=1)');
        1: SQL.Add(' and ((部门名称=''' + PBmMC + ''')');
        2: SQL.Add(' and ((业务员名称=''' + PuserName + ''')');
        Else Begin
            ShowMessage('人员权限超出设定范围,请联系系统开发人员!');
            Exit;
          End;
      End;
      SQL.Add(' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )');
      SQL.Add(' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )');
      SQL.Add(' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 ))');
    end;
    if YearOf(cxDateEdit1.Date)>1910 then begin
      SQL.Add(' and (Convert(varchar(8),发票日期,112)>='+AddYH(cxDateEdit1.Date)+')');
    end;
    if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
      SQL.Add(' and (Convert(varchar(8),发票日期,112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    If FKh {客户的查询条件} <> '' Then SQL.Add(' And ' + FKh);
    If FBM {部门的查询条件} <> '' Then SQL.Add(' And ' + FBM);
    If FYwy {业务员的查询条件} <> '' Then SQL.Add(' And ' + FYwy);
    If FGB {国别的查询条件} <> '' Then SQL.Add(' And ' + FGb);
    If FZdy {自定义的查询条件} <> '' Then SQL.Add(' And ' + FZdy);
    SQL.Add(AddKhJcLimitCond('.','客户简称'));
    MCond := Trim(SQL.Text); {记忆主表的条件}

    If FLB {大类的查询条件} <> '' Then Begin
      SQL.Add(' And (发票号 In (Select 发票号 From 明细数据一 Where ' + FLb + '))');
    End;
    If FCP {产品的查询条件} <> '' Then Begin
      SQL.Add(' And (发票号 In (Select 发票号 From 明细数据一 Where ' + FCP + '))');
    End;
    if CpGG<>'' then begin
      SQL.Add(' And (发票号 In (Select 发票号 From 明细数据一  Where 产品规格 like ''%'+CpGG + '%''))');
    end;

    SQL.Insert(0, 'Select * From 信用证条款VIEW');
    SQL.Add('Order By 发票日期 DESC ');
  End;
  With BillMx1 Do Begin {以下处理从表条件}
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From 明细数据一View ';
    SQL.Add('Where (1=1) ');
    If FLB {大类的查询条件} <> '' Then SQL.Add(' And ' + FLb);
    If FCP {产品的查询条件} <> '' Then SQL.Add(' And ' + FCp);
    if Trim(CpGG)<>'' then begin
      SQL.Add('and 产品规格 like ''%'+CpGG+'%''');
    end;
    If Trim(MCond) <> '' Then Begin
      SQL.Add(' And 发票号 in (Select 发票号 From 信用证条款VIEW ' + MCond + ')');
    End;
    SQL.Add('Order By 发票号,产品名称');
  End;
  With BillMx2 Do Begin {以下处理从表条件}
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From 明细数据二VIEW ';
    SQL.Add('Where (1=1) ');
    If FLB {大类的查询条件} <> '' Then SQL.Add(' And ' + FLb);
    If FCP {产品的查询条件} <> '' Then SQL.Add(' And ' + FCp);
    if Trim(CpGG)<>'' then begin
      SQL.Add('and 产品规格 like ''%'+CpGG+'%''');
    end;
    If Trim(MCond) <> '' Then Begin
      SQL.Add(' And 发票号 in (Select 发票号 From 信用证条款VIEW ' + MCond + ')');
    End;
    SQL.Add('Order By 发票号,产品名称');
  End;
  Try
    Screen.Cursor := crSQLWait;
    Try
      If (FLB <> '') Or (FCp <> '') Then
        MxPage3.ActivePageIndex := 1
      Else
        MxPage3.ActivePageIndex := 0;
      Case MxPage3.ActivePageIndex Of
        0: Begin
            Bill.Open;
            Bill.Last;
            Bill.First;
          End;
        1: Begin
            BillMx1.Open;
            BillMx1.Last;
            BillMx1.First;
          End;
        2: Begin
            BillMx2.Open;
            BillMx2.Last;
            BillMx2.First;
          End;
      End;
    Except
      CopyTo(Bill.SQL.Text + #13 + BillMx1.SQL.Text + #13 + BillMx2.SQL.Text);
      ShowADOCError();
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmHtCx.PrintBtnClick(Sender: TObject);
Var
  View: TcxGridDBTableView;
  aTitle: String;
Begin
  View := Nil;
  Case DxPage.ActivePageIndex Of
    0: Begin
        Case MxPage1.ActivePageIndex Of
          0: Begin
              View := View1;
              aTitle := '外销合同成交统计表';
            End;
          1: Begin
              View := MxView1;
              aTitle := '外销合同商品明细统计表';
            End;
        End;
      End;
    1: Begin
        Case MxPage2.ActivePageIndex Of
          0: Begin
              View := View2;
              aTitle := '采购加工合同成交统计表';
            End;
          1: Begin
              View := MxView2;
              aTitle := '采购加工合同商品明细统计表';
            End;
        End;
      End;
    2: Begin
        Case MxPage2.ActivePageIndex Of
          0: Begin
              View := View3;
              aTitle := '明细单数据统计表';
            End;
          1: Begin
              View := MxView3;
              aTitle := '明细单议付商品数据统计表';
            End;
          2: Begin
              View := MxView4;
              aTitle := '明细单报关商品数据统计表';
            End;
        End;
      End;
  End;
  If Not Assigned(View) Then Exit;
  PrintGridView(View, Nil, ATitle, '打印人:' + PUserName + ' 打印日期:' + FormatDateTime('yyyy"-"mm"-"dd', Date));

End;

Procedure TFrmHtCx.TotalBtnClick(Sender: TObject);
Var
  DSet: TDataSet;
  aTitle: String;
Begin
  DSet := Nil;
  Case DxPage.ActivePageIndex Of
    0: Begin
        Case MxPage1.ActivePageIndex Of
          0: Begin
              DSet := Wxht;
              aTitle := '外销合同汇总表';
            End;
          1: Begin
              DSet := WxhtMx;
              aTitle := '外销合同商品明细汇总表';
            End;
        End;
      End;
    1: Begin
        Case MxPage2.ActivePageIndex Of
          0: Begin
              Dset := NxHt;
              aTitle := '采购加工合同汇总表';
            End;
          1: Begin
              DSet := NxHtMx;
              aTitle := '采购加工合同商品明细汇总表';
            End;
        End;
      End;
    2: Begin
        Case MxPage2.ActivePageIndex Of
          0: Begin
              DSet := Bill;
              aTitle := '明细单数据汇总表';
            End;
          1: Begin
              DSet := BillMx1;
              aTitle := '议付商品数据汇总表';
            End;
          2: Begin
              DSet := BillMx2;
              aTitle := '报关商品数据汇总表';
            End;
        End;
      End;
  End;
  If Not Assigned(DSet) Then Exit;

  FrmTotal := TFrmTotal.Create(Self);
  FrmTotal.DataKeyStr := ''; //aTitle ;
  FrmTotal.RqStr := '';
  FrmTotal.MainSet := DSet;
  FrmTotal.DetailSet := Nil;
  FrmTotal.DataSet := DSet;
  FrmTotal.FormStyle := FsMdiChild;
  FrmTotal.Show;

End;

Procedure TFrmHtCx.View1DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  With WxHt Do Begin
    If Not Active Then Exit;
    Hth := Trim(FieldByName('合同号').AsString);
    If Hth = '' Then Exit;
    OpenWxht(Hth,nil, btReadOnly);
  End;
End;

Procedure TFrmHtCx.MxView1DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  With WxHtMx Do Begin
    If Not Active Then Exit;
    Hth := Trim(FieldByName('合同号').AsString);
    If Hth = '' Then Exit;
    OpenWxht(Hth,nil, btReadOnly);
  End;
End;

Procedure TFrmHtCx.View2DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  With NxHt Do Begin
    If Not Active Then Exit;
    Hth := Trim(FieldByName('合同号').AsString);
    If Hth = '' Then Exit;
    OpenCGJGHTEdt('',Hth,nil, btReadOnly);
  End;
End;

Procedure TFrmHtCx.MxView2DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  With NxHtMx Do Begin
    If Not Active Then Exit;
    Hth := Trim(FieldByName('合同号').AsString);
    If Hth = '' Then Exit;
    OpenCGJGHTEdt('',Hth,nil, btReadOnly);
  End;
End;

Procedure TFrmHtCx.View3DblClick(Sender: TObject);
Var
  Fph: String;
Begin
  With Bill Do Begin
    If Not Active Then Exit;
    Fph := Trim(FieldByName('发票号').AsString);
    If Fph = '' Then Exit;
    OpenBill(Fph, nil,False);
  End;
End;

Procedure TFrmHtCx.MxView3DblClick(Sender: TObject);
Var
  Fph: String;
Begin
  With BillMx1 Do Begin
    If Not Active Then Exit;
    Fph := Trim(FieldByName('发票号').AsString);
    If Fph = '' Then Exit;
    OpenBill(Fph,nil, False);
  End;
End;

Procedure TFrmHtCx.MxView4DblClick(Sender: TObject);
Var
  Fph: String;
Begin
  With BillMx2 Do Begin
    If Not Active Then Exit;
    Fph := Trim(FieldByName('发票号').AsString);
    If Fph = '' Then Exit;
    OpenBill(Fph,nil, False);
  End;
End;

Procedure TFrmHtCx.FormDestroy(Sender: TObject);
Begin
  MsgPnl.Caption:='正在保存格式,请稍候...';
  MsgPnl.Color:=clYellow;
  MsgPnl.ShowPnlCenter;
  try
    View1.CustSaveToIni();
    View2.CustSaveToIni();
    View3.CustSaveToIni();
    MxView1.CustSaveToIni();
    MxView2.CustSaveToIni();
    MxView3.CustSaveToIni();
    MxView4.CustSaveToIni();
  finally
    MsgPnl.HidePnl;
  end;
End;

procedure TFrmHtCx.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  View:TcxGridDBTableView;
begin
  if (Key=VK_F4) and Assigned(Self.ActiveControl) and (Self.ActiveControl is TcxGridSite) then begin
     if (Self.ActiveControl as TcxGridSite).GridView is TcxGridDBTableView then begin
       View:=(Self.ActiveControl as TcxGridSite).GridView as TcxGridDBTableView;
       if Assigned(View.DataController.DataSet) and (View.DataController.DataSet is TADOQuery) then begin
         CopyTo((View.DataController.DataSet as TADOQuery).SQL.Text);
         ShowMessage((View.DataController.DataSet as TADOQuery).SQL.Text);
       end;
     end;
  end;
end;

Procedure TFrmHtCx.View1DataControllerFilterChanged(Sender: TObject);
Var
  Flt: String;
Begin
  With WxhtMx, View1.DataController.Filter Do Begin
    Flt := FilterText;
    If Active Then Close;
    SQL.Clear;
    SQL.Text := FWxhtMXSQL; //外销合同明细的查询代码
    If IsFiltering Then Begin
      If Pos('WHERE ', UpperCase(FWxhtMXSQL)) > 0 Then
        SQL.ADD(' And ')
      Else
        SQL.ADD('Where ');
      SQL.Add('合同号 in (Select 合同号 From 外销合同 Where ' + Flt + ')');
    End;
    SQL.Add('Order By 合同号,产品编号');
    Try
      Open;
    Except
      Copyto(SQL.Text);
      ShowADOCError;
    End;
  End;
End;

procedure TFrmHtCx.View2DataControllerFilterChanged(Sender: TObject);
Var
  Flt: String;
Begin
  With NxhtMx, View2.DataController.Filter Do Begin
    Flt := FilterText;
    If Active Then Close;
    SQL.Clear;
    SQL.Text := FNxhtMXSQL; //内销合同明细的查询代码
    If IsFiltering Then Begin
      If Pos('WHERE ', UpperCase(FNxhtMXSQL)) > 0 Then
        SQL.ADD(' And ')
      Else
        SQL.ADD('Where ');
      SQL.Add('b.合同号 in (Select 合同号 From 采购加工合同 Where ' + Flt + ')');
    End;
    SQL.Add('Order By b.合同号,产品编号');
    Try
      Open;
    Except
      Copyto(SQL.Text);
      ShowADOCError;
    End;
  End;
end;

End.

