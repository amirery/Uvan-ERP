unit WfJgd_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, AutoPnl, TypePublic;

type
  TFrmWfJGDMng = class(TFrmBaseMng)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmWfJGDMng: TFrmWfJGDMng;

implementation

uses
  WfJgd_Edt;

{$R *.dfm}

{ TFrmWfJGDMng }

procedure TFrmWfJGDMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName := '外发加工单';
  RQFldName := '交货日期';
  KeyField  := '加工单号';
  LBFldName := '';
  LstFields := '加工单号,订单号,交货日期,加工单位,外发负责人,业务员名称';

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;

  RealMainTbl:=MainTblName;  //真正的对应主表
  DelTblList:='外发加工单;外发加工单明细';  //删除时所渗及的表,用;分隔

end;

procedure TFrmWfJGDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenWfJgdEdt(sOpenNo,ALinkTbl,aBllState);
end;

end.
