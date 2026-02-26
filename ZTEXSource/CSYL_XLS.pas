Unit CSYL_XLS;

Interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, AutoPnl,
  cxGridDBBandedTableView;

Var
  ODFldList: TStrings;  //字段列表
  ODCapList: TStrings;  //字段标题列表

  XLSOD: TXLSReadWriteII5;
  ODSheet: Integer = -1;  //价格表的Sheet页序号,读取XLS时计算获取
  ODHeadRow: Integer = 0;   //默认标题行位于工作表的第六行
  ODItemCol: Integer = 0;   //商品编码 所对应的列

Function LoadODDataToServer(sFile: String; MsgPnl: TAutoPanel): String;   //从文件中装载数据至服务器

Procedure ShowODMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息

Function GetODSheetIndex(): Integer;    //获取"长沙浴帘贴纸"Sheet表的位置

Function CheckODFieldByXls(MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建

Function TranODTxttoFld(sTxt: String): String;  //将文字转换为字段名称

function WriteODDataToMx(QryMX: TADOQuery; NewBatch: String; MsgPnl: TAutoPanel; isUpdate: Boolean):Integer;   //向明细写入数据

procedure ExportViewToExcelByTemplate(var toFile:String; TempFile:string;View1:TcxGridDBBandedTableView);   //根据模板文件导出数据

Implementation

Uses
  Sv_Data, MyPublic, Values;

Function GetODSheetIndex(): Integer;    //获取"长沙浴帘贴纸"Sheet表的位置
Var
  RK, Idx: Integer;
Begin
  RK := -1;
  For Idx := 0 To XLSOD.Count - 1 Do Begin
    If SameText(XLSOD[Idx].Name, '原始表格') = True Then Begin
      RK := Idx;
      Break;
    End;
  End;
  if RK=-1 then RK := 0;
  
  If RK = -1 Then Begin
    Raise Exception.Create('文件内容错误！不存在“清单”工作表，请检查是否是正确的文件！');
    Exit;
  End;
  Result := RK;
End;

Procedure ShowODMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Begin
  If aTxt = '' Then
    aTxt := '导入数据';
  MsgPnl.ShowPnlCenter(Format('第 %d 行,%s ...', [aPos,aTxt]));
  MsgPnl.Update;
  Application.ProcessMessages;
//  Sleep(5);
End;

Function TranODTxttoFld(sTxt: String): String;  //将文字转换为字段名称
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
  sTxt := StringReplace(sTxt, '（', '', [rfReplaceAll, rfIgnoreCase]);
  sTxt := StringReplace(sTxt, '）', '', [rfReplaceAll, rfIgnoreCase]);

  If StrToIntDef(Copy(sTxt, 1, 1), -1) >= 0 Then Begin   //如果第一个字符是数字
    sTxt := 'S' + sTxt;
  End;
  Result := sTxt;
End;

Function CheckODFieldByXls(MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
Var
  C, Kdx,NulCnt: Integer;
  FixFld,sTxt, sType, sFld, sAddFld, ODvisField: String;
  hasAdd,HasFixFld: Boolean;
Begin
  HasFixFld := False;   //是否存在固定字段
  FixFld := '商品编码';
  For C := XLSOD[ODSheet].FirstCol To XLSOD[ODSheet].LastCol Do Begin
    sTxt := XLSOD[ODSheet].AsString[C, ODHeadRow];
    If SameText(FixFld, sTxt) = True Then Begin
      HasFixFld := True;
      Break;
    End;
  End;
  If (HasFixFld = False) Then Begin   //不存在固定字段
    Raise Exception.Create(Format('工作表%d的数据错误！第%d行必须有“%s”列!', [ODSheet, ODHeadRow + 1, FixFld]));
    Exit;
  End;
  sAddFld := '';
  ODFldList.Clear;
  ODCapList.Clear;

  NulCnt:=0;
  ODvisField := '';  //OrderInfomation工作表中的可见字段
  For C := XLSOD[ODSheet].FirstCol To XLSOD[ODSheet].LastCol Do Begin
    ShowODMsgInfo(C, XLSOD[ODSheet].LastCol, MsgPnl, '处理字段');  //显示进度信息
    sTxt := Trim(XLSOD[ODSheet].AsString[C, ODHeadRow]);
    sFld := TranODTxttoFld(sTxt);  //将文字转换为字段名称
    if sFld='' then begin
      inc(NulCnt);
      if NulCnt>=3 then begin  //如果连续两列标题为空白，则中止
        Break;
      end;
    end;
    If (sFld > '') And (XLSOD[ODSheet].Columns[C].Hidden = False) And (XLSOD[ODSheet].Columns[C].Width >= 1) Then Begin  //非空字段，可见列，宽度>=1
      ODvisField := ODvisField + sFld + ',';  //记录列的位置顺序
    End;

   If SameText('日期', sFld) Then Begin
      sType := 'Datetime';
    End Else Begin
      sType := 'varchar(50)';
    End;

    If SameText('商品编码', sTxt) Then Begin  //找到了Item 所对应的列
      ODItemCol := C;
    End;

    If (sFld <> '') And (TblExistFld('长沙浴帘贴纸', sFld) = False) Then Begin
      DSQL.Clear;
      DSQL.Add('ALTER TABLE 长沙浴帘贴纸 ADD ' + sFld + ' ' + sType + ' NULL ;');     //字段名称+类型
      DSQL.Add('EXEC sys.sp_addextendedproperty @name=N''MS_Description'',@value=N' + addYH(sTxt) + ' , ');
      DSQL.Add('@level0type=N''SCHEMA'',@level0name=N''dbo'', @level1type=N''TABLE'',@level1name=N''长沙浴帘贴纸'', ');
      DSQL.Add('@level2type=N''COLUMN'',@level2name=N' + addYH(sFld));
      Try
        runSQL(DSQL);
        If sAddFld <> '' Then
          sAddFld := sAddFld + ',';
        sAddFld := sAddFld + sFld;
      Except
        CopyTo(DSQL.Text);
        MessageError(Format('添加字段%s[%s]失败！', [sTxt, sFld]) + #13 + DSQL.Text);
        Break;
      End;
    End;
    ODFldList.Add(sFld);
    ODCapList.Add(sTxt);
  End;

  Set_Prop('DHTZ可见列', ODvisField);  //存储可见列

  hasAdd := sAddFld <> '';

  If hasAdd Then Begin
    If TblExistFld('长沙浴帘贴纸', 'ID') = True Then Begin
      RunSQL('ALTER TABLE 长沙浴帘贴纸 DROP COLUMN [ID]');
    End;
    RunSQL('ALTER TABLE 长沙浴帘贴纸 ADD [ID] [int] IDENTITY(1,1) NOT NULL');
  End;

  If sAddFld <> '' Then Begin
    MessageInformation('Order Infomation发现新字段(如要刷新请退出当前界面再进入)，本次添加了以下字段：' + #13 + sAddFld);
  End;

  Result := True;
End;

procedure WriteAddtoDB(QryMX: TADOQuery;sTxt:string);  //将地址信息拆分出省市区
var
  PatSF,PatShi,PatQu,PatXian:Integer;
  SF,Shi,Qu:string;  //省市区
begin
  PatSF := Pos('省',sTxt);
  PatShi := Pos('市',sTxt);
  PatQu := Pos('区',sTxt);
  PatXian := Pos('县',sTxt);

  SF:='';
  Shi:='';
  Qu :='';

  if PatSF>0 then begin
    SF := Copy(sTxt,1,PatSF+1);
  end else begin
    //内蒙古自治区、广西壮族自治区、西藏自治区、宁夏回族自治区、新疆维吾尔自治区\北京市、天津市、上海市、重庆市、香港特别行政区、澳门特别行政区
    if Pos('内蒙古',sTxt)>0 then Begin
      SF := '内蒙古';
    End else
    if Pos('广西壮族自治区',sTxt)>0 then Begin
      SF := '广西壮族自治区';
    End else
    if Pos('西藏自治区',sTxt)>0 then Begin
      SF := '西藏自治区';
    End else
    if Pos('宁夏回族自治区',sTxt)>0 then Begin
      SF := '宁夏回族自治区';
    End else
    if Pos('新疆',sTxt)>0 then Begin
      SF := '新疆';
    End else
    if Pos('北京',sTxt)>0 then Begin
      SF := '北京市';
    End else
    if Pos('天津',sTxt)>0 then Begin
      SF := '天津市';
    End else
    if Pos('上海',sTxt)>0 then Begin
      SF := '上海市';
    End else
    if Pos('重庆',sTxt)>0 then Begin
      SF := '重庆市';
    End else
    if Pos('香港',sTxt)>0 then Begin
      SF := '香港';
    End else
    if Pos('澳门',sTxt)>0 then Begin
      SF := '澳门';
    End;
  end;
  if PatShi>0 then begin
    Shi := Copy(sTxt,1,PatShi+1);
    if PatSF>0 then begin
      Delete(Shi,1,PatSF+1);
    end;
  end;
  if PatQu>0 then begin
    Qu := Copy(sTxt,1,PatQu+1);
    PatShi := Pos('市',Qu);
    if PatShi>0 then begin
      Delete(Qu,1,PatShi+1);
    end;
    PatSF := Pos('省',Qu);
    if PatSF>0 then begin
      Delete(Qu,1,PatSF+1);
    end;
  end;
  if PatXian>0 then begin
    Qu := Copy(sTxt,1,PatXian+1);
    PatShi := Pos('市',Qu);
    if PatShi>0 then begin
      Delete(Qu,1,PatShi+1);
    end;
    PatSF := Pos('省',Qu);
    if PatSF>0 then begin
      Delete(Qu,1,PatSF+1);
    end;
  end;
  if SF<>'' then begin
    SampleData(QryMX,'收件省',SF);
  end;
  if Shi<>'' then begin
    SampleData(QryMX,'收件市',Shi);
  end;
  if Qu<>'' then begin
    SampleData(QryMX,'收件区县',Qu);
  end;

end;

function WriteODDataToMx(QryMX: TADOQuery; NewBatch: String; MsgPnl: TAutoPanel; isUpdate: Boolean):Integer;   //向明细写入数据
Var
  R, C, NulCnt,OkCnt: Integer;
  sTxt, sFld, ItemNumber, sItemMd5, sCustmer, sODNo, ODuuid: String;
  CellType: TXLSCellType;
  aDate: TDateTime;
  toWk: Integer;
  pDate: TDateTime;
Begin
  OkCnt:=0;
  NulCnt:=0;
  For R := ODHeadRow + 1 To XLSOD[ODSheet].LastRow Do Begin
    ShowODMsgInfo(R, XLSOD[ODSheet].LastRow, MsgPnl);  //显示进度信息
    ItemNumber := Trim(XLSOD[ODSheet].AsString[ODItemCol, R]);   //获取ItemNumber列的值

    If Trim(ItemNumber) = '' Then Begin
      inc(NulCnt);
      if NulCnt<=2 then begin 
        Continue;      //如果ItemNumber为空，则忽略该行
      end else begin
        Break;        //超过两行以上空白记录，则中止循环
      end;
    End;
    Inc(OkCnt);
    
    ODuuid := GetUUID;

    QryMX.Append;
    SampleData(QryMX, 'UUID', ODuuid);
    SampleData(QryMX, '批次号', NewBatch);
    SampleData(QryMX, '序号', Leftwith0(R-ODHeadRow,4));
    SampleData(QryMX, '部门名称', Pbmmc);
    SampleData(QryMX, '业务员名称', PUserName);
    SampleData(QryMX, '所属公司', PGSJC);
    SampleData(QryMX, '更新日期', Date, True);
    SampleData(QryMX, '日期', Date, True);

    For C := XLSOD[ODSheet].FirstCol To XLSOD[ODSheet].LastCol Do Begin
      if C >= ODFldList.Count then Break;    //超出字段列表个数
      sFld := ODFldList.Strings[C];
      If sFld = '' Then
        Continue;

      sTxt := XLSOD[ODSheet].AsString[C, R];

      If SameText('日期', sFld) And (sTxt > '') Then Begin
        aDate := XLSOD[ODSheet].AsDateTime[C, R];
        sTxt := FormatDateTime(Format('yyyy%smm%sdd hh:nn:ss',[DateSeparator,DateSeparator]), aDate);
        SampleData(QryMX, sFld, sTxt);
      End else Begin
        if SameText('联系电话',sFld)=True then begin
          sTxt := StringReplace(sTxt,'''','',[rfReplaceAll]);
        end;
        SampleData(QryMX, sFld, sTxt);
      End;
      if SameText('地址',sFld) then begin
        WriteAddtoDB(QryMX,sTxt);  //将地址信息拆分出省市区
      end;
    End;

    If QryMX.State In [dsInsert, dsEdit] Then
      QryMX.Post;
  End;
  Result := OkCnt;
End;

Function LoadODDataToServer(sFile: String; MsgPnl: TAutoPanel): String;   //从文件中装载数据至服务器
Var
  QryMX: TADOQuery;
  RK, OKCnt: Integer;
  NewBatch: String;
Begin
  Result := '';
  If Assigned(XLSOD) = False Then Begin
    XLSOD := TXLSReadWriteII5.Create(Application);
  End;
  XLSOD.Filename := sFile;
  XLSOD.Read;
  RK := GetODSheetIndex();    //获取“Price list”Sheet表的位置
  If RK = -1 Then
    Exit;

  ODSheet := RK;

  XLSOD[RK].CalcDimensions;

  If CheckODFieldByXls(MsgPnl) = False Then Exit; //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建,如果创建失败，则退出

  NewBatch := GetNextMaxNo('长沙浴帘贴纸','批次号',FormatDatetime('yyyymmddhhnnsszzz',Now),2);   //获取新的批次号

  QryMX := CreateADOQ();    //主表
  QryMX.SQL.Text := 'Select * From 长沙浴帘贴纸 ';
  QryMX.SQL.Add('Where 批次号=' + addYH(NewBatch));
  Try
    QryMX.Open;

    OKCnt := WriteODDataToMx(QryMX, NewBatch, MsgPnl, False);   //向长沙浴帘贴纸写入数据

    //开始批量保存数据
    Try
      ShowODMsgInfo(OKCnt, XLSOD[ODSheet].LastRow, MsgPnl, '正在保存数据');  //显示进度信息
      SvData.ADOC.BeginTrans;
      QryMX.UpdateBatch();
      SvData.ADOC.CommitTrans;
      Result := NewBatch;
      MsgPnl.HidePnl;
      MessageConfirmation(format('[长沙浴帘贴纸],恭喜导入 %d 行数据！',[OKCnt]));
    Except
      SvData.ADOC.RollbackTrans;
      MsgPnl.HidePnl;
      MessageError('错误，长沙浴帘贴纸 导入失败！' + #13 + GetADOCError);
    End;
  Finally
    QryMX.Free;
  End;
End;

procedure ExportViewToExcelByTemplate(var toFile:String; TempFile:string;View1:TcxGridDBBandedTableView);   //根据模板文件导出数据
var
  RK,FstRow: Integer;   //要写入的工作表的序号,默认为0
  DSet:TDataSet;
  Row,Col,Kdx:Integer;
  sFld,sTxt,sFilter:string;
  sDir,sName,sExt:string;
begin
  DSet := View1.DataController.DataSource.DataSet;
  if Assigned(DSet)=False then raise Exception.Create('DSet无法访问!');
  if DSet.Active=False then raise Exception.Create('DSet没有打开,无法访问!');

  sFilter := View1.DataController.Filter.FilterText;
  if sFilter<>'' then begin
    DSet.Filter := sFilter;
    DSet.Filtered := True;
  end;

  ODFldList.Clear;
  If Assigned(XLSOD) = False Then Begin
    XLSOD := TXLSReadWriteII5.Create(Application);
  End;
  SetStrToList('商品编码,商品简名,尺寸,数量,克重,款式ABC,厂商,备注,日期',ODFldList,',');

  FstRow:=1;  //从第1行开始写数据

  RK := 0; //要写入的工作表的序号,默认为0
  if FileExists(TempFile) then begin
    XLSOD.Filename := TempFile;
    XLSOD.Read;
  end else begin
    for Col := 0 to ODFldList.Count - 1 do begin     //在空白表上写入标题行
      sFld := ODFldList.Strings[Col];
      XLSOD[RK].AsString[Col,FstRow-1] := sFld;
    end;
  end;

  Row := FstRow;
  DSet.First;
  while not DSet.Eof do begin
    for Col := 0 to ODFldList.Count - 1 do begin
      sFld := ODFldList.Strings[Col];
      sTxt := GetSS(DSet,sFld);
      XLSOD[RK].AsString[Col,Row] := sTxt;
    end;
    inc(Row);
    DSet.Next;
  end;
  DSet.Filtered := True;
  DSet.First;

  XLSOD[RK].CalcDimensions;

  Kdx := 1;
  while True do begin
    if FileExists(toFile) then begin
      sDir  := ExtractFilePath(toFile);
      sName := ExtractFileName(toFile);
      sExt  := ExtractFileExt(toFile);
      sName := Copy(sName,1,Length(sName)-Length(sExt));

      toFile := Format('%s%s(%d)%s',[sDir,sName,Kdx,sExt]);
      Inc(Kdx);

    end else begin
      Break;
    end;
  end;
  
  XLSOD.SaveToFile(toFile);   //文件另存为
end;

Initialization
  ODFldList := TStringList.Create;  //字段列表
  ODCapList := TStringList.Create;  //字段标题列表

Finalization
  If Assigned(ODFldList) Then
    ODFldList.Free;
  If Assigned(ODCapList) Then
    ODCapList.Free;

End.

