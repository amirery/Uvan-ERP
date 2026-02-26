unit PMC_CopyWeekSCJH;    //复制周生产计划至工序周生产计划

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DateUtils, DB, ADODB;

function PMCCopyWeekSCJH(BDate,EDate:TDateTime;toGxMC:string;SouLX:string='月'):Boolean;  //复制周生产计划至工序周生产计划

implementation

uses Sv_Data,MyPublic,Values;

function PMCCopyWeekSCJH(BDate,EDate:TDateTime;toGxMC:string;SouLX:string='月'):Boolean;  //复制周生产计划至工序周生产计划
var
  Day1,Day2:string;
begin
  Result:=False;
  if SouLX='' then SouLX:='月';
  Day1:=FormatDateTime('yyyymmdd',BDate);
  Day2:=FormatDateTime('yyyymmdd',EDate);
  DList.Clear;
  DList.Add('类型='+addYH(toGxMC));
  DList.Add(' AND CONVERT(VARCHAR(8),生产日期,112)>='+addYH(Day1));
  DList.Add(' AND CONVERT(VARCHAR(8),生产日期,112)<='+addYH(Day2));
  if FldValueExist('PMC生产计划','类型',toGxMC,DList.Text)=True then begin
    if MessageYesCancel(Format('工序"%s"的生产计划已经存在,需要覆盖吗?'+#13+'注意:覆盖将丢失原有数据!',[toGxMC]))<>mrYes then Exit;
  end;

  DSQL.Clear;
  DSQL.Add('DELETE FROM PMC生产计划');
  DSQL.Add('WHERE 类型='+addYH(toGxMC));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)>='+addYH(Day1));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)<='+addYH(Day2)+';');
  
  DSQL.Add('DELETE FROM PMC生产排产 ');
  DSQL.Add('WHERE 类型='+addYH(toGxMC));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)>='+addYH(Day1));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)<='+addYH(Day2)+';');

  DSQL.Add('INSERT INTO PMC生产计划 (订单号,生产日期,生产数量,填报人,填报时间,类型) ');
  DSQL.Add('SELECT 订单号,生产日期,生产数量,填报人,填报时间,'+addYH(toGxMC)+' FROM PMC生产计划 ');
  DSQL.Add('WHERE 类型='+AddYH(SouLX));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)>='+addYH(Day1));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)<='+addYH(Day2)+';');

  DSQL.Add('INSERT INTO PMC生产排产 ');
  DSQL.Add('(生产日期,类型,工作时间,人数,排产时间,可用时间,负荷率,填报人,填报时间) ');
  DSQL.Add('SELECT 生产日期,'+addYH(toGxMC)+',工作时间,人数,排产时间,可用时间,负荷率,填报人,填报时间 ');
  DSQL.Add('FROM PMC生产排产 ');
  DSQL.Add('WHERE 类型='+AddYH(SouLX));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)>='+addYH(Day1));
  DSQL.Add('  AND CONVERT(VARCHAR(8),生产日期,112)<='+addYH(Day2));

  try
//    CopyTo(DSQL.Text);
    RunSQL(DSQL);  //执行脚本
    Result:=True;
  except on E: Exception do
    CopyTo(DSQL.Text,E);
  end;
end;

end.
