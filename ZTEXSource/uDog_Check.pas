unit uDog_Check;
//软件狗检测

interface

{$I Dog.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB;


function GetUDogSerNUM(RaiseErr:Boolean=True):WideString;     //获取软件狗序列号或ID号
//function UDogIsOK:Boolean;    //检测软件狗是否插入并且是否有效
procedure UpdateDogUseInfo;   //更新登记iKey的使用记录

var
  DogType:string;  //当前U盾类型 IKey;SuperDog;
  isIKeyMode:Boolean;  //是否是IKey模式

implementation

uses UKey_Check, IKey_Dll_Func {$IFDEF SupperDog}, dog_unit{$ENDIF}, Sv_Data, MyPublic, Values;

function GetUDogSerNUM(RaiseErr:Boolean=True):WideString;     //获取软件狗序列号或ID号
var
  SerNum:WideString;
begin
  GetINIDef('U盾','U盾默认类型','Dog.hvc','IKey;SuperDog;');   //U盾默认类型
  DogType:=GetINIDef('U盾','U盾类型','Dog.hvc','IKey');   //U盾类型
  isIKeyMode:=SameText(DogType,'IKey');
  if SameText(DogType,'IKey')=True then begin
    SerNum := GetIKEYSerNUM;     //获取IKEY序列号
    isIKeyMode:=True;
  end;
  {$IFDEF SupperDog}
  if SameText(DogType,'SuperDog')=True then begin
    SerNum := GetSupperDogID();  //获取超级狗的ID号
  end;
  {$ENDIF}
  Result:=SerNum;
end;


//function UDogIsOK:Boolean;    //检测IKey是否正确插入
//var
//  SerNum:string;
//  Qry:TADOQuery;
//  VaildDate,svTime:TDateTime;
//  Dis,HasErr:Boolean;
//  CurComputer,ErrMsg:string;
//begin
//  if ThisERPForceUseKey=False then begin  //本ERP系统是否强制使用UKey
//    Result := True;
//    Exit;
//  end;
//  Result := False;
//  HasErr := False;
//  try
//    SerNum:=GetUDogSerNUM;     //获取软件狗序列号或ID号
//
//    CurKeySerNUM := SerNum;
//    if SameText('MasterDog',SerNum) then begin
//      Result:=True;  //特殊情况，指定机器或指定IP
//    end else
//    if SerNum>'' then begin
//      Qry := TADOQuery.Create(nil);
//      try
//        Qry.Connection := SvData.ADOC;
//        Qry.SQL.Add('Select *,GETDATE() as 系统日期 From S_Key ');
//        Qry.SQL.Add('Where 序列号=''' + SerNum +'''' );
//        Qry.Open;
//        if Qry.RecordCount>0 then begin
//          VaildDate := Qry.FieldByName('有效日期').AsDateTime;
//          svTime    := Qry.FieldByName('系统日期').AsDateTime;
//          Dis       := Qry.FieldByName('禁用').AsBoolean;
//          if VaildDate<svTime then begin
//            HasErr := True;
//            MessageError('您的U盾已经过期,请联系U盾管理人员.'+#13+'U盾号:'+CurKeySerNUM);
//          end;
//          if Dis=True then begin
//            HasErr := True;
//            MessageError('您的U盾已经无效,请联系U盾管理人员.'+#13+'U盾号:'+CurKeySerNUM);
//          end;
//        end else begin
//          If SameText('PGT',GetComputerName)=True then begin
//            HasErr := False;
//            MessageError(Format('电脑(PGT),U盾号:%s,该U盾未注册!但您仍可以继续操作.',[CurKeySerNUM]));
//          end else begin
//            HasErr := True;
//            MessageError('无效的U盾,请联系U盾管理人员.'+#13+'U盾号:'+CurKeySerNUM);
//          end;
//        end;
//        KeyisLockUser     := GetBB(Qry,'锁定用户'); //当前正在使用的IKEY是否锁定用户
//        KeyLockUserName   := GetSS(Qry,'锁定用户名')+';';   //当前正在使用的IKEY锁定的用户名
//        KeyisLockComputer := GetBB(Qry,'锁定电脑'); //当前正在使用的IKEY是否锁定机器名
//        KeyLockComputer   := UpperCase(GetSS(Qry,'锁定电脑名称'))+';';   //当前正在使用的IKEY锁定的机器名称
//
//        if KeyisLockComputer then begin   //如果锁定机器名称
//          CurComputer := GetComputerName;  //获取当前机器名称
//          if Pos(CurComputer,KeyLockComputer)=0 then begin
//            HasErr := True ;
//            ErrMsg := Format('U盾号:[%s],锁定电脑:[%s],',[CurKeySerNUM,KeyLockComputer])+#13#13;
//            ErrMsg := ErrMsg+'当前U盾不能在本电脑上使用(不匹配).'+#13+'如果你要在本机上使用本系统,必须使用正确的U盾!';
//            MessageError(ErrMsg);
//          end;
//        end;
//        Result := (HasErr=False);
//      finally
//        Qry.Free;
//      end;
//    end;
//  finally
//    CloseIKey;
//  end;
//
//end;

procedure UpdateDogUseInfo;   //更新登记iKey的使用记录
var
  Qry:TADOQuery;
begin
  if ThisERPForceUseKey=False then begin  //本ERP系统是否强制使用UKey
    if CurKeySerNUM='' then Exit;
  end;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Update s_Key ');
    Qry.SQL.add('  Set 最后使用人='+addYH(Pusername)+',' );
    Qry.SQL.add('       机器名=HOST_NAME(),');
    Qry.SQL.add('       最后使用日期=GETDATE() ');
    Qry.SQL.add('  Where 序列号='+addYH(CurKeySerNUM) );
    Qry.ExecSQL;
  Finally
    Qry.Free;
  End;
end;

end.
