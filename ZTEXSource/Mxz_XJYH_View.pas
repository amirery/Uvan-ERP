unit Mxz_XJYH_View;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxMaskEdit, cxDropDownEdit, Buttons, StdCtrls, AutoPnl,
  QCYEB_Mng, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, TypePublic;

type
  TFrmMxzView = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlHdr: TAutoPanel;
    Bevel1: TBevel;
    LblGsYH: TLabel;
    Label2: TLabel;
    SeeBtn: TSpeedButton;
    BtnPrint: TSpeedButton;
    ExitBtn: TSpeedButton;
    BoxBank: TcxComboBox;
    BoxYea: TcxComboBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxMenu1: TcxGridPopupMenu;
    OpenTimer: TTimer;
    Label1: TLabel;
    BoxMon: TcxComboBox;
    View1RQ: TcxGridDBColumn;
    View1PZH: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    View1SR: TcxGridDBColumn;
    View1ZC: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1ZM: TcxGridDBColumn;
    View1DJH: TcxGridDBColumn;
    procedure SeeBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure BtnPrintClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
  private
    { Private declarations }
    FYeType:TYeType;
    procedure SetYeType(const Value:TYeType);
    procedure OpenData;
    procedure FreshGSItems;   //刷新公司条目
    procedure FreshMonBox;    //刷新年度条目
  public
    { Public declarations }
    DefaYeaMon,DefaBank:string;
    property YeType:TYeType read FYeType write SetYeType;
  end;

var
  FrmMxzView: TFrmMxzView;

procedure OpenMXZXjYh(aYeType:TYeType;aDefaYeaMon:string='';aDefaBank:string='');  //打开现金/银行的明细账

implementation

uses Sv_Data, MyPublic, Values, Show_Error, PrintGrid, FKRec_Edit, SKRec_Edit;

{$R *.dfm}

procedure OpenMXZXjYh(aYeType:TYeType;aDefaYeaMon:string='';aDefaBank:string='');  //打开现金/银行的明细账
begin
  FrmMxzView := TFrmMxzView.Create(Application);
  FrmMxzView.YeType := aYeType;
  FrmMxzView.DefaYeaMon := aDefaYeaMon ;
  FrmMxzView.DefaBank := aDefaBank;
  ShowMdiForm(FrmMxzView);
end;

{ TFrmMxzView }
procedure TFrmMxzView.SetYeType(const Value: TYeType);
begin
  LblGsYH.Visible := (Value= ytBank);
  BoxBank.Visible := LblGsYH.Visible;
  case Value of
    ytCash: begin
              Caption := '现金明细账';
              PnlTop.Caption := Caption;
            end;
    ytBank: begin
              Caption := '银行明细账';
              PnlTop.Caption := Caption;
            end;
  end;
  if FYeType=Value then Exit;
  FYeType := Value;
end;

procedure TFrmMxzView.View1DblClick(Sender: TObject);
var
  ZM,Djh:string;
begin
  inherited;
  ZM  := GetSS(cdsMain,'账目');
  Djh := GetSS(cdsMain,'单据号');
  if SameText('收款',ZM)=True then begin
    OpenSKRecEdit(Djh,nil,btReadOnly);
  end else
  if SameText('付款',ZM)=True then begin
    OpenFKRecEdit(Djh,nil,btReadOnly);
  end;

end;

procedure TFrmMxzView.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshGSItems;
  FreshMonBox;
  if DefaYeaMon<>'' then begin
    BoxYea.Text := Copy(DefaYeaMon,1,4)+'年';
    BoxMon.Text := Copy(DefaYeaMon,5,2)+'月';
  end;
  if DefaBank<>'' then BoxBank.Text := DefaBank;
  OpenData;
end;

procedure TFrmMxzView.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmMxzView.BtnPrintClick(Sender: TObject);
var
  MainTitle,subTitle:string;
  sYea,sMon,sYeaMon,sBank:String;
begin
  sYea := Trim(BoxYea.Text);
  sMon := Trim(BoxMon.Text);
  sBank :=  Trim(BoxBank.Text);
  MainTitle := sMon+ PnlTop.Caption;
  subTitle := Format('会计月份:%s%s,所属:%s    ',[sYea,sMon,sBank])+ '打印日期:'+ FormatDateTime('yyyy"年"mm"月"dd"日"',Date);
  PrintGridView(View1,nil,MainTitle,subTitle);
end;

procedure TFrmMxzView.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmMxzView.FreshGSItems;
begin
  case YeType of
    ytCash: begin
              BoxBank.Properties.Items.Clear;
              BoxBank.Properties.Items.Add('全部');
            end;
    ytBank: begin
              FreshComboBox(BoxBank.Properties.Items,'F_开户银行','银行简称');
            end;
  end;
  BoxBank.ItemIndex := 0 ;
end;

procedure TFrmMxzView.FreshMonBox;
var
  Yea,Idx:Integer;
  sYea:string;
begin
  BoxYea.Properties.Items.Clear;
  Yea := Year(Date);
  For Idx := Yea-5 to Yea+5 do begin
    sYea := LeftWith0(Idx,4)+'年';
    BoxYea.Properties.Items.Add(sYea);
  end;
  sYea := FormatDateTime('yyyy',Date)+'年';
  Idx := BoxYea.Properties.Items.IndexOf(sYea);
  BoxYea.ItemIndex := Idx;
  BoxYea.Text := sYea;
  BoxMon.Text := FormatDateTime('mm',Date)+'月';

end;

procedure TFrmMxzView.OpenData;
var
  sYea,sMon,sYeaMon,sBank:String;
begin
  sYea := Copy(Trim(BoxYea.Text),1,4);
  sMon := Copy(Trim(BoxMon.Text),1,4);
  sBank :=  Trim(BoxBank.Text);

  ShowError(sYea='','请选择会计年度!');
  ShowError(sMon='','请选择月份!');

  sYeaMon := sYea+sMon;

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  case YeType of
    ytCash: begin
      cdsMain.SQL.Add('Dbo.现金明细账 '+AddYH(sYeaMon) );
    end ;
    ytBank: begin
      ShowError(sBank='','请选择公司/银行!');
      cdsMain.SQL.Add('Dbo.银行明细账 '+AddYH(sYeaMon)+','+addYH(sBank) );
    end;
  end;
  try
    cdsMain.Open;
  except
    copyTo(cdsMain.SQL.Text);
    ShowADOCError();
  end;
end;


end.
