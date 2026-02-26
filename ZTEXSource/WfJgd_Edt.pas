unit WfJgd_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, TypePublic, cxDropDownEdit, cxCalendar, cxDBEdit, Sign_RSFrame;

type
  TFrmWfJgdEdt = class(TFrmBaseDtlEdt)
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1JGDJ: TcxGridDBColumn;
    View1JLDW: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    JGDWBox: TcxDBButtonEdit;
    JHRQBox: TcxDBDateEdit;
    DDHBox: TcxDBButtonEdit;
    lbl4: TLabel;
    wffzrBox: TcxDBComboBox;
    View1ZGYQ: TcxGridDBColumn;
    View1XB: TcxGridDBColumn;
    View1CHEN: TcxGridDBColumn;
    View1QX: TcxGridDBColumn;
    View1XPT: TcxGridDBColumn;
    View1DJYL: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1MLSL: TcxGridDBColumn;
    View1MLJLDW: TcxGridDBColumn;
    View1XM: TcxGridDBColumn;
    View1CK: TcxGridDBColumn;
    View1BZD: TcxGridDBColumn;
    View1CB: TcxGridDBColumn;
    View1BGJ: TcxGridDBColumn;
    View1ZX: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure JGDWBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

procedure OpenWfJgdEdt(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

var
  FrmWfJgdEdt: TFrmWfJgdEdt;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_Tbl, SelClient, Product_New, Sel_DDH;

{$R *.dfm}

procedure OpenWfJgdEdt(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmWfJgdEdt := TFrmWfJgdEdt.Create(Application.MainForm);
  FrmWfJgdEdt.OpenNo := sOpenNO;
  FrmWfJgdEdt.BllState := aBllState;
  FrmWfJgdEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmWfJgdEdt, Application.MainForm);
end;

procedure TFrmWfJgdEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'交货日期',Date);
end;

procedure TFrmWfJgdEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmWfJgdEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '外发加工单'; //主表名,
  DtlTbl :='外发加工单明细' ;  //明细表名
  KeyFld :='加工单号';  //主表主键字段名
end;

procedure TFrmWfJgdEdt.JGDWBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID: String;
Begin
  CID := MySelClient('客户简称',2);
  WriteClientInfo(cdsMain,CID,'加工单位编号;加工单位简称;加工单位');
//  SampleData(cdsMain,'加工单位简称',CID);
end;

procedure TFrmWfJgdEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(TcxComboBoxProperties(View1JLDW.Properties).Items,'F_数量单位','数量单位');
  FreshComboBox(wffzrBox.Properties.Items,'用户表','姓名');
end;

procedure TFrmWfJgdEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True,True);
end;

end.
