unit CTD_AdjustEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ActnList, StdActns, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB, ADODB, ExtCtrls, Sign_RSFrame, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics, cxDBEdit, cxDropDownEdit, cxCalendar, cxMemo, ComCtrls, cxListView,
  AutoGrpBox, TypePublic, cxCheckBox;

type
  TFrmAdjustEdt = class(TFrmBaseEdt)
    PnlMain: TAutoPanel;
    attGrpBox: TAutoGrpBox;
    PnlAttach: TAutoPanel;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    Label13: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label12: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label14: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cxListView1DblClick(Sender: TObject);
    procedure cxListView1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAdjustEdt: TFrmAdjustEdt;

procedure MakeAdjustScclBill(uuid,sMsg,cMsg:string;oSL,nSL:Double;cdsTask:TDataSet);  //自动填制一张生产数量变更通知单

procedure OpenAdjustSqd(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;vSignLv:Integer=1);


implementation

uses
  Sv_Data, MyPublic, Values, uAttach,Sign_unit;

{$R *.dfm}

procedure OpenAdjustSqd(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;vSignLv:Integer=1);
begin
  FrmAdjustEdt := TFrmAdjustEdt.Create(Application.MainForm);
  FrmAdjustEdt.OpenNo := sOpenNO;
  FrmAdjustEdt.BllState := aBllState;
  FrmAdjustEdt.LinkTbl := ALinkTbl;
  FrmAdjustEdt.SignLv := vSignLv;
  ShowMdiForm(FrmAdjustEdt, Application.MainForm);
end;


procedure TFrmAdjustEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='生产数量变更通知单View';
  DtlTbl:='';
  KeyFld:='调整编码';
end;

procedure TFrmAdjustEdt.btn1Click(Sender: TObject);
begin
  inherited;
  AddAttachFile(cxListView1,MainTbl,OpenNo,attGrpBox); //新增附件
  Modi:=True;
end;

procedure TFrmAdjustEdt.btn2Click(Sender: TObject);
begin
  inherited;
  DelAttachFile(cxListView1,MainTbl,OpenNo);   //删除附件
end;

procedure TFrmAdjustEdt.btn3Click(Sender: TObject);
begin
  inherited;
  DownAttachFile(cxListView1,MainTbl,OpenNo,False);   //下载附件
end;

procedure TFrmAdjustEdt.cxListView1Click(Sender: TObject);
begin
  inherited;
  FreshAttDelRight(cxListView1,BllName,OpenNo,btn2);
end;

procedure TFrmAdjustEdt.cxListView1DblClick(Sender: TObject);
begin
  inherited;
  OpenAttachFile(Self,cxListView1,MainTbl,OpenNo); //打开附件
end;

procedure TFrmAdjustEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshAttachList(cxListView1,MainTbl,OpenNo);  //刷新附件列表
end;

procedure MakeAdjustScclBill(uuid,sMsg,cMsg:string;oSL,nSL:Double;cdsTask:TDataSet);  //自动填制一张生产数量变更通知单
var
  Qmm:TADOQuery;
  sLeft,OpenNo,ExamMan,BllName:string;
  QsLv:Integer;
begin
  BllName:='生产_生产数量变更通知单';
  sLeft:=FormatDateTime('yymm',Date)+'BG';
  OpenNo:=GetNextMaxNo(BllName,'调整编码',sLeft,6);
  Qmm:=CreateAdoQ(ltOptimistic);
  try
    Qmm.SQL.Text:='SELECT * FROM 生产_生产数量变更通知单 WHERE ID=0';
    Qmm.Open;
    Qmm.Append;
    SampleData(Qmm,'UUID',uuid);
    SampleData(Qmm,'调整编码',OpenNo);
    SampleData(Qmm,'日期',Now,True);
    SampleData(Qmm,'调整原因',sMsg);
    SampleData(Qmm,'变更描述',cMsg);
    SampleData(Qmm,'原生产数量',oSL);
    SampleData(Qmm,'新生产数量',nSL);
    SampleData(Qmm,'差异数',nSL-oSL);
    SampleData(Qmm,'提交',True);
    SampleData(Qmm,'签审状态','待审');
    SampleData(Qmm,'所属公司',PGSDM);
    SampleData(Qmm,'部门名称',PBMMC);
    SampleData(Qmm,'制单员名称',PUserName);
    Qmm.Post;

    QsLv:=1;
    ExamMan := GetBillSignMan(BllName,BllName,'调整编码',OpenNo,'','',0,QsLv); //获取单据某制单人员的审批人员

    AddSignTask(BllName,BllName,'调整编码',OpenNo,'',cMsg+#13+sMsg,ExamMan,QsLv,'',0);  //添加签审任务

  finally
    Qmm.Free;
  end;
end;

end.
