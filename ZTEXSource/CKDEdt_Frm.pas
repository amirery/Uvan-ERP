unit CKDEdt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDropDownEdit, cxCurrencyEdit, cxCalendar, cxDBEdit, cxCheckBox,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, TypePublic, Sign_RSFrame,
  ComCtrls, cxListView, AutoGrpBox, ActnList, StdActns;


type
  TFrmCkdEdit = class(TFrmBaseDtlEdt)
    View1DDH: TcxGridDBColumn;
    View1CKXH: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1PS: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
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
    View1Hxzwmc: TcxGridDBColumn;
    View1JSSL: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    Label3: TLabel;
    GSTTBox: TcxDBComboBox;
    KCDJBox: TcxDBCheckBox;
    LabelCK: TLabel;
    View1QXDDH: TcxGridDBColumn;
    View1QXGCJC: TcxGridDBColumn;
    View1NetCPBH: TcxGridDBColumn;
    View1BINDCPBH: TcxGridDBColumn;
    View1CPDesp: TcxGridDBColumn;
    View1CPColor: TcxGridDBColumn;
    View1DJZL: TcxGridDBColumn;
    View1CPSXFL: TcxGridDBColumn;
    View1XBMH: TcxGridDBColumn;
    View1HXCX: TcxGridDBColumn;
    View1XBMS: TcxGridDBColumn;
    View1JYSJ: TcxGridDBColumn;
    View1CHPT: TcxGridDBColumn;
    View1CKJLX: TcxGridDBColumn;
    View1isCP: TcxGridDBColumn;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label5: TLabel;
    SCDDHBox: TcxDBTextEdit;
    Label6: TLabel;
    SCBMBox: TcxDBComboBox;
    View1CFQ: TcxGridDBColumn;
    View1ZL: TcxGridDBColumn;
    StockBox: TcxDBComboBox;
    View1SLC: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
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
    procedure View1JSSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1MCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PrintBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1GXPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1GCJCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1QXDDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1QXDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1QXGCJCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1QXGCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure SubmitBtnClick(Sender: TObject);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure View1CKJLXPropertiesCloseUp(Sender: TObject);
    procedure View1CKJLXPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormResize(Sender: TObject);
    procedure View1GCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure StockBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveBtnClick(Sender: TObject);
    procedure InportRecBtnClick(Sender: TObject);
    procedure cdsDtlAfterPost(DataSet: TDataSet);
    procedure View1CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FGysS:string;  //供应商列表
    FDdhs:string;  //订单号列表
    FCPLX:string;
    FFixCPLX:string;
    PMList:TStrings;
    FisKCBill:Boolean;    //是否是库存单据
    FCKD_Lx:TCKD_Lx;
    FoldDDH,FoldGCJC,FoldQxDDH, FoldGX, FoldQXGCJC:string;
    procedure SetCKD_Lx(const value:TCKD_Lx);
    procedure SetCPLX(const Value:string);
    procedure SetFixCPLX(const Value:string);
    procedure SetisKCBill(const Value:Boolean);
    function GetRkdCanOutSL(FromID,ThisID:String):Double;  //获取入库单可允许出的数量
    function GetCanOutSL(CPBH,ThisID,CKMC:String):Double;  //获取可允许出库的数量
    procedure ProceCpPrice(fromFirst:Boolean=False);  //处理出库单价
    procedure ImportFromRkMxView;  //从入库明细VIEW导入数据
    procedure ImportFromKcYEMx;  //从库存余额明细导入数据
    procedure ImportFromCPZL;  //从产品资料库引入数据
  public
    { Public declarations }
    procedure BeforeReWriteKeyNo; override; //保存里重新写主表关键值
    procedure CalcDataWithSL(vSL:Double);   //根据数量计算数据
    procedure OpenData(sOpenNo:string); override;   //打开数据
    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务
    property CPLX:string read FCPLX write SetCPLX;
    property FixCPLX:string read FFixCPLX write SetFixCPLX;
    property isKCBill:Boolean read FisKCBill write SetisKCBill;
    property CKD_LX:TCKD_Lx read FCKD_Lx write SetCKD_Lx;
  end;

var
  FrmCkdEdit: TFrmCkdEdit;

function OpenCKDEdt(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit;
                    MdiChild: Boolean = True;vCKD_Lx:TCKD_Lx=NM_CKD;vDocType:string='出库单'):TFrmCkdEdit;

implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClient, RKD_Edit,
  PreviewForm, SelJcdtoRkd, Move_Rec, Set_MustInput, DsetOpr , Grid_Style,
  Sel_CommTbl, MxEditGrid_Set, Show_Error, Product_New, Sel_DDH, KCCX3_frm;

{$R *.DFM}

function OpenCKDEdt(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit;
                    MdiChild: Boolean = True;vCKD_Lx:TCKD_Lx=NM_CKD;vDocType:string='出库单'):TFrmCkdEdit;
Begin
  FrmCkdEdit := TFrmCkdEdit.Create(Application);
  With FrmCkdEdit Do Begin
    DocType := vDocType;
    CKD_LX := vCKD_Lx;
    OpenNo := aOpenNO; //初始打开的出库单号
    BllState := aBllState; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmCkdEdit);
      if Screen.Width>=1920 then begin
        FrmCkdEdit.Width := Trunc(Screen.Width *4/5);
        FrmCkdEdit.Height := Trunc(Screen.Height *3/5);
        FrmCkdEdit.Left := (Screen.Width - FrmCkdEdit.Width-20) div 2;
        FrmCkdEdit.Top := (Screen.Height - FrmCkdEdit.Height-60) div 2;
      end;
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
  Result := FrmCkdEdit;
End;

procedure TFrmCkdEdit.BeforeReWriteDtlKey;
begin
  inherited;
  FGysS :='';
  FDdhs :='';
  PMList.Clear;
end;

procedure TFrmCkdEdit.BeforeReWriteKeyNo;
begin
  inherited;
  if SameText(CPLX,'网购商品')=True then begin
    if GetSS(cdsDtl,'出库价类型')='' then begin
      ShowMessage('网购商品必须录入出库价类型！');
      Abort;      
    end;
  end;
end;

procedure TFrmCkdEdit.CalcDataWithSL(vSL: Double);  //根据数量计算数据
var
  MC:Double;
begin
  DsetOpr.SampleData(cdsDtl,'数量',vSL);
  MC := GetFF(cdsDtl,'码尺');
  if MC=0 then begin
    MC := 1;
    DsetOpr.SampleData(cdsDtl,'码尺',MC);
  end;
  DsetOpr.SampleData(cdsDtl,'结算数量','数量','码尺',2,'*');
  DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
end;

procedure TFrmCkdEdit.OnReWriteDtlKey;
var
  GCJC,DDH,sPM:string;
begin
  inherited;
  GCJC := GetSS(cdsDtl,'工厂简称');
  DDH  := GetSS(cdsDtl,'订单号');
  sPM := GetSS(cdsDtl,'产品名称');
  if PMList.IndexOf(sPM)=-1 then PMList.Add(sPM);
  if (Pos(GCJC,FGysS)=0) and (Trim(GCJC)<>'') then begin
    if FGysS<>'' then FGysS := FGysS +';';
    FGysS := FGysS+ GCJC;
  end;
  if Pos(DDH,FDdhs)=0 then begin
    if FDdhs<>'' then FDdhs := FDdhs +';';
    FDdhs := FDdhs+ DDH;
  end;
end;

procedure TFrmCkdEdit.AfterReWriteDtlKey;
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'工厂简称',FGysS);
  DsetOpr.SampleData(cdsMain,'订单号',FDdhs);
  DsetOpr.SampleData(cdsMain,'品名简述',ListToString(PMList));
end;

procedure TFrmCkdEdit.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  FoldDDH := GetSS(cdsDtl,'订单号');
  FoldGCJC := GetSS(cdsDtl,'工厂简称');
  FoldQxDDH := GetSS(cdsDtl,'去向订单号');
  FoldGX := GetSS(cdsDtl,'工序');
  FoldQXGCJC := GetSS(cdsDtl,'去向工厂简称');
end;

procedure TFrmCkdEdit.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsDtl,'码尺',1);
  DsetOpr.SampleData(cdsDtl,'订单号',FoldDDH);
  DsetOpr.SampleData(cdsDtl,'工厂简称',FoldGCJC);
  DsetOpr.SampleData(cdsDtl,'去向订单号',FoldQxDDH);
  DsetOpr.SampleData(cdsDtl,'工序',FoldGX);
  DsetOpr.SampleData(cdsDtl,'去向工厂简称',FoldQXGCJC);
end;

procedure TFrmCkdEdit.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  CPLX := GetSS(cdsMain,'产品类型');
  isKCBill := GetBB(cdsMain,'库存');
end;

procedure TFrmCkdEdit.cdsMainBeforePost(DataSet: TDataSet);
var
  ckBH,ckmc:string;
begin
  inherited;
  ckmc := Trim(GetSS(cdsMain,'仓库名称'));
  ckBH := GetFldValue('F_仓库列表','编码','仓库名称='+addYH(ckMc));
  DsetOpr.SampleData(cdsMain,'仓库',ckBH);
  
  if GetSS(cdsMain,'单据状态')<>'出库' then begin
    DsetOpr.SampleData(cdsMain,'单据状态',IIF(CKD_LX IN [ML_LLD,FL_LLD,NET_LLD],'领料','出库'));
  end;
end;

procedure TFrmCkdEdit.cdsMainNewRecord(DataSet: TDataSet);
var
  lastCK,lastCKmc,sCPlx:string;
begin
  inherited;
  if CKD_LX in [ML_LLD,FL_LLD,NET_LLD,SALE_CKD_EN,SALE_CKD_CN] then begin
    DsetOpr.SampleData(cdsMain,'产品类型',FixCPLX);
    CPLX := FixCPLX;
  end;
  DsetOpr.SampleData(cdsMain,'日期',Date);
  DsetOpr.SampleData(cdsMain,'出货日期',Date);
  DsetOpr.SampleData(cdsMain,'公司抬头',GetDefaGsInfo('简称'));

  GetZdyLastCKMC(lastCK,lastCKmc,sCPlx,'出库单');  //获取制单员最后一次使用的仓库名称

  DsetOpr.SampleData(cdsMain,'仓库',lastCK);
  DsetOpr.SampleData(cdsMain,'仓库名称',lastCKmc);
  DsetOpr.SampleData(cdsMain,'产品类型',sCPlx);
  DsetOpr.SampleData(cdsMain,'单据类型',DocType);
  CPLX:=sCPlx;
end;

procedure TFrmCkdEdit.CPLxBoxEnter(Sender: TObject);
begin
  inherited;
  FlashTimer.Enabled := False;
  CPLxBox.Style.BorderStyle := ebsUltraFlat;
  LblHtLx.Font.Color := clBlack;
end;

procedure TFrmCkdEdit.CPLxBoxPropertiesCloseUp(Sender: TObject);
begin
  CPLX := Trim(CPLxBox.Text);
  inherited;
end;

procedure TFrmCkdEdit.CPLxBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  CPLX := VarToStrDef(DisplayValue,'');
end;

procedure TFrmCkdEdit.FlashTimerTimer(Sender: TObject);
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

procedure TFrmCkdEdit.FormCreate(Sender: TObject);
begin
  inherited;
  CKD_LX:= NM_CKD;
  PMList := TStringList.Create;
  MainTbl:='出库单';  //主表名
  DtlTbl:='出库单明细';  //明细表名
  KeyFld:='出库单号';  //主表主键字段名
end;

procedure TFrmCkdEdit.FormDestroy(Sender: TObject);
begin
  if Assigned(PMList) then PMList.Free;
  inherited;
end;

procedure TFrmCkdEdit.FormResize(Sender: TObject);
begin
  inherited;
  SetGridBtn.Left := CPLxBox.Left + CPLxBox.Width + 10 ;
end;

procedure TFrmCkdEdit.FormShow(Sender: TObject);
begin
  inherited;
  SetGridBtn.Visible := IsManager;
end;

function TFrmCkdEdit.GetCanOutSL(CPBH, ThisID,CKMC: String): Double;
var
  Qry:TADOQuery;
  CanOut:Double;
begin
  Result := 0 ;
  if Trim(CPBH)='' then begin
    MessageWarning('请先输入产品编号或先选择产品!');
    Exit;
  end;
  if StrToIntDef(ThisID,0)=0 then ThisID :='0';
  Qry:=TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select SUM(数量) as 可出库数量 FROM ');
    Qry.SQL.Add('	(Select 产品编号,ISNULL(数量,0) as 数量,ID FROM 入库单明细VIEW ');
    Qry.SQL.Add('	Where 产品编号=' + ADDYH(CPBH) );
    Qry.SQL.Add('	  and 仓库名称=' + ADDYH(CKMC) );
    Qry.SQL.Add('	UNION ALL ');
    Qry.SQL.Add('	Select 产品编号,ISNULL(数量,0)*-1 as 数量,ID FROM 出库单明细VIEW ');
    Qry.SQL.Add('	Where 产品编号=' + ADDYH(CPBH) );
    Qry.SQL.Add('	  and 仓库名称=' + ADDYH(CKMC) );
    Qry.SQL.Add('	  and ID<> '+ ThisID );
    Qry.SQL.Add('    ) TBL ');
    try
      Qry.Open;
      CanOut := Qry.FieldByName('可出库数量').AsFloat;
      Qry.Close;
      Result := CanOut;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError('查询可出库数时出错:');
    end;  
  finally
    Qry.Free;
  end;

end;

function TFrmCkdEdit.GetNewKeyNo(OthTbl:string):string;
var
  sPY,sNo:string;
begin
  sPY := FormatDateTime('yy',Date);
  sNo := GetNextMaxNo(MainTbl,KeyFld,sPY,4);
  Result := sNo;
end;

function TFrmCkdEdit.GetRkdCanOutSL(FromID, ThisID: String): Double; //获取入库单可允许出的数量
var
  Qry:TADOQuery;
  CanOut:Double;
begin
  Result := 0 ;
  if StrToIntDef(FromID,0)=0 then FromID :='0';
  if StrToIntDef(ThisID,0)=0 then ThisID :='0';
  Qry:=TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select SUM(入库数量) as 入库数量,SUM(出库数量) as 出库数量,SUM(入库数量-出库数量) as 可出数量 From ( ');
    Qry.SQL.Add('	Select  SUM(ISNULL(数量,0)) as 入库数量,0 as 出库数量 From 入库单明细 Where ID='+FromID );
    Qry.SQL.Add('	union all ');
    Qry.SQL.Add('	Select 0 as 入库数量,SUM(ISNULL(数量,0)) as 出库数量 From 出库单明细 ');
    Qry.SQL.Add('	Where FromID='+ FromID );
    Qry.SQL.Add('	and ID<>'+ ThisID );
    Qry.SQL.Add(') Tbl ');
    try
      Qry.Open;
      CanOut := Qry.FieldByName('可出数量').AsFloat;
      Qry.Close;
      Result := CanOut;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError('查询可出库数时出错:');
    end;  
  finally
    Qry.Free;
  end;
end;

procedure TFrmCkdEdit.ImportFromCPZL;   //从产品资料库引入数据
begin
  SelProduct(cdsDtl,True,True);
end;

procedure TFrmCkdEdit.ImportFromRkMxView;  //从入库明细VIEW导入数据
var
  DDH,Ids,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  if SameText('ZTEX',DefaDataBase)=True then begin
    isKCBill := GetBB(cdsMain,'库存');
    if SameText('网购商品',CPLX)=False then begin
      if isKCBill=False then begin
        DDH := GetSS(cdsDtl,'订单号');
        ShowError(DDH='','请选输入订单号!');
        Cond := '订单号='+AddYH(DDH)+' and 产品类型='+addYH(CPLX);
      end else begin
        Cond := 'ISNULL(库存,0)=1 and 产品类型='+addYH(CPLX);
      end;
    end else begin
      Cond := '产品类型='+addYH(CPLX);
    end;
  end else begin
    Cond := '产品类型='+addYH(CPLX);
  end;
  if (CKD_LX in [SALE_CKD_EN,SALE_CKD_CN]) then begin
    Cond := '(1=1)';
  end;

  Cond := Cond + ' and ISNULL(OrgID,0)=0 ';    //不是退库的数据
  Cond := Cond + ' and 库存结余>0 ';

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
      CopyRecord(Qry,cdsDtl,'序号;ID,工厂简称');
      if GetSS(cdsDtl,'产品名称')='' then Begin
        DsetOpr.SampleData(cdsDtl,'产品名称',cdsDtl,'花型中文名称');
      End;
      DsetOpr.SampleData(cdsDtl,'FromID',Qry,'ID');
      DsetOpr.SampleData(cdsDtl,'来源单号',Qry,'入库单号');
      DsetOpr.SampleData(cdsDtl,'来源序号',Qry,'序号');
      DsetOpr.SampleData(cdsDtl,'数量',Qry,'库存结余');
      DsetOpr.SampleData(cdsDtl,'匹数',Qry,'结余匹数');
      CalcDataWithSL(GetFF(cdsDtl,'数量'));  //根据数量计算数据
      ProceCpPrice;     //处理出库单价
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCkdEdit.ImportFromKcYEMx;  //从库存余额明细导入数据
var
  vCKMC:string;
begin
  vCKMC := GetSS(cdsMain,'仓库名称');
  SelCommMxFromKCCX3(vCKMC,cdsDtl);  //从库存查询3中引入商品明细数据
end;

procedure TFrmCkdEdit.InportRecBtnClick(Sender: TObject);
begin

  if SameText('ZTEX',DefaDataBase)=True then begin
    ImportFromRkMxView;  //从入库明细VIEW导入数据
  end else begin
    ImportFromKcYEMx;  //从库存余额明细导入数据
//    ImportFromCPZL;   //从产品资料库引入数据
  end;
end;

procedure TFrmCkdEdit.OpenData(sOpenNo: string);
var
  DJStat:string;
begin
  inherited;
  DJStat := GetSS(cdsMain,'单据状态');
  if (DJStat='出库') and (not (CKD_LX IN [NM_CKD,SALE_CKD_EN,SALE_CKD_CN])) then begin
    if Pos('已出库',Caption)=0 then begin 
      Caption := Caption+' [已出库]，不能修改!';
    end;
    SetColor(Self,False);
  end;
end;

procedure TFrmCkdEdit.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(GSTTBox.Properties.Items,'公司名称','简称');
  FreshComboBox(CPLxBox.Properties.Items,'产品类别','一级');
  FreshComboBox(SCBMBox.Properties.Items,'F_生产部门','生产部门');
  FreshComboBox(StockBox,'F_仓库列表','仓库名称','','编码');
  if Assigned(View1SLDW)=True then FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  if Assigned(View1GX)=True then FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_面料工序','工序名称','','工序编号');
  if Assigned(View1DDH)=True then View1DDH.Properties.OnButtonClick := DDHButtonClick;   //订单号
  if Assigned(View1DDH)=True then View1DDH.Properties.OnValidate := DDHValidate;         //订单号
  if Assigned(View1CHPT)=True then FreshComboBox(TcxComboBoxProperties(View1CHPT.Properties).Items,'F_销售平台','销售平台','','编码');

//  if Assigned(View1QXDDH)=True then View1QXDDH.Properties.OnButtonClick := DDHButtonClick;   //订单号
//  if Assigned(View1QXDDH)=True then View1QXDDH.Properties.OnValidate := DDHValidate;         //订单号

//  if Assigned(View1GCJC)=True then View1GCJC.Properties.OnButtonClick := GCJCButtonClick2;  //工厂简称
  if Assigned(View1GCJC)=True then View1GCJC.Properties.OnValidate := GCJCValidate;      //工厂简称
//  if Assigned(View1QXGCJC)=True then View1QXGCJC.Properties.OnButtonClick := GCJCButtonClick;  //工厂简称
//  if Assigned(View1QXGCJC)=True then View1QXGCJC.Properties.OnValidate := GCJCValidate;      //工厂简称
  OpenData(OpenNo);
  if (IsManager=False) and (IsCwMan=False) and (not (CKD_LX in [SALE_CKD_EN,SALE_CKD_CN])) then begin
    if Assigned(View1.GetColumnByFieldName('含税单价')) then View1.GetColumnByFieldName('含税单价').Free;
    if Assigned(View1.GetColumnByFieldName('含税金额')) then View1.GetColumnByFieldName('含税金额').Free;
  end;

  if CKD_LX in [SALE_CKD_EN,SALE_CKD_CN] then begin
    CPLxBox.Properties.Items.Clear;
    CPLxBox.Properties.Items.Add('成品外销');
    CPLxBox.Properties.Items.Add('成品内销');
    CPLxBox.ItemIndex := 0 ;
    SetColor(CPLxBox,True);
    CPLxBox.Enabled := True;
  end;

  PrintBtn.Enabled := True;  //强制可以打印
end;

procedure TFrmCkdEdit.PrintBtnClick(Sender: TObject);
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
    case CKD_LX of
      ML_LLD: sLst.Strings[0] := '领料单'+'-'+ CPLX;
      FL_LLD: sLst.Strings[0] := '领料单'+'-'+ CPLX;
      NET_LLD: sLst.Strings[0] := '领料单'+'-'+ CPLX;
      NM_CKD,SALE_CKD_EN,SALE_CKD_CN: begin
                if SameText('ZTEX',DefaDataBase)=True then begin
                  sLst.Strings[0] := MainTbl+'-'+ CPLX;
                end;
                RunSQL('Update 出库单 Set 单据状态=''出库'' Where 出库单号='+addYH(OpenNo));
                DsetOpr.SampleData(cdsMain,'单据状态','出库');
                Modi := False;
              end;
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

procedure TFrmCkdEdit.ProceCpPrice(fromFirst:Boolean=False);     //处理出库单价
var
  NetBH,CkjLx:string;
  CkDJ:Double;  //出库单价
  Mark:TBookmark;
begin
  if SameText(CPLX,'网购商品')=False then Exit;
  if cdsDtl.Active=False then Exit;
  Mark := cdsDtl.GetBookmark;
  if fromFirst then cdsDtl.First;
  while not cdsDtl.Eof do begin
    NetBH := GetSS(cdsDtl,'产品编号');
    CkjLx := GetSS(cdsDtl,'出库价类型');

    CkDJ := GetFldValue('产品表网购表',CkjLx,'网购产品编号='+addYH(NetBH),varDouble);

    DsetOpr.SampleData(cdsDtl,'含税单价',CkDJ,4);
    DsetOpr.SampleData(cdsDtl,'含税金额','含税单价','数量',2);
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    
    if fromFirst=False then Break;
    cdsDtl.Next;
  end;
  if fromFirst=True then begin
    if cdsDtl.BookmarkValid(Mark) and (cdsDtl.RecordCount>0) then
      cdsDtl.GotoBookmark(Mark)
    else
      cdsDtl.First;
  end;


end;

procedure TFrmCkdEdit.SetCKD_Lx(const value: TCKD_Lx);
begin
  if FCKD_Lx<>Value then FCKD_Lx := value;
  case FCKD_Lx of
    ML_LLD: begin
              Caption := '面料领料单编辑';
              TtlLbl.Caption := '面料领料单';
              FixCPLX := '面料';
            end;
    FL_LLD: begin
              Caption := '辅料领料单编辑';
              TtlLbl.Caption := '辅料领料单';
              FixCPLX := '辅料';
            end;
    NET_LLD: begin
              Caption := '网购商品领料单编辑';
              TtlLbl.Caption := '网购商品领料单';
              FixCPLX := '网购商品';
            end;
    NM_CKD: begin
              Caption := '出库单编辑';
              TtlLbl.Caption := '出库单';
            end;
    SALE_CKD_EN: begin
              Caption := '外销出库单编辑';
              TtlLbl.Caption := '外销出库单';
              FixCPLX := '成品外销';
            end;
    SALE_CKD_CN: begin
              Caption := '内销出库单编辑';
              TtlLbl.Caption := '内销出库单';
              FixCPLX := '成品内销';
            end;
  end;
end;

procedure TFrmCkdEdit.SetCPLX(const Value: string);
begin
  FlashTimer.Enabled := (Value='');
  if Value='' then begin    //如果没定义合同类型,全部不允许操作
    SetColor(Self,False);     //只读
    FlashTimer.Enabled := True;
  end else begin
    if (BllState in [btReadOnly]) then begin
      SetColor(Self,False);    //只读
    end else
    if BllState=btForceEdit then begin
      SetColor(Self,True);    //读写
    end else begin
      if DataCanEdit(Self,GetSS(cdsMain,'业务员名称',PuserName,False)) then begin
        SetColor(Self,True);  //读写
      end else begin
        SetColor(Self,False);  //只读
      end;
    end;
  end;
  LoadMxGridView(stCKD,Value,View1);  //根据产品类型刷新表格
  if SameText(Value,'网购商品') then begin
    View1.ShowColumnForFieldName('出货平台');
  end;
  if View1.GetItemIndex('出库价类型')<>-1 then begin
    View1.GetColumnByFieldName('出库价类型').Visible := SameText(Value,'网购商品');
  end;

  if SameText('成品外销',Value) or SameText('成品内销',Value) then begin
    if View1.GetColumnByFieldName('去向工厂简称')<>nil then
      View1.GetColumnByFieldName('去向工厂简称').Free;
     if View1.GetColumnByFieldName('工序')<>nil then
      View1.GetColumnByFieldName('工序').Free;
     if View1.GetColumnByFieldName('去向订单号')<>nil then
      View1.GetColumnByFieldName('去向订单号').Free;
    if View1.GetColumnByFieldName('工厂简称')<>nil then
      View1.GetColumnByFieldName('工厂简称').Caption := '客户简称';
  end;

  if FCPLX=Value then Exit;
  FCPLX := Value;
end;

procedure TFrmCkdEdit.SetFixCPLX(const Value: string);
begin
  if FFixCPLX<>Value then begin
    FFixCPLX := Value;
  end;
  if FixCPLX<>'' then begin
    CPLX := FFixCPLX;
    CPLxBox.Enabled := False;
  end;
end;

procedure TFrmCkdEdit.SetisKCBill(const Value: Boolean);
begin
  KCDJBox.Checked := Value;
  if FisKCBill=Value then Exit;
  FisKCBill := Value;
end;

procedure TFrmCkdEdit.SetViewMnuClick(Sender: TObject);
begin
  inherited;
  SetBillMxGrid(stCKD,CPLx,View1);  //设置产品大类字段显示
end;

procedure TFrmCkdEdit.StockBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ckbh,ckmc:string;
begin
  inherited;
  ckmc := VariantAsString(DisplayValue);
  ckbh := GetFldValue('F_仓库列表','编码','仓库名称='+addYH(ckMc));
  DsetOpr.SampleData(cdsMain,'仓库名称',ckmc);
  DsetOpr.SampleData(cdsMain,'仓库',ckBH);
end;

procedure TFrmCkdEdit.SubmitBtnClick(Sender: TObject);
begin
  SubmitMessage := Format('提交领料单[%s]',[OpenNo]);
  inherited;

end;

procedure TFrmCkdEdit.View1CKJLXPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  ProceCpPrice;     //处理出库单价
end;

procedure TFrmCkdEdit.View1CKJLXPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss:= VarToStr(DisplayValue);
  DsetOpr.SampleData(cdsDtl,'出库价类型',ss);
  ProceCpPrice;     //处理出库单价
end;

procedure TFrmCkdEdit.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if CPLX='' then Exit;
  SaveMxGridView(stCKD,CPLX,View1);
end;

procedure TFrmCkdEdit.View1CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Cpbh:string;
  Cnt:Integer;
begin
  inherited;
  Cpbh := VarToStr(DisplayValue);
  if Cpbh='' then Exit;
  DsetOpr.SampleData(cdsDtl,'产品编号',Cpbh);
  Cnt := GetRecCount('产品表','产品编号','产品编号='+addYH(Cpbh));
  if Cnt=0 then begin
    Cnt := GetRecCount('产品表','产品编号','产品编号 like '+addYH('%'+Cpbh+'%'));
    if Cnt=0 then Exit;
    Cpbh := SelProduct(cdsDtl,True,False,'产品编号 like '+addYH('%'+Cpbh+'%'));
    if Cpbh='' then Exit;
  end;
  WrtProductInfo(Cpbh,cdsDtl,True);
end;

procedure TFrmCkdEdit.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
//  inherited;
  InportRecBtn.Click;
end;

procedure TFrmCkdEdit.View1DDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,JC:string;
begin
  inherited;
  DDH := VarToStrDef(DisplayValue,'');
  DsetOpr.SampleData(cdsDtl,'订单号',VarToStrDef(DisplayValue,''));
  if Trim(cdsDtl.FieldByName('去向订单号').AsString)='' then begin
    DsetOpr.SampleData(cdsDtl,'去向订单号',VarToStrDef(DisplayValue,''));
  end;
  if (CKD_LX in [SALE_CKD_EN,SALE_CKD_CN]) then begin
    JC := GetFldValue('订单号表','客户简称','订单号='+ADDYH(DDH));
    DsetOpr.SampleData(cdsDtl,'工厂简称',JC);
  end;
end;

procedure TFrmCkdEdit.View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  VV:Double;
begin
  inherited;
  Fld := '含税单价';
  VV := VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv,4);
  DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
end;

procedure TFrmCkdEdit.View1GCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DT:TDataSet;
  Fld,JC,Cond:string;
begin
  Fld := '工厂简称';
  DT := cdsDtl;
  if SameText('成品外销',CPLX) or SameText('成品内销',CPLX) then begin
//    ShowMessage('0');
    JC := MySelClient('客户简称',0);
    if JC='' then Exit;
  end else begin
//    ShowMessage('1');
    JC := MySelClient('客户简称',1);
    if JC='' then Exit;
  end;
  DsetOpr.SampleData(DT,Fld,JC);
end;

procedure TFrmCkdEdit.View1GCJCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  DsetOpr.SampleData(cdsDtl,'工厂简称',VarToStrDef(DisplayValue,''));
  if Trim(cdsDtl.FieldByName('去向工厂简称').AsString)='' then begin
    DsetOpr.SampleData(cdsDtl,'去向工厂简称',VarToStrDef(DisplayValue,''));
  end;
end;

procedure TFrmCkdEdit.View1GXPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss := VarToStr(DisplayValue);
  DsetOpr.SampleData(cdsDtl,'工序',ss);
  if SameText('白坯',ss) then begin
    DsetOpr.SampleData(cdsDtl,'颜色',ss);
  end;
end;

procedure TFrmCkdEdit.View1JSSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  VV:Double;
begin
  inherited;
  Fld := '结算数量';
  VV := VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
end;

procedure TFrmCkdEdit.View1MCPropertiesValidate(Sender: TObject;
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
  DsetOpr.SampleData(cdsDtl,'结算数量','数量','码尺',2,'*');
  DsetOpr.SampleData(cdsDtl,'含税金额','结算数量','含税单价',2,'*');
end;

procedure TFrmCkdEdit.View1QXDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DT:TDataSet;
  Fld,DDH,Cond:string;
begin
  Fld := '去向订单号';
  DT := cdsDtl;
  Cond := ''; // 'CharIndex('+addYH(';'+PuserName+';')+',使用人员)>0';
  DDH := SelDDH('');
  if DDH='' then Exit;
  DsetOpr.SampleData(DT,Fld,DDH);

end;

procedure TFrmCkdEdit.View1QXDDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DT:TDataSet;
  Fld,DDH,Cond:string;
  Cnt:Integer;
begin
  Fld := '去向订单号';
  DT := cdsDtl;

  DDH := VarToStrDef(DisplayValue,'');
  if DDH='' then Exit;
  Cond := '订单号 Like '+addYH('%'+DDH+'%');
  Cnt := FldValueCount('订单号表',Cond);
  if Cnt=0 then begin
    ErrorText := '输入的订单号不存在,请重输!';
    Error := True;
    Exit;
  end else
  if Cnt>1 then begin
    DDH := SelDDH(VarToStrDef(DisplayValue,''));
  end else begin
    if FldValueExist('订单号表','订单号',DDH)=False then begin
      DDH := GetFldValue('订单号表','订单号',Cond);
    end;
  end;

  DsetOpr.SampleData(DT,Fld,DDH);

end;

procedure TFrmCkdEdit.View1QXGCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DT:TDataSet;
  Fld,JC,Cond:string;
begin
  Fld := '去向工厂简称';
  DT := cdsDtl;
  if SameText('成品外销',CPLX) or SameText('成品内销',CPLX) then begin
    JC := MySelClient('客户简称',0);
    if JC='' then Exit;
  end else begin
    JC := MySelClient('客户简称',1);
    if JC='' then Exit;
  end;
  DsetOpr.SampleData(DT,Fld,JC);
end;

procedure TFrmCkdEdit.View1QXGCJCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DT:TDataSet;
  Fld,JC,Cond:string;
begin
  JC := VarToStrDef(DisplayValue,'');
  if JC='' then Exit;
  if FldValueExist('客户表','客户简称',JC)=False then begin
    ErrorText := '输入的简称不存在,请重输!';
    Error := True;
    Exit;
  end;

  Fld := '去向工厂简称';
  DT := cdsDtl;
  DsetOpr.SampleData(DT,Fld,JC);
end;

procedure TFrmCkdEdit.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld,FromID,ThisID,Cpbh,Ckmc:string;
  VV,AllowSL:Double;
begin
  inherited;
  Fld := '数量';
  VV := VariantAsNumber(DisplayValue);
  if Get_Prop('出库时检查是否有足够库存','否')<>'否' then begin
    FromID := GetSS(cdsDtl,'FromID');
    ThisID := GetSS(cdsDtl,'ID');
    if StrToFloatDef(FromID,0)>0 then begin
      AllowSL := GetRkdCanOutSL(FromID,ThisID);  //获取入库单可允许出的数量
      if AllowSL<VV then begin
        ErrorText := '('+FromID+')目前最大允许出库数量为 ' + FloatToStr(AllowSL);
        Error := True;
        Exit;
        Abort;
      end;
    end else begin
      Cpbh := GetSS(cdsDtl,'产品编号');
      Ckmc := GetSS(cdsMain,'仓库名称');
      AllowSL := GetCanOutSL(CPBH,ThisID,CKMC);  //获取可允许出库的数量
      if AllowSL<VV then begin
        ErrorText := '('+FromID+')目前最大允许出库数量为 ' + FloatToStr(AllowSL);
        Error := True;
        Exit;
        Abort;
      end;
    end;
  end;
  CalcDataWithSL(vv);  //根据数量计算数据

end;

procedure TFrmCkdEdit.LoadViewMnuClick(Sender: TObject);
begin
  inherited;
  if CPLX='' then begin
    MessageConfirmation('请先确定当前表格的产品类型');
    Exit;
  end;
  LoadMxGridView(stCKD,CPLX,View1);
end;

procedure TFrmCkdEdit.SaveBtnClick(Sender: TObject);
begin
  if GetSS(cdsMain,'仓库名称')='' then begin
    MessageError('仓库名称为空，禁止保存数据！');
    Exit;
  end;
  inherited;
end;

procedure TFrmCkdEdit.SaveViewMnuClick(Sender: TObject);
begin
  inherited;
  if CPLX='' then begin
    MessageConfirmation('请先确定当前表格的产品类型');
    Exit;
  end;
  SaveMxGridView(stCKD,CPLX,View1);
end;

end.
