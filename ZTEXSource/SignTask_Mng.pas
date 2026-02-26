unit SignTask_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, cxCheckBox, TypePublic, cxCurrencyEdit, QsTxt;

type
  TFrmSignTaskMng = class(TFrmBaseMng)
    PnlExam: TAutoPanel;
    BitBtn3: TBitBtn;
    Label2: TLabel;
    View1uuID: TcxGridDBColumn;
    View1DJMC: TcxGridDBColumn;
    View1DJZJ: TcxGridDBColumn;
    View1DJNO: TcxGridDBColumn;
    View1SQRQ: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    View1QSLV: TcxGridDBColumn;
    View1SQR: TcxGridDBColumn;
    View1ZSR: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1QSRQ: TcxGridDBColumn;
    View1QSJL: TcxGridDBColumn;
    View1QSYJ: TcxGridDBColumn;
    View1ISDEL: TcxGridDBColumn;
    View1ID1: TcxGridDBColumn;
    SignBtn: TBitBtn;
    TypeBtn1: TSpeedButton;
    Label3: TLabel;
    Label4: TLabel;
    TypeBtn2: TSpeedButton;
    TypeBtn3: TSpeedButton;
    View1DDH: TcxGridDBColumn;
    BatchBtn: TBitBtn;
    View1JE: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure SignBtnClick(Sender: TObject);
    procedure TypeBtn1Click(Sender: TObject);
    procedure ClassTimer1Timer(Sender: TObject);
    procedure BatchBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1JEGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
  private
    { Private declarations }
    procedure WMSignTaskPassed(var Msg: TMessage); message WM_SIGN_TASK_PASSED;
  public
    { Public declarations }
    Function GetViewCond(addWhere: Boolean = True): String; override; //获取查询条件
    procedure DeleteTaskByExTaskID(const ExTaskID: string);
  end;

var
  FrmSignTaskMng: TFrmSignTaskMng;

procedure ShowSignTaskMng(ForceShow:Boolean=False);  //显示签审任务（是否强制显示）

implementation

uses
  Sv_Data,MyPublic,Values,DateUtils,XSHT_Edt,PayReqEdt,CPRkdEdt,CPCkdEdt,BCPRkdEdt,BCPCkdEdt,HjdEdit_Frm,CGJGHT_Edt,CGJGHTWt_Edt,WxHt,
  DDScCTDEdt,DDScCTDEdt_PH, DDReviewEdt, EditClient, EditCnClient, BDRequestEdt, GYSinquireEdt, ClientTrackEdt, FKRec_Edit, SKRec_Edit,
  BaseEdt_Frm, BLsqdEdt, YPKfd_Edt, GysBjb_Edt;

{$R *.dfm}

procedure ShowSignTaskMng(ForceShow:Boolean=False);  //显示签审任务（是否强制显示）
var
  TCnt:Integer;
begin
  if ForceShow=False then begin
    TCnt := GetRecCount('签审任务列表','任务ID','(ISNULL(已删除,0)=0) and (ISNULL(是否已审,0)=0) and (CHARINDEX('+AddYH(PuserName)+',当前主审人)>0)');
    if TCnt<=0 then Exit;
  end;
  FrmSignTaskMng := TFrmSignTaskMng.Create(Application.MainForm);
  ShowMdiForm(FrmSignTaskMng,Application.MainForm);
end;

procedure TFrmSignTaskMng.BatchBtnClick(Sender: TObject);
var
  TkIDList:TStrings;
  Kdx,Idx:Integer;
  uuID,sQs:string;
begin
  inherited;
  if View1.Controller.SelectedRowCount<=0 then begin
    MessageError('要批量签审，请至少选择 1 条以上的数据记录！');
    Exit;
  end;
  Kdx := View1.GetItemIndex('任务ID');
  if Kdx=-1 then begin
    MessageError('表格中未找到“任务ID”列，不能批量签审，请联系管理员！');
    Exit;
  end;
  TkIDList:=TStringList.Create;
  try
    for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
      uuID := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
      TkIDList.Add(uuID);
    end;
    sQs := ExaminBatch(TkIDList,QrPass);  //执行批量签审
    if sQs<>'' then begin
      View1.Controller.DeleteSelection;
    end;
  finally
    TkIDList.Free;
  end;
end;

procedure TFrmSignTaskMng.ClassTimer1Timer(Sender: TObject);
begin
//  inherited;

end;

procedure TFrmSignTaskMng.FormCreate(Sender: TObject);
begin
  inherited;
  FShowType := 0 ;
  BackMons := -6;
  FTyp := CateBtn.Tag;
  BllSet := BllLst;
  BllName := '签审任务列表';
  BllKeyFld := '任务ID';

  MainTblName:='签审任务列表';   //主表名称
  DeptFldName := '单据名称';
  YWYFldName := '申请人';
  KeyField:='任务ID';   //主键关键字段
  RQFldName:='申请日期';     //日期字段
  LBFldName:='单据名称';     //类别字段名称;默认为"类别"
  CateBtn.Caption := '单据';
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  LstFields:='任务ID,单据名称,单据主键,单据号码,订单号,申请日期,币别,数量,金额,签审摘要,签审级别,申请人,当前主审人,是否已审,签审日期,签审结论,签审意见,已删除,ID ';  //列表的字段
  OrderByField := '申请日期 DESC';
end;

procedure TFrmSignTaskMng.FormShow(Sender: TObject);
begin
  inherited;
  View1.ShowColumnAfterFieldName('金额','申请日期');
end;

function TFrmSignTaskMng.GetViewCond(addWhere: Boolean): String;
var
  KeyRqFld:String;
  CondList:TStrings;
begin
  KeyRqFld:=RQFldName;
  
  CondList := TStringList.Create;
  CondList.Add('(ISNULL(已删除,0)=0)');
  try
    CondList.Add(' and (CHARINDEX('+AddYH(PuserName)+',当前主审人)>0) ');
    if YearOf(cxDateEdit1.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+')');
    end;
    if YearOf(cxDateEdit2.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    case FShowType of
      0: CondList.Add(' and (ISNULL(是否已审,0)=0) ');
      1: CondList.Add(' and (ISNULL(是否已审,0)=1) ');
    end;
    If addWhere Then CondList.Insert(0,'Where ');
    Result := CondList.Text;
  finally
    CondList.Free;
  end;
end;

procedure TFrmSignTaskMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.ShowColumnAfterFieldName('币别','申请日期');
  View1.ShowColumnAfterFieldName('金额','币别');
end;

procedure TFrmSignTaskMng.SignBtnClick(Sender: TObject);
var
  BllName,sOpenNo,KeyFld,TaskID:string;
  SignLv:Integer;
begin
  if BllLst.Active=False then Exit;

  TaskID  := GetSS(BllLst,'任务ID');
  BllName := GetSS(BllLst,'单据名称');
  sOpenNo := GetSS(BllLst,'单据号码');
  KeyFld  := GetSS(BllLst,'单据主键');
  SignLv  := GetII(BllLst,'签审级别');

  if SameText('销售合同',BllName) then Begin
    OpenXSHTEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('付款申请单',BllName) then Begin
    OpenPayReqEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('仓库_成品入库单',BllName) then Begin
    OpenCPRkdEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('仓库_成品出库单',BllName) then Begin
    OpenCPCkdEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('仓库_半成品入库单',BllName) then Begin
    OpenBCPRkdEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('仓库_半成品出库单',BllName) then Begin
    OpenBCPCkdEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('核价单明细',BllName) then Begin
    OpenHjdEdit(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('面料采购合同',BllName) then Begin
    OpenCGJGHTEdt('面料',sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('辅料采购合同',BllName) then Begin
    OpenCGJGHTEdt('辅料',sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('填充料采购合同',BllName) then Begin
    OpenCGJGHTEdt('填充料',sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('成品加工合同',BllName) then Begin
    OpenCGJGHTWtEdt('成品',sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('贸易采购合同',BllName) then Begin
    OpenCGJGHTEdt('贸易',sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('采购加工合同',BllName) then Begin
    OpenCGJGHTEdt('',sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('外销合同',BllName) then Begin
    OpenWXHT(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
  End else
  if SameText('样品开发单',BllName) then Begin
    OpenYPKFD(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('供应商报价表',BllName) then Begin
    OpenGysBjb(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('生产传递单',BllName) then Begin
    if SameText('PHData',DefaDataBase) Or SameText('YINTEX',DefaDataBase) then begin
      OpenDDScCTDEdtPH(sOpenNo,BllLst,btExamine,TaskID);   //以签审模式打开
    end else begin
      OpenDDScCTDEdt(sOpenNo,BllLst,btExamine,TaskID);    //以签审模式打开
    end;
  End else
  if SameText('订单评审表',BllName) then Begin
    OpenDDReview(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('国外客户',BllName) then Begin
    OpenClientEdit(sOpenNo,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('国内工厂',BllName) then Begin
    OpenCNClientEdit(sOpenNo,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('补单申请表',BllName) then Begin
    OpenBDRequest(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('供应商调查表',BllName) then Begin
    OpenGYSinquire(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('客户开发跟踪记录表',BllName) then Begin
    OpenClientTrack(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else
  if SameText('付款记录',BllName) then Begin
    OpenFKRecEdit(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End  else
  if SameText('收款记录',BllName) then Begin
    OpenSKRecEdit(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End  else
  if SameText('备料申请表',BllName) then Begin
    OpenBLsqbEdt(sOpenNo,BllLst,btExamine,TaskID,SignLv);    //以签审模式打开
  End else begin
    OpenBillEdt(BllName,sOpenNo,BllLst,btExamine,TaskID);    //基础打开方式
  end;
end;

procedure TFrmSignTaskMng.TypeBtn1Click(Sender: TObject);
var
  sPath:string;
  LastNode:PVirtualNode;
begin
  sPath := '';
  LastNode := Vst.FocusedNode;
  if Assigned(LastNode) then sPath := Vst.GetNodePath(LastNode);
  
  inherited;
  FShowType := (Sender as TSpeedButton).Tag;
  InitTree; //重新刷新树

  LastNode := Vst.FindNodeByPath(sPath);
  if Assigned(LastNode) then begin
    Vst.FocusedNode := LastNode;
    Vst.Selected[LastNode] := True;
    Vst.OnChange(Vst,LastNode);
  end else begin
    OpenAllData;
  end;
  if Vst.CanFocus then begin
    Vst.SetFocus;
    Self.ActiveControl := Vst;
  end;

end;

procedure TFrmSignTaskMng.View1DblClick(Sender: TObject);
begin
  SignBtn.Click;
end;

procedure TFrmSignTaskMng.View1JEGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  KdxBB,KdxJE:Integer;
  sBB,sFH:string;
  vJE:Double;
begin
  inherited;
  if Assigned(ARecord)=False then Exit;
  KdxBB:=View1.GetItemIndex('币别');
  KdxJE:=View1.GetItemIndex('金额');
  if KdxBB=-1 then Exit;
  if KdxJE=-1 then Exit;
  sBB:=VarToStr(ARecord.Values[KdxBB]);
  if sBB='' then sBB:='RMB';
  vJE:=VariantAsNumber(ARecord.Values[KdxJE]);
  if sBB='RMB' then sFH:='￥'
  else if sBB='USD' then sFH:='$'
  else sFH:=GetFldValue('F_外币汇率表','符号','简写='+AddYH(sBB));
  if sFH='' then sFH:='?';
  AText:=sFH+FormatFloat(',0.00',vJE);
end;

procedure TFrmSignTaskMng.WMSignTaskPassed(var Msg: TMessage);
var
  ExTaskID: string;
begin
  // 从消息参数中获取 ExTaskID
  ExTaskID := PChar(Msg.LParam);

  // 删除对应的记录
  DeleteTaskByExTaskID(ExTaskID);

  // 释放字符串内存
  StrDispose(PChar(Msg.LParam));

end;

procedure TFrmSignTaskMng.DeleteTaskByExTaskID(const ExTaskID: string);
var
  Mark:TBookmark;
begin
//  MessageInformation('签审任务ID:'+ExTaskID);
  
  if BllLst.Active=False then Exit;
  View1.BeginUpdate;
  try
    Mark:=BllLst.GetBookmark;
    if BllLst.Locate('任务ID',ExtaskID,[])=True then begin
      BllLst.Delete;
      View1.DataController.ClearSelection;
    end else begin
      BllLst.GotoBookmark(Mark);
    end;
  finally
    View1.EndUpdate;
  end;
end;

end.
