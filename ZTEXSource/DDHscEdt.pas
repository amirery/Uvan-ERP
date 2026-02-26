unit DDHscEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDBEdit, cxDropDownEdit, cxCalendar, TypePublic, Sign_RSFrame;

type
  TFrmDDHscEdt = class(TFrmBaseDtlEdt)
    lbl1: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    lbl2: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    lbl3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    View1HXZWMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1CJS: TcxGridDBColumn;
    View1CJSLRR: TcxGridDBColumn;
    View1FRS: TcxGridDBColumn;
    View1FRSLRR: TcxGridDBColumn;
    View1JYS: TcxGridDBColumn;
    View1JYSLRR: TcxGridDBColumn;
    View1KKS: TcxGridDBColumn;
    View1KKSLRR: TcxGridDBColumn;
    View1BZS: TcxGridDBColumn;
    View1BZSLRR: TcxGridDBColumn;
    View1DKS: TcxGridDBColumn;
    View1DKSLRR: TcxGridDBColumn;
    View1YKS: TcxGridDBColumn;
    View1YKSLRR: TcxGridDBColumn;
    View1CPS: TcxGridDBColumn;
    View1CPSLRR: TcxGridDBColumn;
    View1DXS: TcxGridDBColumn;
    View1DXSLRR: TcxGridDBColumn;
    View1WHS: TcxGridDBColumn;
    View1WHSLRR: TcxGridDBColumn;
    procedure View1CJSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    CurFocusFld:string;  //当前编辑的字段
    procedure DropGxColums;  //删除填写工序产量的列
    procedure CreateGxAllColums;  //创建所有填写工序产量的列
//    procedure CreateOneGxColumn(GxMC:string);   //根据工序名称创建字段列
  public
    { Public declarations }
  end;

var
  FrmDDHscEdt: TFrmDDHscEdt;

procedure OpenDDHscEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);  //打开单据


implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure OpenDDHscEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);  //打开单据
begin
  FrmDDHscEdt := TFrmDDHscEdt.Create(Application.MainForm);
  FrmDDHscEdt.OpenNo := sOpenNO;
  FrmDDHscEdt.BllState := aBllState;
  FrmDDHscEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmDDHscEdt, Application.MainForm);
end;

procedure TFrmDDHscEdt.CreateGxALLColums;  //创建填写工序产量的列
var
  Qry:TADOQuery;
  Jdx:Integer;
  GxMc,FldSL,FldLR:string;   //工序名称,工序数字段,工序录入人字段
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'Select 工序名称 From F_车间工序 Order By 工序编号 ';
    Qry.Open;
    if Qry.RecordCount>0 then begin 
      DropGxColums;  //删除填写工序产量的列
    end;
    Qry.First;
    while not Qry.Eof do begin
      GxMc := Trim(Qry.Fields[0].AsString);
      if GxMc='' then begin
        Qry.Next;
        Continue;
      end;
      FldSL := Format('%s数',[GxMc]);
      FldLR := Format('%s录入人',[GxMc]);
      
      Qry.Next;
    end;

  finally
    Qry.Free;
  end;

end;

procedure TFrmDDHscEdt.DropGxColums;  //删除填写工序产量的列
var
  Jdx:Integer;
begin
  for Jdx := View1.ColumnCount-1 downto 0 do begin
    if View1.Columns[Jdx].Tag=0 then View1.Columns[Jdx].Free;
  end;
end;

procedure TFrmDDHscEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='订单号表';  //主表名
  DtlTbl:='订单车间数据统计表';  //明细表名
  KeyFld:='订单号';  //主表主键字段名
end;

procedure TFrmDDHscEdt.View1CJSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  ShowMessage(CurFocusFld);
end;

procedure TFrmDDHscEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  CurFocusFld := AFocusedItem.DataBinding.FilterFieldName;
end;

end.
