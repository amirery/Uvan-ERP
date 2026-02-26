Unit HzData;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ExtCtrls, AutoPnl, dxPageControl, cxControls, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, Printers,
  cxDataStorage, cxEdit, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Series, TeEngine, TeeProcs, Chart, DbChart,
  cxSplitter, StdCtrls, Buttons, cxPC;

Type
  TFrmHzData = Class(TForm)
    AutoPanel1: TAutoPanel;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    dxTabSheet2: TdxTabSheet;
    HzQry: TADOQuery;
    HzQrys: TDataSource;
    Timer1: TTimer;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    MsgPnl: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    XBox: TComboBox;
    YBox: TComboBox;
    ChartType: TComboBox;
    Panel5: TPanel;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    LabelBox: TComboBox;
    OrdBox: TComboBox;
    cxSplitter1: TcxSplitter;
    DBChart1: TDBChart;
    Series1: TBarSeries;
    Series2: TPieSeries;
    cxTab: TcxTabControl;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormShow(Sender: TObject);
    Procedure Timer1Timer(Sender: TObject);
    Procedure YBoxChange(Sender: TObject);
    Procedure CheckBox1Click(Sender: TObject);
    Procedure CheckBox2Click(Sender: TObject);
    Procedure CheckBox3Click(Sender: TObject);
    Procedure CheckBox4Click(Sender: TObject);
    Procedure CheckBox5Click(Sender: TObject);
    Procedure LabelBoxChange(Sender: TObject);
    Procedure BitBtn5Click(Sender: TObject);
    Procedure BitBtn6Click(Sender: TObject);
    Procedure HzQryAfterOpen(DataSet: TDataSet);
    Procedure cxTabChange(Sender: TObject);
    Procedure View1DataControllerFilterChanged(Sender: TObject);
    procedure dxPageChange(Sender: TObject);
    procedure DBChart1ProcessRecord(Sender: TCustomDBChart;
      DataSet: TDataSet);
  Private
    { Private declarations }
    Procedure ShowMsg(Msg: String = ''); //显示信息
    Procedure HideMsg; //隐藏信息

    Function TranFldList(Tbl, Al: String; Var vList: Tstrings): String; //获取字段列表
    Procedure DelHzQry(TmpTbl: String); //删除以前汇总时存在临时表
    Procedure CreateToTemp(CreateSQL: String); //将数据存入临时表
    Procedure SaveHzToTemp(RunSQL: String); //将汇总数据存入临时表
    Procedure GroupData; //汇总数据
  Public
    { Public declarations }
    AdoSet: TCustomADODataSet; //汇总用的源数据
    SumList, GroupList: String; //汇总列表,分类汇总
    aIsTbl, bIsTbl, cIsTbl: String; {a.*,b.*,c.*代表的表}
  End;

Procedure ShowHzData(aOwner: TForm; AdoSet: TCustomADODataSet; SumList, GroupList: String; aIsTbl: String = ''; bIsTbl: String = ''; cIsTbl: String = ''); //显示汇总数据

Var
  FrmHzData: TFrmHzData;

Implementation

Uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Procedure ShowHzData(aOwner: TForm; AdoSet: TCustomADODataSet; SumList, GroupList: String; aIsTbl: String = ''; bIsTbl: String = ''; cIsTbl: String = ''); //显示汇总数据
Begin
  FrmHzData := TFrmHzData.Create(aOwner);
  FrmHzData.AdoSet := AdoSet;
  FrmHzData.SumList := SumList;
  FrmHzData.GroupList := GroupList;
  FrmHzData.aIsTbl := aIsTbl;
  FrmHzData.bIsTbl := bIsTbl;
  FrmHzData.cIsTbl := cIsTbl;
  FrmHzData.FormStyle := FsMdiChild;
  FrmHzData.Show;
End;

Procedure TFrmHzData.ShowMsg(Msg: String = ''); //显示信息
Begin
  If MsgPnl.Tag < 1 Then Begin
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
    MsgPnl.Tag := 1;
    MsgPnl.BringToFront;
  End;
  If Not MsgPnl.Visible Then MsgPnl.Visible := True;
  If Msg <> '' Then
    MsgPnl.Caption := Msg;
  Application.ProcessMessages;
End;

Procedure TFrmHzData.HideMsg; //隐藏信息
Begin
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

Procedure TFrmHzData.DelHzQry(TmpTbl: String); //删除以前汇总时存在临时表
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Try
    Qry.Connection := SvData.Adoc;
    Qry.SQL.Text := 'If exists (select * from dbo.sysobjects where id = object_id(N''[dbo].[' + TmpTbl + ']'') and OBJECTPROPERTY(id, N''IsUserTable'') = 1)';
    Qry.SQL.Add('Drop table [dbo].[' + TmpTbl + ']');
    Try
      Qry.ExecSQL;
    Except
      ShowMessage('不能删除临时表[' + TmpTbl + ']');
      CopyTo(Qry.SQL.Text);
    End;
  Finally
    Qry.Free;
  End;
End;

Function TFrmHzData.TranFldList(Tbl, Al: String; Var vList: Tstrings): String; //获取字段列表
Var
  Qry: TAdoQuery;
  i: Integer;
  Fld, Rs: String;
Begin
  Rs := '';
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.Adoc;
  Qry.SQL.Text := 'Select Top 0 * From ' + Tbl;
  Try
    Qry.Open;
    For i := 0 To Qry.FieldCount - 1 Do Begin
      Fld := Qry.Fields[i].FullName;
      If Qry.Fields[i].DataType = ftAutoInc Then Continue;
      If VList.IndexOf(Fld) = -1 Then Begin
        vList.Add(Fld);
        If rs <> '' Then rs := rs + ',';
        rs := Rs + Al + Fld;
      End;
    End;
    Result := Rs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmHzData.CreateToTemp(CreateSQL: String); //将数据存入临时表
Var
  Qry: TAdoQuery;
  pat: Integer;
  List: TStrings;
  ss: String;
Begin
  CreateSQL := Trim(CreateSQL);
  List := TStringList.Create;
  pat := Pos('A.*', UpperCase(CreateSQL));
  If (pat > 0) And (aIsTbl <> '') Then Begin
    ss := TranFldList(aIsTbl, 'a.', List); //获取字段列表
    If ss <> '' Then Begin
      CreateSQL := Copy(CreateSQL, 1, Pat - 1) + ss + Copy(CreateSQL, Pat + 3, Length(CreateSQL));
    End;
  End;
  pat := Pos('B.*', UpperCase(CreateSQL));
  If (pat > 0) And (bIsTbl <> '') Then Begin
    ss := TranFldList(bIsTbl, 'b.', List); //获取字段列表
    If ss <> '' Then Begin
      CreateSQL := Copy(CreateSQL, 1, Pat - 1) + ss + Copy(CreateSQL, Pat + 3, Length(CreateSQL));
    End;
  End;
  pat := Pos('C.*', UpperCase(CreateSQL));
  If (pat > 0) And (cIsTbl <> '') Then Begin
    ss := TranFldList(cIsTbl, 'c.', List); //获取字段列表
    If ss <> '' Then Begin
      CreateSQL := Copy(CreateSQL, 1, Pat - 1) + ss + Copy(CreateSQL, Pat + 3, Length(CreateSQL));
    End;
  End;
  Qry := TAdoQuery.Create(Self);
  Try
    Qry.Connection := SvData.Adoc;
    Qry.SQL.Text := CreateSQL;
    Try
      Qry.ExecSQL;
    Except
      ShowMessage('不能将数据存入临时表');
      CopyTo(Qry.SQL.Text);
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmHzData.SaveHzToTemp(RunSQL: String); //将汇总数据存入临时表
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Try
    Qry.Connection := SvData.Adoc;
    Qry.SQL.Text := RunSQL;
    Try
      Qry.ExecSQL;
    Except
      CopyTo(Qry.SQL.Text);
      ShowMessage('不能将汇总数据存入临时表');
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmHzData.GroupData; //汇总数据
Var
  Idx, K: Integer;
  List: TStrings;
  HzTbl, GrpTbl, OrdFld, KeyFld: String;
  SQLStr, CreaSQL: String;
  Fld, AddFld, LFld, GrpFld: String;
Begin
  If Not Assigned(AdoSet) Then Exit;
  SQLStr := '';
  If AdoSet Is TAdoQuery Then
    SQLStr := (AdoSet As TAdoQuery).SQL.Text
  Else
    If AdoSet Is TAdoDataSet Then
    SQLStr := (AdoSet As TAdoDataSet).CommandText
  Else
    Exit;
  If Trim(SQLStr) = '' Then Exit;
  HzTbl := '汇总数据源临时表';
  GrpTbl := '汇总临时表';
  OrdFld := '排序字段';
  KeyFld := '列表字段';
  List := TStringList.Create;
  Try
    ShowMsg(); //显示信息
    DelHzQry(HzTbl); //删除以前汇总时存在临时表
    DelHzQry(GrpTbl); //删除以前汇总时存在临时表
    CreaSQL := AddIntoSQL(SQLStr, HzTbl); //向SQL语句插入INTO字句
    CreateToTemp(CreaSQL); //将数据存入临时表
    SetStrtoList(GroupList, List);
    {首先将数据汇总}
    LFld := '';
    For K := 1 To List.Count + 1 Do
      LFld := '  ' + LFld;
    If LFld <> '' Then LFld := '''' + LFld + '''';
    If LFld <> '' Then LFld := LFld + '+';
    LFld := LFld + '''总计''';
    SQLStr := 'Select ' + LFld + '+Space(200) As ' + OrdFld + ',' + LFld + '+Space(200) As ' + KeyFld + ',' + SumList;
    SQLStr := SQLStr + ',0 As 级别,0 As 序号,Space(10) As 拼音';
    SQLStr := SQLStr + ' Into ' + GrpTbl;
    SQLStr := SQLStr + ' From ' + HzTbl;
    //    SQLStr := SQLStr + ' Group By ' + GrpFld;
    SaveHzToTemp(SQLStr); //将汇总数据存入临时表

    {其他汇总各个级别}
    AddFld := '';
    GrpFld := '';
    For Idx := 0 To List.Count - 1 Do Begin
      Fld := Trim(List.Strings[Idx]);
      If AddFld <> '' Then AddFld := AddFld + '+';
      AddFld := AddFld + 'IsNull(' + Fld + ',''__'')';
      If GrpFld <> '' Then GrpFld := GrpFld + ',';
      GrpFld := GrpFld + Fld;
      LFld := '';
      For K := 1 To Idx Do
        LFld := '  ' + LFld;
      If LFld <> '' Then LFld := '''' + LFld + '''';
      If LFld <> '' Then LFld := LFld + '+';
      LFld := LFld + 'RTrim(IsNull(' + Fld + ',''__''))';
      SQLStr := 'Insert Into ' + GrpTbl;
      SQLStr := SQLStr + ' Select (' + AddFld + ') As ' + OrdFld + ',' + LFld + ' As ' + KeyFld + ',' + SumList;
      SQLStr := SQLStr + ',' + InttoStr(Idx + 1) + ' As 级别,0 As 序号,Space(10) As 拼音';
      SQLStr := SQLStr + ' From ' + HzTbl;
      SQLStr := SQLStr + ' Group By ' + GrpFld;
      SaveHzToTemp(SQLStr); //将汇总数据存入临时表
    End;
    If HzQry.Active Then HzQry.Close;
    HzQry.SQL.Text := 'Select * From ' + GrpTbl;
    HzQry.SQL.Add('Order By ' + OrdFld + ',级别');
    Try
      HzQry.Open;
      View1.CreateDefaultColumn;
      HzQry.First;
      OrdBox.Items.Clear;
      OrdBox.Items.Add('全部记录');
      Idx := 0;
      While Not HzQry.Eof Do Begin
        HzQry.Edit;
        Inc(Idx);
        HzQry.FieldByName('序号').AsInteger := Idx;
        HzQry.FieldByName('拼音').AsString := Copy(SearchPY(Trim(HzQry.FieldByName(KeyFld).AsString)),1,10);
        OrdBox.Items.Add('前' + Inttostr(Idx) + '条记录');
        HzQry.Next;
      End;
      HzQry.First;
      If Assigned(View1.GetColumnByFieldName(OrdFld)) Then Begin
        View1.GetColumnByFieldName(OrdFld).Visible := False;
      End;
    Except
      CopyTo(HzQry.SQL.Text);
      ShowMessage('不能下载最后下载数据,请重试!');
    End;
  Finally
    HideMsg;
    List.Free;
    DelHzQry(HzTbl); //删除以前汇总时存在临时表
    DelHzQry(GrpTbl); //删除以前汇总时存在临时表
  End;
End;

Procedure TFrmHzData.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmHzData.FormShow(Sender: TObject);
Begin
  ShowMsg(); //显示信息
  DxPage.HideTabs := True;
  CxTab.TabIndex := 0;
  DxPage.ActivePageIndex := 0;
End;

Procedure TFrmHzData.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  GroupData; //汇总数据
End;

Procedure TFrmHzData.YBoxChange(Sender: TObject);
Var
  XValueFld, YValueFld: String;
  StyleIndex: Integer;
Begin
  If XBox.ItemIndex = -1 Then XBox.ItemIndex := 0;
  If YBox.ItemIndex = -1 Then YBox.ItemIndex := 0;
  If ChartType.ItemIndex = -1 Then ChartType.ItemIndex := 0;

  Series1.Active := ChartType.ItemIndex = 0;
  Series2.Active := Not Series1.Active;

  XValueFld := Trim(XBox.Items[XBox.ItemIndex]);
  YValueFld := Trim(YBox.Items[YBox.ItemIndex]);
  If (XValueFld = '') Or (YValueFld = '') Then Exit;
  If ChartType.ItemIndex = 0 Then Begin
    StyleIndex := StrtoIntDef(GetIniDef('总汇表设置', '柱状图标志类型', '', '4'), 4);
    With Series1 Do Begin
      ParentChart := DBChart1;
      CheckBox1.Checked := ShowInLegend;
      CheckBox2.Checked := DbChart1.AxisVisible;
      CheckBox3.Checked := DbChart1.View3D;
      If DbChart1.View3D Then
        DbChart1.View3DOptions.Orthogonal := True;
      CheckBox4.Checked := ColorEachPoint;
      CheckBox5.Checked := Marks.Visible;
      Marks.Style := TSeriesMarksStyle(StyleIndex);
      LabelBox.Itemindex := Ord(Marks.Style);
      DataSource := HzQry;
      XLabelsSource := '拼音';
      XValues.ValueSource := '序号';
      YValues.ValueSource := YValueFld;
      DbChart1.Title.Text.Text := '[' + YValueFld + ']柱状统计图';
    End;
    DbChart1.CheckDatasource(Series1);
  End
  Else Begin
    StyleIndex := StrtoIntDef(GetIniDef('总汇表设置', '饼状图标志类型', '', '1'), 1);
    With Series2 Do Begin
      ParentChart := DBChart1;
      CheckBox1.Checked := ShowInLegend;
      CheckBox2.Checked := DbChart1.AxisVisible;
      CheckBox3.Checked := DbChart1.View3D;
      CheckBox4.Checked := ColorEachPoint;
      CheckBox5.Checked := Marks.Visible;
      Marks.Style := TSeriesMarksStyle(StyleIndex);
      LabelBox.Itemindex := Ord(Marks.Style);
      DataSource := HzQry;
      XLabelsSource := '拼音';
      Series2.PieValues.ValueSource := YValueFld;
      DbChart1.Title.Text.Text := '[' + YValueFld + ']饼状统计图';
    End;
    DbChart1.CheckDatasource(Series2);
  End;

End;

Procedure TFrmHzData.CheckBox1Click(Sender: TObject);
Begin
  If ChartType.ItemIndex = 0 Then Begin
    Series1.ShowInLegend := CheckBox1.Checked;
    DbChart1.CheckDatasource(Series1);
  End
  Else Begin
    Series2.ShowInLegend := CheckBox1.Checked;
    DbChart1.CheckDatasource(Series2);
  End;
End;

Procedure TFrmHzData.CheckBox2Click(Sender: TObject);
Begin
  DbChart1.AxisVisible := CheckBox2.Checked;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);

End;

Procedure TFrmHzData.CheckBox3Click(Sender: TObject);
Begin
  DbChart1.View3D := CheckBox3.Checked;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);

End;

Procedure TFrmHzData.CheckBox4Click(Sender: TObject);
Begin
  If ChartType.ItemIndex = 0 Then Begin
    Series1.ColorEachPoint := CheckBox4.Checked;
  End
  Else Begin
    Series2.ColorEachPoint := CheckBox4.Checked;
  End;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);

End;

Procedure TFrmHzData.CheckBox5Click(Sender: TObject);
Begin
  If ChartType.ItemIndex = 0 Then Begin
    Series1.Marks.Visible := CheckBox5.Checked;
  End
  Else Begin
    Series2.Marks.Visible := CheckBox4.Checked;
  End;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);
  LabelBox.Enabled := CheckBox5.Checked;

End;

Procedure TFrmHzData.LabelBoxChange(Sender: TObject);
Begin
  If ChartType.ItemIndex = 0 Then Begin
    Series1.Marks.Style := TSeriesMarksStyle(LabelBox.Itemindex);
    SetIni('总汇表设置', '柱状图标志类型', InttoStr(LabelBox.Itemindex), '');
  End
  Else Begin
    Series2.Marks.Style := TSeriesMarksStyle(LabelBox.Itemindex);
    SetIni('总汇表设置', '饼状图标志类型', InttoStr(LabelBox.Itemindex), '');
  End;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);

End;

Procedure TFrmHzData.BitBtn5Click(Sender: TObject);
Var
  BColor, EColor: TColor;
Begin
  BColor := DbChart1.Gradient.StartColor;
  EColor := DbChart1.Gradient.EndColor;
  Try
    DbChart1.Gradient.StartColor := ClWhite;
    DbChart1.Gradient.EndColor := ClWhite;
    DbChart1.PrintOrientation(poLandscape);
  Finally
    DbChart1.Gradient.StartColor := BColor;
    DbChart1.Gradient.EndColor := EColor;
  End;

End;

Procedure TFrmHzData.BitBtn6Click(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHzData.HzQryAfterOpen(DataSet: TDataSet);
Var
  i: Integer;
  ValueFld: String;
Begin
  XBox.Items.Clear;
  YBox.Items.Clear;
  For i := 0 To DataSet.FieldCount - 1 Do Begin
    If DataSet.Fields[i] Is TNumericField Then
      YBox.Items.Add(DataSet.Fields[i].FullName)
    Else
      If DataSet.Fields[i].DataType In [FtString, ftMemo, ftFmtMemo] Then
      XBox.Items.Add(DataSet.Fields[i].FullName);
  End;
  If XBox.Items.IndexOf('拼音') <> -1 Then
    XBox.Items.Delete(XBox.Items.IndexOf('拼音'));
  XBox.Items.Insert(0, '拼音');
  XBox.ItemIndex := XBox.Items.IndexOf('拼音');
  ValueFld := '金额';
  YBox.ItemIndex := YBox.Items.IndexOf(ValueFld);
End;

Procedure TFrmHzData.cxTabChange(Sender: TObject);
Begin
  DxPage.ActivePageIndex := CxTab.TabIndex;
End;

Procedure TFrmHzData.View1DataControllerFilterChanged(Sender: TObject);
Var
  Idx: Integer;
Begin
  If Not HzQry.Active Then Exit;
  HzQry.First;
  OrdBox.Items.Clear;
  OrdBox.Items.Add('全部记录');
  Idx := 0;
  While Not HzQry.Eof Do Begin
    HzQry.Edit;
    Inc(Idx);
    HzQry.FieldByName('序号').AsInteger := Idx;
    HzQry.FieldByName('拼音').AsString := Copy(SearchPY(Trim(HzQry.FieldByName('列表字段').AsString)),1,10);
    OrdBox.Items.Add('前' + Inttostr(Idx) + '条记录');
    HzQry.Next;
  End;
  HzQry.First;
End;

procedure TFrmHzData.dxPageChange(Sender: TObject);
begin
  If DxPage.ActivePageIndex=1 Then Begin
    YBox.OnChange(YBox);
  End;
end;

procedure TFrmHzData.DBChart1ProcessRecord(Sender: TCustomDBChart;
  DataSet: TDataSet);
begin
  If OrdBox.ItemIndex > 0 Then Begin
    If DataSet.FieldByName('序号').AsInteger > OrdBox.ItemIndex Then Begin
      Abort;
    End;
  End;
end;

End.

