Unit FHJHMng;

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
  TFrmFHJHMng = Class(TFrmBaseMng)
    View1JHH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1MFJC: TcxGridDBColumn;
    View1SPMS: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1TT: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1WC: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1FPH: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1YJRQ: TcxGridDBColumn;
    View1XX: TcxGridDBColumn;
    View1YDZ: TcxGridDBColumn;
    View1FPZY: TcxGridDBColumn;
    BtnDC: TBitBtn;
    View1YHZT: TcxGridDBColumn;
    View1YHRQ: TcxGridDBColumn;
    View1YHR: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
    procedure BtnDCClick(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  End;

Var
  FrmFHJHMng: TFrmFHJHMng;

Implementation

uses
  FHJH_Edt, MyPublic, Sv_Data, Values, Set_DCJD_Progress;

{$R *.dfm}

{ TFrmFhSqdMng }

procedure TFrmFHJHMng.BtnDCClick(Sender: TObject);
var
  JHH,vDDHS,vJD:string;
  vRQ:TDateTime;
begin
  inherited;
  if HasRight('AllowSetDCJD')=False then begin
    MessageError('您没有"设置订仓进度"的权限，请联系管理员。');
    Exit;
  end;
  JHH:=GetSS(BllLst,'计划号');
  vJD:=GetSS(BllLst,'订仓状态');
  vRQ:=GetDD(BllLst,'预计发货日期');
  FreshComboBox(DList,'发货计划明细','订单号','计划号='+AddYH(JHH));
  if DList.Count=0 then Exit;
  SetListToStr(vDDHS,DList);
  if SetDCJDProgress(vDDhs,vJD,vRQ)=True then begin
    DSQL.Text:='UPDATE 发货计划 SET 订仓状态='+addYH(vJD);
    DSQL.Add('   ,预计发货日期='+addYH(vRQ,120));
    DSQL.Add('   ,订仓日期='+addYH(Date,120));
    DSQL.Add('WHERE 计划号='+AddYH(JHH));
    RunSQL(DSQL);
    SampleData(BllLst,'订仓状态',vJD);
    SampleData(BllLst,'预计发货日期',vRQ,True);
    SampleData(BllLst,'订仓日期',Now,True);
    if BllLst.State in [dsInsert,dsEdit] then BllLst.Post;
  end;
end;

Procedure TFrmFHJHMng.FormCreate(Sender: TObject);
Begin
  Inherited;
  KeyField := '计划号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '买方简称';   //客户的字段名;默认"客户简称"
  GCJCFldName := '所属公司';   //工厂简称字段名
  DeptFldName := '制单部门';
  YWYFldName := '制单员名称';
  DelTblList := '发货计划;发货计划明细';  //删除时所渗及的表,用;分隔
  RealMainTbl := '发货计划';  //真正的对应主表
  MainTblName := '发货计划';
  BackMons := -6;       //半年的数据
  LstFields := '发票号,销售类型,计划号,日期,订单号,买方名称,商品描述,订仓状态,预计发货日期,签审状态,'+
               '订仓状态,预计发货日期,订仓日期,验货状态,验货日期,验货人,'+
               '合计数量,币别,合计金额,装箱箱型,溢短装,是否分批装运,业务员,提交,所属公司,制单员名称,完成,ID';
End;

Procedure TFrmFHJHMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet; aBllState: TBllState);
Begin
  Inherited;
  OpenFHJHEdt(sOpenNo,BllLst,btEdit);
End;

End.

