Unit Product_XlsImport;

Interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, ADODB, Clipbrd,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, AutoPnl;

Var
  PDFldList: TStrings;  //字段列表
  PDCapList: TStrings;  //字段标题列表

  PDXLS: TXLSReadWriteII5;
  PDSheet: Integer = -1;  //价格表的Sheet页序号,读取XLS时计算获取
  PDHeadRow: Integer = -1;   //默认标题行位于工作表的第1行

  HasShowError:Boolean;     //是否已温馨提示过错误

function LoadPDExcelFile(MxDtl:TAdoQuery; MsgPnl: TAutoPanel):string;  //引入PDExcel文件数据
function LoadDataFromPDExcel(MxDtl:TAdoQuery;sFile:string;MsgPnl:TAutoPanel):string;  //读取数据
Function CheckPDFieldByXls(MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
function FindPDHeadRow():Integer;  //查找标题行

Procedure ShowPDMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Function TranPDTxttoFld(sTxt: String): String;  //将文字转换为字段名称

Implementation

Uses
  Sv_Data, MyPublic, Values, CateCreateUnit;

const Md5Fld: Array[0..3] Of String = ('产品名称', '产品规格', '颜色', '花型名称');
      DataFld: Array[0..6] Of String = ('产品名称', '产品规格', '颜色', '花型名称','单位','尺寸','供应商');

function GetCpbhMD5(Row:Integer):String;  //根据第R行的数据生成MD5格式的产品编号
var
  Idx,Col:Integer;
  sTxt,Md5Str,Md5,Fld:string;
  hasErr:Boolean;
begin
  Md5Str:='';
  hasErr:=False;
  for Idx := Low(Md5Fld) to High(Md5Fld) do begin
    Fld := Md5Fld[Idx];
    Col := PDCapList.IndexOf(Fld);
    if Col=-1 then begin
      hasErr:=True;
      if HasShowError=False then MessageError(Format('Excel文件中未发现<%s>列，内容无效',[Fld]));
      HasShowError:=True;
      Break;
    end;
    sTxt:=Trim(PDXLS[PDSheet].AsString[Col, Row]);
    if Md5Str<>'' then Md5Str := Md5Str +'|';
    Md5Str := Md5Str + sTxt;
  end;
  Md5 :='';
  if hasErr=False then begin  //如果没有错误产生
    Md5 := GetMD5Code16(Md5Str);
  end;
  Result := Md5;
end;

function LoadPDExcelFile(MxDtl:TAdoQuery; MsgPnl: TAutoPanel):string;  //引入Excel文件数据
var
  Dlg:TOpenDialog;
  sFile,LastDir,sForm:string;
  PCmp:TComponent;
begin
  LastDir:='';
  sForm:='';
  if Assigned(MsgPnl) then begin
    PCmp := MsgPnl.Owner;
    while Assigned(PCmp) do begin
      if PCmp is TForm then begin
        sForm := TForm(PCmp).ClassName;
        LastDir := GetINI('导入路径',sForm,'');
        Break;
      end;
      PCmp := PCmp.Owner;
    end;
  end;
  if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

  Dlg:=TOpenDialog.Create(Application);
  try
    Dlg.InitialDir := LastDir;
    Dlg.Filter := 'Excel文件(*.Xlsx)|*.xlsx;*.xls|所有文件(*.*)|*.*';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      sFile := Dlg.FileName;
      LastDir := ExtractFilePath(sFIle);
      if sForm<>'' then SetINI('导入路径',sForm,LastDir,'');
      LoadDataFromPDExcel(MxDtl,sFile,MsgPnl);
    end;
    Result := sFile;
  finally
    Dlg.Free;
  end;
end;


function LoadDataFromPDExcel(MxDtl:TAdoQuery;sFile:string;MsgPnl:TAutoPanel):string;  //读取数据
Var
  SPDtl:TAdoQuery;      //商品库
  Idx,R, C,KeyBH,EmptyCount,OKCount,NewCount,DupCount: Integer;
  sTxt, sFld, sCap, rFile: String;
  CPbh:string;
begin
  Result := '';
  HasShowError:=False;     //是否已温馨提示过错误
  rFile := ExtractFileName(sFile);
  If Assigned(PDXLS) = False Then Begin
    PDXLS := TXLSReadWriteII5.Create(Application);
  End;
  PDXLS.Filename := sFile;
  PDXLS.Read;
  PDSheet := 0;      //读取第1个工作表

  PDXLS[PDSheet].CalcDimensions;

  If CheckPDFieldByXls(MsgPnl) = False Then Exit; //根据工作表的标题行列出字段

  KeyBH  := PDFldList.IndexOf('产品编号');
  if KeyBH=-1 then begin
    MessageError(Format('"%s"工作表[%d]中没有"产品编号"列,数据无效,请检查!',[rFile,PDSheet]));
    Exit;
  end;

  EmptyCount:=0;   //累计空白行数
  OKCount:=0;      //累计导入的有效记录行数
  NewCount:=0;     //新产品编号个数
  DupCount:=0;     //重复的数据行统计数
  SPDtl := CreateAdoQ(ltOptimistic);
  try
    For R := PDHeadRow + 1 To PDXLS[PDSheet].LastRow Do Begin
      ShowPDMsgInfo(R, PDXLS[PDSheet].LastRow, MsgPnl);  //显示进度信息
      If SPDtl.Active then SPDtl.Close;
      CPbh:=Trim(PDXLS[PDSheet].AsString[KeyBH,R]);
      if CPbh='' then begin
        Inc(EmptyCount);
        if EmptyCount>=3 then Break;
        Continue;
      end;
      SPDtl.SQL.Text := 'SELECT * FROM 产品表 WHERE 产品编号='+addYH(CPbh);
      SPDtl.Open;
      if SPDtl.RecordCount=0 then begin
        SPDtl.Append;
        SampleData(SPDtl,'产品编号',CPbh);
        Inc(NewCount);    //新的计数
      end else begin
        Inc(DupCount);    //重复的计数
      end;
      MsgPnl.ShowPnlCenter(Format('正在导入"%s"的"%s"数据,请稍候...',[rFile,Cpbh]),0,taLeftJustify);

      for Idx := 0 to PDCapList.Count-1 do begin
        sCap := PDCapList[Idx];
        C := PDCapList.IndexOf(sCap);
        if C=-1 then begin
          Continue;
        end;
        sFld := PDFldList.Strings[C];
        If sFld = '' Then Continue;
        sTxt := PDXLS[PDSheet].AsString[C, R];
        if SameText('#REF!',sTxt) then sTxt := '';

        MsgPnl.ShowPnlCenter(Format('正在导入"%s"的"%s"的[%d,%d]数据,请稍候...',[rFile,Cpbh,R,C]),0,taLeftJustify);
        SampleData(SPDtl, sFld, sTxt);
      end;

      SampleData(SPDtl,'单箱数',StrToIntDef(GetSS(SPDtl,'装箱数量'),0));

      If SPDtl.State In [dsInsert, dsEdit] Then SPDtl.Post;
      Inc(OKCount);    //累计导入的有效记录行数
    End;
    If SPDtl.State In [dsInsert, dsEdit] Then SPDtl.Post;
    SPDtl.Close;
  finally
    MsgPnl.HidePnl;
    SPDtl.Free;
  end;
  if OKCount>0 then begin
    MessageConfirmation(Format('恭喜：本次共导入共 %d 个产品, %d 个新产品,更新了 %d 个重复产品.',[OKCount,NewCount,DupCount]));
  end else begin
    MessageError('失败！：未导入任何有效产品.');
  end;
end;


Procedure ShowPDMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Begin
  If aTxt = '' Then
    aTxt := '导入数据';
  MsgPnl.Caption := Format('正在%s, %d/%d ...', [aTxt, aPos, aMax]);
  MsgPnl.Update;
  Application.ProcessMessages;
End;

Function TranPDTxttoFld(sTxt: String): String;  //将文字转换为字段名称
Begin
  sTxt := Trim(sTxt);
  If SameText('Order', sTxt) Then
    sTxt := 'OrderNo';

  sTxt := StringReplace(sTxt, ' ', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, #13, '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, #10, '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, #9, '', [rfReplaceAll, rfIgnoreCase]);

  sTxt := StringReplace(sTxt, '[', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, ']', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '{', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '}', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '.', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '''', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, ',', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, ';', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '`', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '~', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '!', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '@', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '#', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '$', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '%', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '^', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '&', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '*', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '(', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, ')', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '-', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '+', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '=', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '"', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '|', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '\', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, ':', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '<', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '>', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '/', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '?', '', [rfReplaceAll, rfIgnoreCase]);
  If StrToIntDef(Copy(sTxt, 1, 1), -1) >= 0 Then Begin   //如果第一个字符是数字
    sTxt := 'S' + sTxt;
  End;
  Result := sTxt;
End;

function FindPDHeadRow():Integer;  //查找标题行
var
  HDRow,Row,Col:Integer;
  sTxt:string;
begin
  HDRow:=-1;
  for Row := PDXLS[PDSheet].FirstRow to PDXLS[PDSheet].LastRow do begin
    For Col := PDXLS[PDSheet].FirstCol To PDXLS[PDSheet].LastCol Do Begin
      sTxt := Trim(PDXLS[PDSheet].AsString[Col, Row]);
      if SameText(sTxt,'产品编号') Or SameText(sTxt,'商品名') Or SameText(sTxt,'产品名称') then begin
        HDRow := Row;  //找到了标题行
        Break;
      end;
    End;
  end;
  if HDRow=-1 then begin
    HDRow:=0;
    MessageError('当前的Excel第1个工作表中未找到单元格文本为"产品编号/产品名称"的标题行,请检查Excel格式是否正确！');
  end;
  Result := HDRow;
end;

Function CheckPDFieldByXls(MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
Var
  C: Integer;
  sTxt, sFld: String;
  QCP:TADOQuery;
Begin
  PDFldList.Clear;
  PDCapList.Clear;
  QCP:=CreateAdoQ();
  QCP.SQL.Text:='SELECT TOP 0 * FROM 产品表';
  try
    QCP.Open;
    PDHeadRow := FindPDHeadRow();  //查找标题行
    For C := PDXLS[PDSheet].FirstCol To PDXLS[PDSheet].LastCol Do Begin
      ShowPDMsgInfo(C, PDXLS[PDSheet].LastCol, MsgPnl, '处理字段');  //显示进度信息
      sTxt := Trim(PDXLS[PDSheet].AsString[C, PDHeadRow]);
      sFld := TranPDTxttoFld(sTxt);  //将文字转换为字段名称
      if SameText('编号',sTxt)=True then begin
        sFld := '客户产品编号';
      end;
      if SameText('商品名',sTxt)=True then begin
        sFld := '产品名称';
      end;
      if SameText('尺寸',sTxt)=True then begin
        sFld := '产品规格';
      end;
      if SameText('单位',sTxt)=True then begin
        sFld := '数量单位';
      end;
      if SameText('颜色',sTxt)=True then begin
        sFld := '颜色';
      end;
      if SameText('工艺',sTxt)=True then begin
        sFld := '做工';
      end;
      if SameText('价格',sTxt) or SameText('准确价格',sTxt) then begin
        sFld := '价格';
      end;
      if SameText('箱规',sTxt)=True then begin
        sFld := '装箱数量';
      end;
      if SameText('条码',sTxt)=True then begin
        sFld := '产品条码';
      end;
      if SameText('供应商',sTxt)=True then begin
        sFld := '供应商';
      end;
      if QCP.FindField(sFld)=nil then begin
        MessageConfirmation(Format('产品表未匹配到列"%s",请检查列名是否正确!',[sFld]));
      end;
      PDFldList.Add(sFld);
      PDCapList.Add(sTxt);
    End;
    QCP.Close;
  finally
    QCP.Free;
  end;

  Result := True;
End;

Initialization
  PDFldList := TStringList.Create;  //字段列表
  PDCapList := TStringList.Create;  //字段标题列表

Finalization
  If Assigned(PDFldList) Then
    PDFldList.Free;
  If Assigned(PDCapList) Then
    PDCapList.Free;

End.

