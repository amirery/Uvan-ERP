Unit WxhtMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCheckBox;

Type
  TFrmWxhtMng = Class(TFrmBaseMng)
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1DJJE: TcxGridDBColumn;
    View1WBBB: TcxGridDBColumn;
    View1JHTK: TcxGridDBColumn;
    View1FKFS: TcxGridDBColumn;
    View1ZCSJ: TcxGridDBColumn;
    View1QYGK: TcxGridDBColumn;
    View1MDGK: TcxGridDBColumn;
    View1ZDYBM: TcxGridDBColumn;
    View1ZDYMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1PRN: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
    Procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmWxhtMng: TFrmWxhtMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, WxHt;

{$R *.dfm}

{ TFrmWxhtMng }

Procedure TFrmWxhtMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '合同号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '外销合同;外销合同明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '外销合同';  //真正的对应主表
  MainTblName := '外销合同';
  BackMons := -6;       //半年的数据
  LstFields := '合同号,日期,订单号,客户订单号,客户简称,客户名称,国别,合计数量,合计金额,定金金额,外币币别,价格条款,付款方式,装船时间,起运港口,目的港口,'+
               '制单员部门,制单员名称,业务员名称,提交,签审状态,打印,ID ';

End;

Procedure TFrmWxhtMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenWxht(sOpenNo, ALinkTbl, aBllState);
End;

Procedure TFrmWxhtMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
//Var
//  KdxWXSL, KdxCGSL: Integer;
//  HJSL, CGSL: Double;
Begin
  Inherited;
//  KdxWXSL := View1.GetItemIndex('合计数量');
//  KdxCGSL := View1.GetItemIndex('采购数量');
//  If (KdxWXSL >= 0) Or (KdxCGSL >= 0) Then begin
//    HJSL := VariantAsNumber(AViewInfo.GridRecord.Values[KdxWXSL]);
//    CGSL := VariantAsNumber(AViewInfo.GridRecord.Values[KdxCGSL]);
//    If HJSL <> CGSL Then Begin
//      If CGSL > 0 Then Begin
//        ACanvas.Brush.Color := clRed;
//      End
//      Else Begin
//        If AViewInfo.Selected = False Then Begin
//          ACanvas.Brush.Color := clInfoBk;
//        End
//        Else Begin
//          ACanvas.Brush.Color := clSkyBlue;
//          ACanvas.Font.Color := clWhite;
//        End;
//      End;
//    End;
//  end;
End;

End.

