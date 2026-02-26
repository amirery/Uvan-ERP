Unit BjdMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic;

Type
  TFrmBjdMng = Class(TFrmBaseMng)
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
    View1DBColumn23: TcxGridDBColumn;
    View1DBColumn24: TcxGridDBColumn;
    View1DBColumn25: TcxGridDBColumn;
    View1DBColumn26: TcxGridDBColumn;
    View1DBColumn27: TcxGridDBColumn;
    View1DBColumn28: TcxGridDBColumn;
    View1DBColumn29: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  End;

Var
  FrmBjdMng: TFrmBjdMng;

Implementation

uses
  Sv_Data,MyPublic,Values,Bjd;

{$R *.dfm}

Procedure TFrmBjdMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTblName := '报价单明细View';
  RealMainTbl := '报价单';  //真正的对应主表
  DelTblList := '报价单;报价单明细';  //删除时所渗及的表,用;分隔
  KeyField := '报价单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  BackMons := -6;       //半年的数据
  LstFields := '*';

End;

procedure TFrmBjdMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet; aBllState: TBllState);
begin
  inherited;
  OpenBJD(sOpenNo,ALinkTbl,aBllState);
end;

End.

