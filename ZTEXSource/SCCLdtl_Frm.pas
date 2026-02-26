unit SCCLdtl_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, DB, ADODB, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, StdCtrls, Mask,
  DBCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid;

type
  TFrmSCCLDtl = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    cdsHdr: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsCL: TADOQuery;
    dsCL: TDataSource;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    View1BGDH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1XM: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1CL: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1HXZWMC: TcxGridDBColumn;
    View1GXDESP: TcxGridDBColumn;
    OpenTimer: TTimer;
    View1MD5: TcxGridDBColumn;
    View1UUID: TcxGridDBColumn;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    LinkCdsShow:TDataSet;
    LinkMD5:string;
    procedure OpenData;
  end;

var
  FrmSCCLDtl: TFrmSCCLDtl;

procedure OpenSCCLDtl(sMD5:string;LinkSet:TDataSet=nil);

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

{ TFrmSCCLDtl }

procedure OpenSCCLDtl(sMD5:string;LinkSet:TDataSet);
begin
  FrmSCCLDtl:=TFrmSCCLDtl.Create(Application.MainForm);
  FrmSCCLDtl.LinkMD5 := sMD5;
  FrmSCCLDtl.LinkCdsShow := LinkSet;
  ShowMdiForm(FrmSCCLDtl);
end;

procedure TFrmSCCLDtl.OpenData;
begin
  cdsHdr.DataSet := LinkCdsShow;
  if cdsCL.Active then cdsCL.Close;
  cdsCL.SQL.Text := 'DBO.生产报工单产量明细数据 '+ADDYH(LinkMD5);
  try
    cdsCL.Open;
  except
    ShowADOCError();
  end;
  
end;

procedure TFrmSCCLDtl.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  OpenData;
end;

end.
