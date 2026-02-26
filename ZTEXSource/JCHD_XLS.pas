Unit JCHD_XLS;

Interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, AutoPnl,
  cxGridDBBandedTableView;

Var
  JCFldList: TStrings;  //字段列表
  JCCapList: TStrings;  //字段标题列表

  XLSJC: TXLSReadWriteII5;
  JCSheet: Integer = -1;  //价格表的Sheet页序号,读取XLS时计算获取
  JCHeadRow: Integer = 0;   //默认标题行位于工作表的第六行
  CpmcCol: Integer = 6;   //产品名称所对应的列 产品名称

Function LoadJCDataToServer(sFile: String; MsgPnl: TAutoPanel): String;   //从文件中装载数据至服务器
Procedure ShowJCMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Function GetJCSheetIndex(): Integer;    //获取"发柬埔寨出货单"Sheet表的位置
Function CheckJCFieldByXls(MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
Function TranJCTxttoFld(sTxt: String): String;  //将文字转换为字段名称
function WriteJCDataToMx(QryMX: TADOQuery; NewBatch: String; MsgPnl: TAutoPanel; isUpdate: Boolean):Integer;   //向明细写入数据
procedure ExportViewToExcelByTemplate(var toFile:String; TempFile:string;View1:TcxGridDBBandedTableView);   //根据模板文件导出数据

procedure SyncJChdToServerB(QryMX:TADOQuery;MsgPnl:TAutoPanel=nil); overload;  //同步数据至第二服务器
procedure SyncJChdToServerB(QryMX:TADOQuery;BindUUID:string;MsgPnl:TAutoPanel=nil); overload;  //同步一行数据至第二服务器

Implementation

Uses
  Sv_Data, MyPublic, Values, Config_sv;

Function GetJCSheetIndex(): Integer;    //获取"发柬埔寨出货单"Sheet表的位置
Var
  RK, Idx: Integer;
Begin
  RK := -1;
  For Idx := 0 To XLSJC.Count - 1 Do Begin
    If SameText(XLSJC[Idx].Name, '清单') = True Then Begin
      RK := Idx;
      Break;
    End;
  End;
  If RK = -1 Then Begin
    RK:=0;
//    Raise Exception.Create('文件内容错误！不存在“清单”工作表，请检查是否是正确的文件！');
//    Exit;
  End;
  Result := RK;
End;

Procedure ShowJCMsgInfo(aPos, aMax: Integer; MsgPnl: TAutoPanel; aTxt: String = '');   //显示进度消息
Begin
  If aTxt = '' Then
    aTxt := '导入数据';
  MsgPnl.ShowPnlCenter(Format('第 %d 行,%s ...', [aPos,aTxt]));
  MsgPnl.Update;
  Application.ProcessMessages;
//  Sleep(5);
End;

Function TranJCTxttoFld(sTxt: String): String;  //将文字转换为字段名称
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

function FindHeadRow(FindText:string='产品名称'):Integer;
var
  Row,Col,FRow:Integer;
  sTxt:string;
begin
  FRow:=-1;
  for Row:=0 to XLSJC[JCSheet].LastRow do begin
    For Col:=0 To XLSJC[JCSheet].LastCol do Begin
      sTxt := Trim(XLSJC[JCSheet].AsString[Col,Row]);
      if SameText(sTxt,FindText)=True then begin
        FRow:=Row;
        Break;
      end;
    End;
    if FRow<>-1 then Break;
  end;
  Result:=FRow;
end;

Function CheckJCFieldByXls(MsgPnl: TAutoPanel): Boolean;  //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建
Var
  C, NulCnt: Integer;
  sTxt, sType, sFld, sAddFld, ODvisField: String;
  hasAdd: Boolean;
Begin
  JCHeadRow:=FindHeadRow('产品名称');
  if JCHeadRow=-1 then begin
    MessageError('工作表中未找到"产品名称",可能您的工作表不匹配,请检查!');
    Result:=False;
    Exit;
  end;
  sAddFld := '';
  JCFldList.Clear;
  JCCapList.Clear;

  NulCnt:=0;
  ODvisField := '';  //OrderInfomation工作表中的可见字段
  For C := XLSJC[JCSheet].FirstCol To XLSJC[JCSheet].LastCol Do Begin
    ShowJCMsgInfo(C, XLSJC[JCSheet].LastCol, MsgPnl, '处理字段');  //显示进度信息
    sTxt := Trim(XLSJC[JCSheet].AsString[C, JCHeadRow]);
    sFld := TranJCTxttoFld(sTxt);  //将文字转换为字段名称
    if sFld='' then begin
      inc(NulCnt);
      if NulCnt>=3 then begin  //如果连续两列标题为空白，则中止
        Break;
      end;
    end;
    If (sFld > '') And (XLSJC[JCSheet].Columns[C].Hidden = False) And (XLSJC[JCSheet].Columns[C].Width >= 1) Then Begin  //非空字段，可见列，宽度>=1
      ODvisField := ODvisField + sFld + ',';  //记录列的位置顺序
    End;

   If SameText('日期', sFld) Then Begin
      sType := 'Datetime';
    End Else Begin
      sType := 'varchar(50)';
    End;

    If SameText('产品名称', sTxt) Then Begin  //找到了Item 所对应的列
      CpmcCol := C;
    End;

    If (sFld <> '') And (TblExistFld('发柬埔寨出货单', sFld) = False) Then Begin
      DSQL.Clear;
      DSQL.Add('ALTER TABLE 发柬埔寨出货单 ADD ' + sFld + ' ' + sType + ' NULL ;');     //字段名称+类型
      DSQL.Add('EXEC sys.sp_addextendedproperty @name=N''MS_Description'',@value=N' + addYH(sTxt) + ' , ');
      DSQL.Add('@level0type=N''SCHEMA'',@level0name=N''dbo'', @level1type=N''TABLE'',@level1name=N''发柬埔寨出货单'', ');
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
    JCFldList.Add(sFld);
    JCCapList.Add(sTxt);
  End;

  Set_Prop('JCHD可见列', ODvisField);  //存储可见列

  hasAdd := sAddFld <> '';

  If hasAdd Then Begin
    If TblExistFld('发柬埔寨出货单', 'ID') = True Then Begin
      RunSQL('ALTER TABLE 发柬埔寨出货单 DROP COLUMN [ID]');
    End;
    RunSQL('ALTER TABLE 发柬埔寨出货单 ADD [ID] [int] IDENTITY(1,1) NOT NULL');
  End;

  If sAddFld <> '' Then Begin
    MessageInformation('发柬埔寨出货单发现新字段(如要刷新请退出当前界面再进入)，本次添加了以下字段：' + #13 + sAddFld);
  End;

  Result := True;
End;

function WriteJCDataToMx(QryMX: TADOQuery; NewBatch: String; MsgPnl: TAutoPanel; isUpdate: Boolean):Integer;   //向明细写入数据
Var
  R, C, NulCnt,OkCnt: Integer;
  sTxt, sFld, ItemNumber, ODuuid: String;
  aDate: TDateTime;
  sName:string;
Begin
  OkCnt:=0;
  NulCnt:=0;
  sName:=ExtractFileName(XLSJC.Filename);
  For R := JCHeadRow + 1 To XLSJC[JCSheet].LastRow Do Begin
    ShowJCMsgInfo(R, XLSJC[JCSheet].LastRow, MsgPnl);  //显示进度信息
    ItemNumber := Trim(XLSJC[JCSheet].AsString[CpmcCol, R]);   //获取ItemNumber列的值

    If Trim(ItemNumber) = '' Then Begin
      inc(NulCnt);
      if NulCnt<=2 then begin 
        Continue;      //如果ItemNumber为空，则忽略该行
      end else begin
        Break;        //超过两行以上空白记录，则中止循环
      end;
    End;
    Inc(OkCnt);
    ShowJCMsgInfo(R, XLSJC[JCSheet].LastRow, MsgPnl,'导入:'+ItemNumber);  //显示进度信息

    ODuuid := GetUUID;

    QryMX.Append;
    SampleData(QryMX, 'UUID', ODuuid);
    SampleData(QryMX, '批次号', NewBatch);
    SampleData(QryMX, '序号', Leftwith0(R-JCHeadRow,4));
    SampleData(QryMX, '新建部门', Pbmmc);
    SampleData(QryMX, '新建人', PUserName);
    SampleData(QryMX, '所属公司', PGSJC);
    SampleData(QryMX, '新建日期', Now, True);
    SampleData(QryMX, '文件名称',sName);

    For C := XLSJC[JCSheet].FirstCol To XLSJC[JCSheet].LastCol Do Begin
      if C >= JCFldList.Count then Break;    //超出字段列表个数
      sFld := JCFldList.Strings[C];
      If sFld = '' Then
        Continue;

      sTxt := XLSJC[JCSheet].AsString[C, R];

      If (Pos('日期', sFld)>0) And (sTxt > '') Then Begin
        aDate := XLSJC[JCSheet].AsDateTime[C, R];
        sTxt := FormatDateTime(Format('yyyy%smm%sdd',[DateSeparator,DateSeparator]), aDate);
        SampleData(QryMX, sFld, sTxt);
      End else Begin
        if SameText('联系电话',sFld)=True then begin
          sTxt := StringReplace(sTxt,'''','',[rfReplaceAll]);
        end;
        SampleData(QryMX, sFld, sTxt);
      End;
    End;

    If QryMX.State In [dsInsert, dsEdit] Then
      QryMX.Post;
  End;
  Result := OkCnt;
End;

procedure SyncJChdToServerB(QryMX:TADOQuery;MsgPnl:TAutoPanel=nil);  //同步数据至第二服务器
var
  DBName1:string;
  syMX:TADOQuery;
  Cnt:Integer;
begin
  DBName1:=GetConnDBName(QryMX.Connection.ConnectionString);
  if SameText('ZTEX',DBName1)=False then begin
    MessageConfirmation(Format('温馨提示:当前数据库"%s"为非正式数据库,终止进行数据同步',[DBName1]));
    Exit;
  end;
  syMX:=CreateAdoQ(ltOptimistic);
  try
    if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('正在同步数据至第二服务器,请稍候...');
    syMX.Connection:=SvData.ADOC2;
    syMX.SQL.Text:='SELECT * FROM 发柬埔寨出货单 WHERE ID=0';
    try
      syMX.Open;
      QryMX.First;
      Cnt:=0;
      while not QryMX.Eof do begin
        inc(Cnt);
        if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('正在同步数据至第二服务器,请稍候...'+inttostr(Cnt));
        syMX.Append;
        CopyRecord(QryMX,syMX,'ID');
        SampleData(syMX,'UUID',QryMX,'UUID');
        if syMX.State in [dsInsert,dsEdit] then syMX.Post;
        QryMX.Next;
      end;
      syMX.Close;
      if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('Ok,同步完成.');
    except on E: Exception do
      MessageError('同步至第二服务器时发生错误:'+E.Message);
    end;
  finally
    if Assigned(MsgPnl) then MsgPnl.Hide;
    syMX.Free;
  end;
end;

procedure SyncJChdToServerB(QryMX:TADOQuery;BindUUID:string;MsgPnl:TAutoPanel=nil);  //同步一行数据至第二服务器
var
  DBName1:string;
  syMX:TADOQuery;
begin
  DBName1:=GetConnDBName(QryMX.Connection.ConnectionString);
  if SameText('ZTEX',DBName1)=False then begin
    MessageConfirmation(Format('温馨提示:当前数据库"%s"为非正式数据库,终止进行数据同步',[DBName1]));
    Exit;
  end;
  syMX:=CreateAdoQ(ltOptimistic);
  try
    if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('正在同步数据至第二服务器,请稍候...');
    syMX.Connection:=SvData.ADOC2;
    syMX.SQL.Text:='SELECT * FROM 发柬埔寨出货单 WHERE UUID='+AddYH(BindUUID);
    try
      syMX.Open;
      if syMX.RecordCount=0 then begin
        syMX.Append;
      end;
      CopyRecord(QryMX,syMX,'ID');
      SampleData(syMX,'UUID',QryMX,'UUID');
      if syMX.State in [dsInsert,dsEdit] then syMX.Post;
      syMX.Close;
      if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('Ok,同步完成.');
    except on E: Exception do
      MessageError('同步至第二服务器时发生错误:'+E.Message);
    end;
  finally
    if Assigned(MsgPnl) then MsgPnl.Hide;
    syMX.Free;
  end;
end;


Function LoadJCDataToServer(sFile: String; MsgPnl: TAutoPanel): String;   //从文件中装载数据至服务器
Var
  QryMX: TADOQuery;
  RK,OkCnt: Integer;
  NewBatch: String;
Begin
  Result := '';
  If Assigned(XLSJC) = False Then Begin
    XLSJC := TXLSReadWriteII5.Create(Application);
  End;
  XLSJC.Filename := sFile;
  XLSJC.Read;
  RK := GetJCSheetIndex();    //获取“Price list”Sheet表的位置
  If RK = -1 Then
    Exit;

  JCSheet := RK;

  XLSJC[RK].CalcDimensions;

  If CheckJCFieldByXls(MsgPnl) = False Then Exit; //根据工作表的标题行检查价格表明细的字段是否存在，如果不存在，则创建,如果创建失败，则退出

  NewBatch := GetNextMaxNo('发柬埔寨出货单','批次号',FormatDatetime('yyyymmddhhnnsszzz',Now),2);   //获取新的批次号

  QryMX := CreateADOQ();    //主表
  QryMX.SQL.Text := 'Select * From 发柬埔寨出货单 ';
  QryMX.SQL.Add('Where 批次号=' + addYH(NewBatch));
  Try
    QryMX.Open;

    OkCnt := WriteJCDataToMx(QryMX, NewBatch, MsgPnl, False);   //向发柬埔寨出货单写入数据

    //开始批量保存数据
    Try
      ShowJCMsgInfo(OKCnt, XLSJC[JCSheet].LastRow, MsgPnl, '正在保存数据');  //显示进度信息
      SvData.ADOC.BeginTrans;
      QryMX.UpdateBatch();
      SvData.ADOC.CommitTrans;

      MsgPnl.ShowPnlCenter('正在同步数据至第二数据库,请稍候...');
      SyncJChdToServerB(QryMX);  //同步数据至第二服务器
      MsgPnl.ShowPnlCenter('OK,同步数据至第二数据库,已完成.');

      Result := NewBatch;
      MsgPnl.HidePnl;
      MessageConfirmation(format('[发柬埔寨出货单],恭喜导入 %d 行数据！',[OKCnt]));
    Except
      SvData.ADOC.RollbackTrans;
      MsgPnl.HidePnl;
      MessageError('错误，发柬埔寨出货单 导入失败！' + #13 + GetADOCError);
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

  JCFldList.Clear;
  If Assigned(XLSJC) = False Then Begin
    XLSJC := TXLSReadWriteII5.Create(Application);
  End;
  SetStrToList('日期,产品类型,发货日期,发货方式,预计到柬日期,订单号,产品名称,规格,外形尺寸,门幅,件数,件数单位,拉链颜色,面料颜色,数量,数量单位,备注',JCFldList,',');

  FstRow:=1;  //从第1行开始写数据

  RK := 0; //要写入的工作表的序号,默认为0
  XLSJC.Filename := TempFile;
  XLSJC.Read;

  Row := FstRow;
  DSet.First;
  while not DSet.Eof do begin
    for Col := 0 to JCFldList.Count - 1 do begin
      sFld := JCFldList.Strings[Col];
      sTxt := GetSS(DSet,sFld);
      XLSJC[RK].AsString[Col,Row] := sTxt;
    end;
    inc(Row);
    DSet.Next;
  end;
  DSet.Filtered := True;
  DSet.First;

  XLSJC[RK].CalcDimensions;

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
  
  XLSJC.SaveToFile(toFile);   //文件另存为
end;

Initialization
  JCFldList := TStringList.Create;  //字段列表
  JCCapList := TStringList.Create;  //字段标题列表

Finalization
  If Assigned(JCFldList) Then
    JCFldList.Free;
  If Assigned(JCCapList) Then
    JCCapList.Free;

End.

