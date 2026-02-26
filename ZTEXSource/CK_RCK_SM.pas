unit CK_RCK_SM;      //仓库_入出库扫码

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMemo, StdCtrls, AutoGrpBox, cxLabel, AutoPnl,DB,ADODB, Math, RM_e_pdf,
  RM_e_rtf, RM_class, RM_e_main, RM_e_xls, RM_DCtrl, RMD_ADO, RM_BarC, Menus,
  TypePublic, cxListBox;

type
  TFrmCKRCKSM = class(TFrmBase)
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
    MnuOpenFirst: TMenuItem;
    LblType: TcxLabel;
    GrpBill: TAutoGrpBox;
    BoxBill: TcxListBox;
    N1: TMenuItem;
    mnuOpenLast: TMenuItem;
    N3: TMenuItem;
    mnuSeeSmrec: TMenuItem;
    N2: TMenuItem;
    MnuAuto: TMenuItem;
    MsgPnl: TAutoPanel;
    procedure FormCreate(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure LblPrnClick(Sender: TObject);
    procedure SCMTimerTimer(Sender: TObject);
    procedure BoxTMEnter(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure LblTypeClick(Sender: TObject);
    procedure BoxBillClick(Sender: TObject);
    procedure MnuOpenFirstClick(Sender: TObject);
    procedure mnuOpenLastClick(Sender: TObject);
    procedure mnuSeeSmrecClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MnuAutoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FSMType:TCkSMType;
    FQry:TADOQuery;
    FLZMQ:TADOQuery;
    FSumQ:TADOQuery;

    procedure SetSMType(Value:TCkSMType);
    function SMTypeName():string;   //返回扫码类型的中文名称
    procedure reSizeControls;               //重新定义控件尺寸
    procedure AddTMtoWaitList(sTM:string);  //将条码加入至等待列表
    procedure ProcessSCRKSM(sTM:string);    //处理仓库入出库扫码
    procedure SetFLZMQsql(LZM:string;out DDH,HzH:string); overload;       //设置数据集 FLZMQ的SQL脚本
    procedure SetFLZMQsql(DDH,HzH:string); overload;   //设置数据集 FLZMQ的SQL脚本
    procedure SetFSumQsql(LZM:string);                 //设置数据集 FSumQ的SQL脚本
    procedure GetLZMzxInfo(DdH,LZM:string;vXS:Integer);
    procedure GetHZLzmMxZxInfo(DdH,LZM,HZH:string;vXS:Integer);  //获取混装流转码明细装箱信息
    function MakeSMRKBatchNo():string;    //生成生产扫码入出库的批次号
    function MakeRCKBillData(BatchNo:string):string;   //根据批次号生成入出库单数据并返回入出库单号
    function MakeCPRkdData(BatchNo:string):string;  //生成成品入库单数据
    function MakeCPCkdData(BatchNo:string):string;  //生成成品入库单数据
    procedure CopySCSMData(plM:string);  //复制生产扫码批次号的批次数据
  public
    { Public declarations }
    POwner:TComponent;
    property SMType:TCkSMType read FSMType write SetSMType;
  end;

var
  FrmCKRCKSM: TFrmCKRCKSM;

Function CKRCKSCan(vSMType:TCkSMType=smCPRK;Owner:TComponent=nil):Boolean;  //仓库入出库扫码

implementation

uses
  Sv_Data,MyPublic,Values,CPRkdEdt,CPCkdEdt,CK_RCK_CX, ImmKeybord;

{$R *.dfm}

Function CKRCKSCan(vSMType:TCkSMType=smCPRK;Owner:TComponent=nil):Boolean;  //仓库入出库扫码
begin
  FrmCKRCKSM:=TFrmCKRCKSM.Create(Owner);
  FrmCKRCKSM.POwner:=Owner;
  FrmCKRCKSM.SMType:=vSMType;
  Result:=FrmCKRCKSM.ShowModal=mrOk;
  FrmCKRCKSM.Free;
end;

procedure TranTMtoDList(sTM:string;out LZM:string;out vXS:Integer);  //将条码转换为列表   只拆分为3段
var
  Idx:Integer;
  sTxt,LTm:string;
begin
  sTM:=StringReplace(sTM,';',',',[rfReplaceAll]);
  sTM:=StringReplace(sTM,'，',',',[rfReplaceAll]);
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
  while DList.Count<3 do DList.Add('');
  LZM:=DList.Strings[0];
  vXS:=Ceil(StrToFloatDef(DList.Strings[1],0));   //向上取整
  if vXS<=0 then vXS:=1;
end;

procedure TFrmCKRCKSM.reSizeControls;  //重新定义控件尺寸
begin
  GrpWait.Height:=LblHint.Top-GrpWait.Top-8;
  GrpDeal.Height:=LblHint.Top-GrpDeal.Top-8; 
end;

procedure TFrmCKRCKSM.BoxBillClick(Sender: TObject);
var
  Kdx:Integer;
  sItem,sNo:string;
begin
  inherited;
  Kdx:=BoxBill.ItemIndex;
  if Kdx=-1 then Exit;
  sItem:=BoxBill.Items[Kdx];
  if Pos('入库单号:',sItem)>0 then begin
    sNo:=Copy(sItem,Length('入库单号:')+1,Length(sItem));
    OpenCPRkdEdt(sNo);
  end else begin
    sNo:=Copy(sItem,Length('出库单号:')+1,Length(sItem));
    OpenCPCkdEdt(sNo);
  end;
end;

procedure TFrmCKRCKSM.BoxTMEnter(Sender: TObject);
begin
  if BoxTM.Tag=0 then begin
    BoxTM.Tag:=1;
    SimulateRightShiftPress;   //模拟右SHIFT键
  end;
  BoxTM.SelectAll;
  DisableChineseIME;       //禁止中文输入法
end;

procedure TFrmCKRCKSM.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  if Self.ActiveControl<>BoxTM then begin
    if BoxTM.CanFocus then BoxTM.SetFocus;
  end;
  BoxTM.ImeMode:=imDisable;
  DisableChineseIME;       //禁止中文输入法
end;

procedure TFrmCKRCKSM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  EnableChineseIME;        //激活中文输入法
  inherited;
end;

procedure TFrmCKRCKSM.FormCreate(Sender: TObject);
begin
  inherited;
  FQry:=CreateAdoQ(ltOptimistic);
  FLZMQ:=CreateAdoQ(ltOptimistic);
  FSumQ:=CreateAdoQ(ltOptimistic);
  FQry.SQL.Text:='SELECT * FROM 仓库_扫码日志 WHERE ID=0 ';
  DisableChineseIME;       //禁止中文输入法
end;

procedure TFrmCKRCKSM.FormDestroy(Sender: TObject);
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

procedure TFrmCKRCKSM.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then begin
    LblPrn.OnClick(LblPrn);
  end;
end;

procedure TFrmCKRCKSM.FormResize(Sender: TObject);
begin
  inherited;
  reSizeControls;  //重新定义控件尺寸
end;

procedure TFrmCKRCKSM.FormShow(Sender: TObject);
begin
  inherited;
  reSizeControls;  //重新定义控件尺寸
end;

procedure TFrmCKRCKSM.LblPrnClick(Sender: TObject);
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

procedure TFrmCKRCKSM.LblTypeClick(Sender: TObject);
begin
  inherited;
  case SMType of
    smCPRK: SMType:=smCPCK;
    smCPCK: SMType:=smCPRK;
  end;
end;       

procedure TFrmCKRCKSM.SetFLZMQsql(LZM: string;out DDH,HzH:string);            //设置数据集 FLZMQ的SQL脚本
begin
  if FLZMQ.Active then FLZMQ.Close;
  if FSumQ.Active then FSumQ.Close;
  FLZMQ.SQL.Text:='SELECT 流转码,混装号,订单号,花型中文名称,颜色,产品规格,数量,装箱数量 FROM 生产传递单明细OkView ';
  FLZMQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  FLZMQ.SQL.Add('ORDER BY 序号');
  if SMType=smCPRK then begin   //成品入库扫码
    FSumQ.SQL.Text:='SELECT SUM(ISNULL(结算数量,0)) AS 已扫数量 FROM 仓库_成品入库单明细 ';
    FSumQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  end else begin           //成品出库扫码
    FSumQ.SQL.Text:='SELECT SUM(ISNULL(结算数量,0)) AS 已扫数量 FROM 仓库_成品出库单明细 ';
    FSumQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  end;
  FSumQ.Open;
  FLZMQ.Open;
  DDH:=GetSS(FLZMQ,'订单号');
  HzH:=GetSS(FLZMQ,'混装号');
end;

procedure TFrmCKRCKSM.SetFLZMQsql(DDH, Hzh: string);       //设置数据集 FLZMQ的SQL脚本
begin
  if FLZMQ.Active then FLZMQ.Close;
  if FSumQ.Active then FSumQ.Close;
  FLZMQ.SQL.Text:='SELECT 流转码,混装号,订单号,花型中文名称,颜色,产品规格,数量,装箱数量 FROM 生产传递单明细OkView ';
  FLZMQ.SQL.Add('WHERE 订单号='+addYH(DdH));
  FLZMQ.SQL.Add('  AND 混装号='+addYH(HZH));
  FLZMQ.SQL.Add('ORDER BY 序号');
  FLZMQ.Open;
end;

procedure TFrmCKRCKSM.SetFSumQsql(LZM: string);
begin
  if FSumQ.Active then FSumQ.Close;
  if SMType=smCPRK then begin   //成品入库扫码
    FSumQ.SQL.Text:='SELECT SUM(ISNULL(结算数量,0)) AS 已扫数量 FROM 仓库_成品入库单明细 ';
    FSumQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  end else begin           //成品出库扫码
    FSumQ.SQL.Text:='SELECT SUM(ISNULL(结算数量,0)) AS 已扫数量 FROM 仓库_成品出库单明细 ';
    FSumQ.SQL.Add('WHERE 流转码='+addYH(LZM));
  end;
  FSumQ.Open;
end;

procedure TFrmCKRCKSM.SetSMType(Value: TCkSMType);
begin
  if FSMType<>Value then FSMType:=Value;
  case FSMType of
    smCPRK:
      begin
        LblType.Caption:='入库扫码(切换)';
        LblType.Style.Color:=clLime;
        Self.Caption:='仓库入库扫码';
        LblPrn.Caption:='立即入库扫码';
        LblPrn.Style.Font.Color:=clBlue;
        LblPrn.Style.Color:=clLime;
        GrpBill.Caption:='已生成的入库单据号';
      end;
    smCPCK:
      begin
        LblType.Caption:='出库扫码(切换)';
        LblType.Style.Color:=clYellow;
        Self.Caption:='仓库出库扫码';
        LblPrn.Caption:='立即出库扫码';
        LblPrn.Style.Font.Color:=clRed;
        LblPrn.Style.Color:=clYellow;
        GrpBill.Caption:='已生成的出库单据号';
      end;
  end;
end;

function TFrmCKRCKSM.SMTypeName: string;  //返回扫码类型的中文名称
begin
  case SMType of
    smCPRK: Result:='成品入库';
    smCPCK: Result:='成品出库';
    else Result:='成品入库';
  end;
end;

procedure TFrmCKRCKSM.GetLZMzxInfo(DdH,LZM:string;vXS:Integer);    //获取流转码生产传递单的装箱信息
var
  DDsl,YRsl,YEsl,ZXsl:Integer;   //订单数量,已扫数量,余额数量,装箱数量
begin
  if FQry.Active=False then FQry.Open;
  FQry.Append;
  SampleData(FQry,'类型',SMTypeName);
  SampleData(FQry,'流转码',LZM);
  SampleData(FQry,'日期',Now,True);
  SampleData(FQry,'扫码人',PUserName);
  SampleData(FQry,'主机',GetComputerName());
  SampleData(FQry,'码类型','流转码');
  SampleData(FQry,'库位','');
  if FLZMQ.RecordCount<=0 then begin
    SampleData(FQry,'码类型','无效码');
  end else begin
    ZXsl:=Ceil(GetFF(FLZMQ,'装箱数量'));  //装箱数量
    DDsl:=Ceil(GetFF(FLZMQ,'数量'));      //订单数量
    YRsl:=Ceil(GetFF(FSumQ,'已扫数量'));
    YEsl:=DDsl-YRsl;   //余数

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
  end;
  try
    FQry.Post;
  except on E: Exception do
    BoxTM3.Lines.Add('错误:'+E.Message);
  end;
end;

procedure TFrmCKRCKSM.GetHZLzmMxZxInfo(DdH,LZM,HzH:string;vXS:Integer);    //获取混装流转码明细装箱信息
var
  DDsl,YRsl,YEsl,Zxsl:Integer;   //订单数量,已扫数量,余额数量,装箱数量
begin
  if FQry.Active=False then FQry.Open;
  FLZMQ.First;
  while not FLZMQ.Eof do begin
    LZM:=GetSS(FLZMQ,'流转码');
    SetFSumQsql(LZM);  //重新根据LZM打开FSumQ
    FQry.Append;
    SampleData(FQry,'类型',SMTypeName);
    SampleData(FQry,'流转码',LZM);
    SampleData(FQry,'日期',Now,True);
    SampleData(FQry,'扫码人',PUserName);
    SampleData(FQry,'主机',GetComputerName());
    SampleData(FQry,'码类型','流转码');
    SampleData(FQry,'库位','');
    SampleData(FQry,'混装号',HZH);

    ZXsl:=Ceil(GetFF(FLZMQ,'装箱数量'));  //装箱数量
    DDsl:=Ceil(GetFF(FLZMQ,'数量'));      //订单数量
    YRsl:=Ceil(GetFF(FSumQ,'已扫数量'));
    YEsl:=DDsl-YRsl;   //余数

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

    try
      FQry.Post;
    except on E: Exception do
      BoxTM3.Lines.Add('错误:'+E.Message);
    end;

    FLZMQ.Next;
  end;

end;


//procedure TFrmCKRCKSM.GetLZMzxInfo(sTM: string);    //获取流转码生产传递单的装箱信息
//var
//  LZM,sXS:string;
//  Pat,vXS:Integer;
//begin
//  sTM:=StringReplace(sTM,';',',',[rfReplaceAll]);
//  sTM:=StringReplace(sTM,'，',',',[rfReplaceAll]);
//  Pat:=Pos(',',sTM);
//  if Pat>0 then begin
//    LZM:=Copy(sTM,1,Pat-1);
//    sXS:=Copy(sTM,Pat+1,Length(sTM));
//  end else begin
//    LZM:=sTM;
//    sXS:='1';
//  end;
//  vXS:=Ceil(StrToFloatDef(sXS,0));
//  if vXS<=0 then vXS:=1;
//  if FLZMQ.Active then FLZMQ.Close;
//  FLZMQ.SQL.Text:='SELECT TOP 100 订单号,花型中文名称,颜色,产品规格,装箱数量 FROM 生产传递单明细OkView ';
//  FLZMQ.SQL.Add('WHERE 流转码 LIKE '+addYH(LZM+'%'));
//  FLZMQ.Open;
//  if FLZMQ.RecordCount>0 then begin
//    COPYrecord(FLZMQ,FQry,'ID');
//    SampleData(FQry,'流转码',LZM);
//  end else begin
//    SampleData(FQry,'码类型','无效码');
//  end;
//  SampleData(FQry,'箱数',vXS);
//  SampleData(FQry,'合计数量','箱数','装箱数量',0,'*');
//end;

function TFrmCKRCKSM.MakeSMRKBatchNo: string;   //生成生产扫码入出库的批次号
var
  DDH,BatchNo,Cond:string;
begin
  Cond:='主机='+addYH(GetComputerName())+' AND 类型='+addYH(SMTypeName)+' AND ISNULL(批次号,SPACE(0))=SPACE(0)';
  DDH:=GetFldValue('仓库_扫码日志','订单号',Cond,'ID');
  if DDH='' then DDH:=FormatDateTime('yymmdd',Date);
  case SMType of
    smCPRK: DDH:=DDH+'-R-';
    smCPCK: DDH:=DDH+'-C-';
    else DDH:=DDH+'-R-';
  end;
  BatchNo:=GetNextMaxNo('仓库_扫码日志','批次号',DDH,3);   //批次号或板次号
  BatchNo:=StringReplace(BatchNo,'--','-',[rfReplaceAll]);
  DSQL.Clear;
  DSQL.Add('UPDATE 仓库_扫码日志 SET 批次号='+addYH(BatchNo));
  DSQL.Add('WHERE '+Cond);
  RunSQL(DSQL);   //更新新的批次号
  Result:=BatchNo;
end;

procedure TFrmCKRCKSM.MnuAutoClick(Sender: TObject);
begin
  inherited;
  if MnuAuto.Checked then begin
    SetINI('启动后','自动打开的模块','--'+Self.ClassName,'');
  end else begin
    SetINI('启动后','自动打开的模块',Self.ClassName,'');
  end;
end;

procedure TFrmCKRCKSM.MnuOpenFirstClick(Sender: TObject);
begin
  inherited;
  BoxBill.ItemIndex:=0;
  BoxBillClick(BoxBill);
end;

procedure TFrmCKRCKSM.mnuOpenLastClick(Sender: TObject);
begin
  inherited;
  BoxBill.ItemIndex:=BoxBill.Items.Count-1;
  BoxBillClick(BoxBill);
end;

procedure TFrmCKRCKSM.mnuSeeSmrecClick(Sender: TObject);
begin
  inherited;
  OpenCKRCKCX('');
end;

procedure TFrmCKRCKSM.SCMTimerTimer(Sender: TObject);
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
  try
    BoxTM3.Lines.Add(sTM);
    ProcessSCRKSM(sTM);   //处理仓库入出库扫码
  finally
    SCMTimer.Enabled:=True;
  end;
end;

procedure TFrmCKRCKSM.AddTMtoWaitList(sTM: string);   //将条码加入至等待列表
var
  isEMP:Boolean;
  sEMP:string;
begin
  if sTM='' then Exit;
  isEMP:=(Pos('员工码',sTM)>0) OR (Pos('EMPCODE',sTM)>0);
  if isEMP then begin
    sEMP:=GetJSONKeyValue(sTM,'员工码');
    sTM:='员工码:'+sEMP;
  end else
  if COPY(sTM,1,2)='11' then begin
    while (Length(sTM)>0) and (sTM[1]='1') do Delete(sTM,1,1);  //删除前置的1
    BoxTM2.Lines.Add('员工码:1111'+sTM);  //加入到待处理,等待处理
    sTM:='';
  end else
  if COPY(sTM,1,2)='80' then begin  //80开头的码默认为库位码
    sTM:='库位码:'+Copy(sTM,1,13);
  end else
  if COPY(sTM,1,2)='75' then begin
    if FldValueExist('F_库位条形码','库位条码',sTM)=True then begin
      sTM:='库位码:'+Copy(sTM,1,13);
    end;
  end;
  if sTM>'' then BoxTM2.Lines.Add(sTM);  //加入到待处理,等待处理
  SCMTimer.Enabled:=True;
end;

procedure TFrmCKRCKSM.PopupMenu1Popup(Sender: TObject);
var
  AutoFrmClass:string;
begin
  inherited;
  AutoFrmClass:=GetINI('启动后','自动打开的模块','');
  MnuAuto.Checked:=(Self.ClassName=AutoFrmClass);
end;

procedure TFrmCKRCKSM.ProcessSCRKSM(sTM: string);    //处理仓库入出库扫码
var
  isEMP:Boolean;
  kwM,kwMc,plM,LZM,HzH,DDH:string;   //库位码,托盘码
  BatchNo,BillNo:string;
  vXs:Integer;   //箱数
begin  //,,订单号,花型中文名称,颜色,产品规格,装箱数量,箱数,合计数量,,,,批次号
  isEMP:=(Pos('员工码',sTM)>0) OR (Pos('EMPCODE',sTM)>0) OR (Pos('库位码',sTM)>0) OR (Pos('PL-',sTM)>0);
  if (isEMP=False) and (Length(sTM)>=13) then begin    //如果是13位流转码
    TranTMtoDList(sTM,LZM,vXS);  //将条码数据拆分为流转码和箱数
    SetFLZMQsql(LZM,DDH,HzH);    //设置数据集 FLZMQ的SQL脚本,并获取 DDH和HzH
    if HzH='' then begin    //如果不是混装
      GetLZMzxInfo(DdH,LZM,vXS);  //获取流转码生产传递单的装箱信息
    end else begin
      SetFLZMQsql(DDH,HzH);   //打开混装的数据
      GetHZLzmMxZxInfo(DdH,LZM,HzH,vXS);    //获取混装流转码明细装箱信息
    end;
  end else
  if (Pos('库位码',sTM)>0) then begin
    kwM:=StringReplace(sTM,'库位码:','',[]);
    kwMc:=GetFldValue('F_库位条形码','库位名称','库位条码='+addYH(kwM));
    if FQry.Active then begin
      FQry.First;
      while not FQry.Eof do begin
        if GetSS(FQry,'库位')='' then begin
          SampleData(FQry,'库位',kwMc);
          SampleData(FQry,'库位码',kwM);
          if FQry.State in [dsInsert,dsEdit] then FQry.Post;
        end;
        FQry.Next;
      end;
    end;
  end else
  if (Pos('PL-',sTM)>0) then begin   //如果是托盘码
    plM:=Copy(sTM,4,Length((sTM)));
    CopySCSMData(plM);  //复制生产扫码批
  end;

  if (Pos('员工码',sTM)>0) then begin  //如果是员工码,生成批次号,并打印该批次号
    MsgPnl.ShowPnlCenter('正在生成入库单中,请稍候...');
    MsgPnl.Top:=GrpDeal.Top+((GrpDeal.Height-MsgPnl.Height) div 2);
    MsgPnl.Left:=GrpDeal.Left+((GrpDeal.Width-MsgPnl.Width) div 2);
    BatchNo:=MakeSMRKBatchNo();    //生产扫码入出库的批次号
    BillNo:=MakeRCKBillData(BatchNo);   //根据批次号生成入出库单数据并返回入出库单号
    BoxBill.Items.Add(BillNo);   //显示单据号
    GrpBill.Caption:=Format('已生成 %d 个单据号',[BoxBill.Items.Count]);
    BoxTM3.Lines.Add('===================');
    MsgPnl.ShowPnlCenter('已生成单据号:'+BillNo,1000);
  end;
end;

procedure TFrmCKRCKSM.CopySCSMData(plM: string);     //复制生产扫码批次号的批次数据
var
  QSc:TADOQuery;
  LzM,DdH,HzH:string;

  procedure WriteNewInitData;  //写入初始化基础数据
  begin
    SampleData(FQry,'日期',Now,True);
    SampleData(FQry,'扫码人',PuserName);
    SampleData(FQry,'码类型','流转码');
    SampleData(FQry,'主机',GetComputerName);
    SampleData(FQry,'托盘码',plM);
    SampleData(FQry,'库位','');
    SampleData(FQry,'类型',SMTypeName);    //成品入库
  end;
begin
  QSc:=CreateAdoQ();
  try
    QSc.SQL.Add('SELECT 流转码,订单号,混装号,花型中文名称,颜色,产品规格,装箱数量,箱数,合计数量,装箱描述 ');
    QSc.SQL.Add('  FROM 生产_入库扫码 ');
    QSc.SQL.Add('WHERE 批次号='+addYH(plM));
    QSc.SQL.Add('ORDER BY ID ');
    QSc.Open;
    if FQry.Active=False then FQry.Open;
    QSc.First;
    while not QSc.Eof do begin
      LzM:=GetSS(QSc,'流转码');
      DdH:=GetSS(QSc,'订单号');
      HzH:=GetSS(QSc,'混装号');
      if HzH='' then begin
        FQry.Append;
        CopyRecord(QSc,FQry);
        WriteNewInitData;  //写入初始化基础数据
        FQry.Post;
      end else begin
        SetFLZMQsql(DDH, HzH);       //设置数据集 FLZMQ的SQL脚本
        FLZMQ.First;
        while not FLZMQ.Eof do begin      //SELECT 流转码,混装号,订单号,花型中文名称,颜色,产品规格,数量,装箱数量 FROM 生产传递单明细OkView
          FQry.Append;
          CopyRecord(FLZMQ,FQry);
          SampleData(FQry,'箱数',Qsc,'箱数');
          SampleData(FQry,'合计数量','箱数','装箱数量',0,'*');
          SampleData(FQry,'混装号',Qsc,'混装号');
          SampleData(FQry,'装箱描述',Qsc,'装箱描述');
          WriteNewInitData;  //写入初始化基础数据
          FQry.Post;
          FLZMQ.Next;
        end;
      end;
      QSc.Next;
    end;
    QSc.Close;
  finally
    QSc.Free;
  end;
end;


function TFrmCKRCKSM.MakeCPRkdData(BatchNo: string): string;    //生成成品入库单数据
var
  BillNo,sLeft,MTbl,MKey,uuidFld,DDH,sMC:string;
  Rkd,RkdMx:TADOQuery;
  smMX:TADOQuery;
  Cnt:Integer;
  slHJ:Double;
begin
  MTbl:='仓库_成品入库单';
  MKey:='入库单号';
  uuidFld:='RKUUID';
  BillNo:='';
  smMX:=CreateAdoQ();
  Rkd:=CreateAdoQ(ltOptimistic);    //实时保存
  RkdMx:=CreateAdoQ(ltOptimistic);  //实时保存
  try
    smMX.SQL.Add('SELECT A.*,B.* ');
    smMX.SQL.Add('FROM ');
    smMX.SQL.Add('	(SELECT 流转码,库位,装箱数量,SUM(ISNULL(箱数,0)) as 箱数,SUM(ISNULL(合计数量,0)) AS 合计数量 ');
    smMX.SQL.Add('	FROM 仓库_扫码日志 ');
    smMX.SQL.Add('	WHERE 批次号='+addYH(BatchNo) );
    smMX.SQL.Add('	  AND 码类型=''流转码'' ');
    smMX.SQL.Add('	GROUP BY 流转码,库位,装箱数量) A ');
    smMX.SQL.Add('LEFT JOIN 生产传递单明细View B ON B.流转码=A.流转码 ');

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
      SampleData(Rkd,'公司抬头','绿岸');
      SampleData(Rkd,'仓库名称','车间产品库');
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
        RkdMx.Append;
        CopyRecord(smMX,RkdMx,'ID');
        SampleData(RkdMx,uuidFld,GetUUID);   //选择复制数据
        SampleData(RkdMx,MKey,BillNo);
        SampleData(RkdMx,'序号',LeftWith0(Cnt,4));
        SampleData(RkdMx,'日期',Now,True);
        SampleData(RkdMx,'订单号',smMX,'订单号');
        SampleData(RkdMx,'流转码',smMX,'流转码');
        SampleData(RkdMx,'业务员',smMX,'业务员名称');
        SampleData(RkdMx,'数量',smMX,'合计数量');
        SampleData(RkdMx,'结算数量',smMX,'合计数量');
        SampleData(RkdMx,'箱数',smMX,'箱数');
        SampleData(RkdMx,'每箱数量',smMX,'装箱数量');
        SampleData(RkdMx,'FROMID',smMX,'ID');
        SampleData(RkdMx,'CTDMXID',smMX,'ID');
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

      DSQL.Text:=Format('UPDATE 仓库_扫码日志 SET 单据号码=''%s'' WHERE 批次号=''%s''',[BillNo,BatchNo]);
      RunSQL(DSQL);

    end else begin
      BillNo:=Format('批次号:%s没有扫码数据',[BatchNo]);
    end;
  finally
    smMX.Free;
    Rkd.Free;
    RkdMx.Free;
  end;
  Result:=Format('%s:%s',[MKey,BillNo]);
end;

function TFrmCKRCKSM.MakeCPCkdData(BatchNo: string): string;  //生成成品入库单数据
var
  BillNo,sLeft,MTbl,MKey,uuidFld,DDH,sMC,sLZM,Rkuuid:string;
  Ckd,CkdMx:TADOQuery;
  smMX:TADOQuery;
  Cnt:Integer;
  slHJ:Double;
begin
  MTbl:='仓库_成品出库单';
  MKey:='出库单号';
  uuidFld:='CKUUID';
  BillNo:='';
  smMX:=CreateAdoQ();
  Ckd:=CreateAdoQ(ltOptimistic);    //实时保存
  CkdMx:=CreateAdoQ(ltOptimistic);  //实时保存
  try
    smMX.SQL.Add('SELECT A.*,B.* ');
    smMX.SQL.Add('FROM ');
    smMX.SQL.Add('	(SELECT 流转码,库位,SUM(ISNULL(箱数,0)) as 箱数,SUM(ISNULL(合计数量,0)) AS 合计数量 ');
    smMX.SQL.Add('	FROM 仓库_扫码日志 ');
    smMX.SQL.Add('	WHERE 批次号='+addYH(BatchNo) );
    smMX.SQL.Add('	  AND 码类型=''流转码'' ');
    smMX.SQL.Add('	GROUP BY 流转码,库位) A ');
    smMX.SQL.Add('LEFT JOIN 生产传递单明细View B ON B.流转码=A.流转码 ');

    Ckd.SQL.Add('SELECT * FROM '+MTbl+' WHERE ID=0 ');
    CkdMx.SQL.Add('SELECT * FROM '+MTbl+'明细 WHERE ID=0 ORDER BY 序号 ');
    smMX.Open;
    Ckd.Open;
    CkdMx.Open;
    if smMX.RecordCount>0 then begin
      sLeft:='C'+FormatDatetime('yymm',Date);
      BillNo:=GetNextMaxNo(MTbl,MKey,sLeft,4);
      Ckd.Append;
      SampleData(Ckd,MKey,BillNo);
      SampleData(Ckd,'日期',Now,True);
      SampleData(Ckd,'产品类型','成品');
      SampleData(Ckd,'出库日期',Now,True);
      SampleData(Ckd,'公司抬头','绿岸');
      SampleData(Ckd,'仓库名称','车间产品库');
      SampleData(Ckd,'部门名称',PBmmc);
      SampleData(Ckd,'制单员名称',PUserName);
      if Ckd.State in [dsInsert,dsEdit] then Ckd.Post;

      Cnt:=0;
      slHJ:=0;
      DList.Clear;
      EList.Clear;
      smMX.First;
      while not smMX.Eof do begin
        sLZM:=GetSS(smMX,'流转码');
        Rkuuid:=GetFldValue('仓库_成品入库单明细','RKUUID','流转码='+addYH(sLZM));
        Inc(Cnt);
        CkdMx.Append;
        CopyRecord(smMX,CkdMx,'ID');
        SampleData(CkdMx,uuidFld,GetUUID);   //选择复制数据
        SampleData(CkdMx,'RKUUID',Rkuuid);
        SampleData(CkdMx,MKey,BillNo);
        SampleData(CkdMx,'序号',LeftWith0(Cnt,4));
        SampleData(CkdMx,'日期',Now,True);
        SampleData(CkdMx,'订单号',smMX,'订单号');
        SampleData(CkdMx,'流转码',smMX,'流转码');
        SampleData(CkdMx,'业务员',smMX,'业务员名称');
        SampleData(CkdMx,'数量',smMX,'合计数量');
        SampleData(CkdMx,'结算数量',smMX,'合计数量');
        SampleData(CkdMx,'箱数',smMX,'箱数');
        SampleData(CkdMx,'每箱数量',smMX,'装箱数量');
        SampleData(CkdMx,'FROMID',smMX,'ID');
        SampleData(CkdMx,'CTDMXID',smMX,'ID');
        CkdMx.Post;

        DDH:=GetSS(smMX,'订单号');
        sMC:=GetSS(smMX,'花型中文名称');
        slHJ:=slHJ+GetFF(smMX,'合计数量');

        if (DDH>'') and (DList.IndexOf(DDH)=-1) then DList.Add(DDH);
        if (sMC>'') and (EList.IndexOf(sMC)=-1) then EList.Add(sMC);

        smMX.Next;
      end;

      //订单号,品名简述,合计数量
      SampleData(Ckd,'订单号',ListToString(DList,','));
      SampleData(Ckd,'品名简述',ListToString(EList,','));
      SampleData(Ckd,'合计数量',slHJ);
      if Ckd.State in [dsInsert,dsEdit] then Ckd.Post;

      DSQL.Text:=Format('UPDATE 仓库_扫码日志 SET 单据号码=''%s'' WHERE 批次号=''%s''',[BillNo,BatchNo]);
      RunSQL(DSQL);

    end else begin
      BillNo:=Format('批次号:%s没有扫码数据',[BatchNo]);
    end;
  finally
    smMX.Free;
    Ckd.Free;
    CkdMx.Free;
  end;
  Result:=Format('%s:%s',[MKey,BillNo]);

end;

function TFrmCKRCKSM.MakeRCKBillData(BatchNo: string): string;   //根据批次号生成入出库单数据并返回入出库单号
var
  BillNo:string;
begin
  if SMType=smCPRK then begin    //成品入库
    BillNo:=MakeCPRkdData(BatchNo);  //生成成品入库单数据
  end else begin                 //成品出库
    BillNo:=MakeCPCkdData(BatchNo);  //生成成品入库单数据
  end;
  Result:=BillNo;
end;



end.
