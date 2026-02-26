unit DelTblFunc;

interface

uses
  Windows, Forms, SysUtils, Messages, Classes, DB, ADODB, StdCtrls, Registry,
  Controls, Dialogs, DateUtils, Variants;

function GetDelTblList(aOwner:TForm):string;  //返回窗体删除时对应的表单列表

implementation

uses Sv_Data;

function GetDelTblList(aOwner:TForm):string;  //返回窗体删除时对应的表单列表
var
  sClass,sCap:string;
  Qry:TADOQuery;
begin
  sClass := aOwner.ClassName;
  sCap   := aOwner.Caption;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From F_单据删除关联表 ';
    Qry.SQL.Add('Where 窗体类名='''+ sClass + '''' );
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'窗体类名',sClass);
      SampleData(Qry,'窗体标题',sCap);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;  //直接保存
    end;
    Result := Trim(Qry.FieldByName('关联删除表名').AsString);
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.
