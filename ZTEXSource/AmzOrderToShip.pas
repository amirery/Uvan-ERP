unit AmzOrderToShip;

interface

uses
  SysUtils, Classes, DB, ADODB, XLSReadWriteII5, XLSSheetData5, Variants,
  AutoPnl, XLSRange5,XLSMergedCells5,Math, DateUtils;

procedure AmzOrderToPlan(FacDate:TDateTime;BatchArrNos:string;MsgPnl:TAutoPanel); //排单
procedure AmzOrderToAmzPlanEx(cdsOrder, cdsPlan, cdsOut: TAdoQuery;MsgPnl:TAutoPanel);

implementation

uses Sv_Data,MyPublic,Values;

procedure DelOldShipPlanMx(BatchArrNos:string;MsgPnl:TAutoPanel);  //删除当前批次号已排单的记录
var
  QDel:TADOQuery;
Begin
  QDel:=CreateAdoQ();
  try
    QDel.SQL.Add('DELETE FROM AmzShipMx ');
    QDel.SQL.Add('WHERE Shipuuid IN ');
    QDel.SQL.Add('(SELECT Shipuuid FROM AmzShip ');
    QDel.SQL.Add(Format(' WHERE 发货批次 in %s)',[BatchArrNos]));
    try
      MsgPnl.ShowPnlCenter('删除当前批次号已排单的记录');
      QDel.ExecSQL;
      MsgPnl.ShowPnlCenter('Ok,删除当前批次号已排单的记录完成.');
    except on E: Exception do
      MessageError('删除当前批次号失败:'+E.Message);
    end;
  finally
    QDel.Free;
  end;
End;

procedure AmzOrderToPlan(FacDate:TDateTime;BatchArrNos:string;MsgPnl:TAutoPanel); //排单
var
  cdsOrder,cdsPlan,cdsOut:TAdoQuery;
begin
  DelOldShipPlanMx(BatchArrNos,MsgPnl);  //删除当前批次号已排单的记录
  cdsOrder:=CreateAdoQ();
  cdsPlan :=CreateAdoQ(ltOptimistic);
  cdsOut  :=CreateAdoQ(ltOptimistic);
  try
    cdsOrder.SQL.Add('SELECT * FROM AMZOrderView ');
    cdsOrder.SQL.Add('WHERE CONVERT(VARCHAR(8),工厂交期,112)<='+AddYH(FacDate));
    cdsOrder.SQL.Add('  AND ISNULL(剩余数量,0)>0 ');
    cdsOrder.SQL.Add('ORDER BY FNSKU,订单号 ');
    cdsPlan.SQL.Add('SELECT * FROM AmzShip ');
    cdsPlan.SQL.Add('WHERE 发货批次 in '+BatchArrNos);
    cdsPlan.SQL.Add(' AND ISNULL(FNSKU,SPACE(0))>SPACE(0) ');
    cdsPlan.SQL.Add('ORDER BY 发货批次,行号,FNSKU ');
    cdsOut.SQL.add('SELECT * FROM AmzShipMx WHERE 1=0');
    try
      cdsOrder.Open;
      cdsPlan.Open;
      cdsOut.Open;

      AmzOrderToAmzPlanEx(cdsOrder,cdsPlan,cdsOut,MsgPnl);  //自动排单

      if cdsPlan.State in [dsInsert,dsEdit] then cdsPlan.Post;
      if cdsOut.State in [dsInsert,dsEdit] then cdsOut.Post;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    cdsOrder.Free;
    cdsPlan.Free;
    cdsOut.Free;
  end;
end;

procedure AmzOrderToAmzPlanEx(cdsOrder, cdsPlan, cdsOut: TAdoQuery;MsgPnl:TAutoPanel);
var
  i: Integer;
  orderList: array of record
    OrderNo: string;
    DeliveryDate: TDateTime;
    FNSKU: string;
    RemainQty: Integer;
  end;
  planQty,OutQty, assignQty, shortageQty: Integer;
  detailStr,sMc: string;
begin
  // 将订单数据加载到内存数组
  SetLength(orderList, cdsOrder.RecordCount);
  cdsOrder.First;
  i := 0;
  while not cdsOrder.Eof do
  begin
    orderList[i].OrderNo := cdsOrder.FieldByName('订单号').AsString;
    orderList[i].DeliveryDate := cdsOrder.FieldByName('工厂交期').AsDateTime;
    orderList[i].FNSKU := cdsOrder.FieldByName('FNSKU').AsString;
    orderList[i].RemainQty := cdsOrder.FieldByName('剩余数量').AsInteger;
    Inc(i);
    MsgPnl.ShowPnlCenter(Format('正在加载销售合同的数据 %d/%d.',[i,cdsOrder.RecordCount]));
    cdsOrder.Next;
  end;

  // 遍历出货计划
  cdsPlan.First;
  while not cdsPlan.Eof do begin
    OutQty:=0;  //预置"已匹配数量"为0
    planQty := cdsPlan.FieldByName('出货数量').AsInteger;
    shortageQty := planQty;
    detailStr := '';
    sMc:=GetSS(cdsPlan,'品名');

    MsgPnl.ShowPnlCenter(Format('正在排单,%s,出货数量:%d',[sMc,planQty]));

    // 查找匹配的订单进行分配
    for i := 0 to High(orderList) do
    begin
      if (orderList[i].FNSKU = cdsPlan.FieldByName('FNSKU').AsString) and
         (orderList[i].DeliveryDate <= cdsPlan.FieldByName('出货日期').AsDateTime) and
         (orderList[i].RemainQty > 0) then
      begin
        assignQty := Min(orderList[i].RemainQty, shortageQty);
        
        if assignQty > 0 then begin
          OutQty:=OutQty+assignQty;    //已匹配数量
          // 更新订单剩余数量
          orderList[i].RemainQty := orderList[i].RemainQty - assignQty;
          shortageQty := shortageQty - assignQty;
          
          // 添加到详情字符串
          if detailStr <> '' then
            detailStr := detailStr + ';';
          detailStr := detailStr + orderList[i].OrderNo + ':' + IntToStr(assignQty);
          
          // 添加到输出数据集
          cdsOut.Append;
          SampleData(cdsOut,'Shipuuid',cdsPlan,'Shipuuid');
          SampleData(cdsOut,'单箱数量',cdsPlan,'单箱数量');
          SampleData(cdsOut,'订单号',orderList[i].OrderNo);
          SampleData(cdsOut,'FNSKU',orderList[i].FNSKU);
          SampleData(cdsOut,'出货数量',assignQty,0);
          SampleData(cdsOut,'箱数','出货数量','单箱数量',0,'/');
          cdsOut.Post;
          if shortageQty = 0 then  Break; // 计划数量已完全分配
        end;
      end;
    end;
    
    // 更新计划记录
    SampleData(cdsPlan,'已匹配数量',OutQty);
    SampleData(cdsPlan,'出货详情',detailStr);
    SampleData(cdsPlan,'匹配完成',shortageQty=0);
    if shortageQty > 0 then begin
      SampleData(cdsPlan,'备注','缺货:' + IntToStr(shortageQty));
      MsgPnl.ShowPnlCenter(Format('缺货:%s,缺货数量:%d',[sMc,shortageQty]));
    end else begin
      if Pos('缺货:',GetSS(cdsPlan,'备注'))>0 then begin
        SampleData(cdsPlan,'备注','');
      end;
    end;
    SampleData(cdsPlan,'剩余数量','出货数量','已匹配数量',0,'-');
    if cdsPlan.State in [dsInsert,dsEdit] then cdsPlan.Post;
    cdsPlan.Next;
  end;
  
  // 更新数据库中的订单剩余数量（如果需要）
  // 这里可以根据需要将修改后的orderList写回数据库
  MsgPnl.ShowPnlCenter('恭喜,恭喜,排单已完成.',1500);

  cdsPlan.First;
  cdsOut.First;
end;

end.
