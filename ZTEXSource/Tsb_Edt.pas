unit Tsb_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxCurrencyEdit, cxDBEdit,
  cxDropDownEdit, cxCalendar, cxGroupBox, cxMemo, TypePublic, Sign_RSFrame;

type
  TFrmTsbEdt = class(TFrmBaseEdt)
    PnlMain: TAutoPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxGroupBox1: TcxGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    cdsFP: TADOQuery;
    dsFP: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure NoBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
  end;

var
  FrmTsbEdt: TFrmTsbEdt;

procedure OpenTSBEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);


implementation

uses Sv_Data, MyPublic, Values, Sel_Tbl, DsetOpr;

{$R *.dfm}

procedure OpenTSBEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmTsbEdt := TFrmTsbEdt.Create(Application.MainForm);
  FrmTsbEdt.OpenNo := sOpenNO;
  FrmTsbEdt.BllState := aBllState;
  FrmTsbEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmTsbEdt, Application.MainForm);
end;


procedure TFrmTsbEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'登记日期',Date);
  DsetOpr.SampleData(cdsMain,'制单员',PuserName);
  DsetOpr.SampleData(cdsMain,'退税比例',16);
end;

procedure TFrmTsbEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='退税表';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='发票号';  //主表主键字段名
end;

function TFrmTsbEdt.GetNewKeyNo(OthTbl:string=''):string;
begin
  Result := '';
end;

procedure TFrmTsbEdt.NoBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  FPH:string;
begin
  inherited;
  DSQL.Clear;
  DSQL.Add('Select XYZ.发票号,XYZ.客户订单号,XYZ.客户简称,XYZ.发票日期,XYZ.部门名称,XYZ.业务员名称,ISNULL(TSB.发票号,''×'') as 登记状态 ');
  DSQL.Add('  From 信用证条款 XYZ ');
  DSQL.Add('  Left Join 退税表 TSB On XYZ.发票号=TSB.发票号 ');
  FPH := SelTbl('信用证条款','发票号','','发票日期',DSQL.Text,False,True);
  if FPH='' then Exit;
  OpenNo := FPH;
  OpenData(OPenNo);

end;

procedure TFrmTsbEdt.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FPH:String;
begin
//  inherited;
  FPH := VarToStrDef(DisplayValue,'');
  if FldValueExist('信用证条款','发票号',FPH)=False then begin
    ErrorText := '单证数据中没有发现发票号"'+FPH+'"的数据,请先登记单证数据';
    Error := True;
    Exit;
  end;
  OpenData(FPH);
end;

procedure TFrmTsbEdt.OpenData(sOpenNo: string);
begin
  inherited;
  ReplaceSQLSet(cdsFP,'发票号='+addYH(OpenNo));
  cdsFP.Open;
  Modi := False;
end;

end.
