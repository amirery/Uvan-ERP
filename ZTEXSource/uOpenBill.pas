Unit uOpenBill;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, fcButton, fcImgBtn, Buttons, ComCtrls, fcTreeView,
  ImgList, DB, ADODB, Menus, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxMRUEdit, Variants, AutoPnl, cxCalendar,
  DateUtils, cxGraphics, siComp, siLngLnk;

Type
  TzypNeoBorderIcons = Array[1..4] Of Boolean;

  TFrmOpenBill = Class(TForm)
    ImageActiveLeftTop: TImage;
    ImageDeactiveLeftTop: TImage;
    ImageActiveTop: TImage;
    ImageDeactiveTop: TImage;
    ImageActiveRightTop: TImage;
    ImageDeactiveRightTop: TImage;
    ImageLeft: TImage;
    ImageRight: TImage;
    ImageLeftBottom: TImage;
    ImageRightBottom: TImage;
    ImageBottom: TImage;
    MainPanel: TPanel;
    ImageIcon: TImage;
    ImageMin: TImage;
    ImageMax: TImage;
    ImageNormal: TImage;
    ImageClose: TImage;
    LabelCaption: TLabel;
    ImgHelp: TImage;
    TreeView: TfcTreeView;
    Splitter1: TSplitter;
    ListViewBillInfo: TListView;
    Panel1: TPanel;
    BtnOpen: TBitBtn;
    Label1: TLabel;
    lblBillNo: TLabel;
    BtnCopy: TBitBtn;
    BtnCancel: TBitBtn;
    TreeImageList: TImageList;
    ImageSmall: TImageList;
    ImageLarge: TImageList;
    AdqBillInfo: TADOQuery;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    FphBox: TcxMRUEdit;
    N5: TMenuItem;
    SeeMnu: TMenuItem;
    AutoPanel1: TAutoPanel;
    cxDateEdit1: TcxDateEdit;
    Chk1: TCheckBox;
    Chk2: TCheckBox;
    cxDateEdit2: TcxDateEdit;
    GoBtn: TSpeedButton;
    siLangLinked1: TsiLangLinked;
    Procedure FormCreate(Sender: TObject);

    Procedure SetCanResize(value: Boolean);
    Function GetcanResize: Boolean;
    Procedure SetBorderIcons;
    Procedure ImageCloseClick(Sender: TObject);
    Procedure ImageMinClick(Sender: TObject);
    Procedure ImageIconDblClick(Sender: TObject);
    Procedure ImageMaxClick(Sender: TObject);
    Procedure ImageNormalClick(Sender: TObject);
    Procedure ImageActiveTopMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure ImageActiveTopMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    Procedure ImageActiveTopMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure TreeViewChange(TreeView: TfcCustomTreeView; Node: TfcTreeNode);
    Procedure FormShow(Sender: TObject);
    Procedure ListViewBillInfoColumnClick(Sender: TObject;
      Column: TListColumn);
    Procedure ListViewBillInfoCompare(Sender: TObject; Item1,
      Item2: TListItem; Data: Integer; Var Compare: Integer);
    Procedure Panel1DblClick(Sender: TObject);
    Procedure ListViewBillInfoSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
    Procedure N4Click(Sender: TObject);
    Procedure ListViewBillInfoDblClick(Sender: TObject);
    Procedure BtnOpenClick(Sender: TObject);
    Procedure BtnCopyClick(Sender: TObject);
    Procedure FphBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure SeeMnuClick(Sender: TObject);
    Procedure FormKeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure GoBtnClick(Sender: TObject);
    Procedure Chk1Click(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure cxDateEdit1PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxDateEdit1PropertiesEditValueChanged(Sender: TObject);

  Private
    { Private declarations }
    FP, FOldP: TPoint;
    FDetax, FDetaY: Integer;
    FCanResize, FisDown: Boolean;
    FzypNeoBorderIcons: TZypNeoBorderIcons;

    Function BillSaveAs(OldNo, NewNo: String): Boolean; //保存单证

    Procedure CreateNodeRen(ParentNode: TfcTreeNode = Nil; Condition: String = ''); //建立单证员结点
    Procedure ListBillInfo(Node: TfcTreeNode); //在ListView中列出发票信息
    Procedure RefreshTree(sTag: integer = 0); //刷新树

  Public
    { Public declarations }
    Procedure WndProc(Var Msg: TMessage); Override;
    Procedure WMNCHitTest(Var Msg: TWMNCHitTest); Message WM_NCHITTEST;
    Procedure InitForm;
  End;

Function SelBillDlg: String; //打开单证号对话框

Var
  FrmOpenBill: TFrmOpenBill;

Implementation

Uses Sv_Data, Values, uProgress, uBillInput, MyPublic;

{$R *.DFM}
Const
  cIconTop = 6;

Var
  ColumnToSort: Integer;
  Cur: Integer = -1;

Function SelBillDlg: String; //打开单证号对话框
Begin
  Result := '';
  With TFrmOpenBill.Create(Application) Do Begin
    If ShowModal <> mrCancel Then Begin
      Result := lblBillNo.Caption;
    End;
    Free;
  End;
End;

Procedure TFrmOpenBill.WndProc(Var Msg: TMessage);
Begin
  Inherited WndProc(Msg);

  If Msg.Msg = WM_ACTIVATE Then Begin
    MainPanel.Visible := True;
    Case Msg.WParamLo Of
      WA_ACTIVE, WA_CLICKACTIVE: Begin
          ImageActiveLeftTop.Visible := True;
          ImageActiveTop.Visible := True;
          ImageActiveRightTop.Visible := True;
          ImageDeactiveLeftTop.Visible := False;
          ImageDeactiveTop.Visible := False;
          ImageDeactiveRightTop.Visible := False;
        End;
      WA_INACTIVE: Begin
          ImageActiveLeftTop.Visible := False;
          ImageActiveTop.Visible := False;
          ImageActiveRightTop.Visible := False;
          ImageDeactiveLeftTop.Visible := True;
          ImageDeactiveTop.Visible := True;
          ImageDeactiveRightTop.Visible := True;
        End;
    End;
  End;
End;

Procedure TFrmOpenBill.WMNCHitTest(Var Msg: TWMNCHitTest);
Var
  pt: TPoint;
Begin
  If (GetCanReSize = False) Or (WindowState <> wsNormal) Then Begin
    Inherited;
    exit;
  End;
  pt := Point(Msg.xPos, Msg.yPos);
  pt := ScreenToClient(pt);
  If (pt.x < 5) And (pt.y < 5) Then
    Msg.Result := htTopLeft
  Else
    If (pt.x > width - 5) And (pt.y < 5) Then
    Msg.Result := htTopRight
  Else
    If (pt.x > width - 5) And (pt.y > height - 5) Then
    Msg.Result := htBottomRight
  Else
    If (pt.x < 5) And (pt.y > height - 5) Then
    Msg.Result := htBottomLeft
  Else
    If (pt.x < 5) Then
    Msg.Result := htLeft
  Else
    If (pt.y < 5) Then
    Msg.Result := htTop
  Else
    If (pt.x > width - 5) Then
    Msg.Result := htRight
  Else
    If (pt.y > height - 5) Then
    Msg.Result := htBottom
  Else
    Inherited;
End;

Procedure TFrmOpenBill.SetCanResize(value: Boolean);
Begin
  If FCanResize <> value Then FCanResize := value;
End;

Function TFrmOpenBill.GetcanResize;
Begin
  Result := FCanResize;
End;

Procedure TFrmOpenBill.SetBorderIcons;
Var
  SetRight: Integer;
Begin
  FzypNeoBorderIcons[1] := biSystemMenu In BorderIcons;
  If FormStyle = FsMDIChild Then FzypNeoBorderIcons[1] := True;
  ImageIcon.Visible := FzypNeoBorderIcons[1];
  ImageIcon.Enabled := FzypNeoBorderIcons[1];
  ImageIcon.Top := cIconTop;
  ImageIcon.Left := 6;
  FzypNeoBorderIcons[2] := biMaximize In BorderIcons;
  FzypNeoBorderIcons[3] := biMinimize In BorderIcons;
  FzypNeoBorderIcons[4] := biHelp In BorderIcons;

  ImageClose.Visible := FzypNeoBorderIcons[1];
  ImageClose.Enabled := FzypNeoBorderIcons[1];
  ImageMax.Visible := FzypNeoBorderIcons[2];
  ImageMax.Enabled := FzypNeoBorderIcons[2];
  ImageMin.Visible := FzypNeoBorderIcons[3];
  ImageMin.Enabled := FzypNeoBorderIcons[3];
  ImgHelp.Visible := FzypNeoBorderIcons[4];
  ImgHelp.Enabled := FzypNeoBorderIcons[4];

  SetRight := Width;
  With ImageClose Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 6;
      Top := cIconTop;
      SetRight := SetRight - Width - 2;
    End;
  End;
  With ImageMax Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 2;
      Top := cIconTop;
      SetRight := SetRight - Width - 2;
    End;
  End;
  With ImageMin Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 2;
      Top := cIconTop;
    End;
  End;
  With ImgHelp Do Begin
    If Visible Then Begin
      Left := SetRight - Width - 2;
      Top := cIconTop;
    End;
  End;
End;

Procedure TFrmOpenBill.InitForm;
Begin
  Color := TColor($00CFCFCF);
  MainPanel.Color := TColor($00CFCFCF);

  LabelCaption.Visible := Trim(Caption) <> '';
  LabelCaption.Caption := Self.Caption;
  LabelCaption.Left := ImageActiveLeftTop.Width - 20;
  LabelCaption.Top := 10;
  Width := ImageLeft.Width + MainPanel.Width + ImageRight.Width;
  Height := ImageActiveLeftTop.Height + MainPanel.Height + ImageBottom.Height;

  ImageActiveLeftTop.Visible := True;
  ImageActiveLeftTop.Left := 0;
  ImageActiveLeftTop.Top := 0;
  ImageDeactiveLeftTop.Visible := False;
  ImageDeactiveLeftTop.Left := 0;
  ImageDeactiveLeftTop.Top := 0;

  ImageActiveRightTop.Visible := True;
  ImageActiveRightTop.Top := 0;
  ImageActiveRightTop.Left := Width - ImageActiveRightTop.Width;
  ImageDeactiveRightTop.Visible := False;
  ImageDeactiveRightTop.Top := 0;
  ImageDeactiveRightTop.Left := ImageActiveRightTop.Left;

  ImageActiveTop.Visible := True;
  ImageActiveTop.Left := ImageActiveLeftTop.Left + ImageActiveLeftTop.Width;
  ImageActiveTop.Top := 0;
  ImageActiveTop.Width := Width - ImageActiveLeftTop.Width - ImageActiveRightTop.Width;
  ImageDeactiveTop.Visible := False;
  ImageDeactiveTop.Left := ImageDeactiveLeftTop.Left + ImageDeactiveLeftTop.Width;
  ImageDeactiveTop.Top := 0;
  ImageDeactiveTop.Width := Width - ImageDeactiveLeftTop.Width - ImageDeactiveRightTop.Width;

  ImageLeft.Left := 0;
  ImageLeft.Height := MainPanel.Height;
  ImageLeft.Top := ImageActiveLeftTop.Height;

  ImageRight.Height := MainPanel.Height;
  ImageRight.Left := Width - ImageRight.Width;
  ImageRight.Top := ImageActiveRightTop.Height;

  ImageLeftBottom.Left := 0;
  ImageLeftBottom.Top := Height - ImageLeftBottom.Height;
  ImageRightBottom.Left := Width - ImageRightBottom.Width;
  ImageRightBottom.Top := Height - ImageLeftBottom.Height;
  ImageBottom.Left := ImageLeftBottom.Left + ImageLeftBottom.Width;
  ImageBottom.Top := ImageLeftBottom.Top;
  ImageBottom.Width := MainPanel.Width + 2;
  MainPanel.Left := ImageLeft.Left + ImageLeft.Width;
  MainPanel.Top := ImageActiveTop.Height;
  SetBorderIcons;
  MainPanel.Visible := True;
  MainPanel.BringToFront;
  Top := (Screen.Height - Height) Div 2;
  Left := (Screen.Width - Width) Div 2;
End;

Procedure TFrmOpenBill.ImageCloseClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmOpenBill.ImageMinClick(Sender: TObject);
Begin
  If Application.MainForm = Self Then
    Application.Minimize //Change here!!!
  Else
    WindowState := wsMinimized;
End;

Procedure TFrmOpenBill.ImageIconDblClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmOpenBill.ImageMaxClick(Sender: TObject);
Begin
  WindowState := wsMaximized;
End;

Procedure TFrmOpenBill.ImageNormalClick(Sender: TObject);
Begin
  WindowState := wsNormal;
End;

Procedure TFrmOpenBill.ImageActiveTopMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crHandPoint;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crHandPoint;
  End;
  FisDown := True;
  GetCursorPos(FOldP);
End;

Procedure TFrmOpenBill.ImageActiveTopMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  If Not FisDown Then exit;
  GetCursorPos(Fp);
  FDetaX := Fp.x - Foldp.x;
  FDetaY := FP.y - FOldP.y;
  SetBounds(Left + FDetaX, Top + FDetaY, Width, Height);
  GetCursorPos(FOldP);
End;

Procedure TFrmOpenBill.ImageActiveTopMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  FisDown := false;
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crDefault;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crDefault;
  End;
End;

Procedure TFrmOpenBill.FormCreate(Sender: TObject);
Begin
  InitForm; //初始界面
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date := Date;
End;

Procedure TFrmOpenBill.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMDIChild Then Action := CaFree;
End;

Procedure TFrmOpenBill.RefreshTree(sTag: integer = 0); //刷新树
Var
  SCondition: String;
Begin
  If (pos('A', PJob) > 0) Or (pos('B', PJob) > 0) Then
    SCondition := ''
  Else Begin
    If (pos('C', PJob) > 0) Then
      SCondition := ' ((制单部门名称=''' + Pbmmc + ''') Or (部门名称=''' + PBMMC + '''))'
    Else
      SCondition := ' ((制单员名称=''' + PuserName + ''') Or (业务员名称=''' + PUserName + '''))';
  End;

  TreeView.Items.Clear;
  TreeView.Items.BeginUpdate;
  CreateNodeRen(Nil, SCondition);
  TreeView.Items.EndUpdate;
End;

Procedure TFrmOpenBill.CreateNodeRen(ParentNode: TfcTreeNode = Nil; Condition: String = ''); //建立单证员结点
Var
  CurNode: TfcTreeNode;
  tempAdq: TAdoQuery;

  Procedure CreateClientSubNode(ParentNode: TfcTreeNode = Nil; Condition: String = '');
  Var
    CurNode: TfcTreeNode;
    tempAdq: TAdoQuery;
  Begin
    tempAdq := TAdoQuery.Create(Nil);
    tempAdq.Connection := SvData.Adoc;
    tempAdq.LockType := ltBatchOptimistic;
    Try
      With tempAdq Do Begin
        Close;
        Sql.Clear;
        Sql.Add('Select Distinct 客户名称 From 信用证条款 ');
        Sql.Add('Where ((制单员名称=''' + ParentNode.Text + ''') OR (业务员名称=''' + ParentNode.Text + '''))');
        If (Chk1.Checked) And (YearOf(cxDateEdit1.Date) > 1910) Then Begin
          SQL.Add(' and (Convert(varchar(8),发票日期,112)>=' + AddYH(cxDateEdit1.Date) + ')');
        End;
        If (Chk2.Checked) And (YearOf(cxDateEdit2.Date) > 1910) Then Begin
          SQL.Add(' and (Convert(varchar(8),发票日期,112)<=' + AddYH(cxDateEdit2.Date) + ')');
        End;
        If Condition <> '' Then
          Sql.Add(' and ' + Condition);
        Open;
        While Not Eof Do Begin
          CurNode := TreeView.Items.AddChild(ParentNode, trim(fields[0].asstring));
          CurNode.StringData := Condition + ' and (客户名称=''' + CurNode.text + ''')';
          CurNode.ImageIndex := 0;
          CurNode.SelectedIndex := 1;
          Next;
        End;
      End;
    Finally
      tempAdq.Close;
      tempAdq.free;
    End;
  End;

Begin
  tempAdq := TAdoQuery.Create(Nil);
  tempAdq.Connection := SvData.Adoc;
  tempAdq.LockType := ltBatchOptimistic;
  Try
    With tempAdq Do Begin
      Close;
      Sql.Clear;
      Sql.Add('Select DISTINCT 制单员名称 From 信用证条款 ');
      If Condition <> '' Then
        Sql.Add(' where  (' + Condition + ')');
      Open;
      While Not Eof Do Begin
        If Assigned(ParentNode) Then
          CurNode := TreeView.Items.AddChild(ParentNode, trim(fields[0].asstring))
        Else
          CurNode := TreeView.Items.AddChild(Nil, trim(fields[0].asstring));
        CurNode.ImageIndex := 0;
        CurNode.SelectedIndex := 1;
        If Condition <> '' Then Begin
          CurNode.StringData := Condition + ' and ((制单员名称=''' + CurNode.text + ''') OR (业务员名称=''' + CurNode.text + '''))';
          CreateClientSubNode(CurNode, CurNode.StringData)
        End
        Else Begin
          CurNode.StringData := '((制单员名称=''' + CurNode.text + ''') OR (业务员名称=''' + CurNode.text + '''))';
          CreateClientSubNode(CurNode, CurNode.StringData);
        End;
        Next;
      End;
    End;
  Finally
    tempAdq.Close;
    tempAdq.free;
  End;
End;

Procedure TFrmOpenBill.TreeViewChange(TreeView: TfcCustomTreeView;
  Node: TfcTreeNode);
Begin
  If Node = Nil Then exit;
  ListBillInfo(Node);
End;

Procedure TFrmOpenBill.ListBillInfo(Node: TfcTreeNode); //在ListView中列出发票信息
Var
  I: Integer;
  NewColumn: TListColumn;
  ListItem: TListItem;
  SelectStr, SC: String;
Begin
  SC := '';
  If SC <> '' Then
    SelectStr := Node.StringData + ' and (' + SC + ')'
  Else
    SelectStr := Node.StringData;

  With adqBillInfo Do Begin
    close;
    sql.Clear;
    sql.Add('Select 发票号,发票日期,核销单号,合同号,客户名称,议付总金额 as 总金额,客户订单号,锁定 as 是否签审,制单员名称 From 信用证条款 ');
    SQL.Add('Where (1=1)');
    If (Chk1.Checked) And (YearOf(cxDateEdit1.Date) > 1910) Then Begin
      SQL.Add(' and (Convert(varchar(8),发票日期,112)>=' + AddYH(cxDateEdit1.Date) + ')');
    End;
    If (Chk2.Checked) And (YearOf(cxDateEdit2.Date) > 1910) Then Begin
      SQL.Add(' and (Convert(varchar(8),发票日期,112)<=' + AddYH(cxDateEdit2.Date) + ')');
    End;
    If SelectStr <> '' Then
      Sql.Add(' and (' + SelectStr + ')');

    open;
    Self.Caption := '打开单证    [当前列表共' + InttoStr(RecordCount) + '条项目]';
    LabelCaption.Caption := Self.Caption;
    ListViewBillInfo.Items.BeginUpdate;
    ListViewBillInfo.Items.Clear;
    ListViewBillInfo.Columns.Clear;

    For i := 0 To FieldCount - 2 Do Begin
      NewColumn := ListViewBillInfo.Columns.Add;
      NewColumn.Caption := trim(Fields[i].FullName);
      Newcolumn.Width := 100;
    End;

    While Not eof Do Begin
      ListItem := ListViewBillInfo.Items.Add;
      ListItem.Caption := trim(Fields[0].asstring);
      If FieldByName('是否签审').AsBoolean Then
        ListItem.ImageIndex := 1
      Else
        ListItem.ImageIndex := 0;
      For i := 1 To FieldCount - 2 Do
        ListItem.SubItems.Add(Trim(Fields[i].asstring));
      next;
    End;
    ListViewBillInfo.Items.EndUpdate;
  End;

End;

Procedure TFrmOpenBill.FormShow(Sender: TObject);
Var
  i, k: integer;
Begin
  FreshCombobox(FphBox.Properties.LookupItems, '信用证条款', '发票号', '');
  RefreshTree;
  If TreeView.Items.Count > 0 Then Begin
    k := 0;
    TreeView.Items[0].Selected := True;
    For i := 0 To TreeView.Items.Count - 1 Do
      If (TreeView.Items[i].Level = 0) And
        (TreeView.Items[i].Text = PUserName) Then Begin
        k := i;
        break;
      End;
    If k > 0 Then
      TreeView.Items[k].Selected := True;
  End;

End;

Procedure TFrmOpenBill.ListViewBillInfoColumnClick(Sender: TObject;
  Column: TListColumn);
Var
  i: integer;
Begin
  ColumnToSort := Column.Index;
  If Column.ImageIndex = -1 Then
    Cur := 1
  Else
    Cur := -Cur;

  Case Column.ImageIndex Of
    -1: Column.ImageIndex := 2;
    2: Column.ImageIndex := 3;
    3: Column.ImageIndex := 2;
  End;

  For i := 0 To ListViewBillInfo.Columns.Count - 1 Do
    If i <> ColumnToSort Then
      ListViewBillInfo.Columns[i].ImageIndex := -1;

  (Sender As TCustomListView).AlphaSort;

End;

Procedure TFrmOpenBill.ListViewBillInfoCompare(Sender: TObject; Item1,
  Item2: TListItem; Data: Integer; Var Compare: Integer);
Var
  ix: Integer;
Begin
  If ColumnToSort = 0 Then
    If Cur > 0 Then
      Compare := CompareText(Item1.Caption, Item2.Caption)
    Else
      Compare := CompareText(Item2.Caption, Item1.Caption)
  Else Begin
    ix := ColumnToSort - 1;
    If Cur > 0 Then
      Compare := CompareText(Item1.SubItems[ix], Item2.SubItems[ix])
    Else
      Compare := CompareText(Item2.SubItems[ix], Item1.SubItems[ix])
  End;

End;

Procedure TFrmOpenBill.Panel1DblClick(Sender: TObject);
Begin
  If TreeView.Selected <> Nil Then
    showmessage(TreeView.Selected.StringData);
End;

Procedure TFrmOpenBill.ListViewBillInfoSelectItem(Sender: TObject;
  Item: TListItem; Selected: Boolean);
Begin
  lblBillNo.Caption := '';
  If Item <> Nil Then Begin
    If Selected Then
      lblBillNo.Caption := Item.Caption;
  End;
End;

Procedure TFrmOpenBill.N4Click(Sender: TObject);
Var
  Ntag: Integer;
Begin
  Ntag := (Sender As TMenuItem).Tag;
  (Sender As TMenuItem).Checked := True;
  Case Ntag Of
    11: ListViewBillInfo.ViewStyle := VsIcon;
    12: ListViewBillInfo.ViewStyle := VsSmallIcon;
    13: ListViewBillInfo.ViewStyle := VsList;
    14: ListViewBillInfo.ViewStyle := VsReport;
  End;

End;

Procedure TFrmOpenBill.ListViewBillInfoDblClick(Sender: TObject);
Begin
  If ListViewBillInfo.Selected = Nil Then exit;
  BtnOpen.Click;

End;

Procedure TFrmOpenBill.BtnOpenClick(Sender: TObject);
Begin
  If (lblBillNo.Caption = '') Or (lblBillNo.Caption = '[单证号]') Then Begin
    showmessage('请选择发票号!');
    ModalResult := mrnone;
    exit;
  End;
  ModalResult := mrOK;
End;

Procedure TFrmOpenBill.BtnCopyClick(Sender: TObject);
Var
  NewINVNO: String;
  CID: String;
  ClickedOK: Boolean;

Begin
  If (lblBillNo.Caption = '') Or (lblBillNo.Caption = '[单证号]') Then Begin
    showmessage('请选择要用于复制的源单证数据发票号!');
    exit;
  End;

  CID := GetFldValue('信用证条款','客户简称','发票号=''' + lblBillNo.Caption + '''');
  If CID = '' Then Begin
    showmessage('发票号:[' + lblBillNo.Caption + '] 的数据信息没有客户简称,当前操作失败!');
    exit;
  End;

  NewINVNO := FrmBillInput.GetNewInvoiceNo(CID);

  ClickedOK := InputQuery('复制单证数据:', '请确认新的发票号码:', NewInvNO);

  NewInvNo := trim(NewInvNo);
  If (ClickedOK = False) Then exit;

  if FldValueExist('信用证条款', '发票号',NewINVNO) then begin
    Showmessage('发票号 [' + NewINVNO + '] 的单证数据已经存在!复制操作失败!');
    Exit;
  End;

  If BillSaveAs(lblBillNo.Caption, NewINVNO) Then Begin //保存单证成功
    lblBillNo.Caption := NewINVNo;
    BtnOpen.Click;
  End;
End;

Function TFrmOpenBill.BillSaveAs(OldNo, NewNo: String): Boolean; //保存单证
Var
  AdoBill, AdoMx1, AdoMx2,AdoFreight, AdoFreightPort: TAdoDataSet;
  AimBill, AimMx1, AimMx2, AimFreight, AimFreightPort: TAdoDataSet;
  Progress: TFrmZProgress;
  RecCount, Cnt: Integer;
Begin
  Result := False;
  AdoBill := TAdoDataSet.Create(Self);
  AdoFreight := TAdoDataSet.Create(Self);
  AdoFreightPort := TAdoDataSet.Create(Self);
  AdoMx1 := TAdoDataSet.Create(Self);
  AdoMx2 := TAdoDataSet.Create(Self);

  AimBill := TAdoDataSet.Create(Self);
  AimFreight := TAdoDataSet.Create(Self);
  AimFreightPort := TAdoDataSet.Create(Self);
  AimMx1 := TAdoDataSet.Create(Self);
  AimMx2 := TAdoDataSet.Create(Self);

  Progress := TFrmZProgress.Create(Self);
  Progress.FormStyle := fsStayOnTop;
  Progress.lblState.Caption := '状态';
  Progress.BtnCancel.Enabled := False;
  Progress.Show;
  Application.ProcessMessages;
  Try
    Progress.ShowState('正在生成被复制的数据...'); // 1..
    Progress.ProgressBar.Position := 1;
    Progress.ProgressBar.Update;

    With AdoBill Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 信用证条款  where 发票号=''' + OldNo + '''';
      Open;
    End;

    With AdoFreightPort Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 货运港口信息  where 发票号=''' + OldNo + '''';
      Open;
    End;

    With AdoFreight Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 统计资料  where 发票号=''' + OldNo + '''';
      Open;
    End;

    With AdoMx1 Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 明细数据一 where 发票号=''' + OldNo + ''' order by 序号';
      Open;
    End;
    RecCount := AdoMx1.RecordCount + 5;

    With AdoMx2 Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 明细数据二 where 发票号=''' + OldNo + ''' order by 序号';
      Open;
    End;

    RecCount := RecCount + AdoMx2.RecordCount;

    Progress.ShowState('正在生成目标数据...'); //2..
    Progress.ProgressBar.Position := Round((1 / RecCount) * 100);
    Progress.ProgressBar.Update;

    //打开目标数据源
    With AimBill Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 信用证条款  where 发票号=''' + NewNo + '''';
      Open;
    End;

    With AimFreightPort Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 货运港口信息  where 发票号=''' + NewNo + '''';
      Open;
    End;

    With AimFreight Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 统计资料  where 发票号=''' + NewNo + '''';
      Open;
    End;

    With AimMx1 Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 明细数据一 where 发票号=''' + NewNo + ''' order by 序号';
      Open;
    End;

    With AimMx2 Do Begin
      Connection := SvData.ADOC;
      LockType := ltBatchOptimistic;
      CommandText := 'Select * from 明细数据二 where 发票号=''' + NewNo + ''' order by 序号';
      Open;
    End;

    Progress.ShowState('正在复制数据...1/4'); //3...
    Progress.ProgressBar.Position := Round((2 / RecCount) * 100);
    Progress.ProgressBar.Update;

    //进行数据拷贝
    if AimBill.RecordCount=0 then begin
      AimBill.Append;
      SampleData(AimBill, '发票号', NewNo);
    end;
    CopyRecord(AdoBill, AimBill, '发票号,ID');
    //进行差异数据更改
    With AimBill Do Begin
      First;
      SampleData(AimBill, '发票号', NewNo);
      SampleData(AimBill, '发票日期', Date, True);
      SampleData(AimBill, '制单部门编号', PbmBh);
      SampleData(AimBill, '制单部门名称', Pbmmc);
      SampleData(AimBill, '制单员编号', PuserId);
      SampleData(AimBill, '制单员名称', PuserName);
      SampleData(AimBill, '锁定', False);
      SampleData(AimBill, '锁定人', '');
      SampleData(AimBill, '出货状态', '');
      If state In [dsInsert, dsEdit] Then Post;
      Next;
      While Not Eof Do
        Delete;
      First;
    End;

    Progress.ShowState('正在复制数据...2/4'); //3...
    Progress.ProgressBar.Position := Round((3 / RecCount) * 100);
    Progress.ProgressBar.Update;
    if AimFreightPort.RecordCount=0 then begin
      AimFreightPort.Append;
      SampleData(AimFreightPort, '发票号', NewNo);
    end;
    CopyRecord(AdoFreightPort, AimFreightPort, '发票号,ID');
    With AimFreightPort Do Begin
      First;
      SampleData(AimFreightPort, '发票号', NewNo);
      If state In [dsInsert, dsEdit] Then Post;
      Next;
      While Not Eof Do
        Delete;
      First;
    End;

    Progress.ShowState('正在复制数据...3/4'); //3...
    Progress.ProgressBar.Position := Round((4 / RecCount) * 100);
    Progress.ProgressBar.Update;
    if AimFreight.RecordCount=0 then begin
      AimFreight.Append;
      SampleData(AimFreight, '发票号', NewNo);
    end;
    CopyRecord(AdoFreight, AimFreight, '发票号,ID');
    With AimFreight Do Begin
      First;
      SampleData(AimFreight, '发票号', NewNo);
      If State In [dsInsert, dsEdit] Then Post;
      Next;
      While Not Eof Do
        Delete;
      First;
    End;

    Progress.ShowState('正在处理数据复制...4/4'); //3...
    Progress.ProgressBar.Position := Round((5 / RecCount) * 100);
    Progress.ProgressBar.Update;
    Cnt := 4;
    with AimMx1 do begin
      First;
      while not Eof do Delete;  //删除以前的数据;其实应该没有数据
    end;
    With AdoMx1 Do Begin
      First;
      While Not eof Do Begin
        Inc(Cnt);
        Progress.ProgressBar.Position := Round((Cnt / RecCount) * 100);
        Progress.ProgressBar.Update;
        AimMx1.Append;
        CopyRecord(AdoMx1, AimMx1, '发票号,ID');
        SampleData(AimMx1, '发票号', NewNo);
        If State In [dsInsert, dsEdit] Then Post;
        Next;
      End;
    End;

    with AimMx2 do begin
      First;
      while not Eof do Delete;  //删除以前的数据;其实应该没有数据
    end;
    With AdoMx2 Do Begin
      First;
      While Not eof Do Begin
        Inc(Cnt);
        Progress.ProgressBar.Position := Round((Cnt / RecCount) * 100);
        Progress.ProgressBar.Update;
        AimMx2.Append;
        CopyRecord(AdoMx2, AimMx2, '发票号,ID');
        SampleData(AimMx2, '发票号', NewNo);
        If State In [dsInsert, dsEdit] Then Post;
        Next;
      End;
    End;

    Progress.ShowState('正在保存复制的数据...'); //3...
    Progress.ProgressBar.Position := Round(((RecCount-1) / RecCount) * 100);
    Progress.ProgressBar.Update;

    //更新加服务器
    With SvData.ADOC Do Begin
      Try
        BeginTrans;
        AimBill.UpdateBatch;
        AimFreightPort.UpdateBatch;
        AimFreight.UpdateBatch;
        AimMx1.UpdateBatch;
        AimMx2.UpdateBatch;

        CommitTrans;

        Result := True;
      Except
        Raise;
        RollbackTrans;
      End;
    End;

    //关闭数据集
    AdoBill.Close;
    AdoMx1.Close;
    AdoMx2.Close;
    AdoFreightPort.Close;
    AdoFreight.Close;

    AimBill.Close;
    AimMx1.Close;
    AimMx2.Close;
    AimFreightPort.Close;
    AimFreight.Close;

    Progress.ProgressBar.Position := 100;
    Progress.ProgressBar.Update;
    Progress.BtnCancel.Click;

  Finally
    If Assigned(Progress) Then Progress.free;

    If Assigned(AdoBill) Then AdoBill.Free;
    If Assigned(AdoMx1) Then AdoMx1.Free;
    If Assigned(AdoFreightPort) Then AdoFreightPort.Free;
    If Assigned(AdoFreight) Then AdoFreight.Free;

    If Assigned(AimBill) Then AimBill.Free;
    If Assigned(AimMx1) Then AimMx1.Free;
    If Assigned(AimFreightPort) Then AimFreightPort.Free;
    If Assigned(AimFreight) Then AimFreight.Free;

  End;

End;

Procedure TFrmOpenBill.FphBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  aFph: String;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  aFph := VarAsType(DisplayValue, VarString);
  If FldValueExist('信用证条款', '发票号', aFPH) = False Then Begin
    ErrorText := '发票号[' + aFph + ']不存在,请重新输入!或按ESC键取消';
    Error := True;
    Exit;
  End;
  lblBillNo.Caption := aFph;
  If MessageDlg('您需要打开发票号[' + aFph + ']吗?', mtConfirmation, [MbYes, MbCancel], 0) = MrYes Then Begin
    BtnOpen.Click;
  End;
End;

Procedure TFrmOpenBill.SeeMnuClick(Sender: TObject);
Var
  Value, SCondition: String;
  NewColumn: TListColumn;
  ListItem: TListItem;
  i: Integer;
Begin
  If InputQuery('查找', '单证号码', Value) = False Then Exit;
  If (pos('A', PJob) > 0) Or (pos('B', PJob) > 0) Then
    SCondition := ''
  Else Begin
    If (pos('C', PJob) > 0) Then
      SCondition := ' ((制单部门名称=''' + Pbmmc + ''') Or (部门名称=''' + PBMMC + '''))'
    Else
      SCondition := ' ((制单员名称=''' + PuserName + ''') Or (业务员名称=''' + PUserName + '''))';
  End;
  If SCondition <> '' Then SCondition := SCondition + ' and ';
  SCondition := SCondition + '(发票号 Like ''%' + Value + '%'')';

  With adqBillInfo Do Begin
    If Active Then Close;
    SQL.Clear;
    SQL.Add('Select 发票号,发票日期,合同号,客户名称,议付总金额 as 总金额,客户订单号,锁定 as 是否签审,制单员名称 From 信用证条款 ');
    SQL.Add(' Where  (' + SCondition + ')');
    Open;
    Self.Caption := '打开单证    [当前列表共' + InttoStr(RecordCount) + '条项目]';
    LabelCaption.Caption := Self.Caption;
    ListViewBillInfo.Items.BeginUpdate;
    ListViewBillInfo.Items.Clear;
    ListViewBillInfo.Columns.Clear;

    For i := 0 To FieldCount - 2 Do Begin
      NewColumn := ListViewBillInfo.Columns.Add;
      NewColumn.Caption := trim(Fields[i].FullName);
      Newcolumn.Width := 100;
    End;

    While Not eof Do Begin
      ListItem := ListViewBillInfo.Items.Add;
      ListItem.Caption := trim(Fields[0].asstring);
      If FieldByName('是否签审').AsBoolean Then
        ListItem.ImageIndex := 1
      Else
        ListItem.ImageIndex := 0;

      For i := 1 To FieldCount - 2 Do
        ListItem.SubItems.Add(Trim(Fields[i].asstring));
      next;
    End;
    ListViewBillInfo.Items.EndUpdate;
  End;
End;

Procedure TFrmOpenBill.FormKeyDown(Sender: TObject; Var Key: Word;
  Shift: TShiftState);
Begin
  If Key = VK_F3 Then SeeMnu.Click;
End;

Procedure TFrmOpenBill.GoBtnClick(Sender: TObject);
Var
  oldNode: TfcTreeNode;
Begin
  RefreshTree(0);
  oldNode := TreeView.Selected;
  If oldNode = Nil Then oldNode := TreeView.Items.GetFirstNode;
  If oldNode <> Nil Then Begin
    ListBillInfo(oldNode);
  End;
End;

Procedure TFrmOpenBill.Chk1Click(Sender: TObject);
Begin
  cxDateEdit1.Enabled := Chk1.Checked;
  GoBtn.Click;
End;

Procedure TFrmOpenBill.Chk2Click(Sender: TObject);
Begin
  cxDateEdit2.Enabled := Chk2.Checked;
  GoBtn.Click;
End;

Procedure TFrmOpenBill.cxDateEdit1PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Begin
  GoBtn.Click;
End;

Procedure TFrmOpenBill.cxDateEdit1PropertiesEditValueChanged(
  Sender: TObject);
Begin
  GoBtn.Click;
End;

End.

