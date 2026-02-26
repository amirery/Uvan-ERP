unit QtYfRecEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxCurrencyEdit, cxDBEdit,
  cxDropDownEdit, cxCalendar, cxGraphics, TypePublic, ActnList, StdActns,
  Sign_RSFrame;

type
  TFrmQtyfRecEdt = class(TFrmBaseEdt)
    AutoPanel3: TAutoPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl6: TLabel;
    lbl8: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBButtonEdit2: TcxDBButtonEdit;
    PSBox: TcxDBCurrencyEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    BoxFYMC: TcxDBComboBox;
    Label2: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label3: TLabel;
    SLBox: TcxDBCurrencyEdit;
    Label4: TLabel;
    DJBox: TcxDBCurrencyEdit;
    Label5: TLabel;
    JEBox: TcxDBCurrencyEdit;
    procedure FormCreate(Sender: TObject);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SLBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DJBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmQtyfRecEdt: TFrmQtyfRecEdt;

procedure OpenFrmQtyfRecEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);


implementation

{$R *.dfm}

uses Sv_Data, MyPublic, SelClient, Set_Color, Sel_Tbl, Sel_DDH;

procedure OpenFrmQtyfRecEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmQtyfRecEdt := TFrmQtyfRecEdt.Create(Application.MainForm);
  FrmQtyfRecEdt.OpenNo := sOpenNO;
  FrmQtyfRecEdt.BllState := aBllState;
  FrmQtyfRecEdt.LinkTbl := ALinkTbl;
  FrmQtyfRecEdt.ShowModal;
  FrmQtyfRecEdt.Free;
end;


procedure TFrmQtyfRecEdt.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  JC:String;
begin
  inherited;
  JC := MySelClient('客户简称',2);
  if JC='' then Exit;
  SampleData(cdsMain,'结算单位',JC);
end;

procedure TFrmQtyfRecEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:String;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmQtyfRecEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:String;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then Exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在,请检查或重新输入!';
    Error := True;
    Exit;
  end;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmQtyfRecEdt.DJBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '单价';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  SampleData(cdsMain,'费用金额','数量','单价',2);
end;

procedure TFrmQtyfRecEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='其他应付记录';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='单据编号';  //主表主键字段名
end;

procedure TFrmQtyfRecEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  if BllState in [btReadOnly] then SetColor(Self,False);
end;

procedure TFrmQtyfRecEdt.SLBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '数量';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  SampleData(cdsMain,'费用金额','数量','单价',2);
end;

end.
