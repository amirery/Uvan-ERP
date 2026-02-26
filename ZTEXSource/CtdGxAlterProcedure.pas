unit CtdGxAlterProcedure;
//生产工序相关的存储过程自动修改

interface

uses Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd,
  Grids, DbGridEh, DateUtils;

procedure AutoAddField;   //自动增加配置的工序的配套字段
procedure DropProcedure(proName:string);   //删除存储过程
procedure AlterAllProcedure;  //修改工序相关的所有存储过程
procedure AlterGzMXB;       //生产工资明细表  ALTER  PROCEDURE [dbo].[生产工资明细表]
procedure ALterGzHZB;             //生产工资汇总表  ALTER  PROCEDURE [dbo].[生产工资汇总表]
procedure ALterGzFXB;             //生产_员工工资分析表  ALTER  PROCEDURE [dbo].[生产_员工工资分析表]
procedure ALterDeptGzHZB;    //ALTER生产_部门订单工资统计表
procedure AlterBgTRIGGE;  //修改触发器[自动更新工序名称]
procedure AlterSCRBB;     //生产日报表
procedure AlterJYHGTJB;       //生产检验合格品统计表  ALTER  PROCEDURE [dbo].[生产检验合格品统计表]
procedure AlterCalcDaySalary;   //ALTRE计算当日工资存储过程
procedure AlterCalcMonSalary;   //ALTRE计算当月工资存储过程


implementation

uses Sv_Data, MyPublic, Values;

procedure DropProcedure(proName:string);   //删除存储过程
begin
   DSQL.Clear;
   DSQL.Add(Format('IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N''[dbo].[%s]'') AND type in (N''P'', N''PC'')) ',[proName]) );
   DSQL.Add(Format('DROP PROCEDURE [dbo].[%s]',[proName]));
   try
     RunSQL(DSQL);
   except on E: Exception do
      begin
        CopyTo(DSQL.Text);
        MessageError(E.Message);
      end;
   end;
end;

procedure GetSCJJGxList(var GxMcList:TStrings);   //获取车间_计件工序列表
var
  Qry:TADOQuery;
  GxMC,Mc:string;
  vList:TStrings;
  Idx:Integer;
begin
  if Assigned(GxMcList)=False then GxMcList:=TStringList.Create;
  GxMcList.Clear;
  vList:=TStringList.Create;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT DISTINCT 工序编号,工序名称 FROM F_车间工序 ');
    Qry.SQL.Add('WHERE 工序名称>SPACE(0) ');  //isNULL(禁用,0)=0
    Qry.SQL.Add('    AND ISNULL(禁用,0)=0 ');
    Qry.SQL.Add('   AND 计件=1 ');
    Qry.SQL.Add(' ORDER BY 工序编号,工序名称 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      GxMC := Trim(Qry.FieldByName('工序名称').AsString);
      if GxMC='' then begin
        Qry.Next;
        Continue;
      end;
      SetStrToList(GxMC,vList,';');
      for Idx := 0 to vList.Count - 1 do begin
        Mc:=vList.Strings[Idx];
        if Mc='' then Continue;
        if GxMcList.IndexOf(MC)=-1 then GxMcList.Add(Mc);
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    vList.Free;
    Qry.Free;
  end;
end;


procedure AlterAllProcedure;  //修改工序相关的所有存储过程
begin
  AutoAddField;   //自动增加配置的工序的配套字段
  Exit;

  
  AlterSCRBB;     //生产日报表
  ALterGzHZB;    //ALTER生产工资汇总表
  AlterGzMXB;   //ALTER生产工资明细表
  ALterGzFXB;             //生产_员工工资分析表
  ALterDeptGzHZB;    //ALTER生产_部门订单工资统计表
  AlterBgTRIGGE;  //修改触发器
  AlterJYHGTJB;       //生产检验合格品统计表

  AlterCalcDaySalary;   //ALTRE计算当日工资存储过程
  AlterCalcMonSalary;   //ALTRE计算当月工资存储过程

end;

procedure AutoAddField;   //自动增加配置的工序的配套字段
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,MxTbl,ScTbl:String;
  gxSLFld,gxGJFld,gxBTGJFld,gxGSFld:string;
begin
  MxTbl:='生产传递单明细';
  ScTbl:='生产传递单明细_生产';
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    for Idx := 0 to GxmcList.Count - 1 do begin
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      gxSLFld := Format('%s数',[Gxmc]);
      gxGJFld := Format('%s工价',[Gxmc]);
      gxBTGJFld := Format('%s补贴工价',[Gxmc]);
      gxGSFld := Format('%s工时',[Gxmc]);

      rSQL.Add(Format('-- %s ---------------------',[sIdx]));
      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[MxTbl,gxSLFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[MxTbl,gxSLFld]));
      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[MxTbl,gxGJFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[MxTbl,gxGJFld]));
      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[MxTbl,gxBTGJFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[MxTbl,gxBTGJFld]));

      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[ScTbl,gxSLFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[ScTbl,gxSLFld]));
      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[ScTbl,gxGJFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[ScTbl,gxGJFld]));
      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[ScTbl,gxBTGJFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[ScTbl,gxBTGJFld]));
      rSQL.Add(Format('IF COL_LENGTH(''%s'', ''%s'') IS NULL ',[ScTbl,gxGSFld]));
      rSQL.Add(Format('ALTER TABLE %s ADD %s float NULL ',[ScTbl,gxGSFld]));
      rSQL.Add('  ');
    end;
    try
      RunSQL(rSQL);
    except on E: Exception do
      begin
        CopyTo(rSQL.Text);
        MessageError(e.Message);
      end;
    end;
  finally
    rSQL.Free;
    GxmcList.Free;
  end;
end;

procedure AlterGzHZB;             //生产工资汇总表  ALTER  PROCEDURE [dbo].[生产工资汇总表]
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    rSQL.Add('ALTER  PROCEDURE [dbo].[生产工资汇总表]');
    rSQL.Add('AS ');
    rSQL.Add('begin ');
    rSQL.Add('  DECLARE @Day1 Varchar(30),@Day2 Varchar(30) ');
    rSQL.Add('  DECLARE @sDept Varchar(50),@sMan Varchar(50),@sDDH Varchar(50) ');
    rSQL.Add('  Select @Day1=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产开始日期'' ');
    rSQL.Add('  Select @Day2=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产终止日期'' ');
    rSQL.Add('  Select @sDept=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产部门名称'' ');
    rSQL.Add('  Select @sMan=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产完工人员'' ');
    rSQL.Add('  Select @sDDH=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产订单号'' ');
    rSQL.Add('  if ISNULL(@sDDH,SPACE(0))=SPACE(0) SET @sDDH=''%'' ');


    for Idx := 0 to GxmcList.Count - 1 do begin
      if Idx>0 then begin
        rSQL.Add('  UNION ALL ');
      end;
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));
      rSQL.Add('  Select CONVERT(varchar(6),a.生产日期,112) as 月, ');
      rSQL.Add(Format('    ''%s'' as 部门编码,''%s'' as 部门,a.生产人员 as 员工, ',[sIdx,Gxmc]));
      rSQL.Add('	  a.订单号,a.生产传递单号,a.花型中文名称,a.产品规格, ');
      rSQL.Add(Format('	  ISNULL(a.%s数,0) as 完工数量, ',[Gxmc]));
      if SameText('ZTEX',DefaDataBase)=False then begin
        rSQL.Add(Format('	  ISNULL(b.%s工价,0) as 工价,',[Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数*b.%s工价,0) as 工资',[Gxmc,Gxmc]));
      end else begin
        rSQL.Add(Format('	  CAST(ISNULL(b.%s工价,0) as varchar(10))+(CASE WHEN ISNULL(b.%s补贴工价,0)=0 then '''' else ''+''+CAST(ISNULL(b.%s补贴工价,0) as varchar(10))  END )  as 工价,',[Gxmc,Gxmc,Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数,0)*(ISNULL(b.%s工价,0)+ISNULL(b.%s补贴工价,0)) as 工资',[Gxmc,Gxmc,Gxmc]));
      end;
      if Idx=0 then begin
        rSQL.Add('  into #tbl0 ');
      end;
      rSQL.Add('  From 生产传递单明细_生产 a ');
      rSQL.Add('  left join 生产传递单明细 b on b.ID=a.FROM_ID ');
      rSQL.Add(Format('  where ISNULL(a.%s数,0)<>0 ',[Gxmc]));
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)>=@Day1 ');
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)<=@Day2 ');
      rSQL.Add('  and a.订单号 like @sDDH ');
    end;

    rSQL.Add('-- 循环结束 ------------------------------------------------');

    rSQL.Add('');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('  UPDATE #tbl0 ');
    rSQL.Add('    SET 部门=b.所属部门, ');
    rSQL.Add('        部门编码=''--'' ');
    rSQL.Add('  FROM #tbl0 a,F_车间工序 b ');
    rSQL.Add('  Where a.部门=b.工序名称 ');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('');
    rSQL.Add('  if @sDept<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 部门<>@sDept ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  if @sMan<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 员工<>@sMan ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  Select 月,部门 as 完工部门,员工 as 完工人员,订单号, ');
    rSQL.Add('       花型中文名称,产品规格,SUM(完工数量) as 完工数量,工价,SUM(工资) as 工资, ');
    rSQL.Add('       @Day1 as 开始日期,@Day2 as 结束日期,@sDept as 查询部门,@sMan as 查询员工 ');
    rSQL.Add('  From #tbl0 ');
    rSQL.Add('  Group by 月,部门,员工,订单号,花型中文名称,产品规格,工价 ');
    rSQL.Add('  Order By 月,部门,员工,订单号,花型中文名称,产品规格,工价 ');
    rSQL.Add('  ');
    rSQL.Add('  drop table #tbl0 ');
    rSQL.Add('  ');
    rSQL.Add('End ');

   sFile := ExtractFilePath(ParamStr(0))+'紧急备份\AlterGzHZB-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
   rSQL.SaveToFile(sFile);

   RunSQL(rSQL);

   ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;
end;


procedure AlterGzMXB;       //生产工资明细表  ALTER  PROCEDURE [dbo].[生产工资明细表]
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    rSQL.Add('ALTER  PROCEDURE [dbo].[生产工资明细表]');
    rSQL.Add('AS ');
    rSQL.Add('begin ');
    rSQL.Add('  DECLARE @Day1 Varchar(30),@Day2 Varchar(30) ');
    rSQL.Add('  DECLARE @sDept Varchar(50),@sMan Varchar(50),@sDDH Varchar(50) ');
    rSQL.Add('  Select @Day1=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产开始日期'' ');
    rSQL.Add('  Select @Day2=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产终止日期'' ');
    rSQL.Add('  Select @sDept=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产部门名称'' ');
    rSQL.Add('  Select @sMan=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产完工人员'' ');
    rSQL.Add('  Select @sDDH=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产订单号'' ');
    rSQL.Add('  if ISNULL(@sDDH,SPACE(0))=SPACE(0) SET @sDDH=''%'' ');

    for Idx := 0 to GxmcList.Count - 1 do begin
      if Idx>0 then begin
        rSQL.Add('  UNION ALL ');
      end;
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));
      rSQL.Add('  Select CONVERT(varchar(6),a.生产日期,112) as 月, a.生产日期 as 日期, ');
      rSQL.Add(Format('    ''%s'' as 部门编码,''%s'' as 部门,a.生产人员 as 员工, ',[sIdx,Gxmc]));
      rSQL.Add('	  a.订单号,a.生产传递单号,a.花型中文名称,a.产品规格, ');
      rSQL.Add(Format('	  ''%s'' as 工序, ',[Gxmc]));
      rSQL.Add(Format('	  ISNULL(a.%s数,0) as 完工数量, ',[Gxmc]));
      rSQL.Add(Format('   ISNULL(a.次品,0) as 次品,%s ',['']));
      rSQL.Add(Format('   ISNULL(a.%s数,0)-ISNULL(a.次品,0) as 检验合格数, ',[Gxmc]));

      if SameText('ZTEX',DefaDataBase)=False then begin
        rSQL.Add(Format('	  ISNULL(b.%s工价,0) as 工价,',[Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数*b.%s工价,0) as 工资',[Gxmc,Gxmc]));
      end else begin
        rSQL.Add(Format('	  CAST(ISNULL(b.%s工价,0) as varchar(10))+(CASE WHEN ISNULL(b.%s补贴工价,0)=0 then '''' else ''+''+CAST(ISNULL(b.%s补贴工价,0) as varchar(10))  END )  as 工价,',[Gxmc,Gxmc,Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数,0)*(ISNULL(b.%s工价,0)+ISNULL(b.%s补贴工价,0)) as 工资',[Gxmc,Gxmc,Gxmc]));
      end;
      if Idx=0 then begin
        rSQL.Add('  into #tbl0 ');
      end;
      rSQL.Add('  From 生产传递单明细_生产 a ');
      rSQL.Add('  left join 生产传递单明细 b on b.ID=a.FROM_ID ');
      rSQL.Add(Format('  where ISNULL(a.%s数,0)<>0 ',[Gxmc]));
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)>=@Day1 ');
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)<=@Day2 ');
      rSQL.Add('  and a.订单号 like @sDDH ');

    end;

    rSQL.Add('-- 循环结束 ------------------------------------------------');

    rSQL.Add('');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('  UPDATE #tbl0 ');
    rSQL.Add('    SET 部门=b.所属部门, ');
    rSQL.Add('        部门编码=''--'' ');
    rSQL.Add('  FROM #tbl0 a,F_车间工序 b ');
    rSQL.Add('  Where a.部门=b.工序名称 ');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('');

    rSQL.Add('  if @sDept<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 部门<>@sDept ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  if @sMan<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 员工<>@sMan  ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  Select 月,日期,部门编码,部门 as 完工部门,员工 as 完工人员,订单号, ');
    rSQL.Add('       花型中文名称,产品规格,工序,SUM(完工数量) as 完工数量,SUM(次品) as 次品,SUM(检验合格数) as 检验合格数,工价,SUM(工资) as 工资, ');
    rSQL.Add('       @Day1 as 开始日期,@Day2 as 结束日期 ');
    rSQL.Add('  From #tbl0 ');
    rSQL.Add('  Group by 月,日期,部门编码,部门,员工,订单号,花型中文名称,产品规格,工序,工价 ');
    rSQL.Add('  Order By 月,部门编码,部门,员工,日期,订单号,花型中文名称,产品规格,工序,工价 ');
    rSQL.Add(' ');
    rSQL.Add('  drop table #tbl0 ');
    rSQL.Add(' ');
    rSQL.Add('End ');

   sFile := ExtractFilePath(ParamStr(0))+'紧急备份\AlterGzMXB-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
   rSQL.SaveToFile(sFile);

   RunSQL(rSQL);

   ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));


  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;

end;


procedure AlterSCRBB;     //生产日报表
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    rSQL.Add('ALTER  PROCEDURE [dbo].[生产日报表]');
    rSQL.Add('AS ');
    rSQL.Add('begin ');
    rSQL.Add('  DECLARE @Day1 Varchar(30),@Day2 Varchar(30) ');
    rSQL.Add('  DECLARE @sDept Varchar(50),@sMan Varchar(50),@sDDH Varchar(50) ');
    rSQL.Add('  Select @Day1=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产开始日期'' ');
    rSQL.Add('  Select @Day2=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产终止日期'' ');
    rSQL.Add('  Select @sDept=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产部门名称'' ');
    rSQL.Add('  Select @sMan=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产完工人员'' ');
    rSQL.Add('  Select @sDDH=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产订单号'' ');
    rSQL.Add('  if ISNULL(@sDDH,SPACE(0))=SPACE(0) SET @sDDH=''%'' ');

    rSQL.Add('  set @sMan=@sMan+''%'' ');
    rSQL.Add('  PRINT ''开始日期:''+@Day1+''  终止日期:''+@Day2+''  生产部门:''+@sDept+''完工人员:''+@sMan+''订单号:''+@sDDH ');
    rSQL.Add('');
    
    for Idx := 0 to GxmcList.Count - 1 do begin
      if Idx>0 then begin
        rSQL.Add('  UNION ALL ');
      end;
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));
      rSQL.Add('Select @Day1 as 日期1,@Day2 as 日期2,convert(varchar(8),a.生产日期,112) as 生产日期,a.订单号, ');
      rSQL.Add(Format('    ''%s'' as 部门编码,''%s'' as 所属部门,ISNULL(a.花型中文名称,SPACE(0))+SPACE(1)+ISNULL(a.产品规格,SPACE(0))+SPACE(1)+ISNULL(d.颜色,SPACE(0)) as 花型中文名称,',[sIdx,Gxmc]));
      rSQL.Add(Format('    Sum(ISNULL(a.%s数,0)) as 完工数量,',[Gxmc]));
      rSQL.Add(Format('    Sum(ISNULL(a.次品,0)) as 次品,%s ',['']));
      rSQL.Add(Format('    Sum(ISNULL(a.%s数,0)-ISNULL(a.次品,0)) as 检验合格数 ',[Gxmc]));
      if Idx=0 then begin
        rSQL.Add('  INTO #Tbl0 ');
      end;
      rSQL.Add('    FROM 生产传递单明细_生产 a ');
      rSQL.Add('    left join 生产传递单明细 d on a.FROM_ID=d.ID ');
      rSQL.Add('  Where convert(varchar(8),生产日期,112)>=@Day1 ');
      rSQL.Add('    and convert(varchar(8),生产日期,112)<=@Day2 ');
      rSQL.Add('    and a.生产人员 like @sMan ');
      rSQL.Add('    and a.订单号 like @sDDH ');
      rSQL.Add('  Group By a.生产日期,a.订单号, ');
      rSQL.Add('           ISNULL(a.花型中文名称,SPACE(0))+SPACE(1)+ISNULL(a.产品规格,SPACE(0))+SPACE(1)+ISNULL(d.颜色,SPACE(0)) ');
      rSQL.Add(Format('  having Sum(ISNULL(a.%s数,0))<>0',[Gxmc]));
    end;

    rSQL.Add('-- 循环结束 ------------------------------------------------');

    rSQL.Add('');

    rSQL.Add('  if @sDept<>''<所有部门>'' and @sDept>SPACE(0) begin ');
    rSQL.Add('    DELETE FROM #Tbl0 WHERE 所属部门<>@sDept ');
    rSQL.Add('  end ');

    rSQL.Add('  SELECT * FROM #Tbl0 ORDER BY 部门编码,订单号,花型中文名称 ');

    rSQL.Add('  DROP TABLE #Tbl0 ');

    rSQL.Add(' ');
    rSQL.Add('End ');

   sFile := ExtractFilePath(ParamStr(0))+'紧急备份\AlterSCRBB-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
   rSQL.SaveToFile(sFile);

   RunSQL(rSQL);

   ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));
  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;
end;

procedure AlterBgTRIGGE;  //修改触发器[自动更新工序名称]
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  Exit;
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    DSQL.Clear;
    DSQL.Add('-- RERURN;');
    DSQL.Add('      ');
    DSQL.Add('IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N''[dbo].[自动更新工序名称]'')) ');
    DSQL.Add('DROP TRIGGER [dbo].[自动更新工序名称] ');

    rSQL.Add('CREATE TRIGGER 自动更新工序名称 ON 生产传递单明细_生产 AFTER INSERT,UPDATE ');
    rSQL.Add('AS ');
    rSQL.Add('BEGIN ');
    rSQL.Add('  SET NOCOUNT ON; ');

    for Idx := 0 to GxmcList.Count - 1 do begin
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));
      rSQL.Add('  UPDATE 生产传递单明细_生产  ');
      rSQL.Add('    SET 工序名称='+addYH(Gxmc) );
      rSQL.Add('    WHERE ISNULL('+Gxmc+'数,0)>0;  ');
    end;

    rSQL.Add('  PRINT ''生产传递单明细_生产-自动更新工序名称OK.'' ');
    rSQL.Add('  SET NOCOUNT OFF; ');
    rSQL.Add('END ');

   sFile := ExtractFilePath(ParamStr(0))+'紧急备份\AlterBgTRIGGE-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
   rSQL.SaveToFile(sFile);

   RunSQL(DSQL);
   RunSQL(rSQL);

   ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;
end;

procedure ALterGzFXB;             //生产_员工工资分析表  ALTER  PROCEDURE [dbo].[生产_员工工资分析表]
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  DropProcedure('生产_员工工资分析表');   //删除存储过程
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    rSQL.Add('CREATE  PROCEDURE [dbo].[生产_员工工资分析表]');
    rSQL.Add('AS ');
    rSQL.Add('begin ');
    rSQL.Add('  DECLARE @Day1 Varchar(30),@Day2 Varchar(30) ');
    rSQL.Add('  DECLARE @sDept Varchar(50),@sMan Varchar(50),@sDDH Varchar(50) ');
    rSQL.Add('  Select @Day1=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产开始日期'' ');
    rSQL.Add('  Select @Day2=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产终止日期'' ');
    rSQL.Add('  Select @sDept=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产部门名称'' ');
    rSQL.Add('  Select @sMan=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产完工人员'' ');
    rSQL.Add('  Select @sDDH=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产订单号'' ');
    rSQL.Add('  if ISNULL(@sDDH,SPACE(0))=SPACE(0) SET @sDDH=''%'' ');


    for Idx := 0 to GxmcList.Count - 1 do begin
      if Idx>0 then begin
        rSQL.Add('  UNION ALL ');
      end;
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));

      rSQL.Add(Format('  SELECT ''%s'' as 部门编码,''%s'' as 部门,a.生产人员 as 员工, ',[sIdx,Gxmc]));
      rSQL.Add('      CONVERT(varchar(10),a.生产日期,111) as 日期, ');
      rSQL.Add('      c.中文名称 as 产品名称, ');
      rSQL.Add(Format('	  ISNULL(a.%s数,0) as 完工数量, ',[Gxmc]));
//      rSQL.Add(Format('    Sum(ISNULL(a.次品,0)) as 次品,%s ',['']));
//      rSQL.Add(Format('    Sum(ISNULL(a.%s数,0)-ISNULL(a.次品,0)) as 检验合格数,',[Gxmc]));

      rSQL.Add(Format('	  ISNULL(a.%s工时,0) as 加工工时, ',[Gxmc]));
      if SameText('ZTEX',DefaDataBase)=False then begin
        rSQL.Add(Format('	  ISNULL(b.%s工价,0) as 工价,',[Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数*b.%s工价,0) as 工资',[Gxmc,Gxmc]));
      end else begin
        rSQL.Add(Format('	  CAST(ISNULL(b.%s工价,0) as varchar(10))+(CASE WHEN ISNULL(b.%s补贴工价,0)=0 then '''' else ''+''+CAST(ISNULL(b.%s补贴工价,0) as varchar(10))  END )  as 工价,',[Gxmc,Gxmc,Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数,0)*(ISNULL(b.%s工价,0)+ISNULL(b.%s补贴工价,0)) as 工资',[Gxmc,Gxmc,Gxmc]));
      end;
      if Idx=0 then begin
        rSQL.Add('  into #tbl0 ');
      end;
      rSQL.Add('  From 生产传递单明细_生产 a ');
      rSQL.Add('  left join 生产传递单明细 b on b.ID=a.FROM_ID ');
      rSQL.Add('  Left join 产品表 c on c.产品编号=a.产品编号 ');
      rSQL.Add(Format('  where ISNULL(a.%s数,0)<>0 ',[Gxmc]));
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)>=@Day1 ');
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)<=@Day2 ');
      rSQL.Add('  and a.订单号 like @sDDH ');

    end;

    rSQL.Add('-- 循环结束 ------------------------------------------------');

    rSQL.Add('');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('  UPDATE #tbl0 ');
    rSQL.Add('    SET 部门=b.所属部门, ');
    rSQL.Add('        部门编码=''--'' ');
    rSQL.Add('  FROM #tbl0 a,F_车间工序 b ');
    rSQL.Add('  Where a.部门=b.工序名称 ');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('');


    rSQL.Add('  if @sDept<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 部门<>@sDept ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  if @sMan<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 员工<>@sMan ');
    rSQL.Add('  end ');
    rSQL.Add(' ');

    rSQL.Add('  SELECT DISTINCT 部门编码,部门,员工,日期,产品名称 ');
    rSQL.Add('    into #tbl1 ');
    rSQL.Add('    FROM #tbl0 ');
  
    rSQL.Add('  SELECT DISTINCT 部门编码,部门,员工,日期, ');
    rSQL.Add('      产品名称 = stuff((SELECT '','' + 产品名称 FROM #tbl1 t ');
    rSQL.Add('      WHERE t.部门编码 = #tbl1.部门编码 ');
    rSQL.Add('        AND t.部门     = #tbl1.部门 ');
    rSQL.Add('        AND t.员工     = #tbl1.员工 ');
    rSQL.Add('        AND t.日期     = #tbl1.日期 ');
    rSQL.Add('      FOR xml path('''')) , 1 , 1 , '''') ');
    rSQL.Add('    INTO #tbl2 ');
    rSQL.Add('    FROM #tbl1 ');

    rSQL.Add('  ');
    rSQL.Add('  -- 部门,姓名,日期,产品名称,每日总产量,每日工资,每小时人效,平均每天工资 ');

    rSQL.Add('  ');
    rSQL.Add('  Select a.部门编码,a.部门,a.员工,a.日期,b.产品名称, ');
    rSQL.Add('       SUM(a.完工数量) as 每日总产量,SUM(a.工资) as 每日工资, ');
    rSQL.Add('       SUM(a.加工工时) as 加工工时, ');
    rSQL.Add('       CAST(0 AS numeric(18,2)) as 每小时人效, ');
    rSQL.Add('       CAST(0 AS numeric(18,2)) as 平均每天工资 ');
    rSQL.Add('  INTO #tbl3 ');
    rSQL.Add('  FROM #tbl0 a ');
    rSQL.Add('  LEFT JOIN #tbl2 b on a.部门编码=b.部门编码 and a.部门=b.部门 and a.员工=b.员工 and a.日期=b.日期 ');
    rSQL.Add('  GROUP BY a.部门编码,a.部门,a.员工,a.日期,b.产品名称 ');
  
    rSQL.Add('  ');
    rSQL.Add('  Select a.部门编码,a.部门,a.员工,count(a.日期) as 天数,SUM(a.每日工资) as 总工资, ');
    rSQL.Add('         CAST(SUM(a.每日工资)/count(a.日期) AS numeric(18,2)) as 平均每天工资 ');
    rSQL.Add('  INTO #tbl4 ');
    rSQL.Add('  FROM #tbl3 a ');
    rSQL.Add('  GROUP BY a.部门编码,a.部门,a.员工 ');
  
    rSQL.Add('  ');
    rSQL.Add('  UPDATE #tbl3 ');
    rSQL.Add('    SET 每小时人效=CAST(每日工资/加工工时 AS numeric(18,2)) ');
    rSQL.Add('  WHERE 加工工时<>0 ');
  
    rSQL.Add('  ');
    rSQL.Add('  UPDATE #tbl3 ');
    rSQL.Add('     SET 平均每天工资=b.平均每天工资 ');
    rSQL.Add('  FROM #tbl3 a,#tbl4 b ');
    rSQL.Add('  Where a.部门编码=b.部门编码 ');
    rSQL.Add('    and a.部门=b.部门 ');
    rSQL.Add('    and a.员工=b.员工 ');
    
    rSQL.Add('  ');
    rSQL.Add('  UPDATE #tbl3 ');
    rSQL.Add('     SET 加工工时=NULL ');
    rSQL.Add('  FROM #tbl3 a ');
    rSQL.Add('  Where ISNULL(加工工时,0)=0 ');
  
    rSQL.Add('  ');
    rSQL.Add('  UPDATE #tbl3 ');
    rSQL.Add('     SET 每小时人效=NULL ');
    rSQL.Add('  FROM #tbl3 a ');
    rSQL.Add('  Where ISNULL(每小时人效,0)=0 ');
  
    rSQL.Add('  ');
    rSQL.Add('  Select *,@Day1 as 开始日期,@Day2 as 结束日期,@sDept as 生产部门,@sMan as 员工 ');
    rSQL.Add('     FROM #tbl3 ORDER BY 部门编码,部门,员工 ');

    rSQL.Add('  ');
    rSQL.Add('  drop table #tbl0 ');
    rSQL.Add('  drop table #tbl1 ');
    rSQL.Add('  drop table #tbl2 ');
    rSQL.Add('  drop table #tbl3 ');
    rSQL.Add('  drop table #tbl4 ');

    rSQL.Add('  ');
    rSQL.Add('End ');

    sFile := ExtractFilePath(ParamStr(0))+'紧急备份\ALterGzFXB-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
    rSQL.SaveToFile(sFile);

    RunSQL(rSQL);

    ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;

end;

procedure ALterDeptGzHZB;    //ALTER生产_部门订单工资统计表
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    rSQL.Add('ALTER  PROCEDURE [dbo].[生产_部门订单工资统计表]');
    rSQL.Add('AS ');
    rSQL.Add('begin ');
    rSQL.Add('  DECLARE @Day1 Varchar(30),@Day2 Varchar(30) ');
    rSQL.Add('  DECLARE @sDept Varchar(50),@sMan Varchar(50),@sDDH Varchar(50) ');
    rSQL.Add('  Select @Day1=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产开始日期'' ');
    rSQL.Add('  Select @Day2=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产终止日期'' ');
    rSQL.Add('  Select @sDept=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产部门名称'' ');
    rSQL.Add('  Select @sMan=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产完工人员'' ');
    rSQL.Add('  Select @sDDH=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产订单号'' ');
    rSQL.Add('  if ISNULL(@sDDH,SPACE(0))=SPACE(0) SET @sDDH=''%'' ');


    for Idx := 0 to GxmcList.Count - 1 do begin
      if Idx>0 then begin
        rSQL.Add('  UNION ALL ');
      end;
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));
      rSQL.Add(Format(' SELECT ''%s'' as 部门编码,''%s'' as 部门,a.订单号, ',[sIdx,Gxmc]));
      if SameText('ZTEX',DefaDataBase)=False then begin
        rSQL.Add(Format('	  ISNULL(a.%s工时,0) as 工时,',[Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数*b.%s工价,0) as 工资',[Gxmc,Gxmc]));
      end else begin
        rSQL.Add(Format('	  ISNULL(a.%s工时,0) as 工时,',[Gxmc]));
        rSQL.Add(Format('	  ISNULL(a.%s数,0)*(ISNULL(b.%s工价,0)+ISNULL(b.%s补贴工价,0)) as 工资',[Gxmc,Gxmc,Gxmc]));
      end;
      if Idx=0 then begin
        rSQL.Add('  into #tbl0 ');
      end;
      rSQL.Add('  From 生产传递单明细_生产 a ');
      rSQL.Add('  left join 生产传递单明细 b on b.ID=a.FROM_ID ');
      rSQL.Add(Format('  where ISNULL(a.%s数,0)<>0 ',[Gxmc]));
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)>=@Day1 ');
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)<=@Day2 ');
      rSQL.Add('  and a.订单号 like @sDDH ');
    end;

    rSQL.Add('-- 循环结束 ------------------------------------------------');

    rSQL.Add('');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('  UPDATE #tbl0 ');
    rSQL.Add('    SET 部门=b.所属部门, ');
    rSQL.Add('        部门编码=''--'' ');
    rSQL.Add('  FROM #tbl0 a,F_车间工序 b ');
    rSQL.Add('  Where a.部门=b.工序名称 ');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('');
    rSQL.Add('  if @sDept<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 部门<>@sDept ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  Select 部门 as 完工部门,订单号, ');
    rSQL.Add('       CAST(SUM(工资) as numeric(18,2)) as 工资, ');
    rSQL.Add('       SUM(工时) as 工时, ');
    rSQL.Add('       @Day1 as 开始日期,@Day2 as 结束日期,@sDept as 查询部门,@sMan as 查询员工 ');
    rSQL.Add('  From #tbl0 ');
    rSQL.Add('  Group by 部门,订单号 ');
    rSQL.Add('  Order By 部门,订单号 ');
    rSQL.Add('  ');
    rSQL.Add('  Drop table #tbl0 ');
    rSQL.Add('  ');
    rSQL.Add('End ');

   sFile := ExtractFilePath(ParamStr(0))+'紧急备份\ALterDeptGzHZB-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
   rSQL.SaveToFile(sFile);

   RunSQL(rSQL);

   ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;
end;

procedure AlterJYHGTJB;       //生产检验合格品统计表  ALTER  PROCEDURE [dbo].[生产检验合格品统计表]
var
  GxmcList,rSQL:TStrings;
  Idx:Integer;
  Gxmc,sIdx,sFile:String;
begin
  rSQL:=TStringList.Create;
  GxmcList:=TStringList.Create;
  try
    GetSCJJGxList(GxmcList);   //获取车间_计件工序列表
    rSQL.Add('ALTER PROCEDURE [dbo].[生产检验合格品统计表]');
    rSQL.Add('AS ');
    rSQL.Add('begin ');
    rSQL.Add('  DECLARE @Day1 Varchar(30),@Day2 Varchar(30) ');
    rSQL.Add('  DECLARE @sDept Varchar(50),@sMan Varchar(50),@sDDH Varchar(50) ');
    rSQL.Add('  Select @Day1=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产开始日期'' ');
    rSQL.Add('  Select @Day2=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产终止日期'' ');
    rSQL.Add('  Select @sDept=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产部门名称'' ');
    rSQL.Add('  Select @sMan=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产完工人员'' ');
    rSQL.Add('  Select @sDDH=号码 From 打印任务 Where 机器名=HOST_NAME() and 主键名=''生产订单号'' ');
    rSQL.Add('  if ISNULL(@sDDH,SPACE(0))=SPACE(0) SET @sDDH=''%'' ');
    rSQL.Add('  if ISNULL(@sMan,SPACE(0))=SPACE(0) SET @sMan=''%'' ');
    rSQL.Add('  PRINT ''开始日期：''+@Day1+''  终止日期：''+@Day2+''  部门:''+@sDept+''  员工：''+@sMan+''  订单号:''+@sDDH ');

    for Idx := 0 to GxmcList.Count - 1 do begin
      if Idx>0 then begin
        rSQL.Add('  UNION ALL ');
      end;
      sIdx:= LeftWith0(Idx+1,2);
      Gxmc := GxmcList.Strings[Idx];
      rSQL.Add(Format('-- %s %s ------------------------------------------------',[sIdx,Gxmc]));

      rSQL.Add(Format('  Select ''%s'' as 部门,a.订单号,a.花型中文名称,a.产品规格,',[Gxmc]));
      rSQL.Add(Format('   SUM(ISNULL(a.%s数,0)) as 完工数量,',[Gxmc]));
      rSQL.Add('   SUM(ISNULL(a.次品,0)) as 次品, ');
      rSQL.Add(Format('   SUM(ISNULL(a.%s数,0)-ISNULL(a.次品,0)) as 检验合格数,',[Gxmc]));
      rSQL.Add('   @Day1 as 开始日期,@Day2 as 终止日期,@sDept as 生产部门,@sMan as 完工人员 ');
      if Idx=0 then begin
        rSQL.Add('  into #tbl0 ');
      end;
      rSQL.Add('FROM  生产传递单明细_生产 a ');
      rSQL.Add(Format('WHERE ISNULL(a.%s数,0)<>0',[Gxmc]));
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)>=@Day1 ');
      rSQL.Add('  and CONVERT(varchar(8),生产日期,112)<=@Day2 ');
      rSQL.Add('  and a.订单号 like @sDDH ');
      rSQL.Add('  and 生产人员 like @sMan ');
      rSQL.Add('GROUP BY a.订单号,a.花型中文名称,a.产品规格 ');
    end;

    rSQL.Add('-- 循环结束 ------------------------------------------------');

    rSQL.Add('');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('  UPDATE #tbl0 ');
    rSQL.Add('    SET 部门=b.默认部门 ');
    rSQL.Add('  FROM #tbl0 a,F_车间工序 b ');
    rSQL.Add('  Where a.部门=b.工序名称 ');
    rSQL.Add('-- 根据工序 转换为真正的部门 -------------- ');
    rSQL.Add('');

    rSQL.Add('  if @sDept<>'''' begin ');
    rSQL.Add('    delete from #tbl0 where 部门<>@sDept ');
    rSQL.Add('  end ');
    rSQL.Add(' ');
    rSQL.Add('  Select * ');
    rSQL.Add('  From #tbl0 ');
    rSQL.Add('  Order By 部门,订单号,花型中文名称,产品规格 ');
    rSQL.Add(' ');
    rSQL.Add('  drop table #tbl0 ');
    rSQL.Add(' ');
    rSQL.Add('End ');

   sFile := ExtractFilePath(ParamStr(0))+'紧急备份\AlterJYHGTJB-'+FormatDatetime('yyyymmddhhnnss',Now)+'.SQL';
   rSQL.SaveToFile(sFile);

   RunSQL(rSQL);

   ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxmcList);
  end;

end;


procedure AlterCalcDaySalary;   //ALTRE计算当日工资存储过程
var
  GxMcList,rSQL:TStrings;
  Idx:Integer;
  sGX,sSQL,Flds:String;
begin
  rSQL:=TStringList.Create;
  GxMcList:=TStringList.Create;
  try
    GetSCJJGxList(GxMcList);   //获取生产计件工序列表
    rSQL.Add('ALTER PROCEDURE 计算生产当日工资 @CDay varchar(20) AS ');
    rSQL.Add('BEGIN ');
    rSQL.Add('  --DECLARE @CDay varchar(20) ');
    rSQL.Add('  --SET @CDay=''20240613'' ');

    rSQL.Add('  SELECT CONVERT(varchar(8),A.生产日期,112) AS 生产日,A.生产人员,A.工序名称, ');

    Flds:='';
    for Idx:=0 to GxMcList.Count-1 do begin
      sGX:=GxMcList.Strings[Idx];
      if Flds>'' then Flds:=Flds+',';
      Flds:=Flds+Format('A.%s数,B.%s工价',[sGX,sGX]);
    end;
    rSQL.Add(Flds);    //加入工序数,工序工价
    rSQL.Add('');

    rSQL.Add('   INTO #Tbl0 ');
    rSQL.Add(' 	FROM 生产传递单明细_生产 A ');
    rSQL.Add(' 	LEFT JOIN 生产传递单明细 B ON B.UUID=A.LDUUID ');
    rSQL.Add('   WHERE CONVERT(varchar(8),A.生产日期,112)=@CDay ');

    for Idx:=0 to GxMcList.Count-1 do begin
      sGX:=GxMcList.Strings[Idx];
      sSQL:='  UPDATE #Tbl0 SET #GX#工价=B.默认工价 FROM #Tbl0 A,F_车间工序 B '+
            'WHERE B.工序名称=''#GX#'' AND ISNULL(A.#GX#工价,0)=0 ';
      sSQL:=StringReplace(sSQL,'#GX#',sGX,[rfReplaceAll]);
      rSQL.Add(sSQL);

      sSQL:='  UPDATE #Tbl0 SET #GX#工价=B.平均工价 FROM #Tbl0 A, '+
            '  (SELECT CAST(AVG(#GX#工价) AS DECIMAL(10,4)) AS 平均工价 FROM 生产传递单明细 WHERE #GX#工价>0) B '+
            '  WHERE ISNULL(A.#GX#工价,0)=0 ';
      sSQL:=StringReplace(sSQL,'#GX#',sGX,[rfReplaceAll]);
      rSQL.Add(sSQL);
      rSQL.Add('');
    end;

    rSQL.Add('  DELETE FROM 生产_人员工资 WHERE 生产日=@CDay AND 类型=''日''');

    rSQL.Add('  INSERT INTO 生产_人员工资 (类型,生产日,生产人员,工资,计算日期) ');
    rSQL.Add('  SELECT ''日'' as 类型,生产日,生产人员, ');
    Flds:='';
    for Idx:=0 to GxMcList.Count-1 do begin
      sGX:=GxMcList.Strings[Idx];
      if Flds>'' then Flds:=Flds+'+';
      Flds:=Flds+Format('ISNULL(%s数,0)*ISNULL(%s工价,0)',[sGX,sGX]);
    end;
    rSQL.Add('   SUM('+Flds+') AS 当日工资,GETDATE() ');
    rSQL.Add('  FROM #Tbl0 ');
    rSQL.Add('  Group By 生产日,生产人员 ');
    rSQL.Add('');

    rSQL.Add('  UPDATE 生产_人员工资 ');
    rSQL.Add('     SET 所属部门=B.所属部门 ');
    rSQL.Add('   FROM 生产_人员工资 A,F_车间员工表 B ');
    rSQL.Add('   WHERE A.生产人员=B.员工姓名 ');
    rSQL.Add('     AND A.生产日=@CDay ');
    rSQL.Add('');

    rSQL.Add('  UPDATE 生产_人员工资 ');
    rSQL.Add('     SET 所属部门=B.生产部门 ');
    rSQL.Add('   FROM 生产_人员工资 A,生产传递单明细_生产 B ');
    rSQL.Add('   WHERE A.生产人员=B.生产人员 ');
    rSQL.Add('     AND A.生产日=@CDay ');
    rSQL.Add('     AND ISNULL(A.所属部门,SPACE(0))=SPACE(0) ');
    rSQL.Add('');

    rSQL.Add('  SELECT * FROM 生产_人员工资 WHERE 类型=''日'' and 生产日=@CDay ');
    rSQL.Add('  ORDER BY 生产人员 ');

    rSQL.Add('  DROP TABLE #Tbl0 ');

    rSQL.Add('END ');

    RunSQL(rSQL);

    ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxMcList);
  end;
end;

procedure AlterCalcMonSalary;   //ALTRE计算当月工资存储过程
var
  GxMcList,rSQL:TStrings;
  Idx:Integer;
  sGX,sSQL,Flds:String;
begin
  rSQL:=TStringList.Create;
  GxMcList:=TStringList.Create;
  try
    GetSCJJGxList(GxMcList);   //获取生产计件工序列表
    rSQL.Add('ALTER PROCEDURE 计算生产当月工资 @CMon varchar(20) AS ');
    rSQL.Add('BEGIN ');
    rSQL.Add('  --DECLARE @CMon varchar(20) ');
    rSQL.Add('  --SET @CMon=''20240613'' ');
   	rSQL.Add('  SET @CMon=SUBSTRING(@CMon,1,6) ');


    rSQL.Add('  SELECT CONVERT(varchar(6),A.生产日期,112) AS 生产日,A.生产人员,A.工序名称, ');

    Flds:='';
    for Idx:=0 to GxMcList.Count-1 do begin
      sGX:=GxMcList.Strings[Idx];
      if Flds>'' then Flds:=Flds+',';
      Flds:=Flds+Format('A.%s数,B.%s工价',[sGX,sGX]);
    end;
    rSQL.Add(Flds);    //加入工序数,工序工价

    rSQL.Add('   INTO #Tbl0 ');
    rSQL.Add(' 	FROM 生产传递单明细_生产 A ');
    rSQL.Add(' 	LEFT JOIN 生产传递单明细 B ON B.UUID=A.LDUUID ');
    rSQL.Add('   WHERE CONVERT(varchar(6),A.生产日期,112)=@CMon ');
    rSQL.Add('');
    
    for Idx:=0 to GxMcList.Count-1 do begin
      sGX:=GxMcList.Strings[Idx];
      sSQL:='  UPDATE #Tbl0 SET #GX#工价=B.默认工价 FROM #Tbl0 A,F_车间工序 B '+
            'WHERE B.工序名称=''#GX#'' AND ISNULL(A.#GX#工价,0)=0 ';
      sSQL:=StringReplace(sSQL,'#GX#',sGX,[rfReplaceAll]);
      rSQL.Add(sSQL);

      sSQL:='  UPDATE #Tbl0 SET #GX#工价=B.平均工价 FROM #Tbl0 A, '+
      '  (SELECT CAST(AVG(#GX#工价) AS DECIMAL(10,4)) AS 平均工价 FROM 生产传递单明细 WHERE #GX#工价>0) B '+
      '  WHERE ISNULL(A.#GX#工价,0)=0 ';
      sSQL:=StringReplace(sSQL,'#GX#',sGX,[rfReplaceAll]);
      rSQL.Add(sSQL);
      rSQL.Add('');
    end;
    rSQL.Add('  DELETE FROM 生产_人员工资 WHERE 生产日=@CMon AND 类型=''月''');

    rSQL.Add('  INSERT INTO 生产_人员工资 (类型,生产日,生产人员,工资,计算日期) ');
    rSQL.Add('  SELECT ''月'' as 类型,生产日,生产人员, ');
    Flds:='';
    for Idx:=0 to GxMcList.Count-1 do begin
      sGX:=GxMcList.Strings[Idx];
      if Flds>'' then Flds:=Flds+'+';
      Flds:=Flds+Format('ISNULL(%s数,0)*ISNULL(%s工价,0)',[sGX,sGX]);
    end;
    rSQL.Add('   SUM('+Flds+') AS 当月工资,GETDATE() ');
    rSQL.Add('  FROM #Tbl0 ');
    rSQL.Add('  Group By 生产日,生产人员 ');
    rSQL.Add('');

    rSQL.Add('  UPDATE 生产_人员工资 ');
    rSQL.Add('     SET 所属部门=B.所属部门 ');
    rSQL.Add('   FROM 生产_人员工资 A,F_车间员工表 B ');
    rSQL.Add('   WHERE A.生产人员=B.员工姓名 ');
    rSQL.Add('     AND A.生产日=@CMon ');
    rSQL.Add('');

    rSQL.Add('  UPDATE 生产_人员工资 ');
    rSQL.Add('     SET 所属部门=B.生产部门 ');
    rSQL.Add('   FROM 生产_人员工资 A,生产传递单明细_生产 B ');
    rSQL.Add('   WHERE A.生产人员=B.生产人员 ');
    rSQL.Add('     AND A.生产日=@CMon ');
    rSQL.Add('     AND ISNULL(A.所属部门,SPACE(0))=SPACE(0) ');
    rSQL.Add('');

    rSQL.Add('  SELECT * FROM 生产_人员工资 WHERE 类型=''月'' and 生产日=@CMon ');
    rSQL.Add('  ORDER BY 生产人员 ');

    rSQL.Add('  DROP TABLE #Tbl0 ');

    rSQL.Add('END ');

    RunSQL(rSQL);

    ShowMessage(Format('维护成功:%s',[rSQL.Strings[0]]));

  finally
    FreeAndNil(rSQL);
    FreeAndNil(GxMcList);
  end;
end;


end.
