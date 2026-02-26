unit BCPJYEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, TypePublic, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxDBEdit, cxCalendar, Sign_RSFrame, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmBcpjylEdt = class(TFrmBaseDtlEdt)
    cxDBDateEdit1: TcxDBDateEdit;
    Label3: TLabel;
    Label11: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label2: TLabel;
    View1DBColumn1: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    BoxSQR: TcxDBComboBox;
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure View1DDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBcpjylEdt: TFrmBcpjylEdt;

function OpenBcpjyEdt(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True;vCKD_Lx:TCKD_Lx=NM_CKD):TFrmBcpjylEdt;

implementation

uses
  Sv_Data, Values, MyPublic, Sel_Tbl, SelClientNew, SelClient, Sel_DDH;

{$R *.dfm}

function OpenBcpjyEdt(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True;vCKD_Lx:TCKD_Lx=NM_CKD):TFrmBcpjylEdt;
Begin
  FrmBcpjylEdt := TFrmBcpjylEdt.Create(Application);
  With FrmBcpjylEdt Do Begin
    OpenNo := aOpenNO; //初始打开的单号
    BllState := aBllState; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmBcpjylEdt);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
  Result := FrmBcpjylEdt;
End;

procedure TFrmBcpjylEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'日期',Date);
end;

procedure TFrmBcpjylEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmBcpjylEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='半成品检验报告';  //主表名
  DtlTbl:='半成品检验报告明细';  //明细表名
  KeyFld:='uuid';  //主表主键字段名
end;

procedure TFrmBcpjylEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BOXSQR.Properties.Items, '用户表', '姓名');
  FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_车间工序','工序名称');
end;

procedure TFrmBcpjylEdt.View1DDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsDtl,'订单号',DDH);
end;

end.
