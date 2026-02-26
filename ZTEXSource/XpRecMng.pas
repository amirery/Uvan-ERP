unit XpRecMng;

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
  TFrmXPRecMng = class(TFrmBaseMng)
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
    View1DBColumn16: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据

  end;

var
  FrmXPRecMng: TFrmXPRecMng;

implementation

uses
  XpRecEdit;

{$R *.dfm}

procedure TFrmXPRecMng.FormCreate(Sender: TObject);
begin
  MainTblName:='询盘记录表';   //主表名称
  KeyField:='询盘单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DelTblList:='询盘记录表';  //删除时所渗及的表,用;分隔
  RealMainTbl:='询盘记录表';  //真正的对应主表
  LstFields:='*';
  inherited;

end;

procedure TFrmXPRecMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenXPREC(sOpenNo,ALinkTbl);
end;

end.
