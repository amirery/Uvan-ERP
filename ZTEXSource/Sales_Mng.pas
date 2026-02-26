unit Sales_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic;

type
  TFrmSalesMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmSalesMng: TFrmSalesMng;

implementation

uses Sales_Edt;

{$R *.dfm}

procedure TFrmSalesMng.FormCreate(Sender: TObject);
begin
  inherited;
  DeptFldName:='部门名称';   //部门字段的名称
  YWYFldName:='业务员名称';    //业务员字段的名称
  KeyField:='销售单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DelTblList:='销售单;销售单明细';  //删除时所渗及的表,用;分隔
  RealMainTbl:='销售单';  //真正的对应主表
  OrderByField:='更新时间 DESC,销售单号 DESC';  //打开时默认的排序字段与规则 //如何 订单号 ASC
  LstFields:='销售单号,日期,订单号,客户简称,总数量,总金额,业务员,出库状态,出库单状态,财务审核,业务员名称';
  BackMons:=-6;
  MainTblName:='销售单';   //主表名称

end;

procedure TFrmSalesMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenSaleEdt(sOpenNo,BllLst);
end;

end.
