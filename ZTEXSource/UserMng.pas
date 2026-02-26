Unit UserMng;

Interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, cxGraphics, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxButtonEdit, cxCheckBox, cxCheckComboBox, Menus, ADODB, ExtCtrls,
  ImgList, cxMemo, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, StdCtrls, AutoGrpBox, cxDBEdit, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, DBCtrls,
  Mask, cxPC, dxPageControl, cxSplitter, VirtualTrees, Buttons, AutoPnl, ActiveX, Math, cxSpinEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDBLookupComboBox, cxMRUEdit, Grids, DBGrids;

Type
  TFrmUserMng = Class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Vst: TVirtualStringTree;
    ImageList1: TImageList;
    cxSplitter1: TcxSplitter;
    OpenTimer: TTimer;
    QryBm: TADOQuery;
    QryBms: TDataSource;
    QryUser: TADOQuery;
    QryUsers: TDataSource;
    AddBmBtn: TSpeedButton;
    DelBMBtn: TSpeedButton;
    AddYhBtn: TSpeedButton;
    DelYhBtn: TSpeedButton;
    SaveBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    dxPage: TdxPageControl;
    dxTab1: TdxTabSheet;
    AutoPanel4: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TcxDBTextEdit;
    DBEdit2: TcxDBTextEdit;
    DBEdit3: TcxDBTextEdit;
    DBEdit4: TcxDBTextEdit;
    DBEdit5: TcxDBTextEdit;
    DBEdit6: TcxDBTextEdit;
    dxTab2: TdxTabSheet;
    AutoPanel5: TAutoPanel;
    Label7: TLabel;
    Label8: TLabel;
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
    BhBox: TcxDBTextEdit;
    DBEdit9: TcxDBTextEdit;
    ManBox: TComboBox;
    BmBox: TcxDBComboBox;
    PswdBox: TcxDBTextEdit;
    MngBox: TComboBox;
    DBEdit13: TcxDBTextEdit;
    DBEdit14: TcxDBTextEdit;
    DBEdit15: TcxDBTextEdit;
    dxTab3: TdxTabSheet;
    ImageList2: TImageList;
    Vst2: TVirtualStringTree;
    GwBox: TEdit;
    GwBtn: TSpeedButton;
    Label19: TLabel;
    BtnBox: TEdit;
    BtnBtn: TSpeedButton;
    PopupMenu1: TPopupMenu;
    ClearMMMnu: TMenuItem;
    PopupMenu2: TPopupMenu;
    ARMnu: TMenuItem;
    N1: TMenuItem;
    DelMnu: TMenuItem;
    PopupMenu3: TPopupMenu;
    WhMnu: TMenuItem;
    N2: TMenuItem;
    SelMnu: TMenuItem;
    AutoPanel3: TAutoPanel;
    EditManGrp: TAutoGrpBox;
    Label20: TLabel;
    GsBox: TcxDBComboBox;
    Label21: TLabel;
    ManTypeBox: TcxDBComboBox;
    SetFldRightBtn: TSpeedButton;
    chgpswdMnu: TMenuItem;
    BoxMans: TcxMemo;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsRight: TADOQuery;
    dsRight: TDataSource;
    View1XM: TcxGridDBColumn;
    View1TBL: TcxGridDBColumn;
    View1EdtMans: TcxGridDBColumn;
    View1ReadMans: TcxGridDBColumn;
    MsgPnl: TAutoPanel;
    dxTab4: TcxTabSheet;
    cdsExRule: TADOQuery;
    dsExRule: TDataSource;
    GridSP: TcxGrid;
    ViewSP: TcxGridDBTableView;
    ViewBllName: TcxGridDBColumn;
    LvSP: TcxGridLevel;
    NameBox: TcxDBTextEdit;
    Label22: TLabel;
    LeaderBox: TcxDBComboBox;
    ViewKQTJ: TcxGridDBColumn;
    ViewKQQS: TcxGridDBColumn;
    ViewQSMax: TcxGridDBColumn;
    ViewLv1: TcxGridDBColumn;
    ViewLv2: TcxGridDBColumn;
    ViewLv3: TcxGridDBColumn;
    ViewLv4: TcxGridDBColumn;
    ViewLv5: TcxGridDBColumn;
    ZWBox: TcxDBComboBox;
    ViewSPMXSJY: TcxGridDBColumn;
    ReNameBtn: TSpeedButton;
    ViewTBL: TcxGridDBColumn;
    ViewFKLV: TcxGridDBColumn;
    ViewJeFld: TcxGridDBColumn;
    ViewJE1: TcxGridDBColumn;
    ViewJE2: TcxGridDBColumn;
    ViewJE3: TcxGridDBColumn;
    ViewJE4: TcxGridDBColumn;
    ViewJE5: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Label23: TLabel;
    ZTBox: TcxDBComboBox;
    ChkAll: TcxCheckBox;
    ViewSPQSHKBJ: TcxGridDBColumn;
    lblssgc: TLabel;
    FacBox: TcxDBComboBox;
    ViewSPGD: TcxGridDBColumn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure VstGetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure VstGetCursor(Sender: TBaseVirtualTree; Var Cursor: TCursor);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure Vst2GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure QryBmAfterEdit(DataSet: TDataSet);
    Procedure QryUserAfterEdit(DataSet: TDataSet);
    Procedure Vst2Checked(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure QryBmAfterOpen(DataSet: TDataSet);
    Procedure AddBmBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure QryUserBeforePost(DataSet: TDataSet);
    Procedure ManBoxChange(Sender: TObject);
    Procedure MngBoxChange(Sender: TObject);
    Procedure DelBMBtnClick(Sender: TObject);
    Procedure QryUserAfterScroll(DataSet: TDataSet);
    Procedure AddYhBtnClick(Sender: TObject);
    Procedure DelYhBtnClick(Sender: TObject);
    Procedure DBEdit1Enter(Sender: TObject);
    Procedure DBEdit2Enter(Sender: TObject);
    Procedure BhBoxEnter(Sender: TObject);
    Procedure dxPageChange(Sender: TObject);
    Procedure VstDragOver(Sender: TBaseVirtualTree; Source: TObject;
      Shift: TShiftState; State: TDragState; Pt: TPoint; Mode: TDropMode;
      Var Effect: Integer; Var Accept: Boolean);
    Procedure VstDragDrop(Sender: TBaseVirtualTree; Source: TObject;
      DataObject: IDataObject; Formats: TFormatArray; Shift: TShiftState;
      Pt: TPoint; Var Effect: Integer; Mode: TDropMode);
    Procedure QryUserBeforeScroll(DataSet: TDataSet);
    Procedure GwBtnClick(Sender: TObject);
    Procedure QryUserNewRecord(DataSet: TDataSet);
    Procedure BtnBtnClick(Sender: TObject);
    Procedure ClearMMMnuClick(Sender: TObject);
    Procedure ARMnuClick(Sender: TObject);
    Procedure DelMnuClick(Sender: TObject);
    procedure PopupMenu3Popup(Sender: TObject);
    procedure WhMnuClick(Sender: TObject);
    procedure SelMnuClick(Sender: TObject);
    procedure EditsBoxDblClick(Sender: TObject);
    procedure SetFldRightBtnClick(Sender: TObject);
    procedure chgpswdMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cxSplitter1Moved(Sender: TObject);
    procedure ReadsBoxDblClick(Sender: TObject);
    procedure View1EdtMansPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1ReadMansPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1CanQSPropertiesEditValueChanged(Sender: TObject);
    procedure ViewBllNamePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure ViewSPCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure NameBoxEnter(Sender: TObject);
    procedure NameBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure QryUserAfterPost(DataSet: TDataSet);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBEdit1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DBEdit2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BhBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsExRuleBeforePost(DataSet: TDataSet);
    procedure cdsExRuleAfterPost(DataSet: TDataSet);
    procedure ViewBllNamePropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ViewSPMXSJYPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure ViewSPColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure ReNameBtnClick(Sender: TObject);
    procedure ViewSPFocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure ViewSPFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
    procedure ChkAllClick(Sender: TObject);
    procedure ViewLv1PropertiesButtonClick(Sender: TObject);
    procedure ViewLv2PropertiesButtonClick(Sender: TObject);
    procedure ViewLv3PropertiesButtonClick(Sender: TObject);
    procedure ViewLv4PropertiesButtonClick(Sender: TObject);
    procedure ViewLv5PropertiesButtonClick(Sender: TObject);
  Private
    { Private declarations }
    FBusy: Boolean; //系统正忙
    OldIdx: Integer;
    FMc: String;
    FModi, FModiBm, FModiUser, FModiMnu: Boolean;
    ChkTp: Integer; //检查框的类型
    FLastTbl:string;  //最后的实体表
    procedure ReSizeGrpBox;
    Procedure FreshTree;
    function GetVstLastBM():string;  //获取人员树的最后部门
    Procedure AddUser(BmBh, BmMc, Yhbh, YhMc, sZT: String; aMng: Boolean);
    Function FindNode(Mc: String; aLevel: Integer = 0): PVirtualNode;
    Procedure CreateMenuTree(AMenu: TMainMenu);
    Function TranCaption(aCap: String): String;
    Procedure SetColor(PObj: TObject; CanModi: Boolean);
    Procedure SetModi(Const Value: Boolean);
    Procedure SaveData; //保存数据
    Procedure FreshMnuChk; //刷新菜单的数据
    Procedure SaveMnuData; //保存菜单的数据
    procedure FreshDataRight(sXM:string);  //刷新姓名的数据权限
    procedure ChangeDataRight(oldMc,NewMc:string);  //修改姓名的数据权限
    procedure DelDataRight(sXM:string);    //根据姓名删除数据权限
    procedure FreshSPMans;    //刷新审批人员
    procedure FreshTblJEFields;  //刷新实体表的金额字段
  Public
    { Public declarations }
    MainMenu: TMainMenu;
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Type
  PData = ^TData; //用户
  TData = Packed Record
    Mc: string; //名称
    BH: string; //编号
    ZT: string;
    Mng: Boolean; //是否是管理员
  End;

Type
  PData2 = ^TData2; //菜单
  TData2 = Packed Record
    MnuMc, //名称
    MnuBH, //编号
    MnuHint: String; //说明
    Chk: Boolean; //是否有权限
  End;

Procedure MyUserMng(RightMnu: TMainMenu);
Function GetGwCnName(Gw: String): String; //返回岗位字符串的中文名称

Var
  FrmUserMng: TFrmUserMng;

Implementation

Uses MyPublic, Sv_Data, Values, UseDlg, Gw_Set, Btn_Set, Get_User,
  UseManWh, Wait, ManRightSetFrm, SelClient, CngPswd, Grid_Style,
  ChangUserName_u, Sel_Tbl, Base_Frm, Set_HtRight, Sel_QSMan;

{$R *.dfm}

Const
  LevelToCheckType: Array[0..5] Of TCheckType = (
    ctButton, ctRadioButton, ctTriStateCheckBox, ctTriStateCheckBox, ctCheckBox, ctNone
    );

Function GetGwCnName(Gw: String): String; //返回岗位字符串的中文名称
Var
  i: Integer;
  Rs: String;
Begin
  Gw := UpperCase(Trim(Gw));
  Rs := '';
  For i := 0 To High(JobBH) Do Begin
    If Pos(UpperCase(JobBH[i]), Gw) > 0 Then Begin
      If Rs <> '' Then Rs := Rs + ';';
      Rs := Rs + JobMc[i];
    End;
  End;
  Result := Rs;
End;

Procedure MyUserMng(RightMnu: TMainMenu);
Var
  OForm: TForm;
Begin
  OForm := Application.MainForm;
  FrmUserMng := TFrmUserMng.Create(OForm);
  FrmUserMng.MainMenu := RightMnu;
  FrmUserMng.FormStyle := FsMdiChild;
  FrmUserMng.Height := OForm.ClientHeight - 50;
  FrmUserMng.Width := OForm.ClientWidth - 6;
  FrmUserMng.Top := 0;
  FrmUserMng.Left := 0;
  FrmUserMng.Show;
End;

procedure TFrmUserMng.FreshDataRight(sXM: string);  //刷新姓名的数据权限
var
  Qry:TADOQuery;
  Tbl:String;
begin
  if sXM='' then Exit;

  if cdsRight.Active=False then cdsRight.Open;
  cdsRight.Filtered := False;
  cdsRight.Filter := '姓名='+addYH(sXM);
  cdsRight.Filtered := True;
  
  if sXM='新用户' then Exit;

  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select Distinct 主表表名 From 窗体类别表 ');
    Qry.SQL.add('Where ISNULL(主表表名,'''')<>'''' ');
    Qry.SQL.add('Order By 主表表名 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Tbl := GetSS(Qry,'主表表名');
      If cdsRight.Locate('姓名;主表表名',VarArrayOf([sXM,Tbl]),[])=False then begin
        cdsRight.Append;
        SampleData(cdsRight,'姓名',sXM);
        SampleData(cdsRight,'主表表名',Tbl);
        SampleData(cdsRight,'编辑对象',';'+sXM+';');
        SampleData(cdsRight,'查看对象',';'+sXM+';');
        if cdsRight.State in [dsInsert,dsEdit] then cdsRight.Post;
        FModiUser := True;
        Modi := True;
      end;
      Qry.Next;
    end;
    Qry.Close;
    cdsRight.First;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmUserMng.ChangeDataRight(oldMc,NewMc:string);  //修改姓名的数据权限
var
  Loop:Integer;
begin
  if oldMc='' then Exit;
  if SameText(oldMc,NewMc)=True then Exit;

  if cdsRight.Active=False then cdsRight.Open;
  cdsRight.Filtered := False;
  cdsRight.Filter := '姓名='+addYH(oldMc);
  cdsRight.Filtered := True;

  if cdsRight.RecordCount=0 then begin
    FreshDataRight(NewMc);
    Exit;
  end;
  Loop := 0;
  cdsRight.First;
  while not cdsRight.Eof do begin
    inc(Loop);
    if Loop>1000 then Break;
    SampleData(cdsRight,'姓名',NewMc);
    if cdsRight.State in [dsInsert,dsEdit] then cdsRight.Post;
  end;

  cdsRight.Filtered := False;
  cdsRight.Filter := '姓名='+addYH(NewMc);
  cdsRight.Filtered := True;

end;

procedure TFrmUserMng.DelDataRight(sXM:string);    //根据姓名删除数据权限
begin
  if sXM='' then Exit;
  if cdsRight.Active=False then cdsRight.Open;
  cdsRight.Filtered := False;
  cdsRight.Filter := '姓名='+addYH(sXM);
  cdsRight.Filtered := True;

  cdsRight.First;
  while not cdsRight.Eof do cdsRight.Delete;
  cdsRight.First;

end;


Procedure TFrmUserMng.FreshMnuChk; //刷新菜单的数据
Var
  Data: PData2;
  Node: PVirtualNode;
  Mnu, SBh: String;
  Chk, OldModi, OldFModiMnu: Boolean;
Begin
  Screen.Cursor := crHourGlass;
  OldModi := Modi;
  OldFModiMnu := FModiMnu;
  Mnu := Trim(QryUser.FieldByName('菜单权限').AsString);
  If Mnu <> '' Then
    Mnu := UpperCase(DeCode(Mnu));
  Vst2.BeginUpdate;
  Node := Vst2.GetFirst;
  While Assigned(Node) Do Begin
    If Node.ChildCount = 0 Then Begin
      Data := Vst2.GetNodeData(Node);
      sBh := ';' + UpperCase(Trim(Data.MnuBH)) + ';';
      Chk := (Pos('ALLMENU', Mnu) > 0) Or (Pos(SBh, Mnu) > 0);
      If Chk Then
        Node.CheckState := csCheckedNormal
      Else
        Node.CheckState := csUncheckedNormal;
    End;
    Node := Vst2.GetNext(Node);
  End;
  Vst2.EndUpdate;
  FModiMnu := OldFModiMnu;
  Modi := OldModi;
  Screen.Cursor := crDefault;
End;

procedure TFrmUserMng.FreshSPMans;  //刷新审批人员
var
  Mark:TBookmark;
begin
  if QryUser.Active=False then QryUser.Open;
  Mark := QryUser.GetBookmark;
  QryUser.First;

  TcxMRUEditProperties(ViewLv1.Properties).LookupItems.Clear;
  with TcxMRUEditProperties(ViewLv1.Properties).LookupItems do begin
    Add('[主管]');
    Add('[总经理]');
    Add('[财务主管]');
    Add('[发票业务员]');
    Add('[订单业务员]');
    Add('[订单业务主管]');
    Add('[订单操作员]');
    Add('[订单跟单人员]');
  end;
  while not QryUser.Eof do begin
    With TcxMRUEditProperties(ViewLv1.Properties).LookupItems do begin
      Add(GetSS(QryUser,'姓名'));
    end;
    QryUser.Next;
  end;
  if QryUser.BookmarkValid(Mark) and (QryUser.IsEmpty=False) then
    QryUser.GotoBookmark(Mark)
  else
    QryUser.First;

  TcxMRUEditProperties(ViewLv2.Properties).LookupItems.Assign(TcxMRUEditProperties(ViewLv1.Properties).LookupItems);
  TcxMRUEditProperties(ViewLv3.Properties).LookupItems.Assign(TcxMRUEditProperties(ViewLv1.Properties).LookupItems);
  TcxMRUEditProperties(ViewLv4.Properties).LookupItems.Assign(TcxMRUEditProperties(ViewLv1.Properties).LookupItems);
  TcxMRUEditProperties(ViewLv5.Properties).LookupItems.Assign(TcxMRUEditProperties(ViewLv1.Properties).LookupItems);
    
end;

Procedure TFrmUserMng.SaveMnuData; //保存菜单的数据
Var
  Data: PData2;
  Node: PVirtualNode;
  Mnu: String;
Begin
  If Not QryUser.Active Then
    Exit;
  Node := Vst2.GetFirst;
  Mnu := '';
  While Assigned(Node) Do Begin
    If (Node.ChildCount = 0) And (Node.CheckState = csCheckedNormal) Then Begin
      Data := Vst2.GetNodeData(Node);
      Mnu := Mnu + ';' + Data.MnuBH + ';';
    End;
    Node := Vst2.GetNext(Node);
  End;
  Mnu := EnCode(Mnu);
  QryUser.Edit;
  QryUser.FieldByName('菜单权限').AsString := Mnu;
  FModiMnu := False;
End;

Procedure TFrmUserMng.SaveData; //保存数据
Begin
  If FModiMnu Then
    SaveMnuData; //保存菜单的数据
  If QryBm.State In [dsInsert, dsEdit] Then
    QryBm.Post;
  If QryUser.State In [dsInsert, dsEdit] Then
    QryUser.Post;
  if cdsRight.State in [dsInsert,dsEdit] then cdsRight.Post;
  if cdsExRule.State in [dsInsert,dsEdit] then cdsExRule.Post;
  Try
    SvData.Adoc.BeginTrans;
    If FModiBm Then
      QryBm.UpdateBatch();
    If FModiUser Then begin
      QryUser.UpdateBatch();
      cdsRight.UpdateBatch();
    end;
    cdsExRule.UpdateBatch();
    SvData.Adoc.CommitTrans;
    Modi := False;
  Except
    SvData.Adoc.RollbackTrans;
    If SaveAgain(QryBm) And SaveAgain(QryUser) and
       SaveAgain(cdsRight) and SaveAgain(cdsExRule) Then Begin
      Modi := False;
    End
    Else Begin
      ShowMessage('不能保存数据,请检查或重试!');
    End;
  End;
End;

Procedure TFrmUserMng.SetModi(Const Value: Boolean);
Begin
  If FModi = Value Then
    Exit;
  FModi := Value;
  SaveBtn.Enabled := FModi;
  If FModi = False Then Begin
    FModiBm := False;
    FModiUser := False;
    FModiMnu := False;
  End;
End;

procedure TFrmUserMng.SetFldRightBtnClick(Sender: TObject);
begin
  SetManTypeRights;  //设置人员类型的权限
end;

Procedure TFrmUserMng.SetColor(PObj: TObJect; CanModi: Boolean);
Var
  i: Integer;
  aColor: TColor;
  Pnl: TAutoPanel;
Begin
  If CanModi Then
    aColor := ClWhite
  Else
    aColor := ClBtnFace;
  If PObj Is TAutoPanel Then Begin
    Pnl := PObj As TAutoPanel;
    For i := 0 To Pnl.ComponentCount - 1 Do Begin
      If Pnl.Components[i] Is TcxDBTextEdit Then Begin
        (Pnl.Components[i] As TcxDBTextEdit).Style.Color := aColor;
        (Pnl.Components[i] As TcxDBTextEdit).Properties.ReadOnly := Not CanModi;
      End;
      If Pnl.Components[i] Is TcxDBComboBox Then Begin
        (Pnl.Components[i] As TcxDBComboBox).Enabled := CanModi;
      End;
    End;
  End;
  If PObj Is TcxDBTextEdit Then Begin
    (PObj As TcxDBTextEdit).Style.Color := aColor;
    (PObj As TcxDBTextEdit).Properties.ReadOnly := Not CanModi;
  End;
  If PObj Is TcxDBComboBox Then Begin
    (PObj As TcxDBComboBox).Enabled := CanModi;
  End;
End;

Function TFrmUserMng.TranCaption(aCap: String): String;
Var
  ac: String;
  at1: Integer;
Begin
  aC := Trim(aCap);
  at1 := Pos('(', aC);
  If at1 > 0 Then
    ac := Copy(ac, 1, at1 - 1);
  ac:=StringReplace(ac,'&','',[rfReplaceAll]);
  Result := Trim(aC);
End;


procedure TFrmUserMng.cxSplitter1Moved(Sender: TObject);
begin
  ReSizeGrpBox;
end;

Procedure TFrmUserMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If Formstyle = FsMdiChild Then
    Action := CaFree;
End;

Procedure TFrmUserMng.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改!您想保存数据吗?', MtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveData;
      MrCancel: CanClose := True;
    End;
  End;
  If CanClose Then Begin
    If QryBm.Active Then
      QryBm.Close;
    If QryUser.Active Then
      QryUser.Close;
  End;
End;

procedure TFrmUserMng.FormCreate(Sender: TObject);
begin
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmUserMng.FormDestroy(Sender: TObject);
begin
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmUserMng.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    CopyTo(cdsRight.SQL.Text);
    ShowMessage(cdsRight.SQL.Text);
  end;
end;

procedure TFrmUserMng.FormResize(Sender: TObject);
begin
  ReSizeGrpBox;
end;

Function TFrmUserMng.FindNode(Mc: String; aLevel: Integer = 0): PVirtualNode;
Var
  Data: PData;
  Level: Integer;
  Node: PVirtualNode;
Begin
  Result := Nil;
  Node := Vst.GetFirst;
  While Assigned(Node) Do Begin
    Data := Vst.GetNodeData(Node);
    Level := Vst.GetNodeLevel(Node);
    If (Level = aLevel) And (Trim(Data.Mc) = Trim(Mc)) Then Begin
      Result := Node;
      Break;
    End;
    Node := Vst.GetNext(Node);
  End;
End;

Procedure TFrmUserMng.AddUser(BmBh, BmMc, Yhbh, YhMc, sZT: String; aMng: Boolean);
Var
  Data: PData;
  Level: Integer;
  Pd, Node: PVirtualNode;
Begin
  If (Trim(YHMc) = '') Or (Trim(BMMc) = '') Then
    Exit;
  Try
    Vst.BeginUpdate;
    Pd := Nil;
    Node := Vst.GetFirst;
    While Assigned(Node) Do Begin
      Data := Vst.GetNodeData(Node);
      Level := Vst.GetNodeLevel(Node);
      If (Level = 0) And (Trim(Data.Mc) = Trim(BmMc)) Then Begin
        Pd := Node;
        Break;
      End;
      Node := Vst.GetNext(Node);
    End;
    If Not Assigned(Pd) Then Begin
      Pd := Vst.AddChild(Nil);
      Data := Vst.GetNodeData(Pd);
      Data.Mc := Trim(BMmc);
      Data.BH := Trim(BmBH);
    End;
    Node := Vst.AddChild(Pd);
    Data := Vst.GetNodeData(Node);
    Data.BH  := YhBh;
    Data.Mc  := YhMc;
    Data.Mng := aMng;
    Data.ZT  := sZT;
  Finally
    Vst.EndUpdate;
  End;
End;

procedure TFrmUserMng.FreshTblJEFields;    //刷新实体表的金额字段
var
  sTbl,sFld:string;
  Qry:TADOQuery;
  dType:Integer;
  sItems:TStrings;
begin
  if cdsExRule.Active=False then Exit;
  sTbl:=GetSS(cdsExRule,'实体表名');
  if sTbl='' then Exit;
  if sTbl=FLastTbl then Exit;
  FLastTbl := sTbl;
  if TblExist(sTbl)=False then Exit;
  sItems := TcxComboBoxProperties(ViewJeFld.Properties).Items;
  sItems.Clear;
  Qry:=CreateAdoQ();
  try
    sItems.BeginUpdate;
    Qry.SQL.Text := 'sp_columns '+addYH(sTbl);
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sFld := GetSS(Qry,'COLUMN_NAME');
      dType := GetII(Qry,'DATA_TYPE');
      if dType in [3,6] then begin   //[money,float]
        sItems.Add(sFld);
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    sItems.EndUpdate;
    Qry.Free;
  end;
end;

Procedure TFrmUserMng.FreshTree;
Var
  Qry1, Qry2: TAdoQuery;
  Bmbh, BmMc, YhBh, YhMc, sZT: String;
  Data: PData;
  Node: PVirtualNode;
  aMng: Boolean;
  LastBM:string;
Begin
  LastBM := GetVstLastBM;  //获取人员树的最后部门
  Qry1 := TAdoQuery.Create(Self);
  Qry2 := TAdoQuery.Create(Self);
  Qry1.Connection := SvData.Adoc;
  Qry2.Connection := SvData.Adoc;
  Qry1.SQL.Text := 'Select 部门编号,部门名称 From 部门表';
  Qry1.SQL.Add('Order By 部门编号,部门名称');
  Qry2.SQL.Text := 'Select 部门编号,部门名称,编号,姓名,管理员,状态 From 用户表';
  if ChkAll.Checked=False then begin
    Qry2.SQL.Add('Where ISNULL(状态,SPACE(0))<>'+ADDYH('已离职') );
  end;
  Qry2.SQL.Add('Order By 部门名称,姓名');
  Try
    Vst.NodeDataSize := SizeOf(TData);
    Vst.BeginUpdate;
    Vst.Clear;
    Qry1.Open;
    Qry2.Open;
    Qry1.First;
    While Not Qry1.Eof Do Begin
      Bmbh := Trim(Qry1.FieldByName('部门编号').AsString);
      BmMc := Trim(Qry1.FieldByName('部门名称').AsString);
      Node := Vst.AddChild(Nil);
      Data := Vst.GetNodeData(Node);
      Data.Mc := BmMc;
      Data.BH := BmBh;
      Data.ZT := '';
      Qry1.Next;
    End;
    Qry1.Close;
    Qry2.First;
    While Not Qry2.Eof Do Begin
      Bmbh := Trim(Qry2.FieldByName('部门编号').AsString);
      BmMc := Trim(Qry2.FieldByName('部门名称').AsString);
      Yhbh := Trim(Qry2.FieldByName('编号').AsString);
      YhMc := Trim(Qry2.FieldByName('姓名').AsString);
      aMng := Qry2.FieldByName('管理员').AsBoolean;
      sZT  := Trim(Qry2.FieldByName('状态').AsString);
      AddUser(BmBh, BmMc, YhBh, YhMc, sZT, aMng);
      Qry2.Next;
    End;
    Qry2.Close;
  Finally
    Vst.EndUpdate;
    Qry1.Free;
    Qry2.Free;
  End;
  if LastBM<>'' then begin
    Node := Vst.FindNodeByPath(LastBM);
    if Assigned(Node) then begin
      Vst.FocusedNode    := Node;
      Vst.Selected[Node] := True;
      Vst.Expanded[Node] := True;
    end;
  end;
End;

Procedure TFrmUserMng.VstGetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Var
  Level: Integer;
  Data: PData;
Begin
  If Not Assigned(Node) Then
    Exit;
  Level := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  Case Level Of
    0:
      If Node <> Vst.FocusedNode Then Begin
        If Data.Mng Then
          ImageIndex := 5
        Else
          ImageIndex := 0;
      End
      Else Begin
        If Data.Mng Then
          ImageIndex := 6
        Else
          ImageIndex := 1;
      End;
    1:
      If Node <> Vst.FocusedNode Then Begin
        If Data.Mng Then
          ImageIndex := 5
        Else
          ImageIndex := 2;
      End
      Else Begin
        If Data.Mng Then
          ImageIndex := 6
        Else
          ImageIndex := 3;
      End;
  End;
End;

Procedure TFrmUserMng.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Data: PData;
Begin
  If Not Assigned(Node) Then
    Exit;
  Data := Vst.GetNodeData(Node);
  if SameText(Data.ZT,'已离职')=True then Begin
   CellText := Format('%s (%s)',[Data.Mc,Data.ZT]);
  End else begin
   CellText := Data.Mc;
  end;
End;

Procedure TFrmUserMng.OpenTimerTimer(Sender: TObject);
Var
  Node: PVirtualNode;
  Idx:Integer;
Begin
  OpenTimer.Enabled := False;
  ViewSP.LoadGridSet();
  FreshComboBox(BmBox, '部门表', '部门名称');
  FreshComboBox(FacBox,'F_车间员工表','工厂');
  ManTypeBox.Properties.Items.Clear;
  For Idx:=Low(ManTypes) to High(ManTypes) do begin
    ManTypeBox.Properties.Items.Add(ManTypes[Idx]);
  end;
  FreshTree;
  CreateMenuTree(MainMenu);
  QryBm.Open;
  QryUser.Open;
  cdsRight.Open;
  cdsExRule.Open;
  FreshSPMans;  //刷新审批人员
  Node := Vst.GetFirst;
  If Assigned(Node) Then Begin
    Vst.Selected[Node] := True;
    Vst.FocusedNode := Node;
    If Vst.CanFocus Then
      Vst.SetFocus;
  End;
  If Vst.RootNodeCount = 0 Then Begin
    AddBmBtn.Enabled := True;
    DelBmBtn.Enabled := False;
    AddYhBtn.Enabled := False;
    DelYhBtn.Enabled := False;
  End;
  Modi := False;
End;

Procedure TFrmUserMng.VstGetCursor(Sender: TBaseVirtualTree;
  Var Cursor: TCursor);
Begin
  CurSor := crHandPoint;
End;

Procedure TFrmUserMng.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmUserMng.FormShow(Sender: TObject);
Begin
  DxPage.ActivePageIndex := 0;
  FreshComboBox(GsBox.Properties.Items,'公司名称','简称');
  FreshComboBox(LeaderBox.Properties.Items,'用户表','姓名');
  ReSizeGrpBox;
End;

Procedure TFrmUserMng.Vst2GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Data: PData2;
Begin
  If Not Assigned(Node) Then
    Exit;
  Data := Vst2.GetNodeData(Node);
  Case Column Of
    0: CellText := Data.MnuMc;
    1: CellText := Data.MnuHint;
  End;
End;

Procedure TFrmUserMng.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
  Mc: String;
  Find: Boolean;
Begin
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  dxTab1.Enabled := Lv = 0;
  dxTab2.Enabled := Lv = 1;
  dxTab3.Enabled := Lv = 1;
  DelBmBtn.Enabled := Lv = 0;
  DelYhBtn.Enabled := Lv = 1;
  AddYhBtn.Enabled := True;
  Data := Vst.GetNodeData(Node);
  Mc := Trim(Data.Mc);
  If FModiMnu Then
    SaveMnuData;
  If Lv = 0 Then Begin
    DxPage.ActivePageIndex := 0;
    Find := QryBm.Locate('部门名称', Mc, [loCaseInsensitive]);
  End
  Else Begin
    If FModiMnu Then
      SaveMnuData; //保存菜单的数据
    If Not (OldIdx In [1, 2]) Then
      OldIdx := 1;
    DxPage.ActivePageIndex := OldIdx;
    FBusy := True; //系统正忙
    Find := QryUser.Locate('姓名', Mc, [loCaseInsensitive]);
    FBusy := False; //系统正忙
    If Find Then begin
      FreshMnuChk;
      EditManGrp.Caption := '用户 ['+Mc+'] 的数据权限范围';
    end;
    FreshDataRight(MC);  //刷新姓名的数据权限
  End;
  SetColor(AutoPanel4, (Lv = 0) And Find);
  SetColor(AutoPanel5, (Lv = 1) And Find);
End;

Procedure TFrmUserMng.QryBmAfterEdit(DataSet: TDataSet);
Begin
  FModiBm := True;
  Modi := True;
End;

Procedure TFrmUserMng.QryUserAfterEdit(DataSet: TDataSet);
Begin
  FModiUser := True;
  Modi := True;
End;

procedure TFrmUserMng.QryUserAfterPost(DataSet: TDataSet);
var
  XM:string;
begin
  XM:=GetSS(DataSet,'姓名');
  if (XM<>'') and (LeaderBox.Properties.Items.IndexOf(XM)=-1) then begin
    LeaderBox.Properties.Items.Add(XM);
  end;
end;

procedure TFrmUserMng.View1CanQSPropertiesEditValueChanged(Sender: TObject);
var
  Qry:TADOQuery;
  MTbl:string;
begin
  if TcxCheckBox(Sender).Checked then begin
    //自动增加"审批状态"列
    MTbl := GetSS(cdsRight,'主表表名');
    Qry := TAdoQuery.Create(Nil);
    Try
      Qry.Connection := SvData.Adoc;
      Qry.SQL.Add('if not exists (select name from dbo.syscolumns where ');
      Qry.SQL.Add(' name='+addYH('签审状态'));
      Qry.SQL.Add(' and Id in (Select id from dbo.sysobjects where name='+ADDYH(MTbl)+')) begin ');
      Qry.SQL.Add(' Alter Table '+ MTbl );
      Qry.SQL.Add('  add 签审状态 varchar(50) null ');
      Qry.SQL.Add('end; ');
      Try
        Qry.ExecSQL;
      except
        Copyto(Qry.SQL.text);
        ShowAdocError();
      end;
    finally
      Qry.Free;
    end;
  end;            
end;

procedure TFrmUserMng.View1EdtMansPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sFld,sXM,sDefa,nDefa:String;
begin  //编辑对象
  sFld := '编辑对象';
  sXM := GetSS(cdsRight,'姓名');
  sDefa := GetSS(cdsRight,sFld);
  if sDefa='' then sDefa:=';'+FMc+';';
  nDefa:=GetMultiUser(sDefa);
  If nDefa<>sDefa then begin
    if Pos(';'+sXM+';',nDefa)=0 then
      nDefa:=';'+sXM+nDefa;
    SampleData(cdsRight,sFld,nDefa);
    if cdsRight.State in [dsInsert,dsEdit] then cdsRight.Post;
    SaveDataSet(cdsRight);  //保存数据
  end;
end;

procedure TFrmUserMng.View1ReadMansPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sTbl,sFld,sXM,sDefa,nDefa,sAdv:String;
begin  //查看对象
  sFld  := '查看对象';
  sTbl  := GetSS(cdsRight,'主表表名');
  sXM   := GetSS(cdsRight,'姓名');
  sDefa := GetSS(cdsRight,sFld);
  if sDefa='' then sDefa:=';'+FMc+';';
  sAdv:='';
  if SameText(sTbl,'采购加工合同')=True then begin
    sAdv := '面料;辅料;填充料;成品;贸易';
  end;
  nDefa:=GetMultiUser(sDefa,sAdv);
  If nDefa<>sDefa then begin
    if Pos(';'+sXM+';',nDefa)=0 then
      nDefa:=';'+sXM+nDefa;
    SampleData(cdsRight,sFld,nDefa);
    if cdsRight.State in [dsInsert,dsEdit] then cdsRight.Post;
    SaveDataSet(cdsRight);  //保存数据
  end;
end;

procedure TFrmUserMng.ViewBllNamePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sName:string;
begin
  sName := SelTbl('sys.objects','name','','',
      'SELECT name,type,type_desc,modify_date FROM sys.objects WHERE type in (N''U'') ',False,True);
  if sName<>'' then begin
    SampleData(cdsExRule,'单据表名',sName);
    if cdsExRule.State in [dsInsert,dsEdit] then cdsExRule.Post;
  end;
end;

procedure TFrmUserMng.ViewBllNamePropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BllName:string;
begin
  BllName:= VariantAsString(DisplayValue);
  if BllName='' then Exit;
  if TblExist(BllName)=False then begin
    ErrorText := Format('表对象[%s]不存在，请检查!',[BllName]);
    Error := True;
    Exit;
  end;
  SampleData(cdsExRule,'单据名称',BllName);
end;

procedure TFrmUserMng.ViewLv1PropertiesButtonClick(Sender: TObject);
var
  stTB:string;  //实体表名
begin
  stTB:=GetSS(cdsExRule,'实体表名');
  if stTB='' then begin
    MessageConfirmation('当前审批规则没有配置实体表名，请先选择一个实体表！');
    stTB:=SelTbl('sysobjects','name','(xTYPE=''U'' OR xTYPE=''V'') and not name like ''%明细%'' ','','name,xtype,crdate,userstat,id');
    if stTB>'' then begin
      SampleData(cdsExRule,'实体表名',stTB);
    end;
  end;

  SelQSMan(cdsExRule,'一级签审',stTB);
end;

procedure TFrmUserMng.ViewLv2PropertiesButtonClick(Sender: TObject);
var
  stTB:string;  //实体表名
begin
  stTB:=GetSS(cdsExRule,'实体表名');
  if stTB='' then begin
    MessageConfirmation('当前审批规则没有配置实体表名，请先选择一个实体表！');
    stTB:=SelTbl('sysobjects','name','(xTYPE=''U'' OR xTYPE=''V'') and not name like ''%明细%'' ','','name,xtype,crdate,userstat,id');
    if stTB>'' then begin
      SampleData(cdsExRule,'实体表名',stTB);
    end;
  end;

  SelQSMan(cdsExRule,'二级签审',stTB);
end;

procedure TFrmUserMng.ViewLv3PropertiesButtonClick(Sender: TObject);
var
  stTB:string;  //实体表名
begin
  stTB:=GetSS(cdsExRule,'实体表名');
  if stTB='' then begin
    MessageConfirmation('当前审批规则没有配置实体表名，请先选择一个实体表！');
    stTB:=SelTbl('sysobjects','name','(xTYPE=''U'' OR xTYPE=''V'') and not name like ''%明细%'' ','','name,xtype,crdate,userstat,id');
    if stTB>'' then begin
      SampleData(cdsExRule,'实体表名',stTB);
    end;
  end;

  SelQSMan(cdsExRule,'三级签审',stTB);
end;

procedure TFrmUserMng.ViewLv4PropertiesButtonClick(Sender: TObject);
var
  stTB:string;  //实体表名
begin
  stTB:=GetSS(cdsExRule,'实体表名');
  if stTB='' then begin
    MessageConfirmation('当前审批规则没有配置实体表名，请先选择一个实体表！');
    stTB:=SelTbl('sysobjects','name','(xTYPE=''U'' OR xTYPE=''V'') and not name like ''%明细%'' ','','name,xtype,crdate,userstat,id');
    if stTB>'' then begin
      SampleData(cdsExRule,'实体表名',stTB);
    end;
  end;

  SelQSMan(cdsExRule,'四级签审',stTB);
end;

procedure TFrmUserMng.ViewLv5PropertiesButtonClick(Sender: TObject);
var
  stTB:string;  //实体表名
begin
  stTB:=GetSS(cdsExRule,'实体表名');
  if stTB='' then begin
    MessageConfirmation('当前审批规则没有配置实体表名，请先选择一个实体表！');
    stTB:=SelTbl('sysobjects','name','(xTYPE=''U'' OR xTYPE=''V'') and not name like ''%明细%'' ','','name,xtype,crdate,userstat,id');
    if stTB>'' then begin
      SampleData(cdsExRule,'实体表名',stTB);
    end;
  end;
  SelQSMan(cdsExRule,'五级签审',stTB);
end;

procedure TFrmUserMng.ViewSPCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  ViewBllName.Options.Editing := not ViewBllName.Options.Editing;
end;

procedure TFrmUserMng.ViewSPColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  ViewSP.SaveGridSet();
end;

procedure TFrmUserMng.ViewSPFocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  FreshTblJEFields;    //刷新实体表的金额字段
end;

procedure TFrmUserMng.ViewSPFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  FreshTblJEFields;    //刷新实体表的金额字段
end;

procedure TFrmUserMng.ViewSPMXSJYPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sSource:string;
begin
  sSource := SelTbl('sysobjects','name','(xTYPE=''U'' OR xTYPE=''V'') and name like ''%明细%'' ','','name,xtype,crdate,userstat,id');
  if sSource='' then Exit;
  SampleData(cdsExRule,'明细数据源',sSource);
end;

Procedure TFrmUserMng.Vst2Checked(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Begin
  If Not Assigned(Node) Then Exit;
  FModiMnu := True;
  Modi := True;
End;

Procedure TFrmUserMng.QryBmAfterOpen(DataSet: TDataSet);
Begin
  Modi := False;
End;

Procedure TFrmUserMng.AddBmBtnClick(Sender: TObject);
Var
  NewBH, NewMc: String;
  Node: PVirtualNode;
  Data: PData;
Begin
  NewBH := GetNextMaxNo('部门表', '部门编号', '', 2);
  NewMc := '新部门名称';
  If QryBm.Locate('部门名称', NewMc, []) Then Begin
    Node := FindNode(NewMc, 0);
    If Assigned(Node) Then Begin
      Vst.Selected[Node] := True;
      Vst.FocusedNode := Node;
      If Vst.CanFocus Then
        Vst.SetFocus;
    End;
    Exit;
  End;
  QryBm.Append;
  QryBm.Edit;
  QryBm.FieldByName('部门编号').AsString := NewBh;
  QryBm.FieldByName('部门名称').AsString := NewMc;
  QryBm.Post;
  Vst.BeginUpdate;
  Node := Vst.AddChild(Nil);
  Data := Vst.GetNodeData(Node);
  Data.Mc := NewMc;
  Data.BH := NewBh;
  Vst.Selected[Node] := True;
  Vst.FocusedNode := Node;
  If Vst.CanFocus Then
    Vst.SetFocus;
  Vst.EndUpdate;
End;

procedure TFrmUserMng.DBEdit2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  Data: PData;
  BmMc, OldMc: String;
  Mark: TBookMark;
  Node: PVirtualNode;
Begin
  Node := FindNode(FMc);
  If Not Assigned(Node) Then
    Exit;
  BmMc := varasType(DisplayValue,varstring);
  SampleData(QryBm,'部门名称',BmMc);

  Vst.BeginUpdate;
  Data := Vst.GetNodeData(Node);
  OldMc := Trim(Data.Mc);
  Data.Mc := BmMc;
  Vst.EndUpdate;
  Mark := QryUser.GetBookmark;
  QryUser.First;
  While Not QryUser.Eof Do Begin
    If Trim(QryUser.FieldByName('部门名称').AsString) = OldMc Then Begin
      QryUser.Edit;
      QryUser.FieldByName('部门名称').AsString := BmMc;
    End;
    QryUser.Next;
  End;
  If QryUSer.BookmarkValid(Mark) And (QryUser.RecordCount > 0) Then
    QryUser.GotoBookmark(Mark)
  Else
    QryUser.First;

end;

Procedure TFrmUserMng.SaveBtnClick(Sender: TObject);
Begin
  SaveData;
End;

Procedure TFrmUserMng.QryUserBeforePost(DataSet: TDataSet);
Var
  BmBh, BmMc: String;
  IsMan: Boolean;
Begin
  BmMc := QryUser.FieldByName('部门名称').AsString;
  If QryBm.Locate('部门名称', BmMc, [loCaseInsensitive]) Then Begin
    BmBh := Trim(QryBm.FieldByName('部门编号').AsString);
    If Trim(QryUser.FieldByName('部门编号').AsString) <> BmBH Then Begin
      QryUser.Edit;
      QryUser.FieldByName('部门编号').AsString := BmBh;
    End;
  End;
  IsMan := ManBox.ItemIndex = 0; //是否是男性
  If QryUser.FieldByName('性别').AsBoolean <> IsMan Then Begin
    QryUser.Edit;
    QryUser.FieldByName('性别').AsBoolean := IsMan;
  End;
  IsMan := MngBox.ItemIndex = 0; //是否是系统管理员
  If QryUser.FieldByName('管理员').AsBoolean <> IsMan Then Begin
    QryUser.Edit;
    QryUser.FieldByName('管理员').AsBoolean := IsMan;
  End;
  SampleData(QryUser,'更新时间',Now,True);
  {  If QryUser.FieldByName('管理员').AsBoolean Then Begin
      QryUser.Edit;
      QryUser.FieldByName('菜单权限').AsString := EnCode('ALLMENU');
    End;  }
End;

Procedure TFrmUserMng.ManBoxChange(Sender: TObject);
Begin
  QryUser.Edit;
  QryUser.FieldByName('性别').AsBoolean := ManBox.ItemIndex = 0;
End;

Procedure TFrmUserMng.MngBoxChange(Sender: TObject);
Var
  Lv: Integer;
  Node: PVirtualNode;
  Data: PData;
Begin
  QryUser.Edit;
  QryUser.FieldByName('管理员').AsBoolean := MngBox.ItemIndex = 0;
  Node := FindNode(FMc, 1);
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  If Lv = 0 Then
    Exit;
  Vst.BeginUpdate;
  Data := Vst.GetNodeData(Node);
  Data.Mng := MngBox.ItemIndex = 0;
  Vst.EndUpdate;
End;

Procedure TFrmUserMng.DelBMBtnClick(Sender: TObject);
Var
  Lv: Integer;
  Node: PVirtualNode;
  Data: PData;
Begin
  Node := Vst.FocusedNode;
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  If Lv <> 0 Then
    Exit;
  If Node.ChildCount > 0 Then Begin
    ShowMessage('该部门[' + Data.Mc + ']存在用户,不能删除!');
    Exit;
  End;
  If MessageDlg('您确实想删除部门[' + Data.Mc + ']吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  Vst.BeginUpdate;
  Vst.DeleteNode(Node);
  QryBm.Delete;
  FModiBm := True;
  Modi := True;
  Vst.EndUpdate;
End;

Procedure TFrmUserMng.QryUserAfterScroll(DataSet: TDataSet);
Var
  IsMan, IsMng: Boolean;
  Gw, Btn: String;
Begin
  IsMan := QryUser.FieldByName('性别').AsBoolean; //是否是男性
  IsMng := QryUser.FieldByName('管理员').AsBoolean; //是否是系统管理员
  Gw := Trim(QryUser.FieldByName('岗位').AsString);
  If IsMan Then
    ManBox.ItemIndex := 0
  Else
    ManBox.ItemIndex := 1;
  If IsMng Then
    MngBox.ItemIndex := 0
  Else
    MngBox.ItemIndex := 1;
  GwBox.Text := GetGwCnName(Gw); //返回岗位字符串的中文名称
  Btn := Trim(QryUser.FieldByName('按钮权限').AsString);
  If Btn <> '' Then Btn := DeCode(Btn);
  BtnBox.Text := Btn; //返回按钮权限的中文名称

  //  FreshMnuChk;    //刷新菜单的数据

End;

procedure TFrmUserMng.NameBoxEnter(Sender: TObject);
begin
  FMc := Trim(QryUser.FieldByName('姓名').AsString);
end;

procedure TFrmUserMng.NameBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  NewMc: String;
  Lv: Integer;
  Node: PVirtualNode;
  Data: PData;
Begin
  NewMc := VarToStrDef(DisplayValue,'');
  If NewMc = '' Then Begin
    ErrorText := '姓名不能为空';
    Error := True;
    Exit;
  End;
  SampleData(QryUser,'姓名',NewMc);
  Node := FindNode(FMc, 1);
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  If Lv = 0 Then
    Exit;
  Vst.BeginUpdate;
  Data := Vst.GetNodeData(Node);
  Data.Mc := NewMc;
  Vst.EndUpdate;
  //--------------------------
  MsgPnl.ShowPnlCenter;
  Self.Paint;
  try
    ChangeUserName(FMc,NewMc);   //  变更业务员名称
    if cdsRight.Active then cdsRight.Close;
    cdsRight.Open;
    ChangeDataRight(FMc,NewMc);  //刷新姓名的数据权限
  finally
    MsgPnl.HidePnl;
  end;

end;

Procedure TFrmUserMng.AddYhBtnClick(Sender: TObject);
Var
  Lv: Integer;
  Data: PData;
  Pd, Node: PVirtualNode;
  NewBh, NewMc, BmBh, BmMc: String;
Begin
  Pd := Vst.FocusedNode;
  If Not Assigned(Pd) Then
    Pd := Vst.GetFirst;
  If Not Assigned(Pd) Then Begin
    ShowMessage('要增加用户,必须先增加部门!');
    Exit;
  End;
  Lv := Vst.GetNodeLevel(Pd);
  While Lv > 0 Do Begin
    Pd := Pd.Parent;
    If Not Assigned(Pd) Then
      Break;
    Lv := Vst.GetNodeLevel(Pd);
  End;
  If Not Assigned(Pd) Then Begin
    ShowMessage('找不到一级目录!');
    Exit;
  End;
  Vst.Expanded[Pd] := True;
  Data := Vst.GetNodeData(Pd);
  BmMc := Data.Mc;
  BmBh := Data.BH;
  NewBh := GetNextMaxNo('用户表', '编号', '', 4);
  NewMc := '新用户';
  QryUser.Append;
  QryUser.FieldByName('编号').AsString := NewBh;
  QryUser.FieldByName('姓名').AsString := NewMc;
  QryUser.FieldByName('部门编号').AsString := BmBh;
  QryUser.FieldByName('部门名称').AsString := BmMc;
  QryUser.Post;
  Vst.BeginUpdate;
  Node := Vst.AddChild(Pd);
  Data := Vst.GetNodeData(Node);
  Data.Mc := NewMc;
  Data.BH := NewBh;
  Vst.Selected[Node] := True;
  If Vst.CanFocus Then
    Vst.SetFocus;
  Vst.EndUpdate;
End;

Procedure TFrmUserMng.DelYhBtnClick(Sender: TObject);
Var
  Lv: Integer;
  Node: PVirtualNode;
  Data: PData;
Begin
  Node := Vst.FocusedNode;
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  If Lv = 0 Then
    Exit;
  If MessageDlg('您确实想删除用户[' + Data.Mc + ']吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  Vst.BeginUpdate;
  try
    DelDataRight(Data.Mc);    //根据姓名删除数据权限
    QryUser.Delete;
    Vst.DeleteNode(Node);
    FModiUser := True;
    Modi := True;
  finally
    Vst.EndUpdate;
  end;
End;

Procedure TFrmUserMng.DBEdit1Enter(Sender: TObject);
Begin
  FMc := Trim(QryBm.FieldByName('部门名称').AsString);
End;

procedure TFrmUserMng.DBEdit1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  Data: PData;
  BmBh, OldBH: String;
  Mark: TBookMark;
  Node: PVirtualNode;
Begin
  Node := FindNode(FMc);
  If Not Assigned(Node) Then
    Exit;
  BmBh := varasType(DisplayValue,varstring);
  SampleData(QryBm,'部门编号',BmBh);
  Vst.BeginUpdate;
  Data := Vst.GetNodeData(Node);
  OldBh := Trim(Data.BH);
  Data.BH := BmBh;
  Vst.EndUpdate;
  Mark := QryUser.GetBookmark;
  QryUser.First;
  While Not QryUser.Eof Do Begin
    If Trim(QryUser.FieldByName('部门编号').AsString) = OldBh Then Begin
      QryUser.Edit;
      QryUser.FieldByName('部门编号').AsString := BmBH;
    End;
    QryUser.Next;
  End;
  If QryUSer.BookmarkValid(Mark) And (QryUser.RecordCount > 0) Then
    QryUser.GotoBookmark(Mark)
  Else
    QryUser.First;
end;

Procedure TFrmUserMng.DBEdit2Enter(Sender: TObject);
Begin
  FMc := Trim(QryBm.FieldByName('部门名称').AsString);
End;

Procedure TFrmUserMng.BhBoxEnter(Sender: TObject);
Begin
  FMc := Trim(QryUser.FieldByName('姓名').AsString);
End;

procedure TFrmUserMng.BhBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  NewBh: String;
  Lv: Integer;
  Node: PVirtualNode;
  Data: PData;
Begin
  NewBh := varasType(DisplayValue,varstring);
  If NewBh = '' Then Begin
    QryUser.Cancel;
    ShowMessage('编号不能为空');
    Exit;
  End;
  SampleData(QryUser,'编号',NewBh);
  Node := FindNode(FMc);
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  If Lv = 0 Then
    Exit;
  Vst.BeginUpdate;
  Data := Vst.GetNodeData(Node);
  Data.BH := NewBh;
  Vst.EndUpdate;

end;

Procedure TFrmUserMng.dxPageChange(Sender: TObject);
Begin
  If DxPage.ActivePageIndex In [1, 2] Then
    OldIdx := DxPage.ActivePageIndex;
  if dxPage.ActivePageIndex=3 then begin
    FreshComboBox(TcxComboBoxProperties(ViewTBL.Properties).Items,'sysobjects','name','xtype=''u'' and category=0');
  end;
End;

Procedure TFrmUserMng.VstDragOver(Sender: TBaseVirtualTree;
  Source: TObject; Shift: TShiftState; State: TDragState; Pt: TPoint;
  Mode: TDropMode; Var Effect: Integer; Var Accept: Boolean);
Var
  Lv: Integer;
  SNd, Node: PVirtualNode;
Begin
  Node := Vst.GetNodeAt(Pt.X, Pt.Y);
  Snd := Sender.FocusedNode;
  Lv := 0;
  If Assigned(sNd) Then
    Lv := Vst.GetNodeLevel(SNd);
  Accept := Assigned(Node) And (Node <> sNd) And (Lv <> 0);
End;

Procedure TFrmUserMng.VstDragDrop(Sender: TBaseVirtualTree;
  Source: TObject; DataObject: IDataObject; Formats: TFormatArray;
  Shift: TShiftState; Pt: TPoint; Var Effect: Integer; Mode: TDropMode);
Var
  I, Lv, GetTp: Integer;
  Data0, Data: PData;
  SNd, Node, NewNode: PVirtualNode;
  AttachMode: TVTNodeAttachMode;
  aMnu: String;
Begin
  AttachMode := amInsertAfter;
  If Length(Formats) > 0 Then Begin
    For I := 0 To High(Formats) Do
      If Formats[I] = CF_VIRTUALTREE Then Begin
        Case Mode Of
          dmAbove:
            AttachMode := amInsertBefore;
          dmOnNode:
            AttachMode := amAddChildLast;
          dmBelow:
            AttachMode := amInsertAfter;
          Else
            If Assigned(Source) And (Source Is TBaseVirtualTree) And (Sender <> Source) Then
              AttachMode := amInsertBefore
            Else
              AttachMode := amNowhere;
        End;
        Break;
      End;
  End;
  Snd := Sender.FocusedNode;
  If Not Assigned(sNd) Then Begin
    Effect := 0;
    Exit;
  End;
  Node := Vst.GetNodeAt(Pt.X, Pt.Y);
  If Not Assigned(Node) Then Begin
    Effect := 0;
    Exit;
  End;
  Lv := Vst.GetNodeLevel(Node);
  Case Lv Of
    0: GetTp := 1;
    1: Begin
        If Node.Parent = Snd.Parent Then
          GetTp := 2
        Else
          GetTp := GetDlgType;
      End;
    Else
      GetTp := GetDlgType;
  End;
  Case GetTp Of
    1: Begin
        If Lv = 0 Then Begin
          Vst.Expanded[Node] := True;
          AttachMode := amAddChildFirst;
        End;
        Vst.BeginUpdate;
        NewNode := Vst.InsertNode(Node, AttachMode);
        Data0 := Vst.GetNodeData(sNd);
        Data := Vst.GetNodeData(NewNode);
        Data.Mc := Data0.Mc;
        Data.BH := Data0.BH;
        Vst.Selected[NewNode] := True;
        Vst.FocusedNode := NewNode;
        Vst.EndUpdate;
        Lv := Vst.GetNodeLevel(Node);
        While Lv <> 0 Do Begin //寻找父节点
          Node := Node.Parent;
          Lv := Vst.GetNodeLevel(Node);
        End;
        Data := Vst.GetNodeData(NewNode); //新节点
        Data0 := Vst.GetNodeData(Node); //父节点
        If QryUser.Locate('姓名', Trim(Data.Mc), [loCaseInsensitive]) Then Begin
          QryUser.Edit;
          QryUser.FieldByName('部门编号').AsString := Data0.BH;
          QryUser.FieldByName('部门名称').AsString := Data0.Mc;
        End;
      End;
    2: Begin
        If Lv <> 0 Then Begin
          Data := Vst.GetNodeData(Snd);
          If QryUser.Locate('姓名', Trim(Data.Mc), [loCaseInsensitive]) Then Begin
            aMnu := Trim(QryUser.FieldByName('菜单权限').AsString);
            Data := Vst.GetNodeData(Node);
            If QryUser.Locate('姓名', Trim(Data.Mc), [loCaseInsensitive]) Then Begin
              QryUser.Edit;
              QryUser.FieldByName('菜单权限').AsString := aMnu;
              QryUser.Post;
              FreshMnuChk;
              Vst.Selected[Node] := True;
              Vst.FocusedNode := Node;
            End;
          End;
        End;
        Effect := 0;
      End;
    Else
      Effect := 0;
  End;
End;

Procedure TFrmUserMng.QryUserBeforeScroll(DataSet: TDataSet);
Begin
  If FModiMnu Then SaveMnuData;
End;

function TFrmUserMng.GetVstLastBM: string;  //获取人员树的最后部门
var
  LastBM:string;
  Node: PVirtualNode;
  Data: PData;
  Lv:Integer;
begin
  LastBM:='';
  Node := Vst.FocusedNode;
  while Assigned(Node) do begin
    Lv := Vst.GetNodeLevel(Node);
    if Lv=0 then begin
      Data := Vst.GetNodeData(Node);
      LastBM := Data.Mc;
      Break;
    end else begin
      Node := Node.Parent;
    end;
  end;
  Result := LastBM;
end;

Procedure TFrmUserMng.GwBtnClick(Sender: TObject);
Var
  Gw: String; //岗位
Begin
  If Not QryUser.Active Then Exit;
  Gw := Trim(QryUser.FieldByName('岗位').AsString);
  If GetGw(Gw) Then Begin
    QryUser.Edit;
    QryUser.FieldByName('岗位').AsString := Gw;
    QryUser.FieldByName('管理员').AsBoolean := Pos(JobBh[0], Gw) > 0;
    If Pos(JobBh[0], Gw) > 0 Then
      MngBox.ItemIndex := 0
    Else
      MngBox.ItemIndex := 1;
    GwBox.Text := GetGwCnName(Gw); //返回岗位字符串的中文名称
  End;
End;

Procedure TFrmUserMng.QryUserNewRecord(DataSet: TDataSet);
Var
  s: String;
  i: integer;
Begin
  s := ';';
  For i := 0 To High(BtnQx) Do Begin
    s := s + BtnQx[i] + ';';
  End;
  s := EnCode(s);
  DataSet.Edit;
  DataSet.FieldByName('按钮权限').AsString := S;
  SampleData(DataSet,'状态','在职');
  SampleData(DataSet,'人员类型','内部员工');
  SampleData(DataSet,'密码',EnCode('123456'));
  SampleData(DataSet,'密码日期',Now,True);
  SampleData(DataSet,'所属公司',PGSDM);
End;


procedure TFrmUserMng.ReSizeGrpBox;
begin
  
end;

Procedure TFrmUserMng.BtnBtnClick(Sender: TObject);
Var
  Btn: String;
Begin
  If Not QryUser.Active Then Exit;
  Btn := Trim(QryUser.FieldByName('按钮权限').AsString);
  If Btn <> '' Then Btn := DeCode(Btn);
  If GetBtn(Btn) Then Begin
    QryUser.Edit;
    QryUser.FieldByName('按钮权限').AsString := EnCode(Btn);
    BtnBox.Text := Btn; //返回按钮权限的中文名称
  End;
End;

procedure TFrmUserMng.cdsExRuleAfterPost(DataSet: TDataSet);
var
  KqTJ,KqQS:Boolean;
  BllName:String;
begin
  KqTJ := GetBB(DataSet,'开启提交');
  KqQS := GetBB(DataSet,'开启签审');
  BllName := GetSS(DataSet,'单据名称');
  if TblExist(BllName)=False then Exit;
  
  if KqTJ and (TblExistFld(BllName,'提交')=False) then begin
    RunSQL('Alter table '+BllName+' add 提交 bit NULL ');
  end;
  if KqQS and (TblExistFld(BllName,'签审状态')=False) then begin
    RunSQL('Alter table '+BllName+' add 签审状态 varchar(50) NULL ');
  end;
end;

procedure TFrmUserMng.cdsExRuleBeforePost(DataSet: TDataSet);
var
  MaxLv,Idx:Integer;
  sFld,sVal:string;
begin
  MaxLv:=0;
  for Idx := 1 to 5 do begin
    sFld := Format('%s级签审',[cnNum[Idx]]);
    sVal := Trim(GetSS(cdsExRule,sFld));
    if sVal>'' then begin
      MaxLv:=Idx;
    end else begin
      Break;
    end;
  end;
  SampleData(cdsExRule,'总签审层级',MaxLv);
end;

procedure TFrmUserMng.chgpswdMnuClick(Sender: TObject);
var
  aUser:string;
begin
  aUser:= Trim(QryUser.FieldByName('姓名').AsString);
  ChangePassWord(aUser, IsAdmin);
end;

procedure TFrmUserMng.ChkAllClick(Sender: TObject);
begin
  FreshTree;
end;

Procedure TFrmUserMng.ClearMMMnuClick(Sender: TObject);
Begin
  If Not QryUser.Active Then Exit;
  If MessageDlg('您确实想删除该用户的密码吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  QryUser.Edit;
  QryUser.FieldByName('密码').AsString := '';
  ShowMessage('恭喜,密码已经删除!');
End;

Procedure TFrmUserMng.ARMnuClick(Sender: TObject);
Var
  Node: PVirtualNode;
Begin
  If MessageDlg('确实想赋予所有权限给此操作员吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  Vst2.BeginUpdate;
  Try
    Node := Vst2.GetFirst;
    While Assigned(Node) Do Begin
      Node.CheckState := csCheckedNormal;
      Node := Vst2.GetNext(Node);
    End;
    FModiMnu := True;
    Modi := True;
  Finally
    Vst2.EndUpdate;
  End;
End;

Procedure TFrmUserMng.DelMnuClick(Sender: TObject);
Var
  Node: PVirtualNode;
Begin
  If MessageDlg('确实想清除此操作员的所有权限给吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  Vst2.BeginUpdate;
  Try
    Node := Vst2.GetFirst;
    While Assigned(Node) Do Begin
      Node.CheckState := csUnCheckedNormal;
      Node := Vst2.GetNext(Node);
    End;
    FModiMnu := True;
    Modi := True;
  Finally
    Vst2.EndUpdate;
  End;
End;

procedure TFrmUserMng.PopupMenu1Popup(Sender: TObject);
begin
  chgpswdMnu.Enabled := IsAdmin;
  
end;

procedure TFrmUserMng.PopupMenu3Popup(Sender: TObject);
begin
  FMc:=Trim(QryUser.FieldByName('姓名').AsString);
  SelMnu.Caption := '选择能查看['+FMc+']数据的使用人员';
  WhMnu.Caption := '维护['+FMc+']的数据的使用人员';
end;

procedure TFrmUserMng.WhMnuClick(Sender: TObject);
var
  Qry:TADOQuery;
  SetTxt,ss:string;
  Idx:Integer;
  TblList:TStrings;
  
begin
  FMc:=Trim(QryUser.FieldByName('姓名').AsString);
  If Trim(FMc)='' then Exit;
  SetTxt:=Trim(QryUser.FieldByName('使用人员').AsString);
  if SetTxt='' then begin
    ShowMessage('没有设置使用人员,不必要修改!');
    Exit;
  end;
  TblList:=GetCanUseWhTbl;   //获复可维护的表列表
  if Assigned(TblList)=False then exit;
  if TblList.Count=0 then begin
    TblList.Free;
    Exit;
  end;
  ss:='';
  for Idx:=0 to TblList.Count-1 do begin
    ss:=ss+'['+TblList.Strings[Idx]+'] ';
  end;
  If MessageDlg('您确实想维护用户['+FMc+']的数据的使用人员吗?'+#13+'维护的表 '+ss,
     mtWarning,[mbYes,MbCancel],0)<>MrYes then begin
       TblList.Free;
       Exit;
     end;

  Qry:=TADOQuery.Create(Self);
  ShowWait('正在维护,请稍候,可能需要一会...');
  try
    with Qry do begin
      Connection := SvData.ADOC;
      SQL.Clear;
      For Idx:=0 to TblList.Count-1 do begin
        SQl.Add('UPDate '+TblList.Strings[Idx]);
        SQl.Add('  SET 使用人员='+AddYH(SetTxt));
        SQL.Add('  WHERE 业务员名称='+AddYH(FMc));
        SQL.Add(';');
        SQL.Add('  ');
      end;
      try
        ExecSQL;
        FreeWait;
        ShowMessage('恭喜:成功维护了表 '+ss+'的使用人员');
      except
        FreeWait;
        CopyTo(SQl.Text);
        ShowADOCError;
      end;
    end;
  finally
    FreeWait;
    Qry.Free;
    if Assigned(TblList) then TblList.Free;
  end;
end;

procedure TFrmUserMng.SelMnuClick(Sender: TObject);
var
  ss,Defa:String;
begin
  FMc:=Trim(QryUser.FieldByName('姓名').AsString);
  Defa:=Trim(QryUser.FieldByName('使用人员').AsString);
  if Defa='' then Defa:=';'+FMc+';';
  ss:=GetMultiUser(Defa);
  If ss<>'' then begin
    if Pos(';'+FMc+';',ss)=0 then
      ss:=';'+FMc+ss;
    SampleData(QryUser,'使用人员',ss);
    if MessageDlg('您需要同时对该用户的数据进行使用人员维护吗?',mtInformation,[mbYes,mbCancel],0)<>MrYes then Exit;
    WhMnu.Click;
  end;
end;

procedure TFrmUserMng.EditsBoxDblClick(Sender: TObject);
var
  ss,Defa:String;
begin
  FMc:=Trim(QryUser.FieldByName('姓名').AsString);
  Defa:=Trim(QryUser.FieldByName('编辑对象').AsString);
  if Defa='' then Defa:=';'+FMc+';';
  ss:=GetMultiUser(Defa);
  If ss<>'' then begin
    if Pos(';'+FMc+';',ss)=0 then
      ss:=';'+FMc+ss;
    SampleData(QryUser,'编辑对象',ss);
  end;
end;

procedure TFrmUserMng.ReadsBoxDblClick(Sender: TObject);
var
  ss,Defa:String;
begin
  FMc:=Trim(QryUser.FieldByName('姓名').AsString);
  Defa:=Trim(QryUser.FieldByName('查看对象').AsString);
  if Defa='' then Defa:=';'+FMc+';';
  ss:=GetMultiUser(Defa);
  If ss<>'' then begin
    if Pos(';'+FMc+';',ss)=0 then
      ss:=';'+FMc+ss;
    SampleData(QryUser,'查看对象',ss);
  end;
end;

procedure TFrmUserMng.ReNameBtnClick(Sender: TObject);
Var
  Lv: Integer;
  Node: PVirtualNode;
  Data: PData;
  OldMc,NewMc:string;
Begin
  Node := Vst.FocusedNode;
  If Not Assigned(Node) Then
    Exit;
  Lv := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  If Lv = 0 Then
    Exit;
  OldMc := Data.Mc;
  NewMc := OldMc;
  if InputQuery('用户改名','"'+OldMc+'"改名为',NewMc)=False then Exit;
  if SameText(NewMc,OldMc) or (NewMc='') then Exit;
  if FldValueExist('用户表','姓名',NewMc)=True then Begin
    MessageError(format('姓名重复!"%s"已存在同名！',[NewMC]));
    Exit;
  End;

  if MessageYesCancel(Format('确认要将"%s"改名为"%s"吗？',[oldMc,NewMc]))<>mrYes then Exit;

  
  Vst.BeginUpdate;
  try
    Data.Mc := NewMc;
    UpdateOldYWYtoNewYWY(OldMc,NewMc);  //更新业务员名称
    QryUser.Close;
    QryUser.Open;
    Vst.OnChange(Vst,Node);
  finally
    Vst.EndUpdate;
  end;

end;

Procedure TFrmUserMng.CreateMenuTree(AMenu: TMainMenu);
Var
  i: Integer;
  mItem: TMenuItem;
  Data: PData2;
  Rd, Node: PVirtualNode;

  Procedure CreateSub(Pd: PVirtualNode; PItem: TMenuItem);
  Var
    k: Integer;
    Nd: PVirtualNode;
  Begin
    For k := 0 To PItem.Count - 1 Do Begin
      If Trim(pItem.Items[k].Caption) = '-' Then
        Continue;
      If PItem.Items[k].Tag >= 99 Then
        Continue;
      Nd := Vst2.AddChild(Pd);
      Data := Vst2.GetNodeData(Nd);
      Data.MnuMc := TranCaption(Trim(PItem.Items[k].Caption));
      Data.MnuBH := PItem.Items[k].Name;
      Data.MnuHint := PItem.Items[k].Hint;
      If Trim(Data.MnuHint) = '' Then
        Data.MnuHint := Data.MnuMc;
      Data.Chk := False;
      Nd.CheckType := LevelToCheckType[ChkTp];
      Vst2.CheckState[Nd] := csCheckedNormal;
      If PItem.Items[k].Count > 0 Then
        CreateSub(Nd, PItem.Items[k]);
    End;
  End;
Begin
  ChkTp := 3;
  If Not Assigned(AMenu) Then
    Exit;
  Try
    Vst2.NodeDataSize := SizeOf(TData2);
    Vst2.BeginUpdate;
    Vst2.Clear;
    For i := 0 To AMenu.Items.Count - 1 Do Begin
      mItem := aMenu.items.Items[i];
      If mItem.Tag >= 99 Then
        Continue;
      Node := Vst2.AddChild(Nil);
      Data := Vst2.GetNodeData(Node);
      Data.MnuMc := TranCaption(Trim(mItem.Caption));
      Data.MnuBH := mItem.Name;
      Data.MnuHint := MItem.Hint;
      If Trim(Data.MnuHint) = '' Then
        Data.MnuHint := Data.MnuMc;
      Data.Chk := False;
      Node.CheckType := LevelToCheckType[ChkTp];
      Vst2.CheckState[Node] := csCheckedNormal;
      CreateSub(Node, MItem);
    End;
    Rd := Vst2.AddChild(Nil);
    Data := Vst2.GetNodeData(Rd);
    Data.MnuMc := '其他权限';
    Data.MnuBH := 'QtQx';
    Data.MnuHint := '其他与系统有关的操作权限';
    Rd.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Rd] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑查看外销单价';
    Data.MnuBH := 'AllowWxDj';
    Data.MnuHint := '允许编辑查看外销单价';
    Data.Chk := False;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑查看采购单价';
    Data.MnuBH := 'AllowSgDj';
    Data.MnuHint := '允许编辑查看采购单价';
    Data.Chk := False;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许查看面料计划含税单价';
    Data.MnuBH := 'AllowMLJHDj';
    Data.MnuHint := '允许查看面料计划含税单价';
    Data.Chk := False;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许查看辅料计划含税单价';
    Data.MnuBH := 'AllowFLJHDj';
    Data.MnuHint := '允许查看辅料计划含税单价';
    Data.Chk := False;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;


    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许删除产品类别';
    Data.MnuBH := 'AllowDelCate';
    Data.MnuHint := '允许删除产品类别';
    Data.Chk := False;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置产品类别显示字段';
    Data.MnuBH := 'AllowSetCateFld';
    Data.MnuHint := '允许设置产品类别显示字段';
    Data.Chk := False;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;


    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许查看成本利润预测';
    Data.MnuBH := 'AllowCBYC';
    Data.MnuHint := '允许查看成本利润预测';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑《成本核算表》';
    Data.MnuBH := 'AllowEdtCBHSB';
    Data.MnuHint := '允许编辑《成本核算表》';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有付款申请[经理]审批权限';
    Data.MnuBH := 'AllowLKBXJLSP';
    Data.MnuHint := '有付款申请[经理]审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有付款申请[总经理]审批权限';
    Data.MnuBH := 'AllowLKBXZJLSP';
    Data.MnuHint := '有付款申请[总经理]审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有付款申请[财务]审批权限';
    Data.MnuBH := 'AllowLKBXCWSP';
    Data.MnuHint := '有付款申请[财务]审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    //-----------
    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有预算表经理审批权限';
    Data.MnuBH := 'AllowYSBJLSP';
    Data.MnuHint := '有预算表经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有预算表总经理审批权限';
    Data.MnuBH := 'AllowYSBZJLSP';
    Data.MnuHint := '有预算表总经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    //-----------
    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有付款经理审批权限';
    Data.MnuBH := 'AllowFKJLSP';
    Data.MnuHint := '有付款经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有付款总经理审批权限';
    Data.MnuBH := 'AllowFKZJLSP';
    Data.MnuHint := '有付款总经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有收款经理审批权限';
    Data.MnuBH := 'AllowFKJLSP';
    Data.MnuHint := '有收款经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有收款总经理审批权限';
    Data.MnuBH := 'AllowSKZJLSP';
    Data.MnuHint := '有收款总经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    //-----------
    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有开票通知经理审批权限';
    Data.MnuBH := 'AllowKPTZJLSP';
    Data.MnuHint := '有开票通知经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '有开票通知总经理审批权限';
    Data.MnuBH := 'AllowKPTZZJLSP';
    Data.MnuHint := '有开票通知总经理审批权限';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    //-----------
    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置订单<执行完毕>状态';
    Data.MnuBH := 'AllowDDZXEND';
    Data.MnuHint := '允许设置订单<执行完毕>状态';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许录入库存类单据';
    Data.MnuBH := 'AllowRKDKC';
    Data.MnuHint := '允许录入库存类单据';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

 
    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许查看出入库单价金额';
    Data.MnuBH := 'AllowRCKDDJJE';
    Data.MnuHint := '允许查看出入库单价金额';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许查看和恢复已删除客户资料';
    Data.MnuBH := 'AllowViewDelClient';
    Data.MnuHint := '允许查看和恢复已删除客户资料';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许从生产传递单下推计划';
    Data.MnuBH := 'AllowScctdPushToPlan';
    Data.MnuHint := '允许从生产传递单下推计划';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许结转库存';
    Data.MnuBH := 'AllowJZKC';
    Data.MnuHint := '允许结转库存';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许定义核价单计算栏';
    Data.MnuBH := 'AllowSetHJDitem';
    Data.MnuHint := '允许定义核价单计算栏';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许补充定额单进出仓数据';
    Data.MnuBH := 'AllowAddDedInoutData';
    Data.MnuHint := '允许补充定额单进出仓数据';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许配置核价单2内容';
    Data.MnuBH := 'AllowHjd2Config';
    Data.MnuHint := '允许配置核价单2内容';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许在生产传递单输入装柜数据';
    Data.MnuBH := 'AllowSCCTDZGData';
    Data.MnuHint := '允许在生产传递单输入装柜数据';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改月度生产计划数据';
    Data.MnuBH := 'AllowEdtDDHPlanDate';   //允许修改月度生产计划数据
    Data.MnuHint := '允许修改月度生产计划数据';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改周生产计划';
    Data.MnuBH := 'AllowEdtWeekPlan';   //允许修改周生产计划
    Data.MnuHint := '允许修改周生产计划';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改产量统计表';
    Data.MnuBH := 'AllowEdtCLTJB';   //允许修改产量统计表
    Data.MnuHint := '允许修改产量统计表';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '开通删除入库单权限';
    Data.MnuBH := 'AllowDeleteRKD';   //开通删除入库单权限
    Data.MnuHint := '允许删除入库单';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置传递单至新建状态';
    Data.MnuBH := 'AllowInitCtdSatet';   //允许设置传递单至新建状态
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许审核成品超量入库';
    Data.MnuBH := 'AllowSHCPCLRK';   //允许审批入库单成品超量入库
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许审核原材料超量入库';
    Data.MnuBH := 'AllowSHYCLCLRK';   //允许审批入库单原材料超量入库
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置“库存初始清零日期”';
    Data.MnuBH := 'AllowSetZERODay';   //允许设置库存初始清零日期
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许对“付款申请单”进行记账操作';
    Data.MnuBH := 'AllowPRBooking';   //允许对“付款申请单”进行记账操作
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许引用未审批的外销合同';
    Data.MnuBH := 'AllowYYWSPWXHT';   //允许引用未审批的外销合同来制作生产传递单
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许根据条码重新核销成品“生产<-入库”的数据';
    Data.MnuBH := 'AllowScRkHxAll';   //允许切换至其他历史数据库
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许切换至其他历史数据库';
    Data.MnuBH := 'AllowChnageDB';   //允许切换至其他历史数据库
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '-----------------------------';
    Data.MnuBH := 'Allow-----------';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改订单号表面料情况';
    Data.MnuBH := 'AllowEdtDdhMLQK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改订单号表辅料情况';
    Data.MnuBH := 'AllowEdtDdhFLQK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改订单号表生产情况';
    Data.MnuBH := 'AllowEdtDdhSCQK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '-----------------------------';
    Data.MnuBH := 'Allow2-----------';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许生产排产';
    Data.MnuBH := 'AllowPlanFactory';
    Data.MnuHint := '允许生产排产';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许填报产量';
    Data.MnuBH := 'AllowEdtPrtQty';
    Data.MnuHint := '允许填报产量';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许查看工价';
    Data.MnuBH := 'AllowSeePrtPrice';
    Data.MnuHint := '允许查看工价';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑工价';
    Data.MnuBH := 'AllowEditPrtPrice';
    Data.MnuHint := '允许编辑工价';
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许填报裁剪车间面料检验记录';
    Data.MnuBH := 'AllowMLJYRec';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许填制裁剪车间报表';
    Data.MnuBH := 'AllowCJBBCaiJian';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许填制缝制车间报表';
    Data.MnuBH := 'AllowCJBBFengZhi';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许填制后道包装报表';
    Data.MnuBH := 'AllowCJBBHoudao';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许填制仓库出货报表';
    Data.MnuBH := 'AllowCJBBCkch';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许维护车间工序表';
    Data.MnuBH := 'AllowEdtCJGXData';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许维护车间员工表';
    Data.MnuBH := 'AllowEdtCJManData';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;


    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '-----------------------------';
    Data.MnuBH := 'Allow3-----------';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置传递单的面料进度';
    Data.MnuBH := 'AllowSetMLJD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置传递单的辅料进度';
    Data.MnuBH := 'AllowSetFLJD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置订仓进度';
    Data.MnuBH := 'AllowSetDCJD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '显示客户欠款风险的相关提醒';
    Data.MnuBH := 'ShowKhRiskInfo';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改订仓计划的SKU';
    Data.MnuBH := 'AllowEditJHSKU';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改生产排产的每包数量';
    Data.MnuBH := 'AllowEditMGSL';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许解锁生产排产的打印锁定';
    Data.MnuBH := 'AllowunLockSCPrn';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许调整生产传递单生产数量';
    Data.MnuBH := 'AllowAdjustPrdQty';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置裁剪完成状态';
    Data.MnuBH := 'AllowSetCtdCJSatet';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC出货计划';
    Data.MnuBH := 'AllowEdtPMCchjh';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC月生产计划';
    Data.MnuBH := 'AllowEdtPMCMonSCJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC周生产计划';
    Data.MnuBH := 'AllowEdtPMCWeekSCJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC裁剪周生产计划';
    Data.MnuBH := 'AllowEdtPMCCjWeekSCJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC缝纫周生产计划';
    Data.MnuBH := 'AllowEdtPMCFrWeekSCJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC拷扣周生产计划';
    Data.MnuBH := 'AllowEdtPMCKkWeekSCJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许修改PMC包装周生产计划';
    Data.MnuBH := 'AllowEdtPMCBzWeekSCJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '只读时允许修改裁剪员工修改裁剪尺寸';
    Data.MnuBH := 'AllowEdtCJCCData';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许生产传递单分箱操作';
    Data.MnuBH := 'AllowOprCtdFx';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许删除已扫码的生产码';
    Data.MnuBH := 'AllowDelHasScanSCM';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;
    ///////////////////////////////////////////////////

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【绣片排单】的数据';
    Data.MnuBH := 'AllowEditXPPD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【绣片完成】的数据';
    Data.MnuBH := 'AllowEditXPWC';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【绣片生产入库】的数据';
    Data.MnuBH := 'AllowEditXPSCRK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【绣片生产出库】的数据';
    Data.MnuBH := 'AllowEditXPSCCK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【绣片入库】的数据';
    Data.MnuBH := 'AllowEditXPRK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【绣片出库】的数据';
    Data.MnuBH := 'AllowEditXPCK';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【裁剪排单】的数据';
    Data.MnuBH := 'AllowEditCJPD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【裁剪完成】的数据';
    Data.MnuBH := 'AllowEditCJWC';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【缝纫排单】的数据';
    Data.MnuBH := 'AllowEditFRPD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【缝纫完成】的数据';
    Data.MnuBH := 'AllowEditFRWC';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【防尘袋排单】的数据';
    Data.MnuBH := 'AllowEditFCPD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【防尘袋完成】的数据';
    Data.MnuBH := 'AllowEditFCWC';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【检验完成】的数据';
    Data.MnuBH := 'AllowEditJYWC';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【包装排单】的数据';
    Data.MnuBH := 'AllowEditPKPD';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【包装完成】的数据';
    Data.MnuBH := 'AllowEditPKWC';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【包装出货】的数据';
    Data.MnuBH := 'AllowEditPKCH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【缝纫周计划】的数据';
    Data.MnuBH := 'AllowEditFRwkJH';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【面料出入库报表】';
    Data.MnuBH := 'AllowEdtMLCRKrpt';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许设置 销售合同平台';
    Data.MnuBH := 'AllowEdtXSHTPT';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

    Node := Vst2.AddChild(Rd);
    Data := Vst2.GetNodeData(Node);
    Data.MnuMc := '允许编辑【亚马逊订单排单数据】';
    Data.MnuBH := 'AllowEdtAMZPDData';
    Data.MnuHint := Data.MnuMc;
    Node.CheckType := LevelToCheckType[ChkTp];
    Vst2.CheckState[Node] := csCheckedNormal;

  Finally
    Vst2.FullExpand();
    Vst2.EndUpdate;
    Modi := False;
  End;
End;


End.

