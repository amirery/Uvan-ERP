Unit VerChk; {版本号检查}

Interface

Uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, AdoDb, Clipbrd, ShellAPI;

Function HasNewVer(ADOC: TADOConnection;ChkRpt:Boolean=True): Boolean; {检查是否有新版本}

Procedure UpdateApp(ADOC: TADOConnection);  {更新最新版的程序}
Procedure UpdateReport(ADOC: TADOConnection; ChkVer: String); {更新最新版报表}

Function CompareVer(Ver1, Ver2: String): integer; //比较版本号 ,Ver1>Ver2:返回1，否则返回-1
Function IncVer(Ver1:string;incNum:Integer=1):string;   //版本号加大一个号
Procedure Split(SourStr, SplitStr: String; Var Args: Array Of String); //根据 SplitStr 将源字符串分割成 TStrings.Text
Function GetTmpName:String;   //返回临时文件名

Implementation

uses
  StrUtils, Waitforupdate, MyPublic, Values;

Function GetTmpName:String;   //返回临时文件名
var
  s:String;
begin
  s:=ExtractFilePath(Application.ExeName)+'TMPAPP.EXE';
  Result:=s;
end;

Function CompareVer(Ver1, Ver2: String): integer; //比较版本号 ,Ver1>Ver2:返回1，否则返回-1
Var
  S1, S2: Array[0..3] Of String;
  i: integer;
  Equal: Boolean;
Begin
  Result := 1;

  If Ver2 = '' Then
    exit;

  Split(Ver1, '.', S1);
  Split(Ver2, '.', S2);

  For i := 0 To 3 Do Begin
    If StrToIntDef(S1[i],0) = StrToIntDef(S2[i],0) Then
      Equal := True
    Else Begin
      Equal := False;
      Break;
    End;
  End;
  If Equal Then Begin
    Result := 0;
    Exit;
  End;

  For i := 0 To 3 Do Begin
    If StrToIntDef(S1[i],0) > StrToIntDef(S2[i],0) Then Begin
      result := 1;
      Exit;
    End
    Else Begin
      If StrToIntDef(S1[i],0) < StrToIntDef(S2[i],0) Then Begin
        result := -1;
        Exit;
      End;
    End;
  End;
End;

Function IncVer(Ver1:string;incNum:Integer=1):string;   //版本号加大一个号
Var
  S1: Array[0..3] Of String;
  rsVer:string;
begin
  Split(Ver1, '.', S1);
  rsVer := Format('%d.%d.%d.%d',[StrToIntDef(S1[0],1),StrToIntDef(S1[1],0),StrToIntDef(S1[2],0),StrToIntDef(S1[3],0)+1]);
  Result := rsVer;
end;

Procedure Split(SourStr, SplitStr: String; Var Args: Array Of String); //根据 SplitStr 将源字符串分割成 TStrings.Text
Var
  p, i: integer;
  Sour, s: String;
Begin
  i := 0;
  Args[i] := Sour;
  Sour := SourStr;
  P := Pos(SplitStr, Sour);
  Try
    While p > 0 Do Begin
      s := Copy(Sour, 1, p - 1);
      Args[i] := (s);
      inc(i);
      Sour := Copy(Sour, p + length(SplitStr), length(Sour));
      p := Pos(SplitStr, Sour);
    End;
    If Sour <> '' Then
      Args[i] := Sour;
  Except
    Raise;
  End;
End;

function GetSvUpdateExeVersion(ADOC:TADOConnection;exeName:string):string;
Var
  Qry: TAdoQuery;
  dver:string;
Begin
  Result:='';
  dver := '';
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := ADOC;
  Qry.LockType := ltBatchOptimistic ;
  Qry.SQL.Text := 'Select 名称,版本号 From UpdateSetup ';
  Qry.SQL.Add('Where 名称='+addYH(exeName));
  Try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      dver:=Trim(Qry.FieldByName('版本号').AsString);
    end;
    Result:=dver;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure AutoCheckAndDownUpdateExe(ADOC:TADOConnection);  //自动检查并下载Update.exe
var
  sFile,dVer,aVer:string;
  MustDown:Boolean;
  Qry:TAdoQuery;
  TFld: TBlobField;
  Strm: TMemoryStream;
begin
  sFile:=ExtractFilePath(Application.ExeName)+'Update.exe';
  MustDown:=(FileExists(sFile)=False);
  if MustDown=False then begin
    dVer:=GetSvUpdateExeVersion(ADOC,'Update.exe');
    aVer := GetAppVer(sFile);
    MustDown:=(CompareVer(AppVer, SvrVer) = -1);
  end;
  if MustDown=False then Exit;
  //开始下载Update.exe
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := ADOC;
  Qry.LockType := ltBatchOptimistic ;
  Qry.SQL.Text := 'Select 名称,内容 From UpdateSetup ';
  Qry.SQL.Add('Where 名称=''Update.exe'' ');
  Strm := TMemoryStream.Create();
  Try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      If FileExists(sFile) Then DeleteFile(sFile);
      TFld := Qry.Fieldbyname('内容') As TBlobField;
      TFld.SaveToStream(Strm);
      Strm.Position := 0;
      Strm.SaveToFile(sFile);
    end;
    Qry.Close;
  Finally
    Qry.Free;
    Strm.Free;
  End;
end;

function CheckForParameter(ADOC:TADOConnection;const ParamName: string): Boolean;
var
  i: Integer;
  SkipVer,ZtexVer:string;
  SkipList:TStrings;
begin
  Result := False;
  for i := 1 to ParamCount do begin
    if SameText(Copy(ParamStr(i),1,Length(ParamName)), ParamName) then begin // 不区分大小写比较
      Result := True;
      Exit;
    end;
  end;
  //检查跳过更新的版本号
  SkipVer:=GetINI('ZTEX','跳过更新的版本号','ZTEXConfig.Dll');
  if SkipVer='' then Exit;
  ZtexVer:=GetSvUpdateExeVersion(ADOC,'ZTEX.exe');
  if ZtexVer='' then Exit;
  SkipList:=TStringList.Create;
  try
    SetStrToList(SkipVer,SkipList,',');
    if SkipList.IndexOf(ZtexVer)<>-1 then begin
      Result := True;
    end;
  finally
    SkipList.Free;
  end;
end;

Function HasNewVer(ADOC: TADOConnection;ChkRpt:Boolean=True): Boolean; {检查是否有新版本}
Var
  Qry: TAdoQuery;
  sName,aVer,dver:string;
Begin
  AutoCheckAndDownUpdateExe(ADOC);  //自动检查并下载Update.exe
  if CheckForParameter(ADOC,'Skip')=True then begin
    Result:=False;
    Exit;
  end;
  
  SvrVer := '';
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := ADOC;
  Qry.LockType := ltBatchOptimistic ;
  Qry.SQL.Text := 'Select 版本号,需强制更新 from UpdateSetup ';
  Qry.SQL.Add('Where 名称=''' + ExtractFileName(Application.ExeName) + '''');
  Try
    Qry.Open;
    SvrVer := trim(Qry.FieldByName('版本号').AsString);
    ForceUpdate := Qry.FieldByName('需强制更新').AsBoolean;  //是否需强制更新

    With Qry Do Begin
      Open;
      If Not Eof Then
        SvrVer := trim(FieldByName('版本号').AsString);
      Close;
    End;
    AppVer := GetAppVer(Application.ExeName);
    Result := (CompareVer(AppVer, SvrVer) = -1);
    If (Result=False) and (ChkRpt=True) then begin
      With Qry Do Begin   //只更新报表
        Close;
        SQL.Clear ;
        SQL.Text := 'Select 名称,版本号 From UpdateSetup';
        SQL.Add('Where (UPPER(路径) = ''REPORT'')');
        SQL.Add(' and (版本号>'''+AppVer+''')');
        Open;
        First;
        while not Eof do begin
          sName:=Trim(FieldByName('名称').AsString);
          aVer:=Trim(FieldByName('版本号').AsString);
          dver:=GetINIDef('报表版本',sName,'',AppVer);
          if dver>=aVer then begin
            Delete;
            Continue;
          End;
          Next;
        End;
        First;
        If (RecordCount>0) then begin
          UpdateReport(ADOC,AppVer); {更新最新版报表}
        end;
        Close;
      End;
    end;
  Finally
    Qry.Free;
  End;

End;

Procedure RunMeagain; {重新运行程序}
Var
  BatchFile: TextFile;
  BatchFileName, ExeName: String;
  ProcessInfo: TProcessInformation;
  StartUpInfo: TStartupInfo;
Begin
  BatchFileName := ExtractFilePath(ParamStr(0)) + '_RunMeAgain.bat';
  ExeName := ParamStr(0) ;

  if FileExists(BatchFileName) then DeleteFile(BatchFileName);

  AssignFile(BatchFile, BatchFileName);
  Rewrite(BatchFile);

  Writeln(BatchFile, ':try');
  Writeln(BatchFile, 'Copy  /Y "'+GetTmpName+'" "' + ExeName + '"'); //复制
  Writeln(BatchFile, '"' + ExeName + '"'); //运行
//  Writeln(BatchFile, 'Del "'+GetTmpName+'"');
  Writeln(BatchFile, 'del %0'); //删除 bat 文件

  CloseFile(BatchFile);

  FillChar(StartUpInfo, SizeOf(StartUpInfo), $00);
  StartUpInfo.dwFlags := STARTF_USESHOWWINDOW;
  StartUpInfo.wShowWindow := SW_HIDE;

  If CreateProcess(Nil, PChar(BatchFileName), Nil, Nil, False, IDLE_PRIORITY_CLASS, Nil, Nil, StartUpInfo, ProcessInfo) Then Begin
    CloseHandle(ProcessInfo.hThread);
    CloseHandle(ProcessInfo.hProcess);
  End;

  // ShellExecute(Handle,'open','',BatchFileName,'',SW_SHOWNORMAL);

End;

Procedure UpdateApp(ADOC: TADOConnection); {更新最新版的程序}
Var
  AppPath, CPath, CFile: String;
  Fld: TBlobField;
  Strm: TMemoryStream;
  OldCursor: TCursor;
  Qry: TAdoQuery;
  upFile,upPath:string;
Begin
  upPath:=ExtractFilePath(ParamStr(0));
  upFile:=ExtractFilePath(ParamStr(0))+'Update.exe';
  if FileExists(upFile) then begin
    ShellExecute(0, 'open', PChar(upFile), nil, PChar(upPath), SW_SHOWNORMAL);
    Exit;
  end;


  OldCursor := Screen.Cursor;
  Qry := TadoQuery.Create(Application);
  Try
    Screen.Cursor := crHourGlass;
    Qry.Connection := Adoc;
    Qry.LockType := ltBatchOptimistic ;
    //    ShowWait(0, -1, -1, '正在下载最新程序,请等待...');
    AppPath := ExtractFileDir(Application.ExeName);
    With Qry Do Begin
      SQL.Text := 'Select * From UpdateSetup where 名称=''' + ExtractFileName(Application.ExeName) + '''';
      Open;
      CPath := Trim(FieldByName('路径').AsString);
      If CPath = '<应用程序目录>' Then
        CPath := '';
      If (CPath = '') Then
        CPath := AppPath + '\'
      Else
        CPath := AppPath + CPath;
      If Not DirectoryExists(CPath) Then
        If Not CreateDir(CPath) Then
          Raise Exception.Create('不能创建目录 ' + CPath);
      CPath := trim(cPath);
      If copy(cPath, length(cPath), 1) <> '\' Then
        cPath := cPath + '\';
      CFile :=GetTmpName;   //返回临时文件名 ;

      Strm := TMemoryStream.Create();
      Try
        If FileExists(CFile) Then
          DeleteFile(CFile);
        //========
        Fld := Fieldbyname('内容') As TBlobField;
        Fld.SaveToStream(Strm);
        Strm.Position := 0;
        Strm.SaveToFile(CFile);
        Strm.Free();
      Except
        If Assigned(Strm) Then
          Strm.Free;
      End;
    End;
    UpdateReport(ADOC,SvrVer); {更新最新版报表}
    WaitUpdate(30); //默认等待30秒，双击可以关闭

    MessageConfirmation('程序已经更新成功!,点击确认后系统将自动重新启动!');
    
    RunMeagain; {重新运行程序}
  Finally
    Qry.Free;
    //    FreeWait;
    Screen.Cursor := OldCursor;
  End;
End;

Procedure UpdateReport(ADOC: TADOConnection; ChkVer: String); {更新最新版报表}
Var
  ExePath, ToPath, sDir, CFile, RptVer, RptList: String;
  Fld: TBlobField;
  Strm: TMemoryStream;
  OldCursor: TCursor;
  Qry: TAdoQuery;
  WasOk: Boolean;
  ExeName:string;
  RptCnt:Integer;
Begin
  ExeName := ExtractFileName(ParamStr(0));
  OldCursor := Screen.Cursor;
  Qry := TadoQuery.Create(Application);
  Try
    Screen.Cursor := crHourGlass;
    Qry.Connection := Adoc;
    Qry.LockType := ltBatchOptimistic ;
    ExePath := ExtractFilePath(Application.ExeName);
    RptCnt:=0;
    With Qry Do Begin
      SQL.Text := 'Select * From UpdateSetup';
      SQL.Add('Where 名称<>'+ AddYH(ExeName));
      SQL.Add('And ((版本号>=''' + ChkVer + ''')');
      SQL.Add('      Or 名称 Like '+addYH('%.exe')+')' );
      Try
        Open;
      Except
        CopyTo(SQL.Text);
      End;
      WasOk := True;
      If RecordCount > 0 Then Begin
        WasOk := MessageDlg('系统检查到报表有新的版本,您需要更新吗?', MtInformation, [MbYes, MbCancel], 0) = MrYes;
      End;
      RptList := '';
      First;
      While (Not Eof) And WasOk Do Begin
        sDir :=  Trim(FieldByName('路径').AsString);
        CFile := Trim(FieldByName('名称').AsString);
        RptVer := Trim(FieldByName('版本号').AsString);
        If CFile = '' Then Begin
          Next;
          Continue;
        End;
        inc(RptCnt);
        if RptCnt<=5 then begin
          If RptList <> '' Then RptList := RptList + #13;
          RptList := RptList + CFile;
        end;
        ToPath := ExePath;
        if sDir<>'' then begin
          ToPath := ToPath+ sDir;
        end;
        if RightStr(ToPath,1)<>'' then ToPath := ToPath+'\';

        CFile := ToPath + CFile;
        Strm := TMemoryStream.Create();
        Try
          If FileExists(CFile) Then
            DeleteFile(CFile);
          Fld := Fieldbyname('内容') As TBlobField;
          Fld.SaveToStream(Strm);
          Strm.Position := 0;
          Strm.SaveToFile(CFile);
          CFile := Trim(FieldByName('名称').AsString);
          SetIni('报表版本', CFile, RptVer,'');
        Finally
          Strm.Free();
        End;
        Next;
      End;
      if RptCnt>5 then begin
        RptList := RptList+#13+Format('共 %d 个报表文件.',[RptCnt]);
      end;
      If RptList <> '' Then begin
        MessageConfirmation('更新的报表如下:' + #13 + RptList);
      end;
    End;
  Finally
    Qry.Free;
    Screen.Cursor := OldCursor;
  End;
End;

End.

