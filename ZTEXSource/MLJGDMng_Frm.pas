unit MLJGDMng_Frm;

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
  TFrmMLJGDMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmMLJGDMng: TFrmMLJGDMng;

implementation

uses
  MLJGDEdt_Frm;

{$R *.dfm}

procedure TFrmMLJGDMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='面料加工单';   //主表名称
  KeyField:='加工单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  LstFields:='加工单号,订单号,日期,交期,加工单位,部门名称,业务员名称';  //列表的字段

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmMLJGDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenMLJGDEdt(sOpenNo,BllLst,aBllState);
end;

end.
