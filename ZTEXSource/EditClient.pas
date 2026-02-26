Unit EditClient;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, Mask, DbHstEdit, Buttons, ExtCtrls, DB, ADODB,
  BTOdeum, ComCtrls, Tabs, AutoPnl, dxPageControl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, cxDBEdit, cxPC,
  Menus, StdActns, ActnList, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, Base_Frm, cxCheckBox, TypePublic;

Type
  TFrmClientEdit = Class(TFrmBase)
    Clients: TDataSource;
    BT: TBTBeeper;
    AutoPanel5: TAutoPanel;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    GbBox: TcxDBMRUEdit;
    CityBox: TcxDBMRUEdit;
    DBEdit1: TcxDBTextEdit;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    AutoPanel3: TAutoPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label15: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    sbtnCopyDown: TSpeedButton;
    SpeedButton1: TSpeedButton;
    DBEdit4: TcxDBTextEdit;
    DBEdit5: TcxDBTextEdit;
    DBEdit6: TcxDBTextEdit;
    DBEdit7: TcxDBTextEdit;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    DBMemo3: TDBMemo;
    dxTabSheet2: TdxTabSheet;
    AutoPanel4: TAutoPanel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    DBEdit12: TcxDBTextEdit;
    DBEdit13: TcxDBTextEdit;
    DBMemo4: TDBMemo;
    DBEdit14: TcxDBTextEdit;
    DBEdit15: TcxDBTextEdit;
    DBEdit16: TcxDBTextEdit;
    DBEdit17: TcxDBTextEdit;
    dxTabSheet3: TdxTabSheet;
    AutoPanel2: TAutoPanel;
    Label24: TLabel;
    Label28: TLabel;
    sbtnSelectUseDept: TSpeedButton;
    Label30: TLabel;
    DBMemo5: TDBMemo;
    DBHstEdit1: TDBHstEdit;
    DBMemo7: TDBMemo;
    Label31: TLabel;
    DBMemo8: TDBMemo;
    SpeedButton2: TSpeedButton;
    cxTabSheet1: TcxTabSheet;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    PopupMenu1: TPopupMenu;
    U1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    U2: TMenuItem;
    A1: TMenuItem;
    Mspc: TMenuItem;
    MustMnu: TMenuItem;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    WxHt: TADOQuery;
    Wxhts: TDataSource;
    View1KHMC: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1ZCSJ: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1SKRQ: TcxGridDBColumn;
    View1SKJE: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    AutoPanel6: TAutoPanel;
    Label32: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    DBEdit11: TcxDBTextEdit;
    LockBtn: TSpeedButton;
    UnLockBtn: TSpeedButton;
    KhmcBox: TcxDBTextEdit;
    Label33: TLabel;
    KfrBox: TcxDBComboBox;
    Label35: TLabel;
    KFztBox: TcxDBComboBox;
    BoxDelChk: TcxDBCheckBox;
    KhjcBox: TcxDBTextEdit;
    cxTabAttach: TcxTabSheet;
    pnlPnlAttach: TAutoPanel;
    pnlTool: TAutoPanel;
    btnaddattach: TSpeedButton;
    btndelattach: TSpeedButton;
    btndownattach: TSpeedButton;
    lstAttach: TListBox;
    cdsClient: TADOQuery;
    Label27: TLabel;
    Label26: TLabel;
    BoxHKTS: TcxDBTextEdit;
    Label25: TLabel;
    DBEdit19: TcxDBTextEdit;
    Label10: TLabel;
    DBMemo6: TDBMemo;
    Procedure FormShow(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ClientsDataChange(Sender: TObject; Field: TField);
    Procedure sbtnSelectUseDeptClick(Sender: TObject);
    Procedure DBMemo5DblClick(Sender: TObject);
    Procedure sbtnCopyDownClick(Sender: TObject);
    Procedure SpeedButton1Click(Sender: TObject);
    Procedure dxPageChange(Sender: TObject);
    Procedure SpeedButton3Click(Sender: TObject);
    Procedure SpeedButton4Click(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure MustMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure SpeedButton5Click(Sender: TObject);
    Procedure KhjcBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure KhmcBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure btnaddattachClick(Sender: TObject);
    Procedure btndelattachClick(Sender: TObject);
    Procedure btndownattachClick(Sender: TObject);
    Procedure lstAttachDblClick(Sender: TObject);
    Procedure DBEdit18PropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure LockBtnClick(Sender: TObject);
    Procedure UnLockBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
    MustQS: Boolean;  //是否必须签审
    Function CheckMustInput: Boolean; //检查必须输入的值
    Procedure WarnMustInPut(Fld: String); //警告必须输入数据
    Procedure OpenWxHt_List; //打开外销合同列表
    Procedure CheckNameLike(ChkMc: String; ChkID: Integer); //检查客户名称的相似度

    procedure FreshQsState(reOpenData:Boolean=False);  //刷新签审状态
  Public
    { Public declarations }
    ExTaskID:string;
    Company: TAdoQuery;
    sIsChina: Boolean; //是否是在编辑国内客户的数据
    IsNew: Boolean;
    EditId: String;
    MustFresh: Boolean; //是否必须刷新数据
    CHBH_List: TStringList; //存储客户编号，用于新建客户时判断这个客户是否已经存在
    KhMcList: TStringList; //存储客户名称
    BllState:TBllState;
    SignLv:Integer;
    
    procedure OpenCdsClient(Khjc:string);
  End;

Var
  FrmClientEdit: TFrmClientEdit;

procedure OpenClientEdit(KHJC:string;vBllState:TBllState=btEdit;sExTaskID:string='';vSignLv:Integer=0);

Implementation

Uses
  Sv_Data, ClientAdv, MyPublic, Values, Select_DEPT, CngCpName, LikeList,
  Set_Color, Set_MustInput, Open_Tbl, WxHt, KhMailFax, Chk_AdminPassword,
  uAttach, ShellAPI, QsTxt;

{$R *.dfm}

procedure OpenClientEdit(KHJC:string;vBllState:TBllState=btEdit;sExTaskID:string='';vSignLv:Integer=0);
begin
  FrmClientEdit:=TFrmClientEdit.Create(Application.MainForm);
  FrmClientEdit.BllState := vBllState;
  FrmClientEdit.SignLv := vSignLv;
  FrmClientEdit.ExTaskID:=sExtaskID;
  FrmClientEdit.OpenCdsClient(khJc);
  FrmClientEdit.ShowModal;
  FrmClientEdit.Free;
end;


Procedure TFrmClientEdit.WarnMustInPut(Fld: String); //警告必须输入数据
Var
  i: Integer;
  Cmp: TComponent;
Begin
  Bt.PlayPresetSound(psOK);
  ShowMessage('您必须输入字段[' + Fld + ']的值');
  Cmp := Nil;
  For i := 0 To ComponentCount - 1 Do Begin
    If PropertyExist(Components[i], 'DataField') Then Begin
      Cmp := Components[i];
      Break;
    End;
  End;
  If Assigned(Cmp) And (Cmp Is TWinControl) Then Begin
    If (Cmp As TWinControl).CanFocus Then
      (Cmp As TWinControl).SetFocus;
  End;
End;

Procedure TFrmClientEdit.btnaddattachClick(Sender: TObject);
Begin
  Inherited;
  AddAttachFile(lstAttach, '客户表', EditId);
  cxTabAttach.Caption := Format('附件(%d)', [GetAttachCount('客户表', EditId)]);
  Self.Refresh;
End;

Procedure TFrmClientEdit.btndelattachClick(Sender: TObject);
Begin
  Inherited;
  DelAttachFile(lstAttach, '客户表', EditId);
  cxTabAttach.Caption := Format('附件(%d)', [GetAttachCount('客户表', EditId)]);
  Self.Refresh;
End;

Procedure TFrmClientEdit.btndownattachClick(Sender: TObject);
Begin
  Inherited;
  DownAttachFile(lstAttach, '客户表', EditId, False);
  Self.Refresh;
End;

Function TFrmClientEdit.CheckMustInput: Boolean; //检查必须输入的值
Var
  KeyStr, DefaFlds: String;
  MustFlds, Fld: String;
  List: TStrings;
  i: Integer;
Begin
  Result := False;
  If sIsChina Then Begin
    KeyStr := PropNameFormat('客户表', '国内工厂');
    DefaFlds := '客户编号,客户简称,客户名称,国别,省份,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End
  Else Begin
    KeyStr := PropNameFormat('客户表', '国外客户');
    DefaFlds := '客户编号,客户简称,客户名称,国别,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End;
  MustFlds := Get_Prop(KeyStr, DefaFlds);
  List := TStringList.Create;
  Try
    SetStrtoList(MustFlds, List);
    For i := 0 To List.Count - 1 Do Begin
      Fld := List.Strings[i];
      With Clients.DataSet Do Begin
        If (FindField(Fld) <> Nil) And (Trim(FieldByName(Fld).AsString) = '') Then Begin
          WarnMustInPut(Fld); //警告必须输入数据
          Result := True;
          Break;
        End;
      End;
    End;
  Finally
    List.Free;
  End;
End;

Procedure TFrmClientEdit.FormShow(Sender: TObject);
Var
  KeyStr, DefaFlds: String;
  Lock: Boolean;
Begin
  If EditId = '0' Then
    MustQS := True;

  BoxDelChk.Visible := IsAdmin Or IsManager Or HasRight('AllowViewDelClient');
  DxPage.ActivePageIndex := 0;
  SetColor(Self, AllowEdit); //允许点击编辑按钮
  FreshComboBox(GbBox.Properties.LookupItems, 'F_国家列表', '英文名称', '');
  FreshComboBox(KfrBox.Properties.Items, '用户表', '姓名');
  If sIsChina Then
    FreshComboBox(CityBox.Properties.LookupItems, 'F_地区国别', '英文名', 'ISNULL(类型,0)=2')
  Else
    FreshComboBox(CityBox.Properties.LookupItems, '客户表', '城市', '国别<>''中国''');
  If sIsChina Then Begin
    KeyStr := PropNameFormat('客户表', '国内工厂');
    DefaFlds := '客户编号,客户简称,客户名称,国别,省份,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End
  Else Begin
    KeyStr := PropNameFormat('客户表', '国外客户');
    DefaFlds := '客户编号,客户简称,客户名称,国别,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End;
  Get_Prop(KeyStr, DefaFlds);
  LockBtn.Visible := isManager;
  UnLockBtn.Visible := isManager;
  Lock := False;
  If assigned(Clients.DataSet) And Clients.DataSet.Active Then Begin
    Lock := Clients.DataSet.FieldByName('审批').AsBoolean;
    LockBtn.Down := Lock;
    UnLockBtn.Down := Not LockBtn.Down;
  End
  Else Begin
    LockBtn.Enabled := False;
    UnLockBtn.Enabled := False;
  End;
  If Lock Then
    SetColor(Self, False);
  If ManType = 7 Then Begin
    cxTabSheet1.TabVisible := False;
    cxTabSheet1.Enabled := False;
  End;
  FreshAttachList(lstAttach, '客户表', EditId);
  cxTabAttach.Caption := Format('附件(%d)', [GetAttachCount('客户表', EditId)]);

  LockBtn.Visible := BllState=btExamine;
  unLockBtn.Visible := BllState=btExamine;
  if Clients.DataSet.State in [dsInsert,dsEdit] then Clients.DataSet.Post;
  SaveBtn.Enabled := False;
End;

procedure TFrmClientEdit.FreshQsState(reOpenData: Boolean = False);  //刷新签审状态
Var
  DT: TDataSet;
  QsState,KhJC: String;
Begin
  DT := Clients.DataSet;
  If Not (Assigned(DT) And DT.Active) Then
    Exit;
  if reOpenData then begin
    KhJC := GetSS(DT,'客户简称');
    DT.Close;
    DT.Open;
    if DT.RecordCount>1 then begin
      if DT.Locate('客户简称',KhJC,[])=False then begin
        MessageError(Format('无法定位客户简称【%s】',[KhJC]));
        Exit;
      end;
    end;
  end;
  QsState := GetSS(DT, '签审状态');
  Caption := Format('编辑国外客户资料  签审状态:【%s】',[QsState]);
End;

Procedure TFrmClientEdit.KhjcBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
  nID: integer;
Begin
  Inherited;
  ss := VarToStr(DisplayValue);
  If ss = '' Then
    Exit;
  nID := GetII(Clients.DataSet, 'ID');
  If FldValueExist('客户表', '客户简称', ss, 'ID<>' + inttostr(nID)) = True Then Begin
    ErrorText := Format('客户简称[ %s ]重复，已经存在数据！', [ss]);
    Error := True;
    Exit;
  End;
End;

Procedure TFrmClientEdit.KhmcBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
  nID: integer;
Begin
  Inherited;
  ss := VarToStr(DisplayValue);
  If ss = '' Then
    Exit;
  nID := GetII(Clients.DataSet, 'ID');
  If FldValueExist('客户表', '客户名称', ss, 'ID<>' + inttostr(nID)) = True Then Begin
    ErrorText := Format('客户名称[ %s ]重复，已经存在数据！', [ss]);
    Error := True;
    Exit;
  End;
End;

Procedure TFrmClientEdit.LockBtnClick(Sender: TObject);
Var
  qsState: String;
Begin
  qsState := ExaminBill(ExTaskID,'国外客户','客户表', '客户简称', Getss(Clients.DataSet, '客户简称'), QrPass);
  If qsState = '' Then
    Exit;
  ModalResult := mrOk;
End;

Procedure TFrmClientEdit.CheckNameLike(ChkMc: String; ChkID: Integer); //检查客户名称的相似度
Var
  WhereCode, Ss, LikeSS: String;
  List: TStrings;
  Idx: integer;
  HasLike: Boolean;
  vv: Double;
Begin
  Exit; //不检查相似度
  WhereCode := '(ID<>' + IntTostr(ChkID) + ') and (国别<>''中国'')';
  HasLike := False;
  List := TStringList.Create;
  FreshCombobox(List, '客户表', '客户名称', WhereCode);
  LikeSS := '';
  For Idx := 0 To List.Count - 1 Do Begin
    Ss := List.Strings[Idx];
    vv := Str1LikeStr2(ChkMc, Ss);
    If vv > 85 Then Begin
      HasLike := True;
      BleepSound;
      If LikeSS <> '' Then
        LikeSS := LikeSS + #13;
      LikeSS := LikeSS + Ss;
//      ShowMessage(ChkMc + #13 + '与' + #13 + ss + #13 + '的相似度超过了' + FloattoStr(vv) + '%,不允许保存数据!');
      Break;
    End;
  End;
  List.Free;
  If HasLike Then Begin
    If MessageDlg(ChkMc + #13 + '与' + #13 + Ss + #13 + '的相似度超过了85%以上' + #13 + '您确认该客户名称没有重复吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes Then Begin
      abort;
      Exit;
    End;
    If ChkAdminPass(1) = False Then Begin
      Abort;
    End;
  End;
End;

Procedure TFrmClientEdit.SaveBtnClick(Sender: TObject);
Var
  Dt: TAdoQuery;
  ChkMc, KhBh, ID: String;
  ChkId: Integer;
  Qry: TADOQuery;
Begin
  MustFresh := False; //必须刷新数据
  Dt := Clients.DataSet As TAdoQuery;
  With Dt Do Begin
    ChkMc := FieldByName('客户名称').AsString;
    ChkId := FieldByName('ID').AsInteger;
    CheckNameLike(ChkMc, ChkId); //检查客户名称的相似度

    If CheckMustInput Then //检查必须输入的值
      Exit;
    KhBh := Trim(FieldByName('客户编号').AsString);
    ID := Trim(FieldByName('ID').AsString);
    If ID = '' Then
      ID := '0';
    If State In [dsInsert, dsEdit] Then
      Dt.Post;
    Try
      Connection.BeginTrans;
      UpdateBatch(arCurrent);
      Connection.CommitTrans;
      SaveBtn.Enabled := False;
      ModalResult := MrOk;
    Except
      Connection.RollbackTrans;
      MustFresh := True; //必须刷新数据
      Qry := TAdoQuery.Create(Self);
      Qry.Connection := SvData.ADOC;
      Qry.LockType := ltBatchOptimistic;
      Qry.SQL.Text := 'Select * From 客户表';
      Qry.SQL.Add('Where ID=' + ID);
      Try
        Qry.Open;
        If Qry.RecordCount = 0 Then
          Qry.Append;
        CopyRecord(Dt, Qry);
        If Qry.State In [dsInsert, dsEdit] Then
          Qry.Post;
        Try
          SvData.ADOC.BeginTrans;
          Qry.UpdateBatch(arCurrent);
          SvData.ADOC.CommitTrans;
          SaveBtn.Enabled := False;
          ModalResult := MrOk;
        Except
          Raise;
        End;
      Finally
        Qry.Free;
      End;
    End;
  End;
  If MustQS Then Begin
    SubmitClientInfo(Dt, False);  //提交审批
    FreshQsState();  //刷新签审状态
    MustQS := False;
  End;
End;

Procedure TFrmClientEdit.ExitBtnClick(Sender: TObject);
Begin
  ModalResult := MrCancel;
End;

Procedure TFrmClientEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Clients.DataSet.Modified Then Begin
    Case MessageDlg('数据已经修改,您想保存数据吗', MtWarning, [Mbyes, MbNo, MbCancel], 0) Of
      MrYes:
        SaveBtn.Click;
      mrNo:
        Clients.DataSet.Cancel;
      MrCancel:
        CanClose := False;
    End;
  End
  Else If IsNew Then
    Clients.DataSet.Cancel;

End;

procedure TFrmClientEdit.FormCreate(Sender: TObject);
begin
  BllState := btEdit;
end;

Procedure TFrmClientEdit.ClientsDataChange(Sender: TObject; Field: TField);
Begin
  SaveBtn.Enabled := True;
End;

Procedure TFrmClientEdit.sbtnSelectUseDeptClick(Sender: TObject);
Var
  R: String;
  UsedDept: String;
  NTag: Integer;
Begin
  NTag := (Sender As TSpeedButton).Tag;
  With Clients.DataSet Do Begin
    If Active = False Then
      exit;
    If NTag = 0 Then
      UsedDept := Fieldbyname('使用部门').AsString
    Else
      UsedDept := Fieldbyname('使用人员').AsString;
    R := SelectDept(Self, UsedDept, NTag);
    If (R = '') Or (R = UsedDept) Then
      exit;
    Edit;
    If NTag = 0 Then
      FieldByName('使用部门').AsString := R
    Else
      FieldByName('使用人员').AsString := R;
  End;
End;

Procedure TFrmClientEdit.DBEdit18PropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  sHkts, dbHKTs, Khjc: String;
Begin
  sHkts := VarToStrDef(DisplayValue, '0');
  Khjc := GetSS(Clients.DataSet, '客户简称');
  dbHKTs := GetFldValue('客户表', '回款天数', '客户简称=' + addYH(Khjc));
  If StrToIntDef(dbHKTs, 0) <> StrToIntDef(sHkts, 0) Then Begin     //如果修改了回款天数
    SampleData(Clients.DataSet,'签审状态','待审');
    MustQS := True;
  End;
End;

Procedure TFrmClientEdit.DBMemo5DblClick(Sender: TObject);
Begin
  sbtnSelectUseDept.Click;
End;

Procedure TFrmClientEdit.sbtnCopyDownClick(Sender: TObject);
Begin
  With Clients.DataSet Do Begin
    Edit;
    FieldByName('客户地址').AsString := FieldByName('样品地址').AsString;
  End;
End;

Procedure TFrmClientEdit.SpeedButton1Click(Sender: TObject);
Begin
  With Clients.DataSet Do Begin
    Edit;
    FieldByName('样品地址').AsString := FieldByName('客户地址').AsString;
  End;
End;

Procedure TFrmClientEdit.dxPageChange(Sender: TObject);
Begin
  If DxPage.ActivePageIndex = 3 Then Begin
    OpenWxHt_List; //打开外销合同列表
  End;
End;

procedure TFrmClientEdit.OpenCdsClient(Khjc: string);
begin
  if cdsClient.Active then cdsClient.Close;
  cdsClient.Connection := SvData.ADOC;
  cdsClient.SQL.Text := 'Select * From 客户表 WHERE 客户简称='+addYH(Khjc);
  cdsClient.Open;
  Clients.DataSet := cdsClient;
end;

Procedure TFrmClientEdit.OpenWxHt_List; //打开外销合同列表
Var
  aKhbh, aKhmc, Cond: String;
Begin
  If Not (Assigned(Clients.DataSet) And Clients.DataSet.Active) Then
    Exit;
  With Clients.DataSet Do Begin
    aKhbh := Trim(FieldByName('客户编号').AsString);
    aKhmc := Trim(FieldByName('客户名称').AsString);
  End;
  Cond := '((客户编号=''' + aKhbh + ''') Or (客户名称=''' + aKhmc + '''))';
  ReplaceSQLSet(Wxht, Cond);
  Wxht.Open;
End;

Procedure TFrmClientEdit.SpeedButton3Click(Sender: TObject);
Var
  aKhbh, aKhmc, Cond: String;
Begin
  If Not (Assigned(Clients.DataSet) And Clients.DataSet.Active) Then
    Exit;
  With Clients.DataSet Do Begin
    aKhbh := Trim(FieldByName('客户编号').AsString);
    aKhmc := Trim(FieldByName('客户名称').AsString);
  End;
  Cond := '((客户编号=''' + aKhbh + ''') Or (客户名称=''' + aKhmc + '''))';
  OpenTbl('信用证条款', Cond, '发票号,发票日期,客户名称,币制,部门名称,业务员名称', False);
End;

Procedure TFrmClientEdit.SpeedButton4Click(Sender: TObject);
Var
  aKhmc, Cond: String;
Begin
  If Not (Assigned(Clients.DataSet) And Clients.DataSet.Active) Then
    Exit;
  With Clients.DataSet Do Begin
    aKhmc := Trim(FieldByName('客户名称').AsString);
  End;
  Cond := '(客户名称=''' + aKhmc + ''')';
  OpenTbl('样品表', Cond, '样品单号,日期,类型,邮寄单号,邮寄公司,客户简称,客户名称,国别,部门名称,业务员名称', False);
End;

Procedure TFrmClientEdit.View1DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  If Not Wxht.Active Then
    Exit;
  Hth := Trim(Wxht.FieldByName('合同号').AsString);
  If Hth = '' Then
    Exit;
  OpenWxht(Hth, nil);
End;

Procedure TFrmClientEdit.MustMnuClick(Sender: TObject);
Begin
  If Not IsAdmin Then Begin
    ShowMessage('您不是系统管理员,无权执行此项操作!');
    Exit;
  End;
  If sIsChina Then
    SetMustFld('客户表', '[客户表]必填字段', '国内工厂')
  Else
    SetMustFld('客户表', '[客户表]必填字段', '国外客户');
End;

Procedure TFrmClientEdit.PopupMenu1Popup(Sender: TObject);
Begin
  MustMnu.Enabled := IsAdmin;
End;

Procedure TFrmClientEdit.SpeedButton5Click(Sender: TObject);
Var
  aKhbh, aKhmc, Cond: String;
Begin
  If Not (Assigned(Clients.DataSet) And Clients.DataSet.Active) Then
    Exit;
  With Clients.DataSet Do Begin
    aKhbh := Trim(FieldByName('客户编号').AsString);
    aKhmc := Trim(FieldByName('客户名称').AsString);
  End;
  Cond := '((客户编号=''' + aKhbh + ''') Or (客户名称=''' + aKhmc + '''))';
  OpenTbl('收款记录', Cond, '收款编号,日期,外销发票号,外销合同号,收款类型,款项项目,美金金额,扣费,美金汇率,人民币金额,部门名称,业务员名称,录入员,客户名称', False);
End;

Procedure TFrmClientEdit.UnLockBtnClick(Sender: TObject);
Var
  qsState, MainTbl, KeyFld, OpenNo: String;
  AllowUnQS: Boolean;  //是否允许撤消签审
Begin
  AllowUnQS := False;
  MainTbl := '客户表';
  KeyFld  := '客户简称';
  OpenNo := GetSS(Clients.DataSet, '客户简称');
  qsState := GetSS(Clients.DataSet, '签审状态');
  If SameText('审批中', qsState) Or SameText('已通过', qsState) Or SameText('已中止', qsState) Then Begin
    AllowUnQS := True;
  End;
  If AllowUnQS = False Then Begin
    MessageConfirmation(Format('当前客户的签审状态为【%s】,无需撤消签审！', [qsState]));
    Abort;
    Exit;
  End;
  If MessageYesCancel('确认要将当前客户撤消至未签审状态吗？') <> mrYes Then Begin
    Abort;
    Exit;
  End;

  DSQL.Clear;
  DSQL.Add('UPDATE 签审任务列表 ');
  DSQL.Add('  SET 是否已审=1, ');
  DSQL.Add('      签审日期=GETDATE(), ');
  DSQL.Add('      更新时间=GETDATE(), ');
  DSQL.Add('      签审签名=' + addYH(PUserName) + ', ');
  DSQL.Add('      签审结论=' + addYH('撤消') + ', ');
  DSQL.Add('      签审意见=' + addYH('撤消签审'));
  DSQL.Add('WHERE ISNULL(是否已审,0)=0');
  DSQL.Add('  AND 单据名称=' + ADDYH('国外客户'));
  DSQL.Add('  AND 单据号码=' + ADDYH(OpenNo));
  DSQL.Add('  ');
  DSQL.Add(Format('UPDATE %s SET 签审状态=''%s'',提交=0 WHERE %s=''%s'' ', [MainTbl, '已撤消', KeyFld, OpenNo]));   //更新单据的签审状态
  RunSQL(DSQL);

  ModalResult := mrOk;
End;

Procedure TFrmClientEdit.lstAttachDblClick(Sender: TObject);
Var
  sFile: String;
Begin
  Inherited;
  sFile := DownAttachFile(lstAttach, '客户表', EditId, True);

  LockWindowUpdate(Self.Handle);
  Try
    shellexecute(handle, 'open', pchar(sFile), nil, nil, sw_show);
  Finally
    LockWindowUpdate(0);
  End;
  Self.Refresh;
End;

End.

