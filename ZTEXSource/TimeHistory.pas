unit TimeHistory;

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Values, Clipbrd,
  Grids, DbGridEh, DateUtils;

var
  TimeHis:TStrings;

procedure SaveTickCount(Init:Boolean); overload;
procedure SaveTickCount(Desp:string); overload;
procedure SaveTickCount(Desp:string;Init:Boolean); overload;
procedure SaveTickCountEnd(Desp:string);
function GetRunTickCount:Integer;    //获取运行时长
procedure OpenTimeHisFile;  //打开记录文件

implementation


procedure SaveTickCount(Init:Boolean); overload;
begin
  TimeHis.Clear;
  TimeHis.Add(FloatToStr(GetTickCount));
end;

procedure SaveTickCount(Desp:string); overload;
begin
  if TimeHis.Count=0 then SaveTickCount(True);
  TimeHis.Add(FormatDateTime('hh:nn:ss zzz ',Now)+' '+ Desp);
end;

procedure SaveTickCount(Desp:string;Init:Boolean); overload;
begin
  if Init then SaveTickCount(Init);
  SaveTickCount(Desp);
end;

procedure SaveTickCountEnd(Desp:string);
var
  sFile:string;
begin
  sFile := ExtractFilePath(ParamStr(0))+'TimeHis.txt';
  if Desp<>'' then SaveTickCount(Desp);
  SaveTickCount(Format('本次运行耗时 %d 毫秒',[GetRunTickCount]));
  TimeHis.SaveToFile(sFile);
end;

procedure OpenTimeHisFile;  //打开记录文件
var
  sFile,sDisk:string;
begin
  sFile := ExtractFilePath(ParamStr(0))+'TimeHis.txt';
  sDisk := Copy(sFile,1,3);
  ShellExecute(0, nil, PChar(sFile), nil, PChar(sDisk), SW_SHOWNORMAL);
end;

function GetRunTickCount:Integer;    //获取运行时长
var ss0:string;
  lastTick,SpcTick:Cardinal;
begin
  if TimeHis.Count=0 then TimeHis.Add(FloatToStr(GetTickCount));
  ss0:='';
  ss0 := TimeHis.Strings[0];
  lastTick := StrToIntDef(ss0,0);
  if lastTick=0 then lastTick := GetTickCount;
  SpcTick := GetTickCount - lastTick;

  Result := SpcTick;
end;

initialization
  TimeHis := TStringList.Create;

finalization
  FreeAndNil(TimeHis);

end.
