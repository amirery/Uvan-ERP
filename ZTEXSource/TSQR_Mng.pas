unit TSQR_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, TypePublic;

type
  TFrmTSQRMng = class(TFrmBaseMng)
    View1DH: TcxGridDBColumn;
    View1YEAMON: TcxGridDBColumn;
    View1ZDRQ: TcxGridDBColumn;
    View1DZRQ: TcxGridDBColumn;
    View1SJTSJE: TcxGridDBColumn;
    View1MDJE: TcxGridDBColumn;
    View1XGDDH: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OnDelRecord(KeyIDs:string); override;  //当前执行删除时执行的操作
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmTSQRMng: TFrmTSQRMng;

implementation

uses TSQR_Edt, Sv_Data;

{$R *.dfm}

procedure TFrmTSQRMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='退税确认表';   //主表名称
  KeyField:='确认单号';   //主键关键字段
  RQFldName:='制单日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='确认单号,CONVERT(varchar(6),到账日期,112) as 月份,制单日期,到账日期,实际退税金额,免抵金额,相关订单号,业务员名称';  //列表的字段
  DelTblList:='退税确认表';  //删除时所渗及的表,用;分隔

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmTSQRMng.OnDelRecord(KeyIDs: string);
var
  Qry:TADOQuery;
begin
  inherited;
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := svData.ADOC;
    Qry.SQL.Add('Update 退税表');
    Qry.SQL.Add('  Set 退税确认=0,');
    Qry.SQL.Add('      确认单号=NULL');
    Qry.SQL.Add('Where 确认单号 in '+ KeyIDs);
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

procedure TFrmTSQRMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenTSQREdt(sOpenNo,ALinkTbl,aBllState);
end;

end.
