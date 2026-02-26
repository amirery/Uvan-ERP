Unit GCxjHis;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, Buttons, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxLookAndFeelPainters, ADODB, cxCurrencyEdit;

Type
  TFrmGCxjHis = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    AutoPanel2: TAutoPanel;
    KHJCChk: TCheckBox;
    KhJcBox: TcxButtonEdit;
    CpbhChk: TCheckBox;
    CpBhBox: TcxButtonEdit;
    CpMcChk: TCheckBox;
    CpMcBox: TcxButtonEdit;
    SeeBtn: TSpeedButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    KHHis: TADOQuery;
    KhHisS: TDataSource;
    View1ZJDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1ZJRQ: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1MXBB: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1GCZJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      Var ADone: Boolean);
    Procedure KHJCChkClick(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure CpbhChkClick(Sender: TObject);
    Procedure CpMcChkClick(Sender: TObject);
    Procedure KhJcBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure KHHisAfterScroll(DataSet: TDataSet);
    Procedure KhJcBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure CpBhBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure CpMcBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure CpBhBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure CpMcBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  Private
    { Private declarations }
  Public
    { Public declarations }
    FKHJC, FCPBH, FCPMC: String;
  End;

Procedure OpenGCXjHis(aKhjc: String = ''; aCpbh: String = ''; aCpmc: String = '');

Var
  FrmGCxjHis: TFrmGCxjHis;

Implementation

Uses MyPublic, Sv_Data, Values, SelClient, uSelectProduct, Sel_Tbl;

{$R *.dfm}

Procedure OpenGCXjHis(aKhjc: String = ''; aCpbh: String = ''; aCpmc: String = '');
Begin
  FrmGCXjHis := TFrmGCXjHis.Create(Application);
  With FrmGCXjHis Do Begin
    FKHJC := aKhjc;
    FCPBH := aCpbh;
    FCPMC := aCpmc;
    ShowModal;
    Free;
  End;
End;

Procedure TFrmGCxjHis.View1CustomDrawIndicatorCell(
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

Procedure TFrmGCxjHis.KHJCChkClick(Sender: TObject);
Begin
  KhJcBox.Enabled := KHJCChk.Checked;
  View1KHJC.Visible := Not KHJCChk.Checked;
  SeeBtn.Click;
End;

Procedure TFrmGCxjHis.FormShow(Sender: TObject);
Begin
  KhJcBox.Text := FKHJC;
  CpBhBox.Text := FCPBH;
  CpMcBox.Text := FCPMC;
  SeeBtn.Click;
End;

Procedure TFrmGCxjHis.SeeBtnClick(Sender: TObject);
Begin
  FKHJC := Trim(KhJcBox.Text);
  FCPBH := Trim(CpBhBox.Text);
  FCPMC := Trim(CpMcBox.Text);

  SeeBtn.Enabled := False;
  Screen.Cursor := crSQLWait;
  Try
    With KHHis Do Begin
      If Active Then Close;
      SQL.Clear;
      SQl.Add('Select a.询价单号,a.客户简称,a.询价日期,b.产品编号,b.产品名称,b.产品规格,');
      SQl.Add('       b.产品数量,b.明细币别,b.产品单价,b.工厂询价,b.ID,a.业务员名称');
      SQl.Add('    From 工厂询价单 a,工厂询价单明细 b ');
      SQl.Add('    Where a.询价单号=b.询价单号');
      If KHJCChk.Checked And (FKHJC <> '') Then
        SQL.Add('      and a.客户简称=' + ADDYH(FKHJC));
      If CpbhChk.Checked And (FCPBH <> '') Then
        SQL.Add('      and b.产品编号=' + ADDYH(FCPBH));
      If CpMcChk.Checked And (FCPMC <> '') Then
        SQL.Add('      and b.产品名称 Like ''%' + FCPMC + '%''');
    End;
    Try
      KHHis.Open;
    Except
      CopyTo(KhHis.SQL.Text);
      ShowADOCError;
    End;
  Finally
    SeeBtn.Enabled := True;
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmGCxjHis.CpbhChkClick(Sender: TObject);
Begin
  CpBhBox.Enabled := CpbhChk.Checked;
  SeeBtn.Click;
End;

Procedure TFrmGCxjHis.CpMcChkClick(Sender: TObject);
Begin
  CpMcBox.Enabled := CpMcChk.Checked;
  SeeBtn.Click;
End;

Procedure TFrmGCxjHis.KhJcBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(True,'客户简称');
  KhJcBox.Text := CID;
End;

Procedure TFrmGCxjHis.KHHisAfterScroll(DataSet: TDataSet);
Begin
  If CpbhChk.Checked = False Then Begin
    CpBhBox.Text := Trim(DataSet.FieldByName('产品编号').AsString);
  End;
  If CpMcChk.Checked = False Then Begin
    CpMcBox.Text := Trim(DataSet.FieldByName('产品名称').AsString);
  End;
End;

Procedure TFrmGCxjHis.KhJcBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  If VarType(DisplayValue) In [varnull, varEmpty] Then Exit;
  ss := VarAsType(DisplayValue, varString);
  ss := Trim(ss);
  If ss <> '' Then Begin
    KhJcBox.Text := ss;
    SeeBtn.Click;
  End;
End;

Procedure TFrmGCxjHis.CpBhBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  If VarType(DisplayValue) In [varnull, varEmpty] Then Exit;
  ss := VarAsType(DisplayValue, varString);
  ss := Trim(ss);
  If ss <> '' Then Begin
    CpBhBox.Text := ss;
    SeeBtn.Click;
  End;
End;

Procedure TFrmGCxjHis.CpMcBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  If VarType(DisplayValue) In [varnull, varEmpty] Then Exit;
  ss := VarAsType(DisplayValue, varString);
  ss := Trim(ss);
  If ss <> '' Then Begin
    CpMcBox.Text := ss;
    SeeBtn.Click;
  End;
End;

Procedure TFrmGCxjHis.CpBhBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Cpbh, SelSQL: String;
  Cpbhs: TStrings;
Begin
  FKHJC := Trim(KhJcBox.Text);
  If KHJCChk.Checked And (FKHJC <> '') Then Begin
    SelSQL := 'Select 询价单号,产品编号,产品名称,产品规格,明细币别,工厂询价,产品单价 as 业务询价 from 工厂询价单明细 ';
    SelSQL := SelSQl + '  Where 询价单号 in (Select 询价单号 From 工厂询价单 Where 客户简称=' + ADDYH(FKHJC) + ')';
    Cpbh := SelTbl(SelSQL, '产品编号');
    CpBhBox.Text := Cpbh;
    SeeBtn.Click;
  End
  Else Begin
    Cpbhs := TStringList.Create;
    Cpbhs := SelComm(Self);
    If Assigned(Cpbhs) And (Cpbhs.Count > 0) Then Begin
      Cpbh := Cpbhs.Strings[0];
      CpBhBox.Text := Cpbh;
      SeeBtn.Click;
    End;
    If Assigned(Cpbhs) Then Cpbhs.Free;
  End;
End;

Procedure TFrmGCxjHis.CpMcBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Cpbh, SelSQL: String;
  Cpbhs: TStrings;
Begin
  FKHJC := Trim(KhJcBox.Text);
  If KHJCChk.Checked And (FKHJC <> '') Then Begin
    SelSQL := 'Select 询价单号,产品编号,产品名称,产品规格,明细币别,工厂询价,产品单价 as 业务询价 from 工厂询价单明细 ';
    SelSQL := SelSQl + '  Where 询价单号 in (Select 询价单号 From 工厂询价单 Where 客户简称=' + ADDYH(FKHJC) + ')';
    Cpbh := SelTbl(SelSQL, '产品名称');
    CpMcBox.Text := Cpbh;
    SeeBtn.Click;
  End
  Else Begin
    Cpbhs := TStringList.Create;
    Cpbhs := SelComm(Self);
    If Assigned(Cpbhs) And (Cpbhs.Count > 0) Then Begin
      Cpbh := Cpbhs.Strings[0];
      Cpbh := GetFldValue('产品表', '产品名称', '产品编号=' + ADDYH(Cpbh));
      CpMcBox.Text := Cpbh;
      SeeBtn.Click;
    End;
    If Assigned(Cpbhs) Then Cpbhs.Free;
  End;
End;

End.

