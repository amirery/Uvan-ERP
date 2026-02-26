Unit GYSinquireMng;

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
  TFrmGYSinquireMng = Class(TFrmBaseMng)
    View1ID: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1TEL: TcxGridDBColumn;
    View1LXR: TcxGridDBColumn;
    View1ZCZB: TcxGridDBColumn;
    View1BANK: TcxGridDBColumn;
    View1EMPS: TcxGridDBColumn;
    View1XSE: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1PRN: TcxGridDBColumn;
    View1ZSZT: TcxGridDBColumn;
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
  FrmGYSinquireMng: TFrmGYSinquireMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, GYSinquireEdt;

{$R *.dfm}

Procedure TFrmGYSinquireMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '供应商ID';   //主键关键字段
  RQFldName := '填表日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '供应商名称';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '供应商调查表';  //删除时所渗及的表,用;分隔
  RealMainTbl := '供应商调查表';  //真正的对应主表
  MainTblName := '供应商调查表';
  BackMons := -6;       //半年的数据
  LstFields := '供应商ID,供应商编号,填表日期,供应商名称,联系电话,联系人,注册资本额,开户银行,员工人数,年销售总额,提交,打印,签审状态,部门名称,业务员名称';

End;

function TFrmGYSinquireMng.GetViewCondAdv: String;
var
  orCond:string;
begin          
  orCond := '';
  Result := orCond;
end;

Procedure TFrmGYSinquireMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenGYSinquire(sOpenNo,BllLst,aBllState);
End;

End.

