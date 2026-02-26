unit CGJGHTWt_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, CGJGHT_Edt, cxGraphics, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxButtonEdit, cxDropDownEdit,
  cxCurrencyEdit, cxImage, RM_dset, RM_dbset, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, StdActns, ActnList, ADODB, ExtCtrls, StdCtrls,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxMemo, cxDBEdit, cxCalendar,
  Buttons, cxMaskEdit, cxContainer, cxLabel, AutoPnl, TypePublic, Grids, DBGrids, Sign_RSFrame;

type
  TFrmCGJGHTWtEdt = class(TFrmCGJGHTEdt)
    Level2: TcxGridLevel;
    cdsFLMX: TADOQuery;
    dsFLMX: TDataSource;
    View2: TcxGridDBTableView;
    View2XH: TcxGridDBColumn;
    View2DSEP: TcxGridDBColumn;
    View2CPBH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2YFS: TcxGridDBColumn;
    View2SLDW: TcxGridDBColumn;
    View2SFS1: TcxGridDBColumn;
    View2SFS2: TcxGridDBColumn;
    View2SFHJ: TcxGridDBColumn;
    View2FLR: TcxGridDBColumn;
    View2MEMO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure View2CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View2CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormShow(Sender: TObject);
    procedure View2SFS1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View2SFS2PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
  end;

var
  FrmCGJGHTWtEdt: TFrmCGJGHTWtEdt;

procedure OpenCGJGHTWtEdt(HTCate:string;sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       sExTaskID:string='';vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);

implementation

uses
  Sv_Data, MyPublic, Values, Product_New;

{$R *.dfm}

procedure OpenCGJGHTWtEdt(HTCate:string;sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       sExTaskID:string='';vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
begin
  FrmCGJGHTWtEdt := TFrmCGJGHTWtEdt.Create(Application.MainForm);
  FrmCGJGHTWtEdt.DefHTCate := HTCate;
  FrmCGJGHTWtEdt.BllName := GetBllNameByHtCate(HTCate);  //根据合同类型返回单据名称  --采购加工合同
  FrmCGJGHTWtEdt.OpenNo := sOpenNO;
  FrmCGJGHTWtEdt.BllState := aBllState;
  FrmCGJGHTWtEdt.LinkTbl := ALinkTbl;
  FrmCGJGHTWtEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmCGJGHTWtEdt, Application.MainForm);
end;

procedure TFrmCGJGHTWtEdt.FormCreate(Sender: TObject);
begin
  inherited;
  SetLength(AdvDataSet,1);
  AdvDataSet[0] := cdsFLMX;
  cxGrid1.ActiveLevel := Level1;
end;

procedure TFrmCGJGHTWtEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(TcxComboBoxProperties(View2SLDW.Properties).Items,'F_数量单位','数量单位');
  FreshComboBox(TcxComboBoxProperties(View2FLR.Properties).Items,'用户表','姓名');
end;

procedure TFrmCGJGHTWtEdt.OpenData(sOpenNo: string);
begin
  inherited;
  if cdsFLMX.RecordCount=0 then cdsFLMX.Append;
  
end;

procedure TFrmCGJGHTWtEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.CreateDefaultFooter();
  View2.CreateDefaultFooter();
  Modi:=False;
end;

procedure TFrmCGJGHTWtEdt.View2CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsFLMX,True,False);
end;

procedure TFrmCGJGHTWtEdt.View2CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsFLMX,True,False);
end;

procedure TFrmCGJGHTWtEdt.View2SFS1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '实发数1';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsFLMX,Fld,vv);
  SampleData(cdsFLMX,'实发合计','实发数1','实发数2',2,'+');
end;

procedure TFrmCGJGHTWtEdt.View2SFS2PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '实发数2';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsFLMX,Fld,vv);
  SampleData(cdsFLMX,'实发合计','实发数1','实发数2',2,'+');
end;

end.
