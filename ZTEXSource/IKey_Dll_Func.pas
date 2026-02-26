unit IKey_Dll_Func;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, IKey_Const;

var
  IKeyDLL:HMODULE;   //IKEY的DLL调用句柄
  IKeyHandle:LongInt=0;  //IKEY打开后的句柄
  lApiVersion:LongInt=4;

Type
  PFileInfo = ^TFileInfo; //用户
  TFileInfo = Packed Record
    FileId:LongInt;    //File ID.
    Flags :LongInt;    //Reserved for future use (should be 0).
    FileSize: LongInt; //File size (in bytes).
    FileType:PChar;    //unsigned char   File type (Data, Key or Counter).
    ReadAccess:PChar;  //unsigned char  Read access.
    WriteAccess:PChar; //unsigned char  Write access.
    CryptAccess:PChar;  //unsigned char  Crypt access.
    Reserved1:PChar;    // unsigned char[12]  Reserved for future use, must be zero (0).
    GrantedAccess:PChar;  //unsigned char  Bit mask of the currently granted access.  This is returned by the library.
    Reserved2:PChar;  // unsigned char[15] Reserved for future use, must be zero (0).
  End;

type
  TCreateContext = function (var Handle:LongInt; lFlags:LongInt;lApiVersion:LongInt):Integer; stdcall; //有效0,无效1
  TDeleteContext = function (Handle:LongInt):Integer; stdcall; //有效0,无效1
  TOpenDevice = function (Handle:THandle;Flag:LongInt;options:LongInt):Integer; stdcall; //有效0,无效1
  TCloseDevice = function (Handle:THandle):Integer; stdcall; //有效0,无效1
  TSetProperty = function (Handle:THandle;lFlags:LongInt;pRefData:PChar;pPropData:PChar;lSizeOfPropData:LongInt):Integer; stdcall; //有效0,无效1
  TGetProperty = function (ContextHandle:THandle;Flags:LongInt;RefData:Pointer;var PropData:array of Byte;PropSize:LongInt):Integer; stdcall;
  TGetFileInfo = function (Handle:THandle;Flags:LongInt;FileId:LongInt;Name:PChar;FileInfo:PFileInfo;SizeOfFileInfo:LongInt):Integer; stdcall;

function LoadIKeyDLL:Integer;  //装载IKey的DLL
function FreeKeyDLL:Integer;   //释放IKey的DLL句柄
function OpenIKey(RaiseErr:Boolean=True):Integer;     //打开IKey
function CloseIKey:Integer;     //关闭打开的IKey
function OpenLED:Integer;       //打开LED
function CloseLED:Integer;       //关闭LED
function FlashLED:Integer;      //闪烁LED
function StopFlashLED:Integer;      //禁止闪烁LED
function GetIKEYSerNUM(RaiseErr:Boolean=True):WideString;     //获取序列号

procedure ShowKeyError(ExpisOK:Boolean;ErrMsg:string);  //如果逻辑表达不成立,则报错
function ByteToString(const Value: array of Byte): WideString; // byte数组转换成String
function FromatSerNum(SerNUM:WideString):WideString;   //格式化序列号

var
  StopFalsh:Boolean=True;


implementation

uses
  MyPublic, UKey_Check;

procedure ShowKeyError(ExpisOK:Boolean;ErrMsg:string);  //如果逻辑表达不成立,则报错
begin
  if ThisERPForceUseKey=False then Exit;      //本ERP系统是否强制使用UKey

  if ExpisOK=False then begin
    MessageDlg(ErrMsg,mtError,[mbOK],0);
  end;
end;

function LoadIKeyDLL:Integer;  //装载IKey的DLL
var
  Func:TCreateContext;
  sName:PChar;
  Rs:Integer;
begin
  if IKeyDLL>0 then begin
    Result:=IKeyDLL;
    Exit;
  end;
  IKeyDLL := LoadLibrary('iKeyAPI.dll'); //动态载入DLL，并返回其句柄
  if IKeyDLL=0 then begin
    raise Exception.Create('装载"iKeyAPI.dll"失败!');
  end;
  sName := PChar('ikey_CreateContext');
  @Func := GetProcAddress(IKeyDLL,sName);
  ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');
  Rs := Func(&IKeyHandle,0,lApiVersion);  //
  ShowKeyError(Rs=0,'函数'+sName+'运行失败!');
//  Result := Rs;
  Result:=IKeyDLL;
end;


function FreeKeyDLL:Integer;   //释放IKey的DLL句柄
//var
//  Func:TDeleteContext;
//  sName:PChar;
//  Rs:Integer;
begin
  Result := 0;
  if IKeyDLL<>0 then begin
//    sName := PChar('ikey_DeleteContext');
//    @Func := GetProcAddress(IKeyDLL,sName);
//    ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');
//    Rs := Func(IKeyHandle);
//    ShowKeyError(Rs=0,'函数'+sName+'运行失败!');
//    Result := Rs;
    try
      FreeLibrary(IKeyDLL);
    finally
      IKeyDLL:=0;
    end;
  end;
end;

function OpenIKey(RaiseErr:Boolean):Integer;     //打开IKey
var
  Func:TOpenDevice;
  sName:PChar;
  Rs:Integer;
begin
  ShowKeyError(IKeyDLL<>0,'未装载IKey的DLL!');

  sName := PChar('ikey_OpenDevice');
  @Func := GetProcAddress(IKeyDLL,sName);
  ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');
  Rs := Func(IKeyHandle,1,0);  //
  Result := Rs;
  if RaiseErr then begin
    ShowKeyError(Rs=0,'请插入U盾.(系统正常运行必须有U盾插入)!');
  end;
end;

function CloseIKey:Integer;
var
  Func:TCloseDevice;
  sName:PChar;
  Rs:Integer;
begin
  Result := -1 ;
  if IKeyHandle=0 then Exit;
  ShowKeyError(IKeyDLL<>0,'未装载IKey的DLL!');
  sName := PChar('ikey_CloseDevice');
  @Func := GetProcAddress(IKeyDLL,sName);
  ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');
  Rs := Func(IKeyHandle);
  Result := Rs;
  IKeyHandle := 0;
  ShowKeyError(Rs=0,'函数'+sName+'运行失败!');
end;

function OpenLED:Integer;       //打开LED
var
  Func:TSetProperty;
  sName:PChar;
  Rs:Integer;
begin
  ShowKeyError(IKeyDLL<>0,'未装载IKey的DLL!');
  ShowKeyError(IKeyHandle<>0,'IKey设备没有打开!');

  sName := PChar('ikey_SetProperty');
  @Func := GetProcAddress(IKeyDLL,sName);
  ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');
  Rs := Func(IKeyHandle,8,nil,'8',2);  
  Result := Rs;
  ShowKeyError(Rs=0,'函数'+sName+'运行失败!');
end;

function CloseLED:Integer;       //关闭LED
var
  Func:TSetProperty;
  sName:PChar;
  Rs:Integer;
begin
  ShowKeyError(IKeyDLL<>0,'未装载IKey的DLL!');
  ShowKeyError(IKeyHandle<>0,'IKey设备没有打开!');

  sName := PChar('ikey_SetProperty');
  @Func := GetProcAddress(IKeyDLL,sName);
  ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');
  Rs := Func(IKeyHandle,9,nil,'9',2);
  Result := Rs;
  ShowKeyError(Rs=0,'函数'+sName+'运行失败!');
end;

function FlashLED:Integer;      //闪烁LED
var
  Tick1,Tick2:Cardinal;
  LedOn:Boolean;
begin
  Result := -1 ;
//  if LoadIKeyDLL<>0 then Exit;
  if OpenIKey()<>0 then Exit;
  LedOn := False;
  StopFalsh := False;
  Tick1 := GetTickCount;
  while StopFalsh=False do begin
    Application.ProcessMessages;
    Tick2 := GetTickCount;
    if (Tick2-Tick1)<200 then Continue;
    Tick1 := Tick2;
    LedOn := not LedOn;
    if LedOn then OpenLED
    Else CloseLED;
  end;
  Result := RB_SUCCESS;
end;

function StopFlashLED:Integer;      //禁止闪烁LED
begin
  StopFalsh := True;
  Result := RB_SUCCESS;
end;

// byte数组转换成String
function ByteToString(const Value: array of Byte): WideString;
var
  I:integer;
  S:WideString;
  Letra:string;
begin
  S := '';
  for I := Length(Value)-2 downto 0 do begin
    letra := inttohex(Value[i],2);  // Chr(Value[I]);
    S := S + letra ;
  end;
  Result := S;
end;

function FromatSerNum(SerNUM:WideString):WideString;   //格式化序列号
var
  Idx:Integer;
  ss:WideString;
begin
  ss:='';
  For Idx:=1 to Length(SerNUM) do begin
    ss := ss + SerNUM[Idx];
    if ((Idx mod 4)=0) and (Idx<Length(SerNUM)) then begin
      ss := ss+ '-';
    end;
  end;
  Result := ss ;
end;

function GetIKEYSerNUM(RaiseErr:Boolean=True):WideString;     //获取序列号
var
  Func:TGetProperty;
  sName:PChar;
  Rs:Integer;
  RefData:Pointer;
  pPropData:array[0..8] of Byte;
  SNum:WideString ;
begin
  Result :='';
  if LoadIKeyDLL=0 then Exit;
  try
    if OpenIKey(RaiseErr)=0 then Begin
      sName := PChar('ikey_GetProperty');
      @Func := GetProcAddress(IKeyDLL,sName);
      ShowKeyError(@Func<>nil,'函数'+sName+'不存在!');

      Rs := Func(IKeyHandle,IKEY_PROP_SERNUM,RefData,&pPropData,SizeOf(pPropData)+1);
      SNum := ByteToString(pPropData);
      SNum := FromatSerNum(SNum);
      ShowKeyError(Rs=0,'函数'+sName+'运行失败!');
      Result := SNum;
//      CloseIKey;
    End;
  finally
//    FreeKeyDLL;   //释放IKey的DLL句柄
  end;
end;

//initialization
//  LoadIKeyDLL;  //装载IKey的DLL

//finalization
//  FreeKeyDLL;   //释放IKey的DLL句柄


end.
