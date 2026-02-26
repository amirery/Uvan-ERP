unit Cost_ViewMx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxContainer, cxTextEdit,
  cxMaskEdit, cxButtonEdit, AutoPnl, ADODB, cxCurrencyEdit;

type
  TFrmCostViewMx = class(TFrmBase)
    PnlCond: TAutoPanel;
    Label1: TLabel;
    BoxDDH: TcxButtonEdit;
    Label2: TLabel;
    BoxJHH: TcxButtonEdit;
    BtnSee: TBitBtn;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMx: TADOQuery;
    dsMx: TDataSource;
    View1DDH: TcxGridDBColumn;
    View1JHH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KH: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1JGF: TcxGridDBColumn;
    View1JGFJE: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    BtnExport: TBitBtn;
    MsgPnl: TAutoPanel;
    BitBtn1: TBitBtn;
    procedure ClassTimerTimer(Sender: TObject);
    procedure BtnSeeClick(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure View1JGFPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure OpenData;
  public
    { Public declarations }
    JEFld:string;
    cdsCBB:TADOQuery;
  end;

var
  FrmCostViewMx: TFrmCostViewMx;

procedure ViewFHMx(vcdsCBB:TADOQuery;sDDH,sJEFld:string);  //查看发货明细

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH, Sel_Tbl, Sel_PdtRptType;

{$R *.dfm}

procedure ViewFHMx(vcdsCBB:TADOQuery;sDDH,sJEFld:string);  //查看发货明细
begin
  FrmCostViewMx:=TFrmCostViewMx.Create(Application.MainForm);
  FrmCostViewMx.JEFld:=sJEFld;
  FrmCostViewMx.cdsCBB:=vcdsCBB;
  FrmCostViewMx.BoxDDH.Text:=sDDH;
  ShowMdiForm(FrmCostViewMx);
end;


{ TFrmCostViewMx }

procedure TFrmCostViewMx.BitBtn1Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCostViewMx.BtnExportClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsMx,'',Caption,MsgPnl,View1);
end;

procedure TFrmCostViewMx.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmCostViewMx.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  if JEFld='' then JEFld:='销售金额';
  Caption:=Format('查看发货明细-%s',[JEFld]);
  OpenData;
  View1.CreateDefaultFooter();
end;

procedure TFrmCostViewMx.OpenData;
var
  sDDH,sJHH:string;
begin
  sDDH:=Trim(BoxDDH.Text);
  sJHH:=Trim(BoxJHH.Text);
  if cdsMx.Active then cdsMx.Close;
  cdsMx.SQL.Clear;
  cdsMx.SQL.Add('SELECT Mx.订单号,Mx.计划号,Mx.发货日期,Mx.买方简称,Mx.客户产品编号,Mx.中文名称,Mx.产品规格,Mx.门幅,Mx.颜色,Mx.数量, ');
  cdsMx.SQL.Add('       Mx.产品编号,Mx.币别,Mx.单价,Mx.金额,CP.工厂加工费,mx.数量*CP.工厂加工费 AS 工厂加工费金额,Mx.ID ');
  cdsMx.SQL.Add('FROM 发货计划明细View Mx ');
  cdsMx.SQL.Add('LEFT JOIN 产品表 CP ON CP.产品编号=MX.产品编号 ');
  cdsMx.SQL.Add('WHERE (1=1)');
  if sDDH>'' then cdsMx.SQL.Add('  AND Mx.订单号='+addYH(sDDH));
  if sJHH>'' then cdsMx.SQL.Add('  AND Mx.计划号='+addYH(sJHH));
  cdsMx.SQL.Add('ORDER BY 订单号,序号 ');

  try
    cdsMx.Open;
  except on E: Exception do
    ShowAdocError(cdsMx,E);
  end;

end;

procedure TFrmCostViewMx.View1JGFPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,Sku,sID:string;
  vv:Double;
begin
  inherited;
  Fld:='工厂加工费';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMx,Fld,vv,4);
  if cdsMx.State in [dsInsert,dsEdit] then cdsMx.Post;
  Sku:=GetSS(cdsMx,'产品编号');
  sID:=GetSS(cdsMx,'ID');
  if Sku='' then Exit;
  DSQL.Text:=Format('UPDATE 产品表 SET 工厂加工费=%.4f WHERE 产品编号=''%s'' ',[vv,sKu]);
  RunSQL(DSQL);
  cdsMx.Close;
  cdsMx.Open;
  if cdsMx.Locate('ID',sID,[])=False then cdsMx.First;

  MsgPnl.ShowPnlCenter(Format('SKU:%s的工厂加工费已更新为%.4f',[sKu,vv]),1500);

  if Assigned(cdsCBB) and cdsCBB.Active then begin



  
  end;

end;

end.
