unit Dzdd_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomPopupMenu, cxGridPopupMenu,
  siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage, cxDBEdit, VirtualTrees,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, RXCtrls,
  AutoPnl, Menus, cxCheckBox, TypePublic;

type
  TFrmDzddMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    View1DBColumn12: TcxGridDBColumn;
    View1DBColumn13: TcxGridDBColumn;
    View1OK: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmDzddMng: TFrmDzddMng;

implementation

uses
  Sv_Data, Dzdd_Edt, DsetOpr, Values, MyPublic;

{$R *.dfm}

procedure TFrmDzddMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '定制订单';
  BllKeyFld := '定制订单号';
end;

procedure TFrmDzddMng.FormShow(Sender: TObject);
begin
  inherited;
  PnlTool.RePostionPnlButton();
end;

procedure TFrmDzddMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenDzdd(sOpenNo,ALinkTbl,aBllState);
end;

procedure TFrmDzddMng.OpenTimerTimer(Sender: TObject);
begin
  MainTblName := '定制订单';
  RQFldName := '日期';
  KeyField  := '定制订单号';
  LBFldName := '';
  LstFields := '定制订单号,日期,客户订单号,下单人,产品名称,产品尺寸,总数量,下单日期,发货日期,部门名称,业务员名称,使用人员,打印,提交,审批OK';
  inherited;

end;

procedure TFrmDzddMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
begin
  inherited;
  Kdx := View1.GetItemIndex('提交');
  if Kdx=-1 then begin
    With View1.CreateColumn do begin
      DataBinding.FieldName :='提交';
      Caption :='提交';
      Visible := False;
      Width := 70 ;
    end;
  end;
  Kdx := View1.GetItemIndex('提交');
  if Kdx=1 then Exit;
  if toB(AViewInfo.GridRecord.Values[Kdx])=True then begin
    ACanvas.Brush.Color := clLime;
  end;

end;

end.
