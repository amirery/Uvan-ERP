unit IKey_Check;
//IKey检测

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB;


procedure UpdateKeyUseInfo;   //更新登记iKey的使用记录

implementation

uses UKey_Check, IKey_Dll_Func, Sv_Data, MyPublic, Values;



procedure UpdateKeyUseInfo;   //更新登记iKey的使用记录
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
