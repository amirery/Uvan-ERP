Unit NxHt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls, Mask,
  ExtCtrls, AutoPnl, Buttons, AutoGrpBox, DB, ADODB, RM_dset,
  RM_dbset, RM_class, cxCurrencyEdit, cxDBEdit, cxDropDownEdit,
  cxButtonEdit, cxTextEdit, cxMaskEdit, cxCalendar, cxMemo, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxMRUEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxBlobEdit, Menus,
  StdActns, ActnList, ComCtrls, cxCheckBox, cxListBox, ShellAPI, siComp,
  siLngLnk, Base_Frm;

Type
  TFrmNxHt = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    Label1: TLabel;
    ztexTtlLbl: TcxLabel;
    cxTab1: TcxTabControl;
    cxPage1: TcxPageControl;
    AutoPanel2: TAutoPanel;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    GCZLGrp: TAutoGrpBox;
    AutoPanel3: TAutoPanel;
    RMReport1: TRMReport;
    SGHTs: TDataSource;
    RMSGHT: TRMDBDataSet;
    SGHTMxs: TDataSource;
    RMSGHTMx: TRMDBDataSet;
    SGHT: TADOQuery;
    SGHTMX: TADOQuery;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    WxhthBox: TcxDBButtonEdit;
    BBBox: TcxDBComboBox;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label7: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label8: TLabel;
    GsTtBox: TcxDBComboBox;
    Label9: TLabel;
    Label10: TLabel;
    GCJCBox: TcxDBButtonEdit;
    Label11: TLabel;
    GCMCBox: TcxDBTextEdit;
    Label12: TLabel;
    Label26: TLabel;
    Label28: TLabel;
    Label27: TLabel;
    Label31: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label42: TLabel;
    Label44: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    ScrollBox1: TScrollBox;
    Label13: TLabel;
    cxDBMemo2: TcxDBMemo;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    cxDBMemo3: TcxDBMemo;
    cxDBMemo4: TcxDBMemo;
    Label18: TLabel;
    cxDBMemo5: TcxDBMemo;
    Label19: TLabel;
    Label20: TLabel;
    cxDBMemo6: TcxDBMemo;
    cxDBMemo7: TcxDBMemo;
    Label21: TLabel;
    Bevel1: TBevel;
    Label22: TLabel;
    cxDBMemo8: TcxDBMemo;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label32: TLabel;
    cxDBMemo9: TcxDBMemo;
    cxDBMemo10: TcxDBMemo;
    cxDBMemo11: TcxDBMemo;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    cxDBMemo12: TcxDBMemo;
    cxDBMemo13: TcxDBMemo;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    Label39: TLabel;
    cxDBMemo14: TcxDBMemo;
    Label40: TLabel;
    cxDBMemo15: TcxDBMemo;
    Label41: TLabel;
    cxDBMemo16: TcxDBMemo;
    Label43: TLabel;
    cxDBMemo17: TcxDBMemo;
    Label45: TLabel;
    cxDBMemo18: TcxDBMemo;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBDateEdit5: TcxDBDateEdit;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1XH: TcxGridDBColumn;
    View1HTBH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1MXBB: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    View1JHSL: TcxGridDBColumn;
    View1DJMZ: TcxGridDBColumn;
    View1MZ: TcxGridDBColumn;
    View1DJJZ: TcxGridDBColumn;
    View1JZ: TcxGridDBColumn;
    View1HOEM: TcxGridDBColumn;
    View1KHH: TcxGridDBColumn;
    View1CJH1: TcxGridDBColumn;
    View1CJH2: TcxGridDBColumn;
    View1CJH3: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1WXCC: TcxGridDBColumn;
    View1HGBM: TcxGridDBColumn;
    View1CPTM: TcxGridDBColumn;
    View1LB: TcxGridDBColumn;
    View1LX2: TcxGridDBColumn;
    View1WXHTH: TcxGridDBColumn;
    View1HHCB: TcxGridDBColumn;
    View1CJBH: TcxGridDBColumn;
    View1CJMC: TcxGridDBColumn;
    View1BZFS: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    OptPnl: TAutoPanel;
    InsRecBtn: TSpeedButton;
    AppRecBtn: TSpeedButton;
    MoveUpBtn: TSpeedButton;
    DownBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    PopupMenu1: TPopupMenu;
    DefHtTkMnu: TMenuItem;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    N1: TMenuItem;
    T1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    A1: TMenuItem;
    U1: TMenuItem;
    N2: TMenuItem;
    LoaddefMnu: TMenuItem;
    NOBox: TcxButtonEdit;
    Timer1: TTimer;
    QSLBL: TStaticText;
    cxDBMemo19: TcxDBMemo;
    GCDzBox: TcxDBMemo;
    MsgPnl: TPanel;
    Label50: TLabel;
    SpeedButton1: TSpeedButton;
    PBar: TProgressBar;
    PBar2: TProgressBar;
    Label49: TLabel;
    cxDBDateEdit6: TcxDBDateEdit;
    Label51: TLabel;
    cxDBMemo21: TcxDBMemo;
    cxDBDateEdit7: TcxDBDateEdit;
    Label52: TLabel;
    ztexlabel1: TStaticText;
    cxDBMemo20: TcxDBMemo;
    Label53: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    View1RMBJE: TcxGridDBColumn;
    cxDBMemo22: TcxDBMemo;
    Label54: TLabel;
    cxDBMemo23: TcxDBMemo;
    ZfPnl: TAutoPanel;
    View1MBCGJ: TcxGridDBColumn;
    View1TSL: TcxGridDBColumn;
    View1TSJE: TcxGridDBColumn;
    View1HL: TcxGridDBColumn;
    cxDBCheckBox1: TcxDBCheckBox;
    Label55: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label56: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    InpotBtn: TSpeedButton;
    Label57: TLabel;
    cxDBMemo24: TcxDBMemo;
    View1Memo: TcxGridDBColumn;
    View1WXdj: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1JQGG: TcxGridDBColumn;
    N3: TMenuItem;
    MustFldMnu: TMenuItem;
    ztexlabel2: TStaticText;
    attListBox: TcxListBox;
    PopupMenu3: TPopupMenu;
    Mnu31: TMenuItem;
    Mnu32: TMenuItem;
    MenuItem1: TMenuItem;
    Mnu33: TMenuItem;
    Mnu34: TMenuItem;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    AttMx: TADOQuery;
    AttMxs: TDataSource;
    View1WXID: TcxGridDBColumn;
    siLangLinked1: TsiLangLinked;
    Procedure SGHTNewRecord(DataSet: TDataSet);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure DefHtTkMnuClick(Sender: TObject);
    Procedure LoaddefMnuClick(Sender: TObject);
    Procedure SGHTAfterEdit(DataSet: TDataSet);
    Procedure SGHTMXAfterEdit(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure cxTab1Change(Sender: TObject);
    Procedure NewBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure SaveAsBtnClick(Sender: TObject);
    Procedure cxDBMemo2Enter(Sender: TObject);
    Procedure cxDBMemo2Exit(Sender: TObject);
    Procedure InsRecBtnClick(Sender: TObject);
    Procedure AppRecBtnClick(Sender: TObject);
    Procedure DelRecBtnClick(Sender: TObject);
    Procedure MoveUpBtnClick(Sender: TObject);
    Procedure DownBtnClick(Sender: TObject);
    Procedure SortRecBtnClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure NOBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure cxDBButtonEdit2PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure GsTtBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure Timer1Timer(Sender: TObject);
    Procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure SGHTMXNewRecord(DataSet: TDataSet);
    Procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    Procedure View1SLPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DJPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1JEPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DJMZPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DJJZPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1MZPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1JZPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    Procedure DelBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure SGHTBeforePost(DataSet: TDataSet);
    Procedure cxDBMemo2DblClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure cxDBMemo21DblClick(Sender: TObject);
    Procedure View1CPBHPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure WxhthBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure WxhthBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    procedure BBBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure SGHTMXBeforePost(DataSet: TDataSet);
    procedure View1TSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure InpotBtnClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MustFldMnuClick(Sender: TObject);
    procedure Mnu31Click(Sender: TObject);
    procedure Mnu32Click(Sender: TObject);
    procedure Mnu33Click(Sender: TObject);
    procedure Mnu34Click(Sender: TObject);
  Private
    { Private declarations }
    FIsNew:Boolean;   //是否是新合同
    FModi: Boolean;
    FOpenNo: String;
    XhWid: Integer;

    Procedure ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
    Procedure HidePnl;

    Procedure UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
    Procedure GetXfInfo(sTxt: String = ''); //根据中文名称获取本公司的资料

    Procedure SetModi(Const Value: Boolean);
    Procedure SetOpenNO(Const Value: String);
    Function CreateNewNo: String; //返回下一个新合同号
    Procedure LoadDefaHttk; //导入默认的合同条款
    Procedure WriteHtztk; //将各条款写入总条款
    Procedure JMData; //加密数据
    Procedure ValidWxhth(CID: String); //检查外销合同号
    procedure ShowZfPnl;  //显示作废标志
    procedure CalcTsJe;  //计算退税金额
  Public
    { Public declarations }
    OnlyView: Boolean;
    ISZFHT:Boolean;  //是否是作废合同
    LinkTbl:TDataSet;

    Procedure OpenData(aOpenNO: String = '');
    Property Modi: Boolean Read FModi Write SetModi;
    Property OpenNO: String Read FOpenNO Write SetOpenNO;
  End;

Type
  PPlaceList = ^APlaceList;
  APlaceList = Record
    Name: String; //控件的名称
    Left, //位置
    Top,
      Height,
      Width: Integer;
  End;


Procedure OpenNXHT(aOpenNO: String; aLinkTbl:TDataSet=nil; AOnlyView: Boolean = False; MdiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开购销合同

Var
  FrmNxHt: TFrmNxHt;
  PList: TList;

Implementation

Uses BJCost, MyPublic, Set_Color, Sv_Data, Values, Move_Rec, Sel_Tbl,
  uSelectContractDetail, PreviewForm, SelClient, InputMemo, CateCreateUnit,
  SelDataMx1Detail, Set_MustInput, Product_New, Sign_unit;

{$R *.dfm}

Procedure OpenNXHT(aOpenNO: String; aLinkTbl:TDataSet=nil; AOnlyView: Boolean = False; MdiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开购销合同
Begin
  FrmNxHt := TFrmNxHt.Create(Application);
  With FrmNxHt Do Begin
    OpenNO := aOpenNO;
    LinkTbl:=aLinkTbl;
    OnlyView := AOnlyView;
    ISZFHT:=aIsZFHt;
    If MdiChild Then
      ShowMdiForm(FrmNxHt)
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmNxHt.FormCreate(Sender: TObject);
Var
  i: Integer;
  PP: PPlaceList;
Begin
  XhWid := 3;
  PList := TList.Create;
  For i := 0 To ScrollBox1.ControlCount - 1 Do Begin //初始记住每个控件的位置
    If ScrollBox1.Controls[i].ClassType = TcxDBMemo Then Begin
      PP := New(PPlaceList);
      PP.Name := ScrollBox1.Controls[i].Name;
      PP.Left := ScrollBox1.Controls[i].Left;
      PP.Top := ScrollBox1.Controls[i].Top;
      PP.Height := ScrollBox1.Controls[i].Height;
      PP.Width := ScrollBox1.Controls[i].Width;
      PList.Add(PP);
    End;
  End;
  HideDBField; 
End;

Procedure TFrmNxHt.FormDestroy(Sender: TObject);
Begin
  PList.Free;
  View1.CustSaveToIni();
End;

Procedure TFrmNxht.ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
Begin
  If MsgPnl.Visible = False Then Begin
    MsgPnl.Visible := True;
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
  End;
  MsgPnl.BringToFront;
  If aMax <> -1 Then PBar.Max := aMax;
  If aPos <> -1 Then Begin
    If aPos = 1 Then
      PBar.Position := PBar.Position + 1
    Else
      PBar.Position := aPos;
  End;
  Application.ProcessMessages;
End;

Procedure TFrmNxht.HidePnl;
Begin
  If MsgPnl.Visible = True Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
    Label50.Caption := '正在刷新数据,请等待....';
  End;
  PBar2.Visible := False;
End;

Procedure TFrmNxht.SetModi(Const Value: Boolean);
Begin
  If (Value = False) And (OnlyView = False) Then Begin
    If SGHT.State In [dsInsert, dsEdit] Then SGHT.Post;
    If SGHTMx.State In [dsInsert, dsEdit] Then SGHTMx.Post;
    if AttMx.State In [dsInsert, dsEdit] Then AttMx.Post;
  End;
  SaveBtn.Enabled := Value And (OnlyView = False);
  If FModi = Value Then Exit;
  If OnlyView Then Exit;
  FModi := Value;
End;

Procedure TFrmNxht.SetOpenNO(Const Value: String);
Begin
  NOBox.Text:=Value;
  If FOpenNo = Value Then Exit;
  FOpenNO := Value;
End;

Procedure TFrmNxht.UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where 客户编号=''' + DWBH + ''' Or 客户简称=''' + DwBH + '''');
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      With Qry Do Begin
        SGht.Edit;
        SGht.FieldByName('客户简称').Value := FieldByName('客户简称').Value;
        SGht.FieldByName('客户名称').Value := FieldByName('客户名称').Value;
        SGht.FieldByName('客户名称').Value := FieldByName('客户名称').Value;
        SGht.FieldByName('客户地址').Value := FieldByName('客户地址').Value;
        SGht.FieldByName('客户法定代表人').Value := FieldByName('法定代表人').Value;
        SGht.FieldByName('客户委托代理人').Value := FieldByName('委托代理人').Value;
        SGht.FieldByName('客户电话').Value := FieldByName('客户电话').Value;
        SGht.FieldByName('客户开户银行').Value := FieldByName('开户银行').Value;
        SGht.FieldByName('客户账号').Value := FieldByName('银行帐号').Value;
        SGht.FieldByName('客户邮编').Value := FieldByName('客户邮编').Value;
        SGht.FieldByName('客户联系人').Value := FieldByName('客户联系人').Value;
        SGht.FieldByName('客户传真').Value := FieldByName('客户传真').Value;
      End;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmNxHt.GetXfInfo(sTxt: String = ''); //根据中文名称获取本公司的资料
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 公司名称';
  Qry.SQL.Add('Where 中文名称='+AddYH(sTxt));
  Qry.SQL.Add(' or 简称='+AddYH(sTxt));
  Qry.SQL.Add(' or 英文名称='+AddYH(sTxt));
  Try
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Close;
      Qry.SQL.Text := 'Select top 1 * from 公司名称';
      Qry.Open;
    end;

    With SGht Do Begin
      SampleData(SGHT,'单位抬头',Qry,'中文名称');
      SampleData(SGHT,'本公司名称',Qry,'中文名称');
      SampleData(SGHT,'本公司英文名称',Qry,'英文名称');
      SampleData(SGHT,'本公司英文地址',Qry,'英文地址');
      SampleData(SGHT,'本公司地址',Qry,'中文地址');
      SampleData(SGHT,'本公司法定代表人',Qry,'法人代表');
      SampleData(SGHT,'本公司开户银行',Qry,'开户银行');
      SampleData(SGHT,'本公司电话',Qry,'电话');
      SampleData(SGHT,'本公司委托代理人',Qry,'委托代理人');
      SampleData(SGHT,'本公司账号',Qry,'国内帐号');
      SampleData(SGHT,'本公司邮编',Qry,'邮编');
      SampleData(SGHT,'本公司传真',Qry,'传真');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function TFrmNxht.CreateNewNo: String; //返回下一个新合同号
Var
  aNO, DefaLeft,Yea: String;
Begin
  Yea:=FormatDateTime('yyyy',Date);
  Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
  if PGSDM='OCHUN' then begin
    DefaLeft := 'OC'+Yea+ 'SH';
  end else
  if PGSDM='TRIWIN' then begin
    DefaLeft := 'TR'+Yea+ 'XA';
  end else begin
    DefaLeft := PGSDMBM+Yea+ PCITYBM;
  end;
  aNO := GetNextMaxNo('购销合同', '合同编号', DefaLeft, 4);
  Result := aNO;
End;

Procedure TFrmNxht.OpenData(aOpenNO: String = '');
Var
  TranSQL,FromSQL: String;
  HasQs: Boolean;
  YwyMan: String;
Begin
  aOpenNO := Trim(aOpenNO);
  If aOpenNO = '' Then aOpenNO := CreateNewNo; //返回下一个新合同号
  tranSQL := '合同编号=' + AddYH(aOpenNO);
  ReplaceSQLSet(SGHT, tranSQL);
  ReplaceSQLSet(SGHTMX, tranSQL);
  ReplaceSQLSet(AttMX, tranSQL);
  if ISZFHT then begin      {是否是作废合同}
    FromSQL:='From 作废购销合同';
    ReplaceSQLSet(SGHT, FromSQL,'FROM');
    FromSQL:='From 作废购销合同明细';
    ReplaceSQLSet(SGHTMX, FromSQL,'FROM');
  end;
  OpenNO:=aOpenNO;
  Try
    SGHT.Open;
    SGHTMX.Open;
    attmx.Open;
    FreshComboBox(attListBox.Items,'购销合同附件','文件名','合同编号='+addYH(aOpenNO));
    HasQs := DataHasSigned(SGHT);    //数据是否已被审批
    SaveAsBtn.Enabled := (SGHT.RecordCount > 0);
    FIsNew := (SGHT.RecordCount = 0);
    If (SGHT.RecordCount = 0) And (OnlyView = False) Then Begin
      SGHT.Append;
    End;
    If (SGHTMX.RecordCount = 0) And (OnlyView = False) Then Begin
      SGHTMX.Append;
    End;
    YwyMan := Trim(SGHT.FieldByName('业务员名称').AsString);
    If OnlyView or HasQs Then begin
      SetColor(Self, False);
      SetColor(cxGrid1, False);
      if Pos('[只读]',Caption)=0 then Caption:=Caption+'  [只读]';
    end else begin
      if DataCanEdit(Self,YwyMan) then begin
        SetColor(Self,True);
        View1.OptionsData.Editing := True;
      end else begin
        SetColor(Self, False);
        SetColor(cxGrid1, False);
        View1.OptionsData.Editing := False;
      end;
    end;
    QSLBL.Visible := HasQs;
    If HasQs Then Begin
      if Pos('[已审]',Caption)=0 then Caption:=Caption+'  [已审]';
    End;
    Modi := False;
  Except
    ShowADOCError;
  End;
End;

Const
  DefFlds: Array[1..18] Of String = ('', '', '',   //'产品质量要求', '产品合格率', '外观要求',
    '包装', '包装说明', '运输方式及费用', '交货地点', '货样', '验货', '验货费用',
    '付款方式','付款方式备注','违约责任', '确认回传电话', '解决纠纷方式', '附件','包装尺寸','交货时间要求');

Procedure TFrmNxHt.SGHTNewRecord(DataSet: TDataSet);
Begin
  with DataSet do begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
    end;
  end;
  SampleData(DataSet, '合同编号', OpenNO);
  SampleData(DataSet, '签订时间', Date, True);
  SampleData(DataSet, '币别', 'RMB');
  SampleData(DataSet, '汇率', 1);
  SampleData(DataSet, '业务员名称', PUserName);
  SampleData(DataSet, '业务员编号', PUserID);
  SampleData(DataSet, '部门名称', PBMMC);
  SampleData(DataSet, '部门编号', PBMBh);
  SampleData(DataSet, '签订地点', '杭州');
  SampleData(DataSet, '使用人员', PUseMans);
  SampleData(DataSet, '确认回传电话', '本合同经供方确认无误后,应于收到三日内签章并回传到0571-85779047。');

  LoadDefaHttk; //导入默认的合同条款
End;

Procedure TFrmNxHt.LoadDefaHttk; //导入默认的合同条款
Var
  Qry: TADOQuery;
  DefFld, ss: String;
  Idx: Integer;
Begin
  If SGHT.Active = False Then Exit;
  Qry := TADOQuery.Create(Self);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 属性表';
    Qry.SQL.Add('Where 属性类型=''购销合同条款''');
    Qry.Open;
    For Idx := Low(DefFlds) To High(DefFlds) Do Begin
      DefFld := DefFlds[Idx];
      if Trim(DefFld)='' then Continue;
      If Qry.Locate('属性名', DefFld, []) = True Then Begin
        ss := Trim(Qry.FieldByName('属性值').AsString);
        If ss <> '' Then Begin
          SampleData(SGHT, DefFld, ss);
        End;
      End;
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmNxHt.DefHtTkMnuClick(Sender: TObject);
Var
  Qry: TADOQuery;
  DefFld, ss: String;
  Idx: Integer;
Begin
  If SGHT.Active = False Then exit;
  If MessageDlg('您确实想将本合同的条款设置成默认条款吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes Then Exit;
  Qry := TADOQuery.Create(Self);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.LockType := ltBatchOptimistic;
    Qry.SQL.Text := 'Select * From 属性表';
    Qry.SQL.Add('Where 属性类型=''购销合同条款''');
    Qry.Open;
    For Idx := Low(DefFlds) To High(DefFlds) Do Begin
      DefFld := DefFlds[Idx];
      if Trim(DefFld)='' then Continue;
      If SGHT.FindField(DefFld) = Nil Then Continue;
      ss := Trim(SGHT.FieldByName(DefFld).AsString);
      If Qry.Locate('属性名', DefFld, []) = False Then Begin
        Qry.Append;
      End;
      SampleData(Qry, '属性名', DefFld);
      SampleData(Qry, '属性值', ss);
      SampleData(Qry, '属性类型', '购销合同条款');
    End;
    If Qry.State In [dsInsert, dsEdit] Then Qry.Post;
    Try
      SvData.ADOC.BeginTrans;
      Qry.UpdateBatch();
      SvData.ADOC.CommitTrans;
    Except
      ShowADOCError;
      SvData.ADOC.RollbackTrans;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmNxHt.PopupMenu1Popup(Sender: TObject);
Begin
  MustFldMnu.Enabled := IsManager ;
  DefHtTkMnu.Enabled := IsManager;
  LoaddefMnu.Enabled := SGHT.Active And (OnlyView = False);
End;

Procedure TFrmNxHt.LoaddefMnuClick(Sender: TObject);
Begin
  If MessageDlg('您确实想导入默认的合同条款吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes Then Exit;
  LoadDefaHttk; //导入默认的合同条款
End;

Procedure TFrmNxHt.SGHTAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmNxHt.SGHTMXAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmNxHt.FormShow(Sender: TObject);
Begin
  cxPage1.HideTabs := True;
  cxPage1.ActivePageIndex := 0;
  cxTab1.TabIndex := 0;
  ScrollBox1.HorzScrollBar.Position := 0;
  ScrollBox1.VertScrollBar.Position := 0;
  OpenData(OpenNO);
  NewBtn.Enabled := isCGMan Or IsManager;
  SaveAsBtn.Enabled := isCGMan Or IsManager;
  View1.CustRestoreFromIni();
  JMData; //加密数据
  
End;

Procedure TFrmNxHt.cxTab1Change(Sender: TObject);
Begin
  cxPage1.ActivePageIndex := cxTab1.TabIndex;
End;

Procedure TFrmNxHt.NewBtnClick(Sender: TObject);
Begin
  If Modi And (Not OnlyView) Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: Exit;
    End;
  End;
  OpenData('');
End;

Procedure TFrmNxHt.SaveBtnClick(Sender: TObject);
Var
  wxhth,BB, lastErr: String;
  Hl:Double;
  MustLB,saveNewNo, hasErr:Boolean;
  DelCnt:Integer;
Begin
  saveNewNo:=False;
  if FIsNew then begin
    if FldValueExist('购销合同','合同编号',OpenNO)=True then begin
      OpenNO:=CreateNewNo;
      saveNewNo:=True;
    end;
  end;
  With SGHT Do Begin
    First;
    SampleData(SGHT, '合同编号', OpenNO);
    Next;
    While Not Eof Do
      Delete;
    First;
    wxhth := Trim(FieldByName('外销合同号').AsString);
    BB:=Trim(FieldByName('币别').AsString);
    HL:=FieldByName('汇率').AsFloat;
    If Trim(FieldByName('客户名称').AsString) = '' Then Begin
      Showmessage('请输入客户单位名称信息！');
    End;
    If Trim(FieldByName('单位抬头').AsString) = '' Then Begin
      Showmessage('请输入本公司单位名称信息！');
    End;
    If Trim(FieldByName('币别').AsString) = '' Then Begin
      Showmessage('请选择币别！');
      Abort;
    End;
  End;
  if CheckMustInput(Self,'购销合同',SGHT,'合同编号,外销合同号,单位抬头,客户简称,产品质量要求,产品合格率,外观要求') then begin
    Abort;
    Exit;
  end;
  MustLB:=False;
  DelCnt:=0;
  hasErr:=False;
  With SGHTMX Do Begin
    DisableControls;
    First;
    While Not Eof Do Begin
      If Trim(FieldByName('产品名称').AsString) = '' Then Begin
        Inc(DelCnt);
      End;
      SampleData(SGHTMX, '合同编号', OpenNO);
      SampleData(SGHTMX, '外销合同号', wxhth);
      SampleData(SGHTMX, '明细币别', BB);
      if BB<>'RMB' then begin
        SampleData(SGHTMX, '退税率', 0 );
      end;
      SampleData(SGHTMX, '汇率', HL);
      SampleData(SGHTMX, '人民币金额','金额','汇率',2,'*');
      If Trim(FieldByName('类别').AsString)='' then begin
        MustLB:=True ;
      end;
      if CheckMustInput(Self,'购销合同明细',SGHTMX,'合同编号,外销单价') then begin
        hasErr:=True;
        cxPage1.ActivePageIndex:=1;
        Break;
      end;
      Next;
    End;
    First;
    EnableControls;
  End;
  if hasErr then begin
    Abort;
    Exit;
  end;
  if MustLb then begin
    ShowMessage('警告:每个商品必须输入类别,否则不允许保存!');
    Abort;
    exit;
  end;
  if DelCnt>0 then begin
    ShowMessage('警告:有 '+InttoStr(DelCnt)+' 个商品没有输入产品名称!!!');
    If Get_Prop('采购合同必须输入产品名称','否')='是' then begin
      Abort;
      Exit;
    end;
  end;
  With AttMx Do Begin
    DisableControls;
    First;
    While Not Eof Do Begin
      SampleData(AttMx, '合同编号', OpenNO);
      Next;
    End;
    First;
    EnableControls;
  End;
  If AttMx.State In [dsInsert, dsEdit] Then AttMx.Post;

  If SGHT.State In [dsInsert, dsEdit] Then SGHT.Post;
  If SGHTMx.State In [dsInsert, dsEdit] Then SGHTMX.Post;
  Try
    SvData.ADOC.BeginTrans;
    SGHT.UpdateBatch();
    SGHTMX.UpdateBatch();
    AttMx.UpdateBatch();
    SvData.ADOC.CommitTrans;
    AddNxhtModiInfo(OpenNO{新建,修改,删除});  //增加采购合同修改信息
    Modi := False;
    FIsNew:=False;
    SaveAsBtn.Enabled := True;
  Except
    LastErr:=GetADOCError;
    SvData.ADOC.RollbackTrans;
    if Pos('PRIMARY KEY',UpperCase(LastErr))>0 then begin
      MessageDlg('号码['+OpenNo+']重复,请修改号码!',mtError,[mbOK],0);
      Abort;
    end;
    If SaveAgain(SGHT) And SaveAgain(SGHTMX) Then Begin
      Modi := False;
      SaveAsBtn.Enabled := True;
    End
    Else Begin
      ShowADOCError;
      Abort;
    End;
  End;
  if saveNewNo then begin
    ShowMessage('采购合同因为重号,已另存为新号码['+OpenNo+']');
  end;
  if FIsNew and Assigned(LinkTbl) and LinkTbl.Active then begin
    LinkTbl.Close;
    LinkTbl.Open;
  end;
End;

Procedure TFrmNxHt.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi And (Not OnlyView) Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    End;
  End;
End;

Procedure TFrmNxHt.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmNxHt.SaveAsBtnClick(Sender: TObject);
Var
  NewNo, DefaLeft: String;
  Wxhth: String;
Begin
  NewNo:=CreateNewNo;

  If InPutDlg('另存为:', '请输入另存为的号码:', NewNo) Then Begin
    If FldValueExist('购销合同', '合同编号', NewNo) Then Begin
      ShowMessage('合同编号[' + NewNo + ']已经存在!');
      Exit;
    End;
    
    Try
      SaveAsData(SGht, '购销合同', '合同编号', NewNo,'');
      SaveAsData(SGhtMx, '购销合同明细', '合同编号', NewNo,'');
      SaveAsData(AttMx, '购销合同附件', '合同编号', NewNo,'');
      AddNxhtModiInfo(NewNo,'新建'{新建,修改,删除});  //增加采购合同修改信息
      OpenData(NewNO);
    Except
      Raise;
    End;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      LinkTbl.Close;
      LinkTbl.Open;
    end;
  End;
End;

Procedure TFrmNxHt.cxDBMemo2Enter(Sender: TObject);
Var
  Dm: TcxDBMemo;
Begin
  If Not (Sender Is TcxDBMemo) Then Exit;
  Dm := (Sender As TcxDBMemo);
  Dm.Height := 38;
  Dm.BringToFront;
End;

Procedure TFrmNxHt.cxDBMemo2Exit(Sender: TObject);
Var
  Dm: TcxDBMemo;
Begin
  If Not (Sender Is TcxDBMemo) Then Exit;
  Dm := (Sender As TcxDBMemo);
  Dm.Height := 19;
End;

Procedure TFrmNxHt.InsRecBtnClick(Sender: TObject);
Var
  CurLine, XhIdx, IDx: Integer;
  Dt: TDataSet;
  sXh, GoToXh: String;
Begin
  If Not (Assigned(View1.DataController.DataSource) And
    Assigned(View1.DataController.DataSource.DataSet) And
    View1.DataController.DataSource.DataSet.Active) Then Begin
    ShowMessage('无操作数据集!');
    Exit;
  End;
  Dt := View1.DataController.DataSource.DataSet;

  XhIdx := View1.GetItemIndex('序号');
  If XhIdx = -1 Then Begin
    ShowMessage('不能定位序号列!');
    Exit;
  End;
  CurLine := View1.DataController.RecNo;
  If CurLine < 1 Then CurLine := 1;
  ShowPnl(0, Dt.RecordCount);
  Label50.Caption := '正在刷新序号,请等待...';
  View1.BeginUpdate;
  Dt.DisableControls;
  Try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    While Not Dt.Eof Do Begin
      ShowPnl(1);
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      If IDx < CurLine Then Begin
        sXh := LeftWith0(Idx, XhWid);
      End
      Else Begin
        sXh := LeftWith0(Idx + 1, XhWid);
      End;
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    End;
    sXh := LeftWith0(CurLine, XhWid);
    Dt.Append;
    SampleData(Dt, '序号', sXh);
    If Dt.State In [dsInsert, dsEdit] Then Dt.Post;

    View1.DataController.ClearSelection;
    GoToXh := LeftWith0(CurLine, XhWid);
    SaveAgain(TADODataSet(Dt));
    If Dt.Locate('序号', GoToXh, []) = False Then
      Dt.First;
  Finally
    Dt.EnableControls;
    View1.EndUpdate;
    HidePnl;
  End;
End;

Procedure TFrmNxHt.AppRecBtnClick(Sender: TObject);
Var
  Dt: TDataSet;
  MaxXh: String;
  Idx, Cnt: Integer;
Begin
  If Not (Assigned(View1.DataController.DataSource) And
    Assigned(View1.DataController.DataSource.DataSet) And
    View1.DataController.DataSource.DataSet.Active) Then Exit;
  MaxXh := '000';
  Dt := View1.DataController.DataSource.DataSet;
  Cnt := Dt.RecordCount;
  Idx := StrtoIntDef(MaxXh, 1);
  If Cnt > Idx Then Idx := Cnt;
  Inc(Idx);
  MaxXh := LeftWith0(Idx, xhWid);
  View1.BeginUpdate;
  Try
    AppRecBtn.Enabled := False;
    Dt.Append;
    Dt.FieldByName('序号').AsString := MaxXh;
    Dt.Post;
  Finally
    AppRecBtn.Enabled := True;
    View1.EndUpdate;
  End;
End;

Procedure TFrmNxHt.DelRecBtnClick(Sender: TObject);
Var
  Idx,ID: Integer;
  Dt: TDataSet;
  Xh: String;
  Mark: TBookMark;
Begin
  If Not (Assigned(View1.DataController.DataSource) And
    Assigned(View1.DataController.DataSource.DataSet) And
    View1.DataController.DataSource.DataSet.Active) Then Exit;
  Dt := View1.DataController.DataSource.DataSet;
  With Dt Do Begin
    If Active And (RecordCount > 0) Then Begin
      ID:=Dt.FieldByName('ID').AsInteger;
      if FldValueExist('实际发运清单明细','采购ID',IntToStr(ID)) and (ID>0) then begin
        MessageDlg('ID号'+inttostr(ID)+'已经存在实际发运数据,不能删除',mtWarning,[mbOK],0);
        Exit;
      end;

      If Application.MessageBox('是否删除产品明细数据?', pchar(Caption), MB_YESNO + MB_ICONQUESTION) = idYes Then Begin
        View1.BeginUpdate;
        Try
          DelRecBtn.Enabled := False;
          View1.DataController.DeleteSelection;
          Mark := GetBookmark;
          Idx := 0;
          First;
          While Not Eof Do Begin
            Inc(Idx);
            Xh := LeftWith0(Idx, xhWid);
            Edit;
            FieldByName('序号').AsString := Xh;
            Post;
            Next;
          End;
          If BookmarkValid(Mark) And (RecordCount > 0) Then
            GotoBookMark(Mark)
          Else
            First;
        Finally
          DelRecBtn.Enabled := True;
          View1.EndUpdate;
        End;
      End;
    End;
  End;
End;

procedure TFrmNxHt.Mnu31Click(Sender: TObject);
var
  Buf: String[250];
  Pbuf: Pchar;
  ss,sPath,sFile:string;
  Qry:TADOQuery;
begin
  if attListBox.ItemIndex=-1 then Exit;
  ss:=attListBox.Items[attListBox.ItemIndex];
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 购销合同附件 ';
  Qry.SQL.Add('Where 合同编号='+addYH(OpenNo));
  Qry.SQL.Add('and 文件名='+addYH(ss));
  PBuf := @buf;
  GetTempPath(250, Pbuf);
  sPath := String(PBuf);
  sPath := Trim(sPath);
  If Copy(sPath, Length(sPath), 1) <> '\' Then
    sPath := sPath + '\';
  try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      sFile:=sPath+ss;
      TBlobField(Qry.FieldByName('文件内容')).SaveToFile(sFile);
      if FileExists(sFile) then begin
        ShellExecute(handle,'open',PAnsiChar(sFile),nil,nil,SW_ShowNormal);
      end;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmNxHt.Mnu32Click(Sender: TObject);
var
  ss,sFile:string;
  Qry:TADOQuery;
begin
  if attListBox.ItemIndex=-1 then Exit;
  ss:=attListBox.Items[attListBox.ItemIndex];
  if SaveDialog1.Execute then begin
    sFile:=SaveDialog1.FileName;
    Qry:=TADOQuery.Create(Self);
    Qry.Connection:=SvData.ADOC;
    Qry.SQL.Text:='Select * From 购销同附件 ';
    Qry.SQL.Add('Where 合同编号='+addYH(OpenNo));
    Qry.SQL.Add('and 文件名='+addYH(ss));
    try
      Qry.Open;
      if Qry.RecordCount>0 then begin
        TBlobField(Qry.FieldByName('文件内容')).SaveToFile(sFile);
        if FileExists(sFile) then begin
          ShowMessage('保存为文件:'+sFile+' 成功!');
        end;
      end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmNxHt.Mnu33Click(Sender: TObject);
var
  Idx:Integer;
  sFile,aFile:string;
  Qry:TADOQuery;
begin
  if Trim(OpenNo)='' then begin
    ShowMessage('请先确定合同号码!');
    Exit;
  end;
  if OpenDialog1.Execute then begin
    if (MyGetFileSize(OpenDialog1.FileName)/1024)>300 then begin
      Messagedlg('附件文件大小不能大于300K',mtWarning,[mbOk],0);
      Exit;
    end;

    Qry:=TADOQuery.Create(Self);
    Qry.Connection:=SvData.ADOC;
    Qry.LockType:=ltBatchOptimistic;
    Qry.SQL.Text:='Select * From 购销合同附件 ';
    Qry.SQL.Add('Where 合同编号='+addYH(OpenNo));
    try
    Qry.Open;
    for Idx:=0 to OpenDialog1.Files.Count-1 do begin
      sFile:=OpenDialog1.Files.Strings[Idx];
      aFile:=ExtractFileName(sFile);
      Qry.Append;
      SampleData(Qry,'合同编号',OpenNo);
      SampleData(Qry,'文件名',aFile);
      TBlobField(Qry.FieldByName('文件内容')).LoadFromFile(sFile);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      attListBox.Items.Add(aFile);
    end;
    try
      SvData.ADOC.BeginTrans;
      Qry.UpdateBatch();
      SvData.ADOC.CommitTrans;
      AttMx.Close;
      AttMx.Open;
    except
      SvData.ADOC.RollbackTrans;
      ShowADOCError();
    end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmNxHt.Mnu34Click(Sender: TObject);
var
  ss:string;
  Qry:TADOQuery;
begin
  if attListBox.ItemIndex=-1 then Exit;
  ss:=attListBox.Items[attListBox.ItemIndex];
  if MessageDlg('您确实想删除附件['+ss+']吗?注意:删除不能恢复!',mtWarning,[mbYes,mbCancel],0)<>mrYes then Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='DELETE From 购销合同附件 ';
  Qry.SQL.Add('Where 合同编号='+addYH(OpenNo));
  Qry.SQL.Add('and 文件名='+addYH(ss));
  try
    try
      Qry.ExecSQL;
      attListBox.Items.Delete(attListBox.ItemIndex);
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

Procedure TFrmNxHt.MoveUpBtnClick(Sender: TObject);
Var
  CurLine, Cnt, ToRow, XhIdx, IDx: Integer;
  Dt: TDataSet;
  sXh, GoToXh: String;
Begin
  If Not (Assigned(View1.DataController.DataSource) And
    Assigned(View1.DataController.DataSource.DataSet) And
    View1.DataController.DataSource.DataSet.Active) Then Begin
    ShowMessage('无操作数据集!');
    Exit;
  End;
  Dt := View1.DataController.DataSource.DataSet;

  XhIdx := View1.GetItemIndex('序号');
  If XhIdx = -1 Then Begin
    ShowMessage('不能定位序号列!');
    Exit;
  End;
  CurLine := View1.DataController.RecNo;
  Cnt := View1.DataController.RecordCount;
  If Cnt = 0 Then Begin
    ShowMessage('没有记录!');
    Exit;
  End;
  If CurLine = -1 Then Begin
    ShowMessage('请先选择一条记录!');
    Exit;
  End;
  ToRow := GetMoveTOLine(CurLine, Cnt, -1); //获取要移动至的行号
  If ToRow = -9999 Then Exit;
  If ToRow > Cnt Then ToRow := Cnt;
  If ToRow <= 0 Then ToRow := 1;

  ShowPnl(0, Dt.RecordCount);
  View1.BeginUpdate;
  Dt.DisableControls;
  Try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    While Not Dt.Eof Do Begin
      ShowPnl(1);
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      If IDx < ToRow Then Begin
        sXh := LeftWith0(Idx, XhWid);
      End
      Else Begin
        If (IDx < CurLine) Then Begin
          sXh := LeftWith0(Idx + 1, XhWid);
        End
        Else Begin
          If IDx = CurLine Then Begin
            sXh := LeftWith0(ToRow, XhWid);
          End
          Else Begin
            sXh := LeftWith0(Idx, XhWid);
          End;
        End
      End;
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    End;
    View1.DataController.ClearSelection;
    GoToXh := LeftWith0(ToRow, XhWid);
    SaveAgain(TADODataSet(Dt));
    If Dt.Locate('序号', GoToXh, []) = False Then
      Dt.First;
  Finally
    Dt.EnableControls;
    View1.EndUpdate;
    HidePnl;
  End;
End;

Procedure TFrmNxHt.DownBtnClick(Sender: TObject);
Var
  CurLine, Cnt, ToRow, XhIdx, IDx: Integer;
  Dt: TDataSet;
  sXh, GoToXh: String;
Begin
  If Not (Assigned(View1.DataController.DataSource) And
    Assigned(View1.DataController.DataSource.DataSet) And
    View1.DataController.DataSource.DataSet.Active) Then Begin
    ShowMessage('无操作数据集!');
    Exit;
  End;
  Dt := View1.DataController.DataSource.DataSet;

  XhIdx := View1.GetItemIndex('序号');
  If XhIdx = -1 Then Begin
    ShowMessage('不能定位序号列!');
    Exit;
  End;
  CurLine := View1.DataController.RecNo;
  Cnt := View1.DataController.RecordCount;
  If Cnt = 0 Then Begin
    ShowMessage('没有记录!');
    Exit;
  End;
  If CurLine = -1 Then Begin
    ShowMessage('请先选择一条记录!');
    Exit;
  End;
  ToRow := GetMoveTOLine(CurLine, Cnt, 1); //获取要移动至的行号
  If ToRow = -9999 Then Exit;
  If ToRow > Cnt Then ToRow := Cnt;
  If ToRow <= 0 Then ToRow := 1;

  ShowPnl(0, Dt.RecordCount);
  View1.BeginUpdate;
  Dt.DisableControls;
  Try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    While Not Dt.Eof Do Begin
      ShowPnl(1);
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      If Idx < CurLine Then Begin
        sXh := LeftWith0(Idx, XhWid);
      End
      Else
        If IDx = CurLine Then Begin
        sXh := LeftWith0(ToRow, XhWid);
      End
      Else
        If (IDx > CurLine) And (IDx <= ToRow) Then Begin
        sXh := LeftWith0(Idx - 1, XhWid);
      End
      Else
        sXh := LeftWith0(Idx, XhWid);
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    End;
    View1.DataController.ClearSelection;
    GoToXh := LeftWith0(ToRow, XhWid);
    SaveAgain(TADODataSet(Dt));
    If Dt.Locate('序号', GoToXh, []) = False Then
      Dt.First;
  Finally
    Dt.EnableControls;
    View1.EndUpdate;
    HidePnl;
  End;
End;

Procedure TFrmNxHt.SortRecBtnClick(Sender: TObject);
Var
  Xh: String;
  Idx: Integer;
  Dt: TDataSet;
Begin
  If Not (Assigned(View1.DataController.DataSource) And
    Assigned(View1.DataController.DataSource.DataSet) And
    View1.DataController.DataSource.DataSet.Active) Then Exit;
  If MessageDlg('确实想排序吗?', mtWarning, [MbYes, MbCancel], 0) <> MrYes Then Exit;
  Dt := View1.DataController.DataSource.DataSet;
  View1.BeginUpdate;
  Dt.DisableControls;
  ShowPnl(0, Dt.RecordCount);
  Try
    SortRecBtn.Enabled := False;
    Idx := 0;
    Dt.First;
    While Not Dt.Eof Do Begin
      ShowPnl(1);
      Inc(Idx);
      Xh := LeftWith0(Idx, xhWid);
      Dt.Edit;
      Dt.FieldByName('序号').AsString := Xh;
      Dt.Post;
      Dt.Next;
    End;
    Dt.First;
  Finally
    HidePnl;
    Dt.EnableControls;
    SortRecBtn.Enabled := True;
    View1.EndUpdate;
  End;
End;

Procedure TFrmNxHt.NOBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  sNo: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  sNo := Trim(VarAsType(DisplayValue, varString));
  If sNo = '' Then Exit;
  If sNo = OpenNO Then Exit;
  If FldValueExist('购销合同', '合同编号', sNo) = True Then Begin
    if AllowAccessBill('购销合同', '合同编号', sNo)=False then begin
      Exit;
    end;
    Case MessageDlg('合同号[' + sNo + ']是一已存在的号码,需要打开吗?', mtWarning, [mbYes, mbCancel], 0) Of
      mrYes: Begin
          OpenData(sNo);
          Exit;
        End;
      mrCancel: Begin
          DisplayValue := OpenNO;
          NOBox.Text := OpenNO;
          Exit;
        End;
    End;
  End;
//  if ChkValidNxhtNo(sNo)=False then begin  //检查采购合同号的格式有效性
//    Exit;
//  end;
  Case MessageDlg('您想将合同号[' + OpenNO + '] 修改为 [' + sNo + ']吗?', mtWarning, [mbYes, mbCancel], 0) Of
    mrYes: Begin
        OpenNO := sNo;
        Modi := True;
      End;
    mrCancel: Begin
        DisplayValue := OpenNO;
        NOBox.Text := OpenNO;
        Exit;
      End;
  End;
End;

Procedure TFrmNxHt.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmNxHt.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(True);
  SGht.Edit;
  SGht.FieldByName('客户编号').AsString := CID;
  UpdateGfInfo(Cid); //根据厂家编号更新资料
End;

Procedure TFrmNxHt.cxDBButtonEdit2PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  BhorJc: String;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  BhorJc := Trim(VarAsType(DisplayValue, varString));
  If BhorJc = '' Then exit;
  UpdateGfInfo(BhorJc); //根据厂家编号更新资料

End;

Procedure TFrmNxHt.GsTtBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Mc: String;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  Mc := Trim(VarAsType(DisplayValue, varString));
  SampleData(SGHT,'单位抬头',Mc);
  GetXfInfo(Mc); //根据中文名称获取本公司的资料
End;

Procedure TFrmNxHt.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  If OnlyView = False Then Begin
    FreshComboBox(GsTtBox.Properties.Items, '公司名称', '简称');
    FreshComboBox(BBBox.Properties.Items, 'F_外币汇率表', '简写');
    FreshLbItems((View1LB.Properties As TcxComboBoxProperties).Items);
  End;
  ShowZfPnl;  //显示作废标志
End;

Procedure TFrmNxHt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CPBH:string;
Begin
  If Not SGhtMx.Active Then
    exit;
  If Not SGht.Active Then
    Exit;
  CPBH := SelProduct(SGHTMX,True);
End;

//Procedure TFrmNxHt.View1CPBHPropertiesButtonClick(Sender: TObject;
//  AButtonIndex: Integer);
//Var
//  NowHth, CpCnName,RecID,CpBH: String;
//  Tbl: TADOQuery;
//  Idx:Integer;
//Begin
//  If Not SGhtMx.Active Then
//    exit;
//  If Not SGht.Active Then
//    Exit;
//  NowHth := Trim(SGht.FieldByName('外销合同号').AsString);
//  If NowHth = '' Then Begin
//    ShowMessage('请先输入外销合同号！');
//    Exit;
//  End;
//
//  RecID := SelTbl('外销合同明细', 'RECNO', '合同号=''' + NowHth + '''','','合同号,产品编号,产品名称,产品规格,厂家名称,产品数量,数量单位,产品单价,总金额,收购单价,收购金额,ID,ID as RECNO,交货时间,工厂交期,备注',True);
//  If RecID <> '' Then Begin
//    If SGhtMx.IsEmpty Then
//      SGhtMx.Append;
//    Tbl := TADOQuery.Create(Self);
//    Tbl.Connection := SGhtMx.Connection;
//    Tbl.SQL.Text:= 'Select * From 外销合同明细';
//    Tbl.SQL.Add('Where 合同号='+addYH(NowHth));
//    if Pos(',',RecID)=0 then begin
//      Tbl.SQL.Add('and ID='+RecID);
//    end else begin
//      Tbl.SQL.Add('and ID in ('+RecID+')');
//    end;
//    try
//      try
//        Tbl.Open;
//        Tbl.First;
//        Idx:=0;
//        while not Tbl.Eof do begin
//          SGhtMx.Edit;
//          if (Idx>0) or (SGHTMX.RecordCount=0) then begin
//            SGHTMX.Append;
//          end else begin
//            SGhtMx.Edit;  //只修改当前记录
//          end;
//          Inc(Idx);
//          CopyRecord(Tbl, SGhtMx);
//          if SGHTMX.State in [dsInsert,dsEdit] then SGHTMX.Edit;
//          SampleData(SGHTMX,'工厂交期',Tbl,'工厂交期');
//          SampleData(SGHTMX,'外销单价',Tbl,'产品单价');
//          SGhtMx.FieldByName('数量').AsFloat := Tbl.FieldByName('产品数量').AsFloat;
//          SGhtMx.FieldByName('外销ID').AsInteger := Tbl.FieldByName('ID').AsInteger;
//          Cpbh:=Trim(Tbl.FieldByname('产品编号').asstring);
//          CpCnName := Trim(GetFldValue('产品表', '中文名称', '产品编号=''' + Cpbh + ''''));
//          If CpCnName <> '' Then
//            SGhtMx.FieldByName('产品名称').AsString := CpCnName;
//          SGhtMx.FieldByName('单价').AsString := Tbl.FieldByName('收购单价').AsString;
//          If Trim(SGhtMx.FieldByName('数量单位').AsString) = '' Then
//            SGhtMx.FieldByName('数量单位').AsString := 'pcs';
//          SampleData(SGhtMx, '金额', '数量', '单价', 2, '*');
//          SampleData(SGHTMX,'外销金额','数量','外销单价',2);
//          if SGHTMX.State in [dsInsert,dsEdit] then SGHTMX.Post;
//          Tbl.Next;
//        end;
//        Tbl.Close;
//      except
//        CopyTo(Tbl.SQL.Text);
//        ShowADOCError;
//      end;
//    finally
//      Tbl.Free;
//    end;
//  End;
//End;

Procedure TFrmNxHt.SGHTMXNewRecord(DataSet: TDataSet);
Begin
  SampleData(DataSet,'序号',LeftWith0(DataSet.RecordCount+1,4));
  SampleData(DataSet, '合同编号', OpenNO);
  SampleData(DataSet, '数量单位', 'PCS');
End;

Procedure TFrmNxHt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
Begin
  If SGHTMx.State In [dsInsert, dsEdit] Then SGHTMX.Post;
End;

Procedure TFrmNxHt.View1SLPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '数量';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '交货数量', vv);
  SampleData(SGHTMX, '金额', '数量', '单价', 2, '*');
  SampleData(SGHTMX, '毛重', '数量', '单件毛重', 2, '*');
  SampleData(SGHTMX, '净重', '数量', '单件净重', 2, '*');
End;

Procedure TFrmNxHt.View1DJPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '单价';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '金额', '数量', '单价', 2, '*');
End;

Procedure TFrmNxHt.View1JEPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '金额';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '单价', '金额', '数量', 4, '/');
End;

Procedure TFrmNxHt.View1DJMZPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '单件毛重';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '毛重', '数量', '单件毛重', 2, '*');
End;

Procedure TFrmNxHt.View1DJJZPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '单件净重';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '净重', '数量', '单件净重', 2, '*');
End;

Procedure TFrmNxHt.View1MZPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '毛重';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '单件毛重', '毛重', '数量', 2, '*');
End;

Procedure TFrmNxHt.View1JZPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '净重';
  SampleData(SGHTMX, Fld, vv);
  SampleData(SGHTMX, '单件净重', '净重', '数量', 2, '*');
End;

Procedure TFrmNxHt.View1DataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
Var
  vv: Double;
Begin
  If Not (SGHT.Active And SGHTMX.Active) Then exit;
  View1.GetFooterSumItemValue(vv, '数量');
  SampleData(SGHT, '合计数量', vv);
  View1.GetFooterSumItemValue(vv, '金额');
  SampleData(SGHT, '合计金额', vv);
  View1.GetFooterSumItemValue(vv, '人民币金额');
  SampleData(SGHT, '人民币金额', vv);
  View1.GetFooterSumItemValue(vv, '退税金额');
  SampleData(SGHT, '退税金额', vv);
End;

Procedure TFrmNxHt.DelBtnClick(Sender: TObject);
Var
  Qry: TAdoQuery;
  Bh: String;
Begin
  BH := Trim(SGHT.Fieldbyname('合同编号').AsString);
  if CheckHasQs(Bh,'购销合同')=True then begin //检查合同是否已经审批
    ShowMessage('合同号['+BH+']已经审批,不能删除!');
    Abort;
    exit;
  end;
  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('购销合同', '合同编号', Bh)) Then Begin
    ShowMessage('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;

  If MessageDlg('您确实想删除此合同吗？', MtWarnIng, [MbYes, MbNo], 0) = MrYes Then Begin
    Modi := False;
    SGht.Close;
    SGhtMx.Close;
    Qry := TAdoQuery.Create(Self);
    Try
      With Qry Do Begin
        Connection := SvData.AdoC;
        Close;
        Sql.Clear;
        Sql.Add('Delete 购销合同明细 Where 合同编号=''' + BH + ''';');
        Sql.Add('Delete 购销合同 Where 合同编号=''' + BH + ''';');
        Sql.Add('Delete 购销合同附件 Where 合同编号=''' + BH + '''');
        ExecSql;
        AddNxhtModiInfo(BH,'删除'{新建,修改,删除});  //增加采购合同修改信息
        SaveDaily(Format('删除购销合同[%s]!', [BH]));
      End;
      Modi := False;
      NewBtn.Click;
      Modi := False;
    Finally
      Qry.Free;
    End;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      LinkTbl.Close;
      LinkTbl.Open;
    end;
  End;
End;

Procedure TFrmNxHt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, vFile, VMail: String;
  CanPrint:Boolean;
Begin
  If Modi Then SaveBtn.Click;
  CanPrint:=True;
  if SGHT.FieldByName('审批OK').AsBoolean=False then begin
     if Get_Prop('未通过审批的合同不能打印','是')='是' then begin
       CanPrint:=False;
     end;
  end;
  AddPrnTask('购销合同',OpenNO);
  SetIni('中文名', SGht.Name, '购销合同', '');
  SetIni('中文名', SGhtMx.Name, '购销合同明细', '');
  vGsMc := Trim(SGht.FieldByName('本公司名称').AsString);
  vCap := GetRptList('内销合同','产品购销合同;产品购销合同格式二;产品购销合同格式三');
  vMail := Trim(SGht.FieldByName('客户邮箱').AsString);
  LocateGsMc(vGsMc);
  ViewReport(Self, VCap, vCap, VMail, '购销合同', '合同编号', OpenNO, CanPrint);
End;

Procedure TFrmNxHt.WriteHtztk; //将各条款写入总条款
Var
  List: TStringList;

  Function GetStr(Fld: String): String;
  Var
    ft: TField;
  Begin
    Result := '';
    ft := SGHT.FindField(Fld);
    If ft <> Nil Then Begin
      If ft.DataType In [ftDate, ftTime, ftDateTime] Then
        Result := FormatDateTime('yyyy"年"mm"月"dd"日"', SGHT.FieldByName(Fld).AsDateTime)
      Else
        Result := TrimRight(SGHT.FieldByName(Fld).AsString);
    End;
  End;
Begin
  If SGHT.Active = False Then Exit;
  List := TStringList.Create;
  Try
    With List Do Begin
      Clear;
      Add('二、品质');
      Add('  1、产品质量要求:' + GetStr('产品质量要求'));
      Add('  2、产品合格率:' + GetStr('产品合格率'));
      Add('  3、外观要求:' + GetStr('外观要求'));
      Add('三、包装');
      Add('  1、包装:' + GetStr('包装'));
      Add('  2、包装尺寸:' + GetStr('包装尺寸'));
      Add('  3、包装说明:' + GetStr('包装说明'));
      Add('四、运输方式及费用:' + GetStr('运输方式及费用'));
      Add('五、交货');
      Add('  1、交货地点:' + GetStr('交货地点'));
      Add('  2、交货时间:' + GetStr('交货时间要求'));
      Add('  3、货样:' + GetStr('货样'));
      Add('六、验货');
      Add('  1、验货:' + GetStr('验货'));
      Add('  2、验货费用:' + GetStr('验货费用'));
      Add('七、付款方式:' + GetStr('付款方式') + ' 付款期限:' + GetStr('付款期限'));
      Add('八、违约责任:' + GetStr('违约责任'));
      Add('九、' + GetStr('确认回传电话'));
      Add('十、解决纠纷方式' + GetStr('解决纠纷方式'));
      Add('十一、附件' + GetStr('附件'));
    End;
    SampleData(SGHT, '合同条款', List.Text);
  Finally
    List.Free;
  End;
End;

Procedure TFrmNxHt.SGHTBeforePost(DataSet: TDataSet);
Begin
  WriteHtztk; //将各条款写入总条款
End;

Procedure TFrmNxHt.cxDBMemo2DblClick(Sender: TObject);
Var
  Dm: TcxDBMemo;
  Fld: String;
  Txt: String;
Begin
  If Not (Sender Is TcxDBMemo) Then Exit;
  Dm := (Sender As TcxDBMemo);
  Dm.Height := 19;
  Fld := Dm.DataBinding.DataField;
  Txt := SGHT.FieldByName(Fld).AsString;
  If ZGetMemoValue(Txt, Txt, '编辑:[' + Fld + ']') Then
    SampleData(SGHT, Fld, Txt);
End;

Procedure TFrmNxHt.cxDBMemo21DblClick(Sender: TObject);
Var
  Dm: TcxDBMemo;
  Fld: String;
  Txt: String;
Begin
  If Not (Sender Is TcxDBMemo) Then Exit;
  Dm := (Sender As TcxDBMemo);
  Fld := Dm.DataBinding.DataField;
  Txt := SGHT.FieldByName(Fld).AsString;
  If ZGetMemoValue(Txt, Txt, '编辑:[' + Fld + ']') Then
    SampleData(SGHT, Fld, Txt);
End;

Procedure TFrmNxHt.View1CPBHPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  cpbh, wxhth: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  cpbh := VarAsType(DisplayValue, varString);
  Cpbh := Trim(cpbh);
  If cpbh = '' Then Exit;
  wxhth := Trim(SGHTMX.FieldByName('外销合同号').AsString);
  If FldValueExist('外销合同明细', '产品编号', cpbh, '合同号=' + AddYH(wxhth)) = false Then Begin
    ErrorText := '外销合同[' + wxhth + ']商品中没有当前产品编号[' + cpbh + '],' + #13 +
      '不允许输入,请检查或重输!';
    Error := True;
  End;
End;

Procedure TFrmNxHt.JMData; //加密数据
Var
  Idx: Integer;
Begin
  If (OnlyYWMan And (Get_Prop('允许业务人员录入采购价', '否') <> '是'))
    And (IsManager = False) Then Begin //仅仅是业务人员
    For Idx := 0 To GCZLGrp.ControlCount - 1 Do Begin
      If (GCZLGrp.Controls[Idx] Is TcxDBButtonEdit) Then Begin
        (GCZLGrp.Controls[Idx] As TcxDBButtonEdit).Properties.EchoMode := eemPassword;
        (GCZLGrp.Controls[Idx] As TcxDBButtonEdit).Properties.PasswordChar := '*';
      End;
      If (GCZLGrp.Controls[Idx] Is TcxDBTextEdit) Then Begin
        (GCZLGrp.Controls[Idx] As TcxDBTextEdit).Properties.EchoMode := eemPassword;
        (GCZLGrp.Controls[Idx] As TcxDBTextEdit).Properties.PasswordChar := '*';
      End;
      (View1DJ.Properties As TcxCurrencyEditProperties).EchoMode := eemPassword;
      (View1DJ.Properties As TcxCurrencyEditProperties).PasswordChar := '*';
      (View1JE.Properties As TcxCurrencyEditProperties).EchoMode := eemPassword;
      (View1JE.Properties As TcxCurrencyEditProperties).PasswordChar := '*';
    End;
  End;
End;

Procedure TFrmNxHt.ValidWxhth(CID: String); //检查外销合同号
Var
  TS: TStrings;
  SQLlike, FLDNAME: String;
  FldType: TFieldType;
  DataSet: TDataSet;
  i: integer;
  CpBh, ZWMC, CJBH, Mt: String;
  adqTemp: TADOQuery;
  YwTs: String;
Begin
  If SGht.Active = False Then Exit;
  If CID = '' Then Exit;
  if AllowAccessBill('外销合同', '合同号', CID)=False then begin
    Abort;
    Exit;
  end;
  SGht.Edit;
  SGht.FieldByName('外销合同号').AsString := CID;
  Mt := GetFldValue('外销合同', '船唛', '合同号=''' + Cid + '''');
  YwTs := GetFldValue('外销合同', '业务提示', '合同号=''' + Cid + '''');
  Sght.Edit;
  Sght.FieldByName('正唛').AsString := Mt;
  Sght.FieldByName('业务提示').AsString := YwTs;
  If Not (SGhtMx.Active) Then
    exit;

  Exit;       //此处修改为明细数据从明细数据一导入

  CjBH := ''; //厂家编号
  TS := SelWx_NxProduct(CjBH, CID, Self);
  If TS = Nil Then
    Exit;

  If (Trim(CjBH) <> '') And (Trim(SGht.FieldByName('供方简称').AsString) = '') Then Begin
    UpdateGfInfo(Cjbh); //根据厂家编号更新资料
  End;

  If Not SGhtMx.IsEmpty Then
    If Application.MessageBox('是否删除已经存在的明细数据?', pchar('导入外销合同数据'), MB_YESNO + MB_ICONQUESTION) = idYes Then Begin
      With SGhtMx Do Begin
        First;
        While Not eof Do
          delete;
      End;
    End;
  //追加数据

  SQLlike := ZConvertIDSQLFmt(TS);
  DataSet := TDataSet(SGhtMx);
  adqTemp := TADOQuery.Create(Self);
  ShowPnl;
  Label50.Caption := '正在导入数据,请等待......';
  SGhtMx.DisableControls;
  Try
    With adqTemp Do Begin
      Connection := SvData.ADOC;
      Close;
      Sql.Clear;
      Sql.Add(' 合同余额 ''' + CID + ''',''' + SQLLike + '''');
      Try
        Open;
      Except Copyto(SQL.Text);
      End;
      ShowPnl(0, RecordCount);
      PBar2.Visible := True;
      While Not eof Do Begin
        DataSet.Append;
        DataSet.Edit;
        ShowPnl(1);
        Cpbh := Trim(FieldByName('产品编号').AsString);
        GetProductInfo(DataSet, Cpbh);
        PBar2.Position := 0;
        PBar2.Max := FieldCount;
        Application.ProcessMessages;
        For i := 0 To FieldCount - 1 Do Begin
          PBar2.Position := PBar2.Position + 1;
          Application.ProcessMessages;
          FLDNAME := fields[i].FullName;
          If (DataSet.FindField(FldName) <> Nil) Then Begin
            FldType := DataSet.FieldByName(FldName).DataType;
            If (FldType In [ftString, ftSmallint, ftInteger, ftWord,
              ftBoolean, ftFloat, ftCurrency, ftDate, ftTime, ftDateTime,
                ftBytes, ftMemo, ftFmtMemo, ftWideString, ftFixedChar, ftLargeint]) Then
              DataSet.FieldByName(FldName).Value := FieldByName(FldName).Value;
          End;
        End;
        DataSet.FieldByName('数量').AsString := FieldByName('产品数量').AsString;
        DataSet.FieldByName('单价').AsString := FieldByName('收购单价').AsString;
        DataSet.FieldByName('外销ID').AsInteger := FieldByName('ID').AsInteger;
        SampleData(DataSet, '金额', '数量', '单价', 2, '*');

        If CpBh <> '' Then Begin
          ZwMc := Trim(GetFldValue('产品表', '中文名称', '产品编号=''' + Cpbh + ''''));
          If ZwmC <> '' Then Begin
            DataSet.Edit;
            DataSet.FieldByName('产品名称').AsString := ZwMc;
          End;
        End;
        DataSet.Post;
        Next;
      End;
      Close;
    End;
  Finally
    SGhtMx.EnableControls;
    HidePnl;
    adqTemp.Free;
  End;
  If Assigned(TS) Then
    Ts.Free;
End;

Procedure TFrmNxHt.WxhthBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID: String;
  Cond: String;
Begin
  Cond:='(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Begin
        Cond := '((使用人员 Like ''%;' + PUserName + ';%'') Or (部门名称=' + ADDYH(PBmmc) + ')  Or (业务员名称=' + ADDYH(PUserName) + '))'; //采购人员必须是同部门的人员
      End;
    2: Begin
        If isYWMan Then Begin
          Cond := '((使用人员 Like ''%;' + PUserName + ';%'') Or (业务员名称=' + ADDYH(PUserName) + '))';
        End
        Else Begin
          Cond := '((使用人员 Like ''%;' + PUserName + ';%'') Or (部门名称=' + ADDYH(PBmmc) + ')  Or (业务员名称=' + ADDYH(PUserName) + '))'; //采购人员必须是同部门的人员
        End;
      End;
  End;

  Cond:=Cond+' and (合同号 in (Select 合同号 From 外销采购余额 Where ISNULL(采购余额,0)>0))';
  Cond:=AddKhJcLimitCond(Cond);
  Cond:='Where '+Cond;

  CID := SelTbl('外销合同', '合同号', Cond, '日期');
  If CID <> '' Then Begin
    ValidWxhth(CID); //检查外销合同号
  End;
End;

Procedure TFrmNxHt.WxhthBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  CID: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  CID := VarAsType(DisplayValue, varString);
  If CID = '' Then Exit;
  ValidWxhth(CID); //检查外销合同号
End;

procedure TFrmNxHt.BBBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BB:string;
begin
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  bb:=VarAsType(DisplayValue,varString);
  bb:=Trim(UpperCase(BB));
  SampleData(SGHT,'币别',BB);
  if BB='RMB' then
    SampleData(SGHT,'汇率',1)
  else
    SampleData(SGHT,'汇率',GetUSDHL(BB));  //获取外币的汇率);
end;

procedure TFrmNxHt.SGHTMXBeforePost(DataSet: TDataSet);
begin
  CalcTsJe;  //计算退税金额
  WtDetailLB(DataSet);
end;

procedure TFrmNxht.ShowZfPnl;  //显示作废标志
begin
  if ISZFHT then begin
    ZfPnl.Top:=(Height-zfpnl.Height) div 2;
    ZfPnl.Width:=(Width-zfpnl.Width) div 2;
    ZfPnl.Visible:=True;
    ZfPnl.BringToFront;
  end else begin
    ZfPnl.Visible:=False;
    ZfPnl.SendToBack;
  end;
end;

procedure TFrmNxHt.CalcTsJe;  //计算退税金额
var
  vv,Hl:Double;
begin
  With SGHTMX do begin
    Hl:=FieldByName('汇率').AsFloat;
    if Hl=0 then Hl:=1;
    vv:=FieldByName('金额').AsCurrency * HL /1.17 * FieldByName('退税率').AsFloat/100;
    SampleData(SGHTMX,'退税金额',vv);
  end;
end;

procedure TFrmNxHt.View1TSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:String;
  vv:Double;
begin
  Fld:='退税率';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(SGHTMX,Fld,vv);
  CalcTsJe;  //计算退税金额
end;

procedure TFrmNxHt.InpotBtnClick(Sender: TObject);
var
  FpNo,aId:string;
  TS: TStrings;
  SQLlike, FLDNAME: String;
  FldType: TFieldType;
  DataSet: TDataSet;
  idx: integer;
  CpBh, ZWMC, CJBH, Mt, Cond: String;
  adqTemp: TADOQuery;
  YwTs: String;
begin
  Cond := AddKhJcLimitCond('');
  FpNo:=SelTbl('信用证条款','发票号','','发票日期','发票号,发票日期,合同号,客户简称,客户名称,业务员名称,合计金额');
  if FpNo='' then Exit;
  Ts:=SelWx_DataMx1(FpNo,Self);
  if Assigned(TS)=False then Exit;
  If Not SGhtMx.IsEmpty Then begin
    If Application.MessageBox('是否删除已经存在的明细数据?', pchar('导入外销合同数据'), MB_YESNO + MB_ICONQUESTION) = idYes Then Begin
      With SGhtMx Do Begin
        First;
        While Not eof Do
          delete;
      End;
    End;
  end;
  SQLlike := ZConvertIDSQLFmt(TS);
  DataSet := TDataSet(SGhtMx);
  adqTemp := TADOQuery.Create(Self);
  ShowPnl;
  Label50.Caption := '正在导入数据,请等待......';
  SGhtMx.DisableControls;
  Try
    With adqTemp Do Begin
      Connection := SvData.ADOC;
      Close;
      Sql.Clear;
      SQL.Text:='Select * From 明细数据一';
      SQL.Add('Where ID in '+SQLlike );
      Try
        Open;
      Except
        Copyto(SQL.Text);
      End;
      ShowPnl(0, RecordCount);
      PBar2.Visible := True;
      for idx:=0 to TS.Count-1 do begin
        ShowPnl(1);
        aId:=TS.Strings[Idx];
        if Locate('ID',aId,[])=True then begin
          DataSet.Append;
          CopyRecord(adqTemp,DataSet,'序号,单价,金额');
          SampleData(DataSet,'产品名称',adqTemp,'中文名称');
          SampleData(DataSet,'合计毛重',adqTemp,'毛重');
          SampleData(DataSet,'合计净重',adqTemp,'合计净重');
          if DataSet.State in [dsInsert,dsEdit] then DataSet.Post;
        end;
      end;
      Close;
    End;
  Finally
    SGhtMx.EnableControls;
    HidePnl;
    adqTemp.Free;
  End;
  If Assigned(TS) Then
    Ts.Free;
end;

procedure TFrmNxHt.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssAlt in Shift) and (Key=vk_F4) then begin
    Key := 0;  
    Close;
  end;
end;

procedure TFrmNxHt.MustFldMnuClick(Sender: TObject);
begin
  SetMustFld('购销合同;购销合同明细');
end;

End.

