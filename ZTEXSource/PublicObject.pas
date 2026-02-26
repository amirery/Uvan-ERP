unit PublicObject;

interface

Uses Classes,SysUtils, Graphics, Menus;

Type
  PUserData = ^TUserData; //用户
  TUserData = Packed Record
    BH: String[50]; //编号
    Mc: String[50]; //姓名
    XB:Boolean;  //性别
  End;

var
  PCountryList:TStrings;  //国别列表
  PPortList:TStrings;     //港口列表
  PUserList:TStrings;     //用户名列表
  PDeptList:TStrings;     //部门列表

  procedure FreePublicObject;  //释放所有的公用结象

  Function CountryList(ReGetData:Boolean=False):TStrings;  //国别列表
  Function PortList(ReGetData:Boolean=False):TStrings;     //港口列表
  Function UserList(ReGetData:Boolean=False):TStrings;     //用户名列表
  Function DeptList(ReGetData:Boolean=False):TStrings;     //用户名列表
  function GetListString(FromList:TStrings):string;       //根据LIST返回所有组合

implementation

uses Sv_Data;

Function CountryList(ReGetData:Boolean=False):TStrings;  //国别列表
begin
  if Assigned(PCountryList)=False then
    PCountryList:=TStringList.Create;
  if (PCountryList.Count=0) or (ReGetData=True) then begin
    FreshComboBox(PCountryList, 'F_地区国别', '国别名称', 'ISNULL(使用,0)=1');
  end;
  Result:=PCountryList;
end;

Function PortList(ReGetData:Boolean=False):TStrings;     //港口列表
begin
  if Assigned(PPortList)=False then
    PPortList:=TStringList.Create;
  if (PPortList.Count=0) or (ReGetData=True) then begin
    FreshComboBox(PPortList, 'F_目的港口', '港口', 'ISNULL(使用,0)=1');
  end;
  Result:=PPortList;
end;

Function UserList(ReGetData:Boolean=False):TStrings;     //用户名列表
begin
  if Assigned(PUserList)=False then
    PUserList:=TStringList.Create;
  if (PUserList.Count=0) or (ReGetData=True) then begin
    FreshComboBox(PUserList, 'S_用户表', '姓名');
  end;
  Result:=PUserList;
end;

Function DeptList(ReGetData:Boolean=False):TStrings;     //用户名列表
begin
  if Assigned(PDeptList)=False then
    PDeptList:=TStringList.Create;
  if (PDeptList.Count=0) or (ReGetData=True) then begin
    FreshComboBox(PDeptList, 'S_部门表', '部门名称');
  end;
  Result:=PDeptList;
end;

procedure FreePublicObject;  //释放所有的公用结象
begin
  if Assigned(PCountryList) then PCountryList.Free;
  if Assigned(PPortList) then PPortList.Free;
  if Assigned(PUserList) then PUserList.Free;
  if Assigned(PDeptList) then PDeptList.Free;
end;

function GetListString(FromList:TStrings):string;       //根据LIST返回所有组合
var
  Rs:string;
  Idx:Integer;
begin
  Result:='';
  if Assigned(FromList)=False then Exit;
  Rs:=':';
  For Idx:=0 to FromList.Count-1 do begin
    Rs:=Rs+FromList.Strings[Idx]+';';
  end;
  Result:=Rs;
end;

end.
