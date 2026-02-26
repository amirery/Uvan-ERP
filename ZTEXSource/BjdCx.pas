Unit BjdCx;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, Buttons, dxPageControl, ComCtrls,
  cxControls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, cxCurrencyEdit, cxCheckBox,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtonEdit, cxDropDownEdit,
  cxPC, cxBlobEdit, cxContainer, cxTextEdit, cxMaskEdit, cxCalendar,
  DateUtils, siComp, siLngLnk, Base_Frm, TypePublic;

Type
  TFrmBjdCx = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    GroupBox1: TGroupBox;
    DataChk1: TRadioButton;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    TotalBtn: TBitBtn;
    ExitBtn: TBitBtn;
    dxPage: TdxPageControl;
    SBar1: TStatusBar;
    TabM1: TdxTabSheet;
    Bjd: TADOQuery;
    Bjds: TDataSource;
    Timer1: TTimer;
    MxPage1: TdxPageControl;
    Tab11: TdxTabSheet;
    Tab12: TdxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    MxGrid1: TcxGrid;
    MxView1: TcxGridDBTableView;
    MxLevel1: TcxGridLevel;
    BjdMx: TADOQuery;
    BjdMxs: TDataSource;
    MxView1BJDH: TcxGridDBColumn;
    MxView1CPBH: TcxGridDBColumn;
    MxView1CPMC: TcxGridDBColumn;
    MxView1CPGG: TcxGridDBColumn;
    MxView1BZJS: TcxGridDBColumn;
    MxView1JSDW: TcxGridDBColumn;
    MxView1MZ: TcxGridDBColumn;
    MxView1JZ: TcxGridDBColumn;
    MxView1CPSL: TcxGridDBColumn;
    MxView1SLDW: TcxGridDBColumn;
    MxView1CPDJ: TcxGridDBColumn;
    MxView1ZJE: TcxGridDBColumn;
    MxView1SGDJ: TcxGridDBColumn;
    MxView1SGJE: TcxGridDBColumn;
    MxView1BZFS: TcxGridDBColumn;
    MxView1TJ: TcxGridDBColumn;
    MxView1HHCB: TcxGridDBColumn;
    MxView1CJMC: TcxGridDBColumn;
    MxView1JHRQ: TcxGridDBColumn;
    GridMenu: TcxGridPopupMenu;
    View1BJDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1HJZL: TcxGridDBColumn;
    View1SGJE: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1BGSMC: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1ZCSJ: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1JLSH: TcxGridDBColumn;
    View1ZJLSH: TcxGridDBColumn;
    View1SPOK: TcxGridDBColumn;
    View1HTBH: TcxGridDBColumn;
    View1XJDH: TcxGridDBColumn;
    View1JHSQ: TcxGridDBColumn;
    View1CJJC: TcxGridDBColumn;
    View1CJMC: TcxGridDBColumn;
    View1GCXJ: TcxGridDBColumn;
    MxView1MEMO: TcxGridDBColumn;
    Label1: TLabel;
    cpggBox: TcxTextEdit;
    GoBtn: TSpeedButton;
    MsgPnl: TAutoPanel;
    MxView1DJMZ: TcxGridDBColumn;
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
    siLangLinked1: TsiLangLinked;
    MxView1WBBB: TcxGridDBColumn;
    MxView1RQ: TcxGridDBColumn;
    MxView1KHJC: TcxGridDBColumn;
    MxView1KHDDH: TcxGridDBColumn;
    MxView1ZCSJ: TcxGridDBColumn;
    MxView1QYGK: TcxGridDBColumn;
    MxView1BMMC: TcxGridDBColumn;
    MxView1YWYMC: TcxGridDBColumn;
    MxView1CJJC: TcxGridDBColumn;
    Procedure RqChkClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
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
    Procedure BjdBeforeOpen(DataSet: TDataSet);
    Procedure BjdAfterClose(DataSet: TDataSet);
    Procedure BjdAfterScroll(DataSet: TDataSet);
    Procedure BjdAfterOpen(DataSet: TDataSet);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure TotalBtnClick(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure MxView1DblClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure View1DataControllerFilterChanged(Sender: TObject);
  Private
    { Private declarations }
    FBJDSQL: String; //报价单主表的查询代码
    FBJDMXSQL: String; //报价单明细表的查询代码
    FAl: String; //定义查询条件时字段的左边附加内容 如 a.
    FDisRun: Boolean; {是否禁止运行代码}
    FDisScrollRun: Boolean; {禁止数据滚动时执行代码}
    FDataType: Integer; {查询的数据范围 0:外销合同;1:采购合同;2:单证数据;3:报价单;}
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

    Procedure QueryBjd; //查询报价单数据
  Public
    { Public declarations }
    FInnerManType: Integer; {0:总经理;1:部门经理;2:业务员}
  End;

Var
  FrmBjdCx: TFrmBjdCx;

Implementation

Uses Get_RQ, Get_Client, Get_Dept, Get_User, Get_Lb, Get_Comm, Get_Gb,
  MyPublic, Sv_Data, Values, Get_Cond, Total, PrintGrid, bjd;

{$R *.dfm}

Procedure TFrmBjdCx.FreshMenu; //切换表格的菜单
Begin
  Case MxPage1.ActivePageIndex Of
    0: GridMenu.Grid := CxGrid1;
    1: GridMenu.Grid := MxGrid1;
  End;
End;

Procedure TFrmBjdCx.ShowMsg(Msg: String = ''); //显示信息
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

Procedure TFrmBjdCx.HideMsg; //隐藏信息
Begin
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

Procedure TFrmBjdCx.FormCreate(Sender: TObject);
Begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons) ;
  cxDateEdit2.Date:=Date;
  FInnerManType := -1; {0:总经理;1:部门经理;2:业务员}
  View1.CustRestoreFromIni();
  MxView1.CustRestoreFromIni();
  HideDBField;
End;

Procedure TFrmBjdCx.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmBjdCx.FormShow(Sender: TObject);
Begin
  FDisRun {禁止运行代码} := True;
  Case FInnerManType Of
    0: Caption := '报价单查询:<总经理查询>';
    1: Caption := '报价单查询:<部门经理查询>';
    2: Caption := '报价单查询:<业务员查询>';
  End;
  Case FDataType Of
    0: FAl := ''; //定义查询条件时字段的左边附加内容 如 a.
    1: Fal := '';
    2: Fal := 'a.';
    Else
      Fal := '';
  End;
  FDataType := 3; {3为报价查询}
  DxPage.HideTabs := True;
  DxPage.ActivePageIndex := 0;
  MxPage1.ActivePageIndex := 0;
  If FInnerManType {0:总经理;1:部门经理;2:业务员} = -1 Then FInnerManType := InnerManType;
  FDisRun {禁止运行代码} := False;
  Timer1.Enabled := True;
End;

Procedure TFrmBjdCx.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmBjdCx.RqChkClick(Sender: TObject);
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

Procedure TFrmBjdCx.KhChKClick(Sender: TObject);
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

Procedure TFrmBjdCx.BmChkClick(Sender: TObject);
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

Procedure TFrmBjdCx.YwyChkClick(Sender: TObject);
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

Procedure TFrmBjdCx.LBChkClick(Sender: TObject);
Var
  OldFLb: String;
  sAl: String;
Begin
  OldFLb := FLb;
  If fDataType = 2 Then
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

Procedure TFrmBjdCx.CpChkClick(Sender: TObject);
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

Procedure TFrmBjdCx.GbChkClick(Sender: TObject);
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

Procedure TFrmBjdCx.ZdyChkClick(Sender: TObject);
Var
  Tbl, OldZdy: String;
Begin
  OldZdy := FZdy;
  Case FDataType Of {查询的数据范围 0:外销合同;1:采购合同;2:单证数据;3:报价单}
    0: Tbl := '外销合同';
    1: Tbl := '购销合同';
    2: Tbl := '信用证条款';
    3: Tbl := '报价单';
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

Procedure TFrmBjdCx.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  SeeBtn.Click;
End;

Procedure TFrmBjdCx.MxPage1Change(Sender: TObject);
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
        If Not Bjd.Active Then Bjd.Open;
      1:
        If Not BjdMx.Active Then BjdMx.Open;
    End;
  Finally
    HideMsg;
    SeeBtn.Enabled := True;
    PrintBtn.Enabled := True;
    TotalBtn.Enabled := True;
  End;
End;

Procedure TFrmBjdCx.dxPageChange(Sender: TObject);
Begin
  FreshMenu; //切换表格的菜单
  If FDisRun {禁止运行代码} Then Exit;
End;

Procedure TFrmBjdCx.BjdBeforeOpen(DataSet: TDataSet);
Begin
  FDisScrollRun := True; {禁止数据滚动时执行代码}
End;

Procedure TFrmBjdCx.BjdAfterOpen(DataSet: TDataSet);
Begin
  FDisScrollRun := False; {禁止数据滚动时执行代码}
End;

Procedure TFrmBjdCx.BjdAfterClose(DataSet: TDataSet);
Begin
  FDisScrollRun := False; {禁止数据滚动时执行代码}
End;

Procedure TFrmBjdCx.BjdAfterScroll(DataSet: TDataSet);
Var
  Hth: String;
Begin
  If FDisScrollRun {禁止数据滚动时执行代码} Then Exit;
  If Not BjdMx.Active Then Exit;
  Hth := Trim(Bjd.FieldByName('报价单号').AsString);
  BjdMx.Locate('报价单号', Hth, [loCaseInsensitive]);
End;

Procedure TFrmBjdCx.SeeBtnClick(Sender: TObject);
Begin
  Try
    ShowMsg('正在查询数据,请等待...'); //显示信息
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    TotalBtn.Enabled := False;
    Case FDataType Of
      3: QueryBjd; //查询报价单数据
    End;
  Finally
    HideMsg;
    SeeBtn.Enabled := True;
    PrintBtn.Enabled := True;
    TotalBtn.Enabled := True;
  End;
End;

Procedure TFrmBjdCx.QueryBjd; //查询报价单数据
Var
  MCond, CpGG: String;
Begin
  CpGG:=Trim(cpggBox.Text);
  With Bjd Do Begin {以下处理主表条件}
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
      SQL.Add(' And (报价单号 In (Select 报价单号 From 报价单明细 Where ' + FLb + '))');
    End;
    If FCP {产品的查询条件} <> '' Then Begin
      SQL.Add(' And (报价单号 In (Select 报价单号 From 报价单明细 Where ' + FCP + '))');
    End;
    if CpGG<>'' then begin
      SQL.Add(' And (报价单号 In (Select 报价单号 From 报价单明细 Where 产品规格 like ''%'+CpGG + '%''))');
    end;
    SQL.Insert(0, 'Select * From 报价单');
    FBJDSQL := Bjd.SQL.Text; //报价单主表的查询代码
    SQL.Add('Order By 日期 DESC ');
  End;

  With BjdMx Do Begin {以下处理从表条件}
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From 报价单明细View';
    SQL.Add('Where (ID>0)');
    If FLB {大类的查询条件} <> '' Then SQL.Add(' And ' + FLb);
    If FCP {产品的查询条件} <> '' Then SQL.Add(' And ' + FCp);
    if Trim(CpGG)<>'' then begin
      SQL.Add('and 产品规格 like ''%'+CpGG+'%''');
    end;
    If Trim(MCond) <> '' Then Begin
      SQL.Add(' And 报价单号 in (Select 报价单号 From 报价单 ' + MCond + ')');
    End;
    FBJDMXSQL := BjdMx.SQL.Text; //报价单明细表的查询代码
    SQL.Add('Order By 报价单号,产品编号');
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
            Bjd.Open;
          End;
        1: Begin
            BjdMx.Open;
          End;
      End;
    Except
      CopyTo(Bjd.SQL.Text + #13 + BjdMx.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmBjdCx.PrintBtnClick(Sender: TObject);
Var
  View: TcxGridDBTableView;
  aTitle: String;
Begin
  View := Nil;
  Case MxPage1.ActivePageIndex Of
    0: Begin
        View := View1;
        aTitle := '报价单统计表';
      End;
    1: Begin
        View := MxView1;
        aTitle := '报价单商品明细统计表';
      End;
  End;
  If Not Assigned(View) Then Exit;
  PrintGridView(View, Nil, ATitle, '打印人:' + PUserName + ' 打印日期:' + FormatDateTime('yyyy"-"mm"-"dd', Date));
End;

Procedure TFrmBjdCx.TotalBtnClick(Sender: TObject);
Var
  DSet: TDataSet;
  aTitle: String;
Begin
  DSet := Nil;
  Case MxPage1.ActivePageIndex Of
    0: Begin
        DSet := Bjd;
        aTitle := '报价单汇总表';
      End;
    1: Begin
        DSet := BjdMx;
        aTitle := '报价单商品明细汇总表';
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

Procedure TFrmBjdCx.View1DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  With Bjd Do Begin
    If Not Active Then Exit;
    Hth := Trim(FieldByName('报价单号').AsString);
    If Hth = '' Then Exit;
    OpenBjd(Hth,nil,btExamine);
  End;
End;

Procedure TFrmBjdCx.MxView1DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  With BjdMx Do Begin
    If Not Active Then Exit;
    Hth := Trim(FieldByName('报价单号').AsString);
    If Hth = '' Then Exit;
    OpenBjd(Hth,nil,btExamine);
  End;
End;

Procedure TFrmBjdCx.FormDestroy(Sender: TObject);
Begin
  MsgPnl.Caption:='正在保存格式,请稍候...';
  MsgPnl.ShowPnlCenter;
  try
    View1.CustSaveToIni();
    MxView1.CustSaveToIni();
  finally
    MsgPnl.HidePnl;
  end;
End;

Procedure TFrmBjdCx.View1DataControllerFilterChanged(Sender: TObject);
Var
  Flt: String;
Begin
  Flt := View1.DataController.Filter.FilterText;
  If BjdMx.Active Then BjdMx.Close;
  BjdMx.SQL.Clear;
  BjdMx.SQL.Text := FBJDMXSQL; //报价单明细表的查询代码
  If View1.DataController.Filter.IsFiltering Then Begin
    If Pos('WHERE ', UpperCase(FBJDMXSQL)) > 0 Then
      BjdMx.SQL.ADD(' And ')
    Else
      BjdMx.SQL.ADD('Where ');
    BjdMx.SQL.Add('报价单号 in (Select 报价单号 From 报价单 Where ' + Flt + ')');
  End;
  BjdMx.SQL.Add('Order By 报价单号,产品编号');
  Try
    BjdMx.Open;
  Except
    Copyto(BjdMx.SQL.Text);
    ShowMessage('不能执行过滤查询!');
  End;
End;

End.


