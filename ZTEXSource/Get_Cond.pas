Unit Get_Cond;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxMRUEdit, StdCtrls, ComCtrls, Buttons, DB,
  ADODB, cxGraphics;

Type
  TFrmGetCond = Class(TForm)
    AutoPanel1: TAutoPanel;
    MPnl: TAutoPanel;
    HeaderControl1: THeaderControl;
    AutoPanel3: TAutoPanel;
    Fld1: TcxMRUEdit;
    BJ1: TcxComboBox;
    Txt1: TcxMRUEdit;
    Lj1: TcxMRUEdit;
    AutoPanel4: TAutoPanel;
    Fld2: TcxMRUEdit;
    BJ2: TcxComboBox;
    Txt2: TcxMRUEdit;
    Lj2: TcxMRUEdit;
    Label1: TLabel;
    Chk2: TCheckBox;
    AutoPanel5: TAutoPanel;
    Fld3: TcxMRUEdit;
    BJ3: TcxComboBox;
    Txt3: TcxMRUEdit;
    Lj3: TcxMRUEdit;
    Chk3: TCheckBox;
    AutoPanel6: TAutoPanel;
    Fld4: TcxMRUEdit;
    BJ4: TcxComboBox;
    Txt4: TcxMRUEdit;
    Lj4: TcxMRUEdit;
    Chk4: TCheckBox;
    AutoPanel7: TAutoPanel;
    Fld5: TcxMRUEdit;
    BJ5: TcxComboBox;
    Txt5: TcxMRUEdit;
    Lj5: TcxMRUEdit;
    Chk5: TCheckBox;
    AutoPanel8: TAutoPanel;
    Fld6: TcxMRUEdit;
    BJ6: TcxComboBox;
    Txt6: TcxMRUEdit;
    Lj6: TcxMRUEdit;
    Chk6: TCheckBox;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    Qry: TADOQuery;
    Procedure FormShow(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure BJ1PropertiesChange(Sender: TObject);
    Procedure Fld1PropertiesChange(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
    procedure BJ1PropertiesValidate(Sender: TObject; var DisplayValue: Variant;
      var ErrorText: TCaption; var Error: Boolean);
    procedure BJ1PropertiesCloseUp(Sender: TObject);
    procedure Lj1PropertiesValidate(Sender: TObject; var DisplayValue: Variant;
      var ErrorText: TCaption; var Error: Boolean);
  Private
    { Private declarations }
    Function GetNextCond(ATag: Integer): String;
  Public
    { Public declarations }
    aTableName: String; //查询的表等
    al:String;
    aDefFieldOrder:String;   //默认的字段排序方式 (可以不完整,默认的排在最前面)
    aRes: String; //返回定义的条件
  End;

Function GetCond(aTableName: String; Owner: TForm = Nil;Al:String='';DefFieldOrder:String=''): String; {返回自定义的条件}

Var
  FrmGetCond: TFrmGetCond;

Implementation

Uses MyPublic, Sv_Data, Values, Set_Color;

{$R *.dfm}

Function GetCond(aTableName: String; Owner: TForm = Nil;Al:String='';DefFieldOrder:String=''): String; {返回自定义的条件}
Begin
  FrmGetCond := TFrmGetCond.Create(Owner);
  FrmGetCond.aTableName := aTableName;
  FrmGetCond.al:=al;
  FrmGetCond.aDefFieldOrder:=Trim(DefFieldOrder);   //默认的字段排序方式 (可以不完整,默认的排在最前面)
  If FrmGetCond.ShowModal = MrOk Then Begin
    Result := Trim(FrmGetCond.aRes);
  End;
  FrmGetCond.Free;
  FrmGetCond := Nil;
End;

Procedure TFrmGetCond.FormShow(Sender: TObject);
Var
  Idx,I: Integer;
  Fld: String;
  List,List2: TStringList;
Begin
  aTableName := Trim(aTableName);
  If Qry.Active Then Qry.Close;
  Qry.SQL.Clear;
  Qry.SQL.Text := 'Select Top 0 * From ' + aTableName;
  Try
    Qry.Open;
    List := TStringList.Create;
    For Idx := 0 To Qry.FieldCount - 1 Do Begin
      If Qry.Fields[Idx].DataType In
        [ftString, ftMemo, ftFmtMemo, ftFixedChar, ftWideString,
        ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD, ftBytes, ftLargeint,
        ftDate, ftTime, ftDateTime,
        ftBoolean] Then Begin
        Fld := Qry.Fields[Idx].FullName;
        List.Add(Fld);
      End;
    End;
    List.Sort;
    If Trim(aDefFieldOrder)<>'' Then Begin   //默认的字段排序方式 (可以不完整,默认的排在最前面)
      List2:=TStringList.Create ;
      SetStrtoList(aDefFieldOrder,List2);
      For I:=List2.Count -1 DownTo 0 Do Begin
        Fld:=List2.Strings[i];
        Idx:=List.Indexof(Fld);
        If Idx<>-1 Then List.Delete(Idx);
        List.Insert(0,Fld);
      End;
      List2.Free;
    End;
    Fld1.Properties.LookupItems.Assign(List);
    Fld2.Properties.LookupItems.Assign(List);
    Fld3.Properties.LookupItems.Assign(List);
    Fld4.Properties.LookupItems.Assign(List);
    Fld5.Properties.LookupItems.Assign(List);
    Fld6.Properties.LookupItems.Assign(List);
    List.Free;
  Except
    ShowMessage('不能打开数据集[' + aTableName + ']');
    SetColor(MPnl, False);
  End;
End;

procedure TFrmGetCond.BJ1PropertiesCloseUp(Sender: TObject);
var
  BJTxt:string;
  Kdx:Integer;
begin
  BJTxt:=(Sender as TcxComboBox).Text;
  Kdx:=(Sender as TcxComboBox).Properties.Items.IndexOf(BJTxt);
  (Sender as TcxComboBox).ItemIndex:=Kdx;
end;

procedure TFrmGetCond.BJ1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BJTxt:string;
  Kdx:Integer;
begin
  BJTxt:=VariantAsString(DisplayValue);
  Kdx:=(Sender as TcxComboBox).Properties.Items.IndexOf(BJTxt);
  (Sender as TcxComboBox).ItemIndex:=Kdx;
end;

Procedure TFrmGetCond.Chk2Click(Sender: TObject);
Var
  aTag: Integer;
  Box, S: String;
  Cmp: TComponent;
  Edt: TCxMRUEdit;
Begin
  s := UpperCase((Sender As TCheckBox).Name);
  If Pos('CHK', S) > 0 Then Delete(s, 1, 3);
  aTag := StrtoIntDef(s, 2);
  SetColor(MPnl, (Sender As TCheckBox).Checked, aTag);
  Box := 'Lj' + InttoStr(aTag - 1);
  Cmp := FindComponent(Box);
  If Not Assigned(Cmp) Then Exit;
  If Not (Cmp Is TCxMRUEdit) Then Exit;
  Edt := Cmp As TCxMRUEdit;
  If (Sender As TCheckBox).Checked Then Begin
    If Edt.ItemIndex = -1 Then Edt.ItemIndex := 0;
  End
  Else
    Edt.ItemIndex := -1;
End;

Procedure TFrmGetCond.BJ1PropertiesChange(Sender: TObject);
Var
  aTag: Integer;
  Chk: String;
  Cmp: TComponent;
Begin
  aTag := (Sender As TcxComboBox).Tag + 1;
  Chk := 'Chk' + InttoStr(aTag);
  Cmp := FindComponent(Chk);
  If Not Assigned(Cmp) Then Exit;
  TCheckBox(Cmp).Enabled := True;
End;

Procedure TFrmGetCond.Fld1PropertiesChange(Sender: TObject);
Var
  aTag: Integer;
  Box, Fld: String;
  Cmp: TComponent;
  Edt: TCxMRUEdit;
Begin
  aTag := (Sender As TCxMRUEdit).Tag;
  Fld := Trim((Sender As TCxMRUEdit).Text);
  If Fld = '' Then Exit;
  Box := 'Txt' + InttoStr(aTag);
  Cmp := FindComponent(Box);
  If Not Assigned(Cmp) Then Exit;
  If Not (Cmp Is TCxMRUEdit) Then Exit;
  Edt := Cmp As TCxMRUEdit;
  FreshCombobox(Edt.Properties.LookupItems, aTableName, Fld);
End;

Function TFrmGetCond.GetNextCond(ATag: Integer): String;
Var
  Vs: String;
  Fld, Txt: String;
  FldEdt, TxtEdt: TCxMRUEdit;
  BjEdt:TcxComboBox;
Begin
  Result := '';
  If FindComponent('Fld' + IntToStr(aTag)) = Nil Then Exit;
  If FindComponent('Bj' + IntToStr(aTag)) = Nil Then Exit;
  If FindComponent('Txt' + IntToStr(aTag)) = Nil Then Exit;
  FldEdt := FindComponent('Fld' + IntToStr(aTag)) As TCxMRUEdit;
  BjEdt := FindComponent('Bj' + IntToStr(aTag)) As TcxComboBox;
  TxtEdt := FindComponent('Txt' + IntToStr(aTag)) As TCxMRUEdit;
  Vs := '';
  Fld := Trim(FldEdt.Text);
  Txt := Trim(TxtEdt.Text);
  If (Fld <> '') And (Txt <> '') Then Begin
    Fld:=Al+Fld;
    If Qry.FindField(Fld) <> Nil Then Begin
      Case Qry.FindField(Fld).DataType Of
        ftString, ftMemo, ftFmtMemo, ftFixedChar, ftWideString: Begin
            If BjEdt.ItemIndex = 6 Then
              Txt := '''%' + Txt + '%'''
            Else
              Txt := '''' + Txt + '''';
          End;
        ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD,
          ftBytes, ftLargeint: IsNumber(Txt);
        ftDate, ftTime, ftDateTime: Begin
            IsDate(Txt);
            Txt := '''' + Txt + '''';
          End;
        ftBoolean: Begin
            IsBoolean(Txt);
            Txt := '''' + Txt + '''';
          End;
        Else
          Txt := '';
      End;
    End;
    Case BjEdt.ItemIndex Of
      0: Vs := Fld + '=' + Txt; {等于}
      1: Vs := Fld + '<>' + Txt; {不等于}
      2: Vs := Fld + '>' + Txt; {大于}
      3: Vs := Fld + '>=' + Txt; {大于等于}
      4: Vs := Fld + '<' + Txt; {小于}
      5: Vs := Fld + '<=' + Txt; {小于等于}
      6: Vs := Fld + ' Like ' + Txt; {相似于}
    End;
  End;
  If Trim(Vs) <> '' Then Vs := '(' + Vs + ')';
  Result := Trim(Vs);
End;

procedure TFrmGetCond.Lj1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  LJTxt:string;
  Kdx:Integer;
begin
  LJTxt:= variantasString(DisplayValue);
  Kdx:=(Sender as TcxMRUEdit).Properties.LookupItems.IndexOf(LJTxt);
  (Sender as TcxMRUEdit).ItemIndex:=Kdx;
end;

Procedure TFrmGetCond.OkBtnClick(Sender: TObject);
Var
  Idx: Integer;
  Cond, Vs, LjTxt: String;
  Fld, Txt: String;
Begin
  Cond := '';
  al:=Trim(al);
  Fld := Trim(Fld1.Text);
  Txt := Trim(Txt1.Text);
  If (Fld <> '') And (Txt <> '') Then Begin
    Fld:=Al+Fld;
    If Qry.FindField(Fld) <> Nil Then Begin
      Case Qry.FindField(Fld).DataType Of
        ftString, ftMemo, ftFmtMemo, ftFixedChar, ftWideString: Begin
            If Bj1.ItemIndex = 6 Then
              Txt := '''%' + Txt + '%'''
            Else
              Txt := '''' + Txt + '''';
          End;
        ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD,
          ftBytes, ftLargeint: If Not IsNumber(Txt) Then Txt:='0';
        ftDate, ftTime, ftDateTime: Begin
            If Not IsDate(Txt) Then Txt:=FormatDateTime('yyyy"-"mm"-"dd',Date);
            Txt := '''' + Txt + '''';
          End;
        ftBoolean: Begin
            If Not IsBoolean(Txt) Then Txt:='1';
            Txt := '''' + Txt + '''';
          End;
        Else
          Txt := '';
      End;
    End;
    Case Bj1.ItemIndex Of
      0: Cond := Fld + '=' + Txt; {等于}
      1: Cond := Fld + '<>' + Txt; {不等于}
      2: Cond := Fld + '>' + Txt; {大于}
      3: Cond := Fld + '>=' + Txt; {大于等于}
      4: Cond := Fld + '<' + Txt; {小于}
      5: Cond := Fld + '<=' + Txt; {小于等于}
      6: Cond := Fld + ' Like ' + Txt; {相似于}
    End;
  End;
  If Cond <> '' Then Cond := '(' + Cond + ')';
  For Idx := 2 To 6 Do Begin
    If FindComponent('Chk' + InttoStr(Idx)) <> Nil Then Begin
      LJTxt := ' And ';
      If FindComponent('Lj' + InttoStr(Idx - 1)) <> Nil Then Begin
        If TCxMRUEdit(FindComponent('Lj' + InttoStr(Idx - 1))).Text = '并且' Then
          LjTxt := ' And '
        Else
          LjTxt := ' Or ';
      End;
      If TCheckBox(FindComponent('Chk' + InttoStr(Idx))).Checked Then Begin
        Vs := Trim(GetNextCond(Idx));
        If Vs <> '' Then Begin
          If Cond<>'' Then Cond:=Cond+LjTxt;
          Cond:=Cond+Vs;
          Cond:='('+Cond+')';
        End;
      End;
    End;
  End;
  Cond:=Trim(Cond);
  aRes := Cond ;
  ModalResult:=MrOk ;
End;

End.

