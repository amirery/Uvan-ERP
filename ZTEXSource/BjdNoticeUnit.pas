unit BjdNoticeUnit;

interface

Uses
  Windows, Forms, SysUtils, Messages, Classes, DB, ADODB, StdCtrls, Registry,
  WinSock, ShellApi, Controls, Dialogs, cxGridTableView, Bleeper, BleepInt,
  cxStyles, cxClasses, DateUtils, Values, Sv_Data;

Function GetBjdBjNewIdCount:Integer;  //发现新的报价记录数

implementation

function GetBjdBjViewCond(AddWhere:Boolean=True):String;  //返回查询的限制条件
var
  Cond:String;
begin
  Cond:='(1=1)';
  if isCGMan then begin
    Cond:='(PATINDEX(''%;'+PuserName+';%'',采购可报价人员)>0)';
  end else begin
    Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
      1: Cond := '(部门名称=''' + PBmmc + ''')';
      2: Cond := '(业务员名称=''' + PUserName + ''')';
    End;
  end;
  if AddWhere then Cond:='Where '+Cond;
  Result:=' '+Cond;
end;

Function GetBjdBjNewIdCount:Integer;  //发现新的报价记录数
var
  Qry:TAdoQuery;
  IdCnt,NewMaxId:Integer;
begin
  Qry:=TAdoQuery.Create(Application);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text:='Select Count(*) as NewCount,Max(Id) as MaxId From 报价档案';
    Qry.SQL.Add(GetBjdBjViewCond);
    Qry.SQL.Add('and (ID>'+InttoStr(BjdBjID)+')');
    Qry.SQL.Add('and (isnull(报价完毕,0)=0)');
    Qry.Open;
    IdCnt:=Qry.FieldByName('NewCount').AsInteger;
    NewMaxId:=Qry.FieldByName('MaxId').AsInteger;
    if NewMaxId>0 then
      BjdBjID:=NewMaxId;
    Result:=IdCnt;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Text:='Select Count(*) as NoOKCount From 报价档案';
    Qry.SQL.Add(GetBjdBjViewCond);
    Qry.SQL.Add('and (isnull(报价完毕,0)=0)');
    Qry.Open;
    BjdNoOkCnt:=Qry.FieldByName('NoOKCount').AsInteger;
    Qry.Close;
  Finally
    Qry.Free;
  end;
end;


end.
