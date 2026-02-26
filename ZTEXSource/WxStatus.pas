unit WxStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, StdCtrls, ExtCtrls, AutoPnl, cxButtonEdit, Buttons, DB,
  ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxSplitter, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Pgt_Controls, PgtPanel, cxCurrencyEdit;

type
  TFrmWxStatus = class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Box1: TcxComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Box2: TcxButtonEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Box0: TcxComboBox;
    MyQry: TADOQuery;
    MyQrys: TDataSource;
    PgtPanel1: TPgtPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    PgtPanel2: TPgtPanel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    View1WXHTH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1DDSL: TcxGridDBColumn;
    View1WXDJ: TcxGridDBColumn;
    View1DDJE: TcxGridDBColumn;
    View1CGSL: TcxGridDBColumn;
    View1SLYE: TcxGridDBColumn;
    View1JEYE: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Box2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BitBtn3Click(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure FreshItems;
  public
    { Public declarations }
  end;

var
  FrmWxStatus: TFrmWxStatus;

implementation

uses BillEdtMng, MyPublic, SelClient, Set_Color, Sv_Data, Values, Wait,
  Sel_Tbl;

{$R *.dfm}

procedure TFrmWxStatus.FormCreate(Sender: TObject);
begin
  Box0.ItemIndex:=0;
  Box1.ItemIndex:=0;
end;

procedure TFrmWxStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if FormStyle=FsMdiChild then Action:=caFree;
end;

procedure TFrmWxStatus.FreshItems;
begin
  Case Box1.ItemIndex of
    0: FreshComBobox(Box2.Properties.LookupItems,'外销合同','合同号');
    1: FreshComBobox(Box2.Properties.LookupItems,'外销合同明细','产品编号');
    2: FreshComBobox(Box2.Properties.LookupItems,'外销合同','客户编号');
  end;
end;

procedure TFrmWxStatus.FormShow(Sender: TObject);
begin
  FreshItems;
end;

procedure TFrmWxStatus.Box2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Txt:string;
begin
  Txt:='';
  Case Box1.ItemIndex of
    0: Txt:=SelTbl('外销合同','合同号','','日期');
    1: Txt:=SelTbl('外销合同明细','产品编号');
    2: Txt:=MySelClient(False,'客户编号');
  end;
  Txt:=Trim(Txt);
  if Txt<>'' then Box2.Text:=Txt;
end;

procedure TFrmWxStatus.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmWxStatus.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx,aRow:Integer;
  vv:Double;
  v:Variant;
begin
  Kdx:=View1.GetItemIndex('数量余额');
  if Kdx=-1 then Exit;
//  v:=AViewInfo.Value ;
  aRow:=AViewInfo.RecordViewInfo.Index ;
  v:=View1.DataController.GetValue(aRow,Kdx);
  if not (VarType(v) in [varSmallint,varInteger,varSingle,varDouble,varCurrency]) then
    Exit;
  vv:=VarAsType(v,varDouble);
  if vv<>0 then begin
    ACanvas.Canvas.Brush.Style := bsSolid;
    ACanvas.Canvas.Brush.Color := $00F7EAD9;
    ACanvas.Canvas.FillRect(AViewInfo.Bounds);
    SetBkMode(ACanvas.Handle, TRANSPARENT);
    ACanvas.Font.Color := clBlack;
    ACanvas.DrawText('<click here and view dropdown window>', AViewInfo.Bounds, 0);
    ADone := True;
    //ACanvas.Font.Color := clBlue;
  end;
end;

procedure TFrmWxStatus.BitBtn1Click(Sender: TObject);
var
  Txt:string;
begin
  Txt:=Trim(Box2.Text);
  if MyQry.Active then MyQry.Close;
  MyQry.SQL.Text:= '外销合同采购余额查询 '+AddYH(Txt)+',0';
  try
    MyQry.Open;
  except
    CopyTo(MyQry.SQL.Text);
  end;
end;

end.
