Unit OneHtInfo;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, DB, ADODB, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, StdCtrls, Buttons, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxSplitter, cxMRUEdit,
  cxDropDownEdit, cxButtonEdit;

Type
  TFrmOneHt = Class(TForm)
    Pnl1: TAutoPanel;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    HtM: TADOQuery;
    HtMs: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OneHtYe: TADOQuery;
    OneHtYes: TDataSource;
    Pnl2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    Pnl3: TAutoPanel;
    AutoPanel5: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1HTH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1DDSL: TcxGridDBColumn;
    View1CKSL: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    Label4: TLabel;
    Label5: TLabel;
    CheckBox1: TCheckBox;
    FpMx: TADOQuery;
    FpMxs: TDataSource;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    View2FPH: TcxGridDBColumn;
    View2HTH: TcxGridDBColumn;
    View2CPBH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2JE: TcxGridDBColumn;
    Procedure BitBtn2Click(Sender: TObject);
    Procedure BitBtn1Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCreate(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    procedure OneHtYeAfterOpen(DataSet: TDataSet);
    procedure CheckBox1Click(Sender: TObject);
    procedure OneHtYeBeforeClose(DataSet: TDataSet);
  Private
    { Private declarations }
    Procedure OpenData(aOpenNo: String = '');
    procedure MyOneHtYeAfterScroll(DataSet: TDataSet);
  Public
    { Public declarations }
    OpenNo: String;
  End;

Procedure ViewHtYe(viewNO: String = ''; MdiChild: Boolean = True);

Var
  FrmOneHt: TFrmOneHt;

Implementation

Uses MyPublic, Sv_Data, Values, WxHt;

{$R *.dfm}

Procedure ViewHtYe(viewNO: String = ''; MdiChild: Boolean = True);
Begin
  FrmOneHt := TFrmOneHt.Create(Application);
  With FrmOneHt Do Begin
    OpenNo := viewNO;
    If MdiChild Then Begin
      ShowMdiForm(FrmOneHt);
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmOneHt.BitBtn2Click(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmOneHt.BitBtn1Click(Sender: TObject);
Begin
  OpenWxht(OpenNo,nil, True, False);
End;

Procedure TFrmOneHt.OpenData(aOpenNo: String = '');
Var
  TranSQL: String;
Begin
  TranSQL := '合同号=' + AddYH(aOpenNo);
  ReplaceSQLSet(HtM, TranSQL);
  If OneHtYe.Active Then OneHtYe.Close;
  OneHtYe.SQL.Clear;
  OneHtYe.SQL.Text := '单一订单余额 ' + AddYH(aOpenNo);
  Try
    OpenNO := aOpenNo;
    OneHtYe.Open;
    HtM.Open;
  Except
    CopyTo(OneHtYe.SQL.Text + #13#13 + HtM.SQL.Text);
    ShowADOCError;
  End;
End;

Procedure TFrmOneHt.FormShow(Sender: TObject);
Begin
  OpenData(OpenNo);
End;

Procedure TFrmOneHt.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMDiChild Then Action := caFree;
End;

Procedure TFrmOneHt.FormCreate(Sender: TObject);
Begin
  View1.CustRestoreFromIni();
End;

Procedure TFrmOneHt.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

procedure TFrmOneHt.MyOneHtYeAfterScroll(DataSet: TDataSet);
var
  hth,cpbh,TranSQl:string;
begin
  if CheckBox1.Checked then Exit;
  if OneHtYe.Active=false then exit;
  hth:=Trim(OneHtYe.fieldByName('合同号').AsString);
  cpbh:=Trim(OneHtYe.FieldByName('产品编号').AsString);
  TranSQl:='(合同号='+AddYH(hth)+') and (产品编号='+AddYH(cpbh)+')';
  ReplaceSQLSet(FpMx,TranSQl);
  FpMx.Open;
end;

procedure TFrmOneHt.OneHtYeAfterOpen(DataSet: TDataSet);
var
  TranSQL:string;
begin
  OneHtYe.AfterScroll := MyOneHtYeAfterScroll ;
  OneHtYe.AfterScroll(OneHtYe);
  if CheckBox1.Checked then begin
    TranSQl:='(合同号='+AddYH(OpenNO)+')';
    ReplaceSQLSet(FpMx,TranSQl);
    FpMx.Open;
  end;
end;

procedure TFrmOneHt.CheckBox1Click(Sender: TObject);
var
  TranSQL:string;
begin
  if CheckBox1.Checked then begin
    TranSQl:='(合同号='+AddYH(OpenNO)+')';
    ReplaceSQLSet(FpMx,TranSQl);
    FpMx.Open;
  end else begin
    OneHtYe.AfterScroll(OneHtYe);
  end;
end;

procedure TFrmOneHt.OneHtYeBeforeClose(DataSet: TDataSet);
begin
  OneHtYe.AfterScroll := nil;
end;

End.

