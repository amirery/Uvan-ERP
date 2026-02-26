unit CGSQEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDropDownEdit, cxCalendar, cxDBEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, TypePublic, Sign_RSFrame;

type
  TFrmCGSQEdt = class(TFrmBaseDtlEdt)
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1Column1: TcxGridDBColumn;
    LabelCK: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label11: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label5: TLabel;
    GFJCBox: TcxDBButtonEdit;
    BoxSQBM: TcxDBComboBox;
    BoxSQR: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GFJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;


var
  FrmCGSQEdt: TFrmCGSQEdt;

function OpenCGSQEdt(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True;vCKD_Lx:TCKD_Lx=NM_CKD):TFrmCGSQEdt;

implementation

uses
  Sv_Data, Values, MyPublic, Sel_Tbl, SelClientNew, SelClient, Sel_DDH;

{$R *.dfm}

function OpenCGSQEdt(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True;vCKD_Lx:TCKD_Lx=NM_CKD):TFrmCGSQEdt;
Begin
  FrmCGSQEdt := TFrmCGSQEdt.Create(Application);
  With FrmCGSQEdt Do Begin
    OpenNo := aOpenNO; //初始打开的出库单号
    BllState := aBllState; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmCGSQEdt);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
  Result := FrmCGSQEdt;
End;

procedure TFrmCGSQEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'申请日期',Date,True);
  SampleData(cdsMain,'申请部门',pBmmc);
  SampleData(cdsMain,'申请人',PUserName);
end;

procedure TFrmCGSQEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmCGSQEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='采购申请表';  //主表名
  DtlTbl:='采购申请表明细';  //明细表名
  KeyFld:='uuid';  //主表主键字段名
end;

procedure TFrmCGSQEdt.GFJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别<>''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient('客户简称');
  if CID='' then Exit;
  SampleData(cdsMain,'客户简称',CID);
end;

procedure TFrmCGSQEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BOXSQR.Properties.Items, '用户表', '姓名');
  FreshComboBox(BoxSQBM.Properties.Items, '部门表', '部门名称');
end;

end.
