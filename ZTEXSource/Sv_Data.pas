(*
  东泽电器: 服务器名称: pc8;  SHELLY 登录用户: SA 密码: parrot  ; base
  广豪贸易: 服务器名称: kyake01 SA 无密码
  OCHUN: 服务器名称: 192.168.11.126 SA LICHUN
  ZTEX: 115.239.172.254/192.168.1.200 SA ztex884821
  JHMData: 192.168.0.200 sa jhm884821
  BDData:  192.168.0.200 sa Bdfz884821
  PHData: Provider=SQLOLEDB.1;Password=ph884821;Persist Security Info=True;User ID=sa;Initial Catalog=PHData;Data Source=192.168.10.200;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Encryption for Data=False;Tag with column collation when possible=False

  Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=True;User ID=sa;Initial Catalog=ZTEX;Data Source=115.239.172.254;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Encryption for Data=False;Tag with column collation when possible=False

  Provider=SQLOLEDB.1;Password=Bdfz884821;Persist Security Info=True;User ID=sa;Initial Catalog=BDData;Data Source=122.224.58.50;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Encryption for Data=False;Tag with column collation when possible=False

  Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=True;ArithAbort=True;User ID=sa;Initial Catalog=ZTEX;Data Source=192.168.9.200;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Encryption for Data=False;Tag with column collation when possible=False
*)

Unit Sv_Data;

Interface      

Uses
  Windows, Graphics, Forms, SysUtils, Messages, Classes, DB, ADODB, StdCtrls, Registry,
  WinSock, ShellApi, Controls, Dialogs, cxGridTableView, Bleeper, BleepInt,
  cxStyles, cxClasses, DateUtils, cxLookAndFeels, Variants, cxPgtGridFunction,
  ActiveX, siComp, cxGridDBTableView, cxGridDBBandedTableView, cxDropDownEdit,
  cxDBLookupComboBox, cxEdit, cxMRUEdit, cxCheckListBox, jpeg, Provider, DBClient,
  SyncObjs;

type
  TConnectionThread = class(TThread)
  private
    FIsConnected: Boolean;
    FErrorMsg: string;
    FOnConnectionResult: TNotifyEvent;
  protected
    procedure Execute; override;
    procedure SyncConnectionResult;
  public
    FConnectionString: string;
    constructor Create(const AConnectionString: string; AOnResult: TNotifyEvent);
    property IsConnected: Boolean read FIsConnected;
    property ErrorMsg: string read FErrorMsg;
  end;

  TSvData = Class(TDataModule)
    ADOC: TADOConnection;
    GsMc: TADOQuery;
    cxStyle: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    cxStyle14: TcxStyle;
    GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet;
    siDisp1: TsiLangDispatcher;
    siLang1: TsiLang;
    cxStyleRepository1: TcxStyleRepository;
    styleSelected: TcxStyle;
    styleNormal: TcxStyle;
    LookAndFeelController: TcxLookAndFeelController;
    StyleReadOnly: TcxStyle;
    cxStyleBlodSelected: TcxStyle;
    ADOC2: TADOConnection;
    Procedure ADOCAfterConnect(Sender: TObject);
    Procedure ADOCInfoMessage(Connection: TADOConnection;
      Const Error: Error; Var EventStatus: TEventStatus);
    Procedure DataModuleCreate(Sender: TObject);
    procedure ADOCLogin(Sender: TObject; Username, Password: string);
    procedure ADOCBeforeConnect(Sender: TObject);
  Private
    { Private declarations }
    procedure CheckandAddNewField;  //检查新创建新字段
  Public
    { Public declarations }
    procedure ChkkSQLPortisOK;   //检查SQL端口是否可用
  End;

var
  DSQL,DList,EList,FList,GList:TStringList;      //定义此变量主要用于临时存储SQL语句,调用前,请先用 PSQL.Clear 清除以前的内容

Function GetConnKey(Sou: String; Sub: String = 'Initial Catalog'): String; //默认为取得数据库名称
function ChangeConnKey(ConnStr,connKey,KeyNewValue:string):string; //修改数据库连接串的KEY名称

Function CreatRegisterTable: Boolean; //建立注册数据表

Procedure FreshComboBox(FreshObj: TObject; FromTableName, FromFld: String; WhereCode: String = ''; OrderCode: String = ''); //根据表中的字段更新列表项

Procedure FreshLbItems(FreshObj: TObject); //刷新产品类别库

Function GetNextMaxNo(TblName, FldName:String): String; overload;
Function GetNextMaxNo(TblName, FldName, DefaLeft: String; XhLen: Integer = 4): String; overload;
//获取下一个号码

Function FldValueExist(Const TblName, FldName, ChkValue: String; Cond: String = ''): Boolean; //判断是否存数据
function FldValueUpdate(TblName, FldName, UpdateValue, Cond:string): Boolean; //根据条件更新数据
Function FldValueCount(Const TblName: String; Cond: String = ''):Integer; //返回符合条件的记录数


Function GetFldValue(Const TblName, ReturnField, Cond: String;OrderFld:string=''): String; overload; //返回表中的字段值
Function GetFldValue(Const TblName, ReturnField, Cond: String; retuType:TVarType): Variant; overload; //返回表中的字段值
Function GetFldSumValue(Const TblName, ReturnField, Cond: String): Variant;  //返回表中的字段值的求和

Procedure CopyRecord(Source, Destination: TDataSet; NotCopyFld: String = '';CopyAllFld:Boolean=False); //复制一条记录
Procedure CopyRecordNoOver(Source, Destination: TDataSet); //复制一条记录
Procedure CopyRecordAndAppend(DSet: TADOQuery; NotCopyFld: String = ''); overload;  //复制一条记录，并追加至最后
Procedure CopyRecordAndAppend(View:TcxGridDBTableView;DSet: TADOQuery; NotCopyFld: String = ''); overload;  //复制一条记录，并追加至最后

Function SaveAgain(SouDataSet: TCustomADODataSet): Boolean; //对数据再一次存储

Procedure CreatePropTbl; //建立系统配置属性表
Procedure ModiUserTbl; //修改用户表

Function Get_Prop(PropName: String; DefaValue: String = ''): String;
Function Set_Prop(PropName: String; SetValue: String): Boolean;

Procedure GetProductInfo(WriteDataSet: TDataSet; ProductCode: String; Over: Boolean = True);

Function SaveAsData(SouTbl: TCustomADODataSet; TblName, KeyFld, KeyFldValue,NewDDH: String; AdvCond: String = ''; NotCopyFld: String = ''): Boolean; //另存为数据
Function SaveDataSet(DataSet: TCustomADODataSet): Boolean; //保存数据至数据库

Function GetFloatFld(DataSet: TdataSet; FldName: String): Double; //获取字段的数字值

Function CheckKhMount(KhBh: String; CKLx: Integer): Double; //检查客户是否超出放帐金额 ;CKLx: 0--合同 1--单证
Procedure ZCopyTable(SourTbl, TargetTbl: TDataSet); //对两个表进行记录拷贝
Procedure DelMxData(FphNo: String);
Procedure SetValueToLists(Const s_Connecter: TADOConnection; Const s_Table, s_Field, s_Condition: String; Const s_Items: TStrings); //设置列表框列表

Procedure SaveGridViewToSv(Grid: TcxGridTableView; KeyFld: String);
Procedure RestoreGridViewFromSv(Grid: TcxGridTableView; KeyFld: String);

Function GetMaxXh(Tbl, Cond: String): String; //获取表的最大序号
Function GetMinValue(Tbl, Fld, Cond: String): String; //获取表中符合条件的最小值
Function GetMaxValue(Tbl, Fld, Cond: String): String; //获取表中符合条件的最大值
function GetFirstValue(Tbl, Fld, Cond,sOrder: String): String; //获取表的符合条件的第一个值

Procedure SampleData(Dset: TDataSet; Fld, FromFld1, FromFld2: String; DeciWid: Integer = 0; Opt: String = '*'); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld, Value: String); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld: String; Value: TDateTime; IsDate: Boolean); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld: String; Value: Boolean); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Dset: TDataSet; Fld: String; Value: Double; DeciWid: Integer = -1); OverLoad; //比较数据是否相同,如果不同,修改
Procedure SampleData(Wset: TDataSet; WFld: String; RSet: TDataSet; RFld: String = ''); OverLoad; //比较数据是否相同,如果不同,修改

procedure SaveOprDaily(Sender:TObject;MainTbl,OpenNo:string); OverLoad;    //保存操作记录
procedure SaveOprDaily(OprType,MainTbl,OpenNo:string); OverLoad;    //保存操作记录
Procedure SaveDaily(OptStr: String; LinkTbl: String = ''; LinkFld: String = ''; LinkValue: String = ''); //保存操作日志

Procedure SavePrnDaily(LinkTbl: String; LinkFld: String; LinkValue: String); //保存打印操作标志

Function GetHasPrint(Tbl, Fld, Value: String): Boolean; //判断是否是管理员并且该单据是否已被打印
function TblExistFld(ChkTbl,ChkFld:string):Boolean;  //判断表是否有字段 ChkFld
function TblExist(ChkTbl:string):Boolean;  //判断表是否存在
function TblxType(ChkTbl:string):string;  //返回表的类型，U：用户表 V：视图 P:存储过程

Function GetDefaGsInfo(RevFld: String = '英文名称'): String; //返回默认的公司信息

Procedure AddPrnTask(KeyId: Integer; Nos: String); overload; //添加打印任务
Procedure AddPrnTask(KeyName, Nos: String); overload; //添加打印任务

Function GetRptList(KeyName: String; DefaList: String; isCaption: Boolean = True; IsReSet: Boolean = False): String; //返回要打印的报表列表

Procedure ShowADOCError(InfoText:string=''); overload; //显示ADOC的错误
Procedure ShowADOCError(AdoQry:TADOQuery;E: Exception); overload; //显示ADOC的错误
Function GetADOCError: String; //获取ADOC的错误

Function IsBjdInfoMan: Boolean; //报价单提示信息人员

Function GetDefaGsmc(IsCn: Boolean = False;rsFld:string=''): String; //获取默认的公司名称
Procedure PostDataSet(aDataSet1: TDataSet; aDataSet2: TDataSet = Nil; aDataSet3: TDataSet = Nil); //将数据表转换至保存状态
Procedure BleepSound(Times: Integer = 1; BleepType: TBleepType = bOK); //播放声音

Function CheckHasQs(HtNo: String; HtTyp: String = '外销合同'): Boolean; //检查合同是否已经审批

Function GetUSDHL(WbMc: String = 'USD'): Double; //获取外币的汇率

Function VariantAsNumber(Value: Variant): Double; //将变量转换为数字
Function VariantAsString(Value: Variant): String; //将变量转换为字符串
Function VariantAsBoolean(Value: Variant): Boolean; //将变量转换为Boolean

Function GetRecCount(Tbl, Fld, Cond: String): Integer; //获取表的统计数
Function GetDDZXRecCount(Tbl, Fld, Cond: String): Integer;

Function ChkYearRegist: Integer; //检查年分的注册数据
Function CreateRegCode(Company: String; vEndDate: TDateTime): String;
Function SaveRegCode(Company: String; aregCode: String): Boolean; //保存软件注册码

Function ChkValidWxhtNo(Var ChkNo: String): Boolean; //检查外销合同号的格式有效性
Function ChkValidNxhtNo(Var ChkNo: String): Boolean; //检查采购合同号的格式有效性
Procedure ReOpenLinkTbl(LinkTbl: TDataSet = Nil; LinkFld: String = ''; LinkValue: String = ''); //打开连接数据库并且重新定位
function ADOCisOK:Boolean;
function ForceAdOCOK:Boolean;
procedure UpdateFactoryInfo(DWBH{厂家编号}:string;WrtSet:TDataSet);  //更新工厂资料
function DataCanEdit(Frm:TForm; sOwnerMan:string;ChkMan:string=''):Boolean; overload;  //检查当前用户是否可编辑该业务员数据的权限
function DataCanEdit(Frm:TForm;DSet:TDataset;MainTbl:string):Boolean; overload;  //根据某些字段的值检查是否数据可编辑
function DataCanEdit(DSet:TDataset;MainTbl,KeyField,sNo:string;ChkMan:string=''):Boolean;  overload;


Procedure LocateGsMc(VGsmc: String = ''); overload; //定位公司名称
procedure LocateGSMC(SouSet:TDataSet); overload;  //定位公司名称

procedure AddNxhtModiInfo(NxHtNo:string;Opt:string='修改'{新建,修改,删除});  //增加采购合同修改信息

function GetWBSymbol(WBJc:String):String;  //获取外币的符号标识

Function GetNextSysID(TblName:String;RegIt:Boolean=True):String;  //获取指定表下一个SYSID号

function GetSrvDate:TDateTime;  //获取服务器日期

function ClientExist(BhJcMc:String):Boolean;   //检查客户是否存在,参数为"编号/简称/名称

procedure GetHXPiC(WrtSet:TDataSet;PicFld:string;CpBh:String);  //获取产品的图片
procedure CompressImage(var Jpg:TJpegImage;MaxHigh:Integer=1000); overload;   //压缩图片至最大高度1000像素
procedure CompressImage(WrtSet:TDataSet;PicFld:string;FrmSet:TDataSet;FrmPicFld:string;MaxHigh:Integer=1000); overload;   //压缩图片至最大高度1000像素

function GetSS(rSet: TDataSet; rFld: string; DefValue: string = '';RaiseErr:Boolean=False): string; //返回数据集中某字段的值,String型
function GetFF(rSet: TDataSet; rFld: string; DefValue: Double = 0;RaiseErr:Boolean=False): Double; //返回数据集中某字段的值,Double型
function GetBB(rSet: TDataSet; rFld: string; DefValue: Boolean = False;RaiseErr:Boolean=False): Boolean; //返回数据集中某字段的值,Boolean型
function GetII(rSet: TDataSet; rFld: string; DefValue: Integer = 0;RaiseErr:Boolean=False): Integer; //返回数据集中某字段的值,Integer型
function GetDD(rSet: TDataSet; rFld: string; RaiseErr:Boolean=False): TDatetime; //返回数据集中某字段的值,Double型

Function GetFormEdtViewMans(Frm:TForm;Var EdtMans,ReadMans:String;sOwner:string=''):Boolean; overload; //根据窗体类返回当前操作人员可编缉各查看的用户对象
Function GetFormEdtViewMans(MainTbl:string;Var EdtMans,ReadMans:String;sOwner:string=''):Boolean; overload; //根据窗体类返回当前操作人员可编缉各查看的用户对象

function GetNext_XHNO(CurQry:TADOQuery;XHFld:string='序号';XhLen:Integer=4):string;  //返回表的下一个序号
function GetNext_XH(CurQry:TADOQuery;XHFld:string='序号'):integer;  //返回表的下一个序号

Function RunSQL(vSQL:string):Integer; overload; //运行SQL语句
Function RunSQL(vSQL:TStrings):Integer; overload; //运行SQL语句

function CreateAdoQ(LockType:TADOLockType=ltBatchOptimistic):TADOQuery; overload;  //自动创建TADOQuery
function CreateAdoQ(AdoCA:TADOConnection;LockType:TADOLockType=ltBatchOptimistic):TADOQuery; overload;  //自动创建TADOQuery

procedure Log_Add(Loginfo:string;mdlClassName:string='');  //增加日志

function GetProductCateFixField(CPLB:string):TStrings;   //获取产品类别固定字段的列表
function GetProductFixField(CPBH:string):TStrings;   //获取产品固定字段的列表
procedure SetProductFixFeildColumn(CPBH:string;View: TcxGridDBTableView);  //根据产品编号设置表格中不可编辑列

function GetExamMans(BllTblName:string;GetLevel:Integer=0):string;   //获取单据的审批人列表   0默认全部,1一级审批人;2二级审批人
procedure ReSetDataSetSort(DSet:TCustomADODataSet);  //重新初始化序号
function GetDataSetTblName(dSet:TCustomADODataSet):string;     //获取数据集的表名
function GetMaxXHID(TblName,XHFld:string;Cond:string=''):Integer;   //获取最大的整数项号
function GetHisBasicWage(sMon,sFld:string):Double;    //员工的历史基本工资,默认2280
function PassWordIsValid(sName,sPass:string):Boolean;  //检查用户对应的密码是否正确有效

function GetSubMans(sUser,InitSubMans:string;LoopLv:Integer=0;LoopDeep:Boolean=False):string;  //获取当彰用的的下级人员名单(是否垂直深度获取第2..9层的人员)
function GetManList(Cond:string):string;     //人员列表，中间用;分隔
function GetDefaFactory(ForceReGet:Boolean=False):string;  //获取默认工厂
function DataCanDeleted(Frm:TForm;TblName,KeyField,KeyNo:string;ChkQS:Boolean):Boolean;  //检查数据是否能被删除

procedure LoadBaseProductInfo(CPBH:string;cdsDtl:TDataSet);  //从产品库中导入产品的基本信息

//function GetCPMaxLZM12(sLeft:string):string;  //获取产品表的流转码的前12位的最大码
//function GetCPNextLZM13(sLeft:string):string;  //获取产品表的下一个流转码的完整13位

function GetCTDMaxLZM12(sLeft:string=''):string;  //获取生产传递单明细的流转码的前12位的最大码
function GetCTDNextLZM13(sLeft:string='';LoopLv:Integer=0):string;  //获取生产传递单明细的下一个流转码的完整13位

Function GetMaxEan12Code(TxmTbl,TxmFld:string;sLeft:string='60'):string;
Function GetNextEan13Code(TxmTbl,TxmFld:string;DefaLeft:string='60'):string;  //获取表中下一个连续的条形码       //'生产_入库扫码','批次条码'

function CalcDTdlSL(Dt:TDataSet):Integer;  //计算数据集的单条数量

function GetMaxDDFacJQ():TDate;  //返回订单最大的工厂交期

procedure ReCalcCTDBGTotal(LikeDDH:string);  //重新计算传递单报工合计数

Var
  SvData: TSvData;
  ClipQry:TADOQuery;    //用于复制粘贴的数据集,使用时创建
  ADOConnectFailed:Boolean;  //ADOC是否已连接失败
  ADOConnectFailedTick:Cardinal;   //ADOC连接失败的时间点

Implementation

Uses Values, MyPublic, Config_SV, ChkSQLPort_u, VerChk, QsTxt, Sign_unit, Product_New, Ean13unit,
     TntSysUtils;

{$R *.dfm}

//CustomDrawIndictor    代码   单元 cxLookAndFeelPainters
//var
//  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
//  ATextRect: TRect;
//  AStyle: TcxStyle;
//begin
//  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
//    Exit;
//  ATextRect := AViewInfo.ContentBounds;
//  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
//  InflateRect(ATextRect, -2, -1);
//  if AIndicatorViewInfo.GridRecord.Selected then
//    AStyle := SvData.styleSelected
//  else
//    AStyle := SvData.styleNormal;
//  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
//    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
//    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
//    AStyle.Font, AStyle.TextColor, AStyle.Color);
//  ADone := True;

//CustomDrawIndictor    代码

Function GetConnKey(Sou: String; Sub: String = 'Initial Catalog'): String; //默认为取得数据库名称
Var
  i, At: Integer;
  bg: Boolean;
  Us, Key: String;
Begin
  Us := UpperCase(Sou);
  Bg := False;
  At := Pos(UpperCase(Sub), Us);
  Key := '';
  If at > 0 Then Begin
    For i := At To Length(sou) Do Begin
      If Sou[i] = '=' Then Begin
        Bg := True;
        Continue;
      End;
      If Sou[i] = ';' Then Break;
      If Bg Then Key := Key + Sou[i];
    End;
    Key := Trim(Key);
  End;
  Result := Trim(Key);
End;

function ChangeConnKey(ConnStr,connKey,KeyNewValue:string):string; //修改数据库连接串的KEY名称
var
  Idx, Pat, NameLen:Integer;
begin
  if Copy(connKey,Length(connKey),1)<>'=' then connKey:=connKey+'=';
  NameLen:=0;
  Pat:=Pos(connKey,ConnStr);
  if Pat>0 then begin
    Pat:=Pat+length(connKey);
    for Idx:=Pat to Length(ConnStr) do begin
      if ConnStr[Idx]=';' then Break;
      Inc(NameLen);
    end;
  end;
  if NameLen>0 then begin
    ConnStr:=Copy(ConnStr,1,Pat-1)+ KeyNewValue + Copy(ConnStr,Pat+NameLen,Length(ConnStr));
  end;
  Result:=ConnStr;
end;

Function CreatRegisterTable: Boolean; //建立注册数据表
Var
  Qry: TAdoQuery;
  DbName, UserDB: String;
Begin
  DbName := GetConnKey(SvData.ADOC.ConnectionString);
  If DbName = '' Then DbName := DefaDataBase; //默认的连接数据库名称
  UserDb := 'use [' + DbName + ']';
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Clear;
  Qry.SQL.Add('Use [Master]');
  Qry.SQL.Add('if not exists (select * from master.dbo.sysobjects where name=''Register'') ');
  Qry.SQL.Add('Begin');
  Qry.SQL.Add('  CREATE TABLE [Register] (');
  Qry.SQL.Add('	[软件] [varchar] (50) NULL ,');
  Qry.SQL.Add('	[类型] [varchar] (50) NULL ,');
  Qry.SQL.Add('	[注册单位] [varchar] (100) NULL ,');
  Qry.SQL.Add('	[注册码] [varchar] (50) NULL ,');
  Qry.SQL.Add(' [ID] [int] IDENTITY (1, 1) NOT NULL');
  Qry.SQL.Add(' ) ON [PRIMARY]');
  Qry.SQL.Add('End;');
  Qry.SQL.Add(UserDb);
  Try
    Try
      Qry.Prepared := True;
      Qry.ExecSQL;
      Result := True;
    Except
      // Copyto(Qry.SQL.Text);
      Result := False;
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure FreshComboBox(FreshObj: TObject; FromTableName, FromFld: String; WhereCode: String = ''; OrderCode: String = ''); //根据表中的字段更新列表项
//根据表中的字段更新列表项
Var //根据表中的字段更新列表项
  D: TadoQuery;
  s: TstringList;
  t: TfieldType;
  v: String;
  OrdFld: String;
  Column1:TcxGridDBColumn;
  Column2:TcxGridDBBandedColumn;
  isSame:Boolean;
Begin
  if Assigned(FreshObj)=False then Exit;
  if (FromTableName='') OR (FromFld='') then Exit;
  
  WhereCode := Trim(WhereCode);
  OrderCode := Trim(OrderCode);
  If OrderCode <> '' Then
    If Pos('ORDER ', UpperCase(OrderCode)) = 0 Then
      OrderCode := 'Order By ' + OrderCode;
  OrdFld := UpperCase(OrderCode);
  If Pos('ORDER BY', OrdFld) = 1 Then
    Delete(OrdFld, 1, 9);
  If Pos(' ASC', OrdFld) <> 0 Then Begin
    Delete(OrdFld, Pos(' ASC', OrdFld), 4);
  End;
  If Pos(' DESC', OrdFld) <> 0 Then Begin
    Delete(OrdFld, Pos(' DESC', OrdFld), 5);
  End;
  OrdFld := Trim(OrdFld);
  isSame := SameText(FromFld,OrdFld);
  If OrdFld <> '' Then OrdFld := ',' + OrdFld;

  WhereCode:=StringReplace(WhereCode,'"','''',[rfReplaceAll]);

  If WhereCode <> '' Then Begin
    If Pos('WHERE', UpperCase(WhereCode)) = 0 Then
      WhereCode := 'Where ' + WhereCode;
  End;
  WhereCode := ' ' + WhereCode + ' ';

  d := TadoQuery.Create(Nil);
  d.Connection := SvData.AdoC;
  If Not SvData.AdoC.Connected Then
    SvData.AdoC.Open;
  D.SQL.Text := 'Select DISTINCT ' + FromFld
      + IIF(isSame,'',OrdFld) + ' From ' + FromTableName;
  D.SQL.Add(WhereCode);
  D.SQL.Add(OrderCode);

  if SameText('Select ',Copy(Trim(FromTableName),1,7))=True then begin
    D.SQL.Clear;
    d.SQL.Text := FromTableName ;
  end;

  Try
    D.Open;
  Except
    CopyTo(D.SQL.Text);
    D.Free;
    Exit;
  End;
  If d.FindField(FromFld) = Nil Then Begin
    D.Close;
    Exit;
  End;
  D.First;
  s := TStringList.Create;
  While Not d.Eof Do Begin
    t := d.FieldByname(FromFld).DataType;
    Case t Of
      ftString, ftMemo, ftFmtMemo, ftFixedChar, ftWideString:
        v := Trim(D.FieldbyName(FromFld).AsString);
      ftSmallint, ftInteger, ftWord, ftBytes, ftVarBytes, ftLargeInt:
        v := Inttostr(d.FieldbyName(FromFld).AsInteger);
      ftFloat, ftCurrency, ftBCD: //浮点数
        v := FloatToStr(d.FieldbyName(FromFld).AsFloat);
      ftDate, ftTime, ftDateTime:
        v := DateTostr(d.FieldbyName(FromFld).AsDateTime);
      ftBoolean: //逻辑型
        If d.FieldbyName(FromFld).AsBoolean Then
          V := 'True'
        Else
          v := 'False';
      Else
        v := '';
    End;
    If (v>'') and (s.IndexOf(v)=-1) Then begin
      s.Add(v);
    end;
    d.Next;
  End;
  d.Close;
  d.Free;
  If OrderCode = '' Then s.Sort;

  If FreshObj Is TCustomComboBox Then Begin
    (FreshObj As TCustomComboBox).Items.Clear;
    (FreshObj As TCustomComboBox).Items.Assign(s);
  end else
   If FreshObj Is TcxCustomComboBox Then Begin
    (FreshObj As TcxCustomComboBox).Properties.Items.Clear;
    (FreshObj As TcxCustomComboBox).Properties.Items.Assign(s);
  end else
  if FreshObj is TcxGridDBColumn then begin
    Column1 := (FreshObj as TcxGridDBColumn);
    if Assigned(Column1.Properties)=False then begin
      Column1.PropertiesClass := TcxComboBoxProperties;
    end;
    if (Column1.PropertiesClass<>TcxComboBoxProperties) and
       (Column1.PropertiesClass<>TcxLookupComboBoxProperties) and
       (Column1.PropertiesClass<>TcxMRUEditProperties)  then begin
      Column1.PropertiesClass := TcxComboBoxProperties;
    end;
    if Column1.PropertiesClass = TcxComboBoxProperties then begin
      TcxComboBoxProperties(Column1.Properties).Items.Assign(s);
    end else
    if Column1.PropertiesClass = TcxLookupComboBoxProperties then begin
      TcxLookupComboBoxProperties(Column1.Properties).LookupItems.Assign(s);
    end else
    if Column1.PropertiesClass = TcxMRUEditProperties then begin
      TcxMRUEditProperties(Column1.Properties).LookupItems.Assign(s);
    end;
  end else
  if FreshObj is TcxGridDBBandedColumn then begin
    Column2 := (FreshObj as TcxGridDBBandedColumn);
    if Assigned(Column2.Properties)=False then begin
      Column2.PropertiesClass := TcxComboBoxProperties;
    end;
    if (Column2.PropertiesClass<>TcxComboBoxProperties) and
       (Column2.PropertiesClass<>TcxLookupComboBoxProperties) and
       (Column2.PropertiesClass<>TcxMRUEditProperties) then begin
      Column2.PropertiesClass := TcxComboBoxProperties;
    end;
    if Column2.PropertiesClass = TcxComboBoxProperties then begin
      TcxComboBoxProperties(Column2.Properties).Items.Assign(s);
    end else
    if Column2.PropertiesClass = TcxLookupComboBoxProperties then begin
      TcxLookupComboBoxProperties(Column2.Properties).LookupItems.Assign(s);
    end else
    if Column2.PropertiesClass = TcxMRUEditProperties then begin
      TcxMRUEditProperties(Column2.Properties).LookupItems.Assign(s);
    end;
  end else
  if FreshObj is TcxCustomEditProperties then begin
    if (FreshObj as TcxCustomEditProperties) is TcxComboBoxProperties then begin
      TcxComboBoxProperties(FreshObj).Items.Assign(s);
    end else
    if (FreshObj as TcxCustomEditProperties) is TcxLookupComboBoxProperties then begin
      TcxLookupComboBoxProperties(FreshObj).LookupItems.Assign(s);
    end else
    if (FreshObj as TcxCustomEditProperties) is TcxMRUEditProperties then begin
      TcxMRUEditProperties(FreshObj).LookupItems.Assign(s);
    end else begin
      raise Exception.Create('FreshComboBox时,不支持的对象类型');
    end;
  end else
  If FreshObj Is TStrings Then Begin
    (FreshObj As TStrings).Clear;
    (FreshObj As TStrings).Assign(s);
  End;
  S.Free;
End;

Procedure FreshLbItems(FreshObj: TObject); //刷新产品类别库
Var //根据表中的字段更新列表项
  Qry: TadoQuery;
  List: TStrings;
  ss: String;
Begin
  if Assigned(FreshObj)=False then Exit;
  Qry := TadoQuery.Create(Nil);
  Qry.Connection := SvData.AdoC;
  If Not SvData.AdoC.Connected Then
    SvData.AdoC.Open;
  Qry.SQL.Text := 'Select distinct Ltrim(Rtrim(一级))+''\''+二级 as 类别 from 产品类别 ';
  Qry.SQL.Add('Where ISNULL(一级,'''')<>'''' Or ISNULL(二级,'''')<>'''' ');
  Qry.SQL.Add('Order by 类别 ');
  Try
    Qry.Open;
  Except
    CopyTo(Qry.SQL.Text);
    Qry.Free;
    Raise;
    Exit;
  End;

  List := TStringList.Create;
  Qry.First;
  While Not Qry.Eof Do Begin
    ss := Trim(Qry.FieldByName('类别').AsString);
    List.Add(ss);
    Qry.Next;
  End;
  Qry.Close;

  If FreshObj Is TCustomComboBox Then Begin
    (FreshObj As TCustomComboBox).Items.Clear;
    (FreshObj As TCustomComboBox).Items.Assign(List);
  End
  Else
    If FreshObj Is TStrings Then Begin
    (FreshObj As TStrings).Clear;
    (FreshObj As TStrings).Assign(List);
  End;
  List.Free;

End;

Procedure ModiUserTbl; //修改用户表
Var
  Qry: TADOQuery;
Begin
  Qry := TADOQuery.Create(Application);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select Top 0 * from 用户表';
    Qry.Open;
    If Qry.FindField('使用人员') = Nil Then Begin
      Qry.Close;
      Qry.SQL.Clear;
      Qry.SQl.Text := ' Alter Table 用户表';
      Qry.SQl.Add(' ADD [使用人员] [text] NULL ');
      Qry.ExecSQL;
    End;
  Finally
    Qry.Free;
  End;
End;

Function GetNextMaxNo(TblName, FldName:String): String;
//获取下一个号码
Var
  Qry: TAdoQuery;
  MaxVal: String;
Begin
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.Adoc;
  Qry.SQL.Text := 'Select Max(' + FldName + ') As ' + FldName + ' From ' + TblName;
  Try
    Qry.Open;
    Qry.First;
    MaxVal := Qry.FieldByName(FldName).AsString;
    MaxVal := IntToStr(StrToIntDef(MaxVal,0)+1);
    Result := MaxVal;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

//Function GetNextMaxNo(TblName, FldName, DefaLeft: String; XhLen: Integer = 4): String;
////获取下一个号码
//Var
//  Qry: TAdoQuery;
//  i, Maxi, HmLen: Integer;
//  s, s0, Maxs, MaxFld, LikeChar: String;
//  GetMax: Boolean;
//Begin
//  Maxi := 1;
//  s0 := '';
//  LikeChar := '';
//  For i := 1 To XhLen Do Begin
//    LikeChar := LikeChar + '_';
//    Maxi := Maxi * 10;
//    S0 := s0 + '0';
//  End;
//  Maxi := Maxi - 1;
//  DefaLeft := Trim(DefaLeft);
//  HmLen := Length(DefaLeft) + XhLen;
//  Maxs := DefaLeft + Copy(S0 + '1', Length(s0) - XhLen + 1, XhLen);
//  GetMax := False;
//  Result := Maxs;
//
//  Qry := TAdoQuery.Create(Nil);
//  Qry.Connection := SvData.Adoc;
//  Qry.SQL.Text := 'Select Max(' + FldName + ') As ' + FldName + ' From ' + TblName;
//  Qry.SQL.Add('Where (' + FldName + ' Like ''' + DefaLeft + LikeChar + ''')');
//  Qry.SQL.Add(' and Len(Rtrim(' + FldName + '))=' + Inttostr(HmLen));
//  Qry.SQL.Add(' And Not (' + FldName + ' Like ''' + DefaLeft + 'Z' + LikeChar + ''')');
//  Qry.SQL.Add('Order By ' + FldName + ' DESC');
//  Try
//    CopyTo(Qry.SQL.Text);
//    ShowMessage(Qry.SQL.Text);
//    Qry.Open;
//    Qry.First;
//    MaxFld := Trim(Qry.FieldByName(FldName).AsString);
//    For i := 1 To Maxi Do Begin
//      s := DefaLeft + Copy(S0 + Trim(Inttostr(i)), Length(S0 + Trim(Inttostr(i))) - XhLen + 1, XhLen);
//      If (s > MaxFld) Then Begin
//        If (Not FldValueExist(TblName, FldName, s)) Then Begin
//          GetMax := True;
//          Maxs := S;
//          Break;
//        End;
//      End;
//    End;
//    If Not GetMax Then Begin
//      For i := 1 To Maxi Do Begin
//        s := DefaLeft + 'Z' + Copy(S0 + Trim(Inttostr(i)), Length(S0 + Trim(Inttostr(i))) - XhLen + 1, XhLen);
//        If s > MaxFld Then Begin
//          If Not FldValueExist(TblName, FldName, s) Then Begin
////            GetMax := True;
//            Maxs := S;
//            Break;
//          End;
//        End;
//      End;
//    End;
//    Qry.Close;
//  Finally
//    Qry.Free;
//  End;
//  Result := Maxs;
//End;

Function GetNextMaxNo(TblName, FldName, DefaLeft: String; XhLen: Integer = 4): String;
//获取下一个号码
Var
  Qry: TAdoQuery;
  LikeStr,Str0,Str1, Maxs:string;
  idx, Maxi: Integer;

  function MyStrtoInt(vStr:string):Integer;
  var s:string; j:integer;
  begin
    s:='';
    for j := 1 to Length(vStr) do begin
      if Word(vStr[j]) in [Word('0')..Word('9')] then begin
        s:=s+vstr[j];
      end;
    end;
    Result := StrToIntDef(s,0);  
  end;
Begin
  LikeStr := AddYH(DefaLeft+'%');
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.Adoc;
  Qry.SQL.Text := 'Select ' + FldName + ' From ' + TblName;
  Qry.SQL.Add('Where ' + FldName + ' Like ' + LikeStr );
  Qry.SQL.Add('Order By ' + FldName);
  Try
//    CopyTo(Qry.SQL.Text);
//    ShowMessage(Qry.SQL.Text);
    Maxi:=0;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Str0 := Getss(Qry,FldName);
      Str1 := Copy(Str0,Length(DefaLeft)+1,XhLen);
      idx := MyStrtoInt(str1);
      if idx>Maxi then Maxi := idx;
      Qry.Next;
    end;
    Maxi:= Maxi+1;
    if Maxi<1 then Maxi:=1;
    
    Maxs:= DefaLeft + LeftWith0(Maxi,XhLen);
    if FldValueExist(TblName,FldName,Maxs) then begin
      while True do begin
        if Maxi>9999999 then Break;
        inc(Maxi);
        Maxs:= DefaLeft + LeftWith0(Maxi,XhLen);
        if FldValueExist(TblName,FldName,Maxs)=False then Break;
      end;
    end;
    Result := Maxs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
  Result := Maxs;
End;


Function FldValueExist(Const TblName, FldName, ChkValue: String; Cond: String = ''): Boolean; //判断是否存数据
Var
  Tbl: TAdoQuery;
Begin
  Result := False;
  If Trim(ChkValue) = '' Then Begin
    Result := True;
    Exit;
  End;
  Cond := Trim(Cond);
  Tbl := TAdoQuery.Create(Nil);
  Try
    Tbl.Connection := SvData.Adoc;
    Tbl.SQL.Text := 'Select ' + FldName + ' From ' + TblName;
    Tbl.SQL.Add('Where (' + FldName + '=' + AddYH(ChkValue) + ')');
    If Cond <> '' Then Begin
      Cond := Trim(Cond);
      if (SameText('and ',Copy(Cond,1,4))=True) or
         (SameText('or ',Copy(Cond,1,3))=True) then begin
        Tbl.SQL.Add(' ' + Cond)
      end else begin
        Tbl.SQL.Add(' and ' + Cond);
      end;
    End;
    Try
      Tbl.Open;
      Result := (Tbl.RecordCount > 0);
    Except
      CopyTo(Tbl.SQL.Text);
    End;
    Tbl.Close;
  Finally
    Tbl.Free;
  End;
End;

Function FldValueCount(Const TblName: String; Cond: String = ''):Integer; //返回符合条件的记录数
Var
  Tbl: TAdoQuery;
Begin
  Result := 0;
  Cond := Trim(Cond);
  if (Cond<>'') and (Pos('WHERE ',UpperCase(Cond))=0) then begin
    Cond := 'Where '+Cond;
  end;
  Tbl := TAdoQuery.Create(Nil);
  Try
    Tbl.Connection := SvData.Adoc;
    Tbl.SQL.Text := 'Select Count(1) as recCnt From ' + TblName;
    Tbl.SQL.Add(Cond);

    Try
      Tbl.Open;
      Result := Tbl.RecordCount;
    Except
      CopyTo(Tbl.SQL.Text);
    End;
    Tbl.Close;
  Finally
    Tbl.Free;
  End;
End;


function FldValueUpdate(TblName, FldName, UpdateValue, Cond:string): Boolean; //根据条件更新数据
Var
  Tbl: TAdoQuery;
Begin
  Result := False;
  If Trim(Cond) = '' Then Begin
    MessageError('要更新数据库数据,必须加入更新条件!');
    Result := False;
    Exit;
  End;
  Cond := Trim(Cond);
  Tbl := TAdoQuery.Create(Nil);
  Try
    Tbl.Connection := SvData.Adoc;
    with Tbl.SQL do begin
      Clear;
      Add('Update '+ TblName);
      Add('   Set '+ FldName + '='+addYH(UpdateValue) );
      if SameText('Where ',Copy(Cond,1,6))=False then begin
        Cond := 'Where '+Cond;
      end;
      Add(Cond);
    end;
    Try
      Tbl.ExecSQL;
      Result := True;
    Except
      CopyTo(Tbl.SQL.Text);
      raise Exception.Create('更新数据失败!'+#13+Tbl.SQL.Text);
    End;
  Finally
    Tbl.Free;
  End;
End;


Procedure CopyRecord(Source, Destination: TDataSet; NotCopyFld: String = '';CopyAllFld:Boolean=False); //复制一条记录
Var
  Ind: longint;
  SField, DField: TField;
  List: TStrings;

  Procedure SetStrToList(FromStr: String; SetList: TStrings; aSpc: Char = ' '); //把字符串转换为列表
  Var
    i: Integer;
    Spc: Char;
    s: String;
  Begin
    If Not Assigned(SetList) Then
      SetList.Create;
    FromStr := Trim(FromStr);
    If FromStr = '' Then
      Exit;
    SetList.Clear;
    If Pos('\', FromStr) <> 0 Then
      Spc := '\'
    Else
      If Pos('/', FromStr) <> 0 Then
      Spc := '/'
    Else
      If Pos(';', FromStr) <> 0 Then
      Spc := ';'
    Else
      If Pos(',', FromStr) <> 0 Then
      Spc := ','
    Else Begin
      SetList.Add(FromStr);
      Exit;
    End;
    If Copy(FromStr, Length(FromStr), 1) <> Spc Then
      FromStr := FromStr + Spc;
    S := '';
    For i := 1 To Length(FromStr) Do Begin
      If FromStr[i] = Spc Then Begin
        s := Trim(s);
        If S <> '' Then
          SetList.Add(S);
        S := '';
        Continue;
      End;
      s := S + FromStr[i];
    End;
  End;

Begin
  List := TStringList.Create;
  SetStrtoList(NotCopyFld, List);
  if CopyAllFld=False then begin
    List.Add('UUID');
    List.Add('签审状态');
    List.Add('提交');
    List.Add('打印');
    List.Add('制单部门');
    List.Add('制单员名称');
    List.Add('部门名称');
    List.Add('业务员名称');
    List.Add('使用人员');
    List.Add('完成');
    List.Add('日期');
  end;

  For Ind := 0 To Source.FieldCount - 1 Do Begin
    SField := Source.Fields[Ind];
    If List.IndexOf(UpperCase(SField.FieldName)) > -1 Then Begin
      Continue;
    End;
    DField := Destination.FindField(SField.FieldName);
    If (DField <> Nil) And (DField.FieldKind = fkData) And
      (DField.DataType <> ftGuid) And (UpperCase(DField.FieldName) <> 'ID')
      And (DField.DataType <> ftAutoInc)
      And Not DField.ReadOnly Then begin
        case SField.DataType of
          ftString: begin
                if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
                DField.AsString := Copy(Trim(SField.AsString),1,DField.Size);
              end;
          ftWideString:Begin
            if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
            DField.AsWideString:=SField.AsWideString;
          End else begin
            If (SField.DataType <> DField.DataType) Then Begin
              if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
              DField.AsString := Trim(SField.AsString);
            end else begin
              if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
              DField.Assign(SField);
            end;
         end;
        end;
    End;
  End;
  if (Destination.FindField('UUID')<>nil) and (Destination.FieldByName('UUID').AsString='') then begin
    if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
    Destination.FieldByName('UUID').AsString:=GetUUID;
  end;
  List.Free;
End;

Procedure CopyRecordNoOver(Source, Destination: TDataSet); //复制一条记录
Var
  Ind: longint;
  SField, DField: TField;
Begin
  For Ind := 0 To Source.FieldCount - 1 Do Begin
    Application.ProcessMessages;
    SField := Source.Fields[Ind];
    DField := Destination.FindField(SField.FieldName);
    If (DField <> Nil) And (DField.FieldKind = fkData) And
      (DField.DataType <> ftGuid) And (UpperCase(DField.FieldName) <> 'ID')
      And (DField.DataType <> ftAutoInc)
      And Not DField.ReadOnly Then Begin
      If Trim(DField.AsString) = '' Then Begin
        If (SField.DataType = ftString) Or
          (SField.DataType <> DField.DataType) Then Begin
          if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
          DField.AsString := Trim(SField.AsString);
        End
        Else Begin
          if not (Destination.State in [dsInsert,dsEdit]) then Destination.Edit;
          DField.Assign(SField);
        End;
      End;
    End;
  End;
End;

Function SaveAgain(SouDataSet: TCustomADODataSet): Boolean; //对数据再一次存储
Var
  Dt: TADOQuery;
  OldFilt: Boolean;
Begin
  Result:=True;
  if Assigned(SouDataSet)=False then Exit;
  if SouDataSet.Active=False then Exit;
  Dt := TADOQuery.Create(Application);
  Dt.LockType := SouDataSet.LockType;
  Dt.Connection := SouDataSet.Connection;
  If SouDataSet Is TAdoDataSet Then
    Dt.SQL.Text := (SouDataSet As TAdoDataSet).CommandText
  Else
    Dt.SQL.Assign((SouDataSet As TADOQuery).SQL);
  Try
    OldFilt := SouDataSet.Filtered;
    Dt.Open;
    Dt.First;
    While Not Dt.Eof Do
      Dt.Delete;
    SouDataSet.Filtered := False;
    SouDataSet.First;
    While Not SouDataSet.Eof Do Begin
      Dt.Append;
      CopyRecord(SouDataSet, Dt);
      SouDataSet.Next;
    End;
    SouDataSet.First;
    If Dt.Modified Then
      Dt.Post;
    Try
      SouDataSet.Connection.BeginTrans;
      Dt.UpdateBatch();
      SouDataSet.Connection.CommitTrans;
      Result := True;
      SouDataSet.Close;
      SouDataSet.Open;
      SouDataSet.Filtered := OldFilt;
      SoudataSet.First;
    Except
      SouDataSet.Connection.RollbackTrans;
      Result := False;
    End;
    Dt.Close;
  Finally
    Dt.Free;
  End;
End;

Function GetFldValue(Const TblName, ReturnField, Cond: String;OrderFld:string=''): String; Overload; // 返回表中的字段值
Var
  Qry: TAdoQuery;
  WhereCond: String;
Begin
  WhereCond := Trim(UpperCase(Cond));
  If WhereCond <> '' Then Begin
    If Pos('WHERE ', WhereCond) = 0 Then
      WhereCond := 'Where ' + WhereCond;
  End;
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.Adoc;
  Qry.SQL.Text := 'Select ' + ReturnField + ' From ' + TblName;
  Qry.SQL.Add(WhereCond);
  if OrderFld>'' then begin
    Qry.SQL.Add('ORDER BY '+OrderFld);
  end;
  Try
    Qry.Open;
    Result := Trim(Qry.FieldByName(ReturnField).AsString);
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function GetFldValue(Const TblName, ReturnField, Cond: String; retuType:TVarType): Variant; overload; //返回表中的字段值
Var
  Qry: TAdoQuery;
  WhereCond: String;
  vv:Variant;
Begin
  WhereCond := Trim(UpperCase(Cond));
  If WhereCond <> '' Then Begin
    If Pos('WHERE ', WhereCond) = 0 Then
      WhereCond := 'Where ' + WhereCond;
  End;
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.Adoc;
  Qry.SQL.Text := 'Select ' + ReturnField + ' From ' + TblName;
  Qry.SQL.Add(WhereCond);
  Try
    try
      Qry.Open;
      case retuType of
        varBoolean : vv := Qry.FieldByName(ReturnField).AsBoolean;
        varDouble : vv := StrToFloatDef(Qry.FieldByName(ReturnField).AsString,0);
        varInteger: vv := StrToIntDef(Qry.FieldByName(ReturnField).AsString,0);
        varDate: vv:= Qry.FieldByName(ReturnField).AsDateTime;
        else
          vv := Qry.FieldByName(ReturnField).AsString;
      end;
      Result:=VarAsType(vv,retuType);
    except on E: Exception do
    end;
    if Qry.Active then Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function GetFldSumValue(Const TblName, ReturnField, Cond: String): Variant;  //返回表中的字段值的求和
Var
  Qry: TAdoQuery;
  WhereCond: String;
Begin
  WhereCond := Trim(UpperCase(Cond));
  If WhereCond <> '' Then Begin
    If Pos('WHERE ', WhereCond) = 0 Then
      WhereCond := 'Where ' + WhereCond;
  End;
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.Adoc;
  Qry.SQL.Text:=Format('SELECT SUM(ISNULL(%s,0)) AS %s FROM %s ',[ReturnField,ReturnField,TblName]);
  Qry.SQL.Add(WhereCond);
  Try
    try
      Qry.Open;
      Result:=Qry.FieldByName(ReturnField).AsFloat;
      Qry.Close;
    except on E: Exception do
    end;
    if Qry.Active then Qry.Close;
  Finally
    Qry.Free;
  End;
End;


Procedure CreatePropTbl; //建立系统配置属性表
Var
  Qry0, Qry1, Qry2: TAdoQuery;
  Exist: Boolean;
Begin
  Qry0 := TAdoQuery.Create(Nil);
  Qry1 := TAdoQuery.Create(Nil);
  Qry2 := TAdoQuery.Create(Nil);
  Try
    Qry0.Connection := SvData.AdoC;
    Qry1.Connection := SvData.AdoC;
    Qry2.Connection := SvData.AdoC;
    Qry0.SQL.Text := 'select * from dbo.sysobjects where id = object_id(N''[dbo].[属性表]'') and OBJECTPROPERTY(id, N''IsUserTable'') = 1';
    Qry0.Open;
    Exist := Qry0.RecordCount > 0;
    If Not Exist Then Begin
      Qry1.SQL.Text := 'CREATE TABLE [dbo].[属性表] (';
      Qry1.SQL.Add('[属性名] [varchar] (30) COLLATE Chinese_PRC_CI_AS NOT NULL ,');
      Qry1.SQL.Add('[属性值] [varchar] (550) COLLATE Chinese_PRC_CI_AS NULL ,');
      Qry1.SQL.Add('[属性类型] [varchar] (20) COLLATE Chinese_PRC_CI_AS NULL ,');
      Qry1.SQL.Add('[ID] [int] IDENTITY (1, 1) NOT NULL');
      Qry1.SQL.Add(') ON [PRIMARY]');

      Qry2.SQL.Text := 'ALTER TABLE [dbo].[属性表] WITH NOCHECK ADD ';
      Qry2.SQL.Add(' CONSTRAINT [PK_属性表] PRIMARY KEY  CLUSTERED');
      Qry2.SQL.Add('([属性名])  ON [PRIMARY]');

      Qry1.ExecSQL;
      Qry2.ExecSQL;

    End;
    Qry0.Close;
  Finally
    Qry0.Free;
    Qry1.Free;
    Qry2.Free;
  End;
End;

Function Get_Prop(PropName: String; DefaValue: String = ''): String;
Var
  Qry: TAdoQuery;
  Rs: String;
Begin
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.AdoC;
  Qry.LockType := ltBatchOptimistic;
  Qry.SQL.Text := 'Select * From 属性表';
  Qry.SQL.Add('Where 属性名=''' + PropName + '''');
  Try
    Qry.Open;
    Rs := Trim(Qry.FieldByName('属性值').AsString);
    If (Rs = '') And (Trim(DefaValue) <> '') Then Begin
      Rs := DefaValue;
      If Qry.RecordCount = 0 Then Qry.Append;
      Qry.Edit;
      Qry.FieldByName('属性名').AsString := PropName;
      Qry.FieldByName('属性值').AsString := Rs;
      Qry.Post;
      Try
        SvData.AdoC.BeginTrans;
        Qry.UpdateBatch();
        SvData.AdoC.CommitTrans;
      Except
        SvData.AdoC.RollbackTrans;
      End;
    End;
    Qry.Close;
  Finally
    Result := Trim(Rs);
    Qry.Free;
  End;
End;

Function Set_Prop(PropName: String; SetValue: String): Boolean;
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.AdoC;
  Qry.LockType := ltBatchOptimistic;
  Qry.SQL.Text := 'Select * From 属性表';
  Qry.SQL.Add('Where 属性名=''' + PropName + '''');
  Result := True;
  Try
    Qry.Open;
    If Qry.RecordCount = 0 Then Qry.Append;
    Qry.Edit;
    Qry.FieldByName('属性名').AsString := PropName;
    Qry.FieldByName('属性值').AsString := SetValue;
    Qry.Post;
    Try
      SvData.AdoC.BeginTrans;
      Qry.UpdateBatch();
      SvData.AdoC.CommitTrans;
    Except
      SvData.AdoC.RollbackTrans;
      Result := False;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

procedure TSvData.CheckandAddNewField;  //检查新创建新字段
var
  LastCheckVer,ThisVer:string;
  sSQL:TStringList;
begin
  LastCheckVer := Get_Prop('检查新建字段版本时号');
  ThisVer := GetAppVer('');

  Exit;

  if TblExistFld('生产传递单','工价方案')=False then begin
    RunSQL('Alter table 生产传递单 add 工价方案 varchar(250) NULL ');
  end;
  if TblExistFld('生产传递单明细','明细工价方案')=False then begin
    RunSQL('Alter table 生产传递单明细 add 明细工价方案 varchar(50) NULL ');
  end;
  if TblExistFld('入库单明细','OrgID')=False then begin
    RunSQL('Alter table 入库单明细 add OrgID int NULL ');
  end;

  if TblExistFld('订单号表','面料情况')=False then begin
    RunSQL('Alter table 订单号表 add 面料情况 varchar(255) NULL,'+
            '辅料情况 varchar(255) NULL,'+
            '工艺 varchar(255) NULL,'+
            '产品类别 varchar(255) NULL,'+
            '已完成数量 float NULL,'+
            '未完成数量 float NULL,'+
            '订单备注 varchar(255) NULL'
            );
  end;
  if TblExistFld('面料计划','已下完合同')=False then begin
    RunSQL('Alter table 面料计划 add 已下完合同 bit NULL ');
  end;
  if TblExistFld('面料计划明细','已下合同')=False then begin
    RunSQL('Alter table 面料计划明细 add 已下合同 bit NULL ');
  end;

  if CompareVer(ThisVer, LastCheckVer) <= 0 then Exit;

  if TblExistFld('入库单','单据类型')=False then begin
    RunSQL('Alter table 入库单 add 单据类型 varchar(50) default ''入库单'' ');
  end;
  if TblExistFld('出库单','单据类型')=False then begin
    RunSQL('Alter table 出库单 add 单据类型 varchar(50) default ''出库单'' ');
  end;

  if TblExistFld('产品表','生产规格')=False then begin
    RunSQL('Alter table 产品表 add 生产规格 varchar(200) null');
  end;
  if TblExistFld('产品表','裁片尺寸')=False then begin
    RunSQL('Alter table 产品表 add 裁片尺寸 varchar(200) null');
  end;
  if TblExistFld('明细数据一','申报要素')=False then begin
    RunSQL('Alter table 明细数据一 add 申报要素 varchar(500) null');
  end;
  if TblExistFld('明细数据二','申报要素')=False then begin
    RunSQL('Alter table 明细数据二 add 申报要素 varchar(500) null');
  end;
  if TblExistFld('明细数据三','申报要素')=False then begin
    RunSQL('Alter table 明细数据三 add 申报要素 varchar(500) null');
  end;
  if TblExistFld('外销合同','定金金额')=False then begin
    RunSQL('Alter table 外销合同 add 定金金额 float null');
  end;
  if TblExistFld('用户表','上级领导')=False then begin
    RunSQL('Alter table 用户表 add 上级领导 varchar(50) null');
  end;
  if TblExistFld('产品表','花型编号')=False then begin
    RunSQL('Alter table 产品表 add 花型编号 varchar(50) null');
  end;
  if TblExistFld('核价单明细','价格填写人')=False then begin
    RunSQL('Alter table 核价单明细 add 价格填写人 varchar(50) null');
  end;
  if TblExistFld('核价单明细','填写价格人')=False then begin
    RunSQL('Alter table 核价单明细 add 填写价格人 varchar(50) null');
  end;
  if TblExistFld('核价单明细','审批人')=False then begin
    RunSQL('Alter table 核价单明细 add 审批人 varchar(250) null');
  end;
  if TblExistFld('核价单明细','数据等级')=False then begin
    RunSQL('Alter table 核价单明细 add 数据等级 int null');
  end;
  if TblExistFld('订单号表','电商订单')=False then begin
    RunSQL('Alter table 订单号表 add 电商订单 varchar(50) null');
  end;
  if TblExistFld('订单号表','销售金额')=False then begin
    RunSQL('Alter table 订单号表 add 销售金额 float null');
  end;
  if TblExistFld('订单号表','理单人员')=False then begin
    RunSQL('Alter table 订单号表 add 理单人员 varchar(50) null');
  end;
  if TblExistFld('生产传递单','理单人员')=False then begin
    RunSQL('Alter table 生产传递单 add 理单人员 varchar(50) null');
  end;
  if TblExistFld('订单号表','工厂已完成')=False then begin
    RunSQL('Alter table 订单号表 add 工厂已完成 bit null');
  end;
  if TblExistFld('采购加工合同明细','单件耗料')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 单件耗料 float null');
  end;
  if TblExistFld('生产传递单','面料明细')=False then begin
    RunSQL('Alter table 生产传递单 add 面料明细 text null');
  end;
  if TblExistFld('生产传递单','成品要求')=False then begin
    RunSQL('Alter table 生产传递单 add 成品要求 text null');
  end;
  if TblExistFld('生产传递单','坯布要求')=False then begin
    RunSQL('Alter table 生产传递单 add 坯布要求 text null');
  end;
  if TblExistFld('生产传递单','包装要求图')=False then begin
    RunSQL('Alter table 生产传递单 add 包装要求图 image null');
  end;
  if TblExistFld('生产传递单','箱唛图')=False then begin
    RunSQL('Alter table 生产传递单 add 箱唛图 image null');
  end;
  if TblExistFld('生产传递单','坯布数量')=False then begin
    RunSQL('Alter table 生产传递单 add 坯布数量 text null');
  end;
  if TblExistFld('生产传递单明细','法律标')=False then begin
    RunSQL('Alter table 生产传递单明细 add 法律标 image null');
  end;
  if TblExistFld('生产传递单明细','产品名称')=False then begin
    RunSQL('Alter table 生产传递单明细 add 产品名称 varchar(180) null');
  end;
  if TblExistFld('生产传递单明细','是否定位')=False then begin
    RunSQL('Alter table 生产传递单明细 add 是否定位 varchar(50) null');
  end;
  if TblExistFld('生产传递单明细','中文名称')=False then begin
    RunSQL('Alter table 生产传递单明细 add 中文名称 varchar(180) null');
  end;
  if TblExistFld('生产传递单明细','克重')=False then begin
    RunSQL('Alter table 生产传递单明细 add 克重 varchar(50) null');
  end;
  if TblExistFld('生产传递单明细','报工状态')=False then begin
    RunSQL('Alter table 生产传递单明细 add 报工状态 int null');      //注：如果报工数超出成品数，则报工状态=1
  end;
  if TblExistFld('生产传递单明细','成品折算率')=False then begin
    RunSQL('Alter table 生产传递单明细 add 成品折算率 float null DEFAULT ((1)) ');
    RunSQL('UPDATE 生产传递单明细 Set 成品折算率=1 Where ISNULL(成品折算率,0)=0 ');
  end;
  if TblExistFld('生产传递单明细','成品数量')=False then begin
    RunSQL('Alter table 生产传递单明细 add 成品数量 float null');
    RunSQL('UPDATE 生产传递单明细 Set 成品数量=数量 Where ISNULL(成品数量,0)=0 ');
  end;

  if TblExistFld('生产传递单明细','纸箱尺寸')=False then begin
    RunSQL('Alter table 生产传递单明细 add 纸箱尺寸 varchar(100) null');
  end;

  if TblExistFld('生产传递单明细','毛重')=False then begin
    RunSQL('Alter table 生产传递单明细 add 毛重 float null');
  end;

  if TblExistFld('生产传递单明细','净重')=False then begin
    RunSQL('Alter table 生产传递单明细 add 净重 float null');
  end;

  if TblExistFld('F_生产部门','禁用')=False then begin
    RunSQL('Alter table F_生产部门 add 禁用 bit null');
  end;

  if TblExistFld('外销合同','订单号')=False then begin
    RunSQL('Alter table 外销合同 add 订单号 varchar(50) null');
  end;
  if TblExistFld('入库单','仓库名称')=False then begin
    RunSQL('Alter table 入库单 add 仓库名称 varchar(50) null');
  end;
  if TblExistFld('出库单','仓库名称')=False then begin
    RunSQL('Alter table 出库单 add 仓库名称 varchar(50) null');
  end;
  if TblExistFld('入库单明细','合同数量')=False then begin
    RunSQL('Alter table 入库单明细 add 合同数量 float null');
  end;
  if TblExistFld('面料计划明细','数量单位')=False then begin
    RunSQL('Alter table 面料计划明细 add 数量单位 varchar(50) null');
  end;
  if TblExistFld('面料计划明细','克重')=False then begin
    RunSQL('Alter table 面料计划明细 add 克重 varchar(150) null');
  end;
  if TblExistFld('外销合同明细','克重')=False then begin
    RunSQL('Alter table 外销合同明细 add 克重 varchar(150) null');
  end;
  if TblExistFld('外销合同明细','门幅')=False then begin
    RunSQL('Alter table 外销合同明细 add 门幅 varchar(150) null');
  end;
  if TblExistFld('入库单明细','克重')=False then begin
    RunSQL('Alter table 入库单明细 add 克重 varchar(150) null');
  end;
  if TblExistFld('采购加工合同','损耗率')=False then begin
    RunSQL('Alter table 采购加工合同 add 损耗率 float null');
  end;
  if TblExistFld('采购加工合同明细','克重')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 克重 varchar(150) null');
  end;
  if TblExistFld('外销合同明细','花型名称')=False then begin
    RunSQL('Alter table 外销合同明细 add 花型名称 varchar(150) null');
  end;
  if TblExistFld('采购加工合同明细','入库数量')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 入库数量 float null');
  end;
  if TblExistFld('采购加工合同明细','损耗')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 损耗 float null');
  end;
  if TblExistFld('采购加工合同明细','损耗率')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 损耗率 float null');
  end;
  if TblExistFld('采购加工合同明细','预估损耗率')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 预估损耗率 float null');
  end;
  if TblExistFld('采购加工合同明细','坯布数量')=False then begin
    RunSQL('Alter table 采购加工合同明细 add 坯布数量 float null');
  end;
  if TblExistFld('信用证条款','订单号')=False then begin
    RunSQL('Alter table 信用证条款 add 订单号 varchar(50) null');
  end;

  if TblExistFld('发票费用明细','部门名称')=False then begin
    RunSQL('Alter table 发票费用明细 add 部门名称 varchar(50) null');
  end;
  if TblExistFld('发票费用明细','业务员名称')=False then begin
    RunSQL('Alter table 发票费用明细 add 业务员名称 varchar(50) null');
  end;
  if TblExistFld('定制订单明细','花型图片')=False then begin
    RunSQL('Alter Table 定制订单明细 ADD 花型图片 image null');
  end;
  if TblExistFld('核价单字段','字段描述')=False then begin
    RunSQL('Alter Table 核价单字段 ADD 字段描述 varchar(50) null');
  end;
  if TblExistFld('核价单字段','显示格式')=False then begin
    RunSQL('Alter Table 核价单字段 ADD 显示格式 varchar(50) null');
  end;
  if TblExistFld('核价单字段','已删除')=False then begin
    RunSQL('Alter Table 核价单字段 ADD 已删除 bit null');
  end;
  if TblExistFld('面料计划明细','产品数量')=False then begin
    RunSQL('Alter Table 面料计划明细 ADD 产品数量 float null');
  end;
  if TblExistFld('出库单明细','是否次品')=False then begin
    RunSQL('Alter Table 出库单明细 ADD 是否次品 bit null');
  end;
  if TblExistFld('发票费用明细','业务员')=False then begin
    RunSQL('Alter Table 发票费用明细 ADD 业务员 varchar(50) null');
  end;

//  if TblExistFld('客户跟踪表','客户国别')=False then begin
//    RunSQL('Alter Table 客户跟踪表 ADD 客户国别 varchar(50) null');
//  end;
//  if TblExistFld('客户跟踪表','开发人2')=False then begin
//    RunSQL('Alter Table 客户跟踪表 ADD 开发人2 varchar(50) null');
//  end;
//  if TblExistFld('客户跟踪表','开发人3')=False then begin
//    RunSQL('Alter Table 客户跟踪表 ADD 开发人3 varchar(50) null');
//  end;
//  if TblExistFld('客户跟踪表','开发人4')=False then begin
//    RunSQL('Alter Table 客户跟踪表 ADD 开发人4 varchar(50) null');
//  end;

  if TblExist('S_Attach')=False then begin
    sSQL := TStringList.Create;
    sSQL.Text := 'CREATE TABLE [dbo].[S_Attach]( ';
	  sSQL.Add('  [单据名称] [varchar](50) NULL, ');
	  sSQL.Add('	[单据号码] [varchar](50) NULL, ');
	  sSQL.Add('	[文件名称] [varchar](200) NULL, ');
	  sSQL.Add('	[文件内容] [image] NULL, ');
	  sSQL.Add('	[上传人] [varchar](50) NULL, ');
	  sSQL.Add('	[上传日期] [datetime] NULL, ');
	  sSQL.Add('	[ID] [int] IDENTITY(1,1) NOT NULL ');
	  sSQL.Add(') ON [PRIMARY] TEXTIMAGE_ON [PRIMARY] ');
    try
      RunSQL(sSQL.Text);
    finally
      FreeAndNil(sSQL);
    end;
  end;

  Set_Prop('检查新建字段版本时号',thisVer);

end;


Procedure TSvData.ADOCAfterConnect(Sender: TObject);
Begin
  runSQL('SET ARITHABORT ON;');
  CreatRegisterTable ;
  ModiUserTbl; //修改用户表
  CreatePropTbl; //建立系统配置属性表
  CheckandAddNewField;  //检查新创建新字段
End;

procedure TSvData.ADOCBeforeConnect(Sender: TObject);
var
  svName,dbName:string;
begin
  svName:=GetConnKey(ADOC.ConnectionString,'Data Source');
  dbName:=GetConnKey(ADOC.ConnectionString,'Initial Catalog'); //获取数据库名称
  SendChangeSvMsg('开始连接'+SvName+'|'+dbName); //向Flash发送变更服务器通知
end;

Procedure TSvData.ADOCInfoMessage(Connection: TADOConnection;
  Const Error: Error; Var EventStatus: TEventStatus);
Begin
  If EventStatus <> esOK Then Begin
    If Adoc.Errors.Count > 0 Then
      ShowMessage('数据库连接产生错误!' + #13 + '错误如下:' + #13 +
        Adoc.Errors.Item[0].Description);
  End;
End;

procedure TSvData.ADOCLogin(Sender: TObject; Username, Password: string);
var
  svName,dbName:string;
begin
  svName:=GetConnKey(ADOC.ConnectionString,'Data Source');
  dbName:=GetConnKey(ADOC.ConnectionString,'Initial Catalog'); //获取数据库名称
  SendChangeSvMsg('正在登录'+SvName+'|'+dbName); //向Flash发送变更服务器通知
end;

procedure TSvData.ChkkSQLPortisOK;  //检查SQL端口是否可用
var
  Conn,AServerName, sMsg:string;
  aPort:Integer;
begin
  Conn := Trim(ADOC.ConnectionString);
  if Conn='' then begin
    raise Exception.Create('错误:未定义数据库连接配置!');
  end;

  if GetINIDef('ZTEX','测试SQL端口',svSetFile,'禁止')='开启' then begin
    aPort := 1433 ;
    AServerName := GetKey(Conn,'Data Source');  //获取连接的机器名或IP
    if SQLPortisOK(AServerName,aPort)=False then begin  //检查SQL端口是否可能
      sMsg := Format('错误,连接服务器 %s 的端口号 %d 失败,请检查该地址是否可用.',[AServerName,aPort]) + #13
              + '"是" 忽略错误继续,"取消" 退出程序';
      Case MessageYesCancel(sMsg,mbYes) of
        mrCancel : Application.Terminate;
      End;
    end;
  end;
end;

Procedure GetProductInfo(WriteDataSet: TDataSet; ProductCode: String; Over: Boolean = True);
Var
  CommTbl: String;
  Query222: TAdoDataSet;
Begin
  CommTbl := '产品表';
  Query222 := TAdoDataSet.Create(Application);
  Try
    Query222.Connection := SvData.AdoC;
    Query222.LockType := ltBatchOptimistic;
    With Query222 Do Begin
      CommandText := 'Select * from ' + CommTbl + ' where 产品编号=''' + ProductCode + '''';
      open;
      If Not eof Then Begin
        If Over Then Begin //如果覆盖数据
          CopyRecord(Query222, WriteDataSet, '');
          With WriteDataSet Do Begin
            If FindField('产品单价') <> Nil Then Begin
              Edit;
              FieldByName('产品单价').AsFloat := Query222.FieldByName('外价').AsFloat;
            End;
            If FindField('收购单价') <> Nil Then Begin
              Edit;
              FieldByName('收购单价').AsFloat := Query222.FieldByName('内价').AsFloat;
            End;
            If FindField('格式品名') <> Nil Then Begin
              Edit;
              FieldByName('格式品名').AsString := Query222.FieldByName('产品名称').AsString;
            End;
          End;
        End
        Else Begin
          CopyRecordNoOver(Query222, WriteDataSet);
          With WriteDataSet Do Begin
            If FindField('产品单价') <> Nil Then Begin
              Edit;
              If FindField('产品单价').AsFloat = 0 Then
                FieldByName('产品单价').AsFloat := Query222.FieldByName('外价').AsFloat;
            End;
            If FindField('收购单价') <> Nil Then Begin
              Edit;
              If FindField('收购单价').AsFloat = 0 Then
                FieldByName('收购单价').AsFloat := Query222.FieldByName('内价').AsFloat;
            End;
            If FindField('格式品名') <> Nil Then Begin
              Edit;
              If Trim(FieldByName('格式品名').AsString) = '' Then
                FieldByName('格式品名').AsString := Query222.FieldByName('产品名称').AsString;
            End;
          End;
        End;
        Close;
      End;
    End;
  Finally
    Query222.Free;
  End;
End;

procedure SCCTDValidDDH(cdsCTD:TDataSet;DDH:string);   //生产传递单获取订单号的相关数据
var
  Qry:TADOQuery;
begin
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * from 订单号表 Where 订单号=' + AddYH(DDH);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsCTD,'订单号',Qry,'订单号');
      SampleData(cdsCTD,'客户订单号',Qry,'客户订单号');
      SampleData(cdsCTD,'下单人',Qry,'业务员名称');
      SampleData(cdsCTD,'产品名称',Qry,'产品名称');
      SampleData(cdsCTD,'总数量',Qry,'数量');
      SampleData(cdsCTD,'下单日期',Qry,'下单日期');
      SampleData(cdsCTD,'交货日期',Qry,'工厂交期');
      SampleData(cdsCTD,'理单人员',Qry,'理单人员');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

Function SaveAsData(SouTbl: TCustomADODataSet; TblName, KeyFld, KeyFldValue,NewDDH: String; AdvCond: String = ''; NotCopyFld: String = ''): Boolean; //另存为数据
Var
  Tbl: TAdoDataSet;
  SQLStr,Fld: String;
  BMark: TBookMark;
  Idx:Integer;

const
  ClrFld: Array[1..5] Of String = (
    '收款金额','付款日期','付款金额','验货状态','入库数量'
    );
Begin
  Result := False;
  If Not SouTbl.Active Then
    Exit;

  if TblName='' then begin
    SQLStr:='';
    if SouTbl is TAdoQuery then  begin
      SQLStr := (SouTbl as TAdoQuery).SQL.Text;
    end;
    if SouTbl is TADODataSet then  begin
      SQLStr := (SouTbl as TADODataSet).CommandText;
    end;
    if SQLStr<>'' then begin
      TblName := GetSQLKey(SQLStr,'FROM');
      ShowMessage('SQL FROM TABLE:'+TblName);
    end;
  end;

  if TblName='' then begin
    Result := True;  //如果表名为空,则不需要保存
    Exit;
  end;
  AdvCond := Trim(AdvCond);
  Tbl := TAdoDataSet.Create(Application);
  Try
    Tbl.Connection := SouTbl.Connection;
    Tbl.LockType := SouTbl.LockType;
    SQLStr := 'Select * From ' + TblName + ' Where (' + KeyFld + '=''' + KeyFldValue + ''')';
    If AdvCond <> '' Then
      SQLStr := SQLStr + ' and (' + AdvCond + ')';
    Tbl.CommandText := SQLStr;
    Try
      Tbl.Open;
      If Not Tbl.IsEmpty Then Begin
        ShowMessage('对不起,号码[' + KeyFldValue + ']已经存在!,不能另存!');
        Tbl.Close;
        Tbl.Free;
        Exit;
      End;
    Except
      Tbl.Free;
      Result := False;
      Exit;
    End;
    if TblName='生产传递单明细' then begin   //不复制报工工数量,工价,补贴工价
      For Idx:=0 to Tbl.FieldCount-1 do begin
        Fld:=Tbl.Fields[Idx].FieldName;
        if (RightStr(Fld,2)='数') OR (RightStr(Fld,4)='工价') OR (Fld='扫码入库数量') OR (Fld='入库数量')  then begin
          if NotCopyFld>'' then NotCopyFld:=NotCopyFld+';';
          NotCopyFld:=NotCopyFld+Fld;
        end;
      end;
    end;

    BMark := SouTbl.GetBookmark;
    SouTbl.DisableControls;
    SouTbl.First;
    While Not Soutbl.Eof Do Begin
      Tbl.Append;
      CopyRecord(SouTbl, Tbl, NotCopyFld);
      For Idx:=0 to Tbl.FieldCount-1 do begin
        if Tbl.Fields[Idx].DataType=ftBoolean then begin
          Tbl.Fields[Idx].AsBoolean:=False;
        end;
      end;
      if Tbl.FindField('UUID')<>nil then begin
        Tbl.Edit;
        Tbl.FieldByName('UUID').AsString:=GetUUID;
      end;
      if (NewDDH>'') and (Tbl.FindField('订单号')<>nil) then begin
        Tbl.Edit;
        Tbl.FieldByName('订单号').AsString := NewDDH;
        if TblName='生产传递单' then begin
          SCCTDValidDDH(Tbl,NewDDH);   //生产传递单获取订单号的相关数据
        end;
      end;
      if Tbl.State in [dsInsert,dsEdit] then Tbl.Post;
      SouTbl.Next;
    End;
    Tbl.First;
    While Not Tbl.Eof Do Begin
      Tbl.Edit;
      If Tbl.FindField(KeyFld) <> Nil Then Begin
        Tbl.FieldByName(KeyFld).AsString := KeyFldValue;
      End;
      For Idx:=1 to High(ClrFld) do begin
        if Tbl.FindField(ClrFld[Idx])<>nil then begin
          Tbl.FindField(ClrFld[Idx]).Clear;
        end;
      end;
      If Tbl.FindField('业务员编号') <> Nil Then
        Tbl.FieldByName('业务员编号').AsString := PuserId;
      If Tbl.FindField('业务员名称') <> Nil Then
        Tbl.FieldByName('业务员名称').AsString := PuserName;
      If Tbl.FindField('制单员名称') <> Nil Then
        Tbl.FieldByName('制单员名称').AsString := PuserName;
      If Tbl.FindField('制单员') <> Nil Then
        Tbl.FieldByName('制单员').AsString := PuserName;
      If Tbl.FindField('部门编号') <> Nil Then
        Tbl.FieldByName('部门编号').AsString := PbmBh;
      If Tbl.FindField('部门名称') <> Nil Then
        Tbl.FieldByName('部门名称').AsString := Pbmmc;
      If Tbl.FindField('录入日期') <> Nil Then
        Tbl.FieldByName('录入日期').AsDateTime := Date;
      If Tbl.FindField('日期') <> Nil Then
        Tbl.FieldByName('日期').AsDateTime := Date;
      If Tbl.FindField('签订时间') <> Nil Then
        Tbl.FieldByName('签订时间').AsDateTime := Date;
      If Tbl.FindField('报价日期') <> Nil Then
        Tbl.FieldByName('报价日期').AsDateTime := Date;
      If Tbl.FindField('提交') <> Nil Then
        Tbl.FieldByName('提交').AsBoolean := False;
      If Tbl.FindField('签审状态') <> Nil Then
        Tbl.FieldByName('签审状态').AsString := '';
      If Tbl.FindField('出货状态') <> Nil Then
        Tbl.FieldByName('出货状态').AsString := '';

      if TblName='面料计划明细' then begin
        DList.Clear;
        DList.Add('预计完成时间');
        DList.Add('计划用量');
        DList.Add('进仓数');
        DList.Add('实际完成时间');
        DList.Add('出仓数');
        DList.Add('余下库存');
        for Idx:=0 to DList.Count-1 do begin
          Fld:=DList.Strings[Idx];
          if Tbl.FindField(Fld)<>nil then begin
            If Tbl.FindField(Fld)<>Nil Then
             Tbl.FieldByName(Fld).Clear;
          end;
        end;
        DList.Clear;
      end;
      if TblName='生产传递单明细' then begin
        SampleData(Tbl,'流转码',GetCTDNextLZM13(''));    //生成新的流转码
      end;
      Tbl.Next;
    End;
    Tbl.First;
    If Tbl.FindField('日期') <> Nil Then begin
      Tbl.Edit;
      Tbl.FieldByName('日期').AsDateTime := Date;
      if Tbl.State in [dsInsert,dsEdit] then Tbl.Post;
    end;
    SaveDataSet(Tbl);
    If Soutbl.BookmarkValid(BMark) Then
      SouTbl.GotoBookmark(BMark);
    Tbl.Close;
    Tbl.Free;
    SouTbl.EnableControls;
    Result := True;
  Except
    SouTbl.EnableControls;
    Tbl.Free;
    Result := False;
    Abort;
  End;
End;

Function SaveDataSet(DataSet: TCustomADODataSet): Boolean; //保存数据至数据库
Begin
  Result := False;
  If Assigned(DataSet) And
    DataSet.Active Then Begin
    With DataSet Do Begin
      If State In [dsInsert, dsEdit] Then Post;
      Try
        Connection.BeginTrans;
        UpdateBatch();
        Connection.CommitTrans;
        Result := True;
      Except
        Connection.RollbackTrans;
        ShowMessage('错误:不能保存数据表' + DataSet.Name + '!' + #13 +
          '数据库错误如下：' + Connection.Errors.Item[0].Get_Description);
        Abort;
      End;
    End;
  End;
End;

Procedure LocateGsMc(VGsmc: String = ''); //定位公司名称
Begin
  With SvData.GsMc Do Begin
    If Active Then Close;
    vGsmc := Trim(vGsMc);
    SQL.Text := 'Select 中文名称 as 公司中文名称,英文名称 as 公司英文名称,* From 公司名称';
    SQL.Add('Where (中文名称=' + AddYH(VGsmc) + ')');
    SQL.Add(' Or (英文名称=' + AddYH(VGsMc) + ')');
    SQL.Add(' Or (简称=' + AddYH(VGsMc) + ')');
    SQL.Add(' Order By 默认 DESC ');
    Try
      Open;
      If RecordCount = 0 Then Begin
        If Active Then Close;
        SQL.Clear;
        SQL.Text := 'Select Top 1 中文名称 as 公司中文名称,英文名称 as 公司英文名称,* From 公司名称 Order By 默认 DESC ';
        try
          Open;
        except
          ShowADOCError;
        end;
      End;
    Except
      ShowADOCError;
    End;
  End;
End;

procedure LocateGSMC(SouSet:TDataSet);  //定位公司名称
var
  VGsmc,sFld:string;
  ttFLd:TStrings;
  Idx:Integer;
Begin
  VGsmc:='';
  if SouSet.Active=False then Exit;
  ttFLd:=TStringList.Create;
  try
    ttFLd.Add('公司抬头');
    ttFLd.Add('单位抬头');
    ttFLd.Add('本公司名称');
    ttFLd.Add('开票单位');
    for Idx := 0 to ttFLd.Count - 1 do begin
      sFld:=ttFld.Strings[Idx];
      if SouSet.FindField(sFld)<>nil then begin
        VGsmc:=Trim(SouSet.FieldByName(sFld).AsString);
        Break;
      end;
    end;
  finally
    ttFLd.Free;
  end;

  With SvData.GsMc Do Begin
    If Active Then Close;
    SQL.Text := 'Select 中文名称 as 公司中文名称,英文名称 as 公司英文名称,* From 公司名称';
    SQL.Add('Where (中文名称=' + AddYH(VGsmc) + ')');
    SQL.Add(' Or (英文名称=' + AddYH(VGsMc) + ')');
    SQL.Add(' Or (简称=' + AddYH(VGsMc) + ')');
    SQL.Add(' Order By 默认 DESC ');
    Try
      Open;
      If RecordCount = 0 Then Begin
        If Active Then Close;
        SQL.Clear;
        SQL.Text := 'Select Top 1 中文名称 as 公司中文名称,英文名称 as 公司英文名称,* From 公司名称 Order By 默认 DESC ';
        try
          Open;
        except
          ShowADOCError;
        end;
      End;
    Except
      ShowADOCError;
    End;
  End;
End;

Function CheckKhMount(KhBh: String; CKLx: Integer): Double; //检查客户是否超出放帐金额
Var
  Fzje, YsZk, JcJe: Double;
  Tbl: TAdoQuery;
  FzDays: Integer;
Begin
  Result := 0;
  KhBh := Trim(Khbh);
  If KhBh = '' Then
    Exit;
  Tbl := TAdoQuery.Create(Application);
  Tbl.Connection := SvData.AdoC;
  Tbl.LockType := ltBatchOptimistic;
  Tbl.SQL.Text := 'Select 客户编号,放帐金额,回款天数 From 客户表 Where 客户编号=''' + KhBh + '''';
  Try
    Tbl.Open;
    Fzje := Tbl.FieldByName('放帐金额').AsFloat;
    FzDays := Tbl.FieldByName('回款天数').AsInteger;
    Tbl.Close;
    If Fzje <= 0 Then Begin
      Tbl.Free;
      Exit;
    End;
  Except
    Tbl.Free;
    Exit;
  End;
  If Tbl.Active Then
    Tbl.Close;
  Tbl.SQL.Clear;
  Tbl.SQL.Add('Select b.客户编号,Sum(IsNULL(a.发票金额,0)-IsNULL(a.结汇金额,0)) As 应收款');
  Tbl.SQL.Add('From 统计资料 a Inner Join 信用证条款 b');
  Tbl.SQL.Add('On a.发票号=b.发票号');
  Tbl.SQL.Add('Where  b.客户编号=''' + KhBh + ''' And ');
  Tbl.SQL.Add('(b.发票号 In (Select 发票号 From 货运港口信息 Where 提单日期<=GetDate()+' + Inttostr(FzDays));
  Tbl.SQL.Add('And Not 提单日期 Is NULL ))');
  Tbl.SQL.Add('Group By b.客户编号');
  Try
    Tbl.Open;
    YsZk := Tbl.FieldByName('应收款').AsFloat; //应收帐款
    Tbl.Close;
  Except
    //  Copyto(Tbl.SQL.Text);
    Tbl.Free;
    Exit;
  End;

  If Tbl.Active Then
    Tbl.Close;
  Tbl.SQL.Clear;
  Tbl.SQL.Add('Select b.客户编号,Sum(IsNULL(a.发票金额,0)-IsNULL(a.结汇金额,0)) As 需检查金额');
  Tbl.SQL.Add('From 统计资料 a Inner Join 信用证条款 b');
  Tbl.SQL.Add('On a.发票号=b.发票号');
  Tbl.SQL.Add('Where  b.客户编号=''' + KhBh + ''' And ');
  Tbl.SQL.Add('(b.发票号 In (Select 发票号 From 货运港口信息 Where (提单日期>GetDate()+' + Inttostr(FzDays));
  Tbl.SQL.Add('Or  提单日期 Is NULL )))');
  Tbl.SQL.Add('Group By b.客户编号');
  Try
    Tbl.Open;
    JcJe := Tbl.FieldByName('需检查金额').AsFloat; //应收帐款
    Tbl.Close;
  Except
    //  Copyto(Tbl.SQL.Text);
    Tbl.Free;
    Exit;
  End;
  If Fzje <> 0 Then Begin
    Result := JCJe - YSZK - Fzje;
  End;
  Tbl.Free;

  {
  If CKLx=0 Then Begin
    If Tbl.Active Then Tbl.Close ;
    Tbl.CommandText := 'Select Sum(合计金额) As 合同金额 From Contract Where 客户编号='''+KhBh+''' Group By 客户编号';
    Try
      Tbl.Open ;
      Htje := Tbl.FieldByName('合同金额').AsFloat;
      Tbl.Close ;
      If Fzje<>0 Then Begin
        Result := Htje - Hlje - Fzje ;
      End;
    Except
      Tbl.Free ;
      Exit;
    End;
  End;
  If CKLx<>0 Then Begin
    If Tbl.Active Then Tbl.Close ;
    Tbl.CommandText := 'Select Sum(发票金额) As 发票金额 From 统计资料 Where 发票号 in (Select 发票号 From 信用证条款 Where 客户编号='''+Khbh+''')';
    Try
      Tbl.Open ;
      Dzje := Tbl.FieldByName('发票金额').AsFloat;
      Tbl.Close ;
      If Fzje<>0 Then Begin
        Result := Dzje - Hlje - Fzje ;
      End;
    Except
      Tbl.Free ;
      Exit;
    End;
  End;     }

End;

Procedure ZCopyTable(SourTbl, TargetTbl: TDataSet); //对两个表进行记录拷贝
Var
  SavePlace: TBookMark;
Begin
  If SourTbl.IsEmpty Then exit;
  SavePlace := SourTbl.GetBookmark;
  Try
    SourTbl.DisableControls;
    SourTbl.First;
    While Not SourTbl.Eof Do Begin
      TargetTbl.Append;
      CopyRecord(SourTbl, TarGetTbl, '序号,ID');
      TargetTbl.Post;
      SourTbl.Next;
    End;
  Finally
    SourTbl.EnableControls;
    SourTbl.GotoBookmark(SavePlace);
    SourTbl.FreeBookmark(SavePlace);
  End;
End;

Procedure DelMxData(FphNo: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Clear;
  Qry.SQL.Text := 'Delete From 明细数据一 Where 发票号=''' + FphNo + ''''; //''+CalcFpNO+'''';  --modified by zmj 2003-06-17
  Try
    Qry.ExecSQL;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure SetValueToLists(Const s_Connecter: TADOConnection; Const s_Table, s_Field, s_Condition: String; Const s_Items: TStrings); //设置列表框列表
Var
  S_Query: TAdoQuery;
  FName: String;
  p: integer;
  FldList: TStringList;
Begin
  FldList := TStringList.Create;
  S_Query := TAdoQuery.Create(Nil);
  Try
    SetStrtoList(S_Field, FldList);
    With S_Query Do Begin
      Connection := s_Connecter;
      Sql.Clear;
      Sql.Add('Select ' + s_field + ' From ' + s_Table);
      If s_Condition <> '' Then
        Sql.Add(' where ' + s_Condition);
      Open;
      For p := 0 To FldList.Count - 1 Do Begin
        FName := Trim(FldList.Strings[p]);
        If FindField(FName) <> Nil Then
          S_Items.Add(Trim(FieldByName(FName).AsString))
        Else
          S_Items.Add('');
      End;
      Close;
    End;
  Finally
    S_Query.Free;
    FldList.Free;
  End;
End;

Function GetFloatFld(DataSet: TdataSet; FldName: String): Double; //获取字段的数字值
Begin
  Result := 0;
  If Not DataSet.Active Then
    Exit;
  If DataSet.FindField(FldName) = Nil Then
    Exit;
  Result := DataSet.FieldByName(FldName).AsFloat;
End;

Procedure SaveGridViewToSv(Grid: TcxGridTableView; KeyFld: String);
Var
  Tbl: TAdoDataSet;
  AStream: TStream;
  Fld: TBlobField;
  OwnerName: String;
Begin
  //  If GetIniDef('配置','从服务器恢复表格','','是')<>'是' Then Begin
  Grid.SaveToIni(KeyFld);
  Exit;
  //  End;

  If Not IsAdmin Then Exit;

  KeyFld := Trim(KeyFld);
  If KeyFld = '' Then KeyFld := Grid.Name;
  OwnerName := '';
  If Assigned(Grid.Owner) Then Begin
    If Grid.Owner Is TForm Then
      OwnerName := (Grid.Owner As TForm).Caption + '.'
    Else
      OwnerName := Grid.Owner.Name + '.';
  End;
  KeyFld := OwnerName + KeyFld;

  Tbl := TAdoDataSet.Create(SvData);
  AStream := TMemoryStream.Create;

  Try
    Tbl.Connection := SvData.Adoc;
    Tbl.LockType := ltBatchOptimistic;
    Tbl.CommandText := 'Select * From 表格格式 Where 关键字=''' + KeyFld + '''';
    Tbl.Open;
    If Tbl.IsEmpty Then Tbl.Append;
    Grid.StoreToStream(AStream);
    Fld := TBLOBField(Tbl.FieldByName('表格格式'));
    Tbl.Edit;
    Tbl.FieldByName('关键字').AsString := KeyFld;
    Fld.Clear;
    Fld.LoadFromStream(AStream);
    Tbl.Post;
    Try
      SvData.ADOC.BeginTrans;
      Tbl.UpdateBatch;
      SvData.ADOC.CommitTrans;
      Tbl.Close;
    Except
      SvData.ADOC.RollbackTrans;
    End;
  Finally
    AStream.Free;
    Tbl.Free;
  End;
End;

Procedure RestoreGridViewFromSv(Grid: TcxGridTableView; KeyFld: String);
Var
  Tbl: TAdoDataSet;
  AStream: TStream;
  Fld: TBlobField;
  OwnerName: String;
Begin
  //  If GetIniDef('配置','从服务器恢复表格','','是')<>'是' Then Begin
  Grid.RestoreFromIni(KeyFld);
  Exit;
  //  End;

  KeyFld := Trim(KeyFld);
  If KeyFld = '' Then KeyFld := Grid.Name;
  OwnerName := '';
  If Assigned(Grid.Owner) Then Begin
    If Grid.Owner Is TForm Then
      OwnerName := (Grid.Owner As TForm).Caption + '.'
    Else
      OwnerName := Grid.Owner.Name + '.';
  End;
  KeyFld := OwnerName + KeyFld;

  Tbl := TAdoDataSet.Create(SvData);
  AStream := TMemoryStream.Create;
  Try
    Tbl.Connection := SvData.Adoc;
    Tbl.LockType := ltBatchOptimistic;
    Tbl.CommandText := 'Select * From 表格格式 Where 关键字=''' + KeyFld + '''';
    Tbl.Open;
    If Not Tbl.IsEmpty Then Begin
      Fld := TBLOBField(Tbl.FieldByName('表格格式'));
      Fld.SaveToStream(AStream);
      If AStream.Size > 0 Then Begin
        AStream.Position := 0;
        Grid.RestoreFromStream(AStream);
      End;
    End;
    Tbl.Close;
  Finally
    AStream.Free;
    Tbl.Free;
  End;
End;

Procedure TSvData.DataModuleCreate(Sender: TObject);
Var
  SConn,sLngNum,initcStr: String;
Begin
  try
    CoInitialize(nil);
    sLngNum:=GetINIDef('Set','LastLanguage','','2');
    LngNum:=StrToIntDef(sLngNum,1);
    LngFile:=ExtractFilePath(ParamStr(0))+'Language\Chn_Eng.sib';
    if DirectoryExists(ExtractFilePath(LngFile))=False then begin
      MkDir(ExtractFilePath(LngFile));
    end;
    if FileExists(LngFile)=False then begin
      LngFile:=ChangeFileExt(LngFile,'.sil');
    end;
    if FileExists(LngFile) then begin
  //    siDisp1.FileName := LngFile ;
  //    siDisp1.LoadAllFromFile(LngFile);
    end;
  //  if not (LngNum in [1..2]) then LngNum:=1;
  //  siDisp1.ActiveLanguage:=LngNum;
    SConn := Trim(InitConnectstring('',initcStr)); //返回初始化数据连接字符串
    If SConn = '' Then Begin
      SConn:=initcStr;
      If GetLinkConfig(SConn)=False Then Begin
        Bleep(bOk);
        Bleep(bOk);
        If ADoc.Connected Then ADoc.Close;
        ADoc.ConnectionString := SConn;
        ShowMessage('没有定义数据库连接属性,系统将不能正常运行!');
        Application.Terminate;  //通知终止
        Halt(999);     //强制终止
        Exit;
      End;
    End;

    DefaIPAdress := GetKey(SConn,'Data Source');  //获取IP地址
    DefaDataBase := GetKey(SConn,'Initial Catalog');  //获取数据库名称;

    SendChangeSvMsg(DefaIPAdress+'/'+DefaDataBase); //向Flash发送变更服务器通知
    
    If ADoc.Connected Then ADoc.Close;
    ADoc.ConnectionString := SConn;
    ChkkSQLPortisOK;  //检查SQL端口是否可用
  except on E: Exception do
    MessageError('错误(DataModuleCreate):'+e.Message);
  end;
End;

Function GetMaxXh(Tbl, Cond: String): String; //获取表的最大序号
Var
  Qry: TAdoQuery;
  rs: String;
Begin
  Cond := Trim(Cond);
  If (Cond <> '') And (Pos('WHERE ', UpperCase(Cond)) = 0) Then
    Cond := 'Where ' + Cond;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Max(序号) As MaxXh From ' + Tbl;
  If Cond <> '' Then
    Qry.SQL.Add(Cond);
  Try
    Qry.Open;
    Rs := Trim(Qry.FieldByName('MaxXH').AsString);
    If Rs = '' Then Rs := '000';
    Result := Rs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function GetMinValue(Tbl, Fld, Cond: String): String; //获取表中符合条件的最小值
Var
  Qry: TAdoQuery;
  rs: String;
Begin
  Cond := Trim(Cond);
  If (Cond <> '') And (Pos('WHERE ', UpperCase(Cond)) = 0) Then
    Cond := 'Where ' + Cond;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Min('+Fld+') As MinFld From ' + Tbl;
  If Cond <> '' Then
    Qry.SQL.Add(Cond);
  Try
    Qry.Open;
    Rs := Trim(Qry.FieldByName('MinFld').AsString);
    Result := Rs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;


Function GetMaxValue(Tbl, Fld, Cond: String): String; //获取表中符合条件的最大值
Var
  Qry: TAdoQuery;
  rs: String;
Begin
  Cond := Trim(Cond);
  If (Cond <> '') And (Pos('WHERE ', UpperCase(Cond)) = 0) Then
    Cond := 'Where ' + Cond;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Max('+Fld+') As MaxFld From ' + Tbl;
  If Cond <> '' Then
    Qry.SQL.Add(Cond);
  Try
    Qry.Open;
    case Qry.FieldByName('MaxFld').DataType of
      ftDateTime,ftDate: Rs:=FormatDateTime('yyyy-mm-dd',Qry.FieldByName('MaxFld').AsDateTime);
      else Rs := Trim(Qry.FieldByName('MaxFld').AsString);
    end;
    Result := Rs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;


function GetFirstValue(Tbl, Fld, Cond,sOrder: String): String; //获取表的符合条件的第一个值
Var
  Qry: TAdoQuery;
  rs: String;
Begin
  Cond := Trim(Cond);
  If (Cond <> '') And (Pos('WHERE ', UpperCase(Cond)) = 0) Then
    Cond := 'Where ' + Cond;
  if sOrder<>'' then begin
    sOrder:=TrimLeft(sOrder);
    if SameText('Order ', Copy(sOrder,1,6))=False then begin
      sOrder:='ORDER BY '+sOrder;
    end;
  end;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := Format('SELECT TOP 1 %s FROM %s ',[Fld,Tbl]);
  If Cond <> '' Then Qry.SQL.Add(Cond);
  if sOrder<>'' then Qry.SQL.Add(sOrder);

  Try
    Qry.Open;
    Rs := Trim(Qry.FieldByName(Fld).AsString);
    Result := Rs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;


Procedure SampleData(Dset: TDataSet; Fld, FromFld1, FromFld2: String; DeciWid: Integer = 0; Opt: String = '*'); Overload; //比较数据是否相同,如果不同,修改
Var
  v0, vv, v1, v2: Double;
  gs: String;
  i: Integer;
Begin
  If Opt = '' Then Opt := '*';
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Or
      (FindField(FromFld1) = Nil) Or
      (FindField(FromFld2) = Nil) Then exit;
    v0 := StrToFloatDef(FieldByName(Fld).AsString,0);
    v1 := StrToFloatDef(FieldByName(FromFld1).AsString,0);
    v2 := StrToFloatDef(FieldByName(FromFld2).AsString,0);
    vv := 0;
    If Opt = '+' Then Begin
      vv := v1 + v2;
    End;
    If Opt = '-' Then Begin
      vv := v1 - v2;
    End;
    If Opt = '*' Then Begin
      vv := v1 * v2;
    End;
    If Opt = '/' Then Begin
      If v2 <> 0 Then
        vv := v1 / v2
      Else
        vv := 0;
    End;

    If DeciWid > 0 Then Begin
      gs := '';
      For i := 1 To DeciWid Do
        gs := gs + '0';
      gs := '0.' + gs;
      vv := StrToFloat(FormatFloat(gs, vv));
    End;
    If v0 <> vv Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsFloat := vv;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld, Value: String); Overload; //比较数据是否相同,如果不同,修改
Var
  s: String;
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    s := Trim(FieldByName(Fld).AsString);
    If s <> Trim(Value) Then Begin
      Edit;
      case FieldByName(Fld).DataType of
        ftString,ftFixedChar,ftWideString: FieldByName(Fld).AsString := LeftStr(Value,FieldByName(Fld).Size);
        ftFloat, ftCurrency, ftBCD: FieldByName(Fld).AsFloat:=StrToFloatDef(Value,0);
        ftSmallint,ftInteger,ftWord: FieldByName(Fld).AsInteger:=StrToIntDef(Value,0);
        ftDate,ftTime,ftDateTime: FieldByName(Fld).AsDateTime:=StrToDateDef(Value,Date);
        else begin
          try
            FieldByName(Fld).AsString := Value;
          except on E: Exception do
            MessageError(Format('"%s:%s",错误:%s',[Fld,Value,E.Message]));
          end;
        end;
      end;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld: String; Value: TDateTime; IsDate: Boolean); Overload; //比较数据是否相同,如果不同,修改
Var
  sOld,sNew:string;
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    sOld:='';
    if FieldByName(Fld).IsNull=False then begin
      sOld:=FormatDateTime('yyyymmdd',FieldByName(Fld).AsDateTime);
    end;
    sNew:=FormatDateTime('yyyymmdd',Value);
    if sNew<>sOld then begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsDateTime := Value;
    end;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld: String; Value: Boolean); Overload; //比较数据是否相同,如果不同,修改
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    If FieldByName(Fld).AsBoolean <> Value Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsBoolean := Value;
    End;
  End;
End;

Procedure SampleData(Dset: TDataSet; Fld: String; Value: Double; DeciWid: Integer = -1); Overload; //比较数据是否相同,如果不同,修改
Var
  vv: Double;
  gs: String;
  i: Integer;
Begin
  With DSet Do Begin
    If Not Active Then Exit;
    If (FindField(Fld) = Nil) Then Exit;
    vv := StrToFloatDef(FieldByName(Fld).AsString,0);
    If DeciWid > -1 Then Begin
      gs := '';
      For i := 1 To DeciWid Do
        gs := gs + '0';
      gs := '0.' + gs;
      Value := StrToFloat(FormatFloat(gs, Value));
    End;
    If vv <> Value Then Begin
      if not (State in [dsInsert,dsEdit]) then Edit;
      FieldByName(Fld).AsFloat := Value;
    End;
  End;
End;

Procedure SampleData(WSet: TDataSet; WFld: String; RSet: TDataSet; RFld: String = ''); Overload; //比较数据是否相同,如果不同,修改
Var
  RField, WField: TField;
  sRQ:string;
Begin
  If Trim(RFld) = '' Then RFLd := WFld;
  If Not (Assigned(Wset) And Wset.Active And
    Assigned(RSet) And RSet.Active) Then Exit;
  RField := RSet.FindField(RFld);
  WField := Wset.FindField(WFld);
  If RField = Nil Then Exit;
  If WField = Nil Then Exit;

  If (WField <> Nil) And (WField.FieldKind = fkData) And
    (WField.DataType <> ftGuid) And (UpperCase(WField.FieldName) <> 'ID')
    And (WField.DataType <> ftAutoInc) And Not WField.ReadOnly Then Begin
      if RField.DataType=ftDateTime then begin
        if not (Wset.State in [dsInsert,dsEdit]) then WSet.Edit;
        WField.Assign(RField);
      end else
      if RField.DataType=ftWideString then begin
        if not (Wset.State in [dsInsert,dsEdit]) then WSet.Edit;
        WField.AsWideString:=RField.AsWideString;
      end else
      If (RField.DataType = ftString) Or
        (RField.DataType <> WField.DataType) Then Begin
        if not (Wset.State in [dsInsert,dsEdit]) then WSet.Edit;
        if WField.DataType=ftDateTime then begin
          sRQ:=Trim(RField.AsString);
          sRQ:=StringReplace(sRQ,'/',DateSeparator,[rfReplaceAll]);
          sRQ:=StringReplace(sRQ,'\',DateSeparator,[rfReplaceAll]);
          sRQ:=StringReplace(sRQ,'-',DateSeparator,[rfReplaceAll]);
          WField.AsString := sRQ;
        end else begin
          WField.AsString := Trim(RField.AsString);
        end;
      End
      Else Begin
        if not (Wset.State in [dsInsert,dsEdit]) then WSet.Edit;
        WField.Assign(RField);
      End;
  End;
End;

procedure SaveOprDaily(Sender:TObject;MainTbl,OpenNo:string);  OverLoad;   //保存操作记录
var
  OptStr,sOpr: String;
  Pat:Integer;
begin
  if Sender is TButton then begin
    sOpr := (Sender as TButton).Caption;
    Pat := Pos('(',sOpr);
    if Pat>0 then sOpr := Copy(sOpr,1,Pat-1);
    sOpr := Trim(sOpr);
  end else begin
    if Sender is TControl then begin
      sOpr := (Sender as TControl).Name;
    end else begin
      if Assigned(Sender) then begin
        sOpr := Sender.ClassName;
      end else begin
        sOpr := '';
      end;
    end;
  end;
  OptStr := Format('单据:%s,编号:%s,操作:%s。',[MainTbl,OpenNo,sOpr]);
  SaveDaily(OptStr,MainTbl,'',OpenNo);
end;

procedure SaveOprDaily(OprType,MainTbl,OpenNo:string); OverLoad;  //保存操作记录
var
  OptStr: String;
begin
  OptStr := Format('操作:%s,单据:%s,编号:%s。',[OprType,MainTbl,OpenNo]);
  SaveDaily(OptStr,MainTbl,'',OpenNo);
end;

Procedure SaveDaily(OptStr: String; LinkTbl: String = ''; LinkFld: String = ''; LinkValue: String = ''); //保存操作日志
Var
  Qry: TAdoQuery;
  Values: String;

  Function AddYH(AddStr: String): String; //增加引号
  Begin
    Result := '''' + addStr + '''';
  End;
Begin
  If Trim(OptStr) = '' Then Exit;
  Values := AddYh(OptStr) + ',' + AddYH(LinkTbl) + ',' + AddYH(LinkValue);
  Values := Values + ',GetDate(),' + AddYH(PuserName) + ',Host_Name()';
  Values := '(' + Values + ')';
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Insert Into 操作日志';
    Qry.SQL.Add('  (操作,表,号码,日期,操作员,计算机)');
    Qry.SQL.Add('   Values ');
    Qry.SQL.Add(Values);
    Try
      Qry.ExecSQL;
    Except
      Copyto(Qry.SQL.Text);
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure SavePrnDaily(LinkTbl: String; LinkFld: String; LinkValue: String); //保存打印操作标志
Var
  Qry: TAdoQuery;
Begin
  If (Trim(LinkTbL) = '') Or (Trim(LinkFld) = '') Or (Trim(LinkValue) = '') Then
    Exit;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Update ' + LinkTbl;
    Qry.SQL.Add(' Set 打印=1');
    Qry.SQL.Add(' Where ' + LinkFld + '=''' + LinkValue + '''');
    Try
      Qry.ExecSQL;
    Except
      Copyto(Qry.SQL.Text);
    End;
  Finally
    Qry.Free;
  End;
End;


function TblExist(ChkTbl:string):Boolean;  //判断表是否存在
var
  Qry:TADOQuery;
begin
  Result:=False;
  Qry:=TADOQuery.Create(Application);
  try

    Qry.Connection:=SvData.ADOC;
    Qry.SQL.Text:='Select id from dbo.sysobjects where name='''+ChkTbl+'''';
    try
      Qry.Open;
      Result:= Qry.RecordCount>0;
      Qry.Close;
    except

    end;
  finally
    Qry.Free;
  end;
end;

function TblxType(ChkTbl:string):string;  //返回表的类型，U：用户表 V：视图 P:存储过程
var
  Qry:TADOQuery;
  xType:string;
begin
  Result:='';
  Qry:=TADOQuery.Create(Application);
  try

    Qry.Connection:=SvData.ADOC;
    Qry.SQL.Text:='Select xtype from dbo.sysobjects where name='''+ChkTbl+'''';
    try
      Qry.Open;
      xType:=Qry.FieldByName('xtype').AsString;
      xType:=UpperCase(Trim(xType));
      Result:=xType;
      Qry.Close;
    except

    end;
  finally
    Qry.Free;
  end;
end;

function TblExistFld(ChkTbl,ChkFld:string):Boolean;  //判断表是否有字段 ChkFld
var
  Qry:TADOQuery;
begin
  Result:=False;
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Add('SELECT TABLE_NAME,COLUMN_NAME ');
  Qry.SQL.Add(' FROM INFORMATION_SCHEMA.COLUMNS ');
  Qry.SQL.Add(' WHERE TABLE_NAME = '+addYH(ChkTbl));
  Qry.SQL.Add('  AND COLUMN_NAME = '+addYH(ChkFld));
  try
    try
      Qry.Open;
      Result:=Qry.RecordCount>0;
      Qry.Close;
    except

    end;
  finally
    Qry.Free;
  end;
end;

Function GetHasPrint(Tbl, Fld, Value: String): Boolean; //判断是否是管理员并且该单据是否已被打印
Var
  Qry: TAdoQuery;
Begin
  Result := False;
  If (Trim(TbL) = '') Or (Trim(Fld) = '') Or (Trim(Value) = '') Then
    Exit;
  If IsAdmin Then Exit; //如果是系统管理员,允许,返回FALSE
  if TblExistFld(Tbl,Fld)=False then Exit;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select 打印 From ' + Tbl;
    Qry.SQL.Add(' Where ' + Fld + '=''' + Value + '''');
    Try
      Qry.Open;
      Result := Qry.FieldByName('打印').AsBoolean;
      Qry.Close;
    Except
      Copyto(Qry.SQL.Text);
    End;
  Finally
    Qry.Free;
  End;
End;

Function GetDefaGsInfo(RevFld: String = '英文名称'): String; //返回默认的公司信息
Var
  Qry: TADOQuery;
Begin
  If Trim(RevFld) = '' Then RevFld := '英文名称';
  Qry := TADOQuery.Create(Application);
  Try
    With Qry Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Select top 1 '+RevFld+' From 公司名称 Where isNULL(默认,0)=1 ';
      SQL.Add(' union all ');
      SQL.Add(' Select top 1 '+RevFld+' From 公司名称');
      Open;
      First;
      If FindField(RevFld) <> Nil Then Begin
        Result := Trim(FieldByName(RevFld).AsString);
      End
      Else Begin
        Result := '不存在字段[' + RevFld + ']';
      End;
      Close;
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure AddPrnTask(KeyId: Integer; Nos: String); Overload; //添加打印任务
Var
  KeyName: String;
Begin
  Case KeyId Of
    0: KeyName := '外销合同';
    1: KeyName := '购销合同';
    2: KeyName := '单证数据';
    Else Begin
        ShowMessage('未知的KeyID[' + Inttostr(KeyID) + '],请检查程序的代码!');
        Exit;
      End;
  End;
  AddPrnTask(KeyName, Nos); //添加打印任务
End;

Procedure AddPrnTask(KeyName, Nos: String); Overload; //添加打印任务
Var
  Qry0,Qry: TAdoQuery;
  List: TStrings;
  No, Values: String;
  Idx: Integer;
Begin
  Nos:=StringReplace(Nos,';',',',[rfReplaceAll]);
  List := TStringList.Create;
  Qry := TAdoQuery.Create(Application);
  Qry0 := TAdoQuery.Create(Application);
  Try
    if (LeftStr(Nos,1)<>'(') and (RightStr(Nos,1)<>')') then begin
      SetStrtoList(Nos, List,',');
    end else begin
      List.Add(Nos);
    end;
    Qry.Connection := SvData.ADOC;
    Qry0.Connection := SvData.ADOC;
    Qry0.SQL.Text := 'Delete From 打印任务';
    Qry0.SQL.Add('Where 机器名=HOST_NAME()');
    Qry0.SQL.Add('  and 主键名='+addYH(KeyName)+';');
    Qry0.SQL.Add('');

    if List.Count=0 then List.Add('');
    
    For Idx := 0 To List.Count - 1 Do Begin
      No := List.Strings[Idx];
      Qry.SQL.Add('Insert Into 打印任务');
      Qry.SQL.Add(' (机器名,主键名,号码,用户,时间)');
      Values := '';
      Values := Values + 'HOST_NAME(),';
      Values := Values + '''' + KeyName + ''',';
      Values := Values + '''' + NO + ''',';
      Values := Values + '''' + PUserName + ''',';
      Values := Values + 'GetDate()';
      Values := 'VALUES (' + Values + ');';
      Qry.SQL.Add(Values);
      Qry.SQL.Add('');
    End;

    Try
      Qry0.ExecSQL;
      Idx := Qry.ExecSQL;
      if Idx=0 then begin
        ShowMessage('添加打印任务失败!')
      end;
    Except
      Copyto(Qry.SQL.Text);
      ShowADOCError('错误:不能添加打印任务,不能打印!');
    End;
  Finally
    List.Free;
    Qry.Free;
    Qry0.Free;
  End;
End;

Function GetRptList(KeyName: String; DefaList: String; isCaption: Boolean = True; IsReSet: Boolean = False): String; //返回要打印的报表列表
Var
  Qry: TAdoQuery;
  List: TStrings;
  Rs, s, vs,rptDir,sFile: String;
  Idx: Integer;
Begin
  Result := '';
  If Trim(KeyName) = '' Then Begin
    ShowMessage('请输入获取报表列表的关键字!');
    Exit;
  End;
  rptDir := ExtractFilePath(ParamStr(0))+'Report\';
  List := TStringList.Create;
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select * From 打印报表列表';
    Qry.SQL.Add('Where 主键名=''' + KeyName + '''');
    Qry.Open;
    If (Qry.RecordCount = 0) And (Trim(DefaList) <> '') Then Begin
      Qry.Append;
      Qry.FieldByName('主键名').AsString := KeyName;
      Qry.FieldByName('报表列表').AsString := DefaList;
    End;
    If IsReSet And (Trim(DefaList) <> '') Then Begin //重置
      SampleData(Qry, '报表列表', DefaList);
    End;
    If Qry.State In [dsInsert, dsEdit] Then Qry.Post;
    Rs := Trim(Qry.FieldByName('报表列表').AsString);
    Qry.Close;
    SetStrtoList(Rs, List);
    Rs := '';
    For Idx := 0 To List.Count - 1 Do Begin
      s := Trim(List.Strings[Idx]);
      If isCaption Then Begin
        If Pos('.', s) > 0 Then Begin
          Delete(s, Pos('.', s), Length(s));
        End;
      End
      Else Begin
        vs := UpperCase(s);
        If Pos('.RMF', vs) = 0 Then Begin
          s := s + '.RMF';
        End;
        sFile := rptDir+s;
        if (FileExists(sFile)=False) and (Pos('-',s)>0) then begin    //主要针对"采购加工合同-坯布.rmf",这种类型的报表文件
          vs := Copy(s,1,Pos('-',s)-1);
          vs := vs+'.RMF';
          sFile :=rptDir+s;
          if FileExists(sFile)=True then begin
            s := vs;
          end;
        end;
      End;
      If rs <> '' Then Rs := rs + ';';
      Rs := rs + s;
    End;
    Result := Rs;
  Finally
    List.Free;
    Qry.Free;
  End;

End;

Procedure ShowADOCError(InfoText:string=''); //显示ADOC的错误
Begin
  If Assigned(SvData) = False Then Exit;
  If SvData.ADOC.Errors.Count > 0 Then Begin
    if InfoText<>'' then InfoText:=InfoText+':';
    MessageError(InfoText+SvData.ADOC.Errors.Item[0].Description);
  End;
End;

Procedure ShowADOCError(AdoQry:TADOQuery;E: Exception);  //显示ADOC的错误
begin
  CopyTo(AdoQry.SQL.Text);
  MessageError('错误:'+E.Message+#13+AdoQry.SQL.Text);
end;

Function GetADOCError: String; //获取ADOC的错误
Begin
  Result := '';
  If Assigned(SvData) = False Then Exit;
  If SvData.ADOC.Errors.Count > 0 Then Begin
    Result := SvData.ADOC.Errors.Item[0].Description;
  End;
End;

Function IsBjdInfoMan: Boolean; //报价单提示信息人员
Begin
  Result := False;
  If Pos('A', PJob) > 0 Then Begin
    Result := True; //系统管理员
  End;
  If Pos('B', PJob) > 0 Then Begin
    If Get_Prop('[' + JobMc[1] + ']需报价提醒', '是') = '是' Then
      Result := True; //总经理
  End;
  If Pos('C', PJob) > 0 Then Begin
    If Get_Prop('[' + JobMc[2] + ']需报价提醒', '否') = '是' Then
      Result := True; //部门经理
  End;
  If Pos('D', PJob) > 0 Then Begin
    If Get_Prop('[' + JobMc[3] + ']需报价提醒', '否') = '是' Then
      Result := True; //业务员
  End;
  If Pos('H', PJob) > 0 Then Begin
    If Get_Prop('[' + JobMc[3] + ']需报价提醒', '否') = '是' Then
      Result := True; //采购员
  End;
End;

Function GetDefaGsmc(IsCn: Boolean = False;rsFld:string=''): String; //获取默认的公司名称
var
  vFld:string;
Begin
  if IsCn then vFld:='中文名称'
  else vFld:='英文名称';
  if Trim(rsFld)<>'' then vFld:=rsFld;

  With TADOQuery.Create(Application) Do Begin
    Try
      Connection := SvData.ADOC;
      SQL.Text := 'Select 中文名称 as 公司中文名称,英文名称 as 公司英文名称,* From 公司名称';
      SQL.Add('Where ISNULL(默认,0)=1');
      Open;
      Result := Trim(FieldByName(vFld).AsString);
      If RecordCount = 0 Then Begin
        Close;
        SQL.Clear;
        SQL.Text := 'Select Top 1 中文名称 as 公司中文名称,英文名称 as 公司英文名称,* From  公司名称 Order By 默认 DESC ';
        Open;
        Result := Trim(FieldByName(vFld).AsString);
        Close;
      End;
    Finally
      Free;
    End;
  End;
End;

Procedure PostDataSet(aDataSet1: TDataSet; aDataSet2: TDataSet = Nil; aDataSet3: TDataSet = Nil); //将数据表转换至POST状态
Begin
  If Assigned(aDataSet1) Then Begin
    If aDataSet1.State In [dsInsert, dsEdit] Then aDataSet1.Post;
  End;
  If Assigned(aDataSet2) Then Begin
    If aDataSet2.State In [dsInsert, dsEdit] Then aDataSet2.Post;
  End;
  If Assigned(aDataSet3) Then Begin
    If aDataSet3.State In [dsInsert, dsEdit] Then aDataSet3.Post;
  End;
End;

Procedure BleepSound(Times: Integer = 1; BleepType: TBleepType = bOK); //播放声音
Var
  idx: Integer;
Begin
  If Times < 1 Then Times := 1;
  For idx := 1 To Times Do
    Bleep(BleepType);
End;

Function CheckHasQs(HtNo: String; HtTyp: String = '外销合同'): Boolean; //检查合同是否已经审批
Var
  Qry: TADOQuery;
  Tbl, Fld: String;
Begin
  Result := False;
  If Trim(HtTyp) = '' Then HtTyp := '外销合同';
  If HtTyp = '外销合同' Then
    Tbl := '外销合同'
  Else
    If HtTyp = '采购合同' Then
    Tbl := '购销合同'
  Else
    If HtTyp = '购销合同' Then
    Tbl := '购销合同'
  Else Begin
    ShowMessage('传递的参数不正确,应该传递[外销合同]或[购销合同]');
    exit;
  End;
  If Tbl = '外销合同' Then
    Fld := '合同号'
  Else
    If Tbl = '购销合同' Then
    Fld := '合同编号'
  Else
    Exit;
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select 签审状态 ';
  Qry.SQL.Add('From ' + Tbl);
  Qry.SQL.Add('Where ' + Fld + '=' + AddYH(HtNo));
  Try
    Qry.Open;
    Result := DataHasSigned(Qry);
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function GetUSDHL(WbMc: String = 'USD'): Double; //获取外币的汇率
Var
  Qry: TADOQuery;
  Hl: Double;
Begin
  If Trim(WbMc) = '' Then WBMC := 'USD';
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select 简写,汇率 From F_外币汇率表';
  Qry.SQL.Add('Where UPPER(简写)=' + ADDYH(UpperCase(WbMc)));
  Try
    Qry.Open;
    Hl := Qry.FieldByName('汇率').AsFloat;
    If Hl = 0 Then Hl := 8.26;
    Result := Hl;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function VariantAsNumber(Value: Variant): Double; //将变量转换为数字
Var
  ss: String;
Begin
  If VarType(Value) In [varNULL, varEmpty] Then
    ss := ''
  Else
    ss := VarAsType(Value, varString);
  ss := Trim(ss);
  If ss = '' Then ss := '0';
  If IsNumber(ss) = False Then ss := '0';
  Result := StrToFloatDef(ss, 0);
End;

Function VariantAsString(Value: Variant): String; //将变量转换为字符串
Var
  ss: String;
Begin
  If VarType(Value) In [varNULL, varEmpty] Then
    ss := ''
  Else
    ss := VarAsType(Value, varString);
  ss := Trim(ss);
  Result := ss;
End;

Function VariantAsBoolean(Value: Variant): Boolean; //将变量转换为Boolean
Var
  sBool: Boolean;
Begin
  If VarType(Value) In [varNULL, varEmpty] Then
    sBool := False
  Else
    sBool := VarAsType(Value, varBoolean);
  Result := sBool;
End;

Function GetRecCount(Tbl, Fld, Cond: String): Integer;
Var
  Qry: TADOQuery;
Begin
  If Trim(Fld) = '' Then Fld := '*';
  if Trim(Cond)<>'' then begin
    if SameText('where ',Copy(Trim(Cond),1,6))=False then begin
      Cond := 'where '+Cond;
    end;
  end;
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Count(' + Fld + ') as 统计数 From ' + Tbl;
  Qry.SQL.Add(Cond);
  Try
    Try
      Qry.Open;
    Except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    End;
    Result := Qry.FieldByName('统计数').AsInteger;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function GetDDZXRecCount(Tbl, Fld, Cond: String): Integer;
Var
  Qry: TADOQuery;
  rs:Integer;
Begin
  If Trim(Fld) = '' Then Fld := '*';
  if Trim(Cond)<>'' then begin
    if SameText('where ',Copy(Trim(Cond),1,6))=False then begin
      Cond := 'where '+Cond;
    end;
  end;
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Count(' + Fld + ') as 统计数 From 订单执行情况' ;
  Qry.SQL.Add(Cond);
  Qry.SQL.Add('union all');
  Qry.SQL.Add('Select Count(' + Fld + ') as 统计数 From 订单执行情况已完毕');
  Qry.SQL.Add(Cond);
  Try
    rs:=0;
    Try
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        rs := rs + Qry.FieldByName('统计数').AsInteger;
        Qry.Next;
      end;
    Except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    End;
    Result := rs;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;


Function GetServerDate: TDateTime; //获取服务器时间
Var
  Qry: TADOQuery;
Begin
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select GetDate() as 当前时间';
  Try
    Qry.Open;
    Result := Qry.Fields[0].AsDateTime;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function ChkYearRegist: integer; //检查年分的注册数据
Var
  svDate: TDateTime;
  SYear, sDate, sLock: String;
  RegCompany, RegCode, ssCode, vCode: String; //注册单位
  Qry: TADOQuery;
  aInc, aWord, Idx: Integer;
Begin
  Result := -1;
  svDate := GetServerDate; //获取服务器时间
  SYear := IntToStr(YearOf(svDate));

  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From master.dbo.Register';
  Qry.SQL.Add('Where 软件=' + addYH(GetAppMainKey));
  Try
    Qry.Open;
    sLock := Trim(Qry.FieldByName('类型').AsString);
    RegCompany := Trim(Qry.FieldByName('注册单位').AsString);
    If RegCompany = '' Then RegCompany := DefaultCompany; //默认的公司名称
    RegCode := Trim(Qry.FieldByName('注册码').AsString);
    If RegCode <> '' Then RegCode := DeCode(RegCode);
    RegCode := RegCode + Repl('A', 100);
    ssCode := OnlyRegCode(RegCompany);
    vCode := Copy(RegCode, 1, Length(ssCode));
    RegistOK := (ssCode = vCode); //是否有成功的注册码
    Delete(RegCode, 1, Length(ssCode));
    vCode := RegCode;
    aInc := StrToIntDef(vCode[1], 0);
    Delete(vCode, 1, 1);
    RegCode := vCode; //此时应是一串大写字母
    vCode := '';
    For Idx := 1 To Length(RegCode) Do Begin
      aWord := Word(RegCode[Idx]) - 17 - 48; //从大写字母转换为数字
      vCode := vCode + inttostr(aWord);
    End; //最后转换的结如: 20071231
    sDate := '';
    For Idx := 1 To Length(vCode) Do Begin
      aWord := StrToIntDef(vCode[Idx], 0) + 10;
      aWord := aWord - aInc;
      If aWord >= 10 Then aWord := aWord - 10;
      sDate := sDate + Trim(inttostr(aWord));
    End;
    sDate := Copy(sDate, 1, 8); //只允许8位数字
    RegValidDay := sDate;
    If sDate > FormatDateTime('yyyymmdd', svDate) Then Begin
      Result := 1;
    End
    Else
      If sDate = FormatDateTime('yyyymmdd', svDate) Then Begin
      Result := 0;
    End;
    If (RegistOK = False) Or (Result = -1) Then Begin
      If Qry.Active Then Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.Text := 'UPDate master.dbo.Register';
      Qry.SQL.Add('Set 类型=''锁定''');
      Qry.SQL.Add('Where 软件=' + addYH(GetAppMainKey));
      Qry.ExecSQL;
    End;
    If sLock = '锁定' Then Begin
      RegistOK := False;
      Result := -1;
    End;
    If Qry.Active Then Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function SaveRegCode(Company: String; aregCode: String): Boolean; //保存软件注册码
Var
  Qry: TADOQuery;
Begin
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From master.dbo.Register';
  Qry.SQL.Add('Where 软件=' + addYH(GetAppMainKey));
  Try
    Try
      Qry.Open;
      If Qry.RecordCount = 0 Then
        Qry.Append;
      Qry.Edit;
      Qry.FieldByName('软件').AsString := GetAppMainKey;
      Qry.FieldByName('注册单位').AsString := Company;
      Qry.FieldByName('注册码').AsString := EnCode(aregCode);
      Qry.FieldByName('类型').AsString := FormatDateTime('yyyymmdd', Date);
      If Qry.State In [dsInsert, dsEdit] Then Qry.Post;
      Qry.Close;
      Result := True;
    Except
      Result := False;
    End;
  Finally
    Qry.Free;
  End;
End;

Function CreateRegCode(Company: String; vEndDate: TDateTime): String;
Var
  sCode, sTime, vCode: String;
  aInc, Idx, aWord: Integer;
Begin
  sCode := OnlyRegCode(Company);
  sTime := FormatDateTime('yyyymmdd', vEndDate);
  Randomize;
  aInc := Trunc(Random(9));
  vCode := '';
  For Idx := 1 To Length(sTime) Do Begin
    aWord := StrToIntDef(sTime[Idx], 0) + aInc;
    If aWord >= 10 Then aWord := aWord - 10;
    vCode := vCode + Char(aWord + 48 + 17);
  End;
  vCode := Trim(IntToStr(aInc)) + vCode;
  Result := sCode + vCode;
End;

Function ChkValidWxhtNo(Var ChkNo: String): Boolean; //检查外销合同号的格式有效性
Var
  isOK: Boolean;
  Idx: Integer;
  Chkss, Fmt, Gs, ss: String;
Begin //外销合同号格式必须是07HG000格式
  Result := False;
  If ChkNo <> UpperCase(ChkNo) Then ChkNo := UpperCase(ChkNo);
  Fmt := '00HG000';
  Chkss := Trim(Copy(ChkNo, 1, Length(Fmt)));
  If Length(Chkss) < Length(Fmt) Then Begin
    ShowMessage('合同号长度必须有' + Inttostr(Length(Fmt)) + '位号码');
    Exit; //格式无效
  End;
  isOK := True;
  For Idx := 1 To Length(Fmt) Do Begin
    Gs := Fmt[Idx];
    ss := Chkss[Idx];
    If Gs = '0' Then Begin
      If Not (StrToIntDef(ss, -1) In [0..9]) Then Begin
        isOK := False;
        ShowMessage('合同号第' + Inttostr(IDX) + '位必须是数字');
        Break;
      End;
    End
    Else Begin
      If (Gs <> ss) Then Begin
        ShowMessage('合同号第' + Inttostr(IDX) + '位必须是' + GS);
        isOK := False;
        Break;
      End;
    End;
  End;
  If Length(ChkNo) > Length(Fmt) Then Begin
    ss := ChkNo[Length(Fmt) + 1];
    If StrToIntDef(ss, -1) In [0..9] Then Begin
      ShowMessage('合同号第' + Inttostr(Length(Fmt) + 1) + '位不能为数字.');
      isOK := False;
    End;
  End;
  Result := isOK;
End;

Function ChkValidNxhtNo(Var ChkNo: String): Boolean; //检查采购合同号的格式有效性
Var
  isOK: Boolean;
  Idx: Integer;
  Chkss, Fmt, Gs, ss: String;
Begin //采购合同号格式必须是07GH0000格式
  Result := False;
  If ChkNo <> UpperCase(ChkNo) Then ChkNo := UpperCase(ChkNo);
  Fmt := '00GH0000';
  Chkss := Trim(Copy(ChkNo, 1, Length(Fmt)));
  If Length(Chkss) < Length(Fmt) Then Begin
    ShowMessage('合同号长度必须有' + Inttostr(Length(Fmt)) + '位号码');
    Exit; //格式无效
  End;
  isOK := True;
  For Idx := 1 To Length(Fmt) Do Begin
    Gs := Fmt[Idx];
    ss := Chkss[Idx];
    If Gs = '0' Then Begin
      If Not (StrToIntDef(ss, -1) In [0..9]) Then Begin
        isOK := False;
        ShowMessage('合同号第' + Inttostr(IDX) + '位必须是数字');
        Break;
      End;
    End
    Else Begin
      If (Gs <> ss) Then Begin
        ShowMessage('合同号第' + Inttostr(IDX) + '位必须是' + GS);
        isOK := False;
        Break;
      End;
    End;
  End;
  If Length(ChkNo) > Length(Fmt) Then Begin
    ss := ChkNo[Length(Fmt) + 1];
    If StrToIntDef(ss, -1) In [0..9] Then Begin
      ShowMessage('合同号第' + Inttostr(Length(Fmt) + 1) + '位不能为数字.');
      isOK := False;
    End;
  End;
  Result := isOK;
End;

Procedure ReOpenLinkTbl(LinkTbl: TDataSet = Nil; LinkFld: String = ''; LinkValue: String = ''); //打开连接数据库并且重新定位
Var
  OldCur: TCursor;
  oldScroll:TDataSetNotifyEvent;
Begin
  If Assigned(LinkTbl) And LinkTbl.Active Then Begin
    OldCur := Screen.Cursor;
    Screen.Cursor := crSQLWait;
    oldScroll:=LinkTbl.AfterScroll;
    Try
      LinkTbl.AfterScroll:=nil;
      LinkTbl.Close;
      LinkTbl.Open;
      If (LinkFld <> '') And (LinkTbl.FindField(LinkFld) <> Nil) Then Begin
        If LinkTbl.Locate(LinkFld, LinkValue, []) = False Then
          LinkTbl.First;
      End;
    Finally
      Screen.Cursor := OldCur;
      LinkTbl.AfterScroll:=oldScroll;
    End;
  End;
End;

function ADOCisOK:Boolean;
var
  Qry:TADOQuery;
begin
  Result:=False;
  if not Assigned(SvData) and Assigned(SvData.ADOC) then Exit;
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select GetDate';
  try
    try
      Qry.Open;
      Result:=(Qry.RecordCount>0);
    except
      Result:=False;
    end;
  finally
    Qry.Free;
  end;
end;

function ForceAdOCOK:Boolean; //强制ADOC连接
begin
  Result:=False;
  if not (Assigned(SvData) and Assigned(SvData.ADOC)) then Exit;
  if ADOCisOK then begin
    Result:=True;
    Exit;
  end;
  try
    SvData.ADOC.Close;
    SvData.ADOC.Open;
    Result:=True;
  except
    Result:=False;
  end;
end;

procedure UpdateFactoryInfo(DWBH{厂家编号}:string;WrtSet:TDataSet);  //更新工厂资料
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Application);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where 客户编号=''' + DWBH + ''' Or 客户简称=''' + DwBH + '''');
  Try
    Qry.Open;
    If Qry.RecordCount>0 Then Begin
      SampleData(WrtSet,'客户编号',Qry,'客户编号');
      SampleData(WrtSet,'客户简称',Qry,'客户简称');
      SampleData(WrtSet,'客户名称',Qry,'客户名称');
      SampleData(WrtSet,'客户地址',Qry,'客户地址');
      
      SampleData(WrtSet,'厂家编号',Qry,'客户编号');
      SampleData(WrtSet,'厂家简称',Qry,'客户简称');
      SampleData(WrtSet,'厂家名称',Qry,'客户名称');
      SampleData(WrtSet,'厂家地址',Qry,'客户地址');

      SampleData(WrtSet,'客户法定代表人',Qry,'法定代表人');
      SampleData(WrtSet,'客户委托代理人',Qry,'委托代理人');
      SampleData(WrtSet,'客户电话',Qry,'客户电话');
      SampleData(WrtSet,'客户开户银行',Qry,'开户银行');
      SampleData(WrtSet,'客户账号',Qry,'银行帐号');
      SampleData(WrtSet,'客户邮编',Qry,'客户邮编');
      SampleData(WrtSet,'客户联系人',Qry,'客户联系人');
      SampleData(WrtSet,'客户传真',Qry,'客户传真');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

procedure AddNxhtModiInfo(NxHtNo:string;Opt:string='修改'{新建,修改,删除});  //增加采购合同修改信息
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Insert into 购销合同监视 ';
  Qry.SQL.Add(' (合同编号,修改人,修改时间,机器名,操作类型) ');
  Qry.SQL.Add(' Values('+addYH(NxHtNo)+','+addYH(PuserName)+',GetDate(),Host_Name(),'+addYH(Opt)+')');
  try
    try
      Qry.ExecSQL;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

function GetWBSymbol(WBJc:String):String;  //获取外币的符号标识
var
  Qry:TADOQuery;
  Symbol:String;
begin
  Symbol := '';
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select 符号,简写 from F_外币汇率表 ';
  Qry.SQL.Add('Where 编码=' + addYH(WBJC));
  Qry.SQL.Add('   Or 简写='+ addYH(WBJC));
  Qry.SQL.Add('   Or 全称='+ addYH(WBJC));
  Qry.SQL.Add('   Or 中文名='+ addYH(WBJC));
  Qry.SQL.Add('   Or 英文名='+ addYH(WBJC));
  try
    try
      Qry.Open;
      Symbol := Trim(Qry.FieldByName('符号').AsString);
      if Symbol='' then begin
        if SameText('USD',WBJC) then Symbol:='$'
        else if SameText('RMB',WBJC) then Symbol:='￥'
        else Symbol:=WBJc;
      end;
      Qry.Close;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
  Result := Symbol;
end;

Function GetNextSysID(TblName:String;RegIt:Boolean=True):String;  //获取指定表下一个SYSID号
var
  Qry:TADOQuery;
  newSysID:String;
begin
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='dbo.GetNextSysID ' +addYH(TblName)+','+ IIF(RegIt,'1','0') ;
  try
    try
      Qry.Open;
      newSysID := Qry.Fields[0].AsString;
      Result := newSysID;
      Qry.Close;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

function GetSrvDate:TDateTime;  //获取服务器日期
var
  Qry:TADOQuery;
begin
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select GETDATE() as SrvDate ';
    Qry.Open;
    Result := Qry.Fields[0].AsDateTime;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function ClientExist(BhJcMc:String):Boolean;   //检查客户是否存在,参数为"编号/简称/名称
var
  Qry:TADOQuery;
begin
  Result := False;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 客户编号,客户简称,客户简称 From 客户表 ';
    Qry.SQL.Add('Where 客户编号='+addYH(BhJcMc));
    Qry.SQL.Add('   OR 客户简称='+addYH(BhJcMc));
    Qry.SQL.Add('   OR 客户名称='+addYH(BhJcMc));
    try
      Qry.Open;
      Result := Qry.RecordCount>0;
      Qry.Close;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure CompressImage(var Jpg:TJpegImage;MaxHigh:Integer=1000);   //压缩图片至最大高度1000像素
var
  Bmp:TBitmap;
  NewW,NewH:Integer;
  Zoom,ZoomH:Double;
begin
  if (Jpg.Width<MaxHigh) and (Jpg.Height<MaxHigh) then Exit;   //尺寸小于MaxHigh，不需要压缩
  Zoom  := Jpg.Width/MaxHigh;     //宽度压缩比
  ZoomH := Jpg.Height/MaxHigh;    //高度压缩比
  if ZoomH>Zoom then Zoom := ZoomH;   //压缩比，取其中较大值
  NewW := Round(Jpg.Width/Zoom);
  NewH := Round(Jpg.Height/Zoom);

  Bmp:=TBitmap.Create;
  try
    Bmp.Width := NewW;
    Bmp.Height := NewH;
    Bmp.Canvas.StretchDraw(Bmp.Canvas.ClipRect, Jpg);
    Jpg.Assign(Bmp);
//    Jpg.CompressionQuality := 90;
    Jpg.Compress;
  finally
    FreeAndNil(Bmp);
  end;
end;

procedure CompressImage(WrtSet:TDataSet;PicFld:string;FrmSet:TDataSet;FrmPicFld:string;MaxHigh:Integer=1000);   //压缩图片至最大高度1000像素
var
  MStm:TMemoryStream;
  Jpg:TJpegImage;
  XH:string;
begin
  if FrmPicFld='' then FrmPicFld:=PicFld;
  if not (FrmSet.Active and (FrmSet.FindField(FrmPicFld)<>nil)) then Exit;
  if not (WrtSet.Active and (WrtSet.FindField(PicFld)<>nil)) then Exit;
  if FrmSet.FieldByName(FrmPicFld).IsNull then Exit;
  MStm:=TMemoryStream.Create;
  Jpg :=TJPEGImage.Create;
  try
    XH:='';
    if WrtSet.FindField('序号')<>nil then XH := WrtSet.FieldByName('序号').AsString;

    TBlobField(FrmSet.FieldByName(FrmPicFld)).SaveToStream(MStm);
    if (MStm.Size>0) and (XH>='') then begin         // (XH>='')是一个永远通过的条件,放在此的目的是不引起XH变量编译警告
      MStm.Position:=0;
      Jpg.LoadFromStream(MStm);
//      Jpg.SaveToFile('C:\Users\AMI\Desktop\Abc\'+XH+'old.jpg');
      CompressImage(Jpg,MaxHigh);   //压缩图片至最大高度像素
      MStm.Clear;
      MStm.Position:=0;
      Jpg.SaveToStream(MStm);
//      Jpg.SaveToFile('C:\Users\AMI\Desktop\Abc\'+XH+'New.jpg');
      MStm.Position:=0;
      WrtSet.Edit;
      TBlobField(WrtSet.FieldByName(PicFld)).LoadFromStream(MStm);
    end;
  finally
    FreeAndNil(MStm);
    FreeAndNil(Jpg);
  end;
end;


procedure GetHXPiC(WrtSet: TDataSet; PicFld, CpBh: String);  //获取产品的图片
var
  Qry:TADOQuery;
  CompressHeight:Integer;  //默认压缩至高度为600像素
begin
  CompressHeight := 600;   //默认压缩至高度
  if Trim(CpBh)='' then Exit;
  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Add('Select 花型编号,花型中文名称,花型英文名称,花型图片,产品图1,产品图2,彩卡图 From 产品表花型图片库 ');
  Qry.SQL.Add('Where 花型编号='+ AddYH(CpBh));
  try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if Qry.FieldByName('花型图片').IsNull=False then begin
        CompressImage(WrtSet,PicFld,Qry,'花型图片',CompressHeight);   //压缩图片至最大高度CompressHeight像素
      end else
      if Qry.FieldByName('产品图1').IsNull=False then begin
        CompressImage(WrtSet,PicFld,Qry,'产品图1',CompressHeight);   //压缩图片至最大高度CompressHeight像素
      end else
      if Qry.FieldByName('产品图2').IsNull=False then begin
        CompressImage(WrtSet,PicFld,Qry,'产品图2',CompressHeight);   //压缩图片至最大高度CompressHeight像素
      end else
      if Qry.FieldByName('彩卡图').IsNull=False then begin
        CompressImage(WrtSet,PicFld,Qry,'彩卡图',CompressHeight);   //压缩图片至最大高度CompressHeight像素
      end;
      SampleData(WrtSet,'花型编号',Qry,'花型编号');
      SampleData(WrtSet,'花型英文名称',Qry,'花型中文名称');
      SampleData(WrtSet,'花型名称',Qry,'花型中文名称');
      SampleData(WrtSet,'花型中文名称',Qry,'花型中文名称');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

function GetSS(rSet: TDataSet; rFld: string; DefValue: string = '';RaiseErr:Boolean=False): string; //返回数据集中某字段的值,String型
begin
  Result := DefValue;
  if Assigned(rSet)=False then begin
    if RaiseErr then raise Exception.Create('GetSS数据集无效，不能访问！.');
    Exit;
  end;
  if rSet.Active = False then begin
    if RaiseErr then raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := TrimRight(rSet.FieldByName(rFld).AsString);
      if Result='' then Result := DefValue;
    except
      if RaiseErr then raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

function GetFF(rSet: TDataSet; rFld: string; DefValue: Double = 0;RaiseErr:Boolean=False): Double; //返回数据集中某字段的值,Double型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    if RaiseErr then raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := rSet.FieldByName(rFld).AsFloat;
      if Result=0 then Result:= DefValue;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

function GetDD(rSet: TDataSet; rFld: string; RaiseErr:Boolean=False): TDatetime; //返回数据集中某字段的值,Double型
begin
  Result := StrToDateDef('1900-01-01',Date);
  if rSet.Active = False then begin
    if RaiseErr then raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := rSet.FieldByName(rFld).AsDateTime;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;

end;


function GetBB(rSet: TDataSet; rFld: string; DefValue: Boolean = False;RaiseErr:Boolean=False): Boolean; //返回数据集中某字段的值,Boolean型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    if RaiseErr then raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      Result := rSet.FieldByName(rFld).AsBoolean;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

function GetII(rSet: TDataSet; rFld: string; DefValue: Integer = 0;RaiseErr:Boolean=False): Integer; //返回数据集中某字段的值,Integer型
begin
  Result := DefValue;
  if rSet.Active = False then begin
    if RaiseErr then raise Exception.Create('数据集<'+rSet.Name+'>没有打开.');
    Exit;
  end;
  if rSet.FindField(rFld) <> nil then begin
    try
      if rSet.FieldByName(rFld).DataType in [ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD] then begin
        Result := Round(rSet.FieldByName(rFld).AsFloat);
      end else begin
        Result := Trunc(StrToFloatDef(rSet.FieldByName(rFld).AsString,0));
      end;
    except
    end;
  end else begin
    if RaiseErr then
    raise Exception.Create('数据集<'+rSet.Name+'>中未发现字段<'+rFld+'>');
  end;
end;

Function GetFormEdtViewMans(Frm:TForm;Var EdtMans,ReadMans:String;sOwner:string=''):Boolean;  //根据窗体类返回当前操作人员可编缉各查看的用户对象
var
  Qry:TADOQuery;
begin
  if sOwner='' then sOwner:=PuserName;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 姓名,主表表名,编辑对象,查看对象 From 用户数据权限表 ');
    Qry.SQL.add('Where 姓名='+addYH(sOwner) );
    Qry.SQL.add('  and 主表表名 In ');
    Qry.SQL.add('(Select 主表表名 From 窗体类别表 Where 窗体类别=' + AddYH(Frm.ClassName)+ ') ');
    Qry.Open;
    EdtMans := GetSS(Qry,'编辑对象');
    ReadMans := GetSS(Qry,'查看对象');
    if EdtMans='' then EdtMans := ';'+sOwner+';';
    if ReadMans='' then ReadMans := ';'+sOwner+';';
    if Copy(EdtMans,length(EdtMans),1)<>';' then EdtMans := ';'+EdtMans+';';
    if Copy(ReadMans,length(ReadMans),1)<>';' then ReadMans := ';'+ReadMans+';';
    if Pos(sOwner+';',EdtMans)=0 then EdtMans:= ';'+sOwner+EdtMans;
    if Pos(sOwner+';',ReadMans)=0 then ReadMans:= ';'+sOwner+ReadMans;
    ReadMans:=PReadMans+ReadMans;
    Qry.Close;
    Result := True;
  Finally
    Qry.Free;
  End;
end;

Function GetFormEdtViewMans(MainTbl:string;Var EdtMans,ReadMans:String;sOwner:string=''):Boolean;  //根据窗体类返回当前操作人员可编缉各查看的用户对象
var
  Qry:TADOQuery;
begin
  if sOwner='' then sOwner:=PuserName;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 姓名,主表表名,编辑对象,查看对象 From 用户数据权限表 ');
    Qry.SQL.add('Where 姓名='+addYH(sOwner) );
    Qry.SQL.add('  and 主表表名='+ addYH(MainTbl));
    Qry.Open;
    EdtMans := GetSS(Qry,'编辑对象');
    ReadMans := GetSS(Qry,'查看对象');
    if EdtMans='' then EdtMans := ';'+sOwner+';';
    if ReadMans='' then ReadMans := ';'+sOwner+';';
    if Copy(EdtMans,length(EdtMans),1)<>';' then EdtMans := ';'+EdtMans+';';
    if Copy(ReadMans,length(ReadMans),1)<>';' then ReadMans := ';'+ReadMans+';';
    if Pos(sOwner+';',EdtMans)=0 then EdtMans:= ';'+sOwner+EdtMans;
    if Pos(sOwner+';',ReadMans)=0 then ReadMans:= ';'+sOwner+ReadMans;
    Qry.Close;
    Result := True;
  Finally
    Qry.Free;
  End;
end;

function DataCanEdit(Frm:TForm; sOwnerMan:string;ChkMan:string=''):Boolean;  //检查当前用户是否可编辑该业务员数据的权限
var
  EdtMans,ReadMans:String;
begin
  if sOwnerMan='' then sOwnerMan := PuserName;
  GetFormEdtViewMans(Frm,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象
  Result := (Pos(';'+sOwnerMan+';',EdtMans)>0) or
            (MyPos('所有人员',EdtMans,';')>0) or
            (SameText(sOwnerMan,PuserName)=True) or
            (SameText(sOwnerMan,ChkMan)=True) Or
            (sOwnerMan='');
end;


function DataCanEdit(Frm:TForm;DSet:TDataset;MainTbl:string):Boolean; //根据某些字段的值检查是否数据可编辑
var
  sOwner,QsState:string;
  canEdit:Boolean;
begin
  if DSet.FindField('录入员')<>nil then begin
    sOwner := GetSS(DSet,'录入员');
  end else
  if DSet.FindField('制单员名称')<>nil then begin
    sOwner := GetSS(DSet,'制单员名称');
  end else
  if DSet.FindField('制单员')<>nil then begin
    sOwner := GetSS(DSet,'制单员');
  end else
  if DSet.FindField('制单人')<>nil then begin
    sOwner := GetSS(DSet,'制单人');
  end else
  if DSet.FindField('业务员名称')<>nil then begin
    sOwner := GetSS(DSet,'业务员名称');
  end else begin
    sOwner := '未知用户';
  end;
  canEdit := DataCanEdit(Frm,sOwner);
  if canEdit and (MainTbl<>'') and (DSet.FindField('签审状态')<>nil) then Begin
    QsState := GetSS(DSet,'签审状态');           //签审状态:未提交，待审，审批中，已退回，已通过，已中止
    canEdit := GetCanEditByQsState(MainTbl,Frm.ClassName,QsState)    //根据签审状态返回单据是否可编辑
  End;
  Result := canEdit;
end;

function DataCanEdit(DSet:TDataset;MainTbl,KeyField,sNo:string;ChkMan:string=''):Boolean;
var
  sOwner:string;
  canEdit:Boolean;
  EdtMans,ReadMans:String;
begin
  if ChkMan='' then ChkMan:=PuserName;
  CanEdit:=False;
  sOwner:=GetSS(DSet,'制单员名称');
  if sOwner='' then sOwner:=GetSS(DSet,'业务员名称');
  if (sOwner='') and TblExistFld(MainTbl,'制单员名称') then begin
    sOwner:=GetFldValue(MainTbl,'制单员名称',KeyField+'='+addYH(sNo));
  end;
  if (sOwner='') and TblExistFld(MainTbl,'业务员名称') then begin
    sOwner:=GetFldValue(MainTbl,'业务员名称',KeyField+'='+addYH(sNo));
  end;
  GetFormEdtViewMans(MainTbl,EdtMans,ReadMans,sOwner); //获取sOwner对应单据允许编辑的人员
  if MyPos('所有人员',EdtMans,';')>0 then begin
    canEdit:=True;
  end;
  if MyPos(ChkMan,EdtMans,';')>0 then begin
    canEdit:=True;
  end;
  Result:=canEdit;
end;


function GetNext_XHNO(CurQry:TADOQuery;XHFld:string='序号';XhLen:Integer=4):string; //返回表的下一个序号
var
  Qry:TADOQuery;
  sMaxXH,sXH:string;
  vXh:Integer;
begin
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := CurQry.Connection;
    Qry.Clone(CurQry);
    sMaxXH:='';
    Qry.First;
    while not Qry.Eof do begin
      sXH:= Trim(Qry.FieldByName(XHFld).AsString);
      if sXH>sMaxXH then sMaxXH := sXH;
      Qry.Next;
    end;
    Qry.Close;
    vXh := StrToIntDef(sMaxXH,0);
    sMaxXH := LeftWith0(vXh+1,XhLen);
    Result := sMaxXH;
  finally
    Qry.Free;
  end;
end;


function GetNext_XH(CurQry:TADOQuery;XHFld:string='序号'):integer;  //返回表的下一个序号
var
  Qry:TADOQuery;
  MaxXH,XH:Integer;
begin
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := CurQry.Connection;
    Qry.Clone(CurQry);
    MaxXH:=0;
    Qry.First;
    while not Qry.Eof do begin
      XH:= StrToIntDef(Trim(Qry.FieldByName(XHFld).AsString),0);
      if XH>MaxXH then MaxXH := XH;
      Qry.Next;
    end;
    Qry.Close;
    Result := MaxXH;
  finally
    Qry.Free;
  end;
end;

Function RunSQL(vSQL:string):Integer;  //运行SQL语句
var
  Qry:TADOQuery;
begin
  Result:=0;
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := vSQL;
    try
      Result:=Qry.ExecSQL;
    except
      CopyTo(vSQL);
      ShowMessage('执行SQL失败：'+vSQL);
    end;
  finally
    Qry.Free;
  end;
end;


Function RunSQL(vSQL:TStrings):Integer;  //运行SQL语句
begin
  Result:=RunSQL(vSQL.Text);
end;

function CreateAdoQ(LockType:TADOLockType=ltBatchOptimistic):TADOQuery;   //自动创建TADOQuery
var
  QQry:TADOQuery;
begin
  QQry := TADOQuery.Create(nil);
  QQry.Connection := SvData.ADOC;
  QQry.LockType := LockType;
  Result := QQry;
end;

function CreateAdoQ(AdoCA:TADOConnection;LockType:TADOLockType=ltBatchOptimistic):TADOQuery;   //自动创建TADOQuery
var
  QQry:TADOQuery;
begin
  QQry := TADOQuery.Create(nil);
  QQry.Connection := AdoCA;
  QQry.LockType := LockType;
  Result := QQry;
end;


procedure Log_Add(Loginfo:string;mdlClassName:string='');  //增加日志
var
  vSQL:TStrings;
begin
  vSQL:=TStringList.Create;
  try
    vSQL.Text := 'Insert into S_系统日志 ';
    vSQL.Add('(计算机,日期,用户名,日志内容,模块)');
    vSQL.Add('VALUES (HOST_NAME(),GETDATE(),'+ QuotedStr(PuserName)+','+
              QuotedStr(Loginfo)+','+ QuotedStr(mdlClassName)+') ');
    RunSQL(vSQL);
  finally
    vSQL.Free;
  end;   
end;

Procedure CopyRecordAndAppend(DSet: TADOQuery; NotCopyFld: String = ''); //复制一条记录，并追加至最后
var
  Qry:TADOQuery;
begin
  if not (DSet.Active and (DSet.RecordCount>0)) then Exit;
  Qry := TADOQuery.Create(nil);
  Qry.Connection := DSet.Connection;
  Qry.LockType := ltBatchOptimistic;
  Qry.SQL.Text := DSet.SQL.Text;
  try
    if DSet.State in [dsInsert,dsEdit] then DSet.Post;
    ReplaceSQLSet(Qry,'1=2');    //目的是条件不成立，不下载数据
    Qry.Open;
    Qry.Append;
    CopyRecord(DSet,Qry,NotCopyFld);
    DSet.Append;
    CopyRecord(Qry,DSet,NotCopyFld+',ID,序号');
    if DSet.State in [dsInsert,dsEdit] then DSet.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

Procedure CopyRecordAndAppend(View:TcxGridDBTableView;DSet: TADOQuery; NotCopyFld: String = '');
var
  Idx,Kdx:Integer;
  sKey,sIDen:string;
  Qry:TADOQuery;
begin
  sKey:='序号';
  if not (DSet.Active and (DSet.RecordCount>0)) then Exit;
  if DSet.State in [dsInsert,dsEdit] then DSet.Post;
  if View.Controller.SelectedRowCount<=1 then begin
    CopyRecordAndAppend(DSet,NotCopyFld);
    Exit;
  end;
  Kdx:=View.GetItemIndex(sKey);
  if Kdx=-1 then begin
    View.CreateColumnForFieldName(sKey);
    Kdx:=View.GetItemIndex(sKey);
    if Kdx=-1 then begin
      CopyRecordAndAppend(DSet,NotCopyFld);
      Exit;
    end;
  end;
  View.BeginUpdate;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := DSet.Connection;
    Qry.LockType := ltBatchOptimistic;
    Qry.SQL.Text := DSet.SQL.Text;
    ReplaceSQLSet(Qry,'1=2');    //目的是条件不成立，不下载数据
    Qry.Open;
    for Idx:=0 to View.Controller.SelectedRowCount-1 do begin
      sIDen:=VarToStr(View.Controller.SelectedRows[Idx].Values[Kdx]);
      if (sIDen='') and (sKey='ID') then sIDen:='0';
      if DSet.Locate(sKey,sIDen,[])=True then begin
        Qry.Append;
        CopyRecord(DSet,Qry,NotCopyFld);    //复制数据至临时表
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      end;
    end;
    Qry.First;
    while not Qry.Eof do begin
      DSet.Append;
      CopyRecord(Qry,DSet,NotCopyFld+',ID,序号');       //增加复制的数据
      if DSet.State in [dsInsert,dsEdit] then DSet.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    View.EndUpdate;
    Qry.Free;
  end;
end;

function GetProductCateFixField(CPLB:string):TStrings;   //获取产品类别固定字段的列表
var
  Qry:TADOQuery;
  sFld:string;
  procedure cutCPLB;   //去掉产品类别的末级
  var jdx:Integer;
  begin
    for Jdx := Length(CPLB) downto 1 do begin
      if CPLB[jdx]='\' then begin
        CPLB := Copy(CPLB,1,Jdx-1);
        Break;
      end;
    end;
  end;
begin
  Result:=TStringList.Create;

  Qry := TADOQuery.Create(nil);
  Qry.Connection := svData.ADOC;
  Qry.LockType := ltBatchOptimistic;
  Qry.SQL.Text := 'Select 项号,产品类别,字段名称 From F_产品标准字段';
  Qry.SQL.Add('Where 产品类别='+ADDYH(CPLB));                 // '面料\白坯'
  Qry.SQL.Add('Order By 项号,ID ');
  try
    try Qry.Open; except ShowADOCError(Qry.SQL.Text) end;
    while Qry.RecordCount=0 do begin
      if Pos('\',CPLB)=0 then Break;
      cutCPLB;  //去掉产品类别的末级
      ReplaceSQLSet(Qry,'产品类别='+ADDYH(CPLB));
      try Qry.Open; except ShowADOCError(Qry.SQL.Text) end;
    end;
    Qry.First;
    while not Qry.Eof do begin
      sFld := GetSS(Qry,'字段名称');
      if Result.IndexOf(sFld)=-1 then Result.Add(sFld);
      Qry.Next;
    end;
    if Result.Count=0 then begin  //加入默认控制值
      Result.Add('中文名称');
      Result.Add('产品规格');
    end;
    Result.Add('产品款式');
    Result.Add('花型确认');
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetProductFixField(CPBH:string):TStrings;   //获取产品固定字段的列表
var
  CPLB:string;
begin
  CPLB := GetFldValue('产品表','类别','产品编号='+addYH(CPBH));
  Result := GetProductCateFixField(CPLB);   //获取产品类别固定字段的列表
end;

procedure SetProductFixFeildColumn(CPBH:string;View: TcxGridDBTableView);  //根据产品编号设置表格中不可编辑列
var
  FixCol:TStrings;
  Idx:Integer;
  sFld:string;
  Col:TcxGridDBColumn;
begin
  if Assigned(View)=False then Exit;
//  FixCol:=TStringList.Create;
  FixCol:= GetProductFixField(CPBH);   //获取产品固定字段的列表
  for Idx := 0 to FixCol.Count - 1 do begin
    sFld := FixCol.Strings[Idx];
    Col := View.GetColumnByFieldName(sFld);
    if Assigned(Col) then begin
      Col.Editing := False;            
      Col.Styles.Content := svData.cxStyle1;
    end;
  end;
end;

function GetZJLName():string;  //获取总经理的姓名
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'Select top 1 姓名 From 用户表 ';
    Qry.SQL.add('Where 职务=''总经理'' ');
    Qry.SQL.add('  and 编号<>999 ');
    Qry.SQL.add('ORDER BY ID ');
    Qry.Open;
    Result := Trim(Qry.Fields[0].AsString);
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetExamMans(BllTblName:string;GetLevel:Integer=0):string;   //获取单据的审批人列表   0默认全部,1一级审批人;2二级审批人
var
  Qry:TADOQuery;
  defaRs:string;
  ZJL:string;  //总经理姓名 
  Kqsh:String;  //是否是“开启审核”；1开启，0未开启
  Leader:String;  //上级领导
  spMan1,spMan2:String;  //第一审批人,第二审批人
begin
  ZJL := GetZJLName();  //获取总经理的姓名
  Leader := GetFldValue('用户表','上级领导','姓名='+addYH(PUserName));  //上级领导

  defaRs := ZJL;
  if SameText(DefaDataBase,'ZTEX') and (Pos('价格填写人',BllTblName)>0) then defaRs := '冯斌';

  Qry:= CreateAdoQ(ltOptimistic);
  Qry.SQL.Text := 'Select * from F_单据审批人 ';
  Qry.SQL.Add('Where 单据主表名='+ADDYH(BllTblName));
  try
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'单据主表名',BllTblName);
      SampleData(Qry,'第一审批人',defaRs);
      SampleData(Qry,'第二审批人',defaRs);
      SampleData(Qry,'开启审核',False);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    Kqsh   := IIF(GetBB(Qry,'开启审核')=True,'1','0');
    spMan1 := GetSS(Qry,'第一审批人');
    spMan2 := GetSS(Qry,'第二审批人');

    case GetLevel of
      -1: Result := KQsh;
      1:  Result := IIF(Leader<>'',Leader,spMan1);   //第二审批人
      2:  Result := spMan2;   //第二审批人
      else Result:= Format('%s;%s;%s',[Leader,spMan1,spMan2]);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure ReSetDataSetSort(DSet:TCustomADODataSet);  //重新初始化序号
var
  OldSort:string;
  Idx:Integer;
  Mark:TBookmark;
begin
  if DSet.FindField('序号')=nil then begin
    Raise Exception.Create(Format('数据集[%s]没有"序号"字段!',[Dset.Name]));
    Exit;
  end;
  if DSet.RecordCount=0 then Exit;
  OldSort := DSet.Sort;
  DSet.Sort := '序号';
  try
    DSet.DisableControls;
    Mark := DSet.GetBookmark;
    Idx:=0;
    DSet.First;
    while not DSet.Eof do begin
      Inc(Idx);
      SampleData(DSet,'序号',LeftWith0(Idx,4));
      DSet.Next;
    end;
    if DSet.State in [dsInsert,dsEdit] then DSet.Post;
    if DSet.BookmarkValid(Mark) then DSet.GotoBookmark(Mark)
    else DSet.First;
  finally
    DSet.EnableControls;
  end;
end;

function GetDataSetTblName(dSet:TCustomADODataSet):string;     //
var
  sTbl,sSQL:string;
begin
  Result := '';
  if dSet is TADOQuery then begin
    sSQL := TADOQuery(dSet).SQL.Text;
  end else
  if dSet is TADODataSet then begin
    sSQL := TADODataSet(dSet).CommandText;
  end else begin
    MessageError(dSet.Name+' 是未知的类型,请联系开发人员！');
    Exit;
  end;
  sTbl := GetSQLKey(sSQL,'FROM');
  Result := sTbl;
end;

function GetMaxXHID(TblName,XHFld:string;Cond:string=''):Integer;   //获取最大的整数项号
var
  Qry:TADOQuery;
  aMax:Integer;
begin
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := Format('SELECT MAX(%s) AS AMax FROM %s ',[XHFld,TblName]);
    Qry.SQL.Add('WHERE (1=1)' );
    if Cond<>'' then begin
      Qry.SQL.Add('  AND '+Cond);
    end;
    Qry.Open;
    aMax:=Qry.Fields[0].AsInteger;
    Result := aMax;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetHisBasicWage(sMon,sFld:string):Double;    //获取员工的基本工资,默认2280
var
  Qry:TADOQuery;
  BasicWage:Double;
begin
  if sFld='' then sFld:='基本工资';  //有可能是“应出勤天数”
  Result:=0.00;
  Qry := CreateAdoQ();
  try
    Qry.SQL.Add(Format('SELECT top 1 %s FROM F_出勤天数 ',[sFld]));
    Qry.SQL.Add(Format('WHERE ISNULL(%s,0)>0 ',[sFld]));
    if sMon<>'' then begin
      Qry.SQL.Add('  AND 年月<='+addYH(sMon));
    end;
    Qry.SQL.Add('ORDER BY 年月 DESC ');
    try
      Qry.Open;
      BasicWage := Qry.FieldByName(sFld).AsFloat;
      if BasicWage=0 then begin
        if sFld='基本工资' then BasicWage:=2490;   //2021年8月起,杭州市最低工资标准调高到2280
        if sFld='应出勤天数' then BasicWage:=22;    //默认每个月22天
      end;
      Result := BasicWage;
      Qry.Close;
    except
      CopyTO(Qry.SQL.Text+#13+#13+Qry.Connection.ConnectionString);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

function PassWordIsValid(sName,sPass:string):Boolean;  //检查用户对应的密码是否正确有效
var
  Qry:TADOQuery;
  ePass:string;
begin
  Result := False;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'SELECT 姓名,密码 FROM 用户表 ';
    Qry.SQL.Add('WHERE 姓名='+addYH(sName));
    Qry.Open;
    if Qry.RecordCount=1 then begin
      ePass := GetSS(Qry,'密码');
      Result := SameText(EnCode(sPass),ePass);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetSubMans(sUser,InitSubMans:string;LoopLv:Integer=0;LoopDeep:Boolean=False):string;  //获取当彰用的的下级人员名单(是否垂直深度获取第2..9层的人员)
var
  SubMans,sMan:string;
  Qry:TAdoQuery;
begin
  if (LoopLv>=10) Or (sUser='') then begin  //如果嵌套层次达到10层以上，说明陷入了死循环，强制中止循环
    Result:=InitSubMans;
    Exit;
  end;
  Qry:=CreateAdoQ();
  try
    SubMans:=InitSubMans;
    Qry.SQL.Text:='SELECT 姓名,上级领导 FROM 用户表';
    Qry.SQL.Add('WHERE 上级领导='+ADDYH(sUser));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      Qry.First;
      while not Qry.Eof do begin
        sMan:=GetSS(Qry,'姓名');
        if MyPos(sMan,SubMans,';')=0 then begin
          SubMans:=SubMans+sMan+';';
          if LoopDeep=True then begin  //如果要深度搜索
            SubMans:=GetSubMans(sMan,SubMans,LoopLv+1,LoopDeep);   //继续深度搜索子下属
          end;
        end;
        Qry.Next;
      end;
    end;
    Qry.Close;
    Result:=SubMans;
  finally
    Qry.Free;
  end;
end;

function GetManList(Cond:string):string;     //人员列表，中间用;分隔
var
  Mans,sMan:string;
  Qry:TAdoQuery;
begin
  Qry:=CreateAdoQ();
  try
    if Cond>'' then begin
      Cond:=Trim(Cond);
      if SameText('Where ',Copy(Cond,1,6))=False then Cond:='Where '+Cond;
    end;
    Qry.SQL.Text:='SELECT 姓名 FROM 用户表';
    Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order by 姓名 ');
    Qry.Open;
    Mans:='';
    if Qry.RecordCount>0 then begin
      Qry.First;
      while not Qry.Eof do begin
        sMan:=GetSS(Qry,'姓名');
        if Mans>'' then Mans:=Mans+';';
        Mans:=Mans+sMan;
        Qry.Next;
      end;
    end;
    Qry.Close;
    Result:=Mans;
  finally
    Qry.Free;
  end;
end;

function GetDefaFactory(ForceReGet:Boolean=False):string;  //获取默认工厂
var
  sFac:string;
begin
  sFac:=DefaFactory;  //默认工厂
  if (sFac>'') and (ForceReGet=False) then begin
    Result:=sFac;  
    Exit;
  end;
  sFac:=GetFldValue('用户表','所属工厂','姓名='+addYH(PUserName));
  if sFac='' then begin
    sFac:=GetMaxValue('F_车间员工表','工厂','工厂>SPACE(0)');
  end;
  if sFac='' then begin
    if SameText('ZTEX',LeftStr(DefaDataBase,4)) then begin
      sFac:='绿岸';
    end else
    if SameText('PHData',LeftStr(DefaDataBase,6)) then begin
      sFac:='品杭';
    end else begin
      sFac:='--';
    end;
  end;
  DefaFactory:=sFac;  //默认工厂
  Result:=sFac;
end;

function DataCanDeleted(Frm:TForm;TblName,KeyField,KeyNo:string;ChkQS:Boolean):Boolean;  //检查数据是否能被删除
var
  Qry:TADOQuery;
  hasErr:Boolean;
begin
  Result:=False;  //默认不能被删除
  if ChkQS then begin  //是否需要检查签审状态
    if DataHasSigned(TblName,KeyField,KeyNo)=True then begin      //数据是否已被审批
      MessageError(Format('%s "%s":%s已被领导签审,禁止删除!',[TblName,KeyField,KeyNo]));
      Exit;
    end;
  end;

  hasErr:=False;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT TOP 1 * FROM '+TblName);
    Qry.SQL.Add(Format('WHERE %s=''%s'' ',[KeyField,KeyNo]));
    Qry.Open;
    if GetBB(Qry,'锁定')=True then begin
      hasErr:=True;
      MessageError(Format('%s "%s":%s已被锁定,禁止删除!',[TblName,KeyField,KeyNo]));
    end else
    if GetBB(Qry,'财务锁定')=True then begin
      hasErr:=True;
      MessageError(Format('%s "%s":%s已被财务锁定,禁止删除!',[TblName,KeyField,KeyNo]));
    end else begin
      if DataCanEdit(Frm,Qry,TblName)=False then begin
        if IsAdmin=False then begin
          hasErr:=True;
          MessageError(Format('您没有编辑%s "%s":%s的权限,禁止删除!',[TblName,KeyField,KeyNo]));
        end else begin
          MessageWarning(Format('您具有Admin的权限,请谨慎删除 %s "%s":%s的单据!',[TblName,KeyField,KeyNo]));
        end;
      end;
    end;
    Qry.Close;
    if hasErr=False then begin
      Result:=True;  //返回可以删除的权限
    end;
  finally
    Qry.Free;
  end;
end;

procedure LoadBaseProductInfo(CPBH:string;cdsDtl:TDataSet);  //从产品库中导入产品的基本信息
var
  QCP:TADOQuery;
  HxBH:string;
begin
  if CPBH='' then Exit;
  QCP:=CreateAdoQ();
  try
    QCP.SQL.Add('SELECT * FROM 产品表 ');
    QCP.SQL.Add('WHERE 产品编号='+addYH(CPBH));
    QCP.SQL.Add('   OR 客户产品编号='+addYH(CPBH));
    QCP.SQL.Add('   OR 产品名称='+addYH(CPBH));
    QCP.SQL.Add('   OR 中文名称='+addYH(CPBH));
    QCP.SQL.Add('   OR 辅记码='+addYH(CPBH));
    QCP.SQL.Add('   OR 花型编号='+addYH(CPBH));
    QCP.SQL.Add('   OR 产品条码='+addYH(CPBH));

    QCP.Open;
    if QCP.RecordCount>0 then begin
      CopyRecord(QCP,cdsDtl,'序号,UUID,ID,流转码');
      HxBH:=GetSS(QCP,'花型编号');
      if HxBH='' then HxBH:=CPBH;
      GetHXPiC(cdsDtl,'花型稿图',HxBH);
      SampleData(cdsDtl,'花型中文名称',QCP,'花型名称');
      if GetSS(cdsDtl,'花型中文名称')='' then begin
        SampleData(cdsDtl,'花型中文名称',QCP,'中文名称');
      end;
    end else begin
      GetHXPiC(cdsDtl,'花型稿图',CPBH);
    end;
    QCP.Close;
  finally
    QCP.Free;
  end;
end;

//function GetCPMaxLZM12(sLeft:string):string;  //获取产品表的流转码的前12位的最大码
//var
//  QCP:TADOQuery;
//  LZM,sNum:string;
//  NumLen:Integer;
//begin
//  if sLeft='' then begin
//    sLeft:='750'+FormatDatetime('yymm',Date);
//  end;
//  numLen:=12-Length(sLeft);
//  QCP:=CreateAdoQ();
//  try
//    QCP.SQL.Add('SELECT MAX(SUBSTRING(ISNULL(流转码,SPACE(0)),1,12)) as 流转码 FROM 产品表');
//    QCP.SQL.Add('WHERE 流转码 LIKE '+AddYH(sLeft+'%'));
//    QCP.Open;
//    LZM:=GetSS(QCP,'流转码');
//    if Length(LZM)>=Length(sLeft) then begin
//      sNum:=Copy(LZM,Length(sLeft)+1,NumLen);
//    end else begin
//      sNum:='';
//    end;
//    if Length(sNum)<NumLen then begin
//      sNum:=sNum+'111111111111';
//      sNum:=Copy(sNum,1,NumLen-1)+'0';
//    end;
//    LZM:=Copy(sLeft+sNum,1,12);
//    Result:=LZM;
//    QCP.Close;
//  finally
//    QCP.Free;
//  end;
//end;
//
//function GetCPNextLZM13(sLeft:string):string;  //获取产品表的下一个流转码的完整13位
//var
//  LZM,LZM12,sNum,Jym:string;
//  NumLen:Integer;
//  vNum:Int64;
//begin
//  if sLeft='' then begin
//    sLeft:='750'+FormatDatetime('yymm',Date);
//  end;
//  LZM12:=GetCPMaxLZM12(sLeft);  //获取产品表的流转码的前12位的最大码
//  numLen:=12-Length(sLeft);
//  sNum:=Copy(LZM12,Length(sLeft)+1,numLen);
//  vNum:=StrToInt64Def(sNum,0);
//  vNum:=vNum+1;
//  LZM12:=Copy(sLeft+LeftWith0(vNum,NumLen),1,12);
//  Jym := GetCode12Ean3JYM(LZM12);  //生成前12位数字的Ean13检验码
//  LZM:=LZM12+Jym;    //13位
//  Result:=LZM;
//end;

function GetCTDMaxLZM12(sLeft:string):string;  //获取生产传递单明细的流转码的前12位的最大码
var
  QCP:TADOQuery;
  LZM,sNum:string;
  NumLen:Integer;
begin
  if sLeft='' then begin
    sLeft:='78'+FormatDatetime('yymm',Date);
  end;
  numLen:=12-Length(sLeft);
  QCP:=CreateAdoQ();
  try
    QCP.SQL.Add('SELECT MAX(SUBSTRING(ISNULL(流转码,SPACE(0)),1,12)) as 流转码 FROM 生产_流转码');
    QCP.SQL.Add('WHERE 流转码 LIKE '+AddYH(sLeft+'%'));
    QCP.Open;
    LZM:=GetSS(QCP,'流转码');
    if Length(LZM)>=Length(sLeft) then begin
      sNum:=Copy(LZM,Length(sLeft)+1,NumLen);
    end else begin
      sNum:='';
    end;
    if Length(sNum)<NumLen then begin
      sNum:=sNum+'1111111111111';
      sNum:=Copy(sNum,1,NumLen-1)+'0';
    end;
    LZM:=Copy(sLeft+sNum,1,12);
    Result:=LZM;
    QCP.Close;
  finally
    QCP.Free;
  end;
end;

function GetCTDNextLZM13(sLeft:string;LoopLv:Integer):string;  //获取生产传递单明细的下一个流转码的完整13位
var
  LZM,LZM12,sNum,Jym:string;
  NumLen,OKCnt:Integer;
  vNum:Int64;
begin
  if sLeft='' then begin
    sLeft:='78'+FormatDatetime('yymm',Date);
  end;
  LZM12:=GetCTDMaxLZM12(sLeft);  //获取传递单的流转码的前12位的最大码
  numLen:=12-Length(sLeft);
  sNum:=Copy(LZM12,Length(sLeft)+1,numLen);
  vNum:=StrToInt64Def(sNum,0);
  vNum:=vNum+1;
  LZM12:=Copy(sLeft+LeftWith0(vNum,NumLen),1,12);
  Jym := GetCode12Ean3JYM(LZM12);  //生成前12位数字的Ean13检验码
  LZM:=LZM12+Jym;    //13位
  DSQL.Clear;
  DSQL.Add('INSERT INTO 生产_流转码 ');
  DSQL.Add('(流转码,创建人,日期)');
  DSQL.Add(Format('VALUES (''%s'',''%s'',GETDATE()) ',[LZM,PUserName]));
  OKCnt:=RunSQL(DSQL);  //增加一行
  if (OKCnt>0) or (LoopLv>10) then begin
    Result:=LZM;
  end else begin
    Result:=GetCTDNextLZM13(sLeft,LoopLv+1);
  end;
end;

Function GetMaxEan12Code(TxmTbl,TxmFld:string;sLeft:string='60'):string;
var
  QCP:TADOQuery;
  TXM,sNum:string;
  NumLen:Integer;
begin
  if sLeft='' then sLeft:='60';
  sLeft:=Copy(sLeft,1,2)+FormatDatetime('yymm',Date);
  numLen:=12-Length(sLeft);
  QCP:=CreateAdoQ();
  try
    QCP.SQL.Add('SELECT MAX(SUBSTRING(ISNULL(#TxmFld#,SPACE(0)),1,12)) as #TxmFld# FROM #TxmTbl#');
    QCP.SQL.Add('WHERE #TxmFld# LIKE '+AddYH(sLeft+'%'));
    QCP.SQL.Text:=StringReplace(QCP.SQL.Text,'#TxmFld#',TxmFld,[rfReplaceAll]);
    QCP.SQL.Text:=StringReplace(QCP.SQL.Text,'#TxmTbl#',TxmTbl,[rfReplaceAll]);
    QCP.Open;
    TXM:=GetSS(QCP,TxmFld);
    if Length(TXM)>=Length(sLeft) then begin
      sNum:=Copy(TXM,Length(sLeft)+1,NumLen);
    end else begin
      sNum:='';
    end;
    if Length(sNum)<NumLen then begin
      sNum:=sNum+'1111111111111';
      sNum:=Copy(sNum,1,NumLen-1)+'0';
    end;
    TXM:=Copy(sLeft+sNum,1,12);
    Result:=TXM;
    QCP.Close;
  finally
    QCP.Free;
  end;
end;


Function GetNextEan13Code(TxmTbl,TxmFld:string;DefaLeft:string='60'):string;  //获取表中下一个连续的条形码       //'生产_入库扫码','批次条码'
var
  Txm12,Jym,Txm13:string;
begin
  Txm12:=GetMaxEan12Code(TxmTbl,TxmFld,DefaLeft);
  Txm12:=Copy(Txm12,1,6)+LeftWith0(StrToIntDef(Copy(Txm12,7,6),0)+1,6);
  Jym:=GetCode12Ean3JYM(Txm12);  //生成前12位数字的Ean13检验码
  Txm13:=Txm12+Jym;
  Result:=Txm13;
end;

function CalcDTdlSL(Dt:TDataSet):Integer;  //计算数据集的单条数量
var
  DW:string;
  dwTS:Integer;
begin
  DW:=GetSS(Dt,'数量单位');
  dwTS:=GetFldValue('F_数量单位','单位条数','数量单位='+addYH(DW),varInteger);
  if dwTS=0 then begin
    dwTS:=GetFldValue('F_数量单位','单位条数','英文简称='+addYH(DW),varInteger);
  end;
  if (dwTS=0) and (SameText('S',RightStr(DW,1))=True) then begin
    DW:=Copy(DW,1,Length(DW)-1);
    dwTS:=GetFldValue('F_数量单位','单位条数','英文简称='+addYH(DW),varInteger);
  end;
  if dwTS=0 then dwTS:=1;
  SampleData(Dt,'单位条数',dwTS);
  SampleData(Dt,'单条数量','数量','单位条数');
  Result:=dwTS;
end;

function GetMaxDDFacJQ():TDate;  //返回订单最大的工厂交期
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text:='SELECT MAX(工厂交期) AS 工厂交期 FROM 订单号表 ';
    Qry.Open;
    Result:=Qry.FieldByName('工厂交期').AsDateTime;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

{ TConnectionThread }

constructor TConnectionThread.Create(const AConnectionString: string;
  AOnResult: TNotifyEvent);
begin
  inherited Create(True); // 创建为挂起状态
  FConnectionString := AConnectionString;
  FOnConnectionResult := AOnResult;
  FreeOnTerminate := True;
end;

procedure TConnectionThread.Execute;
var
  ADOConn: TADOConnection;
begin
  CoInitialize(nil);
  ADOConn := TADOConnection.Create(nil);
  try
    try
      ADOConn.ConnectionString := FConnectionString;
      ADOConn.LoginPrompt := False;
      ADOConn.Open;
      FIsConnected := True;
    except
      on E: Exception do
      begin
        FIsConnected := False;
        FErrorMsg := E.Message;
      end;
    end;
  finally
    ADOConn.Free;
  end;
  
  // 同步到主线程显示结果
  Synchronize(SyncConnectionResult);
end;

procedure TConnectionThread.SyncConnectionResult;
begin
  if Assigned(FOnConnectionResult) then begin
    try
      FOnConnectionResult(Self);
    except on E: Exception do
      WriteLog('TConnectionThread.SyncConnectionResult:'+E.Message);
    end;
  end;
end;

procedure CutLastDouhao;  //去掉最后一个逗号
var
  sTxt:string;
  Kdx:Integer;
begin
  if DList.Count>0 then begin
    Kdx:=DList.Count-1;
    sTxt:=DList.Strings[Kdx];
    if RightStr(sTxt,1)=',' then begin
      sTxt:=LeftStr(sTxt,Length(sTxt)-1);
      DList.Strings[Kdx]:=sTxt;
    end;
  end;
  if EList.Count>0 then begin
    Kdx:=EList.Count-1;
    sTxt:=EList.Strings[Kdx];
    if RightStr(sTxt,1)=',' then begin
      sTxt:=LeftStr(sTxt,Length(sTxt)-1);
      EList.Strings[Kdx]:=sTxt;
    end;
  end;
  if FList.Count>0 then begin
    Kdx:=FList.Count-1;
    sTxt:=FList.Strings[Kdx];
    if RightStr(sTxt,1)=',' then begin
      sTxt:=LeftStr(sTxt,Length(sTxt)-1);
      FList.Strings[Kdx]:=sTxt;
    end;
  end;

end;

procedure ReCalcCTDBGTotal(LikeDDH:string);  //重新计算传递单报工合计数
var
  QGx:TAdoQuery;
  GxMc:string;
begin
  QGx:=CreateAdoQ();
  try
    try
      QGx.SQL.Add('SELECT DISTINCT 工序名称 FROM F_车间工序 ');
      QGx.SQL.Add('WHERE 工序名称>SPACE(0) ');
      QGx.SQL.Add('  AND ISNULL(禁用,0)=0 ');
      QGx.SQL.Add('ORDER BY 工序名称 ');
      QGx.Open;
      DList.Clear;
      EList.Clear;
      FList.Clear;
      QGx.First;
      while not QGx.Eof do begin
        GxMc:=GetSS(QGx,'工序名称');
        DList.Add(Format('%s数=ISNULL(B.%s数,0),',[GxMc,GxMc]));
        EList.Add(Format('SUM(ISNULL(%s数,0)) AS %s数,',[GxMc,GxMc]));
        FList.Add(Format('%s数=NULL,',[GxMc]));
        QGx.Next;
      end;
      QGx.Close;
      CutLastDouhao;  //去掉最后一个逗号
      DSQL.Clear;

      DSQL.Add('ALTER TABLE 生产传递单明细 DISABLE TRIGGER ALL; ');
      DSQL.Add('');
      DSQL.Add('UPDATE 生产传递单明细 ');
      DSQL.Add('SET 序号=LTRIM(序号), ');
      DSQL.AddStrings(FList);
      DSQL.Add('WHERE 生产传递单号 IN (SELECT 生产传递单号 FROM 生产传递单明细OkView WHERE 订单号 LIKE '+addYH('%'+LikeDDH+'%')+')' );
      DSQL.Add(';');

      DSQL.Add('UPDATE 生产传递单明细 ');
      DSQL.Add('  SET 序号=LTRIM(序号), ');
      DSQL.AddStrings(DList);
      DSQL.Add('FROM 生产传递单明细 A, ');
      DSQL.Add('   (SELECT FROM_ID, ');
      DSQL.AddStrings(EList);
      DSQL.Add('   FROM 生产传递单明细_生产 ');
      DSQL.Add('   WHERE 订单号 LIKE '+AddYH('%'+LikeDDH+'%') );
      DSQL.Add('   GROUP BY FROM_ID) B ');
      DSQL.Add('WHERE A.ID=B.FROM_ID ');
      DSQL.Add(';');
      DSQL.Add('ALTER TABLE 生产传递单明细 ENABLE TRIGGER ALL; ');

      CopyTo(DSQL.Text);
      RunSQL(DSQL);

    except on E: Exception do begin
      CopyTo(DSQL.Text);
      MessageError(E.Message);
    end; end;
  finally
    QGx.Free;
  end;
end;

initialization
  DSQL:=TStringList.Create;
  DList:=TStringList.Create;
  EList:=TStringList.Create;
  FList:=TStringList.Create;
  GList:=TStringList.Create;

finalization
  DSQL.Free;
  DList.Free;
  EList.Free;
  FList.Free;
  GList.Free;

End.



