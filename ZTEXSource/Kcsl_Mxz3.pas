unit Kcsl_Mxz3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomPopupMenu, cxGridPopupMenu,
  ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxTextEdit, cxButtonEdit, cxContainer, cxMaskEdit, cxDropDownEdit, StdCtrls,
  Buttons, AutoPnl, Printers, cxCalendar;

type
  TFrmKcslMxz3 = class(TFrmBase)
    pnlTop: TAutoPanel;
    pnlTop2: TAutoPanel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    exitBtn: TBitBtn;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1RQ: TcxGridDBColumn;
    View1DJH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    View1PS: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1FX: TcxGridDBColumn;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    BoxCPBH: TcxButtonEdit;
    BoxCPMC: TcxTextEdit;
    DDHBox: TcxTextEdit;
    BoxCPLX: TcxComboBox;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    BoxGCJC: TcxButtonEdit;
    CPGGBox: TcxTextEdit;
    BoxMF: TcxTextEdit;
    Label10: TLabel;
    boxMemo: TcxTextEdit;
    Label11: TLabel;
    BoxColor: TcxTextEdit;
    View1SCDDH: TcxGridDBColumn;
    procedure PrintBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxCPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormShow(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
  private
    { Private declarations }
    procedure OpenData;
    procedure SetCPBH;  //更新产品编号的信息
  public
    { Public declarations }
    CPBH:string;
  end;

var
  FrmKcslMxz3: TFrmKcslMxz3;

procedure OpenKcslMxz3(sCPBH:string;pForm:TForm);

implementation

uses
  Sv_Data, MyPublic, Values, PrintGrid, Product_New, RKD_Edit, CKDEdt_Frm, TypePublic, KCCX3_frm;

{$R *.dfm}

{ TFrmKcslMxz }

procedure OpenKcslMxz3(sCPBH:string;pForm:TForm);
var
  vForm:TFrmKccx3;
begin
  vForm:=pForm as TFrmKccx3;
  FrmKcslMxz3 := TFrmKcslMxz3.Create(Application.MainForm);
  FrmKcslMxz3.CPBH := sCPBH;
  FrmKcslMxz3.cxDateEdit1.Date := vForm.cxDateEdit1.Date;
  FrmKcslMxz3.cxDateEdit2.Date := vForm.cxDateEdit2.Date;
  FrmKcslMxz3.BoxCPLX.Text := vForm.BoxCPLX.Text;
  FrmKcslMxz3.DDHBox.Text := vForm.DDHBox.Text;
  FrmKcslMxz3.BoxCPBH.Text := sCPBH;
//  FrmKcslMxz3.BoxCPMC.Text := GetSS(vForm.cdsMain,'产品中文名称');
//  FrmKcslMxz3.CPGGBox.Text := GetSS(vForm.cdsMain,'产品规格');
//  FrmKcslMxz3.BoxMF.Text := GetSS(vForm.cdsMain,'门幅');
  FrmKcslMxz3.BoxGCJC.Text := vForm.BoxGCJC.Text;
  FrmKcslMxz3.BoxColor.Text := vForm.BoxColor.Text;
  FrmKcslMxz3.boxMemo.Text := vForm.boxMemo.Text;

  ShowMdiForm(FrmKcslMxz3,nil,False);
end;

procedure TFrmKcslMxz3.BoxCPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  BoxCPBH.Text := SelProduct();
  CPBH := BoxCPBH.Text;
  SetCPBH;   //更新产品编号的信息
end;

procedure TFrmKcslMxz3.BoxCPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CPBH := VarToStr(DisplayValue);
  SetCPBH;   //更新产品编号的信息
end;

procedure TFrmKcslMxz3.exitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmKcslMxz3.FormShow(Sender: TObject);
begin
  inherited;
  SetCPBH;   //更新产品编号的信息
end;

procedure TFrmKcslMxz3.OpenData;
var
  Day1,Day2,sCPLX,sDDH,sCPBH,sCPMC,sCPGG,sMF,sGCJC,sCOLOR,sMemo:string;
  sInfo:string;
begin
  Day1  := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  Day2  := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sCPLX := Trim(BoxCPLX.Text);
  sDDH  :=  Trim(DDHBox.Text);
  sCPBH :=  Trim(BoxCPBH.Text);
  sCPMC :=  Trim(BoxCPMC.Text);
  sCPGG :=  Trim(CPGGBox.Text);
  sMF   :=  Trim(BoxMF.Text);
  sGCJC :=  Trim(BoxGCJC.Text);
  sMemo :=  Trim(BoxMemo.Text);
  sCOLOR:=  Trim(BoxColor.Text);

  AddPrnTask('库存MX开始日期',Day1);
  AddPrnTask('库存MX终止日期',Day2);
  AddPrnTask('库存MX产品类型',sCPLX);
  AddPrnTask('库存MX订单号',sDDH);
  AddPrnTask('库存MX产品编号',sCPBH);
  AddPrnTask('库存MX产品名称',sCPMC);
  AddPrnTask('库存MX产品规格',sCPGG);
  AddPrnTask('库存MX门幅',sMF);
  AddPrnTask('库存MX工厂简称',sGCJC);
  AddPrnTask('库存MX备注内容',sMemo);
  AddPrnTask('库存MX产品颜色',sCOLOR);

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text := 'dbo.库存查询明细帐3 ' ;
  try
    cdsMain.Open;
  except
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmKcslMxz3.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  BoxCPBH.Text := CPBH;
  OpenData;
  View1.LoadGridSet();
end;

procedure TFrmKcslMxz3.PrintBtnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,'库存明细帐','',poLandscape);
end;

procedure TFrmKcslMxz3.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmKcslMxz3.SetCPBH;   //更新产品编号的信息
begin
  if CPBH='' then Exit;
//  BoxCPMC.Text := GetFldValue('产品表','产品名称','产品编号='+addYH(CPBH));
//  CPGGBox.Text := GetFldValue('产品表','产品规格','产品编号='+addYH(CPBH));
end;

procedure TFrmKcslMxz3.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmKcslMxz3.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmKcslMxz3.View1DblClick(Sender: TObject);
var
  LX,sNO:string;
begin
  inherited;
  LX := GetSS(cdsMain,'类型');
  sNO := GetSS(cdsMain,'单据号');
  if SameText('入库',LX)=True then begin
     OpenRkd(sNO,nil,btReadOnly);
  end else
  if SameText('出库',LX)=True then begin
     OpenCKDEdt(sNO,nil,btReadOnly);
  end;
end;

end.
