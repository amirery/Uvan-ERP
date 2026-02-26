unit ScRkHx;    //条码生产入库核销

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd, Variants,
  DateUtils, IdHashMessageDigest,IdGlobal, IdHash, AutoPnl,Buttons;

function ScRkHxOne(RKMx:TADOQuery;MsgPnl:TAutoPanel=nil):Integer;   //单一入库单-生产入库核销
function ScRkHxAll(MsgPnl:TAutoPanel):Integer;  //全部入库单-生产入库核销

function ScRkHxByCPTM(CPTM,DDH:string;KHxSL:Double;MsgPnl:TAutoPanel=nil):Double;    //返回 已核销数量

implementation

uses Sv_Data,MyPublic,Values;

function ScRkHxOne(RKMx:TADOQuery;MsgPnl:TAutoPanel=nil):Integer;   //单一入库单-生产入库核销
var
  CPTM,DDH,sMsg:string;
  KHxSL,HxSL,YHxSL:Double;   //可核销数量，已核销数量
  Cnt,Rdx,Adx:Integer;
begin
  Cnt := 0;
  Rdx := 0;
  Adx := RKMx.RecordCount;
  RKMx.First;
  while not RKMx.Eof do begin
    Inc(Rdx);
    CPTM:=GetSS(RKMx,'产品条码');
    DDH :=GetSS(RKMx,'订单号');
    YHxSL := GetFF(RKMx,'核销生产数量');   //已核销数量
    KHxSL := GetFF(RKMx,'结算数量') - YHxSL;  //还可以核销的数量
    if (CPTM>'') and (KHxSL>0) then begin
      if MsgPnl<>nil then begin
        sMsg := Format('正在核销第 %d/%d 行数据,订单号:%s,产品条码:%s,请稍候!',[Rdx,Adx,DDH,CPTM]);
        MsgPnl.ShowPnlCenter(sMsg);
      end;
      HxSL := ScRkHxByCPTM(CPTM,DDH,KHxSL);    //返回 已核销数量
      YHxSL := YHxSL + HxSL;
      SampleData(RKMx,'核销生产数量',YHxSL);
      if RKMx.State in [dsInsert,dsEdit] then RKMx.Post;
      if HxSL>0 then Inc(Cnt);
    end;
    RKMx.Next;
  end;
  RKMx.First;
  if RKMx.LockType=ltBatchOptimistic then begin
    SaveDataSet(RKMx);  //保存数据
  end;
  Result := Cnt;
end;

function ScRkHxByCPTM(CPTM,DDH:string;KHxSL:Double;MsgPnl:TAutoPanel=nil):Double;    //返回 已核销数量
var
  SCMx:TADOQuery;
  ZHxSL,ThisHxSL,WWCS,NewRKSL:Double;  //核销数量
  SID:string;
begin
  DSQL.Clear;
  ZHxSL:=0;
  SCMx:=CreateAdoQ();
  try
    SCMx.SQL.Text := 'SELECT 下单日期,订单号,产品条码,数量,入库数量,未完成数,ID  FROM 生产传递单明细VIEW ';
    SCMx.SQL.Add('WHERE 未完成数>0 ');
    SCMx.SQL.Add('  AND 产品条码='+ADDYH(CPTM));
    SCMx.SQL.Add('  AND 订单号='+ADDYH(DDH));
    SCMx.SQL.Add('Order By 下单日期 ASC ');
    SCMx.Open;
    SCMx.First;
    while not SCMx.Eof do Begin
      SID:=GetSS(SCMx,'ID');
      WWCS:=GetFF(SCMx,'未完成数');
      if KHxSL>=WWCS then begin
        ThisHxSL := WWCS;
      end else begin
        ThisHxSL := KHxSL;
      end;
      ZHxSL:=ZHxSL+ThisHxSL; //累计
      KHxSL := KHxSL - ThisHxSL;   //逐步减少
      NewRKSL:=GetFF(SCMx,'入库数量') + ThisHxSL;
      DSQL.Add(Format('UPDATE 生产传递单明细 SET 入库数量=%f WHERE ID=%S;',[NewRKSL,sID]));
      if KHxSL<=0 then Break;
      SCMx.Next;
    End;
    if DSQL.Count>0 then begin
      if MsgPnl<>nil then begin
        MsgPnl.ShowPnlCenter(Format('正在更新共 %d 行生产明细数据,订单:%s,条码:%s.',[SCMx.RecordCount,DDH,CPTM]));
      end;
      RunSQL(DSQL);   //更新核销的入库数量
    end;
    SCMx.Close;
    Result := ZHxSL;
  finally
    SCMx.Free;
  end;
end;

function ScRkHxAll(MsgPnl:TAutoPanel):Integer;  //全部入库单-生产入库核销
var
  RKMx:TADOQuery;
begin
  RKMx:=CreateAdoQ();
  try
    MsgPnl.ShowPnlCenter('正在重置生产传递单明细的入库数量为零...');
    DSQL.Clear;
    DSQL.Add('UPDATE 生产传递单明细 SET 入库数量=0 WHERE ISNULL(入库数量,0)<>0 ;');
    DSQL.Add('UPDATE 仓库_成品入库单明细 SET 核销生产数量=0 WHERE ISNULL(核销生产数量,0)<>0 ;');
    RunSQL(DSQL);
    MsgPnl.ShowPnlCenter('正在打开仓库_成品入库单明细数据...');
    RKMx.SQL.Text := 'SELECT RKUUID,入库单号,序号,订单号,产品条码,结算数量,核销生产数量,ID FROM 仓库_成品入库单明细 ';
    RKMx.SQL.Add('WHERE 产品条码>SPACE(0) ');
    RKMx.SQL.Add('ORDER BY 产品条码,订单号,ID ');
    RKMx.Open;
    Result := RKMx.RecordCount;
    RKMx.First;
    ScRkHxOne(RKMx,MsgPnl);   //入库单-生产入库核销
    RKMx.Close;
  finally
    MsgPnl.HidePnl;
    RKMx.Free;
  end;
end;

end.
