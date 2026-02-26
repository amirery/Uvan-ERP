Unit MYCGBJEdt;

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
  StdActns, ActnList, ComCtrls, cxImage, ExtDlgs, cxCheckBox, siComp, siLngLnk,
  Base_Frm;

Type
  TFrmMYCGBJEdt = Class(TFrmBase)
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
    Label8: TLabel;
    Label10: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    GsTtBox: TcxDBComboBox;
    KHJCBox: TcxDBButtonEdit;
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
    OpenPic1: TOpenPictureDialog;
    QtBtn: TSpeedButton;
    siLangLinked1: TsiLangLinked;
    View1CPLB: TcxGridDBColumn;
    View1GYS: TcxGridDBColumn;
    View1BJYXQ: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1ZGSM: TcxGridDBColumn;
    View1BZSM: TcxGridDBColumn;
    View1JGTJ: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1hasTax: TcxGridDBColumn;
    View1YJ: TcxGridDBColumn;
    View1SCZQ: TcxGridDBColumn;
    View1QDL: TcxGridDBColumn;
    View1YF: TcxGridDBColumn;
    View1QTJGFY: TcxGridDBColumn;
    View1ZZKHBJ: TcxGridDBColumn;
    View1CKTP: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1MGDJ: TcxGridDBColumn;
    View1QDLDW: TcxGridDBColumn;
    PnlPic: TAutoPanel;
    ScrollBox1: TScrollBox;
    cxDBImage1: TcxDBImage;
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
    Procedure QtBtnClick(Sender: TObject);
    Procedure MustMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure View1GYSPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1GYSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1CPMCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CKTPPropertiesCustomClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cxDBImage1DblClick(Sender: TObject);
  Private
    { Private declarations }
    FModi: Boolean;
    FOpenNo: String;
    XhWid: Integer;

    Procedure SetModi(Const Value: Boolean);
    Procedure SetOpenNO(Const Value: String);

    Procedure ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
    Procedure HidePnl;

    Function CreateNewNo: String; //返回下一个新报价单号

    Procedure UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
    function GetNextXHNo(XhLen:Integer=4):string;   //返回下一个序号
    procedure ReposPic;
  Public
    { Public declarations }
    LinkTbl: TDataSet;
    OnlyView: Boolean;
    IsNew: Boolean;

    Procedure OpenData(aOpenNO: String = '');
    Property Modi: Boolean Read FModi Write SetModi;
    Property OpenNO: String Read FOpenNO Write SetOpenNO;
  End;

Procedure OpenMYCGBJD(aOpenNO: String; aLinkTbl: TDataSet = Nil; AOnlyView: Boolean = False; MdiChild: Boolean = True); //打开贸易采购报价单

Var
  FrmMYCGBJEdt: TFrmMYCGBJEdt;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values, Move_Rec, Sel_Tbl,
  PreviewForm, SelClient, InputMemo, CateCreateUnit, SelClientNew,
  SelKhXjdMx, GCxjHis, Set_MustInput, Product_New, View_Pic;

{$R *.dfm}

Procedure OpenMYCGBJD(aOpenNO: String; aLinkTbl: TDataSet = Nil; AOnlyView: Boolean = False; MdiChild: Boolean = True); //打开贸易采购报价单
Begin
  FrmMYCGBJEdt := TFrmMYCGBJEdt.Create(Application);
  With FrmMYCGBJEdt Do Begin
    OpenNO := aOpenNO;
    LinkTbl := aLinkTbl;
    OnlyView := AOnlyView;
    If MdiChild Then
      ShowMdiForm(FrmMYCGBJEdt)
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmMYCGBJEdt.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

procedure TFrmMYCGBJEdt.FormResize(Sender: TObject);
begin
  inherited;
  ReposPic;
end;

Procedure TFrmMYCGBJEdt.ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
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

Procedure TFrmMYCGBJEdt.HidePnl;
Begin
  If MsgPnl.Visible = True Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
    Label50.Caption := '正在刷新数据,请等待....';
  End;
  PBar2.Visible := False;
End;

Procedure TFrmMYCGBJEdt.SetModi(Const Value: Boolean);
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

Procedure TFrmMYCGBJEdt.SetOpenNO(Const Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then Exit;
  FOpenNO := Value;
End;

Procedure TFrmMYCGBJEdt.UpdateGfInfo(DwBH: String); //根据厂家编号更新资料
Var
  Qry: TAdoQuery;
Begin
  if Copy(DWBH,1,4)<>'[HD]' then begin
    Qry := TAdoQuery.Create(Self);
    Qry.Connection := SvData.AdoC;
    Qry.SQL.Text := 'Select * From 客户表';
    Qry.SQL.Add('Where 客户编号=''' + DWBH + ''' Or 客户简称=''' + DwBH + '''');
  end else begin
    Delete(DWBH,1,4);
    Qry := TAdoQuery.Create(Self);
    Qry.Connection := SvData.AdoC;
    Qry.SQL.Text := 'Select ''货代'' as 城市,编码 as 客户编号,货代名称 as 客户名称,简称 as 客户简称,电话 as 客户电话,传真 as 客户传真,联系人 as 联系人 From F_贷代公司';
    Qry.SQL.Add('Where 编码=''' + DWBH + ''' Or 简称=''' + DwBH + '''');
  end;
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      SampleData(KHXJD, '客户简称', Qry, '客户简称');
      SampleData(KHXJD, '客户名称', Qry, '客户名称');
      SampleData(KHXJD, '客户编号', Qry, '客户编号');
      SampleData(KHXJD, '国别', Qry, '国别');
      SampleData(KHXJD, '城市', Qry, '城市');
      SampleData(KHXJD, '客户电话', Qry, '客户电话');
      SampleData(KHXJD, '客户传真', Qry, '客户传真');
      SampleData(KHXJD, '客户联系人', Qry, '客户联系人');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function TFrmMYCGBJEdt.CreateNewNo: String; //返回下一个新报价单号
Var
  aNO, DefaLeft: String;
Begin
  DefaLeft := 'MYCG' + FormatDateTime('yy', Date);
  aNO := GetNextMaxNo('贸易采购报价单', '报价单号', DefaLeft, 4);
  Result := aNO;
End;

Procedure TFrmMYCGBJEdt.OpenData(aOpenNO: String = '');
Var
  TranSQL, FromSQL: String;
  YwyMan: String;
Begin
  aOpenNO := Trim(aOpenNO);
  If aOpenNO = '' Then aOpenNO := CreateNewNo; //返回下一个新报价单号
  OpenNo := aOpenNO;
  tranSQL := '报价单号=' + AddYH(aOpenNO);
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

Procedure TFrmMYCGBJEdt.KHXJDNewRecord(DataSet: TDataSet);
Begin
  with DataSet do begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
    end;
  end;
  SetNull(DataSet);
  SampleData(DataSet, '报价单号', OpenNO);
  SampleData(DataSet, '日期', GetSrvDate, True);
  SampleData(DataSet, '币别', 'RMB');
  SampleData(DataSet, '部门编号', PBMBh);
  SampleData(DataSet, '部门名称', PBMMC);
  SampleData(DataSet, '业务员编号', PUserID);
  SampleData(DataSet, '业务员名称', PUserName);
  SampleData(DataSet, '使用人员', PUseMans);
  SampleData(DataSet, '单位抬头', GetDefaGsmc);
End;

Procedure TFrmMYCGBJEdt.KHXJDAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmMYCGBJEdt.KHXJDMXAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmMYCGBJEdt.FormShow(Sender: TObject);
Begin
  View1.CustRestoreFromIni();
  ReposPic;
End;

function TFrmMYCGBJEdt.GetNextXHNo(XhLen: Integer): string;
var
  Qry:TADOQuery;
  sMaxXH,sXH:string;
  vXh:Integer;
begin
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := KHXJDMX.Connection;
    Qry.Clone(KHXJDMX);
    sMaxXH:='';
    Qry.First;
    while not Qry.Eof do begin
      sXH:= Trim(Qry.FieldByName('序号').AsString);
      if sXH>sMaxXH then sMaxXH := sXH;
      Qry.Next;
    end;
    Qry.Close;
    vXh := StrToIntDef(sMaxXH,0);
    sMaxXH := LeftWith0(vXh+1,XhLen);
    Result := sMaxXH;
  finally
    Qry.Free;
  end;
end;

Procedure TFrmMYCGBJEdt.NewBtnClick(Sender: TObject);
Begin
  If Modi And (Not OnlyView) Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: Exit;
    End;
  End;
  OpenData('');
End;

Procedure TFrmMYCGBJEdt.SaveBtnClick(Sender: TObject);
Var
  Mark: TBookMark;
  BB, NewNO, LastErr: String;
  Hl: Double;
  MustAbort:Boolean;
Begin
  MustAbort:=False;
  If IsNew Then Begin
    If FldValueExist('贸易采购报价单', '报价单号', OpenNO) Then Begin
      NewNo := CreateNewNo;
      OpenNO := NewNO;
    End;
  End;
  With KHXJD Do Begin
    First;
    SampleData(KHXJD, '报价单号', OpenNO);
    Next;
    While Not Eof Do
      Delete;
    First;
    BB := Trim(FieldByName('币别').AsString);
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
  If CheckMustInput(Self, '贸易采购报价单', KHXJD, '报价单号') Then Begin
    Abort;
    exit;
  End;
  With KHXJDMX Do Begin
    Mark := GetBookmark;
    DisableControls;
    First;
    While Not Eof Do Begin
      SampleData(KHXJDMX, '报价单号', OpenNO);
      SampleData(KHXJDMX, '明细币别', BB);
      If CheckMustInput(Self, '贸易采购报价单明细', KHXJDMX, '报价单号') Then Begin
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

Procedure TFrmMYCGBJEdt.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi And (Not OnlyView) Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmMYCGBJEdt.FormCreate(Sender: TObject);
begin
  inherited;
  HideDBField; 
end;

Procedure TFrmMYCGBJEdt.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmMYCGBJEdt.SaveAsBtnClick(Sender: TObject);
Var
  XJDH, NewNo: String;
Begin
  If Modi Then Begin
    SaveBtn.Click;
  End;

  NewNo := CreateNewNo;

  If InPutDlg('另存为:', '请输入另存为的号码:', NewNo) Then Begin
    If FldValueExist('贸易采购报价单', '报价单号', NewNo) Then Begin
      ShowMessage('报价单号[' + NewNo + ']已经存在!');
      Exit;
    End;
    Try
      SaveAsData(KHXJD, '贸易采购报价单', '报价单号', NewNo,'');
      SaveAsData(KHXJDMX, '贸易采购报价单明细', '报价单号', NewNo,'');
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

Procedure TFrmMYCGBJEdt.InsRecBtnClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.AppRecBtnClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.DelRecBtnClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.MoveUpBtnClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.DownBtnClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.SortRecBtnClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.NOBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  sNo: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  sNo := Trim(VarAsType(DisplayValue, varString));
  If sNo = '' Then Exit;
  If sNo = OpenNO Then Exit;
  If FldValueExist('贸易采购报价单', '报价单号', sNo) = True Then Begin
    if AllowAccessBill('贸易采购报价单', '报价单号', sNo)=False then begin
      Exit;
    end;
    Case MessageDlg('报价单号[' + sNo + ']是一已存在的号码,需要打开吗?', mtWarning, [mbYes, mbCancel], 0) Of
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
  Case MessageDlg('您想将报价单号[' + OpenNO + '] 修改为 [' + sNo + ']吗?', mtWarning, [mbYes, mbCancel], 0) Of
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

Procedure TFrmMYCGBJEdt.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmMYCGBJEdt.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  If OnlyView = False Then Begin
    FreshComboBox(GsTtBox.Properties.Items, '公司名称', '简称');
//    FreshComboBox(BBBox.Properties.Items, 'F_外币汇率表', '简写');
//    FreshComboBox((View1CPGG.Properties As TcxComboBoxProperties).Items, '产品表', '产品规格');
    FreshComboBox((View1JGTJ.Properties As TcxComboBoxProperties).Items, 'F_价格条款表', '价格条款');
    FreshComboBox((View1DW.Properties As TcxComboBoxProperties).Items, 'F_数量单位', '数量单位');
    FreshComboBox((View1QDLDW.Properties As TcxComboBoxProperties).Items, 'F_数量单位', '数量单位');
  End;
  OpenData(OpenNO);
End;

Procedure TFrmMYCGBJEdt.KHXJDMXNewRecord(DataSet: TDataSet);
Var
  BB,XH: String;
Begin
  BB := KHXJD.FieldByName('币别').AsString;
  SetNull(DataSet);
  XH := GetNextXHNo(4);
  SampleData(DataSet, '序号', XH);
  SampleData(DataSet, '报价单号', OpenNO);
  SampleData(DataSet, '数量单位', 'PCS');
End;

procedure TFrmMYCGBJEdt.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  Kdx:Integer;
begin
  inherited;
  if Assigned(ACellViewInfo)=False then Exit;
  Kdx := View1.GetItemIndex('参考图片');
  if Kdx=-1 then Exit;
  if ACellViewInfo.Item.Index = Kdx then begin
    ViewPic(KHXJDMX,'参考图片');
  end;
end;

procedure TFrmMYCGBJEdt.View1CKTPPropertiesCustomClick(Sender: TObject);
begin
  inherited;
  ViewPic(KHXJDMX,'参考图片');
end;

procedure TFrmMYCGBJEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  BH:string;   // ,MC,GG
begin
  inherited;
  BH := SelProduct;
  if BH='' then Exit;
  WrtProductInfo(BH,KHXJDMX);
//  MC := GetFldValue('产品表','产品名称','产品编号='+addYH(BH));
//  GG := GetFldValue('产品表','产品规格','产品编号='+addYH(BH));
//  SampleData(KHXJDMX,'产品编号',BH);
//  SampleData(KHXJDMX,'产品名称',MC);
//  SampleData(KHXJDMX,'产品规格',GG);
end;

procedure TFrmMYCGBJEdt.View1CPMCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CPBH:string;
begin
  inherited;
  CPBH := VarToStr(DisplayValue);
  if CPBH='' then Exit;
  if FldValueExist('产品表','产品编号',CPBH,' Or 产品名称='+addYH(CPBH))=False then begin
    ErrorText := '产品不存在!请检查.';
    Error := True;
    Exit;
  end;
  WrtProductInfo(CPBH,KHXJDMX);
end;

Procedure TFrmMYCGBJEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
Begin
  If KHXJDMX.State In [dsInsert, dsEdit] Then KHXJDMX.Post;
End;

procedure TFrmMYCGBJEdt.View1GYSPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  JC:string;
begin
  inherited;
  JC := MySelClient('客户简称',2);
  SampleData(KHXJDMX,'供应商简称',JC);
end;

procedure TFrmMYCGBJEdt.View1GYSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC:string;
begin
  inherited;
  JC:=VarToStrDef(DisplayValue,'');
  if JC='' then Exit;
  if FldValueExist('客户表','客户简称',JC)=False then begin
    ErrorText := '客户['+JC+']不存在!';
    Error := True;
    Exit;
  end;
  SampleData(KHXJDMX,'供应商简称',JC);
end;

Procedure TFrmMYCGBJEdt.DelBtnClick(Sender: TObject);
Var
  Qry: TAdoQuery;
  Bh: String;
Begin
  BH := Trim(KHXJD.Fieldbyname('报价单号').AsString);
  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('贸易采购报价单', '报价单号', Bh)) Then Begin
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
        Sql.Add('Delete 贸易采购报价单明细 Where 报价单号=''' + BH + ''';');
        Sql.Add('Delete 贸易采购报价单 Where 报价单号=''' + BH + '''');
        ExecSql;
        SaveDaily(Format('删除贸易采购报价单[%s]!', [BH]));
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

Procedure TFrmMYCGBJEdt.PrintBtnClick(Sender: TObject);
Var
  vCap, VMail: String;
Begin
  If Modi Then SaveBtn.Click;
  AddPrnTask('贸易采购报价单', OpenNO);
  LocateGSMC(KHXJD);
  vCap := GetRptList('贸易采购报价单', '贸易采购报价单');
  vMail := GetFldValue('客户表', '电子邮件', '客户简称=' + ADDYH(KHXJD.FieldByName('客户简称').AsString));
  ViewReport(Self, VCap, vCap, VMail, '贸易采购报价单', '报价单号', OpenNO, True);
End;

procedure TFrmMYCGBJEdt.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cxDBImage1.Picture);
end;

Procedure TFrmMYCGBJEdt.cxDBMemo2DblClick(Sender: TObject);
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

Procedure TFrmMYCGBJEdt.KHJCBoxPropertiesButtonClick(Sender: TObject;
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
  CID := MySelClient(True,'客户编号');
  SampleData(KHXJD, '客户编号', CID);
  UpdateGfInfo(Cid); //根据厂家编号更新资料
End;

Procedure TFrmMYCGBJEdt.KHJCBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  BhorJc: String;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  BhorJc := Trim(VarAsType(DisplayValue, varString));
  If BhorJc = '' Then exit;
  if FldValueExist('客户表','客户简称',BhorJc,' Or 客户名称='+addYH(BhorJc))=False then  begin
    ErrorText := '客户不存在,请检查!';
    Error := True;
    Exit;
  end;
  UpdateGfInfo(BhorJc); //根据厂家编号更新资料
End;

Procedure TFrmMYCGBJEdt.View1TPWJPropertiesButtonClick(Sender: TObject;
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

Procedure TFrmMYCGBJEdt.QtBtnClick(Sender: TObject);
Var
  Fld: TField;
Begin
  If OnlyView Then Exit;
  If View1.OptionsData.Editing = False Then exit;
  Fld := KHXJDMX.FindField('参考图片');
  If Fld = Nil Then Exit;
  If MessageDlg('您确实想清除当前产品的参考图片吗?', mtWarning, [mbYes, mbCancel], 0) <> MrYes Then Exit;
  KHXJDMX.Edit;
  TBlobField(Fld).Clear;
End;

procedure TFrmMYCGBJEdt.ReposPic;
begin
  PnlPic.Left := MPnl.Width - PnlPic.Width - 22;
  PnlPic.Top  := MPnl.Height - PnlPic.Height - 22;
  cxDBImage1.Properties.Stretch := False;
  cxDBImage1.AutoSize := True;
  cxDBImage1.Left := 0 ;
  cxDBImage1.Top := 0 ;
  PnlPic.BringToFront;
end;

Procedure TFrmMYCGBJEdt.MustMnuClick(Sender: TObject);
Begin
  SetMustFld('贸易采购报价单;贸易采购报价单明细');
End;

Procedure TFrmMYCGBJEdt.PopupMenu1Popup(Sender: TObject);
Begin
  MustMnu.Enabled := IsManager;
End;

End.

