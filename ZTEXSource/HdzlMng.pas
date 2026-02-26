Unit HdzlMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxLabel, ExtCtrls, AutoPnl,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxLookAndFeelPainters,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, ADODB, cxCheckBox, StdCtrls, Buttons, Menus, DateUtils,
  siComp, siLngLnk, cxTextEdit;

Type
  TFrmHdzlMng = Class(TForm)
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    TtlLbl: TcxLabel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    BottomPnl: TAutoPanel;
    HDZLList: TADOQuery;
    HDZLLists: TDataSource;
    View1BM: TcxGridDBColumn;
    View1HDMC: TcxGridDBColumn;
    View1JC: TcxGridDBColumn;
    View1DZ: TcxGridDBColumn;
    View1LXR: TcxGridDBColumn;
    View1DH: TcxGridDBColumn;
    View1CZ: TcxGridDBColumn;
    NewBtn: TBitBtn;
    DelBtn: TBitBtn;
    EditBtn: TBitBtn;
    ExitBtn: TBitBtn;
    YwzlBtn: TBitBtn;
    PopupMenu1: TPopupMenu;
    LockMnu: TMenuItem;
    unLockMnu: TMenuItem;
    EdtMnu: TMenuItem;
    viewMnu: TMenuItem;
    N1: TMenuItem;
    spcmnu: TMenuItem;
    Defamnu: TMenuItem;
    siLangLinked1: TsiLangLinked;
    View1Bank: TcxGridDBColumn;
    View1BankNo: TcxGridDBColumn;
    Label1: TLabel;
    BoxSee: TcxTextEdit;
    BtnSee: TSpeedButton;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormShow(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure NewBtnClick(Sender: TObject);
    Procedure EditBtnClick(Sender: TObject);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      Var ADone: Boolean);
    Procedure YwzlBtnClick(Sender: TObject);
    Procedure DefamnuClick(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure LockMnuClick(Sender: TObject);
    Procedure unLockMnuClick(Sender: TObject);
    procedure HDZLListBeforePost(DataSet: TDataSet);
    procedure BtnSeeClick(Sender: TObject);
    procedure BoxSeeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Var
  FrmHdzlMng: TFrmHdzlMng;

Implementation

Uses MyPublic, Sv_Data, Values, HDZL, HDXGZL;

{$R *.dfm}

Procedure TFrmHdzlMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmHdzlMng.FormShow(Sender: TObject);
Begin
  EdtMnu.Checked := GetINIDef('配置', '货代表格双击执行', '', '查看') <> '查看';
  if EdtMnu.Checked then
    Defamnu.Caption :='双击默认执行(编辑)'
  else
    Defamnu.Caption :='双击默认执行(查看)';

  viewMnu.Checked := Not EdtMnu.Checked;
  HDZLList.Open;
  View1.CustRestoreFromIni();
End;

Procedure TFrmHdzlMng.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

Procedure TFrmHdzlMng.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHdzlMng.NewBtnClick(Sender: TObject);
Begin
  AddNewHD(HDZLList);
End;

Procedure TFrmHdzlMng.EditBtnClick(Sender: TObject);
Begin
  EditCurHD(HDZLList);
End;

Procedure TFrmHdzlMng.View1CustomDrawIndicatorCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
Var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
Begin
  If Not (AViewInfo Is TcxGridIndicatorRowItemViewInfo) Then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo As TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  If AIndicatorViewInfo.GridRecord.Selected Then
    AStyle := SvData.styleSelected
  Else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
End;

Procedure TFrmHdzlMng.YwzlBtnClick(Sender: TObject);
Var
  aHDMC, aHDJC: String;
  Kdx1, Kdx2: Integer;
  vv: Variant;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Begin
    ShowMessage('请先选择一条记录!');
    Exit;
  End;
  Kdx1 := View1.GetItemIndex('简称');
  Kdx2 := View1.GetItemIndex('货代名称');
  aHDMC := '';
  aHDJC := '';
  If Kdx1 <> -1 Then Begin
    vv := View1.DataController.Controller.SelectedRecords[0].Values[Kdx1];
    If Not (VarType(vv) In [varNULL, varEmpty]) Then
      aHDJC := VarAsType(vv, varString);
    ahdjc := Trim(aHDJC);
  End;
  If Kdx2 <> -1 Then Begin
    vv := View1.DataController.Controller.SelectedRecords[0].Values[Kdx2];
    If Not (VarType(vv) In [varNULL, varEmpty]) Then
      aHDMC := VarAsType(vv, varString);
    aHDMC := Trim(aHDMC);
  End;
  OpenHDInfo(aHDMC, aHDJC);
End;

procedure TFrmHdzlMng.BoxSeeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_RETURN then BtnSee.Click;
end;

procedure TFrmHdzlMng.BtnSeeClick(Sender: TObject);
var
  TranSQL,ss:string;
begin
  TranSQL:='(1=1)';
  if Trim(BoxSee.Text)<>'' then begin
    ss := Trim(BoxSee.Text);
    TranSQL :='(编码 Like '+AddYH('%'+ss+'%');
    TranSQL :=TranSQL + ' OR 简称 Like '+AddYH('%'+ss+'%');
    TranSQL :=TranSQL + ' OR 货代名称 Like '+AddYH('%'+ss+'%');
    TranSQL :=TranSQL + ' OR 地址 Like '+AddYH('%'+ss+'%');
    TranSQL :=TranSQL + ' OR 联系人 Like '+AddYH('%'+ss+'%');
    TranSQL :=TranSQL + ')';
  end;
  ReplaceSQLSet(HDZLList,TranSQL);
  try
    HDZLList.Open;
  except
    CopyTo(HDZLList.SQL.Text);
    ShowADOCError();
  end;

end;

Procedure TFrmHdzlMng.DefamnuClick(Sender: TObject);
Begin
  If EdtMnu.Checked Then Begin
    EdtMnu.Checked := False;
    viewMnu.Checked := True;
    Defamnu.Caption:='双击默认执行(查看)';
    SetINI('配置', '货代表格双击执行', '查看', '');
  End
  Else Begin
    EdtMnu.Checked := True;
    viewMnu.Checked := False;
    Defamnu.Caption:='双击默认执行(编辑)';
    SetINI('配置', '货代表格双击执行', '编辑', '');
  End;
End;

Procedure TFrmHdzlMng.View1DblClick(Sender: TObject);
Begin
  If EdtMnu.Checked Then
    EditBtn.Click
  Else
    YwzlBtn.Click;
End;

Procedure TFrmHdzlMng.PopupMenu1Popup(Sender: TObject);
Begin
  spcmnu.Visible := IsManager;
  LockMnu.Visible := IsManager;
  unLockMnu.Visible := IsManager;
End;

Procedure TFrmHdzlMng.LockMnuClick(Sender: TObject);
Var
  Kdx, Idx, Cnt: Integer;
  IDs, ID, aID: String;
  vv: Variant;
  Qry: TADOQuery;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Exit;
  IDs := '';
  Kdx := View1.GetItemIndex('ID');
  If Kdx = -1 Then Exit;
  Cnt := 0;
  aID := '';
  With View1.DataController.Controller Do Begin
    For idx := 0 To SelectedRecordCount - 1 Do Begin
      vv := SelectedRecords[Idx].Values[Kdx];
      If VarType(vv) In [varNULL, varEmpty] Then Continue;
      ID := VarAsType(vv, varString);
      If ID = '' Then Continue;
      If aID = '' Then aID := ID;
      If IDs <> '' Then Ids := IDs + ',';
      IDs := IDs + ID;
      Inc(Cnt);
    End;
  End;
  If IDs = '' Then Exit;
  If MessageDlg('您确实想锁定这 ' + inttostr(Cnt) + ' 条记录吗?', mtWarning, [mbYes, mbCancel], 0) <> MrYes Then Exit;
  IDs := '(' + IDs + ')';
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'UPDate F_贷代公司';
  Qry.SQL.Add('  Set 锁定=1');
  Qry.SQL.Add('  Where ID in ' + IDs);
  Try
    View1.BeginUpdate;
    Qry.ExecSQL;
    HDZLList.Close;
    HDZLList.Open;
    If HDZLList.Locate('ID', aID, []) = False Then
      HDZLList.First;
  Finally
    View1.EndUpdate;
    Qry.Free;
  End;
  ShowMessage('恭喜,恭喜:锁定成功!');
End;

Procedure TFrmHdzlMng.unLockMnuClick(Sender: TObject);
Var
  Kdx, Idx, Cnt: Integer;
  IDs, ID, aID: String;
  vv: Variant;
  Qry: TADOQuery;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Exit;
  IDs := '';
  aID := '';
  Kdx := View1.GetItemIndex('ID');
  If Kdx = -1 Then Exit;
  Cnt := 0;
  With View1.DataController.Controller Do Begin
    For idx := 0 To SelectedRecordCount - 1 Do Begin
      vv := SelectedRecords[Idx].Values[Kdx];
      If VarType(vv) In [varNULL, varEmpty] Then Continue;
      ID := VarAsType(vv, varString);
      If ID = '' Then Continue;
      If aID = '' Then aID := ID;
      If IDs <> '' Then Ids := IDs + ',';
      IDs := IDs + ID;
      Inc(Cnt);
    End;
  End;
  If IDs = '' Then Exit;
  If MessageDlg('您确实想解锁这 ' + inttostr(Cnt) + ' 条记录吗?', mtWarning, [mbYes, mbCancel], 0) <> MrYes Then Exit;
  IDs := '(' + IDs + ')';
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'UPDate F_贷代公司';
  Qry.SQL.Add('  Set 锁定=0');
  Qry.SQL.Add('  Where ID in ' + IDs);
  Try
    View1.BeginUpdate;
    Qry.ExecSQL;
    HDZLList.Close;
    HDZLList.Open;
    If HDZLList.Locate('ID', aID, []) = False Then
      HDZLList.First;
  Finally
    View1.EndUpdate;
    Qry.Free;
  End;
  ShowMessage('恭喜,恭喜:解锁成功!');
End;

procedure TFrmHdzlMng.HDZLListBeforePost(DataSet: TDataSet);
begin
  if YearOf(DataSet.FIeldByName('录入日期').AsDateTime)<1910 then
    SampleData(DataSet,'录入日期',Now);
  SampleData(DataSet,'修改日期',Now);
end;

End.

