Unit uSelectProduct;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, fcTreeView, ExtCtrls, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxEdit, DB, cxDBData, ADODB,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, WaitBar, Menus,
  cxDataStorage, cxGridCustomPopupMenu, cxGridPopupMenu, ImgList,
  VirtualTrees;

Type
  TFrmSelectProduct = Class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Splitter1: TSplitter;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    CheckList: TCheckListBox;
    Splitter2: TSplitter;
    Panel6: TPanel;
    Panel7: TPanel;
    GridProduct: TcxGrid;
    GridProductDBTableView1: TcxGridDBTableView;
    GridProductDBTableView1DBColumn: TcxGridDBColumn;
    GridProductDBTableView1DBColumn1: TcxGridDBColumn;
    GridProductDBTableView1DBColumn11: TcxGridDBColumn;
    GridProductDBTableView1DBColumn4: TcxGridDBColumn;
    GridProductDBTableView1DBColumn5: TcxGridDBColumn;
    GridProductDBTableView1DBColumn6: TcxGridDBColumn;
    GridProductDBTableView1DBColumn7: TcxGridDBColumn;
    GridProductDBTableView1DBColumn8: TcxGridDBColumn;
    GridProductDBTableView1DBColumn9: TcxGridDBColumn;
    GridProductDBTableView1DBColumn10: TcxGridDBColumn;
    GridProductDBTableView1DBColumn12: TcxGridDBColumn;
    GridProductDBTableView1DBColumn13: TcxGridDBColumn;
    GridProductDBTableView1DBColumn14: TcxGridDBColumn;
    GridProductDBTableView1DBColumn15: TcxGridDBColumn;
    GridProductDBTableView1DBColumn16: TcxGridDBColumn;
    GridProductLevel1: TcxGridLevel;
    adqQuery: TADOQuery;
    adsProduct: TADODataSet;
    dsProduct: TDataSource;
    Image1: TImage;
    Image2: TImage;
    PanelWait: TPanel;
    Label1: TLabel;
    EditFindValue: TEdit;
    SBtnFind: TSpeedButton;
    Bevel1: TBevel;
    PopupMenu1: TPopupMenu;
    mnuItem1: TMenuItem;
    N2: TMenuItem;
    SBtnHide2: TSpeedButton;
    N1: TMenuItem;
    N3: TMenuItem;
    Panel8: TPanel;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    Panel9: TPanel;
    SBtnByStand: TSpeedButton;
    SBtnByCustom: TSpeedButton;
    GridProductDBTableView1DBColumn18: TcxGridDBColumn;
    sbtnSelectAll: TSpeedButton;
    GridMenu: TcxGridPopupMenu;
    ImagesTools: TImageList;
    Vst: TVirtualStringTree;
    PopupMenu2: TPopupMenu;
    F1: TMenuItem;
    FontDialog1: TFontDialog;
    Procedure FormShow(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure CheckListDblClick(Sender: TObject);
    Procedure GridProductDBTableView1DblClick(Sender: TObject);
    Procedure mnuItem1Click(Sender: TObject);
    Procedure N2Click(Sender: TObject);
    Procedure SBtnHide2Click(Sender: TObject);
    Procedure N3Click(Sender: TObject);
    Procedure SBtnFindClick(Sender: TObject);
    Procedure EditFindValueKeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure Image2Click(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure SBtnByStandClick(Sender: TObject);
    Procedure SBtnByCustomClick(Sender: TObject);
    Procedure sbtnSelectAllClick(Sender: TObject);
    Procedure adsProductFetchProgress(DataSet: TCustomADODataSet; Progress,
      MaxProgress: Integer; Var EventStatus: TEventStatus);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure F1Click(Sender: TObject);
  Private
    { Private declarations }
    FCategoryMode: integer;

  Public
    { Public declarations }
    aMultiSel: Boolean; //允许多选
  End;

Function ShowSelProduct(AOwner: TComponent = Nil; WrtSet: TDataSet = Nil; MultiSel: Boolean = True): TStrings;
Procedure WrtComm(FrmList: TStrings; WrtSet: TDataSet = Nil); OverLoad; //从产品表中导入数据
Procedure WrtComm(aCpBh: String; WrtSet: TDataSet = Nil); OverLoad; //从产品表中导入数

Function SelComm(Owner: TForm = Nil; WrtSet: TDataSet = Nil; MultiSel: Boolean = True): TStrings; //选择产品

Var
  FrmSelectProduct: TFrmSelectProduct;

Implementation

Uses Sv_Data, Values, CateCreateUnit; //, WaitForm;

{$R *.dfm}

Function SelComm(Owner: TForm = Nil; WrtSet: TDataSet = Nil; MultiSel: Boolean = True): TStrings; //选择产品
Begin
  Result := ShowSelProduct(Owner, WrtSet, MultiSel);
End;

Function ShowSelProduct(AOwner: TComponent = Nil; WrtSet: TDataSet = Nil; MultiSel: Boolean = True): TStrings;
Var
  FRString: TStrings;
  i: integer;
Begin
  Result := Nil;
  FRString := TStringList.Create;
  FrmSelectProduct := TFrmSelectProduct.Create(AOwner);
  Try
    With FrmSelectProduct Do Begin
      aMultiSel := MultiSel;
      If ShowModal = mrOK Then Begin
        For i := 0 To CheckList.Items.Count - 1 Do
          If CheckList.Checked[i] Then
            FRString.Add(CheckList.Items[i]);
        If FRString.Count > 0 Then
          Result := FRString;
      End;
    End;
  Finally
    If Assigned(FrmSelectProduct) Then
      FrmSelectProduct.Free;
  End;
  If Assigned(Result) And Assigned(WrtSet) And WrtSet.Active Then Begin
    WrtComm(Result, WrtSet); //从产品表中导入数据
    If Assigned(FRString) Then FRString.Free;
    Result := Nil;
  End;
End;

Procedure WrtComm(FrmList: TStrings; WrtSet: TDataSet = Nil); //从产品表中导入数据
Var
  Qry: TAdoQuery;
  Cps, Cpbh: String;
  Idx, wdx: Integer;
Begin
  If Not (assigned(WrtSet) And WrtSet.Active) Then Exit;
  Cps := '';
  For Idx := 0 To FrmList.Count - 1 Do Begin
    If Cps <> '' Then Cps := Cps + ',';
    Cps := Cps + '''' + FrmList.Strings[Idx] + '''';
  End;
  If Cps = '' Then Cps := '''''';
  Cps := '(' + Cps + ')';
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select * From 产品表';
    Qry.SQL.Add('Where 产品编号 In ' + Cps);
    Qry.Open;
    wdx := 0;
    For Idx := 0 To FrmList.Count - 1 Do Begin
      CpBh := Trim(FrmList.Strings[Idx]);
      If Qry.Locate('产品编号', Cpbh, []) Then Begin
        If WrtSet.RecordCount = 0 Then Begin
          WrtSet.Append;
        End;
        If Wdx > 0 Then wrtSet.Append;
        CopyRecord(Qry, WrtSet);
        If Trim(WrtSet.FieldByName('产品名称').AsString) = '' Then Begin
          WrtSet.Edit;
          WrtSet.FieldByName('产品名称').AsString := Trim(Qry.FieldByName('中文名称').AsString);
        End;
        If WrtSet.State In [dsInsert, dsEdit] Then
          WrtSet.Post;
        Inc(Wdx);
      End;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure WrtComm(aCpBh: String; WrtSet: TDataSet = Nil); //从产品表中导入数
Var
  Qry: TAdoQuery;
Begin
  If Not (assigned(WrtSet) And WrtSet.Active) Then Exit;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select * From 产品表';
    Qry.SQL.Add('Where 产品编号=' + AddYH(aCpBH));
    Qry.Open;
    If Qry.RecordCount > 0 Then Begin
      CopyRecord(Qry, WrtSet);
      If Trim(WrtSet.FieldByName('产品名称').AsString) = '' Then Begin
        WrtSet.Edit;
        WrtSet.FieldByName('产品名称').AsString := Trim(Qry.FieldByName('中文名称').AsString);
      End;
      If WrtSet.State In [dsInsert, dsEdit] Then
        WrtSet.Post;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmSelectProduct.FormShow(Sender: TObject);
Begin
  PanelWait.Left := (Width - PanelWait.Width) Div 2;
  PanelWait.Top := (Height - PanelWait.Height) Div 3;
  SBtnByStand.Click;
End;

Procedure TFrmSelectProduct.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  // Action:=cafree;
End;

Procedure TFrmSelectProduct.CheckListDblClick(Sender: TObject);
Begin
  If CheckList.Items.Count > 0 Then Begin
    If (CheckList.ItemIndex > -1) And (CheckList.Checked[CheckList.ItemIndex] = False) Then
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;
End;

Procedure TFrmSelectProduct.GridProductDBTableView1DblClick(
  Sender: TObject);
Var
  CurBH: String;
  i: integer;
Begin
  If (AdsProduct.Active) And
    (AdsProduct.RecNo > 0) Then Begin
    CurBH := AdsProduct.fieldbyname('产品编号').AsString;
    If CheckList.Items.IndexOf(CurBH) = -1 Then Begin
      i := CheckList.Items.Add(CurBH);
      CheckList.Checked[i] := True;
    End;
  End;

End;

Procedure TFrmSelectProduct.mnuItem1Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := True;
End;

Procedure TFrmSelectProduct.N2Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := False;

End;

Procedure TFrmSelectProduct.SBtnHide2Click(Sender: TObject);
Var
  H: integer;
  timg: TBitmap;
Begin
  timg := TBitmap.Create;
  Try
    Case SBtnHide2.Tag Of
      0: Begin
          Vst.Height := Vst.Height + CheckList.Height;
          SBtnHide2.Tag := 1;
          If ImagesTools.GetBitmap(20, timg) Then
            SBtnHide2.Glyph.Assign(timg);
        End;
      1: Begin
          H := Panel1.Height - (Panel1.Height Div 3);
          If H < 122 Then
            Vst.Height := 122
          Else
            Vst.Height := H;
          SBtnHide2.Tag := 0;
          If ImagesTools.GetBitmap(30, timg) Then
            SBtnHide2.Glyph.Assign(timg);
        End;

    End;

  Finally
    TImg.Free;
  End;
End;

Procedure TFrmSelectProduct.N3Click(Sender: TObject);
Begin
  While CheckList.Items.Count > 0 Do
    CheckList.Items.Delete(0);

End;

Procedure TFrmSelectProduct.SBtnFindClick(Sender: TObject);
Var
  FValue, FName, sqlStr: String;
  i: integer;
  Flag: Boolean;
Begin
  FValue := trim(EditFindValue.Text);
  If FValue = '' Then exit;
  For i := 0 To High(CPUniqueFields) Do Begin
    FName := CPUniqueFields[i];
    Flag := FldValueExist('产品表', FName, FValue);
    If Flag Then break;
  End;

  If Not Flag Then Begin
    showmessage('没找到指定的值,请确认指定的编号录入无误!');
    exit;
  End;

  With adsProduct Do Begin
    Close;
    SqlStr := 'Select * from 产品表 ';
    SqlStr := SqlStr + ' Where ' + FName + ' like ''' + FValue + '%''';

    If Not isAdmin Then
      SqlStr := SqlStr + ' and (使用部门 like ''%;' + Pbmmc + ';%'')';

    CommandText := SqlStr;
    Open;

    If RecordCount = 1 Then
      GridProductDBTableView1DblClick(Nil);
  End;

End;

Procedure TFrmSelectProduct.EditFindValueKeyDown(Sender: TObject;
  Var Key: Word; Shift: TShiftState);
Begin
  If Key = 13 Then Begin
    SBtnFind.Click;
    Key := 0;
  End;
End;

Procedure TFrmSelectProduct.Image2Click(Sender: TObject);
Var
  p: TPoint;
Begin
  P.X := Panel1.Left + Panel4.Left + Panel5.Left + Image2.Left;
  P.Y := Panel1.Top + Panel4.Top + Panel5.Top + Image2.Top + Image2.Height;

  p := ClientToScreen(p);
  PopupMenu1.Popup(p.X, p.Y);
End;

Procedure TFrmSelectProduct.FormCreate(Sender: TObject);
Begin
  FCategoryMode := 0;
End;

Procedure TFrmSelectProduct.SBtnByStandClick(Sender: TObject);
Begin
  ReFreshTreeAdv(Vst);
End;

Procedure TFrmSelectProduct.SBtnByCustomClick(Sender: TObject);
Begin
  ReFreshTreeAdv(Vst);
End;

Procedure TFrmSelectProduct.sbtnSelectAllClick(Sender: TObject);
Var
  CurBH: String;
  i: integer;
  SavePlace: TBookMark;
Begin
  If AdsProduct.Active = False Then exit;
  SavePlace := AdsProduct.GetBookmark;
  AdsProduct.DisableControls;
  Try
    With AdsProduct Do Begin
      First;
      While Not eof Do Begin
        CurBH := AdsProduct.fieldbyname('产品编号').AsString;
        If CheckList.Items.IndexOf(CurBH) = -1 Then Begin
          i := CheckList.Items.Add(CurBH);
          CheckList.Checked[i] := True;
        End;
        Next;
      End;
    End;
  Finally
    AdsProduct.EnableControls;
    AdsProduct.GotoBookmark(SavePlace);
    AdsProduct.FreeBookmark(SavePlace);
  End;

End;

Procedure TFrmSelectProduct.adsProductFetchProgress(
  DataSet: TCustomADODataSet; Progress, MaxProgress: Integer;
  Var EventStatus: TEventStatus);
Begin
  //ShowWait(-1,Progress, MaxProgress);
End;

Procedure TFrmSelectProduct.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  LbData: PLbData;
Begin
  If Not Assigned(Node) Then Exit;
  LbData := Sender.GetNodeData(Node);
  CellText := LbData.Mc;
End;

Procedure TFrmSelectProduct.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  SqlStr: String;
  sPath: String;
  OldCur: TCursor;
Begin
  If Node = Nil Then exit;
  sPath := Vst.GetNodePath(Node);
  If Copy(sPath, length(sPath), 1) = '\' Then
    sPath := Copy(sPath, 1, length(sPath) - 1);
  OldCur := Screen.Cursor;
  Screen.Cursor := crHourGlass;

  Try

    PanelWait.Visible := True;
    Application.ProcessMessages;
    // PgtWaitBar1.Enabled:=True;
    PanelWait.Refresh;
    With adsProduct Do Begin
      Close;
      SqlStr := 'Select * from 产品表 ';
      //       SqlStr:=SqlStr+ ' Where (类别 ='''+sPath +''') or (类别 like '''+sPath+'\%'')' ;
      If FCategoryMode = 0 Then
        SqlStr := SqlStr + ' Where (类别 =''' + sPath + ''') or (类别 like ''' + sPath + '\%'')'
      Else
        SqlStr := SqlStr + ' Where (类别2 =''' + sPath + ''') or (类别2 like ''' + sPath + '\%'')';

      If Not IsAdmin Then
        SqlStr := SqlStr + ' and (使用部门 like ''%;' + Pbmmc + ';%'')';

      CommandText := SqlStr;
      Application.ProcessMessages;
      Open;
    End;
  Finally
    // PgtWaitBar1.Enabled:=False;
    PanelWait.Visible := False;
    Screen.Cursor := OldCur;
  End;
End;

Procedure TFrmSelectProduct.F1Click(Sender: TObject);
Begin
  Vst.SetFontStyle;
End;

End.

