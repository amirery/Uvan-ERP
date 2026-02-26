unit FPKPEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxCurrencyEdit, cxDBEdit,
  cxDropDownEdit, cxCalendar, TypePublic, cxCheckBox, Sign_RSFrame;

type
  TFrmFPKPEdt = class(TFrmBaseEdt)
    AutoPanel3: TAutoPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBButtonEdit1: TcxDBButtonEdit;
    cxDBButtonEdit2: TcxDBButtonEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    Label2: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    Label11: TLabel;
    DDHBox: TcxDBButtonEdit;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxDBButtonEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFPKPEdt: TFrmFPKPEdt;

  procedure OpenFPKPEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);


implementation

{$R *.dfm}

uses Sv_Data, MyPublic, SelClient, Set_Color, Sel_Tbl, Sel_DDH;

procedure OpenFPKPEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmFPKPEdt := TFrmFPKPEdt.Create(Application.MainForm);
  FrmFPKPEdt.OpenNo := sOpenNO;
  FrmFPKPEdt.BllState := aBllState;
  FrmFPKPEdt.LinkTbl := ALinkTbl;
  FrmFPKPEdt.ShowModal;
  FrmFPKPEdt.Free;
end;


procedure TFrmFPKPEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'开票日期',Date);
end;

procedure TFrmFPKPEdt.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  JC:String;
begin
  inherited;
  JC := MySelClient('客户简称',2);
  if JC='' then Exit;
  SampleData(cdsMain,'开票单位',JC);
  SampleData(cdsMain,'结算单位',JC);
end;

procedure TFrmFPKPEdt.cxDBButtonEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC:String;
begin
  inherited;
  JC := VarToStrDef(DisplayValue,'');
  SampleData(cdsMain,'开票单位',JC);
  SampleData(cdsMain,'结算单位',JC);
end;

procedure TFrmFPKPEdt.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  JC:String;
begin
  inherited;
  JC := MySelClient('客户简称',2);
  if JC='' then Exit;
  SampleData(cdsMain,'结算单位',JC);
end;

procedure TFrmFPKPEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmFPKPEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='开票记录';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='单据编号';  //主表主键字段名
end;

procedure TFrmFPKPEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  if (BllState in [btReadOnly]) then SetColor(Self,False);
end;

end.
