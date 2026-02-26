unit CpTMRK;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, Base_Frm, ExtCtrls, DB, ADODB,
  cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, AutoPnl, Buttons, STRBarcodeFun, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, cxCalendar,
  cxCheckBox;

type
  TFrmCPTMRK = class(TFrmBase)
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
    View1XDRQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1KHCPBH: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1GY: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1RKSL: TcxGridDBBandedColumn;
    View1CJS: TcxGridDBBandedColumn;
    View1JHRQ: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1XG: TcxGridDBBandedColumn;
    View1HXMC: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1YE: TcxGridDBBandedColumn;
    imgTMBar: TImage;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    chkNoZero: TcxCheckBox;
    procedure BoxTMEnter(Sender: TObject);
    procedure BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tmrOpenTimer(Sender: TObject);
    procedure btnSeeClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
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

procedure ValidCPTMRK(TM:string;WrtSet:TDataset);  //成品条码入库

var
  FrmCPTMRK: TFrmCPTMRK;

implementation

uses
  Sv_Data, MyPublic, Values, CpTMKCSearch;

{$R *.dfm}

procedure ValidCPTMRK(TM:string;WrtSet:TDataset);  //成品条码入库
begin
  FrmCPTMRK:=TFrmCPTMRK.Create(Application.MainForm);
  FrmCPTMRK.BoxTM.Text := TM;
  FrmCPTMRK.CPTM := TM;
  FrmCPTMRK.PWSet := WrtSet;
  FrmCPTMRK.ShowModal;
  FrmCPTMRK.Free;
end;


procedure TFrmCPTMRK.BoxTMEnter(Sender: TObject);
begin
  inherited;
  BoxTM.SelectAll;
end;

procedure TFrmCPTMRK.BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  ShowTMBar;    //显示条码图片
  OpenTMDetail; //显示条码可选入库数据明细
end;

procedure TFrmCPTMRK.btnOKClick(Sender: TObject);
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
    SampleData(PWSet,'结算数量',cdsMain,'未完成数');
    SampleData(PWSet,'每箱数量',cdsMain,'箱规');
    SampleData(PWSet,'箱数','结算数量','每箱数量',0,'/');
    if PWSet.State in [dsInsert,dsEdit] then PWSet.Post;
  end;
  ModalResult := mrOk;
end;

procedure TFrmCPTMRK.btnCancelClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmCPTMRK.btnSeeClick(Sender: TObject);
begin
  inherited;
  ShowTMBar;  //显示条码图片
  OpenTMDetail; //显示条码可选入库数据明细
end;

procedure TFrmCPTMRK.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (ssCtrl in Shift) and ((Key=Word('A')) OR (Key=Word('a'))) then begin
    View1.Controller.SelectAll;
  end;
  if (ssCtrl in Shift) and (Key=VK_RETURN) then begin
    btnOk.Click;
  end;
end;

procedure TFrmCPTMRK.imgTMBarClick(Sender: TObject);
begin
  inherited;
  ShowTMKC(CPTM);  //显示条码库存 
end;

procedure TFrmCPTMRK.ShowTMBar;    //显示条码图片
begin
  CPTM:=Trim(BoxTM.Text);
  DrawCodeBar(imgTMBar,CPTM,ctEAN13,1,True,70);
end;

procedure TFrmCPTMRK.tmrOpenTimer(Sender: TObject);
begin
  inherited;
  tmrOpen.Enabled := False;
  ShowTMBar;  //显示条码图片
  OpenTMDetail;  //显示条码可选入库数据明细
end;

procedure TFrmCPTMRK.View1DblClick(Sender: TObject);
begin
  inherited;
  btnOk.Click;
end;

procedure TFrmCPTMRK.OpenTMDetail; //显示条码可选入库数据明细
var
  TranSQL:string;
begin
  CPTM := Trim(BoxTM.Text);
  TranSQL:='(产品条码='+addYH(CPTM)+' OR 产品条码='+addYH(BCCutLeft0(CPTM))+')';
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT * ');
  cdsMain.SQL.Add('FROM 生产传递单明细View ');
  cdsMain.SQL.Add('Where '+ TranSQL);
  if chkNoZero.Checked then begin
    cdsMain.SQL.Add('  AND 未完成数>0 ');
  end;
  cdsMain.SQL.Add('ORDER BY 生产传递单号,序号 ');
  try
    cdsMain.Open;
    CopyTo(cdsMain.SQL.Text);
  except
    ShowADOCError();
  end;
end;

end.
