unit WxcgYe;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, ExtCtrls,
  AutoPnl, cxMaskEdit, cxDropDownEdit, Buttons, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, cxMRUEdit, cxCurrencyEdit, cxButtonEdit;

type
  TFrmWxCgYe = class(TForm)
    AutoPanel1: TAutoPanel;
    WxhthLbl: TLabel;
    WxhthBox: TcxTextEdit;
    Label1: TLabel;
    NxhthBox: TcxComboBox;
    BitBtn1: TBitBtn;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    WxhtYe: TADOQuery;
    WxhtYes: TDataSource;
    View1HTH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1DDSL: TcxGridDBColumn;
    View1CGSL: TcxGridDBColumn;
    View1CGYE: TcxGridDBColumn;
    procedure BitBtn1Click(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure WxhthLblClick(Sender: TObject);
    procedure NxhthBoxDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Procedure OpenData;  //打开数据
  public
    { Public declarations }
    Wxhth:String;
  end;

function WarnWxhtYe(aWxhth:string):Boolean;   //警告外销合同余额  //有余额返回True

var
  FrmWxCgYe: TFrmWxCgYe;

implementation

uses MyPublic, Sv_Data, Values, WxHt, NxHt;

{$R *.dfm}

function WarnWxhtYe(aWxhth:string):Boolean;   //警告外销合同余额  //有余额返回True
var
  Qry:TADOQuery;
  HasYe:Boolean;
begin
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 外销采购余额';
  Qry.SQL.Add('Where 合同号='+addYH(aWxhth));
  Qry.SQL.Add(' and ISNULL(采购余额,0)<>0');
  try
    Qry.Open;
    HasYe:=(Qry.RecordCount>0);
    Qry.Close;
  finally
    Qry.Free;
  end;
  Result:=HasYe;
  If HasYe then begin
    with TFrmWxCgYe.Create(Application) do begin
      Wxhth:=aWxhth;
      ShowModal;
      Free;
    end;
  end;
end;

procedure TFrmWxCgYe.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmWxCgYe.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  vv:Variant;
  Ye:Double;
begin
  Kdx:=View1.GetItemIndex('采购余额');
  if Kdx=-1 then Exit;
  vv:=AViewInfo.GridRecord.Values[Kdx];
  Ye:=VariantAsNumber(vv);
  if Ye<>0 then begin
    ACanvas.Brush.Color:=clRed;
    ACanvas.Font.Color:=clBlue;
  end;
end;

procedure TFrmWxCgYe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle=fsMdiChild then Action:=caFree;
end;

procedure TFrmWxCgYe.WxhthLblClick(Sender: TObject);
var
  aWxhth:string;
begin
  aWxhth:=Trim(WxhthBox.Text);
  if aWxhth='' then Exit;
  OpenWxht(aWxhth,nil);
end;

procedure TFrmWxCgYe.NxhthBoxDblClick(Sender: TObject);
var
  aNxhth:string;
begin
  aNxhth:=Trim(NxhthBox.Text);
  if aNxhth='' then Exit;
  OpenNXHT(aNxhth,nil,True,False);
end;

Procedure TFrmWxCgYe.OpenData;  //打开数据
var
  TranSQL:string;
begin
  TranSQL:='合同号='+addYH(Wxhth);
  ReplaceSQLSet(Wxhtye,TranSQL);
  try
    FreshComboBox(NxhthBox.Properties.Items,'购销合同','合同编号','外销合同号='+ADDYH(Wxhth));
    WxhtYe.Open;
  except
    ShowADOCError;
  end;
end;

procedure TFrmWxCgYe.FormShow(Sender: TObject);
begin
  OpenData;  //打开数据
end;

end.
