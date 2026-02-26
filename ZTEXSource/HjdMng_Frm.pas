unit HjdMng_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, siComp, siLngLnk, ADODB, ExtCtrls,
  cxSplitter, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls,
  Buttons, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, cxGridCustomPopupMenu, cxGridPopupMenu, cxImage,
  cxDBEdit, Menus, cxCurrencyEdit, TypePublic;

type
  TFrmHJDMng = class(TFrmBaseMng)
    cdsPic: TADOQuery;
    dsPic: TDataSource;
    View1SysID: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    View1BJRQ: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1BJ: TcxGridDBColumn;
    View1SJBJ: TcxGridDBColumn;
    View1MLYQ: TcxGridDBColumn;
    View1BZYQ: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    procedure ExtBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmHJDMng: TFrmHJDMng;

implementation

uses
  HjdEdit_Frm, Sv_Data, Values, MyPublic;

{$R *.dfm}

procedure TFrmHJDMng.ExtBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmHJDMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName := '核价单明细';
  RQFldName := '报价日期';
  KeyField  := 'SysID';
  LBFldName := '产品类别';
  LstFields := 'SysID,客户简称,产品类别,报价日期,花型,颜色,产品名称,产品规格,'+
               '币别,报价,实际报价,面料要求,包装要求,备注,提交,国别,业务员,'+
               '业务员名称,数据等级,签审状态';

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;

end;

function TFrmHJDMng.GetViewCondAdv(): String;
var
  rs:string;
begin
  rs :=' Or (CHARINDEX('+ADDYH(PuserName+';')+',价格填写人)>0 )';
  Result := rs;
end;

procedure TFrmHJDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet; aBllState: TBllState);
begin
  inherited;
  OpenHjdEdit(sOpenNo,ALinkTbl,aBllState);
end;

procedure TFrmHJDMng.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  SysID:string;
begin
  inherited;
  if Assigned(AFocusedRecord)=False then Exit;
  SysID:= GetSS(BllLst,'SysID');
  ReplaceSQLSet(cdsPic,'SysID='+addYH(SysID));
  cdsPic.Open;
end;

end.
