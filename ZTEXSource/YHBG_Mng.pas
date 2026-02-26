unit YHBG_Mng;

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
  TFrmYHBGMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    View1DBColumn11: TcxGridDBColumn;
    View1DBColumn12: TcxGridDBColumn;
    View1DBColumn13: TcxGridDBColumn;
    View1DBColumn14: TcxGridDBColumn;
    View1DBColumn15: TcxGridDBColumn;
    View1DBColumn16: TcxGridDBColumn;
    View1DBColumn17: TcxGridDBColumn;
    View1DBColumn18: TcxGridDBColumn;
    View1DBColumn19: TcxGridDBColumn;
    View1DBColumn20: TcxGridDBColumn;
    View1DBColumn21: TcxGridDBColumn;
    View1DBColumn22: TcxGridDBColumn;
    View1MxID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmYHBGMng: TFrmYHBGMng;

implementation

uses
  Sv_Data, MyPublic, YHBG_Edit;

{$R *.dfm}

procedure TFrmYHBGMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '验货报告View';
  BllKeyFld := '验货单号';
  OrderByField := '验货单号 DESC';

  MainTblName:='验货报告View';   //主表名称
  KeyField:='验货单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  LstFields:='验货单号,日期,订单号,状态,'+
       '验货种类,产品分类,产品名称,产品规格,产品编号,厂家简称,订单数量,'+
       '已完成数量,抽检数量,不合格数,不合格问题,检验结果,处理意见,'+
       '验货人员,部门名称,业务员名称,打印,锁定,提交,MxID';

  RealMainTbl := '验货报告';
  DelTblList :='验货报告;验货明细;验货附件';
end;

procedure TFrmYHBGMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenYHBG(sOpenNo,BllLst);
end;

procedure TFrmYHBGMng.OpenTimerTimer(Sender: TObject);
begin
  FBackMons := -6 ;
  inherited;

end;

procedure TFrmYHBGMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  ss:string;
begin
  inherited;
  Kdx := View1.GetItemIndex('状态');
  if (Kdx<>-1) and (AViewInfo.Item.Index=Kdx) then begin
    ss := VariantAsString(AViewInfo.GridRecord.Values[Kdx]);
    if (ss<>'合格') and (ss<>'') then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end;
//    if (ss='合格') then begin
//      ACanvas.Brush.Color := clGreen;
//      ACanvas.Font.Color := clWhite;
//    end;
  end;
end;

end.
