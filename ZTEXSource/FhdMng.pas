Unit FhdMng;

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
  TFrmFhdMng = Class(TFrmBaseMng)
    View1FHDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1CHXS: TcxGridDBColumn;
    View1CHRQ: TcxGridDBColumn;
    View1DESP: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1WC: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    BtnIMPort: TBitBtn;
    Procedure FormCreate(Sender: TObject);
    procedure BtnIMPortClick(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmFhdMng: TFrmFhdMng;

Implementation

uses
  Fhd_Edt,FHD_IMPort;

{$R *.dfm}

{ TFrmFhSqdMng }

procedure TFrmFhdMng.BtnIMPortClick(Sender: TObject);
begin
  inherited;
  if GetFHDIMPort()=True then begin
    FOldCond:='!@#$';
    OpenAllData;
  end;
end;

Procedure TFrmFhdMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '发货单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '制单员名称';
  DelTblList := '发货单;发货单明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '发货单';  //真正的对应主表
  MainTblName := '发货单';
  BackMons := -6;       //半年的数据
  LstFields := '发货单号,日期,客户简称,客户名称,业务员,出货箱数,出货日期,商品描述,制单员名称,提交,签审状态,完成,ID';
End;

Procedure TFrmFhdMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenFHDEdt(sOpenNo,BllLst,btEdit);
End;

End.

