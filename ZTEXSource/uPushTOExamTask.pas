unit uPushTOExamTask;

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd,DateUtils, DsetOpr;


procedure PushTOExamTask(TblName,KeyFld,OpenNO,ExamMan,exLv:string;cdsSet:TDataSet=nil);  //提交单据至审批

implementation

uses Sv_Data, Values, MyPublic;

function GetRealTblName(TblName:string):string;  //返回真正的表名
var
  sTbl:string;
  Pat:Integer;
begin
  sTbl:=TblName;
  Pat := Pos('-',TblName);
  if Pat>0 then begin
    sTbl := Copy(TblName,1,Pat-1);
  end;
  Result := sTbl;
end;

function GetExamLvMan(TblName:string;exLv:string='0';cdsSet:TDataSet=nil):string;  //获取单据定义的审批人
var
  Qry:TADOQuery;
  sMan,sFld,ss:string;
  Pat1,Pat2:Integer;
begin
  sMan:='';
//  ShowMessage('单据定义的审批人:001');
  Qry := TADOQuery.Create(nil);
  try
//    ShowMessage('单据定义的审批人:002');
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From S_审批人规则';
    Qry.SQL.Add('Where 单据名='+addYH(TblName));
//    ShowMessage('单据定义的审批人:003');
    try
//      ShowMessage('单据定义的审批人:004');
      Qry.Open;
//      ShowMessage('单据定义的审批人:005  Open success');
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
    if Qry.Active=False then begin
      MessageError('获取审批人规则失败！');
    end;
//    ShowMessage('单据定义的审批人:006  exLv:'+exLv);
    case StrToIntDef(exLv,0) of
      0: sMan := GetSS(Qry,'审批一级人','',True);        //主管经理
      1: sMan := GetSS(Qry,'审批二级人','',True);        //总经理
      2: sMan := GetSS(Qry,'审批三级人','',True);        //董事长
      3: sMan := GetSS(Qry,'审批四级人','',True);
    end;
//    ShowMessage('单据定义的审批人:006-2  exLv:'+exLv+' | '+sMan);
//    if sMan='' then begin
//      raise Exception.Create(Format('单据【%s】没有定义%s的审批人',[tblName,exLv]));
//    end;
    //开始翻译sMan
//    ShowMessage('单据定义的审批人:007');
    if Assigned(cdsSet) and (Pos('[',sMan)>0) then begin   //定义的是一个变量
      Pat1 := Pos('[',sMan);
      Pat2 := Pos(']',sMan);
      sFld := Copy(sMan,Pat1+1,pat2-pat1-1);
      if cdsSet.FindField(sFld)<>nil then begin
        ss := GetSS(cdsSet,sFld);
        if ss='' then raise Exception.Create(Format('单据【%s】没有%s的值',[tblName,sMan]));
        sMan:= ss;
      end;
    end;
    Result := sMan;
//    ShowMessage('单据定义的审批人:'+sMan);
  finally
    Qry.Free;
  end;
end;

procedure PushTOExamTask(TblName,KeyFld,OpenNO,ExamMan,exLv:string;cdsSet:TDataSet=nil);  //提交单据至审批
begin
  if Copy(ExamMan,Length(ExamMan),1)<>';' then ExamMan := ExamMan+';';
  DSQL.Clear;
  DSQL.Text := 'Update S_审批信息 Set 删除标识=1,删除日期=GETDATE() ';
  DSQL.Add('Where 单据名='+addYH(TblName)+' and 单据号='+addYH(OpenNO)+' and isnull(删除标识,0)=0 ; ');
  DSQL.Add(' ');
  DSQL.Add('insert into S_审批信息 ');
  DSQL.Add('  (单据名,单据号,当前审批轮次,当前主审人,申请人,申请日期,部门名称,业务员名称) ');
  DSQL.Add('  values (' + AddYH(TblName)+',' + AddYH(OpenNO) +','+exLv+',' + AddYH(ExamMan)+ ',' +ADDYH(PuserName)+
       ',GETDATE(),'+ADDYH(Pbmmc)+','+ADDYH(PuserName)+')' );

  try
    RunSQL(DSQL);
    RunSQL('Update '+ GetRealTblName(TblName)+' Set 提交=1 where '+KeyFld+'='+addYH(OpenNo));
    if TblExistFld(GetRealTblName(TblName),'审批领导')=True then Begin
      RunSQL('Update '+ GetRealTblName(TblName)+' Set 审批领导='+ADDYH(ExamMan)+' where '+KeyFld+'='+addYH(OpenNo));
    End;

//    ShowMessage('以下同步变更数据集。');
    if Assigned(cdsSet) and (cdsSet.IsEmpty=False) then begin
      if Assigned(cdsSet.FindField('提交')) then DsetOpr.SampleData(cdsSet,'提交',True);
      if Assigned(cdsSet.FindField('审批领导')) then DsetOpr.SampleData(cdsSet,'审批领导',ExamMan);
      if cdsSet.State in [dsInsert,dsEdit] then cdsSet.Post;
    end;

    ShowMessage(Format('已提交%s级领导[%s]审核!',[exLv,ExamMan]));
//    ShowMessage('以上同步变更数据集。');
  except
    CopyTo(DSQL.Text);
    MessageError('提交失败！');
  end;
end;


end.
