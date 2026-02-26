unit DDHscMng;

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
  TFrmDDHscMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    View1DBColumn11: TcxGridDBColumn;
    View1DBColumn18: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn17: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmDDHscMng: TFrmDDHscMng;

implementation

uses
  DDHscEdt;

{$R *.dfm}

procedure TFrmDDHscMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenDDHscEdt(sOpenNo,BllLst,aBllState);
end;

procedure TFrmDDHscMng.OpenTimerTimer(Sender: TObject);
begin
  BllSet := BllLst;
  BllName := '订单号表已生产VIEW';
  BllKeyFld := '订单号';
  BackMons := -3;  //默认显示3个月的数据
  FBackMons := -3;

  MainTblName := '订单号表已生产VIEW';
  RQFldName := '日期';
  KeyField  := '订单号';
  LBFldName := '';
  OrderByField := '订单号 DESC';
  LstFields := '*';

  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='加工单位';

  RealMainTbl := '订单号表';
  DelTblList := '';
  inherited;

end;


end.
