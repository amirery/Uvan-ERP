unit hzSetNew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, Buttons, ExtCtrls, AutoPnl, DB, ADODB;

type
  TFrmHzSetNew = class(TForm)
    GroupBox1: TGroupBox;
    ChkList: TCheckListBox;
    GroupBox2: TGroupBox;
    AutoPanel1: TAutoPanel;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    FldLbl: TLabel;
    ChkList2: TCheckListBox;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ChkList2ClickCheck(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
  private
    { Private declarations }
    GList:TStrings;
    Procedure FreshFldToList;   //刷新字段至列表
  public
    { Public declarations }
    DataSet:TDataSet;   //汇总的数据集
    DefaFld:String;     //汇总的数据集仅默认包含的字段
    aSumList:String;   {返回汇总的字段设置}
    aGroupList:String;  {返回GROUP的字段}
  end;

Function GetHzSet(aOwner:TForm;Var SumList,GroupList:String;DataSet:TDataSet;DefaFld:String=''):Boolean;

var
  FrmHzSetNew: TFrmHzSetNew;

implementation

uses MyPublic;

{$R *.dfm}

Function GetHzSet(aOwner:TForm;Var SumList,GroupList:String;DataSet:TDataSet;DefaFld:String=''):Boolean;
Begin
  Result:=False;
  FrmHzSetNew:=TFrmHzSetNew.Create(aOwner);
  FrmHzSetNew.DataSet := DataSet ;
  FrmHzSetNew.DefaFld := DefaFld;
  If FrmHzSetNew.ShowModal=MrOk Then Begin
    SumList:=FrmHzSetNew.aSumList;   {返回汇总的字段设置}
    GroupList:=FrmHzSetNew.aGroupList;  {返回GROUP的字段}
    Result:=True;
  End;
  FrmHzSetNew.Free ;
End;

Procedure TFrmHzSetNew.FreshFldToList;   //刷新字段至列表
Var
  List:TStringList;
  Idx,K:Integer;
  Fld,SaveKey,Gs:String;
  TFld:TField;
Begin
  If Not DataSet.Active Then Exit;   //汇总的数据集
  DefaFld:=Trim(DefaFld);
  If DefaFld<>'' Then Begin
    List:=TStringList.Create ;
    SetStrtoList(DefaFld,List);
    For Idx:=0 to List.Count-1 Do Begin
      Fld:=Trim(List.Strings[Idx]);
      If UpperCase(Fld)='ID' Then Continue;
      If Pos('单价',Fld)<>0 Then Continue ;
      TFld:=DataSet.FindField(Fld);
      If Not Assigned(TFld) Then Continue;
      If (TFld is TNumericField) And (TFld.DataType <> ftAutoInc) Then
        ChkList.Items.Add(TFld.FullName);
      If TFld.DataType In [ftString,ftWideString] Then
        ChkList2.Items.Add(TFld.FullName);
    End;
    List.Free;
  End Else Begin
    For Idx:=0 to DataSet.FieldCount-1 Do Begin
      TFld:=DataSet.Fields[Idx];
      If UpperCase(TFld.FullName)='ID' Then Continue;
      If Pos('单价',TFld.FullName)<>0 Then Continue ;
      If Not Assigned(TFld) Then Continue;
      If (TFld is TNumericField) And (TFld.DataType <> ftAutoInc) Then
        ChkList.Items.Add(TFld.FullName);
      If TFld.DataType In [ftString,ftWideString] Then
        ChkList2.Items.Add(TFld.FullName);
    End;
  End;
  SaveKey:=DataSet.Name ;
  If Assigned(Owner) Then
    SaveKey:=Owner.Name+'.'+SaveKey;
  List:=TStringList.Create ;
  Fld:=GetIni('汇总数据的字段',SaveKey,'');
  SetStrToList(Fld,List);
  For K:=0 To List.Count-1 Do Begin
    Idx:=ChkList.Items.IndexOf(List.Strings[K]);
    If Idx<>-1 Then ChkList.Checked[Idx]:=True;
  End;
  Fld:=GetIni('汇总统计的字段',SaveKey,'');
  SetStrToList(Fld,List);
  Gs:='';
  For K:=0 To List.Count-1 Do Begin
    Idx:=ChkList2.Items.IndexOf(List.Strings[K]);
    If Idx<>-1 Then Begin
      If Gs<>'' Then Gs:=Gs+',';
      Gs:=Gs+List.Strings[K];
      GList.Add(List.Strings[K]);
      ChkList2.Checked[Idx]:=True;
    End;
  End;
  FldLbl.Caption := Gs ;
  List.Free;
End;

procedure TFrmHzSetNew.FormShow(Sender: TObject);
begin
  FldLbl.Caption:='';
  FreshFldToList;   //刷新字段至列表
end;

procedure TFrmHzSetNew.FormCreate(Sender: TObject);
begin
  GList:=TStringList.Create ;
end;

procedure TFrmHzSetNew.FormDestroy(Sender: TObject);
begin
  If Assigned(GList) Then GList.Free ;
end;

procedure TFrmHzSetNew.ChkList2ClickCheck(Sender: TObject);
Var
  S,gs:String;
  Idx:Integer;
begin
  Idx:=ChkList2.ItemIndex ;
  If Idx=-1 Then Exit;
  s:=ChkList2.Items[Idx];
  If ChkList2.Checked[Idx] Then Begin
    Idx:=GList.IndexOf(s);
    If Idx<>-1 Then GList.Delete(Idx);
    GList.Add(s);
  End Else Begin
    Idx:=GList.IndexOf(s);
    If Idx<>-1 Then GList.Delete(Idx);
  End;
  Gs:='';
  For Idx:=0 To GList.Count-1 Do Begin
    If Gs<>'' Then Gs:=Gs+',';
    Gs:=Gs+Trim(GList.Strings[Idx]);
  End;
  FldLbl.Caption := Gs ;
end;

procedure TFrmHzSetNew.OkBtnClick(Sender: TObject);
Var
  Idx:Integer;
  Fld,sSum,sGroup,SaveKey:String;
begin
  aSumList:='';   {返回汇总的字段设置}
  aGroupList:='';  {返回GROUP的字段}
  sSum:=''; sGroup:='';
  For Idx:=0 to ChkList.Items.Count-1 Do Begin
    If ChkList.Checked[Idx] Then Begin
      Fld:=Trim(ChkList.Items[Idx]);
      If aSumList<>''  Then aSumList:=aSumList+',';   {返回汇总的字段设置}
      aSumList:=aSumList+'Sum('+Fld+') As '+Fld ;     {设置汇总格式}
      If sSum<>'' Then sSum:=sSum+',';
      sSum:=sSum+Fld;               {记录汇总的关键字}
    End;
  End;
  For Idx:=0 To GList.Count-1 Do Begin
    Fld:=Trim(GList.Strings[Idx]);
    If aGroupList<>'' Then aGroupList:=aGroupList+',';  {返回GROUP的字段}
    aGroupList:=aGroupList+Fld;
    If sGroup<>'' Then sGroup:=sGroup+',';
    sGroup:=sGroup+Fld;
  End;
  If aSumList='' Then Begin
    ShowMessage('请选择需要汇总数据的字段!');
    Exit;
  End;
  If aGroupList='' Then Begin
    ShowMessage('请选择需要汇总统计的字段!');
    Exit;
  End;
  SaveKey:=DataSet.Name ;
  If Assigned(Owner) Then
    SaveKey:=Owner.Name+'.'+SaveKey;
  SetIni('汇总数据的字段',SaveKey,sSum,'');
  SetIni('汇总统计的字段',SaveKey,sGroup,'');
  ModalResult:=MrOk;
end;

end.
