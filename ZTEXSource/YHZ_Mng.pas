unit YHZ_Mng;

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
  TFrmYHZMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmYHZMng: TFrmYHZMng;

implementation

uses MyPublic, YHZ_Edt;

{$R *.dfm}

procedure TFrmYHZMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='银行账主表';   //主表名称
  KeyField:='对账单号';   //主键关键字段
  RQFldName:='制单日期';     //日期字段
  LBFldName:='公司';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='对账单号,公司,制单日期,年月,收入总金额,支出总金额,业务员名称 as 制单员 ';  //列表的字段
  DelTblList:='银行账主表;银行账明细';  //删除时所渗及的表,用;分隔

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmYHZMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenYHZEdt(sOpenNo,ALinkTbl,aBllState);
end;

end.
