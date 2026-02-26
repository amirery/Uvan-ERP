Unit CPRkdMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, cxCheckBox;

Type
  TFrmCPRkdMng = Class(TFrmBaseMng)
    View1RKDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1CKMC: TcxGridDBColumn;
    View1PMJS: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1ZDYMC: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1SHRQ: TcxGridDBColumn;
    View1DDHS: TcxGridDBColumn;
    N2: TMenuItem;
    ReScRkhxMnu: TMenuItem;
    smBtn: TBitBtn;
    Procedure FormCreate(Sender: TObject);
    procedure ReScRkhxMnuClick(Sender: TObject);
    procedure smBtnClick(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
    Procedure AfterRePosPanelToolBtn; Override;    //重新排版顶部工具按钮的位置后执行的事件
  End;

Var
  FrmCPRkdMng: TFrmCPRkdMng;

Implementation

Uses
  Sv_Data, MyPublic, Values, CPRkdEdt, ScRkHx, CK_RCK_SM;

{$R *.dfm}

Procedure TFrmCPRkdMng.AfterRePosPanelToolBtn;
Begin
  Inherited;

End;

Procedure TFrmCPRkdMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  RealMainTbl := '仓库_成品入库单';  //真正的对应主表
  MainTblName := '仓库_成品入库单';
  KeyField := '入库单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '仓库名称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '制单员名称';
  DelTblList := '仓库_成品入库单;仓库_成品入库单明细';  //删除时所渗及的表,用;分隔
  BackMons := -6;       //半年的数据
  LstFields := '入库单号,日期,送货日期,订单号,仓库名称,品名简述,合计数量,合计金额,提交,签审状态,制单员名称,ID';

End;

Procedure TFrmCPRkdMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenCPRkdEdt(sOpenNo, ALinkTbl, aBllState);
End;

procedure TFrmCPRkdMng.ReScRkhxMnuClick(Sender: TObject);
var
  Cnt:Integer;
begin
  inherited;
  if HasRight('AllowScRkHxAll')=False then begin
    MessageError('SORRY,您没有权限操作[根据条码重新核销成品“生产<-入库”的数据]!');
    Exit;
  end;
  if MessageYesCancel('确认要根据条码重新核销成品“生产<-入库”的核对数据吗?',MbYes)<>mrYes then Exit;
  Cnt := ScRkHxAll(MsgPnl);  //全部入库单-生产入库核销
  MessageInformation(Format('恭喜！共核销了 %d 条成品入库记录！',[Cnt]));
  
end;

procedure TFrmCPRkdMng.smBtnClick(Sender: TObject);
begin
  inherited;
  CKRCKSCan(smCPRK);  //仓库入出库扫码
  OpenAllData;
end;

End.

