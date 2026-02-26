Unit Values;

Interface

Uses SysUtils, Messages;

Type
  TPutState = (psAuto, psOut, PsIn);
  TRunState = (rsEdit, rsQs);

const
  LogChangeLang = WM_USER + $776;  //变改语言
  LogChangeSvName = WM_USER + $777;  //SYS的信息

Var
  {系统公用变量设置区}
  LngNum:Integer=1;  //语言种类
  LngFile:string;    //语言文件
  DisignPath:string='D:\程序开发\ZTEX\';   //程序的设计路径
  DefaultCompany:string='绍兴庄野纺织品有限公司';     //默认的公司名称
  DefaultRegKayName: String;
  ConnectStr: String;
  DefaIPAdress: String = '000.000.000.000'; //默认的连接数据库名称
  DefaDataBase: String = 'ZTEX'; //默认的连接数据库名称
  DefaFactory:string;  //默认工厂

  StopDate: String; //终止使用的数据截止日期  (为避免历史数据过多,排除指定时间以前的数据)

  XhLen: Integer = 4; //默认的自动编号序号长度

  PAppName:string='外贸业务管理系统';
  PuserId: String = '999'; //用户编号
  PuserName: String = '管理员'; //用户名
  PManType:string ='未知人员类型';      //人员的类型
  PKHJCStrs:string='';    //允许的客户简称字符列表  格式如" :jc1;jc2; "
  PKhjcList:string='()';    //允许的客户简称IN表达式列表 格式如" ('jc1','jc2') "
  PbmBh: String = '001'; //部门编号
  Pbmmc: String = '管理组'; //部门名称
  PGSJC: string ='';  //业务员所属公司简称
  PManList: String = '管理员'; //能管理的人员
  PUseMans: String = ''; //该业务员的数据的使用人员
  PReadMans: string = '';
  PGSDM:string='绿岸';   //所属公司
  PGSDMBM:string;   //所属公司的编码
  PCITYBM:string;   //所属公司的城市编码
  YwyTel: String; //业务员电话
  YwyFax: String; //业务员传真
  YwyMail: String; //业务员传真
  MailAddress: String; //邮箱地址
  PBindFac:string;     //用户绑定的工厂 
  PJob: String = 'A';
  PMenu: String = ''; //菜单权限 AllMenu 代表所有权限
  TjNumGs: String = '0.000'; //体积数字格式
  JeNumGs: String = '0.00'; //金额数字格式
  ZlNumGs: String = '0.000'; //重量数字格式
  ReportDir: String; //报表存放目录
  
  CurSrvArea:string;  //当前登录的服务器的区域  中国/柬埔寨

  AdMinPswd: String = '8888888888'; //系统管理员的密码

  AppVer: String = '2.0.0.0';
  SvrVer: String;        //服务器上的版本号
  ForceUpdate:Boolean;  //是否需强制更新

  {附加菜单权限}
  AllowWxDj: Boolean = False; //允许编辑查看外销单价
  AllowSgDj: Boolean = False; //允许编辑查看收购单价
  AllowCBYC: Boolean = False; //允许查看成本预测
  AllowKp: Boolean = False; //是否允许开票
  {附加菜单权限}

  PBtnQs: String = ';新建;编辑;删除;打印;'; //允许点击的按钮的权限

  RecMnuClick: Boolean = True; //记录每次的菜单操作

  BjdBjID: integer = 0; //提示报单价单报价的最新ID
  BjdNoOkCnt: Integer = 0; //未完成报价的记录数

  RegistOK:Boolean=False;    //是否注册成功
  RegValidDay:string;        //注册有效的截止日期
  BackMons:Integer = -1 ;    //默认起始搜索日期为前6个月
  CpbhMustExist:Boolean;     //地输入产品时,产品是否必须登记在产品表中
  wgdreadonlyafterdays:Integer = 10;  //完工单在多少天后只读

  SysFontSize:Integer=9;   //系统字体字号

Const
  CnNum: Array[1..9] Of String = ('一', '二', '三', '四', '五', '六', '七', '八', '九');
  JobBH: Array[0..10] Of String = ('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H','I','J','K');
  JoBMc: Array[0..10] Of String = (
    '系统管理员',
    '总经理',
    '部门经理',
    '业务员',
    '单证员',
    '管理人员',
    '财务人员',
    '采购员',
    '跟单员',
    '仓库人员',
    '财务主管'
    );

  BtnQx: Array[0..3] Of String = ('新建', '编辑', '删除', '打印'); //数据按钮权限

Const
  CPUniqueFields: Array[0..0] Of String = ('产品编号');

  CPUniqueFldIndex: Array[0..0] Of integer = (0); //'海关编码' );

Function IsAdmin: Boolean; //是否是系统管理员
Function IsManager: Boolean; //是否是总经理或管理员级别人员
function HasRight(RightKey:string):Boolean; overload; //是否有该权限
function HasRight(RightKey,ChkRights:string):Boolean; overload; //是否有该权限
function HasRight(RightKey:string;AllowAdmin:Boolean):Boolean; overload; //是否有该权限

Function OnlyManager: Boolean; //是否是总经理或管理员级别人员
Function IsCwMan: Boolean; //是否是财务人员
Function isCGMan: Boolean; //是否是采购人员
Function isYWMan: Boolean; //是否是业务人员
Function OnlyCGMan: Boolean; //仅仅是采购人员
Function OnlyYWMan: Boolean; //仅仅是业务人员
Function InnerManType: Integer; //返回人员的类型
Function ViewDataType: Integer; //查询数据的级别: 0:全部;1:部门;2;业务员级

{以下是按钮权限的控制}
Function AllowNew: Boolean; //允许点击新建按钮
Function AllowEdit: Boolean; //允许点击编辑按钮
Function AllowDel: Boolean; //允许点击删除按钮
Function AllowPrn: Boolean; //允许点击打印按钮
{以上是按钮权限的控制}

Function AllowChangeDept: Boolean; // 是否允许改变部门;

Function ViewClientType: Integer; //查询数据的级别: 0:全部;1:部门;2;业务员级
Function ViewClientCond(IsChina:Boolean=True): string ; //查询客户资料的权限条件
Function ViewBillType: Integer; //查询单证数据的级别: 0:全部;1:部门;2;业务员级
Function ViewDataCond(AddWhere: Boolean = False): String; //返回查询数据权限的条件
Function ViewDataCond2(AddWhere: Boolean = False): String; //返回查询数据权限的条件

Function AddYH(AddStr: String;AddLikeChar:Boolean=False): String; OverLoad; //对字符串前后加上引号
Function AddYH(aDate: TDateTime;Fmt:Integer=112): String; OverLoad; //对日期前后加上引号
Function AddRQ(AddDate: TDateTime): String; //对日期前后加上引号
Function AddDblYH(AddStr: String): String;

Implementation

Function IsAdmin: Boolean; //是否是系统管理员
Begin
  Result := Pos(JobBH[0], PJob) > 0;
End;

Function IsManager: Boolean; //是否是总经理或管理员级别人员
Begin
  Result := (Pos(JobBH[0], PJob) > 0) Or (Pos(JobBH[1], PJob) > 0);
End;

function HasRight(RightKey:string):Boolean;  //是否有该权限
begin
  Result := (Pos(UpperCase(RightKey),UpperCase(PMenu))>0) or SameText('AllMenu',PMenu);
end;

function HasRight(RightKey,ChkRights:string):Boolean;  //是否有该权限
begin
  if ChkRights='' then ChkRights:=PMenu;
  Result := (Pos(UpperCase(RightKey),UpperCase(ChkRights))>0) or SameText('AllMenu',ChkRights);
end;

function HasRight(RightKey:string;AllowAdmin:Boolean):Boolean;  //是否有该权限
begin
  Result := (Pos(UpperCase(RightKey),UpperCase(PMenu))>0) or SameText('AllMenu',PMenu);
  if AllowAdmin then Result:=Result or IsAdmin;
end;

Function InnerManType: Integer; //返回人员的类型
Begin
  If (Pos(JobBH[0], PJob) > 0) Or
    (Pos(JobBH[1], PJob) > 0) Or
    (Pos(JobBH[6], PJob) > 0) Then //   Or (Pos(PostMc[6]+';',LoginUserPost)>0)
    Result := 0 //总经理级人员
  Else
    If (Pos(JobBH[2], PJob) > 0) Then
    Result := 1 //部门经理级人员
  Else
    Result := 2; //个人级人员
End;

Function IsCwMan: Boolean; //是否是财务人员
Begin
  Result := Pos(JobBH[6], PJob) > 0;
End;

Function isCGMan: Boolean; //是否是采购人员
Begin
  Result := (Pos(JobBH[7], PJob) > 0) or (Pos(JobBH[2], PJob) > 0);
End;

Function isYWMan: Boolean; //是否是业务人员
Begin
  Result := (Pos(JobBH[3], PJob) > 0) Or (Pos(JobBH[0], PJob) > 0) Or (Pos(JobBH[1], PJob) > 0) Or (Pos(JobBH[2], PJob) > 0);
End;

Function OnlyCGMan: Boolean; //仅仅是采购人员
Begin
  Result := Pos(JobBH[7], PJob) > 0;
  If (Pos('A', PJob) <> 0) Or (Pos('B', PJob) <> 0) Then Begin //系统管理员或总经理
    Result := False;
    Exit;
  End;
  If (Pos('E', PJob) <> 0) Or (Pos('F', PJob) <> 0) Or (Pos('G', PJob) <> 0) Then Begin
    Result := False; //对制单员和管理、财务人员开放全部客户数据
    Exit;
  End;
End;

Function OnlyYWMan: Boolean; //仅仅是业务人员
Begin
  Result := Pos(JobBH[3], PJob) > 0;
  If (Pos('A', PJob) <> 0) Or (Pos('B', PJob) <> 0) Then Begin //系统管理员或总经理
    Result := False;
    Exit;
  End;
  If (Pos('E', PJob) <> 0) Or (Pos('F', PJob) <> 0) Or (Pos('G', PJob) <> 0) Then Begin
    Result := False; //对制单员和管理、财务人员开放全部客户数据
    Exit;
  End;
End;

Function OnlyManager: Boolean; //是否是总经理或管理员级别人员
Begin
  Result := False;
  If (Pos('A', PJob) <> 0) Or (Pos('B', PJob) <> 0) Then Begin //系统管理员或总经理
    Result := True;
    Exit;
  End;
  If (Pos('G', PJob) <> 0) Then Begin
    Result := True; //对财务人员开放全部客户数据  // 管理、(Pos('F', PJob) <> 0) Or  制单员和(Pos('E', PJob) <> 0) Or
    Exit;
  End;
End;

Function ViewDataType: Integer; //查询数据的级别: 0:全部;1:部门;2;业务员级
Begin
  If (Pos(JobBH[0], PJob) > 0) Or (Pos(JobBH[1], PJob) > 0)
//    Or (Pos(JobBH[5], PJob) > 0) Or (Pos(JobBH[6], PJob) > 0)
//    Or (Pos(JobBH[4], PJob) > 0)
  Then
    Result := 0 //可以查看全部数据
  Else
    If (Pos(JobBH[2], PJob) > 0)
//    Or (Pos(JobBH[4], PJob) > 0)
    Then
    Result := 1 //可以查看本部门数据
  Else
    Result := 2; //仅可以查看本人数据
End;

{以下是按钮权限的控制}

Function AllowNew: Boolean; //允许点击新建按钮
Begin
  Result := (Pos(';' + BtnQx[0] + ';', PBtnQs) > 0) Or IsAdmin;
End;

Function AllowEdit: Boolean; //允许点击编辑按钮
Begin
  Result := (Pos(';' + BtnQx[1] + ';', PBtnQs) > 0) Or IsAdmin;
End;

Function AllowDel: Boolean; //允许点击删除按钮
Begin
  Result := (Pos(';' + BtnQx[2] + ';', PBtnQs) > 0) Or IsAdmin;
End;

Function AllowPrn: Boolean; //允许点击打印按钮
Begin
  Result := (Pos(';' + BtnQx[3] + ';', PBtnQs) > 0) Or IsAdmin;
End;

{以上是按钮权限的控制}

Function AllowChangeDept: Boolean; // 是否允许改变部门;
Begin
  Result := (Pos(JobBh[0], Pjob) <> 0) Or (Pos(JobBh[1], Pjob) <> 0) Or (Pos(JobBh[5], Pjob) <> 0);
End;

Function ViewClientType: Integer; //查询客户数据的级别: 0:全部;1:部门;2;业务员级
Begin
  Result := 2;
  If (Pos('A', PJob) <> 0) Or (Pos('B', PJob) <> 0) Then Begin //系统管理员或总经理
    Result := 0;
    Exit;
  End;
  If (Pos('H', PJob) <> 0) Then Begin //采购人员
    Result := 0;
    Exit;
  End;

  If Pos('C', PJob) <> 0 Then Begin //如果是部门经理,只能修改部门数据
    Result := 1;
    Exit;
  End;
  If Pos('D', PJob) <> 0 Then Begin //如果是业务员,只能修改个人数据
    Result := 2;
    Exit;
  End;
  If (Pos('E', PJob) <> 0) Or (Pos('F', PJob) <> 0) Or (Pos('G', PJob) <> 0) Then Begin
    Result := 0; //对制单员和管理、财务人员开放全部客户数据
    Exit;
  End;
End;

Function ViewClientCond(IsChina:Boolean=True): string ; //查询客户资料的权限条件
var
  Rs:string;
Begin
  if IsChina then
    Rs := '(ISNULL(国别,'''')='+addYH('中国')+')'
  else
    Rs := '(ISNULL(国别,'''')<>'+addYH('中国')+')';

  If (Pos('A', PJob) <> 0) then Exit; // 系统管理员
  if (Pos('B', PJob) <> 0) then Exit; //或总经理
  If (Pos('E', PJob) <> 0) then Exit;  //制单员
  If (Pos('F', PJob) <> 0) then Exit;  //管理人员
  If (Pos('G', PJob) <> 0) then Exit;  //财务人员

  If (Pos('H', PJob) <> 0) Then Begin //采购人员
    if IsChina then Exit;
    Rs:=Rs+' and ((CHARINDEX(''' + PBmmc + ''',使用部门)>0) OR ';
    Rs:=Rs+'(CHARINDEX(''' + PuserName + ''',使用人员)>0))';
    Result:=Rs;
    Exit;
  End;

  If Pos('C', PJob) <> 0 Then Begin //如果是部门经理
    Rs:=Rs+' and ((CHARINDEX(''' + PBmmc + ''',使用部门)>0) OR ';
    Rs:=Rs+'(CHARINDEX(''' + PuserName + ''',使用人员)>0))';
    Result:=Rs;
    Exit;
  End;
  If Pos('D', PJob) <> 0 Then Begin //如果是业务员
    Rs:=Rs+' and (CHARINDEX(''' + PuserName + ''',使用人员)>0)';
    Result:=Rs;
    Exit;
  End;
End;

Function ViewBillType: Integer; //查询单证数据的级别: 0:全部;1:部门;2;业务员级
Begin
  Result := 2;
  If (Pos('A', PJob) <> 0) Or (Pos('B', PJob) <> 0) Then Begin //系统管理员或总经理
    Result := 0;
    Exit;
  End;
  If (Pos('E', PJob) <> 0) Or (Pos('F', PJob) <> 0) Or (Pos('G', PJob) <> 0) Then Begin
    Result := 0; //对制单员和管理、财务人员开放全部客户数据
    Exit;
  End;
  If Pos('C', PJob) <> 0 Then Begin //如果是部门经理,只能修改部门数据
    Result := 1;
    Exit;
  End;
  If Pos('D', PJob) <> 0 Then Begin //如果是业务员,只能修改个人数据
    Result := 2;
    Exit;
  End;
End;

Function AddYH(AddStr: String;AddLikeChar:Boolean=False): String; Overload; //对字符串前后加上引号
var
  Idx:Integer;
  sTmp:string;
Begin
  sTmp:='';
  for Idx := 1 to Length(AddStr) do begin
    sTmp := sTmp + AddStr[Idx];
    if AddStr[Idx]='''' then sTmp := sTmp +'''';
  end;
  if AddLikeChar=True then begin
    sTmp:='%'+sTmp+'%';
  end;
  Result := ''''+ sTmp + '''' ;
End;

Function AddYH(aDate: TDateTime;Fmt:Integer=112): String; Overload; //对日期前后加上引号
var
  sDate:string;
Begin
  case Fmt of
    112: sDate:=FormatDateTime('yyyymmdd', ADate);
    120,121: sDate:=FormatDateTime('yyyy-mm-dd', ADate);
    else sDate:=FormatDateTime('yyyymmdd', ADate);
  end;
  Result := '''' + sDate + '''';
End;

Function AddDblYH(AddStr: String): String;
var
  ss:string;
  Idx:Integer;
Begin
  ss := '';
  For Idx:=1 to Length(AddStr) do begin
    if AddStr[Idx]='''' then begin
      ss:=ss + AddStr[Idx]+'''';   //引号成双
    end else begin
      ss := ss + AddStr[Idx];
    end;
  end;
  Result := ''''+ ss + '''';
End;

Function AddRQ(AddDate: TDateTime): String; //对日期前后加上引号
Begin
  Result := '''' + FormatDateTime('yyyymmdd', AddDate) + '''';
End;

Function ViewDataCond(AddWhere: Boolean = False): String; //返回查询数据权限的条件
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := Cond + ' and ((部门名称=''' + PBmMC + ''') Or (PatIndex(''%;' + PUserName + ';%'',使用人员)>0))';
    2: Cond := Cond + ' and ((业务员名称=''' + PUserName + ''') Or (PatIndex(''%;' + PUserName + ';%'',使用人员)>0))';
  End;
  If AddWhere Then
    Result := 'Where ' + Cond
  Else
    Result := Cond;
End;

Function ViewDataCond2(AddWhere: Boolean = False): String; //返回查询数据权限的条件
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := Cond + ' and ((部门名称=''' + PBmMc + ''') Or (PatIndex(''%;' + PUserName + ';%'',使用人员)>0))';
    2: Cond := Cond + ' and ((业务员名称=''' + PuserName + ''') Or (PatIndex(''%;' + PUserName + ';%'',使用人员)>0))';
  End;
  If AddWhere Then
    Result := 'Where ' + Cond
  Else
    Result := Cond;
End;

End.

