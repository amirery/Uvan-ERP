unit Rkd_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, cxCheckBox, cxExport, cxGridExportLink,
  TypePublic;

type
  TFrmRKDMng = class(TFrmBaseMng)
    View1RKDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1SHRQ: TcxGridDBColumn;
    View1CWLOCK: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    CWMnu: TPopupMenu;
    LockMnu: TMenuItem;
    unLockMnu: TMenuItem;
    exportMnu: TMenuItem;
    View1KC: TcxGridDBColumn;
    View1CKMC: TcxGridDBColumn;
    N4: TMenuItem;
    DataModeMnu: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure CWMnuPopup(Sender: TObject);
    procedure LockMnuClick(Sender: TObject);
    procedure unLockMnuClick(Sender: TObject);
    procedure exportMnuClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DataModeMnuClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmRKDMng: TFrmRKDMng;

implementation

uses
  RKD_Edit, Values, MyPublic, Sv_Data, Grid_Style;

{$R *.dfm}

procedure TFrmRKDMng.CWMnuPopup(Sender: TObject);
begin
  inherited;
  LockMnu.Enabled := IsCwMan or IsManager;
  unLockMnu.Enabled := IsCwMan or IsManager;

  if SameText('主表',GetINIDef('配置','入库单列表使用主表','','明细表'))=True then Begin
    DataModeMnu.Caption := '切换至<明细数据>显示模式';
    DataModeMnu.Checked := True;
  End else begin
    DataModeMnu.Caption := '切换至<主表>显示模式';
    DataModeMnu.Checked := False;
  end;
end;

procedure TFrmRKDMng.DataModeMnuClick(Sender: TObject);
begin
  inherited;
  if SameText('明细表',GetINIDef('配置','入库单列表使用主表','','明细表'))=True then Begin
    SETINI('配置','入库单列表使用主表','主表','');
  End Else begin
    SETINI('配置','入库单列表使用主表','明细表','');
  end;
  if BllLst.active then BllLst.Close;
  OpenAllData; //打开所有的数据
  View1.ClearItems;
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmRKDMng.DelBtnClick(Sender: TObject);
begin
  if View1.Controller.SelectedRowCount=0 then Exit;

  if SameText('入库单',RealMainTbl) And (HasRight('AllowDeleteRKD')=False) then begin
    MessageError('入库单非管理员已取消删除功能，要删除，请登录入库单管理员!');
    Exit;
  end;

  inherited;

end;

procedure TFrmRKDMng.exportMnuClick(Sender: TObject);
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

procedure TFrmRKDMng.FormCreate(Sender: TObject);
var
  UseMainTbl:string;
begin
  inherited;
  if SameText('YinTex',DefaDataBase)=False then Begin
    UseMainTbl := GetINIDef('配置','入库单列表使用主表','','明细表');
  end;

  KeyField:='入库单号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='仓库名称';     //类别字段名称;默认为"类别"
  KHJCFldName:='订单号';   //客户的字段名;默认"客户简称"
  GCJCFldName:='工厂简称';
  KHBtn.Caption := KHJCFldName ;
  if SameText('主表',UseMainTbl)=True then Begin
    MainTblName:='入库单';   //主表名称
    LstFields:='入库单号,库存,仓库名称,产品类型,日期,订单号,品名简述,工厂简称,送货日期,财务锁定,部门名称,业务员名称';  //列表的字段
  End else begin
    MainTblName:='入库单明细View';   //主表名称
    LstFields:='入库单号,日期,工厂简称,产品编号,产品名称,产品规格,门幅,颜色,数量,重量,匹数,结算数量,数量单位,存放区,备注,含税单价,含税金额,'+
           '送货日期,库存,仓库名称,产品类型,订单号,品名简述,财务锁定,部门名称,业务员名称';
  end;

  RealMainTbl := '入库单';
  DelTblList := '入库单,入库单明细';
  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;

  if SameText('ZTEX',DefaDataBase)=False then begin
    BackMons := -12;
  end;

end;

procedure TFrmRKDMng.FormShow(Sender: TObject);
begin
  inherited;
  Caption := Format('入库单管理[%s]',[MYDocType]);
end;

procedure TFrmRKDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenRkd(sOpenNo,BllLst,aBllState,True,MYDocType);
end;

procedure TFrmRKDMng.OpenTimerTimer(Sender: TObject);
begin
  FBackMons := -1 ;
  inherited;
  View1.ClearItems;
  Grid_Style.CreateGridStyle(View1);

end;

procedure TFrmRKDMng.LockMnuClick(Sender: TObject);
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
    Qry.SQL.Add('Update 入库单 ');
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

procedure TFrmRKDMng.unLockMnuClick(Sender: TObject);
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
    Qry.SQL.Add('Update 入库单 ');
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

end.
