Unit FhSqdMng;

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
  TFrmFhSqdMng = Class(TFrmBaseMng)
    View1SQDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1MFJC: TcxGridDBColumn;
    View1SPMS: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1SQR: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1BM: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmFhSqdMng: TFrmFhSqdMng;

Implementation

uses
  FhSqd_Edt;

{$R *.dfm}

{ TFrmFhSqdMng }

Procedure TFrmFhSqdMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '申请单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '买方简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '发货申请单;发货申请单明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '发货申请单';  //真正的对应主表
  MainTblName := '发货申请单';
  BackMons := -6;       //半年的数据
  LstFields := '申请单号,日期,买方简称,商品描述,合计数量,合计金额,申请人,提交,签审状态,部门名称,业务员名称,ID';
End;

Procedure TFrmFhSqdMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenFHSQDEdt(sOpenNo,BllLst,btEdit);
End;

End.

