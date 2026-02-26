Unit DDreviewMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCheckBox;

Type
  TFrmDDreviewMng = Class(TFrmBaseMng)
    View1PSH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1PSQRRQ: TcxGridDBColumn;
    View1KHXDRQ: TcxGridDBColumn;
    View1KHYHRQ: TcxGridDBColumn;
    View1SCDHSC: TcxGridDBColumn;
    View1YPCR: TcxGridDBColumn;
    View1GCBG: TcxGridDBColumn;
    View1YWQM: TcxGridDBColumn;
    View1DBColumn13: TcxGridDBColumn;
    View1CGQM: TcxGridDBColumn;
    View1CGQMSJ: TcxGridDBColumn;
    View1SCQM: TcxGridDBColumn;
    View1SCQMSJ: TcxGridDBColumn;
    View1PMCPSJQ: TcxGridDBColumn;
    View1PMCQM: TcxGridDBColumn;
    View1PMCQMSJ: TcxGridDBColumn;
    View1YWSHPD: TcxGridDBColumn;
    View1DY: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmDDreviewMng: TFrmDDreviewMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, DDReviewEdt;

{$R *.dfm}

Procedure TFrmDDreviewMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '评审号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '订单评审表';  //删除时所渗及的表,用;分隔
  RealMainTbl := '订单评审表';  //真正的对应主表
  MainTblName := '订单评审表';
  BackMons := -6;       //半年的数据
  LstFields := '评审号,日期,客户简称,客户订单号,产品名称,订单数量,评审确认日期,客户下单日期,客户要货日期,首次大货生产,样品承认是否,工程变更是否,' + '业务签名,业务签名时间,采购签名,采购签名时间, 生产签名,生产签名时间,PMC评审交期,PMC签名,PMC签名时间,业务审核判定,打印,提交,签审状态,部门名称,业务员名称';

End;

function TFrmDDreviewMng.GetViewCondAdv: String;
var
  orCond:string;
begin
  orCond:=' OR (1=1) ';
//  orCond := ' Or (业务签名='+addYH(PUserName);
//  orCond := orCond + ' Or 采购签名='+addYH(PUserName);
//  orCond := orCond + ' Or 生产签名='+addYH(PUserName);
//  orCond := orCond + ' Or PMC签名='+addYH(PUserName);
//  orCond := orCond + ' Or 业务审核判定签名='+addYH(PUserName)+')';
  Result := orCond;
end;

Procedure TFrmDDreviewMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenDDReview(sOpenNo,BllLst,aBllState);
End;

End.

