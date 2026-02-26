unit CRK_ImportXls;

Interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, ADODB, Clipbrd,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, XLSDrawing5,
  XLSFormattedObj5,AutoPnl, jpeg, ExtCtrls, dxGDIPlusClasses;

Var
  CRKFldList: TStrings;  //字段列表
  CRKCapList: TStrings;  //字段标题列表

  XlsRck: TXLSReadWriteII5;
  XSSheet: Integer = -1;  //价格表的Sheet页序号,读取XLS时计算获取
  XSHeadRow: Integer = -1;   //默认标题行位于工作表的第1行

function LoadExcelFile(MxDtl:TAdoQuery; MsgPnl: TAutoPanel):string;  //引入Excel文件数据
function LoadDataFromExcel(MxDtl:TAdoQuery;sFile:string;MsgPnl:TAutoPanel):string;  //读取数据
Function CheckXSFieldByXls(MxDtl:TAdoQuery;MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
function FindHeadRow():Integer;  //查找标题行

Procedure ShowXSMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Function TranXSTxttoFld(sTxt: String): String;  //将文字转换为字段名称
procedure LoadXlsPicToDB(XLS:TXLSReadWriteII5;DtlMx:TADOQuery;sFld:string;Row,Col:Integer);  //从EXCEL中引入图片
procedure LoadXlsPicToHxDB(XLS:TXLSReadWriteII5;HxBH,HxMC:string;picRow,picCol:Integer);  //从EXCEL保存花型图片，如果图片为空，则不保存

procedure XImageToJpeg(Image:TXLSDrawingImage;var Strm:TMemoryStream);  //将TXLSDrawingImage转换为Jpeg格式的内存流

Implementation

Uses
  Sv_Data, MyPublic, Values, Product_New, OrderNumberUtils;

function IsCellDate(ACell: TXLSCell): Boolean;
var
  FormatStr: string;
begin
  Result := False;
  if ACell = nil then
    Exit;

  FormatStr := ACell.NumberFormat;

  // 常见的日期格式标识
  if (Pos('yy', FormatStr) > 0) or
     (Pos('mm', FormatStr) > 0) or
     (Pos('dd', FormatStr) > 0) or
     (Pos('m/d', FormatStr) > 0) or
     (Pos('y/m', FormatStr) > 0) or
     (Pos('d-m', FormatStr) > 0) then
  begin
    Result := True;
  end;
end;

procedure XImageToJpeg(Image:TXLSDrawingImage;var Strm:TMemoryStream);  //将TXLSDrawingImage转换为Jpeg格式的内存流
var
  Bmp:TBitmap;
  Jpg:TJPEGImage;
begin
  if Image.ImageTypeStr='jpeg' then begin
    Strm.Position:=0;
    Image.SaveToStream(Strm);
    Strm.Position:=0;
  end  else
  if Image.ImageTypeStr='bmp' then begin
    Bmp:=TBitmap.Create;
    Jpg:=TJPEGImage.Create;
    try
      Strm.Position:=0;
      Image.SaveToStream(Strm);
      Strm.Position:=0;
      Bmp.LoadFromStream(Strm);
      Jpg.Assign(Bmp);
      Strm.Position:=0;
      Jpg.SaveToStream(Strm);
      Strm.Position:=0;
    finally
      Bmp.Free;
      Jpg.Free;
    end;
  end;
//  MessageError(Format('XLS表单元格[%d,%d]图片格式必须是Jpeg,png格式，目前是%s格式!',[picRow,picCol,Image.ImageTypeStr]));

end;

procedure LoadXlsPicToHxDB(XLS:TXLSReadWriteII5;HxBH,HxMC:string;picRow,picCol:Integer);  //从EXCEL保存花型图片，如果图片为空，则不保存
var
  Image:TXLSDrawingImage;
  Strm:TMemoryStream;
  QHX:TADOQuery;
begin
  Image:=XLS[0].GetImage(picRow,picCol);
  if Image=nil then begin
    Image:=XLS[0].GetImage(picRow,picCol+1);
  end;
  if Image=nil then Exit;
  QHX:=CreateAdoQ(ltOptimistic);
  Strm:=TMemoryStream.Create;
  try
    QHX.SQL.Text:='SELECT * FROM 产品表花型图片库 WHERE 花型编号='+addYH(HxBH);
    QHX.Open;
    if QHX.RecordCount=0 then begin
      QHX.Append;
      SampleData(QHX,'花型编号',HxBH);
      SampleData(QHX,'类型','花型');
      SampleData(QHX,'花型中文名称',HxMC);
      SampleData(QHX,'花型英文名称',HxMC);

      XImageToJpeg(Image,Strm);  //将TXLSDrawingImage转换为Jpeg格式的内存流

      if Strm.Size>0 then begin
        Strm.Position:=0;
        TBlobField(QHX.FieldByName('花型图片')).LoadFromStream(Strm);
        if QHX.State in [dsInsert,dsEdit] then QHX.Post;
      end else begin
        QHX.Cancel;   //没有图片，取消保存
      end;
    end;
    QHX.Close;
  finally
    QHX.Free;
    Strm.Free;
  end;
end;


procedure LoadXlsPicToDB(XLS:TXLSReadWriteII5;DtlMx:TADOQuery;sFld:string;Row,Col:Integer);  //从EXCEL中引入图片
var
  Image:TXLSDrawingImage;
  Strm:TMemoryStream;
begin
  Image:=XLS[0].GetImage(Row,Col);
  if Image=nil then Exit;
  if DtlMx.FindField(sFld)=nil then Exit;
  Strm:=TMemoryStream.Create;
  try
    if Image.ImageTypeStr='jpeg' then begin
      Strm.Position:=0;
      Image.SaveToStream(Strm);
      Strm.Position:=0;
      DtlMx.Edit;
      TBlobField(DtlMx.FieldByName(sFld)).LoadFromStream(Strm);
    end else begin
      MessageError(Format('XLS表单元格[%d,%d]图片格式必须是Jpeg格式，目前是%s格式!',[Row,Col,Image.ImageTypeStr]));
    end;
  finally
    Strm.Free;
  end;
end;

function LoadExcelFile(MxDtl:TAdoQuery; MsgPnl: TAutoPanel):string;  //引入Excel文件数据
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
      LoadDataFromExcel(MxDtl,sFile,MsgPnl);
    end;
    Result := sFile;
  finally
    Dlg.Free;
  end;
end;

function TranTxtToDate(sTxt:string):TDateTime;  //将文本转换为日期
var
  rqList:TStrings;
  vDate:TDateTime;
  sYea,sMon,sDay,sDate:string;
  vYea,vMon,vDay:Integer;
begin
  sTxt:=StringReplace(sTxt,'.',';',[rfReplaceAll, rfIgnoreCase]);
  sTxt:=StringReplace(sTxt,'/',';',[rfReplaceAll, rfIgnoreCase]);
  sTxt:=StringReplace(sTxt,'\',';',[rfReplaceAll, rfIgnoreCase]);
  sTxt:=StringReplace(sTxt,'-',';',[rfReplaceAll, rfIgnoreCase]);
  rqList:=TStringList.Create;
  try
    SetStrToList(sTxt,rqList,';');
    while rqList.Count<3 do rqList.Insert(0,'');
    sYea:=rqList.Strings[0];
    sMon:=rqList.Strings[1];
    sDay:=rqList.Strings[2];
    vYea:=StrToIntDef(sYea,0);
    vMon:=StrToIntDef(sMon,0);
    vDay:=StrToIntDef(sDay,0);
    if (vMon in [1..12]) and (vDay in [1..31]) then begin
      if vYea<=0 then vYea:=YearOf(Date);
      sDate:=Format('%d%s%d%s%d',[vYea,DateSeparator,vMon,DateSeparator,vDay]);
      if TryStrToDate(sDate,vDate)=False then begin
        sDate:=Format('%d%s%d%s%d',[1900,DateSeparator,1,DateSeparator,1]);
        TryStrToDate(sDate,vDate);
      end;
    end else begin
      sDate:=Format('%d%s%d%s%d',[1900,DateSeparator,1,DateSeparator,1]);
      TryStrToDate(sDate,vDate);
    end;
    Result:=vDate;
  finally
    rqList.Free;
  end;
end;

function LoadDataFromExcel(MxDtl:TAdoQuery;sFile:string;MsgPnl:TAutoPanel):string;  //读取数据
Var
  R, C, KeyCol,RAll: Integer;
  sTxt, sFld, sItem,aItem, rFile: String;
  mustAddNew: Boolean;
  vDate:TDateTime;
  sDDH,FullDDH:string;
begin
  Result := '';
  rFile := ExtractFileName(sFile);
  If Assigned(XlsRck) = False Then Begin
    XlsRck := TXLSReadWriteII5.Create(Application);
  End;
  XlsRck.Filename := sFile;
  XlsRck.Read;
  XSSheet := 0;      //读取第1个工作表

  XlsRck[XSSheet].CalcDimensions;

  If CheckXSFieldByXls(MxDtl,MsgPnl) = False Then Exit; //根据工作表的标题行列出字段

  try
    MxDtl.DisableControls;
    MsgPnl.ShowPnlCenter(Format('正在导入"%s"的数据,请稍候...',[rFile]));
    KeyCol := CRKFldList.IndexOf('品名');
    RAll:=XlsRck[XSSheet].LastRow;
    For R := XSHeadRow + 1 To XlsRck[XSSheet].LastRow Do Begin
      ShowXSMsgInfo(R, XlsRck[XSSheet].LastRow, MsgPnl);  //显示进度信息

      MsgPnl.ShowProgressBar(R,RAll);
      if KeyCol<>-1 then begin
        sItem := Trim(XlsRck[XSSheet].AsString[KeyCol, R]);   //获取 关键标识单元格 列的值
        If Trim(sItem) = '' Then Begin
          Continue;      //如果关键标识单元格为空，则忽略该行
        End;
      end;

      mustAddNew := (R>(XSHeadRow+1));   //是否须增加新记录
      if MxDtl.RecordCount=0 then mustAddNew:=True;

      If mustAddNew Then Begin   //是否须增加新记录
        MxDtl.Append;
      End;

      For C := XlsRck[XSSheet].FirstCol To XlsRck[XSSheet].LastCol Do Begin
        sFld := CRKFldList.Strings[C];
        If sFld = '' Then Continue;
        sTxt := XlsRck[XSSheet].AsString[C, R];
        aItem:=Copy(sItem,1,20);
        SetWidth(aItem,20);
        MsgPnl.ShowPnlCenter(Format('正在导入[%d,%d]的数据:%s',[R,C,aItem]));
        try
          if IsCellDate(XlsRck[XSSheet].Cell[C,R])=True then begin
            SampleData(MxDtl, sFld,XlsRck[XSSheet].AsDateTime[C,R],True );
          end else begin
            if sFld='日期' then begin
              vDate:=TranTxtToDate(sTxt);  //将文本转换为日期
              SampleData(MxDtl,sFld,vDate,True);
            end else begin
              SampleData(MxDtl,sFld,sTxt);
            end;
          end;
        except on E: Exception do
          MsgPnl.ShowPnlCenter('错误:'+E.Message);
        end;
      End;
      If MxDtl.State In [dsInsert] Then begin
         sDDH:=Getss(MxDtl,'订单号');
         FullDDH:=SmartCombineOrderNumbers(sDDH);
         SampleData(MxDtl,'完整订单号',FullDDH);
         SampleData(MxDtl,'新建日期',Now,True);
         SampleData(MxDtl,'新建人',PUserName);
         SampleData(MxDtl,'文件名',ExtractFileName(sFile));
      end;
      If MxDtl.State In [dsInsert, dsEdit] Then MxDtl.Post;
    End;
  finally
    MxDtl.EnableControls;
    MsgPnl.HidePnl;
  end;
end;


Procedure ShowXSMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Begin
  If aTxt = '' Then
    aTxt := '导入数据';
  MsgPnl.Caption := Format('正在%s, %d/%d ...', [aTxt, aPos, aMax]);
  MsgPnl.Update;
  Application.ProcessMessages;
End;

Function TranXSTxttoFld(sTxt: String): String;  //将文字转换为字段名称
Begin
  sTxt := Trim(sTxt);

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

function FindHeadRow():Integer;  //查找标题行
var
  HDRow,Row,Col:Integer;
  sTxt,CapFlds:string;
begin
  CapFlds:='日期,出入库,单位,订单号,品名,门幅,颜色或花型,出库匹数,出库米数';
  HDRow:=-1;
  for Row := XlsRck[XSSheet].FirstRow to XlsRck[XSSheet].LastRow do begin
    For Col := XlsRck[XSSheet].FirstCol To XlsRck[XSSheet].LastCol Do Begin
      sTxt := Trim(XlsRck[XSSheet].AsString[Col, Row]);
      if MyPos(sTxt,CapFlds)>0 then begin
        HDRow := Row;  //找到了标题行
        Break;
      end;
    End;
    if HDRow<>-1 then Break;
  end;
  if HDRow=-1 then begin
    HDRow:=0;
    MessageError('当前的Excel第1个工作表中未找到单元格文本为"'+CapFlds+'"的标题行,请检查Excel格式是否正确！');
  end;
  Result := HDRow;
end;

Function CheckXSFieldByXls(MxDtl:TAdoQuery;MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
Var
  C: Integer;
  sTxt, sFld: String;
Begin
  CRKFldList.Clear;
  CRKCapList.Clear;

  XSHeadRow := FindHeadRow();  //查找标题行
  For C := XlsRck[XSSheet].FirstCol To XlsRck[XSSheet].LastCol Do Begin
    ShowXSMsgInfo(C, XlsRck[XSSheet].LastCol, MsgPnl, '处理字段');  //显示进度信息
    sTxt := Trim(XlsRck[XSSheet].AsString[C, XSHeadRow]);
    sFld := TranXSTxttoFld(sTxt);  //将文字转换为字段名称

    CRKFldList.Add(sFld);
    CRKCapList.Add(sTxt);
  End;

  Result := True;
End;

Initialization
  CRKFldList := TStringList.Create;  //字段列表
  CRKCapList := TStringList.Create;  //字段标题列表

Finalization
  If Assigned(CRKFldList) Then
    CRKFldList.Free;
  If Assigned(CRKCapList) Then
    CRKCapList.Free;

End.

