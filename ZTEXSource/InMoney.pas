unit InMoney;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics, cxMemo,
  cxDBEdit, cxCurrencyEdit, cxDropDownEdit, cxCalendar, TypePublic, Sign_RSFrame;

type
  TFrmInMoney = class(TFrmBaseEdt)
    PnlMain: TAutoPanel;
    Label2: TLabel;
    SKRQBox: TcxDBDateEdit;
    Label3: TLabel;
    YSDDHBox: TcxDBTextEdit;
    Label4: TLabel;
    PZHBox: TcxDBTextEdit;
    Label5: TLabel;
    FphBox: TcxDBButtonEdit;
    Label6: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label7: TLabel;
    KHJCBox: TcxDBButtonEdit;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    SKLXBox: TcxDBComboBox;
    KXXMBox: TcxDBComboBox;
    Label8: TLabel;
    WBBBBox: TcxDBComboBox;
    Label12: TLabel;
    MJJEBox: TcxDBCurrencyEdit;
    Label13: TLabel;
    MJHLBox: TcxDBCurrencyEdit;
    Label14: TLabel;
    RMBJEBox: TcxDBCurrencyEdit;
    Label24: TLabel;
    KHJEBox: TcxDBCurrencyEdit;
    Label25: TLabel;
    SKYHBox: TcxDBComboBox;
    Label30: TLabel;
    TSSMBox: TcxDBTextEdit;
    Label15: TLabel;
    SKBZBox: TcxDBMemo;
    YWYBox: TcxDBComboBox;
    Label16: TLabel;
    SKRBox: TcxDBComboBox;
    Label17: TLabel;
    JHRQBox: TcxDBDateEdit;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure KHJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure KHJCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FphBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure WBBBBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure WBBBBoxPropertiesCloseUp(Sender: TObject);
    procedure MJJEBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure MJHLBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    procedure ValidKHJC(KhJC:string);
    procedure ValidDDH(DDH:string);
    procedure ValidFPH(FPH:string);
    procedure FreshWBSymbol(BB:string='');  //刷新外币符号
    procedure SaveToSKRec;  //将当前数据保存到收款记录表中
  public
    { Public declarations }
    procedure OnAfterSaveData;  override;  //保存后执行的代码
  end;

var
  FrmInMoney: TFrmInMoney;

Procedure OpenInMoney(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);

implementation

uses MyPublic, Sv_Data, Values, Sel_Tbl, SelClient, Get_Cond, uOpenBill, Sel_DDH;

{$R *.dfm}

Procedure OpenInMoney(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);
begin
  FrmInMoney := TFrmInMoney.Create(Application);
  with FrmInMoney do begin
    OpenNo := aOpenNO;
    BllState := aBllState;
    LinkTbl := aLinkTbl;
    if MdiChild then begin
      ShowMdiForm(FrmInMoney);
    end
    else begin
      ShowModal;
      Free;
    end;
  end;
end;

procedure TFrmInMoney.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshWBSymbol();
end;

procedure TFrmInMoney.cdsMainNewRecord(DataSet: TDataSet);
begin
  SampleData(cdsMain,'录入员',PuserName);
  inherited;
end;

procedure TFrmInMoney.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
  ValidDDH(DDH);
end;

procedure TFrmInMoney.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH := VarToStrDef(DisplayValue,'');
  if DDH='' then Exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '您输入的订单号不存在';
    Error := True;
    Exit;
  end;
  ValidDDH(DDH);
end;

procedure TFrmInMoney.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='结汇记录';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='收款编号';  //主表主键字段名
end;

procedure TFrmInMoney.FphBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  OpenIvc,DDH: String;
Begin
  OpenIvc := Trim(SelBillDlg); //打开的单证号
  If OpenIVC = '' Then Exit;
  SampleData(cdsMain,'外销发票号',OpenIvc);
  DDH := GetSS(cdsMain,'订单号');
  if DDH='' then begin
    ValidFPH(OpenIvc);
  end;
end;

procedure TFrmInMoney.FreshWBSymbol(BB: string);
var
  Symbol:String;
begin
  if BB='' then BB:= GetSS(cdsMain,'外币币别');
  if BB='' then BB:='USD';
  Symbol := GetWBSymbol(BB);
  MJJEBox.Properties.DisplayFormat := Symbol+'0.00';
end;

procedure TFrmInMoney.KHJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhJc:String;
begin
  inherited;
  KhJc := MySelClient('客户简称');
  if KhJc='' then Exit;
  SampleData(cdsMain,'客户简称',KhJc);
  ValidKHJC(KhJc);
end;

procedure TFrmInMoney.KHJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhJc:String;
begin
  inherited;
  KhJc := VarToStr(DisplayValue);
  if KhJc='' then Exit;
  if FldValueExist('客户表','客户简称',KhJc)=False then begin
    ErrorText := '您输入的客户不存在';
    Error := True;
    Exit;
  end;
  ValidKHJC(KhJC);
end;

procedure TFrmInMoney.MJHLBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:String;
begin
  inherited;
  Fld := '美金汇率';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  SampleData(cdsMain,'人民币金额','美金金额','美金汇率',2,'*');
end;

procedure TFrmInMoney.MJJEBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:String;
begin
  inherited;
  Fld := '美金金额';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);
  SampleData(cdsMain,'人民币金额','美金金额','美金汇率',2,'*');
end;

procedure TFrmInMoney.OnAfterSaveData;
begin
  inherited;
  SaveToSKRec;  //将当前数据保存到收款记录表中
end;

procedure TFrmInMoney.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(YWYBox.Properties.Items,'用户表','姓名');
  FreshComboBox(KXXMBox.Properties.Items, 'F_款项项目', '款项项目');
  FreshComboBox(SKYHBox.Properties.Items, 'F_开户银行', '银行简称');
  FreshComboBox(SKLXBox.Properties.Items, 'F_收款类型', '收款类型');
  FreshComboBox(WBBBBox.Properties.Items, 'F_外币汇率表', '简写');
  FreshComboBox(SKRBox.Properties.Items, 'F_收付款抬头','账户简称');
end;

procedure TFrmInMoney.ValidDDH(DDH: string);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select 客户编号,客户简称,客户名称,业务员名称,外币币别 From 外销合同');
    Qry.SQL.Add('Where 合同号='+AddYH(DDH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsMain,'客户编号',Qry,'客户编号');
      SampleData(cdsMain,'客户简称',Qry,'客户简称');
      SampleData(cdsMain,'客户名称',Qry,'客户名称');
      SampleData(cdsMain,'业务员名称',Qry,'业务员名称');
      SampleData(cdsMain,'外币币别',Qry,'外币币别');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmInMoney.ValidFPH(FPH: string);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select 客户编号,客户简称,客户名称,业务员名称,币制 From 信用证条款 ');
    Qry.SQL.Add('Where 发票号='+AddYH(FPH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsMain,'客户编号',Qry,'客户编号');
      SampleData(cdsMain,'客户简称',Qry,'客户简称');
      SampleData(cdsMain,'客户名称',Qry,'客户名称');
      SampleData(cdsMain,'业务员名称',Qry,'业务员名称');
      SampleData(cdsMain,'外币币别',Qry,'币制');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmInMoney.ValidKHJC(KhJC: string);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 客户表');
    Qry.SQL.Add('Where 客户简称='+AddYH(KhJC));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,cdsMain);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmInMoney.WBBBBoxPropertiesCloseUp(Sender: TObject);
var
  BB:String;
begin
  inherited;
  BB := WBBBBox.Text;
  FreshWBSymbol(BB);
end;

procedure TFrmInMoney.WBBBBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BB,Symbol:String;
begin
  inherited;
  BB:=VarToStrDef(DisplayValue,'USD');
  FreshWBSymbol(BB);  //刷新外币符号
end;

procedure TFrmInMoney.SaveToSKRec; //将当前数据保存到收款记录表中
var
  Qry,Qry2:TADOQuery;
  JHBH,SKBH,NewSKBH,DDH:string;
begin
  If GetFF(cdsMain,'人民币金额')=0 then Exit;  //人民币金额为0,不转入收款记录
  JHBH := OpenNo;
  Qry:=TAdoQuery.Create(nil);
  Qry2:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry2.Connection:=SvData.Adoc;
    Qry.SQL.add('Select * From 收款记录 ');
    Qry.SQL.add('Where 结汇编号=' + addYH(JHBH));

    Qry.Open;
    if Qry.RecordCount=0 then begin
      NewSKBH := GetNewKeyNo('收款记录');
      Qry.Append;
      SampleData(Qry,'收款编号',NewSKBH);
      SampleData(Qry,'部门编号',PBmBh);
      SampleData(Qry,'部门名称',PBmmc);
      SampleData(Qry,'业务员编号',PUserId);
      SampleData(Qry,'业务员名称',PUserName);
      SampleData(Qry,'使用人员',PUseMans);
    end;
    SampleData(Qry,'日期',cdsMain,'结汇日期');
    SampleData(Qry,'结汇编号',OpenNo);
    SampleData(Qry,'账目类别','银行');
    SampleData(Qry,'摘要', GetSS(cdsMain,'客户简称') + ' 回收客户资金 订单号:'+GetSS(cdsMain,'订单号'));
    SampleData(Qry,'收款方式','电汇');
    SampleData(Qry,'收款币别',cdsMain,'RMB');
    SampleData(Qry,'收款金额',cdsMain,'人民币金额');
    SampleData(Qry,'付款人',cdsMain,'客户简称');
    SampleData(Qry,'结算单位',cdsMain,'客户简称');
    SampleData(Qry,'收款人',cdsMain,'收款人');
    SampleData(Qry,'收款银行',cdsMain,'收款银行');
    SampleData(Qry,'凭证号',cdsMain,'凭证号');
    SampleData(Qry,'款项类别',cdsMain,'结汇');
    SampleData(Qry,'锁定',True);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;

    SKBH := GetSS(Qry,'收款编号');
    Qry2.SQL.Add('Select * From 收款订单明细');
    Qry2.SQL.Add('Where 收款编号='+AddYH(SKBH));
    Qry2.Open;
    DDH := GetSS(cdsMain,'订单号');
    if Qry2.Locate('订单号',DDH,[])=False then begin
      Qry2.Append;
      SampleData(Qry2,'收款编号',SKBH);
      SampleData(Qry2,'序号','0001');
    end;
    SampleData(Qry2,'订单号',DDH);
    SampleData(Qry2,'金额',cdsMain,'人民币金额');
    SampleData(Qry2,'摘要','结汇,单据号:'+OpenNO);
    if Qry2.State in [dsInsert,dsEdit] then Qry2.Post;
  Finally
    Qry.Free;
    Qry2.Free;
  End;

end;


end.
