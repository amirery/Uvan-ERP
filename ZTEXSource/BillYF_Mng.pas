unit BillYF_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, TypePublic, cxCheckBox;

type
  TFrmBillYFMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
//    Function GetViewCond(addWhere: Boolean = True): String; override; //获取查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmBillYFMng: TFrmBillYFMng;

implementation

uses Sv_Data, MyPublic, Values, BillYF_Edt;

{$R *.dfm}

procedure TFrmBillYFMng.FormCreate(Sender: TObject);
begin
  inherited;
  FBackMons := -3;
  BllSet := BllLst;
  BllName := '单证数据';
  BllKeyFld := '发票号';

  if SameText('ZTEX',DefaDataBase)=False then begin
    BllName := '发票费用明细';
  end;

  if SameText('ZTEX',DefaDataBase)=True then begin
    MainTblName:='发票费用汇总View';   //主表名称
    KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
    RQFldName:='发票日期';     //日期字段
  end else begin
    MainTblName:='发票费用明细';   //主表名称
    KHJCFldName:='货代名称';   //客户的字段名;默认"客户简称"
    RQFldName:='日期';     //日期字段
  end;

  KeyField:='发票号';   //主键关键字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='*';  //列表的字段
  DelTblList:='发票费用明细';  //删除时所渗及的表,用;分隔
end;


procedure TFrmBillYFMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenBillYFEdt(sOpenNo,ALinkTbl,aBllState);
end;

procedure TFrmBillYFMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  ss:string;
begin
  inherited;
  Kdx := View1.GetItemIndex('输入状态');
  if Kdx=-1 then Exit;
  ss := VarToStrDef(AViewInfo.GridRecord.Values[Kdx],'无');
  if SameText(ss,'无')=False then begin
    ACanvas.Brush.Color := clLime;
  end;

end;



end.
