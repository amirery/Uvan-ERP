unit QsTxt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, Pgt_Controls, PgtPanel, Mask,
  Buttons, rxToolEdit, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxRadioGroup, AutoGrpBox, cxMemo, DB, ADODB, TypePublic;

const
  WM_SIGN_TASK_PASSED = WM_USER + 1000;  // 签审任务通过消息
  
type
  TFrmQsTxt = class(TForm)
    pnlBottom2: TAutoPanel;
    PnlBottom: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    cxBoxQM: TcxTextEdit;
    cxBoxRQ: TcxDateEdit;
    PnlTop: TAutoPanel;
    Label3: TLabel;
    cxRbPass: TcxRadioButton;
    cxRbunPass: TcxRadioButton;
    cxRbStop: TcxRadioButton;
    AutoGrpBox1: TAutoGrpBox;
    cxMemo1: TcxMemo;
    pnlInfo: TAutoPanel;
    MsgPnl: TAutoPanel;
    procedure FormShow(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure ShowQSInfo;  //显示的相关信息
    procedure GetQSTaskInfo;   //获取签审任务的相关信息
    procedure GetQSTaskInfoByID(vTaskID:string);   //根据ID获取签审任务的相关信息
    Function GetQsTaskJE(var sBB:string):Double;  //获取签审任务对应的金额
    procedure PassOneTaskID(vTaskID:string);   //通过单一一个任务
    procedure PassBatchTask;  //批量通过签审任务

    function FindSignTaskMngWindow: THandle;

  public
    { Public declarations }
    TkIDList:TStrings;   //要批量签审的任务列表
    QSMode:TQSMode;   //签审模式，默认为单一模式，否则为批量模式
    QsResult:TQsResult;   //签审结果
    QsState:string;      //返回签审后的签审状态
    TaskID:string;  //当前的签审任务ID
    BllName:string; //单据名称
    MainTbl:string;  //主表名称
    KeyFld:string;  //单据主键
    KeyNo:string;   //单据号码
    ThisDDH:string;  //当前单据的订单号码
    QsZY:string;    //签审摘要
    QsLevel:Integer;  //签审级别(当前)
    TaskJE:Double;    //当前签审任务对应的金额
    RmbJE:Double;     //当前签审任务对应的人民币金额
    sBB:string;       //金额对应的币别
    SQMan:string;   //申请人

    procedure OnSignPassed(const ExTaskID: string);   // 签审通过时调用此方法
  end;

var
  FrmQsTxt: TFrmQsTxt;

function ExaminBill(ExTaskID,BlName,MTbl,KFld,KNo:string;defaQr:TQsResult=QrPass):string;    //单一签审，返回签审后的签审状态
function ExaminBatch(vTkIDList:TStrings;defaQr:TQsResult=QrPass):string;             //批量签审，返回签审结果:(同意、不同意、中止审批)
function GetCanEditByQsState(BllName,FrmClassName,QsState:string;QsImg:TImage=nil):Boolean;    //根据签审状态返回单据是否可编辑
procedure SetQsImgGraphicAndVisible(QsState:string;QsImg:TImage);  //设置QsImag的图形和是否可见

implementation

uses Values, Sv_Data, MyPublic, SignTask_Mng, Sign_unit, CGJGHT_Mng;

{$R *.dfm}

function ExaminBill(ExTaskID,BlName,MTbl,KFld,KNo:string;defaQr:TQsResult=QrPass):string;    //返回签审后的签审状态
begin
  Result:='' ;
  FrmQsTxt:=TFrmQsTxt.Create(Application);
  FrmQsTxt.TkIDList.Text:=ExTaskID;
  FrmQsTxt.QSMode := qmSingle;    //单一模式
  FrmQsTxt.BllName := BlName ;
  FrmQsTxt.MainTbl := MTbl ;
  FrmQsTxt.KeyFld := KFld ;
  FrmQsTxt.KeyNo := KNo ;
  FrmQsTxt.QsResult := defaQr;      //默认的签审结果
  If FrmQsTxt.ShowModal = MrOk Then Begin
    Result:=FrmQsTxt.QsState;  //返回签审后的签审状态
  End;
  FrmQsTxt.Free ;
end;

function ExaminBatch(vTkIDList:TStrings;defaQr:TQsResult=QrPass):string;             //批量签审，返回签审结果:(同意、不同意、中止审批)
begin
  Result:='' ;
  FrmQsTxt:=TFrmQsTxt.Create(Application);
  FrmQsTxt.QSMode := qmBatch;    //批量模式
  FrmQsTxt.TkIDList.Assign(vTkIDList);    //要批量签审的任务列表
  FrmQsTxt.QsResult := defaQr;      //默认的签审结果
  If FrmQsTxt.ShowModal = MrOk Then Begin
    Result:=FrmQsTxt.QsState;  //返回签审后的签审状态
  End;
  FrmQsTxt.Free ;
end;

function GetCanEditByQsState(BllName,FrmClassName,QsState:string;QsImg:TImage):Boolean;    //根据签审状态返回单据是否可编辑
var
  CanEdit,canSign:Boolean;               //签审状态:未提交，待审，审批中，已退回，已通过，已中止
  SignedCanEdit:Boolean;  //单据签审后是否仍可以编辑
begin
  CanEdit:=True;  //默认为是可编辑状态
  if SameText('已提交',QsState) OR SameText('待审',QsState) OR SameText('审批中',QsState) OR SameText('已通过',QsState) OR SameText('已中止',QsState) then begin
    CanEdit := False;   //不允许编辑数据
  end;
  if SameText('',QsState) OR SameText('О',QsState) OR SameText('未提交',QsState) OR SameText('已退回',QsState) OR SameText('已撤消',QsState) OR SameText('撤消',QsState) then begin
    CanEdit := True;    //允许编辑数据
  end;
  canSign := BillIsOpenSign(BllName,FrmClassName);  //单据是否开启了签审功能
  if canSign=False then begin     //如果单据没有开通签审功能，则以下状态则视为可编辑的
    if SameText('待审',QsState) OR SameText('审批中',QsState) OR SameText('未提交',QsState) then begin
      CanEdit:=True;
    end;
  end;
  SignedCanEdit:=BillCanEditAfterSign(BllName,FrmClassName);  //单据签审后是否仍允许编辑数据
  if SignedCanEdit=True then begin
    CanEdit:=True;    //单据签审后是否仍可以编辑
  end;
  Result := CanEdit;
  if Assigned(QsImg) then begin
    SetQsImgGraphicAndVisible(QsState,QsImg);  //设置QsImag的图形和是否可见
  end;
end;

procedure SetQsImgGraphicAndVisible(QsState:string;QsImg:TImage);  //设置QsImag的图形和是否可见
var
  BMP:TBitmap;
  FnColor:TColor;     //字体颜色
  rect:TRect;
  toX,toY, toWid:Integer;
begin
  QsImg.Visible := SameText('审批中',QsState) or SameText('已通过',QsState)  or
                   SameText('已中止',QsState) or SameText('变更',QsState);
  if QsImg.Visible=False then Exit;
  BMP:=TBitmap.Create;
  try
    BMP.Canvas.Font.Size := 14;
    toWid := BMP.Canvas.TextWidth(QsState) + 20;
    QsImg.Width := toWid;
    BMP.Canvas.Brush.Color := clWhite;
    BMP.Width := QsImg.Width;
    BMP.Height := QsImg.Height;
    rect.Left :=0;
    rect.Top  :=0;
    rect.Right  :=BMP.Width;
    rect.Bottom :=BMP.Height;
    BMP.Canvas.Pen.Color := clRed;
    BMP.Canvas.Pen.Width := 5;
    BMP.Canvas.Rectangle(rect);

    if  SameText('已通过',QsState) then FnColor := clGreen
    else FnColor := clRed;
    BMP.Canvas.Font.Color := FnColor;

    toX := Trunc((BMP.Width - BMP.Canvas.TextWidth(QsState))/2);
    toY := Trunc((BMP.Height - BMP.Canvas.TextHeight(QsState))/2);
    BMP.Canvas.TextOut(toX,toY,QsState);

    QsImg.Picture.Assign(BMP);

  finally
    BMP.Free;
  end;
end;

procedure TFrmQsTxt.FormCreate(Sender: TObject);
begin
  TkIDList:=TStringList.Create;
end;

procedure TFrmQsTxt.FormDestroy(Sender: TObject);
begin
  FreeAndNil(TkIDList);
end;

procedure TFrmQsTxt.FormShow(Sender: TObject);
begin
  cxRbPass.Checked   := QsResult=QrPass;
  cxRbunPass.Checked := QsResult=QrunPass;
  cxRbStop.Checked   := QsResult=QrStop;
  ShowQSInfo;  //显示的相关信息
end;

procedure TFrmQsTxt.GetQSTaskInfo;  //获取签审任务的相关信息
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('Select top 1 * From 签审任务列表 ');
    Qry.SQL.Add('Where ISNULL(是否已审,0)=0 and ISNULL(已删除,0)=0 ');
    Qry.SQL.Add('  and 单据名称=' + AddYH(BllName) );
    Qry.SQL.Add('  and 单据号码=' + AddYH(KeyNo) );
    Qry.SQL.Add('Order By 申请日期 DESC ');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      TaskID  := GetSS(Qry,'任务ID');  //当前的签审任务ID
      MainTbl := GetSS(Qry,'实体表名');
      ThisDDH := GetSS(Qry,'订单号');  //当前单据的订单号码
      QsZY    := GetSS(Qry,'签审摘要');    //签审摘要
      QsLevel := GetII(Qry,'签审级别');  //签审级别(当前)
      SQMan   := GetSS(Qry,'申请人');    //申请人
    end else begin
      TaskID:='';
      QsZY  := '!!!未找到匹配的签审任务!!!';    //签审摘要
      CopyTo(Qry.SQL.Text);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmQsTxt.GetQSTaskInfoByID(vTaskID: string);    //根据ID获取签审任务的相关信息
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT * FROM 签审任务列表 ');
    Qry.SQL.Add('Where 任务ID='+addYH(vTaskID));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      TaskID  := GetSS(Qry,'任务ID');  //当前的签审任务ID
      BllName := GetSS(Qry,'单据名称');
      MainTbl := GetSS(Qry,'实体表名');
      KeyFld  := GetSS(Qry,'单据主键');
      KeyNo   := GetSS(Qry,'单据号码');
      ThisDDH := GetSS(Qry,'订单号');  //当前单据的订单号码
      QsZY    := GetSS(Qry,'签审摘要');    //签审摘要
      QsLevel := GetII(Qry,'签审级别');  //签审级别(当前)
      SQMan   := GetSS(Qry,'申请人');    //申请人
      if MainTbl='' then begin
        MainTbl := TranMainTblByBllName(BllName);  //根据单据名称转换出主表名称
      end;
    end else begin
      TaskID:='';
      QsZY  := '!!!未找到匹配的签审任务!!!';    //签审摘要
      CopyTo(Qry.SQL.Text);
    end;
    TaskJE := GetQsTaskJE(sBB);  //获取签审任务对应的金额,同时折算好人民币金额
    MsgPnl.Caption := Format('正在签审%s的%s,请稍候。。。',[BllName,KeyNo]);
    MsgPnl.Update;
    
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function TFrmQsTxt.GetQsTaskJE(var sBB:string):Double;   //获取签审任务对应的金额
var
  JEFld:String;
  HL:Double;
begin
  TaskJE:=0;  //当前签审任务对应的金额
  RmbJE:=0;
  Result := TaskJE;
  if TaskID='' then Exit;
  JEFld:=GetFldValue('签审规则表','金额字段','单据名称='+addYH(BllName));   //主表用于签审评估的金额字段
  if JEFld='' then Exit;
  if TblExistFld(MainTbl,KeyFld)=False then Exit;
  TaskJE := GetFldValue(MainTbl,JEFld,KeyFld+'='+addYH(KeyNo),varDouble);  //当前签审任务对应的金额
  sBB:='RMB';
  if TblExistFld(MainTbl,'币别')=True then begin
    sBB:=GetFldValue(MainTbl,'币别',KeyFld+'='+addYH(KeyNo));
  end else
  if TblExistFld(MainTbl,'币制')=True then begin
    sBB:=GetFldValue(MainTbl,'币制',KeyFld+'='+addYH(KeyNo));
  end else
  if TblExistFld(MainTbl,'外币币别')=True then begin
    sBB:=GetFldValue(MainTbl,'外币币别',KeyFld+'='+addYH(KeyNo));
  end else
  if TblExistFld(MainTbl,'明细币别')=True then begin
    sBB:=GetFldValue(MainTbl,'明细币别',KeyFld+'='+addYH(KeyNo));
  end else
  if TblExistFld(MainTbl,'支付币别')=True then begin
    sBB:=GetFldValue(MainTbl,'支付币别',KeyFld+'='+addYH(KeyNo));
  end;
  sBB:=UpperCase(sBB);
  if sBB='' then sBB:='RMB';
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

procedure TFrmQsTxt.OkBtnClick(Sender: TObject);
begin
  if QSMode = qmSingle then begin     //如果是单一审批
    PassOneTaskID(TaskID);   //通过单一一个任务
  end else
  if QSMode = qmBatch then begin
    PassBatchTask;  //批量通过签审任务
  end;
  MsgPnl.HidePnl;
  ModalResult := mrOk;
end;

function TFrmQsTxt.FindSignTaskMngWindow: THandle;
var
  i: Integer;
  Form: TForm;
begin
  Result := 0;
  
  // 遍历应用程序中的所有窗体
  for i := 0 to Screen.FormCount - 1 do
  begin
    Form := Screen.Forms[i];
    
    // 检查是否是 TFrmSignTaskMng 类型
    if Form is TFrmSignTaskMng then
    begin
      Result := Form.Handle;
      Break;
    end;
  end;
end;

procedure TFrmQsTxt.OnSignPassed(const ExTaskID: string);   // 签审通过时调用此方法
var
  MsgParam: PChar;
  SignTaskMngHandle:THandle;
begin
  SignTaskMngHandle:=FindSignTaskMngWindow;
  if SignTaskMngHandle = 0 then begin
    //  ShowMessage('未找到签审任务窗体句柄');
    Exit;
  end;
  // 为消息参数分配内存并复制字符串
  MsgParam := StrAlloc(Length(ExTaskID) + 1);
  StrPCopy(MsgParam, ExTaskID);
  try
    // 发送消息到 TFrmSignTaskMng
    PostMessage(SignTaskMngHandle, WM_SIGN_TASK_PASSED, 0, Integer(MsgParam));
  except
    StrDispose(MsgParam);
    raise;
  end;
end;

procedure TFrmQsTxt.ShowQSInfo;
begin
  cxBoxQM.Text := PuserName ;
  cxBoxRQ.Date := Date ;
  GetQSTaskInfo;  //获取签审任务的相关信息
  pnlInfo.Caption := Format('[%s][%s][%s][%s]',[BllName,KeyFld,KeyNo,QsZY]);
end;

procedure TFrmQsTxt.PassOneTaskID(vTaskID: string);   //通过单一一个任务
var
  Qs,ZdyMC,QSZTFld,gssjSQL:string;
  NextExamMan:string;  //下一个审批人员
  QsLv:Integer;
  ManQpJE:Double;
  label redo;
begin
  GetQSTaskInfoByID(vTaskID);    //根据ID获取签审任务的相关信息
  if TaskID='' then begin
    MessageError('错误：!!!未找到匹配的签审任务!!!，请重新发起审核！');
    Exit;
  end;

  if TblExistFld(MainTbl,'业务员名称') then ZdyMC := GetFldValue(MainTbl,'业务员名称',KeyFld+'='+addYH(KeyNo))
  else if TblExistFld(MainTbl,'制单员名称') then ZdyMC := GetFldValue(MainTbl,'制单员名称',KeyFld+'='+addYH(KeyNo))
  else if TblExistFld(MainTbl,'录入员') then ZdyMC := GetFldValue(MainTbl,'录入员',KeyFld+'='+addYH(KeyNo))
  else ZdyMC := PuserName;

  QsLv := QsLevel+1;
  NextExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,ThisDDH,RmbJE,QsLv); //获取单据某制单人员的审批人员,如果人名为“已通过” 则审批结束
  while True do begin
    if SameText(NextExamMan,PuserName)=True then begin   //如果下一个签审人员仍为本人，则转到下一级
      QsLv := QsLv +1;
      NextExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,ThisDDH,RmbJE,QsLv);
    end else
    if SameText(NextExamMan,ZdyMC)=True then begin   //如果下一个签审人员是制单员本人，则转到下一级
      QsLv := QsLv +1;
      NextExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,ThisDDH,RmbJE,QsLv);
    end else
    if HasPassedThisTask(BllName,KeyNo,NextExamMan)=True then Begin   //如果下一个审批人员曾经同意过这个签审单，则转到下一级
      QsLv := QsLv +1;
      NextExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,ThisDDH,RmbJE,QsLv);
    end else begin
      Break;
    end;
  end;
  ManQpJE := GetManRuleQPJE(BllName,NextExamMan);    //查询签审规则查询签审主管的起评金额
  if (ManQpJE>0) and (ManQpJE>RmbJE) then begin    //如果当前审批人员的起评金额超过当前金额,转换至下一个评审人
    redo:
    QsLv:=QsLv+1;
    NextExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,KeyNo,ZdyMC,ThisDDH,RmbJE,QsLv); //获取单据某制单人员的审批人员
    ManQpJE := GetManRuleQPJE(BllName,NextExamMan);    //查询签审规则查询签审主管的起评金额
    if (ManQpJE>0) and (ManQpJE>RmbJE) then begin    //如果当前审批人员的起评金额超过当前金额,转换至下一个评审人
      goto redo;
    end;
  end;

  if cxRbPass.Checked then Qs := cxRbPass.Caption
  else if cxRbunPass.Checked then Qs := cxRbunPass.Caption
  else Qs := cxRbStop.Caption;

  if cxRbPass.Checked then begin    //同意
    if SameText('已通过',NextExamMan) then Begin
      QsState := '已通过';                                    //签审状态:未提交，待审，审批中，已退回，已通过，已中止
    End else begin
      QsState := '审批中';
    end;
  end else
  if cxRbunPass.Checked then begin   //不同意
    QsState := '已退回';
  end else
  if cxRbStop.Checked then begin   //中止
    QsState := '已中止';
  end else begin
    QsState := '未知';
  end;

  if Pos('-技术',BllName)=0 then begin
    QSZTFld:='签审状态';
  end else begin
    QSZTFld:='技术签审状态';
  end;
  DSQL.Clear;

  DSQL.Add('UPDATE 签审任务列表 ');
  DSQL.Add('  SET 已删除=1, ');
  DSQL.Add('      更新时间=GETDATE() ');
  DSQL.Add('WHERE 任务ID<>'+addYH(TaskID));
  DSQL.Add('  AND 签审级别='+inttostr(QsLevel));  //签审级别(当前)
  DSQL.Add('  AND 单据名称='+addYH(BllName));
  DSQL.Add('  AND 单据号码='+addYH(KeyNo));
  DSQL.Add(' ; ');

  DSQL.Add('UPDATE 签审任务列表 ');
  DSQL.Add('  SET 是否已审=1, ');
  DSQL.Add('      签审日期=GETDATE(), ');
  DSQL.Add('      更新时间=GETDATE(), ');
  DSQL.Add('      签审签名=' +addYH(PUserName)+ ', ');
  DSQL.Add('      签审结论='+addYH(Qs)+ ', ');
  DSQL.Add('      签审意见='+addYH(cxMemo1.Lines.Text) );
  DSQL.Add('WHERE 任务ID='+addYH(TaskID) +';' );
  DSQL.Add('  ');
  if MyPos(QsState,'已退回,已中止',',')=0 then begin
    DSQL.Add(Format('UPDATE %s SET %s=''%s''#gssjSQL# WHERE %s=''%s'' ',[MainTbl,QSZTFld,QsState,KeyFld,KeyNo]));   //更新单据的签审状态
  end else begin
    DSQL.Add(Format('UPDATE %s SET %s=''%s''#gssjSQL#,提交=0 WHERE %s=''%s'' ',[MainTbl,QSZTFld,QsState,KeyFld,KeyNo]));   //更新单据的签审状态
  end;
  if TblExistFld(MainTbl,'更新时间')=True then begin
    gssjSQL:=',更新时间=GETDATE()';
  end else begin
    gssjSQL:='';
  end;
  DSQL.Text:=StringReplace(DSQL.Text,'#gssjSQL#',gssjSQL,[rfReplaceAll]);

  RunSQL(DSQL);

  OnSignPassed(vTaskID);   // 签审通过时调用此方法

  if SameText('审批中',QsState) then Begin    //继续提交给下一个领导审批
    AddSignTask(BllName,MainTbl,KeyFld,KeyNo,ThisDDH,QsZY,NextExamMan,QsLv,sBB,TaskJE,SQMan);  //添加下一级签审任务
  end;
  if SameText('已通过',QsState) and SameText('采购加工合同',MainTbl) then begin
    //采购合同签审通过后，自动更新关联的入库单的对应的采购价格
    UpdateRkdMxPriceByCGHT(KeyNo);  //根据合同号更新原材料入库明细的采购价格
  end;

end;

procedure TFrmQsTxt.PassBatchTask;  //批量通过签审任务
var
  vTaskID:string;
  Idx:Integer;
begin
  if Assigned(TkIDList)=False then begin
    Exception.Create('意外：TkIDList为空值，请联系管理员！');
    Abort;
  end;
  try
    MsgPnl.ShowPnlCenter('正在签审,请稍候。。。');
    for Idx := 0 to TkIDList.Count - 1 do begin
      vTaskID := TkIDList.Strings[Idx];
      PassOneTaskID(vTaskID);   //通过单一一个任务
    end;
  finally
    MsgPnl.HidePnl;
  end;


end;


end.
