unit TotalSet;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, CheckLst, Db ;

type
  TFrmTotalSet = class(TForm)
    GroupBox1: TGroupBox;
    ComboBox1: TComboBox;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    Rb3: TRadioButton;
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox3: TGroupBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    CheckListBox1: TCheckListBox;
    GroupBox2: TGroupBox;
    SouBox: TComboBox;
    procedure SouBoxChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Procedure SaveConfig;
  public
    { Public declarations }
    DataKeyStr:String;
    MainSet,DetailSet,DataSet:TDataSet;
  end;

var
  FrmTotalSet: TFrmTotalSet;

implementation

uses MyPublic;

{$R *.dfm}

procedure TFrmTotalSet.SouBoxChange(Sender: TObject);
Var
  Skey,S:String;
  i:Integer;
begin
  If SouBox.ItemIndex = -1 Then SouBox.ItemIndex := 0 ;
  If SouBox.ItemIndex = 0 Then DataSet := MainSet
  Else DataSet := DetailSet ;
  If Not Assigned(DataSet) Then Begin
    SouBox.ItemIndex := 0 ;
    Exit;
  End;
  If Not DataSet.Active Then Begin
    SouBox.ItemIndex := 0 ;
    Exit;
  End; 
  ComBoBox1.Items.Clear ;
  CheckListBox1.Items.Clear ;
  With DataSet Do Begin
    For i:=0 to FieldCount - 1 Do Begin
      If UpperCase(Fields[i].FullName)='ID' Then Continue;
      If Pos('单价',Fields[i].FullName)<>0 Then Continue ;
      If Pos('单件',Fields[i].FullName)<>0 Then Continue ;
      If (Fields[i] is TNumericField) And (Fields[i].DataType <> ftAutoInc) Then
        CheckListBox1.Items.Add(Fields[i].FullName);
      If Fields[i].DataType In [ftString,ftDateTime,ftMemo,ftWideString] Then
        ComboBox1.Items.Add(Fields[i].FullName);
    End;
    Skey:=Trim(GetIniDef('汇总表设置',DataKeyStr+DataSet.Name +'关键字','',''));
    S:=Trim(GetIniDef('汇总表设置',DataKeyStr+DataSet.Name +'不汇总字段','',''));
    If SKey<>'' Then Begin
      If ComboBox1.Items.IndexOf(SKey)<>-1 Then
        ComBoBox1.Items.Delete(ComboBox1.Items.IndexOf(SKey));
      ComBoBox1.Items.Insert(0,SKey);
      ComBoBox1.ItemIndex := ComboBox1.Items.IndexOf(SKey);
    End;
    For i:=0 to CheckListBox1.Items.Count -1 Do Begin
      CheckListBox1.Checked[i] := Pos(';'+CheckListBox1.Items[i]+';',S)=0;
    End;
  End;
end;

Procedure TFrmTotalSet.SaveConfig;
Var
  i:integer;
  s:String;
Begin
  If Not Assigned(DataSet) Then Exit;
  s:=';';
  For i:=0 to CheckListBox1.Items.Count -1 Do Begin
    If CheckListBox1.Checked[i]=False Then
      s:=s+CheckListBox1.Items[i]+';'
  End;
  SetIni('汇总表设置',DataKeyStr+DataSet.Name +'不汇总字段',S,'');
  S:=ComboBox1.Items[ComboBox1.ItemIndex];
  SetIni('汇总表设置',DataKeyStr+DataSet.Name +'关键字',S,'');
End;

procedure TFrmTotalSet.BitBtn1Click(Sender: TObject);
begin
  SaveConfig;
  If ComboBox1.ItemIndex = -1 Then Begin
    ShowMessage('您选择汇总关键字！');
    Exit;
  End;
  ModalResult := MrOk ;
end;

procedure TFrmTotalSet.ComboBox1Change(Sender: TObject);
Var
  Fld:String;
begin
  Rb1.Enabled := False ;
  Rb2.Enabled := False ;
  Rb3.Enabled := False ;
  Fld:=ComboBox1.Items[ComboBox1.ItemIndex];
  If Assigned(DataSet) And DataSet.Active Then Begin
    If (DataSet.FindField(Fld)<>Nil) And (DataSet.FindField(Fld).DataType=ftDateTime) Then Begin
      Rb1.Enabled := True ;
      Rb2.Enabled := True ;
      Rb3.Enabled := True ;
    End;
  End;
end;

procedure TFrmTotalSet.FormShow(Sender: TObject);
begin
  SouBox.OnChange(SouBox);
  ComboBox1.OnChange(ComboBox1);
  If Not Assigned(DetailSet) Then Begin
    If SouBox.Items.Count>1 Then
      SouBox.Items.Delete(1);
  End;
end;

end.
