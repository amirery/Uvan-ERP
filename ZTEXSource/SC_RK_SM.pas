unit SC_RK_SM;      //生产_入库扫码

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMemo, StdCtrls, AutoGrpBox, cxLabel, AutoPnl,DB,ADODB, Math, RM_e_pdf,
  RM_e_rtf, RM_class, RM_e_main, RM_e_xls, RM_DCtrl, RMD_ADO, RM_BarC, Menus;

type
  TFrmSCRKSM = class(TFrmBase)
    PnlMain: TAutoPanel;
    GrpInput: TAutoGrpBox;
    BoxTM: TcxMemo;
    GrpWait: TAutoGrpBox;
    BoxTM2: TcxMemo;
    LblWarn: TLabel;
    LblPrn: TcxLabel;
    GrpDeal: TAutoGrpBox;
    BoxTM3: TcxMemo;
    LblHint: TcxLabel;
    SCMTimer: TTimer;
    RMReport1: TRMReport;
    RMBarCodeObject1: TRMBarCodeObject;
    RMDADOComponents1: TRMDADOComponents;
    RMDialogControls1: TRMDialogControls;
    RMXLSExport1: TRMXLSExport;
    RMRTFExport1: TRMRTFExport;
    RMPDFExport1: TRMPDFExport;
    PopupMenu1: TPopupMenu;
    MnuDesign: TMenuItem;
    LblSee: TcxLabel;
    N1: TMenuItem;
    mnuAuto: TMenuItem;
    LblAutoPrint: TcxLabel;
    N2: TMenuItem;
    mnuSetisCn: TMenuItem;
    mnuSetisKm: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure LblPrnClick(Sender: TObject);
    procedure SCMTimerTimer(Sender: TObject);
    procedure BoxTMEnter(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure MnuDesignClick(Sender: TObject);
    procedure LblSeeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure mnuAutoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure LblAutoPrintClick(Sender: TObject);
    procedure mnuSetisCnClick(Sender: TObject);
    procedure mnuSetisKmClick(Sender: TObject);
  private
    { Private declarations }
    FQry:TADOQuery;
    FLZMQ:TADOQuery;
    FSumQ:TADOQuery;
    FRKMode:string;

    function GetRKMode():string;
    procedure setRKMode(Value:string);
    procedure reSizeControls;               //重新定义控件尺寸
    procedure AddTMtoWaitList(sTM:string);  //将条码加入至等待列表
    procedure ProcessCNSCRKSM(OrgTM:string);    //中国处理生产入库扫码
    procedure ProcessKMSCRKSM(OrgTM:string);   //柬埔寨处理生产入库扫码
    procedure GetLZMzxInfo(sTM:string);
    procedure GetXTMzxInfo(DDH,XTM,sLZM:string;vXS:Double);   //获取订单号+箱贴码的装箱信息
    procedure GetHZLzmMxZxInfo(DdH,LZM,HZH:string;vXS:Double;PDMode,XSisSL:Boolean);  //获取混装流转码明细装箱信息
    function MakeSMRKBatchNo(sTPH:string):string;    //生成生产扫码入库的批次号
    procedure PrintSCSMBatchData(BatchNo:string);   //打印生产扫码该批次号的数据

    procedure FreshLblAutoPrintCaption;  //刷新LblAutoPrint

    function AutoMakeSmrkToCPRkd(BatchNo:string):string;  //自动将扫码入库的数据生成入库单
    function isKmMode():Boolean;  //是不是柬埔寨模式
  public
    { Public declarations }
    POwner:TComponent;
    property RKMode:string read GetRKMode write SetRKMode ;  //入库模式
  end;

var
  FrmSCRKSM: TFrmSCRKSM;

Function SCRKSCan(Owner:TComponent=nil):Boolean;  //生产入库扫码

implementation

uses
  Sv_Data,MyPublic,Values,SC_RK_CX,ImmKeybord;

{$R *.dfm}

Function SCRKSCan(Owner:TComponent=nil):Boolean;  //扫码修改数量
begin
  FrmSCRKSM:=TFrmSCRKSM.Create(Owner);
  FrmSCRKSM.POwner:=Owner;
  Result:=FrmSCRKSM.ShowModal=mrOk;
  FrmSCRKSM.Free;
end;

{ TFrmSMedtSL }

procedure TFrmSCRKSM.BoxTMEnter(Sender: TObject);
begin
  if BoxTM.Tag=0 then begin
    BoxTM.Tag:=1;
    SimulateRightShiftPress;   //模拟右SHIFT键
  end;
  BoxTM.SelectAll;
  DisableChineseIME;       //禁止中文输入法
end;

procedure TFrmSCRKSM.ClassTimerTimer(Sender: TObject);
begin
  SetForegroundWindow(Self.Handle);
  if Self.ActiveControl<>BoxTM then begin
    if BoxTM.CanFocus then BoxTM.SetFocus;
  end;
  if Self.ActiveControl=BoxTM then begin
    BoxTM.ImeMode:=imDisable;
  end;
  DisableChineseIME;       //禁止中文输入法
end;

procedure TFrmSCRKSM.FormActivate(Sender: TObject);
begin
  inherited;
  ClassTimer.Enabled:=True;
end;

procedure TFrmSCRKSM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ClassTimer.Enabled:=False;
  EnableChineseIME;        //激活中文输入法
  inherited;
end;

procedure TFrmSCRKSM.FormCreate(Sender: TObject);
begin
  inherited;
  FQry:=CreateAdoQ(ltOptimistic);
  FLZMQ:=CreateAdoQ(ltOptimistic);
  FSumQ:=CreateAdoQ(ltOptimistic);
  FQry.SQL.Text:='SELECT * FROM 生产_入库扫码 WHERE ID=0 ';
  DisableChineseIME;       //禁止中文输入法

  RKMode:=CurSrvArea;  //入库模式
end;

procedure TFrmSCRKSM.FormDestroy(Sender: TObject);
begin
  if Assigned(FQry) then begin
    if FQry.State in [dsInsert,dsEdit] then FQry.Post;
    FQry.Free;
  end;
  if Assigned(FLZMQ) then begin
    FLZMQ.Free;
  end;
  if Assigned(FSumQ) then begin
    FSumQ.Free;
  end;
  inherited;
end;

procedure TFrmSCRKSM.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then begin
    LblPrn.OnClick(LblPrn);
  end;
end;

procedure TFrmSCRKSM.FormResize(Sender: TObject);
begin
  inherited;
  reSizeControls;  //重新定义控件尺寸
end;

procedure TFrmSCRKSM.FormShow(Sender: TObject);
begin
  inherited;
  if Get_Prop('托盘码单自动打印-'+CurSrvArea,'是')='是' then Begin
    LblAutoPrint.Tag:=1;
  end else begin
    LblAutoPrint.Tag:=0;
  end;
  FreshLblAutoPrintCaption;     //刷新LblAutoPrint
  
  reSizeControls;  //重新定义控件尺寸
end;

procedure TFrmSCRKSM.FreshLblAutoPrintCaption;     //刷新LblAutoPrint
begin
  if LblAutoPrint.Tag=1 then begin
    LblAutoPrint.Caption:='√    入库后自动打印托盘码单';
    LblAutoPrint.Style.Font.Color:=clMaroon;
  end else begin
    LblAutoPrint.Caption:='※    不打印托盘码单';
    LblAutoPrint.Style.Font.Color:=clLtGray;
  end;
end;

procedure TFrmSCRKSM.LblAutoPrintClick(Sender: TObject);
begin
  inherited;
  if LblAutoPrint.Tag=0 then begin
    LblAutoPrint.Tag:=1;
    Set_Prop('托盘码单自动打印-'+CurSrvArea,'是');
  end else begin
    LblAutoPrint.Tag:=0;
    Set_Prop('托盘码单自动打印-'+CurSrvArea,'否');
  end;
  FreshLblAutoPrintCaption;     //刷新LblAutoPrint
end;

procedure TFrmSCRKSM.LblPrnClick(Sender: TObject);
var
  sTM:string;
begin
  while BoxTM.Lines.Count>0 do begin
    sTM:=BoxTM.Lines[0];
    BoxTM.Lines.Delete(0);
    if sTM>'' then begin
      AddTMtoWaitList(sTM);  //将条码加入至等待列表
    end;
  end;
end;

procedure TFrmSCRKSM.LblSeeClick(Sender: TObject);
var
  oldE:Boolean;
begin
  inherited;
  oldE:=ClassTimer.Enabled;
  ClassTimer.Enabled:=False;
  try
    EnableChineseIME;        //激活中文输入法
    OpenSCRKCX('',isKmMode,False);  //打开生产扫码入库查询  //模式打开
  finally
    ClassTimer.Enabled:=oldE;
    DisableChineseIME;       //禁止中文输入法
  end;
end;

procedure TFrmSCRKSM.SCMTimerTimer(Sender: TObject);
var
  sTM:string;
begin
  inherited;
  if BoxTM2.Lines.Count=0 then begin
    SCMTimer.Enabled:=False;
    Exit;
  end;
  sTM:=BoxTM2.Lines.Strings[0];
  BoxTM2.Lines.Delete(0);
  if sTM='' then Exit;

  SCMTimer.Enabled:=False;
  ClassTimer.Enabled:=False;
  try
    BoxTM3.Lines.Add(sTM);
    if isKmMode=False then begin
      ProcessCNSCRKSM(sTM);   //中国处理生产入库扫码
    end else begin
      ProcessKMSCRKSM(sTM);   //柬埔寨处理生产入库扫码
    end;
  finally
    ClassTimer.Enabled:=True;
    SCMTimer.Enabled:=True;
  end;
end;

function TFrmSCRKSM.GetRKMode: string;
var
  rs:string;
begin
  rs:=FRKMode;
  if rs='' then rs:='柬埔寨';
  Result:=rs;
end;

function TFrmSCRKSM.isKmMode: Boolean;   //是不是柬埔寨模式
begin
  Result:=RKMode='柬埔寨';
end;

procedure TFrmSCRKSM.setRKMode(Value: string);
begin
  if FRKMode<>Value then FRKMode:=Value;
  Self.Caption:=Format('生产入库扫码  (模式:%s)',[FRKMode]);
end;

procedure TFrmSCRKSM.AddTMtoWaitList(sTM: string);   //将条码加入至等待列表
var
  isEMP:Boolean;
  sEMP,ss1,ss2:string;
begin
  if sTM='' then Exit;
  isEMP:=(Pos('员工码',sTM)>0) OR (Pos('EMPCODE',sTM)>0);
  if isEMP then begin
    sEMP:=GetJSONKeyValue(sTM,'员工码');
    sTM:='员工码:'+sEMP;
  end else begin
    SetStrToList(sTM,DList,',');
    while DList.Count<3 do DList.Add('');
    if isKmMode=False then begin    //如果是中国模式
      ss1:=DList.Strings[0];
      if Length(ss1)<=10 then begin
        sTM:='托盘码:'+sTM;
      end;
    end else begin    //如果是柬埔寨模式,条码格式应该为:订单号,商品码,数量
      ss2:=DList.Strings[1];
      if (Copy(ss2,1,4)='1111') or (Length(ss2)<=4) then begin    //强制规定为托盘码
        sTM:='托盘码:'+ss2;
      end;
    end;
  end;
  if sTM>'' then BoxTM2.Lines.Add(sTM);  //加入到待处理,等待处理
  SCMTimer.Enabled:=True;
end;

procedure TranTMtoDList(sTM:string;out PDmode:Boolean);  //将条码转换为列表   只拆分为3段
var
  Idx:Integer;
  sTxt,LTm:string;
begin
  sTxt:='';
  LTm:=sTM;
  DList.Clear;
  for Idx:=Length(sTM) downto 1 do begin
    if (sTM[Idx]=',') or (sTM[Idx]='}') then begin
      LTm:=Copy(sTM,1,Idx-1);
      if sTxt>'' then begin
        DList.Insert(0,sTxt);
        if DList.Count=2 then begin
          DList.Insert(0,LTm);
          sTxt:='';
          LTm:='';
          Break;
        end;
      end;
      sTxt:='';
      if sTM[Idx]='}' then Break; //{}内的内容不再解析 
    end else begin
      sTxt:=sTM[Idx]+sTxt;
      LTm:=Copy(sTM,1,Idx-1);
    end;
  end;
  if sTxt>'' then begin
    DList.Insert(0,sTxt);
  end else
  if LTm>'' then begin
    DList.Insert(0,LTm);
  end;
  PDMode:=DList.Count>1;   //是否是盘点模式
  while DList.Count<3 do DList.Add('');
end;

procedure TFrmSCRKSM.GetLZMzxInfo(sTM: string);    //获取流转码生产传递单的装箱信息
var
  LZM,HZH,sXS,DdH:string;   // ,JqM
  vXS:Integer;
  DDsl,YRsl,YEsl,ZXsl:Integer;   //订单数量,已入数量,余额数量,装箱数量
  PDMode,XSisSL:Boolean;    //是否是盘点模式,箱数字符串不是箱数,是数量
begin
  sTM:=StringReplace(sTM,';',',',[rfReplaceAll]);
  sTM:=StringReplace(sTM,'，',',',[rfReplaceAll]);
  TranTMtoDList(sTM,PDMode);  //将条码转换为列表
  LZM:=DList.Strings[0];   //条形码
  sXS:=DList.Strings[1];   //箱数
  XSisSL:=Pos('Q',sXS)>0;  //箱数字符串是本箱里的数量,不是真正的箱数
  if XSisSL=True then begin
    sXS:=StringReplace(sXS,'Q','',[rfReplaceAll]);
  end;
 // JqM:=DList.Strings[2];   //机器码,没有为空
  vXS:=Ceil(StrToFloatDef(sXS,0));
  if vXS<=0 then vXS:=1;
  if FLZMQ.Active then FLZMQ.Close;
  if FSumQ.Active then FSumQ.Close;
  FLZMQ.SQL.Text:='SELECT 流转码,混装号,订单号,花型中文名称,颜色,产品规格,数量,装箱数量 FROM 生产传递单明细OkView ';
  FLZMQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  FSumQ.SQL.Text:='SELECT SUM(ISNULL(合计数量,0)) AS 已入数量 FROM 生产_入库扫码 ';
  FSumQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  FSumQ.Open;
  FLZMQ.Open;

  if FLZMQ.RecordCount<=0 then begin
    SampleData(FQry,'码类型','无效码');
    Exit;
  end;
  HZH:=GetSS(FLZMQ,'混装号');
  if HZH='' then begin        //如果不是混装,默认
    ZXsl:=Ceil(GetFF(FLZMQ,'装箱数量'));  //装箱数量
    DDsl:=Ceil(GetFF(FLZMQ,'数量'));      //订单数量
    YRsl:=Ceil(GetFF(FSumQ,'已入数量'));
    YEsl:=DDsl-YRsl;   //余数
    if PDMode=True then begin  //如果是盘点模式,不检查是否已入超出,强制认为已入数量为0
      YEsl:=9999999;   //余数
    end;

    if XSisSL=True then begin   //如果箱数是数量
      ZXsl:=Ceil(StrToFloatDef(sXS,0));
      vXS:=1;
    end;

    COPYrecord(FLZMQ,FQry,'ID');
    SampleData(FQry,'流转码',LZM);
    SampleData(FQry,'箱数',vXS);
    if ZXsl<=0 then ZXsl:=1;
    SampleData(FQry,'装箱数量',ZXsl,0);

    if YEsl>=(vXS*Zxsl) then begin
      SampleData(FQry,'合计数量','箱数','装箱数量',0,'*');
    end else begin
      SampleData(FQry,'合计数量',YEsl,0);
      SampleData(FQry,'装箱数量','合计数量','箱数',0,'/');
    end;
    if GetFF(FQry,'合计数量')=0 then begin
      SampleData(FQry,'箱数',0);
    end;
  end else begin  //处理混装数据
    DdH:=GetSS(FLZMQ,'订单号');
    GetHZLzmMxZxInfo(DdH,LZM,HZH,vXS,PDMode,XSisSL);  //获取混装流转码明细装箱信息
  end;
end;

procedure TFrmSCRKSM.GetXTMzxInfo(DDH,XTM,sLZM: string;vXS:Double);    //获取订单号+箱贴码的装箱信息
var
  HZH:string;   // ,JqM
  DDsl,YRsl,YEsl,ZXsl:Integer;   //订单数量,已入数量,余额数量,装箱数量
  PDMode:Boolean;  //是否是盘点模式
begin
  PDMode:=False;  //不是盘点模式
  while Copy(XTM,1,1)='0' do Delete(XTM,1,1);
  if vXS<=0 then vXS:=1;
  if FLZMQ.Active then FLZMQ.Close;
  if FSumQ.Active then FSumQ.Close;
  FLZMQ.SQL.Text:='SELECT 流转码,混装号,订单号,产品编号,花型中文名称,颜色,产品规格,数量,装箱数量 FROM 生产传递单明细OkView ';
  FLZMQ.SQL.Add('WHERE 订单号='+addYH(DDH)+' AND 产品编号='+addYH(XTM) );
  FSumQ.SQL.Text:='SELECT SUM(ISNULL(合计数量,0)) AS 已入数量 FROM 生产_入库扫码 ';
  FSumQ.SQL.Add('WHERE 流转码='+addYH(sLZM));   //sLZM格式"16061->082614"
  FSumQ.Open;
  FLZMQ.Open;

  if FLZMQ.RecordCount<=0 then begin
    SampleData(FQry,'码类型','无效码');
    Exit;
  end;
  HZH:=GetSS(FLZMQ,'混装号');
  if HZH='' then begin        //如果不是混装,默认
    FLZMQ.First;
    DDsl:=0;
    ZXsl:=0;
    while not FLZMQ.Eof do begin
      DDSL:=DDSL+Ceil(GetFF(FLZMQ,'数量'));   //订单数量
      if ZXsl=0 then ZXsl:=Ceil(GetFF(FLZMQ,'装箱数量'));  //装箱数量
      FLZMQ.Next;
    end;
    FLZMQ.First;
    if ZXsl<=0 then ZXsl:=1;
    YRsl:=Ceil(GetFF(FSumQ,'已入数量'));
    YEsl:=DDsl-YRsl;   //余数
    if PDMode=True then begin  //如果是盘点模式,不检查是否已入超出,强制认为已入数量为0
      YEsl:=9999999;   //余数
    end;

    COPYrecord(FLZMQ,FQry,'ID');
    SampleData(FQry,'流转码',sLZM);
    SampleData(FQry,'箱数',vXS);
    SampleData(FQry,'装箱数量',ZXsl,0);

    if YEsl>=(vXS*Zxsl) then begin
      SampleData(FQry,'合计数量','箱数','装箱数量',0,'*');
    end else begin
      SampleData(FQry,'合计数量',YEsl,0);
      SampleData(FQry,'装箱数量','合计数量','箱数',0,'/');
      BoxTM3.Lines.Add(Format('%s已入%d,数量超出,禁止入库!',[sLZM,YRsl]));
      WriteLog(Format('%s已入%d,数量超出,禁止入库!',[sLZM,YRsl]));
    end;
    if GetFF(FQry,'合计数量')=0 then begin
      SampleData(FQry,'箱数',0);
    end;
  end else begin  //处理混装数据
    GetHZLzmMxZxInfo(DdH,sLZM,HZH,vXS,PDMode,False);  //获取混装流转码明细装箱信息
  end;
end;

procedure TFrmSCRKSM.GetHZLzmMxZxInfo(DdH,LZM,HZH:string;vXS:Double;PDMode,XSisSL:Boolean);    //获取混装流转码明细装箱信息
var
  DDsl,YRsl,YEsl,Zxsl,hjZxsl:Integer;   //订单数量,已入数量,余额数量,装箱数量
  ZxDsp,allGG,sGG:string;
begin
  if FLZMQ.Active then FLZMQ.Close;
  if FSumQ.Active then FSumQ.Close;
  FLZMQ.SQL.Text:='SELECT 流转码,混装号,订单号,花型中文名称,颜色,产品规格,数量,装箱数量 FROM 生产传递单明细OkView ';
  FLZMQ.SQL.Add('WHERE 订单号='+addYH(DdH));
  FLZMQ.SQL.Add('  AND 混装号='+addYH(HZH));
  FLZMQ.SQL.Add('ORDER BY 序号');
  FSumQ.SQL.Text:='SELECT SUM(ISNULL(合计数量,0)) AS 已入数量 FROM 生产_入库扫码 ';
  FSumQ.SQL.Add('WHERE 订单号='+addYH(DdH));
  FSumQ.SQL.Add('  AND 混装号='+addYH(HZH));
  FSumQ.Open;
  FLZMQ.Open;

  DDsl:=0;
  ZxDsp:='';
  allGG:='';
  hjZxsl:=0;
  FLZMQ.First;
  while not FLZMQ.Eof do begin
    DDsl:=DDsl+GetII(FLZMQ,'数量');
    Zxsl:=GetII(FLZMQ,'装箱数量');
    if XSisSL=True then Zxsl:=Ceil(vXS);  //箱数是数量
    sGG:=Format('%s*%d',[GetSS(FLZMQ,'产品规格'),Zxsl]);
    if ZxDsp>'' then ZxDsp:=ZxDsp+'+';
    ZxDsp:=ZxDsp+InttoStr(ZXsl);
    hjZxsl:=hjZxsl+Zxsl;
    if allGG>'' then allGG:=allGG+'+';
    allGG:=allGG+sGg;
    FLZMQ.Next;
  end;
  FLZMQ.First;

  YRsl:=Ceil(GetFF(FSumQ,'已入数量'));
  YEsl:=DDsl-YRsl;   //余数
  if PDMode=True then begin  //如果是盘点模式,不检查是否已入超出,强制认为已入数量为0
    YEsl:=9999999;   //余数
  end;

  COPYrecord(FLZMQ,FQry,'ID');
  SampleData(FQry,'流转码',LZM);
  SampleData(FQry,'混装号',HZH);
  SampleData(FQry,'装箱描述',ZxDsp);
  SampleData(FQry,'产品规格',allGG);
  if XSisSL=False then begin
    SampleData(FQry,'箱数',vXS);
  end else begin
    SampleData(FQry,'箱数',1);
  end;
  SampleData(FQry,'装箱数量',hjZxsl,0);

  if YEsl>=(vXS*hjZxsl) then begin
    SampleData(FQry,'合计数量','箱数','装箱数量',0,'*');
  end else begin
    SampleData(FQry,'合计数量',YEsl,0);
    SampleData(FQry,'装箱数量','合计数量','箱数',0,'/');
  end;
  if GetFF(FQry,'合计数量')=0 then begin
    SampleData(FQry,'箱数',0);
  end;

end;

function TFrmSCRKSM.MakeSMRKBatchNo(sTPH:string): string;   //生成生产扫码入库的批次号
var
  DDH,BatchNo,Cond,PcTXM:string;
begin
  Cond:='主机='+addYH(GetComputerName())+' AND ISNULL(批次号,SPACE(0))=SPACE(0)';
  DDH:=GetFldValue('生产_入库扫码','订单号',Cond,'ID');
  if DDH='' then DDH:=FormatDateTime('yymmdd',Date);
  BatchNo:=GetNextMaxNo('生产_入库扫码','批次号',DDH+'-',3);   //批次号或板次号
  BatchNo:=StringReplace(BatchNo,'--','-',[rfReplaceAll]);
  PcTXM:=GetNextEan13Code('生产_入库扫码','批次条码','60');  //获取表中下一个连续的条形码
  DSQL.Clear;
  DSQL.Add(Format('UPDATE 生产_入库扫码 SET 批次号=''%s'',批次条码=''%s'',托盘号=''%s''',[BatchNo,PcTXM,sTPH]));
  DSQL.Add('WHERE '+Cond);
  RunSQL(DSQL);   //更新新的批次号
  Result:=BatchNo;
end;

procedure TFrmSCRKSM.mnuAutoClick(Sender: TObject);
begin
  inherited;
  if MnuAuto.Checked then begin
    SetINI('启动后','自动打开的模块','--'+Self.ClassName,'');
  end else begin
    SetINI('启动后','自动打开的模块',Self.ClassName,'');
  end;
end;

procedure TFrmSCRKSM.MnuDesignClick(Sender: TObject);
var
  oldE:Boolean;
  sRpt:string;
begin
  oldE:=ClassTimer.Enabled;
  ClassTimer.Enabled:=False;
  try
    sRpt:='Report\入库扫码码单.rmf';
    if isKmMode=True then begin
      sRpt:='Report\入库扫码码单-柬埔寨.rmf';
    end;
    if FileExists(sRpt)=False then begin
      CopyTo(ExtractFileName(sRpt));
    end else begin
      RMReport1.Clear;
      RMReport1.LoadFromFile(sRpt);
    end;
    RMReport1.DesignReport;
  finally
    ClassTimer.Enabled:=oldE;
  end;
end;

procedure TFrmSCRKSM.mnuSetisCnClick(Sender: TObject);
begin
  inherited;
  RKMode:=TMenuItem(Sender).Hint;
end;

procedure TFrmSCRKSM.mnuSetisKmClick(Sender: TObject);
begin
  inherited;
  RKMode:=TMenuItem(Sender).Hint;
end;

procedure TFrmSCRKSM.PopupMenu1Popup(Sender: TObject);
var
  AutoFrmClass:string;
begin
  inherited;
  AutoFrmClass:=GetINI('启动后','自动打开的模块','');
  MnuAuto.Checked:=(Self.ClassName=AutoFrmClass);
  mnuSetisCn.Checked:=RKMode='中国';
  mnuSetisKm.Checked:=RKMode='柬埔寨';
end;

procedure TFrmSCRKSM.PrintSCSMBatchData(BatchNo: string);      //打印生产扫码该批次号的数据
var
  sRpt:string;
begin
  AddPrnTask('生产_入库扫码',BatchNo);
  sRpt:='Report\入库扫码码单.rmf';
  if isKmMode=True then begin
    sRpt:='Report\入库扫码码单-柬埔寨.rmf';
  end;
  if FileExists(sRpt)=False then begin
    CopyTo(ExtractFileName(sRpt));
    RMReport1.DesignReport;
  end else begin
    RMReport1.Clear;
    RMReport1.LoadFromFile(sRpt);
    RMReport1.ShowPrintDialog:=False;  //是否显示打印对话框
    RMReport1.PrepareReport;
    if RMReport1.PrintReport()=True then begin
    end;
  end;
end;

procedure SplitOrgTMtoGList(OrgTM:string);  //将sOrgTM拆分或换算成流转码
var
  Pat,Idx:Integer;
  sIDSL,sID,sSL,sLZM:string;
begin
  GList.Clear;
  Pat:=Pos('P|',OrgTM);
  if Pat=0 then begin
    GList.Add(OrgTM);
    Exit;
  end else begin
    OrgTM:=StringReplace(OrgTM,'P|','',[rfIgnoreCase]);
    SetStrToList(OrgTM,EList,',');
    for Idx:=0 to EList.Count-1 do begin
      sIDSL:=StringReplace(EList.Strings[Idx],'"','',[rfReplaceAll, rfIgnoreCase]);
      Pat:=Pos(':',sIDSL);
      if Pat>0 then begin
        sID:=Copy(sIDSL,1,Pat-1);
        sSL:=Copy(sIDSL,Pat+1,Length(sIDSL));
        sLZM:=GetFldValue('生产传递单明细','流转码','ID='+sID);
        GList.Add(Format('%s,Q%s',[sLZM,sSL]));
      end else begin   //正常情况下没有ELSE
        sID:=sIDSL;
        sLZM:=GetFldValue('生产传递单明细','流转码','ID='+sID);
        GList.Add(sLZM);
      end;
    end;
  end;
end;

procedure TFrmSCRKSM.ProcessCNSCRKSM(OrgTM: string);    //处理生产入库扫码
var
  isEMP,isTPM:Boolean;    //是员工码,是托盘码
  BatchNo,sTM,sTPH:string;
  Idx:Integer;
begin  //,,订单号,花型中文名称,颜色,产品规格,装箱数量,箱数,合计数量,,,,批次号
  isEMP:=(Pos('员工码',OrgTM)>0) OR (Pos('EMPCODE',OrgTM)>0);
  isTPM:=(Pos('托盘码',OrgTM)>0) OR (Pos('TPM',OrgTM)>0);
  if (isEMP=False) and (isTPM=False) then begin
    if Length(OrgTM)<3 then Exit;
    try
      if FQry.State in [dsInsert,dsEdit] then FQry.Post;
      if FQry.Active then FQry.Close;
      SplitOrgTMtoGList(OrgTM);  //将sOrgTM拆分或换算成流转码
      FQry.Open;

      for Idx:=0 to GList.Count-1 do begin
        sTM:=GList.Strings[Idx];
        FQry.Append;
        SampleData(FQry,'原始条码',OrgTM);
        SampleData(FQry,'流转码',sTM);
        SampleData(FQry,'日期',Now,True);
        SampleData(FQry,'扫码人',PUserName);
        SampleData(FQry,'主机',GetComputerName());
        if isEMP=True then begin
          SampleData(FQry,'码类型','员工码');
        end else begin
          SampleData(FQry,'码类型','流转码');
        end;
        if isEMP=False then begin
          GetLZMzxInfo(sTM);  //获取流转码生产传递单的装箱信息
        end;
        if FQry.State in [dsInsert,dsEdit] then FQry.Post;
      end;
    except on E: Exception do
      BoxTM3.Lines.Add('错误:'+E.Message);
    end;
  end;

  if isTPM=True then begin  //如果是员工码,生成批次号,并打印该批次号
    sTPH:=StringReplace(OrgTM,'托盘码:','',[]);
    sTPH:=StringReplace(sTPH,'TPM:','',[]);
    SetStrToList(sTPH,FList,',');
    if FList.Count=0 then FList.Add('');
    sTPH:=FList.Strings[0];
    BatchNo:=MakeSMRKBatchNo(sTPH);    //生产扫码入库的批次号
    if LblAutoPrint.Tag=1 then PrintSCSMBatchData(BatchNo);   //打印生产扫码该批次号的数据
  end;
end;

procedure SplitKMTMtoGList(OrgTM:string;Out DDH,XTM:string; out vXS:Double);  //将KMTM拆分或换算
begin
  EList.Clear;
  SetStrToList(OrgTM,EList,',');   //数据格式: 16061,086261,1
  while EList.Count<3 do EList.Add('');
  DDH:=EList.Strings[0];   //订单号  16061
  XTM:=EList.Strings[1];   //箱贴码  086261
  vXS:=StrToFloatDef(EList.Strings[2],1);  //输入的箱数 1 或 0.5(半箱)
end;

procedure TFrmSCRKSM.ProcessKMSCRKSM(OrgTM: string);     //柬埔寨处理生产入库扫码
var
  isEMP,isTPM:Boolean;    //是员工码,是托盘码
  DDH,XTM:string;         //订单号,箱贴码
  vXS:Double;       // 输入的箱数
  BatchNo,sLZM,sTPH,Rkdh:string;
begin  //,,订单号,花型中文名称,颜色,产品规格,装箱数量,箱数,合计数量,,,,批次号
  isEMP:=(Pos('员工码',OrgTM)>0) OR (Pos('EMPCODE',OrgTM)>0);
  isTPM:=(Pos('托盘码',OrgTM)>0) OR (Pos('TPM',OrgTM)>0);
  if (isEMP=False) and (isTPM=False) then begin
    if Length(OrgTM)<3 then Exit;
    try
      if FQry.State in [dsInsert,dsEdit] then FQry.Post;
      if FQry.Active then FQry.Close;
      SplitKMTMtoGList(OrgTM,DDH,XTM,vXS);  //将sOrgTM拆分或换算成流转码
      FQry.Open;

      sLZM:=Format('%s->%s',[DDH,XTM]);
      FQry.Append;
      SampleData(FQry,'原始条码',OrgTM);
      SampleData(FQry,'流转码',sLZM);
      SampleData(FQry,'日期',Now,True);
      SampleData(FQry,'扫码人',PUserName);
      SampleData(FQry,'主机',GetComputerName());
      if isEMP=True then begin
        SampleData(FQry,'码类型','员工码');
      end else begin
        SampleData(FQry,'码类型','箱贴码');
      end;
      if isEMP=False then begin
        GetXTMzxInfo(DDH,XTM,sLZM,vXS);    //获取订单号+箱贴码的装箱信息
      end;
      if FQry.State in [dsInsert,dsEdit] then FQry.Post;

    except on E: Exception do
      BoxTM3.Lines.Add('错误:'+E.Message);
    end;
  end;

  if isTPM=True then begin  //如果是员工码,生成批次号,并打印该批次号
    sTPH:=StringReplace(OrgTM,'托盘码:','',[]);
    sTPH:=StringReplace(sTPH,'TPM:','',[]);
    SetStrToList(sTPH,FList,',');
    if FList.Count=0 then FList.Add('');
    sTPH:=FList.Strings[0];
    BatchNo:=MakeSMRKBatchNo(sTPH);    //生产扫码入库的批次号
    if LblAutoPrint.Tag=1 then PrintSCSMBatchData(BatchNo);   //打印生产扫码该批次号的数据
    if isKmMode=True then begin      // 柬埔寨
      Rkdh:=AutoMakeSmrkToCPRkd(BatchNo);  //自动将扫码入库的数据生成入库单
      BoxTM3.Lines.Add(Format('已自动将扫码数据生成入库单:%s',[Rkdh]));
    end;
  end;
end;

function TFrmSCRKSM.AutoMakeSmrkToCPRkd(BatchNo: string): string;    //自动将扫码入库的数据生成入库单
var
  BillNo,sLeft,MTbl,MKey,uuidFld,DDH,Cpbh,Lzm,sMC:string;
  Rkd,RkdMx:TADOQuery;
  smMX,ctdMX:TADOQuery;
  Cnt:Integer;
  slHJ:Double;
  gsTT,ckMC:string;
begin
  if isKmMode=False then begin
    gsTT:='绿岸';
    ckMC:='绿岸成品库';
  end else begin
    gsTT:='UAN';
    ckMC:='UAN成品库';
  end;
  MTbl:='仓库_成品入库单';
  MKey:='入库单号';
  uuidFld:='RKUUID';
  BillNo:='';
  smMX:=CreateAdoQ();
  ctdMX:=CreateAdoQ();
  Rkd:=CreateAdoQ(ltOptimistic);    //实时保存
  RkdMx:=CreateAdoQ(ltOptimistic);  //实时保存
  try
    smMX.SQL.Add('SELECT 订单号,产品编号,流转码,托盘号,装箱数量,SUM(ISNULL(箱数,0)) as 箱数,SUM(ISNULL(合计数量,0)) AS 合计数量 ');
    smMX.SQL.Add('	FROM 生产_入库扫码 ');
    smMX.SQL.Add('	WHERE 批次号='+AddYH(BatchNo));
    smMX.SQL.Add('	  AND CHARINDEX(码类型,''流转码,箱贴码'')>0');
    smMX.SQL.Add('	GROUP BY 订单号,产品编号,流转码,托盘号,装箱数量');

    Rkd.SQL.Add('SELECT * FROM '+MTbl+' WHERE ID=0 ');
    RkdMx.SQL.Add('SELECT * FROM '+MTbl+'明细 WHERE ID=0 ORDER BY 序号 ');
    smMX.Open;
    Rkd.Open;
    RkdMx.Open;
    if smMX.RecordCount>0 then begin
      sLeft:='C'+FormatDatetime('yymm',Date);
      BillNo:=GetNextMaxNo(MTbl,MKey,sLeft,4);
      Rkd.Append;
      SampleData(Rkd,MKey,BillNo);
      SampleData(Rkd,'日期',Now,True);
      SampleData(Rkd,'产品类型','成品');
      SampleData(Rkd,'送货日期',Now,True);
      SampleData(Rkd,'公司抬头',gsTT);
      SampleData(Rkd,'仓库名称',ckMC);
      SampleData(Rkd,'部门名称',PBmmc);
      SampleData(Rkd,'制单员名称',PUserName);
      if Rkd.State in [dsInsert,dsEdit] then Rkd.Post;

      Cnt:=0;
      slHJ:=0;
      DList.Clear;
      EList.Clear;
      smMX.First;
      while not smMX.Eof do begin
        Inc(Cnt);
        DDH:=GetSS(smMX,'订单号');
        Cpbh:=GetSS(smMX,'产品编号');
        Lzm:=GetSS(smMX,'流转码');
        if ctdMX.Active then ctdMX.Close;
        ctdMX.SQL.Text:='SELECT TOP 1 * FROM 生产传递单明细OKView ';
        ctdMX.SQL.Add('WHERE (1=1)');
        if Pos('->',Lzm)>0 then begin
          ctdMX.SQL.Add('  AND 订单号='+AddYH(DDH));
          ctdMX.SQL.Add('  AND 产品编号='+AddYH(Cpbh));
        end else begin
          ctdMX.SQL.Add('  AND 流转码='+AddYH(Lzm));
        end;
        try
          ctdMX.Open;
        except on E: Exception do
          MessageError(E.Message+#13+ctdMX.SQL.Text);
        end;
        RkdMx.Append;
        CopyRecord(smMX,RkdMx,'ID');
        if ctdMX.Active and (ctdMX.RecordCount>0) then begin
          CopyRecord(ctdMX,RkdMx,'订单号,产品编号,流转码,托盘号,装箱数量,箱数,合计数量,ID');
          SampleData(RkdMx,'FROMID',ctdMX,'ID');
          SampleData(RkdMx,'CTDMXID',ctdMX,'ID');
          SampleData(RkdMx,'业务员',ctdMX,'业务员名称');
        end else begin
          BoxTM3.Lines.Add(Format('%s没有传递单明细数据',[Lzm]));
        end;
        SampleData(RkdMx,uuidFld,GetUUID);   //选择复制数据
        SampleData(RkdMx,MKey,BillNo);
        SampleData(RkdMx,'序号',LeftWith0(Cnt,4));
        SampleData(RkdMx,'日期',Now,True);
        SampleData(RkdMx,'订单号',smMX,'订单号');
        SampleData(RkdMx,'流转码',smMX,'流转码');
        SampleData(RkdMx,'数量',smMX,'合计数量');
        SampleData(RkdMx,'结算数量',smMX,'合计数量');
        SampleData(RkdMx,'箱数',smMX,'箱数');
        SampleData(RkdMx,'每箱数量',smMX,'装箱数量');
        SampleData(RkdMx,'库位',smMX,'托盘号');

        RkdMx.Post;

        DDH:=GetSS(smMX,'订单号');
        sMC:=GetSS(smMX,'花型中文名称');
        slHJ:=slHJ+GetFF(smMX,'合计数量');

        if (DDH>'') and (DList.IndexOf(DDH)=-1) then DList.Add(DDH);
        if (sMC>'') and (EList.IndexOf(sMC)=-1) then EList.Add(sMC);

        smMX.Next;
      end;

      //订单号,品名简述,合计数量
      SampleData(Rkd,'订单号',ListToString(DList,','));
      SampleData(Rkd,'品名简述',ListToString(EList,','));
      SampleData(Rkd,'合计数量',slHJ);
      if Rkd.State in [dsInsert,dsEdit] then Rkd.Post;

      DSQL.Text:=Format('UPDATE 生产_入库扫码 SET 成品入库单号=''%s'' WHERE 批次号=''%s''',[BillNo,BatchNo]);
      RunSQL(DSQL);

    end else begin
      BillNo:=Format('批次号:%s没有扫码数据',[BatchNo]);
    end;
  finally
    smMX.Free;
    ctdMX.Free;
    Rkd.Free;
    RkdMx.Free;
  end;
  Result:=BillNo;

end;


procedure TFrmSCRKSM.reSizeControls;  //重新定义控件尺寸
begin
  GrpWait.Height:=LblHint.Top-GrpWait.Top-8;
  GrpDeal.Height:=LblHint.Top-GrpDeal.Top-8; 
end;

end.
