unit Sign_unit;

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Registry, Db, AdoDb, Clipbrd, DateUtils, Math;

function BillIsOpenSubmit(BllName:string;FrmClassName:string):Boolean;  //单据是否开启了提交功能
function BillIsOpenSign(BllName:string;FrmClassName:string):Boolean;    //单据是否开启了签审功能
function BillCanEditAfterSign(BllName:string;FrmClassName:string):Boolean;    //单据签审后是否仍允许编辑数据

function BillMxDataSource(BllName:string;DefaMxSource:string=''):string;   //单据的商品明细配置的数据源，默认为“产品表”
function DataHasSigned(QsState:string):Boolean; overload;      //数据是否已被审批
function DataHasSigned(dSet:TDataSet):Boolean; overload;      //数据是否已被审批
function DataHasSigned(MainTbl,KeyFld,KeyNo:string):Boolean; overload;      //数据是否已被审批
function GetDataCurSignLevel(BllName,MainTbl,KeyFld,KeyNo:string):Integer;      //获取数据当前正在被审批的级别，-1表示已完成签审了
function GetDataCurSignMan(BllName,MainTbl,KeyFld,KeyNo:string):string;      //获取数据当前正在请求谁主审,主审人
function ManisLastSigner(sMan,BllName,MainTbl,KeyFld,OpenNo:string):Boolean;   //如果当前用户已签审过，并且是最后一个签审人

function GetManRuleQPJE(BllName,sMan:string):Double;    //查询签审规则查询签审主管的起评金额
function GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,DDHNo,sBB:string;TaskJE:Double;var QsLv:Integer):string; overload; //获取单据某制单人员的审批人员
function GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,DDHNo,sBB:string;TaskJE:Double;var QsLv:Integer):string; overload; //获取单据某制单人员的审批人员

procedure GetBillSignRuls(BllName:string;var canTJ,canSign:Boolean;var MaxLv:Integer);  //获取单据签审规则
procedure AddSignTask(BllName,MainTbl,KeyFld,OpenNo,DDHNo,Mess,ExamMan:string;QsLevel:Integer;sBB:string;TaskJE:Double;SQMan:string='');  //添加签审任务
procedure undoSignTask(BllName,KeyFld,OpenNo:string);  //撤消已提交的签审任务
function TranMainTblByBllName(BllName:string):string;  //根据单据名称转换出主表名称
function HasPassedThisTask(BllName,OpenNo,NextExamMan:string):Boolean;   //如果下一个审批人员曾经同意过这个签审单
function GetBllTaskJE(cdsMain:TADOQuery;BllName:string;var sBB:string;var RmbJE:Double):Double;  //获取当前单据的签审金额,并将需要签审的金额转换为人民币金额

function isExmineMan(MainTblName,KeyField,sNo,ExMan:string):Boolean;  //判断用户是否是该单据的审批人员

implementation

uses Sv_Data,MyPublic,Values;

function BillIsOpenSubmit(BllName:string;FrmClassName:string):Boolean;  //单据是否开启了提交功能
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审规则表 ');
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.Open;
    if Qry.IsEmpty and (BllName<>'') then begin
      Qry.Append;
      SampleData(Qry,'单据名称',BllName);
      SampleData(Qry,'开启提交',True);
      SampleData(Qry,'开启签审',False);
      SampleData(Qry,'总签审层级',0);
      Qry.Post;
    end;
    if FrmClassName>'' then begin
      SampleData(Qry,'窗体类名',FrmClassName);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    Result := Qry.FieldByName('开启提交').AsBoolean;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function BillIsOpenSign(BllName:string;FrmClassName:string):Boolean;  //单据是否开启了签审功能
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审规则表 ');
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.Open;
    if Qry.IsEmpty and (BllName<>'') then begin
      Qry.Append;
      SampleData(Qry,'单据名称',BllName);
      SampleData(Qry,'开启提交',True);
      SampleData(Qry,'开启签审',False);
      SampleData(Qry,'总签审层级',0);
      Qry.Post;
    end;
    if FrmClassName>'' then begin
      SampleData(Qry,'窗体类名',FrmClassName);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    Result := Qry.FieldByName('开启签审').AsBoolean;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function BillCanEditAfterSign(BllName:string;FrmClassName:string):Boolean;    //单据签审后是否仍允许编辑数据
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审规则表 ');
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.Open;
    if Qry.IsEmpty and (BllName<>'') then begin
      Qry.Append;
      SampleData(Qry,'单据名称',BllName);
      SampleData(Qry,'开启提交',True);
      SampleData(Qry,'开启签审',False);
      SampleData(Qry,'总签审层级',0);
      Qry.Post;
    end;
    if FrmClassName>'' then begin
      SampleData(Qry,'窗体类名',FrmClassName);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    Result := Qry.FieldByName('签审后仍允许编辑').AsBoolean;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function BillMxDataSource(BllName:string;DefaMxSource:string=''):string;   //单据的商品明细配置的数据源，默认为“产品表”
var
  Qry:TADOQuery;
  MxSource:string;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审规则表 ');
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.Open;
    if Qry.IsEmpty and (BllName<>'') then begin
      Qry.Append;
      SampleData(Qry,'单据名称',BllName);
      SampleData(Qry,'开启提交',True);
      SampleData(Qry,'开启签审',False);
      SampleData(Qry,'总签审层级',0);
      SampleData(Qry,'明细数据源',DefaMxSource);
      Qry.Post;
    end;
    MxSource := Trim(Qry.FieldByName('明细数据源').AsString);
    if MxSource='' then begin
      if DefaMxSource='' then DefaMxSource:='产品表';
      MxSource:=DefaMxSource;
    end;
    Result := MxSource;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function DataHasSigned(QsState:string):Boolean; overload;      //数据是否已被审批
var
  HasSigned:Boolean;
begin
  HasSigned := SameText('审批中',QsState) or SameText('已通过',QsState) or SameText('已中止',QsState);
  Result := HasSigned;
end;

function DataHasSigned(dSet:TDataSet):Boolean;  overload;   //数据是否已被审批
var
  HasSigned:Boolean;
  QsState:string;
begin
  HasSigned := False;
  if dSet.FindField('签审状态')<>nil then Begin
    QsState := GetSS(dSet,'签审状态');
    HasSigned := DataHasSigned(QsState);  //数据是否已被审批
  End;
  Result := HasSigned;
end;

function DataHasSigned(MainTbl,KeyFld,KeyNo:string):Boolean; overload;      //数据是否已被审批
var
  QsState:string;
  HasSigned:Boolean;
begin
  QsState := GetFldValue(MainTbl,'签审状态',KeyFld+'='+addYH(KeyNo));
  HasSigned := DataHasSigned(QsState);  //数据是否已被审批
  Result := HasSigned;
end;

function GetDataCurSignLevel(BllName,MainTbl,KeyFld,KeyNo:string):Integer;      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求
var
  Qry:TADOQuery;
  toLv:Integer;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审任务列表 ');
    Qry.SQL.Add('Where 单据名称='+AddYH(BllName));
    Qry.SQL.Add('  and 单据号码='+AddYH(KeyNo));
    Qry.SQL.Add('  and ISNULL(是否已审,0)=0');
    Qry.SQL.Add('  and ISNULL(已删除,0)=0');
    Qry.SQL.Add('Order By 申请日期 DESC');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      Qry.First;
      toLv := GetII(Qry,'签审级别');
    end else begin
      if DataHasSigned(MainTbl,KeyFld,KeyNo)=True then begin      //数据是否已被审批
        toLv := -1;   //已被审批
      end else begin
        toLv := 0;    //还没有发起签审请求
      end;
    end;
    Result := toLv;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetDataCurSignMan(BllName,MainTbl,KeyFld,KeyNo:string):string;      //获取数据当前正在请求谁主审,主审人
var
  Qry:TADOQuery;
  SignMan:string;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审任务列表 ');
    Qry.SQL.Add('Where 单据名称='+AddYH(BllName));
    Qry.SQL.Add('  and 单据号码='+AddYH(KeyNo));
    Qry.SQL.Add('  and ISNULL(是否已审,0)=0');
    Qry.SQL.Add('  and ISNULL(已删除,0)=0');
    Qry.SQL.Add('Order By 申请日期 DESC');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      Qry.First;
      SignMan := GetSS(Qry,'当前主审人');
    end else begin
      if DataHasSigned(MainTbl,KeyFld,KeyNo)=True then begin      //数据是否已被审批
        SignMan := '〇';   //已被审批
      end else begin
        SignMan := '◇';    //还没有发起签审请求
      end;
    end;
    Result := SignMan;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function ManisLastSigner(sMan,BllName,MainTbl,KeyFld,OpenNo:string):Boolean;   //如果当前用户已签审过，并且是最后一个签审人
var
  Qry:TADOQuery;
  thisMan:string;
  MaxLv,ManLv,thisLv:Integer;
  isLaster:Boolean;  //是不是最后一个签审的人
begin
  ManLv := -1;   //默认没有签审过
  MaxLv := -1;   //默认没有任何人签审过
//  isLaster := False;  //默认不是最后一个签审人
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select 签审级别,签审签名 From 签审任务列表 ');
    Qry.SQL.Add('Where 单据名称='+AddYH(BllName));
    Qry.SQL.Add('  and 单据号码='+AddYH(OpenNo));
    Qry.SQL.Add('  and ISNULL(是否已审,0)=1');
    Qry.SQL.Add('  and ISNULL(已删除,0)=0');
    Qry.SQL.Add('Order By 签审级别 DESC');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      thisLv := GetII(Qry,'签审级别');
      thisMan := GetSS(Qry,'签审签名');
      if thisLv>MaxLv then MaxLv := thisLv;
      if SameText(thisMan,sMan)=True then begin
        ManLv := thisLv;   //记住当前用户曾经签审过的级别
      end;
      if (ManLv>0) and (MaxLv>ManLv) then Break; //已经可以判断了，不必要再循环
      Qry.Next;
    end;
    if ManLv<0 then begin  //如果本人未曾签审过
      isLaster := False;
    end else begin
      if MaxLv=ManLv then begin    //正好是最后一个签审人
        isLaster := True;
      end else
      if MaxLv>ManLv then begin  //下一级领导签审过
        isLaster := False;
      end else begin  //(MaxLv<ManLv) 此情况其实是不存在的，不可能存在，ManLv<0已排除此情况
        isLaster := False;
      end;
    end;
    Result := isLaster;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;


procedure GetBillSignRuls(BllName:string;var canTJ,canSign:Boolean;var MaxLv:Integer);  //获取单据签审规则
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审规则表 ');
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.Open;
    if Qry.IsEmpty and (BllName<>'') then begin
      Qry.Append;
      SampleData(Qry,'单据名称',BllName);
      SampleData(Qry,'开启提交',True);
      SampleData(Qry,'开启签审',False);
      SampleData(Qry,'总签审层级',0);
      Qry.Post;
    end;
    canTJ := Qry.FieldByName('开启提交').AsBoolean;
    canSign := Qry.FieldByName('开启签审').AsBoolean;
    MaxLv := Qry.FieldByName('总签审层级').AsInteger;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetRealManValue(sVv:string):string;  //如果sVv是个变量,获取真正的变量值
var
  sRv:string;
begin
  sRv:=sVv;
  if SameText(sVv,'[理单人员]')=True then begin
    sRv:=GetManList('CHARINDEX(''L'',岗位)>0');     //人员列表，中间用;分隔
  end else
  if SameText(sVv,'[业务人员]')=True then begin
    sRv:=GetManList('CHARINDEX(''D'',岗位)>0');     //人员列表，中间用;分隔
  end else
  if SameText(sVv,'[单证人员]')=True then begin
    sRv:=GetManList('CHARINDEX(''E'',岗位)>0');     //人员列表，中间用;分隔
  end else
  if SameText(sVv,'[部门经理]')=True then begin
    sRv:=GetManList('CHARINDEX(''C'',岗位)>0');     //人员列表，中间用;分隔
  end else
  if SameText(sVv,'[面料采购]')=True then begin
    sRv:=GetManList('CHARINDEX(''H'',岗位)>0');     //人员列表，中间用;分隔
  end else
  if SameText(sVv,'[辅料采购]')=True then begin
    sRv:=GetManList('CHARINDEX(''U'',岗位)>0');     //人员列表，中间用;分隔
  end;
  Result:=sRv;
end;

function GetAnalyRuleMan(sRules:string;TaskJE:Double;MainTbl,KeyFld,KeyNo:string):string;  //根据配置规则获取符合条件的审批人
Var
  LList: TStrings;
  Idx, Pat: Integer;
  sRl, sXm, sFd, sTj, sVv, sMan: String;
  Fdv:string;  //字段对应的值
Begin
  sMan := '已通过';  //默认没找到匹配的规则的话，返回已通过
  LList := TStringList.Create;
  Try
    SetStrToList(sRules, LList, ';');
    For Idx := 0 To LList.Count - 1 Do Begin
      sRl := LList.Strings[Idx];
      Pat := Pos('(', sRl);
      If Pat <= 0 Then Begin
        sXm := sRl;
        sFd := '';
        sTj := '';
        sVv := '';
      End
      Else Begin
        sXm := Copy(sRl, 1, Pat - 1);
        Delete(sRl, 1, Pat);
        sRl := StringReplace(sRl, '(', '', [rfReplaceAll, rfIgnoreCase]);
        sRl := StringReplace(sRl, ')', '', [rfReplaceAll, rfIgnoreCase]);
        If Pos('>=', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('>=', sRl)-1);
          sTj := '>=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('>', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('>', sRl)-1);
          sTj := '>';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('<=', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('<=', sRl)-1);
          sTj := '<=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('<', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('<', sRl)-1);
          sTj := '<';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('!=', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('<', sRl)-1);
          sTj := '!=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('=', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('=', sRl)-1);
          sTj := '=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('∈∈', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('∈∈', sRl)-1);
          sTj := '∈∈';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else If Pos('!∈', sRl) > 0 Then Begin
          sFd := Copy(sRl,1,Pos('!∈', sRl)-1);
          sTj := '!∈';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End
        Else Begin
          sFd := '';
          sTj := '';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sVv := sRl;
        End;
      End;

      if (sVv>'') and (Copy(sVv,1,1)='[') then begin
        sVv:=GetRealManValue(sVv);  //如果sVv是个变量,获取真正的变量值
      end;
      sVv:=StringReplace(sVv,'、',';',[rfReplaceAll]);
      sVv:=StringReplace(sVv,',',';',[rfReplaceAll]);
      SetStrToList(sVv,DList,';');

      if (sFd>'') and (MainTbl>'') and (KeyFld>'') and (KeyNo>'') then begin
        Fdv:=GetFldValue(MainTbl,sFd,KeyFld+'='+addYH(KeyNo));
      end else begin
        Fdv:='';
      end;

      if (sTj='') or (sFd='') then begin
        sMan := sXm;
      end else
      if sTj='>=' then begin
        if Fdv>=sVv then begin
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='>' then begin
        if Fdv>sVv then begin
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='!=' then begin
        if Fdv<>sVv then begin
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='=' then begin
        if (Fdv=sVv) or (DList.IndexOf(Fdv)<>-1) then begin   //包含在列表中也算
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='<=' then begin
        if Fdv<=sVv then begin
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='<' then begin
        if Fdv<sVv then begin
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='∈∈' then begin   //包含
        if (DList.IndexOf(Fdv)<>-1) or (MyPos(sVv,Fdv)>0) then begin
          sMan := sXm;
          Break;
        end;
      end else
      if sTj='!∈' then begin   //包含
        if (DList.IndexOf(Fdv)=-1) and (MyPos(sVv,Fdv)=0) then begin
          sMan := sXm;
          Break;
        end;
      end;
    End;
    Result := sMan;
  Finally
    LList.Free;
  End;
End;

function GetManRuleQPJE(BllName,sMan:string):Double;    //查询签审规则查询签审主管的起评金额
var
  Qry:TADOQuery;
  JE,MaxJE:Double;
  QsFld,JeFld,qsMan:string;
  Idx:Integer;
begin
  Qry:=CreateAdoQ();
  try
    MaxJE:=0;
    Qry.SQL.Add('SELECT * FROM 签审规则表 ');
    Qry.SQL.Add('WHERE 单据名称='+addYH(BllName));
    Qry.Open;
    for Idx:=Low(CnNum) to High(CnNum) do begin
      QsFld:=Format('%s级签审',[CnNum[Idx]]);
      JeFld:=Format('%s级起评金额',[CnNum[Idx]]);
      if (Qry.FindField(QsFld)=nil) Or (Qry.FindField(JeFld)=nil) then Continue;
      qsMan:=GetSS(Qry,QsFld);
      if sMan<>qsMan then Continue;
      JE:=GetFF(Qry,JeFld);
      if JE>MaxJE then begin
        MaxJE:=JE;
      end;
    end;
    Result:=MaxJE;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;


function GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,DDHNo,sBB:string;TaskJE:Double;var QsLv:Integer):string; overload; //获取单据某制单人员的审批人员
var
  Qry:TADOQuery;
  sMan,sYwy,sFld,QpFld:string;      //QpFld:起评等级字段
  MaxLv,Pat:Integer;
  QpJE:Double;   //当前级别的起评金额
begin
  case QsLv of
    0,1: begin sFld := '一级签审'; QpFld := '一级起评金额'; end;
    2:   begin sFld := '二级签审'; QpFld := '二级起评金额'; end;
    3:   begin sFld := '三级签审'; QpFld := '三级起评金额'; end;
    4:   begin sFld := '四级签审'; QpFld := '四级起评金额'; end;
    5:   begin sFld := '五级签审'; QpFld := '五级起评金额'; end;
    6:   begin sFld := '五级签审'; QpFld := '五级起评金额'; end;
    else begin
      Result := '!@#$';
      MessageError('签审规则超出设计范围，最多五级！');
      Exit;
    end;
  end;

  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审规则表 ');
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.Open;
    sMan  := Qry.FieldByName(sFld).AsString;
    MaxLv := Qry.FieldByName('总签审层级').AsInteger;
    QpJE  := GetFF(Qry,QpFld);   //当前级别的起评金额
    if MaxLv>0 then begin
      if QsLv>MaxLv then begin  //已经超出总签审层级
        sMan := '已通过';
      end;
    end;

    sMan := GetAnalyRuleMan(sMan,TaskJE,MainTbl,KeyFld,KeyNo);  //根据配置规则获取符合条件的审批人

    if SameText(sMan,'[主管]') or SameText(sMan,'主管') or SameText(sMan,'[部门主管]')  then Begin
      sMan := GetFldValue('用户表','上级领导','姓名='+addYH(ZdyMC));
      if sMan='' then begin
        sMan:=Format('错误,%s没有设置上级主管',[ZdyMC]);
        MessageError(Format('<%s>在用户管理中没有设置上级领导，请联系主管设置！',[ZdyMC]));
      end;
    End else
    if SameText(sMan,'[订单业务员]') or SameText(sMan,'订单业务员') then Begin
      if TblExistFld(MainTbl,'订单号')=True then begin
        DDHNo:=GetFldValue(MainTbl,'订单号',Format('%s=''%s''',[KeyFld,KeyNo]));
      end;
      if DDHNo='' then begin
        sMan:='错误,无订单号,找不到签审业务员';
      end else begin
        sMan := GetFldValue('订单号表','业务员名称','订单号='+addYH(DDHNo));
        if sMan='' then begin
          if FldValueExist('订单号表','订单号',DDHNo)=False then begin
            sMan:=Format('错误,订单号"%s"不存在',[DDHNo]);
          end else begin
            sMan:=Format('错误,订单号%s的业务员为空',[DDHNo]);
          end;
        end;
      end;
    End else
    if MyPos(sMan,'[订单理单人员],订单理单人员,[订单跟单人员],订单跟单人员',',')>0 then Begin
      if TblExistFld(MainTbl,'订单号')=True then begin
        DDHNo:=GetFldValue(MainTbl,'订单号',Format('%s=''%s''',[KeyFld,KeyNo]));
      end;
      if DDHNo='' then begin
        sMan:='错误,无订单号,找不到理单人员';
      end else begin
        sMan := GetFldValue('订单号表','理单人员','订单号='+addYH(DDHNo));
        if sMan='' then begin
          if FldValueExist('订单号表','订单号',DDHNo)=False then begin
            sMan:=Format('错误,订单号"%s"不存在',[DDHNo]);
          end else begin
            sMan:=Format('错误,订单号%s的理单人员为空',[DDHNo]);
          end;
        end;
      end;
    End else
    if MyPos(sMan,'[发票业务员],发票业务员',',')>0 then Begin
      if TblExistFld(MainTbl,'发票号')=True then begin
        DDHNo:=GetFldValue(MainTbl,'发票号',Format('%s=''%s''',[KeyFld,KeyNo]));
      end;
      if DDHNo='' then begin
        sMan:='错误,无发票号,找不到签审发票业务员';
      end else begin
        sMan := GetFldValue('信用证条款','业务员名称','发票号='+addYH(DDHNo));
        if sMan='' then begin
          if FldValueExist('信用证条款','订单号',DDHNo)=False then begin
            sMan:=Format('错误,单证发票号%s不存在',[DDHNo]);
          end else begin
            sMan:=Format('错误,单证发票号%s的业务员为空',[DDHNo]);
          end;
        end;
      end;
    End else
    if MyPos(sMan,'[业务主管],业务主管,[订单业务主管],订单业务主管',',')>0 then Begin
      sYwy := GetFldValue('订单号表','业务员名称','订单号='+addYH(DDHNo));   //先找到订单的业务员
      sMan := GetFldValue('用户表','上级领导','姓名='+addYH(sYwy));   //找到业务员对应主管
      if sMan='' then begin
        if DDHNo='' then sMan:='错误,无订单号'
        else if sYwy='' then sMan:='错误,无业务员'
        else sMan:=Format('错误,%s无主管',[sYwy]);
        MessageError(Format('警示：获取业务主管失败,原因：%s',[sMan]));
      end;
    End else
    if MyPos(sMan,'[面料采购],面料采购',',')>0 then Begin
      sMan := GetRealManValue(sMan);
      sMan := StringReplace(sMan,';','/',[rfReplaceAll]);
      if sMan='' then sMan:='错误,用户表没有配置[面料采购]人员';
      MessageError(Format('警示：获取业务主管失败,原因：%s',[sMan]));
    End else
    if MyPos(sMan,'[辅料采购],辅料采购',',')>0 then Begin
      sMan := GetRealManValue(sMan);
      sMan := StringReplace(sMan,';','/',[rfReplaceAll]);
      if sMan='' then sMan:='错误,用户表没有配置[辅料采购]人员';
      MessageError(Format('警示：获取业务主管失败,原因：%s',[sMan]));
    End else
    if SameText(sMan,'[订单操作员]') or SameText(sMan,'订单操作员') then Begin
      if TblExistFld(MainTbl,'订单号')=True then begin
        DDHNo:=GetFldValue(MainTbl,'订单号',Format('%s=''%s''',[KeyFld,KeyNo]));
      end;
      sMan := GetFldValue('订单号表','操作人','订单号='+addYH(DDHNo));
      if sMan='' then begin
        sMan:=Format('错误,订单号"%s"的"操作员"的值为空',[DDHNo]);
      end;
    End else
    if SameText(sMan,'[财务主管]') or SameText(sMan,'财务主管') then Begin
      sMan := GetFldValue('用户表','姓名','职务='+addYH('财务主管'));
      if sMan='' then sMan:='错误,职务=[财务主管]的岗位人员为空';
    End else
    if SameText(sMan,'[财务]') or SameText(sMan,'财务') then Begin
      sMan := GetFldValue('用户表','姓名','职务='+addYH('财务'));
      if sMan='' then sMan:='错误,职务=[财务]的岗位人员为空';
    End else
    if SameText(sMan,'[出纳]') or SameText(sMan,'出纳') then Begin
      sMan := GetFldValue('用户表','姓名','职务='+addYH('出纳'));
      if sMan='' then sMan:='错误,职务=[出纳]的岗位人员为空';
    End else
    if SameText(sMan,'[总经理]') or SameText(sMan,'总经理') then Begin
      sMan := GetFldValue('用户表','姓名','职务='+addYH('总经理'));
      if sMan='' then sMan:='错误,职务=[总经理]的岗位人员为空';
    End else
    if SameText(sMan,'[业务员名称]') or SameText(sMan,'[制单员名称]') or SameText(sMan,'[录入员]') then Begin
      sMan := ZdyMC;
      if sMan='' then sMan:='错误,制单员名称为空';
    End else
    if Pos('[',sMan)>0 then begin //如果是一个变量
      sYwy:=sMan;
      Pat:=Pos('[',sYwy);
      Delete(sYwy,1,Pat);
      Pat:=Pos(']',sYwy);
      if Pat>0 then begin
        sYwy:=Copy(sYwy,1,Pat-1);
      end;
      if TblExistFld(MainTbl,sYwy)=True then begin
        sYwy:=GetFldValue(MainTbl,sYwy,Format('%s=''%s''',[KeyFld,KeyNo]));
        if sYwy>'' then sMan:=sYwy;
      end;
    end;

    if (sMan='') and (GetBB(Qry,'开启签审')=True) then begin
      sMan:=Format('错误,"%s"第%d级没有设置有效的审批人！',[BllName,QsLv]);
      Result := sMan;
      MessageError(sMan);
      Exit;
    end;

    if (QpJE>0) then begin   //如果当前级别设置了起评金额
      if TaskJE<QpJE then begin  //需签审金额小于起评金额,跳过当前签审,直接转入下一级签审
        QsLv := QsLv +1;
        sMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,DDHNo,TaskJE,QsLv);   //嵌套至下一个
      end;
    end;
    if Pos('☆',sMan)>0 then  begin     //如果名字中包含(○),说明此人不参与审批,只是流转给他
      AddSignTask(BllName,MainTbl,KeyFld,KeyNo,DDHNo,'业务签审通知',sMan,QsLv,sBB,TaskJE,ZdyMC);  //添加下一级签审任务
      QsLv := QsLv +1;
      sMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,DDHNo,TaskJE,QsLv);   //嵌套至下一个
    end;
    Result := sMan;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,DDHNo,sBB:string;TaskJE:Double;var QsLv:Integer):string; overload;  //获取单据某制单人员的审批人员
var
  ZdyMC:string;  //制单员名称
begin
  if TblExistFld(MainTbl,'制单员名称')=True then begin
    ZdyMC := GetFldValue(MainTbl,'制单员名称',KeyFld+'='+addYH(KeyNo));
  end else
  if TblExistFld(MainTbl,'业务员名称')=True then begin
    ZdyMC := GetFldValue(MainTbl,'业务员名称',KeyFld+'='+addYH(KeyNo));
  end;
  Result := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,DDHNo,sBB,TaskJE,QsLv); //获取单据某制单人员的审批人员
end;

procedure AddSignTask(BllName,MainTbl,KeyFld,OpenNo,DDHNo,Mess,ExamMan:string;QsLevel:Integer;sBB:string;TaskJE:Double;SQMan:string);  //添加签审任务
var
  Qry:TADOQuery;
begin
  if SQMan='' then SQMan := PuserName;
  if sBB='' then sBB:='RMB';
  
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审任务列表 ');
    Qry.SQL.Add('Where 单据名称='+AddYH(BllName));
    Qry.SQL.Add('  and 单据号码='+AddYH(OpenNo));
    Qry.SQL.Add('  and 签审级别='+InttoStr(QsLevel));
    Qry.SQL.Add('  and ISNULL(是否已审,0)=0');
    Qry.SQL.Add('  and ISNULL(已删除,0)=0');
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'任务ID',GetUUID);
    end;
    SampleData(Qry,'单据名称',BllName);
    SampleData(Qry,'实体表名',MainTbl);
    SampleData(Qry,'单据主键',KeyFld);
    SampleData(Qry,'单据号码',OpenNo);
    SampleData(Qry,'订单号',DDHNo);
    SampleData(Qry,'签审摘要',Mess);
    SampleData(Qry,'签审级别',QsLevel);
    SampleData(Qry,'当前主审人',ExamMan);
    SampleData(Qry,'申请日期',Now,True);
    SampleData(Qry,'申请人',SQMan);
    SampleData(Qry,'金额',TaskJE,2);
    SampleData(Qry,'币别',sBB);
    SampleData(Qry,'服务器地区',CurSrvArea);
    SampleData(Qry,'更新时间',GetSrvDate(),True);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure undoSignTask(BllName,KeyFld,OpenNo:string);  //撤消已提交的签审任务
var
  Qry:TADOQuery;
  sRemark:string;
begin
  sRemark:=FormatDateTime('yy-mm-dd hh:nn',Now)+format(' %s 撤消提交.',[PUserName]);
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('UPDATE 签审任务列表 ');
    Qry.SQL.Add(' SET 已删除=1, ');
    Qry.SQL.Add('     更新时间=GETDATE(), ');
    Qry.SQL.Add('     备注='+AddYH(sRemark));
    Qry.SQL.Add('Where 单据名称='+addYH(BllName));
    Qry.SQL.Add('  and 单据号码='+Addyh(OpenNo));
    Qry.SQL.Add('  and ISNULL(已删除,0)=0 ');
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

function TranMainTblByBllName(BllName:string):string;  //根据单据名称转换出主表名称
var
  MTbl:string;
begin
  MTbl:=BllName;
  if SameText(BllName,'补单申请表') then MTbl:='补单申请表'
  else if SameText(BllName,'裁剪开料单') then MTbl:='裁剪开料单'
  else if SameText(BllName,'采购加工合同') then MTbl:='采购加工合同'
  else if SameText(BllName,'成品加工合同') then MTbl:='采购加工合同'
  else if SameText(BllName,'辅料采购合同') then MTbl:='采购加工合同'
  else if SameText(BllName,'面料采购合同') then MTbl:='采购加工合同'
  else if SameText(BllName,'仓库_成品出库单') then MTbl:='仓库_成品出库单'
  else if SameText(BllName,'成品入库单') then MTbl:='仓库_成品入库单'
  else if SameText(BllName,'电放申请表') then MTbl:='电放申请表'
  else if SameText(BllName,'订单评审表') then MTbl:='订单评审表'
  else if SameText(BllName,'付款申请单') then MTbl:='付款申请单'
  else if SameText(BllName,'供应商调查表') then MTbl:='供应商调查表'
  else if SameText(BllName,'核价单明细') then MTbl:='核价单明细'
  else if SameText(BllName,'国内工厂') then MTbl:='客户表'
  else if SameText(BllName,'国外客户') then MTbl:='客户表'
  else if SameText(BllName,'客户开发跟踪记录表') then MTbl:='客户开发跟踪记录表'
  else if SameText(BllName,'生产传递单') then MTbl:='生产传递单'
  else if SameText(BllName,'收款记录') then MTbl:='收款记录'
  else if SameText(BllName,'外销合同') then MTbl:='外销合同'
  else if SameText(BllName,'销售合同') then MTbl:='销售合同'
  else begin
    MessageError(Format('单据"%s"对应的主表未知! 函数:TranMainTblByBllName()，请联系管理员处理！',[BllName]));  //此情况通过为提交员工未升级版本导致
  end;
  Result := Mtbl;
end;

function HasPassedThisTask(BllName,OpenNo,NextExamMan:string):Boolean;   //如果下一个审批人员曾经同意过这个签审单
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Application);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 签审任务列表 ');
    Qry.SQL.Add('Where 单据名称='+AddYH(BllName));
    Qry.SQL.Add('  and 单据号码='+AddYH(OpenNo));
    Qry.SQL.Add('  and 签审结论='+AddYH('同意'));
    Qry.SQL.Add('  and CHARINDEX(签审签名,'+addYH(NextExamMan)+')>0 ');
    Qry.SQL.Add('  and ISNULL(是否已审,0)=1');
    Qry.SQL.Add('  and ISNULL(已删除,0)=0');
    Qry.Open;
    Result := (Qry.RecordCount>0);     //如果存在记录，说明该单该人已经签审同意过
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetBllTaskJE(cdsMain:TADOQuery;BllName:string;var sBB:string;var RmbJE:Double):Double;  //获取当前单据的签审金额,并将需要签审的金额转换为人民币金额
var
  JeFld:string;
  TaskJE,HL:Double;
begin
  TaskJE := 0;
  JeFld := GetFldValue('签审规则表','金额字段','单据名称='+addYH(BllName));
  if cdsMain.FindField(JeFld)<>nil then begin
    TaskJE := GetFF(cdsMain,JeFld);
  end;
  sBB:='RMB';
  if cdsMain.FindField('币别')<>nil then sBB:=GetSS(cdsMain,'币别')
  else if cdsMain.FindField('币制')<>nil then sBB:=GetSS(cdsMain,'币制')
  else if cdsMain.FindField('外币币别')<>nil then sBB:=GetSS(cdsMain,'外币币别')
  else if cdsMain.FindField('明细币别')<>nil then sBB:=GetSS(cdsMain,'明细币别')
  else if cdsMain.FindField('支付币别')<>nil then sBB:=GetSS(cdsMain,'支付币别');

  HL:=GetFldValue('F_外币汇率表','汇率','简写='+addYH(sBB),varDouble);
  if HL=0 then begin
    if SameText('USB',sBB) then HL:=7
    else if SameText('$',sBB) then HL:=7
    else if SameText('RUB',sBB) then HL:=0.09196   //官方中间价	约 0.09196 人民币	2026年1月26日
    else if SameText('HKD',sBB) then HL:=1.06
    else HL:=1;
  end;
  RmbJE:=Round(TaskJE*HL*100)/100;
  Result := TaskJE;
end;

function isExmineMan(MainTblName,KeyField,sNo,ExMan:string):Boolean;  //判断用户是否是该单据的审批人员
var
  Cond:string;
begin
  Cond:=Format(' 单据名称=''%s'' And 单据号码=''%s'' ',[MainTblName,sNo]);
  Result:=FldValueExist('签审任务列表','签审签名',exMan,Cond);
end;

end.
