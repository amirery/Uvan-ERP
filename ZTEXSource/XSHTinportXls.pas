Unit XSHTinportXls;

Interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, ADODB, Clipbrd,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, XLSDrawing5,
  AutoPnl, jpeg, ExtCtrls, dxGDIPlusClasses;

Var
  XSFldList: TStrings;  //字段列表
  XSCapList: TStrings;  //字段标题列表

  XLSXS: TXLSReadWriteII5;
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
  Sv_Data, MyPublic, Values, Product_New;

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


procedure CheckCPInfo(DtlMx:TADOQuery;sLB:string;MsgPnl:TAutoPanel);  //处理产品编号，如果是新的产品，自动增加到商品库
var
  Mc,GG,Mf,Kz,Ys,Gx:string;
  chkBH,BH,Cond,dLeft,sLeft:string;
  Qry:TADOQuery;
begin
  chkBH:=GetSS(DtlMx,'产品编号');
  if chkBH='' then begin
    chkBH:=GetSS(DtlMx,'产品条码');
  end;
  Mc:=GetSS(DtlMx,'产品名称');
  GG:=GetSS(DtlMx,'产品规格');
  Mf:=GetSS(DtlMx,'门幅');
  Kz:=GetSS(DtlMx,'克重');
  Ys:=GetSS(DtlMx,'颜色');
  Gx:=GetSS(DtlMx,'工序');
  if sLB='' then sLb:='成品\内销';
  if LeftStr(sLB,5)<>'成品\' then sLB:='成品\'+sLB;
  if chkBH='' then begin
    Cond:='ISNULL(产品名称,SPACE(0))='+addYH(Mc);
    Cond:=Cond+' AND ISNULL(产品规格,SPACE(0))='+addYH(GG);
    Cond:=Cond+' AND ISNULL(门幅,SPACE(0))='+addYH(Mf);
    Cond:=Cond+' AND ISNULL(克重,SPACE(0))='+addYH(Kz);
    Cond:=Cond+' AND ISNULL(颜色,SPACE(0))='+addYH(Ys);
    BH:=GetFldValue('产品表','产品编号',Cond);
    if BH>'' then begin
      SampleData(DtlMx,'产品编号',BH);
      Exit;    //已经存在的历史数据，获取后直接退出
    end;
    if Mc='' then Exit;
    if (MC+GG+MF+KZ+YS)='' then Exit;

    dLeft:='C18-';
    sLeft:=GetMaxValue('产品表','产品编号','类别 Like '+addYH(sLB+'%'));
    sLeft:=LeftStr(sLeft,Length(sLeft)-5);
    if sLeft='' then sLeft:=dLeft;
    BH:=GetNextMaxNo('产品表','产品编号',sLeft,5);
    chkBH:=BH;
  end;
  if Assigned(MsgPnl) then MsgPnl.Caption:=Format('正在加入新产品"%s %s"',[Mc,GG]);
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Text:='Select * From 产品表 Where 产品编号='+addYH(ChkBH);
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'产品类别','成品');
      SampleData(Qry,'使用部门',';超级用户;');
      SampleData(Qry,'需确认',False);
      SampleData(Qry,'类别',sLB);
      SampleData(Qry,'产品编号',ChkBH);
      SampleData(Qry,'产品名称',Mc);
      SampleData(Qry,'中文名称',Mc);
      SampleData(Qry,'花型编号',DtlMx,'花型编号');
      SampleData(Qry,'花型名称',Mc);
      SampleData(Qry,'花型英文名称',Mc);
      SampleData(Qry,'产品规格',GG);
      SampleData(Qry,'门幅',Mf);
      SampleData(Qry,'克重',Kz);
      SampleData(Qry,'颜色',Ys);
      SampleData(Qry,'扣眼数量',DtlMx,'扣眼数量');   
      SampleData(Qry,'挂钩',DtlMx,'挂钩');
      SampleData(Qry,'袋子',DtlMx,'袋子');

      if GetSS(DtlMx,'数量单位')='' then
        SampleData(DtlMx,'数量单位','条');
      SampleData(Qry,'数量单位',DtlMx,'数量单位');

      if Qry.State in [dsInsert,dsEdit] then Qry.Post;  //保存新的商品信息
    end;
    SampleData(DtlMx,'产品编号',ChkBH);  //保存成功的话，写入产品编号
  finally
    Qry.Free;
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

function LoadDataFromExcel(MxDtl:TAdoQuery;sFile:string;MsgPnl:TAutoPanel):string;  //读取数据
Var
  Qcp:TADOQuery;  //用于临时存储产品表
  R, KeyCol,PicCol: Integer;
  sTxt, sFld, sItem, rFile: String;
  mustAddNew,useCN: Boolean;
  sLB,HxBH,HxMC,CpBH:string;

  procedure LoadXlsRowData;  //读取EXCEL当前行的数据
  var Col:Integer;
  begin
    For Col := XLSXS[XSSheet].FirstCol To XLSXS[XSSheet].LastCol Do Begin
      sFld := XSFldList.Strings[Col];
      If sFld = '' Then Continue;
      if sFld='图片' then begin
        PicCol:=Col;
      end;
      sTxt := XLSXS[XSSheet].AsString[Col, R];
      MsgPnl.ShowPnlCenter(Format('正在导入"%s"的数据,[%d,%d]:%s',[rFile,R,Col,sTxt]));
      SampleData(MxDtl, sFld, sTxt);
      if (sFld='面布颜色') and (XSFldList.IndexOf('颜色')=-1) then begin
        SampleData(MxDtl, '颜色', sTxt);   //如果没有"颜色"列的话,"颜色"默认使用"面布颜色"
      end;
    End;
  end;
begin
  Result := '';
  rFile := ExtractFileName(sFile);
  If Assigned(XLSXS) = False Then Begin
    XLSXS := TXLSReadWriteII5.Create(Application);
  End;
  XLSXS.Filename := sFile;
  XLSXS.Read;
  XSSheet := 0;      //读取第1个工作表

  XLSXS[XSSheet].CalcDimensions;

  If CheckXSFieldByXls(MxDtl,MsgPnl) = False Then Exit; //根据工作表的标题行列出字段

  PicCol:=-1;  //图片对应的列
  Qcp:=CreateAdoQ(ltOptimistic);
  try
    MxDtl.DisableControls;
    MsgPnl.ShowPnlCenter(Format('正在导入"%s"的数据,请稍候...',[rFile]));
    KeyCol := XSFldList.IndexOf('产品名称');
    For R := XSHeadRow + 1 To XLSXS[XSSheet].LastRow Do Begin
      ShowXSMsgInfo(R, XLSXS[XSSheet].LastRow, MsgPnl);  //显示进度信息

      if KeyCol<>-1 then begin
        sItem := Trim(XLSXS[XSSheet].AsString[KeyCol, R]);   //获取 关键标识单元格 列的值
        If Trim(sItem) = '' Then Begin
          Continue;      //如果关键标识单元格为空，则忽略该行
        End;
      end;

      mustAddNew := (R>(XSHeadRow+1));   //是否须增加新记录
      if MxDtl.RecordCount=0 then mustAddNew:=True;

      If mustAddNew Then Begin   //是否须增加新记录
        MxDtl.Append;
      End;

      LoadXlsRowData;  //读取EXCEL当前行的数据

      sLB:=GetSS(MxDtl,'类别');
      if sLB='' then sLB:='成品\电商\浴帘';
      CpBH:=GetSS(MxDtl,'产品编号');
      if CpBH>'' then begin
        if Qcp.State in [dsInsert,dsEdit] then Qcp.Post;
        if Qcp.Active then Qcp.Close;
        Qcp.SQL.Text:='SELECT * FROM 产品表 WHERE 产品编号='+addYH(CPBH);
        try
          Qcp.Open;
          if Qcp.IsEmpty then begin
            Qcp.Append;
            SampleData(Qcp,'产品编号',CpBH);
            SampleData(Qcp,'产品类别','成品');
            SampleData(Qcp,'类别',sLB);
          end;
          CopyRecordNoOver(MxDtl,Qcp);  //不要覆盖老数据
          //,,,,
          if GetSS(Qcp,'中文名称')='' then SampleData(Qcp,'中文名称',Qcp,'产品名称');
          if GetSS(Qcp,'花型名称')='' then SampleData(Qcp,'花型名称',Qcp,'中文名称');
          if GetSS(Qcp,'花型英文名称')='' then SampleData(Qcp,'花型英文名称',Qcp,'产品名称');
          if GetSS(Qcp,'外型尺寸')='' then SampleData(Qcp,'外型尺寸',Qcp,'产品规格');
          SampleData(Qcp,'单箱数',Qcp,'装箱数量');

          if Qcp.State in [dsInsert,dsEdit] then Qcp.Post;
        except on E: Exception do
          WriteLog(E.Message);
        end;
      end;
      if (CpBH>'') and (FldValueExist('产品表','产品编号',CpBH)=True) then begin  //是历史的产品编号
        useCN:=Pos('外销合同明细',MxDtl.SQL.Text)=0;   //外销不使用中文
        WrtProductInfo(CpBH,MxDtl,useCN);  //引入产品信息
        LoadXlsRowData;  //重新读取EXCEL当前行的数据
      end;

      HxBH:=GetSS(MxDtl,'花型编号');
      HxMC:=GetSS(MxDtl,'产品名称');
      if (HxBH>'') and (PicCol>=0) then Begin
        if FldValueExist('产品表花型图片库','花型编号',HxBH)=False then begin
          //增加图片至花型库
          LoadXlsPicToHxDB(XLSXS,HxBH,HxMC,R,PicCol);  //从EXCEL保存花型图片，如果图片为空，则不保存
        end;
      End;

      If MxDtl.State In [dsInsert, dsEdit] Then MxDtl.Post;
    End;
  finally
    Qcp.Free;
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
  CapFlds:='产品名称,客户产品编号,产品规格,条形码,花型中文名称,颜色,规格';
  HDRow:=-1;
  for Row := XLSXS[XSSheet].FirstRow to XLSXS[XSSheet].LastRow do begin
    For Col := XLSXS[XSSheet].FirstCol To XLSXS[XSSheet].LastCol Do Begin
      sTxt := Trim(XLSXS[XSSheet].AsString[Col, Row]);
      if MyPos(sTxt,CapFlds)>0 then begin
        HDRow := Row;  //找到了标题行
        Break;
      end;
    End;
    if HDRow<>-1 then Break;
  end;
  if HDRow=-1 then begin
    HDRow:=0;
    MessageError('当前的Excel第1个工作表中未找到单元格文本为"条形码,花型中文名称,颜色,规格"的标题行,请检查Excel格式是否正确！');
  end;
  Result := HDRow;
end;

Function CheckXSFieldByXls(MxDtl:TAdoQuery;MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
Var
  C: Integer;
  sTxt, sFld: String;
Begin
  XSFldList.Clear;
  XSCapList.Clear;

  XSHeadRow := FindHeadRow();  //查找标题行
  For C := XLSXS[XSSheet].FirstCol To XLSXS[XSSheet].LastCol Do Begin
    ShowXSMsgInfo(C, XLSXS[XSSheet].LastCol, MsgPnl, '处理字段');  //显示进度信息
    sTxt := Trim(XLSXS[XSSheet].AsString[C, XSHeadRow]);
    sFld := TranXSTxttoFld(sTxt);  //将文字转换为字段名称
    if MyPos(sTxt,'装箱单位,单位,数量单位',',')>0 then begin
      sFld := '数量单位';
    end else
    if MyPos(sTxt,'产品名称,花型中文名称,花型名称,中文名称',',')>0 then begin
      sFld := '产品名称';
    end else
    if MyPos(sTxt,'产品规格,规格,尺寸',',')>0 then begin
      sFld := '产品规格';
    end else
    if MyPos(sTxt,'条码,条形码,产品条码',',')>0 then begin
      sFld := '产品条码';
    end else
    if MyPos(sTxt,'数量,产品数量',',')>0 then begin
      if MxDtl.FindField('数量')<>nil then sFld := '数量'
      else sFld := '产品数量';
    end else
    if MyPos(sTxt,'FNSKU,客户产品编号',',')>0 then begin
      sFld := '客户产品编号';
    end else
    if MyPos(sTxt,'产品颜色,COLOR,颜色',',')>0 then begin
      sFld := '颜色';
    end else
    if MyPos(sTxt,'图片编号,花型编号',',')>0 then begin
      sFld := '花型编号';
    end else
    if SameText(sTxt,'SKU Code') then sFld:='产品编号'
    else if SameText(sTxt,'产品编号（SKU）') then sFld:='产品编号'
    else if SameText(sTxt,'产品编码') then sFld:='产品编号'
    else if SameText(sTxt,'SKU') then sFld:='产品编号'
    else if SameText(sTxt,'Item Description') then sFld:='产品名称'
    else if SameText(sTxt,'Total PO Quantity') then sFld:='数量'
    else if MyPos('Quantity',sTxt)>0 then sFld:='数量';
    if sFld='数量' then begin
      if MxDtl.FindField('数量')=nil then sFld := '产品数量';
    end;

    XSFldList.Add(sFld);
    XSCapList.Add(sTxt);
  End;

  Result := True;
End;

Initialization
  XSFldList := TStringList.Create;  //字段列表
  XSCapList := TStringList.Create;  //字段标题列表

Finalization
  If Assigned(XSFldList) Then
    XSFldList.Free;
  If Assigned(XSCapList) Then
    XSCapList.Free;

End.

