unit GCXJDMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomPopupMenu, cxGridPopupMenu,
  siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage, cxDBEdit, VirtualTrees,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, RXCtrls,
  AutoPnl, cxCurrencyEdit, Menus, TypePublic;

type
  TFrmGCXJDMng = class(TFrmBaseMng)
    View1XJDH: TcxGridDBColumn;
    View1XJRQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1JJTK: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1HS: TcxGridDBColumn;
    View1HYF: TcxGridDBColumn;
    View1JGYXQ: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmGCXJDMng: TFrmGCXJDMng;

implementation

uses
  Sv_Data, MyPublic, Values, XJD_GC;

{$R *.dfm}

procedure TFrmGCXJDMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='工厂询价单VIEW';   //主表名称
  KeyField:='询价单号';   //主键关键字段
  RQFldName:='询价日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='!@#$';   //客户的字段名;默认"客户简称"
  GCJCFldName:='客户简称';   //工厂简称字段名
  LstFields:='客户简称 as 供应商,*';  //列表的字段
  FTyp := 7;  //按供应商分类

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmGCXJDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenGcXJD(sOpenNo,BllLst,aBllState in [btReadOnly]);
end;

end.
