unit Sales_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDropDownEdit, cxDBEdit, cxCalendar, TypePublic, cxCurrencyEdit, Sign_RSFrame,
  ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmSalesEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label3: TLabel;
    BoxDDH: TcxDBButtonEdit;
    Label4: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label5: TLabel;
    BoxKHJC: TcxDBButtonEdit;
    Label6: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label7: TLabel;
    BoxYWY: TcxDBComboBox;
    Label8: TLabel;
    Label9: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    Label10: TLabel;
    cxDBComboBox2: TcxDBComboBox;
    Label11: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label12: TLabel;
    BoxJBR: TcxDBComboBox;
    Label13: TLabel;
    BoxWLGS: TcxDBComboBox;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1PRICE: TcxGridDBColumn;
    View1Amount: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    cxDBComboBox5: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxKHJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1PRICEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1AmountPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    TtlSL,TtlAmount:Double;
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务

  end;

var
  FrmSalesEdt: TFrmSalesEdt;

procedure OpenSaleEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH, Product_New, SelClient;

{$R *.dfm}

procedure OpenSaleEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
begin
  FrmSalesEdt := TFrmSalesEdt.Create(Application.MainForm);
  FrmSalesEdt.OpenNo := sOpenNo;
  FrmSalesEdt.LinkTbl := ALinkTbl;
  FrmSalesEdt.BllState := aBllState;
  ShowMdiForm(FrmSalesEdt);
end;

procedure TFrmSalesEdt.AfterReWriteDtlKey;
begin
  inherited;
  SampleData(cdsMain,'总数量',TtlSL);
  SampleData(cdsMain,'总金额',TtlAmount);
end;

procedure TFrmSalesEdt.BeforeReWriteDtlKey;
begin
  inherited;
  TtlSL := 0;
  TtlAmount := 0;
end;

procedure TFrmSalesEdt.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH:=SelDDH(cdsMain);
  if DDH<>'' then begin
    SampleData(cdsMain,'订单号',DDH);
  end;
end;

procedure TFrmSalesEdt.BoxKHJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  MySelClient(cdsMain);
end;

procedure TFrmSalesEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsDtl,'UUID',GetUUID);
  SampleData(cdsDtl,'销售单号',OpenNo);
  SampleData(cdsDtl,'序号',GetNextXHNo(cdsDtl));
end;

procedure TFrmSalesEdt.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'更新时间',Now);
end;

procedure TFrmSalesEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'UUID',GetUUID);
  SampleData(cdsMain,'销售单号',OpenNo);
  SampleData(cdsMain,'日期',Date,True);
  SampleData(cdsMain,'发货日期',Date,True);
  SampleData(cdsMain,'业务员',PuserName);
  SampleData(cdsMain,'经办人',PuserName);
  SampleData(cdsMain,'出库状态','已出库');
  SampleData(cdsMain,'部门名称',Pbmmc);
  SampleData(cdsMain,'业务员名称',PuserName);
  SampleData(cdsMain,'更新时间',Now,True);
end;

procedure TFrmSalesEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '销售单';
  DtlTbl  := '销售单明细';
  KeyFld  := '销售单号';
end;

procedure TFrmSalesEdt.OnReWriteDtlKey;
begin
  inherited;
  TtlSL := TtlSL + GetFF(cdsDtl,'数量');
  TtlAmount := TtlAmount + GetFF(cdsDtl,'含税金额');
end;

procedure TFrmSalesEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(View1SLDW.Properties,'F_数量单位','数量单位');
  FreshComboBox(BoxYWY.Properties.Items,'用户表','姓名');
  FreshComboBox(BoxJBR.Properties.Items,'用户表','姓名');
  FreshComboBox(BoxWLGS.Properties.Items,'F_贷代公司','货代名称');
end;

procedure TFrmSalesEdt.View1AmountPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '含税金额';
  vv:= VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  SampleData(cdsDtl,'含税单价','含税金额','数量',2,'/');
end;

procedure TFrmSalesEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True);
end;

procedure TFrmSalesEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True);
end;

procedure TFrmSalesEdt.View1PRICEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '含税单价';
  vv:= VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  SampleData(cdsDtl,'含税金额','数量','含税单价',2,'*');
end;

procedure TFrmSalesEdt.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '数量';
  vv:= VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv,2);
  SampleData(cdsDtl,'含税金额','数量','含税单价',2,'*');
end;

end.
