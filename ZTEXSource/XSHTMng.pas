unit XSHTMng;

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
  TFrmXSHTMng = class(TFrmBaseMng)
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1JHRQ: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1PRN: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1BUYER: TcxGridDBColumn;
    View1DESP: TcxGridDBColumn;
    View1STATE: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1PT: TcxGridDBColumn;
    View1YW: TcxGridDBColumn;
    N2: TMenuItem;
    mnuSetYWY: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure mnuSetYWYClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    DefHTCate:string;  //默认的合同大类
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmXSHTMng: TFrmXSHTMng;

procedure OpenXSHTMng(aDefHTCate:string);     //打开采购加工合同列表


implementation

uses
  sv_Data, MyPublic, Values, XSHT_Edt, XSHT_Cfg;

{$R *.dfm}

procedure OpenXSHTMng(aDefHTCate:string);     //打开采购加工合同列表
begin
  FrmXSHTMng:=TFrmXSHTMng.Create(Application.MainForm);
  FrmXSHTMng.DefHTCate := aDefHTCate;
  ShowMdiForm(FrmXSHTMng);
end;

procedure TFrmXSHTMng.FormCreate(Sender: TObject);
begin
  inherited;
  KeyField:='合同号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='买方简称';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  DeptFldName:='部门名称';
  YWYFldName :='业务员名称';
  DelTblList:='销售合同;销售合同明细';  //删除时所渗及的表,用;分隔
  RealMainTbl:='销售合同';  //真正的对应主表
  MainTblName:='销售合同';
  BackMons:=-6;       //半年的数据
  LstFields:='合同号,日期,订单号,交货日期,买方简称,销售平台,业务员,商品描述,合计数量,合计金额,部门名称,业务员名称,打印,提交,签审状态,ID';
end;

procedure TFrmXSHTMng.mnuSetYWYClick(Sender: TObject);
var
  PtMc,PtYwy,sID,IDs:string;
  Idx,Kdx,recCnt:Integer;
begin
  inherited;
  if chkDtlMx.Checked then begin
    MessageError('此操作不支持明细模式,请切换至主列表模式!');
    Exit;
  end;
  if HasRight('AllowEdtXSHTPT')=False then begin
    MessageError('您没有修改权限,请联系系统管理员.');
    Exit;
  end;
  recCnt:=View1.Controller.SelectedRowCount;
  if recCnt=0 then begin
    MessageError('请先至少选择一行以上的数据!');
    Exit;
  end;

  PtMc:=GetSS(BllLst,'销售平台');
  PtYwy:=GetSS(BllLst,'业务员');
  if GetXSPTYWY(recCnt,PtMc,PtYwy)=False then Exit;  //获取销售平台名称和业务员

  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then Exception.Create('表格中未发现 ID 列!');
  IDs:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    sID:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if IDs>'' then IDs:=IDs+',';
    IDs:=IDs+sID;
  end;
  if IDs='' then Exit;
  IDs:='('+IDs+')';

  DSQL.Clear;
  DSQL.Add('UPDATE 销售合同 ');
  DSQL.Add('  SET 合同类型=LTRIM(合同类型) ');
  DSQL.Add('  ,销售平台='+addYH(PtMc));
  DSQL.Add('  ,业务员='+addYH(PtYwy));
  DSQL.Add('WHERE ID IN '+IDs);
  try
    RunSQL(DSQL);
    if recCnt=1 then begin
      SampleData(BllLst,'销售平台',PtMc);
      SampleData(BllLst,'业务员',PtYwy);
      if BllLst.State in [dsInsert,dsEdit] then BllLst.Post;
    end else begin
      MsgPnl.ShowPnlCenter();
      BllLst.Close;
      BllLst.Open;
      MsgPnl.Hide;
    end;
  except on E: Exception do
    ShowADOCError(BllLst,E);
  end;
  MsgPnl.Hide;
end;

procedure TFrmXSHTMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenXSHTEdt(sOpenNo,BllSet);
end;

procedure TFrmXSHTMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  if chkDtlMx.Checked=False then begin
    View1.ShowColumnAfterFieldName('销售平台','交货日期');
    View1.ShowColumnAfterFieldName('业务员','销售平台');
  end else begin
    ViewMx.ShowColumnAfterFieldName('销售平台','交货日期');
    ViewMx.ShowColumnAfterFieldName('业务员','销售平台');
  end;
end;

end.
