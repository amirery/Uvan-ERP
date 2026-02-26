Unit SKRec_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCurrencyEdit;

Type
  TFrmSKRecMng = Class(TFrmBaseMng)
    View1BH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1LB: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    View1FKR: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1KX: TcxGridDBColumn;
    View1SKR: TcxGridDBColumn;
    View1SKYH: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1PRN: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmSKRecMng: TFrmSKRecMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, SKRec_Edit;

{$R *.dfm}

Procedure TFrmSKRecMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '收款编号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '付款人';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '收款记录';  //删除时所渗及的表,用;分隔
  RealMainTbl := '收款记录';  //真正的对应主表
  MainTblName := '收款记录';
  BackMons := -6;       //半年的数据
  LstFields := '收款编号,日期,账目类别,摘要,付款人,币别,金额,款项类别,收款人,收款银行,提交,打印,签审状态,部门名称,业务员名称';

End;

function TFrmSKRecMng.GetViewCondAdv: String;
var
  orCond:string;
begin          
  orCond := '';
  Result := orCond;
end;

Procedure TFrmSKRecMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenSKRecEdit(sOpenNo,BllLst,aBllState);
End;

End.

