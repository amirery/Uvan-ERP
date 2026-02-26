unit Price_SQ;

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
  TFrmPriceSQ = class(TFrmBaseMng)
    View1PCH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1PMJS: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1BM: TcxGridDBColumn;
    View1ZDR: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1WC: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  end;

var
  FrmPriceSQ: TFrmPriceSQ;

implementation

Uses PriceSQ_Edt ,Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure TFrmPriceSQ.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField:='价格批次';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='类型';     //类别字段名称;默认为"类别"
  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DeptFldName:='制单部门';
  YWYFldName :='制单人';
  MainTblName:='价格审批表';
  RealMainTbl:='价格审批表';  //真正的对应主表
  DelTblList:='价格审批表;价格审批表明细';  //删除时所渗及的表,用;分隔
  BackMons:=-6;       //半年的数据
  LstFields:='价格批次,日期,类型,品名简述,签审状态,制单部门,制单人,提交,完成,ID';
end;

procedure TFrmPriceSQ.OpenBll(sOpenNo: String; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenPriceSQ(sOpenNo,BllLst,aBllState);
end;

end.
