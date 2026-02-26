unit KHTrackMng;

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
  TFrmKHTrackMng = class(TFrmBaseMng)
    View1RQ: TcxGridDBColumn;
    View1KHGB: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHDZ: TcxGridDBColumn;
    View1LXR: TcxGridDBColumn;
    View1LXFS: TcxGridDBColumn;
    View1MAIL: TcxGridDBColumn;
    View1CGCP: TcxGridDBColumn;
    View1LY: TcxGridDBColumn;
    View1CJZD: TcxGridDBColumn;
    View1KHDJ: TcxGridDBColumn;
    View1XDLJJE: TcxGridDBColumn;
    View1XDZQ: TcxGridDBColumn;
    View1KJQK: TcxGridDBColumn;
    View1KFR: TcxGridDBColumn;
    View1DEPT: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1uuid: TcxGridDBColumn;
    SetBtn: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SetBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmKHTrackMng: TFrmKHTrackMng;

implementation

uses
  KHTrackEdt, PrintGrid;

{$R *.dfm}

procedure TFrmKHTrackMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '客户跟踪表';
  BllKeyFld := 'uuid';

  MainTblName:='客户跟踪表';   //主表名称
  KeyField:='uuid';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='来源';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='成交状态';   //工厂简称字段名
  LstFields:='日期,客户国别,客户简称,地址,联系人,联系方式,邮箱,采购产品,来源,'+
             '成交状态,客户等级,成交金额 as 下单累计金额,下单周期,跟进情况,开发人,部门名称,'+
             '业务员名称,备注,uuid';  //列表的字段
  DelTblList:='客户跟踪表';  //删除时所渗及的表,用;分隔
end;

procedure TFrmKHTrackMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenKHTrack(sOpenNo,ALinkTbl,aBllState);
end;

procedure TFrmKHTrackMng.OpenTimerTimer(Sender: TObject);
begin
  BackMons := -12 ;
  inherited;

end;

procedure TFrmKHTrackMng.SetBtnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,'客户资料');
end;

end.
