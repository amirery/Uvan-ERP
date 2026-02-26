unit TSQR_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxCurrencyEdit, cxDBEdit,
  cxDropDownEdit, cxCalendar, cxGroupBox, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxCheckBox, cxCalc, TypePublic, Sign_RSFrame;

type
  TFrmTSQREdt = class(TFrmBaseEdt)
    PnlMain: TAutoPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    Bevel1: TBevel;
    cxGroupBox1: TcxGroupBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1FPH: TcxGridDBColumn;
    View1DJRQ: TcxGridDBColumn;
    View1BGDH: TcxGridDBColumn;
    View1TSBL: TcxGridDBColumn;
    View1TSJE: TcxGridDBColumn;
    View1TSRQ: TcxGridDBColumn;
    View1BDRQ: TcxGridDBColumn;
    View1BDJE: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1QR: TcxGridDBColumn;
    View1QRDH: TcxGridDBColumn;
    cxDBCalcEdit1: TcxDBCalcEdit;
    cxDBCalcEdit2: TcxDBCalcEdit;
    AutoPanel3: TAutoPanel;
    Label6: TLabel;
    Label7: TLabel;
    LblBDJE: TLabel;
    Label8: TLabel;
    LblTSJE: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsDtlAfterPost(DataSet: TDataSet);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    procedure TotalSelHJJE;  //统计选择的合计金额
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure OnAfterSaveData;  override;  //保存后执行的代码
  end;

var
  FrmTSQREdt: TFrmTSQREdt;

procedure OpenTSQREdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure OpenTSQREdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmTSQREdt := TFrmTSQREdt.Create(Application.MainForm);
  FrmTSQREdt.OpenNo := sOpenNO;
  FrmTSQREdt.BllState := aBllState;
  FrmTSQREdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmTSQREdt, Application.MainForm);
end;

procedure TFrmTSQREdt.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  TotalSelHJJE; //统计选择的合计金额
end;

procedure TFrmTSQREdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  SampleData(cdsMain,'制单日期',Date);
  SampleData(cdsMain,'到账日期',Date);
  inherited;
end;

procedure TFrmTSQREdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='退税确认表';  //主表名
  DtlTbl:='退税表';  //明细表名
  KeyFld:='确认单号';  //主表主键字段名
end;

procedure TFrmTSQREdt.OnAfterSaveData;
var
  Qry:TADOQuery;
begin
  inherited;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Update 退税表 ');
    Qry.SQL.Add('  Set 确认单号=NULL');
    Qry.SQL.Add('Where ISNULL(退税确认,0)=0');
    Qry.ExecSQL;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmTSQREdt.OnReWriteDtlKey;
var
  isQR:Boolean;
begin
  inherited;
  isQR := GetBB(cdsDtl,'退税确认');
  SampleData(cdsDtl,'',IIF(isQR,OpenNo,''));
end;

procedure TFrmTSQREdt.OpenData(sOpenNo: string);
begin
  DtlTbl:='';
  inherited;
  DtlTbl:='退税表';  //明细表名
  if cdsDtl.Active then cdsDtl.Close;
  cdsDtl.SQL.Clear;
  cdsDtl.SQL.Text := 'Select * From '+ DtlTbl ;
  cdsDtl.SQL.Add('Where 1=1 ');
  cdsDtl.SQL.Add('  and ('+KeyFld+'='+addYH(sOpenNo));
  cdsDtl.SQL.Add('   Or ISNULL(退税确认,0)=0) ');
  cdsDtl.SQL.Add('Order By 报单日期');
  try
    cdsDtl.Open;
  except
    ShowADOCError();
  end;
end;

procedure TFrmTSQREdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.BeginUpdate;
  View1.EndUpdate;
  TotalSelHJJE; //统计选择的合计金额
end;

procedure TFrmTSQREdt.TotalSelHJJE; //统计选择的合计金额
var
  Idx,Kdx1,Kdx2,Kdx3:Integer;
  Sum1,Sum2, v1,v2:Double;
  isQR:Boolean;
begin
  Kdx1 := View1.GetItemIndex('退税确认');
  Kdx2 := View1.GetItemIndex('报单金额');
  Kdx3 := View1.GetItemIndex('退税金额');
  if Kdx1=-1 then Exit;
  Sum1:=0;
  Sum2:=0;
  For Idx:=0 to View1.DataController.RecordCount -1 do begin
    isQR := VariantAsBoolean(View1.DataController.Values[Idx,Kdx1]);
    if isQR=False then Continue;
    if Kdx2<>-1 then begin
      v1 := VariantAsNumber(View1.DataController.Values[Idx,Kdx2]);
      Sum1 := Sum1 + v1;
    end;
    if Kdx3<>-1 then begin
      v2 := VariantAsNumber(View1.DataController.Values[Idx,Kdx3]);
      Sum2 := Sum2 + v2;
    end;
  end;
  LblBDJE.Caption := FormatFloat(',0.00',Sum1);
  LblTSJE.Caption := FormatFloat(',0.00',Sum2);
end;

procedure TFrmTSQREdt.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  isQR:Boolean;
begin
  inherited;
  if cdsDtl.Active=False then Exit;
  isQR := GetBB(cdsDtl,'退税确认');
  if SameText('退税确认',AItem.DataBinding.FilterFieldName)=True then begin
    AAllow := True;
  end else
  if SameText('退税日期',AItem.DataBinding.FilterFieldName)=True then begin
    AAllow := (isQR=False);
  end else
  if SameText('退税金额',AItem.DataBinding.FilterFieldName)=True then begin
    AAllow := (isQR=False);
  end ;
end;

procedure TFrmTSQREdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

end.
