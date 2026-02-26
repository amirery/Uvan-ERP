unit Ckd_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, cxCheckBox, TypePublic, cxGridExportLink;

type
  TFrmCKDMng = class(TFrmBaseMng)
    View1RKDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1CWLOCK: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    CWMnu: TPopupMenu;
    LockMnu: TMenuItem;
    unLockMnu: TMenuItem;
    View1CPLX: TcxGridDBColumn;
    View1PMJX: TcxGridDBColumn;
    View1KC: TcxGridDBColumn;
    View1toFac: TcxGridDBColumn;
    View1toDDH: TcxGridDBColumn;
    View1DJZT: TcxGridDBColumn;
    exportMnu: TMenuItem;
    N2: TMenuItem;
    DataModeMnu: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure CWMnuPopup(Sender: TObject);
    procedure LockMnuClick(Sender: TObject);
    procedure unLockMnuClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure exportMnuClick(Sender: TObject);
    procedure DataModeMnuClick(Sender: TObject);
  private
    { Private declarations }
    FCKD_Lx:TCKD_Lx;
    procedure SetCKD_Lx(const value:TCKD_Lx);
  public
    { Public declarations }
    Function GetViewCond(addWhere: Boolean = True): String; override; //获取查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
    property CKD_LX:TCKD_Lx read FCKD_Lx write SetCKD_Lx;
  end;

var
  FrmCKDMng: TFrmCKDMng;

implementation

uses
  CKDEdt_Frm, Values, MyPublic, Sv_Data;

{$R *.dfm}

procedure TFrmCKDMng.CWMnuPopup(Sender: TObject);
begin
  inherited;
  LockMnu.Enabled := IsCwMan or IsManager;
  unLockMnu.Enabled := IsCwMan or IsManager;
  
  if SameText('主表',Get_Prop('入库单列表使用主表','主表'))=True then Begin
    DataModeMnu.Caption := '切换至明细数据显示模式';
  End else begin
    DataModeMnu.Caption := '切换至单据列表显示模式';
  end;
end;

procedure TFrmCKDMng.DataModeMnuClick(Sender: TObject);
begin
  inherited;
  if SameText('主表',Get_Prop('入库单列表使用主表','主表'))=True then Begin
    Set_Prop('入库单列表使用主表','明细表');
  End Else begin
    Set_Prop('入库单列表使用主表','主表');
  end;
  ClearGridStyleMnu.Click;
  ReCreateStyleMnu.Click;
  SaveGridStyleMnu.Click;
end;

procedure TFrmCKDMng.exportMnuClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  inherited;
  Dlg := TSaveDialog.Create(nil);
  try
    Dlg.DefaultExt := '.xls';
    Dlg.Filter := 'Excel文件|*.xls';
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1);
      MessageInformation('导出文件为:'+Dlg.FileName);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmCKDMng.FormCreate(Sender: TObject);
var
  UseMainTbl:string;
begin
  inherited;
  if SameText('YinTex',DefaDataBase)=False then Begin
    UseMainTbl := Get_Prop('出库单列表使用主表','主表');
  End else begin
    UseMainTbl := Get_Prop('出库单列表使用主表','明细表');
  end;

  CKD_LX:= NM_CKD;
  BllSet := BllLst;
  BllName := '出库单';
  BllKeyFld := '出库单号';

  KeyField:='出库单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='仓库名称';     //类别字段名称;默认为"类别"
  KHJCFldName:='订单号';   //客户的字段名;默认"客户简称"
  GCJCFldName:='工厂简称';
  KHBtn.Caption := KHJCFldName ;

  if SameText('明细表',UseMainTbl)=True then Begin
    MainTblName:='出库单明细View';   //主表名称
    LstFields:='出库单号,日期,订单号,生产部门,生产订单号,工厂简称,产品编号,产品名称,产品规格,门幅,颜色,'+
                '数量,重量,匹数,数量单位,''****'' as 含税单价,''****'' as 含税金额,库存,存放区,仓库名称,产品类型,品名简述,'+
                '备注,财务锁定,部门名称,业务员名称';  //列表的字段
  End else begin
    MainTblName:='出库单';   //主表名称
    LstFields:= '出库单号,产品类型,日期,订单号,品名简述,工厂简称,'+
      'dbo.GetCkdMxToFactorys (出库单号) as 去向工厂简称,'+
      'dbo.GetCkdMxToDDHs(出库单号) as 去向订单号,'+
      '财务锁定,部门名称,业务员名称,库存,单据状态,打印 ';
  end;
  RealMainTbl := '出库单';
  DelTblList := '出库单,出库单明细';

end;


procedure TFrmCKDMng.FormShow(Sender: TObject);
begin
  inherited;
  Caption := Format('%s管理',[MYDocType]);
end;

function TFrmCKDMng.GetViewCond(addWhere: Boolean): String;
var
  sCond:string;
begin
  sCond := inherited GetViewCond(addWhere);
  case CKD_LX of
    ML_LLD: sCond := sCond +' and 产品类型='+addYH('面料');
    FL_LLD: sCond := sCond +' and 产品类型='+addYH('辅料');
    NET_LLD: sCond := sCond +' and 产品类型='+addYH('网购商品');
    NM_CKD: sCond := sCond +' and (CHARINDEX(''成品外销'',ISNULL(产品类型,SPACE(0)))=0 and CHARINDEX(''成品内销'',ISNULL(产品类型,SPACE(0)))=0) ';
    SALE_CKD_EN,SALE_CKD_CN: sCond := sCond +' and (CHARINDEX(''成品外销'',ISNULL(产品类型,SPACE(0)))>0 or CHARINDEX(''成品内销'',ISNULL(产品类型,SPACE(0)))>0) ';
  end;
  Result := sCond;
end;

procedure TFrmCKDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenCKDEdt(sOpenNo,BllLst,aBllState,True,CKD_LX,MYDocType);
end;

procedure TFrmCKDMng.SetCKD_Lx(const value: TCKD_Lx);
begin
  if FCKD_Lx<>Value then FCKD_Lx := value;
  case FCKD_Lx of
    ML_LLD: Caption := '面料领料单管理';
    FL_LLD: Caption := '辅料领料单管理';
    NET_LLD: Caption := '网购端口领料单管理';
    NM_CKD: Caption := '出库单管理';
    SALE_CKD_EN,SALE_CKD_CN: Caption := '销售出库单管理';
  end;
end;

procedure TFrmCKDMng.LockMnuClick(Sender: TObject);
var
  sNo:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  sNo := Trim(BllLst.FieldByName(KeyField).AsString);
  if sNo='' then Exit;
  if MessageYesCancel('您确认要锁定本单吗?')<>mrYes then Exit;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := svData.ADOC;
    Qry.SQL.Add('Update 出库单 ');
    Qry.SQL.Add('  Set 财务锁定=1 ');
    Qry.SQL.Add('  Where '+KeyField+'='+addYH(sNo));
    try
      Qry.ExecSQL;
      SampleData(BllLst,'财务锁定',True);
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;

end;

procedure TFrmCKDMng.unLockMnuClick(Sender: TObject);
var
  sNo:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  sNo := Trim(BllLst.FieldByName(KeyField).AsString);
  if sNo='' then Exit;
  if MessageYesCancel('您确认要解锁本单吗?')<>mrYes then Exit;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := svData.ADOC;
    Qry.SQL.Add('Update 出库单 ');
    Qry.SQL.Add('  Set 财务锁定=0 ');
    Qry.SQL.Add('  Where '+KeyField+'='+addYH(sNo));
    try
      Qry.ExecSQL;
      SampleData(BllLst,'财务锁定',False);
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCKDMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  ss:string;
begin
  inherited;
  Kdx := View1.GetItemIndex('单据状态');
  if Kdx=-1 then Exit;
  ss := VarToStrDef(AViewInfo.GridRecord.Values[Kdx],'');
  if SameText('出库',ss) then begin
    ACanvas.Brush.Color := clLime;
  end;
end;

end.
