Unit SelJcdtoRkd;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, Pgt_Controls, PgtPanel, ExtCtrls, AutoPnl,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ADODB, cxCheckBox, Buttons, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxCurrencyEdit, cxContainer, cxTextEdit;

Type
  TFrmSelJcdtoRkd = Class(TForm)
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
    WxPListDSDesigner4: TFloatField;
    WxPListDSDesigner5: TFloatField;
    WxPListDSDesigner6: TStringField;
    WxPListID: TIntegerField;
    WxPListID2: TIntegerField;
    View1TZDH: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1HTSL: TcxGridDBColumn;
    View1SFSL: TcxGridDBColumn;
    View1HTBH: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1CGID: TcxGridDBColumn;
    OtherBox: TcxTextEdit;
    goBtn: TSpeedButton;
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
    procedure OtherBoxKeyPress(Sender: TObject; var Key: Char);
    procedure goBtnClick(Sender: TObject);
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

Function SelJcdtoRkdMx(Var XJDH: String; ExceptNo: String = ''; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}): TStrings; OverLoad; //选择外销合同的产品
Function SelJcdtoRkdMx(Var XJDH: String; WrtSet: TDataSet = Nil; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}; DelOld: Boolean = False): TStrings; OverLoad; //选择外销合同的产品

Procedure WrtCommFromList(WrtSet: TDataSet; FList: TStrings); //从外销合同中导入产品数据

Var
  FrmSelJcdtoRkd: TFrmSelJcdtoRkd;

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
    Qry.SQL.Text := 'Select * From 进仓通知明细';
    Qry.SQL.Add('Where ID in ' + InList);
    Qry.SQL.Add('Order By 通知单号,序号');
    Try
      Qry.Open;
    Except
      CopyTo(Qry.SQL.Text);
      ShowMessage('不能打开数据!' + #13 + Qry.SQL.Text);
    End;
    Qry.First;
    While Not Qry.Eof Do Begin
      WrtSet.Append;
      CopyRecord(Qry, WrtSet,'序号');
      If WrtSet.State In [dsInsert, dsEdit] Then WrtSet.Post;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function SelJcdtoRkdMx(Var XJDH: String; ExceptNo: String = ''; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}): TStrings; Overload; //选择外销合同的产品
Var
  FResult: TStrings;
Begin
  Result := Nil;
  With TFrmSelJcdtoRkd.Create(Application) Do Begin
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

Function SelJcdtoRkdMx(Var XJDH: String; WrtSet: TDataSet = Nil; AllowMulti: Boolean = True; CateIndex: Integer = -1 {明细}; DelOld: Boolean = False): TStrings; Overload; //选择外销合同的产品
Var
  FResult: TStrings;
Begin
  Result := Nil;
  With TFrmSelJcdtoRkd.Create(Application) Do Begin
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

Procedure TFrmSelJcdtoRkd.CreateWxHtList(ExptNo: String = ''); //创建可用外销合同列表
Var
  Qry: TAdoQuery;
  Hth: String;
Begin
  Qry := TAdoQuery.Create(Application);
  Try
    With Qry, NoChk Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Select Distinct 通知单号 From 进仓通知';
//      SQL.Add('Where not 通知单号 in (Select 通知单号 From 入库单明细)');
      SQL.Add('Order By 通知单号 DESC');
      Open;
      First;
      Items.Clear;
      While Not Eof Do Begin
        Hth := Trim(FieldByName('通知单号').AsString);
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

Procedure TFrmSelJcdtoRkd.FormShow(Sender: TObject);
Begin
  CreateWxHtList(FExceptNo); //创建可用列表
  If FXJDH <> '' Then Begin
    If NoChk.Items.IndexOf(FXJDH) <> -1 Then Begin
      NoChk.ItemIndex := NoChk.Items.IndexOf(FXJDH);
      NoChk.Checked[NoChk.ItemIndex] := True;
      ReOpenList; //重新打开明细
    End;
  End;
End;

Procedure TFrmSelJcdtoRkd.FormCreate(Sender: TObject);
Begin
  FSelList := TStringList.Create;
End;

Procedure TFrmSelJcdtoRkd.FormDestroy(Sender: TObject);
Begin
  If Assigned(FSelList) Then FSelList.Free;
End;

Procedure TFrmSelJcdtoRkd.WxPListCalcFields(DataSet: TDataSet);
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

Procedure TFrmSelJcdtoRkd.View1DblClick(Sender: TObject);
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

Procedure TFrmSelJcdtoRkd.ReOpenList; //重新打开明细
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
    TranSQL := '通知单号 in ' + Hths;
    SQL.Text:=' Select 通知单号,序号,产品规格,合同数量,合同数量,实发数量,合同编号,ID,采购ID';
    SQL.Add('FROM 进仓通知明细');
    SQL.Add(' Where ' + TranSQL);
    SQL.Add(' Order By 通知单号,序号');
  End;
  Try
    WxpList.Open;
  Except
    CopyTo(WxPList.SQL.Text);
    raise;
  End;
End;

Procedure TFrmSelJcdtoRkd.NoChkClickCheck(Sender: TObject);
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
          Hth := Trim(FieldByName('通知单号').AsString);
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

Procedure TFrmSelJcdtoRkd.OkBtnClick(Sender: TObject);
Var
  XJDHLs, hth,Fld: String;
  Mark: TBookMark;
Begin
  XJDHLs := '';
  With WxpList Do Begin
    If Not Active Then Exit;
    Fld:='通知单号';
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

Procedure TFrmSelJcdtoRkd.pm1Popup(Sender: TObject);
Begin
  SelAllmnu.Enabled := (wxpList.Active) And (wxpList.RecordCount > 0);
  DelAllMnu.Enabled := (FSelList.Count > 0);
End;

Procedure TFrmSelJcdtoRkd.SelAllmnuClick(Sender: TObject);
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

Procedure TFrmSelJcdtoRkd.DelAllMnuClick(Sender: TObject);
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

procedure TFrmSelJcdtoRkd.OtherBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=#13 then begin
    goBtn.Click;
  end;
end;

procedure TFrmSelJcdtoRkd.goBtnClick(Sender: TObject);
var
  Tzdh:string;
  Kdx:Integer;
begin
  Tzdh:=Trim(OtherBox.Text);
  if Tzdh='' then Exit;
  if FldValueExist('进仓通知','通知单号',Tzdh)=False then begin
    ShowMessage('通知单号:'+Tzdh+'不存在!');
    Exit;
  end;
  Kdx:=NoChk.Items.IndexOf(Tzdh);
  if Kdx=-1 then begin
    NoChk.Items.Insert(0,Tzdh);
    Kdx:=0;
  end;
  NoChk.Checked[Kdx]:=True;
  ReOpenList;
end;

End.

