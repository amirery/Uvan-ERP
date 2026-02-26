Unit HDZL;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxLabel, ExtCtrls, AutoPnl, DB,
  ADODB, StdCtrls, DBCtrls, Mask, cxCheckBox, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxMemo, Buttons, StdActns,
  ActnList, Menus;

Type
  TFrmHdzl = Class(TForm)
    TopPnl: TAutoPanel;
    Image1: TImage;
    TtlLbl: TcxLabel;
    HDZLs: TDataSource;
    BottomPnl: TAutoPanel;
    MPnl: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    DBEdit1: TcxDBTextEdit;
    DBEdit2: TcxDBTextEdit;
    DBEdit3: TcxDBTextEdit;
    DBEdit6: TcxDBTextEdit;
    DBEdit8: TcxDBTextEdit;
    DBEdit9: TcxDBDateEdit;
    DBEdit10: TcxDBDateEdit;
    DBEdit11: TcxDBTextEdit;
    DBEdit12: TcxDBTextEdit;
    DBEdit13: TcxDBTextEdit;
    DBEdit14: TcxDBTextEdit;
    DBEdit15: TcxDBTextEdit;
    DBEdit16: TcxDBTextEdit;
    DBEdit17: TcxDBTextEdit;
    DBEdit18: TcxDBTextEdit;
    DBMemo2: TcxDBMemo;
    DBMemo3: TcxDBMemo;
    DBEdit19: TcxDBDateEdit;
    DBEdit20: TcxDBDateEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    DBMemo4: TcxDBMemo;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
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
    A1: TMenuItem;
    N1: TMenuItem;
    D1: TMenuItem;
    U1: TMenuItem;
    N2: TMenuItem;
    MustMnu: TMenuItem;
    PrintBtn: TBitBtn;
    LockBtn: TSpeedButton;
    UnLockBtn: TSpeedButton;
    cxDBTextEdit1: TcxDBTextEdit;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure DBEdit1PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure DBEdit2PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure DBEdit3PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure MustMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure DBMemo2DblClick(Sender: TObject);
    Procedure LockBtnClick(Sender: TObject);
    Procedure UnLockBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FModi: Boolean;
    Procedure SetModi(Const Value: Boolean);
    Procedure CancelRec; //取消录入和数据
  Public
    { Public declarations }
    OnlyView: Boolean;
    isNew: Boolean; //是否是新记录
    LinkTbl: TADOQuery;

    Procedure DataSetAfterEdit(DataSet: TDataSet);
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Procedure AddNewHD(aLinkTbl: TADOQuery); //增加新的货代
Procedure EditCurHD(aLinkTbl: TADOQuery); //增加新的货代

Var
  FrmHdzl: TFrmHdzl;

Implementation

Uses MyPublic, Sv_Data, Values, Set_MustInput, PreviewForm, Set_Color,
  DbMemo;

{$R *.dfm}

Procedure AddNewHD(aLinkTbl: TADOQuery); //增加新的货代
Begin
  If Not (Assigned(aLinkTbl) And aLinkTbl.Active) Then Exit;
  With TFrmHdzl.Create(Application) Do Begin
    isNew := True;
    LinkTbl := aLinkTbl;
    LinkTbl.Append;
    HDZLs.DataSet := aLinkTbl;
    Modi := True;
    ShowModal;
    Free;
  End;
End;

Procedure EditCurHD(aLinkTbl: TADOQuery); //增加新的货代
Var
  aIsNew: Boolean;
Begin
  If Not (Assigned(aLinkTbl) And aLinkTbl.Active) Then Exit;
  aIsNew := aLinkTbl.Bof Or aLinkTbl.Eof Or (aLinkTbl.RecordCount = 0);
  With TFrmHdzl.Create(Application) Do Begin
    isNew := aIsNew;
    LinkTbl := aLinkTbl;
    If aIsNew Then Begin
      LinkTbl.Append;
      Modi := True;
    End
    Else Begin
      Modi := False;
    End;
    HDZLs.DataSet := aLinkTbl;
    ShowModal;
    Free;
  End;
End;

Procedure TFrmHdzl.DataSetAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmHdzl.CancelRec; //取消录入和数据
Var
  SaveDt: TDataSet;
Begin
  SaveDt := HDZLs.DataSet;
  If Not (Assigned(SaveDt) And SaveDt.Active) Then Exit;
  If SaveDt.State In [dsEdit] Then SaveDt.Cancel;
  If isNew Then Begin
    If SaveDt.State In [dsInsert] Then
      SaveDt.Cancel
    Else
      SaveDt.Delete;
    Exit;
  End;
  If SaveDt.State In [dsInsert] Then Begin
    SaveDt.Cancel;
    Exit;
  End;
End;

Procedure TFrmHdzl.SetModi(Const Value: Boolean);
Begin
  SaveBtn.Enabled := Value;
  If FModi = Value Then Exit;
  FModi := Value;
  If FModi = False Then Begin
    If HDZLs.DataSet.State In [dsInsert, dsEdit] Then HDZLs.DataSet.Post;
  End;
End;

Procedure TFrmHdzl.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmHdzl.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrNo: CancelRec; //取消录入和数据
      mrCancel: CanClose := False;
    End;
  End;
  If CanClose Then Begin
    If Assigned(LinkTbl) Then
      LinkTbl.AfterEdit := Nil;
  End;
End;

Procedure TFrmHdzl.SaveBtnClick(Sender: TObject);
Var
  SaveDt: TDataSet;
Begin
  SaveDt := HDZLs.DataSet;
  If Not (Assigned(SaveDt) And SaveDt.Active) Then Exit;
  If Not (SaveDt Is TCustomADODataSet) Then Begin
    ShowMessage('[' + SaveDt.Name + ']不是一个有效的ADO数据表,不能保存数据!');
    Abort;
    Exit;
  End;
  If CheckMustInput(Self, 'F_贷代公司', SaveDt, '编码,简称,货代名称,地址,联系人,电话,传真') = True Then Begin
    Abort;
    Exit;
  End;

  If SaveDt.State In [dsInsert, dsEdit] Then SaveDt.Post;
  Try
    SvData.ADOC.BeginTrans;
    TCustomADODataSet(SaveDt).UpdateBatch(arCurrent);
    SvData.ADOC.CommitTrans;
    Modi := False;
    IsNew := False;
  Except
    SvData.ADOC.RollbackTrans;
    If SaveAgain(TCustomADODataSet(SaveDt)) Then Begin
      Modi := False;
      IsNew := False;
    End
    Else Begin
      ShowADOCError;
      Abort;
    End;
  End;
End;

Procedure TFrmHdzl.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHdzl.DBEdit1PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Txt, ID, Fld: String;
Begin
  Fld := '编码';
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  Txt := VarAsType(DisplayValue, varString);
  Txt := Trim(Txt);
  If Txt = '' Then Exit;
  ID := HDZLs.DataSet.FieldByName('ID').AsString;
  If ID = '' Then Id := '0';
  If FldValueExist('F_贷代公司', Fld, Txt, 'ID<>' + ID) Then Begin
    ErrorText := Fld + '[' + Txt + ']重复,请检查并重新输入! ESC键取消输入.';
    Error := True;
  End;
End;

Procedure TFrmHdzl.DBEdit2PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Txt, ID, Fld: String;
Begin
  Fld := '简称';
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  Txt := VarAsType(DisplayValue, varString);
  Txt := Trim(Txt);
  If Txt = '' Then Exit;
  ID := HDZLs.DataSet.FieldByName('ID').AsString;
  If ID = '' Then Id := '0';
  If FldValueExist('F_贷代公司', Fld, Txt, 'ID<>' + ID) Then Begin
    ErrorText := Fld + '[' + Txt + ']重复,请检查并重新输入! ESC键取消输入.';
    Error := True;
  End;
End;

Procedure TFrmHdzl.DBEdit3PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Txt, ID, Fld: String;
Begin
  Fld := '货代名称';
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  Txt := VarAsType(DisplayValue, varString);
  Txt := Trim(Txt);
  If Txt = '' Then Exit;
  ID := HDZLs.DataSet.FieldByName('ID').AsString;
  If ID = '' Then Id := '0';
  If FldValueExist('F_贷代公司', Fld, Txt, 'ID<>' + ID) Then Begin
    ErrorText := Fld + '[' + Txt + ']重复,请检查并重新输入! ESC键取消输入.';
    Error := True;
  End;
End;

Procedure TFrmHdzl.MustMnuClick(Sender: TObject);
Begin
  SetMustFld('F_贷代公司');
End;

Procedure TFrmHdzl.PopupMenu1Popup(Sender: TObject);
Begin
  MustMnu.Visible := IsManager;
End;

Procedure TFrmHdzl.FormShow(Sender: TObject);
Var
  Lock: Boolean;
Begin
  LinkTbl.AfterEdit := DataSetAfterEdit;

  LockBtn.Visible := IsManager;
  unLockBtn.Visible := IsManager;
  If OnlyView Then Begin
    SetColor(Self, False);
    LockBtn.Visible := False;
    UnLockBtn.Visible := False;
  End
  Else Begin
    Lock := LinkTbl.FieldByName('锁定').AsBoolean;
    If Lock = True Then Begin
      SetColor(Self, False);
    End;
    LockBtn.Down := Lock;
    LockBtn.Enabled := Not Lock;
    unLockBtn.Down := Not Lock;
    unLockBtn.Enabled := Lock;
  End;

End;

Procedure TFrmHdzl.PrintBtnClick(Sender: TObject);
Var
  cs, cm, Bm: String;
  SaveDt: TDataSet;
Begin
  SaveDt := HDZLs.DataSet;
  If Not (Assigned(SaveDt) And SaveDt.Active) Then Exit;
  If Modi Then SaveBtn.Click;
  Bm := Trim(SaveDt.FieldByName('编码').AsString);
  AddPrnTask('F_贷代公司', Bm);
  cs := '货代资料';
  cm := Trim(SaveDt.FieldByName('EMail').AsString);
  ViewReport(Self, cs, cs, cm);
End;

Procedure TFrmHdzl.DBMemo2DblClick(Sender: TObject);
Begin
  ModiDBMemo(Sender);
End;

Procedure TFrmHdzl.LockBtnClick(Sender: TObject);
Var
  Lock: Boolean;
Begin
  SampleData(LinkTbl, '锁定', True);
  Lock := LinkTbl.FieldByName('锁定').AsBoolean;
  SetColor(Self, Not Lock);
  LockBtn.Down := Lock;
  LockBtn.Enabled := Not Lock;
  unLockBtn.Down := Not Lock;
  unLockBtn.Enabled := Lock;
  SaveBtn.Click;
End;

Procedure TFrmHdzl.UnLockBtnClick(Sender: TObject);
Var
  Lock: Boolean;
Begin
  SampleData(LinkTbl, '锁定', False);
  Lock := LinkTbl.FieldByName('锁定').AsBoolean;
  SetColor(Self, Not Lock);
  LockBtn.Down := Lock;
  LockBtn.Enabled := Not Lock;
  unLockBtn.Down := Not Lock;
  unLockBtn.Enabled := Lock;
  SaveBtn.Click;
End;

End.

