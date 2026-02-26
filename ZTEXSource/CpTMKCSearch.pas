unit CpTMKCSearch;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, Base_Frm, ExtCtrls,
  StdCtrls, Buttons, cxControls, cxContainer, cxEdit, cxTextEdit, AutoGrpBox, AutoPnl, DB, ADODB, cxDBEdit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses,
  cxGridCustomView, cxGrid, cxPC, jpeg, TypePublic;

type
  TFrmCpTMKCSearch = class(TFrmBase)
    PnlTop: TAutoPanel;
    Grp1: TAutoGrpBox;
    imgTMBar: TImage;
    BoxTM: TcxTextEdit;
    btnSee: TBitBtn;
    PnlInfo: TAutoPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    cdsInfo: TADOQuery;
    dsInfo: TDataSource;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    lbl6: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    bvl1: TBevel;
    lbl7: TLabel;
    btnKCYe: TSpeedButton;
    tmrOpen: TTimer;
    dsKCMx: TDataSource;
    cdsKCMx: TADOQuery;
    lbl8: TLabel;
    btnDscSL: TSpeedButton;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    View1RKDH: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1RQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1HX: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1CFQ: TcxGridDBBandedColumn;
    View1RKS: TcxGridDBBandedColumn;
    View1CKS: TcxGridDBBandedColumn;
    View1JY: TcxGridDBBandedColumn;
    View1XS: TcxGridDBBandedColumn;
    View1DXS: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    Lv1: TcxGridLevel;
    cdsSCMx: TADOQuery;
    dsSCMx: TDataSource;
    cxGrid2: TcxGrid;
    View2: TcxGridDBBandedTableView;
    Lv2: TcxGridLevel;
    View2CTDH: TcxGridDBBandedColumn;
    View2RQ: TcxGridDBBandedColumn;
    View2DDH: TcxGridDBBandedColumn;
    View2BH: TcxGridDBBandedColumn;
    View2MC: TcxGridDBBandedColumn;
    View2GG: TcxGridDBBandedColumn;
    View2HX: TcxGridDBBandedColumn;
    View2YS: TcxGridDBBandedColumn;
    View2DW: TcxGridDBBandedColumn;
    View2TM: TcxGridDBBandedColumn;
    View2SL: TcxGridDBBandedColumn;
    View2CJS: TcxGridDBBandedColumn;
    View2RKS: TcxGridDBBandedColumn;
    View2YES: TcxGridDBBandedColumn;
    View2XG: TcxGridDBBandedColumn;
    View2ID: TcxGridDBBandedColumn;
    btnKcmxz: TSpeedButton;
    procedure btnSeeClick(Sender: TObject);
    procedure BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tmrOpenTimer(Sender: TObject);
    procedure BoxTMEnter(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure cxPage1Change(Sender: TObject);
    procedure btnKCYeClick(Sender: TObject);
    procedure btnDscSLClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure View2DblClick(Sender: TObject);
    procedure btnKcmxzClick(Sender: TObject);
  private
    { Private declarations }
    procedure ShowTMBar;  //显示条码图片
    procedure OpenTMData;  //显示条码数据明细
    procedure OpenTMCPInfo;  //显示条码产品信息
    procedure ShowKCYe;    //统计库存余数
    procedure OpenKCYeMx;  //显示库存余额明细
    procedure OpenSCMx;    //显示待生产明细 
  public
    { Public declarations }
    CPTM:string;
  end;

procedure ShowTMKC(TMCode:String;ShowMDI:Boolean=True);  //显示条码库存

var
  FrmCpTMKCSearch: TFrmCpTMKCSearch;

implementation

uses
  Sv_Data, MyPublic, Values, STRBarcodeFun, CPRkdEdt, DDScCTDEdt,DDScCTDEdt_PH, Kcsl_Mxz;

{$R *.dfm}

{ TFrmCpTMKCSearch }

procedure ShowTMKC(TMCode:String;ShowMDI:Boolean=True);  //显示条码库存
begin
  FrmCpTMKCSearch:=TFrmCpTMKCSearch.Create(Application.MainForm);
  FrmCpTMKCSearch.CPTM := TMCode;
  FrmCpTMKCSearch.BoxTM.Text := TMCode;
  if ShowMDI then begin
    ShowMdiForm(FrmCpTMKCSearch,nil,False);
  end else begin
    FrmCpTMKCSearch.ShowModal;
    FrmCpTMKCSearch.Free;
  end;
end;

procedure TFrmCpTMKCSearch.ShowKCYe; //统计库存余数
var
  Qry:TADOQuery;
  TranSQL:string;
  KCYe,DscSL:Double;
begin
  CPTM := Trim(BoxTM.Text);
  if CPTM='' then CPTM:='!@#$条码为空';
  TranSQL:='(流转码='+addYH(CPTM)+' OR 流转码='+addYH(BCCutLeft0(CPTM))+')';
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT SUM(库存结余) as 库存结余 ');
    Qry.SQL.Add('FROM 成品入库单明细结余VIEW ');
    Qry.SQL.Add('Where '+ TranSQL);
    Qry.Open;
    KCYe := Qry.FieldByName('库存结余').AsFloat;
    btnKCYe.Caption := FormatFloat('0',KCYe);
    if KCYe<=0 then btnKCYe.Font.Color := clRed
    else btnKCYe.Font.Color := clBlue;

    //=================================
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add('SELECT SUM(ISNULL(数量,0)-ISNULL(入库数量,0)) As 待生产数量 ');
    Qry.SQL.Add('FROM 生产传递单明细View ');
    Qry.SQL.Add('Where '+ TranSQL);
    Qry.Open;
    DscSL := Qry.FieldByName('待生产数量').AsFloat;
    btnDscSL.Caption := FormatFloat('0',DscSL);
    if DscSL<=0 then btnDscSL.Font.Color := clRed
    else btnDscSL.Font.Color := clBlue;

    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCpTMKCSearch.ShowTMBar;   //显示条码图片
begin
  CPTM:=Trim(BoxTM.Text);
  DrawCodeBar(imgTMBar,CPTM,ctEAN13,2,True,80);
end;

procedure TFrmCpTMKCSearch.tmrOpenTimer(Sender: TObject);
begin
  inherited;
  tmrOpen.Enabled := False;
  ShowTMBar;  //显示条码图片
  OpenTMData;  //显示条码数据明细
end;

procedure TFrmCpTMKCSearch.View1DblClick(Sender: TObject);
var
  sNo:string;
begin
  inherited;
  sNo:=GetSS(cdsKCMx,'入库单号');
  OpenCPRkdEdt(sNo);
end;

procedure TFrmCpTMKCSearch.View2DblClick(Sender: TObject);
var
  sNo:string;
begin
  inherited;
  sNo:=GetSS(cdsSCMx,'生产传递单号');
  if SameText('PHData',DefaDataBase) Or SameText('YINTEX',DefaDataBase) then begin
    OpenDDScCTDEdtPH(sNo);
  end else begin
    OpenDDScCTDEdt(sNo);
  end;
end;

procedure TFrmCpTMKCSearch.BoxTMEnter(Sender: TObject);
begin
  inherited;
  BoxTM.SelectAll;
end;

procedure TFrmCpTMKCSearch.BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  btnSee.Click;
end;

procedure TFrmCpTMKCSearch.btnDscSLClick(Sender: TObject);
begin
  inherited;
  if cxPage1.ActivePageIndex<>1 then begin
    cxPage1.ActivePageIndex :=1;
    OpenSCMx;    //显示待生产明细
  end;
end;

procedure TFrmCpTMKCSearch.btnKcmxzClick(Sender: TObject);
var
  TM,sYM:string;
begin
  inherited;
  TM := BCCutLeft0(Trim(BoxTM.Text));
  sYM:=FormatDateTime('yyyymm',Date);
  OpenKcslMxz(sYM,TM,kcTM);
end;

procedure TFrmCpTMKCSearch.btnKCYeClick(Sender: TObject);
begin
  inherited;
  if cxPage1.ActivePageIndex<>0 then begin
    cxPage1.ActivePageIndex :=0;
    OpenKCYeMx; //显示库存余额明细
  end;
end;

procedure TFrmCpTMKCSearch.btnSeeClick(Sender: TObject);
begin
  inherited;
  ShowTMBar;   //显示条码图片
  OpenTMData;  //显示条码数据明细
end;

procedure TFrmCpTMKCSearch.cxPage1Change(Sender: TObject);
begin
  inherited;
  if cxPage1.ActivePageIndex=0 then begin
    OpenKCYeMx; //显示库存余额明细
  end else begin
    OpenSCMx;    //显示待生产明细
  end;

end;

procedure TFrmCpTMKCSearch.FormShow(Sender: TObject);
begin
  inherited;
  cxPage1.ActivePageIndex :=0;
end;

procedure TFrmCpTMKCSearch.OpenKCYeMx; //显示库存余额明细
var
  TranSQL:string;
begin
  CPTM := Trim(BoxTM.Text);
  if CPTM='' then CPTM:='!@#$条码为空';
  TranSQL:='(流转码='+addYH(CPTM)+' OR 流转码='+addYH(BCCutLeft0(CPTM))+')';
  if cdsKCMx.Active then cdsKCMx.Close;
  cdsKCMx.SQL.Clear;
  cdsKCMx.SQL.Add('SELECT 单据号,流转码,日期,订单号,产品名称,产品规格,花型中文名称,颜色,存放区,入库数量,出库数量,库存结余,箱数,装箱数量,ID ');
  cdsKCMx.SQL.Add('FROM 成品入库单明细结余VIEW ');
  cdsKCMx.SQL.Add('Where '+ TranSQL);
//  cdsKCMx.SQL.Add('  AND 库存结余>0 ');
  cdsKCMx.SQL.Add('ORDER BY 日期,订单号,产品名称,产品规格 ');
  try
    cdsKCMx.Open;
  except
    ShowADOCError();
  end;
end;

procedure TFrmCpTMKCSearch.OpenSCMx;    //显示待生产明细
var
  TranSQL:string;
begin
  CPTM := Trim(BoxTM.Text);
  if CPTM='' then CPTM:='!@#$条码为空';
  TranSQL:='(流转码='+addYH(CPTM)+' OR 流转码='+addYH(BCCutLeft0(CPTM))+')';
  if cdsSCMx.Active then cdsSCMx.Close;
  cdsSCMx.SQL.Clear;
  cdsSCMx.SQL.Add('SELECT 生产传递单号,下单日期,订单号,客户产品编号,产品名称,产品规格,花型中文名称,颜色,数量单位 as 单位,流转码,数量 as 计划数量,裁剪数,入库数量, ');
  cdsSCMx.SQL.Add('  ISNULL(数量,0)-ISNULL(入库数量,0) as 待生产数量,箱规,ID ');
  cdsSCMx.SQL.Add('FROM 生产传递单明细View ');
  cdsSCMx.SQL.Add('Where '+ TranSQL);
  cdsSCMx.SQL.Add('  and ISNULL(数量,0)-ISNULL(入库数量,0)>0 ');
  cdsSCMx.SQL.Add('ORDER BY 生产传递单号,产品名称,产品规格 ');
  try
    cdsSCMx.Open;
  except
    ShowADOCError();
  end;
end;

procedure TFrmCpTMKCSearch.OpenTMCPInfo;  //显示条码产品信息
var
  TranSQL:string;
begin
  CPTM := Trim(BoxTM.Text);
  if CPTM='' then CPTM:='!@#$条码为空';
  
  TranSQL:='(流转码='+addYH(CPTM)+' OR 流转码='+addYH(BCCutLeft0(CPTM))+')';
  if cdsInfo.Active then cdsInfo.Close;
  cdsInfo.SQL.Clear;
  cdsInfo.SQL.Add('SELECT TOP 1 * FROM 产品表 ');
  cdsInfo.SQL.Add('Where '+ TranSQL);
  try
    cdsInfo.Open;
  except
    ShowADOCError();
  end;
end;

procedure TFrmCpTMKCSearch.OpenTMData;  //显示条码数据明细
begin
  OpenTMCPInfo;  //显示条码产品信息
  ShowKCYe; //统计库存余数
  if cxPage1.ActivePageIndex=0 then begin
    OpenKCYeMx; //显示库存余额明细
  end else begin
    OpenSCMx;    //显示待生产明细
  end;

  BoxTM.SelectAll;
  if BoxTM.CanFocus then BoxTM.SetFocus;
end;

end.
