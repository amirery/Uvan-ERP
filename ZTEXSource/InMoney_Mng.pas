unit InMoney_Mng;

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
  TFrmInMoneyMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmInMoneyMng: TFrmInMoneyMng;

implementation

uses InMoney, Values;

{$R *.dfm}

procedure TFrmInMoneyMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='结汇记录';   //主表名称
  KeyField:='收款编号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='收款编号,日期,订单号,外销发票号,客户简称,款项项目,美金金额,人民币金额,扣费,录入员,锁定';  //列表的字段
  DelTblList:='结汇记录';  //删除时所渗及的表,用;分隔

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

function TFrmInMoneyMng.GetViewCondAdv: String;
var
  rs:string;
begin
  rs:=' and (录入员 in (Select 姓名 From 用户表 Where 所属公司='+ADDYH(PGSJC)+')) ';
  Result := rs;
end;

procedure TFrmInMoneyMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
   aBllState:TBllState);
begin
  OpenInMoney(sOpenNo,ALinkTbl,aBllState);
end;

end.
