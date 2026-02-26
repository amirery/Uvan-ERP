unit CLHZB_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCheckBox;

type
  TFrmCLHZB = class(TFrmBaseMng)
    View1BGDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DEPT: TcxGridDBColumn;
    View1DDHS: TcxGridDBColumn;
    View1ZCL: TcxGridDBColumn;
    View1ZDR: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1DY: TcxGridDBColumn;
    View1JLSP: TcxGridDBColumn;
    N2: TMenuItem;
    mnuLock: TMenuItem;
    mnuunLock: TMenuItem;
    SetBtn: TBitBtn;
    View1QSZT: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure mnuLockClick(Sender: TObject);
    procedure mnuunLockClick(Sender: TObject);
    procedure SetBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmCLHZB: TFrmCLHZB;

implementation

uses
  SCCLEdit_Frm, Sv_Data, MyPublic, Values, DsetOpr, ScclPrintSel, Get_Pswd,Sign_unit;

{$R *.dfm}

procedure TFrmCLHZB.DelBtnClick(Sender: TObject);
var
  sBGDH:string;   //生产部门,订单号表,日期
  RQ:TDateTime;
begin
  //inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  if BllLst.Active=False then Exit;
  if DataHasSigned(BllLst) then begin     //数据是否已被审批
    MessageError('已经签审的数据，需撤消签审后才能删除！');
    Exit;
  end;

  sBGDH := GetSS(BllLst,'报工单号');
  RQ := BllLst.FieldByName('日期').AsDateTime;
  if (IsAdmin=False) and (IsManager=False) then begin
     if (Date-Rq)>95 then begin
       MessageError('超过95天的数据，仅管理员才能删除！');
       Exit;
     end;
  end;
  if MessageYesCancel('确实要删除当前数据吗? ['+sBGDH+']')<>MrYes then Exit;

  DSQL.Clear;
  DSQL.Add('DELETE FROM 生产_报工单 ');
  DSQL.Add('WHERE 报工单号='+ADDYH(sBGDH)+';');
  DSQL.Add('DELETE FROM 生产_报工产品 ');
  DSQL.Add('WHERE 报工单号='+ADDYH(sBGDH)+';');
  DSQL.Add('DELETE FROM 生产_报工产品产量 ');
  DSQL.Add('WHERE 报工单号='+ADDYH(sBGDH)+';');

  try
    RunSQL(DSQL);
    BllLst.Delete;
  except
    CopyTo(DSQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmCLHZB.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField:='报工单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DeptFldName:='生产部门';
  YWYFldName :='制单人员';
  DelTblList:='';  //删除时所渗及的表,用;分隔
  RealMainTbl:='生产_报工单';  //真正的对应主表
  MainTblName:='生产_报工单';
  BackMons:=-6;       //半年的数据
  LstFields:='报工单号,日期,生产部门,关联订单号,报工总产量,制单人员,制单部门,经理审核,ID';
end;

procedure TFrmCLHZB.mnuLockClick(Sender: TObject);
var
  GZDH:string;
begin
  inherited;
  GZDH:=GetSS(BllLst,'报工单号');
  if MessageYesCancel(Format('确认要锁定[%s]吗？',[GZDH]))<>mrYes then Exit;
  DSQL.Text := 'UPDATE 生产_报工单 SET 经理审核=1,签审状态=''已通过'' Where 报工单号='+AddYH(GZDH);
  try
    RunSQL(DSQL.Text);
    DsetOpr.SampleData(BllLst,'签审状态','已通过');
    DsetOpr.SampleData(BllLst,'经理审核',True);
  except
    CopyTo(DSQL.Text);
    ShowADOCError();
  end;

end;

procedure TFrmCLHZB.mnuunLockClick(Sender: TObject);
var
  GZDH,sName:string;
begin
  inherited;
  GZDH  := GetSS(BllLst,'报工单号');
  sName := GetSS(BllLst,'制单人员');
  if MessageYesCancel(Format('确认要解锁[%s]吗？',[GZDH]))<>mrYes then Exit;

  if ChkPswd(sName)=False then Exit;

  DSQL.Text := 'UPDATE 生产_报工单 SET 经理审核=0,签审状态=''待审'' Where 报工单号='+AddYH(GZDH);
  try
    RunSQL(DSQL.Text);
    DsetOpr.SampleData(BllLst,'签审状态','待审');
    DsetOpr.SampleData(BllLst,'经理审核',False);
  except
    CopyTo(DSQL.Text);
    ShowADOCError();
  end;

end;

procedure TFrmCLHZB.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
var
  sDept:string;
begin
  inherited;
  sDept := GetSS(BllLst,'生产部门');
  OpenSCCLEdit(sOpenNo,sDept);
end;

procedure TFrmCLHZB.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  rePosToolBtn;
end;

procedure TFrmCLHZB.SetBtnClick(Sender: TObject);
begin
  inherited;
  SelScclPrint;  //打印
end;

end.
