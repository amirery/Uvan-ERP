unit Ean13unit;

interface

Uses
  Windows, Forms, Messages, SysUtils, Variants, cxLookAndFeelPainters, Math,
  Dialogs, DB, ADODB, Controls, ExtCtrls, AutoPnl,Classes, StdCtrls, Grids,
  Buttons, ActnList, Menus, AutoGrpBox;

function GetRandomNumString(strLen:Integer;minNum:Integer=1;MaxNum:Integer=9):string;   //返回指定长度的随机数
procedure FreshEan13List(Tblname,Fldname:string);  //刷新Ean13List列表
procedure CreateEan13CodeAuto(var NList:Tstrings;newCnt:Integer;Ctl:TControl); //自动创建Ean13条码n个
function CreateOneEan13Code(CodeLeft:string):string;  //随机产生一个Ean13条码
function GetCode12Ean3JYM(sCode12:string):string;  //生成前12位数字的Ean13检验码

var
  Ean13List:TStrings;

implementation

uses Sv_Data, MyPublic, Values;

function GetCode12Ean3JYM(sCode12:string):string;  //生成前12位数字的Ean13检验码
var
  Idx,JswTTL,EslTTL,JyZS,Ys:Integer;
  Chr,JYM:string;
begin
  JswTTL:=0;   //奇数位的和
  EslTTL:=0;   //偶数位的和
  for Idx := 1 to Length(sCode12) do begin
    Chr:=sCode12[Idx];
    if (Idx mod 2)=1 then begin //如果奇数位
      JswTTL:=JswTTL+strtointDef(Chr,0);   //奇数位的和
    end else begin
      EslTTL:=EslTTL+strtointDef(Chr,0);   //偶数位的和
    end;
  end;
  JyZS:=EslTTL*3 + JswTTL;     //检验总数=偶数位的和*3+奇数位的和
  Ys := (JyZS mod 10);  //检验余数
  Ys := 10 - Ys;       //最终检验数
  if Ys=10 then Ys:=0;
  JYM := IntToStr(Ys);  //最终检验数
  Result := JYM;
end;

function GetRandomNumString(strLen:Integer;minNum:Integer=1;MaxNum:Integer=9):string;   //返回指定长度的随机数
  //返回指定范围的随机数，参数：最小随机数，最大随机数
  function cunguer_Random(xiaoshu: integer; dashu: integer): integer;
  begin
    randseed := 100;  //初始化随机数种子
    Randomize;  //初始化随机数种子
    //获得指定范围的随机数，并返回
    Result := random((dashu - xiaoshu) + 1) + xiaoshu;
  end;
label
  chongxinhuodesuijishu;
var
  ret_Random : Integer; //接收获得随机数函数的返回值
  I: Integer;  //临时存放获得的随机数
  buchongfusuijishu:string;  //保存最终获得的不重复随机数
begin
  buchongfusuijishu := '';  //设置[不重复随机数]保存的变量为空
  for I := 1 to strLen do  //根据界面设置获取多少位的随机数字，实现for循环
  begin
    chongxinhuodesuijishu:;   //重新获取随机数
    //获得指定范围随机数，范围根据界面用户输入框中的值来确定
    ret_Random := cunguer_Random(minNum,MaxNum);
    //如果获得的随机数不重复,就放到变量 buchongfusuijishu中
    if Pos(IntToStr(ret_Random),buchongfusuijishu)<=0 then
      buchongfusuijishu := buchongfusuijishu+ IntToStr(ret_Random)
    else
      goto chongxinhuodesuijishu;  //获得的随机数重复了,重新获得
  end;
  Result := buchongfusuijishu;  //当位数满足要求时，输出获取到的随机数
end;

procedure FreshEan13List(Tblname,Fldname:string);  //刷新Ean13List列表
var
  Qry:TADOQuery;
  sCode:string;
begin
  Qry:=CreateAdoQ();
  try
    Ean13List.Clear;
    Qry.SQL.Add(Format('SELECT Distinct %s FROM %s',[Fldname,Tblname]));
    Qry.SQL.Add(Format('Order By %s',[Fldname]));
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sCode:=GetSS(Qry,Fldname);
      Ean13List.Add(sCode);
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure CreateEan13CodeAuto(var NList:Tstrings;newCnt:Integer;Ctl:TControl); //自动创建Ean13条码n个
var
  sLeft,sRandom,sJym,sCode:string;
  Cnt:Integer;
label
  reRandom;    //重新产生随机标签
begin
  Cnt:=0;
  sLeft:='801';
  while newCnt>0 do begin
    Dec(NewCnt);
    inc(Cnt);
    if Assigned(Ctl) and (Ctl is TButton) then begin
      TButton(Ctl).Caption := Format('..第 %d 个..',[Cnt]);
    end;
    reRandom:  //重新产生随机标签

    sRandom := GetRandomNumString(4+5);   //产生1个4+5位数的随机数
    sJym := GetCode12Ean3JYM(sLeft+sRandom);  //生成前12位数字的Ean13检验码
    sCode := sLeft+sRandom+sJym;

    if (Ean13List.IndexOf(sCode)<>-1) and (NList.IndexOf(sCode)<>-1) then begin
      goto reRandom;  //重复，重新产生随机标签
    end else begin
      NList.Add(sCode);
    end;
  end;
end;

function CreateOneEan13Code(CodeLeft:string):string;  //随机产生一个Ean13条码
var
  sLeft,sRandom,sJym,sCode:string;
  vLen:Integer;
begin
  sLeft:=CodeLeft;
  vLen:=12-Length(CodeLeft);
  sRandom := GetRandomNumString(vLen);   //产生1个vLen位数的随机数
  sJym := GetCode12Ean3JYM(sLeft+sRandom);  //生成前12位数字的Ean13检验码
  sCode := sLeft+sRandom+sJym;
  Result := sCode;
end;

initialization
  Ean13List:=TStringList.Create;

finalization
  FreeAndNil(Ean13List);

end.
