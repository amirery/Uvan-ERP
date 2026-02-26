unit SelBG_KPMx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, ADODB, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, ExtCtrls, AutoPnl, StdCtrls, Buttons, cxContainer,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar;

type
  TFrmSelBG_KPMx = class(TForm)
    GroupBox1: TGroupBox;
    Splitter1: TSplitter;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    FPHGC: TADOQuery;
    FPHGCs: TDataSource;
    View1FPH: TcxGridDBColumn;
    View1CJMC: TcxGridDBColumn;
    AutoPanel2: TAutoPanel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    AutoPanel3: TAutoPanel;
    AutoPanel4: TAutoPanel;
    AutoPanel5: TAutoPanel;
    ListBox1: TListBox;
    AutoPanel6: TAutoPanel;
    OneToR: TSpeedButton;
    allToR: TSpeedButton;
    OneToL: TSpeedButton;
    AlltoL: TSpeedButton;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    BGMX: TADOQuery;
    BGMXs: TDataSource;
    View2FPH: TcxGridDBColumn;
    View2BGFPH: TcxGridDBColumn;
    View2CJMC: TcxGridDBColumn;
    View2CPBH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2HGBM: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2SLDW: TcxGridDBColumn;
    View2DJ: TcxGridDBColumn;
    View2JE: TcxGridDBColumn;
    View2SGDJ: TcxGridDBColumn;
    View2SGJE: TcxGridDBColumn;
    View2TSJE: TcxGridDBColumn;
    View2CKVAT: TcxGridDBColumn;
    View2VATNo: TcxGridDBColumn;
    View2CGID: TcxGridDBColumn;
    View2HHCB: TcxGridDBColumn;
    View2ID: TcxGridDBColumn;
    Timer1: TTimer;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure OneToRClick(Sender: TObject);
    procedure allToRClick(Sender: TObject);
    procedure OneToLClick(Sender: TObject);
    procedure AlltoLClick(Sender: TObject);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure OkBtnClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
    SelList:TStrings;
    procedure OpenFPHGC;  //打开发票号工厂数据
    procedure OpenLinkBgMX;  //打开相关的报关明细
    procedure MyFPHGCAfterScroll(DataSet: TDataSet);
  public
    { Public declarations }
    initFPH,initGCMC:string;
    SelFPH,SelGCMC:string;
    aReValue:String; //存储函数的返回值
  end;

Function SelBGKPMX(var WXFPH:string;var GCMC:string):String;

var
  FrmSelBG_KPMx: TFrmSelBG_KPMx;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function SelBGKPMX(var WXFPH:string;var GCMC:string):String;
begin
  Result:='';
  with TFrmSelBG_KPMx.Create(nil) do begin
    initFPH:=WXFPH;
    initGCMC:=GCMC;
    if ShowModal=mrOk then begin
      WXFPH:=SelFPH;
      GCMC:=SelGCMC;
      Result:=aReValue; //存储函数的返回值
    end;
    Free;
  end;
end;

procedure TFrmSelBG_KPMx.OkBtnClick(Sender: TObject);
Var
  i:Integer;
  s:String;
begin
  If Not BGMX.Active Then Exit;
  If SelList.Count =0 Then Begin
    ShowMessage('请双击表格选择商品!');
    Exit;
  End;
  s:='';
  For i:=0 to SelList.Count-1 Do Begin
    If s<>'' Then s:=s+',';
    s:=S+SelList.Strings[i];
  End;
  aReValue:=S;            //返回ID列表
  ModalResult:=MrOK;
end;

procedure TFrmSelBG_KPMx.OneToRClick(Sender: TObject);
Var
  Id,Cpbh,KeyFld:String;
begin
  If BGMX.RecordCount = 0 Then Exit;
  Id:=InttoStr(BGMX.FieldByName('ID').asInteger);
  if BGMX.FindField('产品规格')<>nil then KeyFld:='产品规格'
  else if BGMX.FindField('产品名称')<>nil then KeyFld:='产品名称'
  else if BGMX.FindField('产品编号')<>nil then KeyFld:='产品编号'
  else KeyFld:=BGMX.Fields[0].FieldName;
  Cpbh:=Trim(BGMX.FieldByName(KeyFld).AsString);
  if Cpbh='' then Cpbh:=Trim(BGMX.FieldByName('产品规格').AsString);
  If SelList.IndexOf(Id)=-1 Then Begin
    SelList.Add(ID);
    ListBox1.Items.Add(Cpbh);
  End;
end;

procedure TFrmSelBG_KPMx.OpenFPHGC;  //打开发票号工厂数据
var
  orCond:string;
begin
  orCond:='';
  if Trim(initFPH)<>'' then begin
    if orCond<>'' then orCond:=orCond+' and ';
    orCond:=orCond+'(发票号='+addYH(initFPH)+')';
  end;
  if Trim(initGCMC)<>'' then begin
    if orCond<>'' then orCond:=orCond+' and ';
    orCond:=orCond+'((厂家名称='+addYH(initGCMC)+') or (厂家简称='+addYH(initGCMC)+'))';
  end;
  if orCond<>'' then orCond:=' and ('+orCond+')';

  with FPHGC do begin
    AfterScroll:=nil;
    if Active then Close;
    SQL.Clear;
    SQL.Add('Select Distinct A.发票号,A.厂家简称,A.厂家名称 ');
    SQL.Add(' From 明细数据二 A ');
    SQL.Add(' Left Join 信用证条款 B On A.发票号=B.发票号 ');
    SQL.Add(' Left Join (Select AA.发票号,AA.厂家简称,BB.发票号 as 发票号2,BB.工厂简称 as 厂家简称2 ');
    SQL.Add('		From 明细数据二 AA ');
     SQL.Add('		Left Join 开票通知 BB On AA.发票号=BB.发票号 and AA.厂家简称=BB.工厂简称) C On A.发票号=C.发票号 ');
     SQL.Add('		and A.厂家简称=C.厂家简称 ');
     SQL.Add('Where isnull(B.锁定,0)=1 ');
     SQL.Add('AND C.发票号2 is NULL ');
     SQL.Add('and C.厂家简称2 IS NULL ');
     SQL.Add('Order By A.发票号,A.厂家简称,A.厂家名称 ');
//    SQL.Text:='Select Distinct 发票号,厂家简称,厂家名称 From 明细数据二';
//    SQL.Add('Where (发票号+厂家简称 not in (Select 发票号+工厂简称 From 开票通知))');
//    SQL.Add(orCond);
//    SQL.Add(' and 发票号 in (Select 发票号 From 信用证条款 Where isnull(锁定,0)=1)');
//    SQL.Add('Order BY 发票号,厂家简称,厂家名称');
    try
      Open;
      AfterScroll:= MyFPHGCAfterScroll ;
      MyFPHGCAfterScroll(FPHGC);
    except
      CopyTo(SQL.Text);
      ShowADOCError();
    end;
  end;
end;

procedure TFrmSelBG_KPMx.OpenLinkBgMX;  //打开相关的报关明细
var
  TranSQL:string;
begin
  SelFPH:=Trim(FPHGC.FieldByName('发票号').AsString);
  SelGCMC:=Trim(FPHGC.FieldByName('厂家简称').AsString);

  TranSQL:='发票号='+addYH(SelFPH);
  TranSQL:=TranSQL+' and 厂家简称='+addYH(SelGCMC);
  ReplaceSQLSet(BGMX,TranSQL);
  try
    SelList.Clear;
    ListBox1.Clear;
    ListBox1.ItemIndex:=-1;
    BGMX.Open;
  except
    CopyTo(BGMX.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmSelBG_KPMx.allToRClick(Sender: TObject);
Var
  Id,Cpbh,KeyFld:String;
  Mark:TBookmark;
begin
  View2.ApplyDataSetFilterandOrder;
  If BGMX.RecordCount = 0 Then Exit;
  if BGMX.FindField('产品规格')<>nil then KeyFld:='产品规格'
  else if BGMX.FindField('产品名称')<>nil then KeyFld:='产品名称'
  else if BGMX.FindField('产品编号')<>nil then KeyFld:='产品编号'
  else KeyFld:=BGMX.Fields[0].FieldName;
  Mark:=BGMX.GetBookmark;
  BGMX.DisableControls;
  BGMX.First;
  while not BGMX.Eof do begin
    Id:=InttoStr(BGMX.FieldByName('ID').asInteger);
    Cpbh:=Trim(BGMX.FieldByName(KeyFld).AsString);
    if Cpbh='' then Cpbh:=Trim(BGMX.FieldByName('产品规格').AsString);
    If SelList.IndexOf(Id)=-1 Then Begin
      SelList.Add(ID);
      ListBox1.Items.Add(Cpbh);
    End;
    BGMX.Next;
  end;
  BGMX.First;
  if BGMX.BookmarkValid(Mark) then BGMX.GotoBookmark(Mark);
  BGMX.EnableControls;
end;

procedure TFrmSelBG_KPMx.OneToLClick(Sender: TObject);
var
  Idx:Integer;
begin
  Idx:=ListBox1.ItemIndex;
  if Idx=-1 then Exit;
  ListBox1.Items.Delete(Idx);
  SelList.Delete(Idx);
  If ListBox1.Items.Count>Idx then
    ListBox1.ItemIndex:=Idx
  else begin
    Dec(Idx);
    ListBox1.ItemIndex:=Idx ;
  end;
end;

procedure TFrmSelBG_KPMx.AlltoLClick(Sender: TObject);
begin
  SelList.Clear;
  ListBox1.Clear;
  ListBox1.ItemIndex:=-1;
end;

procedure TFrmSelBG_KPMx.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  OpenFPHGC;
end;

procedure TFrmSelBG_KPMx.View2CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KeyIdx:Integer;
  sID:string;
begin
  KeyIdx:=View2.GetItemIndex('ID');
  if KeyIdx=-1 then Exit;
  sID:=VariantAsString(AViewInfo.GridRecord.Values[KeyIdx]);
  if SelList.IndexOf(sID)<>-1 then begin
    ACanvas.Brush.Color:=clRed;
  end;
end;

procedure TFrmSelBG_KPMx.FormCreate(Sender: TObject);
begin
  SelList:=TStringList.Create;
  cxDateEdit1.Date := GoMonth(Date,BackMons) ;
  cxDateEdit2.Date := Date;
end;

procedure TFrmSelBG_KPMx.FormDestroy(Sender: TObject);
begin
  FreeAndNil(SelList);
end;

procedure TFrmSelBG_KPMx.MyFPHGCAfterScroll(DataSet: TDataSet);
begin
  OpenLinkBgMX;  //打开相关的报关明细
end;

end.
