Unit PrintGrid;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RXCtrls, StdCtrls, RxRichEd, RM_PEHGrid, RM_FormReport, ExtCtrls,
  Buttons, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView, Printers,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Grids,
  DBGridEh, ComCtrls, ADODB, MyPublic, siComp, siLngLnk, cxGridDBBandedTableView;

Type
  TFrmPrnGrid = Class(TForm)
    GroupBox1: TGroupBox;
    ComboBox1: TComboBox;
    GroupBox2: TGroupBox;
    LBox: TRxCheckListBox;
    GroupBox3: TGroupBox;
    RMFormReport1: TRMFormReport;
    RMPrintEHLib1: TRMPrintEHLib;
    GroupBox4: TGroupBox;
    Image1: TImage;
    Image2: TImage;
    GroupBox5: TGroupBox;
    CHK1: TCheckBox;
    CHK2: TCheckBox;
    PrintBtn: TBitBtn;
    CancelBtn: TBitBtn;
    DBGridEh1: TDBGridEh;
    Edit1: TRichEdit;
    PageSetBtn: TSpeedButton;
    siLangLinked1: TsiLangLinked;
    Procedure FormShow(Sender: TObject);
    Procedure ComboBox1Change(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure Button1Click(Sender: TObject);
    Procedure PageSetBtnClick(Sender: TObject);
    procedure LBoxClickCheck(Sender: TObject);
  Private
    { Private declarations }
    Procedure SortDataSet;
  Public
    { Public declarations }
    MainView: TcxGridTableView;
    DetailView: TcxGridTableView;
    MainTitle, SubTitle: String;
    PgOr:TPrinterOrientation;  //纸张方向 默认 纵向 poPortrait

    Procedure FreshViewFld;
    Procedure SaveViewFld;
  End;

Var
  FrmPrnGrid: TFrmPrnGrid;

Procedure PrintGridView(AMainView: TcxGridTableView; ADetailView: TcxGridTableView = Nil; aMainTitle: String = ''; aSubTitle: String = '';aPgOr:TPrinterOrientation=poLandscape);

Implementation

{$R *.dfm}

Procedure PrintGridView(AMainView: TcxGridTableView; ADetailView: TcxGridTableView = Nil; aMainTitle: String = ''; aSubTitle: String = '';aPgOr:TPrinterOrientation=poLandscape);
Var
  FrmPrnGrid: TFrmPrnGrid;
Begin
  FrmPrnGrid := TFrmPrnGrid.Create(Application);
  FrmPrnGrid.MainView := aMainView;
  FrmPrnGrid.DetailView := aDetailView;
  FrmPrnGrid.MainTitle := aMainTitle;
  FrmPrnGrid.SubTitle := aSubTitle;
  FrmPrnGrid.PgOr := aPgOr;
  FrmPrnGrid.ShowModal;
  FrmPrnGrid.Free;
End;

Procedure SetStrToList(FromStr: String; SetList: TStrings); //把字符串转换为列表
Var
  i: Integer;
  Spc: Char;
  s: String;
Begin
  If Not Assigned(SetList) Then
    SetList.Create;
  FromStr := Trim(FromStr);
  If FromStr = '' Then
    Exit;
  SetList.Clear;
  If Pos(';', FromStr) <> 0 Then
    Spc := ';'
  Else
    If Pos(',', FromStr) <> 0 Then
    Spc := ','
  Else
  Begin
    SetList.Add(FromStr);
    Exit;
  End;
  If Copy(FromStr, Length(FromStr), 1) <> Spc Then
    FromStr := FromStr + Spc;
  S := '';
  For i := 1 To Length(FromStr) Do
  Begin
    If FromStr[i] = Spc Then
    Begin
      s := UpperCase(Trim(s));
      If S <> '' Then
        SetList.Add(S);
      S := '';
      Continue;
    End;
    s := S + FromStr[i];
  End;
End;

Procedure TFrmPrnGrid.SortDataSet;
Begin

End;

Procedure TFrmPrnGrid.FreshViewFld;
Var
  View: TcxGridTableView;
  ViewA:TcxGridDBTableView;
  VIewB:TcxGridDBBandedTableView;
  i, Idx: Integer;
Begin
  If ComboBox1.ItemIndex = 0 Then
    View := MainView
  Else
  Begin
    If Assigned(DetailView) Then
      View := DetailView
    Else
      View := MainView;
    If Not Assigned(DetailView) Then
    Begin
      ComboBox1.ItemIndex := 0;
      Exit;
    End;
  End;
  If Not Assigned(View) Then
    Exit;
  LBox.Items.Clear;
  if View is TcxGridDBTableView then begin
    ViewA:=TcxGridDBTableView(View);
    For i := 0 To ViewA.ColumnCount - 1 Do Begin
      Idx := LBox.Items.Add(ViewA.Columns[i].DataBinding.FieldName);
      LBox.Checked[Idx] := ViewA.Columns[i].Visible And ViewA.Columns[i].PrintVisible;
    End;
  end else
  if View is TcxGridDBBandedTableView then begin
    ViewB:=TcxGridDBBandedTableView(View);
    For i := 0 To ViewB.ColumnCount - 1 Do Begin
      Idx := LBox.Items.Add(ViewB.Columns[i].DataBinding.FieldName);
      LBox.Checked[Idx] := ViewB.Columns[i].Visible And ViewB.Columns[i].PrintVisible;
    End;
  end;

End;

Procedure TFrmPrnGrid.SaveViewFld; //保存不需打开的列
Var
  View: TcxGridTableView;
  i: Integer;
  s: String;
Begin
  If ComboBox1.ItemIndex = 0 Then
    View := MainView
  Else
    View := DetailView;
  If Not Assigned(View) Then
    Exit;
  s := '';
  For i := 0 To LBox.Items.Count - 1 Do
  Begin
    If Not Lbox.Checked[i] Then
      s := s + LBox.Items[i] + ';';
  End;
  SetIni('表格打印', View.Name + '不打印的列', S, '');
End;

Procedure TFrmPrnGrid.ComboBox1Change(Sender: TObject);
Begin
  FreshViewFld;
End;

Procedure TFrmPrnGrid.FormShow(Sender: TObject);
Begin
  FreshViewFld;
  Edit1.Lines.Text := Trim(MainTitle);
  RMFormReport1.PageLayout.pgOr := PgOr;
  Image2.Visible := RMFormReport1.PageLayout.pgOr = poLandscape;
  Image1.Visible := Not Image2.Visible;
End;

Procedure TFrmPrnGrid.PrintBtnClick(Sender: TObject);
Var
  View: TcxGridTableView;
  ViewA:TcxGridDBTableView;
  VIewB:TcxGridDBBandedTableView;
  ds:TDataSource;
  i: Integer;
  Fld: String;
  Dt: TDataSet;
  Qcl: TcxGridDbColumn;
  QclB: TcxGridDBBandedColumn;
  Cl: TColumnEh;
  GroupFld, SortFld,sFilter: String;
  Col: TColumnEh;
  isViewA:Boolean;
Begin
  GroupFld := '';
  If ComboBox1.ItemIndex = 0 Then
    View := MainView
  Else
  Begin
    If Assigned(DetailView) Then
      View := DetailView
    Else
      View := MainView;
    If Not Assigned(DetailView) Then
    Begin
      ComboBox1.ItemIndex := 0;
      Exit;
    End;
  End;
  If Not Assigned(View) Then Exit;
  if View is TcxGridDBTableView then begin
    isViewA:=True;
    ViewA:=TcxGridDBTableView(View);
    Dt := ViewA.DataController.DataSet;
    ds := ViewA.DataController.DataSource;
  end else begin
    isViewA:=False;
    ViewB:=TcxGridDBBandedTableView(View);
    Dt := ViewB.DataController.DataSet;
    ds := ViewB.DataController.DataSource;
  end;
  If Not Dt.Active Then Exit;

  if View.DataController.Filter.IsFiltering then begin
    sFilter := View.DataController.Filter.FilterText;
    try
      Dt.Filter := sFilter;
      Dt.Filtered := True;
      Dt.First;
    except
      Dt.Filtered := False;
    end;
  end; 
  RMFormReport1.PageHeader.Clear;
  RMFormReport1.PageHeader.Add('', Font, taCenter);
  If ComboBox1.ItemIndex = 0 Then
    RMFormReport1.PageHeader.Add(Edit1.Text, Edit1.Font, taCenter) //  +'(主表)'
  Else
    RMFormReport1.PageHeader.Add(Edit1.Text, Edit1.Font, taCenter); //  +'(明细)'
  RMFormReport1.PageHeader.Add('', Font, taCenter);
  RMFormReport1.PageHeader.Add(SubTitle, Font, taCenter);
  RMFormReport1.ReportTitle := Trim(Edit1.Text);
  If CHK1.Checked And (Not (rmgoAppendBlank In RMFormReport1.ReportOptions)) Then
    RMFormReport1.ReportOptions := RMFormReport1.ReportOptions + [rmgoAppendBlank];
  If (Not CHK1.Checked) And (rmgoAppendBlank In RMFormReport1.ReportOptions) Then
    RMFormReport1.ReportOptions := RMFormReport1.ReportOptions - [rmgoAppendBlank];
  If CHK2.Checked And (Not (rmgoGridNumber In RMFormReport1.ReportOptions)) Then
    RMFormReport1.ReportOptions := RMFormReport1.ReportOptions + [rmgoGridNumber];
  If (Not CHK2.Checked) And (rmgoGridNumber In RMFormReport1.ReportOptions) Then
    RMFormReport1.ReportOptions := RMFormReport1.ReportOptions - [rmgoGridNumber];
  DbGridEh1.Columns.Clear;
  For i := 0 To LBox.Items.Count - 1 Do Begin
    If Not LBox.Checked[i] Then
      Continue;
    Fld := LBox.Items[i];
    If Dt.FindField(Fld) = Nil Then
      Continue;
    if isViewA then begin
      Qcl := ViewA.GetColumnByFieldName(Fld);
      If Qcl = Nil Then
        Continue;
      If Qcl.GroupIndex = 0 Then
      Begin
        GroupFld := Qcl.DataBinding.FieldName;
      End;
      Cl := DbGridEh1.Columns.Add;
      Cl.FieldName := Fld;
      Cl.Width := Qcl.Width;
      Cl.Title.Caption := Qcl.Caption;
      Cl.Title.Alignment := taCenter;
    end else begin
      QclB := ViewB.GetColumnByFieldName(Fld);
      If QclB = Nil Then
        Continue;
      If QclB.GroupIndex = 0 Then
      Begin
        GroupFld := QclB.DataBinding.FieldName;
      End;
      Cl := DbGridEh1.Columns.Add;
      Cl.FieldName := Fld;
      Cl.Width := QclB.Width;
      Cl.Title.Caption := QclB.Caption;
      Cl.Title.Alignment := taCenter;
    end;
  End;
  Dt.DisableControls;
  DbGridEh1.DataSource := ds;
  DbGrideh1.TitleHeight := Canvas.TextHeight('W') * 2;
  If Not DbGridEh1.SumList.Active Then
    DbGridEh1.SumList.Active := True;
  DbGridEh1.SetSumFooter; //自动根据字段汇总脚注
  DbGridEh1.SumList.RecalcAll;
  RmFormReport1.Groups.Clear;
  If GroupFld <> '' Then
  Begin
    RmFormReport1.Groups.Add;
    RmFormReport1.Groups.Items[0].GroupFieldName := GroupFld;
    If Dt Is TCustomADODataSet Then
    Begin
      TCustomADODataSet(DT).Sort := GroupFld + ' DESC ';
    End;
  End;
  SortFld := '';
  For i := 0 To View.ColumnCount - 1 Do
  Begin
    If View.Columns[i].SortIndex = 0 Then Begin
      if isViewA then SortFld := ViewA.Columns[i].DataBinding.FieldName
      else SortFld := ViewB.Columns[i].DataBinding.FieldName;
    End;
  End;
  If SortFld <> '' Then
  Begin
    Col := DbGridEh1.FindColumn(SortFld);
    If Col <> Nil Then
      DbGridEh1.SortByColumn(Col);
  End;
  RMFormReport1.PrintControl := DbGridEh1;
  RMFormReport1.BuildReport;
  RMFormReport1.ShowReport;
  dt.Filtered := False;
  Dt.EnableControls;
  ModalResult:=MrOk;
End;

Procedure TFrmPrnGrid.Button1Click(Sender: TObject);
Begin
  RMFormReport1.PageSetup;
End;

Procedure TFrmPrnGrid.PageSetBtnClick(Sender: TObject);
Begin
  RMFormReport1.PageSetup;
  Image2.Visible := RMFormReport1.PageLayout.pgOr = poLandscape;
  Image1.Visible := Not Image2.Visible;
End;

procedure TFrmPrnGrid.LBoxClickCheck(Sender: TObject);
Var
  View: TcxGridTableView;
  ViewA:TcxGridDBTableView;
  VIewB:TcxGridDBBandedTableView;
  Fld: String;
  Chk:Boolean;
  Kdx: Integer;
Begin
  If ComboBox1.ItemIndex = 0 Then
    View := MainView
  Else
  Begin
    If Assigned(DetailView) Then
      View := DetailView
    Else
      View := MainView;
  End;
  If Not Assigned(View) Then
    Exit;
  if LBox.ItemIndex=-1 then Exit;
  Fld:=LBox.Items[LBox.ItemIndex];
  Chk:=LBox.Checked[LBox.ItemIndex];
  if View is TcxGridDBTableView then begin
    ViewA:=TcxGridDBTableView(View);
    Kdx:=ViewA.GetItemIndex(Fld);
    if Kdx=-1 then Exit;
    ViewA.Columns[Kdx].PrintVisible:=Chk;
  end else
  if View is TcxGridDBBandedTableView then begin
    ViewB:=TcxGridDBBandedTableView(View);
    Kdx:=ViewB.GetItemIndex(Fld);
    if Kdx=-1 then Exit;
    ViewB.Columns[Kdx].PrintVisible:=Chk;
  end;
end;

End.
