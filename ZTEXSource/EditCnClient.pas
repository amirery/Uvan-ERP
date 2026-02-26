Unit EditCnClient;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, Mask, DbHstEdit, Buttons, ExtCtrls, DB, ADODB,
  BTOdeum, ComCtrls, Tabs, AutoPnl, dxPageControl, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, cxDBEdit,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxPC, Menus, StdActns,
  ActnList, cxButtonEdit, cxBlobEdit, cxCurrencyEdit, cxCalendar,
  cxCheckBox, cxLookAndFeelPainters, Base_Frm, TypePublic;

Type  TFrmCnClientEdit = Class(TFrmBase)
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
    SFBox: TcxDBComboBox;
    CityBox: TcxDBComboBox;
    DBEdit1: TDBEdit;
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
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit11: TDBEdit;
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
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBMemo4: TDBMemo;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    dxTabSheet3: TdxTabSheet;
    AutoPanel2: TAutoPanel;
    Label24: TLabel;
    Label28: TLabel;
    sbtnSelectUseDept: TSpeedButton;
    Label30: TLabel;
    DBMemo5: TDBMemo;
    DBHstEdit1: TDBHstEdit;
    DBMemo7: TDBMemo;
    cxTabSheet1: TcxTabSheet;
    AutoPanel6: TAutoPanel;
    Label32: TLabel;
    NxHt: TADOQuery;
    NxHts: TDataSource;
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
    SpeedButton5: TSpeedButton;
    SpeedButton2: TSpeedButton;
    LockBtn: TSpeedButton;
    UnLockBtn: TSpeedButton;
    KhmcBox: TcxDBTextEdit;
    Label31: TLabel;
    KfrBox: TcxDBComboBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1WXHTH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1FKJE: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    View1JHSJYQ: TcxGridDBColumn;
    View1CHRQ: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1KHBH: TcxGridDBColumn;
    View1KHLXR: TcxGridDBColumn;
    View1KHDZ: TcxGridDBColumn;
    View1KHDH: TcxGridDBColumn;
    View1KHCZ: TcxGridDBColumn;
    View1DZYJ: TcxGridDBColumn;
    View1BGSMC: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1BGSKHX: TcxGridDBColumn;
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
    Level1: TcxGridLevel;
    Label35: TLabel;
    KFztBox: TcxDBComboBox;
    Label34: TLabel;
    DBMemo9: TDBMemo;
    BtnSelUser: TSpeedButton;
    Label33: TLabel;
    KhlxBox: TcxDBComboBox;
    BoxDelChk: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    KhjcBox: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    BoxHKTS: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cdsClient: TADOQuery;
    Label25: TLabel;
    DBMemo6: TDBMemo;
    Procedure FormShow(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ClientsDataChange(Sender: TObject; Field: TField);
    Procedure sbtnSelectUseDeptClick(Sender: TObject);
    Procedure DBMemo5DblClick(Sender: TObject);
    procedure sbtnCopyDownClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure dxPageChange(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure MustMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure LockBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure BtnSelUserClick(Sender: TObject);
    procedure SFBoxPropertiesCloseUp(Sender: TObject);
    procedure SFBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DBMemo9DblClick(Sender: TObject);
    procedure KhlxBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure KhlxBoxPropertiesCloseUp(Sender: TObject);
    procedure KhmcBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure KhjcBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxHKTSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure UnLockBtnClick(Sender: TObject);
  Private
    { Private declarations }
    MustQS:Boolean;
    Function CheckMustInput:Boolean;  //检查必须输入的值
    Procedure WarnMustInPut(Fld:String);   //警告必须输入数据
    Procedure OpenNxHt_List;  //打开购销合同列表
    Procedure CheckNameLike(ChkMc:String;ChkID:Integer);  //检查客户名称的相似度
    procedure FreshCityBox(SFName:string);  //刷新城市列表
    procedure FreshUseMansByKHlx(KHlx:string);  //根据客户类型刷新工厂权限
    procedure FreshQsState(reOpenData:Boolean=False);  //刷新签审状态
  Public
    { Public declarations }
    ExTaskID:string;
    Company: TAdoQuery;
    sIsChina: Boolean; //是否是在编辑国内客户的数据
    IsNew: Boolean;
    EditId: String;
    MustFresh: Boolean; //是否必须刷新数据
    BllState:TBllState;
    SignLv:Integer;

    procedure OpenCdsClient(Khjc:string);
  End;

Var
  FrmCnClientEdit: TFrmCnClientEdit;
  
procedure OpenCNClientEdit(KHJC:string;vBllState:TBllState=btEdit;sExTaskID:string='';vSignLv:Integer=0);

Implementation

Uses ClientAdv, MyPublic, Sv_Data, Values, Select_DEPT, CngCpName, LikeList,
  Set_Color, Trade_GN, Set_MustInput, Open_Tbl, NxHt, Select_JYLB,
  Chk_AdminPassword, Get_User, QsTxt;

{$R *.dfm}

procedure OpenCNClientEdit(KHJC:string;vBllState:TBllState=btEdit;sExTaskID:string='';vSignLv:Integer=0);
begin
  FrmCnClientEdit:=TFrmCnClientEdit.Create(Application.MainForm);
  FrmCnClientEdit.BllState := vBllState;
  FrmCnClientEdit.SignLv := vSignLv;
  FrmCnClientEdit.ExTaskID:=sExTaskID;
  FrmCnClientEdit.OpenCdsClient(khJc);
  FrmCnClientEdit.ShowModal;
  FrmCnClientEdit.Free;
end;


Procedure TFrmCnClientEdit.WarnMustInPut(Fld:String);   //警告必须输入数据
Var
  i:Integer;
  Cmp:TComponent;
Begin
  Bt.PlayPresetSound(psOK);
  ShowMessage('您必须输入字段['+Fld+']的值');
  Cmp:=nil;
  For i:=0 To ComponentCount-1 Do Begin
    If PropertyExist(Components[i],'DataField') Then Begin
      cmp:=Components[i];
      Break;
    End;
  End;
  If Assigned(Cmp) And (Cmp is TWinControl) Then Begin
    If (Cmp As TWinControl).CanFocus Then
      (Cmp As TWinControl).SetFocus ;
  End;
End;

Function TFrmCnClientEdit.CheckMustInput:Boolean;  //检查必须输入的值
Var
  KeyStr,DefaFlds:String;
  MustFlds,Fld:String;
  List:TStrings;
  i:Integer;
Begin
  Result:=False;
  If sIsChina Then Begin
    KeyStr:=PropNameFormat('客户表','国内工厂');
    DefaFlds:='客户编号,客户简称,客户名称,国别,省份,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End Else Begin
    KeyStr:=PropNameFormat('客户表','国外客户');
    DefaFlds:='客户编号,客户简称,客户名称,国别,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End;
  MustFlds:=Get_Prop(KeyStr,DefaFlds);
  List:=TStringList.Create ;
  Try
    SetStrtoList(MustFlds,List);
    For I:=0 to List.Count-1 Do Begin
      Fld:=List.Strings[i];
      With Clients.DataSet Do Begin
        If (FindField(Fld)<>Nil) And (Trim(FieldByName(Fld).AsString)='') Then Begin
          WarnMustInPut(Fld);   //警告必须输入数据
          Result:=True;
          Break;
        End;
      End;
    End;
  Finally
    List.Free ;
  End;
End;

Procedure TFrmCnClientEdit.FormShow(Sender: TObject);
Var
  KeyStr,DefaFlds:String;
  Lock:Boolean;
Begin
  if EditId='0' then MustQS:=True;
  
  BoxDelChk.Visible := IsAdmin Or IsManager or HasRight('AllowViewDelClient');
  DxPage.ActivePageIndex := 0 ;
  SetColor(Self,AllowEdit);    //允许点击编辑按钮

  FreshComboBox(SFBox,'F_省份城市','中文名称','所属ID=0');
  FreshComboBox(KfrBox,'用户表','姓名');
  FreshComboBox(KhlxBox,'F_客户类型','客户类型');
  FreshCityBox('');
  If sIsChina Then Begin
    KeyStr:=PropNameFormat('客户表','国内工厂');
    DefaFlds:='客户编号,客户简称,客户名称,国别,省份,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End Else Begin
    KeyStr:=PropNameFormat('客户表','国外客户');
    DefaFlds:='客户编号,客户简称,客户名称,国别,城市,客户电话,客户传真,客户联系人,经营项目,电子邮件';
  End;
  Get_Prop(KeyStr,DefaFlds);
  LockBtn.Visible := isManager;
  UnLockBtn.Visible := isManager;
  Lock:=False;
  if assigned(Clients.DataSet) and Clients.DataSet.Active then Begin
    Lock:=Clients.DataSet.FieldByName('审批').AsBoolean;
    LockBtn.Down := Lock ;
    UnLockBtn.Down := not LockBtn.Down ;
  end else begin
    LockBtn.Enabled := False ;
    UnLockBtn.Enabled := False ;
  end;
  if Lock then SetColor(Self,False);
  if ManType=7 then begin
    cxTabSheet1.TabVisible := False;
    cxTabSheet1.Enabled := False;
  end;

  LockBtn.Visible := BllState=btExamine;
  unLockBtn.Visible := BllState=btExamine;

  if Clients.DataSet.State in [dsInsert,dsEdit] then Clients.DataSet.Post;
  SaveBtn.Enabled := False;
End;

procedure TFrmCnClientEdit.FreshCityBox(SFName: string);
var
  SPid:string;
begin
  if SFName='' then begin
    if Clients.DataSet.Active=False then Exit;
    SFName := GetSS(Clients.DataSet,'省份');
  end;
  if SFName='' then Exit;

  SPid := GetFldValue('F_省份城市','城市ID','中文名称='+addYH(SFName));

  FreshComboBox(CityBox,'F_省份城市','中文名称','所属ID='+SPID);
end;

procedure TFrmCnClientEdit.FreshQsState(reOpenData: Boolean);//刷新签审状态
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
  Caption := Format('编辑国内工厂资料  签审状态:【%s】',[QsState]);
End;

procedure TFrmCnClientEdit.KhjcBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
  nID:integer;
begin
  inherited;
  ss:= VarToStr(DisplayValue);
  if ss='' then Exit;
  nID := GetII(Clients.DataSet,'ID');
  if FldValueExist('客户表','客户简称',ss,'ID<>'+inttostr(nId))=True then begin
    ErrorText := Format('客户简称[ %s ]重复，已经存在数据！',[ss]);
    Error := True;
    Exit;
  end;

end;

procedure TFrmCnClientEdit.KhlxBoxPropertiesCloseUp(Sender: TObject);
var
  KHlx,oKHlx:string;
begin
  inherited;
  KHlx := VarToStrDef(KhlxBox.EditValue,'');
  oKHlx := GetSS(Clients.DataSet,'客户类型');
  if SameText(KHlx,oKHlx)=False then begin
    SampleData(Clients.DataSet,'客户类型',KHlx);
    FreshUseMansByKHlx(KHlx);  //根据客户类型刷新工厂权限
  end;
end;

procedure TFrmCnClientEdit.KhlxBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KHlx:string;
begin
  inherited;
  KHlx := VarToStrDef(DisplayValue,'');
  SampleData(Clients.DataSet,'客户类型',KHlx);
  FreshUseMansByKHlx(KHlx);  //根据客户类型刷新工厂权限
end;

procedure TFrmCnClientEdit.KhmcBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
  nID:integer;
begin
  inherited;
  ss:= VarToStr(DisplayValue);
  if ss='' then Exit;
  nID := GetII(Clients.DataSet,'ID');
  if FldValueExist('客户表','客户名称',ss,'ID<>'+inttostr(nId))=True then begin
    ErrorText := Format('客户名称[ %s ]重复，已经存在数据！',[ss]);
    Error := True;
    Exit;
  end;
end;

Procedure TFrmCnClientEdit.CheckNameLike(ChkMc:String;ChkID:Integer);  //检查客户名称的相似度
var
  WhereCode,Ss, LikeSS:String;
  List:TStrings;
  Idx:integer;
  HasLike:Boolean;
  vv:Double;
begin
  Exit;  //不检查相似度
  WhereCode:='(ID<>'+IntTostr(ChkId)+') and (国别=''中国'')';
  HasLike:=False;
  List:=TStringList.Create;
  FreshCombobox(List,'客户表','客户名称',WhereCode);
  Likess:='';
  For Idx:=0 to List.Count-1 do Begin
    ss:=List.Strings[Idx];
    vv:=Str1LikeStr2(ChkMc,ss);
    if vv>85 then begin
      BleepSound;
      HasLike:=True;
      if LikeSS<>'' then LikeSS:=LikeSS+#13;
      LikeSS:=LikeSS+ss;
//      ShowMessage(ChkMc+#13+'与'+#13+ss+#13+'的相似度超过了'+FLoattoStr(vv)+'%,不允许保存数据!');
      Break;
    end;
  end;
  List.Free;
  If hasLike Then begin
    if MessageDlg(ChkMc + #13 + '与' + #13 + ss + #13 + '的相似度超过了85%以上'+#13+'您确认该客户名称没有重复吗?',mtWarning,[mbYes,mbCancel],0)<>mrYes then begin
      abort;
      Exit;
    end;
    if ChkAdminPass(1)=False then begin
      Abort;
    end;
  end;
end;

Procedure TFrmCnClientEdit.SaveBtnClick(Sender: TObject);
Var
  Dt: TAdoQuery;
  ChkMc,khLX:String;
  ChkId:Integer;
Begin
  Dt := Clients.DataSet As TAdoQuery;
  With Dt Do
  Begin
    ChkMc:=FieldByName('客户名称').AsString;
    ChkId:=FieldByName('ID').AsInteger;
    khLx:= FieldByName('客户类型').AsString;
    CheckNameLike(ChkMc,ChkID);  //检查客户名称的相似度
    MustQS:=khLX<>'往来客户';
    if MustQS=False then begin
      SampleData(Clients.DataSet,'签审状态','已通过');
    end;

    If CheckMustInput Then  //检查必须输入的值
      Exit; 
    If State in [dsInsert,dsEdit] Then
      Dt.Post;
    Try
      Connection.BeginTrans;
      UpdateBatch(arCurrent);
      Connection.CommitTrans;
      MustFresh := True; //必须刷新数据
      SaveBtn.Enabled := False;
      ModalResult := MrOk;
    Except
      Connection.RollbackTrans;
    End;
  End;
  if MustQS then begin
    SubmitClientInfo(DT,True);  //提交审批
    FreshQsState();  //刷新签审状态
    MustQS := False;
  end;
End;

Procedure TFrmCnClientEdit.ExitBtnClick(Sender: TObject);
Begin
  ModalResult := MrCancel;
End;

Procedure TFrmCnClientEdit.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  If Clients.DataSet.Modified Then
  Begin
    Case MessageDlg('数据已经修改,您想保存数据吗', MtWarning, [Mbyes, MbNo, MbCancel], 0) Of
      MrYes: SaveBtn.Click;
      mrNo: Clients.DataSet.Cancel;
      MrCancel: CanClose := False;
    End;
  End
  Else
    If IsNew Then
    Clients.DataSet.Cancel;

End;

Procedure TFrmCnClientEdit.ClientsDataChange(Sender: TObject;
  Field: TField);
Begin
  SaveBtn.Enabled := True;
End;

Procedure TFrmCnClientEdit.sbtnSelectUseDeptClick(Sender: TObject);
Var
  R: String;
  UsedDept: String;
Begin
  With Clients.DataSet Do
  Begin
    If Active = False Then
      exit;
    UsedDept := Fieldbyname('使用部门').AsString;
    R := SelectDept(Self, UsedDept);
    If (R = '') Or (R = UsedDept) Then
      exit;
    Edit;
    FieldByName('使用部门').AsString := R;
  End;
End;

Procedure TFrmCnClientEdit.DBMemo5DblClick(Sender: TObject);
Begin
  sbtnSelectUseDept.Click;
End;

procedure TFrmCnClientEdit.DBMemo9DblClick(Sender: TObject);
begin
  inherited;
  BtnSelUser.Click;
end;

procedure TFrmCnClientEdit.sbtnCopyDownClick(Sender: TObject);
begin
  with  Clients.DataSet do begin
     Edit;
     FieldByName('客户地址').AsString:= FieldByName('样品地址').AsString ;
  end;
end;

procedure TFrmCnClientEdit.SpeedButton1Click(Sender: TObject);
begin
  with  Clients.DataSet do begin
     Edit;
     FieldByName('样品地址').AsString:= FieldByName('客户地址').AsString ;
  end;
end;

procedure TFrmCnClientEdit.OpenCdsClient(Khjc: string);
begin
  if cdsClient.Active then cdsClient.Close;
  cdsClient.Connection := SvData.ADOC;
  cdsClient.SQL.Text := 'Select * From 客户表 WHERE 客户简称='+addYH(Khjc);
  cdsClient.Open;
  Clients.DataSet := cdsClient;
end;

Procedure TFrmCnClientEdit.OpenNxHt_List;  //打开购销合同列表
Var
  aKhbh,aKhmc,Cond:String;
Begin
  If Not (Assigned(Clients.DataSet) and Clients.DataSet.Active) Then Exit;
  With Clients.DataSet Do Begin
    aKhbh:=Trim(FieldByName('客户编号').AsString);
    aKhMc:=Trim(FieldByName('客户名称').AsString);
  End;
  Cond:='((客户编号='''+aKhBh+''') Or (客户名称='''+aKhMc+'''))';
  ReplaceSQLSet(Nxht,Cond);
  Nxht.Open ;
End;

procedure TFrmCnClientEdit.dxPageChange(Sender: TObject);
begin
  If DxPage.ActivePageIndex =3 Then Begin
    OpenNxHt_List; //打开购销合同列表
  End;
end;

procedure TFrmCnClientEdit.View1DblClick(Sender: TObject);
Var
  Hth: String;
Begin
  If Not Nxht.Active Then Exit;
  Hth := Trim(Nxht.FieldByName('合同编号').AsString);
  If Hth = '' Then Exit;
  OpenNxHt(Hth,nil,True,False);  
end;

procedure TFrmCnClientEdit.MustMnuClick(Sender: TObject);
begin
  If Not IsAdmin Then Begin
    ShowMessage('您不是系统管理员,无权执行此项操作!');
    Exit;
  End;
  If sIsChina Then
    SetMustFld('客户表','[客户表]必填字段','国内工厂')
  Else
    SetMustFld('客户表','[客户表]必填字段','国外客户');
end;

procedure TFrmCnClientEdit.PopupMenu1Popup(Sender: TObject);
begin
  MustMnu.Enabled := IsAdmin ;
end;

procedure TFrmCnClientEdit.SpeedButton5Click(Sender: TObject);
Var
  aKhbh,aKhmc,Cond:String;
Begin
  If Not (Assigned(Clients.DataSet) and Clients.DataSet.Active) Then Exit;
  With Clients.DataSet Do Begin
    aKhbh:=Trim(FieldByName('客户编号').AsString);
    aKhMc:=Trim(FieldByName('客户名称').AsString);
  End;
  Cond:='((客户编号='''+aKhBh+''') Or (客户名称='''+aKhMc+'''))';
  OpenTbl('付款记录',Cond,'付款编号,日期,采购合同号,付款类型,付款方式,款项项目,付款金额,部门名称,业务员名称,客户名称',False);
end;

procedure TFrmCnClientEdit.UnLockBtnClick(Sender: TObject);
Var
  qsState, MainTbl, KeyFld, OpenNo,JC: String;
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
  DSQL.Add('  AND 单据名称=' + ADDYH('国内工厂'));
  DSQL.Add('  AND 单据号码=' + ADDYH(OpenNo));
  DSQL.Add('  ');
  DSQL.Add(Format('UPDATE %s SET 签审状态=''%s'',提交=0 WHERE %s=''%s'' ', [MainTbl, '已撤消', KeyFld, OpenNo]));   //更新单据的签审状态
  RunSQL(DSQL);

  JC:=GetSS(Clients.DataSet,'客户简称');
  Clients.DataSet.Active:=False;
  Clients.DataSet.Open;
  if Clients.DataSet.Locate('客户简称',JC,[])=False then begin
    Clients.DataSet.First;
  end;

  FreshQsState();  //刷新签审状态
  LockBtn.Enabled := True;
  UnLockBtn.Enabled := False;

  ModalResult:=mrOk;
  
end;

procedure TFrmCnClientEdit.SpeedButton2Click(Sender: TObject);
Var
  aKhbh,aKhmc,Cond:String;
Begin
  If Not (Assigned(Clients.DataSet) and Clients.DataSet.Active) Then Exit;
  With Clients.DataSet Do Begin
    aKhbh:=Trim(FieldByName('客户编号').AsString);
    aKhMc:=Trim(FieldByName('客户名称').AsString);
  End;
  Cond:='((工厂编号='''+aKhBh+''') Or (工厂名称='''+aKhMc+'''))';
  OpenTbl('入库单',Cond,'入库单号,发票号,内销合同号,进仓编号,入库日期,仓库名称,工厂名称,开票单位,合计数量,合计金额,部门名称,操作员名称',False);
end;

procedure TFrmCnClientEdit.LockBtnClick(Sender: TObject);
var
  qsState:string;
begin
  qsState := ExaminBill(ExTaskID,'国内工厂','客户表','客户简称',Getss(Clients.DataSet,'客户简称'),QrPass);
  if qsState='' then Exit;

  ModalResult:=mrOk;

//  JC:=GetSS(Clients.DataSet,'客户简称');
//  Clients.DataSet.Active:=False;
//  Clients.DataSet.Open;
//  if Clients.DataSet.Locate('客户简称',JC,[])=False then begin
//    Clients.DataSet.First;
//  end;
//
//  FreshQsState();  //刷新签审状态
//  LockBtn.Enabled := False;
//  UnLockBtn.Enabled := True;
end;

procedure TFrmCnClientEdit.View1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  ARec: TRect;
  BBIdx,FkJeIdx,HjJeIdx:Integer;
  BB,JeGs,txt:string;
  FkJe,HjJe:Double;
begin
  ARec := AViewInfo.Bounds;
  BBIdx:=View1.GetItemIndex('币别');
  FkJeIdx:=View1.GetItemIndex('付款金额');
  HjJeIdx:=View1.GetItemIndex('合计金额');
  if BBIdx=-1 then Exit;
  BB:=VariantAsString(AViewInfo.GridRecord.Values[BBIdx]);
  if BB='' then BB:='RMB';
  BB:=UpperCase(BB);
  if BB='RMB' then JeGs:='￥0.00'
  else if BB='USD' then JeGs:='$0.00'
  else JeGs:='0.00';
  if (FkJeIdx<>-1) and (AViewInfo.Item.Index=FkJeIdx) then begin
    FkJe := VariantAsNumber(AViewInfo.Value);
    txt:=FormatFloat(JeGs,FkJe);
    if BB<>'RMB' then begin
      ACanvas.Brush.Color:=clLime;
    end;
    ACanvas.FillRect(ARec);
    ACanvas.Canvas.FillRect(ARec);
    ACanvas.DrawTexT(txt,AViewInfo.Bounds,cxAlignRight);
    ADone:=True;
  end;
  if (HjJeIdx<>-1) and (AViewInfo.Item.Index=HjJeIdx) then begin
    HjJe := VariantAsNumber(AViewInfo.Value);
    txt:=FormatFloat(JeGs,HjJe);
    if BB<>'RMB' then begin
      ACanvas.Brush.Color:=clLime;
    end;
    ACanvas.FillRect(ARec);
    ACanvas.Canvas.FillRect(ARec);
    ACanvas.DrawTexT(txt,AViewInfo.Bounds,cxAlignRight);
    ADone:=True;
  end;
end;

procedure TFrmCnClientEdit.View1CustomDrawIndicatorCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

procedure TFrmCnClientEdit.SFBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FreshCityBox(SFBox.Text);
end;

procedure TFrmCnClientEdit.SFBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  FreshCityBox(VarToStr(DisplayValue));
end;

procedure TFrmCnClientEdit.BoxHKTSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sHkts,dbHKTs,Khjc:string;
begin
  sHkts := VarToStrDef(DisplayValue,'0');
  Khjc := GetSS(Clients.DataSet,'客户简称');
  dbHKTs := GetFldValue('客户表','回款天数','客户简称='+addYH(Khjc));
  if StrToIntDef(dbHKTs,0)<>StrToIntDef(sHkts,0) then begin     //如果修改了回款天数
    SampleData(Clients.DataSet,'签审状态','待审');
    MustQS := True;
  end;
end;

procedure TFrmCnClientEdit.BtnSelUserClick(Sender: TObject);
Var
 Mans:string;
Begin
  Mans := GetSS(Clients.DataSet,'使用人员');
  Mans := GetMultiUser(Mans);
  if Mans<>'' then SampleData(Clients.DataSet,'使用人员',Mans);
end;

procedure TFrmCnClientEdit.FreshUseMansByKHlx(KHlx: string);   //根据客户类型刷新工厂权限
var
  Mans,DefaMans:string;
begin
  Mans := ''; // GetSS(Clients.DataSet,'使用人员');
  if SameText('ZTEX',DefaDataBase) then begin
    DefaMans := GetFldValue('F_客户类型','默认使用人员','客户类型='+addYH(KHlx));
    DefaMans := ';朱樟叶;冯斌;马莉燕;寿会计;'+ DefaMans+';'+Mans;
  end else
  if SameText('ZTEX',DefaDataBase) then begin
    DefaMans := GetFldValue('F_客户类型','默认使用人员','客户类型='+addYH(KHlx));
    DefaMans := ';'+ DefaMans+';'+Mans;
  end else
  if SameText('ZTEX',DefaDataBase) then begin
    DefaMans := GetFldValue('F_客户类型','默认使用人员','客户类型='+addYH(KHlx));
    DefaMans := ';'+ DefaMans+';'+Mans;
  end;
  SetStrToListTostr(DefaMans,';');
  SampleData(Clients.DataSet,'使用人员',DefaMans);
end;

End.
