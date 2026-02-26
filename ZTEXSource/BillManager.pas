Unit BillManager;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, ImgList, ToolWin, ComCtrls, Menus, Buttons, Db, ADODB,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  Variants, cxGraphics;

Type
  TWhichBorder = (wbTop, wbLeft, wbRight, wbBottom, wbLeftTop, wbLeftBottom, wbRightTop,
    wbRightBottom, wbNone);
  TzypNeoBorderIcons = Array[1..3] Of Boolean;
  TFrmBillManager = Class(TForm)
    ImageTop: TImage;
    ImageLeft: TImage;
    ImageLeftTop: TImage;
    ImageRightTop: TImage;
    ImageRight: TImage;
    ImageBottom: TImage;
    LabelCaption: TLabel;
    ImageIcon: TImage;
    PanelBkGnd: TPanel;
    ImageMax: TImage;
    ImageMin: TImage;
    ImageNormal: TImage;
    ImageClose: TImage;
    ImageDeactiveLeftTop: TImage;
    ImageDeactiveTop: TImage;
    ImageDeactiveRightTop: TImage;
    ImageActiveTop: TImage;
    ImageActiveLeftTop: TImage;
    ImageActiveRightTop: TImage;
    ImageActiveMenubar: TImage;
    ImageDeactiveMenubar: TImage;
    ImageLeftBottom: TImage;
    ImageRightBottom: TImage;
    Panel1: TPanel;
    TreeBtn: TSpeedButton;
    AllBtn: TSpeedButton;
    Bevel1: TBevel;
    LargeIconBtn: TSpeedButton;
    SmallIconBtn: TSpeedButton;
    ListIconBtn: TSpeedButton;
    ReportListBtn: TSpeedButton;
    Bevel2: TBevel;
    SpeedButton1: TSpeedButton;
    TreeImageList: TImageList;
    ToolBarImageList: TImageList;
    ImageLarge: TImageList;
    ImageSmall: TImageList;
    BillTbl: TADODataSet;
    BillTjTbl: TADODataSet;
    Splitter1: TSplitter;
    TreeView: TTreeView;
    ListView1: TListView;
    Label1: TLabel;
    FphBox: TcxComboBox;
    Procedure FormCreate(Sender: TObject);
    Procedure FormResize(Sender: TObject);
    Procedure ImageCloseClick(Sender: TObject);
    Procedure ImageMinClick(Sender: TObject);
    Procedure ImageNormalClick(Sender: TObject);
    Procedure ImageMaxClick(Sender: TObject);
    Procedure ImageTopDblClick(Sender: TObject);
    Procedure SetCanResize(value: Boolean);
    Function GetcanResize: Boolean;
    Procedure SetBorderIcons;
    Procedure ImageTopMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure ImageTopMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure ImageTopMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    Procedure ImageIconDblClick(Sender: TObject);
    Procedure FormCanResize(Sender: TObject; Var NewWidth,
      NewHeight: Integer; Var Resize: Boolean);
    Procedure TreeViewMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure ListView1DblClick(Sender: TObject);
    Procedure TreeBtnClick(Sender: TObject);
    Procedure AllBtnClick(Sender: TObject);
    Procedure LargeIconBtnClick(Sender: TObject);
    Procedure SpeedButton1Click(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure ListView1ColumnClick(Sender: TObject; Column: TListColumn);
    Procedure ListView1Compare(Sender: TObject; Item1, Item2: TListItem;
      Data: Integer; Var Compare: Integer);
    Procedure FphBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
  Private
    { Private declarations }
    FCanResize, FisDown: Boolean;
    FDetax, FDetaY: Integer;
    FP, FOldP: TPoint;
    FzypNeoBorderIcons: TZypNeoBorderIcons;
  Public
    { Public declarations }
    Procedure CheckDefault; //如果为空设置默认的选项
    Function GetNodeParentPath(Tnode: TTreeNode): String; //返回树的父路径
    Function AutoSetNode(Path, Caption: String; ImageIndex: Integer): TtreeNode;
    Function FindParent(Path: String): TtreeNode;
    Procedure SetTblFilter(FiltNode: TtreeNode);
    Procedure FreshItemByTable;
  Public
    { Public declarations }
    TreeFld, ListFld, WidthList: TStrings;
    SelectedFph: String; //被选择的发票号

    Procedure RefreshTree; //根据分组刷新树
    Procedure WndProc(Var Msg: TMessage); Override;
    Procedure WMNCHitTest(Var Msg: TWMNCHitTest); Message WM_NCHITTEST;

  End;

Function GetBillFph: String;

Var
  FrmBillManager: TFrmBillManager;
  ColumnToSort: Integer;
  Cur: Integer = -1;

Const
  CnMon: Array[1..12] Of String = ('一月', '二月', '三月', '四月', '五月',
    '六月', '七月', '八月', '九月', '十月', '十一月', '十二月');

Implementation

Uses MyPublic, Sv_Data, BillTreeSet;

{$R *.DFM}
Const
  cTopHeight = 50;
  cRightTopWidth = 97;
  cLeftWidth = 10;
  cRightWidth = 10;
  cBottomHeight = 12;
  cMaxWidth = 1024;
  cMaxHeight = 768;
  cMinWidth = 300;
  cMinHeight = 200;
  cPenWidth = 3;
  cIconTop = 6;

Function GetBillFph: String;
Begin
  Result := '';
  With TFrmBillManager.Create(Application) Do Begin
    If ShowModal = MrOk Then Begin
      Result := Trim(SelectedFph);
    End;
    Free;
  End;
End;

Procedure TFrmBillManager.WMNCHitTest(Var Msg: TWMNCHitTest);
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

Procedure TFrmBillManager.SetBorderIcons;
Begin
  Case BorderStyle Of
    bsToolWindow,
      bsSizeToolWin,
      bsDialog: Begin
        FzypNeoBorderIcons[1] := True;
        FzypNeoBorderIcons[2] := False;
        FzypNeoBorderIcons[3] := False;
        ImageIcon.Visible := False;
        ImageIcon.Enabled := False;
      End;
    bsNone: {//虽然设为bsNone，但是仍然有Caption栏，如果连Caption栏都不想要的话，} Begin //老兄，我劝你还是不要用我的这个Form了。
        FzypNeoBorderIcons[1] := False;
        FzypNeoBorderIcons[2] := False;
        FzypNeoBorderIcons[3] := False;
        ImageIcon.Visible := False;
        ImageIcon.Enabled := False;
      End;
    Else
      FzypNeoBorderIcons[1] := True;
      FzypNeoBorderIcons[2] := True;
      FzypNeoBorderIcons[3] := True;
      ImageIcon.Visible := True;
      ImageIcon.Enabled := True;
  End;
  If biSystemMenu In BorderIcons Then Begin
    FzypNeoBorderIcons[1] := FzypNeoBorderIcons[1] And True;
    FzypNeoBorderIcons[2] := FzypNeoBorderIcons[2] And True;
    FzypNeoBorderIcons[3] := FzypNeoBorderIcons[3] And True;
    ImageIcon.Visible := ImageIcon.Visible And True;
    ImageIcon.Enabled := ImageIcon.Enabled And True;
  End
  Else Begin
    FzypNeoBorderIcons[1] := FzypNeoBorderIcons[1] And False;
    FzypNeoBorderIcons[2] := FzypNeoBorderIcons[2] And False;
    FzypNeoBorderIcons[3] := FzypNeoBorderIcons[3] And False;
    ImageIcon.Visible := ImageIcon.Visible And False;
    ImageIcon.Enabled := ImageIcon.Enabled And False;
  End;
  If biMinimize In BorderIcons Then Begin
    FzypNeoBorderIcons[3] := FzypNeoBorderIcons[3] And True;
  End
  Else Begin
    FzypNeoBorderIcons[3] := FzypNeoBorderIcons[3] And False;
  End;
  If biMaximize In BorderIcons Then Begin
    FzypNeoBorderIcons[2] := FzypNeoBorderIcons[2] And True;
  End
  Else Begin
    FzypNeoBorderIcons[2] := FzypNeoBorderIcons[2] And False;
  End;
  ImageClose.Visible := FzypNeoBorderIcons[1];
  ImageClose.Enabled := FzypNeoBorderIcons[1];
  ImageMax.Visible := FzypNeoBorderIcons[2];
  ImageMax.Enabled := FzypNeoBorderIcons[2];
  ImageMin.Visible := FzypNeoBorderIcons[3];
  ImageMin.Enabled := FzypNeoBorderIcons[3];
End;

Procedure TFrmBillManager.SetCanResize(value: Boolean);
Begin
  If FCanResize <> value Then FCanResize := value;
End;

Function TFrmBillManager.GetcanResize;
Begin
  Result := FCanResize;
End;

Procedure TFrmBillManager.WndProc(Var Msg: TMessage);
Begin
  Inherited WndProc(Msg);
  If Msg.Msg = WM_ACTIVATE Then Begin
    Case Msg.WParamLo Of
      WA_ACTIVE, WA_CLICKACTIVE: Begin
          ImageTop.Picture := ImageActiveTop.Picture;
          ImageLeftTop.Picture := ImageActiveLeftTop.Picture;
          ImageRightTop.Picture := ImageActiveRightTop.Picture;
        End;
      WA_INACTIVE: Begin
          ImageLeftTop.Picture := ImageDeactiveLeftTop.Picture;
          ImageTop.Picture := ImageDeactiveTop.Picture;
          ImageRightTop.Picture := ImageDeactiveRightTop.Picture;
        End;
    End;
  End;
End;

Procedure TFrmBillManager.FormCreate(Sender: TObject);
Begin
  PanelBKGND.Color := TColor($00CFCFCF);
  //因为PanelBGNND是应用程序的所有控件的平台，因此它的大小应决定窗体的大小
  Width := PanelBKGND.Width + cLeftWidth + cRightWidth;
  Height := PanelBKGND.Height + cTopHeight + cBottomHeight - 2;
  LabelCaption.Caption := Caption;
  SetBorderIcons;
  If (BorderStyle = bsSizeable) Or (BorderStyle = bsSizeToolWin) Then {//窗体是否允许改变大小} Begin
    SetCanResize(True);
  End
  Else Begin
    SetCanResize(False);
  End;
  BorderStyle := bsNone;
  FormResize(Sender);

  If BillTbl.Active Then BillTbl.Close;
  TreeFld := TStringList.Create;
  ListFld := TStringList.Create;
  WidthList := TStringList.Create;
End;

Procedure TFrmBillManager.FormResize(Sender: TObject);
Var
  i: Integer;
  OldView: TViewStyle;
Begin
  PanelBKGND.Left := cLeftWidth;
  PanelBKGND.Top := cTopHeight;
  PanelBKGND.Width := ClientWidth - cLeftWidth - cRightWidth;
  PanelBKGND.Height := ClientHeight - cTopHeight - cBottomHeight + 2;
  ImageTop.Left := 0;
  ImageTop.Top := 0;
  ImageTop.Width := ClientWidth;
  ImageBottom.Width := ClientWidth;
  ImageBottom.Top := ClientHeight - cBottomHeight;
  ImageBottom.Left := 0;
  ImageRightTop.Left := ClientWidth - cRightTopWidth;
  ImageRightTop.top := 0;
  ImageRight.Height := ClientHeight;
  ImageRight.Top := ImageActiveRightTop.Height;
  ImageRight.Left := ClientWidth - cRightWidth;
  ImageLeftBottom.left := 0;
  ImageLeftBottom.Top := ClientHeight - cBottomHeight;
  ImageRightBottom.Top := ClientHeight - cBottomHeight;
  ImageRightBottom.Left := ClientWidth - cRightWidth;
  ImageLeftTop.Left := 0;
  ImageLeftTop.Top := 0;
  ImageLeft.Height := ClientHeight;
  ImageLeft.Top := ImageLeftTop.Top + ImageLeftTop.Height;
  ImageMin.top := cIconTop;
  ImageMax.top := cIconTop;
  ImageNormal.Top := cIconTop;
  ImageClose.top := cIconTop;
  i := 1;
  If FzypNeoBorderIcons[1] Then Begin
    ImageClose.Left := Width - 3 - i * 17 - 2;
    Inc(i);
  End;
  If FzypNeoBorderIcons[2] Then Begin
    ImageMax.Left := Width - 3 - i * 17 - 2;
    ImageNormal.Left := ImageMax.Left;
    Inc(i);
  End;
  If FzypNeoBorderIcons[3] Then Begin
    ImageMin.Left := Width - 3 - i * 17 - 2;
  End;
  If FzypNeoBorderIcons[2] Then
    If WindowState = wsMaximized Then Begin
      ImageNormal.Enabled := True;
      ImageNormal.Visible := True;
      ImageMax.Enabled := False;
      ImageMax.Visible := False;
    End
    Else Begin
      ImageNormal.Enabled := False;
      ImageNormal.Visible := False;
      ImageMax.Enabled := True;
      Imagemax.Visible := True;
    End;
  OldView := ListView1.ViewStyle;
  If OldView = vsReport Then
    ListView1.ViewStyle := vsIcon
  Else
    ListView1.ViewStyle := vsReport;
  ListView1.ViewStyle := OldView;
  ListView1.Update;

End;

Procedure TFrmBillManager.ImageCloseClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmBillManager.ImageMinClick(Sender: TObject);
Begin
  If Application.MainForm = Self Then
    Application.Minimize //Change here!!!
  Else
    WindowState := wsMinimized;
End;

Procedure TFrmBillManager.ImageNormalClick(Sender: TObject);
Begin
  WindowState := wsNormal;
End;

Procedure TFrmBillManager.ImageMaxClick(Sender: TObject);
Begin
  WindowState := wsMaximized;
End;

Procedure TFrmBillManager.ImageTopDblClick(Sender: TObject);
Begin
  If WindowState <> wsMaximized Then
    WindowState := wsMaximized
  Else
    WindowState := wsNormal;
End;

Procedure TFrmBillManager.ImageTopMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  FisDown := True;
  GetCursorPos(FOldP);
End;

Procedure TFrmBillManager.ImageTopMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
Begin
  If Not FisDown Then exit;
  GetCursorPos(Fp);
  FDetaX := Fp.x - Foldp.x;
  FDetaY := FP.y - FOldP.y;
  SetBounds(Left + FDetaX, Top + FDetaY, Width, Height);
  GetCursorPos(FOldP);
End;

Procedure TFrmBillManager.ImageTopMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
Begin
  FisDown := false;
End;

Procedure TFrmBillManager.ImageIconDblClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmBillManager.FormCanResize(Sender: TObject; Var NewWidth,
  NewHeight: Integer; Var Resize: Boolean);
Begin
  If NewWidth >= cMaxWidth Then NewWidth := cMaxWidth;
  If NewWidth <= cMinWidth Then NewWidth := cMinWidth;
  If NewHeight >= cMaxHeight Then NewHeight := cMaxHeight;
  If NewHeight <= cMinHeight Then NewHeight := cMinHeight;
End;

Procedure TFrmBillManager.CheckDefault; //如果为空设置默认的选项
Var
  i, Cut: integer;
  RegTreeFld: String;
  RegListFld: String;
  RegWidth: String;

  Procedure ReLoadStrings(Strl: TStrings; FreshStr: String);
  Var
    j: Integer;
    ll: String;
  Begin
    Strl.Clear;
    ll := '';
    For j := 1 To Length(FreshStr) Do Begin
      If FreshStr[j] = ',' Then Begin
        ll := Trim(ll);
        If ll <> '' Then Strl.Add(Ll);
        ll := '';
      End
      Else
        ll := ll + FreshStr[j];
    End;
    ll := Trim(ll);
    If ll <> '' Then Strl.Add(Ll);
  End;
Begin
  RegTreeFld := Trim(GetReg('', '目录树显示字段'));
  RegListFld := Trim(GetReg('', '数据显示字段'));
  RegWidth := Trim(GetReg('', '数据显示宽度'));
  ReLoadStrings(TreeFld, RegTreeFld);
  ReLoadStrings(ListFld, RegListFld);
  ReLoadStrings(WidthList, RegWidth);

  If TreeFld.Count = 0 Then Begin
    TreeFld.Add('年');
    //    TreeFld.Add('月');
    //    TreeFld.Add('部门名称');
      //  TreeFld.Add('业务员名称');  modified by zmj
    TreeFld.Add('制单员名称');

  End;
  If ListFld.Count = 0 Then Begin
    ListFld.Add('发票号');
    ListFld.Add('合同号');
    ListFld.Add('客户订单号');
    ListFld.Add('收货人');
    ListFld.Add('总数量');
    ListFld.Add('总金额');
  End;
  Cut := ListFld.Count - WidthList.Count;
  For i := 0 To Cut Do Begin
    WidthList.Add('80');
  End;
End;

Function TFrmBillManager.GetNodeParentPath(Tnode: TTreeNode): String; //返回树的父路径
Var
  t, v: TtreeNode;
  Path: String;
Begin
  Path := '';
  v := Tnode;
  While True Do Begin
    t := v.Parent;
    If T = Nil Then Break;
    If Path <> '' Then Path := '\' + Path;
    Path := Trim(t.Text) + Path;
    v := t;
  End;
  Result := Path;
End;

Function TFrmBillManager.FindParent(Path: String): TtreeNode;
Var
  i: Integer;
  Spath: String;
Begin
  Result := Nil;
  For i := 0 To TreeView.Items.Count - 1 Do Begin
    SPath := Trim(GetNodeParentPath(TreeView.Items[i]));
    If SPath <> '' Then Spath := Spath + '\';
    Spath := Spath + Trim(TreeView.Items[i].Text);
    If Spath = Path Then Begin
      Result := TreeView.Items[i];
      Break;
    End;
  End;
End;

Function TFrmBillManager.AutoSetNode(Path, Caption: String; ImageIndex: Integer): TtreeNode;
Var
  i: Integer;
  FindIt: Boolean;
  R, t: TtreeNode;
Begin
  Result := Nil;
  FindIt := False;
  For i := 0 To TreeView.Items.Count - 1 Do Begin
    If TreeView.Items[i].ImageIndex = ImageIndex Then
      If Trim(TreeView.Items[i].Text) = Caption Then Begin
        If GetNodeParentPath(TreeView.Items[i]) = Path Then Begin
          Result := TreeView.Items[i];
          FindIt := True;
          Break;
        End;
      End;
  End;
  If Not FindIt Then Begin
    R := FindParent(Path);
    If R = Nil Then
      t := TreeView.Items.Add(TreeView.Items.GetFirstNode, Caption)
    Else
      t := TreeView.Items.AddChild(r, Caption);
    t.ImageIndex := ImageIndex;
    t.SelectedIndex := ImageIndex;
    Result := t;
  End;
End;

Procedure TFrmBillManager.RefreshTree; //根据分组刷新树
Var
  i: Integer;
  OrdFld, Value: String;
  APath: String;
Begin
  If Not BillTbl.Active Then BillTbl.Open;
  If Not BillTjTbl.Active Then BillTjTbl.Open;
  TreeView.Items.Clear;
  BillTbl.First;
  With BillTbl Do Begin
    While Not Eof Do Begin
      Apath := '';
      For i := 0 To TreeFld.Count - 1 Do Begin
        OrdFld := Trim(TreeFld[i]);
        If OrdFld = '年' Then
          Value := InttoStr(Year(FieldByName('发票日期').AsDateTime)) + '年'
        Else
          If OrdFld = '月' Then
          Value := CnMon[Month(FieldByName('发票日期').AsDateTime)]
        Else
          If FindField(OrdFld) <> Nil Then Begin
          If Trim(FieldByName(OrdFld).AsString) <> '' Then
            Value := Trim(FieldByName(OrdFld).AsString)
          Else
            Value := '[' + OrdFld + ']空白';
        End
        Else
          Value := '[无字段]';
        AutoSetNode(Apath, Value, i + 1);
        If APath <> '' Then APath := APath + '\';
        APath := Apath + Value;
      End;
      Next;
    End;
  End;
End;

Procedure TFrmBillManager.SetTblFilter(FiltNode: TtreeNode);
Var
  t: TtreeNode;
  FiltStr: String;
  NIndex: Integer;
  FldName: String;
  Text: String;
  Yea, mon: Integer;
  SQLStr: String;

  Function TranYeaStr(Atext: String): Integer;
  Var
    v: Integer;
    numStr: String;
  Begin
    NumStr := '';
    For v := 1 To Length(Atext) Do Begin
      If (Atext[v] >= '0') And (Atext[v] <= '9') Then NumStr := NumStr + Atext[v];
    End;
    NumStr := Trim(NumStr);
    If NumStr = '' Then NumStr := '0';
    Result := StrToIntDef(NumStr, 0);
  End;

  Function FindMon(MonStr: String): Integer;
  Var
    i: Integer;
  Begin
    Result := 0;
    For i := 1 To 12 Do Begin
      If CnMon[i] = MonStr Then Begin
        Result := i;
        Break;
      End;
    End;
  End;
Begin
  t := FiltNode;
  If t = Nil Then Exit;
  FiltStr := '';
  While True Do Begin
    Application.ProcessMessages;
    NIndex := t.ImageIndex - 1;
    Text := Trim(T.Text);
    If Text = '[无字段]' Then Continue;
    FldName := TreeFld[NIndex];
    If FldName = '年' Then Begin
      yea := TranYeaStr(Text);
      If FiltStr <> '' Then FiltStr := FiltStr + ' And ';
      FiltStr := FiltStr + 'Year([发票日期])=' + IntToStr(Yea);
    End
    Else
      If FldName = '月' Then Begin
      Mon := FindMon(Text);
      If FiltStr <> '' Then FiltStr := FiltStr + ' And ';
      FiltStr := FiltStr + 'Month([发票日期])=' + IntToStr(Mon);
    End
    Else Begin
      If Text = '[' + FldName + ']空白' Then Text := '';
      If Not BillTbl.Active Then BillTbl.Open;
      If BillTbl.FindField(FldName) = Nil Then Continue;
      Case BillTbl.FindField(FldName).DataType Of
        FtString, Ftmemo, ftFmtMemo, ftFixedChar, ftWideString: Begin
            If FiltStr <> '' Then FiltStr := FiltStr + ' And ';
            FiltStr := FiltStr + FldName + '=''' + Text + '''';
          End;
        ftFloat, ftCurrency, ftBCD: Begin
            If FiltStr <> '' Then FiltStr := FiltStr + ' And ';
            FiltStr := FiltStr + FldName + '=' + Text;
          End;
        ftDate, ftTime, ftDateTime: Begin
            If FiltStr <> '' Then FiltStr := FiltStr + ' And ';
            FiltStr := FiltStr + FldName + '=#' + Text + '#';
          End;
        Else
          Break;
      End;
    End;
    t := T.Parent;
    If t = Nil Then Break;
  End;
  If BillTbl.Active Then BillTbl.Close;
  SQLStr := BillTbl.CommandText;
  SQLStr := ReplaceSQL(SQLStr, FiltStr, 'Where');
  BillTbl.CommandText := SQLStr;
  Try
    BillTbl.Open;
  Except
  End;
  FreshItemByTable;
End;

Procedure TFrmBillManager.FreshItemByTable;
Var
  i: Integer;
  tcl: TListColumn;
  l: TListItem;
  Ttext: String;
  Fph: String;
Begin
  If Not BillTbl.Active Then BillTbl.Open;
  If Not BillTjTbl.Active Then BillTbl.Open;
  Fph := Trim(BillTbl.FieldByName('发票号').AsString);
  BillTjTbl.Filter := '发票号=''' + Fph + '''';
  BillTjTbl.Filtered := True;
  ListView1.Items.BeginUpdate;
  ListView1.Columns.Clear;
  For i := 0 To ListFld.Count - 1 Do Begin
    tcl := ListView1.Columns.Add;
    tcl.Caption := ListFld.Strings[i];
    Tcl.Width := StrtoIntDef(WidthList[i], 80);
  End;

  BillTbl.Filtered := Not AllBtn.Down;
  BillTbl.First;
  ListView1.Items.Clear;
  While Not BillTbl.Eof Do Begin
    If billTBL.FindField(ListFld[0]) <> Nil Then
      TText := Trim(BillTbl.FieldByName(ListFld[0]).AsString)
    Else
      If BillTjTbl.FindField(ListFld[0]) <> Nil Then
      TText := Trim(BillTjTbl.FieldByName(ListFld[0]).AsString)
    Else
      Text := '';
    //    If Ttext='' Then tText :='[  #  ]';
    L := ListView1.Items.Add;
    L.Caption := TText;
    L.ImageIndex := 1;
    For i := 1 To ListFld.Count - 1 Do Begin
      If BillTbl.FindField(ListFld[i]) <> Nil Then
        TText := Trim(BillTbl.FieldByName(ListFld[i]).AsString)
      Else
        If BillTjTbl.FindField(ListFld[i]) <> Nil Then
        TText := Trim(BillTjTbl.FieldByName(ListFld[i]).AsString)
      Else
        Ttext := '';
      //      If Ttext='' Then tText :='[  #  ]';
      L.SubItems.Add(Ttext);
    End;
    BillTbl.Next;
  End;
  BillTbl.First;
  If LargeIconBtn.Down Then
    ListView1.ViewStyle := VsIcon
  Else
    If SmallIconBtn.Down Then
    ListView1.ViewStyle := VsSmallIcon
  Else
    If ListIconBtn.Down Then
    ListView1.ViewStyle := VsList
  Else
    ListView1.ViewStyle := VsReport;

  ListView1.Items.EndUpdate;

  BillTjTbl.Filtered := False;

  If BillTbl.Active Then BillTbl.Close;
  If BillTjTbl.Active Then BillTjTbl.Close;
End;

Procedure TFrmBillManager.TreeViewMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Var
  ClickNode: TtreeNode;
Begin
  If Button = MbLeft Then Begin
    ClickNode := Treeview.GetNodeAt(x, y);
    If ClickNode <> Nil Then SetTblFilter(ClickNode);
  End;
End;

Procedure TFrmBillManager.ListView1DblClick(Sender: TObject);
Begin
  If ListView1.Selected <> Nil Then Begin
    SelectedFph := ListView1.Selected.Caption;
    ModalResult := MrOk;
  End;
End;

Procedure TFrmBillManager.TreeBtnClick(Sender: TObject);
Begin
  TreeView.Visible := Not TreeView.Visible;
  TreeBtn.Down := TreeView.Visible;
End;

Procedure TFrmBillManager.AllBtnClick(Sender: TObject);
Begin
  If allBtn.Down Then
    AllBtn.Down := False
  Else
    AllBtn.Down := True;
  FreshItemByTable;
End;

Procedure TFrmBillManager.LargeIconBtnClick(Sender: TObject);
Var
  Ntag: Integer;
Begin
  Ntag := (Sender As TSpeedButton).Tag;
  Case Ntag Of
    1: ListView1.ViewStyle := VsIcon;
    2: ListView1.ViewStyle := VsSmallIcon;
    3: ListView1.ViewStyle := VsList;
    4: ListView1.ViewStyle := VsReport;
  End;
End;

Procedure TFrmBillManager.SpeedButton1Click(Sender: TObject);
Var
  i: Integer;
  Fld: String;
  SQLStr: String;
  List: TStringList;
Begin
  FrmBillTreeSet := TFrmBillTreeSet.Create(Self);
  With FrmBillTreeSet Do Begin
    BillTbl.Open;
    List := TStringList.Create;
    For i := 0 To BillTbl.FieldCount - 1 Do Begin
      If BillTbl.Fields[i].DataType In
        [FtString, Ftmemo, ftFmtMemo, ftFixedChar, ftWideString, ftFloat, ftCurrency,
        ftBCD, ftDate, ftTime, ftDateTime] Then Begin
        Fld := BillTbl.Fields[i].FullName;
        If List.IndexOf(Fld) = -1 Then List.Add(Fld);
      End;
    End;
    List.Sort;
    List.Insert(0, '年');
    List.Insert(1, '月');
    ListBox1.Items.Assign(List);
    List.Free;
    ListBox2.Items.Assign(TreeFld);
    ListBox3.Items.Assign(ListFld);
    If ShowModal = MrOk Then Begin
      TreeFld.Assign(ListBox2.Items);
      ListFld.Assign(ListBox3.Items);
      BillTbl.Close;
      SQLStr := BillTbl.CommandText;
      SQLStr := ReplaceSQL(SQLStr, '', 'Where');
      BillTbl.CommandText := SQLStr;
      Try
        BillTbl.Open;
      Except
      End;
      RefreshTree; //根据分组刷新树
    End;
    Free;
  End;
End;

Procedure TFrmBillManager.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Var
  i: integer;
  RegTreeFld: String;
  RegListFld: String;
  RegWidth: String;
  ViewLx: String;
Begin
  RegTreeFld := '';
  RegListFld := '';
  RegWidth := '';
  For i := 0 To TreeFld.Count - 1 Do Begin
    If RegTreeFld <> '' Then RegTreeFld := RegTreeFld + ',';
    RegTreeFld := RegTreeFld + TreeFld.Strings[i];
  End;
  For i := 0 To ListFld.Count - 1 Do Begin
    If RegListFld <> '' Then RegListFld := RegListFld + ',';
    RegListFld := RegListFld + ListFld.Strings[i];
  End;
  For i := 0 To ListView1.Columns.Count - 1 Do Begin
    If RegWidth <> '' Then RegWidth := RegWidth + ',';
    RegWidth := RegWidth + InttoStr(ListView1.Columns[i].Width);
  End;
  If LargeIconBtn.Down Then
    ViewLx := '1'
  Else
    If SmallIconBtn.Down Then
    ViewLx := '2'
  Else
    If ListIconBtn.Down Then
    ViewLx := '3'
  Else
    ViewLx := '4';
  SetReg('', '目录树显示字段', RegTreeFld);
  SetReg('', '数据显示字段', RegListFld);
  SetReg('', '数据显示宽度', RegWidth);
  SetReg('', '列表显示类型', ViewLx);
End;

Procedure TFrmBillManager.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMDIChild Then Action := CaFree;
End;

Procedure TFrmBillManager.FormDestroy(Sender: TObject);
Begin
  TreeFld.Free;
  ListFld.Free;
  WidthList.Free;
End;

Procedure TFrmBillManager.FormShow(Sender: TObject);
Var
  ViewLx: String;
  NViewLx: Integer;
Begin
  CheckDefault; //如果为空设置默认的选项
  RefreshTree; //根据分组刷新树
  TreeView.FullExpand;
  If TreeView.Items.Count > 0 Then
    TreeView.Selected := TreeView.TopItem;
  TreeView.OnMouseUp(Treeview, Mbleft, [], 0, 0);
  ViewLx := trim(GetReg('', '列表显示类型'));
  If ViewLx = '' Then ViewLx := '0';
  nViewLx := StrtoIntDef(ViewLx, 0);
  Case nViewLx Of
    2: Begin
        SmallIconBtn.Down := True;
        ListView1.ViewStyle := VsSmallIcon;
      End;
    3: Begin
        ListIconBtn.Down := True;
        ListView1.ViewStyle := VsList;
      End;
    4: Begin
        ReportListBtn.Down := True;
        ListView1.ViewStyle := VsReport;
      End;
    Else Begin
        LargeIconBtn.Down := True;
        ListView1.ViewStyle := VsIcon;
      End;
  End;

End;

Procedure TFrmBillManager.ListView1ColumnClick(Sender: TObject;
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
    -1: Column.ImageIndex := 3;
    3: Column.ImageIndex := 4;
    4: Column.ImageIndex := 3;
  End;

  For i := 0 To ListView1.Columns.Count - 1 Do
    If i <> ColumnToSort Then
      ListView1.Columns[i].ImageIndex := -1;
  (Sender As TCustomListView).AlphaSort;
End;

Procedure TFrmBillManager.ListView1Compare(Sender: TObject; Item1,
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
  ListView1.update;
End;

Procedure TFrmBillManager.FphBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fph: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then Exit;
  Fph := Trim(VarAsType(DisplayValue, varString));
  If FldValueExist('信用证条款', '发票号', Fph) = False Then Begin
    MessageError('发票号[' + Fph + ']不存在!');
    Exit;
  End;
  If MessageDlg('打开发票号 [' + Fph + '] 吗?', mtConfirmation, [mbYes, mbCancel], 0) <> MrYes Then Exit;
  SelectedFph := Fph;
  ModalResult := mrOk;
End;

End.

