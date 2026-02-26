unit Dzdd_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, TypePublic, cxDropDownEdit, cxCalendar, cxDBEdit, cxImage, Sign_RSFrame, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmDzddEdt = class(TFrmBaseDtlEdt)
    StaticText15: TLabel;
    StaticText16: TLabel;
    StaticText17: TLabel;
    StaticText18: TLabel;
    StaticText19: TLabel;
    StaticText20: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    XDRBox: TcxDBComboBox;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    View1CPMC: TcxGridDBColumn;
    View1CJCC: TcxGridDBColumn;
    View1CPCC: TcxGridDBColumn;
    View1QTY: TcxGridDBColumn;
    View1UNIT: TcxGridDBColumn;
    View1ZGYQ: TcxGridDBColumn;
    View1BZYQ: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Label2: TLabel;
    Label3: TLabel;
    GSTTBox: TcxDBComboBox;
    cxDBDateEdit1: TcxDBDateEdit;
    View1HX: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    cxDBImage1: TcxDBImage;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
  end;

var
  FrmDzddEdt: TFrmDzddEdt;

Procedure OpenDzdd(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);

implementation

uses
  Sv_Data, MyPublic, DsetOpr, Values, Product_New;

{$R *.dfm}

Procedure OpenDzdd(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);
Begin
  FrmDzddEdt := TFrmDzddEdt.Create(Application);
  With FrmDzddEdt Do Begin
    OpenNo := aOpenNO; //初始打开的入库单号
    BllState := aBllState; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmDzddEdt);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

procedure TFrmDzddEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'日期',Date);
  DsetOpr.SampleData(cdsMain,'下单日期',Date);
  DsetOpr.SampleData(cdsMain,'公司抬头',GetDefaGsInfo('简称'));
end;

procedure TFrmDzddEdt.FormCreate(Sender: TObject);
begin
  MainTbl:='定制订单';  //主表名
  DtlTbl:='定制订单明细';  //明细表名
  KeyFld:='定制订单号';  //主表主键字段名
  inherited;

end;

procedure TFrmDzddEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(TcxComboBoxProperties(XDRBox.Properties).Items,'用户表','姓名');
  if View1.GetItemIndex('数量单位')<>-1 then begin
    View1.GetColumnByFieldName('数量单位').PropertiesClass := TcxComboBoxProperties;
    FreshComboBox(TcxComboBoxProperties(View1.GetColumnByFieldName('数量单位').Properties).Items,'F_数量单位','数量单位');
  end;
  
end;


function TFrmDzddEdt.GetNewKeyNo(OthTbl: string): string;
var
  sPY,sNo:string;
begin
  sPY := FormatDateTime('yy',Date);
  OthTbl := MainTbl;
//  ShowMessage(Format('%s=%s=%s',[OthTbl,KeyFld,sPY]));
  sNo := GetNextMaxNo(MainTbl,KeyFld,sPY,4);
  Result := sNo;
end;

procedure TFrmDzddEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  if View1.GetColumnByFieldName('裁剪尺寸')<>nil then
    View1.GetColumnByFieldName('裁剪尺寸').Caption:='面料要求';
end;

procedure TFrmDzddEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True,False);
end;

end.
