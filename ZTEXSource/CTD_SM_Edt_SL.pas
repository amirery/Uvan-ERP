unit CTD_SM_Edt_SL;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMemo, StdCtrls, AutoGrpBox, cxLabel, AutoPnl,DB,ADODB, Math, Imm, Menus,
  TntStdCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Pgt_Controls, PgtPanel, Buttons;

type
  TFrmSMedtSL = class(TFrmBase)
    PnlMain: TAutoPanel;
    GrpInput: TAutoGrpBox;
    GrpWait: TAutoGrpBox;
    BoxTM2: TcxMemo;
    LblWarn: TLabel;
    LblPrn: TcxLabel;
    GrpDeal: TAutoGrpBox;
    BoxTM3: TcxMemo;
    LblHint: TcxLabel;
    SCMTimer: TTimer;
    TestAA: TcxLabel;
    TestBB: TcxLabel;
    PopupMenu1: TPopupMenu;
    MnuAuto: TMenuItem;
    MsgPnl: TAutoPanel;
    BoxTM: TcxMemo;
    GrpResult: TAutoGrpBox;
    cxPrn: TcxLabel;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsSM: TADOQuery;
    dsSM: TDataSource;
    View1LDID: TcxGridDBColumn;
    View1SCM: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1SMR: TcxGridDBColumn;
    View1ZXSJ: TcxGridDBColumn;
    View1DDSL: TcxGridDBColumn;
    View1BBSL: TcxGridDBColumn;
    View1YSSL: TcxGridDBColumn;
    View1WSSL: TcxGridDBColumn;
    View1KS: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1SKU: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    PnlEdit: TPgtPanel;
    View1BGSL: TcxGridDBColumn;
    Label1: TLabel;
    Boxold: TcxTextEdit;
    Label2: TLabel;
    BoxNew: TcxTextEdit;
    BtnDel: TBitBtn;
    BtnEdt: TBitBtn;
    BtnClose: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure LblPrnClick(Sender: TObject);
    procedure SCMTimerTimer(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TestAAClick(Sender: TObject);
    procedure TestBBClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BoxTMEnter(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MnuAutoClick(Sender: TObject);
    procedure BoxTMKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxPrnClick(Sender: TObject);
    procedure PnlEditDoShow(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure PnlEditButtonClick(Sender: TObject);
    procedure BtnCloseClick(Sender: TObject);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure BtnDelClick(Sender: TObject);
    procedure BtnEdtClick(Sender: TObject);
  private
    { Private declarations }
    procedure rePosForm;  //恢复窗体的位置
    procedure reSizeControls;               //重新定义控件尺寸
    procedure AddTMtoWaitList(sTM:string);  //将条码加入至等待列表
    procedure AnalyEMPCode(sTM,Txm,sJQBH:string);  //分析处理员工码数据
    procedure AnalySCMCode(sTM:string);  //分析处理生产码数据
    procedure GetQtyFromSCMB(Scm:string;vSL:integer;out Qty,Ddh:string);  //从生产码表中获取数量

    procedure AddEmpScanLog(GunID,QRCode,EmpCode,GxMC,EmpFac,FacRoom,Depart,EmpXM:string); //增加员工码扫码日志
    procedure AddScmScanLog(GunID,QRCode,ScmCode,OrderNo,Qty,GxMC,EmpFac,FacRoom,Depart,EmpXM:string); //增加生产码扫码日志

    Function ReportSMinfoToDB(sJQBH,sTM,Scm,Ddh,Qty,sID:string;MsgPnl:TAutoPanel=nil):string;  //将扫码信息写入报工数据

    procedure OpenCdsSMData;  //打开扫码历史数据
  public
    { Public declarations }
    CurSMan,CurGxMC:string;
    POwner:TComponent;
  end;

var
  FrmSMedtSL: TFrmSMedtSL;
  ReportWorkAfterScan:Boolean;  //扫码后是否立即报工

Function CtdSMEdtSL(Owner:TComponent=nil):Boolean;  //扫码修改数量

function ReportSCMtoDB(CodeUUID,sID,Scm,GxMC,EmpXM,EmpFac,Depart,sMsg:string;NewQty:string='0';MsgPnl:TAutoPanel=nil):string;  //将生产码报工到生产报工
function SumBGTotal(sID,BgFld:string):Boolean;  //汇总报工合计数
procedure UpdateSCANLog(CodeUUID,DealState:string);  //更新扫码日志的处理状态


implementation

uses
  Sv_Data,MyPublic,Values,ImmKeybord, SCSM_Log, SC_SM_Record, Config_sv;

{$R *.dfm}

Function CtdSMEdtSL(Owner:TComponent=nil):Boolean;  //扫码修改数量
begin
  FrmSMedtSL:=TFrmSMedtSL.Create(Owner);
  FrmSMedtSL.POwner:=Owner;
  Result:=FrmSMedtSL.ShowModal=mrOk;
  FrmSMedtSL.Free;
end;

{ TFrmSMedtSL }

procedure TFrmSMedtSL.ClassTimerTimer(Sender: TObject);
begin
  if Self.ActiveControl<>BoxTM then begin
    if BoxTM.CanFocus then BoxTM.SetFocus;
  end;
  DisableChineseIME;       //禁止中文输入法
  SetForegroundWindow(Self.Handle);
  if ClassTimer.Tag=0 then begin
    BoxTM.ImeMode:=imDisable;
    rePosForm;  //恢复窗体的位置
    ClassTimer.Tag:=1;
    OpenCdsSMData;  //打开扫码历史数据
  end;
  View1.ShowColumnAfterFieldName('报工数量','本包数量');
//  ClassTimer.Enabled:=False;
end;

procedure TFrmSMedtSL.cxPrnClick(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  try
    OpenSCSMLog(CurSMan,CurGxMC,FormatDateTime('yyyymmdd',Date));   //打开生产扫码记录
  finally
    ClassTimer.Enabled:=True;
  end;
end;

procedure TFrmSMedtSL.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ClassTimer.Enabled:=False;
  inherited;
  EnableChineseIME;        //激活中文输入法
end;

procedure TFrmSMedtSL.FormCreate(Sender: TObject);
begin
  inherited;
  ReportWorkAfterScan:=Get_Prop('扫码后是否立即报工')='是';
  
end;

procedure TFrmSMedtSL.FormResize(Sender: TObject);
begin
  inherited;
  reSizeControls;    //重新定义控件尺寸
  SetINI(Self.ClassName,'Left',IntToStr(Self.Left),'');
  SetINI(Self.ClassName,'Top',IntToStr(Self.Top),'');
  SetINI(Self.ClassName,'Width',IntToStr(Self.Width),'');
  SetINI(Self.ClassName,'Height',IntToStr(Self.Height),'');
end;

procedure TFrmSMedtSL.FormShow(Sender: TObject);
begin
  inherited;
  reSizeControls;    //重新定义控件尺寸
  CurSMan:=Get_Prop('最新扫码人-'+GetComputerName);
  CurGxMC:=Get_Prop('最新工序名-'+GetComputerName);
end;

procedure TFrmSMedtSL.LblPrnClick(Sender: TObject);
var
  sTM,sGxMC,sJQBH:string;
  Idx:Integer;
begin
  DList.Text:=BoxTM.Text;
  BoxTM.Text:='';
  for Idx:=DList.Count-1 downto 0 do begin
    if Trim(DList.Strings[Idx])='' then DList.Delete(Idx);
  end;
  sTM:=DList.Text;
  sTM:=StringReplace(sTM,#13,'',[rfReplaceAll]);  //删除回车符
  sTM:=StringReplace(sTM,#10,'',[rfReplaceAll]);  //删除换行符
  sTM:=Trim(sTM);
  if sTM='' then Exit;

  LblHint.Caption:='';
  WriteLog(sTM);

  sJQBH:=GetMachineNo(sTM,MsgPnl);
  if sJQBH='' then Exit;

  AddTMtoWaitList(sTM);  //将条码加入至等待列表

  sGxMC:=GetGxMCByMachineNo(sTM,MsgPnl);   //根据条码中的机器编号获取该机器已绑定的员工工序名称信息

  if (sGxMC>'') and (BoxTM2.Lines.Count>0) then begin
    SCMTimer.Enabled:=True;
  end else begin
    SCMTimer.Enabled:=False;
  end;
end;

procedure TFrmSMedtSL.MnuAutoClick(Sender: TObject);
begin
  inherited;
  if MnuAuto.Checked then begin
    SetINI('启动后','自动打开的模块','--'+Self.ClassName,'');
  end else begin
    SetINI('启动后','自动打开的模块',Self.ClassName,'');
  end;
end;

procedure TFrmSMedtSL.OpenCdsSMData;  //打开扫码历史数据
begin
  if cdsSM.Active then cdsSM.Close;
  try
    cdsSM.Open;
  except on E: Exception do begin
    WriteLog(E.Message);
    MsgPnl.ShowPnlCenter(E.Message,1500);
  end; end;
end;

procedure TFrmSMedtSL.PnlEditButtonClick(Sender: TObject);
begin
  inherited;
  ClassTimer.Enabled:=True;
end;

procedure TFrmSMedtSL.PnlEditDoShow(Sender: TObject);
var
  vID:Integer;
  oldSL:Integer;
begin
  inherited;
  vID:=GetII(cdsSM,'ID');
  oldSL:=GetII(cdsSM,'报工数量');
  PnlEdit.Tag:=vID;
  PnlEdit.Caption:=Format('修改扫码数量  (ID:%d)',[vID]);
  Boxold.Text:=IntToStr(oldSL);
  BoxNew.Text:=IntToStr(oldSL);
  ClassTimer.Enabled:=False;
end;

procedure TFrmSMedtSL.PopupMenu1Popup(Sender: TObject);
var
  AutoFrmClass:string;
begin
  inherited;
  AutoFrmClass:=GetINI('启动后','自动打开的模块','');
  MnuAuto.Checked:=(Self.ClassName=AutoFrmClass);
end;

procedure TFrmSMedtSL.rePosForm;
var
  vLeft,vTop,vWid,vHgt:Integer;
begin
  vLeft:=20;
  vTop:=20;
  vWid:=Screen.WorkAreaWidth-(vLeft*2);
  vHgt:=Screen.WorkAreaHeight-(vTop*2);
  Self.Left:=vLeft;
  Self.Top:=vTop;
  Self.Width:=vWid;
  Self.Height:=vHgt;
  reSizeControls;               //重新定义控件尺寸
end;

procedure TFrmSMedtSL.reSizeControls;    //重新定义控件尺寸
begin
  GrpInput.Width:=Self.Width-27;
  GrpWait.Width:=Self.Width-27;
  GrpResult.Top:=GrpWait.Top+GrpWait.Height+8;
  GrpDeal.Top:=GrpResult.Top;

  LblPrn.Width:=Self.Width-27;
  GrpDeal.Width:=80;
  GrpDeal.Left:=Self.Width-27-GrpDeal.Width;
  GrpResult.Width:=Self.Width-GrpDeal.Width-27-8;
  GrpResult.Height:=LblHint.Top-GrpDeal.Top-8;
  GrpDeal.Height:=GrpResult.Height;
  LblHint.Caption:='当前数据库:'+GetConnIPDBName(SvData.ADOC.ConnectionString);   //返回连接的服务器+数据库名称
end;

procedure TFrmSMedtSL.SCMTimerTimer(Sender: TObject);
var
  Idx,Kdx:Integer;
  sTM,GxMC:string;
begin
  if BoxTM2.Lines.Count=0 then Exit;
  SCMTimer.Enabled:=False;
  LockSCMTimer.Acquire;
  SCMTimer.Enabled:=False;
  try
    DList.Assign(BoxTM2.Lines);
    for Idx:=0 to DList.Count-1 do begin
      sTM:=DList.Strings[Idx];
      LblHint.Caption:=FormatDateTime('hh:nn:ss zzz',Now)+Format('->处理生产码[%s]的报工数据.',[sTM]);
      GxMC:=GetGxMCByMachineNo(sTM,MsgPnl);
      if GxMC>'' then begin
        Kdx:=BoxTM2.Lines.IndexOf(sTM);
        if Kdx<>-1 then BoxTM2.Lines.Delete(Kdx);
        AnalySCMCode(sTM);  //分析处理生产码数据
      end;
    end;
    OpenCdsSMData;  //打开扫码历史数据
  finally
    SCMTimer.Enabled:=True;
    LockSCMTimer.Release;
  end;
end;

procedure TFrmSMedtSL.TestAAClick(Sender: TObject);
begin
  inherited;
  DisableChineseIME;       //禁止中文输入法
end;

procedure TFrmSMedtSL.TestBBClick(Sender: TObject);
begin
  inherited;
  EnableChineseIME;        //激活中文输入法
end;

procedure TFrmSMedtSL.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  PnlEdit.ShowCenter();
  PnlEdit.OnDoShow(PnlEdit);
end;

procedure TFrmSMedtSL.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxBB,KdxYS,KdxWS:Integer;
  slBB,slYS,slWS:Integer;
begin
  inherited;
  KdxBB:=View1.GetItemIndex('本包数量');
  KdxYS:=View1.GetItemIndex('已扫数量');
  KdxWS:=View1.GetItemIndex('未扫数量');
  if (KdxBB=-1) or (KdxYS=-1) or (KdxWS=-1) then Exit;

  slBB:=toI(AViewInfo.GridRecord.Values[KdxBB]);
  slYS:=toI(AViewInfo.GridRecord.Values[KdxYS]);
  slWS:=toI(AViewInfo.GridRecord.Values[KdxWS]);

  if (slYS>slBB) and (AViewInfo.Item.Index=KdxYS) then begin
    ACanvas.Brush.Color:=clRed;
    ACanvas.Font.Color:=clWhite;
  end;
  if (slWS<0) and (AViewInfo.Item.Index=KdxWS) then begin
    ACanvas.Brush.Color:=clRed;
    ACanvas.Font.Color:=clWhite;
  end else
  if (slWS=0) and (AViewInfo.Item.Index=KdxYS) then begin
    ACanvas.Brush.Color:=clLime;
    ACanvas.Font.Color:=clBlack;
  end else
  if (slWS>0) and (AViewInfo.Item.Index=KdxWS) then begin
    ACanvas.Brush.Color:=clWebOrange;
    ACanvas.Font.Color:=clBlack;
  end;
end;

procedure TFrmSMedtSL.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if Assigned(AFocusedRecord) and PnlEdit.Visible then begin
    PnlEdit.OnDoShow(PnlEdit);
  end;
end;

procedure TFrmSMedtSL.AddTMtoWaitList(sTM: string);   //将条码加入至等待列表
var
  YGM,SCM,sJQBH:string;
begin
  sTM:=StringReplace(sTM,'，',',',[rfReplaceAll]); //替换中文逗号
  sJQBH:=GetMachineNo(sTM,MsgPnl);    //获取机器编号
  YGM:=GetJSONKeyValue(sTM,'员工码');
  if YGM='' then GetJSONKeyValue(sTM,'EMPCODE');
  if YGM>'' then begin
    AnalyEMPCode(sTM,YGM,sJQBH);  //分析处理员工码数据
  end else begin
    SCM:=GetJSONKeyValue(sTM,'PPCODE');    //生产码
    if SCM='' then begin
      LblHint.Caption:='无效的条码:'+sTM;
      DList.Text:=LblHint.Caption;
      DList.SaveToFile(ExtractFilePath(ParamStr(0))+'无效的条码.Txt');
      MsgPnl.ShowPnlCenter(LblHint.Caption,3000);
      Exit;
    end;
    BoxTM2.Lines.Add(sTM);
  end;
end;

procedure TFrmSMedtSL.AddEmpScanLog(GunID,QRCode,EmpCode,GxMC,EmpFac,FacRoom,Depart,EmpXM:string); //增加员工码扫码日志
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Add('SELECT * FROM 生产_扫码已处理 WHERE ID=0 ');
    Qry.Open;
    Qry.Append;
    SampleData(Qry,'SCM',EmpCode);              //,,,,,,,,,,
    SampleData(Qry,'ScanDate',Now,True);
    SampleData(Qry,'GunID',GunID);
    SampleData(Qry,'DealMsg','员工码');
    SampleData(Qry,'GxMC',GxMC);
    SampleData(Qry,'EmpXM',EmpXM);
    SampleData(Qry,'EmpFac',EmpFac);
    SampleData(Qry,'Depart',Depart);
    SampleData(Qry,'FacRoom',FacRoom);
    SampleData(Qry,'QRCode',QRCode);
    SampleData(Qry,'QRHost',GetComputerName());
    SampleData(Qry,'uuid',GetUUID);
    SampleData(Qry,'DealDate',Now);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSMedtSL.AddScmScanLog(GunID,QRCode,ScmCode,OrderNo,Qty,GxMC,EmpFac,FacRoom,Depart,EmpXM:string); //增加生产码扫码日志
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Add('SELECT * FROM 生产_扫码已处理 WHERE ID=0 ');
    Qry.Open;
    Qry.Append;
    SampleData(Qry,'uuid',GetUUID);
    SampleData(Qry,'DealDate',Now);
    SampleData(Qry,'ScanDate',Now,True);
    SampleData(Qry,'GunID',GunID);
    SampleData(Qry,'QRCode',QRCode);
    SampleData(Qry,'SCM',ScmCode);
    SampleData(Qry,'OrderNo',OrderNo);
    SampleData(Qry,'Qty',StrToIntDef(Qty,0));
    SampleData(Qry,'GxMC',GxMC);
    SampleData(Qry,'EmpFac',EmpFac);
    SampleData(Qry,'FacRoom',FacRoom);
    SampleData(Qry,'Depart',Depart);
    SampleData(Qry,'EmpXM',EmpXM);
    SampleData(Qry,'QRHost',GetComputerName());
    SampleData(Qry,'DealMsg',Format('已报工,%s:%s',[GxMC,Qty]));
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSMedtSL.AnalyEMPCode(sTM,Txm,sJQBH: string);   //分析处理员工码数据
var
  Qry:TAdoQuery;
  GxMC,FacName,FacRoom,Depart,EmpName:string;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT * FROM F_员工码表 ');
    Qry.SQL.Add('WHERE 员工码='+addYH(Txm));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      GxMC:=GetSS(Qry,'工序');
      FacName:=GetSS(Qry,'工厂');;       //工厂
      FacRoom:=GetSS(Qry,'车间');;       //车间
      Depart:=GetSS(Qry,'所属部门');;    //所属部门
      EmpName:=GetSS(Qry,'员工姓名');;   //员工姓名

      UpdateSMQrec(sJQBH,GxMC,FacName,FacRoom,Depart,EmpName);  //更新或增加扫码器信息记录

      BoxTM3.Lines.Clear;     //先清空
      BoxTM3.Lines.Insert(0,FormatDateTime('hh:nn:ss->',Now)+Format('机器号:%s,员工码:%s,工序:%s,姓名:%s',[sJQBH,Txm,GxMC,EmpName]));

      AddEmpScanLog(sJQBH,sTM,Txm,GxMC,FacName,FacRoom,Depart,EmpName); //增加员工码扫码日志

      CurSMan := EmpName;
      CurGxMC:=GxMC;
      Set_Prop('最新扫码人-'+GetComputerName,CurSMan);
      Set_Prop('最新工序名-'+GetComputerName,CurGxMC);
      AddPrnTask('扫码生产人员',CurSMan);
      AddPrnTask('扫码工序名称',CurGxMC);
      AddPrnTask('扫码生产日期',FormatDateTime('yyyymmdd',Date));
      OpenCdsSMData;  //打开扫码历史数据

    end else begin
      LblHint.Caption:=Format('员工码:%s无效,没有找到员工码数据!',[Txm]);
      BoxTM3.Lines.Insert(0,FormatDateTime('hh:nn:ss->',Now)+LblHint.Caption);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSMedtSL.GetQtyFromSCMB(Scm:string;vSL:integer;out Qty,Ddh:string);  //从生产码表中获取数量
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Add('SELECT * FROM 生产_生产码表 ');
    Qry.SQL.Add('WHERE 生产码='+addYH(scm));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      vSL:=GetII(Qry,'本包数量');
      Qty:=IntToStr(vSL);
      if Ddh='' then begin
        Ddh:=GetSS(Qry,'订单号');
      end;
    end else begin
      MessageError(Format('扫码失败,生产码"%s"在生产码表中不存在!',[Scm]));
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure GetDDHsIDBySCM(Scm:string;out Ddh,sID:string);  //根据生产码获取订单号和sID
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT 生产码,订单号,LDID,已扫工序 FROM 生产_生产码表 ');
    Qry.SQL.Add('WHERE 生产码='+addYH(Scm));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if GetSS(Qry,'订单号')>'' then DDH:=GetSS(Qry,'订单号');
      if GetII(Qry,'LDID')>0 then sID:=IntToStr(GetII(Qry,'LDID'));
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmSMedtSL.AnalySCMCode(sTM: string);  //分析处理生产码数据
var
  vSL:Integer;
  sJQBH,slStr,sMsg:string;
  Scm,Ddh,Qty,sID:string;
begin
  sTM:=StringReplace(sTM,'，',',',[rfReplaceAll]); //替换中文逗号
  sJQBH:=GetMachineNo(sTM,MsgPnl);  //获取机器编号信息
  slStr:=GetTMSLstr(sTM,MsgPnl);  //获取条码中的数量字符串

  Scm:=GetJSONKeyValue(sTM,'PPCODE');   //获取生产码
  Ddh:=GetJSONKeyValue(sTM,'ORDERNO');  //获取订单号
  sID:=GetJSONKeyValue(sTM,'ID');       //获取生产明细ID
  if (Ddh='') Or (sID='') then begin
    GetDDHsIDBySCM(Scm,Ddh,sID);  //根据生产码获取订单号和sID
  end;

  vSL:=Ceil(StrtoFloatDef(slStr,-1));
  if vSL<0 then begin
    LblHint.Caption:=Format('数量"%s"无效,必须是有效的整数!',[slStr]);
    MsgPnl.ShowPnlCenter(LblHint.Caption,3000);
    BoxTM3.Lines.Insert(0,FormatDateTime('hh:nn:ss->',Now)+LblHint.Caption);
    WriteLog(sTM+':'+LblHint.Caption);
    Exit;
  end;
  Qty:=IntToStr(vSL);    //                                GetJSONKeyValue(sTM,'PKQTY');    //获取本包数量
  if (vSL = 0) or (vSL = 1) or (vSL = 9999) then begin
    GetQtyFromSCMB(Scm,vSL,Qty,Ddh);  //从生产码表中获取数量
    BoxTM3.Lines.Insert(0,FormatDateTime('hh:nn:ss->',Now)+sTM+Format(',默认数量:%s',[Qty]));   //显示历史记录
  end else begin
    BoxTM3.Lines.Insert(0,FormatDateTime('hh:nn:ss->',Now)+sTM);   //显示历史记录
  end;

  sMsg:=ReportSMinfoToDB(sJQBH,sTM,Scm,Ddh,Qty,sID,MsgPnl);  //将扫码信息写入报工数据
  BoxTM3.Lines.Insert(0,FormatDateTime('hh:nn:ss->',Now)+sMsg);   //显示历史记录
  LblHint.Caption:='扫码结果:'+FormatDateTime('hh:nn:ss->',Now)+sMsg;
end;

procedure TFrmSMedtSL.BoxTMEnter(Sender: TObject);
begin
  inherited;
//  if BoxTM.Tag=0 then begin
//    BoxTM.Tag:=1;
//    SimulateRightShiftPress;   //模拟右SHIFT键
//  end;
end;

procedure TFrmSMedtSL.BoxTMKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  SCMTimer.Enabled:=False;
  SCMTimer.Enabled:=True;
  LblHint.Caption:=FormatDateTime('hh:nn:ss zzz',Now)+'->生产扫码计时器已重置.';

  if Key=VK_RETURN then begin
    LblPrn.OnClick(LblPrn);
  end;

end;

procedure TFrmSMedtSL.BtnCloseClick(Sender: TObject);
begin
  inherited;
  PnlEdit.Visible:=False;
  if BoxTM.CanFocus then BoxTM.SetFocus;
  ClassTimer.Enabled:=True;
end;

procedure TFrmSMedtSL.BtnDelClick(Sender: TObject);
var
  vID,bSL:Integer;
  sGX:string;
begin
  inherited;
  vID:=GetII(cdsSM,'ID');
  sGX:=GetSS(cdsSM,'工序名称');
  bSL:=GetII(cdsSM,'报工数量');
  if vID<>PnlEdit.Tag then begin
    MessageError(Format('ID号"%d与记忆ID:%d不匹配,异常!',[vID,PnlEdit.Tag]));
    Exit;
  end;
  if MessageYesCancel(Format('确认要删除当前[%s]数量为[%d]的扫码数据吗?',[sGx,bSL]))<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Add(Format('DELETE FROM 生产传递单明细_生产 WHERE ID=%d ',[vID]));
  RunSQL(DSQL);
  cdsSM.Delete;
  PnlEdit.Visible:=False;
  ClassTimer.Enabled:=True;
end;

procedure TFrmSMedtSL.BtnEdtClick(Sender: TObject);
var
  vID,vNew:Integer;
  sGX,sNew:string;
begin
  inherited;
  vID:=GetII(cdsSM,'ID');
  sGX:=GetSS(cdsSM,'工序名称');
  if vID<>PnlEdit.Tag then begin
    MessageError(Format('ID号"%d与记忆ID:%d不匹配,异常!',[vID,PnlEdit.Tag]));
    Exit;
  end;
  sNew:=Trim(BoxNew.Text);
  vNew:=StrToIntDef(sNew,0);
  if MessageYesCancel(Format('确认要修改为新的扫码数量[%d]吗?',[vNew]))<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Add(Format('UPDATE 生产传递单明细_生产 SET 报工数量=%d,#GX#数=%d WHERE ID=%d ',[vNew,vNew,vID]));
  DSQL.Text:=StringReplace(DSQL.Text,'#GX#',sGX,[rfReplaceAll, rfIgnoreCase]);
  RunSQL(DSQL);
  cdsSM.Close;
  cdsSM.Open;
  PnlEdit.Visible:=False;
  ClassTimer.Enabled:=True;
end;

Function TFrmSMedtSL.ReportSMinfoToDB(sJQBH,sTM,Scm,Ddh,Qty,sID:string;MsgPnl:TAutoPanel=nil):string;  //将扫码信息写入报工数据
var
  smLog:TADOQuery;
  sZT,CodeUUID,sMsg,OutMsg:string;
  GxMC,FacName,FacRoom,Depart,EmpName:string;
begin
  Result:='';
  GetSMQrec(sJQBH,GxMC,FacName,FacRoom,Depart,EmpName);  //根据机器编号获取机器员工码信息
  AddScmScanLog(sJQBH,sTM,Scm,Ddh,Qty,GxMC,FacName,FacRoom,Depart,EmpName);   ////增加生产码扫码日志

  smLog:=CreateAdoQ(ltOptimistic);
  try
    smLog.SQL.Add('SELECT  * FROM 生产_扫码日志');
    smLog.SQL.Add('WHERE 生产码='+addYH(Scm));
    smLog.SQL.Add('  AND 工序名称='+addYH(GxMC));
    smLog.SQL.Add('  AND ISNULL(无效扫码,0)=0 ');
    smLog.SQL.Add('order by ID desc ');
    smLog.Open;
    if smLog.RecordCount>0 then begin     //如果原来有扫码记录
      smLog.First;
      while not smLog.Eof do begin
        sZT:=GetSS(smLog,'处理状态');
        sZT:=StringReplace(sZT,'待处理','已处理:判为无效',[]);
        SampleData(smLog,'无效扫码',True);
        SampleData(smLog,'处理状态',sZT);
        if smLog.State in [dsInsert,dsEdit] then smLog.Post;
        smLog.Next;
      end;
    end;
    //增加一条新的扫码日志
    CodeUUID:=GetUUID;
    smLog.Append;
    SampleData(smLog,'CodeUUID',CodeUUID);         //,,,,,,,,,,,,,,,
    SampleData(smLog,'生产码',Scm);
    SampleData(smLog,'工序名称',GxMC);
    SampleData(smLog,'本包数量',Qty);
    SampleData(smLog,'ScanDate',Now,True);
    SampleData(smLog,'remoteIP',GetIpAddress);
    SampleData(smLog,'remotePort',0);
    SampleData(smLog,'QRCode',sTM);
    SampleData(smLog,'类型','SCM');
    SampleData(smLog,'处理状态',Format('%s:%s,...待处理...',[GxMC,Qty]));
    SampleData(smLog,'扫码人',EmpName);
    SampleData(smLog,'所属部门',Depart);
    SampleData(smLog,'工厂',FacName);
    SampleData(smLog,'车间',FacRoom);
    SampleData(smLog,'订单号',Ddh);
    SampleData(smLog,'备注','采集器扫码');
    if smLog.State in [dsInsert,dsEdit] then smLog.Post;

    if GxMC='检验' then begin    //检验扫码后立即更改本包数量
      sMsg:=FormatDateTime('yyyy-mm-dd hh:nn:ss',Now);
      sMsg:=Format('%s%s于%s扫码修改为%s',[GxMC,EmpName,sMsg,Qty]);
      DSQL.Clear;
      DSQL.Add('UPDATE 生产_生产码表 SET 本包数量=#Qty#,');
      DSQL.Add('  修改日志=ISNULL(CAST(修改日志 AS VARCHAR(1000)),SPACE(0))+CHAR(13)+''#sMsg#'' ');
      DSQL.Add('WHERE 生产码=''#Scm#''');
      DSQL.Text:=StringReplace(DSQL.Text,'#Qty#',Qty,[rfReplaceAll, rfIgnoreCase]);
      DSQL.Text:=StringReplace(DSQL.Text,'#sMsg#',sMsg,[rfReplaceAll, rfIgnoreCase]);
      DSQL.Text:=StringReplace(DSQL.Text,'#Scm#',Scm,[rfReplaceAll, rfIgnoreCase]);
      RunSQL(DSQL.Text);
    end;

    //以下处理已入生产报工明细的数据
    if ReportWorkAfterScan=True then begin     //扫码后是否立即报工
      OutMsg:=ReportSCMtoDB(CodeUUID,sID,Scm,GxMC,EmpName,FacName,Depart,sTm,Qty,MsgPnl);  //将生产码报工到生产报工
      Result:=OutMsg;
    end;
  finally
    smLog.Free;
  end;
end;

procedure UpdateSCANLog(CodeUUID,DealState:string);  //更新扫码日志的处理状态
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('UPDATE 生产_扫码日志 ');
    Qry.SQL.Add('  SET 已处理=1, ');
    Qry.SQL.Add('      处理时间=GETDATE(), ');
    Qry.SQL.Add('      处理状态='+addYH(DealState));
    Qry.SQL.Add('WHERE CodeUUID='+addYH(CodeUUID) );
    Qry.SQL.Add('  AND ISNULL(已处理,0)=0 ');
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

function SumBGTotal(sID,BgFld:string):Boolean;  //汇总报工合计数
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('UPDATE 生产传递单明细 ');
    Qry.SQL.Add('  SET #Fld#=B.BGHJS ');
    Qry.SQL.Add('FROM 生产传递单明细 A, ');
    Qry.SQL.Add('(SELECT FROM_ID,SUM(ISNULL(#Fld#,0)) as BGHJS FROM 生产传递单明细_生产 ');
    Qry.SQL.Add(' WHERE FROM_ID=#ID# ');
    Qry.SQL.Add(' GROUP BY FROM_ID) B ');
    Qry.SQL.Add('WHERE A.ID=B.FROM_ID ');
    Qry.SQL.Add('  AND A.ID=#ID# ');
    Qry.SQL.Text:=StringReplace(Qry.SQL.Text,'#Fld#',BgFld,[rfReplaceAll]);
    Qry.SQL.Text:=StringReplace(Qry.SQL.Text,'#ID#',sID,[rfReplaceAll]);
    Result:=Qry.ExecSQL>0;
  finally
    Qry.Free;
  end;
end;

function ReportSCMtoDB(CodeUUID,sID,Scm,GxMC,EmpXM,EmpFac,Depart,sMsg:string;NewQty:string='0';MsgPnl:TAutoPanel=nil):string;  //将生产码报工到生产报工
var
  Qtk,Qsc,Qtm:TADOQuery;
  BgFld,sErr,YsGX:string;
  bbSL:Integer;
begin
  BgFld:=Format('%s数',[GxMC]);
  Qtk:=CreateAdoQ(ltBatchOptimistic);
  Qsc:=CreateAdoQ(ltOptimistic);
  Qtm:=CreateAdoQ(ltOptimistic);
  try
    Qsc.SQL.Add('SELECT * FROM 生产传递单明细_生产 ');
    Qsc.SQL.Add('WHERE 生产码='+addYH(Scm));
    Qsc.SQL.Add('  AND 工序名称='+addYH(GxMC));

    Qtk.SQL.Add('SELECT MB.生产码,MB.编号,MB.本包数量,MB.每包数量,MB.订单数量,MB.包数,MB.LDUUID,TK.* ');
    Qtk.SQL.Add('FROM 生产_生产任务View TK ');
    Qtk.SQL.Add('LEFT JOIN 生产_生产码表 MB ON MB.LDID=TK.ID ');
    Qtk.SQL.Add('WHERE TK.ID='+sID );
    Qtk.SQL.Add('AND MB.生产码='+addYH(Scm));
    Qtm.SQL.Add('SELECT * FROM 生产_生产码表 ');
    Qtm.SQL.Add('WHERE 生产码='+addYH(Scm));
    Qsc.Open;
    Qtk.Open;
    Qtm.Open;
    bbSL:=GetII(Qtk,'本包数量');
    if StrToIntDef(NewQty,0)>0 then begin  //本包数量需要用新的数量替代
      bbSL:=StrToIntDef(NewQty,0);  //新的本包数量
    end;
    CopyTo(Qtk.SQL.Text);
    if Qtk.RecordCount>0 then begin
      if Qsc.RecordCount=0 then begin
        Qsc.Append;
        SampleData(Qsc,'SysID',GetUUID);
      end else
      if CurSrvArea='柬埔寨' then begin  //柬埔寨的数据库每次扫码是需要累加的
        Qsc.Append;
        SampleData(Qsc,'SysID',GetUUID);
      end;
      CopyRecord(Qtk,Qsc,'ID');
      SampleData(Qsc,'Edit_Date',Now,True);
      SampleData(Qsc,'FROM_ID',Qtk,'ID');
      SampleData(Qsc,'产品名称',Qtk,'中文名称');
      SampleData(Qsc,'生产码',Scm);
      SampleData(Qsc,'项号',LeftWith0(GetII(Qtk,'编号'),4));
      SampleData(Qsc,'工序名称',GxMC);
      SampleData(Qsc,'生产工厂',EmpFac);
      SampleData(Qsc,'生产部门',Depart);
      SampleData(Qsc,'生产人员',EmpXM);
      SampleData(Qsc,'报工人员',EmpXM);
      SampleData(Qsc,'生产日期',Date);
      SampleData(Qsc,'报工数量',bbSL);   //"报工数量"是新加的字段
      if Qsc.FindField(BgFld)<>nil then begin
        SampleData(Qsc,BgFld,bbSL);    //给工序报产量
      end else begin
        sErr:=Format('工序字段"%s"不存在!',[BgFld]);
        SampleData(Qsc,'花型中文名称',sErr);
        sErr:=Format('工序字段"%s"不存在!CodeUUID:%s,MSG:%s',[BgFld,CodeUUID,sMsg]);
        if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter(sErr,5);
        WriteLog(sErr);
        Result:=sErr;
      end;
      if (Qtm.RecordCount>0) then begin
        if Qtm.FindField(GxMC)<>nil then begin
          SampleData(Qtm,GxMC,EmpXM);   //标注工序的生产人员
        end else
        if Qtm.FindField(Depart)<>nil then begin
          SampleData(Qtm,Depart,EmpXM);   //标注工序对应部门的生产人员
        end;
        YsGX:=GetSS(Qtm,'已扫工序');
        if MyPos(GxMC,YsGX)=0 then begin
          if YsGX>'' then YsGX:=YsGX+';';
          YsGX:=YsGX+GxMC;
          SampleData(Qtm,'已扫工序',YsGX);
        end;
      end;

      try
        if Qsc.State in [dsInsert,dsEdit] then Qsc.Post;
        if Qtm.State in [dsInsert,dsEdit] then Qtm.Post;
        SumBGTotal(sID,BgFld);  //汇总报工合计数

        Result:=Format('已报工,"%s",%s,%s,数量:%d.',[Scm,EmpXM,Gxmc,bbSL]);

        UpdateSCANLog(CodeUUID,Format('扫码成功,"%s"%d',[GxMC,bbSL]));   //更新日志
      except on E: Exception do
        begin
          sErr:='ReportSCMtoDB生产报工保存失败:'+E.Message;
          if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter(sErr,5);
          WriteLog(sErr);
          Result:=sErr;
        end;
      end;
    end else begin
      sErr:=Format('ReportSCMtoDB生产报工没有匹配的数据,生产码:%s,生产ID:%s',[Scm,sID]);
      if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter(sErr,5);
      WriteLog(sErr);
      Result:=sErr;
    end;
  finally
    Qsc.Free;
    Qtm.Free;
    Qtk.Free;
  end;
end;

end.
