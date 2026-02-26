unit Kcsl_Mxz;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomPopupMenu, cxGridPopupMenu,
  ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxTextEdit, cxButtonEdit, cxContainer, cxMaskEdit, cxDropDownEdit, StdCtrls,
  Buttons, AutoPnl, Printers, TypePublic;

type
  TFrmKcslMxz = class(TFrmBase)
    pnlTop: TAutoPanel;
    Label1: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label3: TLabel;
    pnlTop2: TAutoPanel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    exitBtn: TBitBtn;
    BoxMon: TcxComboBox;
    BoxCPBH: TcxButtonEdit;
    BoxCPMC: TcxTextEdit;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    BOXCPGG: TcxTextEdit;
    View1LX: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DJH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GC: TcxGridDBColumn;
    View1BM: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1PS: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1FX: TcxGridDBColumn;
    View1CP: TcxGridDBColumn;
    procedure PrintBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxMonPropertiesCloseUp(Sender: TObject);
    procedure BoxCPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormShow(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
  private
    { Private declarations }
    procedure initYeaMon;
    procedure OpenData;
    procedure SetCPBH;  //更新产品编号的信息
  public
    { Public declarations }
    YeaMon:string;
    CPBH:string;
    CPLX:TkcCPLX;
  end;

var
  FrmKcslMxz: TFrmKcslMxz;

procedure OpenKcslMxz(sYeaMon,sCPBH:string;vCPLX:TkcCPLX);

implementation

uses
  Sv_Data, MyPublic, Values, PrintGrid, Product_New, RKD_Edit, CKDEdt_Frm, BCPRkdEdt, BCPCkdEdt,CPRkdEdt,CPCkdEdt;

{$R *.dfm}

{ TFrmKcslMxz }

procedure OpenKcslMxz(sYeaMon,sCPBH:string;vCPLX:TkcCPLX);
begin
  FrmKcslMxz := TFrmKcslMxz.Create(Application.MainForm);
  FrmKcslMxz.YeaMon := sYeaMon;
  FrmKcslMxz.CPBH := sCPBH;
  FrmKcslMxz.CPLX := vCPLX;
  ShowMdiForm(FrmKcslMxz,nil,False);
end;

procedure TFrmKcslMxz.BoxCPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  BoxCPBH.Text := SelProduct();
  CPBH := BoxCPBH.Text;
  SetCPBH;   //更新产品编号的信息
end;

procedure TFrmKcslMxz.BoxCPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CPBH := VarToStr(DisplayValue);
  SetCPBH;   //更新产品编号的信息
end;

procedure TFrmKcslMxz.BoxMonPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  YeaMon := BoxMon.Text;
end;

procedure TFrmKcslMxz.exitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmKcslMxz.FormShow(Sender: TObject);
begin
  inherited;
  SetCPBH;   //更新产品编号的信息
end;

procedure TFrmKcslMxz.initYeaMon;
var
  Idx:Integer;
  sd:TDateTime;
  sYea:string;
begin
  BoxMon.Properties.Items.Clear;
  for Idx := -24 to 24 do begin
    sd := GoMonth(Date,Idx);
    sYea := FormatDateTime('yyyymm',sd);
    BoxMon.Properties.Items.Add(sYea);
  end;
  sYea := FormatDateTime('yyyymm',Date);
  BoxMon.Text := sYea;
end;

procedure TFrmKcslMxz.OpenData;
begin
  if cdsMain.Active then cdsMain.Close;
  case CPLX of
    kcML:  cdsMain.SQL.Text := '[dbo].[库存数量明细帐-面料] '+AddYH(YeaMon)+','+addYH(CPBH);
    kcFL:  cdsMain.SQL.Text := '[dbo].[库存数量明细帐-辅料] '+AddYH(YeaMon)+','+addYH(CPBH);
    kcBCP: cdsMain.SQL.Text := '[dbo].[库存数量明细帐-半成品] '+AddYH(YeaMon)+','+addYH(CPBH);
    kcCP:  cdsMain.SQL.Text := '[dbo].[库存数量明细帐-成品] '+AddYH(YeaMon)+','+addYH(CPBH);
    kcTM:  cdsMain.SQL.Text := '[dbo].[库存数量明细帐-成品条码] '+AddYH(YeaMon)+','''','+addYH(CPBH);
  end;
  try
    cdsMain.Open;
  except
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError();
  end;  
end;

procedure TFrmKcslMxz.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  initYeaMon;
  BoxMon.Text := YeaMon;
  BoxCPBH.Text := CPBH;
  BoxCPMC.Text := GetFldValue('产品表','中文名称','产品编号='+addYH(CPBH));
  BoxCPGG.Text := GetFldValue('产品表','产品规格','产品编号='+addYH(CPBH));
  OpenData;
end;

procedure TFrmKcslMxz.PrintBtnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,'库存明细帐','',poLandscape);
end;

procedure TFrmKcslMxz.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmKcslMxz.SetCPBH;   //更新产品编号的信息
begin
  if CPBH='' then Exit;
  BoxCPMC.Text := GetFldValue('产品表','产品名称','产品编号='+addYH(CPBH));
  BOXCPGG.Text := GetFldValue('产品表','产品规格','产品编号='+addYH(CPBH));
end;

procedure TFrmKcslMxz.View1DblClick(Sender: TObject);
var
  LX,sNO:string;
begin
  inherited;
  LX := GetSS(cdsMain,'类型');
  sNO := GetSS(cdsMain,'单据号');
  case CPLX of
    kcML,kcFL:
      begin
        if SameText('入库',LX)=True then begin
           OpenRkd(sNO,nil,btReadOnly);
        end else
        if SameText('出库',LX)=True then begin
           OpenCKDEdt(sNO,nil,btReadOnly);
        end;
      end;
    kcBCP:
      begin
        if SameText('入库',LX)=True then begin
           OpenBCPRkdEdt(sNO,nil,btReadOnly);
        end else
        if SameText('出库',LX)=True then begin
           OpenBCPCkdEdt(sNO,nil,btReadOnly);
        end;
      end;
    kcCP,kcTM:
      begin
        if SameText('入库',LX)=True then begin
           OpenCPRkdEdt(sNO,nil,btReadOnly);
        end else
        if SameText('出库',LX)=True then begin
           OpenCPCkdEdt(sNO,nil,btReadOnly);
        end;
      end;
  end;
end;

end.
