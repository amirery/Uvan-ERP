unit CTD_Progress;   //传递单各种进度处理

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ExtCtrls, StdCtrls, Buttons,AutoPnl, TypePublic;

procedure UpdateCtdMLJHProgress(JHH:string);  // 更新传递单中面料计划的进度
procedure UpdateCtdFLJHProgress(JHH:string);  // 更新传递单中辅料计划的进度
procedure UpdateCtdMLRKProgress(RKH:string);  // 更新传递单中面料入库的进度
procedure UpdateCtdFLRKProgress(RKH:string);  // 更新传递单中辅料入库的进度
procedure UpdateCtdMLCKProgress(CKH:string);  // 更新传递单中面料出库的进度
procedure UpdateCtdFLCKProgress(CKH:string);  // 更新传递单中辅料出库的进度
procedure UpdateCtdCPRKProgress(RKH:string);  // 更新传递单中成品入库的进度
procedure UpdateCtdCPCKProgress(CKH:string);  // 更新传递单中成品出库的进度
procedure UpdateCtdDCJHProgress(JHH:string);  // 更新传递单中订仓计划的进度

procedure UpdateMLJHRKProgress(RKH:string);  // 更新面料计划中面料入库的进度


//7.13 杨，陶  完成进度
//面料进度，辅料进度    根据面辅料计划根据完成情况自动反馈，进度改成计划。
//面料入库，按订单的面料计划进仓数（正负5%）判断是已完成。
//辅料入库，按订单的辅料计划进仓数（正负5%）判断是已完成。
//面料出库，出仓数小于等于进仓数（正负5%）
//辅料出库，出库数=入库数
//裁剪工序：填制报表时，人为反馈该订单是否已完成该工序。
//缝制工序：填制报表时，人为反馈该订单是否已完成该工序。
//包装工序：填制报表时，人为反馈该订单是否已完成该工序。
//成品完成情况：根据订单数的（正负5%）来判断。
//出货情况：根据订单数的（正负5%）来判断。


implementation

uses
  Sv_Data, MyPublic, Values;

procedure UpdateCtdMLJHProgress(JHH:string);  // 更新传递单中面料计划的进度
var
  List0:TStrings;
  DDHs,DDH,MLJD:string;
  Idx:Integer;
begin
  FreshComboBox(DList,'面料计划明细VIEW','订单号','计划号='+addYH(JHH));
  if DList.Count=0 then Exit;
  List0:=TStringList.Create;
  try
    DDHs:=ListToArrayString(DList);
    FreshComboBox(List0,'面料计划明细VIEW','订单号','ISNULL(完成,0)=0 and 订单号 in '+DDHs);
    DSQL.Clear;
    for Idx := 0 to DList.Count - 1 do begin
      MLJD:='已完成 '+FormatDatetime('mm-dd',Date);
      DDH:=Trim(DList.Strings[Idx]);
      if DDH='' then Continue;
      if List0.IndexOf(DDH)<>-1 then begin
        MLJD:='计划中';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 面料计划='+addYH(MLJD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    List0.Free;
  end;
end;

procedure UpdateCtdFLJHProgress(JHH:string);  // 更新传递单中辅料计划的进度
var
  List0:TStrings;
  DDHs,DDH,FLJD:string;
  Idx:Integer;
begin
  FreshComboBox(DList,'辅料计划明细VIEW','订单号','计划号='+addYH(JHH));
  if DList.Count=0 then Exit;
  List0:=TStringList.Create;
  try
    DDHs:=ListToArrayString(DList);
    FreshComboBox(List0,'辅料计划明细VIEW','订单号','ISNULL(完成,0)=0 and 订单号 in '+DDHs);
    DSQL.Clear;
    for Idx := 0 to DList.Count - 1 do begin
      FLJD:='已完成 '+FormatDatetime('mm-dd',Date);
      DDH:=Trim(DList.Strings[Idx]);
      if DDH='' then Continue;
      if List0.IndexOf(DDH)<>-1 then begin
        FLJD:='计划中';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 辅料计划='+addYH(FLJD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    List0.Free;
  end;
end;

procedure UpdateCtdMLRKProgress(RKH:string);  // 更新传递单中面料入库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  Jhs,JhsB,Rks:Double;
begin
  FreshComboBox(DList,'入库单明细','订单号','入库单号='+addYH(RKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''计划'' as 类型,订单号,SUM(CASE WHEN 产品数量>0 THEN 产品数量 ELSE ISNULL(计划用量,0) END) as 数量 FROM 面料计划明细 ');
      Qry.SQL.Add('WHERE 订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY 订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''入库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 入库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 入库单 HD ON HD.入库单号=MX.入库单号');
      Qry.SQL.Add('WHERE HD.产品类型=''面料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH) );
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='计划' then begin
          Jhs:=GetFF(Qry,'数量');   //计划数
        end else
        if LX='入库' then begin
          Rks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      JhsB:=Jhs*95/100;           //面料入库，按订单的面料计划进仓数（正负5%）判断是已完成。
      if Rks>=JhsB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else begin
        JD:='进行中';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 面料入库='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;


procedure UpdateMLJHRKProgress(RKH:string);  // 更新面料计划中面料入库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  Jhs,JhsB,Rks:Double;
begin
  FreshComboBox(DList,'入库单明细','订单号','入库单号='+addYH(RKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''计划'' as 类型,订单号,SUM(CASE WHEN 产品数量>0 THEN 产品数量 ELSE ISNULL(计划用量,0) END) as 数量 FROM 面料计划明细 ');
      Qry.SQL.Add('WHERE 订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY 订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''入库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 入库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 入库单 HD ON HD.入库单号=MX.入库单号');
      Qry.SQL.Add('WHERE HD.产品类型=''面料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH) );
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='计划' then begin
          Jhs:=GetFF(Qry,'数量');   //计划数
        end else
        if LX='入库' then begin
          Rks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      JhsB:=Jhs*95/100;           //面料入库，按订单的面料计划进仓数（正负5%）判断是已完成。
      if Rks>=JhsB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else begin
        JD:='进行中';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 面料入库='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;


procedure UpdateCtdFLRKProgress(RKH:string);  // 更新传递单中辅料入库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  Jhs,JhsB,Rks:Double;
begin
  FreshComboBox(DList,'入库单明细','订单号','入库单号='+addYH(RKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''计划'' as 类型,订单号,SUM(ISNULL(下单总数量,0)) as 数量 FROM 辅料计划明细 ');
      Qry.SQL.Add('WHERE 订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY 订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''入库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 入库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 入库单 HD ON HD.入库单号=MX.入库单号');
      Qry.SQL.Add('WHERE HD.产品类型=''辅料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH) );
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='计划' then begin
          Jhs:=GetFF(Qry,'数量');   //计划数
        end else
        if LX='入库' then begin
          Rks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      JhsB:=Jhs*95/100;           //按订单的辅料计划进仓数（正负5%）判断是已完成。
      if Rks>=JhsB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else begin
        JD:='进行中';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 辅料入库='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;

procedure UpdateCtdMLCKProgress(CKH:string);  // 更新传递单中面料出库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  Rks,RksB,Cks:Double;
begin
  FreshComboBox(DList,'出库单明细','订单号','出库单号='+addYH(CKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''入库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 入库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 入库单 HD ON HD.入库单号=MX.入库单号 ');
      Qry.SQL.Add('WHERE HD.产品类型=''面料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''出库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 出库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 出库单 HD ON HD.出库单号=MX.出库单号 ');
      Qry.SQL.Add('WHERE HD.产品类型=''面料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='出库' then begin
          Cks:=GetFF(Qry,'数量');   //计划数
        end else
        if LX='入库' then begin
          Rks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      RksB:=Rks*95/100;           //面进仓数（正负5%）判断是已完成。
      if Cks>=RksB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else begin
        JD:='进行中';
      end;
      if (Rks=0) and (Cks>0) then begin
        JD:='异常 入库为0';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 面料出库='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;

procedure UpdateCtdFLCKProgress(CKH:string);  // 更新传递单中辅料出库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  Rks,RksB,Cks:Double;
begin
  FreshComboBox(DList,'出库单明细','订单号','出库单号='+addYH(CKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''入库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 入库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 入库单 HD ON HD.入库单号=MX.入库单号 ');
      Qry.SQL.Add('WHERE HD.产品类型=''辅料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''出库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 出库单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 出库单 HD ON HD.出库单号=MX.出库单号 ');
      Qry.SQL.Add('WHERE HD.产品类型=''辅料'' ');
      Qry.SQL.Add('  AND MX.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='出库' then begin
          Cks:=GetFF(Qry,'数量');   //计划数
        end else
        if LX='入库' then begin
          Rks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      RksB:=Rks*95/100;           //进仓数（正负5%）判断是已完成。
      if Cks>=RksB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else begin
        JD:='进行中';
      end;
      if (Rks=0) and (Cks>0) then begin
        JD:='异常 入库为0';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 辅料出库='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;

procedure UpdateCtdCPRKProgress(RKH:string);  // 更新传递单中成品入库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  DDs,DDsB,Rks:Double;
begin
  FreshComboBox(DList,'仓库_成品入库单明细','订单号','入库单号='+addYH(RKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''订单'' as 类型,HD.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 生产传递单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 生产传递单 HD ON HD.生产传递单号=MX.生产传递单号 ');
      Qry.SQL.Add('WHERE HD.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY HD.订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''入库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 仓库_成品入库单明细 MX ');
      Qry.SQL.Add('WHERE MX.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='订单' then begin
          DDs:=GetFF(Qry,'数量');   //订单数
        end else
        if LX='入库' then begin
          Rks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      DDsB:=DDs*95/100;           //进仓数（正负5%）判断是已完成。
      if Rks>=DDsB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else
      if Rks>0 then begin
        JD:='进行中';
      end else begin
        JD:='';
      end;
      if (DDs=0) and (Rks>0) then begin
        JD:='异常 订单数为0';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 成品完成='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;

procedure UpdateCtdCPCKProgress(CKH:string);  // 更新传递单中成品出库的进度
var
  Qry:TADOQuery;
  DDH,JD,LX:string;
  Idx:Integer;
  DDs,DDsB,Cks:Double;
begin
  FreshComboBox(DList,'仓库_成品出库单明细','订单号','出库单号='+addYH(CKH));
  if DList.Count=0 then Exit;
  DSQL.Clear;
  Qry:=CreateAdoQ();
  try
    for Idx := 0 to DList.Count - 1 do begin
      DDH:=DList.Strings[Idx];
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Add('SELECT ''订单'' as 类型,HD.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 生产传递单明细 MX ');
      Qry.SQL.Add('LEFT JOIN 生产传递单 HD ON HD.生产传递单号=MX.生产传递单号 ');
      Qry.SQL.Add('WHERE HD.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY HD.订单号 ');
      Qry.SQL.Add('UNION ALL ');
      Qry.SQL.Add('SELECT ''出库'' as 类型,MX.订单号,SUM(ISNULL(MX.数量,0)) as 数量 FROM 仓库_成品出库单明细 MX ');
      Qry.SQL.Add('WHERE MX.订单号='+addYH(DDH));
      Qry.SQL.Add('GROUP BY MX.订单号 ');
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LX:=GetSS(Qry,'类型');
        if LX='订单' then begin
          DDs:=GetFF(Qry,'数量');   //订单数
        end else
        if LX='出库' then begin
          Cks:=GetFF(Qry,'数量');   //入库数
        end;
        Qry.Next;
      end;
      Qry.Close;

      DDsB:=DDs*95/100;           //进仓数（正负5%）判断是已完成。
      if Cks>=DDsB then begin
        JD:='已完成 '+FormatDatetime('mm-dd',Date);
      end else
      if Cks>0 then begin
        JD:='进行中';
      end else begin
        JD:='';
      end;
      if (DDs=0) and (Cks>0) then begin
        JD:='异常 订单数为0';
      end;
      if DSQL.Count>0 then DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单 SET 成品出货='+addYH(JD));
      DSQL.Add('WHERE 订单号='+addYH(DDH)+';');
    end;
    RunSQL(DSQL);
  finally
    Qry.Free;
  end;
end;

procedure UpdateCtdDCJHProgress(JHH:string);  // 更新传递单中订仓计划的进度
var
  DDH,JD,DCZT,YHZT,YHR,sRQ:string;
  DDHS:string;
  RQ,YRQ:TDateTime;
begin
  FreshComboBox(DList,'发货计划明细','订单号','计划号='+addYH(JHH));
  if DList.Count=0 then Exit;
  RQ:=GetFldValue('发货计划','日期','计划号='+addYH(JHH),varDate);
  JD:=FormatDateTime('"已完成 "mm-dd',RQ);
  YHZT:=GetFldValue('发货计划','验货状态','计划号='+addYH(JHH));
  if (YHZT<>'') and (YHZT<>'--') then begin
    YHR:=GetFldValue('发货计划','验货人','计划号='+addYH(JHH));
    YRQ:=GetFldValue('发货计划','验货日期','计划号='+addYH(JHH),varDate);
    sRQ:=FormatDateTime('mm-dd',YRQ);
    YHZT:=Format('%s,%s,%s',[YHZT,sRQ,YHR]);
  end;
  DDHS:=ListToArrayString(DList);
  DSQL.Clear;
  DSQL.Add('UPDATE 生产传递单 SET ');
  DSQL.Add('       订仓计划='+addYH(JD));
  DSQL.Add('      ,验货状态='+addYH(YHZT));
  DSQL.Add('WHERE 订单号 in '+DDHS);
  RunSQL(DSQL);
end;



end.
