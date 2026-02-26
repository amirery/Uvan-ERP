unit YwChd_ImportXls;      //业务出货单引入EXCEL

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, AutoPnl;

Var
  CHFldList: TStrings;  //字段列表
  CHCapList: TStrings;  //字段标题列表

  CHXLS: TXLSReadWriteII5;
  CHHeadRow: Integer = 0;   //默认标题行位于工作表的第1行
  CHMcCol: Integer = -1;     //产品名称所对应的列

Function LoadYWChdFromExcel(DtlMx:TADOQuery;sBatch,xlsFile:String;MsgPnl:TAutoPanel):Boolean;     //从Excel导入业务出货单

implementation

uses Sv_Data,MyPublic,Values;

procedure GetCHHeadRow;  //根据标题数据的特征，获取标题行的位置
var
  Row,Col:Integer;
  sTxt,sFld:string;
begin
  CHHeadRow:=-1;
  for Row := 0 to CHXLS[0].LastRow do begin
    for Col := 0 to CHXLS[0].LastCol do begin
      sTxt:=Trim(CHXLS[0].AsString[Col, Row]);
      sTxt:=StringReplace(sTxt,'*','',[rfReplaceAll]);
      if SameText('产品名称',sTxt) OR SameText('DESCRIPTION',sTxt) then begin
        CHHeadRow:=Row;
        CHMcCol:=Col;
        Break;
      end;
      if CHHeadRow<>-1 then Break;
    end;
    if CHHeadRow<>-1 then Break;
  end;
  if CHHeadRow=-1 then begin
    MessageError(Format('Excel内容格式错误，"%s"未发现"产品名称"单元格,无法定位标题行！',[CHXLS[0].Name]));
    CHHeadRow:=0;  //强制使用第1行
  end;
  CHFldList.Clear;
  For Col := 0 to CHXLS[0].LastCol do begin
    sTxt:=Trim(CHXLS[0].AsString[Col, CHHeadRow]);
    CHCapList.Add(sTxt);
    sTxt:=StringReplace(sTxt,'*','',[rfReplaceAll]);
    sFld:=sTxt;
    if MyPos('DESCRIPTION',sFld)>0 then sFld:='产品名称'
    else if MyPos('SIZE',sFld)>0 then sFld:='规格'
    else if MyPos('下单数',sFld)>0 then sFld:='下单数量'
    else if MyPos('QTY',sFld)>0 then sFld:='下单数量'
    else if MyPos('装箱数量',sFld)>0 then sFld:='装箱数'
    else if MyPos('箱重',sFld)>0 then sFld:='箱重'
    else if MyPos('总重量',sFld)>0 then sFld:='总重量'
    else if MyPos('COLOR',sFld)>0 then sFld:='颜色'
    else if MyPos('Technology',sFld)>0 then sFld:='做工'
    else if MyPos('Design',sFld)>0 then sFld:='花型名称';
    CHFldList.Add(sFld);
  end;
end;

Function LoadYWChdFromExcel(DtlMx:TADOQuery;sBatch,xlsFile: String;MsgPnl: TAutoPanel):Boolean;     //从Excel导入业务出货单
var
  Row,Col,RCnt:Integer;
  sTxt,sFld:string;
  TFld:TField;
begin
  Result:=False;
  if FileExists(xlsFile)=False then Exit;
  If Assigned(CHXLS) = False Then Begin
    CHXLS := TXLSReadWriteII5.Create(Application);
  End;
  CHXLS.Filename := xlsFile;
  CHXLS.Read;
  GetCHHeadRow;  //根据标题数据的特征，获取标题行的位置
  RCnt:=0;  //行计数
  for Row := CHHeadRow+1 to CHXLS[0].LastRow do begin
    if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter(Format('正在导入第 %d/%d 行数据,请稍候...',[Row+1,CHXLS[0].LastRow]));

    if CHMcCol<>-1 then begin
      sTxt:=Trim(CHXLS[0].AsString[CHMcCol, Row]); //获取产品名称列的文本
      if sTxt='' then Break;     //空产品名称的行忽略
      if sTxt='TOTALLY' then Break;  //发现合计行
    end;

    DtlMx.Append;
    for Col := 0 to CHXLS[0].LastCol do begin
      sTxt:=Trim(CHXLS[0].AsString[Col, Row]);
      if Col>=CHFldList.Count then Break;  //内容超出标题行列的范围
      sFld:=Trim(CHFldList.Strings[Col]);
      if sFld='' then Continue;
      if sFld='批次码' then Continue;
      if sFld='序号' then Continue;
      if MyPos(sFld,'ID')>0 then Continue;   //某些特殊字段不导入
      TFld:=DtlMx.FindField(sFld);
      if TFld=nil then Continue;
      case TFld.DataType of
        ftFloat,ftCurrency,ftBCD:
          begin
            SampleData(DtlMx,sFld,StrToFloatDef(sTxt,0),4);
          end;
        ftDateTime:
          begin
            SampleData(DtlMx,sFld,CHXLS[0].AsDateTime[Col, Row],True);
          end
        else begin
          SampleData(DtlMx,sFld,sTxt);
        end;
      end;
    end;
    SampleData(DtlMx,'批次码',sBatch);
    SampleData(DtlMx,'文件名称',ChangeFileExt(ExtractFileName(xlsFile),''));
    SampleData(DtlMx,'序号',LeftWith0(Row-CHHeadRow,4));
    SampleData(DtlMx,'日期',Date,True);
    if DtlMx.State in [dsInsert,dsEdit] then DtlMx.Post;

    Inc(RCnt);
  end;
  if DtlMx.State in [dsInsert,dsEdit] then DtlMx.Post;
  if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter(Format('恭喜,共导入了 %d 行数据！',[DtlMx.RecordCount]));
end;


initialization
  CHFldList:=TStringList.Create;  //字段列表
  CHCapList:=TStringList.Create;  //字段标题列表

finalization
  CHFldList.Free;
  CHCapList.Free;
  
end.
