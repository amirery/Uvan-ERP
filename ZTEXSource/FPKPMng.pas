unit FPKPMng;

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
  TFrmFPKPMng = class(TFrmBaseMng)
    View1DJBH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1JSDW: TcxGridDBColumn;
    View1KPDW: TcxGridDBColumn;
    View1FPHM: TcxGridDBColumn;
    View1KPRQ: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1KPPM: TcxGridDBColumn;
    View1DZBZ: TcxGridDBColumn;
    View1YFKJE: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    SetBtn: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SetBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmFPKPMng: TFrmFPKPMng;

implementation

{$R *.dfm}

uses FPKPEdt, Values, XLS_Import;

procedure TFrmFPKPMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName:='开票记录';   //主表名称
  KeyField:='单据编号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='结算单位';   //工厂简称字段名
  LstFields:='单据编号,日期,订单号,结算单位,开票单位,发票号码,开票日期,开票金额,开票品名,对账标识,已付款金额';  //列表的字段
  DelTblList:='开票记录';  //删除时所渗及的表,用;分隔
  RealMainTbl:='开票记录';  //真正的对应主表

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

function TFrmFPKPMng.GetViewCondAdv: String;
var
  rs:string;
begin
  rs:=' and (业务员名称 in (Select 姓名 From 用户表 Where 所属公司='+ADDYH(PGSJC)+')) ';
  Result := rs;
end;


procedure TFrmFPKPMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenFPKPEdt(sOpenNo, BllLst, aBllState);
end;

procedure TFrmFPKPMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  rePosToolBtn;
end;

procedure TFrmFPKPMng.SetBtnClick(Sender: TObject);
begin
  inherited;
  XLSImportFrom(MainTblName,BllLst);  //从Excel导入数据
  OpenAllData;
end;

end.
