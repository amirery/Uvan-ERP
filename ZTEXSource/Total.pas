unit Total;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Db, RM_PEHGrid, RM_FormReport, RxMemDS, Grids, DBGridEh, Printers,
  ExtCtrls, StdCtrls, Buttons, ComCtrls, RM_dset, RM_dbset, RM_class,
  RM_view, RM_chart, TeEngine, Series, TeeProcs, Chart, DbChart, RM_PChart,
  ImgList ;

type
  TFrmTotal = class(TForm)
    MemData: TRxMemoryData;
    MemDataS: TDataSource;
    RMFormReport1: TRMFormReport;
    RMPrintEHLib1: TRMPrintEHLib;
    Panel1: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBGridEh1: TDBGridEh;
    Panel3: TPanel;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Panel2: TPanel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Label1: TLabel;
    XBox: TComboBox;
    Label2: TLabel;
    YBox: TComboBox;
    RMChartObject1: TRMChartObject;
    RMMemData: TRMDBDataSet;
    Label3: TLabel;
    ChartType: TComboBox;
    Panel4: TPanel;
    Splitter1: TSplitter;
    DBChart1: TDBChart;
    Panel5: TPanel;
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    LabelBox: TComboBox;
    Series1: TBarSeries;
    Series2: TPieSeries;
    OrdBox: TComboBox;
    Label4: TLabel;
    ImageList1: TImageList;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGridEh1TitleClick(Column: TColumnEh);
    procedure BitBtn3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure MemDataAfterOpen(DataSet: TDataSet);
    procedure YBoxChange(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure LabelBoxChange(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure DBChart1ProcessRecord(Sender: TCustomDBChart;
      DataSet: TDataSet);
  private
    { Private declarations }
    DataIndex:Integer;  //要查询的数据类型
    RqType:Integer;     //如果是日期 则日期类型为 0,1,2
    HzFldList:TStrings; //要汇总的字段列表
    KeyFld:String;      //汇总的关键
    NewKeyFld:String;   //新的汇总关键字
    SortFld:String;
    Procedure ResutureTbl;   //重新建立数据结构
    Procedure TotalData;  //执行汇总数据
    Procedure SetOrderNo;        //设置序号
  public
    { Public declarations }
    RqStr:String;
    DataKeyStr:String;
    MainSet,DetailSet:TDataSet;
    DataSet:TDataSet;
    Function GetGroupConfig:Boolean;
  end;

var
  FrmTotal: TFrmTotal;

procedure OpenTotalData(aMainSet:TDataSet;aDetailSet:TDataSet=nil;aDataKeyStr:string='');  //汇总数据

implementation

uses TotalSet, MyPublic;

{$R *.dfm}
procedure OpenTotalData(aMainSet:TDataSet;aDetailSet:TDataSet;aDataKeyStr:string);  //汇总数据
begin
  FrmTotal := TFrmTotal.Create(Application);
  FrmTotal.DataKeyStr := aDataKeyStr;
  FrmTotal.RqStr := '';
  FrmTotal.MainSet := aMainSet;
  FrmTotal.DetailSet := aDetailSet;
  FrmTotal.DataSet := aMainSet;
  FrmTotal.FormStyle := FsMdiChild;
  FrmTotal.Show;
end;

Function TFrmTotal.GetGroupConfig:Boolean;
Var
  FrmTotalSet:TFrmTotalSet;
  i:integer;
begin
  Result :=False;
  If Not Assigned(DataSet) Then Exit;
  If Not DataSet.Active Then Exit;
  FrmTotalSet:=TFrmTotalSet.Create(Self);
  FrmTotalSet.MainSet := MainSet ;
  FrmTotalSet.DetailSet := DetailSet ;
  FrmTotalSet.DataSet := DataSet ;
  FrmTotalSet.DataKeyStr := DataKeyStr ;
  FrmTotalSet.SouBox.OnChange(FrmTotalSet.SouBox);
  Result := FrmTotalSet.ShowModal=MrOk;
  HzFldList.Clear ;
  If Result Then begin
    DataIndex := FrmTotalSet.SouBox.ItemIndex ; //要查询的数据类型
    KeyFld:= FrmTotalSet.ComboBox1.Items[FrmTotalSet.ComboBox1.ItemIndex];  //汇总的关键
    For i:=0 to FrmTotalSet.CheckListBox1.Items.Count -1 Do
      If FrmTotalSet.CheckListBox1.Checked[i] Then
        HzFldList.Add(FrmTotalSet.CheckListBox1.Items[i]);
    RqType := -1 ;
    If FrmTotalSet.Rb1.Enabled And FrmTotalSet.Rb1.Checked Then RQType := 0
    Else If FrmTotalSet.Rb2.Enabled And FrmTotalSet.Rb2.Checked Then RQType := 1
    Else If FrmTotalSet.Rb2.Enabled And FrmTotalSet.Rb2.Checked Then RQType := 2;
  End;
  FrmTotalSet.Free ;
End;

procedure TFrmTotal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle = FsMdiChild Then Action := CaFree ;
end;

procedure TFrmTotal.FormCreate(Sender: TObject);
begin
  DataIndex:=0;   //要查询的数据类型
  RqType:=-1;     //如果是日期 则日期类型为 0,1,2
  KeyFld:='';      //汇总的关键
  HzFldList:=TStringList.Create ; //要汇总的字段列表
end;

procedure TFrmTotal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  If Assigned(HzFldList) Then HzFldList.Free ;
End;

Procedure TFrmTotal.ResutureTbl;   //重新建立数据结构
Var
  i:Integer;
  Fld:TField;
Begin
  If DataIndex=0 Then DataSet := MainSet
  Else DataSet := DetailSet ;
  If (Not Assigned(DataSet)) And (Not DataSet.Active) Then Begin
    ShowMessage('数据集不能访问或数据没有打开!');
    Exit;
  End;
  If Trim(KeyFld)='' Then Begin
    ShowMessage('对不起,没有设置汇总关键字!');
    Exit;
  End;
  If MemData.Active Then MemData.Close ;
  Fld := DataSet.FindField(KeyFld);
  MemData.FieldDefs.Clear ;
  MemData.FieldDefs.Add('序号',FtInteger,0,False);
  MemData.FieldDefs.Add('记录数',FtInteger,0,False);
  NewKeyFld:=KeyFld;
  If Fld<>Nil Then Begin
    If Fld.DataType <> FtDateTime Then
      MemData.FieldDefs.Add(KeyFld,ftString,Fld.Size,False)
    Else Begin
      Case RqType Of
        0: Begin
             NewKeyFld:='年';
             MemData.FieldDefs.Add(NewKeyFld,ftString,4,False);
           End;
        1: Begin
             NewKeyFld:='年月';
             MemData.FieldDefs.Add(NewKeyFld,ftString,5,False);
           End;
        Else Begin
             NewKeyFld := KeyFld ;
             MemData.FieldDefs.Add(NewKeyFld,ftString,10,False);
           End;
      End;
    End;
  End;
  For i:=0 To HzFldList.Count -1 Do Begin
    Fld := Dataset.FindField(HzFldList.Strings[i]);
    If Fld<>Nil Then
      MemData.FieldDefs.Add(Fld.FullName,Fld.DataType,Fld.Size,False);
  End;
  Try MemData.Open ; Except End;
End;

Procedure TFrmTotal.TotalData;  //执行汇总数据
Var
  Mark:TBookMark;
  KeyValue:String;
  i:Integer;
  Cl:TColumnEh;
Begin
  ResutureTbl;   //重新建立数据结构
  If (Not Assigned(DataSet)) then Exit;
  If Not DataSet.Active Then DataSet.Open ;
  If Not MemData.Active Then MemData.Open ;
  If not MemData.IsEmpty Then MemData.EmptyTable ;
  If MemData.FindField(NewKeyFld)=Nil Then Begin
    ShowMessage('错误:不能定位汇总关键字!');
    Exit;
  End;
  Mark:=DataSet.GetBookmark ;
  DataSet.DisableControls ;
  DataSet.First ;
  While Not DataSet.Eof Do Begin
    Case RQType Of
      -1: KeyValue:=Trim(DataSet.FieldByName(KeyFld).AsString);
       0: If DataSet.FieldByName(KeyFld).IsNull Then KeyValue := '0年'
          Else KeyValue:=FormatDatetime('yy"年"',DataSet.FieldByName(KeyFld).AsDateTime);
       1: If DataSet.FieldByName(KeyFld).IsNull Then KeyValue := '0年月'
          Else KeyValue:=FormatDatetime('yy"-"mm',DataSet.FieldByName(KeyFld).AsDateTime);
       2: If DataSet.FieldByName(KeyFld).IsNull Then KeyValue := '0年月日'
          Else KeyValue:=FormatDatetime('yy"-"mm"-"dd',DataSet.FieldByName(KeyFld).AsDateTime);
       Else
          KeyValue:=Trim(DataSet.FieldByName(KeyFld).AsString);
    End;
    If Not MemData.Locate(NewKeyFld,KeyValue,[loCaseInsensitive]) Then Begin
      MemData.Append ;
      MemData.FieldByName(NewKeyFld).AsString := KeyValue ;
      MemData.FieldByName('序号').AsInteger := MemData.RecordCount+1;
      MemData.Post ;
    End;
    MemData.Edit ;
    MemData.FieldByName('记录数').AsInteger := MemData.FieldByName('记录数').AsInteger + 1 ;
    For i:=0 to HzFldList.Count -1 Do Begin
      If (DataSet.FindField(HzFldList.Strings[i])<>Nil) And (MemData.FindField(HzFldList.Strings[i])<>Nil) Then Begin
        MemData.FieldByName(HzFldList.Strings[i]).AsFloat := MemData.FieldByName(HzFldList.Strings[i]).AsFloat +
                                                             DataSet.FieldByName(HzFldList.Strings[i]).AsFloat ;
      End;
    End;
    DataSet.Next ;
  End;
  If DataSet.BookmarkValid(Mark) Then DataSet.GotoBookmark(Mark)
  Else DataSet.First ;
  DataSet.EnableControls ;
  MemData.First ;
  DbGridEh1.SetSumFooter ;
  DbGridEh1.SetCenterCaption ;
  For i:=0 to DbGridEh1.Columns.Count -1 Do Begin
    If DbGridEh1.Columns[i].Width > 180 Then
      DbGridEh1.Columns[i].Width := 180
    Else If DbGridEh1.Columns[i].Width <100 Then
      DbGridEh1.Columns[i].Width := 100 ;
    If (MemData.FindField(DbGridEh1.Columns[i].FieldName)<>Nil) And
       (MemData.FindField(DbGridEh1.Columns[i].FieldName) Is TNumericField) And
       (Pos('金额',DbGridEh1.Columns[i].FieldName)>0) Then
       DbGridEh1.Columns[i].DisplayFormat := ',0.00'; 
  End;
  Cl:=DbGridEh1.FieldColumns['序号'];
  If Cl<>Nil Then Begin
    Cl.Width := 30 ;
    Cl.Alignment := taCenter ;
    Cl.Footer.DisplayFormat := '共0条';
    Cl.Footer.ValueType := fvtCount ;
  End;
  Cl:=DbGridEh1.FieldColumns['记录数'];
  If Cl<>Nil Then Cl.Width := 40 ;
  SetOrderNo ;
End;

procedure TFrmTotal.FormShow(Sender: TObject);
Var
  XValueFld,YValueFld:String;
  i:integer;
begin
  If GetGroupConfig Then Begin
    TotalData;  //执行汇总数据
  End Else Begin
    Close;
  End;

  XValueFld:=Trim(GetIni('汇总表设置',DataKeyStr+DataSet.Name+'X数据',''));
  YValueFld:=Trim(GetIni('汇总表设置',DataKeyStr+DataSet.Name+'Y数据',''));
  XBox.ItemIndex := XBox.Items.IndexOf(XValueFld);
  If Xbox.ItemIndex = -1 Then XBox.ItemIndex := XBox.Items.IndexOf(KeyFld);
  YBox.ItemIndex := YBox.Items.IndexOf(YValueFld);
  For i:=0 to YBox.Items.Count -1 Do Begin
    If (Pos('金额',YBox.Items[i])>0) Then Begin
      YBox.ItemIndex := i ;
      Break ;
    End;
  End;
  If Ybox.ItemIndex = -1 Then YBox.ItemIndex := 0 ;
  YBox.OnChange(YBox);
end;

Procedure TFrmTotal.SetOrderNo;  //设置序号
Var
  Mark:TBookMark;
  i,Idx:Integer;
begin
  Idx:=OrdBox.ItemIndex ;
  If Idx=-1 Then Idx:=0;
  OrdBox.Items.Clear ;
  OrdBox.Items.Add('全部记录');
  If Not MemData.Active Then Exit;
  If MemData.FindField('序号')=Nil Then Exit;
  Mark:=MemData.GetBookmark ;
  MemData.DisableControls ;
  MemData.First ;
  i:=0;
  While Not MemData.Eof Do Begin
    i:=I+1;
    MemData.Edit ;
    MemData.FieldByName('序号').AsString := Inttostr(i);
    OrdBox.Items.Add('前'+Inttostr(i)+'条记录');
    MemData.Next ;
  End;
  If MemData.BookmarkValid(Mark) Then MemData.GotoBookmark(Mark)
  Else MemData.First ;
  MemData.EnableControls ;
  If OrdBox.ItemIndex>Idx Then OrdBox.ItemIndex := IDX
  Else OrdBox.ItemIndex := 0 ;
  If OrdBox.ItemIndex > 10 Then OrdBox.ItemIndex := 10 ;
  OrdBox.OnChange(OrdBox); 
End;


procedure TFrmTotal.DBGridEh1TitleClick(Column: TColumnEh);
begin
  If Pos(Column.FieldName,SortFld)=0 Then SortFld := Column.FieldName+' ASC'
  Else Begin
    If Pos(' DESC',SortFld)=0 Then SortFld := Column.FieldName+' DESC'
    Else SortFld := Column.FieldName+' ASC';
  End;
  MemData.SortOnFields(Column.FieldName,True,Pos(' DESC',SortFld)>0);
  If Pos(' ASC',SortFld)>0 Then Column.Title.SortMarker := smUpEh
  Else Column.Title.SortMarker := smDownEh ;
  SetOrderNo;  //设置序号
end;

procedure TFrmTotal.BitBtn3Click(Sender: TObject);
begin
  Close ;
end;

procedure TFrmTotal.Button1Click(Sender: TObject);    // 手动创建报表
{var
  v: TRMView;
  b: TRMBandView;
  Page: TRMPage;
  c:TRmChartView;
  d:TRmChartSeries;  }
begin
{  RMReport1.Pages.Clear;
  RmReport1.Pages.Add;              // create page
  Page := RMReport1.Pages[0];

  b := TRMBandView(RMCreateObject(gtBand, ''));  // create MasterData band
  b.SetBounds(0, 20, 0, 20);
  b.BandType := btMasterData;
  b.Dataset := 'RMMemData';
  Page.Objects.Add(b);

  v := RMCreateObject(gtMemo, '');  // create data field
  v.SetBounds(20, 20, 300, 20);
  v.LeftFrame.Visible := True ;
  v.TopFrame.Visible := True ;
  v.RightFrame.Visible := True ;
  v.BottomFrame.Visible := True ;
  v.Memo.Add('[MemData."客户名称"]');
  V.Name := 'LabelName';
  Page.Objects.Add(v);

  v := RMCreateObject(gtMemo, '');  // create data field
  v.SetBounds(320, 20, 100, 20);
  v.LeftFrame.Visible := True ;
  v.TopFrame.Visible := True ;
  v.RightFrame.Visible := True ;
  v.BottomFrame.Visible := True ;
  v.Memo.Add('[MemData."总金额"]');
  V.Name := 'ValueName';
  Page.Objects.Add(v);

  b := TRMBandView(RMCreateObject(gtBand, ''));  // create MasterData band
  b.SetBounds(0, 50, 0, 300);
  b.BandType := btMasterFooter;
  Page.Objects.Add(b);

  c:=TRMChartView.Create ;
  c.SetBounds(20,60,600,280);
  c.Visible := True ;
  d:=c.AddSeries ;
  d.ChartOptions.ChartType := Button1.Tag  ;
  d.LegendObj := 'LabelName';
  d.ValueObj :=  'ValueName';
  d.ChartOptions.ShowMarks := True ;
  c.ChartShowLegend := True ;
  C.ChartShowAxis := True ;
  Page.Objects.Add(c);

  RMReport1.ShowReport;
  Button1.Tag := Button1.Tag + 1;
  If Button1.Tag >7 Then Button1.Tag := 0 ;
  }
end;

procedure TFrmTotal.MemDataAfterOpen(DataSet: TDataSet);
Var
  i:Integer;
  ValueFld:String;
begin
  XBox.Items.Clear ;
  YBox.Items.Clear ;
  For i:=0 to MemData.FieldCount - 1 Do Begin
    If MemData.Fields[i] Is TNumericField Then
      YBox.Items.Add(MemData.Fields[i].FullName)
    Else If MemData.Fields[i].DataType In [FtString,ftMemo,ftFmtMemo] Then
      XBox.Items.Add(MemData.Fields[i].FullName);
  End;
  If XBox.Items.IndexOf(NewKeyFld)<>-1 Then
    XBox.Items.Delete(XBox.Items.IndexOf(NewKeyFld));
  XBox.Items.Insert(0,NewKeyFld);
  XBox.ItemIndex := XBox.Items.IndexOf(NewKeyFld) ;
  ValueFld := Trim(GetIniDef('汇总表设置',DataKeyStr+DataSet.Name+'Y数据','',''));
  YBox.ItemIndex := YBox.Items.IndexOf(ValueFld);
end;

procedure TFrmTotal.YBoxChange(Sender: TObject);
Var
  XValueFld,YValueFld:String;
  StyleIndex:Integer;
begin
  If XBox.ItemIndex = -1 Then XBox.ItemIndex := 0 ;
  If YBox.ItemIndex = -1 Then YBox.ItemIndex := 0 ;
  If ChartType.ItemIndex = -1 Then ChartType.ItemIndex := 0 ;
  
  Series1.Active := ChartType.ItemIndex = 0 ;
  Series2.Active := Not Series1.Active ;
  
  XValueFld := Trim(XBox.Items[XBox.ItemIndex]);
  YValueFld := Trim(YBox.Items[YBox.ItemIndex]);
  If (XValueFld='') Or (YValueFld='') Then Exit;
  If ChartType.ItemIndex =0 Then Begin
    StyleIndex := StrtoIntDef(GetIniDef('总汇表设置','柱状图标志类型','','4'),4);
    With Series1 Do Begin
      ParentChart:=DBChart1;
      CheckBox1.Checked := ShowInLegend ;
      CheckBox2.Checked := DbChart1.AxisVisible ;
      CheckBox3.Checked := DbChart1.View3D ;
      If DbChart1.View3D Then
        DbChart1.View3DOptions.Orthogonal := True ;
      CheckBox4.Checked := ColorEachPoint ;
      CheckBox5.Checked := Marks.Visible ;
      Marks.Style := TSeriesMarksStyle(StyleIndex);
      LabelBox.Itemindex := Ord(Marks.Style);
      DataSource := MemData;
      XLabelsSource := NewKeyFld ;
      XValues.ValueSource := '序号';
      YValues.ValueSource := YValueFld ;
      DbChart1.Title.Text.Text :='['+YValueFld+']柱状统计图';
    End;
    SetIni('汇总表设置',DataKeyStr+DataSet.Name+'X数据',XValueFld,'');
    SetIni('汇总表设置',DataKeyStr+DataSet.Name+'Y数据',YValueFld,'');
    DbChart1.CheckDatasource(Series1);
  End Else Begin
    StyleIndex := StrtoIntDef(GetIniDef('总汇表设置','饼状图标志类型','','1'),1);
    With Series2 Do Begin
      ParentChart:=DBChart1;
      CheckBox1.Checked := ShowInLegend ;
      CheckBox2.Checked := DbChart1.AxisVisible ;
      CheckBox3.Checked := DbChart1.View3D ;
      CheckBox4.Checked := ColorEachPoint ;
      CheckBox5.Checked := Marks.Visible ;
      Marks.Style := TSeriesMarksStyle(StyleIndex);
      LabelBox.Itemindex := Ord(Marks.Style);
      DataSource := MemData;
      XLabelsSource := NewKeyFld ;
      Series2.PieValues.ValueSource := YValueFld ;
      DbChart1.Title.Text.Text :='['+YValueFld+']饼状统计图';
    End;
    SetIni('汇总表设置',DataKeyStr+DataSet.Name+'X数据',XValueFld,'');
    SetIni('汇总表设置',DataKeyStr+DataSet.Name+'Y数据',YValueFld,'');
    DbChart1.CheckDatasource(Series2);
  End;

end;

procedure TFrmTotal.CheckBox1Click(Sender: TObject);
begin
  If ChartType.ItemIndex =0 Then Begin
    Series1.ShowInLegend := CheckBox1.Checked ;
    DbChart1.CheckDatasource(Series1);
  End Else Begin
    Series2.ShowInLegend := CheckBox1.Checked ;
    DbChart1.CheckDatasource(Series2);
  End;
end;

procedure TFrmTotal.CheckBox2Click(Sender: TObject);
begin
  DbChart1.AxisVisible := CheckBox2.Checked ;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);
end;

procedure TFrmTotal.CheckBox3Click(Sender: TObject);
begin
  DbChart1.View3D := CheckBox3.Checked ;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);
end;

procedure TFrmTotal.CheckBox4Click(Sender: TObject);
begin
  If ChartType.ItemIndex =0 Then Begin
    Series1.ColorEachPoint := CheckBox4.Checked ;
  End Else Begin
    Series2.ColorEachPoint := CheckBox4.Checked ;
  End;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);
end;

procedure TFrmTotal.CheckBox5Click(Sender: TObject);
begin
  If ChartType.ItemIndex =0 Then Begin
    Series1.Marks.Visible := CheckBox5.Checked ;
  End Else Begin
    Series2.Marks.Visible := CheckBox4.Checked ;
  End;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);
  LabelBox.Enabled := CheckBox5.Checked ;
end;

procedure TFrmTotal.LabelBoxChange(Sender: TObject);
begin
  If ChartType.ItemIndex =0 Then Begin
    Series1.Marks.Style := TSeriesMarksStyle(LabelBox.Itemindex);
    SetIni('总汇表设置','柱状图标志类型',InttoStr(LabelBox.Itemindex),'');
  End Else Begin
    Series2.Marks.Style := TSeriesMarksStyle(LabelBox.Itemindex);
    SetIni('总汇表设置','饼状图标志类型',InttoStr(LabelBox.Itemindex),'');
  End;
  If Series1.Active Then
    DbChart1.CheckDatasource(Series1)
  Else
    DbChart1.CheckDatasource(Series2);
end;

procedure TFrmTotal.BitBtn2Click(Sender: TObject);
begin
  RmFormReport1.PrintControl := DbGridEh1 ;
  RmFormReport1.PageHeader.Add('',Panel1.Font,TaCenter);
  RmFormReport1.PageHeader.Add(Panel1.Caption,Panel1.Font,TaCenter);
  RmFormReport1.PageHeader.Add(DataKeyStr+'根据['+NewKeyFld+']汇总情况列表  '+RqStr,Font,taLeftJustify);
  RmFormReport1.ShowReport ;
end;

procedure TFrmTotal.BitBtn5Click(Sender: TObject);
Var
  BColor,EColor:TColor ;
begin
  BColor := DbChart1.Gradient.StartColor ;
  EColor := DbChart1.Gradient.EndColor ;
  Try
    DbChart1.Gradient.StartColor := ClWhite ;
    DbChart1.Gradient.EndColor := ClWhite ;
    DbChart1.PrintOrientation(poLandscape);
  Finally
    DbChart1.Gradient.StartColor := BColor ;
    DbChart1.Gradient.EndColor := EColor ;
  End;
end;

procedure TFrmTotal.DBChart1ProcessRecord(Sender: TCustomDBChart;
  DataSet: TDataSet);
begin
  If OrdBox.ItemIndex > 0 Then Begin
    If DataSet.FieldByName('序号').AsInteger >OrdBox.ItemIndex Then Begin
      Abort;
    End;
  End;
end;

end.
