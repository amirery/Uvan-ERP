Unit BDRequestMng;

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
  TFrmBDRequestMng = Class(TFrmBaseMng)
    View1BDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1PM: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1BDYY: TcxGridDBColumn;
    View1SQR: TcxGridDBColumn;
    View1ZGQZ: TcxGridDBColumn;
    View1ZRBMQZ: TcxGridDBColumn;
    View1ZJLQZ: TcxGridDBColumn;
    View1DY: TcxGridDBColumn;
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
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmBDRequestMng: TFrmBDRequestMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, BDRequestEdt;

{$R *.dfm}

Procedure TFrmBDRequestMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '补单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '补单申请表';  //删除时所渗及的表,用;分隔
  RealMainTbl := '补单申请表';  //真正的对应主表
  MainTblName := '补单申请表';
  BackMons := -6;       //半年的数据
  LstFields := '*';

End;

function TFrmBDRequestMng.GetViewCondAdv: String;
var
  orCond:string;
begin          
  orCond := ' Or (主管签字='+addYH(PUserName);
  orCond := orCond + ' Or 责任部门签字='+addYH(PUserName);
  orCond := orCond + ' Or 总经理签字='+addYH(PUserName)+')';
  Result := orCond;
end;

Procedure TFrmBDRequestMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenBDRequest(sOpenNo,BllLst,aBllState);
End;

End.

