unit RKD_Edit;

interface

uses    
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDropDownEdit, cxCurrencyEdit, cxCalendar, cxDBEdit, cxCheckBox,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, TypePublic, Grids, DBGrids, Sign_RSFrame,
  ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmRkdEdit = class(TFrmBaseDtlEdt)
    View1DDH: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1PS: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    SHRQBox: TcxDBDateEdit;
    LblHtLx: TLabel;
    CPLxBox: TcxDBComboBox;
    FlashTimer: TTimer;
    N1: TMenuItem;
    SaveViewMnu: TMenuItem;
    LoadViewMnu: TMenuItem;
    SetViewMnu: TMenuItem;
    N2: TMenuItem;
    SetGridBtn: TSpeedButton;
    View1HXZWMC: TcxGridDBColumn;
    View1JSSL: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    Label3: TLabel;
    GSTTBox: TcxDBComboBox;
    KCDJBox: TcxDBCheckBox;
    View1JJFS: TcxGridDBColumn;
    View1TPS: TcxGridDBColumn;
    KLLBtn: TSpeedButton;
    View1CPBH: TcxGridDBColumn;
    View1HTSL: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    imSCCTDBtn: TSpeedButton;
    View1CFQ: TcxGridDBColumn;
    View1ZL: TcxGridDBColumn;
    btnTK: TSpeedButton;
    BtnZK: TSpeedButton;
    LabelCK: TLabel;
    StockBox: TcxDBComboBox;
    View1SLC: TcxGridDBColumn;
    InProductBtn: TSpeedButton;
    View1SKU: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FlashTimerTimer(Sender: TObject);
    procedure CPLxBoxEnter(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure CPLxBoxPropertiesCloseUp(Sender: TObject);
    procedure CPLxBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveViewMnuClick(Sender: TObject);
    procedure LoadViewMnuClick(Sender: TObject);
    procedure SetViewMnuClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure View1MCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JSSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PrintBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure KCDJBoxClick(Sender: TObject);
    procedure View1GXPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1InitEdit(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure AppRecBtnClick(Sender: TObject);
    procedure InportRecBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cdsDtlAfterScroll(DataSet: TDataSet);
    procedure KLLBtnClick(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure StockBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure imSCCTDBtnClick(Sender: TObject);
    procedure NewBtnClick(Sender: TObject);
    procedure btnTKClick(Sender: TObject);
    procedure BtnZKClick(Sender: TObject);
    procedure InProductBtnClick(Sender: TObject);
  private
    { Private declarations }
    FMxDataFromType:string;  //商品明细引用来源类型:采购合同/商品库
    FGysS:string;  //供应商列表
    FDdhs:string;  //订单号列表
    FCPLX:string;
    PMList:TStrings;
    FisKCBill:Boolean;    //是否是库存单据
    procedure SetCPLX(const Value:string);
    procedure SetisKCBill(const Value:Boolean);
    procedure SetKCDJStatus(isKC:Boolean);  //根据库存单据状态设置相关显示界面
    procedure SetDJJEColumn;   //设置单价金额列的可见状态
    function GetCGJGHTCanInSL(FromID,ThisID,sGX:string):Double;  //获取辅料合同可允许入的数量
    procedure InportFromCGHTorProduct(AddFirstRec:Boolean=False);  //从采购合同或产品表导入数据
    procedure InportFromNetProduct(AddFirstRec:Boolean=False);  //从网购产品表导入数据
    procedure InportFromCkdMX(AddFirstRec:Boolean=False);  //从出库单明细中导入数据
    procedure ImportFromKCMX;  //退库，从库存明细导入数据
    procedure ImportFromZKKCMX;  //转库，转库时生成1负1正的记录，从库存明细导入数据
  public
    { Public declarations }
    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务
    property CPLX:string read FCPLX write SetCPLX;
    property isKCBill:Boolean read FisKCBill write SetisKCBill;
  end;

var
  FrmRkdEdit: TFrmRkdEdit;

Procedure OpenRkd(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit;
                  MdiChild: Boolean = True;vDocType:string='入库单');

procedure GetZdyLastCKMC(var lastCK,lastCKmc,sCPlx:string;sTbl:string='入库单');  //获取制单员最后一次使用的仓库名称

implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClient, Product_New,
  PreviewForm, SelJcdtoRkd, Move_Rec, Set_MustInput, DsetOpr , Grid_Style, Sel_CommTbl, MxEditGrid_Set, Product_net,
  PassAuthon;

{$R *.DFM}

Procedure OpenRkd(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit;
                  MdiChild: Boolean = True;vDocType:string='入库单');
Begin
  FrmRkdEdit := TFrmRkdEdit.Create(Application);
  With FrmRkdEdit Do Begin
    DocType := vDocType;
    OpenNo := aOpenNO; //初始打开的入库单号
    BllState := aBllState; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmRkdEdit);
      if Screen.Width>=1280 then begin
        FrmRkdEdit.Width := Trunc(Screen.Width *4/5);
        FrmRkdEdit.Height := Trunc(Screen.Height *3/5);
        FrmRkdEdit.Left := (Screen.Width - FrmRkdEdit.Width-20) div 2;
        FrmRkdEdit.Top := (Screen.Height - FrmRkdEdit.Height-60) div 2;
      end;
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

procedure TFrmRkdEdit.AppRecBtnClick(Sender: TObject);
var
  LastDDH:string;
begin
  LastDDH := GetSS(cdsDtl,'订单号');
  cdsDtl.Append;
  DsetOpr.SampleData(cdsDtl,'订单号',LastDDH);
end;

procedure TFrmRkdEdit.BeforeReWriteDtlKey;
begin
  inherited;
  FGysS :='';
  FDdhs :='';
  PMList.Clear;
end;

procedure TFrmRkdEdit.btnTKClick(Sender: TObject);
begin
  inherited;
  ImportFromKCMX;  //退库，从库存明细导入数据
end;

procedure TFrmRkdEdit.BtnZKClick(Sender: TObject);
begin
  inherited;
  ImportFromZKKCMX;  //转库，转库时生成1负1正的记录，从库存明细导入数据
end;

procedure TFrmRkdEdit.OnReWriteDtlKey;
var
  GCJC,DDH,sPM,sBH,sGG,sYs:string;
begin
  inherited;
  GCJC := GetSS(cdsDtl,'工厂简称');
  DDH  := GetSS(cdsDtl,'订单号');
  sPM := GetSS(cdsDtl,'产品名称');
  if PMList.IndexOf(sPM)=-1 then PMList.Add(sPM);
  if Pos(GCJC,FGysS)=0 then begin
    if FGysS<>'' then FGysS := FGysS +';';
    FGysS := FGysS+ GCJC;
  end;
  if Pos(DDH,FDdhs)=0 then begin
    if FDdhs<>'' then FDdhs := FDdhs +';';
    FDdhs := FDdhs+ DDH;
  end;
  sBH:=GetSS(cdsDtl,'产品编号');
  if sBH='' then Begin
    sGG:=GetSS(cdsDtl,'产品规格');
    sYs:=GetSS(cdsDtl,'颜色');
    sBH:=AutoAddCPInfo(CPLX,sPM,sGG,sYs);   //自动增加产品信息,如果不存在话
    Sv_Data.SampleData(cdsDtl,'产品编号',sBH);
  End;

end;

procedure TFrmRkdEdit.AfterReWriteDtlKey;
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'工厂简称',FGysS);
  DsetOpr.SampleData(cdsMain,'订单号',FDdhs);
  DsetOpr.SampleData(cdsMain,'品名简述',ListToString(PMList));
end;

procedure TFrmRkdEdit.cdsDtlAfterScroll(DataSet: TDataSet);
var
  Kll:Boolean;
begin
  inherited;
  Kll := GetBB(cdsDtl,'可领料');
  KLLBtn.Down := Kll;
end;

procedure TFrmRkdEdit.cdsDtlBeforePost(DataSet: TDataSet);
var
  sDB:string;
begin
  inherited;
  sDB:=Copy(DefaDataBase,1,4);
  if SameText('PHDA',sDB)=False then begin
    DsetOpr.SampleData(cdsDtl,'结算数量',GETFF(cdsDtl,'数量')*GETFF(cdsDtl,'码尺')-GETFF(cdsDtl,'次品数量'),2);
  end;
  if SameText('按数量',GetSS(cdsDtl,'计价方式','按数量'))=True then begin
    DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end;
end;

procedure TFrmRkdEdit.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsDtl,'码尺',1);
end;

procedure TFrmRkdEdit.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  CPLX := GetSS(cdsMain,'产品类型');
  isKCBill := GetBB(cdsMain,'库存');
end;

procedure TFrmRkdEdit.cdsMainBeforePost(DataSet: TDataSet);
var
  ckBH,ckmc:string;
begin
  inherited;
  ckmc := Trim(GetSS(cdsMain,'仓库名称'));
  ckBH := GetFldValue('F_仓库列表','编码','仓库名称='+addYH(ckmc));
  DsetOpr.SampleData(cdsMain,'仓库',ckBH);
end;

procedure TFrmRkdEdit.cdsMainNewRecord(DataSet: TDataSet);
var
  lastCK,lastCKmc,sCPlx:string;
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'日期',Date);
  DsetOpr.SampleData(cdsMain,'送货日期',Date);
  DsetOpr.SampleData(cdsMain,'公司抬头',GetDefaGsInfo('简称'));
  DsetOpr.SampleData(cdsMain,'仓库','0001');

  GetZdyLastCKMC(lastCK,lastCKmc,sCPlx,'入库单');  //获取制单员最后一次使用的仓库名称


  DsetOpr.SampleData(cdsMain,'仓库',lastCK);
  DsetOpr.SampleData(cdsMain,'仓库名称',lastCKmc);
  DsetOpr.SampleData(cdsMain,'产品类型',sCPlx);
  DsetOpr.SampleData(cdsMain,'单据类型',DocType);
  CPLX:=sCPlx;
end;

procedure TFrmRkdEdit.CPLxBoxEnter(Sender: TObject);
begin
  inherited;
  FlashTimer.Enabled := False;
  CPLxBox.Style.BorderStyle := ebsUltraFlat;
  LblHtLx.Font.Color := clBlack;
end;

procedure TFrmRkdEdit.CPLxBoxPropertiesCloseUp(Sender: TObject);
begin
  CPLX := Trim(CPLxBox.Text);
  inherited;
end;

procedure TFrmRkdEdit.CPLxBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CPLX := VarToStrDef(DisplayValue,'');
end;

procedure TFrmRkdEdit.FlashTimerTimer(Sender: TObject);
begin
  inherited;
  if CPLxBox.Text<>'' then FlashTimer.Enabled := False;
  if (FlashTimer.Tag mod 2)=0 then begin
    CPLxBox.Style.BorderStyle:= ebsNone ;
    LblHtLx.Font.Color := clBlue;
  end else begin
    CPLxBox.Style.BorderStyle := ebsUltraFlat;
    LblHtLx.Font.Color := clBlack;
  end;
  FlashTimer.Tag := FlashTimer.Tag + 1;
end;

procedure TFrmRkdEdit.FormCreate(Sender: TObject);
begin
  PMList := TStringList.Create;
  inherited;
  MainTbl:='入库单';  //主表名
  DtlTbl:='入库单明细';  //明细表名
  KeyFld:='入库单号';  //主表主键字段名
end;

procedure TFrmRkdEdit.FormDestroy(Sender: TObject);
begin
  if Assigned(PMList) then PMList.Free;  
  inherited;
end;

procedure TFrmRkdEdit.FormShow(Sender: TObject);
begin
  inherited;
  SetGridBtn.Visible := IsManager;
  KCDJBox.Visible := IsManager or IsAdmin or IsCwMan Or (Pos('AllowRKDKC',PMenu)>0) ;
end;

function TFrmRkdEdit.GetCGJGHTCanInSL(FromID, ThisID, sGX: string): Double;  //获取辅料合同可允许入的数量
var
  Qry:TADOQuery;
  CanOut,KRsl,YCSL:Double;  //可出数量,可入数量,可溢出数量
begin
  Result := 0 ;
  if StrToIntDef(FromID,0)=0 then begin   //如果没有来源，则无限制
    Result := 9999999999;
    Exit;
  end;
  YCSL := GetFldValue('F_面料工序','入库溢出数','工序名称='+addYH(sGx),varDouble);
  if (YCSL=0) and SameText(DefaDataBase,'ZTEX') then Begin
    if SameText('白坯',sGX)=True then Begin
      YCSL := 200;  //白坯：允许大于合同数200米
    End else
    if SameText('染色',sGX) OR SameText('印花',sGX) OR  SameText('涂层',sGX) then Begin    //其他染色、印花、涂层布大于合同数100米
      YCSL := 100;
    End
  end;

  if StrToIntDef(FromID,0)=0 then FromID :='0';
  if StrToIntDef(ThisID,0)=0 then ThisID :='0';
  Qry:=TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select SUM(合同数量) as 合同数量,SUM(入库数量) as 入库数量,SUM(合同数量-入库数量) as 可入数量 From ( ');
    Qry.SQL.Add('	Select  SUM(ISNULL(数量,0)) as 合同数量,0 as 入库数量 From 采购加工合同明细 Where ID='+ FromID);
    Qry.SQL.Add('	union all ');
    Qry.SQL.Add('	Select 0 as 合同数量,SUM(ISNULL(结算数量,数量)) as 入库数量 From 入库单明细 ');
    Qry.SQL.Add('	Where FromID='+ FromID );
    Qry.SQL.Add('	and ID<>' + ThisID );
    Qry.SQL.Add(') Tbl ');
    try
      Qry.Open;
      KRSL := Qry.FieldByName('可入数量').AsFloat;
      CanOut := KRsl + YCSL;
      Qry.Close;
      Result := CanOut;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError('获取辅料合同可允许入的数量时出错:');
    end;  
  finally
    Qry.Free;
  end;

end;

function TFrmRkdEdit.GetNewKeyNo(OthTbl:string=''):string;
var
  sPY,sNo:string;
begin
  sPY := FormatDateTime('yy',Date);
  sNo := GetNextMaxNo(MainTbl,KeyFld,sPY,4);
  Result := sNo;
end;

procedure TFrmRkdEdit.imSCCTDBtnClick(Sender: TObject);
begin
  if SameText('成品',CPLX)=True then begin
    InportFromSCCTD(cdsDtl,True);  //从生产传递单导入数据
  end else begin
    MessageWarning('仅允许产品类型是成品，才允许导入！');
  end;
end;

procedure TFrmRkdEdit.InportFromCGHTorProduct(AddFirstRec:Boolean=False);  //从采购合同或产品表导入数据
var
  Hth,Ids,DDH,GcJC,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  if isKCBill then begin
    SelProduct(cdsDtl,True,True);
    Exit;
  end;
  DDH := GetSS(cdsDtl,'订单号');
  Cond := '(1=1)';
  if DDH<>'' then begin
    Cond := '订单号='+addYH(DDH);
  end;
  GcJC := GetSS(cdsDtl,'工厂简称');
  if GcJC<>'' then begin
    Cond := Cond + ' and 供方简称='+addYH(GcJC);
  end;
  if CPLX<>'' then begin
    if Cond<>'' then Cond := Cond +' and ';
    Cond := Cond + ' 合同类型 In (Select 合同类型 From F_采购加工合同类型 Where CHARINDEX('+ AddYH(CPLX) +',产品类型,1)>0) ';
  end;
  Hth := SelTbl('采购加工合同','合同号',Cond,'日期',
      '合同号,日期,合同类型,订单号,合计数量,交货日期,品名简述,供方简称,业务员名称');
  if Hth='' then Exit;
  Ids := SelCommTbl('采购加工合同明细','合同号='+AddYH(Hth),'合同号');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select Dtl.数量 as 合同数,Rk.已入库数,Hdr.订单号,Hdr.供方简称 as 工厂简称, Dtl.* From 采购加工合同明细 Dtl');
    Qry.SQL.Add('Left Join 采购加工合同 Hdr On Dtl.合同号=Hdr.合同号 ');
    Qry.SQL.Add('  Left Join (Select FromID,SUM(ISNULL(数量,0)) as 已入库数 FROM 入库单明细 ');
    Qry.SQL.Add('             Where FromID in '+Ids+' GROUP BY FromID ) RK ON Dtl.ID=RK.FromID ');
    Qry.SQL.Add('Where Dtl.ID in '+IDs);
    Qry.SQL.Add('Order By Dtl.合同号,Dtl.序号');

    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID;数量');
      DsetOpr.SampleData(cdsDtl,'数量',GetFF(Qry,'合同数')-GetFF(Qry,'已入库数'));
      DsetOpr.SampleData(cdsDtl,'合同数量',GetFF(Qry,'合同数'));
      DsetOpr.SampleData(cdsDtl,'来源类型','采购加工合同');
      DsetOpr.SampleData(cdsDtl,'FromID',Qry,'ID');
      DsetOpr.SampleData(cdsDtl,'来源合同号',Qry,'合同号');
      DsetOpr.SampleData(cdsDtl,'来源序号',Qry,'序号');
      DsetOpr.SampleData(cdsDtl,'计价方式',Qry,'计价方式');
//      GetHXPiC(cdsDtl,'花型图片',cdsDtl.FieldByName('产品编号').AsString);  //获取产品的图片
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmRkdEdit.InportFromCkdMX(AddFirstRec: Boolean);  // 从出库单明细中导入数据
var
  Hth,Ids,DDH,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  DDH := GetSS(cdsDtl,'订单号');
  Cond := '';
  if DDH<>'' then begin
    Cond := '订单号='+addYH(DDH);
  end;
  if CPLX<>'' then begin
    if Cond<>'' then Cond := Cond +' and ';
    Cond := Cond + '产品类型='+addYH(CPLX);
  end;
  Hth := SelTbl('出库单','出库单号',Cond,'日期',
      '出库单号,日期,订单号,工厂简称,产品类型,品名简述');
  if Hth='' then Exit;
  Ids := SelCommTbl('出库单明细','出库单号='+AddYH(Hth),'出库单号');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 出库单明细 ');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 出库单号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;对账标识;ID');
      DsetOpr.SampleData(cdsDtl,'来源类型','出库单');
      DsetOpr.SampleData(cdsDtl,'FromID',Qry,'ID');
      DsetOpr.SampleData(cdsDtl,'来源合同号',Qry,'出库单号');
      DsetOpr.SampleData(cdsDtl,'来源序号',Qry,'序号');
      DsetOpr.SampleData(cdsDtl,'计价方式',Qry,'计价方式');
//      GetHXPiC(cdsDtl,'花型图片',cdsDtl.FieldByName('产品编号').AsString);  //获取产品的图片
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;


procedure TFrmRkdEdit.InportFromNetProduct(AddFirstRec:Boolean=False);  //从网购产品表导入数据
var
  Cpbhs:string;
  Qry:TADOQuery;
begin
  Cpbhs := SelNetProduct('',True);  //选择网购产品编号,多选
  if Cpbhs='' then Exit;
  Qry := TAdoQuery.Create(Nil);
  Try
    Qry.Connection := SvData.Adoc;
    Qry.SQL.Add('Select * From 产品表网购表 ');
    Qry.SQL.Add('Where 网购产品编号 in ' + Cpbhs );
    Try
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        cdsDtl.Append;
        CopyRecord(Qry,cdsDtl,'');
        DsetOpr.SampleData(cdsDtl,'来源类型','网购商品');
        DsetOpr.SampleData(cdsDtl,'产品类别','网购商品');
        DsetOpr.SampleData(cdsDtl,'产品编号',Qry,'网购产品编号');
        DsetOpr.SampleData(cdsDtl,'客户产品编号',Qry,'绑定产品编号');
        DsetOpr.SampleData(cdsDtl,'产品名称',Qry,'花型中文名称');
        DsetOpr.SampleData(cdsDtl,'产品规格',Qry,'产品规格');
        DsetOpr.SampleData(cdsDtl,'颜色',Qry,'产品颜色');

        DsetOpr.SampleData(cdsDtl,'含税单价',Qry,'成本价');
        DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2);

        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
        Qry.Next;
      end;
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    except
      Copyto(Qry.SQL.text);
      ShowAdocError();
    end;
  finally
    Qry.Free;
  end;
end;


procedure TFrmRkdEdit.ImportFromKCMX;  //退库，从库存明细导入数据
var
  DDH,Ids,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin

  Cond := '产品类型='+addYH(CPLX);
  Cond := Cond + ' and ISNULL(OrgID,0)=0 ';    //不是退库的数据
  Cond := Cond + ' and 库存结余>0 ';
  DDH  := GetSS(cdsDtl,'订单号');
  if DDH<>'' then begin
    Cond := '订单号='+AddYH(DDH)+' and '+Cond;
  end;

  Ids := SelCommTbl('入库单明细View',Cond,'');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 入库单明细View ');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');
      DsetOpr.SampleData(cdsDtl,'OrgID',Qry,'ID');
      DsetOpr.SampleData(cdsDtl,'数量',GETFF(Qry,'库存结余')*-1);
      DsetOpr.SampleData(cdsDtl,'匹数',GETFF(Qry,'结余匹数')*-1);
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmRkdEdit.InportRecBtnClick(Sender: TObject);
var
  sDB,BindDDH:string;
begin
  if isKCBill then begin
    SelProduct(cdsDtl,True,True);
    Exit;
  end;
  if SameText('网购商品',CPLX)=True then begin
    InportFromNetProduct(True);  //从网购商品库中导入数据
  end;
  sDB:=Copy(DefaDataBase,1,4);
  if SameText('PHDA',sDB)=True then begin
    if CPLX='成品' then begin
      InportFromSCCTD(cdsDtl,True);  //从生产传递单导入数据
      Exit;
    end else begin
      BindDDH:=GetSS(cdsDtl,'订单号');
      ImportDataFromDED(cdsDtl,BindDDH); //从生产传递单_定额单中导入数据
      Exit;
    end;
  end else begin   //其他公司
    if SameText(FMxDataFromType,'商品库')=True then begin //采购合同/商品库
      SelProduct(cdsDtl,True,True);
    end else begin
      if SameText('成品',CPLX)=True then begin
        InportFromSCCTD(cdsDtl,True);  //从生产传递单导入数据
      end else begin
        InportFromCGHTorProduct(True);  //从采购合同或产品表导入数据
      end;
    end;
  end;
end;

procedure TFrmRkdEdit.KCDJBoxClick(Sender: TObject);
begin
  inherited;
  isKCBill := KCDJBox.Checked;
end;

procedure TFrmRkdEdit.KLLBtnClick(Sender: TObject);
var
  KLL:Boolean;
  sID:string;
begin
  if cdsDtl.Active=False then Exit;
  if cdsDtl.FindField('可领料')=nil then Exit;
  KLL := not GetBB(cdsDtl,'可领料');
  DsetOpr.SampleData(cdsDtl,'可领料',KLL);
  sID := GetSS(cdsDtl,'ID');
  if sID='' then Exit;
  RunSQL('Update 入库单明细 Set 可领料='+IIF(KLL,'1','0')+' Where ID='+sID );
end;

procedure TFrmRkdEdit.OpenTimerTimer(Sender: TObject);
var CommDefaLx:string;
begin
  inherited;
  CommDefaLx:= '采购合同';  //商品明细引用来源类型:采购合同/商品库
  if SameText('PHData',DefaDataBase)  OR SameText('YinTex',DefaDataBase) then begin
    CommDefaLx:='商品库';
  end;
  FMxDataFromType := Get_Prop('入库单商品明细引用来源类型',CommDefaLx);  //采购合同/商品库

  FreshComboBox(GSTTBox.Properties.Items,'公司名称','简称');
  FreshComboBox(CPLxBox.Properties.Items,'产品类别','一级');
  FreshComboBox(StockBox,'F_仓库列表','仓库名称','','编码');
  if Assigned(View1SLDW)=True then FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  if Assigned(View1GX)=True then FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_面料工序','工序名称','','工序编号');
  if Assigned(View1DDH)=True then View1DDH.Properties.OnButtonClick := DDHButtonClick;   //订单号
  if Assigned(View1DDH)=True then View1DDH.Properties.OnValidate := DDHValidate;         //订单号
  if Assigned(View1GCJC)=True then View1GCJC.Properties.OnButtonClick := GCJCButtonClick2;  //工厂简称
  if Assigned(View1GCJC)=True then View1GCJC.Properties.OnValidate := GCJCValidate;        //工厂简称
  OpenData(OpenNo);
  SetDJJEColumn;    //设置单价金额列的可见状态
  CPLX := Trim(CPLxBox.Text);
end;

procedure TFrmRkdEdit.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, VMail: String;
  sLst:TStrings;
  Idx:Integer;
Begin
  If Modi Then SaveBtn.Click;
  AddPrnTask(MainTbl,OpenNo);
  If cdsMain.Active=False Then Exit;
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  SetIni('中文名', cdsDtl.Name, DtlTbl, '');
  vGsMc := '';
  if cdsMain.FindField('本公司名称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  vCap := GetRptList(MainTbl,MainTbl);
  sLst := TStringList.Create;
  try
    SetStrToList(vCap,sLst);
    if SameText('ZTEX',DefaDataBase)=True then begin
      sLst.Strings[0] := MainTbl+'-'+ CPLX;
    end;
    vCap :='';
    for Idx := 0 to sLst.Count - 1 do begin
      if vCap<>'' then vCap := vCap +';';
      vCap := vCap + sLst[Idx];
    end;
  finally
    sLst.Free;
  end;
  vMail := '';
  ViewReport(Self, vCap, vCap, vMail, MainTbl, KeyFld, OpenNo,True);
end;

procedure TFrmRkdEdit.SetCPLX(const Value: string);
begin
  FlashTimer.Enabled := (Value='');
  if Value='' then begin    //如果没定义合同类型,全部不允许操作
    SetColor(Self,False);
    FlashTimer.Enabled := True;
  end else begin
    if (BllState in [btReadOnly]) or (DataCanEdit(Self,GetSS(cdsMain,'业务员名称'))=False) then begin
      SetColor(Self,False);
    end else begin
      SetColor(Self,True);
      if (SameText('辅料',Value)=True) and Assigned(View1CPGG) then begin
        View1CPGG.Options.Editing := True;
        if Assigned(View1CPGG.Styles.Content) then begin
          View1CPGG.Styles.Content.Color := clWhite;
          View1CPGG.Styles.Content.Font.Color := clBlack;
        end;
      end else begin
        View1CPGG.Options.Editing := False;
        if Assigned(View1CPGG.Styles.Content) then begin
          View1CPGG.Styles.Content.Color := $00EBC4A4;
          View1CPGG.Styles.Content.Font.Color := clDefault;
        end;
      end
    end;
  end;
  if FCPLX=Value then Exit;
  FCPLX := Value;
  if Value<>'' then begin
    LoadMxGridView(stRKD,Value,View1);  //根据产品类型刷新表格
    SetDJJEColumn;    //设置单价金额列的可见状态
  end;
end;

procedure TFrmRkdEdit.SetDJJEColumn;    //设置单价金额列的可见状态
var
  noVis:Boolean;   //不可见
  Idx:Integer;
begin
  noVis := (Pos('AllowRCKDDJJE',PMenu)=0) ;
  if SameText(FMxDataFromType,'商品库') then begin
    noVis := False
  end;
  if noVis=True then begin
    for Idx := View1.ColumnCount-1 downto 0 do begin
      if SameText('含税单价',View1.Columns[Idx].DataBinding.FieldName)=True then begin
        View1.Columns[Idx].Free;
        Continue;
      end;
      if SameText('含税金额',View1.Columns[Idx].DataBinding.FieldName)=True then begin
        View1.Columns[Idx].Free;
        Continue;
      end;
    end;
  end else begin
    View1.CreateColumnForFieldName('含税单价');
    View1.CreateColumnForFieldName('含税金额');
  end;
end;

procedure TFrmRkdEdit.SetisKCBill(const Value: Boolean);
begin
  KCDJBox.Checked := Value;
  SetKCDJStatus(Value);  //根据库存单据状态设置相关显示界面

  if FisKCBill=Value then Exit;
  FisKCBill := Value;
end;

procedure TFrmRkdEdit.SetKCDJStatus(isKC: Boolean);    //根据库存单据状态设置相关显示界面
begin
  if isKC then begin
    View1CPMC.Properties.ReadOnly := False;
    View1CPGG.Options.Editing := True;
    View1CPMC.Styles.Content.Color := clWhite;
    View1CPGG.Styles.Content.Color := clWhite;
//    if (View1.GetItemIndex('含税单价')=-1) then begin
//      View1DJ := View1.CreateColumn;
//      With View1DJ do begin
//        Name := 'View1DJ';
//        PropertiesClass :=TcxTextEditProperties;
//        View1DJ.Properties.OnValidate := View1DJPropertiesValidate ;
//        DataBinding.FieldName := '含税单价';
//        Width := 80 ;
//        Visible := True;
//      end;
//    end else begin
      if (View1.GetItemIndex('含税单价')<>-1) then
        View1.GetColumnByFieldName('含税单价').Visible := True;
//    end;
//    if (Assigned(View1JE)=False) and (View1.GetItemIndex('含税金额')=-1) then begin
//      View1JE := View1.CreateColumn;
//      With View1JE do begin
//        Name := 'View1JE';
//        PropertiesClass :=TcxCurrencyEditProperties;
//        TcxCurrencyEditProperties(View1JE.Properties).DisplayFormat := ',0.00;-,0.00';
//        DataBinding.FieldName := '含税金额';
//        Width := 80 ;
//        Visible := True;
//      end;
//    end else begin
      if (View1.GetItemIndex('含税金额')<>-1) then
        View1.GetColumnByFieldName('含税金额').Visible := True;
//    end;

  end else begin
    View1CPMC.Properties.ReadOnly := True;
    View1CPGG.Options.Editing := False;
    View1CPMC.Styles.Content.Color := $00EBC4A4;
    View1CPGG.Styles.Content.Color := $00EBC4A4;
    if Assigned(View1.GetColumnByFieldName('含税单价'))=True then begin
      View1.GetColumnByFieldName('含税单价').Visible := False;
    end;
    if Assigned(View1.GetColumnByFieldName('含税金额'))=True then begin
      View1.GetColumnByFieldName('含税金额').Visible := False;
    end;
  end;
end;

procedure TFrmRkdEdit.SetViewMnuClick(Sender: TObject);
begin
  inherited;
  SetBillMxGrid(stRKD,CPLx,View1);  //设置产品大类字段显示
end;

procedure TFrmRkdEdit.InProductBtnClick(Sender: TObject);
begin
  inherited;
  SelProduct(cdsDtl,True,True);
end;

procedure TFrmRkdEdit.StockBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ckbh,ckmc:string;
begin
  inherited;
  ckmc := VariantAsString(DisplayValue);
  ckbh := GetFldValue('F_仓库列表','编码','仓库名称='+addYH(ckmc));
  DsetOpr.SampleData(cdsMain,'仓库名称',ckmc);
  DsetOpr.SampleData(cdsMain,'仓库',ckbh);
end;

procedure TFrmRkdEdit.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if CPLX='' then Exit;
  SaveMxGridView(stRKD,CPLX,View1);
end;

procedure TFrmRkdEdit.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmRkdEdit.View1CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CPBH:string;
begin
  inherited;
  CPBH := VarToStr(DisplayValue);
  if CPBH='' then Exit;
  if FldValueExist('产品表','产品编号',CPBH)=False then begin
    ErrorText := Format('产品编号【%s】不存在！',[CPBH]);
    Error := True;
    Exit;
  end;
  DsetOpr.SampleData(cdsDtl,'产品编号',CPBH);
  WrtProductInfo(CPBH,cdsDtl,True,True);
end;

procedure TFrmRkdEdit.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmRkdEdit.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx1,Kdx2:Integer;
  Value:Variant;
  vv1,vv2:Double;
begin
  inherited;
  Kdx1 := View1.GetItemIndex('可领料');
  if Kdx1>0 then Begin
    Value := AViewInfo.GridRecord.Values[Kdx1];
    if toB(Value)=True then begin
      ACanvas.Brush.Color := clGreen;
    end;
  End;
  Kdx2 := View1.GetItemIndex('数量');
  if Kdx2>0 then Begin
    Value := AViewInfo.GridRecord.Values[Kdx2];
    if toF(Value)<0 then begin
      ACanvas.Font.Color := clRed;
    end;
  End;

  if AViewInfo.Item.DataBinding.FilterFieldName='结算数量' then begin
    Kdx1 := View1.GetItemIndex('数量');   //数量
    Kdx2:=AViewInfo.Item.Index;           //结算数量
    vv1:=VartoFloat(AViewInfo.GridRecord.Values[Kdx1]);
    vv2:=VartoFloat(AViewInfo.GridRecord.Values[Kdx2]);
    if vv2>vv1 then begin
      ACanvas.Brush.Color:=clRed;
    end;
  end;

end;

procedure TFrmRkdEdit.View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  VV:Double;
begin
  inherited;
  Fld := '含税单价';
  VV := VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv,4);
  if SameText('按数量',GetSS(cdsDtl,'计价方式','按数量'))=True then begin
    DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end;
end;

procedure TFrmRkdEdit.View1GXPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss,ddh:string;
begin
  inherited;
  ss := VarToStr(DisplayValue);
//  if SameText('白坯',ss) then begin
//    DsetOpr.SampleData(cdsDtl,'颜色',ss);
//  end;
  if SameText('ZTEX',DefaDataBase)=True then begin
    if SameText('面料',CPLX)=True then begin   //如果是面料,检查工序是否在面料计划中存在
      ddh := GetSS(cdsDtl,'订单号');
      if FldValueExist('面料计划明细View','工序',ss,'订单号='+addYH(DDH))=False then begin
        ErrorText := Format('面料计划"%s"中没有"%s"这一工序!',[ddh,ss]);
        Error := True;
      end;
    end;
  end;
end;

procedure TFrmRkdEdit.View1InitEdit(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
//var
//  KdxGx:Integer;
//  DDH:string;
begin
  inherited;
//  if SameText('面料',CPLX)=False then Exit;
//  KdxGx := View1.GetItemIndex('工序');
//  if KdxGx=-1 then Exit;
//  if AItem.Index<>KdxGx then Exit;
//  DDH := GetSS(cdsDtl,'订单号');
//  if DDH='' then Exit;
//  if Assigned(View1GX)=True then begin
//    if isKCBill = False then begin
//      FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'面料计划明细View','工序','订单号='+addYH(DDH));
//    end else begin
//      FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_面料工序','工序名称','','工序编号');
//    end;
//  end;
end;

procedure TFrmRkdEdit.View1JSSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,Jjfs:string;
  VV:Double;
begin
  inherited;
  Fld := '结算数量';
  VV := VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  Jjfs := GetSS(cdsDtl,'计价方式','按数量');
  if SameText(Jjfs,'按数量')=True then begin
    DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end;
end;

procedure TFrmRkdEdit.View1MCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  VV:Double;
begin
  inherited;
  Fld := '码尺';
  VV := VariantAsNumber(DisplayValue);
  if VV=0 then vv:=1;
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  DsetOpr.SampleData(cdsDtl,'结算数量',GETFF(cdsDtl,'数量')*GETFF(cdsDtl,'码尺')-GETFF(cdsDtl,'次品数量'),2);
  if SameText('按数量',GetSS(cdsDtl,'计价方式','按数量'))=True then begin
    DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end;
end;

procedure TFrmRkdEdit.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,Jjfs,FromID,ThisID,sMsg,sGX:string;     // CPBH,
  VV,AllowSL,MC,BaseSL,OutSL:Double;
begin
  inherited;
  Fld := '数量';
  VV := VariantAsNumber(DisplayValue);
//  CPBH := Copy(GetSS(cdsDtl,'产品编号'),1,2);
//  if (CPBH='20') OR (CPBH='30')  then Exit;      // 张会计：2017.07.15 产品编号是20和30开头的不用卡，10的保留原来的

  sGX := GetSS(cdsDtl,'工序');

  FromID := GetSS(cdsDtl,'FromID');
  ThisID := GetSS(cdsDtl,'ID');
  AllowSL := GetCGJGHTCanInSL(FromID,ThisID,sGX);  //获取辅料合同可允许入的数量
  BaseSL := AllowSL;
  if SameText(DefaDataBase,'ZTEX') then begin
    AllowSL := AllowSL ;   //其他入库无差额
  end else begin
    AllowSL := AllowSL ; // 9999999999;
  end;

  if AllowSL<VV then begin
    OutSL := VV - BaseSL;
    sMsg := '('+FromID+')['+CPLX+']目前最大允许入库数量为 ' + FloatToStr(AllowSL);
    sMsg := sMsg + #13 +'超出合同数量为:' + FloatToStr(OutSL);
    If GetPassAuthon('AllowSHYCLCLRK',sMsg)=False then begin    //获取主管身份认证是否通过 of
      ErrorText := sMsg;
      Error := True;
      Exit;
    end;
  end;

  DsetOpr.SampleData(cdsDtl,Fld,vv);
  MC := GetFF(cdsDtl,'码尺');
  if MC=0 then begin
    MC := 1;
    DsetOpr.SampleData(cdsDtl,'码尺',MC);
  end;
  DsetOpr.SampleData(cdsDtl,'结算数量',GETFF(cdsDtl,'数量')*GETFF(cdsDtl,'码尺')-GETFF(cdsDtl,'次品数量'),2);
  Jjfs := GetSS(cdsDtl,'计价方式','按数量');
  if SameText(Jjfs,'按数量')=True then begin
    DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
  end;
end;

procedure TFrmRkdEdit.LoadViewMnuClick(Sender: TObject);
begin
  inherited;
  if CPLX='' then begin
    MessageConfirmation('请先确定当前表格的产品类型');
    Exit;
  end;
  LoadMxGridView(stRKD,CPLX,View1);
  FGridMustSave := False;
end;

procedure TFrmRkdEdit.NewBtnClick(Sender: TObject);
begin
  inherited;
  CPLxBoxPropertiesCloseUp(CPLxBox);
end;

procedure TFrmRkdEdit.SaveBtnClick(Sender: TObject);
begin
  if GetSS(cdsMain,'仓库名称')='' then begin
    MessageError('仓库名称为空，禁止保存数据！');
    Exit;
  end;
  inherited;
end;

procedure TFrmRkdEdit.SaveViewMnuClick(Sender: TObject);
begin
  inherited;
  if CPLX='' then begin
    MessageConfirmation('请先确定当前表格的产品类型');
    Exit;
  end;
  SaveMxGridView(stRKD,CPLX,View1);
  FGridMustSave := False;
end;


procedure TFrmRkdEdit.ImportFromZKKCMX;  //转库，转库时生成1负1正的记录，从库存明细导入数据
var
  DDH,Ids,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin

  Cond := '产品类型='+addYH(CPLX);
  Cond := Cond + ' and ISNULL(OrgID,0)=0 ';    //不是退库/转库的数据
  Cond := Cond + ' and 库存结余>0 ';
  DDH  := GetSS(cdsDtl,'订单号');
  if DDH<>'' then begin
    Cond := '订单号='+AddYH(DDH)+' and '+Cond;
  end;

  Ids := SelCommTbl('入库单明细View',Cond,'');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 入库单明细View ');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');     //生成一条负数记录
      DsetOpr.SampleData(cdsDtl,'OrgID',Qry,'ID');
      DsetOpr.SampleData(cdsDtl,'数量',GETFF(Qry,'库存结余')*-1);
      DsetOpr.SampleData(cdsDtl,'匹数',GETFF(Qry,'结余匹数')*-1);
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      cdsDtl.Append;    //生成一条正数记录
      CopyRecord(Qry,cdsDtl,'序号;ID');
//      DsetOpr.SampleData(cdsDtl,'OrgID',Qry,'ID');
      DsetOpr.SampleData(cdsDtl,'数量',GETFF(Qry,'库存结余'));
      DsetOpr.SampleData(cdsDtl,'匹数',GETFF(Qry,'结余匹数'));
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;

      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure GetZdyLastCKMC(var lastCK,lastCKmc,sCPlx:string;sTbl:string='入库单');  //获取制单员最后一次使用的仓库名称
var
  Qry:TADOQuery;
begin
  if sTbl='' then sTbl:='入库单';

  Qry:=CreateAdoQ();
  try
     Qry.SQL.Add('SELECT TOP 1 产品类型,仓库,仓库名称,ID FROM '+sTBL);
     Qry.SQL.Add('WHERE 业务员名称='+addYH(PUserName));
     Qry.SQL.Add('ORDER BY ID DESC ');
     Qry.Open;
     lastCK:=GetSS(Qry,'仓库');
     lastCKmc:=GetSS(Qry,'仓库名称');
     sCPlx:=GetSS(Qry,'产品类型');
     if sCPlx='' then sCPlx:='面料';
     if lastCKmc='' then lastCKmc:=GetFldValue('F_仓库列表','仓库名称','');
     if lastCK='' then lastCK:=GetFldValue('F_仓库列表','编码','仓库名称='+addYH(lastCKmc));
     Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.
