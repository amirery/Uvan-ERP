unit Import_YMXddHT;       //导入亚马逊订单合同

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Math, DB, ADODB, XLSSheetData5, XLSReadWriteII5;

procedure ImportYMXddHT(cdsDtl:TDataSet;sFile:string);  //导入亚马逊订单合同

var
  XLSRW: TXLSReadWriteII5;

implementation

uses Sv_Data,MyPublic,Values;

function GetHeadRowInfo(var CapList:TStringList;out HeadRow,TXMCol:Integer):Boolean;   //获取表格内容的标题行
var
  Row,Col:Integer;
  sTxt:string;
begin
  if Assigned(CapList)=False then CapList:=TStringList.Create;
  HeadRow:=-1;
  TXMCol:=-1;
  for Row:=0 to XLSRW[0].LastRow do begin
    for Col:=0 to XLSRW[0].LastCol do begin
      sTxt:=XLSRW[0].AsString[Col,Row];
      if sTxt='' then Continue;
      if MyPos(sTxt,'条形码;产品条码',';')>0 then begin   //找到标题行的位置了
        HeadRow:=Row;
        TXMCol:=Col;
        Break;
      end;
    end;
    if HeadRow<>-1 then Break;
  end;
  if HeadRow<>-1 then begin
    CapList.Clear;
    for Col:=0 to XLSRW[0].LastCol do begin
      sTxt:=XLSRW[0].AsString[Col,HeadRow];
      CapList.Add(sTxt);
    end;
  end;
  Result:=HeadRow<>-1;
end;

procedure ImportYMXddHT(cdsDtl:TDataSet;sFile:string);  //导入亚马逊订单合同
var
  CapList:TStringList;
  HeadRow,TXMCol,Row,Col,okCnt:Integer;
  Txm,sTxt,sFld:string;
begin
  XLSRW:=TXLSReadWriteII5.Create(Application);
  try
    XLSRW.Filename:=sFile;
    XLSRW.Read;
    if GetHeadRowInfo(CapList,HeadRow,TXMCol)=False then begin   //获取表格内容的标题行
      raise Exception.Create('工作表中获取表格内容的标题行失败,未发现"条形码"!');
    end;
    okCnt:=0;
    for Row:=HeadRow+1 to XLSRW[0].LastRow do begin
      Txm:=Trim(XLSRW[0].AsString[TXMCol,Row]);
      if Txm='' then Continue;
      if cdsDtl.Locate('产品条码',Txm,[loCaseInsensitive])=False then begin
        MessageError(Format('数据异常!单据明细数据未发现产品条码[%s].',[Txm]));
        Continue;
      end;
      inc(okCnt);
      for Col:=0 to XLSRW[0].LastCol do begin
        sTxt:=XLSRW[0].AsString[Col,Row];
        if sTxt='' then Continue;
        sFld:=CapList.Strings[Col];
        if sFld='' then Continue;
        if MyPos(sFld,'ID,SKU,生产传递单号,序号',',')>0 then Continue;
        
        SampleData(cdsDtl,sFld,sTxt);
        if (sFld='面布颜色') and (CapList.IndexOf('颜色')=-1) then begin
          SampleData(cdsDtl, '颜色', sTxt);   //如果没有"颜色"列的话,"颜色"默认使用"面布颜色"
        end;
      end;
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    end;
    if okCnt>0 then begin
      MessageConfirmation(Format('恭喜,共导入了 %d 行数据!',[okCnt]));
    end else begin
      MessageWarning('温馨警告:并没有成功导入任何数据,请检查原因.');
    end;
  finally
    XLSRW.Free;
  end;
end;

end.
