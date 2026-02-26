Unit SelKhXjdMxToHT;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, Pgt_Controls, PgtPanel, ExtCtrls, AutoPnl,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ADODB, cxCheckBox, Buttons, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxCurrencyEdit;

Type
  TFrmSelKhXjdMxToHT = Class(TForm)
    PgtPanel1: TPgtPanel;
    NoChk: TCheckListBox;
    AutoPanel1: TAutoPanel;
    WxPList: TADOQuery;
    WxPLists: TDataSource;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    WxPListField: TBooleanField;
    View1ZZ: TcxGridDBColumn;
    AutoPanel2: TAutoPanel;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    pm1: TPopupMenu;
    SelAllmnu: TMenuItem;
    DelAllMnu: TMenuItem;
    N3: TMenuItem;
    GridMenu1: TcxGridPopupMenu;
    AutoPanel3: TAutoPanel;
    WxPListDSDesigner: TStringField;
    WxPListDSDesigner2: TStringField;
    WxPListDSDesigner3: TStringField;
    WxPListDSDesigner4: TMemoField;
    WxPListDSDesigner5: TMemoField;
    WxPListDSDesigner6: TMemoField;
    WxPListDSDesigner7: TFloatField;
    WxPListDSDesigner8: TFloatField;
    WxPListDSDesigner9: TBCDField;
    WxPListDSDesigner10: TMemoField;
    WxPListDSDesigner11: TMemoField;
    WxPListID: TAutoIncField;
    View1ZJDH: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CPBZ: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1CPTZ: TcxGridDBColumn;
    View1ZS: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Procedure FormShow(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure WxPListCalcFields(DataSet: TDataSet);
    Procedure View1DblClick(Sender: TObject);
    Procedure NoChkClickCheck(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
    Procedure pm1Popup(Sender: TObject);
    Procedure SelAllmnuClick(Sender: TObject);
    Procedure DelAllMnuClick(Sender: TObject);
  Private
    { Private declarations }
    Procedure CreateWxHtList(ExptNo: String = ''); //创建可用外销合同列表
    Procedure ReOpenList; //重新打开明细
  Public
    { Public declarations }
    FAllowMulti: Boolean; //是否允许多选外销合同
    FExceptNo: String; //排除的内销合同号
    FXJDH: String; //默认的外销合同号
    FCateIndex: Integer; //默认内销选择 0:内销;1:单证;2:装箱单
    FSelList: TStrings; //所选择的产品列表  格式:ID
    FWrtSet: TDataSet;
  End;

Function SelXjdMxToHTProduct(Var XJDH: String; ExceptNo: String = ''; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}): TStrings; OverLoad; //选择外销合同的产品
Function SelXjdMxToHTProduct(Var XJDH: String; WrtSet: TDataSet = Nil; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}; DelOld: Boolean = False): TStrings; OverLoad; //选择外销合同的产品

Procedure WrtCommFromList(WrtSet: TDataSet; FList: TStrings); //从外销合同中导入产品数据

Var
  FrmSelKhXjdMxToHT: TFrmSelKhXjdMxToHT;

Implementation

Uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Procedure WrtCommFromList(WrtSet: TDataSet; FList: TStrings); //从外销合同中导入产品数据
Var
  Qry: TADOQuery;
  InList: String;
  Idx: Integer;
Begin
  InList := '';
  For Idx := 0 To FList.Count - 1 Do Begin
    If InList <> '' Then InList := InList + ',';
    InList := InList + FList.Strings[Idx];
  End;
  If InList = '' Then Exit;
  InList := '(' + InList + ')';
  Qry := TADOQuery.Create(Application);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 客户询价单明细';
    Qry.SQL.Add('Where ID in ' + InList);
    Qry.SQL.Add('Order By 询价单号,序号');
    Try
      Qry.Open;
    Except
      CopyTo(Qry.SQL.Text);
      ShowMessage('不能打开数据!' + #13 + Qry.SQL.Text);
    End;
    if WrtSet.RecordCount=1 then begin
      WrtSet.Delete;
    end;
    Qry.First;
    While Not Qry.Eof Do Begin
      WrtSet.Append;
      CopyRecord(Qry, WrtSet,'序号');
      SampleData(WrtSet,'FOB单价',Qry,'产品单价');
      SampleData(WrtSet,'FOB金额','产品数量','FOB单价',2,'*');
      SampleData(WrtSet,'总金额','产品数量','产品单价',2,'*');
      SampleData(WrtSet,'客户询价单号',Qry,'询价单号');
      If WrtSet.State In [dsInsert, dsEdit] Then WrtSet.Post;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function SelXjdMxToHTProduct(Var XJDH: String; ExceptNo: String = ''; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}): TStrings; Overload; //选择外销合同的产品
Var
  FResult: TStrings;
Begin
  Result := Nil;
  With TFrmSelKhXjdMxToHT.Create(Application) Do Begin
    FXJDH := XJDH; //默认的号码
    FExceptNo := ExceptNo; //排除的号码
    FAllowMulti := AllowMulti; //是否允许多选
    FCateIndex := CateIndex; //默认类型
    FWrtSet := Nil;
    If ShowModal = MrOk Then Begin
      XJDH := FXJDH;
      FResult := TStringList.Create;
      FResult.Assign(FSelList);
      Result := FResult;
    End;
    Free;
  End;
End;

Function SelXjdMxToHTProduct(Var XJDH: String; WrtSet: TDataSet = Nil; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}; DelOld: Boolean = False): TStrings; Overload; //选择外销合同的产品
Var
  FResult: TStrings;
Begin
  Result := Nil;
  With TFrmSelKhXjdMxToHT.Create(Application) Do Begin
    FXJDH := XJDH; //默认的号码
    FExceptNo := ''; //排除的号码
    FAllowMulti := AllowMulti; //是否允许多选
    FCateIndex := CateIndex; //默认类型
    FWrtSet := WrtSet;
    If ShowModal = MrOk Then Begin
      XJDH := FXJDH;
      If Assigned(FWrtSet) And FWrtSet.Active Then Begin
        If DelOld Then Begin
          FWrtSet.First;
          While Not FWrtSet.Eof Do
            FWrtSet.Delete;
        End;
        WrtCommFromList(FWrtSet, FSelList);
      End
      Else Begin
        FResult := TStringList.Create;
        FResult.Assign(FSelList);
        Result := FResult;
      End;
    End;
    Free;
  End;
End;

Procedure TFrmSelKhXjdMxToHT.CreateWxHtList(ExptNo: String = ''); //创建可用外销合同列表
Var
  Qry: TAdoQuery;
  Hth: String;
Begin
  Qry := TAdoQuery.Create(Application);
  Try
    With Qry, NoChk Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Select Distinct 询价单号 From 客户询价单';
      SQL.Add(ViewDataCond(True));
      SQL.Add('Order By 询价单号 DESC');
      Open;
      First;
      Items.Clear;
      While Not Eof Do Begin
        Hth := Trim(FieldByName('询价单号').AsString);
        If (Hth <> '') And (Items.IndexOf(Hth) = -1) Then
          Items.Add(Hth);
        Next;
      End;
      Close;
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmSelKhXjdMxToHT.FormShow(Sender: TObject);
Begin
  CreateWxHtList(FExceptNo); //创建可用外销合同列表
  If FXJDH <> '' Then Begin
    If NoChk.Items.IndexOf(FXJDH) <> -1 Then Begin
      NoChk.ItemIndex := NoChk.Items.IndexOf(FXJDH);
      NoChk.Checked[NoChk.ItemIndex] := True;
      ReOpenList; //重新打开明细
    End;
  End;
End;

Procedure TFrmSelKhXjdMxToHT.FormCreate(Sender: TObject);
Begin
  FSelList := TStringList.Create;
End;

Procedure TFrmSelKhXjdMxToHT.FormDestroy(Sender: TObject);
Begin
  If Assigned(FSelList) Then FSelList.Free;
End;

Procedure TFrmSelKhXjdMxToHT.WxPListCalcFields(DataSet: TDataSet);
Var
  Key: String;
  Value: Boolean;
Begin
  If FSelList.Count = 0 Then Exit;
  View1.BeginUpdate;
  With DataSet Do Begin
    Key := FieldByName('ID').AsString;
    Value := (FSelList.IndexOf(Key) >= 0);
    FieldByName('选择').AsBoolean := Value;
  End;
  View1.EndUpdate;
End;

Procedure TFrmSelKhXjdMxToHT.View1DblClick(Sender: TObject);
Var
  Key: String;
Begin
  With WxPList Do Begin
    Key := FieldByName('ID').AsString;
    If FSelList.IndexOf(Key) >= 0 Then Begin
      FSelList.Delete(FSelList.IndexOf(Key));
    End
    Else Begin
      FSelList.Add(Key);
    End;
    Edit;
    FieldByName('选择').AsBoolean := (FSelList.IndexOf(Key) >= 0);
    Post;
  End;
End;

Procedure TFrmSelKhXjdMxToHT.ReOpenList; //重新打开明细
Var
  Idx: Integer;
  Hth, HthS: String;
  TranSQL: String;
Begin
  Hths := '';
  For Idx := 0 To NoChk.Items.Count - 1 Do Begin
    If NoChk.Checked[Idx] Then Begin
      Hth := NoChk.Items[Idx];
      If Hths <> '' Then Hths := Hths + ',';
      Hths := Hths + '''' + hth + '''';
    End;
  End;
  If hths = '' Then hths := hths + '''''';
  Hths := '(' + Hths + ')';
  If WxPList.Active Then WxPList.SQL.Clear;
  With WxPList Do Begin
    TranSQL := '询价单号 in ' + Hths;
    SQL.Text:='Select 询价单号,序号,产品编号,产品名称,产品规格,产品包装,产品数量,产品单价,金额,产品特征,证书,ID';
    SQL.Add('FROM 客户询价单明细');
    SQL.Add(' Where ' + TranSQL);
    SQL.Add(' Order By 询价单号,序号');
  End;
  Try
    WxpList.Open;
  Except
    CopyTo(WxPList.SQL.Text);
    raise;
  End;
End;

Procedure TFrmSelKhXjdMxToHT.NoChkClickCheck(Sender: TObject);
Var
  ChkHth, Hth, Key: String;
  OldIdx, i: Integer;
Begin
  If NoChk.Checked[NoChk.ItemIndex] = False Then Begin
    If WxpList.Active Then Begin
      ChkHth := Trim(NoChk.Items[NoChk.ItemIndex]);
      With WxpList Do Begin
        First;
        While Not Eof Do Begin
          Hth := Trim(FieldByName('询价单号').AsString);
          If Hth = ChkHth Then Begin
            Key := FieldByName('ID').AsString;
            If FSelList.IndexOf(Key) >= 0 Then Begin
              FSelList.Delete(FSelList.IndexOf(Key));
            End;
          End;
          Next;
        End;
      End;
    End;
  End;
  If (FAllowMulti = False) And (NoChk.Checked[NoChk.ItemIndex]) Then Begin
    OldIdx := NoChk.ItemIndex;
    For i := 0 To NoChk.Items.Count - 1 Do Begin
      If i <> OldIdx Then
        NoChk.Checked[i] := False;
    End;
  End;
  ReOpenList; //重新打开明细
End;

Procedure TFrmSelKhXjdMxToHT.OkBtnClick(Sender: TObject);
Var
  XJDHLs, hth,Fld: String;
  Mark: TBookMark;
Begin
  XJDHLs := '';
  With WxpList Do Begin
    If Not Active Then Exit;
    Fld:='询价单号';
    DisableControls;
    Mark := GetBookMark;
    First;
    While Not Eof Do Begin
      If FieldByName('选择').AsBoolean Then Begin
        hth := Trim(FieldByName(Fld).AsString);
        If Pos(';' + Hth + ';', ';' + XJDHLs + ';') = 0 Then Begin
          If XJDHLs <> '' Then XJDHLs := XJDHLs + ';';
          XJDHLs := XJDHLs + Hth;
        End;
      End;
      Next;
    End;
    If BookMarkValid(Mark) And (RecordCount > 0) Then
      GotoBookMark(Mark)
    Else
      First;
    EnableControls;
  End;
  If XJDHLs = '' Then Begin
    ShowMessage('您没有选择商品,请双击表格选择!');
    Exit;
  End;
  FXJDH := XJDHls;
  ModalResult := MrOk;
End;

Procedure TFrmSelKhXjdMxToHT.pm1Popup(Sender: TObject);
Begin
  SelAllmnu.Enabled := (wxpList.Active) And (wxpList.RecordCount > 0);
  DelAllMnu.Enabled := (FSelList.Count > 0);
End;

Procedure TFrmSelKhXjdMxToHT.SelAllmnuClick(Sender: TObject);
Var
  Mark: TBookMark;
  Key: String;
Begin
  With WxpList Do Begin
    If Not Active Then Exit;
    Mark := GetBookmark;
    FSelList.Clear;
    First;
    While Not Eof Do Begin
      Key := FieldByName('ID').AsString;
      If FSelList.IndexOf(Key) = -1 Then
        FSellist.Add(Key);
      Next;
    End;
    GotoBookMark(Mark);
  End;
End;

Procedure TFrmSelKhXjdMxToHT.DelAllMnuClick(Sender: TObject);
Var
  Mark: TBookMark;
Begin
  FSelList.Clear;
  With WxpList Do Begin
    If Not Active Then Exit;
    Mark := GetBookmark;
    First;
    While Not Eof Do Begin
      Edit;
      FieldByName('选择').AsBoolean := False;
      Post;
      Next;
    End;
    GotoBookMark(Mark);
  End;
End;

End.

