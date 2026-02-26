unit SC_SM_Record;   //生产扫码消息记录单元

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Sockets, ScktComp, DB, ADODB, WinSock, SyncObjs, AutoPnl;

type
  PSMQrec = ^TSMQrec;
  TSMQrec = Packed Record          //I6扫码枪记录
    JQBH:  string;      //扫码枪机器编号
    GxMC:  string;       //工序名称
    FacName: string;         //工厂
    FacRoom:string;   //车间
    Depart:string;    //所属部门
    EmpName:string;   //员工姓名
  End;

var
  SMQList:TList;    //扫码枪列表
  LockSCMTimer:TCriticalSection;   //处理锁

function GetMachineNo(sTM:string;MsgPnl:TAutoPanel=nil):string;  //返回条码中的机器编号码
function GetTMSLstr(sTM:string;MsgPnl:TAutoPanel=nil):string;  //获取条码中的数量字符串
function GetGxMCByMachineNo(sTM:string;MsgPnl:TAutoPanel=nil):string;   //根据条码中的机器编号获取该机器已绑定的员工工序名称信息
function UpdateSMQrec(sJQBH,GxMC,FacName,FacRoom,Depart,EmpName:string):PSMQrec;  //更新或增加扫码器信息记录
function GetSMQrec(sJQBH:string;out GxMC,FacName,FacRoom,Depart,EmpName:string):PSMQrec;  //根据机器编号获取机器员工码信息

implementation

uses Sv_Data,MyPublic,Values;

function GetMachineNo(sTM:string;MsgPnl:TAutoPanel=nil):string;  //返回条码中的机器编号码
var
  Idx:Integer;
  sNo:string;
begin
  Result:='';
  sTM:=StringReplace(sTM,'，',',',[rfReplaceAll]);
  sNo:='';
  for Idx:=Length(sTM) downto 1 do begin
    if sTM[Idx]<>',' then begin
      sNo:=sTM[Idx]+sNo;
    end else begin
      Break;
    end;
  end;
  if (sNo='') then begin
    if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('条码信息中未包含机器编码!',5000);
    Exit;
  end;
  if (IsNumber(sNo)=False) then begin
    if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter(Format('"%s"不是一个有效的机器编码,应该是数字码!',[sNo]),5000);
    Exit;
  end; 
  Result:=sNo;
end;

function GetTMSLstr(sTM:string;MsgPnl:TAutoPanel=nil):string;  //获取条码中的数量字符串
var
  Idx,dhCnt:Integer;
  slStr:string;
begin
  slStr:='';
  dhCnt:=0;   //逗号记数
  for Idx:=Length(sTM) downto 1 do begin
    if sTM[Idx]=',' then begin
      Inc(dhCnt);
      if dhCnt>=2 then Break;    //遇到第二个逗号停止循环
    end else
    if dhCnt=1 then begin
      slStr:=sTM[Idx]+slStr;
    end;
  end;
  Result:=slStr;
end;

function GetGxMCByMachineNo(sTM:string;MsgPnl:TAutoPanel=nil):string;   //根据条码中的机器编号获取该机器已绑定的员工工序名称信息
var
  sJQBH:string;
  Idx:Integer;
  sRec:PSMQrec;
begin
  Result:='';
  sJQBH:=GetMachineNo(sTM,MsgPnl);
  if sJQBH='' then Exit;
  for Idx:=0 to SMQList.Count-1 do begin
    sRec:=SMQList[Idx];
    if sRec.JQBH=sJQBH then begin
      Result:=sRec.GxMC;
      Break;
    end;
  end;
end;

function UpdateSMQrec(sJQBH,GxMC,FacName,FacRoom,Depart,EmpName:string):PSMQrec;  //更新或增加扫码器信息记录
var
  Idx,Kdx:Integer;
  sRec:PSMQrec;
begin
  Kdx:=-1;
  for Idx:=0 to SMQList.Count-1 do begin
    sRec:=SMQList[Idx];
    if sRec.JQBH=sJQBH then begin
      Kdx:=Idx;
      Break;
    end;
  end;
  if Kdx<>-1 then begin
    sRec:=SMQList[Kdx];
    sRec.GxMC:=GxMC;
    sRec.FacName:=FacName;
    sRec.FacRoom:=FacRoom;
    sRec.Depart:=Depart;
    sRec.EmpName:=EmpName;
  end else begin
    New(sRec);
    sRec.JQBH:=sJQBH;
    sRec.GxMC:=GxMC;
    sRec.FacName:=FacName;
    sRec.FacRoom:=FacRoom;
    sRec.Depart:=Depart;
    sRec.EmpName:=EmpName;
    SMQList.Add(sRec);
  end;
  Result:=sRec;
end;

function GetSMQrec(sJQBH:string;out GxMC,FacName,FacRoom,Depart,EmpName:string):PSMQrec;  //根据机器编号获取机器员工码信息
var
  Idx,Kdx:Integer;
  sRec:PSMQrec;
begin
  Kdx:=-1;
  for Idx:=0 to SMQList.Count-1 do begin
    sRec:=SMQList[Idx];
    if sRec.JQBH=sJQBH then begin
      Kdx:=Idx;
      Break;
    end;
  end;
  if Kdx<>-1 then begin
    sRec:=SMQList[Kdx];
    GxMC:=sRec.GxMC;
    FacName:=sRec.FacName;
    FacRoom:=sRec.FacRoom;
    Depart:=sRec.Depart;
    EmpName:=sRec.EmpName;
  end else begin
    sRec:=nil;
  end;
  Result:=sRec;
end;

initialization
  LockSCMTimer:=TCriticalSection.Create;
  SMQList:=TList.Create;

finalization
  LockSCMTimer.Free;
  SMQList.Free;

end.
