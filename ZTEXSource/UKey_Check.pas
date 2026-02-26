unit UKey_Check;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB;

type TUkeyType=(utIKey,utSuperDog);

function CheckUKeyState(RaiseErr:Boolean=True):Boolean;  //检查是否有U盾插入,有返回True
function UKeyisOK():Boolean;  //检查Ikey1032或者SuperDog是否已正常插入
function KeySerNUMisOK:Boolean;    //检测UKey是否是有效的UKey
function ComputerIsZhiTong():Boolean;   //检查本主机是否是直通主机,无需UKey检查
function LoadUkeyType():string;   //加载UKey类型并返回
procedure SetUKeyType(vType:TUkeyType);   //设置UKeyType
procedure GetUKeySerNUM(sUKey:string='');     //获取U盾的序列号
function WideStringToString(ws:WideString):string;    //将WideString转换为string

var
  UKeyType:TUkeyType=utIKey;
  ThisERPForceUseKey:Boolean=True;  //本ERP系统是否强制使用UKey
  CurKeySerNUM:WideString='';      //当前正在使用的IKEY序列号
  KeyisLockUser:Boolean=False; //当前正在使用的IKEY是否锁定用户
  KeyLockUserName:string='';   //当前正在使用的IKEY锁定的用户名
  KeyisLockComputer:Boolean=False; //当前正在使用的IKEY是否锁定机器名
  KeyLockComputer:string='';   //当前正在使用的IKEY锁定的机器名称

implementation

uses IKey_Check,IKey_Dll_Func,uDog_Check, Sv_Data, MyPublic, Values;

function CheckUKeyState(RaiseErr:Boolean=True):Boolean;  //检查是否有U盾插入,有返回True
var
  sUkey:string;
begin
  sUkey:=LoadUkeyType();   //加载UKey类型并返回
  if SameText(sUkey,'IKey')=True then begin
    UKeyType:=utIKey;
    CurKeySerNUM:=GetIKEYSerNUM(RaiseErr);     //获取IKEY序列号
  end else begin
    UKeyType:=utSuperDog;
    CurKeySerNUM:=GetUDogSerNUM(RaiseErr);     //获取SuperDog序列号或ID号
  end;
  if CurKeySerNUM='' then begin
    if ComputerIsZhiTong()=True then begin    //检查本主机是否是直通主机,无需UKey检查
      CurKeySerNUM:='MaterDog';
    end;
  end;
  Result:=CurKeySerNUM>'';
end;

function UKeyisOK():Boolean;  //检查Ikey1032或者SuperDog是否已正常插入并且有效
begin
  if ThisERPForceUseKey=False then begin  //本ERP系统是否强制使用UKey
    Result := True;
    Exit;
  end;
  if ComputerIsZhiTong()=True then begin    //检查本主机是否是直通主机,无需UKey检查
    Result:=True;
    Exit;
  end;
  if CurKeySerNUM='' then begin
    if CheckUKeyState()=False then begin  //检查是否有U盾插入,有返回True
      Result:=False;
      Exit;
    end;
  end;
  Result:=KeySerNUMisOK;  //检测UKey是否是有效的UKey
end;

function KeySerNUMisOK:Boolean;    //检测UKey是否是有效的UKey
var
  Qry:TADOQuery;
  VaildDate,svTime:TDateTime;
  Dis,HasErr:Boolean;
  CurComputer,ErrMsg:string;
begin
  Result:=False;
  if CurKeySerNUM='' Then Exit;
  HasErr := False;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select *,GETDATE() as 系统日期 From S_Key ');
    Qry.SQL.Add('Where 序列号=''' + CurKeySerNUM +'''' );
    Qry.Open;
    if Qry.RecordCount>0 then begin
      VaildDate := Qry.FieldByName('有效日期').AsDateTime;
      svTime    := Qry.FieldByName('系统日期').AsDateTime;
      Dis       := Qry.FieldByName('禁用').AsBoolean;
      if VaildDate<svTime then begin
        HasErr := True;
        MessageError('您的U盾已经过期,请联系U盾管理人员.'+#13+'U盾号:'+CurKeySerNUM);
      end;
      if Dis=True then begin
        HasErr := True;
        MessageError('您的U盾已经无效,请联系U盾管理人员.'+#13+'U盾号:'+CurKeySerNUM);
      end;
      KeyisLockUser     := GetBB(Qry,'锁定用户'); //当前正在使用的IKEY是否锁定用户
      KeyLockUserName   := GetSS(Qry,'锁定用户名')+';';   //当前正在使用的IKEY锁定的用户名
      KeyisLockComputer := GetBB(Qry,'锁定电脑'); //当前正在使用的IKEY是否锁定机器名
      KeyLockComputer   := UpperCase(GetSS(Qry,'锁定电脑名称'))+';';   //当前正在使用的IKEY锁定的机器名称

      if KeyisLockComputer then begin   //如果锁定机器名称
        CurComputer := UpperCase(GetComputerName);  //获取当前机器名称
        if Pos(CurComputer,KeyLockComputer)=0 then begin
          HasErr := True ;
          ErrMsg := Format('U盾号:[%s],锁定电脑:[%s],',[CurKeySerNUM,KeyLockComputer])+#13#13;
          ErrMsg := ErrMsg+'当前U盾不能在本电脑上使用(不匹配).'+#13+'如果你要在本机上使用本系统,必须使用正确的U盾!';
          MessageError(ErrMsg);
        end;
      end;
    end else begin
      If SameText('PGT',GetComputerName)=True then begin
        HasErr := False;
        MessageError(Format('电脑(PGT),U盾号:%s,该U盾未注册!但您仍可以继续操作.',[CurKeySerNUM]));
      end else begin
        HasErr := True;
        MessageError('无效的U盾,请联系U盾管理人员.'+#13+'U盾号:'+CurKeySerNUM);
      end;
    end;
    Result := (HasErr=False);
  finally
    Qry.Free;
  end;
end;

procedure GetUKeySerNUM(sUKey:string='');     //获取U盾的序列号
begin
  if sUKey='' then begin
    sUkey:=LoadUkeyType();   //加载UKey类型并返回
  end;
  if SameText(sUkey,'IKey')=True then begin
    CurKeySerNUM := GetIKEYSerNUM;     //获取序列号
  end else begin
    CurKeySerNUM:=GetUDogSerNUM;     //获取软件狗序列号或ID号
  end;
end;

function ComputerIsZhiTong():Boolean;   //检查本主机是否是直通主机,无需UKey检查
var
  HName:string;
begin
  HName:=GetComputerName;
  if Pos('SERVER',HName)>0 then begin
    KeyisLockUser := False;
    KeyisLockComputer := False;
    ThisERPForceUseKey := True;
    MessageWarning('温馨提示：本机为服务器，跳过IKEY检测！');
    Result := True;
    Exit;
  end;
  if (Pos('PGT',HName)>0) then begin   //    OR (Pos('PGT',HName)>0)
    ThisERPForceUseKey := True;         //PGT的机器
    Result := True;
    Exit;
  end;
  if (Pos('DESKTOP-FQMLUH6',HName)>0) then begin   //    朱樟叶的机器
    ThisERPForceUseKey := True;         //监控驾驶舱的机器
    Result := True;
    Exit;
  end;
  if (Pos('UVANZZY',HName)>0) then begin   //    朱樟叶的机器
    ThisERPForceUseKey := True;         //监控驾驶舱的机器
    Result := True;
    Exit;
  end;
  if (Pos('HOME_DESKTOP',HName)>0) then begin   //    珍妮的机器   Device ID:1B42FD80-19A9-414D-842B-1A209226F760
    ThisERPForceUseKey := True;         //监控驾驶舱的机器
    Result := True;
    Exit;
  end;
  if (Pos('UVANPDA',HName)>0) then begin   //    PDA机器
    ThisERPForceUseKey := True;         //监控驾驶舱的机器
    Result := True;
    Exit;
  end;

  if (Pos('COCK',HName)>0) then begin   //    OR (Pos('PGT',HName)>0)
    ThisERPForceUseKey := True;         //监控驾驶舱的机器
    Result := True;
    Exit;
  end;

  if SameText('LUHAIHUA6CAF',HName)=True then begin
    ThisERPForceUseKey := True;         //品杭寝具芦海华的机器
    Result := True;
    Exit;
  end;
  if ThisERPForceUseKey=False then begin  //本ERP系统是否强制使用UKey
    Result := True;
    Exit;
  end;
  Result:=False;
end;

function LoadUkeyType():string;   //加载UKey类型并返回
var
  sUkey:string;
begin
  if GetINI('U盾','U盾默认类型','Dog.hvc')='' then begin
    SetINI('U盾','支持的类型','Dog.hvc','IKey;SuperDog;');
  end;
  sUkey:=GetINIDef('U盾','U盾类型','Dog.hvc','IKey');
  if SameText(sUkey,'IKey') OR SameText(sUkey,'IKey1032') then begin
    UKeyType:=utIKey;
  end else begin
    UKeyType:=utSuperDog;
  end;
  Result:=sUKey;
end;

procedure SetUKeyType(vType:TUkeyType);   //设置UKeyType
begin
  UKeyType:=vType;
  if vType=utIKey then begin
    SetINI('U盾','U盾类型','IKey','Dog.hvc');
  end else begin
    SetINI('U盾','U盾类型','SuperDog','Dog.hvc');
  end;
end;

function WideStringToString(ws:WideString):string;    //将WideString转换为string
var
  str: String;
  utf8Str: UTF8String;
begin
  utf8Str := UTF8Encode(ws);
  str := string(utf8Str); // 转换为 String
  Result:=str;
end;

end.
