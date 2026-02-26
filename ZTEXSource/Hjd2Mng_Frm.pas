unit Hjd2Mng_Frm;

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
  TFrmHJD2Mng = class(TFrmBaseMng)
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
    View1DBColumn13: TcxGridDBColumn;
    View1DBColumn14: TcxGridDBColumn;
    View1DBColumn15: TcxGridDBColumn;
    View1DBColumn16: TcxGridDBColumn;
    View1DBColumn17: TcxGridDBColumn;
    View1DBColumn18: TcxGridDBColumn;
    View1DBColumn19: TcxGridDBColumn;
    View1DBColumn20: TcxGridDBColumn;
    View1DBColumn24: TcxGridDBColumn;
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
  FrmHJD2Mng: TFrmHJD2Mng;

implementation

uses
  Sv_Data, Hjd2Config, Values, Hjd2Edit_Frm;

{$R *.dfm}

procedure TFrmHJD2Mng.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField:='产品编号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DelTblList:='产品核价表,产品核价表_明细';  //删除时所渗及的表,用;分隔
  RealMainTbl:='产品核价表';  //真正的对应主表
  MainTblName:='产品核价表';
  BackMons:=-6;       //半年的数据
  LstFields:='*';
end;


procedure TFrmHJD2Mng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  OpenHJD2Edit(sOpenNo,BllLst);
end;

procedure TFrmHJD2Mng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  if (Pos(UpperCase('AllowHjd2Config'),UpperCase(PMenu))>0) or IsManager or IsAdmin then Begin
    rePosToolBtn;
  End;
end;

procedure TFrmHJD2Mng.SetBtnClick(Sender: TObject);
begin
  inherited;
  OpenHjd2Config;
end;

end.
