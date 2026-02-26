unit GysBjbMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCalc, cxCheckBox, Pgt_Controls, PgtPanel;

type
  TFrmGysBjbMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    PicPnl: TPgtPanel;
    ImgBox: TcxDBImage;
    cdsPic: TADOQuery;
    dsPic: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure ImgBoxDblClick(Sender: TObject);
  private
    { Private declarations }
    procedure ShowPicPnl;  //显示图片面板
  public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  end;

var
  FrmGysBjbMng: TFrmGysBjbMng;

implementation

uses
  Sv_Data, GysBjb_Edt, Values, MyPublic, View_Pic;

{$R *.dfm}

procedure TFrmGysBjbMng.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField := '报价表号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '供应商报价表;供应商报价表明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '供应商报价表';  //真正的对应主表
  MainTblName := '供应商报价表';
  BackMons := -6;       //半年的数据
  LstFields := '*';

end;

procedure TFrmGysBjbMng.ImgBoxDblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cdsPic,'产品图片');
end;

procedure TFrmGysBjbMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenGysBjb(sOpenNo,BllLst,aBllState);
end;

procedure TFrmGysBjbMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  ShowPicPnl;  //显示图片面板
end;

procedure TFrmGysBjbMng.ShowPicPnl;  //显示图片面板
var
  sNo:string;
begin
  PicPnl.Left := Self.Width - PicPnl.Width - 40 ;
  PicPnl.Top := cxGrid1.Top + cxGrid1.Height - PicPnl.Height - 40;
  PicPnl.BringToFront;
  PicPnl.Visible := True;

  if BllLst.Active=False then Exit;
  sNo := GetSS(BllLst,'报价表号');
  if cdsPic.Active then cdsPic.Close;
  cdsPic.SQL.Clear;
  cdsPic.SQL.Add('SELECT TOP 1 报价表号,产品图片 FROM 供应商报价表明细 ');
  cdsPic.SQL.Add('WHERE 报价表号='+ADDYH(SNo));
  cdsPic.SQL.Add('  AND NOT 产品图片 IS NULL ');
  cdsPic.SQL.Add('ORDER BY 报价表号,序号 ');
  try
    cdsPic.Open;
  except on E: Exception do
  end;

end;

procedure TFrmGysBjbMng.View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  ShowPicPnl;  //显示图片面板
end;

end.
