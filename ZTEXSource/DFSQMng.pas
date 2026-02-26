unit DFSQMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCheckBox;

type
  TFrmDFSQMng = class(TFrmBaseMng)
    View1uuid: TcxGridDBColumn;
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
    View1Column1: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmDFSQMng: TFrmDFSQMng;

implementation

uses
  DFSQEdt;

{$R *.dfm}

procedure TFrmDFSQMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '电放申请表';
  BllKeyFld := 'uuid';

  MainTblName:='电放申请表';   //主表名称
  KeyField:='uuid';   //主键关键字段
  RQFldName:='申请日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='uuid,申请日期,发票号,订单号,客户简称,船期,发票金额,是否放单,是否电放,产品名称,订单数量,签审状态,业务员名称,ID';  //列表的字段
  DelTblList:='电放申请表';  //删除时所渗及的表,用;分隔
end;

procedure TFrmDFSQMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenDFSQ(sOpenNo,ALinkTbl,aBllState);
end;

end.
