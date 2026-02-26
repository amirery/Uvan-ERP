unit Fac_Work_Plan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxCheckBox, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic;

type
  TFrmFacWorkPlan = class(TFrmBaseMng)
    View1RQ: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1XZ: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1BX: TcxGridDBColumn;
    View1TM: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1CL: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1DH: TcxGridDBColumn;
    View1XH2: TcxGridDBColumn;
    View1XZJ: TcxGridDBColumn;
    View1MCJ: TcxGridDBColumn;
    View1YSJ: TcxGridDBColumn;
    View1DHJ: TcxGridDBColumn;
    View1ZHY: TcxGridDBColumn;
    View1PC: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  end;

var
  FrmFacWorkPlan: TFrmFacWorkPlan;

implementation

uses
  Fac_wkplanEdt;

{$R *.dfm}

procedure TFrmFacWorkPlan.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField:='批次号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='订单号';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DeptFldName:='制单员部门';
  YWYFldName :='制单员名称';
  DelTblList:='J_车间工作日计划';  //删除时所渗及的表,用;分隔
  RealMainTbl:='J_车间工作日计划';  //真正的对应主表
  MainTblName:='J_车间工作日计划';
  BackMons:=-6;       //半年的数据
  LstFields:='*';

  OrderByField:='日期 DESC,批次号,项号,ID';
end;

procedure TFrmFacWorkPlan.OpenBll(sOpenNo: String; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenFacwkplan(sOpenNo, BllLst, aBllState);
end;

end.
