Unit Qtjl_Rec;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ExtCtrls, AutoPnl, DB, ADODB,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxMRUEdit, cxDBEdit, DBCtrls, cxCalendar, cxButtonEdit, DbHstEdit,
  cxImage, cxSplitter, Pgt_Controls, PgtPanel, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

Type
  TFrmQtJL = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Image1: TImage;
    QtRec: TADOQuery;
    QtRecs: TDataSource;
    QtRecMx: TADOQuery;
    QtRecMxs: TDataSource;
    AutoPanel2: TAutoPanel;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit2: TcxDBTextEdit;
    Label5: TLabel;
    DBEdit3: TcxDBTextEdit;
    Label6: TLabel;
    DBEdit4: TcxDBTextEdit;
    Label7: TLabel;
    DBEdit5: TcxDBTextEdit;
    Label8: TLabel;
    DBEdit6: TcxDBTextEdit;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    DBMemo1: TDBMemo;
    KhMcBox: TcxDBMRUEdit;
    BgsManBox: TcxDBButtonEdit;
    ManBox: TcxDBButtonEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    ShRBox: TcxDBButtonEdit;
    Label14: TLabel;
    DBMemo2: TDBMemo;
    AutoPanel3: TAutoPanel;
    Label15: TLabel;
    Label16: TLabel;
    CpGGBox: TcxDBTextEdit;
    Label17: TLabel;
    CpHHBox: TcxDBTextEdit;
    Label18: TLabel;
    DBEdit9: TcxDBTextEdit;
    Label19: TLabel;
    BiaoBox: TcxDBTextEdit;
    Label20: TLabel;
    ZhongBox: TcxDBTextEdit;
    Label21: TLabel;
    LiBox: TcxDBTextEdit;
    Label22: TLabel;
    JgFFBox: TcxDBTextEdit;
    Label23: TLabel;
    DBMemo3: TDBMemo;
    Bevel1: TBevel;
    cxDBImage1: TcxDBImage;
    cxSplitter1: TcxSplitter;
    AutoPanel4: TAutoPanel;
    Bevel2: TBevel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    AutoPanel5: TAutoPanel;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    NoBox: TcxButtonEdit;
    ListTimer1: TTimer;
    CpMcBox: TcxDBButtonEdit;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1QTBH: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CPHH: TcxGridDBColumn;
    View1CIFUSD: TcxGridDBColumn;
    View1B: TcxGridDBColumn;
    View1Z: TcxGridDBColumn;
    View1L: TcxGridDBColumn;
    View1JGFF: TcxGridDBColumn;
    View1ZPTZ: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure NewBtnClick(Sender: TObject);
    Procedure QtRecAfterOpen(DataSet: TDataSet);
    Procedure NoBoxKeyPress(Sender: TObject; Var Key: Char);
    Procedure QtRecAfterEdit(DataSet: TDataSet);
    Procedure QtRecMxAfterEdit(DataSet: TDataSet);
    Procedure QtRecNewRecord(DataSet: TDataSet);
    Procedure QtRecMxNewRecord(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure ListTimer1Timer(Sender: TObject);
    Procedure NoBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure KhMcBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure KhMcBoxPropertiesButtonClick(Sender: TObject);
    Procedure BgsManBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure ManBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure ManBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure ShRBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure ShRBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure CpMcBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure SpeedButton1Click(Sender: TObject);
    Procedure SpeedButton2Click(Sender: TObject);
    Procedure SpeedButton3Click(Sender: TObject);
    Procedure SpeedButton4Click(Sender: TObject);
    Procedure SaveAsBtnClick(Sender: TObject);
    Procedure DelBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  Private
    { Private declarations }
    FMustAsk: Boolean; //删除确认
    FMaxXh: String;
    IsNew: Boolean;
    FModi: Boolean;
    FOpenNo: String;
    Procedure SetOpenNo(Const Value: String);
    Procedure SetModi(Const Value: Boolean);

    Procedure OpenData(VOpenNo: String = ''); //打开数据
    Function SaveData: Boolean; //保存数据
    Procedure AskSaveModi; //询问是否保存数据
    Procedure ValidKhMc(khmc: String); //对客户名称进行检查,并更新相关信息
    function CreateNewNo:String;      //获取一个新的号码
  Public
    { Public declarations }
    OnlyView: Boolean; //是否只读
    Property Modi: Boolean Read FModi Write SetModi;
    Property OpenNo: String Read FOpenNO Write SetOpenNo; //打开的洽谈记录号码
  End;

Procedure OpenQTJL(QtNo: String; aOnlyView: Boolean = False; MdiChild: Boolean = True); //打开洽谈记录是否只读与模式

Var
  FrmQtJL: TFrmQtJL;

Implementation

Uses MyPublic, PreviewForm, Sel_Tbl, Select_DEPT, SelectView, uSelectProduct,
  SelClientNew, Set_Color, Set_MustInput, Sv_Data, Values;

{$R *.dfm}

Procedure OpenQTJL(QtNo: String; aOnlyView: Boolean = False; MdiChild: Boolean = True); //打开洽谈记录是否只读与模式
Begin
  FrmQtJL := TFrmQtJL.Create(Application);
  With FrmQtJL Do Begin
    OpenNo := QtNo;
    OnlyView := aOnlyView;
    If MdiChild Then Begin
      ShowMdiForm(FrmQTJL);
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmQtJL.SetOpenNo(Const Value: String);
Begin
  If FOpenNo = Value Then Exit;
  FOpenNo := Value;
  NoBox.Text := FOpenNo;
End;

Procedure TFrmQtJL.SetModi(Const Value: Boolean);
Begin
  SaveBtn.Enabled := Value And (Not OnlyView);
  If FModi = Value Then Exit;
  FModi := Value;
  If FModi = False Then Begin
    If QtRec.State In [dsInsert, dsEdit] Then QtRec.Post;
    If QtRecMx.State In [dsInsert, dsEdit] Then QtRecMx.Post;
  End;
End;

Procedure TFrmQtJL.AskSaveModi; //询问是否保存数据
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经被修改,是否保存?', mtConfirmation, MbYesNoCancel, 0) Of
      mrYes: SaveData;
      mrCancel: abort;
    End;
  End;
End;

Procedure TFrmQtJL.OpenData(vOpenNo: String = ''); //打开合同数据
Var
  TranSQL: String;
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveData; //保存数据
      MrCancel: Exit;
    End;
  End;
  If Trim(VOpenNo)='' Then VOpenNo:=CreateNewNo;  
  TranSQL := '洽谈编号=''' + vOpenNo + '''';
  ReplaceSQLSet(QtRec, TranSQL);
  ReplaceSQLSet(QtRecMx, TranSQL);
  OpenNO := vOpenNo;
  Try
    QtRecMx.Open;
    QtRec.Open;
    If (Trim(FOpenNo) <> '') And (QtRec.RecordCount = 0) And (OnlyView = False) Then Begin
      With QtRec Do Begin
        Append;
        Edit;
        FieldByName('洽谈编号').AsString := vOpenNo;
        Post;
      End;
    End;
    FMaxXh := GetMaxXh('洽谈记录明细', '洽谈编号=''' + OpenNO + '''');
    If (Trim(FOpenNo) <> '') And (QtRecMx.RecordCount = 0) And (OnlyView = False) Then Begin
      With QtRecMx Do Begin
        Append;
        Edit;
        FieldByName('洽谈编号').AsString := vOpenNo;
        Post;
      End;
    End;
    If OnLyView Then SetColor(Self, Not OnlyView);
    Modi := False;
  Except
    MessageError('不能打开数据!');
  End;
End;

Function TFrmQtJL.SaveData: Boolean; //保存数据
Var
  CurNO: String;
  Mark: TBookMark;
Begin
  Result := False;
  If OnlyView Then Begin
    ShowMessage('您当前打开的数据权限是只读权限的,不允许保存数据!');
    Abort;
    Exit;
  End;
  CurNo := Trim(NoBox.Text);
  If CurNO = '' Then Begin
    ShowMessage('洽谈号码为空!,请修改洽谈记录编号!');
    Abort;
    Exit;
  End;
  If IsNew Then Begin //如果是新单,保存时检查合同号是否唯一
    If FldValueExist('洽谈记录', '洽谈编号', CurNO) Then Begin
      ShowMessage('号码[' + CurNO + ']已经存在!,请改变洽谈记录编号!');
      Abort;
      Exit;
    End;
  End;
  OpenNO := CurNO;
  With QtRec Do Begin
    First;
    Edit;
    FieldByName('洽谈编号').AsString := OpenNo;
    Post;
    Next;
    While Not Eof Do
      Delete;
    First;
  End;
  With QtRecMx Do Begin
    Mark := GetBookmark;
    First;
    While Not Eof Do Begin
      Edit;
      FieldByName('洽谈编号').AsString := OpenNo;
      Post;
      Next;
    End;
    If BookmarkValid(Mark) And (RecordCount > 0) Then
      GotoBookmark(Mark)
    Else
      First;
  End;
  If QTREC.State In [dsInsert, dsEdit] Then QTREC.Post;
  If QTRECMx.State In [dsInsert, dsEdit] Then QTRECMx.Post;
  Try
    SvData.ADOC.BeginTrans;
    QTREC.UpdateBatch();
    QTRECMx.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    IsNew := False;
    Result := True;
    ShowMessage('保存成功!');
  Except
    SvData.ADOC.RollbackTrans;
    If SaveAgain(QTREC) And SaveAgain(QTRECMx) Then Begin
      Modi := False;
      IsNew := False;
      Result := True;
    End
    Else Begin
      Result := False;
      ShowMessage('不能保存数据,请重试或联系管理员!');
    End;
  End;
End;

Procedure TFrmQtJL.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmQtJL.SaveBtnClick(Sender: TObject);
Begin
  SaveData; //保存数据
End;

Function TFrmQtJL.CreateNewNo:String;      //获取一个新的号码
Var
  Dzh, DefaLeft: String;
Begin
  DefaLeft := 'Q' + FormatDateTime('yymm', Date);
  Dzh := GetNextMaxNo('洽谈记录', '洽谈编号', DefaLeft, 4);
  Result := Dzh;
End;

Procedure TFrmQtJL.NewBtnClick(Sender: TObject);
Begin
  OpenData(CreateNewNo);
End;

Procedure TFrmQtJL.QtRecAfterOpen(DataSet: TDataSet);
Begin
  IsNew := (QtRec.RecordCount = 0);
End;

Procedure TFrmQtJL.NoBoxKeyPress(Sender: TObject; Var Key: Char);
Begin
  If Pos(Key, '~!@#$%^&*()|:;"''<>?/') > 0 Then
    Key := #0;
End;

Procedure TFrmQtJL.QtRecAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmQtJL.QtRecMxAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmQtJL.QtRecNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    If RecordCount > 0 Then Begin //此代码保持主表只有一条记录
      Cancel;
      First;
      Edit;
      Exit;
    End;
    Edit;
    FieldByName('洽谈编号').AsString := OpenNO;
    FieldByName('洽谈日期').AsDateTime := Date;
    FieldByName('记录员编号').AsString := PUserId;
    FieldByName('记录员名称').AsString := PuserName;
    FieldByName('记录员部门编号').AsString := PBmBh;
    FieldByName('记录员部门名称').AsString := PBmMc;
    FieldByName('使用人员').AsString := ';' + PuserName + ';';
  End;
End;

Procedure TFrmQtJL.QtRecMxNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('序号').AsString := LeftWith0(RecordCount + 1, 3);
    FieldByName('洽谈编号').AsString := OpenNO;
  End;
End;

Procedure TFrmQtJL.FormShow(Sender: TObject);
Begin
  OpenData(OpenNo); //打开合同数据
  NewBtn.Enabled := AllowNew; //允许点击新建按钮
  DelBtn.Enabled := AllowDel; //允许点击删除按钮
  PrintBtn.Enabled := AllowPrn; //允许点击打印按钮
  Modi := False;
End;

Procedure TFrmQtJL.ListTimer1Timer(Sender: TObject);
Begin
  ListTimer1.Enabled := False;
  If OnlyView Then Exit;
  FreshComboBox(KhmcBox.Properties.LookupItems, '客户表', '客户名称', '(ISNULL(国别,'''')<>''中国'')');
  FreshComboBox(BgsManBox.Properties.LookupItems, '用户表', '姓名');
  FreshComboBox(ManBox.Properties.LookupItems, '用户表', '姓名');
  FreshComboBox(ShrBox.Properties.LookupItems, '用户表', '姓名');
  FreshComboBox(CpmcBox.Properties.LookupItems, '产品表', '中文名称');
  FreshComboBox(CpggBox.Properties.LookupItems, '洽谈记录明细', '产品规格');
  FreshComboBox(CphhBox.Properties.LookupItems, '洽谈记录明细', '产品货号');
  FreshComboBox(BiaoBox.Properties.LookupItems, '洽谈记录明细', '表');
  FreshComboBox(ZhongBox.Properties.LookupItems, '洽谈记录明细', '中');
  FreshComboBox(LiBox.Properties.LookupItems, '洽谈记录明细', '里');
  FreshComboBox(JgffBox.Properties.LookupItems, '洽谈记录明细', '加工方法');
End;

Procedure TFrmQtJL.NoBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  aNo, Cond: String;
Begin
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := Cond + ' and (部门名称=' + AddYH(PBmmc) + ') Or (记录员部门名称=' + AddYH(PBmmc) + '))';
    2: Cond := Cond + ' and (使用人员 Like ''%;' + PUserName + ';%'') Or (记录员名称=' + AddYH(PUserName) + ') Or (业务员名称=' + ADDYH(PUserName) + '))';
  End;
  aNo := SelTbl('洽谈记录', '洽谈编号', Cond, '洽谈日期', '洽谈编号,洽谈日期,客户名称,业务员名称,审核人,记录员名称');
  If aNo <> '' Then Begin
    AskSaveModi; //询问是否保存数据
    Modi := False;
    OpenData(aNo);
    Modi := False;
  End;
End;

Procedure TFrmQtJL.ValidKhMc(khmc: String); //对客户名称进行检查,并更新相关信息
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 客户表';
    Qry.SQL.Add('Where 客户名称=' + addYh(KhMc));
    Qry.Open;
    If Qry.RecordCount > 0 Then Begin
      CopyRecord(Qry, QtRec);
    End
    Else Begin
      ShowMessage('客户名称:' + KhMc + #13#10 + '在客户表中不存在!请核对!');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmQtJL.KhMcBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  KhMc: String;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  KhMc := Trim(VarAsType(DisplayValue, VarString));
  ValidKhMc(Khmc); //对客户名称进行检查,并更新相关信息
End;

Procedure TFrmQtJL.KhMcBoxPropertiesButtonClick(Sender: TObject);
Var
  KhMc: String;
Begin
  KhMc := GetClientInfo('客户名称');
  If KhMc <> '' Then Begin
    ValidKhMc(Khmc); //对客户名称进行检查,并更新相关信息
  End;
End;

Procedure TFrmQtJL.BgsManBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  R: String;
  UsedDept: String;
Begin
  With QtRec Do Begin
    If Active = False Then
      exit;
    UsedDept := Fieldbyname('本公司参加人员').AsString;
    R := SelectDept(Self, UsedDept, 1);
    If (R = '') Or (R = UsedDept) Then
      exit;
    Edit;
    FieldByName('本公司参加人员').AsString := R;
  End;
End;

Procedure TFrmQtJL.ManBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Xm, BM: String;
Begin
  If QtRec.Active = False Then Exit;
  Xm := GetValue('用户表', '姓名,英文名,部门名称', '姓名');
  If Xm <> '' Then Begin
    QtRec.Edit;
    QtRec.FieldByName('业务员名称').AsString := Xm;
    Bm := GetFldValue('用户表', '部门名称', '姓名=' + addYh(Xm));
    QtRec.FieldByName('部门名称').AsString := BM;
  End;
End;

Procedure TFrmQtJL.ManBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Xms, Xm, Bmmc: String;
  List: TStrings;
  Idx: Integer;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  Xms := VarAsType(DisplayValue, VarString);
  List := TStringList.Create;
  Try
    Bmmc := '';
    SetStrtoList(Xms, List);
    For Idx := 0 To List.Count - 1 Do Begin
      Xm := Trim(List.Strings[Idx]);
      If (Xm <> '') And (FldValueExist('用户表', '姓名', Xm) = False) Then Begin
        ErrorText := '业务担当[' + XM + ']在系统用户库中不存在!';
        Error := True;
      End;
      If BmMc = '' Then Begin
        Bmmc := GetFldValue('用户表', '部门名称', '姓名=' + AddYh(XM));
        If Bmmc <> '' Then Begin
          QtRec.Edit;
          QtRec.FieldByName('部门名称').AsString := Bmmc;
        End;
      End;
    End;
    QtRec.Edit;
    QtRec.FieldByName('业务员名称').AsString := Xms;
  Finally
    List.Free;
  End;
End;

Procedure TFrmQtJL.ShRBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Xm: String;
Begin
  If QtRec.Active = False Then Exit;
  Xm := GetValue('用户表', '姓名,英文名,部门名称', '姓名');
  If Xm <> '' Then Begin
    QtRec.Edit;
    QtRec.FieldByName('审核人').AsString := Xm;
    QtRec.FieldByName('审核日期').AsDateTime := Date;
  End;
End;

Procedure TFrmQtJL.ShRBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Xms, Xm: String;
  List: TStrings;
  Idx: Integer;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  Xms := VarAsType(DisplayValue, VarString);
  List := TStringList.Create;
  Try
    SetStrtoList(Xms, List);
    For Idx := 0 To List.Count - 1 Do Begin
      Xm := Trim(List.Strings[Idx]);
      If (Xm <> '') And (FldValueExist('用户表', '姓名', Xm) = False) Then Begin
        ErrorText := '审核人[' + XM + ']在系统用户库中不存在!';
        Error := True;
      End;
    End;
    QtRec.Edit;
    QtRec.FieldByName('审核人').AsString := Xms;
    QtRec.FieldByName('审核日期').AsDateTime := Date;
  Finally
    List.Free;
  End;
End;

Procedure TFrmQtJL.CpMcBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Begin
  SelComm(Self, QtRecMx);
End;

Procedure TFrmQtJL.SpeedButton1Click(Sender: TObject);
Begin
  QtRecMx.Append;
End;

Procedure TFrmQtJL.SpeedButton2Click(Sender: TObject);
Var
  Idx: Integer;
  Mark: TBookMark;
Begin
  If (QtRecMx.RecordCount > 0) Then Begin
    Idx := 0;
    With QtRecMx Do Begin
      Delete;
      Mark := GetBookMark;
      First;
      FMaxXh := '000';
      While Not Eof Do Begin
        Inc(Idx);
        Edit;
        FieldByName('序号').AsString := LeftWith0(Idx, 3);
        FMaxXh := LeftWith0(Idx, 3);
        Post;
        Next;
      End;
      If (RecordCount > 0) And BookMarkValid(Mark) Then
        GotoBookMark(Mark)
      Else
        First;
    End;
  End;
End;

Procedure TFrmQtJL.SpeedButton3Click(Sender: TObject);
Begin
  If Not QtRecMx.Bof Then QtRecMx.Prior;
End;

Procedure TFrmQtJL.SpeedButton4Click(Sender: TObject);
Begin
  If Not QtRecMx.Eof Then QtRecMx.Next;
End;

Procedure TFrmQtJL.SaveAsBtnClick(Sender: TObject);
Var
  Qth: String;
Begin
  Qth := Trim(QtRec.FieldByName('洽谈编号').AsString);
  If Qth = '' Then Begin
    ShowMessage('要另存为,请先打开一个洽谈数据!');
    Exit;
  End;
  If InPutQuery('洽谈编号另存为:', '洽谈编号:', Qth) Then Begin
    If UpperCase(Qth) = Uppercase(Trim(QtRec.FieldByName('洽谈编号').AsString)) Then Begin
      ShowMessage('洽谈编号相同,不能另存!');
      Exit;
    End;
    If FldValueExist('洽谈记录', '洽谈编号', Qth) Then Begin
      ShowMessage('洽谈编号已经存在,不能另存!');
      Exit;
    End;
    SaveAsData(QtRec, '洽谈记录', '洽谈编号', Qth);
    SaveAsData(QtRecMx, '洽谈记录明细', '洽谈编号', Qth);
    Modi := False;
    IsNew := False;
    OpenData(Qth);
  End;
End;

Procedure TFrmQtJL.DelBtnClick(Sender: TObject);
Var
  Qth: String;
  Qry: TAdoQuery;
Begin
  Qth := Trim(NoBox.Text);
  If Qth = '' Then Exit;
  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('洽谈记录', '洽谈编号', Qth)) Then Begin
    ShowMessage('单据[' + Qth + ']已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  If MessageDlg('您确实想删除洽谈编号[' + Qth + ']吗?' + #13#10 +
    '注意:删除后不能恢复!', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Delete From 洽谈记录 ';
  Qry.SQL.Add('Where (洽谈编号=''' + Qth + ''') Or (IsNull(洽谈编号,'''')='''';');

  Qry.SQL.Add('Delete From 洽谈记录明细 ');
  Qry.SQL.Add('Where (洽谈编号=''' + Qth + ''') Or (IsNull(洽谈编号,'''')=''''');

  Try
    Try
      Qry.ExecSQL;
      Modi := False;
      NewBtn.Click;
      ShowMessage('恭喜,恭喜:数据已经删除!');
    Except
      ShowMessage('不能删除数据,请重试!');
    End;
  Finally
    Qry.Free;
  End;

End;

Procedure TFrmQtJL.PrintBtnClick(Sender: TObject);
Var
  No, cs: String;
Begin
  If Modi Then SaveData;
  No := Trim(QtRec.FieldByName('洽谈编号').AsString);
  If No = '' Then Begin
    ShowMessage('洽谈编号空白,不能打印!');
    Exit;
  End;
  AddPrnTask('洽谈记录', No); //添加打印任务
  cs := GetRptList('洽谈记录', '洽谈记录', True);
  ViewReport(Self, cs, cs, '', '洽谈记录', '洽谈编号', No);
End;

Procedure TFrmQtJL.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmQtJL.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: CanClose := SaveData; //保存数据
      MrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmQtJL.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  NewNO:String;
begin
  If VarType(DisplayValue)=VarNull Then Exit;
  NewNo:=Trim(VarAsType(DisplayValue,VarString));
  If NewNo='' Then Begin
    ErrorText:='号码不能为空,请重新输入!';
    Error:=True;
    Exit;
  End;
  If FldValueExist('洽谈记录','洽谈编号',NewNO) Then Begin
    ErrorText:='编号:['+NewNo+']已经存在!,如果想打开,请点击打开按钮!';
    Error:=True;
    Exit;
  End;
end;

End.

