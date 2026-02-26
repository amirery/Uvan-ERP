unit AmzOrder_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxCheckBox, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic;

type
  TFrmAmzOrderMng = class(TFrmBaseMng)
    View1DDH: TcxGridDBColumn;
    View1TXM: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1SKU: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmAmzOrderMng: TFrmAmzOrderMng;

implementation

uses
  Sv_Data, MyPublic, Values, AmzOrder_Edt;

{$R *.dfm}

procedure TFrmAmzOrderMng.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField:='订单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DeptFldName:='部门名称';
  YWYFldName :='业务员名称';
  DelTblList:='AMZ订单';  //删除时所渗及的表,用;分隔
  RealMainTbl:='AMZ订单';  //真正的对应主表
  MainTblName:='AMZ订单';
  BackMons:=-6;       //半年的数据
  LstFields:='订单号,条形码,花型中文名称,颜色,规格,数量,单位,装箱数量,箱数,SKU,备注,ID';

end;

procedure TFrmAmzOrderMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenAmzOrder(sOpenNo,ALinkTbl,aBllState);
end;

end.
