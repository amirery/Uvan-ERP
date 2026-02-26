////////////////////////////////
//                            //
//  变更业务员名称            //
//                            //
////////////////////////////////

unit ChangUserName_u;

interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, DB, ADODB;

function ChangeUserName(OldName,NewName:string):Boolean;   //  变更业务员名称

implementation

uses Sv_Data, MyPublic, Values;

function ApplyUserDataRight(OldName,NewName:string):Boolean;  //修改用户数据权限权限表
var
  Qry:TADOQuery;
begin
  Result := False;
  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Update 用户数据权限表 ');
    Qry.SQL.Add('Set 姓名='+addYH(NewName));
    Qry.SQL.Add('Where 姓名='+addYH(OldName) );
    Qry.SQL.Add(';');
    Qry.SQL.Add('Update 用户数据权限表 ');
    Qry.SQL.Add('Set 编辑对象= replace(编辑对象,' + addYH(';'+OldName+';')+','+addYH(';'+NewName+';')+') ' );
    Qry.SQL.Add('Where charindex('+addYH(';'+OldName+';')+',编辑对象)>0' );
    Qry.SQL.Add(';');
    Qry.SQL.Add('Update 用户数据权限表 ');
    Qry.SQL.Add('Set 查看对象= replace(查看对象,' + addYH(';'+OldName+';')+','+addYH(';'+NewName+';')+') ' );
    Qry.SQL.Add('Where charindex('+addYH(';'+OldName+';')+',查看对象)>0' );
    try
      Qry.ExecSQL;
      Result := True;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError('出修改用户数据权限权限表错:');
    end;  
  finally
    Qry.Free;
  end;   
end;

function ChangeUserTable(OldName,NewName:string):Boolean;  //变更用户表
var
  Qry:TADOQuery;
  useMan,EdtMan,SeeMan:string;
  sLst1,sLst2,sLst3:TStrings;
begin
  Qry := TADOQuery.Create(nil);
  sLst1 := TStringList.Create;
  sLst2 := TStringList.Create;
  sLst3 := TStringList.Create;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 用户表';
    try
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        useMan := GetSS(Qry,'使用人员');
        EdtMan := GetSS(Qry,'编辑对象');
        SeeMan := GetSS(Qry,'查看对象');
        sLst1.Clear;
        sLst2.Clear;
        sLst3.Clear;
        SetStrToList(useMan,sLst1,';');
        SetStrToList(EdtMan,sLst1,';');
        SetStrToList(SeeMan,sLst1,';');
        if sLst1.IndexOf(OldName)<>-1 then begin
          sLst1.Strings[sLst1.IndexOf(OldName)] := NewName;
        end;
        if sLst2.IndexOf(OldName)<>-1 then begin
          sLst2.Strings[sLst2.IndexOf(OldName)] := NewName;
        end;
        if sLst3.IndexOf(OldName)<>-1 then begin
          sLst3.Strings[sLst3.IndexOf(OldName)] := NewName;
        end;
        SetListToStr(useMan,sLst1,';',True);
        SetListToStr(EdtMan,sLst2,';',True);
        SetListToStr(SeeMan,sLst3,';',True);
        SampleData(Qry,'使用人员',useMan);
        SampleData(Qry,'编辑对象',EdtMan);
        SampleData(Qry,'查看对象',SeeMan);
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
        Qry.Next;
      end;
      Qry.Close;
      ApplyUserDataRight(OldName,NewName);  //修改用户数据权限权限表
      Result := True;
    except
      Result := False;
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;   
end;

function ChangUseMan(OldName,NewName:string):Boolean;     //变更使用人员
var
  Qry,Qry2:TADOQuery;
  sTbl:string;
begin
  Result := False;
  Qry  := TADOQuery.Create(nil);
  Qry2 := TADOQuery.Create(nil);
  Qry.Connection:=SvData.ADOC;
  Qry2.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''使用人员'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sTbl := Trim(Qry.FIeldByName('name').AsString);
      if sTbl<>'' then begin
        if Qry2.SQL.Count>0 then begin
          Qry2.SQL.Add(';');
          Qry2.SQL.Add(' ');
        end;
        Qry2.SQL.Add('Update '+ sTbl );
        Qry2.SQL.Add('Set 使用人员=replace(cast(使用人员 as varchar(800)),' + addYH(';'+OldName+';')+','+addYH(';'+NewName+';')+') ' );
        Qry2.SQL.Add('Where charindex('+addYH(';'+OldName+';')+',使用人员)>0' );
      end;
      Qry.Next;
    end;
    Qry.Close;
    try
      if Qry2.SQL.Count>0 then begin
        Qry2.ExecSQL;
        Result := True;
      end;
    except
      CopyTo(Qry2.SQL.Text);
      ShowADOCError('变更使用人员出错:');
    end;  
  finally
    Qry.Free;
    Qry2.Free;
  end;
end;

function ChangeYwyName(OldName,NewName:string):Boolean;   //  变更单据业务员名
var
  Qry,Qry2:TADOQuery;
  sTbl,NewBm:string;
begin
  Result := False;
  Qry:=TADOQuery.Create(nil);
  Qry.Connection:=SvData.ADOC;
  Qry2:=TADOQuery.Create(nil);
  Qry2.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''部门名称'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    NewBm := GetFldValue('用户表','部门名称','姓名='+addYH(NewName) );
    if NewBm='' then begin
      NewBm := GetFldValue('用户表','部门名称','姓名='+addYH(OldName) );
    end;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sTbl := Trim(Qry.FIeldByName('name').AsString);
      if Qry2.SQL.Count>0 then begin
        Qry2.SQL.Add(';');
        Qry2.SQL.Add(' ');
      end;
      Qry2.SQL.Add('Update '+ sTbl);
      Qry2.SQL.Add('  Set 部门名称='+addYH(NewBM)+',');
      Qry2.SQL.Add('      业务员名称='+addYH(NewName));
      Qry2.SQL.Add('  Where 业务员名称='+addYH(OldName));
      Qry.Next;
    end;
    Qry.Close;

    try
      if Qry2.SQL.Count>0 then begin
        Qry2.ExecSQL;
        Result := True;
      end;
    except
      CopyTo(Qry2.SQL.Text);
      ShowADOCError('变更单据业务员名出错');
    end;
  finally
    Qry.Free;
    Qry2.Free;
  end;
end;

function ChangeZdyName(OldName,NewName:string):Boolean;   //  变更单据制单员
var
  Qry,Qry2:TADOQuery;
  sTbl,NewBm:string;
begin
  Result := False;
  Qry:=TADOQuery.Create(nil);
  Qry.Connection:=SvData.ADOC;
  Qry2:=TADOQuery.Create(nil);
  Qry2.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''部门名称'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''制单员'')');
  Qry.SQL.Add('Order By name');
  try
    NewBm := GetFldValue('用户表','部门名称','姓名='+addYH(NewName) );
    if NewBm='' then begin
      NewBm := GetFldValue('用户表','部门名称','姓名='+addYH(OldName) );
    end;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sTbl := Trim(Qry.FIeldByName('name').AsString);
      if Qry2.SQL.Count>0 then begin
        Qry2.SQL.Add(';');
        Qry2.SQL.Add(' ');
      end;
      Qry2.SQL.Add('Update '+ sTbl);
      Qry2.SQL.Add('  Set 部门名称='+addYH(NewBM)+',');
      Qry2.SQL.Add('      制单员='+addYH(NewName));
      Qry2.SQL.Add('  Where 制单员='+addYH(OldName));
      Qry.Next;
    end;
    Qry.Close;

    try
      if Qry2.SQL.Count>0 then begin
        Qry2.ExecSQL;
        Result := True;
      end;
    except
      CopyTo(Qry2.SQL.Text);
      ShowADOCError('变更单据制单员出错');
    end;
  finally
    Qry.Free;
    Qry2.Free;
  end;
end;

function ChangeUserName(OldName,NewName:string):Boolean;   //  变更业务员名称
begin
  Result := False;
  if OldName='' then Exit;
  if NewName='' then Exit;
  ChangeUserTable(OldName,NewName);  //变更用户表
  ChangUseMan(OldName,NewName);   //变更使用人员
  ChangeYwyName(OldName,NewName);   //  变更单据业务员名
  ChangeZdyName(OldName,NewName);   //  变更单据制单员
  Result := True;
end;


end.
