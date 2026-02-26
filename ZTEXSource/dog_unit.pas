(******************************************************************************
*
* SuperDog Licensing API for Delphi
*
* Copyright (C) 2012 SafeNet, Inc. All rights reserved.
*
*******************************************************************************)

{$A8,B-,C-,D-,E-,F-,G+,H+,I-,J-,K-,L-,M-,N+,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y-,Z1}

unit dog_unit;

interface

uses
  Windows,SysUtils,Classes,Dialogs;

const
  SCOPE_VIEW_MAXSIZE = (1024 * 128);

{------------------------------------------------------------------------------
  basic types (for platform compatibility)
 ------------------------------------------------------------------------------}

type
  dog_u64_t = int64;
  dog_s64_t = int64;
  dog_u32_t = longword;
  dog_s32_t = longint;
  dog_u16_t = word;
  dog_s16_t = smallint;
  dog_u8_t  = byte;
  dog_s8_t  = shortint;

{-----------------------------------------------------------------------------
  dog_general General declarations
 -----------------------------------------------------------------------------}

type
  dog_status_t       = dog_u32_t;  // raw error code
  dog_size_t         = dog_u32_t;  // length
  dog_handle_t       = dog_u32_t;  // connection handle
  dog_feature_t      = dog_u32_t;  // feature id
  dog_fileid_t       = dog_u32_t;  // memory file id
  dog_time_t         = dog_u64_t;  // time, seconds since Jan-01-1970 0:00 GMT
  dog_vendor_code_t  = pointer;    // contains the vendor code

{-----------------------------------------------------------------------------}

const
  { dog_get_info() / dog_get_sessioninfo() format to get update info (CTV) }
  DOG_UPDATEINFO = '<dogformat format="updateinfo"/>';

  { dog_get_info() / dog_get_sessioninfo() format to get session info }
  DOG_SESSIONINFO = '<dogformat format="sessioninfo"/>';

  { dog_get_info() / dog_get_sessioninfo() format to get key/hardware info }
  DOG_KEYINFO = '<dogformat format="keyinfo"/>';

const
  { Invalid handle value for dog_login() and dog_login_scope() functions }
  DOG_INVALID_HANDLE_VALUE = 0;

  { Minimum block size for dog_encrypt() and dog_decrypt() functions. }
  DOG_MIN_BLOCK_SIZE = 16;

  { Present in every hardware key. }
  DOG_DEFAULT_FID = 0;

  { File ID for default RW file. }
  DOG_FILEID_RW = $0000fff4;

{------------------------------------------------------------------------------
  dog_error_codes Error code defines
 ------------------------------------------------------------------------------}

const
    { Request successfully completed }
    DOG_STATUS_OK = 0;

    { Request exceeds data file range }
    DOG_MEM_RANGE = 1;

    { System is out of memory }
    DOG_INSUF_MEM = 3;

    { Too many open login sessions }
    DOG_TMOF = 4;

    { Access denied }
    DOG_ACCESS_DENIED = 5;

    { Required SuperDog not found }
    DOG_NOT_FOUND = 7;

    { Encryption/decryption data length is too short }
    DOG_TOO_SHORT = 8;

    { Invalid input handle }
    DOG_INV_HND = 9;

    { Specified File ID not recognized by API }
    DOG_INV_FILEID = 10;

    { Invalid XML format }
    DOG_INV_FORMAT = 15;

    { SuperDog to be updated not found }
    DOG_KEYID_NOT_FOUND = 18;

    { Required XML tags not found. Contents in binary data are missing or invalid }
    DOG_INV_UPDATE_DATA = 19;

    { Update not supported by SuperDog }
    DOG_INV_UPDATE_NOTSUPP = 20;

    { Update counter is set incorrectly }
    DOG_INV_UPDATE_CNTR = 21;

    { Invalid Vendor Code passed }
    DOG_INV_VCODE = 22;

    { Passed time value is outside supported value range }
    DOG_INV_TIME = 24;

    { Acknowledge data requested by the update, however the ack_data input parameter is NULL }
    DOG_NO_ACK_SPACE = 26;

    { Program running on a terminal server }
    DOG_TS_DETECTED = 27;

    { Unknown algorithm used in V2C file }
    DOG_UNKNOWN_ALG = 29;

    { Signature verification failed }
    DOG_INV_SIG = 30;

    { Requested Feature not available }
    DOG_FEATURE_NOT_FOUND = 31;

    { Communication error between API and local SuperDog License Manager }
    DOG_LOCAL_COMM_ERR = 33;
	
    { Vendor Code not recognized by API }
    DOG_UNKNOWN_VCODE = 34;

    { Invalid XML specification }
    DOG_INV_SPEC = 35;

    { Invalid XML scope }
    DOG_INV_SCOPE = 36;

    { Too many SuperDog currently connected }
    DOG_TOO_MANY_KEYS = 37;

    { Session was interrupted }
    DOG_BROKEN_SESSION = 39;

    { Feature has expired }
    DOG_FEATURE_EXPIRED = 41;
	
    { SuperDog License Manager version too old }
    DOG_OLD_LM = 42;

    { USB error occurred when communicating with a SuperDog }
    DOG_DEVICE_ERR = 43;

    { System time has been tampered with }
    DOG_TIME_ERR = 45;

    { Communication error occurred in secure channel }
    DOG_SCHAN_ERR = 46;

    { Unable to locate a Feature matching the scope }
    DOG_SCOPE_RESULTS_EMPTY = 50;

    { Trying to install a V2C file with an update counter that is out
      of sequence with the update counter in the SuperDog.
      The values of the update counter in the file are lower than
      those in the SuperDog. }
    DOG_UPDATE_TOO_OLD = 54;

    { Trying to install a V2C file with an update counter that is out
      of sequence with the update counter in the SuperDog.
      The first value of the update counter in the file is greater than
      the value in the SuperDog. }
    DOG_UPDATE_TOO_NEW = 55;

    { Unable to locate dynamic library for API }
    DOG_NO_API_DYLIB = 400;

    { Dynamic library for API is invalid }
    DOG_INV_API_DYLIB = 401;

    { Object incorrectly initialized }
    DOG_INVALID_OBJECT = 500;

    { Invalid function parameter }
    DOG_INVALID_PARAMETER = 501;

    { Logging in twice to the same object }
    DOG_ALREADY_LOGGED_IN = 502;

    { Logging out twice of the same object }
    DOG_ALREADY_LOGGED_OUT = 503;

    { Incorrect use of system or platform }
    DOG_OPERATION_FAILED = 525;

    { Requested function not implemented }
    DOG_NOT_IMPL = 698;

    { Internal error occurred in API }
    DOG_INT_ERR = 699;

    DOG_NEXT_FREE_VALUES = 7001;

{------------------------------------------------------------------------------
  SuperDog Licensing API
 ------------------------------------------------------------------------------}

function dog_login( feature_id  : dog_feature_t;
                     vendor_code : dog_vendor_code_t;
                     var handle  : dog_handle_t ) : dog_status_t; stdcall;


function dog_logout(handle : dog_handle_t) : dog_status_t; stdcall;

function dog_encrypt( handle : dog_handle_t;
                       var buffer;
                       length : dog_size_t) : dog_status_t; stdcall;


function dog_decrypt ( handle : dog_handle_t;
                        var buffer;
                        length : dog_size_t)  : dog_status_t; stdcall;


function dog_read( handle : dog_handle_t;
                    fileid : dog_fileid_t;
                    offset : dog_size_t;
                    length : dog_size_t;
                    var buffer) : dog_status_t;  stdcall;


function dog_write ( handle : dog_handle_t;
                      fileid : dog_fileid_t;
                      offset : dog_size_t;
                      length : dog_size_t;
                      var buffer) : dog_status_t;  stdcall;

function dog_get_size( handle : dog_handle_t;
                        fileid : dog_fileid_t;
                        var size : dog_size_t) : dog_status_t;  stdcall;

function dog_get_time( handle : dog_handle_t;
                       var time : dog_time_t) : dog_status_t;  stdcall;


function dog_get_sessioninfo( handle : dog_handle_t;
                               format : pchar;
                               var info : pchar) : dog_status_t; stdcall;


procedure dog_free (info : pointer); stdcall;


function dog_update ( update_data  : pchar;
                       var ack_data : pchar ) : dog_status_t; stdcall;


function dog_datetime_to_dogtime ( day, month, year,
                                    hour, minute, second : cardinal;
                                    var time : dog_time_t ) : dog_status_t; stdcall;


function dog_dogtime_to_datetime (
             time : dog_time_t;
             var day, month, year,
                 hour, minute, second : cardinal) : dog_status_t; stdcall;

function dog_login_scope(feature_id : dog_feature_t;
                          scope : pchar;
                          vendor_code : dog_vendor_code_t;
                          var handle : dog_handle_t) : dog_status_t; stdcall;
                
function dog_get_info(scope : pchar;
                       format: pchar;
                       vendor_code : dog_vendor_code_t;
                       var info : pchar) : dog_status_t; stdcall;
					   
function dog_get_version(var major_version : integer;
                          var minor_version : integer;
                          var build_server : integer;
                          var build_number : integer;
                          vendor_code : dog_vendor_code_t) : dog_status_t; stdcall;

function dog_cleanup() : dog_status_t; stdcall;

function GetSupperDogID():string;  //获取超级狗的ID号

{$I dog_vcode.inc }     { this header file holds the SuperDog DEMOMA vendor code }

{-----------------------------------------------------------------------------}
  implementation
{-----------------------------------------------------------------------------}

uses MyPublic;

function FromatSerNum3(SerNUM:WideString):WideString;   //3位格式化序列号
var
  Idx:Integer;
  ss,rs:WideString;
begin
  ss:='';
  For Idx:=1 to Length(SerNUM) do begin
    ss := ss + SerNUM[Idx];
    if ((Idx mod 3)=0) and (Idx<Length(SerNUM)) then begin  //   and ((Length(SerNUM)-Idx)>=4)
      ss := ss+ '-';
      rs:=Copy(SerNUM,Idx+1,Length(SerNUM));
      if Length(rs)<=4 then begin
        ss:=ss+Rs;
        Break;
      end;
    end;
  end;
  Result := ss ;
end;

function GetXmlDogID(xmlInfo:PChar;NodeKey:string='dog id'):string;
var
  sInfo,KeyValue:string;
  Pat,Idx:Integer;
begin
  Result:='';
  if NodeKey='' then NodeKey:='dog id';
  NodeKey:=Format('%s="',[NodeKey]);
  sInfo:=xmlInfo;
  Pat:=Pos(NodeKey,sInfo);
  if Pat=0 then Exit;
  Pat:=Pat+Length(NodeKey);
  KeyValue:='';
  for Idx:=Pat to Length(sInfo) do begin
    if (sInfo[Idx]='"') or (sInfo[Idx]=' ') or (sInfo[Idx]='<') or (sInfo[Idx]='>') then begin
      Break;
    end;
    KeyValue:=KeyValue+sInfo[Idx];
  end;
  Result := KeyValue;
end;

function GetSupperDogID():string;  //获取超级狗的ID号
var
  status:dog_status_t;
  handle:dog_handle_t;
  info:pchar;
  scope:Array[0..SCOPE_VIEW_MAXSIZE-1] of char;
  view:Array[0..SCOPE_VIEW_MAXSIZE-1] of char;
  sMsg,DogID,errMsg:string;
  isLogged:Boolean;
begin
  status := dog_login(DOG_DEFAULT_FID, @vendor_code[1], handle);
  isLogged:=(status=DOG_STATUS_OK);  //记录是否已登录
  case status of
    DOG_STATUS_OK: sMsg:='OK';
    DOG_FEATURE_NOT_FOUND: sMsg:='DOG NOT FOUND'; //'login to default feature failed'#13#10
    DOG_INV_VCODE: sMsg:='invalid vendor code';
    else begin
      sMsg := Format('login failed with status %d',[status]);
    end;
  end;
  if SameText('OK',sMsg)=False then begin
    errMsg:='请插入U盾.(系统正常运行必须有U盾插入)!';
    errMsg:=errMsg+#13+Format('(%s)',[sMsg]);
    If SameText('PGT',GetComputerName)=True then begin
      Result:='';
      MessageError(errMsg);
//      DogID:='MasterDog';
//      Result:=DogID;
//      MessageError(Format('电脑(PGT),未发现有效的软件保密狗!但您仍可以继续操作.%s',[DogID]));
    end else begin
      Result:='';
      MessageError(errMsg);
    end;
    Exit;
  end;

  //dog_get_info获取Dog信息
  strcopy(scope, '<dogscope />'#13#10);
  strcopy(view,  '<dogformat root="my_custom_scope">'#13#10 +
                  '  <dog>'#13#10 +
                  '    <attribute name="id" />'#13#10 +
                  '    <attribute name="type" />'#13#10 +
                  '    <feature>'#13#10 +
                  '      <attribute name="id" />'#13#10 +
                  '      <element name="license" />'#13#10 +
                  '      <session>'#13#10 +
                  '        <element name="hostname" />'#13#10 +
                  '        <element name="apiversion" />'#13#10 +
                  '      </session>'#13#10 +
                  '    </feature>'#13#10 +
                  '  </dog>'#13#10 +
                  '</dogformat>'#13#10);
  status := dog_get_info(scope, view, @vendor_code[1], info);
  case status of
    DOG_STATUS_OK:
      begin
        DogID := GetXmlDogID(info,'dog id');
        result := FromatSerNum3(DogID);   //3位格式化序列号
        dog_free(info);
      end;
    DOG_INV_FORMAT:
      begin
        sMsg:='invalid XML info format.';
      end;
    DOG_INV_SCOPE:
      begin
        sMsg:='invalid XML scope.';
      end;
    else
      begin
        sMsg:=Format('dog_get_info failed with status %d',[status]);
      end;
  end;
  if status<>DOG_STATUS_OK then begin
     Result:='';
     MessageError(Format('U盾检测失败,%s',[sMsg]));
  end;


  //dog_logout
  if isLogged then begin 
    status := dog_logout(handle);
    case status of
      DOG_STATUS_OK:
        begin
          sMsg:='OK';
        end;
      DOG_INV_HND:
        begin
          sMsg:='failed: handle not active';
        end;
      else
        begin
          sMsg:='failed';
        end;
    end;
  end;
end;

//以下为DLL函数声明

function dog_login;                stdcall; external 'dog_windows_3158962.dll';
function dog_logout;               stdcall; external 'dog_windows_3158962.dll';
function dog_encrypt;              stdcall; external 'dog_windows_3158962.dll';
function dog_decrypt;              stdcall; external 'dog_windows_3158962.dll';
function dog_read;                 stdcall; external 'dog_windows_3158962.dll';
function dog_write;                stdcall; external 'dog_windows_3158962.dll';
function dog_get_size;             stdcall; external 'dog_windows_3158962.dll';
function dog_get_time;             stdcall; external 'dog_windows_3158962.dll';
function dog_get_sessioninfo;      stdcall; external 'dog_windows_3158962.dll';
procedure dog_free;                stdcall; external 'dog_windows_3158962.dll';
function dog_update;               stdcall; external 'dog_windows_3158962.dll';
function dog_datetime_to_dogtime;  stdcall; external 'dog_windows_3158962.dll';
function dog_dogtime_to_datetime;  stdcall; external 'dog_windows_3158962.dll';
function dog_login_scope;          stdcall; external 'dog_windows_3158962.dll';
function dog_get_info;             stdcall; external 'dog_windows_3158962.dll';
function dog_get_version;          stdcall; external 'dog_windows_3158962.dll';
function dog_cleanup;              stdcall; external 'dog_windows_3158962.dll';

{-----------------------------------------------------------------------------}

initialization

{-----------------------------------------------------------------------------}

finalization

{-----------------------------------------------------------------------------}

end.
