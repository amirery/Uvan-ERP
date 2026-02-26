unit AmzLoadShip;          //引入出货计划

interface

uses
  SysUtils, Classes, DB, ADODB, XLSReadWriteII5, XLSSheetData5, Variants,
  AutoPnl, XLSRange5,XLSMergedCells5;

var
  ShipFldList:TStrings;
  ShipAllCnt,ShipNewCnt:Integer;


procedure LoadFiletoAmzShip(sFileName,SelSheets: string;ShipDate:TDateTime;Qship:TADOQuery;MsgPnl: TAutoPanel);
procedure LoadSheetToAmzShip(Sheet:TXLSWorksheet;Qship:TADOQuery;BatchNo:string;ShipDate:TDateTime;MsgPnl:TAutoPanel);  //导入工作表

implementation

uses Sv_Data, MyPublic, Values;

const KeyFldName:string='SKU';

function GetCellValue(Sheet: TXLSWorksheet; Row, Col: Integer): string;
var
  i: Integer;
  MergedCell: TXLSMergedCell;
begin
  Result := '';
  
  if not Assigned(Sheet) then
    Exit;
    
  try
    // 检查合并单元格
    for i := 0 to Sheet.MergedCells.Count - 1 do
    begin
      MergedCell := Sheet.MergedCells[i];
      
      // 尝试不同的属性名组合
      if (Row >= MergedCell.Row1) and (Row <= MergedCell.Row2) and
         (Col >= MergedCell.Col1) and (Col <= MergedCell.Col2) then
      begin
        Result := Sheet.AsString[MergedCell.Col1,MergedCell.Row1];
        Exit;
      end;
    end;
    
    // 读取普通单元格
    Result := Sheet.AsString[Col,Row];
  except
    Result := '';
  end;
end;

procedure GetShipFldList(Sheet:TXLSWorksheet;out HeadRow,KeyCol:Integer;MsgPnl: TAutoPanel);  //获取标题字段列表
var
  Row,Col:Integer;
  sTxt:string;
begin
  HeadRow:=-1; KeyCol:=-1;
  for Row:=0 to Sheet.LastRow do begin
    for Col:= 0 to Sheet.LastCol do begin
      sTxt:=Trim(Sheet.AsString[Col,Row]);
      if sTxt='' then Continue;
      if (sTxt=KeyFldName) or (sTxt='SKU名称') or (sTxt='SKU') then begin
        KeyCol:=Col;    //找到了主键列
      end;
      if MyPos(sTxt,KeyFldName+',SKU名称,SKU,品名')>0 then Begin
        HeadRow:=Row;
        if KeyCol<>-1 then Break;
      End;
    end;
    if HeadRow<>-1 then Break;
  end;
  if HeadRow=-1 then begin
    MsgPnl.ShowPnlCenter(Format('工作表"%s"中没有找到标题行,请检查数据.',[Sheet.Name]),2000);
    Exit;
  end;
  if KeyCol=-1 then begin
    MsgPnl.ShowPnlCenter(Format('工作表"%s"中没有找到主键列"%s",请检查数据.',[Sheet.Name,KeyFldName]),2000);
    Exit;
  end;
  ShipFldList.Clear;
  for Col:= 0 to Sheet.LastCol do begin
    sTxt:=Trim(Sheet.AsString[Col,HeadRow]);
    if sTxt='' then Break;
    if sTxt='商品编码FNSKU' then sTxt:='FNSKU';
    if sTxt='SKU名称' then sTxt:='SKU';
    if sTxt='出货人' then sTxt:='发货人';
    ShipFldList.Add(sTxt);
  end;
end;

function GetShipBatchNo(ShipDate:TDateTime):string;  //获取发货批次号
var
  BatchNo,sDate:string;
  Idx:Integer;
begin
  Result:='!@#无效批次号';
  sDate:=FormatDateTime('yyyymmdd',ShipDate);
  BatchNo:=sDate;
  if FldValueExist('AmzShip','发货批次',BatchNo)=False then begin
    Result:=BatchNo;
    Exit;
  end;
  for Idx:= 2 to 999 do begin
    BatchNo:=Format('%s-%d',[sDate,Idx]);
    if FldValueExist('AmzShip','发货批次',BatchNo)=False then begin
      Result:=BatchNo;
      Break;
    end;
  end;
end;

procedure LoadFiletoAmzShip(sFileName,SelSheets: string;ShipDate:TDateTime;Qship:TADOQuery;MsgPnl: TAutoPanel);
var
  XLS: TXLSReadWriteII5;
  Sheet:TXLSWorksheet;
  sht:Integer;
  BatchNo:string;
begin
  BatchNo:=GetShipBatchNo(ShipDate);  //获取发货批次号
  SetStrToList(SelSheets,FList,',');
  ShipAllCnt:=0;
  ShipNewCnt:=0;
  XLS := TXLSReadWriteII5.Create(nil);
  try
    try
      if Qship.Active=False then Qship.Open;
      XLS.Filename := sFileName;
      XLS.Read;
      if XLS.Count = 0 then
        raise Exception.Create('Excel文件中没有工作表');
      XLS.CalcDimensions;
      for sht:=0 to XLS.Count-1 do begin
        if FList.IndexOf(IntToStr(sht))=-1 then Continue;
        Sheet:=XLS[sht];
        MsgPnl.ShowPnlCenter(Format('正在导入工作表"%s"',[Sheet.Name]));
        LoadSheetToAmzShip(Sheet,Qship,BatchNo,ShipDate,MsgPnl);  //导入工作表
      end;
      if Qship.State in [dsInsert,dsEdit] then Qship.Post;
      if Qship.LockType=ltBatchOptimistic then begin
        SaveDataSet(Qship);
        Qship.Tag:=0;  //此标识判断是否需要保存,0已保存,1需保存
      end;
      MsgPnl.ShowPnlCenter(Format('恭喜,恭喜,导入完成.行数:%d,(新:%d).',[ShipAllCnt,ShipNewCnt]),1500);
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    XLS.Free;
    MsgPnl.Hide;
  end;
end;

procedure LoadSheetToAmzShip(Sheet:TXLSWorksheet;Qship:TADOQuery;BatchNo:string;ShipDate:TDateTime;MsgPnl:TAutoPanel);  //导入工作表
var
  HeadRow,KeyCol,Row,Col:Integer;
  sKey,sTxt,sFld,FNSKU,SKU:string;
  TFld:TField;
begin
  GetShipFldList(Sheet,HeadRow,KeyCol,MsgPnl);  //获取标题字段列表
  if HeadRow=-1 then Exit;
  if KeyCol=-1 then Exit;
  MsgPnl.ShowProgressBar(0,Sheet.LastRow);
  for Row:=HeadRow+1 to Sheet.LastRow do begin
    sKey:=Trim(Sheet.AsString[KeyCol,Row]);
    MsgPnl.ShowProgressBar(Row);
    if sKey='' then Continue;  //如果主键列为空,跳过
    inc(ShipAllCnt);
    inc(ShipNewCnt);
    Qship.Append;
    SampleData(Qship,KeyFldName,sKey);
    SampleData(Qship,'Shipuuid',GetUUID);  
    SampleData(Qship,'发货批次',BatchNo);
    SampleData(Qship,'行号',Row);
    SampleData(Qship,'出货日期',ShipDate,True);

    SampleData(Qship,'SHEET名称',Sheet.Name);
    SampleData(Qship,'更新时间',Now,True);
    SampleData(Qship,'新建时间',Now,True);
    SampleData(Qship,'更新人',PuserName);
    SampleData(Qship,'新建人',PuserName);

    for Col:=0 to Sheet.LastCol do begin
      if Col>=ShipFldList.Count then Continue;  //超出字段列范围
      sFld:=ShipFldList.Strings[Col];
      sTxt:=GetCellValue(Sheet,Row,Col);   //Sheet.AsString[Col,Row];
      MsgPnl.ShowPnlCenter(Format('正在导入,[%s]%s:%s',[Sheet.Name,sFld,sTxt]));
      TFld:=Qship.FindField(sFld);
      if TFld=nil then begin
        MsgPnl.ShowPnlCenter(Format('数据集未发现字段"%s"',[sFld]));
        Continue;
      end;
      case TFld.DataType of
        ftInteger:SampleData(Qship,sFld,StrToIntDef(sTxt,0));
        ftFloat,ftCurrency,ftBCD:SampleData(Qship,sFld,StrToFloatDef(sTxt,0));
        ftDate,ftDateTime:
          begin
            if sTxt>'' then begin
              try
                SampleData(Qship,sFld,StrToDate(sTxt),True);
              except on E: Exception do
              end;
            end;
          end;
        else begin
          try
            SampleData(Qship,sFld,sTxt);
          except on E: Exception do
          end;
        end;
      end;
    end;
    //自动更新FNSKU
    FNSKU:=GetSS(Qship,'FNSKU');
    if FNSKU='' then begin
      SKU:=GetSS(Qship,'SKU');
      FNSKU:=GetFldValue('AmzSKU','FNSKU','SKU='+addYH(SKU));
      SampleData(Qship,'FNSKU',FNSKU);
    end;
    if Qship.State in [dsInsert,dsEdit] then Qship.Post;
  end;
end;

initialization;
  ShipFldList:=TStringList.Create;

finalization
  FreeAndNil(ShipFldList);

end.
