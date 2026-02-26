unit QtYFRecMng;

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
  TFrmQtYfMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmQtYfMng: TFrmQtYfMng;

implementation

{$R *.dfm}

uses QtYfRecEdt, Values;

procedure TFrmQtYfMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='其他应付记录';   //主表名称
  KeyField:='单据编号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='结算单位';   //工厂简称字段名
  LstFields:='单据编号,日期,结算单位,费用名称,费用金额,对账标识';  //列表的字段
  DelTblList:='其他应付记录';  //删除时所渗及的表,用;分隔
  RealMainTbl:='其他应付记录';  //真正的对应主表

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

function TFrmQtYfMng.GetViewCondAdv: String;
var
  rs:string;
begin
  rs:=' and (业务员名称 in (Select 姓名 From 用户表 Where 所属公司='+ADDYH(PGSJC)+')) ';
  Result := rs;
end;

procedure TFrmQtYfMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  OpenFrmQtyfRecEdt(sOpenNo,ALinkTbl,aBllState);
end;


end.
