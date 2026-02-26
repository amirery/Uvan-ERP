Unit CJKLDMng;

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
  TFrmCJKLDMng = Class(TFrmBaseMng)
    View1KLDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1ZH: TcxGridDBColumn;
    View1PMJX: TcxGridDBColumn;
    View1PRN: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmCJKLDMng: TFrmCJKLDMng;

Implementation

Uses
  Sv_Data, CJKLD_Edt;

{$R *.dfm}

Procedure TFrmCJKLDMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '开料单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '裁剪开料单;裁剪开料单明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '裁剪开料单';  //真正的对应主表
  MainTblName := '裁剪开料单';
  BackMons := -6;       //半年的数据
  LstFields := '*';

End;

Procedure TFrmCJKLDMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenCjkldEdt(sOpenNo, ALinkTbl, aBllState);
End;

End.

