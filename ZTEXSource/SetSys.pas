unit SetSys;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxSplitter, ExtCtrls, AutoPnl,
  ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  RXCtrls, cxDropDownEdit, StdCtrls, Buttons;

type
  TFrmSet = class(TForm)
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    Qry: TADOQuery;
    Qrys: TDataSource;
    AutoPanel1: TAutoPanel;
    cxSplitter1: TcxSplitter;
    RxLabel1: TRxLabel;
    View1SXM: TcxGridDBColumn;
    View1SXZ: TcxGridDBColumn;
    View1SXLX: TcxGridDBColumn;
    SaveBtn: TBitBtn;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    procedure ExitBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QryAfterEdit(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSet: TFrmSet;

implementation

uses MyPublic, Set_Color, Sv_Data, Values;

{$R *.dfm}

procedure TFrmSet.ExitBtnClick(Sender: TObject);
begin
  If FormStyle=FsMdiChild Then Close
  Else ModalResult:=MrCancel;
end;

procedure TFrmSet.FormShow(Sender: TObject);
begin
  Try
    Qry.Open ;
    SaveBtn.Enabled := False ;
  Except
  End;
end;

procedure TFrmSet.QryAfterEdit(DataSet: TDataSet);
begin
  SaveBtn.Enabled := True ;
end;

procedure TFrmSet.SaveBtnClick(Sender: TObject);
begin
  If Qry.State in [DsInsert,dsEdit] Then Qry.Post ;
  Try
    Qry.Connection.BeginTrans;
    Qry.UpdateBatch();
    Qry.Connection.CommitTrans ;
    SaveBtn.Enabled := False ;
  Except
    Qry.Connection.RollbackTrans ;
  End;
end;

procedure TFrmSet.OkBtnClick(Sender: TObject);
begin
  If FormStyle=FsMdiChild Then Close
  Else ModalResult:=MrOk;
end;

procedure TFrmSet.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  If SaveBtn.Enabled Then Begin
    Case MessageDlg('数据已经修改,您想保存数据吗?',MtWarning,MbYesNoCancel,0) Of
      MrYes:SaveBtn.Click ;
      MrCancel:CanClose:=False ;
    End;
  End;
end;

procedure TFrmSet.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then Action:=CaFree ;
end;

end.
