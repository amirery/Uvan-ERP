unit IKey_Const;

interface

const

  RB_SUCCESS              = $00 ;  // Command successfully completed.
  RB_CANNOT_OPEN_DRIVER   = $01 ;  //Problem opening the driver or driver not loaded. Either the driver is missing or could not be found, or the device is not detectable through the USB port. Check to see if the OS has been configured to support USB. Check your installation.
  RB_INVALID_DRVR_VERSION = $02 ;  //Incompatible driver version. May happen if the libraries do not match driver. Check your installation.
  RB_INVALID_COMMAND      = $03 ;  //Invalid command is sent to the device. The device does not support a command that originated from the library. Could happen if the device is not supported by the library.
  RB_ACCESS_DENIED        = $04 ;  //Access denied. Supply proper access settings or review access settings in the device with the iKey Editor.
  RB_ALREADY_ZERO         = $05 ;  //The counter value is already zero and cannot decrement it.
  RB_UNIT_NOT_FOUND       = $06 ;  //The device could not be found. Check to see if the OS has been configured to support USB.
  RB_DEVICE_REMOVED       = $07 ;  //The device has been disconnected. The device is undetectable through the USB port.
  RB_COMMUNICATIONS_ERROR = $08 ;  //Invalid response received from the device. Should not occur. Try again, reload the driver, and reboot the OS.
  RB_DIR_NOT_FOUND        = $09 ;  //Requested directory not found. Check the Directory ID parameter.
  RB_FILE_NOT_FOUND       = $0A ;  //Requested file not found. Check the File ID parameter.
  RB_MEM_CORRUPT          = $0B ;  //Contents of memory may be corrupted. Should not occur; try again, clear all contents, and reinstall the device. The device may be defective.
  RB_INTERNAL_HW_ERROR    = $0C ;  //Internal hardware error. Should not occur; try again, clear the device contents and reinstall the device. The device may be defective.
  RB_INVALID_RESP_SIZE    = $0D ;  //Insufficient response size. Originates from the device; should not occur. Try again, reload the driver, and reboot the OS.
  RB_PIN_EXPIRED          = $0E ;  //PIN counter is zero and no more retries are allowed.
  RB_ALREADY_EXISTS       = $0F ;  //File or directory already exists.
  RB_NOT_ENOUGH_MEMORY    = $10 ;  //Not enough memory available. The available memory allocated for the directory is insufficient. Recreate the directory with a larger memory size.
  RB_INVALID_PARAMETER    = $11 ;  //Invalid parameter.Check parameters.
  RB_ALIGNMENT_ERROR      = $12 ;  //Alignment error. The device internally must have data provided on word boundaries. Adjust alignment of the supplied parameter.
  RB_INPUT_TOO_LONG       = $13 ;  //Input data longer than expected. Check the input parameter length.
  RB_INVALID_FILE_SELECTED= $14 ;  //File type or file content is not valid. Check the File ID or use the iKey Editor to review the contents.
  RB_DEVICE_IN_USE        = $15 ;  //Device has already been opened by another application. Verify the correct context structure has been supplied. Make sure the device is closed before opening again.
  RB_INVALID_API_VERSION  = $16 ;  //The API version is not compatible with the library.
  RB_TIME_OUT_ERROR       = $17 ;  //Operation timed-out.
  RB_ITEM_NOT_FOUND       = $18 ;  //Specified item not found.
  RB_COMMAND_ABORTED      = $19 ;  //The operation aborted before completion.
  RB_INVALID_STATUS       = $FF ;  //Unknown status returned from the device. Should not occur; perhaps a newer device is not compatible with an older library. Check your installation and review the device contents with the iKey Editor.


//Constant or Macro  Value
  IKEY_ROOT_DIR = $0000;
  IKEY_7816_ROOT_DIR = $3F00;
  IKEY_AUTO_ID_BASE = $F0000;
  IKEY_INDEX_FILE = $FFFF;
  IKEY_TOKEN_NAME_FILE = $FFFE;
//Constant or Macro  Value
  IKEY_SYS_TYPE1 = $01;
  IKEY_APP_NAME_SIZE = $20;
  IKEY_FRIENDLY_NAME_SIZE = $20;
//Constant or Macro  Value
IKEY_DIR_BY_ID = $00000100;
IKEY_DIR_BY_LONG_ID = $00000200;
IKEY_DIR_BY_NAME = $00000300;
IKEY_DIR_BY_GUID = $00000400;
IKEY_DIR_BY_GUID_STR = $00000500;
IKEY_DIR_BY_MASK = $00000F00;
//Constant or Macro  Value
IKEY_FILETYPE_UNUSED = $00;
IKEY_FILETYPE_DIR = $01;
IKEY_FILETYPE_DATA = $02;
IKEY_FILETYPE_COUNTER = $03;
IKEY_FILETYPE_KEY = $04;
IKEY_FILETYPE_UNKNOWN = $FF;
//Constant or Macro  Value
IKEY_ACCESS_ANYONE = $00;
IKEY_ACCESS_USER = $01;
IKEY_ACCESS_OFFICER = $02;
IKEY_ACCESS_NONE = $07;
//Constant or Macro  Value
IKEY_ACCESS_READ = $01;
IKEY_ACCESS_WRITE = $02;
IKEY_ACCESS_CRYPT = $04;
//Constant or Macro  Value
IKEY_CAPS_MD5HMAC = $00000001;
IKEY_CAPS_MD5XOR = $00000002;
IKEY_CAPS_MD5CHAP = $00000004;
IKEY_CAPS_DES = $00000008;
//Constant or Macro  Value
IKEY_OPEN_NEXT = $00000000;
IKEY_OPEN_FIRST = $00000001;
IKEY_OPEN_CURRENT = $00000002;
IKEY_OPEN_SPECIFIC = $00000003;
IKEY_OPEN_SC_HANDLE = $00000004;
IKEY_OPEN_MASK = $00000007;
IKEY_OPEN_BY_NAME = $00000100;
IKEY_OPEN_BY_GUID = $00000200;
IKEY_OPEN_BY_GUID_STR = $00000300;
IKEY_OPEN_BY_MASK = $00000F00;
//Constant or Macro  Value
IKEY_DIR_FROM_MF = $00000000;
IKEY_DIR_FROM_CUR_DF = $00000010;
IKEY_DIR_TO_PARENT = $00000020;
//Constant or Macro  Value
IKEY_FILE_READ = $00000010;
IKEY_FILE_WRITE = $00000020;
IKEY_FILE_CRYPT = $00000040;
//Constant or Macro  Value
IKEY_CREATE_AUTO_ID = $00010000;
//Constant or Macro  Value
IKEY_DELETE_RECURSIVE = $00010000;
//Constant or Macro  Value
IKEY_VERIFY_USER_PIN = $00;
IKEY_VERIFY_SO_PIN = $01;
IKEY_VERIFY_NO_HASH = $00001000;
//Constant or Macro  Value
IKEY_CHANGE_USER_PIN = $00000000;
IKEY_UNBLOCK_USER_PIN = $00000001;
IKEY_CHANGE_SO_PIN = $00000002;
IKEY_CHANGE_MASK = $0000000F;
IKEY_CHANGE_NO_HASH = $00001000;
//Constant or Macro  Value
IKEY_SCOPE_MF = $00000000;
//Constant or Macro  Value
IKEY_HASH_MD5_XOR = $00;
IKEY_HASH_MD5_HMAC = $01;
IKEY_HASH_MD5_CHAP = $002;
IKEY_HASH_TYPE_MASK = $FF;
//Constant or Macro  Value
IKEY_PROP_CAPABILITIES = $00;
IKEY_PROP_MEM_SIZE = $01;
IKEY_PROP_ACCESSINFO = $03;
IKEY_PROP_APP_NAME = $04;
IKEY_PROP_APP_GUID = $05;
IKEY_PROP_VERSIONINFO = $06;
IKEY_PROP_SERNUM = $07;
IKEY_PROP_LED_ON = $08;
IKEY_PROP_LED_OFF = $09;
IKEY_PROP_FRIENDLY_NAME = $0B;
IKEY_PROP_SYSINFO = $0C;

implementation

end.
