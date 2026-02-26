Unit DDHSQEdit;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxMRUEdit, cxDropDownEdit,
  cxTextEdit, cxCurrencyEdit, cxButtonEdit, RM_dset, RM_dbset, ExtCtrls,
  ADODB, Buttons, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  StdCtrls, cxCheckBox, cxDBEdit, cxSpinEdit, DBCtrls, RXDBCtrl,
  cxMaskEdit, cxCalendar, cxPC, dxPageControl, cxContainer, cxLabel, Mask,
  AutoPnl, StdActns, ActnList, ComCtrls, cxBlobEdit, cxMemo, cxGridDBBandedTableView,
  siComp, siLngLnk, Base_Frm, AutoGrpBox;

Type
  TFrmDDHSQEdit = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Image1: TImage;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    Timer1: TTimer;
    KeyLbl: TLabel;
    TtlLbl: TcxLabel;
    OpenTimer: TTimer;
    ZfPnl: TAutoPanel;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    PopupMenu1: TPopupMenu;
    X1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    U1: TMenuItem;
    A1: TMenuItem;
    N1: TMenuItem;
    FromBjdMnu: TMenuItem;
    N2: TMenuItem;
    MustMnu: TMenuItem;
    MsgPnl: TPanel;
    Label51: TLabel;
    SpeedButton1: TSpeedButton;
    PBar: TProgressBar;
    N3: TMenuItem;
    batchMnu: TMenuItem;
    siLangLinked1: TsiLangLinked;
    Mpnl: TAutoPanel;
    ZDRQBox: TcxDBDateEdit;
    KHDDHBox: TcxDBTextEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label4: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    KHJCBox: TcxDBButtonEdit;
    SLBox: TcxDBTextEdit;
    XDRQBox: TcxDBDateEdit;
    JGDWBox: TcxDBButtonEdit;
    CZRBox: TcxDBComboBox;
    NoBox: TcxButtonEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    MDGBox: TcxDBComboBox;
    CQBox: TcxDBTextEdit;
    cxDateEdit2: TcxDateEdit;
    Label7: TLabel;
    DDFromBox: TcxDBComboBox;
    lbl1: TLabel;
    BgsMcBox: TcxDBMRUEdit;
    Label14: TLabel;
    DSDDLXBox: TcxDBComboBox;
    Label15: TLabel;
    LDRBox: TcxDBComboBox;
    Label16: TLabel;
    BoxMlQK: TcxDBTextEdit;
    Label17: TLabel;
    BoxFLQK: TcxDBTextEdit;
    Label18: TLabel;
    cxDBComboBox1: TcxDBComboBox;
    Label19: TLabel;
    CPLBBox: TcxDBComboBox;
    Label20: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label21: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label22: TLabel;
    BoxWwcSL: TcxDBTextEdit;
    LblDDH: TLabel;
    BoxDDH: TcxDBTextEdit;
    Label1: TLabel;
    BoxDDState: TcxDBComboBox;
    GrpMX: TAutoGrpBox;
    PnlTool: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cdsDtl: TADOQuery;
    dsDtl: TDataSource;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1Color: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1Price: TcxGridDBColumn;
    View1Amount: TcxGridDBColumn;
    View1DESP: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    Label23: TLabel;
    MLJQQBox: TcxDBDateEdit;
    Label24: TLabel;
    MLJQCBox: TcxDBDateEdit;
    lbl2: TLabel;
    BoxGCWCSJ: TcxDBTextEdit;
    GcJQBox: TcxDBDateEdit;
    Label25: TLabel;
    BoxCD: TcxDBComboBox;
    Procedure FormShow(Sender: TObject);
    Procedure cdsMainNewRecord(DataSet: TDataSet);
    Procedure cdsMainAfterEdit(DataSet: TDataSet);
    Procedure NewBtnClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure NoBoxButtonClick(Sender: TObject);
    Procedure WbjeEditExit(Sender: TObject);
    Procedure SaveAsBtnClick(Sender: TObject);
    Procedure DelBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure Timer1Timer(Sender: TObject);
    Procedure cdsMainAfterOpen(DataSet: TDataSet);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure cdsMainAfterClose(DataSet: TDataSet);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MustMnuClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure batchMnuClick(Sender: TObject);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBButtonEdit3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure XDRQBoxPropertiesCloseUp(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cxDateEdit2PropertiesInitPopup(Sender: TObject);
    procedure NoBoxDblClick(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsDtlAfterEdit(DataSet: TDataSet);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure cdsDtlAfterClose(DataSet: TDataSet);
    procedure View1CPSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1PricePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1AmountPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure GCJQBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainBeforePost(DataSet: TDataSet);
  Private
    { Private declarations }
    FHasMX:Boolean;    //是否存在订单号明细数据
    FKeyFLD:string;
    FStopBatch:Boolean;
    FLocateXh:String;
    FHasQs: Boolean;
    FMaxXh: String; //记录当前合同的最大序号
    FHasOpen: Boolean; //是否执行了打开数据对话
    FOpenNo: String; //打开的号码
    FModi: Boolean; //是否已经修改数据
    FIsNew: Boolean; //当前是否是新的单证  此属性是确保在保数据时保证合同号不重复
    FOnlyView: Boolean; //当前是否仅仅是浏览数据状态

    Procedure ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
    Procedure HidePnl;

    procedure SetHasMX(const Value:Boolean);
    Procedure SetOpenNO(Const Value: String);
    Procedure SetModi(Const Value: Boolean);
    Procedure SetIsNew(Const Value: Boolean);
    Procedure SetOnLyView(Const Value: Boolean);
    procedure SetKeyFLD(const Value:string);
    Procedure UpDateClient(KhBh: String); //从客户表中更新客户数据
    Procedure SaveData; //保存数据
    procedure LockSpecialBox;  //锁定特定的文本框，仅允许指定权限人员编辑
  Public
    { Public declarations }
    LinkTbl:TDataSet;
    ISZFHT:Boolean;
    Property OpenNo: String Read FOpenNO Write SetOpenNO;
    Property Modi: Boolean Read FModi Write SetModi;
    Property IsNew: Boolean Read FIsNew Write SetIsNew;
    Property OnlyView: Boolean Read FOnlyView Write SetOnlyView;
    property KeyFLD:string read FKeyFLD write SetKeyFLD;
    property HasMX:Boolean read FHasMX write SetHasMX;

    Procedure OpenData(aOpenNo: String); //打开数据
  End;

function CreateNewDDHno:string;  //创建一个新的订单号
function DDHCutRight(sNo:string):string;  //去掉订单号右侧的非数字字符
function GetDigitDDH(sDDH:string):string;  //获取订单号中纯数字订单号

Procedure OpenDDHSQ(aOpenNO: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MDiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开外销合同

Var
  FrmDDHSQEdit: TFrmDDHSQEdit;

Implementation

Uses
  MyPublic, Set_Color, Sv_Data, Values, SelClient, Sel_Tbl, Move_Rec,
  uSelectProduct, uSelectFactroyPrice, PreviewForm, Sel_CommTbl,
  Wait, ShowMemou, CateCreateUnit, Set_MustInput, SelKhXjdMxToHT,
  Product_New, Grid_Style, Sel_DDH;

{$R *.dfm}

function GetDigitDDH(sDDH:string):string;  //获取订单号中纯数字订单号
var
  sDigDDH:string;
  Idx:Integer;
begin
  sDigDDH:='';
  for Idx := 1 to Length(sDDH) do begin
    if Word(sDDH[Idx]) in [Word('0')..Word('9')] then begin
      sDigDDH:=sDigDDH+sDDH[Idx];
    end else
    if sDDH[Idx]='-' then begin
      sDigDDH:=sDigDDH+sDDH[Idx];
    end;
  end;
  Result:=sDigDDH;
end;

function GeNextMaxZTEXDDH:string;    //返回ZTEX的下一个最大订单号
var
  Qry:TADOQuery;
  sNewNO:string;
begin
  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('Select Max(订单号) as 订单号 from 订单号表 ');
    Qry.SQL.Add('where (1=1) ');
    Qry.SQL.Add('  and CHARINDEX(''-'',订单号,0)=0 ');
    Qry.SQL.Add('  and LEN(订单号)=5 ');
    Qry.SQL.Add('  and (订单号 like ''1%'' or 订单号 like ''2%'') ');
    Qry.Open;
    sNewNO := GetSS(Qry,'订单号','0');
    sNewNO:= IntToStr(StrToIntDef(sNewNO,0)+1);
    Result := sNewNO;
  finally
    Qry.Free;
  end;
end;


function CreateNewDDHno:string;  //创建一个新的订单号
var
  sNewNO,DefaLeft,sNo:String;
begin
  if SameText(DefaDataBase,'ZTEX') then begin
    sNewNO:= GeNextMaxZTEXDDH;    //返回ZTEX的下一个最大订单号
    while True do Begin
      if FldValueExist('订单号表','订单号',sNewNo)=True then Begin
        sNewNO:= IntToStr(StrToIntDef(sNewNO,0)+1);
        Continue;
      End else begin
        Break;
      end;
    End;
  end else
  if SameText(DefaDataBase,'JHMDATA') then begin      //金海曼
    DefaLeft := 'JHM'+ FormatDateTime('yy',Date);
    sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,4);
    sNo := StringReplace(sNewNO,DefaLeft,'',[]);
    if StrToIntDef(sNo,0)=0 then begin
      DefaLeft := 'J'+ FormatDateTime('yy',Date);
      sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,4);
      sNo := StringReplace(sNewNO,DefaLeft,'',[]);
      DefaLeft := 'JHM'+ FormatDateTime('yy',Date);
      sNewNO := DefaLeft + sNo;
    end;
  end else
  if SameText(DefaDataBase,'PHDATA') then begin      //品航寝具
    DefaLeft := 'PH'+ FormatDateTime('yy',Date);
    sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,4);
  end else
  if SameText(DefaDataBase,'XIESH') then begin    //协盛和
    DefaLeft := FormatDateTime('yy',Date)+'PO'+ FormatDateTime('mm',Date);
    sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,3);
  end else
  if SameText(DefaDataBase,'YINTEX') then begin      //益泰翔
    if sametext(PGSDM,'益泰翔')=True then Begin
      DefaLeft := FormatDateTime('yymm',Date)+ SearchPY(PUserName) ;
      sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,2);
    End else begin
      DefaLeft := FormatDateTime('yy',Date)+'PO'+ FormatDateTime('mm',Date);
      sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,3);
    end;
  end else
  if SameText(DefaDataBase,'BDDATA') then begin    //宾帝
    DefaLeft := 'B'+ FormatDateTime('yy',Date);
    sNewNO:= GetNextMaxNo('订单号表','订单号',DefaLeft,4);
  end else begin
    sNewNO:= GetFldValue('S_最大单据编号','最大编号','单据名称=''订单号表''');
    sNewNO:= LeftWith0(StrToIntDef(sNewNO,0)+1,5);
    while True do Begin
      if FldValueExist('订单号表','订单号',sNewNo)=True then Begin
        sNewNO:= IntToStr(StrToIntDef(sNewNO,0)+1);
        Continue;
      End else begin
        Break;
      end;
    End;
  end;
  Result := sNewNO;
end;

function DDHCutRight(sNo:string):string;  //去掉订单号右侧的非数字字符开始的右侧部分
var
  Idx:Integer;
  sLeft:string;
begin
  sLeft:='';
  for Idx := 1 to Length(sNo) do begin
    if Word(sNo[Idx]) in [Word('0')..Word('9')] then begin
      sLeft := sLeft + Copy(sNo,Idx,1);
    end else begin
      Break;
    end;
  end;
//  ShowMessage(sLeft);
  Result := sLeft;
end;

Procedure OpenDDHSQ(aOpenNO: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MDiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开外销合同
Var
  NewForm: TFrmDDHSQEdit;
Begin
  ShowWait('正在打开订单号数据,请等待...');
  NewForm := TFrmDDHSQEdit.Create(Application.MainForm);
  With NewForm Do Begin
    OnlyView := aOnlyView;
    LinkTbl:=aLinkTbl;
    OpenNo := aOpenNo;
    ISZFHT:=aIsZFHt;
    Modi := False;
    If MDiChild Then Begin
      FormStyle := FsMdiChild;
      ShowWindow(Handle, SW_SHOWNA);
      If (Not Visible) Then Visible := True;
      Top := 0;
      Left := 0;
      Height := Application.MainForm.ClientHeight - 50;
      Width := Application.MainForm.ClientWidth - 6;
      BringToFront;
      Setfocus;
    End
    Else Begin
      FreeWait;
      ShowModal;
      Free;
    End;
  End;
  FreeWait;
End;

Procedure TFrmDDHSQEdit.SaveData; //保存数据
Var
  CurNO,JgTk, LastErr: String;
  MustLb,MustFOB:Boolean;
  NewNo, DefaLeft,Yea: String;
Begin
  If Trim(NoBox.Text) = '' Then Begin
    ShowMessage('订单号为空,不能保存数据!');
    Abort;
    Exit;
  End;
  If (OpenNO <> Trim(NoBox.Text)) Then
    OpenNo := Trim(NoBox.Text);
  If IsNew Then Begin //如果是新单,保存时检查合同号是否唯一
    CurNo := OpenNO;
    If FldValueExist('订单号表', KeyFLD, CurNO) Then Begin
      NewNo := DDHSQEdit.CreateNewDDHno;  //创建一个新的订单号
      if MessageDlg(KeyFLD+'[' + CurNo + ']已经存在!,您需要改为['+NewNo+']吗?',mtConfirmation,[mbYes,mbCancel],0)<>MrYes then begin
        abort;
        Exit;
      end;
      OpenNo:=NewNo;
      NoBox.Text:=OpenNo;
    End;
    If FldValueExist('订单号表', KeyFLD, OpenNo) Then Begin
      MessageDlg(KeyFLD+'[' + OpenNo + ']已经存在!',mtwarning,[mbOk],0);
      Abort;
    end;
  End;
  With cdsMain Do Begin
    First;
    SampleData(cdsMain, KeyFLD, OpenNO); //比较数据是否相同,如果不同,修改
    if SameText(KeyFLD,'子订单号')=True then Begin
      SampleData(cdsMain,'订单号',DDHCutRight(OpenNo));  //去掉订单号右侧的字母
    End;
    Next;
    While Not Eof Do
      Delete;
    First;
  End;
  If CheckMustInput(Self,'订单号表',cdsMain,KeyFLD+',客户简称') then begin
    Abort;
    exit;
  end;
  if HasMX then Begin
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      if SameText(KeyFLD,'子订单号')=True then Begin
        if cdsDtl.FindField(KeyFLD)<>nil then begin
          SampleData(cdsDtl,KeyFLD, OpenNO);
        end else begin
          SampleData(cdsDtl, '订单号', OpenNO);
        end;
      End else begin
        SampleData(cdsDtl, '订单号', OpenNO);
      end;
      cdsDtl.Next;
    end;
    cdsDtl.First;
    If cdsDtl.State In [dsInsert, dsEdit] Then cdsDtl.Post;
  end;
  If cdsMain.State In [dsInsert, dsEdit] Then cdsMain.Post;

  Try
    SaveDaily('修改并保存订单号申请[' + OpenNo + ']');
    SvData.ADOC.BeginTrans;
    cdsMain.UpdateBatch();
    if HasMX then cdsDtl.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    IsNew := False;
    MessageInformation('温馨提示：数据保存成功!');
  Except
    LastErr:=GetADOCError;
    LastErr := LastErr +#13 + GetException();
    SvData.ADOC.RollbackTrans;
    if Pos('PRIMARY KEY',UpperCase(LastErr))>0 then begin
      MessageDlg('号码重复,请修改号码!',mtError,[mbOK],0);
      Abort;
    end;
    If SaveAgain(cdsMain) Then Begin
      if HasMX then SaveAgain(cdsDtl);
      Modi := False;
      IsNew := False;
    End
    Else Begin
      ShowMessage('不能保存数据,请重试或联系管理员!'+#13+LastErr);
      Abort;
    End;
  End;
End;

Procedure TFrmDDHSQEdit.OpenData(aOpenNo: String); //打开数据
Var
  TranSQL,FromSQL: String;
  Cl: TcxGridDBColumn;
  YwyMan:String;
Begin
  If Modi Then Begin
    Case MessageDlg(KeyFLD+'[' + OpenNO + ']数据已经修改,您需要保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveData; //保存数据
      MrCancel: Begin
          If Trim(NoBox.Text) <> FOpenNO Then NoBox.Text := FOpenNO;
          Exit;
        End;
    End;
  End;
  aOpenNo := Trim(aOpenNo);
  TranSQL := KeyFLD+'=''' + aOpenNO + '''';
  ReplaceSQLSet(cdsMain, TranSQL);
  if HasMX then ReplaceSQLSet(cdsDtl, TranSQL);
  Try
    cdsMain.Open;
    OpenNO := aOpenNo;
    If Trim(aOpenNo) <> '' Then Begin
      If cdsMain.RecordCount = 0 Then
        cdsMain.Append;
    End;
    if HasMX then begin
      cdsDtl.Open;
      if cdsDtl.IsEmpty then cdsDtl.Append;
    end;
    YwyMan:=Trim(cdsMain.FieldByName('业务员名称').AsString);
    If FOnlyView Then begin
      SetColor(Self, Not FOnlyView);
      if Pos('[只读]',Caption)=0 then Caption:=Caption+'  [只读]';
    end else begin
      if DataCanEdit(Self,YwyMan) then begin
        SetColor(Self,True);
      end else begin
        SetColor(Self, False);
      end;
    end;
    Modi := False; //初始化为示修改数据状态
    FHasOpen := True; //是否执行了打开数据对话
  Except
    ShowMessage('不能打开数据集!');
  End;
End;

Procedure TFrmDDHSQEdit.SetOnLyView(Const Value: Boolean);
Begin
  If FOnlyView = Value Then Exit;
  FOnlyView := Value;
End;

procedure TFrmDDHSQEdit.SetHasMX(const Value: Boolean);
begin
  if Value<>FHasMX then begin
    FHasMX := Value;
  end;
  GrpMX.Visible := FHasMX;
  if FHasMX=False then begin
    Mpnl.Align := alClient;
  end;
end;

Procedure TFrmDDHSQEdit.SetIsNew(Const Value: Boolean);
Begin
  If FIsNew = Value Then Exit;
  FIsNew := Value;
  DelBtn.Enabled := (Not FIsNew) And AllowDel; //允许点击删除按钮;
  SaveAsBtn.Enabled := (Not FIsNew);
  If Not FOnlyView Then Begin
    DelBtn.Enabled := False;
    SaveBtn.Enabled := False;
  End;
End;

procedure TFrmDDHSQEdit.SetKeyFLD(const Value: string);
begin
  if FKeyFLD=Value then Exit;
  FKeyFLD := Value;
  KeyLbl.Caption := Format('%s:',[FKeyFLD]);
  LblDDH.Visible := (FKeyFLD='子订单号');
  BoxDDH.Visible := LblDDH.Visible;
end;

Procedure TFrmDDHSQEdit.SetOpenNO(Const Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNO = Value Then Exit;
  FOpenNO := Value;
  SaveBtn.Enabled := FModi And (Trim(FOpenNo) <> '') And (Not FOnlyView);
  If Not FOnlyView Then Begin
    DelBtn.Enabled := False;
    SaveBtn.Enabled := False;
  End;
End;

Procedure TFrmDDHSQEdit.SetModi(Const Value: Boolean);
Begin
  If Value = False Then Begin
    If cdsMain.State In [dsInsert, dsEdit] Then cdsMain.Post;
    if HasMX then If cdsDtl.State In [dsInsert, dsEdit] Then cdsDtl.Post;
  End;
  SaveBtn.Enabled := Value And (Trim(OpenNo) <> '');
  If FOnlyView Then Begin
    DelBtn.Enabled := False;
    SaveBtn.Enabled := False;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Procedure TFrmDDHSQEdit.FormCreate(Sender: TObject);
Begin
  HasMX := TblExist('订单号表明细');    //是否需要处理订单明细的代码 
  FHasOpen := False; //是否执行了打开数据对话
  OpenNo := '';
  HideDBField; 
End;

Procedure TFrmDDHSQEdit.FormShow(Sender: TObject);
Begin
  NewBtn.Enabled := AllowNew; //允许点击新建按钮
  DelBtn.Enabled := AllowDel; //允许点击删除按钮
  PrintBtn.Enabled := AllowPrn; //允许点击打印按钮
  OpenTimer.Enabled := True;
  NewBtn.Enabled := isYWMan;
  SaveAsBtn.Enabled := isYWMan;
End;

procedure TFrmDDHSQEdit.GCJQBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss,ls:String;
begin
  ss:= trim(variantasstring(displayValue));
  if ss='' then exit;
  ss := StringReplace(ss,'/',DateSeparator,[rfReplaceAll]);
  ss := StringReplace(ss,'-',DateSeparator,[rfReplaceAll]);
  ls := copy(ss,1,10);
  if MyPosCount(DateSeparator,ls)<2 then begin
    MessageError('工厂交期前10位必须以日期格式开头,格式为:'+Format('2000%s01%s01',[DateSeparator,DateSeparator]));
    ss := formatdatetime(Format('yyyy%smm%sdd',[DateSeparator,DateSeparator]),Date+15);
  end;
  SampleData(cdsMain,'工厂交期',ss);
end;

Procedure TFrmDDHSQEdit.cdsMainNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
      Exit;
    end;
//    SetNull(DataSet);
    Edit;
    FieldByName(KeyFLD).AsString := OpenNo;
    if SameText(KeyFLD,'子订单号')=True then Begin
      SampleData(cdsMain,'订单号',DDHCutRight(OpenNo));  //去掉订单号右侧的字母
    End;
    FieldByName('日期').AsDateTime := Date;
    FieldByName('下单日期').AsDateTime := Date;
    FieldByName('工厂交期').AsString := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',FieldByName('下单日期').AsDateTime + 30);
    FieldByName('船期').AsString := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',FieldByName('下单日期').AsDateTime + 30 +3);

    FieldByName('部门编号').AsString := PBmBh;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员编号').AsString := PUserId;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('使用人员').AsString := PUseMans ;
    FieldByName('订单来源').AsString := '外销(传统)' ;
    FieldByName('理单人员').AsString := PUserName;
    FieldByName('操作人').AsString := PUserName;

    FieldByName('所属公司').AsString := PGSDM;
    FieldByName('本公司名称').AsString := PGSDM;
    FieldByName('订单状态').AsString := '确认';

  End;
End;

procedure TFrmDDHSQEdit.XDRQBoxPropertiesCloseUp(Sender: TObject);
var
  ThisDate:TDateTime;
begin
  inherited;
  ThisDate := XDRQBox.EditValue ;
  if VarIsNullDate(XDRQBox.EditValue) then Exit;
  cxDateEdit2.Date := ThisDate+30+3 ;
  SampleData(cdsMain,'工厂交期',ThisDate+30);
  SampleData(cdsMain,'船期',FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',ThisDate+30+3));
end;

Procedure TFrmDDHSQEdit.cdsMainAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmDDHSQEdit.NewBtnClick(Sender: TObject);
var
  NewNo:string;
begin
  NewNo := CreateNewDDHno;  //创建一个新的订单号
  OpenData(NewNo);
End;

Procedure TFrmDDHSQEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmDDHSQEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveData; //保存数据
      MrCancel: CanClose := False;
    End;
  End;
End;

Procedure TFrmDDHSQEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmDDHSQEdit.SaveBtnClick(Sender: TObject);
Begin
  SaveData; //保存数据
  if Assigned(LinkTbl) and LinkTbl.Active then begin
    LinkTbl.Close;
    LinkTbl.Open;
  end;
End;

Procedure TFrmDDHSQEdit.NoBoxButtonClick(Sender: TObject);
Var
  aNo, Cond: String;
Begin
  Cond := '';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := ' 部门编号=''' + PBmmc + '''';
    2: Cond := ' 使用人员 Like ''%;' + PUserId + ';%'' Or 业务员编号=''' + PUserId + '''';
  End;
  Cond := AddKhJcLimitCond(Cond);   //加入限制客户简称的限制条件
  aNo := SelDDH('');
  If ANo <> '' Then Begin
    OpenData(aNo);
  End;
End;

procedure TFrmDDHSQEdit.NoBoxDblClick(Sender: TObject);
begin
  inherited;
  NoBox.Properties.ReadOnly := not NoBox.Properties.ReadOnly;
  if NoBox.Properties.ReadOnly then NoBox.Style.Color := clMoneyGreen
  else NoBox.Style.Color := clWhite;
end;

procedure TFrmDDHSQEdit.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  NewNo,DigNo, Id: String;
  NewExist: Boolean;
Begin
  NewNo := VarToStrDef(DisplayValue,'');
  If NewNo = OpenNo Then Exit;
  if NewNo='' then Exit;

  DigNo:=GetDigitDDH(NewNo);

  Id := IntToStr(GetII(cdsMain,'ID'));
  NewExist := FldValueExist('订单号表', KeyFlD, NewNo, 'ID<>' + Id);
  If NewExist Then Begin
    ErrorText:=Format('订单号"%s"重复，请尝试输入新的订单号!',[NewNo]);
    Error:=True;
    Exit;
  End;
  NewExist := FldValueExist('订单号表', '数字订单号', DigNo, 'ID<>' + Id);
  If NewExist Then Begin
    ErrorText:=Format('数字订单号"%s"重复，请尝试输入新的订单号!',[DigNo]);
    Error:=True;
    Exit;
  End;
  If MessageDlg('您需要改变号码吗?' + #13 + '原号码:' + OpenNo + #13 + '新号码:' + NewNO,
    MtWarning, [MbYes, Mbcancel], 0) = MrYes Then Begin
    OpenNo := NewNO; //0811
    If cdsMain.Active Then Begin
      cdsMain.Edit;
      cdsMain.FieldByName(KeyFLD).AsString := NewNo;
      cdsMain.FieldByName('数字订单号').AsString := DigNo;
    End;
  End
  Else Begin
    NoBox.Text := OpenNO;
    Exit;
  End;
end;

Procedure TFrmDDHSQEdit.WbjeEditExit(Sender: TObject);
Begin
  If Sender Is TDbEdit Then Begin
    If (Sender As TDbEdit).Modified Then Begin
      (Sender As TDbEdit).Modified := False;
      If cdsMain.Active And (cdsMain.State In [dsInsert, dsEdit]) Then
        cdsMain.Post;
    End;
  End;
End;

Procedure TFrmDDHSQEdit.SaveAsBtnClick(Sender: TObject);
Var
  NewNo: String;
Begin
  NewNo := DDHSQEdit.CreateNewDDHno;  //创建一个新的订单号

  If InputQuery('另存为:', '请输入另存为的号码:', NewNo) Then Begin
    If FldValueExist('订单号表', KeyFLD, NewNo) Then Begin
      ShowMessage(Format('号码[%s]已经存在!', [NewNo]));
      Exit;
    End;
    Try
      SaveDaily('将订单号[' + OpenNo + ']另存为[' + NewNo + ']');
      SaveAsData(cdsMain, '订单号表', KeyFLD, NewNo,'');
      OpenData(NewNO);
      Modi := False;
    Except
      Raise;
    End;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      LinkTbl.Close;
      LinkTbl.Open;
    end;
  End;
End;

Procedure TFrmDDHSQEdit.DelBtnClick(Sender: TObject);
Var
  Qry: TAdoQuery;
  Bh: String;
Begin
  BH := Trim(cdsMain.Fieldbyname(KeyFLD).AsString);
  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('订单号表', KeyFLD, Bh)) Then Begin
    ShowMessage('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  If MessageDlg('您确实想删除此订单号吗？', MtWarnIng, [MbYes, MbNo], 0) = MrYes Then Begin
    Modi := False;
    cdsMain.Close;
    Qry := TAdoQuery.Create(Self);
    Try
      With Qry Do Begin
        Connection := SvData.AdoC;
        Close;
        Sql.Clear;
        Sql.Add('Delete 订单号表 Where '+KeyFLD+'=''' + BH + '''');
        ExecSql;

        SaveDaily(Format('删除订单号表[%s]!', [BH]));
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

procedure TFrmDDHSQEdit.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active and (cdsDtl.RecordCount>0) then cdsDtl.Delete;
end;

Procedure TFrmDDHSQEdit.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, VMail: String;
  CanPrint:Boolean;
Begin
  If Modi Then SaveBtn.Click;
  CanPrint:=True;
  SetIni('中文名', cdsMain.Name, '订单号表', '');
  vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  AddPrnTask('订单号表',NoBox.Text);
  SetINI('报表', '订单号表报表标题','','');
  SetINI('报表', '订单号表报表文件','','');
  vCap := GetRptList('订单号表','订单号申请单表');
  vMail := '';
  ViewReport(Self, VCap, vCap, VMail, '订单号表', KeyFLD, NoBox.Text,CanPrint);
End;

Procedure TFrmDDHSQEdit.Timer1Timer(Sender: TObject);
Var
  Cl: TcxGridDBColumn;
Begin
  Timer1.Enabled := False;
//  FreshComboBox(WbbbBox.Properties.LookupItems, 'F_外币汇率表', '简写');
  FreshComboBox(MDGBox.Properties.Items,'F_目的港口','港口');
  FreshComboBox(CZRBox.Properties.Items,'用户表','姓名','部门名称 Like ''%业务%''');
  FreshComboBox(LDRBox.Properties.Items,'用户表','姓名','');
  FreshComboBox(DDFromBox.Properties.Items,'F_订单来源','订单来源');
  FreshComboBox(BgsMcBox.Properties.LookupItems, '公司名称', '简称');
  FreshComboBox(DSDDLXBox.Properties.Items,'F_电商订单类型','电商订单类型');
  if HasMX then begin
    FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  end;
End;

procedure TFrmDDHSQEdit.UpDateClient(KhBh: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From 客户表 ';
  Qry.SQL.Add('Where 客户编号=''' + KhBh + ''' Or 客户简称=''' + Khbh + '''');
  Try
    Qry.Open;
    If Qry.RecordCount > 0 Then Begin
      CopyRecord(Qry, cdsMain,'使用人员');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmDDHSQEdit.View1AmountPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '总金额';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  SampleData(cdsDtl,'产品单价','总金额','产品数量',2,'/');
end;

procedure TFrmDDHSQEdit.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if HasMX then Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmDDHSQEdit.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if HasMX then Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmDDHSQEdit.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True);
end;

procedure TFrmDDHSQEdit.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True);
end;

procedure TFrmDDHSQEdit.View1CPSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '产品数量';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  SampleData(cdsDtl,'总金额','产品数量','产品单价',2);
end;

procedure TFrmDDHSQEdit.View1PricePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '产品单价';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  SampleData(cdsDtl,'总金额','产品数量','产品单价',2);

end;

Procedure TFrmDDHSQEdit.cdsMainAfterOpen(DataSet: TDataSet);
var
  ThisDate:TDateTime;
Begin
  IsNew := (cdsMain.RecordCount = 0);
  SaveAsBtn.Enabled := (Not IsNew);

  if cdsMain.IsEmpty then Exit;
  ThisDate := cdsMain.FieldByName('下单日期').AsDateTime ;
  if VarIsNullDate(ThisDate) then Exit;
  cxDateEdit2.Date := ThisDate+30+3 ;
End;

procedure TFrmDDHSQEdit.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'数字订单号',OpenNo);
  SampleData(cdsMain,'更新日期',Now,True);
  SampleData(cdsMain,'更新人',PuserName);
end;

Procedure TFrmDDHSQEdit.OpenTimerTimer(Sender: TObject);
Begin
  OpenTimer.Enabled := False;
  if TblExistFld('订单号表','子订单号')=True then
    KeyFLD:='子订单号'
  else
    KeyFLD:='订单号';

  If FHasOpen Then Exit; //是否执行了打开数据对话
  If Trim(OpenNo) <> '' Then
    OpenData(OpenNo);
  if HasMX then Grid_Style.LoadGridStyle(View1);
  LockSpecialBox;  //锁定特定的文本框，仅允许指定权限人员编辑
  FreshComboBox(CPLBBox,'F_类别表', '类别名称','','编码');
  FreshComboBox(BoxCD,'F_产地', '产地','','编码');
  if BoxCD.Properties.Items.Count=0 then begin
    BoxCD.Properties.Items.Add('中国');
    BoxCD.Properties.Items.Add('柬埔寨');
  end;
End;

procedure TFrmDDHSQEdit.cdsDtlAfterClose(DataSet: TDataSet);
begin
  inherited;
  AppRecBtn.Enabled := cdsDtl.Active;
  DelRecBtn.Enabled := cdsDtl.Active;
end;

procedure TFrmDDHSQEdit.cdsDtlAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmDDHSQEdit.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  AppRecBtn.Enabled := cdsDtl.Active;
  DelRecBtn.Enabled := cdsDtl.Active;
end;

procedure TFrmDDHSQEdit.cdsDtlNewRecord(DataSet: TDataSet);
var
  sXH:string;
begin
  inherited;
  sXH := GetNext_XHNO(cdsDtl);
  SampleData(cdsDtl,'订单号',OpenNo);
  SampleData(cdsDtl,'序号',sXH);
end;

Procedure TFrmDDHSQEdit.cdsMainAfterClose(DataSet: TDataSet);
Begin
  SaveAsBtn.Enabled := False;
End;

procedure TFrmDDHSQEdit.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active then cdsDtl.Append;
end;

procedure TFrmDDHSQEdit.batchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmDDHSQEdit.cxDateEdit2PropertiesCloseUp(Sender: TObject);
var
  ThisDate:TDateTime;
begin
  inherited;
  ThisDate := (Sender as TcxDateEdit).EditValue;
  SampleData(cdsMain,'船期',FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',ThisDate));
end;

procedure TFrmDDHSQEdit.cxDateEdit2PropertiesInitPopup(Sender: TObject);
var
  sRQ:string;
  vRQ:TDateTime;
begin
  inherited;
  sRQ := Trim(cdsMain.FieldByName('船期').AsString);
  if sRQ='' then sRQ := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',Date);
  if IsDate(sRQ) then begin
    vRQ := StrToDateDef(sRQ,Date);
  end else begin
    vRQ := Date;
  end;
  cxDateEdit2.Date := vRQ;
end;

procedure TFrmDDHSQEdit.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  KhBH: String;
Begin
  if (Sender is TcxDBbuttonEdit) and TcxDBbuttonEdit(Sender).Properties.ReadOnly then Exit;
  KhBh := MySelClient(False);
  If KhBh <> '' Then Begin
    UpDateClient(KhBh); //从客户表中更新客户数据
  End;
end;

procedure TFrmDDHSQEdit.cxDBButtonEdit3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  CID, WhereStr: String;
Begin
  if (Sender is TcxDBbuttonEdit) and TcxDBbuttonEdit(Sender).Properties.ReadOnly then Exit;
  
  WhereStr := ' (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(True);
  CID := GetFldValue('客户表','客户简称','客户编号='+addYH(CID));
  SampleData(cdsMain,'加工单位',CID);
end;

Procedure TFrmDDHSQEdit.ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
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

Procedure TFrmDDHSQEdit.HidePnl;
Begin
  If MsgPnl.Visible = True Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

procedure TFrmDDHSQEdit.LockSpecialBox;  //锁定特定的文本框，仅允许指定权限人员编辑
var
  QsZT:string;
begin
  QsZT:=GetSS(cdsMain,'签审状态');
  if SameText('已通过',QsZT)=True then Exit;
  
  if HasRight('AllowEdtDdhMLQK')=True then begin   //面料情况
    BoxMlQK.Style.Color := clWhite;
    BoxMlQK.Properties.ReadOnly := False;
  end else begin
    BoxMlQK.Style.Color := clBtnFace;
    BoxMlQK.Properties.ReadOnly := True;
  end;
  if HasRight('AllowEdtDdhFLQK')=True then begin   //辅料情况
    BoxFLQK.Style.Color := clWhite;
    BoxFLQK.Properties.ReadOnly := False;
  end else begin
    BoxFLQK.Style.Color := clBtnFace;
    BoxFLQK.Properties.ReadOnly := True;
  end;
  if HasRight('AllowEdtDdhSCQK')=True then begin   //生产情况
    BoxWwcSL.Style.Color := clWhite;
    BoxWwcSL.Properties.ReadOnly := False;
    BoxGCWCSJ.Style.Color := clWhite;
    BoxGCWCSJ.Properties.ReadOnly := False;

    JGDWBox.Properties.ReadOnly := False;
    JGDWBox.Style.Color := clWhite;

  end else begin
    BoxWwcSL.Style.Color := clBtnFace;
    BoxWwcSL.Properties.ReadOnly := True;
    BoxGCWCSJ.Style.Color := clBtnFace;
    BoxGCWCSJ.Properties.ReadOnly := True;
    JGDWBox.Properties.ReadOnly := True;
    JGDWBox.Style.Color := clBtnFace;
  end;
end;

procedure TFrmDDHSQEdit.PopupMenu1Popup(Sender: TObject);
begin
  MustMnu.Visible := IsManager or IsAdmin;
end;

procedure TFrmDDHSQEdit.MustMnuClick(Sender: TObject);
begin
  SetMustFld('订单号表');
end;

procedure TFrmDDHSQEdit.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssAlt in Shift) and (Key=vk_F4) then begin
    Key := 0;  
    Close;
  end;
end;

procedure TFrmDDHSQEdit.FormResize(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Width := 18 ;
  cxDateEdit2.Left:=CQBox.Left+CQBox.Width-18;
end;

End.

