Unit XJD_KH;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls, Mask,
  rxToolEdit, ExtCtrls, AutoPnl, Buttons, AutoGrpBox, DB, ADODB, RM_dset,
  RM_dbset, RM_class, cxCurrencyEdit, cxDBEdit, cxDropDownEdit,
  cxButtonEdit, cxTextEdit, cxMaskEdit, cxCalendar, cxMemo, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxMRUEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxBlobEdit, Menus,
  StdActns, ActnList, ComCtrls, cxImage, ExtDlgs, siComp, siLngLnk, Base_Frm;

Type
  TFrmXJDKH = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    Label1: TLabel;
    TtlLbl: TcxLabel;
    AutoPanel2: TAutoPanel;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    KHXJDs: TDataSource;
    KHXJDMXs: TDataSource;
    KHXJD: TADOQuery;
    KHXJDMX: TADOQuery;
    PopupMenu1: TPopupMenu;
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
    MustMnu: TMenuItem;
    NOBox: TcxButtonEdit;
    Timer1: TTimer;
    MsgPnl: TPanel;
    Label50: TLabel;
    SpeedButton1: TSpeedButton;
    PBar: TProgressBar;
    PBar2: TProgressBar;
    MPnl: TAutoPanel;
    AutoPanel3: TAutoPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    BBBox: TcxDBComboBox;
    GsTtBox: TcxDBComboBox;
    KHJCBox: TcxDBButtonEdit;
    KHMCBox: TcxDBTextEdit;
    JGTKBox: TcxDBComboBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    OptPnl: TAutoPanel;
    InsRecBtn: TSpeedButton;
    AppRecBtn: TSpeedButton;
    MoveUpBtn: TSpeedButton;
    DownBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    View1ZJDH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CPBZ: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1MXBB: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1CPTZ: TcxGridDBColumn;
    View1ZS: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1TPWJ: TcxGridDBColumn;
    View1TP: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    OpenPic1: TOpenPictureDialog;
    View1GCXJ: TcxGridDBColumn;
    HisBtn: TBitBtn;
    View1DW: TcxGridDBColumn;
    View1ZXQDL: TcxGridDBColumn;
    QtBtn: TSpeedButton;
    View1FHL: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1GCMC: TcxGridDBColumn;
    View1JHRQ: TcxGridDBColumn;
    siLangLinked1: TsiLangLinked;
    Procedure KHXJDNewRecord(DataSet: TDataSet);
    Procedure KHXJDAfterEdit(DataSet: TDataSet);
    Procedure KHXJDMXAfterEdit(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure NewBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure SaveAsBtnClick(Sender: TObject);
    Procedure InsRecBtnClick(Sender: TObject);
    Procedure AppRecBtnClick(Sender: TObject);
    Procedure DelRecBtnClick(Sender: TObject);
    Procedure MoveUpBtnClick(Sender: TObject);
    Procedure DownBtnClick(Sender: TObject);
    Procedure SortRecBtnClick(Sender: TObject);
    Procedure NOBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure Timer1Timer(Sender: TObject);
    Procedure KHXJDMXNewRecord(DataSet: TDataSet);
    Procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    Procedure View1DataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    Procedure DelBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure cxDBMemo2DblClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure KHJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure KHJCBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1TPWJPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure View1CPSLPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1CPDJPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure HisBtnClick(Sender: TObject);
    Procedure QtBtnClick(Sender: TObject);
    Procedure MustMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure View1FHLPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
    FModi: Boolean;
    FOpenNo: String;
    XhWid: Integer;

    Procedure SetModi(Const Value: Boolean);
    Procedure SetOpenNO(Const Value: String);

    Procedure ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
    Procedure HidePnl;

    Function CreateNewNo: String; //返回下一个新询价单号

    Procedure UpdateGfInfo(DwBH: String); //根据厂家编号更新资料

  Public
    { Public declarations }
    LinkTbl: TDataSet;
    OnlyView: Boolean;
    IsNew: Boolean;

    Procedure OpenData(aOpenNO: String = '');
    Property Modi: Boolean Read FModi Write SetModi;
    Property OpenNO: String Read FOpenNO Write SetOpenNO;
  End;

Procedure OpenKhXJD(aOpenNO: String; aLinkTbl: TDataSet = Nil; AOnlyView: Boolean = False; MdiChild: Boolean = True); //打开客户询价单

Var
  FrmXJDKH: TFrmXJDKH;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values, Move_Rec, Sel_Tbl,
  PreviewForm, SelClient, InputMemo, CateCreateUnit, SelClientNew, KhxjHis,
  Set_MustInput;

{$R *.dfm}

Procedure OpenKHXJD(aOpenNO: String; aLinkTbl: TDataSet = Nil; AOnlyView: Boolean = False; MdiChild: Boolean = True); //打开客户询价单
Begin
  FrmXJDKH := TFrmXJDKH.Create(Application);
  With FrmXJDKH Do Begin
    OpenNO := aOpenNO;
    LinkTbl := aLinkTbl;
    OnlyView := AOnlyView;
    If MdiChild Then
      ShowMdiForm(FrmXJDKH)
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmXJDKH.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

Procedure TFrmXJDKH.ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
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

Procedure TFrmXJDKH.HidePnl;
Begin
  If MsgPnl.Visible = True Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
    Label50.Caption := '正在刷新数据,请等待....';
  End;
  PBar2.Visible := False;
End;

Procedure TFrmXJDKH.SetModi(Const Value: Boolean);
Begin
  If (Value = False) And (OnlyView = False) Then Begin
    If KHXJD.State In [dsInsert, dsEdit] Then KHXJD.Post;
    If KHXJDMX.State In [dsInsert, dsEdit] Then KHXJDMX.Post;
  End;
  SaveBtn.Enabled := Value And (OnlyView = False);
  If FModi = Value Then Exit;
  If OnlyView Then Exit;
  FModi := Value;
End;

Procedure TFrmXJDKH.SetOpenNO(Const Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then Exit;
  FOpenNO := Value;
End;

Procedure TFrmXJDKH.UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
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
      SampleData(KHXJD, '客户简称', Qry, '客户简称');
      SampleData(KHXJD, '客户名称', Qry, '客户名称');
      SampleData(KHXJD, '客户编号', Qry, '客户编号');
      SampleData(KHXJD, '国别', Qry, '国别');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function TFrmXJDKH.CreateNewNo: String; //返回下一个新询价单号
Var
  aNO, DefaLeft: String;
Begin
  DefaLeft := 'OC' + FormatDateTime('yy', Date);
  aNO := GetNextMaxNo('客户询价单', '询价单号', DefaLeft, 4);
  Result := aNO;
End;

Procedure TFrmXJDKH.OpenData(aOpenNO: String = '');
Var
  TranSQL: String;
  YwyMan: String;
Begin
  aOpenNO := Trim(aOpenNO);
  If aOpenNO = '' Then aOpenNO := CreateNewNo; //返回下一个新询价单号
  OpenNo := aOpenNO;
  tranSQL := '询价单号=' + AddYH(aOpenNO);
  ReplaceSQLSet(KHXJD, tranSQL);
  ReplaceSQLSet(KHXJDMX, tranSQL);
  Try
    KHXJD.Open;
    KHXJDMX.Open;
    SaveAsBtn.Enabled := (KHXJD.RecordCount > 0);
    IsNew := (KHXJD.RecordCount = 0);
    If (KHXJD.RecordCount = 0) And (OnlyView = False) Then Begin
      KHXJD.Append;
    End;
    If (KHXJDMX.RecordCount = 0) And (OnlyView = False) Then Begin
      KHXJDMX.Append;
    End;
    YwyMan:=Trim(KHXJD.FieldByName('业务员名称').AsString);
    If OnlyView Then begin
      SetColor(Self, False);
      SetColor(cxGrid1, False);
      if Pos('[只读]',Caption)=0 then Caption:=Caption+'  [只读]';
    end else begin
      if DataCanEdit(Self,YwyMan)  then begin
        SetColor(Self,True);
        View1.OptionsData.Editing := True;
      end else begin
        SetColor(Self, False);
        SetColor(cxGrid1, False);
        View1.OptionsData.Editing := False;
      end;
    end;
    Modi := False;
  Except
    ShowADOCError;
  End;
End;

Procedure TFrmXJDKH.KHXJDNewRecord(DataSet: TDataSet);
Begin
  with DataSet do begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
    end;
  end;
  SetNull(DataSet);
  SampleData(DataSet, '询价单号', OpenNO);
  SampleData(DataSet, '询价日期', Date, True);
  SampleData(DataSet, '币别', 'USD');
  SampleData(DataSet, '部门编号', PBMBh);
  SampleData(DataSet, '部门名称', PBMMC);
  SampleData(DataSet, '业务员编号', PUserID);
  SampleData(DataSet, '业务员名称', PUserName);
  SampleData(DataSet, '使用人员', PUseMans);
  SampleData(DataSet, '单位抬头', GetDefaGsmc);
End;

Procedure TFrmXJDKH.KHXJDAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmXJDKH.KHXJDMXAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmXJDKH.FormShow(Sender: TObject);
Begin
  View1.CustRestoreFromIni();
End;

Procedure TFrmXJDKH.NewBtnClick(Sender: TObject);
Begin
  If Modi And (Not OnlyView) Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: Exit;
    End;
  End;
  OpenData('');
End;

Procedure TFrmXJDKH.SaveBtnClick(Sender: TObject);
Var
  Mark: TBookMark;
  BB, NewNO, LastErr: String;
  MustAbort:Boolean;
Begin
  MustAbort:=False;
  If IsNew Then Begin
    If FldValueExist('客户询价单', '询价单号', OpenNO) Then Begin
      NewNo := CreateNewNo;
      OpenNO := NewNO;
    End;
  End;
  With KHXJD Do Begin
    First;
    SampleData(KHXJD, '询价单号', OpenNO);
    Next;
    While Not Eof Do
      Delete;
    First;
    BB := Trim(FieldByName('币别').AsString);
    If Trim(FieldByName('客户名称').AsString) = '' Then Begin
      Showmessage('请输入客户单位名称信息！');
      Abort;
    End;
    If Trim(FieldByName('单位抬头').AsString) = '' Then Begin
      Showmessage('请输入本公司单位名称信息！');
      Abort;
    End;
    If Trim(FieldByName('币别').AsString) = '' Then Begin
      Showmessage('请选择币别！');
      Abort;
    End;
  End;
  If CheckMustInput(Self, '客户询价单', KHXJD, '询价单号') Then Begin
    Abort;
    exit;
  End;
  With KHXJDMX Do Begin
    Mark := GetBookmark;
    DisableControls;
    First;
    While Not Eof Do Begin
      SampleData(KHXJDMX, '询价单号', OpenNO);
      SampleData(KHXJDMX, '明细币别', BB);
      If CheckMustInput(Self, '客户询价单明细', KHXJDMX, '询价单号') Then Begin
        MustAbort:=True;
        Break;
      End;
      Next;
    End;
    First;
    If (BookmarkValid(Mark)) And (RecordCount > 0) Then
      GotoBookmark(Mark)
    Else
      First;
    EnableControls;
  End;
  if MustAbort then begin
    Abort;
    Exit;
  end;
  If KHXJD.State In [dsInsert, dsEdit] Then KHXJD.Post;
  If KHXJDMX.State In [dsInsert, dsEdit] Then KHXJDMX.Post;
  Try
    SvData.ADOC.BeginTrans;
    KHXJD.UpdateBatch();
    KHXJDMX.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    IsNew := False;
    SaveAsBtn.Enabled := True;
    OpenData(OpenNO);
  Except
    LastErr:=GetADOCError;
    SvData.ADOC.RollbackTrans;
    if Pos('PRIMARY KEY',UpperCase(LastErr))>0 then begin
      MessageDlg('号码重复,请修改号码!',mtError,[mbOK],0);
      Abort;
    end;
    If SaveAgain(KHXJD) And SaveAgain(KHXJDMX) Then Begin
      IsNew := False;
      Modi := False;
      SaveAsBtn.Enabled := True;
      OpenData(OpenNO);
      ShowMessage('信息:二次保存成功!');
    End
    Else Begin
      ShowADOCError;
      Abort;
    End;
  End;
  If Assigned(LinkTbl) And LinkTbl.Active Then Begin
    LinkTbl.Close;
    LinkTbl.Open;
  End;
End;

Procedure TFrmXJDKH.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi And (Not OnlyView) Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmXJDKH.FormCreate(Sender: TObject);
begin
  inherited;
  HideDBField;
end;

Procedure TFrmXJDKH.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmXJDKH.SaveAsBtnClick(Sender: TObject);
Var
  NewNo: String;
Begin
  If Modi Then Begin
    SaveBtn.Click;
  End;

  NewNo := CreateNewNo;

  If InPutDlg('另存为:', '请输入另存为的号码:', NewNo) Then Begin
    If FldValueExist('客户询价单', '询价单号', NewNo) Then Begin
      ShowMessage('询价单号[' + NewNo + ']已经存在!');
      Exit;
    End;
    Try
      SaveAsData(KHXJD, '客户询价单', '询价单号', NewNo,'');
      SaveAsData(KHXJDMX, '客户询价单明细', '询价单号', NewNo,'','','工厂询价');
      OpenData(NewNO);
    Except
      Raise;
    End;
  End;
  If Assigned(LinkTbl) And LinkTbl.Active Then Begin
    LinkTbl.Close;
    LinkTbl.Open;
  End;
End;

Procedure TFrmXJDKH.InsRecBtnClick(Sender: TObject);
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
    If Dt.RecordCount > 0 Then Begin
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
      CurLine := 1;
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

Procedure TFrmXJDKH.AppRecBtnClick(Sender: TObject);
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

Procedure TFrmXJDKH.DelRecBtnClick(Sender: TObject);
Var
  Idx: Integer;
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

Procedure TFrmXJDKH.MoveUpBtnClick(Sender: TObject);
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

Procedure TFrmXJDKH.DownBtnClick(Sender: TObject);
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

Procedure TFrmXJDKH.SortRecBtnClick(Sender: TObject);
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

Procedure TFrmXJDKH.NOBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  sNo: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  sNo := Trim(VarAsType(DisplayValue, varString));
  If sNo = '' Then Exit;
  If sNo = OpenNO Then Exit;
  If FldValueExist('客户询价单', '询价单号', sNo) = True Then Begin
    if AllowAccessBill('客户询价单', '询价单号', sNo)=False then begin
      DisplayValue := OpenNO;
      NOBox.Text := OpenNO;
      Exit;
    end;
    Case MessageDlg('询价单号[' + sNo + ']是一已存在的号码,需要打开吗?', mtWarning, [mbYes, mbCancel], 0) Of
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
  Case MessageDlg('您想将询价单号[' + OpenNO + '] 修改为 [' + sNo + ']吗?', mtWarning, [mbYes, mbCancel], 0) Of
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

Procedure TFrmXJDKH.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmXJDKH.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  If OnlyView = False Then Begin
    if Assigned(GsTtBox) then FreshComboBox(GsTtBox.Properties.Items, '公司名称', '简称');
    if Assigned(BBBox) then FreshComboBox(BBBox.Properties.Items, 'F_外币汇率表', '简写');
    if Assigned(JGTKBox) then FreshComboBox(JGTKBox.Properties.Items, 'F_价格条款表', '价格条款');
    if Assigned(View1DW) then FreshComboBox((View1DW.Properties As TcxComboBoxProperties).Items, '产品表', '数量单位');
  End;
  OpenData(OpenNO);
End;

Procedure TFrmXJDKH.KHXJDMXNewRecord(DataSet: TDataSet);
Begin
  SetNull(DataSet);
  SampleData(DataSet, '询价单号', OpenNO);
  SampleData(DataSet, '数量单位', 'PCS');
  SampleData(DataSet, '换汇率', 8);
End;

Procedure TFrmXJDKH.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
Begin
  If KHXJDMX.State In [dsInsert, dsEdit] Then KHXJDMX.Post;
End;

Procedure TFrmXJDKH.View1DataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
Var
  vv: Double;
Begin
  If Not (KHXJD.Active And KHXJDMX.Active) Then exit;
  View1.GetFooterSumItemValue(vv, '产品数量');
  SampleData(KHXJD, '合计数量', vv);
  View1.GetFooterSumItemValue(vv, '金额');
  SampleData(KHXJD, '合计金额', vv);
End;

Procedure TFrmXJDKH.DelBtnClick(Sender: TObject);
Var
  Qry: TAdoQuery;
  Bh: String;
Begin
  BH := Trim(KHXJD.Fieldbyname('询价单号').AsString);
  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('客户询价单', '询价单号', Bh)) Then Begin
    ShowMessage('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  If MessageDlg('您确实想删除此单据吗？', MtWarnIng, [MbYes, MbNo], 0) = MrYes Then Begin
    Modi := False;
    KHXJD.Close;
    KHXJDMX.Close;
    Qry := TAdoQuery.Create(Self);
    Try
      With Qry Do Begin
        Connection := SvData.AdoC;
        Close;
        Sql.Clear;
        Sql.Add('Delete 客户询价单明细 Where 询价单号=''' + BH + ''';');
        Sql.Add('Delete 客户询价单 Where 询价单号=''' + BH + '''');
        ExecSql;
        SaveDaily(Format('删除客户询价单[%s]!', [BH]));
      End;
      Modi := False;
      NewBtn.Click;
      Modi := False;
    Finally
      Qry.Free;
    End;
  End;
  If Assigned(LinkTbl) And LinkTbl.Active Then Begin
    LinkTbl.Close;
    LinkTbl.Open;
  End;
End;

Procedure TFrmXJDKH.PrintBtnClick(Sender: TObject);
Var
  vCap, VMail: String;
Begin
  If Modi Then SaveBtn.Click;
  LocateGsMc(KHXJD);
  AddPrnTask('客户询价单', OpenNO);
  vCap := GetRptList('客户询价单', '业务-客户报价单格式一;业务-客户报价单格式二;业务-客户报价单格式三;业务-客户报价单格式四', True, True);
  vMail := GetFldValue('客户表', '电子邮件', '客户简称=' + ADDYH(KHXJD.FieldByName('客户简称').AsString));
  ViewReport(Self, VCap, vCap, VMail, '客户询价单', '询价单号', OpenNO, True);
End;

Procedure TFrmXJDKH.cxDBMemo2DblClick(Sender: TObject);
Var
  Dm: TcxDBMemo;
  Fld: String;
  Txt: String;
Begin
  If Not (Sender Is TcxDBMemo) Then Exit;
  Dm := (Sender As TcxDBMemo);
  Dm.Height := 19;
  Fld := Dm.DataBinding.DataField;
  Txt := KHXJD.FieldByName(Fld).AsString;
  If ZGetMemoValue(Txt, Txt, '编辑:[' + Fld + ']') Then
    SampleData(KHXJD, Fld, Txt);
End;

Procedure TFrmXJDKH.KHJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (国别<>''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(False,'客户编号');
  SampleData(KHXJD, '客户编号', CID);
  UpdateGfInfo(Cid); //根据厂家编号更新资料
End;

Procedure TFrmXJDKH.KHJCBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  BhorJc: String;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  BhorJc := Trim(VarAsType(DisplayValue, varString));
  If BhorJc = '' Then exit;
  UpdateGfInfo(BhorJc); //根据厂家编号更新资料
End;

Procedure TFrmXJDKH.View1TPWJPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  aFile, SFile: String;
Begin
  If OpenPic1.Execute Then Begin
    aFile := OpenPic1.FileName;
    sFile := ExtractFileName(aFile);
    KHXJDMX.Edit;
    SampleData(KHXJDMX, '图片文件', SFile);
    TBlobField(KHXJDMX.FieldByName('图片')).LoadFromFile(aFile);
  End;
End;

Procedure TFrmXJDKH.View1CPSLPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  Fld := '产品数量';
  SampleData(KHXJDMX, Fld, vv);
  SampleData(KHXJDMX, '金额', '产品数量', '产品单价', 2, '*');
End;

Procedure TFrmXJDKH.View1CPDJPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  vv, GcXJ, FHL: Double;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  vv := VarAsType(DisplayValue, varDouble);
  GcXJ := KHXJDMX.FieldByName('工厂询价').AsFloat;
  FHL := 0;
  If vv <> 0 Then FHL := Gcxj / vv;
  Fld := '产品单价';
  SampleData(KHXJDMX, Fld, vv);
  if FHL<>0 then
    SampleData(KHXJDMX, '换汇率', FHL, 4);
  SampleData(KHXJDMX, '金额', '产品数量', '产品单价', 2, '*');
  SampleData(KHXJDMX, 'IS录入', True);
End;

Procedure TFrmXJDKH.HisBtnClick(Sender: TObject);
Var
  aKHJC, aCPBH, aCPMC: String;
Begin
  aKHJC := Trim(KHXJD.FieldByName('客户简称').AsString);
  aCPBH := Trim(KHXJDMX.FieldByName('产品编号').AsString);
  aCPMC := Trim(KHXJDMX.FieldByName('产品名称').AsString);
  OpenKhXjHis(aKHJC, aCPBH, aCPMC);
End;

Procedure TFrmXJDKH.QtBtnClick(Sender: TObject);
Var
  Fld: TField;
Begin
  If OnlyView Then Exit;
  If View1.OptionsData.Editing = False Then exit;
  Fld := KHXJDMX.FindField('图片');
  If Fld = Nil Then Exit;
  If MessageDlg('您确实想清除当前产品的图片吗?', mtWarning, [mbYes, mbCancel], 0) <> MrYes Then Exit;
  KHXJDMX.Edit;
  TBlobField(Fld).Clear;
  SampleData(KHXJDMX, '图片文件', '');
End;

Procedure TFrmXJDKH.MustMnuClick(Sender: TObject);
Begin
  SetMustFld('客户询价单;客户询价单明细');
End;

Procedure TFrmXJDKH.PopupMenu1Popup(Sender: TObject);
Begin
  MustMnu.Enabled := IsManager;
End;

Procedure TFrmXJDKH.View1FHLPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  FHL: Double;
Begin
  FHL := VariantAsNumber(DisplayValue);
  SampleData(KHXJDMX, '换汇率', FHL);
  If (KHXJDMX.FieldByName('工厂询价').AsFloat <> 0) And (FHL <> 0) Then Begin
    SampleData(KHXJDMX, '产品单价',
      KHXJDMX.FieldByName('工厂询价').AsFloat / FHL, 4);
    SampleData(KHXJDMX, '金额', '产品单价', '产品数量', 2, '*');
  End;
End;

End.

