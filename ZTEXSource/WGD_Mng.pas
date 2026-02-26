unit WGD_Mng;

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
  TFrmWgdMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;
  end;

var
  FrmWgdMng: TFrmWgdMng;

implementation

uses Sv_Data, MyPublic, WGD_Edt_Frm, DsetOpr, Product_New, SelClient, Sel_Tbl, Values;

{$R *.dfm}

procedure TFrmWgdMng.DelBtnClick(Sender: TObject);
var
  bllDate:TDateTime;
  canEdit:Boolean;
begin
  bllDate := BllLst.FieldByName(RQFldName).AsDateTime;
  canEdit := canEditBllByDate(bllDate);  //根据日期返回是否可以编辑单据
  if canEdit=False then begin
    MessageError('每月7日后不允许删除或修改完工单！');
    Exit;
  end;
  inherited;

end;

procedure TFrmWgdMng.FormCreate(Sender: TObject);
begin
  inherited;

  wgdreadonlyafterdays := StrToIntDef(Get_Prop('完工单在多少天后只读','10'),10);
  cxDateEdit1.Date := GoMonth(Date,-2);
  MainTblName:='完工单';   //主表名称
  KeyField:='完工单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='完工单号,日期,dbo.GetWgdDDHs(完工单号) as 订单号,业务员名称 as 制单员,打印,完成';  //列表的字段
  DelTblList:='完工单;完工单明细';  //删除时所渗及的表,用;分隔

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmWgdMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenWGDEdt(sOpenNo,BllLst,aBllState);
end;

procedure TFrmWgdMng.OpenTimerTimer(Sender: TObject);
begin
  FBackMons := -1 ;
  inherited;

end;

end.
