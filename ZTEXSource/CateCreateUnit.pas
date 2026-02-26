Unit CateCreateUnit;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, VirtualTrees, DB, ADODB, Clipbrd;

Type
  PLbData = ^TLbData;
  TLbData = Packed Record
    Code:string;  //类别编码
    Mc: String; //类别名称
  End;

Function ReFreshTreeAdv(VstTree: TVirtualStringTree;AddRoot:Boolean=False): String; //高级刷新树

Procedure WtDetailLB(DataSet: TDataSet); //将总类别划分至各级类别
Procedure SaveNewCate(CatePath,CateBH: String); //保存新类


Implementation

Uses Sv_Data, Values, MyPublic;

Function CountSecond(CalcTime: TSystemTime): Integer;
Begin
  With CalcTime Do
    Result := ((wHour * 60 * 60) + (wMinute * 60) + wSecond) * 1000 + wMilliseconds;
End;

Function ReFreshTreeAdv(VstTree: TVirtualStringTree;AddRoot:Boolean): String; //高级刷新树
Var
  Idx, Kdx: Integer;
  Qry: TAdoQuery;
  LbData: PLbData;
  Fld: String;
  BTime, ETime: TSystemTime;
  Nd: PVirtualNode;
  OldMc: Array[1..9] Of String;
  Mc: Array[1..9] Of String;
  Pd: Array[0..9] Of PVirtualNode;

  Function Compare(Vdx: Integer): Boolean;
  Var
    k: Integer;
    Vfld: String;
  Begin
    Result := True;
    For k := 1 To Vdx Do Begin
      VFld := CnNum[K] + '级';
      Result := Result And (Trim(Qry.FieldByName(VFld).AsString) = OldMc[K]);
    End;
  End;

  Procedure InitArray; //对记忆变量初始化
  Var
    J: Integer;
  Begin
    Pd[0] := Nil;
    For J := 1 To High(CnNum) Do Begin
      OldMc[J] := '';
      Pd[J] := Nil;
    End;
  End;

  Procedure SetToMc; //将当前值赋给MC变量组
  Var
    j: integer;
  Begin
    For j := 1 To High(CnNum) Do
      Mc[J] := Trim(Qry.FieldByName(CnNum[j] + '级').AsString);
  End;

  function getFullMc(Kdx:Integer):string;  //获取全路径名称
  var j:Integer; sMc:string;
  begin
    sMc:='';
    for j := 1 to High(CnNum) do begin
      if j>kdx then Break;
      if sMc<>'' then sMc:=sMc+'\';
      sMc := sMc + Mc[j];
    end;
    Result := sMc;
  end;

  Procedure AddSubChild; //增加子节点
  Begin
    If Kdx = High(CnNum) Then Exit;
    With Qry Do Begin
      While (Not Eof) And Compare(Kdx) Do Begin
        SetToMc; //将当前值赋给MC变量组
        Inc(Kdx);
        If Trim(Mc[Kdx]) = '' Then Begin
          Dec(Kdx);
          Next;
          Continue;
        End;
        If Mc[Kdx] <> OldMc[Kdx] Then Begin
          OldMc[Kdx] := Mc[Kdx];
          Nd := VstTree.AddChild(Pd[Kdx - 1]);
          Pd[Kdx] := Nd;
          LbData := VstTree.GetNodeData(Nd);
          LbData.Code := GetFldValue('产品类别','类别编号','类别名称='+addYH(getFullMc(Kdx)));
          LbData.Mc := Mc[Kdx];
        End;
        While (Not Eof) And Compare(Kdx) Do Begin
          AddSubChild; //增加子节点
        End;
        Dec(Kdx);
      End;
    End;
  End;

Begin
  InitArray; //对记忆变量初始化
  Fld := '';
  For Idx := 1 To High(CnNum) Do Begin
    If Fld <> '' Then Fld := Fld + ',';
    Fld := Fld + CnNum[Idx] + '级';
  End;
  Qry := TAdoQuery.Create(Application);
  VstTree.BeginUpdate;
  Try
    VstTree.Clear;
    VstTree.NodeDataSize := SizeOf(TLbData);
    if AddRoot=True then begin
      Pd[0] := VstTree.AddChild(nil);
      LbData := VstTree.GetNodeData(Pd[0]);
      LbData.Code := 'root';
      LbData.Mc := '所有商品';
    end;

    With Qry Do Begin
      Connection := SvData.ADOC;
      SQl.Text := 'Select DISTINCT CHARINDEX(一级,''面料,辅料,成品,大扣浴帘,缝纫线,绒球,网购商品,长沙订单'') as AA,' + Fld + ' From 产品类别';
      Sql.Add(' Where (是否自定义=0) or (是否自定义 is Null) '); //默认标准类型
//      If (InnerManType <> 0) Then
//        Sql.add(' And (使用部门 like ''%;' + Pbmmc + ';%'')');
      SQL.Add(' And (类别名称>'''' And Not 类别名称 Is NULL)');
      SQL.Add('Order By AA,'+Fld+' ASC ');
      Try
//        CopyTo(SQL.Text);
        Open;
      Except
        Clipboard.AsText := SQL.Text;
      End;
      First;
      GetLocalTime(BTime);
      Kdx := 1;
      While Not Eof Do Begin
        SetToMc; //将当前值赋给MC变量组
        If Trim(Mc[Kdx]) = '' Then Begin
          Next;
          Continue;
        End;
        If Mc[Kdx] <> OldMc[Kdx] Then Begin
          OldMc[Kdx] := Mc[Kdx];
          Nd := VstTree.AddChild(Pd[Kdx - 1]);
          Pd[Kdx] := Nd;
          LbData := VstTree.GetNodeData(Nd);
          LbData.Code := GetFldValue('产品类别','类别编号','类别名称='+addYH(Mc[Kdx]));
          LbData.Mc := Mc[Kdx];
        End;
        AddSubChild; //增加子节点
      End;
      Close;
    End;
  Finally
    GetLocalTime(ETime);
    Result := InttoStr(CountSecond(ETime) - CountSecond(BTime));
    VstTree.EndUpdate;
    Qry.Free;
  End;
End;

Procedure SaveNewCate(CatePath,CateBH: String); //保存新类
Var
  Qry: TAdoQuery;
  ss: String;
Begin
  If Trim(CatePath) = '' Then Exit;
  if CateBH='' then begin
    CateBH := GetNextMaxNo('产品类别','类别编号','',4);
  end;
  Qry := TAdoQuery.Create(Application);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 产品类别';
    Qry.SQL.Add('Where 类别名称=''' + CatePath + '''');
    Qry.Open;
    If Qry.RecordCount = 0 Then Qry.Append;
    ss := Trim(Qry.FieldByName('使用部门').AsString);
    If Pos(';' + PBmmc + ';', ss) = 0 Then Begin
      Qry.Edit;
      Qry.FieldByName('类别名称').AsString := CatePath;
      Qry.FieldByName('类别编号').AsString := CateBH;
      If Pos(';' + PBmmc + ';', ss) = 0 Then Begin
        ss := ss + ';' + PBmmc + ';';
        SampleData(Qry, '使用部门', ss);
      End;
    End;
    WtDetailLB(Qry); //将总类别划分至各级类别
    If Qry.State In [dsInsert, dsEdit] Then Qry.Post;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure WtDetailLB(DataSet: TDataSet); //将总类别划分至各级类别
Var
  ZLb, Item, Fld: String;
  I, Idx: Integer;
Begin
  If Not DataSet.Active Then Exit;
  If DataSet.FindField('类别名称') <> Nil Then Begin
    ZLb := Trim(DataSet.FieldByName('类别名称').AsString);
  End
  Else
    If DataSet.FindField('类别') <> Nil Then Begin
    ZLb := Trim(DataSet.FieldByName('类别').AsString);
  End
  Else Begin
    Exit;
  End;
  Item := '';
  Idx := 0;
  For I := 1 To Length(Zlb) Do Begin
    If Zlb[I] = '\' Then Begin
      Inc(Idx);
      Fld := CnNum[Idx] + '级';
      If DataSet.FindField(Fld) <> Nil Then Begin
        SampleData(DataSet, Fld, Item);
      End
      Else
        If DataSet.FindField(Fld + '类别') <> Nil Then Begin
        SampleData(DataSet, Fld + '类别', Item);
      End;
      Item := '';
      Continue;
    End;
    Item := Item + Zlb[i];
  End;
  If Item <> '' Then Begin
    Inc(Idx);
    Fld := CnNum[Idx] + '级';
    If DataSet.FindField(Fld) <> Nil Then Begin
      SampleData(DataSet, Fld, Item);
    End
    Else
      If DataSet.FindField(Fld + '类别') <> Nil Then Begin
      SampleData(DataSet, Fld + '类别', Item);
    End;
  End;
End;

End.

