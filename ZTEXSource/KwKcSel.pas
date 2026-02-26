unit KwKcSel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, Base_Frm, Buttons, StdCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, ExtCtrls, AutoPnl, cxCheckListBox, cxSplitter, DB, ADODB, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData, cxLookAndFeelPainters, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxCheckBox;

type
  TFrmKwKcSel = class(TFrmBase)
    PnlLeft: TAutoPanel;
    Pnlt1: TAutoPanel;
    BoxSee: TcxTextEdit;
    lbl1: TLabel;
    btn1: TSpeedButton;
    CkkListBox1: TcxCheckListBox;
    PnlB1: TAutoPanel;
    cxSplitter1: TcxSplitter;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    cxCheckListBox2: TcxCheckListBox;
    AutoPanel3: TAutoPanel;
    cdsKWMx: TADOQuery;
    dsKWMx: TDataSource;
    tmrOpen: TTimer;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    Level1: TcxGridLevel;
    View1TM: TcxGridDBBandedColumn;
    View1KW: TcxGridDBBandedColumn;
    View1XS: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1GY: TcxGridDBBandedColumn;
    View1XG: TcxGridDBBandedColumn;
    View1BM: TcxGridDBBandedColumn;
    btnFresh: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    btn4: TBitBtn;
    btn5: TBitBtn;
    chkAll: TcxCheckBox;
    procedure tmrOpenTimer(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure CkkListBox1ClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
    procedure btnFreshClick(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure btn4Click(Sender: TObject);
    procedure chkAllClick(Sender: TObject);
  private
    { Private declarations }
    procedure FreshKwList; //刷新库位列表
  public
    { Public declarations }
    MxDtl:TDataSet;
  end;

  
var
  FrmKwKcSel: TFrmKwKcSel;

procedure SelKWKc(vMxDtl:TDataSet);  //选择库位库存

implementation

uses
  Sv_Data, MyPublic, Values, BarcodeScanner;

{$R *.dfm}

{ TFrmKwKcSel }

procedure SelKWKc(vMxDtl:TDataSet);  //选择库位库存
begin
  FrmKwKcSel:=TFrmKwKcSel.Create(Application.MainForm);
  FrmKwKcSel.MxDtl := vMxDtl;
  FrmKwKcSel.ShowModal;
  FrmKwKcSel.Free;
end;

procedure TFrmKwKcSel.btn1Click(Sender: TObject);
begin
  inherited;
  FreshKwList;  //刷新库位列表
end;

procedure TFrmKwKcSel.btn2Click(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  for Idx := 0 to CkkListBox1.Items.Count - 1 do begin
    CkkListBox1.Items[Idx].Checked := True;
  end;
  btnFresh.Click;
end;

procedure TFrmKwKcSel.btn3Click(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  for Idx := 0 to CkkListBox1.Items.Count - 1 do begin
    CkkListBox1.Items[Idx].Checked := False;
  end;
  btnFresh.Click;
end;

procedure TFrmKwKcSel.btn4Click(Sender: TObject);
var
  Rdx,KdxTM,KdxKW,KdxJS,KdxSL,KdxXG:Integer;
  TMData:PTMData;
begin
  inherited;
  if cdsKWMx.Active=False then Exit;
  if cdsKWMx.RecordCount=0 then begin
    MessageError('请先选择至少一个以上的库位！');
    Exit;
  end;
  
  ClearPTMList();  //清空PTMList(是否释放PTMList)
  if View1.Controller.SelectedRowCount>1 then begin  //如果是选择了多行
    KdxTM:=View1.GetItemIndex('产品条码');
    KdxKW:=View1.GetItemIndex('库位名称');
    KdxJS:=View1.GetItemIndex('库存箱数');
    KdxSL:=View1.GetItemIndex('库存数量');
    KdxXG:=View1.GetItemIndex('箱规');
    for Rdx := 0 to View1.Controller.SelectedRowCount - 1 do begin
      TMData:=GetMemory(SizeOf(TTMData));
      TMData.TM := VarToStr(View1.Controller.SelectedRows[Rdx].Values[KdxTM]);
      TMData.KW := VarToStr(View1.Controller.SelectedRows[Rdx].Values[KdxKW]);
      TMData.JS := VarToStr(View1.Controller.SelectedRows[Rdx].Values[KdxJS]);
      TMData.SL := VarToStr(View1.Controller.SelectedRows[Rdx].Values[KdxSL]);
      TMData.XG := VarToStr(View1.Controller.SelectedRows[Rdx].Values[KdxXG]);
      PTMList.Add(TMData);
    end;
  end else begin      //否则默认是全部数据
    cdsKWMx.First;
    while not cdsKWMx.Eof do begin
      TMData:=GetMemory(SizeOf(TTMData));
      TMData.TM := GetSS(cdsKWMx,'产品条码');
      TMData.KW := GetSS(cdsKWMx,'库位名称');
      TMData.JS := GetSS(cdsKWMx,'库存箱数');
      TMData.SL := GetSS(cdsKWMx,'库存数量');
      TMData.XG := GetSS(cdsKWMx,'箱规');
      PTMList.Add(TMData);
      cdsKWMx.Next;
    end;
  end;

  AddCkdMxDataByTMList(MxDtl);  //根据条码清单加入出库细

  ModalResult := mrOk;
end;

procedure TFrmKwKcSel.btnFreshClick(Sender: TObject);
var
  TranSQL:string;
  Idx:Integer;
  sKw:string;
begin
  inherited;
  TranSQL:='';
  for Idx := 0 to CkkListBox1.Items.Count - 1 do begin
    if CkkListBox1.Items[Idx].Checked then begin
      sKw := CkkListBox1.Items[Idx].Text;
      if sKw='空' then sKw:='';
      if TranSQL<>'' then TranSQL:= TranSQL+' OR ';
      TranSQL:=TranSQL+'A.库位名称='+AddYH(sKW);
    end;
  end;
  if TranSQL='' then TranSQL := '(1=2)';
  ReplaceSQLSet(cdsKWMx,TranSQL);
  try
    cdsKWMx.Open;
  except
    CopyTo(cdsKWMx.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmKwKcSel.chkAllClick(Sender: TObject);
begin
  inherited;
  if chkAll.Checked then begin
    View1.Controller.SelectAll;
  end else begin
    View1.Controller.ClearSelection;
  end;
end;

procedure TFrmKwKcSel.CkkListBox1ClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
begin
  inherited;
  btnFresh.Click;
end;

procedure TFrmKwKcSel.FreshKwList;  //刷新库位列表
var
  qKw:TADOQuery;
  Kw,sTxt:string;
  Itm:TcxCheckListBoxItem;
begin
  sTxt:=Trim(BoxSee.Text);
  qKw:=CreateAdoQ();
  try
    CkkListBox1.Items.BeginUpdate;
    CkkListBox1.Items.Clear;
    qKw.SQL.Add('SELECT DISTINCT 库位名称 FROM dbo.成品条码库位库存VIEW ');
    qKw.SQL.Add('WHERE (1=1) ');
    if sTxt<>'' then begin
      qKw.SQL.Add('   AND 库位名称 Like '+addYH('%'+sTxt+'%'));
    end;
    qKw.SQL.Add('ORDER BY 库位名称 ');
    qKw.Open;
    qKw.First;
    while not qKw.Eof do begin
      Kw:=Getss(qKw,'库位名称');
      if Kw='' then Kw:='空';
      Itm:=CkkListBox1.Items.Add;
      Itm.Text := Kw;
      Itm.Checked := False;
      qKw.Next;
    end;
    if qKw.IsEmpty and (sTxt<>'') then begin
      Itm:=CkkListBox1.Items.Add;
      Itm.Text := sTxt;
      Itm.Checked := False;
    end;
  finally
    CkkListBox1.Items.EndUpdate;
    qKw.Free;
  end;
end;

procedure TFrmKwKcSel.tmrOpenTimer(Sender: TObject);
begin
  inherited;
  tmrOpen.Enabled := False;
  FreshKwList; //刷新库位列表
end;

end.
