Unit CPCkdMng;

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
  TFrmCPCkdMng = Class(TFrmBaseMng)
    View1CKDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1CKMC: TcxGridDBColumn;
    View1PMJS: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1ZDYMC: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1CKRQ: TcxGridDBColumn;
    View1DDHS: TcxGridDBColumn;
    smBtn: TBitBtn;
    Procedure FormCreate(Sender: TObject);
    procedure smBtnClick(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
    Procedure AfterRePosPanelToolBtn; Override;    //重新排版顶部工具按钮的位置后执行的事件
  End;

Var
  FrmCPCkdMng: TFrmCPCkdMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, CPCkdEdt, CK_RCK_SM;

{$R *.dfm}

Procedure TFrmCPCkdMng.AfterRePosPanelToolBtn;
Begin
  Inherited;

End;

Procedure TFrmCPCkdMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  RealMainTbl := '仓库_成品出库单';  //真正的对应主表
  MainTblName := '仓库_成品出库单';
  KeyField := '出库单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '仓库名称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '制单员名称';
  DelTblList := '仓库_成品出库单;仓库_成品出库单明细';  //删除时所渗及的表,用;分隔
  BackMons := -6;       //半年的数据
  LstFields := '出库单号,日期,出库日期,订单号,仓库名称,品名简述,合计数量,合计金额,提交,签审状态,制单员名称,ID';

End;

Procedure TFrmCPCkdMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenCPCkdEdt(sOpenNo, ALinkTbl, aBllState);
End;

procedure TFrmCPCkdMng.smBtnClick(Sender: TObject);
begin
  inherited;
  CKRCKSCan(smCPCK);  //仓库入出库扫码
  OpenAllData;
end;

End.

