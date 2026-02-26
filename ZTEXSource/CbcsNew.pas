unit CbcsNew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxDropDownEdit, cxMRUEdit, cxContainer,
  cxTextEdit, cxMaskEdit, cxCalendar, Buttons, StdCtrls, AutoPnl, cxPC, ADODB,
  Menus, RM_class, RM_view, RM_dset, RM_dbset, cxGridCustomPopupMenu,
  cxGridPopupMenu, Mask, DBCtrls, AutoGrpBox;

type
  TFrmCbCsNew = class(TFrmBase)
    PnlLeft: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label14: TLabel;
    btnBtn: TSpeedButton;
    Label2: TLabel;
    Label1: TLabel;
    GoBtn: TSpeedButton;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    FphBox: TcxMRUEdit;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    Splitter1: TSplitter;
    PnlMain: TAutoPanel;
    PnlTTL: TAutoPanel;
    PnlBtm: TAutoPanel;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cdsBllList: TADOQuery;
    dsBllList: TDataSource;
    View1DDH: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1JGDW: TcxGridDBColumn;
    OpenTimer1: TTimer;
    View1PopMenu: TPopupMenu;
    SetGridMnu: TMenuItem;
    N2: TMenuItem;
    LoadGridMnu: TMenuItem;
    saveGridMnu: TMenuItem;
    cdsMLCB: TADOQuery;
    dsMLCB: TDataSource;
    cxTabSheet2: TcxTabSheet;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2DDH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2MF: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2HSDJ: TcxGridDBColumn;
    View2HSJE: TcxGridDBColumn;
    View2GX: TcxGridDBColumn;
    View2GCJC: TcxGridDBColumn;
    View2RKDH: TcxGridDBColumn;
    View2XH: TcxGridDBColumn;
    Level2: TcxGridLevel;
    RMMLCB: TRMDBDataSet;
    View2CPLX: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    Level3: TcxGridLevel;
    cdsFY: TADOQuery;
    dsFY: TDataSource;
    RMFY: TRMDBDataSet;
    View3Cate: TcxGridDBColumn;
    View3ZY: TcxGridDBColumn;
    View3RQ: TcxGridDBColumn;
    View3BB: TcxGridDBColumn;
    View3JE: TcxGridDBColumn;
    View3JSDW: TcxGridDBColumn;
    cdsTTL: TADOQuery;
    dsTTL: TDataSource;
    RMTTL: TRMDBDataSet;
    AutoGrpBox1: TAutoGrpBox;
    lbl1: TLabel;
    dbedt1: TDBEdit;
    lbl2: TLabel;
    dbedt2: TDBEdit;
    lbl3: TLabel;
    dbedt3: TDBEdit;
    lbl4: TLabel;
    dbedt4: TDBEdit;
    lbl5: TLabel;
    dbedt5: TDBEdit;
    lbl6: TLabel;
    dbedt6: TDBEdit;
    procedure OpenTimer1Timer(Sender: TObject);
    procedure SetGridMnuClick(Sender: TObject);
    procedure LoadGridMnuClick(Sender: TObject);
    procedure saveGridMnuClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Splitter1Moved(Sender: TObject);
    procedure btnBtnClick(Sender: TObject);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cxGrid2Enter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure GoBtnClick(Sender: TObject);
    procedure FphBoxPropertiesCloseUp(Sender: TObject);
  private
    { Private declarations }
    FocusView:TcxGridDBTableView;
    FThisDDH:string;
    FDisRun:Boolean;
    function CutDDHsub(sDDH:string):string;   //裁掉订单号的分支编号
    procedure OpenDDHList;  //打开订单号列表
    procedure OpenBillTTL(sDDH:string);   //打开订单汇总总成本
    procedure OpenBillCost(sDDH:string);  //打开订单号对应的成本数据
    procedure OpenBillFY(sDDH:string);  //打开订单号对应的费用数据
    procedure AddIfEmptyLX(sLx:String);  //如果没有数据增加空行
    procedure AddIfEmptyFYLX(sLx:String);  //如果费用没有数据增加空行

    procedure SetThisDDH(const Value:string);
  public
    { Public declarations }
    property ThisDDH:string read FThisDDH write SetThisDDH;
  end;

var
  FrmCbCsNew: TFrmCbCsNew;

implementation

uses Sv_Data, MyPublic, Values, DateUtils, MxEditGrid_Set, PreviewForm;

{$R *.dfm}

{ TFrmCbCsNew }

procedure TFrmCbCsNew.btnBtnClick(Sender: TObject);
begin
  inherited;
  OpenDDHList; //打开订单号列表
end;

function TFrmCbCsNew.CutDDHsub(sDDH: string): string;  //裁掉订单号的分支编号
var
  vDDH:string;
  Pat:Integer;
begin
  vDDH:=sDDH;
  Pat := Pos('-',sDDH);
  if Pat>0 then begin
    vDDH := Copy(sDDH,1,Pat-1);
  end;
  Result := vDDH;
end;

procedure TFrmCbCsNew.cxGrid1Enter(Sender: TObject);
begin
  inherited;
  FocusView := View1;
end;

procedure TFrmCbCsNew.cxGrid2Enter(Sender: TObject);
begin
  inherited;
  FocusView := View2;
end;

procedure TFrmCbCsNew.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCbCsNew.FormCreate(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Date := GoMonth(Date,-1);
  cxDateEdit2.Date := Date;
end;

procedure TFrmCbCsNew.FormShow(Sender: TObject);
var
  LeftWid:string;
begin
  inherited;
  cxPage1.ActivePageIndex := 0 ;
  LeftWid := GetINI(Self.ClassName,'LeftWidth','');
  if StrToIntDef(LeftWid,0)>0 then begin
    PnlLeft.Width := StrToIntDef(LeftWid,0);
  end;
  FreshComboBox(FphBox.Properties.Items,'订单号表','订单号');
end;

procedure TFrmCbCsNew.FphBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if Trim(FphBox.Text)<>'' then begin
    GoBtn.Click;
  end;
end;

procedure TFrmCbCsNew.GoBtnClick(Sender: TObject);
var
  Flds:string;
begin
  Flds := GetMXListFields(stCBCS,'订单号表');
  if Flds='*' then Flds := '订单号,客户订单号,日期,客户简称,产品名称,数量,工厂交期,加工单位';
  if cdsBllList.Active then cdsBllList.Close;
  cdsBllList.SQL.Clear;
  cdsBllList.SQL.Add('Select '+ Flds +' From 订单号表 ');
  cdsBllList.SQL.Add('Where (1=1) ');
  if Trim(FphBox.Text)<>'' then begin
    cdsBllList.SQL.Add('  and 订单号 Like '+addYH('%'+Trim(FphBox.Text)+'%'));
  end;
  cdsBllList.SQL.Add('Order By 订单号 ');
  try
    FDisRun := True;
    cdsBllList.Open;
    FDisRun:= False;
    cdsBllList.First;
    OpenBillCost(GetSS(cdsBllList,'订单号'));  //打开订单号对应的成本数据
  except
    FDisRun := False;
    CopyTo(cdsBllList.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmCbCsNew.LoadGridMnuClick(Sender: TObject);
begin
  inherited;
  if Assigned(FocusView)=False then begin
    MessageError('请先单击要设置的表格');
    Exit;
  end;
  if FocusView = View1 then LoadMxGridView(stCBCS,'订单号表',View1)
  else if FocusView = View2 then LoadMxGridView(stRKD,'面料',View2);
end;

procedure TFrmCbCsNew.OpenDDHList; //打开订单号列表
var
  Flds:string;
begin
  Flds := GetMXListFields(stCBCS,'订单号表');
  if Flds='*' then Flds := '订单号,客户订单号,日期,客户简称,产品名称,数量,工厂交期,加工单位';
  if cdsBllList.Active then cdsBllList.Close;
  cdsBllList.SQL.Clear;
  cdsBllList.SQL.Add('Select '+ Flds +' From 订单号表 ');
  cdsBllList.SQL.Add('Where (1=1) ');
  if YearOf(cxDateEdit1.Date)>1910 then begin
    cdsBllList.SQL.Add('  and CONVERT(varchar(8),日期,112)>=' + AddYH(cxDateEdit1.Date) );
  end;
  if YearOf(cxDateEdit2.Date)>1910 then begin
    cdsBllList.SQL.Add('  and CONVERT(varchar(8),日期,112)<=' + AddYH(cxDateEdit2.Date) );
  end;
  cdsBllList.SQL.Add('Order By 订单号 ');
  try
    FDisRun := True;
    cdsBllList.Open;
    FDisRun:= False;
    cdsBllList.First;
    OpenBillCost(GetSS(cdsBllList,'订单号'));  //打开订单号对应的成本数据
  except
    FDisRun := False;
    CopyTo(cdsBllList.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmCbCsNew.OpenBillCost(sDDH: string);   //打开订单号对应的成本数据
var
  Flds:string;
  mxTbl:string;
begin
  if SameText('ZTEX',DefaDataBase)=True then begin
    mxTbl := '入库单';
  end else begin
    mxTbl := '出库单';
  end;
  sDDH := CutDDHsub(sDDH);  //裁掉订单号的分支编号
  if SameText(ThisDDH,sDDH)=True then Exit;   //如果打开的订单号重复
  ThisDDH := sDDH;
  OpenBillTTL(sDDH);  //打开订单汇总总成本
  Flds := GetMXListFields(stRKD,'成本','Dtl.');
  if Flds='*' then Flds := 'Dtl.订单号,Dtl.产品名称,Dtl.产品规格,Dtl.门幅,Dtl.数量,Dtl.含税单价,Dtl.含税金额,Dtl.工序,Dtl.工厂简称,Dtl.入库单号,Dtl.序号 ';
  if Pos('产品类型',Flds)=0 then begin
    Flds := 'Hdr.产品类型,'+Flds;
  end;
  Flds := '(Case Hdr.产品类型 WHEN ''面料'' THEN ''01'' WHEN ''辅料'' THEN ''02'' WHEN ''成品'' THEN ''03'' ELSE ''99'' END) as 大类,' + Flds;
  with cdsMLCB do begin
    if Active then Close;
    DSQL.Clear;
    DSQL.Add('Select '+ Flds);
    DSQL.Add('From 入库单明细 Dtl ');
    DSQL.Add('Left Join 入库单 Hdr on Dtl.入库单号=Hdr.入库单号 ');
    DSQL.Add('Where (1=1) ');
//    DSQL.Add('    and Hdr.产品类型 in (''面料'',''辅料'',''成品'') ');
    DSQL.Add('  and (Dtl.订单号='+AddYH(sDDH)+' OR Dtl.订单号 Like '+addYH(sDDH+'-%')+')' );
    DSQL.Add('  Order By 大类 ');
    
    SQL.Text := StringReplace(DSQL.Text,'入库单',mxTbl,[rfReplaceAll, rfIgnoreCase]);
    try
      Open;
      AddIfEmptyLX('面料');
      AddIfEmptyLX('辅料');
      AddIfEmptyLX('成品');

    except
      CopyTo(SQL.Text);
      ShowADOCError();
    end;
    View2CPLX.GroupIndex := 0 ;
    View2.DataController.Groups.FullExpand;

  end;
  OpenBillFY(sDDH);  //打开订单号对应的费用数据
end;

procedure TFrmCbCsNew.AddIfEmptyLX(sLx: String);
begin
  if cdsMLCB.Active=False then Exit;
  if cdsMLCB.Locate('产品类型',sLx,[])=False then begin
    cdsMLCB.Append;
    SampleData(cdsMLCB,'产品类型',sLx);
    if cdsMLCB.FindField('产品名称')<>nil then begin
      SampleData(cdsMLCB,'产品名称','['+sLx+']无数据!');
    end;
    if cdsMLCB.State in [dsInsert,dsEdit] then cdsMLCB.Post;
  end;
end;

procedure TFrmCbCsNew.OpenBillFY(sDDH: string);  //打开订单号对应的费用数据
begin
  sDDH := CutDDHsub(sDDH);
  With cdsFY do begin
    if Active then Close;
    SQL.Clear;
    SQL.Add('Select ''运费'' as 大类,费用名称 as 摘要,日期,''RMB'' as 币别,金额,货代名称 as 结算单位 ');
    SQL.Add('From 发票费用明细 ');
    SQL.Add('Where 订单号 like ' + AddYH(sDDH+'%'));
    SQL.Add('UNION ALL ');
    SQL.Add('Select ''费用'' as 大类,摘要,日期,支付币别 as 币别,支付金额 as 金额,领款单位 as 结算单位 ');
    SQL.Add('From 领款报销 ');
    SQL.Add('Where 订单号 like ' + AddYH(sDDH+'%'));
    try
      Open;
      AddIfEmptyFYLX('运费');  //如果费用没有数据增加空行
      AddIfEmptyFYLX('费用');  //如果费用没有数据增加空行
    except
      CopyTo(SQL.Text);
      ShowADOCError();
    end;
  end;
end;

procedure TFrmCbCsNew.OpenBillTTL(sDDH: string);  //打开订单汇总总成本
begin
  if cdsTTL.Active then cdsTTL.Close;
  with cdsTTL.SQL do begin
    Clear;
    Add('Select * From 订单总成本汇总View ');
    Add('Where 订单号='+addYH(CutDDHsub(sDDH)) );
  end;
  Try
    cdsTTL.Open;
  except
    CopyTo(cdsTTL.SQL.Text);
    ShowADOCError();
  End;
end;

procedure TFrmCbCsNew.AddIfEmptyFYLX(sLx: String);  //如果费用没有数据增加空行
begin
  if cdsFY.Active=False then Exit;
  Exit;
  if cdsFY.Locate('大类',sLx,[])=False then begin
    cdsFY.Append;
    if cdsFY.FindField('大类')<>nil then begin
      SampleData(cdsFY,'大类',sLx);
    end;
    if cdsFY.FindField('摘要')<>nil then begin
      SampleData(cdsFY,'摘要','['+sLx+']无数据!');
    end;
    if cdsFY.State in [dsInsert,dsEdit] then cdsFY.Post;
  end;
end;

procedure TFrmCbCsNew.OpenTimer1Timer(Sender: TObject);
begin
  inherited;
  OpenTimer1.Enabled := False;
  LoadMxGridView(stCBCS,'订单号表',View1);
  LoadMxGridView(stRKD,'成本',View2);
  OpenDDHList; //打开订单号列表
end;

procedure TFrmCbCsNew.PrintBtnClick(Sender: TObject);
var
  sCap:string;
begin
  inherited;
  sCap := '订单成本';
  ViewReport(Self,sCap,sCap,'');
end;

procedure TFrmCbCsNew.saveGridMnuClick(Sender: TObject);
begin
  inherited;
  if Assigned(FocusView)=False then begin
    MessageError('请先单击要设置的表格');
    Exit;
  end;
  if FocusView = View1 then SaveMxGridView(stCBCS,'订单号表',View1)
  else if FocusView = View2 then SaveMxGridView(stRKD,'成本',View2);
end;

procedure TFrmCbCsNew.SetGridMnuClick(Sender: TObject);
begin
  inherited;
  if Assigned(FocusView)=False then begin
    MessageError('请先单击要设置的表格');
    Exit;
  end;
  if FocusView = View1 then SetBillMxGrid(stCBCS,'订单号表',View1)
  else if FocusView = View2 then SetBillMxGrid(stRKD,'成本',View2);
end;

procedure TFrmCbCsNew.SetThisDDH(const Value: string);
begin
  PnlTTL.Caption := Value+'订单成本明细';
  if FThisDDH=Value then Exit;
  FThisDDH := Value;
end;

procedure TFrmCbCsNew.Splitter1Moved(Sender: TObject);
begin
  inherited;
  SetINI(Self.ClassName,'LeftWidth',IntToStr(PnlLeft.Width),'');
end;

procedure TFrmCbCsNew.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if cdsBllList.Active=False then Exit;
  if cdsBllList.RecordCount=0 then Exit;
  if Assigned(AFocusedRecord)=False then Exit;
  OpenBillCost(GetSS(cdsBllList,'订单号'));
end;

procedure TFrmCbCsNew.View2CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  vv:Double;
begin
  inherited;
  Kdx := (Sender as TcxGridDBTableView).GetItemIndex('数量');
  if Kdx=-1 then Exit;
  vv:= VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
  if vv<0 then begin
    ACanvas.Font.Color := clRed;
  end;
end;

end.
