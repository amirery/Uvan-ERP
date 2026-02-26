unit FPOutMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, cxCurrencyEdit, TypePublic;

type
  TFrmFPOutMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1Column1: TcxGridDBColumn;
    SetBtn: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure SetBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmFPOutMng: TFrmFPOutMng;

implementation

uses
  FPOutEdt, Values, XLS_Import;

{$R *.dfm}

procedure TFrmFPOutMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllName := '发票记录';
  BllKeyFld := '流水号';

  MainTblName:='发票记录';   //主表名称
  KeyField:='流水号';   //主键关键字段
  RQFldName:='制单日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='客户简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='流水号,制单日期,发票号码,订单号,开票日期,客户简称,发票金额,收票人,经办人';  //列表的字段
  DelTblList:='发票记录';  //删除时所渗及的表,用;分隔
end;

function TFrmFPOutMng.GetViewCondAdv: String;
var
  rs:string;
begin
  rs:=' and (业务员名称 in (Select 姓名 From 用户表 Where 所属公司='+ADDYH(PGSJC)+')) ';
  Result := rs;
end;

procedure TFrmFPOutMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenFPOut(sOpenNo,ALinkTbl,aBllState);
end;

procedure TFrmFPOutMng.SetBtnClick(Sender: TObject);
begin
  inherited;
  XLSImportFrom(MainTblName,BllLst);  //从Excel导入数据
  OpenAllData;
end;

end.
