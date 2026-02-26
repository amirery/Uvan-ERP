Unit MyPublic;

Interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Values, Clipbrd, Variants,
  Grids, DbGridEh, DateUtils, IdHashMessageDigest,IdGlobal, IdHash, AutoPnl,Buttons,
  jpeg, ExtCtrls, SyncObjs, WinCrypt,Math, cxGrid;

Type
  TCbmType = (cbLen,cbWid,cbHgt,cbVolume);  //长,宽,高,体积

var
  LockLog:TCriticalSection;
{函数声明区}

Function GetPYIndexChar(HzChar: String): Char; //Add By Pgt
Function SearchPY(SourceStr: String): String; // 返回指定的字符串的拼音索引字符串。 //Add By Pgt
Procedure SetNull(Dset: TDataSet); //设置当前记录的值不为空值
Procedure SetZeroToNull(Dset: TDataSet); //设置当前记录为0值设为空值
function GetDateSeparator():Char;  //获取当前操作系统默认的日期分隔符

function MyPos(s1,S2:string):Integer; overload;
function MyPos(s1,S2,spc:string):Integer; overload;
function MyPosCount(s1,S2:string):Integer;  //获取S2中包含多少个S1

Function GetINI(Const KeyName: String; Const SubName: String; IniFile: String): String;
Function GetINIDef(Const KeyName, SubName: String; IniFile: String; DefValue: String = ''): String;
Function GetINISub(Const KeyName: String; Var OutStringList: TStringList; IniFile: String): String; //字符串
Function SetINI(Const KeyName: String; Const SubName: String; KeyValue: String; IniFile: String): Boolean;
Function DelINI(Const KeyName: String; Const SubName: String; IniFile: String): Boolean;
Function DelINIsub(Const KeyName: String; IniFile: String): Boolean;

Function GetReg(KeyName: String; ValueName: String): String; //获取注册表字符串
Function SetReg(KeyName: String; ValueName: String; SetValue: String): Boolean; //获取注册表字符串

Function GetAppVer(AppFileName: String): String; //得到应用程序版本号
Function EnCode(Const S: String): String; //加密字符串
Function DeCode(Const S: String): String; //解密字符串
Function GetAppMainKey: String; //返回应用程序的主键名

Function FindForm(FormClass: TFormClass): TForm; //寻找窗体
function FindFormClass(ClassName:string):TFormClass;   //根据窗体类别获取窗口类
Procedure OpenAsMDIForm(FormClass: TFormClass; Var fm; AOwner: TComponent; Max: Boolean = True);
Procedure ShowMdiForm(Fm: TForm; aOwner: TComponent = Nil; Max: Boolean = True);
Procedure OpenFormModal(FormClass: TFormClass; Var fm; AOwner: TComponent); //打开或新建窗口

Function ReplaceSQL(OldSQL, TranSQL, KeyWord: String): String; //根据关键字替换指定的SQL代码
Procedure ReplaceSQLSet(ADataSet: TCustomADODataSet; TranSQL: String; KeyWord: String = 'Where'); //根据关键字替换指定的数据集SQL代码
Function AddIntoSQL(OldSQL, IntoSQL: String): String; //向SQL语句插入INTO字句
Function GetSQLKey(SQLStr, KeyWord: String): String; //根据关键字返回内容

Function Repl(ReplStr: String; Count: Integer): String; //重复字符COUNT次
Function SetWidth(Var SetString: String; WantWidth: Integer): String; //设置字符串宽度
Function ReportExist(Var AFile: String): Boolean; //报表文件是否存在

Procedure SetStrToList(FromStr: String; SetList: TStrings; aSpc: Char = ';'); //把字符串转换为列表
Procedure SetStrToListTostr(var FromStr: String;aSpc: Char = ';'); //把字符串转换为列表再转换回字符串
Procedure SetListToStr(var ToStr: String; SetList: TStrings; aSpc: Char = ';'; AddBgnEnd:Boolean=False); //把字符串转换为列表
function ListToString(sList:TStrings; aSpc: Char = ';'):string;  //将列表转换为字符串,中间用分隔符
function ListToArrayString(sList:TStrings):string;   //将字符串转换为数组成字符串

Function SetSttToListStr(FromStr: String; aAddYH: Boolean = True; aSpc: Char = ' '): String; //将字符串转换至列表字符串
Function Str1LikeStr2(Str1, Str2: String): DouBle; //比较两字符串的相似程度
Function IIF(Exption: Boolean; Str1: String; Str2: String = '[]'): String;

Function Year(DateTime: TdateTime): Integer; // 返回年份
Function Month(DateTime: TdateTime): Integer; // 返回月份
Function Day(DateTime: TdateTime): Integer; // 返回日期
Function YearFirstDay(DateTime: TDateTime; MustSpcMonth {必须间隔的月份}: Integer = 0): TDateTime; //返回年度的第一天
Function YearEndDay(DateTime: TDateTime): TDateTime; //返回年度的第一天
Function MonFirstDay(DateTime: TDateTime): TDateTime; //返回月份的第一天
Function MonEndDay(DateTime: TDateTime): TDateTime; //返回月份的最后一天

Function MonthEndDay(DateTime: TdateTime): Integer; //返回月份的最后一天

Function GoMonth(DateTime: TdateTime; GoNum: Integer): TDateTime; // 跳转GONUM月
Function GoMonth2(sYeaMon: string; GoNum: Integer): string; // 跳转GONUM月

Function IsNumber(Var SendStr: String): Boolean; //是否数字字符串
Function IsDate(Var SendStr: String): Boolean; //是否日期字符串
Function IsBoolean(Var SendStr: String): Boolean; //是否逻辑字符串
Function LeftWith0(No, Count: Integer): String; //对整数前置0返回字符串
function LeftStr(SouStr:string;Count:Integer):string;   //返回字符串的左侧n个字符
function RightStr(SouStr:string;Count:Integer):string;  //返回字符串的右侧n个字符

Procedure FreshComboBoxFromIni(ComboBox: TCustomComboBox; Const KeyName, SubName, IniFile: String); //从Ini文件中更新列表
Procedure UpdateListIni(ItemStr: String; ComboBox: TCustomComboBox; Const KeyName, SubName, IniFile: String); //从更新Ini文件中列表

Procedure SetGridColor(Grid: TDbGridEh; IsOnlyView: Boolean = False);

Procedure CopyTo(CopyStr: String;Force:Boolean=False;ShowDlg:Boolean=False); overload; //把字符串复制至剪切板
Procedure CopyTo(CopyStr: String;E: Exception); overload; //把字符串复制至剪切板,并显示错误信息

Function MyFormatFloat(FormatStr: String; Value: Extended): String;

Function GetIpAddress: String; //获取本机IP地址
Function GetComputerName(toUpperCase:Boolean=True): String; //获取本机名称

Function ZConvertSQLFmt(Var TS: TStrings): String; //将 列表TStrings 的内容 默许成 sql格式
Function ZConvertIDSQLFmt(Var TS: TStrings): String; //将 列表TStrings 的内容 默许成 sql格式
Function ZAddPrefix(OldS: String; MaxDigit: integer; PrefixChar: String = '0'; AsPostfix: Boolean = False): String; //增加前缀 //最后一个是判断是否作为后缀
Function MyInputBox(Const ACaption, APrompt, ADefault: String): String;
Function InputDlg(Const ACaption, APrompt: String; Var Value: String): Boolean; //被MyInputBox调用
Function GetAveCharSize(Canvas: TCanvas): TPoint;
function SpcStrings(sList:TStrings;defaSpc:string=';'):string;   //给sList.Text加上分隔符

Function OnlyRegCode(CompanyName: String): String; //生成简单注册码
function GetDefaLeft(addSH:Boolean=True):string;   //生成号码的左部分
Function GetAppIsRuning(AppCaption: String): Boolean; //返回应用程序是否运行
function GetWinSystemDir:string;      //获取WINDOWS的SYSTEM目录
function GetWindowsDir:string;      //获取WINDOWS的目录
Function MyGetFileSize(FileName: TFileName): Integer; //获取文件的小写
function GetException(ShowIt:Boolean=False):string;   //获取错误信息

function MessageYesNo(msgString:string):Integer;  //返回YesNOCancel的返回值
function MessageYesCancel(msgString:string;DefaultButton: TMsgDlgBtn=mbYes):Integer;  //返回YesNOCancel的返回值
procedure MessageWarning(msgString:string);  //显示警告框
procedure MessageError(msgString:string);  //显示错误框
procedure MessageInformation(msgString:string);  //显示信息框
procedure MessageConfirmation(msgString:string);  //显示校对框

procedure DeleteFileAllowUNDO(SFile:string);  //将文件删除至回收站中

function GetNextMon(sMon:string):string;  //获取当前会计月份的下一个月份
function GetPrevMon(sMon:string):string;  //获取当前会计月份的上一个月份
function TranSizeToCBM(StrSize:string;BoxCnt:Double;var vLen,vWid,vHgt:Integer):Double; overload;   //根据纸箱尺寸换算成体积
function TranSizeToCBM(StrSize:string;BoxCnt:Double):Double;  overload;  //根据纸箱尺寸换算成体积

procedure CheckValidFileName(var sFileName:string); //检查文件名是否有特殊字符，如果有，重命名
function MyStrToFloatDef(sStr:string;vValue:Double=0):Double;  //我的字符串转数字
function RoundFloat(f:Double;i:integer):Double;   //浮点数四舍五入
function GetUUID: string;  //生成UUID/GUID
function GetMD5Code(SouStr:string):string;  //根据字符串32位 MD5码
function GetMD5Code16(SouStr:string):string;  //根据字符串16位 MD5码
procedure rePosPanelToolBtn(Pnl:TAutoPanel);  //重置面板上的按钮列表
function VartoBoolean(V:Variant):Boolean;
function VartoFloat(V:Variant):Double;

function GetBllNameByHtCate(HTCate:string):string;  //根据合同类型返回单据名称  --采购加工合同

function ExtractFileNameShort(const FileName: string): string;  //不包含扩展名
function IncString(MaxStr:string):string;   //对字符串自动加1

procedure PicDrawText(var Strm:TStream;sTxt:string;ShadowWidth:Integer=0;FontName:string='System';FontSize:Integer=36); overload; //在图片上画透明文字
procedure PicDrawText(toImg:TImage;sTxt:string;ShadowWidth:Integer=0;FontName:string='System';FontSize:Integer=36); overload; //在图片上画透明文字

function GetJSONKeyValue(jsMsg,jsKey:string):string;  //返回JSON中的某字段的值

function toS(vi:Integer):string;  overload;  //整数转字符串
function toS(vf:Double):string;   overload;   //浮点数转字符串
function toS(vf:Variant):string;  overload;   //转字符串
function toI(vs:Variant):Integer;     //转整
function toF(vs:Variant):Double;     //转浮点
function toB(vs:Variant):Boolean;     //转Boolean
function toD(vs:Variant):TDateTime;     //转日期
function nullDate():TDateTime;         //返回空白日期
function InArray(ChkItem:string;StrArr:array of string):Boolean;   //overload;  //检查是否在数组中
function ArrayInDex(ChkItem:string;StrArr:array of string):Integer;   //overload;  //检查项目在数组中的序号
function RoundTo(vs:Variant;decial:Integer=2):Double;   //四舍五入保留几位小点
procedure GetWeekDates(const AYear, AWeek: Word; out AStartDate, AEndDate: TDateTime);   //获取某年某周的日期起止
function GetWeekDayCap(AYear:Integer;Fld:string):string; overload;  //获取日期字段是周几,并返回标题周几
function GetWeekDayCap(DRQ:TDateTime):string; overload;  //获取日期字段是周几,并返回标题周几

procedure WriteLog(Loginfo: string); //写入日志

function AnsiToUTF8(const S: AnsiString): UTF8String;
function UTF8ToAnsi(const S: UTF8String): AnsiString;

function ActiveControlIsTcxGrid(Ctl:TWinControl):Boolean;   //控件的主体是否是TCxGrid控件


Implementation

uses Show_Error, Sv_Data, RM_class;

Const
  Base64: String = '23456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz~#%&*+-';
  UnBase64: Array[0..255] Of byte =
  (128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //0-15
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //16-31
    128, 128, 128, 58, 128, 59, 60, 128, 128, 128, 61, 62, 128, 63, 128, 128, //32-47
    128, 128, 0, 1, 2, 3, 4, 5, 6, 7, 128, 128, 128, 128, 128, 128, //48-63
    128, 8, 9, 10, 11, 12, 13, 14, 15, 128, 16, 17, 18, 19, 20, 128, //64-79
    21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 128, 128, 128, 128, 128, //80-95
    128, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 128, 43, 44, 45, //96-111
    46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 128, 128, 128, 57, 128, //112-127
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //128-143
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //144-159
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //160-175
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //176-191
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //192-207
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //208-223
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, //224-239
    128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128); //240-255

Function GetPYIndexChar(HzChar: String): Char;
Begin
  Case WORD(hzchar[1]) Shl 8 + WORD(hzchar[2]) Of
    $B0A1..$B0C4: result := 'A';
    $B0C5..$B2C0: result := 'B';
    $B2C1..$B4ED: result := 'C';
    $B4EE..$B6E9: result := 'D';
    $B6EA..$B7A1: result := 'E';
    $B7A2..$B8C0: result := 'F';
    $B8C1..$B9FD: result := 'G';
    $B9FE..$BBF6: result := 'H';
    $BBF7..$BFA5: result := 'J';
    $BFA6..$C0AB: result := 'K';
    $C0AC..$C2E7: result := 'L';
    $C2E8..$C4C2: result := 'M';
    $C4C3..$C5B5: result := 'N';
    $C5B6..$C5BD: result := 'O';
    $C5BE..$C6D9: result := 'P';
    $C6DA..$C8BA: result := 'Q';
    $C8BB..$C8F5: result := 'R';
    $C8F6..$CBF9: result := 'S';
    $CBFA..$CDD9: result := 'T';
    $CDDA..$CEF3: result := 'W';
    $CEF4..$D188: result := 'X';
    $D1B9..$D4D0: result := 'Y';
    $D4D1..$D7F9: result := 'Z';
    Else
      Result := 'Z'; //SeekSpecialHzPy(HzChar);
  End;
End;

Function SearchPY(SourceStr: String): String; // 返回指定的字符串的拼音索引字符串。
Var
  i: integer;
  hzchar, PyStr, OnlyHzStr, NotHzStr: String;
Begin
  SourceStr := Trim(SourceStr);
  OnlyHzStr := ''; //汉字字符串
  NotHzStr := ''; //非汉字符串
  For i := 1 To Length(SourceStr) Do Begin
    If Word(SourceStr[i]) >= 128 Then
      OnlyHzStr := OnlyHzStr + SourceStr[i]
    Else
      NotHzStr := NotHzStr + SourceStr[i];
  End;

  PyStr := '';
  For i := 1 To (Length(OnlyHzStr) Div 2) Do Begin
    Hzchar := OnlyHzStr[2 * i - 1] + OnlyHzStr[2 * i];
    PyStr := PyStr + UpperCase(GetPYIndexChar(HzChar));
  End;
  PyStr := Trim(PyStr) + Trim(NotHzStr);
  Result := PyStr;
End;

function MyPos(s1,S2:string):Integer;  overload;
begin
  Result := Pos(LowerCase(s1),LowerCase(s2));
end;

function MyPos(s1,S2,spc:string):Integer; overload;
begin
  s1:=spc+s1+spc;
  s2:=spc+s2+spc;
  Result := MyPos(s1,S2);
end;

function MyPosCount(s1,S2:string):Integer;  //获取S2中包含多少个S1
var
  Cnt:Integer;
  oldS2,NewS2:string;
begin
  Cnt:=0;
  oldS2:=S2;
  while (s1>'') do Begin
    NewS2 := StringReplace(oldS2,s1,'',[rfIgnoreCase]);
    if SameText(NewS2,oldS2)=True then begin
      Break;
    end else begin
      Inc(Cnt);
      oldS2 := NewS2;
    end;
  End;
  Result := Cnt;
end;

Procedure SetNull(Dset: TDataSet);
Var
  i: Integer;
Begin
  If DSet.Active=False then Exit;
  For i := 0 To Dset.FieldCount - 1 Do Begin
    Application.ProcessMessages;
    If Dset.Fields[i].IsNull Then Begin
      Dset.Edit;
      Case Dset.Fields[i].DataType Of
        ftString: Dset.Fields[i].Value := '';
        ftInteger: Dset.Fields[i].Value := 0;
        ftBoolean: Dset.Fields[i].Value := False;
        ftFloat: Dset.Fields[i].Value := 0;
        ftDateTime: ;
        ftBcd: Dset.Fields[i].Value := 0.0;
      End;
    End;
  End;
End;

Procedure SetZeroToNull(Dset: TDataSet); //设置当前记录为0值设为空值
Var
  i: Integer;
Begin
  If DSet.Active=False then Exit;
  For i := 0 To Dset.FieldCount - 1 Do Begin
    Application.ProcessMessages;
    if Dset.Fields[i].DataType in [ftFloat,ftBCD] then begin
      if Dset.Fields[i].AsFloat=0 then begin
        Dset.Edit;
        Dset.Fields[i].Clear;
      end;
    end;
  End;
End;

function GetDateSeparator():Char;  //获取当前操作系统默认的日期分隔符
var
  SysFrset: TFormatSettings;
begin
  GetLocaleFormatSettings(GetUserDefaultLCID, SysFrset);
  Result:=SysFrset.DateSeparator;  //DateSeparator当前系统日期分隔符
end;

Function GetAppVer(AppFileName: String): String; //得到应用程序版本号
Var
  myHandle, Size: DWORD;
  RezBuffer: String;
  FileInfoBuffer: PVSFixedFileInfo;
  FileName: String;
Begin
  Result := '';
  if AppFileName='' then AppFileName := ParamStr(0);
  
  FileName := AppFileName;
  Size := GetFileVersionInfoSize(PChar(FIleName), myHandle);
  If Size <= 0 Then
    Exit;
  SetLength(RezBuffer, Size);
  If Not GetFileVersionInfo(PChar(FIleName), myhandle, Size, PChar(RezBuffer)) Then
    Exit;
  If Not VerQueryValue(Pchar(RezBuffer), '\', pointer(FileInfoBuffer), Size) Then
    Exit;
  If Size < SizeOf(TVSFixedFileInfo) Then
    Exit;
  With FileInfoBuffer^ Do
    Result := Format('%d.%d.%d.%d', [HIWORD(dwFileVersionMS), LOWORD(dwFileVersionMS),
      HIWORD(dwFileVersionLS), LOWORD(dwFileVersionLS)]);
End;

Function Repl(ReplStr: String; Count: Integer): String;
Var
  i: Integer;
  R: String;
Begin
  R := '';
  For i := 1 To Count Do
    R := R + ReplStr;
  Result := R;
End;

Function SetWidth(Var SetString: String; WantWidth: Integer): String; //设置字符串宽度
Var
  i, Wid: Integer;
Begin
  Result := SetString;
  If Length(SetString) >= WantWidth Then
    Exit;
  Wid := Length(SetString);
  For i := Wid To WantWidth Do
    SetString := SetString + ' ';
  Result := SetString;
End;

Function EnCode(Const S: String): String; //加密字符串
Var
  s4: String;
  i, j, k: integer;
  b: byte;
Begin
  Result := '';
  SetLength(s4, 4);
  b := 0;
  i := 1;
  j := 2;
  k := 2;
  While i <= length(s) Do Begin
    b := b Or ((ord(s[i]) And $C0) Shr k);
    inc(k, 2);
    s4[j] := Base64[(ord(s[i]) And $3F) + 1];
    inc(i);
    inc(j);
    If j > 4 Then Begin
      s4[1] := Base64[b + 1];
      b := 0;
      j := 2;
      k := 2;
      Result := Result + s4;
    End;
  End;
  If j <> 2 Then Begin // Flush data in s4.
    s4[j] := '.';
    s4[1] := Base64[b + 1];
    Result := Result + s4;
    SetLength(Result, Length(Result) - (4 - j));
  End
  Else
    Result := Result + '.';
End;

Function DeCode(Const S: String): String; //解密字符串
Var
  i, j, k: integer;
  b: byte;
Begin
  Result := '';
  b := 0;
  i := 1;
  j := 0;
  k := 0;
  While (i <= length(s)) And (s[i] <> '.') Do Begin
    If j = 0 Then Begin
      b := UnBase64[ord(s[i])];
      k := 2;
    End
    Else Begin
      Result := Result + chr(UnBase64[ord(s[i])] Or ((b Shl k) And $C0));
      inc(k, 2);
    End;
    inc(j);
    j := j And 3;
    inc(i);
  End;
End;

Function FindForm(FormClass: TFormClass): TForm; //寻找窗体
Var
  i: Integer;
Begin
  Result := Nil;
  For i := 0 To Screen.FormCount - 1 Do Begin
    If Screen.Forms[i].ClassType = FormClass Then Begin
      Result := Screen.Forms[i];
      Break;
    End;
  End;
End;

function FindFormClass(ClassName:string):TFormClass;   //根据窗体类别获取窗口类
var
  Idx:Integer;
begin
  Result:=nil;
  for Idx := 0 to Application.ComponentCount -1 do begin

  end;
end;

Procedure OpenAsMDIForm(FormClass: TFormClass; Var fm; AOwner: TComponent; Max: Boolean = True); //以MDI子窗口打开或新建
Var
  i: integer;
  Child, OForm: TForm;
  OldCursor: TCursor;
Begin
  OldCursor := Screen.Cursor;
  Screen.Cursor := CrHourGlass;
  For i := 0 To Screen.FormCount - 1 Do begin
    If Screen.Forms[i].ClassType = FormClass Then Begin
      Application.ProcessMessages;
      Child := Screen.Forms[i];
      If Child.WindowState = wsMinimized Then
        ShowWindow(Child.handle, SW_SHOWNORMAL)
      Else
        If Child.WindowState = wsMaximized Then
        ShowWindow(Child.handle, SW_SHOWMAXIMIZED)
      Else
        ShowWindow(Child.handle, SW_SHOWNA);
      If (Not Child.Visible) Then Begin
        If Child.FormStyle <> FsMdiChild Then
          Child.FormStyle := fsMDIChild;
        Child.Visible := True;
      End;
      Child.BringToFront;
      Child.Setfocus;
      TForm(fm) := Child;
      Screen.Cursor := OldCursor;
      Exit;
    End;
  end;
  Child := TForm(FormClass.NewInstance);
  TForm(fm) := Child;
  Child.Create(AOwner);
  If (Child.FormStyle <> FsMdiChild) And (Not Child.Visible) Then
    CHild.FormStyle := fsMDIChild;

  If Child.WindowState = wsMinimized Then
    ShowWindow(Child.handle, SW_SHOWNORMAL)
  Else
    If Child.WindowState = wsMaximized Then Begin
    ShowWindow(Child.handle, SW_SHOWMAXIMIZED);
  End
  Else
    ShowWindow(Child.handle, SW_SHOWNA);
  If (Not Child.Visible) Then
    Child.Visible := True;

  If Max And (aOwner Is TForm) Then Begin
    oForm := aOwner As TForm;
    Child.Height := OForm.ClientHeight - 50;
    Child.Width := OForm.ClientWidth - 6;
    Child.Top := 0;
    Child.Left := 0;
  End;

  Screen.Cursor := OldCursor;
  Child.BringToFront;
  Child.Setfocus;
End;

Procedure ShowMdiForm(Fm: TForm; aOwner: TComponent = Nil; Max: Boolean = True);
Var
  oForm: TForm;
Begin
  If Not Assigned(Fm) Then Exit;
  If Not Assigned(aOwner) Then aOwner := Application.MainForm;
  If (Fm.FormStyle <> FsMdiChild) And (Not Fm.Visible) Then
    Fm.FormStyle := fsMDIChild;

  Case Fm.WindowState Of
    wsMinimized: ShowWindow(Fm.handle, SW_SHOWNORMAL);
    wsMaximized: ShowWindow(Fm.handle, SW_SHOWNORMAL);
    Else
      ShowWindow(Fm.handle, SW_SHOWNA);
  End;

  If (aOwner Is TForm) and Max Then Begin
    oForm := aOwner As TForm;
    Fm.Height := OForm.ClientHeight - 50;
    Fm.Width := OForm.ClientWidth - 6;
    Fm.Top := 0;
    Fm.Left := 0;
  End;
  Fm.BringToFront;
  Fm.Setfocus;

End;

Procedure OpenFormModal(FormClass: TFormClass; Var fm; AOwner: TComponent); //打开或新建窗口
Var
  i: Integer;
  Child: TForm;
  OldCursor: TCursor;
Begin
  OldCurSor := Screen.Cursor;
  Screen.Cursor := CrHourGlass;
  For i := 0 To Screen.FormCount - 1 Do
    If Screen.Forms[i].ClassType = FormClass Then Begin
      Application.ProcessMessages;
      Child := Screen.Forms[i];
      If Child.WindowState = wsMinimized Then
        ShowWindow(Child.handle, SW_SHOWNORMAL)
      Else
        If Child.WindowState = wsMaximized Then
        ShowWindow(Child.handle, SW_SHOWMAXIMIZED)
      Else
        ShowWindow(Child.handle, SW_SHOWNA);
      If (Not Child.Visible) Then
        Child.Visible := True;
      Child.BringToFront;
      Child.Setfocus;
      TForm(fm) := Child;
      Screen.Cursor := OldCursor;
      Exit;
    End;
  Child := TForm(FormClass.NewInstance);
  TForm(fm) := Child;
  Child.Create(AOwner);
  Screen.Cursor := OldCursor;
  Child.ShowModal;
  Child.Free;
End;

Procedure ReplaceSQLSet(ADataSet: TCustomADODataSet; TranSQL: String; KeyWord: String = 'Where'); //根据关键字替换指定的数据集SQL代码
Var
  Qry: TAdoQuery;
  Dst: TAdoDataSet;
  SQLStr: String;
Begin
  If Trim(KeyWord) = '' Then KeyWord := 'Where';
  If aDataSet Is TAdoQuery Then Begin
    Qry := aDataSet As TAdoQuery;
    SQLStr := Trim(Qry.SQL.Text);
    SQLStr := ReplaceSQL(SQLStr, TranSQL, KeyWord);
    If Qry.Active Then Qry.Close;
    Qry.SQL.Text := SQLStr;
  End;
  If aDataSet Is TAdoDataSet Then Begin
    Dst := aDataSet As TAdoDataSet;
    SQLStr := Trim(Dst.CommandText);
    SQLStr := ReplaceSQL(SQLStr, TranSQL, KeyWord);
    If Dst.Active Then Dst.Close;
    Dst.CommandText := SQLStr;
  End;
End;

Function ReplaceSQL(OldSQL, TranSQL, KeyWord: String): String;
Var
  S: String;
  FromAt, WhereAt, GroupAt, OrderAt: Integer;
  FromEnd, WhereEnd, GroupEnd, SelectEnd: Integer;
  SelectSQL, FromSQL, WhereSQL, GroupSQL, OrderSQL: String;
  ReturnSQL: String;
  i: Integer;
Begin
  S := TranSQL;
  TranSQL := '';
  For i := 1 To Length(s) Do Begin
    If s[i] = '"' Then
      TranSQL := TranSQL + ''''
    Else
      TranSQL := TranSQL + S[i];
  End;
  SelectSQl := '';
  FromSQL := '';
  WhereSQL := '';
  GroupSQL := '';
  OrderSQL := '';
  Result := OldSQL;
  OldSQL := Trim(OldSQL);
  If OldSQL = '' Then
    Exit;
  S := UpperCase(OldSQL);
  FromAt := Pos('FROM ', S);
  WhereAt := Pos('WHERE ', S);
  GroupAt := Pos('GROUP ', S);
  OrderAt := Pos('ORDER ', S);

  If WhereAt > 0 Then
    FromEnd := WhereAt
  Else
    If GroupAt > 0 Then
    FromEnd := GroupAt
  Else
    If OrderAt > 0 Then
    FromEnd := OrderAt
  Else
    FromEnd := Length(S) + 1;
  If FromAt > 0 Then
    FromSQL := Copy(OldSQL, FromAt, FromEnd - FromAt);
  FromSQL := Trim(FromSQL);
  If FromSQL <> '' Then
    FromSQL := ' ' + FromSQL;

  If GroupAt > 0 Then
    WhereEnd := GroupAt
  Else
    If OrderAt > 0 Then
    WhereEnd := OrderAt
  Else
    WhereEnd := Length(s) + 1;
  If WhereAt > 0 Then
    WhereSQL := Copy(OldSQL, WhereAt, WhereEnd - WhereAt);
  WhereSQL := Trim(WhereSQL);
  If WhereSQL <> '' Then
    WhereSQL := ' ' + WhereSQL;

  If GroupAt > 0 Then Begin
    If OrderAt > 0 Then
      GroupEnd := OrderAt
    Else
      GroupEnd := Length(S) + 1;
    GroupSQL := Copy(OldSQL, GroupAt, GroupEnd - GroupAt);
  End;
  GroupSQL := Trim(GroupSQL);
  If GroupSQL <> '' Then
    GroupSQL := ' ' + GroupSQL;

  If OrderAt > 0 Then
    OrderSQL := Copy(OldSQL, OrderAt, Length(OldSQL) + 1 - OrderAt);
  OrderSQL := Trim(OrderSQL);
  If OrderSQL <> '' Then
    OrderSQL := ' ' + OrderSQL;

  SelectEnd := 0;
  If FromAt > 0 Then
    SelectEnd := FromAt - 1;
  If SelectEnd = 0 Then
    SelectEnd := Length(OldSQL);
  SelectSQL := Trim(Copy(OldSQL, 1, SelectEnd));

  KeyWord := Trim(UpperCase(KeyWord));
  TranSql := ' ' + Trim(TranSQL) + ' ';
  If KeyWord = 'SELECT' Then
    SelectSQL := TranSQL
  Else
    If KeyWord = 'FROM' Then
    FromSQL := TranSQL
  Else
    If KeyWord = 'WHERE' Then Begin
    If (Pos('WHERE ', UpperCase(Trim(TranSQL))) <> 1) And (Trim(TranSQL) <> '') Then
      TranSQL := ' Where ' + Trim(TranSQL);
    WhereSQL := TranSQL;
  End
  Else
    If KeyWord = 'GROUP' Then
    GroupSQL := TranSQL
  Else
    If KeyWord = 'ORDER' Then
    OrderSQL := TranSQL;

  ReturnSQL := Trim(SelectSQL + FromSQL + WhereSQL + GroupSQL + OrderSQL);
  If Copy(OldSQL, Length(OldSQL), 1) = ';' Then Begin
    If Copy(ReturnSQL, Length(ReturnSQL), 1) = ';' Then
      ReturnSQL := ReturnSQL + ';';
  End;
  ReturnSQL := Trim(ReturnSQL);
  Result := ReturnSQL;
End;

Function ReportExist(Var AFile: String): Boolean; //报表文件是否存在
Var
  TestFile, TestFile2, RptFile: String;
  SearchPathList:TStrings;
  Idx:Integer;
Begin
  Result := False;
  If Trim(AFile) = '' Then Exit;
  if FileExists(AFile) then begin
    Result:=True;
    Exit;
  end;
  SearchPathList:=TStringList.Create;

  SearchPathList.Add(ExtractFilePath(Application.ExeName));
  if Trim(DisignPath{程序的设计路径})<>'' then begin
    if Copy(DisignPath,Length(DisignPath),1)<>'\' then
      DisignPath:=DisignPath+'\';
    SearchPathList.Add(DisignPath);
  end;

  TestFile:=ExtractFileName(AFile);
  TestFile := ChangeFileExt(TestFile, '.RMF');
  TestFile2 := ChangeFileExt(TestFile, '.RLS');

  RptFile:='';
  for Idx:=0 to SearchPathList.Count-1 do begin
    RptFile:=SearchPathList.Strings[Idx]+'Report\'+TestFile;
    if FileExists(RptFile) then Break;
    RptFile:=SearchPathList.Strings[Idx]+'Report\'+TestFile2;
    if FileExists(RptFile) then Break;
    RptFile:=SearchPathList.Strings[Idx]+'Reports\'+TestFile;
    if FileExists(RptFile) then Break;
    RptFile:=SearchPathList.Strings[Idx]+'Reports\'+TestFile2;
    if FileExists(RptFile) then Break;
    RptFile:='';    //如果文件存在,此代码不会执行
  end;
  Result:=RptFile<>'';
  if Result then AFile:=RptFile;
  SearchPathList.Free;
End;


Function GetINI(Const KeyName: String; Const SubName: String; IniFile: String): String;
Var
  MyIni: TiniFile;
Begin {从INI文件中提取数据}
  If (Trim(KeyName) = '') Or (Trim(SubName) = '') Then Begin
    Result := '';
    Exit;
  End;
  If IniFile = '' Then
    IniFile := 'System.Ini';
  If Pos(UpperCase('.'), UpperCase(IniFile)) = 0 Then
    IniFile := IniFile + '.ini';
  If Pos('\', IniFile) = 0 Then
    IniFile := ExtractFilePath(Application.ExeName) + IniFile;
  MyIni := TiniFile.Create(IniFile);
  Result := Trim(MyIni.ReadString(KeyName, SubName, ''));
  MyIni.Destroy;
End;

Function GetINIDef(Const KeyName, SubName: String; IniFile: String; DefValue: String = ''): String;
Var
  MyIni: TiniFile;
  GetValue: String;
Begin {从INI文件中提取数据}
  If (Trim(KeyName) = '') Or (Trim(SubName) = '') Then Begin
    Result := DefValue;
    Exit;
  End;
  If IniFile = '' Then
    IniFile := 'System.Ini';
  If Pos(UpperCase('.'), UpperCase(IniFile)) = 0 Then
    IniFile := IniFile + '.ini';
  If Pos('\', IniFile) = 0 Then
    IniFile := ExtractFilePath(Application.ExeName) + IniFile;
  MyIni := TiniFile.Create(IniFile);
  GetValue := Trim(MyIni.ReadString(KeyName, SubName, ''));
  If GetValue = '' Then Begin
    GetValue := DefValue;
    MyIni.WriteString(KeyName, SubName, DefValue);
  End;
  Result := Trim(GetValue);
  MyIni.Free;
End;

Function GetINISub(Const KeyName: String; Var OutStringList: TStringList; IniFile: String): String; //字符串
Var
  MyIni: TiniFile;
  Restr: String;
  i: Integer;
Begin {从INI文件中提取数据}
  If (Trim(KeyName) = '') Then Begin
    Result := '';
    Exit;
  End;
  If IniFile = '' Then
    IniFile := 'System.Ini';
  If Pos(UpperCase('.'), UpperCase(IniFile)) = 0 Then
    IniFile := IniFile + '.ini';
  If Pos('\', IniFile) = 0 Then
    IniFile := ExtractFilePath(Application.ExeName) + IniFile;
  MyIni := TiniFile.Create(IniFile);
  MyIni.ReadSection(KeyName, OutStringList);
  Restr := '';
  For i := 0 To OutStringList.Count - 1 Do
    Restr := Restr + OutStringList[i] + ';';
  Result := Restr;
  MyIni.Free;
End;

Function SetINI(Const KeyName: String; Const SubName: String; KeyValue: String; IniFile: String): Boolean;
Var
  MyIni: TiniFile;
Begin {写入数据至INI文件中}
  If (Trim(KeyName) = '') Or (Trim(SubName) = '') Then Begin
    Result := False;
    Exit;
  End;
  If IniFile = '' Then
    IniFile := 'System.Ini';
  If Pos(UpperCase('.'), UpperCase(IniFile)) = 0 Then
    IniFile := IniFile + '.ini';
  If Pos('\', IniFile) = 0 Then
    IniFile := ExtractFilePath(Application.ExeName) + IniFile;
  MyIni := Nil;
  Try
    MyIni := TiniFile.Create(IniFile);
    MyIni.WriteString(KeyName, SubName, KeyValue);
  Except
    Result := False;
    MyIni.Free;
    Exit;
  End;
  Result := True;
  MyIni.Free;
End;

Function DelINI(Const KeyName: String; Const SubName: String; IniFile: String): Boolean;
Var
  MyIni: TiniFile;
Begin {从INI文件中提取数据}
  If (Trim(KeyName) = '') Or (Trim(SubName) = '') Then Begin
    Result := False;
    Exit;
  End;
  If IniFile = '' Then
    IniFile := 'System.Ini';
  If Pos(UpperCase('.'), UpperCase(IniFile)) = 0 Then
    IniFile := IniFile + '.ini';
  If Pos('\', IniFile) = 0 Then
    IniFile := ExtractFilePath(Application.ExeName) + IniFile;
  MyIni := TiniFile.Create(IniFile);
  MyIni.DeleteKey(KeyName, SubName);
  Result := MyIni.ValueExists(KeyName, SubName);
  MyIni.Free;
End;

Function DelINIsub(Const KeyName: String; IniFile: String): Boolean;
Var
  MyIni: TiniFile;
Begin {从INI文件中提取数据}
  If (Trim(KeyName) = '') Then Begin
    Result := False;
    Exit;
  End;
  If IniFile = '' Then
    IniFile := 'System.Ini';
  If Pos(UpperCase('.'), UpperCase(IniFile)) = 0 Then
    IniFile := IniFile + '.ini';
  If Pos('\', IniFile) = 0 Then
    IniFile := ExtractFilePath(Application.ExeName) + IniFile;
  MyIni := TiniFile.Create(IniFile);
  MyIni.EraseSection(KeyName);
  Result := MyIni.SectionExists(KeyName);
  MyIni.Free;
End;

Function GetReg(KeyName: String; ValueName: String): String; //获取注册表字符串
Var
  Reg: TRegistry;
Begin
  Result := '';
  Reg := TRegistry.Create;
  Reg.RootKey := HKEY_LOCAL_MACHINE;
  If Trim(KeyName) = '' Then Begin
    If Trim(DefaultRegKayName) = '' Then Begin
      DefaultRegKayName := ExtractFileName(Application.ExeName);
      If Pos('.', DefaultRegKayName) > 0 Then
        Delete(DefaultRegKayName, Pos('.', DefaultRegKayName), 255);
    End;
    KeyName := DefaultRegKayName;
    If Pos(UpperCase('Software\'), UpperCase(KeyName)) = 0 Then
      KeyName := 'Software\' + KeyName;
  End;
  If Reg.OpenKey(KeyName, False) Then Begin
    If Reg.ValueExists(ValueName) Then Begin
      Result := Trim(Reg.ReadString(ValueName));
    End;
    Reg.CloseKey;
  End;
  Reg.Free;
End;

Function SetReg(KeyName: String; ValueName: String; SetValue: String): Boolean; //获取注册表字符串
Var
  Reg: TRegistry;
Begin
  Result := False;
  Reg := TRegistry.Create;
  Reg.RootKey := HKEY_LOCAL_MACHINE;
  If Trim(KeyName) = '' Then Begin
    If Trim(DefaultRegKayName) = '' Then Begin
      DefaultRegKayName := ExtractFileName(Application.ExeName);
      If Pos('.', DefaultRegKayName) > 0 Then
        Delete(DefaultRegKayName, Pos('.', DefaultRegKayName), 255);
    End;
    KeyName := DefaultRegKayName;
    If Pos(UpperCase('Software\'), UpperCase(KeyName)) = 0 Then
      KeyName := 'Software\' + KeyName;
  End;
  If Reg.OpenKey(KeyName, True) Then Begin
    If Reg.ReadString(ValueName) <> SetValue Then
      Reg.WriteString(ValueName, SetValue);
    Reg.CloseKey;
    Result := True;
  End;
  Reg.Free;
End;

Procedure SetStrToListTostr(var FromStr: String;aSpc: Char = ';'); //把字符串转换为列表再转换回字符串
var
  sList:TStrings;
begin
  sList:=TStringList.Create;
  try
    SetStrToList(FromStr,sList,aSpc);
    SetListToStr(FromStr,sList,aSpc,True);
  finally
    FreeAndNil(sList);
  end;
end;

Procedure SetStrToList(FromStr: String; SetList: TStrings; aSpc: Char = ';'); //把字符串转换为列表
Var
  i: Integer;
  s: String;
Begin
  If Not Assigned(SetList) Then
    SetList.Create;
  FromStr:=Trim(FromStr);
  if Copy(FromStr,1,1)=':' then Delete(FromStr,1,1);
  SetList.Clear;
  If FromStr = '' Then Exit;

  if Trim(aSpc)='' then begin
    if Pos(';',FromStr)=0 then begin
      if Pos(',',FromStr)>0 then aSpc:=','
      else aSpc:=';';
    end else begin
      aSpc:=';';
    end;
  end;
  FromStr:=StringReplace(FromStr,',',aSpc,[rfReplaceAll, rfIgnoreCase]);
  FromStr:=StringReplace(FromStr,'，',aSpc,[rfReplaceAll, rfIgnoreCase]);
  FromStr:=StringReplace(FromStr,';',aSpc,[rfReplaceAll, rfIgnoreCase]);
  FromStr:=StringReplace(FromStr,'；',aSpc,[rfReplaceAll, rfIgnoreCase]);

  FromStr:=StringReplace(FromStr,#13#10,aSpc,[rfReplaceAll]);
  FromStr:=StringReplace(FromStr,#13,aSpc,[rfReplaceAll]);
  If Copy(FromStr, Length(FromStr), 1) <> aSpc Then
    FromStr := FromStr + aSpc;
  S := '';
  For i := 1 To Length(FromStr) Do Begin
    If (FromStr[i] = aSpc) Then Begin
      s := Trim(s);
      If S <> '' Then  begin
        if SetList.IndexOf(S)=-1 then
          SetList.Add(S);
      end;
      S := '';
      Continue;
    End;
    s := S + FromStr[i];
  End;
End;

Procedure SetListToStr(var ToStr: String; SetList: TStrings; aSpc: Char = ';'; AddBgnEnd:Boolean=False); //把字符串转换为列表
var
  Idx:Integer;
  sStr,ss:string;
begin
  sStr:='';
  for Idx:=0 to SetList.Count - 1 do begin
    ss:= Trim(SetList.Strings[Idx]);
    if ss='' then Continue;
    if sStr<>'' then sStr:=sStr+aSpc;
    sStr := sStr + ss;
  end;
  if AddBgnEnd and (sStr<>'') then begin
    sStr := aSpc + sStr + aSpc;
  end;
  ToStr := sStr;
end;

function ListToString(sList:TStrings; aSpc: Char = ';'):string;  //将列表转换为字符串,中间用分隔符
var
  Idx:Integer;
  sStr,ss:string;
begin
  sStr:='';
  for Idx:=0 to sList.Count - 1 do begin
    ss:= Trim(sList.Strings[Idx]);
    if ss='' then Continue;
    if sStr<>'' then sStr:=sStr+aSpc;
    sStr := sStr + ss;
  end;
  Result := sStr;
end;

function ListToArrayString(sList:TStrings):string;   //将字符串转换为数组成字符串
var
  Idx:Integer;
  sStr,ss:string;
begin
  sStr:='';
  for Idx:=0 to sList.Count - 1 do begin
    ss:= Trim(sList.Strings[Idx]);
    if ss='' then Continue;
    if sStr<>'' then sStr:=sStr+',';
    sStr := sStr + AddYH(ss);
  end;
  if sStr='' then sStr:=AddYH('');
  sStr:='('+sStr+')';
  Result := sStr;
end;

Function Str1LikeStr2(Str1, Str2: String): Double; //比较两字符串的相似程度  百分比
Var
  s1, s2, c: String;
  i, at, DelCount: integer;
Begin
  Result := 0;
  If Length(str2) = 0 Then
    Exit;
  s1 := Uppercase(str1);
  S2 := Uppercase(str2);
  DelCount := 0;
  For i := 1 To Length(s1) Do Begin
    c := S1[i];
    At := Pos(c, s2);
    If at > 0 Then Begin
      DelCount := DelCount + 1;
      Delete(s2, at, 1);
    End;
  End;
  Result := Int((DelCount * 2) / (Length(Str1) + Length(str2)) * 100);

End;

Function IIF(Exption: Boolean; Str1: String; Str2: String = '[]'): String;
Begin
  If Exption Then Begin
    Result := Str1;
    If Pos('[', Str2) > 0 Then
      Result := '[' + Result + ']';
  End
  Else Begin
    If Pos('[', Str2) > 0 Then
      Result := ''
    Else
      Result := Str2;
  End;
End;

Function Year(DateTime: TdateTime): Integer; // 返回年份
Var
  Ayea, Amon, Aday: Word;
Begin
  If DateTime = 0 Then Begin
    Result := 0;
    Exit;
  End;
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  Result := Ayea;
End;

Function Month(DateTime: TdateTime): Integer; // 返回月份
Var
  Ayea, Amon, Aday: Word;
Begin
  If DateTime = 0 Then Begin
    Result := 0;
    Exit;
  End;
  DeCodeDate(DateTime, Ayea, Amon, Aday);

  Result := AMon;
End;

Function Day(DateTime: TdateTime): Integer; // 返回日期
Var
  Ayea, Amon, Aday: Word;
Begin
  If DateTime = 0 Then Begin
    Result := 0;
    Exit;
  End;
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  Result := ADay;
End;

Function MonthEndDay(DateTime: TdateTime): Integer; //返回月份的最后一天
Var
  Ayea, Amon, Aday: Word;
Begin
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  Case Amon Of
    1, 3, 5, 7, 8, 10, 12: Aday := 31;
    2: Begin
        Aday := 28;
        If (Ayea Mod 4) = 0 Then
          Aday := 29;
      End;
    Else
      Aday := 30;
  End;
  Result := ADay;
End;

Function MonFirstDay(DateTime: TDateTime): TDateTime; //返回月份的第一天
Var
  Ayea, Amon, Aday: Word;
  yStr: String;
Begin
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  yStr := InttoStr(aYea) + '-' + InttoStr(aMon) + '-01';
  yStr := StringReplace(yStr,'-',DateSeparator,[rfReplaceAll]);
  Result := StrtoDateTime(yStr);
End;

Function MonEndDay(DateTime: TDateTime): TDateTime; //返回月份的最后一天
Var
  Ayea, Amon, Aday: Word;
  yStr: String;
Begin
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  yStr := InttoStr(aYea) + '-' + InttoStr(aMon) + '-' + InttoStr(MonthEndDay(DateTime));
  yStr := StringReplace(yStr,'-',DateSeparator,[rfReplaceAll]);
  Result := StrtoDateTime(yStr);
End;

Function YearFirstDay(DateTime: TDateTime; MustSpcMonth {必须间隔的月份}: Integer = 0): TDateTime; //返回年度的第一天
Var
  Ayea, Amon, Aday: Word;
  yStr: String;
  aDate: TDateTime;
Begin
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  yStr := InttoStr(aYea) + Format('%s01%s01',[DateSeparator,DateSeparator]);
  aDate := StrtoDateTime(yStr);
  If MustSpcMonth {必须间隔的月份} <> 0 Then Begin
    Case MonthOf(DateTime) Of
      1: aDate := GoMonth(aDate, MustSpcMonth {必须间隔的月份});
      2: aDate := GoMonth(aDate, MustSpcMonth {必须间隔的月份} + 1);
    End;
  End;
  result := aDate;
End;

Function YearEndDay(DateTime: TDateTime): TDateTime; //返回年度的第一天
Var
  Ayea, Amon, Aday: Word;
  yStr: String;
Begin
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  yStr := InttoStr(aYea) + Format('%s12%s31',[DateSeparator,DateSeparator]);
  Result := StrtoDateTime(yStr);
End;

Function GoMonth(DateTime: TdateTime; GoNum: Integer): TDateTime; // 跳转GONUM月
Var
  Ayea, Amon, Aday, Vday: Word;
  AGoNum, i: Integer;
  NewDateTime: TdateTime;
Begin
  DeCodeDate(DateTime, Ayea, Amon, Aday);
  If GoNum = 0 Then Begin
    Result := DateTime;
    Exit;
  End;
  AGoNum := Abs(GoNum);
  For i := 1 To AgoNum Do Begin
    AMon := Amon + (GoNum Div AgoNum);
    If Amon > 12 Then Begin
      Inc(Ayea);
      Amon := 1;
    End;
    If Amon < 1 Then Begin
      Dec(Ayea);
      Amon := 12;
    End;
  End;
  NewDateTime := EnCodeDate(Ayea, AMon, 1);
  Vday := MonthEndDay(NewDateTime);
  If Aday > Vday Then
    ADay := VDay;
  NewDateTime := EnCodeDate(Ayea, AMon, Aday);
  Result := NewDateTime;
End;

Function GoMonth2(sYeaMon: string; GoNum: Integer): string; // 跳转GONUM月
var
  sYea,sMon:string;
  vYea,vMon, toYea, toMon:Integer;
begin
  sYea := Copy(sYeaMon,1,4);
  sMon := Copy(sYeaMon,5,2);
  vYea := StrToIntDef(sYea,2020);
  vMon := StrToIntDef(sMon,8);

  toMon := vMon + GoNum;
  toYea := vYea;
  if toMon<=0 then begin
    toMon := toMon + 12;
    toYea := vYea - 1;
  end else
  if toMon>=13 then begin
    toMon := toMon - 12;
    toYea := vYea + 1;
  end;
  Result :=LeftWith0(toYea,4)+LeftWith0(toMon,2);
end;

Function IsNumber(Var SendStr: String): Boolean; //是否数字字符串
Var
  i: integer;
  s, v: String;
Begin
  s := Trim(SendStr);
  v := '';
  For i := 1 To Length(s) Do Begin
    If Word(s[i]) = 32 Then
      Continue; //如果是空白
    If Word(s[i]) In [48..57] Then
      v := v + s[i] //如果是数字
    Else
      If Word(s[i]) = 46 Then
      v := v + s[i] //如果是小数点
    Else
      If s[i] = '-' Then
      v := v + s[i] //如果是负号
    Else Begin
      Result := False;
      Exit;
    End;
  End;
  If v = '' Then
    V := '0';
  SendStr := v;
  Result := True;
End;

Function IsDate(Var SendStr: String): Boolean; //是否日期字符串
Var
  s: String;
Begin
  S := Trim(SendStr);
  Try
    StrToDate(s);
  Except
    s := ForMatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd', Date);
    SendStr := S;
    Result := False;
    Exit;
  End;
  Result := True;
End;

Function IsBoolean(Var SendStr: String): Boolean; //是否逻辑字符串
Var
  s: String;
Begin
  s := UpperCase(Trim(SendStr));
  If (Pos('是', s) > 0) Or
    (Pos('真', s) > 0) Or
    (Pos('TRUE', s) > 0) Or
    (S = '1') Then
    SendStr := '1'
  Else
    SendStr := '0';
  Result := True;
End;

procedure SetClipboardText(AStr: string);
var    // SetBuffer(CF_TEXT, PChar(Value)^, Length(Value) + 1);
  Data: THandle;
  DataPtr: Pointer;
  Size: Integer;
  WStr: PWideChar;
begin
  Size := Length(AStr) * 4;
  WStr := AllocMem(Size);
  try
    // convert to Unicode
    StringToWideChar(AStr, WStr, Size);
    OpenClipboard(0);
    EmptyClipboard;
    Data := GlobalAlloc(GMEM_MOVEABLE+GMEM_DDESHARE, Size);
    try
      DataPtr := GlobalLock(Data);
      try
        Move(WStr^, DataPtr^, Size);
        SetClipboardData(CF_UNICODETEXT, Data);
      finally
        GlobalUnlock(Data);
      end;
    except
      GlobalFree(Data);
      raise;
    end;
  finally
    CloseClipboard;
    FreeMem(WStr);
  end;
end;

Procedure CopyTo(CopyStr: String;Force:Boolean=False;ShowDlg:Boolean=False); //把字符串复制至剪切板
Begin
  If (Pos(UpperCase(GetComputerName),'PGT;PGTLX;ZMJ;CYL;TRADE;SERVER,HPSERVER')>0) or
     (Pos('PGT',UpperCase(GetComputerName))>0) Or
     (Pos('ANY',UpperCase(GetComputerName))>0) Or
     (SameText('是',GetINIDef('Set','自动复制到剪切板','','否'))=True) Or
     (Force) Then
     SetClipboardText(CopyStr);
  if Pos('SERVER',UpperCase(GetComputerName))>0 then SetClipboardText(CopyStr);
  if ShowDlg=True then begin
    MessageDlg(CopyStr,mtError,[mbOK],0);
  end;
End;

Procedure CopyTo(CopyStr: String;E: Exception);  //把字符串复制至剪切板,并显示错误信息
Begin
  CopyTo(CopyStr+#13+E.Message,False,True);
End;

Function MyFormatFloat(FormatStr: String; Value: Extended): String;
Var
  a: Extended; // ,b v,
  p, i: integer;
  Alls, ds, rs, ls, s, s0, s2: String;
Begin
  Result := FormatFloat(FormatStr, Value);
  Exit;
  Try
    p := Pos('.', FormatStr);
    If p = 0 Then
      Ds := ''
    Else
      Ds := Trim(Copy(FormatStr, p + 1, Length(FormatStr)));
    Alls := FloattoStr(Value); // FormatFloat(FormatStr,Value);
    p := Pos('.', Alls);
    If p = 0 Then Begin
      Ls := Alls;
      Rs := '';
    End
    Else Begin
      Ls := Copy(Alls, 1, p - 1);
      Rs := Copy(Alls, P + 1, Length(Alls));
    End;
    Ls := Trim(Ls);
    Rs := Trim(Rs);
    If Rs = '' Then
      Result := FormatFloat(FormatStr, Value)
    Else Begin
      If Value >= StrtoFloat(Ls) Then
        a := Value - StrtoFloat(Ls)
      Else
        a := 0;
      For i := 1 To Length(Ds) + 2 Do
        a := a * 10;
      s := FloattoStr(a);
      s0 := Copy(s, 1, Length(Ds));
      s2 := Copy(s, Length(Ds) + 1, 1);
      If S2 = '' Then
        S2 := '0';
      If StrtoIntDef(S2, 0) > 4 Then Begin
        s0 := FloatToStr(StrtoFloat(s0) + 1);
        If Length(S0) > Length(Ds) Then Begin
          Ls := FloatToStr(StrtoFloat(Ls) + StrtoFloat(Copy(s0, 1, 1)));
          S0 := Copy(s0, 2, Length(s0) - 1);
        End;
      End;
      Rs := S0;
      Result := Ls + '.' + Rs;

    End;
  Except
    Result := FormatFloat(FormatStr, Value);
  End;
End;

Function GetIpAddress: String; //获取本机IP地址
Var
  Ip: String;
  Ipstr: String;
  ch: Array[1..32] Of CHAR;
  i: integer;
  WSData: TWsAData;
  MyHost: PHostEnt;
Begin
  If WSAstartup(2, wsdata) <> 0 Then Begin
    Result := '';
    Exit;
  End;
  Try
    If GetHostName(@ch[1], 32) <> 0 Then Begin
      Result := '';
      Exit;
    End;
  Except
    Result := '';
    Exit;
  End;
  MyHost := GetHostByName(@ch[1]);
  If MyHost = Nil Then Begin
    Result := ''; //IP地址为空
    Exit;
  End
  Else Begin
    For i := 1 To 4 Do Begin
      Ip := Inttostr(Ord(MyHost.h_addr^[i - 1]));
      ipStr := Ipstr + Ip;
      If i < 4 Then
        IpStr := IpStr + '.';
    End;
    Result := Ipstr;
  End;
End;

Function GetComputerName(toUpperCase:Boolean=True): String; //获取本机名称
Var
  ch: Array[1..32] Of CHAR;
  WSData: TWsAData;
  MyHost: PHostEnt;
Begin
  If WSAstartup(2, wsdata) <> 0 Then Begin
    Result := '';
    Exit;
  End;
  Try
    If GetHostName(@ch[1], 32) <> 0 Then Begin
      Result := '';
      Exit;
    End;
  Except
    Result := '';
    Exit;
  End;
  MyHost := GetHostByName(@ch[1]);
  If MyHost = Nil Then begin
    Result := '' //IP地址为空
  end else begin
    if toUpperCase=True then begin
      Result:=UpperCase(MyHost.h_name);
    end else begin
      Result:=MyHost.h_name;
    end;
  end;
End;

Function LeftWith0(No, Count: Integer): String; //对整数前置0返回字符串
Var
  i: Integer;
  LeftTran: String;
  RStr: String;
Begin
  if Count<=0 then Count:=4;
  LeftTran := '';
  For i := 1 To Count Do
    LeftTran := LeftTran + '0';
  if Length(InttoStr(No))>=Count then begin
    Rstr := InttoStr(No);
  end else begin
    Rstr := LeftTran + Trim(InttoStr(No));
    Rstr := Copy(Rstr, Length(Rstr) - Count + 1, Count);
  end;
  Result := Rstr;
End;

function LeftStr(SouStr:string;Count:Integer):string;   //返回字符串的左侧n个字符
begin
  Result := Copy(SouStr,1,Count);
end;

function RightStr(SouStr:string;Count:Integer):string;  //返回字符串的右侧n个字符
var
  rs:string;
  Pat:Integer;
begin
  Pat:=Length(SouStr)-Count+1;
  if Pat<1 then Pat:=1;
  rs:=Copy(SouStr,Pat,Count);
  Result := rs;
end;


Function GetSQLKey(SQLStr, KeyWord: String): String; //根据关键字返回内容
Var
  S: String;
  FromAt, WhereAt, GroupAt, OrderAt: Integer;
  FromEnd, WhereEnd, GroupEnd, SelectEnd: Integer;
  SelectSQL, FromSQL, WhereSQL, GroupSQL, OrderSQL: String;
  ReturnSQL: String;
Begin
  SelectSQl := '';
  FromSQL := '';
  WhereSQL := '';
  GroupSQL := '';
  OrderSQL := '';
  Result := '';
  SQLStr := Trim(SQLStr);
  If SQLStr = '' Then
    Exit;
  S := UpperCase(SQLStr);
  FromAt := Pos('FROM ', S);
  WhereAt := Pos('WHERE ', S);
  GroupAt := Pos('GROUP ', S);
  OrderAt := Pos('ORDER ', S);

  If WhereAt > 0 Then
    FromEnd := WhereAt
  Else
    If GroupAt > 0 Then
    FromEnd := GroupAt
  Else
    If OrderAt > 0 Then
    FromEnd := OrderAt
  Else
    FromEnd := Length(S) + 1;
  If FromAt > 0 Then
    FromSQL := Copy(SQLStr, FromAt, FromEnd - FromAt);
  FromSQL := Trim(FromSQL);
  If FromSQL <> '' Then
    FromSQL := ' ' + FromSQL;

  If GroupAt > 0 Then
    WhereEnd := GroupAt
  Else
    If OrderAt > 0 Then
    WhereEnd := OrderAt
  Else
    WhereEnd := Length(s) + 1;
  If WhereAt > 0 Then
    WhereSQL := Copy(SQLStr, WhereAt, WhereEnd - WhereAt);
  WhereSQL := Trim(WhereSQL);
  If WhereSQL <> '' Then
    WhereSQL := ' ' + WhereSQL;

  If GroupAt > 0 Then Begin
    If OrderAt > 0 Then
      GroupEnd := OrderAt
    Else
      GroupEnd := Length(S) + 1;
    GroupSQL := Copy(SQLStr, GroupAt, GroupEnd - GroupAt);
  End;
  GroupSQL := Trim(GroupSQL);
  If GroupSQL <> '' Then
    GroupSQL := ' ' + GroupSQL;

  If OrderAt > 0 Then
    OrderSQL := Copy(SQLStr, OrderAt, Length(SQLStr) + 1 - OrderAt);
  OrderSQL := Trim(OrderSQL);
  If OrderSQL <> '' Then
    OrderSQL := ' ' + OrderSQL;

  SelectEnd := 0;
  If FromAt > 0 Then
    SelectEnd := FromAt - 1;
  If SelectEnd = 0 Then
    SelectEnd := Length(SQLStr);
  SelectSQL := Trim(Copy(SQLStr, 1, SelectEnd));

  KeyWord := Trim(UpperCase(KeyWord));

  ReturnSQL := '';
  If KeyWord = 'SELECT' Then Begin
    SelectSQL := Uppercase(Trim(SelectSQL));
    If Pos('SELECT ', SelectSQL) = 1 Then Begin
      Delete(SelectSQL, 1, 7);
      ReturnSQL := Trim(SelectSQL);
    End;
  End;
  If KeyWord = 'FROM' Then Begin
    FromSQL := Uppercase(Trim(FromSQL));
    If Pos('FROM ', FromSQL) = 1 Then Begin
      Delete(FromSQL, 1, 5);
      ReturnSQL := Trim(FromSQL);
    End;
  End;
  If KeyWord = 'WHERE' Then Begin
    WhereSQL := Uppercase(Trim(WhereSQL));
    If Pos('WHERE ', WhereSQL) = 1 Then Begin
      Delete(WhereSQL, 1, 6);
      ReturnSQL := Trim(WhereSQL);
    End;
  End;
  If KeyWord = 'GROUP' Then Begin
    GroupSQL := Uppercase(Trim(GroupSQL));
    If Pos('GROUP BY ', GroupSQL) = 1 Then Begin
      Delete(GroupSQL, 1, 9);
      ReturnSQL := Trim(GroupSQL);
    End;
  End;
  If KeyWord = 'ORDER' Then Begin
    OrderSQL := Uppercase(Trim(OrderSQL));
    If Pos('ORDER BY ', OrderSQL) = 1 Then Begin
      Delete(OrderSQL, 1, 9);
      ReturnSQL := Trim(OrderSQL);
    End;
  End;
  Result := ReturnSQL;
End;

Function ZConvertSQLFmt(Var TS: TStrings): String; //将 列表TStrings 的内容 默许成 sql格式
Var
  i: integer;
  R: String;
Begin
  Result := '';
  R := '';
  For i := 0 To TS.Count - 1 Do begin
    if R<>'' then R:=R+',';
    R := R+ AddYH(TS.Strings[i]);
  end;
  if R='' then R:=AddYH('');
  R := '('+R+')';
  Result := R;
End;

Function ZConvertIDSQLFmt(Var TS: TStrings): String; //将 列表TStrings 的内容 默许成 sql格式
Var
  i: integer;
  R: String;
Begin
  Result := '';
  R := '';
  For i := 0 To TS.Count - 1 Do Begin
    If R <> '' Then R := R + ',';
    R := R + TS[i];
  End;
  If R = '' Then R := '0';
  R := '(' + R + ')';
  Result := R;
End;

Function ZAddPrefix(OldS: String; MaxDigit: integer; PrefixChar: String = '0'; AsPostfix: Boolean = False): String; //增加前缀 //最后一个是判断是否作为后缀
Var
  i, D: integer;
  T: String;
Begin
  T := '';
  D := MaxDigit - length(OldS);
  For i := 1 To D Do
    T := T + PrefixChar;
  If AsPostfix Then
    Result := OldS + T
  Else
    Result := T + OldS;
End;

Function MyInputBox(Const ACaption, APrompt, ADefault: String): String;
Begin //Add By ZMJ
  Result := ADefault;
  InputDlg(ACaption, APrompt, Result);
End;

Function InputDlg(Const ACaption, APrompt: String;
  Var Value: String): Boolean;
Var //Add By ZMJ
  Form: TForm;
  Prompt: TLabel;
  Edit: TEdit;
  DialogUnits: TPoint;
  ButtonTop, ButtonWidth, ButtonHeight: Integer;
Begin
  Result := False;
  Form := TForm.Create(Application);
  With Form Do Try
      Font.Size := 9;
      Canvas.Font := Font;
      DialogUnits := GetAveCharSize(Canvas);
      BorderStyle := bsDialog;
      Caption := ACaption;
      ClientWidth := MulDiv(180, DialogUnits.X, 4);
      ClientHeight := MulDiv(63, DialogUnits.Y, 8);
      Position := poScreenCenter;
      Prompt := TLabel.Create(Form);
      With Prompt Do Begin
        Parent := Form;
        AutoSize := True;
        Left := MulDiv(8, DialogUnits.X, 4);
        Top := MulDiv(8, DialogUnits.Y, 8);
        Caption := APrompt;
      End;
      Edit := TEdit.Create(Form);
      With Edit Do Begin
        Parent := Form;
        Left := Prompt.Left;
        Top := MulDiv(19, DialogUnits.Y, 8);
        Width := MulDiv(164, DialogUnits.X, 4);
        MaxLength := 255;
        Text := Value;
        SelectAll;
      End;
      ButtonTop := MulDiv(41, DialogUnits.Y, 8);
      ButtonWidth := 75; // MulDiv(50, DialogUnits.X, 4);
      ButtonHeight := 24; //MulDiv(14, DialogUnits.Y, 8);
      With TButton.Create(Form) Do Begin
        Parent := Form;
        Caption := '确定';
        ModalResult := mrOk;
        Default := True;
        SetBounds(MulDiv(38, DialogUnits.X, 4), ButtonTop, ButtonWidth,
          ButtonHeight);
      End;
      With TButton.Create(Form) Do Begin
        Parent := Form;
        Caption := '取消';
        ModalResult := mrCancel;
        Cancel := True;
        SetBounds(MulDiv(92, DialogUnits.X, 4), ButtonTop, ButtonWidth,
          ButtonHeight);
      End;
      If ShowModal = mrOk Then Begin
        Value := Edit.Text;
        Result := True;
      End;
    Finally
      Form.Free;
    End;
End;

Function GetAveCharSize(Canvas: TCanvas): TPoint;
Var
  I: Integer;
  Buffer: Array[0..51] Of Char;
Begin
  For I := 0 To 25 Do
    Buffer[I] := Chr(I + Ord('A'));
  For I := 0 To 25 Do
    Buffer[I + 26] := Chr(I + Ord('a'));
  GetTextExtentPoint(Canvas.Handle, Buffer, 52, TSize(Result));
  Result.X := Result.X Div 52;
End;

Procedure FreshComboBoxFromIni(ComboBox: TCustomComboBox; Const KeyName, SubName, IniFile: String); //从Ini文件中更新列表
Var
  i: Integer;
  S, s1: String;
Begin
  S := Trim(GetIni(KeyName, SubName, IniFile));
  If S = '' Then Exit;
  S1 := '';
  ComBoBox.Items.Clear;
  For i := 1 To Length(S) Do Begin
    If (S[i] <> ',') And (S[i] <> ';') Then
      s1 := S1 + S[i]
    Else Begin
      s1 := Trim(S1);
      If S1 <> '' Then Begin
        If Combobox.Items.IndexOf(s1) = -1 Then
          ComBoBox.Items.Add(S1);
      End;
      S1 := '';
    End;
  End;
  s1 := Trim(S1);
  If S1 <> '' Then ComBoBox.Items.Add(S1);
End;

Procedure UpdateListIni(ItemStr: String; ComboBox: TCustomComboBox; Const KeyName, SubName, IniFile: String); //从更新Ini文件中列表
Var
  i: Integer;
  Sl: TStringList;
  Ws: String;
Begin
  ItemStr := Trim(ItemStr);
  If ItemStr = '' Then Exit;
  If ComBoBox.Items.IndexOf(ItemStr) = -1 Then Begin
    ComBoBox.Items.Add(ItemStr);
    Sl := TStringList.Create;
    Sl.Assign(Combobox.Items);
    Sl.Sort;
    Ws := '';
    For i := 0 To Sl.Count - 1 Do
      If Trim(sl.Strings[i]) <> '' Then Ws := Ws + Trim(sl.Strings[i]) + ';';
    SetIni(KeyName, SubName, Ws, IniFile);
  End;
End;

Function AddIntoSQL(OldSQL, IntoSQL: String): String; //向SQL语句插入INTO字句
Var
  FromAt: Integer;
  ReturnSQL: String;
Begin
  OldSQL := Trim(OldSQL);
  FromAt := Pos('FROM ', UpperCase(OldSQL));
  If Pos('INTO ', UpperCase(IntoSQL)) = 0 Then
    IntoSQL := 'INTO ' + IntoSQL;
  IntoSQL := ' ' + Trim(IntoSQL) + ' ';
  ReturnSQL := Copy(OldSQL, 1, FromAt - 1) + IntoSQL + Copy(OldSQL, FromAt, Length(OldSQL));
  ReturnSQL := Trim(ReturnSQL);
  Result := ReturnSQL;
End;

Procedure SetGridColor(Grid: TDbGridEh; IsOnlyView: Boolean = False);
Var
  I: Integer;
  Cl: TColor;
  Col: TColumnEh;
Begin
  If IsOnlyView Then
    Cl := ClBtnFace
  Else
    Cl := ClWhite;
  Grid.RowColorFlag := Not IsOnlyView;
  Grid.Color := Cl;
  For i := 0 To Grid.Columns.Count - 1 Do Begin
    Col := Grid.Columns[i];
    If IsOnlyView Then Begin
      If Col.Color = clCream Then
        Col.Color := clGray
      Else
        Col.Color := ClBtnFace;
    End
    Else Begin
      If Col.Color = clGray Then
        Col.Color := clCream
      Else
        Col.Color := ClWhite;
    End;
  End;
  Grid.Refresh;
End;

Function SetSttToListStr(FromStr: String; aAddYH: Boolean = True; aSpc: Char = ' '): String; //将字符串转换至列表字符串
Var
  List: TStrings;
  Idx: Integer;
  rs: String;
Begin
  List := TStringList.Create;
  Try
    SetStrToList(FromStr, List, aSpc);
    rs := '';
    For Idx := 0 To List.Count - 1 Do Begin
      If rs <> '' Then rs := rs + ',';
      If aAddYH Then
        rs := rs + '''' + List.Strings[Idx] + ''''
      Else
        rs := rs + List.Strings[Idx];
    End;
    If rs = '' Then Begin
      If aAddYH Then rs := '''''';
    End;
    rs := '(' + rs + ')';
    Result := rs;
  Finally
    List.Free;
  End;

End;

//注册码管理区 *****************************************************************

//Function LeftStr(SouStr: String; LeftLen: Word): String;
//Begin {复制左边字符}
//  Result := Copy(SouStr, 1, LeftLen);
//End;

Function OnlyRegCode(CompanyName: String): String; //生成简单注册码
Var
  Sc, Sn, Ts, tt: String;
  i, ii, l: Integer;
  w, g: Word;
Begin
  Result := '';
  CompanyName := Trim(CompanyName);
  If Length(ComPanyName) < 6 Then Begin
    ShowMessage('注册的公司名称长度不能小于6个字符');
    Exit;
  End;
  Sc := EnCode(CompanyName);
  Sn := '';
  Result := Sn;
  For i := 1 To Length(Sc) Do Begin
    W := Word(Sc[i]);
    If (W In [49..57]) Or (W In [65..90]) Or (W In [97..122]) Then Begin
      Sn := Sn + Chr(W);
    End
    Else Begin
      For ii := 1 To 254 Do Begin
        G := w Xor ii;
        If (G In [49..57]) Or (G In [65..90]) Or (G In [97..122]) Then Begin
          Sn := Sn + Chr(G);
          Break;
        End;
      End;
    End;
  End;
  Sn := Trim(sn);
  If Length(sn) > 10 Then Begin
    tt := Sn;
    While True Do Begin
      ts := '';
      For i := 1 To Length(tt) Do Begin
        Ts := Ts + tt[(i - 1) * 2 + 1];
        If (i - 1) * 2 + 1 >= Length(tt) Then Break;
      End;
      tt := Trim(Ts);
      If Length(tt) <= 10 Then Break;
    End;
    If Length(tt) < 10 Then tt := LeftStr(tt + Sn, 10);
    Sn := Trim(tt);
  End;
  If Length(Sn) < 10 Then Begin
    ts := sn;
    tt := Sn;
    l := Length(ts);
    For i := 1 To Length(Ts) Do Begin
      w := Word(ts[i]);
      For ii := 1 To 254 Do Begin
        G := (w Xor ii) Xor l;
        If (G In [49..57]) Or (G In [65..90]) Or (G In [97..122]) Then Begin
          tt := tt + Chr(G);
          Break;
        End;
      End;
    End;
    Sn := Trim(tt);
    Sn := LeftStr(Sn + Sn + sn + sn, 10);
  End;
  Result := UpperCase(Sn);

End;

Function GetAppMainKey: String; //返回应用程序的主键名
Var
  sKey: String;
Begin
  sKey := ExtractFileName(Application.ExeName);
  If Pos('.', sKey) > 0 Then
    sKey := Copy(sKey, 1, Pos('.', sKey) - 1);
  Result := UpperCase(sKey);
End;

function SpcStrings(sList:TStrings;defaSpc:string=';'):string;   //给sList.Text加上分隔符
var
  Idx:Integer;
  rs:string;
begin
  Result:='';
  if Assigned(sList)=False then Exit;
  rs:='';
  for Idx:=0 to sList.Count-1 do begin
    if Trim(sList.Strings[Idx])<>'' then begin
      if rs<>'' then rs:=rs+';';
      rs:=rs+Trim(sList.Strings[Idx]);
    end;
  end;
  Result:=rs;
end;

function GetDefaLeft(addSH:Boolean=True):string;   //生成号码的左部分
Var
  DefaLeft,Yea,sGSDM: String;
Begin
  Yea:=FormatDateTime('yyyy',Date);
  Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
  if PGSDM='OCHUN' then begin
    sGSDM:='OC';
  end else
  if PGSDM='TRIWIN' then begin
    sGSDM:='XA';
  end else begin
    sGSDM:=PGSDMBM;
  end;
  if addSH then begin
    DefaLeft := sGSDM+Yea+ 'SH';
  end else begin
    DefaLeft := sGSDM+Yea;
  end;
  Result:=DefaLeft;
end;

Function GetAppIsRuning(AppCaption: String): Boolean; //返回应用程序是否运行
Var
  hMutex: HWND;
  Ret: integer;
Begin
  If GetAppMainKey = UpperCase('ExCenter') Then Begin
    hMutex := Findwindow('TFrmExMain', Nil); {查找是否有此类的窗体}
    If hMutex <> 0 Then Begin {不为0则程序已运行}
      FlashWindow(hMutex, False);
      FlashWindow(hMutex, False);
      FlashWindow(hMutex, False);
      // SendMessage(hMutex, WM_CHAR, 112, 0); //  WM_CLOSE
      Result := True;
      Exit;
    End;
  End;
  hMutex := CreateMutex(Nil, false, PChar(AppCaption)); //    False
  Ret := GetLastError;
  Result := (Ret = ERROR_ALREADY_EXISTS);
  CloseHandle(hMutex);
  ReleaseMutex(hMutex);
End;

function GetWinSysTemDir:string;      //获取WINDOWS的SYSTEM目录
var
  SysPath: PChar;
  sPath:string;
begin
  GetMem(SysPath, 255);
  try
    GetSystemDirectory(SysPath, 255); //获取WINDOWS 系统SYSTEM 目录
    sPath:=Trim(string(SysPath));
    if Copy(sPath,length(sPath),1)<>'\' then
      sPath:=sPath+'\';
    Result:=sPath;
  finally
    FreeMem(SysPath);
  end;
end;

function GetWindowsDir:string;      //获取WINDOWS的目录
var
  SysPath: PChar;
  sPath:string;
begin
  GetMem(SysPath, 255);
  try
    GetWindowsDirectory(SysPath, 255); //获取WINDOWS目录
    sPath:=Trim(string(SysPath));
    if Copy(sPath,length(sPath),1)<>'\' then
      sPath:=sPath+'\';
    Result:=sPath;
  finally
    FreeMem(SysPath);
  end;
end;

Function MyGetFileSize(FileName: TFileName): Integer; //获取文件的小写
Var
  sRec: TSearchRec;
Begin
  Result := 0;
  If FileExists(FileName) = False Then Exit;
  If FindFirst(FileName, faAnyFile, sRec) = 0 Then Begin //找到了文件
    Result := sRec.Size;
  End;
  FindClose(sRec);
End;

function GetException(ShowIt:Boolean=False):string;   //获取错误信息
Var
  Buffer: String;
  msgs: TStrings;
  Idx: Integer;
Begin
  SetLength(Buffer, 1024);
  ExceptionErrorMessage(ExceptObject, ExceptAddr, PChar(Buffer), 1024);
  msgs := TStringList.Create;
  msgs.Text := Buffer;
  For Idx := 0 To msgs.Count - 1 Do Begin
    If Pos('Exception ', msgs.Strings[Idx]) > 0 Then Begin
      msgs.Delete(Idx);
      Break;
    End;
  End;
  if ShowIt then begin
    MessageDlg(msgs.Text,mtError,[mbOK],0);
  end;
  Result := msgs.Text;
  msgs.Free;
End;

function MessageYesNo(msgString:string):Integer;  //返回YesNOCancel的返回值
begin
  Result := MessageDlg(msgString,mtWarning,mbYesNoCancel,0,mbYes);
end;

function MessageYesCancel(msgString:string;DefaultButton: TMsgDlgBtn):Integer;  //返回YesNOCancel的返回值
begin
  Result := MessageDlg(msgString,mtWarning,[mbYes,mbCancel],0,mbYes);
end;

procedure MessageWarning(msgString:string);  //显示警告框
begin
  MessageDlg(msgString,mtWarning,[mbOK],0);
end;

procedure MessageError(msgString:string);  //显示错误框
begin
  MessageDlg(msgString,mtError,[mbOK],0);
end;

procedure MessageInformation(msgString:string);  //显示信息框
begin
  MessageDlg(msgString,mtInformation,[mbOK],0);
end;

procedure MessageConfirmation(msgString:string);  //显示校对框
begin
  MessageDlg(msgString,mtConfirmation,[mbOK],0);
end;

procedure DeleteFileAllowUNDO(SFile:string);  //将文件删除至回收站中
var 
  Fos: TSHFileOpStruct;
  rs,Cnt:Integer;
begin
  Cnt := 0;  //计数,删除失败10次后强制终止
  While True do begin
    Inc(Cnt);
    FillChar(Fos, SizeOf(fos), 0);
    with Fos do begin
       wFunc   := FO_DELETE;
       pFrom   := PChar(SFile);
       fFlags := FOF_ALLOWUNDO or FOF_NOCONFIRMATION or FOF_SILENT;
    end;
    rs := ShFileOperation(fos);
    if rs=0 then Break;
    if Cnt>9 then Break;   //10次后  强制终止
  end;
end;

function GetNextMon(sMon:string):string;  //获取当前会计月份的下一个月份
var
  Yea,Mon,nMon:string;
  vYea,vMon:Integer;
begin
  ShowError(Length(sMon)<>6,'会计年月'+sMon+'"格式不正确,应该是6位长度的数字字符串');
  Yea := Copy(sMon,1,4);
  Mon := Copy(sMon,5,2);
  vYea := StrToInt(Yea);
  vMon := StrToInt(Mon);
  vMon := vMon + 1;
  if vMon>12 then begin
    vMon := 1;
    vYea := vYea + 1;
  end;
  nMon := LeftWith0(vYea,4)+LeftWith0(vMon,2);
  Result := nMon;
end;

function GetPrevMon(sMon:string):string;  //获取当前会计月份的上一个月份
var
  Yea,Mon,nMon:string;
  vYea,vMon:Integer;
begin
  ShowError(Length(sMon)<>6,'会计年月'+sMon+'"格式不正确,应该是6位长度的数字字符串');
  Yea := Copy(sMon,1,4);
  Mon := Copy(sMon,5,2);
  vYea := StrToInt(Yea);
  vMon := StrToInt(Mon);
  vMon := vMon - 1;
  if vMon<1 then begin
    vMon := 12;
    vYea := vYea - 1;
  end;
  nMon := LeftWith0(vYea,4)+LeftWith0(vMon,2);
  Result := nMon;
end;

function TranSizeToCBM(StrSize:string;BoxCnt:Double;var vLen,vWid,vHgt:Integer):Double;
var
  sCbm:string;
begin
  if BoxCnt=0 then BoxCnt:=1;
  StrSize := StringReplace(StrSize,'。','.',[rfReplaceAll, rfIgnoreCase]);
  StrSize := StringReplace(StrSize,'*','x',[rfReplaceAll, rfIgnoreCase]);
  StrSize := StringReplace(StrSize,'X','x',[rfReplaceAll, rfIgnoreCase]);
  DList.Clear;
  SetStrToList(StrSize,DList,'x');
  while DList.Count<3 do DList.Add('0');
  vLen := Ceil(StrToFloatDef(DList[0],0));
  vWid := Ceil(StrToFloatDef(DList[1],0));
  vHgt := Ceil(StrToFloatDef(DList[2],0));
  sCbm := FormatFloat('0.00',(vLen * vWid * vHgt) / 1000000 * BoxCnt);
  Result := StrToFloatDef(sCbm,0);
end;

function TranSizeToCBM(StrSize:string;BoxCnt:Double):Double;    //根据纸箱尺寸换算成体积
var
  vLen,vWid,vHgt:Integer;
begin
  Result := TranSizeToCBM(StrSize,BoxCnt,vLen,vWid,vHgt);
end;

procedure CheckValidFileName(var sFileName:string); //检查文件名是否有特殊字符，如果有，重命名
var
  NewFileName,sExt:string;
  FileOp: TSHFileOPStruct;
begin
  NewFileName := sFileName;
  NewFileName := StringReplace(NewFileName,'?',' ',[rfReplaceAll, rfIgnoreCase]);
  NewFileName := StringReplace(NewFileName,'/',' ',[rfReplaceAll, rfIgnoreCase]);
  NewFileName := StringReplace(NewFileName,'*',' ',[rfReplaceAll, rfIgnoreCase]);
  NewFileName := StringReplace(NewFileName,'"',' ',[rfReplaceAll, rfIgnoreCase]);
  if NewFileName<>sFileName then begin
     ZeroMemory(@FileOp, sizeof(FileOp));
     FileOp.Wnd := Application.MainForm.Handle;      //显示一个进度对话框，但不显示文件名。
     FileOp.fFlags := FOF_SimpleProgress;    //String类型转换到PAnsiChar类型，需要经过AnsiString类型
     FileOp.pFrom := PAnsiChar(AnsiString(sFileName));
     FileOp.pTo   := PAnsiChar(AnsiString(NewFileName));
     FileOp.wFunc := FO_RENAME;  //  重命名文件
    try
      SHFileOperation(FileOp);
      if FileExists(NewFileName)=False then begin   //重命名失败
        MessageError(format('错误：文件名【%s】包含乱码字符或非法字符!',[sFileName]));
      end else begin
        sFileName := NewFileName;
      end;
    except
      MessageError(format('错误：文件名%s包含含乱码字符或非法字符!',[sFileName]));
    end;
  end;
  sExt := UpperCase(ExtractFileExt(sFileName));
  if SameText(sExt,'.PNG') OR SameText(sExt,'.BMP') then begin
    MessageError(format('警告：图片文件仅支持JPG格式，否则无法打印!(目前为：%s)',[sExt]));
  end;

end;

function MyStrToFloatDef(sStr:string;vValue:Double=0):Double;  //我的字符串转数字
var
  Jdx:Integer;
  ss:string;
begin
  ss:='';
  for Jdx := 1 to Length(sStr) do Begin
    if Word(sStr[Jdx]) in [Word('0')..Word('9')] then begin
      ss:=ss+sStr[Jdx];
    end;
    if (sStr[Jdx]='.') and (Pos('.',ss)<=0) then begin
      ss:=ss+sStr[Jdx];
    end;
  End;
  Result := StrToFloatDef(ss,vValue);
end;

function RoundFloat(f:Double;i:integer):Double;   //浮点数四舍五入
var
  s:string;
  ef:extended;
begin
  s:='#.'+ StringOfChar('0',i);
  ef:=StrToFloat(FloatToStr(f));//防止浮点运算的误差
  result:=StrToFloat(FormatFloat(s,ef));
end;


function GetUUID: string;  //生成UUID/GUID
var
  LTep: TGUID;
  sGUID: string;
begin
  CreateGUID(LTep);     //更新GUID
  sGUID := GUIDToString(LTep);
  sGUID := StringReplace(sGUID, '-', '', [rfReplaceAll]);    //去掉-线
  sGUID := Copy(sGUID, 2, Length(sGUID) - 2);      //去掉大括号
  Result := sGUID;
end;


function GetMD5Code(SouStr:string): string;
var
  hCryptProvider: HCRYPTPROV;
  hHash: HCRYPTHASH;
  bHash: array[0..$7f] of Byte;
  dwHashLen: DWORD;
  pbContent: PByte;
  i: Integer;
begin
  SouStr:=StringReplace(SouStr,' ','',[rfReplaceAll]);  //将SouStr的中的空格去掉
  SouStr:=StringReplace(SouStr,#13,'',[rfReplaceAll]);  //将SouStr的中的#13去掉
  SouStr:=StringReplace(SouStr,#9,'',[rfReplaceAll]);  //将SouStr的中的#9去掉
  dwHashLen := 16;
  pbContent := Pointer(PChar(SouStr));
  
  if not CryptAcquireContext(hCryptProvider, nil, nil, PROV_RSA_FULL, CRYPT_VERIFYCONTEXT) then
    RaiseLastOSError;
    
  try
    if not CryptCreateHash(hCryptProvider, CALG_MD5, 0, 0, hHash) then
      RaiseLastOSError;
      
    try
      if not CryptHashData(hHash, pbContent, Length(SouStr), 0) then
        RaiseLastOSError;
        
      if not CryptGetHashParam(hHash, HP_HASHVAL, @bHash[0], dwHashLen, 0) then
        RaiseLastOSError;
        
    finally
      CryptDestroyHash(hHash);
    end;
  finally
    CryptReleaseContext(hCryptProvider, 0);
  end;
  
  Result := '';
  for i := 0 to dwHashLen - 1 do
    Result := Result + IntToHex(bHash[i], 2);
  Result := UpperCase(Result);
end;

//function GetMD5Code(SouStr:string):string;  //根据字符串32位 MD5码
//var
//  MyMD5: TIdHashMessageDigest5;
//  UTF8Str: UTF8String;
//Begin   //引用单元  uses IdHashMessageDigest,IdGlobal, IdHash;
//  UTF8Str := UTF8Encode(SouStr); // 转为 UTF-8
//  MyMD5  := TIdHashMessageDigest5.Create;
//  try
//    Result := MyMD5.HashStringAsHex(UTF8Str);
//  finally
//    MyMD5.Free;
//  end;
//End;

function GetMD5Code16(SouStr:string):string;  //根据字符串16位 MD5码
begin
  Result := Copy(GetMD5Code(SouStr),9,16);
end;

procedure rePosPanelToolBtn(Pnl:TAutoPanel);  //重置面板上的按钮列表
begin
  Pnl.RePostionPnlButton();
end;

function VartoBoolean(V:Variant):Boolean;
begin
  Result := False;
  if VarIsNull(V) then Exit;
  if VarIsEmpty(V) then Exit;
  Result := VarAsType(V,varBoolean);
end;

function VartoFloat(V:Variant):Double;
begin
  Result:=0;
  if VarIsNull(V) then Exit;
  if VarIsEmpty(V) then Exit;
  if VarIsFloat(V) or VarIsNumeric(V) then begin
    Result := VarAsType(V,varDouble);
  end;
end;

function GetBllNameByHtCate(HTCate:string):string;  //根据合同类型返回单据名称  --采购加工合同
var
  sBName,BgCate:string;
begin
  BgCate:= GetFldValue('F_采购加工合同类型','合同大类','合同类型='+addYH(HtCate));
  sBName:='';
  if SameText('面料',HTCate) or SameText('面料',bgCate) then sBName:='面料采购合同'
  else if SameText('辅料',HTCate) or SameText('辅料',bgCate) then sBName:='辅料采购合同'
  else if SameText('填充料',HTCate) or SameText('填充料',bgCate) then sBName:='填充料采购合同'
  else if SameText('成品',HTCate) or SameText('成品',bgCate) then sBName:='成品加工合同'
  else if SameText('贸易',HTCate) or SameText('贸易',bgCate) then sBName:='贸易采购合同';

  if sBName='' then begin
    sBName:='采购采购合同';
  end;
  Result := sBName;
end;

function ExtractFileNameShort(const FileName: string): string;  //不包含扩展名
var
  sName,sExt:string;
begin
  sName := ExtractFileName(FileName);
  sExt  := ExtractFileExt(FileName);
  if sExt>'' then begin
    sName := Copy(sName,1,Length(sName)-Length(sExt));
  end;
  Result := sName;
end;

function IncString(MaxStr:string):string;   //对字符串自动加1
var
  LStr,RStr,sNext:string;
  Idx,Pat:Integer;
begin
  MaxStr:=Trim(MaxStr);
  Pat:=-1;
  for Idx := Length(MaxStr) downto 1 do begin
    if not (StrToIntDef(MaxStr[Idx],-1) in [0..9]) then begin
      Pat:=Idx;
      Break;
    end;
  end;
  if Pat=-1 then begin   //全部是数字或是空白字符串
    LStr:='';
    RStr:=MaxStr;
  end else begin
    LStr:=Copy(MaxStr,1,Pat);
    RStr:=Copy(MaxStr,Pat+1,Length(MaxStr));
  end;
  sNext:=IntToStr(StrToIntDef(RStr,0)+1);
  Result:=LStr+sNext;
end;

procedure PicDrawText(var Strm:TStream;sTxt:string;ShadowWidth:Integer=0;FontName:string='System';FontSize:Integer=36); overload; //在图片上画透明文字
var
  wBMP,tBMP:TBitmap;  //文字图片
  vJpg:TJPEGImage;
  vW,vH,toX,toY:Integer;
begin
  wBMP:=TBitmap.Create;
  vJpg:=TJPEGImage.Create;
  tBMP:=TBitmap.Create;
  try
    if FontName='' then FontName:='System';
    if FontSize=0 then FontSize:=36;

    wBMP.Canvas.Font.Name := FontName;
    wBMP.Canvas.Font.Size := FontSize;
    wBMP.Canvas.Font.Color := clBlue;
    wBMP.Canvas.Brush.Color := clWhite;
    vW:=wBMP.Canvas.TextWidth(sTxt)+ShadowWidth;
    vH:=wBMP.Canvas.TextHeight(sTxt)+ShadowWidth;
    if ShadowWidth>0 then begin
      wBMP.Canvas.Font.Color := clLtGray;
      wBMP.Canvas.TextOut(ShadowWidth,ShadowWidth,sTxt);
    end;
    wBMP.Canvas.Font.Color := clBlue;
    wBMP.Width := vW;
    wBMP.Height := vH;
    wBMP.Canvas.TextOut(0,0,sTxt);

    Strm.Position:=0;
    vJpg.LoadFromStream(sTrm);
    tBMP.Assign(vJpg);
    toX:=tBMP.Width-vW-30;
    toY:=tBMP.Height-vH-20;

    RM_class.DrawTransparentBmp(tBMP.Canvas,toX,toY,wBMP,clWhite);  //将wBMP透明绘制到tBMP上

    vJpg.Assign(tBMP);
    Strm.Position:=0;
    vJpg.SaveToStream(Strm);
  finally
    wBMP.Free;
    tBMP.Free;
    vJpg.Free;
  end;
end;

procedure PicDrawText(toImg:TImage;sTxt:string;ShadowWidth:Integer=0;FontName:string='System';FontSize:Integer=36); overload; //在图片上画透明文字
var
  Strm:TStream;
  JPG:TJPEGImage;
begin
  Strm:=TMemoryStream.Create;
  JPG:=TJPEGImage.Create;
  try
    Strm.Position:=0;
    toImg.Picture.Graphic.SaveToStream(Strm);

    PicDrawText(Strm,sTxt,ShadowWidth,FontName,FontSize);  //在图片上画透明文字

    Strm.Position:=0;
    JPG.LoadFromStream(Strm);
    toImg.Picture.Assign(JPG);
  finally
    FreeAndNil(Strm);
    FreeAndNil(JPG);
  end;
end;

function GetJSONKeyValue(jsMsg,jsKey:string):string;  //返回JSON中的某字段的值
var
  Pat1,Pat2:Integer;
  vMsg,rsValue:string;
begin
  rsValue:='';
  vMsg:=jsMsg;
  jsKey:=Format('"%s":"',[jsKey]);         //例:{"sn":"062A1C6D","bar":"776395497282477"}
  Pat1:=Pos(jsKey,vMsg);
  if Pat1>0 then begin
    System.Delete(vMsg,1,Pat1+Length(jsKey)-1);
    Pat2:=Pos('"',vMsg);
    if Pat2>0 then begin
      rsValue:=Copy(vMsg,1,Pat2-1);
    end else begin
      rsValue:=vMsg;  //返回剩余部分,正常的JSON不会出现此情况
    end;
  end;
  if (rsValue='') and (Pos('员工码',jsKey)>0) then begin
    rsValue:=GetJSONKeyValue(jsMsg,'EMPCODE');
  end;
  Result:=rsValue;
end;

function toS(vi:Integer):string; overload;  //整数转字符串
begin
  Result := IntToStr(vi);
end;

function toS(vf:Double):string; overload;   //浮点数转字符串
begin
  Result := FloatToStr(vf);
end;

function toS(vf:Variant):string; overload;   //转字符串
begin
  Result := VarToStrDef(vf,'');
end;

function toI(vs:Variant):Integer;     //转整
begin
 if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
   Result:=0;
   Exit;
 end;
 Result := StrToIntDef(VarToStrDef(vs,'0'),0);
end;

function toF(vs:Variant):Double;     //转浮点
begin
 if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
   Result:=0.00;
   Exit;
 end;
 Result := StrToFloatDef(VarToStrDef(vs,'0'),0);
end;

function toB(vs:Variant):Boolean;     //转Boolean
begin
  if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
    Result:=False;
    Exit;
  end;
  if inarray(LowerCase(VarToStrDef(vs,'0')),['0','','否','false']) then begin
    Result:=False;
  end else
  if inarray(LowerCase(VarToStrDef(vs,'0')),['1','是','true']) then begin
    Result:=True;
  end  else begin
    Result := VarAsType(vs,varBoolean);
  end;
end;

function nullDate():TDateTime;
var
  sNull:string;
begin
  sNull:='1900-01-01';
  sNull:=StringReplace(sNull,'-',DateSeparator,[rfReplaceAll]);
  try
    Result:=StrToDate(sNull);
  except
    Result:=Date-10000;
  end;
end;

function toD(vs:Variant):TDateTime;     //转日期
begin
  if VarType(vs) in [varNull,varEmpty,varUnknown] then begin
    Result:=nullDate();
    Exit;
  end;
  Result := VarAsType(vs,varDate);
end;


function InArray(ChkItem:string;StrArr:array of string):Boolean; //检查是否在数组中
var
  Idx:Integer;
begin
  Result:=False;
  for Idx := Low(StrArr) to High(StrArr) do begin
    if SameText(ChkItem,strArr[Idx]) then begin
      Result:=True;
      Break;
    end;
  end;
end;

function ArrayInDex(ChkItem:string;StrArr:array of string):Integer;   //overload;  //检查项目在数组中的序号
var
  Idx:Integer;
begin
  Result:= -1;
  for Idx := Low(StrArr) to High(StrArr) do begin
    if SameText(ChkItem,strArr[Idx]) then begin
      Result:=Idx;
      Break;
    end;
  end;
end;

function RoundTo(vs:Variant;decial:Integer=2):Double;   //四舍五入保留几位小点
var
  Value,rsVs:Double;
  sFmt,sVs:string;
begin
  Value:=VariantAsNumber(vs);
  sFmt:='%.'+inttostr(decial)+'f';
  sVs:=Format(sFmt,[Value]);
  rsVs:=StrToFloatDef(sVs,0);
  Result:=rsVs;
end;

procedure GetWeekDates(const AYear, AWeek: Word; out AStartDate, AEndDate: TDateTime);
var
  AStartOfYear: TDateTime;
begin
  AStartOfYear := EncodeDate(AYear, 1, 1);    // 获取年初的第一天（通常是1月1日）
  AStartOfYear := IncWeek(AStartOfYear, AWeek - 1);     // 计算该年第一周的第一天（可能是12月的某一天）
  AStartDate := StartOfTheDay(AStartOfYear);   // 周一是这个日期的星期一
  AEndDate := IncDay(AStartDate, 6);     // 周日是这个日期的星期日
end;

function GetWeekDayCap(AYear:Integer;Fld:string):string;  //获取日期字段是周几,并返回标题周几
var
  sRQ,sMon,sDay:string;
  vDate:TDateTime;
  wkDay:Integer;
begin
  if AYear=0 then AYear:=YearOf(Date);
  Fld:=StringReplace(Fld,'D','',[rfReplaceAll]); //保留0918的格式
  Fld:=StringReplace(Fld,'E','',[rfReplaceAll]); //保留0918的格式
  Fld:=StringReplace(Fld,'F','',[rfReplaceAll]); //保留0918的格式
  sMon:=Copy(Fld,1,2);
  sDay:=Copy(Fld,3,2);
  sRQ:=Format('%d-%s-%s',[AYear,sMon,sDay]);
  sRQ:=StringReplace(sRQ,'-',DateSeparator,[rfReplaceAll]);
  vDate:=StrToDate(sRQ);
  wkDay:=DayOfWeek(vDate)-1;   //周日为一周的第一天
  case wkDay of
    0: Result:='周日';
    1: Result:='周一';
    2: Result:='周二';
    3: Result:='周三';
    4: Result:='周四';
    5: Result:='周五';
    6: Result:='周六';
    else Result:='未知';
  end;
end;

function GetWeekDayCap(DRQ:TDateTime):string; overload;  //获取日期字段是周几,并返回标题周几
var
  wkDay:Integer;
begin
  wkDay:=DayOfWeek(DRQ)-1;   //周日为一周的第一天
  case wkDay of
    0: Result:='周日';
    1: Result:='周一';
    2: Result:='周二';
    3: Result:='周三';
    4: Result:='周四';
    5: Result:='周五';
    6: Result:='周六';
    else Result:='未知';
  end;
end;

procedure WriteLog(Loginfo: string); //写入日志
var
  F: TextFile;
  LogDir, LogFile, ss: string;
  isNewLog: Boolean;
begin
  LockLog.Acquire;
  try
    LogDir:=ExtractFilePath(ParamStr(0))+'Log\';
    if DirectoryExists(LogDir)=False then begin
      MkDir(LogDir);
    end;
    LogFile := LogDir + FormatDateTime('yyyy"-"mm"-"dd', Date)+'.log';
    isNewLog:=FileExists(LogFile)=False;
    try
      AssignFile(F, LogFile);
      if isNewLog {如果是新日志} then begin
        Rewrite(F);
        ss := '时间         描述    ';
        Append(F);
        Writeln(F, ss);
        ss := '========   ================';
        Writeln(F, ss);
      end
      else begin
        Reset(F);
      end;
      Loginfo := FormatDateTime('hh:nn:ss zzz',Now) + '  ' + Loginfo;
      Append(F);
      Writeln(F, Loginfo);
      CloseFile(F);
    except
      try
        CloseFile(F);
      except
      end;
    end;
  finally
    LockLog.Release;
  end;
end;

function AnsiToUTF8(const S: AnsiString): UTF8String;
begin
  Result := UTF8Encode(S);
end;

function UTF8ToAnsi(const S: UTF8String): AnsiString;
begin
  Result := UTF8Decode(S);
end;

function ActiveControlIsTcxGrid(Ctl:TWinControl):Boolean;   //控件的主体是否是TCxGrid控件
var
  isGrid:Boolean;
begin
  isGrid:=False;
  while Assigned(Ctl) do begin
    if Ctl is TcxGrid then begin
      isGrid:=True;
      Break;
    end;
    Ctl:=Ctl.Parent;
  end;
  Result:=isGrid;
end;


initialization
  LockLog:=TCriticalSection.Create;

finalization
  LockLog.Free;

End.

