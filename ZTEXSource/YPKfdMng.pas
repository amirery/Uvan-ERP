unit YPKfdMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCalc, cxCheckBox;

type
  TFrmYPKfdMng = class(TFrmBaseMng)
    View1KFDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CZ: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1GY: TcxGridDBColumn;
    View1PRICE: TcxGridDBColumn;
    View1QDL: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1WCSJ: TcxGridDBColumn;
    View1XYMS: TcxGridDBColumn;
    View1ZBF: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1WC: TcxGridDBColumn;
    View1DY: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1ZSZT: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1MxID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  end;

var
  FrmYPKfdMng: TFrmYPKfdMng;

implementation

uses
  Sv_Data, YPKfd_Edt;

{$R *.dfm}

procedure TFrmYPKfdMng.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField := '开发单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '制单员名称';
  DelTblList := '样品开发单;样品开发单明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '样品开发单';  //真正的对应主表
  MainTblName := '样品开发单View';
  BackMons := -6;       //半年的数据
  LstFields := '*';

end;

procedure TFrmYPKfdMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenYPKFD(sOpenNo,BllLst,aBllState);
end;

end.
