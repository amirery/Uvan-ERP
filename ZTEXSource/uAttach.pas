unit uAttach;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB, cxListView, ShellAPI, IdGlobal,
  AutoGrpBox, Buttons;

//目前支持 TListBox; TcxListView;
procedure FreshAttachList(attLst:TObject;bllName,bllNo:string);  //刷新附件列表
procedure AddAttachFile(attLst:TObject;bllName,bllNo:string;attGrpBox: TAutoGrpBox=nil); //新增附件
procedure DelAttachFile(attLst:TObject;bllName,bllNo:string);   //删除附件
function DownAttachFile(attLst:TObject;bllName,bllNo:string;KeepSilense:Boolean):string; overload;  //下载附件
function DownAttachFile(bllName,bllNo,sName:string;KeepSilense:Boolean):string; overload;  //下载附件
function GetAttachCount(bllName,bllNo:string):Integer;
procedure OpenAttachFile(aOwner,attLst:TObject;bllName,bllNo:string); overload; //打开附件
procedure OpenAttachFile(bllName,bllNo,sName:string); overload; //打开附件

function FreshAttDelRight(attLst:TObject;bllName,bllNo:string;DelBtn:TComponent):Boolean;  //刷新返回删除附件按钮的权限
function AddFxAttachFile(bllName,DDHNo,FxAttFile:string):Boolean;   //添加分箱附件文件

const MaxFileSize=10*1024*1024;  //最大10M

implementation

uses Sv_Data, Values, MyPublic;

procedure FreshAttachList_TListBox(attLst:TListBox;bllName,bllNo:string);
var
  Qry:TADOQuery;
  sFile:string;
begin
  Qry := TADOQuery.Create(nil);
  try
    attLst.Items.BeginUpdate;
    attLst.Items.Clear;

    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 文件名称,ID from S_Attach ';
    Qry.SQL.add('Where 单据名称='+ addYH(bllName));
    Qry.SQL.add('  and 单据号码='+ addYH(bllNo));
    Qry.SQL.add('Order By ID ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sFile := GetSS(Qry,'文件名称');
      if sFile<>'' then begin
        attLst.Items.Add(sFile);
      end;
      Qry.Next;
    end;
    Qry.Close;
    if attLst.Items.Count>0 then attLst.ItemIndex := 0;
  finally
    attLst.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure FreshAttachList_TcxListView(attLst:TcxListView;bllName,bllNo:string);
var
  Qry:TADOQuery;
  sFile:string;
begin
  Qry := TADOQuery.Create(nil);
  try
    attLst.Items.BeginUpdate;
    attLst.Items.Clear;

    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 文件名称,ID from S_Attach ';
    Qry.SQL.add('Where 单据名称='+ addYH(bllName));
    Qry.SQL.add('  and 单据号码='+ addYH(bllNo));
    Qry.SQL.add('Order By ID ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sFile := GetSS(Qry,'文件名称');
      if sFile<>'' then begin
        with attLst.Items.Add do begin
          Caption := sFile;
        end;
      end;
      Qry.Next;
    end;
    Qry.Close;
    if attLst.Items.Count>0 then attLst.ItemIndex := 0;
  finally
    attLst.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure FreshAttachList(attLst:TObject;bllName,bllNo:string);
begin
  if attLst is TListBox then begin
    FreshAttachList_TListBox(TListBox(attLst),bllName,bllNo);
  end else
  if attLst is TcxListView then begin
    FreshAttachList_TcxListView(TcxListView(attLst),bllName,bllNo);
  end;
end;

procedure AddAttachFile_TListBox(attLst:TListBox;bllName,bllNo:string);
var
  Qry:TADOQuery;
  sFile:string;
  Dlg:TOpenDialog;
  Idx,FSize:Integer;
begin
  Dlg:=TOpenDialog.Create(nil);
  Dlg.Options := [ofHideReadOnly,ofAllowMultiSelect,ofEnableSizing];
  if Dlg.Execute=False then begin
    Dlg.Free;
    Exit;
  end;
  
  Qry := TADOQuery.Create(nil);
  try
    attLst.Items.BeginUpdate;
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * from S_Attach ';
    Qry.SQL.add('Where ID=0 ');
    Qry.Open;

    try
      for Idx := 0 to Dlg.Files.Count-1 do begin
        sFile := Dlg.Files.Strings[idx];
        CheckValidFileName(sFile); //检查文件名是否有特殊字符，如果有，重命名
        //检查文件大小，是否尺寸过大
        FSize := MyGetFileSize(sFile);
        if FSize>MaxFileSize then begin
          MessageBeep(500);
          MessageError(Format('文件尺寸过大(超过%dK)，禁止上传至服务器！'#13+'当前文件尺寸:%dK.',[MaxFileSize div 1024,FSize  div 1024]));
          Continue;
        end;
        Qry.Append;
        SampleData(Qry,'单据名称',bllName);
        SampleData(Qry,'单据号码',bllNo);
        SampleData(Qry,'文件名称',ExtractFileName(sFile));
        SampleData(Qry,'上传人',PuserName);
        SampleData(Qry,'上传日期',Now,True);
        TBlobField(Qry.FieldByName('文件内容')).LoadFromFile(sFile);
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
        attLst.Items.Add(ExtractFileName(sFile));
      end;
    except
      ShowADOCError();
    end;
  finally
    attLst.Items.EndUpdate;
    Qry.Free;
    Dlg.Free;
  end;
end;

procedure AddAttachFile_TcxListView(attLst:TcxListView;bllName,bllNo:string);
var
  Qry:TADOQuery;
  sFile:string;
  Dlg:TOpenDialog;
  Idx,FSize:Integer;
begin
  Dlg:=TOpenDialog.Create(nil);
  Dlg.Options := [ofHideReadOnly,ofAllowMultiSelect,ofEnableSizing];
  if Dlg.Execute=False then begin
    Dlg.Free;
    Exit;
  end;
  
  Qry := TADOQuery.Create(nil);
  try
    attLst.Items.BeginUpdate;
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * from S_Attach ';
    Qry.SQL.add('Where ID=0 ');
    Qry.Open;

    try
      for Idx := 0 to Dlg.Files.Count-1 do begin
        sFile := Dlg.Files.Strings[idx];
        CheckValidFileName(sFile); //检查文件名是否有特殊字符，如果有，重命名
        //检查文件大小，是否尺寸过大
        FSize := MyGetFileSize(sFile);
        if FSize>MaxFileSize then begin
          MessageBeep(500);
          MessageError(Format('文件尺寸过大(超过%dK)，禁止上传至服务器！'#13+'当前文件尺寸:%dK.',[MaxFileSize div 1024,FSize  div 1024]));
          Continue;
        end;
        Qry.Append;
        SampleData(Qry,'单据名称',bllName);
        SampleData(Qry,'单据号码',bllNo);
        SampleData(Qry,'文件名称',ExtractFileName(sFile));
        SampleData(Qry,'上传人',PuserName);
        SampleData(Qry,'上传日期',Now,True);
        TBlobField(Qry.FieldByName('文件内容')).LoadFromFile(sFile);
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
        with attLst.Items.Add do begin
          Caption := ExtractFileName(sFile);
        end;
      end;
    except
      ShowADOCError();
    end;
  finally
    attLst.Items.EndUpdate;
    Qry.Free;
    Dlg.Free;
  end;
end;

function AddFxAttachFile(bllName,DDHNo,FxAttFile:string):Boolean;   //添加分箱附件文件
var
  Qry:TADOQuery;
  sName,sSQL:string;
begin
  Result:=False;
  if bllName='' then bllName:='生产传递单';
  sName:=ExtractFileName(FxAttFile);
  sSQL:=Format('DELETE FROM S_Attach WHERE 单据名称=''%s'' AND 单据号码=''%s'' AND 文件名称=''%s'' ',[bllName,DDHNo,sName]);
  RunSQL(sSQL);  //先删除原有的文件

  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * from S_Attach ';
    Qry.SQL.add('Where ID=0 ');
    Qry.Open;
    try
      Qry.Append;
      SampleData(Qry,'单据名称',bllName);
      SampleData(Qry,'单据号码',DDHNo);
      SampleData(Qry,'文件名称',ExtractFileName(FxAttFile));
      SampleData(Qry,'上传人',PuserName);
      SampleData(Qry,'上传日期',Now,True);
      TBlobField(Qry.FieldByName('文件内容')).LoadFromFile(FxAttFile);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Result:=True;
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure AddAttachFile(attLst:TObject;bllName,bllNo:string;attGrpBox: TAutoGrpBox);
begin
  if attLst is TListBox then begin
    AddAttachFile_TListBox(TListBox(attLst),bllName,bllNo);
  end else
  if attLst is TcxListView then begin
    AddAttachFile_TcxListView(TcxListView(attLst),bllName,bllNo);
  end;
end;

procedure DelAttachFile_TListBox(attLst:TListBox;bllName,bllNo:string);   //删除附件
var
  sFile:string;
  Kdx:Integer;
begin
  Kdx := attLst.ItemIndex;
  if attLst.ItemIndex=-1 then Exit;
  sFile := attLst.Items[attLst.ItemIndex];
  DSQL.Clear;
  DSQL.Add('Delete From S_Attach ');
  DSQL.Add('Where 单据名称='+ addYH(bllName));
  DSQL.add('  and 单据号码='+ addYH(bllNo));
  DSQL.Add('  and 文件名称='+ addYH(sFile));
  try
    attLst.Items.BeginUpdate;
    try
      runSQL(DSQL.Text);
      attLst.Items.Delete(Kdx);
      Kdx := Kdx -1 ;
      if Kdx=-1 then Kdx := 0 ;
      attLst.ItemIndex := Kdx;
    except

    end;
  finally
    attLst.Items.EndUpdate;
  end;
end;

procedure DelAttachFile_TcxListView(attLst:TcxListView;bllName,bllNo:string);   //删除附件
var
  sFile:string;
  Kdx:Integer;
begin
  Kdx := attLst.ItemIndex;
  if Kdx=-1 then Exit;
  sFile := attLst.Items[Kdx].Caption;
  DSQL.Clear;
  DSQL.Add('Delete From S_Attach ');
  DSQL.Add('Where 单据名称='+ addYH(bllName));
  DSQL.add('  and 单据号码='+ addYH(bllNo));
  DSQL.Add('  and 文件名称='+ addYH(sFile));
  try
    attLst.Items.BeginUpdate;
    try
      runSQL(DSQL.Text);
      attLst.Items.Delete(Kdx);
      Kdx := Kdx -1 ;
      if Kdx=-1 then Kdx := 0 ;
      attLst.ItemIndex := Kdx;
    except

    end;
  finally
    attLst.Items.EndUpdate;
  end;
end;


procedure DelAttachFile(attLst:TObject;bllName,bllNo:string);   //删除附件
begin
  if attLst is TListBox then begin
    DelAttachFile_TListBox(TListBox(attLst),bllName,bllNo);
  end else
  if attLst is TcxListView then begin
    DelAttachFile_TcxListView(TcxListView(attLst),bllName,bllNo);
  end;
end;

function DownAttachFile(bllName,bllNo,sName:string;KeepSilense:Boolean):string;  //下载附件
var
  Qry:TADOQuery;
  sDir,sFile,toFile:string;
  Dlg:TSaveDialog;
  Kdx:Integer;
begin
  Dlg:=nil;
  Result := '';
  sFile:=sName;

  sDir := ExtractFilePath(ParamStr(0))+'temp\';
  if DirectoryExists(sDir)=False then MkDir(sDir);

  if KeepSilense=False then begin
    Dlg:= TSaveDialog.Create(Application.MainForm);
    Dlg.InitialDir := sDir;
    Dlg.FileName := sFile;
    if Dlg.Execute=False then begin
      Dlg.Free;
      Exit;
    end;
    toFile := Dlg.FileName;
  end else begin
    toFile := sDir + sFile;
  end;

  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * from S_Attach ';
    Qry.SQL.add('Where 单据名称='+ addYH(bllName));
    Qry.SQL.add('  and 单据号码='+ addYH(bllNo));
    Qry.SQL.add('  and 文件名称='+ addYH(sFile));

    Qry.Open;
    if (Qry.IsEmpty=False) and (Qry.FieldByName('文件内容').IsNull=False) then begin
      TBlobField(Qry.FieldByName('文件内容')).SaveToFile(toFile);
      if KeepSilense=False then  MessageInformation('文件已另存为：'+#13 + toFile);
    end else begin
      if Qry.IsEmpty then MessageError('文件下载失败，附件表中没有数据记录！')
      else if Qry.FieldByName('文件内容').IsNull then
        MessageError('文件下载失败，数据为NULL，可能是附件没有上传成功，请重试！')
    end;
  finally
    Qry.Free;
    if Assigned(Dlg) then Dlg.Free;
  end;
  Result := toFile;
end;

function DownAttachFile(attLst:TObject;bllName,bllNo:string;KeepSilense:Boolean):string;   //删除附件
var
  sFile:string;
  Kdx:Integer;
begin
  Result := '';
  if attLst is TListBox then begin
    Kdx := TListBox(attLst).ItemIndex;
    if Kdx=-1 then begin
      MessageConfirmation('请至少选择一个附件文件！');
      Exit;
    end;
    sFile := TListBox(attLst).Items.Strings[Kdx];
  end else
  if attLst is TcxListView then begin
    Kdx := TcxListView(attLst).ItemIndex;
    if Kdx=-1 then begin
      MessageConfirmation('请至少选择一个附件文件！');
      Exit;
    end;
    sFile := TcxListView(attLst).Items[Kdx].Caption;
  end else begin
    MessageConfirmation('未知的列表控件类型！');
      Exit;
  end;

  Result:=DownAttachFile(bllName,bllNo,sFile,KeepSilense);
end;

function GetAttachCount(bllName,bllNo:string):Integer;
var
  Qry:TADOQuery;
begin
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select Count(1) as attCount from S_Attach ';
    Qry.SQL.add('Where 单据名称='+ addYH(bllName));
    Qry.SQL.add('  and 单据号码='+ addYH(bllNo));

    Qry.Open;

    Result := GetII(Qry,'attCount');
  finally
    Qry.Free;
  end;
end;

procedure OpenAttachFile(aOwner,attLst:TObject;bllName,bllNo:string); //打开附件
var
  sFile:string;
  se:HINST;
begin
  sFile := DownAttachFile(attLst,bllName,bllNo,True);
  LockWindowUpdate(Application.Handle);
  try
    se:=shellexecute(Application.Handle,'open',pchar(sFile),nil,nil,SW_SHOWNORMAL);
    case se of
      0: MessageError('打开文件时内存不足！');
      ERROR_FILE_NOT_FOUND: MessageError(sFile+',文件未发现！');
      ERROR_PATH_NOT_FOUND: MessageError(sFile+',文件路径名错误！');
      ERROR_BAD_FORMAT: MessageError(sFile+',EXE文件无效！');
      SE_ERR_SHARE: MessageError(sFile+',发生共享错误！');
      SE_ERR_ASSOCINCOMPLETE: MessageError(sFile+',文件名不完全或无效！');
      SE_ERR_DDETIMEOUT: MessageError(sFile+',打开超时！');
      SE_ERR_DDEFAIL: MessageError(sFile+',DDE事务失败！');
      SE_ERR_DDEBUSY: MessageError(sFile+',繁忙，正在处理其他DDE事务！');
      SE_ERR_NOASSOC: MessageError(sFile+',无法打开，没有关联的应用程序！');
    end;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure OpenAttachFile(bllName,bllNo,sName:string); overload; //打开附件
var
  sFile:string;
  se:HINST;
begin
  sFile := DownAttachFile(bllName,bllNo,sName,True);
  LockWindowUpdate(Application.Handle);
  try
    se:=shellexecute(Application.Handle,'open',pchar(sFile),nil,nil,SW_SHOWNORMAL);
    case se of
      0: MessageError('打开文件时内存不足！');
      ERROR_FILE_NOT_FOUND: MessageError(sFile+',文件未发现！');
      ERROR_PATH_NOT_FOUND: MessageError(sFile+',文件路径名错误！');
      ERROR_BAD_FORMAT: MessageError(sFile+',EXE文件无效！');
      SE_ERR_SHARE: MessageError(sFile+',发生共享错误！');
      SE_ERR_ASSOCINCOMPLETE: MessageError(sFile+',文件名不完全或无效！');
      SE_ERR_DDETIMEOUT: MessageError(sFile+',打开超时！');
      SE_ERR_DDEFAIL: MessageError(sFile+',DDE事务失败！');
      SE_ERR_DDEBUSY: MessageError(sFile+',繁忙，正在处理其他DDE事务！');
      SE_ERR_NOASSOC: MessageError(sFile+',无法打开，没有关联的应用程序！');
    end;
  finally
    LockWindowUpdate(0);
  end;
end;

function FreshAttDelRight(attLst:TObject;bllName,bllNo:string;DelBtn:TComponent):Boolean;  //刷新返回删除附件按钮的权限
var
  FName,sMan,sCond:string;
  Kdx:Integer;
  CanDel:Boolean;
begin
  Result:=False;
  if BllName='生产传递单-技术' then BllName:='生产传递单';
  if attLst is TListBox then begin
    Kdx := TListBox(attLst).ItemIndex;
    if Kdx=-1 then Exit;
    FName := TListBox(attLst).Items[Kdx];
  end else
  if attLst is TcxListView then begin
    Kdx := TcxListView(attLst).ItemIndex;
    if Kdx=-1 then Exit;
    FName := TcxListView(attLst).Items[Kdx].Caption;
  end;
  if FName='' then Exit;

  CanDel:=False;
  sCond:=Format('文件名称=''%s'' and 单据名称=''%s'' and (单据号码=''%s'' OR 暂存号码=''%s'')',[FName,bllName,bllNo,bllNo]);
  sMan:=GetFldValue('S_Attach','上传人',sCond);
  if sMan=PuserName then begin
    CanDel:=True;
  end;
  if (CanDel=True) and Assigned(DelBtn) then begin
    if DelBtn is TSpeedButton then begin
      TSpeedButton(DelBtn).Enabled:=True;
    end else
    if DelBtn is TButton then begin
      TButton(DelBtn).Enabled:=True;
    end else
    if DelBtn is TBitBtn then begin
      TBitBtn(DelBtn).Enabled:=True;
    end;
  end;
  Result:=CanDel;
end;


end.
