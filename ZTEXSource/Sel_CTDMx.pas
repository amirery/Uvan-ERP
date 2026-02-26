unit Sel_CTDMx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ADODB,
  StdCtrls, Buttons;

type
  TFrmSelCTDMx = class(TFrmBase)
    pnlBottom: TAutoPanel;
    dsSel: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1DDH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1HXZWMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1CPZSL: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1MLCKSL: TcxGridDBColumn;
    View1CPHJ: TcxGridDBColumn;
    View1CJCC: TcxGridDBColumn;
    View1SJYL: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1SHS: TcxGridDBColumn;
    View1SHL: TcxGridDBColumn;
    Level1: TcxGridLevel;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    oldFromID,CurFromID:string;
    PMainDt,cdsSel:TADOQuery;
  end;

var
  FrmSelCTDMx: TFrmSelCTDMx;

function SelCtDMx(aFromID:string;aMainDT:TADOQuery):string;   //返回选择的ID

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function SelCtDMx(aFromID:string;aMainDT:TADOQuery):string;   //返回选择的ID
begin
  Result := '';
  FrmSelCTDMx := TFrmSelCTDMx.Create(Application.MainForm);
  try
    FrmSelCTDMx.oldFromID := aFromID;
    FrmSelCTDMx.PMainDt := aMainDT;
    if FrmSelCTDMx.ShowModal=mrOk then begin
      Result := FrmSelCTDMx.CurFromID;
    end;
  finally
    FrmSelCTDMx.Free;
  end;
end;

procedure TFrmSelCTDMx.btnCancelClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmSelCTDMx.btnOKClick(Sender: TObject);
begin
  inherited;
  if cdsSel.Active=False then Exit;
  CurFromID := GetSS(cdsSel,'ID');
  ModalResult := mrOk;
end;

procedure TFrmSelCTDMx.FormShow(Sender: TObject);
begin
  inherited;
  cdsSel := CreateAdoQ();
  cdsSel.Clone(PMainDt);
  if cdsSel.Active=False then cdsSel.Open;
  dsSel.DataSet := cdsSel;
  if cdsSel.Locate('ID',oldFromID,[])=False then cdsSel.First;
end;

procedure TFrmSelCTDMx.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btnOK.Click;
end;

end.
