unit Tsb_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, cxCheckBox, TypePublic;

type
  TFrmTSBMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1FPJE: TcxGridDBColumn;
    View1BGJE: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1BGSL: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1TSJE: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    View1DBColumn11: TcxGridDBColumn;
    View1BDJE: TcxGridDBColumn;
    View1DBColumn13: TcxGridDBColumn;
    View1DBColumn14: TcxGridDBColumn;
    View1DBColumn15: TcxGridDBColumn;
    View1DBColumn16: TcxGridDBColumn;
    View1DBColumn17: TcxGridDBColumn;
    View1QR: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmTSBMng: TFrmTSBMng;

implementation

uses Sv_Data, Tsb_Edt;

{$R *.dfm}

procedure TFrmTSBMng.FormCreate(Sender: TObject);
begin
  MainTblName:='退税表View';   //主表名称
  KeyField:='发票号';   //主键关键字段
  RQFldName:='登记日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='*';  //列表的字段
  DelTblList:='退税表';  //删除时所渗及的表,用;分隔
  inherited;

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmTSBMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenTSBEdt(sOpenNo,ALinkTbl,aBllState);
end;

end.
