unit ChkSQLPort_u;
//检查SQL的机器的端口号是否可用

interface

uses Windows, Forms, SysUtils, Messages, Classes, IdTCPClient;

function SQLPortisOK(AServerName: string; APort: Integer=1433):Boolean;  //检查SQL端口是否可能

implementation

function SQLPortisOK(AServerName: string; APort: Integer=1433):Boolean;  //检查SQL端口是否可能
var
  IdTCPClient1: TIdTCPClient;
begin
  IdTCPClient1 := TIdTCPClient.Create(nil);
  try
    IdTCPClient1.Host := AServerName;
    IdTCPClient1.Port := APort;
    try
      IdTCPClient1.Connect;
      Result := True;
      IdTCPClient1.Disconnect;
    except
      Result := False;
    end;
  finally
    IdTCPClient1.Free;
  end;
end;


end.
