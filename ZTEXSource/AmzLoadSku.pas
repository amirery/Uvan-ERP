unit AmzLoadSku;

interface

uses
  SysUtils, Classes, DB, ADODB, XLSReadWriteII5, XLSSheetData5, Variants,
  AutoPnl, XLSRange5,XLSMergedCells5;

var
  SkuFldList:TStrings;
  ImAllCnt,ImNewCnt:Integer;


procedure LoadFiletoAmzSKU(sFileName: string;Qsku:TADOQuery;MsgPnl: TAutoPanel);
procedure LoadSheetToAmzSKU(Sheet:TXLSWorksheet;Qsku:TADOQuery;MsgPnl:TAutoPanel);  //导入工作表

implementation

uses Sv_Data, MyPublic, Values;

const KeyFldName:string='FNSKU';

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

procedure GetSkuFldList(Sheet:TXLSWorksheet;out HeadRow,KeyCol:Integer;MsgPnl: TAutoPanel);  //获取标题字段列表
var
  Row,Col:Integer;
  sTxt:string;
begin
  HeadRow:=-1; KeyCol:=-1;
  for Row:=0 to Sheet.LastRow do begin
    for Col:= 0 to Sheet.LastCol do begin
      sTxt:=Trim(Sheet.AsString[Col,Row]);
      if sTxt='' then Continue;
      if (sTxt=KeyFldName) or (sTxt='商品编码FNSKU') or (sTxt='FNSKU') then begin
        KeyCol:=Col;    //找到了主键列
      end;
      if MyPos(sTxt,KeyFldName+',商品编码FNSKU,SKU,产品中文名称')>0 then Begin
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
  SkuFldList.Clear;
  for Col:= 0 to Sheet.LastCol do begin
    sTxt:=Trim(Sheet.AsString[Col,HeadRow]);
    if sTxt='' then Break;
    if sTxt='商品编码FNSKU' then sTxt:='FNSKU';
    if sTxt='SKU名称' then sTxt:='SKU';
    SkuFldList.Add(sTxt);
  end;
end;

procedure LoadFiletoAmzSKU(sFileName: string;Qsku:TADOQuery;MsgPnl: TAutoPanel);
var
  XLS: TXLSReadWriteII5;
  Sheet:TXLSWorksheet;
  sht:Integer;
begin
  ImAllCnt:=0;
  ImNewCnt:=0;
  XLS := TXLSReadWriteII5.Create(nil);
  try
    try
      if Qsku.Active=False then Qsku.Open;
      XLS.Filename := sFileName;
      XLS.Read;
      if XLS.Count = 0 then
        raise Exception.Create('Excel文件中没有工作表');
      XLS.CalcDimensions;
      for sht:=0 to XLS.Count-1 do begin
        Sheet:=XLS[sht];
        MsgPnl.ShowPnlCenter(Format('正在导入工作表"%s"',[Sheet.Name]));
        LoadSheetToAmzSKU(Sheet,Qsku,MsgPnl);  //导入工作表
      end;
      if Qsku.State in [dsInsert,dsEdit] then Qsku.Post;
      if Qsku.LockType=ltBatchOptimistic then begin
        SaveDataSet(Qsku);
        Qsku.Tag:=0;  //此标识判断是否需要保存,0已保存,1需保存
      end;
      MsgPnl.ShowPnlCenter(Format('恭喜,恭喜,导入完成.行数:%d,(新:%d).',[imAllCnt,imNewCnt]),1500);
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    XLS.Free;
    MsgPnl.Hide;
  end;
end;

procedure LoadSheetToAmzSKU(Sheet:TXLSWorksheet;Qsku:TADOQuery;MsgPnl:TAutoPanel);  //导入工作表
var
  HeadRow,KeyCol,Row,Col:Integer;
  sKey,sTxt,sFld:string;
  TFld:TField;
begin
  GetSkuFldList(Sheet,HeadRow,KeyCol,MsgPnl);  //获取标题字段列表
  if HeadRow=-1 then Exit;
  if KeyCol=-1 then Exit;
  MsgPnl.ShowProgressBar(0,Sheet.LastRow);
  for Row:=HeadRow+1 to Sheet.LastRow do begin
    sKey:=Trim(Sheet.AsString[KeyCol,Row]);
    MsgPnl.ShowProgressBar(Row);
    if sKey='' then Continue;  //如果主键列为空,跳过
    inc(imAllCnt);
    if Qsku.Locate(KeyFldName,sKey,[loCaseInsensitive])=False then begin
      inc(ImNewCnt);
      Qsku.Append;
      SampleData(Qsku,KeyFldName,sKey);
      SampleData(Qsku,'SHEET名称',Sheet.Name);
      SampleData(Qsku,'更新时间',Now,True);
      SampleData(Qsku,'新建时间',Now,True);
      SampleData(Qsku,'更新人',PuserName);
      SampleData(Qsku,'新建人',PuserName);
    end;
    for Col:=0 to Sheet.LastCol do begin
      if Col>=SkuFldList.Count then Continue;  //超出字段列范围
      sFld:=SkuFldList.Strings[Col];
      sTxt:=GetCellValue(Sheet,Row,Col);   //Sheet.AsString[Col,Row];
      MsgPnl.ShowPnlCenter(Format('正在导入,[%s]%s:%s',[Sheet.Name,sFld,sTxt]));
      TFld:=Qsku.FindField(sFld);
      if TFld=nil then begin
        MsgPnl.ShowPnlCenter(Format('数据集未发现字段"%s"',[sFld]));
        Continue;
      end;
      case TFld.DataType of
        ftInteger:SampleData(Qsku,sFld,StrToIntDef(sTxt,0));
        ftFloat,ftCurrency,ftBCD:SampleData(Qsku,sFld,StrToFloatDef(sTxt,0));
        ftDate,ftDateTime:
          begin
            if sTxt>'' then begin
              try
                SampleData(Qsku,sFld,StrToDate(sTxt),True);
              except on E: Exception do
              end;
            end;
          end;
        else begin
          try
            SampleData(Qsku,sFld,sTxt);
          except on E: Exception do
          end;
        end;
      end;
    end;
  end;
end;

initialization;
  SkuFldList:=TStringList.Create;

finalization
  FreeAndNil(SkuFldList);

end.
