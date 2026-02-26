unit WarnInfo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniFiles, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd,
  Variants, DateUtils, ShellAPI, cxImage, jpeg;

type
  TCycleMode = (cmOnce, cmHour, cmDay, cmMonth);

procedure SaveNewMessage(MsgType,SubJect, MsgDescription, WarnMans: string; WarnDate:
  TDateTime; CycleMode: TCycleMode = cmOnce); //保存提醒消息

implementation

uses
  Sv_Data, Values, CodeRules;

procedure SaveNewMessage(MsgType,SubJect, MsgDescription, WarnMans: string; WarnDate:
  TDateTime; CycleMode: TCycleMode = cmOnce);
var
  Qry: TADOQuery;
  txBH: string;
begin
  Qry := TADOQuery.Create(nil);
  try
    txBH := GetNewBillNo(cbWarnInfo,nil);
    Qry.Connection := svData.ADOC;
    Qry.SQL.Add('Select * From 提醒消息 ');
    Qry.SQL.Add('Where ID=0');
    Qry.Open;
    Qry.Append;
    SampleData(Qry, '编号', txBH);
    SampleData(Qry, '类型', MsgType);
    SampleData(Qry, '主题', SubJect);
    SampleData(Qry, '详细描述', MsgDescription);
    SampleData(Qry, '提醒对象', WarnMans);
    SampleData(Qry, '提醒日期', WarnDate,True);
    SampleData(Qry, '结束日期', WarnDate, True);
    case CycleMode of
      cmOnce: SampleData(Qry, '循环模式', '一次');
      cmHour: SampleData(Qry, '循环模式', '每小时');
      cmDay: SampleData(Qry, '循环模式', '每天');
      cmMonth: SampleData(Qry, '循环模式', '每月');
    end;
    SampleData(Qry, '创建人', PuserName);
    SampleData(Qry, '创建日期', Now,True);
    if Qry.State in [dsInsert, dsEdit] then Qry.Post; //直接提交至服务器了
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.

