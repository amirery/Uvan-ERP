Unit BLsqdMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic;

Type
  TFrmBLsqdMng = Class(TFrmBaseMng)
    View1SQH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1PM: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1ZGQM: TcxGridDBColumn;
    View1GYBQM: TcxGridDBColumn;
    View1ZJLQM: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmBLsqdMng: TFrmBLsqdMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, BLsqdEdt;

{$R *.dfm}

Procedure TFrmBLsqdMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '备料申请号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '备料申请表;备料申请表明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '备料申请表';  //真正的对应主表
  MainTblName := '备料申请表';
  BackMons := -6;       //半年的数据
  LstFields := '备料申请号,日期,品名简述,数量,业务员,签审状态,业务主管签名,供应部签名,总经理签名,提交';
End;

function TFrmBLsqdMng.GetViewCondAdv: String;
var
  orCond:string;
begin          
  orCond := '';
  Result := orCond;
end;

Procedure TFrmBLsqdMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenBLsqbEdt(sOpenNo,BllLst,aBllState);
End;

End.

