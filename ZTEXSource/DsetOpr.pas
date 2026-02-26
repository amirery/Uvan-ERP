unit DsetOpr;

/////////////////////////////////////////
//     数据集操作单元  PGT  2010.10.15 //
//     操作数据集相关的函数与过程列表  //
/////////////////////////////////////////

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, ActiveX, DateUtils, Clipbrd, StrUtils, Math,
  DBClient, ShellApi, Registry, Contnrs, IniFiles, WinSock;


function GetException(ShowIt: Boolean = False): string; //获取错误信息
//function addYH(str: string): string; //给字符串加上引号
function GetF(rSet: TDataSet; rFld: string; DefValue: Double = 0;RaiseErr:Boolean=True): Double; //返回数据集中某字段的值,Double型
function GetS(rSet: TDataSet; rFld: string; DefValue: string = '';RaiseErr:Boolean=True): string; //返回数据集中某字段的值,String型
function GetB(rSet: TDataSet; rFld: string; DefValue: Boolean = False;RaiseErr:Boolean=True): Boolean; //返回数据集中某字段的值,Boolean型
function GetI(rSet: TDataSet; rFld: string; DefValue: Integer = 0;RaiseErr:Boolean=True): Integer; //返回数据集中某字段的值,Integer型
function IIF(Expr:Boolean;rsTrue:string;rsFalse:string):string; overload;    //根据表达式返回值
function IIF(Expr:Boolean;rsTrue:Variant;rsFalse:Variant):Variant; overload;    //根据表达式返回值

Procedure SampleData(Dset: TDataSet; Fld, FromFld1, FromFld2: String; DeciWid: Integer = 0; Opt: String = '*'); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld, Value: String); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld: String; Value: TDateTime; IsDate: Boolean); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld: String; Value: Boolean); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld: String; Value: Double; DeciWid: Integer = -1); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Wset: TDataSet; WFld: String; RSet: TDataSet; RFld: String = ''); OverLoad; //比较数据是否相同,如果不同,修改

function toS(vi:Integer):string;  overload;  //整数转字符串
function toS(vf:Double):string;   overload;   //浮点数转字符串
function toS(vf:Variant):string;  overload;   //转字符串
function toI(vs:string):Integer;  overload;    //转整
function toI(vs:Variant):Integer; overload;    //转整
function toF(vs:string):Double;   overload;   //转浮点
function toF(vs:Variant):Double;  overload;   //转浮点
function toB(vs:Variant):Boolean;     //转Boolean
function InArray(ChkItem:string;StrArr:array of string):Boolean;   //overload;  //检查是否在数组中
function ArrayInDex(ChkItem:string;StrArr:array of string):Integer;   //overload;  //检查项目在数组中的序号

Procedure CopyRecord(Source, Destination: TDataSet; NotCopyFld: String = ''); //复制一条记录

//function FieldExists(TblName,ChkField:string):Boolean;    //检查表是否存在字段
Function ReplaceSQL(OldSQL, TranSQL, KeyWord: String): String; //根据关键字替换指定的SQL代码
Function GetSQLKey(SQLStr, KeyWord: String): String; //根据关键字返回内容
procedure FilterDataSet(DataSet:TDataSet;SFilter:string);  //根据过滤条件过滤数据集
procedure StringtoList(Str:string;out OutList:TStrings);   //将字符串拆分为链表
function Str1InStr2(Str1,Str2:string):Boolean;  //判断Str1中的项目是否在Str2的项目中
function GetDataFldSum(SumSet:TClientDataSet;SumFld:string):Double;  //获取数据集中字段的和
procedure AddstrCdtValueToHelpSQL(var strHelpSQL:string;strCdtValue:string);  //向HelpSQL加入数据控制条件
function GetNextNoByCds(Cds:TClientDataSet;OrdFld:string;DefWid:Integer=4):String; //获取下一个序号

implementation

//uses
//  DataCenter;

function GetException(ShowIt: Boolean = False): string; //获取错误信息
var
  Buffer: string;
  msgs: TStringList;
  Idx: Integer;
begin
  SetLength(Buffer, 1024);
  ExceptionErrorMessage(ExceptObject, ExceptAddr, PChar(Buffer), 1024);
  msgs := TStringList.Create;
  msgs.Text := Buffer;
  for Idx := 0 to msgs.Count - 1 do begin
    if Pos('Exception ', msgs.Strings[Idx]) > 0 then begin
      msgs.Delete(Idx);
      Break;
    end;
  end;
  Result := msgs.Text;
  msgs.Free;
  if ShowIt then begin
    MessageDlg(Result, mtError, [mbOK], 0);
  end;
end;

function addYH(str: string): string; //给字符串加上引号
var
  Idx: Integer;
  rs: string;
begin
  rs := '';
  for Idx := 1 to Length(str) do begin
    rs := rs + str[Idx];
    if str[Idx] = '''' then begin //如果字符中含有单引号,再加上一个单引号
      rs := rs + '''';
    end;
  end;
  Result := '''' + rs + ''''; //最后给前后加上引号
end;

function GetF(rSet: TDataSet; rFld: string; DefValue: Double = 0;RaiseErr:Boolean=True): Double; //返回数据集中某字段的值,Double型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := rSet.FieldByName(rFld).AsFloat;
      if Result=0 then Result:= DefValue;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

function GetS(rSet: TDataSet; rFld: string; DefValue: string = '';RaiseErr:Boolean=True): string; //返回数据集中某字段的值,String型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := TrimRight(rSet.FieldByName(rFld).AsString);
      if Result='' then Result := DefValue;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

function GetB(rSet: TDataSet; rFld: string; DefValue: Boolean = False;RaiseErr:Boolean=True): Boolean; //返回数据集中某字段的值,Boolean型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := rSet.FieldByName(rFld).AsBoolean;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

function GetI(rSet: TDataSet; rFld: string; DefValue: Integer = 0;RaiseErr:Boolean=True): Integer; //返回数据集中某字段的值,Integer型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      if rSet.FieldByName(rFld).DataType in [ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD] then begin
        Result := Round(rSet.FieldByName(rFld).AsFloat);
      end else begin
        Result := StrToIntDef(rSet.FieldByName(rFld).AsString,0);
      end;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;


function IIF(Expr:Boolean;rsTrue:string;rsFalse:string):string;    //根据表达式返回值
begin
  if Expr then Result := rsTrue
  else Result := rsFalse;
end;

function IIF(Expr:Boolean;rsTrue:Variant;rsFalse:Variant):Variant;     //根据表达式返回值
begin
  if Expr then Result := rsTrue
  else Result := rsFalse;
end;

Procedure SampleData(Dset: TDataSet; Fld, FromFld1, FromFld2: String; DeciWid: Integer = 0; Opt: String = '*'); Overload; //比较数据是否相同,如果不同,修改
Var
  v0, vv, v1, v2: Double;
  gs: String;
  i: Integer;
Begin
  If Opt = '' Then Opt := '*';
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Or
      (FindField(FromFld1) = Nil) Or
      (FindField(FromFld2) = Nil) Then exit;
    v0 := StrToFloatDef(FieldByName(Fld).AsString,0);
    v1 := StrToFloatDef(FieldByName(FromFld1).AsString,0);
    v2 := StrToFloatDef(FieldByName(FromFld2).AsString,0);
    vv := 0;
    If Opt = '+' Then Begin
      vv := v1 + v2;
    End;
    If Opt = '-' Then Begin
      vv := v1 - v2;
    End;
    If Opt = '*' Then Begin
      vv := v1 * v2;
    End;
    If (Opt = '/') or (Opt = '\') Then Begin
      If v2 <> 0 Then
        vv := v1 / v2
      Else
        vv := 0;
    End;

    If DeciWid > 0 Then Begin
      gs := '';
      For i := 1 To DeciWid Do
        gs := gs + '0';
      gs := '0.' + gs;
      vv := StrToFloat(FormatFloat(gs, vv));
    End;
    If v0 <> vv Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsFloat := vv;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld, Value: String); Overload; //比较数据是否相同,如果不同,修改
Var
  s: String;
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    s := Trim(FieldByName(Fld).AsString);
    If s <> Trim(Value) Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsString := Value;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld: String; Value: TDateTime; IsDate: Boolean); Overload; //比较数据是否相同,如果不同,修改
Var
  sdt: TDateTime;
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    sdt := FieldByName(Fld).AsDateTime;
    If Not ((YearOf(sdt) = YearOf(Value)) And
      (MonthOf(sdt) = MonthOf(Value)) And
      (DayOf(sdt) = DayOf(Value))) Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsDateTime := Value;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld: String; Value: Boolean); Overload; //比较数据是否相同,如果不同,修改
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    If FieldByName(Fld).AsBoolean <> Value Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsBoolean := Value;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld: String; Value: Double; DeciWid: Integer = -1); Overload; //比较数据是否相同,如果不同,修改
Var
  vv: Double;
  gs: String;
  i: Integer;
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    vv := StrToFloatDef(FieldByName(Fld).AsString,0);
    If DeciWid > -1 Then Begin
      gs := '';
      For i := 1 To DeciWid Do
        gs := gs + '0';
      gs := '0.' + gs;
      vv := StrToFloat(FormatFloat(gs, vv));
    End;
    If (vv <> Value) or (FieldByName(Fld).IsNull) Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsFloat := Value;
    End;
  End;  
End;

Procedure SampleData(WSet: TDataSet; WFld: String; RSet: TDataSet; RFld: String = ''); Overload; //比较数据是否相同,如果不同,修改
Var
  RField, WField: TField;
Begin
  If Trim(RFld) = '' Then RFLd := WFld;
  If Not (Assigned(Wset) And Wset.Active And
    Assigned(RSet) And RSet.Active) Then Exit;
  RField := RSet.FindField(RFld);
  WField := Wset.FindField(WFld);
  If RField = Nil Then Exit;
  If WField = Nil Then Exit;

  If (WField <> Nil) And (WField.FieldKind = fkData) And
    (WField.DataType <> ftGuid) And (UpperCase(WField.FieldName) <> 'ID')
    And (WField.DataType <> ftAutoInc) And Not WField.ReadOnly Then Begin
    If (RField.DataType = ftString) Or
      (RField.DataType <> WField.DataType) Then Begin
      if not (Wset.State in [dsInsert,dsEdit]) then WSet.Edit;
      WField.AsString := TrimRight(RField.AsString);
    End
    Else Begin
      if not (Wset.State in [dsInsert,dsEdit]) then WSet.Edit;
      WField.Assign(RField);
    End;
  End;
End;

function toS(vi:Integer):string; overload;  //整数转字符串
begin
  Result := IntToStr(vi);
end;

function toS(vf:Double):string; overload;   //浮点数转字符串
begin
  Result := FloatToStr(vf);
end;

function toS(vf:Variant):string; overload;   //转字符串
begin
  Result := VarToStrDef(vf,'');
end;

function toI(vs:string):Integer;     //转整
begin
  Result := StrToIntDef(vs,0);
end;

function toI(vs:Variant):Integer; overload;    //转整
begin
 if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
   Result:=0;
   Exit;
 end;
 Result := StrToIntDef(VarToStrDef(vs,'0'),0);
end;

function toF(vs:string):Double;      //转浮点
begin
  Result := StrToFloatDef(vs,0);
end;

function toF(vs:Variant):Double;  overload;   //转浮点
begin
 if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
   Result:=0.00;
   Exit;
 end;
 
 Result := StrToFloatDef(VarToStrDef(vs,'0'),0);
end;

function toB(vs:Variant):Boolean;     //转Boolean
begin
 if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
   Result:=False;
   Exit;
 end;
 if inarray(LowerCase(VarToStrDef(vs,'0')),['0','','否','false']) then begin
   Result:=False;
 end else
 if inarray(LowerCase(VarToStrDef(vs,'0')),['1','是','true']) then begin
   Result:=True;
 end  else begin
   Result := VarAsType(vs,varBoolean);
 end;
end;


function InArray(ChkItem:string;StrArr:array of string):Boolean; //检查是否在数组中
var
  Idx:Integer;
begin
  Result:=False;
  for Idx := Low(StrArr) to High(StrArr) do begin
    if SameText(ChkItem,strArr[Idx]) then begin
      Result:=True;
      Break;
    end;
  end;
end;

function ArrayInDex(ChkItem:string;StrArr:array of string):Integer;   //overload;  //检查项目在数组中的序号
var
  Idx:Integer;
begin
  Result:= -1;
  for Idx := Low(StrArr) to High(StrArr) do begin
    if SameText(ChkItem,strArr[Idx]) then begin
      Result:=Idx;
      Break;
    end;
  end;
end;

Procedure CopyRecord(Source, Destination: TDataSet; NotCopyFld: String = ''); //复制一条记录
Var
  Ind: longint;
  SField, DField: TField;
  List: TStrings;
  OldOnNewRecord:TDataSetNotifyEvent;

  Procedure FSetStrToList(FromStr: String; SetList: TStrings; aSpc: Char = ' '); //把字符串转换为列表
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
    If Pos('\', FromStr) <> 0 Then
      Spc := '\'
    Else
      If Pos('/', FromStr) <> 0 Then
      Spc := '/'
    Else
      If Pos(';', FromStr) <> 0 Then
      Spc := ';'
    Else
      If Pos(',', FromStr) <> 0 Then
      Spc := ','
    Else Begin
      SetList.Add(FromStr);
      Exit;
    End;
    If Copy(FromStr, Length(FromStr), 1) <> Spc Then
      FromStr := FromStr + Spc;
    S := '';
    For i := 1 To Length(FromStr) Do Begin
      If FromStr[i] = Spc Then Begin
        s := Trim(s);
        If S <> '' Then
          SetList.Add(S);
        S := '';
        Continue;
      End;
      s := S + FromStr[i];
    End;
  End;

Begin
  OldOnNewRecord := Destination.OnNewRecord ;
  List := TStringList.Create;
  try
    Destination.OnNewRecord := nil;
    FSetStrToList(NotCopyFld, List);
    For Ind := 0 To Source.FieldCount - 1 Do Begin
  //    Application.ProcessMessages;    //这句不能有
      SField := Source.Fields[Ind];
      if SField.IsNull then Continue;
      If List.IndexOf(SField.FieldName) > -1 Then Begin
        Continue;
      End;
      DField := Destination.FindField(SField.FieldName);
      If (DField <> Nil) And (DField.FieldKind = fkData) And
        (DField.DataType <> ftGuid) And (UpperCase(DField.FieldName) <> 'ID')
        And (DField.DataType <> ftAutoInc)
        And Not DField.ReadOnly Then begin
          case SField.DataType of
            ftString,ftWideString: begin
                  if not (Destination.State in [dsInsert,dsEdit]) then
                    Destination.Edit;
                  DField.AsString := Copy(TrimRight(SField.AsString),1,DField.Size);
                end;
            else begin
              If (SField.DataType <> DField.DataType) Then Begin
                if not (Destination.State in [dsInsert,dsEdit]) then
                  Destination.Edit;
                DField.AsString := TrimRight(SField.AsString);
              end else begin
                if not (Destination.State in [dsInsert,dsEdit]) then
                  Destination.Edit;
                DField.Assign(SField);
              end;
           end;
          end;
      End;
    End;
  finally
    List.Free;
    Destination.OnNewRecord := OldOnNewRecord;
  end;
End;

//function FieldExists(TblName,ChkField:string):Boolean;    //检查表是否存在字段
//var
//  OldText:string;
//  cdsTmp:TClientDataSet;
//begin
//  OldText := DSQL.Text;
//  DSQL.Clear;
//  DSQL.Add('Select name from dbo.syscolumns ');
//  DSQL.Add('Where name=' + addYH(ChkField) );
//  DSQL.Add('   and Id in (Select id from dbo.sysobjects where name='+ADDYH(TblName)+') ');
//  cdsTmp:=TClientDataSet.Create(nil);
//  try
//    cdsTmp.Data := TDataCenter.GetDataBySQLS(DSQL.Text);
//    Result := not cdsTmp.IsEmpty;
//  finally
//    DSQL.Text := OldText;
//    cdsTmp.Free;
//  end;
//end;

Function ReplaceSQL(OldSQL, TranSQL, KeyWord: String): String;
Var
  S: String;
  FromAt, WhereAt, GroupAt, OrderAt: Integer;
  FromEnd, WhereEnd, GroupEnd, SelectEnd: Integer;
  SelectSQL, FromSQL, WhereSQL, GroupSQL, OrderSQL: String;
  ReturnSQL: String;
  i: Integer;
Begin
  S := TranSQL;
  TranSQL := '';
  For i := 1 To Length(s) Do Begin
    If s[i] = '"' Then
      TranSQL := TranSQL + ''''
    Else
      TranSQL := TranSQL + S[i];
  End;
  SelectSQl := '';
  FromSQL := '';
  WhereSQL := '';
  GroupSQL := '';
  OrderSQL := '';
  Result := OldSQL;
  OldSQL := Trim(OldSQL);
  If OldSQL = '' Then
    Exit;
  S := UpperCase(OldSQL);
  FromAt := Pos('FROM ', S);
  WhereAt := Pos('WHERE ', S);
  GroupAt := Pos('GROUP ', S);
  OrderAt := Pos('ORDER ', S);

  If WhereAt > 0 Then
    FromEnd := WhereAt
  Else
    If GroupAt > 0 Then
    FromEnd := GroupAt
  Else
    If OrderAt > 0 Then
    FromEnd := OrderAt
  Else
    FromEnd := Length(S) + 1;
  If FromAt > 0 Then
    FromSQL := Copy(OldSQL, FromAt, FromEnd - FromAt);
  FromSQL := Trim(FromSQL);
  If FromSQL <> '' Then
    FromSQL := ' ' + FromSQL;

  If GroupAt > 0 Then
    WhereEnd := GroupAt
  Else
    If OrderAt > 0 Then
    WhereEnd := OrderAt
  Else
    WhereEnd := Length(s) + 1;
  If WhereAt > 0 Then
    WhereSQL := Copy(OldSQL, WhereAt, WhereEnd - WhereAt);
  WhereSQL := Trim(WhereSQL);
  If WhereSQL <> '' Then
    WhereSQL := ' ' + WhereSQL;

  If GroupAt > 0 Then Begin
    If OrderAt > 0 Then
      GroupEnd := OrderAt
    Else
      GroupEnd := Length(S) + 1;
    GroupSQL := Copy(OldSQL, GroupAt, GroupEnd - GroupAt);
  End;
  GroupSQL := Trim(GroupSQL);
  If GroupSQL <> '' Then
    GroupSQL := ' ' + GroupSQL;

  If OrderAt > 0 Then
    OrderSQL := Copy(OldSQL, OrderAt, Length(OldSQL) + 1 - OrderAt);
  OrderSQL := Trim(OrderSQL);
  If OrderSQL <> '' Then
    OrderSQL := ' ' + OrderSQL;

  SelectEnd := 0;
  If FromAt > 0 Then
    SelectEnd := FromAt - 1;
  If SelectEnd = 0 Then
    SelectEnd := Length(OldSQL);
  SelectSQL := Trim(Copy(OldSQL, 1, SelectEnd));

  KeyWord := Trim(UpperCase(KeyWord));
  TranSql := ' ' + Trim(TranSQL) + ' ';
  If KeyWord = 'SELECT' Then
    SelectSQL := TranSQL
  Else
    If KeyWord = 'FROM' Then
    FromSQL := TranSQL
  Else
    If KeyWord = 'WHERE' Then Begin
    If (Pos('WHERE ', UpperCase(Trim(TranSQL))) <> 1) And (Trim(TranSQL) <> '') Then
      TranSQL := ' Where ' + Trim(TranSQL);
    WhereSQL := TranSQL;
  End
  Else
    If KeyWord = 'GROUP' Then
    GroupSQL := TranSQL
  Else
    If KeyWord = 'ORDER' Then
    OrderSQL := TranSQL;

  ReturnSQL := Trim(SelectSQL + FromSQL + WhereSQL + GroupSQL + OrderSQL);
  If Copy(OldSQL, Length(OldSQL), 1) = ';' Then Begin
    If Copy(ReturnSQL, Length(ReturnSQL), 1) = ';' Then
      ReturnSQL := ReturnSQL + ';';
  End;
  ReturnSQL := Trim(ReturnSQL);
  Result := ReturnSQL;
End;

Function GetSQLKey(SQLStr, KeyWord: String): String; //根据关键字返回内容
Var
  S: String;
  FromAt, WhereAt, GroupAt, OrderAt: Integer;
  FromEnd, WhereEnd, GroupEnd, SelectEnd: Integer;
  SelectSQL, FromSQL, WhereSQL, GroupSQL, OrderSQL: String;
  ReturnSQL: String;
Begin
  SelectSQl := '';
  FromSQL := '';
  WhereSQL := '';
  GroupSQL := '';
  OrderSQL := '';
  Result := '';
  SQLStr := Trim(SQLStr);
  If SQLStr = '' Then
    Exit;
  S := UpperCase(SQLStr);
  FromAt := Pos('FROM ', S);
  WhereAt := Pos('WHERE ', S);
  GroupAt := Pos('GROUP ', S);
  OrderAt := Pos('ORDER ', S);

  If WhereAt > 0 Then
    FromEnd := WhereAt
  Else
    If GroupAt > 0 Then
    FromEnd := GroupAt
  Else
    If OrderAt > 0 Then
    FromEnd := OrderAt
  Else
    FromEnd := Length(S) + 1;
  If FromAt > 0 Then
    FromSQL := Copy(SQLStr, FromAt, FromEnd - FromAt);
  FromSQL := Trim(FromSQL);
  If FromSQL <> '' Then
    FromSQL := ' ' + FromSQL;

  If GroupAt > 0 Then
    WhereEnd := GroupAt
  Else
    If OrderAt > 0 Then
    WhereEnd := OrderAt
  Else
    WhereEnd := Length(s) + 1;
  If WhereAt > 0 Then
    WhereSQL := Copy(SQLStr, WhereAt, WhereEnd - WhereAt);
  WhereSQL := Trim(WhereSQL);
  If WhereSQL <> '' Then
    WhereSQL := ' ' + WhereSQL;

  If GroupAt > 0 Then Begin
    If OrderAt > 0 Then
      GroupEnd := OrderAt
    Else
      GroupEnd := Length(S) + 1;
    GroupSQL := Copy(SQLStr, GroupAt, GroupEnd - GroupAt);
  End;
  GroupSQL := Trim(GroupSQL);
  If GroupSQL <> '' Then
    GroupSQL := ' ' + GroupSQL;

  If OrderAt > 0 Then
    OrderSQL := Copy(SQLStr, OrderAt, Length(SQLStr) + 1 - OrderAt);
  OrderSQL := Trim(OrderSQL);
  If OrderSQL <> '' Then
    OrderSQL := ' ' + OrderSQL;

  SelectEnd := 0;
  If FromAt > 0 Then
    SelectEnd := FromAt - 1;
  If SelectEnd = 0 Then
    SelectEnd := Length(SQLStr);
  SelectSQL := Trim(Copy(SQLStr, 1, SelectEnd));

  KeyWord := Trim(UpperCase(KeyWord));

  ReturnSQL := '';
  If KeyWord = 'SELECT' Then Begin
    SelectSQL := Uppercase(Trim(SelectSQL));
    If Pos('SELECT ', SelectSQL) = 1 Then Begin
      Delete(SelectSQL, 1, 7);
      ReturnSQL := Trim(SelectSQL);
    End;
  End;
  If KeyWord = 'FROM' Then Begin
    FromSQL := Uppercase(Trim(FromSQL));
    If Pos('FROM ', FromSQL) = 1 Then Begin
      Delete(FromSQL, 1, 5);
      ReturnSQL := Trim(FromSQL);
    End;
  End;
  If KeyWord = 'WHERE' Then Begin
    WhereSQL := Uppercase(Trim(WhereSQL));
    If Pos('WHERE ', WhereSQL) = 1 Then Begin
      Delete(WhereSQL, 1, 6);
      ReturnSQL := Trim(WhereSQL);
    End;
  End;
  If KeyWord = 'GROUP' Then Begin
    GroupSQL := Uppercase(Trim(GroupSQL));
    If Pos('GROUP BY ', GroupSQL) = 1 Then Begin
      Delete(GroupSQL, 1, 9);
      ReturnSQL := Trim(GroupSQL);
    End;
  End;
  If KeyWord = 'ORDER' Then Begin
    OrderSQL := Uppercase(Trim(OrderSQL));
    If Pos('ORDER BY ', OrderSQL) = 1 Then Begin
      Delete(OrderSQL, 1, 9);
      ReturnSQL := Trim(OrderSQL);
    End;
  End;
  Result := ReturnSQL;
End;

procedure FilterDataSet(DataSet:TDataSet;SFilter:string);  //根据过滤条件过滤数据集
begin
  if Assigned(DataSet)=False then raise Exception.Create('过滤的数据对象无效,不能访问.函数(FilterDataSet)');
  if DataSet.Active=False then Exit;
  DataSet.Filtered := False;
  DataSet.Filter := SFilter;
  DataSet.Filtered := True;
  if Trim(SFilter)='' then DataSet.Filtered := False;
end;

procedure StringtoList(Str:string;out OutList:TStrings);   //将字符串拆分为链表
var
  Idx:Integer;
  ss:string;
begin
  OutList := TStringList.Create;
  if Str='' then Exit;
  Str := Str +';';
  ss:='';
  for Idx:=1 to Length(Str) do begin
    if Pos(Str[Idx],''' ,;()/\')>0 then begin
      ss:=LowerCase(Trim(ss));
      if ss<>'' then begin
        OutList.Add(ss);
      end;
      ss:='';
    end else begin
      ss:=ss+Str[Idx];
    end;
  end;
end;

function Str1InStr2(Str1,Str2:string):Boolean;  //判断Str1中的项目是否在Str2的项目中
var
  Str1List,Str2List:TStrings;
  Idx:Integer;
  sItem:string;
begin
  if (Str1='') or (Str2='') then begin
    Result:=True;
    Exit;
  end;
  Result := False;
  StringtoList(Str1,Str1List);
  StringtoList(Str2,Str2List);
  try
    For Idx:=0 to Str1List.Count-1 do begin
      sItem := Str1List.Strings[Idx];
      if Str2List.IndexOf(sItem)<>-1 then begin
        Result := True;
        Break;
      end;
    end;
  finally
    Str1List.Free;
    Str2List.Free;
  end;
end;

function GetDataFldSum(SumSet:TClientDataSet;SumFld:string):Double;  //获取数据集中字段的和
var
  aSum:Double;
  Mark:TBookmark;
begin
  aSum:=0;
  Mark := SumSet.GetBookmark;
  SumSet.First;
  while not SumSet.Eof do begin
    aSum := aSum + GetF(SumSet,SumFld);
    SumSet.Next;
  end;
  Result := aSum;
  if SumSet.BookmarkValid(Mark) and (SumSet.RecordCount>0) then begin
    SumSet.GotoBookmark(Mark);
  end else begin
    SumSet.First;
  end;
end;

procedure AddstrCdtValueToHelpSQL(var strHelpSQL:string;strCdtValue:string);  //向HelpSQL加入数据控制条件
var
  WhereSQL:string;
begin
  if Trim(strCdtValue)='' then Exit;
  WhereSQL := DsetOpr.GetSQLKey(strHelpSQL,'Where');
  if WhereSQL='' then WhereSQL:=' Where 1=1';
  if (SameText(Copy(Trim(strCdtValue),1,3),'and')=False) and (SameText(Copy(Trim(strCdtValue),1,2),'or')) then begin
    strCdtValue := ' and '+strCdtValue;
  end;
  WhereSQL := WhereSQL+' '+ strCdtValue ;
  strHelpSQL := DsetOpr.ReplaceSQL(strHelpSQL,WhereSQL,'Where');
end;

function GetNextNoByCds(Cds:TClientDataSet;OrdFld:string;DefWid:Integer=4):String; //获取下一个序号
var
  MaxNo:string;
  vMaxNO:Integer;
  cdsTmp:TClientDataSet;
begin
  MaxNo:='';
  cdsTmp := TClientDataSet.Create(nil);
  try
    cdsTmp.Data := Cds.Data;
    cdsTmp.First;
    while not cdsTmp.Eof do begin
      if cdsTmp.FieldByName(OrdFld).AsString>MaxNo then begin
        MaxNo := cdsTmp.FieldByName(OrdFld).AsString ;
      end;
      cdsTmp.Next;
    end;
    vMaxNO := StrToIntDef(MaxNo,0);
    MaxNo := '0000000000'+IntToStr(vMaxNO);
    MaxNo := RightStr(MaxNo,DefWid);
    Result := MaxNo;
  finally
    cdsTmp.Free;
  end;   
end;




end.
