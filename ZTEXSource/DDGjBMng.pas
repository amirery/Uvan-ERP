unit DDGjBMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, TypePublic;

type
  TFrmDDGJBMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmDDGJBMng: TFrmDDGJBMng;

implementation

uses Sv_Data, DDGJBEdt;

{$R *.dfm}

procedure TFrmDDGJBMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '工价主表';
  BllKeyFld := '工价单号';

  MainTblName:='工价主表View';   //主表名称
  KeyField:='工价单号';   //主键关键字段
  RQFldName:='制单日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='工价单号,订单号,制单日期,客户订单号,客户简称,产品名称,工厂交期,操作人,下单日期,数量,加工单位,业务员名称 as 制单人员,完成 ';  //列表的字段
  DelTblList:='工价主表,工价明细表';  //删除时所渗及的表,用;分隔
end;

procedure TFrmDDGJBMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenDDGJBEdt(sOpenNo,BllLst,aBllState);
end;

end.
