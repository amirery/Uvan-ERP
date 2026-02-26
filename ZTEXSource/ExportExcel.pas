unit ExportExcel;

interface

uses Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     Dialogs, DB, ADODB, XLSReadWriteII5;


procedure ExportToXLS(dSet:TDataSet;sFile:string);   //将数据集导出至EXCEL

implementation

procedure ExportToXLS(dSet:TDataSet;sFile:string);   //将数据集导出至EXCEL
var
  XlsRW1: TXLSReadWriteII5;
  Row,Col:Integer;
  Fld,Value:string;
begin
  XlsRW1 := TXLSReadWriteII5.Create(Application.MainForm);
  try
    XlsRW1.Filename := sFile;
    Row:=0;
    for Col := 0 to dSet.FieldCount - 1 do begin
      Fld := dSet.Fields[Col].FieldName;
      XlsRW1[0].AsString[Col,Row] := Fld;
    end;
    Inc(Row);
    dSet.First;
    while not dSet.Eof do begin
      for Col := 0 to dSet.FieldCount - 1 do begin
        case dSet.Fields[Col].DataType of
          ftDate,ftDateTime,ftTime :
            XlsRW1[0].AsDateTime[Col,Row] := dSet.Fields[Col].AsDateTime;
          ftFloat,ftInteger,ftAutoInc,ftBCD:
            XlsRW1[0].AsFloat[Col,Row] := dSet.Fields[Col].AsFloat;
          else
            XlsRW1[0].AsString[Col,Row] := dSet.Fields[Col].AsString;
        end;
      end;
      Inc(Row);
      dSet.Next;
    end;
    XlsRW1.Write;
    ShowMessage('已另存为：'+sFile);
  finally
    XlsRW1.Free;
  end;
end;

end.
