unit BCPJYMng;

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
  TFrmBCPJYMng = class(TFrmBaseMng)
    View1uuid: TcxGridDBColumn;
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmBCPJYMng: TFrmBCPJYMng;

implementation

uses
  BCPJYEdt;

{$R *.dfm}

{ TFrmBCPJYMng }

procedure TFrmBCPJYMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '半成品检验报告';
  BllKeyFld := 'uuid';

  MainTblName:='半成品检验报告';   //主表名称
  KeyField:='uuid';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  LstFields:='uuid,日期,订单号,检验员,ID ';  //列表的字段
end;

procedure TFrmBCPJYMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenBcpjyEdt(sOpenNo,ALinkTbl,aBllState);
end;

end.
