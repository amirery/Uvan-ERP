unit PrnGridSet;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RXCtrls, StdCtrls, RxRichEd, RM_PEHGrid, RM_FormReport, ExtCtrls,
  Buttons, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView, Printers,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Grids,
  DBGridEh, ComCtrls, ADODB;

type
  TFrmPrnSet = class(TForm)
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
    procedure FormShow(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure PageSetBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    MainView:TcxGridDBTableView;
    DetailView:TcxGridDBTableView;
    MainTitle,SubTitle:String;

    Procedure FreshViewFld;
    Procedure SaveViewFld;
  end;

var
  FrmPrnSet: TFrmPrnSet;

implementation

uses MyPublic;

{$R *.dfm}

Procedure TFrmPrnSet.FreshViewFld;
Var
  View:TcxGridDBTableView;
  i,Idx:Integer;
  s:String;
  List:TStringList;
Begin
  If ComboBox1.ItemIndex = 0 Then View := MainView
  Else View := DetailView ;
  If Not Assigned(View) Then Exit;
  LBox.Items.Clear ;
  For i:=0 to View.ColumnCount -1 Do Begin
    Idx := LBox.Items.Add(View.Columns[i].DataBinding.FieldName);
    LBox.Checked[Idx] := View.Columns[i].Visible ;
  End;
  s:=GetIniDef('表格打印',View.Name+'不打印的列','','');
  List:=TStringList.Create ;
  SetStrToList(S,List);
  For i:=0 to List.Count-1 Do Begin
    s:=Trim(List.Strings[i]);
    If (s<>'') And (LBox.Items.IndexOf(S)<>-1) Then
      LBox.Checked[LBox.Items.IndexOf(S)]:=False ;
  End;
  List.Free ;
End;

Procedure TFrmPrnSet.SaveViewFld;  //保存不需打开的列
Var
  View:TcxGridDBTableView;
  i:Integer;
  s:String;
Begin
  If ComboBox1.ItemIndex = 0 Then View := MainView
  Else View := DetailView ;
  If Not Assigned(View) Then Exit;
  s:='';
  For i:=0 to LBox.Items.Count -1 Do Begin
    If Not Lbox.Checked[i] Then
      s:=s+LBox.Items[i]+';';
  End;
  SetIni('表格打印',View.Name+'不打印的列',S,'');
End;

procedure TFrmPrnSet.ComboBox1Change(Sender: TObject);
begin
  FreshViewFld;
end;

procedure TFrmPrnSet.FormShow(Sender: TObject);
begin
  FreshViewFld;
  Edit1.Lines.Text := Trim(MainTitle);
  Image2.Visible := RMFormReport1.PageLayout.pgOr = poLandscape ;
  Image1.Visible := Not Image2.Visible ; 

end;

procedure TFrmPrnSet.PrintBtnClick(Sender: TObject);
Var
  View:TcxGridDBTableView;
  i:Integer;
  Fld:String;
  Dt:TDataSet;
  Qcl:TcxGridDbColumn;
  Cl:TColumnEh;
  GroupFld:String;
Begin
  GroupFld:='';
  SaveViewFld;  //保存不需打开的列
  If ComboBox1.ItemIndex = 0 Then View := MainView
  Else View := DetailView ;
  If Not Assigned(View) Then Exit;
  Dt:=View.DataController.DataSet ;
  If Not Dt.Active Then Exit;
  RMFormReport1.PageHeader.Clear ;
  RMFormReport1.PageHeader.Add('',Font,taCenter);
  If  ComboBox1.ItemIndex = 0 Then
    RMFormReport1.PageHeader.Add(Edit1.Text+'(主表)',Edit1.Font,taCenter)
  Else
    RMFormReport1.PageHeader.Add(Edit1.Text+'(明细)',Edit1.Font,taCenter);
//  RMFormReport1.PageHeader.Add('',Font,taCenter);
  RMFormReport1.PageHeader.Add(SubTitle,Font,taLeftJustify);
  RMFormReport1.ReportTitle := Trim(Edit1.Text);
  If CHK1.Checked And (Not (rmgoAppendBlank In RMFormReport1.ReportOptions)) Then
    RMFormReport1.ReportOptions:=RMFormReport1.ReportOptions+[rmgoAppendBlank];
  If (not CHK1.Checked) And (rmgoAppendBlank In RMFormReport1.ReportOptions) Then
    RMFormReport1.ReportOptions:=RMFormReport1.ReportOptions-[rmgoAppendBlank];
  If CHK2.Checked And (Not (rmgoGridNumber In RMFormReport1.ReportOptions)) Then
    RMFormReport1.ReportOptions:=RMFormReport1.ReportOptions+[rmgoGridNumber];
  If (not CHK2.Checked) And (rmgoGridNumber In RMFormReport1.ReportOptions) Then
    RMFormReport1.ReportOptions:=RMFormReport1.ReportOptions-[rmgoGridNumber];
  DbGridEh1.Columns.Clear ;
  For i:=0 to LBox.Items.Count -1 Do Begin
    If Not LBox.Checked[i] Then Continue ;
    Fld:=LBox.Items[i];
    If Dt.FindField(Fld)=Nil Then Continue;
    Qcl:=View.GetColumnByFieldName(Fld);
    If Qcl=Nil Then Continue ;
    If Qcl.GroupIndex = 0 Then Begin
      GroupFld := Qcl.DataBinding.FieldName ;
    End;
    Cl:=DbGridEh1.Columns.Add ;
    Cl.FieldName := Fld ;
    Cl.Width := Qcl.Width ;
    Cl.Title.Caption := Qcl.Caption ;
    Cl.Title.Alignment := taCenter ;
  End;
  Dt.DisableControls ;
  DbGrideh1.TitleHeight := Canvas.TextHeight('W')*2;
  If Not DbGridEh1.SumList.Active Then DbGridEh1.SumList.Active := True ;
  DbGridEh1.SetSumFooter;    //自动根据字段汇总脚注
  DbGridEh1.SumList.RecalcAll ;
  DbGridEh1.DataSource := View.DataController.DataSource ;
  RmFormReport1.Groups.Clear ;
  If GroupFld<>'' Then Begin
    RmFormReport1.Groups.Add ;
    RmFormReport1.Groups.Items[0].GroupFieldName := GroupFld ;
    If Dt Is TCustomADODataSet Then Begin
      TCustomADODataSet(DT).Sort := GroupFld + ' DESC ';
    End;
  End;
  RMFormReport1.PrintControl := DbGridEh1 ;
  RMFormReport1.BuildReport ;
  RMFormReport1.ShowReport ;
  Dt.EnableControls ;

end;

procedure TFrmPrnSet.Button1Click(Sender: TObject);
begin
  RMFormReport1.PageSetup ;
end;

procedure TFrmPrnSet.PageSetBtnClick(Sender: TObject);
begin
  RMFormReport1.PageSetup ;
  Image2.Visible := RMFormReport1.PageLayout.pgOr = poLandscape ;
  Image1.Visible := Not Image2.Visible ; 
end;

end.
