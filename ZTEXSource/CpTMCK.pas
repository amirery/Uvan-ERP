unit CpTMCK;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, Base_Frm, ExtCtrls, DB, ADODB,
  cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, AutoPnl, Buttons, STRBarcodeFun, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, cxCalendar,
  cxCheckBox;

type
  TFrmCPTMCK = class(TFrmBase)
    PnlTop: TAutoPanel;
    lbl1: TLabel;
    BoxTM: TcxTextEdit;
    btnSee: TBitBtn;
    tmrOpen: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    imgTMBar: TImage;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    chkNoZero: TcxCheckBox;
    View1RQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1YWY: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1HX: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1XS: TcxGridDBBandedColumn;
    View1XG: TcxGridDBBandedColumn;
    View1CFQ: TcxGridDBBandedColumn;
    View1BZ: TcxGridDBBandedColumn;
    View1BH: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1RKS: TcxGridDBBandedColumn;
    View1CKS: TcxGridDBBandedColumn;
    View1KC: TcxGridDBBandedColumn;
    procedure BoxTMEnter(Sender: TObject);
    procedure BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tmrOpenTimer(Sender: TObject);
    procedure btnSeeClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1DblClick(Sender: TObject);
    procedure imgTMBarClick(Sender: TObject);
  private
    { Private declarations }
    procedure ShowTMBar;  //显示条码图片
    procedure OpenTMDetail;  //显示条码可选入库数据明细
  public
    { Public declarations }
    CPTM:string;
    PWSet:TDataset;
  end;

procedure ValidCPTMCK(TM:string;WrtSet:TDataset);  //成品条码出库

var
  FrmCPTMCK: TFrmCPTMCK;

implementation

uses
  Sv_Data, MyPublic, Values, CpTMKCSearch;

{$R *.dfm}

procedure ValidCPTMCK(TM:string;WrtSet:TDataset);  //成品条码出库
begin
  FrmCPTMCK:=TFrmCPTMCK.Create(Application.MainForm);
  FrmCPTMCK.BoxTM.Text := TM;
  FrmCPTMCK.CPTM := TM;
  FrmCPTMCK.PWSet := WrtSet;
  FrmCPTMCK.ShowModal;
  FrmCPTMCK.Free;
end;


procedure TFrmCPTMCK.BoxTMEnter(Sender: TObject);
begin
  inherited;
  BoxTM.SelectAll;
end;

procedure TFrmCPTMCK.BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  ShowTMBar;    //显示条码图片
  OpenTMDetail; //显示条码可选入库数据明细
end;

procedure TFrmCPTMCK.btnOKClick(Sender: TObject);
var
  sID:string;
  Kdx,Cnt,Idx:Integer;
begin
  inherited;
  Cnt := View1.Controller.SelectedRowCount;
  if Cnt=0 then begin
    MessageError('请至少选择一行以上的数据，您可以按住SHIFT键多行选择。');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('错误！表格中未找到ID列，无法定位数据行！');
    Exit;
  end;
  for Idx := 0 to Cnt - 1 do begin
    sID := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if cdsMain.Locate('ID',sID,[])=False then begin
      MessageError('错误！表格中未找到ID列，无法定位数据行！');
      Exit;
    end;
    if Idx>0 then PWSet.Append
    else if PWSet.RecordCount=0 then PWSet.Append;

    //开始写数据
    CopyRecord(cdsMain,PWSet,'序号,ID');
    SampleData(PWSet,'结算数量',cdsMain,'库存结余');
    SampleData(PWSet,'每箱数量',cdsMain,'每箱数量');
    SampleData(PWSet,'箱数','结算数量','每箱数量',0,'/');
    if PWSet.State in [dsInsert,dsEdit] then PWSet.Post;
  end;
  ModalResult := mrOk;
end;

procedure TFrmCPTMCK.btnCancelClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmCPTMCK.btnSeeClick(Sender: TObject);
begin
  inherited;
  ShowTMBar;  //显示条码图片
  OpenTMDetail; //显示条码可选入库数据明细
end;

procedure TFrmCPTMCK.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (ssCtrl in Shift) and ((Key=Word('A')) OR (Key=Word('a'))) then begin
    View1.Controller.SelectAll;
  end;
  if (ssCtrl in Shift) and (Key=VK_RETURN) then begin
    btnOk.Click;
  end;
end;

procedure TFrmCPTMCK.imgTMBarClick(Sender: TObject);
begin
  inherited;
  ShowTMKC(CPTM);  //显示条码库存 
end;

procedure TFrmCPTMCK.ShowTMBar;    //显示条码图片
begin
  CPTM:=Trim(BoxTM.Text);
  DrawCodeBar(imgTMBar,CPTM,ctEAN13,1,True,70);
end;

procedure TFrmCPTMCK.tmrOpenTimer(Sender: TObject);
begin
  inherited;
  tmrOpen.Enabled := False;
  ShowTMBar;  //显示条码图片
  OpenTMDetail;  //显示条码可选入库数据明细
end;

procedure TFrmCPTMCK.View1DblClick(Sender: TObject);
begin
  inherited;
  btnOK.Click;
end;

procedure TFrmCPTMCK.OpenTMDetail; //显示条码可选入库数据明细
var
  TranSQL:string;
begin
  CPTM := Trim(BoxTM.Text);
  TranSQL:='(产品条码='+addYH(CPTM)+' OR 产品条码='+addYH(BCCutLeft0(CPTM))+')';
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT * FROM 成品入库单明细结余VIEW');
  cdsMain.SQL.Add('Where '+ TranSQL);
  if chkNoZero.Checked then begin
    cdsMain.SQL.Add('  AND ISNULL(库存结余,0)>0 ');
  end;
  cdsMain.SQL.Add('ORDER BY 订单号,序号,产品名称,产品规格 ');
  try
    cdsMain.Open;
    CopyTo(cdsMain.SQL.Text);
  except
    ShowADOCError();
  end;
end;

end.
