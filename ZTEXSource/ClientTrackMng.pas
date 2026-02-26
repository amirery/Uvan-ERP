Unit ClientTrackMng;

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
  TFrmClientTrackMng = Class(TFrmBaseMng)
    View1RQ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1JC: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1LR: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1PT: TcxGridDBColumn;
    View1CP: TcxGridDBColumn;
    View1BJQK: TcxGridDBColumn;
    View1YPQK: TcxGridDBColumn;
    View1CJND: TcxGridDBColumn;
    View1PRN: TcxGridDBColumn;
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
  FrmClientTrackMng: TFrmClientTrackMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, ClientTrackEdt;

{$R *.dfm}

Procedure TFrmClientTrackMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '客户ID';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '客户开发跟踪记录表';  //删除时所渗及的表,用;分隔
  RealMainTbl := '客户开发跟踪记录表';  //真正的对应主表
  MainTblName := '客户开发跟踪记录表';
  BackMons := -6;       //半年的数据
  LstFields := '日期,客户ID,客户简称,客户名称,客户国家,客户来源,客户状态,客户销售平台,意向产品,报价情况,样品情况,成交难点,打印,提交,签审状态,部门名称,业务员名称';

End;

function TFrmClientTrackMng.GetViewCondAdv: String;
var
  orCond:string;
begin          
  orCond := '';
  Result := orCond;
end;

Procedure TFrmClientTrackMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenClientTrack(sOpenNo,BllLst,aBllState);
End;

End.

