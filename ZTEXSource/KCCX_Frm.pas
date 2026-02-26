unit KCCX_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxPC, AutoPnl, VirtualTrees, DB,
  ADODB, StdCtrls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxGraphics, cxButtonEdit, Buttons, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, WideStrings, ComCtrls, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxImage, cxDBEdit, cxCheckBox, cxCurrencyEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, TypePublic;

type TSeeKind = (skHzb,skMxz);

type
  TFrmKCCx = class(TFrmBase)
    PnlMain: TAutoPanel;
    cdsMain: TADOQuery;
    OpenTimer1: TTimer;
    dsMain: TDataSource;
    CondGrp: TGroupBox;
    PnlCond: TAutoPanel;
    Label1: TLabel;
    cxDate1: TcxDateEdit;
    Label2: TLabel;
    cxDate2: TcxDateEdit;
    Label4: TLabel;
    GYSBox: TcxButtonEdit;
    Label5: TLabel;
    CPMCBox: TcxComboBox;
    Label6: TLabel;
    CPGGBox: TcxComboBox;
    Label7: TLabel;
    DDHBox: TcxTextEdit;
    Label8: TLabel;
    MFBox: TcxTextEdit;
    Label9: TLabel;
    Label10: TLabel;
    ColorBox: TcxTextEdit;
    PnlSee: TAutoPanel;
    SeeBtn: TBitBtn;
    MsgPnl: TAutoPanel;
    Label11: TLabel;
    pBar: TProgressBar;
    cxGridPopupMenu1: TcxGridPopupMenu;
    PrintBtn: TBitBtn;
    exitBtn: TBitBtn;
    CPLxBox: TcxComboBox;
    Label3: TLabel;
    CPBHBox: TcxComboBox;
    Label12: TLabel;
    HXMCBox: TcxComboBox;
    cdsPic: TADOQuery;
    TopPnl1: TAutoPanel;
    TopPnl2: TAutoPanel;
    Label13: TLabel;
    RbHzb: TRadioButton;
    RbMxz: TRadioButton;
    Label14: TLabel;
    Chk1: TCheckBox;
    Chk2: TCheckBox;
    Chk4: TCheckBox;
    Chk5: TCheckBox;
    Chk3: TCheckBox;
    Chk6: TCheckBox;
    Chk7: TCheckBox;
    Chk8: TCheckBox;
    SpeedButton1: TSpeedButton;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2LX: TcxGridDBColumn;
    View2RDH: TcxGridDBColumn;
    View2CDH: TcxGridDBColumn;
    View2RQ: TcxGridDBColumn;
    View2DDH: TcxGridDBColumn;
    View2GX: TcxGridDBColumn;
    View2GCJC: TcxGridDBColumn;
    View2CPLX: TcxGridDBColumn;
    View2CPLB: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2PS: TcxGridDBColumn;
    View2MF: TcxGridDBColumn;
    View2MC: TcxGridDBColumn;
    View2COLOR: TcxGridDBColumn;
    View2JKS: TcxGridDBColumn;
    View2CKS: TcxGridDBColumn;
    View2SLDW: TcxGridDBColumn;
    View2JCSL: TcxGridDBColumn;
    View2JCJE: TcxGridDBColumn;
    View2Memo: TcxGridDBColumn;
    View2MXID: TcxGridDBColumn;
    Level2: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsHzb: TADOQuery;
    dsHzb: TDataSource;
    View1BZM: TcxGridDBColumn;
    View1GYS: TcxGridDBColumn;
    View1CPLX: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1QCSL: TcxGridDBColumn;
    View1QCJE: TcxGridDBColumn;
    View1RKSL: TcxGridDBColumn;
    View1RKJE: TcxGridDBColumn;
    View1CKSL: TcxGridDBColumn;
    View1CKJE: TcxGridDBColumn;
    View1QMSL: TcxGridDBColumn;
    View1QMJE: TcxGridDBColumn;
    Chk9: TCheckBox;
    Chk10: TCheckBox;
    View1KC: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    Label_15: TLabel;
    GxBox: TcxComboBox;
    Label_16: TLabel;
    KcBox: TcxComboBox;
    View1QCPS: TcxGridDBColumn;
    View1RKPS: TcxGridDBColumn;
    View1CKPS: TcxGridDBColumn;
    View1QMPS: TcxGridDBColumn;
    Chk11: TCheckBox;
    View1BZ: TcxGridDBColumn;
    Label15: TLabel;
    BzBox: TcxTextEdit;
    cdsStock: TADOQuery;
    dsStock: TDataSource;
    LabelCK: TLabel;
    CKBox: TcxLookupComboBox;
    Chk12: TCheckBox;
    View1CK: TcxGridDBColumn;
    Label16: TLabel;
    SeeLxBox: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimer1Timer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure CondGrpDblClick(Sender: TObject);
    procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure MsgPnlDblClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure View2FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure View2DblClick(Sender: TObject);
    procedure GYSBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure RbHzbClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure cxPage1Change(Sender: TObject);
  private
    { Private declarations }
    FDisRun:Boolean;
    FSeeKind:TSeeKind;
    OldKHCPBH:string;
    procedure SetSeeKind(Value:TSeeKind);
    procedure ShowMsg;
    procedure HideMsg;
    procedure InitComBoBoxItems;
    procedure OpenHzData;  //打开汇总数据
    procedure OpenMxData;  //打开明细数据
    procedure AddDefineCond(SQL: TWideStrings;isQC:Boolean=False);  //加入定义的条件
    procedure AddDefineCond_InPut(SQL: TWideStrings;isQC:Boolean=False);  //加入输入的条件
    function GetGrpFld:string;  //返回分组字段列表
    function GetItmSign(dSet:TDataSet):string;  //获取标识码
    procedure CalcJcSLandJE;  //计算结存数量和金额
    procedure FreshHXPic(KhCPBh:string='');  //刷新产品图片
    procedure LoadDefaHzFld;  //还原汇总键字
  public
    { Public declarations }
    MainTblName:string;
    property SeeKind:TSeeKind read FSeeKind write SetSeeKind;
  end;

var
  FrmKCCx: TFrmKCCx;

implementation

uses
  Sv_Data, Values, MyPublic, DateUtils, PrintGrid, Printers, View_Pic, RKD_Edit, CKDEdt_Frm, SelClient;

{$R *.dfm}

procedure TFrmKCCx.View2CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  JcSL:Double;
begin
  inherited;
  Kdx := View1.GetItemIndex('结存数量');
  if Kdx=-1 then Exit;
  JcSL := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
  if JcSL<0 then begin
    ACanvas.Brush.Color := clRed;
  end;
end;

procedure TFrmKCCx.View2DblClick(Sender: TObject);
var
  Lx,Djh:string;
begin
  inherited;
  Lx := GetSS(cdsMain,'类型');
  if SameText('初',Lx) then begin

  end else
  if SameText('入',Lx) then begin
    Djh := GetSS(cdsMain,'入库单号');
    OpenRkd(Djh,cdsMain,btReadOnly);
  end else
  if SameText('出',Lx) then begin
    Djh := GetSS(cdsMain,'出库单号');
    OpenCKDEdt(Djh,cdsMain,btReadOnly);
  end;
end;

procedure TFrmKCCx.View2FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if AFocusedItem=nil then Exit;
  FreshHXPic();  //刷新产品图片
end;

procedure TFrmKCCx.VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
begin
  inherited;
  CPLxBox.Text := '';
  OpenMxData();
end;

procedure TFrmKCCx.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName := '库存流水表View';
  SeeKind := skHzb;
end;

procedure TFrmKCCx.FreshHXPic(KhCPBh: string);  //刷新产品图片
begin
  if SameText(OldKHCPBH,KhCPBh)=True then Exit;
  if (KhCPBh='') and cdsMain.Active then begin
    KhCPBh := GetSS(cdsMain,'客户产品编号');
  end;
  OldKHCPBH := Khcpbh ;
  if cdsPic.Active then cdsPic.Close;
  cdsPic.SQL.Clear;
  cdsPic.SQL.Add('Select 花型图片 From 产品表花型图片库 ');
  cdsPic.SQL.Add('Where  花型编号='+addYH(KhCPBh));
  cdsPic.Open;
end;

procedure TFrmKCCx.GYSBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  JC:string;
begin
  inherited;
  JC := MySelClient('客户简称',2);
  GYSBox.Text := JC ;
end;

procedure TFrmKCCx.HideMsg;
begin
  MsgPnl.Visible := False;
  MsgPnl.SendToBack;
end;

procedure TFrmKCCx.InitComBoBoxItems;
begin
  cxDate1.Date := MonFirstDay(Date);
  cxDate2.Date := Date;
  FreshComboBox(CPMCBox.Properties.Items,'库存流水表View','产品名称');
  FreshComboBox(CPGGBox.Properties.Items,'库存流水表View','产品规格');
  FreshComboBox(CPLxBox.Properties.Items,'产品类别','一级');
  FreshComboBox(CPBHBox.Properties.Items,'库存流水表View','客户产品编号');
  FreshComboBox(HXMCBox.Properties.Items,'库存流水表View','花型中文名称');
  FreshComboBox(GxBox.Properties.Items,'库存流水表View','工序');
  cdsStock.Open;
end;

procedure TFrmKCCx.LoadDefaHzFld;
var
  Idx:Integer;
  sChk,GrpFld:string;
  Cmp:TComponent;
  Chk:TCheckBox;
begin
  GrpFld := GetINI('库存查询','汇总关键字','System.ini');
  if GrpFld='' then Exit;
  GrpFld := ','+ GrpFld+',';
  for Idx := 1 to 12 do begin
    sChk := 'Chk'+Inttostr(Idx);
    Cmp := FindComponent(sChk);
    if Assigned(Cmp)=False then begin
      raise Exception.Create(Format('未发现控件%s',[sChk]));
    end;
    Chk := Cmp as TCheckBox;
    Chk.Checked := Pos(','+Chk.Caption+',',GrpFld)>0;
  end;
end;

procedure TFrmKCCx.MsgPnlDblClick(Sender: TObject);
begin
  inherited;
  HideMsg;
end;

procedure TFrmKCCx.OpenTimer1Timer(Sender: TObject);
begin
  inherited;
  OpenTimer1.Enabled := False;
  cxPage1.HideTabs := True;
  cxPage1.ActivePageIndex := 0 ;
  LoadDefaHzFld;
  InitComBoBoxItems;
  SeeBtn.Click;
  if (Pos('AllowRCKDDJJE',PMenu)=0) then begin
    if View1.GetColumnByFieldName('入库金额')<>nil then
      View1.GetColumnByFieldName('入库金额').Free;
    if View1.GetColumnByFieldName('出库金额')<>nil then
      View1.GetColumnByFieldName('出库金额').Free;
    if View1.GetColumnByFieldName('期末金额')<>nil then
      View1.GetColumnByFieldName('期末金额').Free;
  end;
end;

procedure TFrmKCCx.PrintBtnClick(Sender: TObject);
begin
  inherited;
  case cxPage1.ActivePageIndex of
    0: PrintGridView(View1,nil,'库存汇总表','',poLandscape);
    1: PrintGridView(View2,nil,'库存流水明细帐','',poLandscape);
  end;
end;

procedure TFrmKCCx.RbHzbClick(Sender: TObject);
begin
  inherited;
  case (Sender as TRadioButton).Tag of
    0: SeeKind := skHzb;
    1: SeeKind := skMxz;
  end;
end;

procedure TFrmKCCx.ShowMsg;
begin
  MsgPnl.ShowPnlCenter;
  MsgPnl.Visible := True;
  MsgPnl.BringToFront;
end;

procedure TFrmKCCx.SpeedButton1Click(Sender: TObject);
var
  GrpFld:string;
begin
  inherited;
  GrpFld := GetGrpFld;
  SetINI('库存查询','汇总关键字',GrpFld,'System.ini');
end;

procedure TFrmKCCx.SeeBtnClick(Sender: TObject);
var
  LxKeys:string;
  Idx:Integer;
  sChk:string;
  Cmp:TComponent;
  Chk:TCheckBox;
begin
  inherited;
  case SeeLxBox.ItemIndex of
    0: begin   //辅料
      LxKeys := ';产品名称;产品规格'; //;工厂简称;';
    end;
    1: begin    //面料
      LxKeys := ';工序;产品名称;产品规格;门幅;颜色;';
    end;
    2: begin   //成品
      LxKeys := ';产品名称;产品规格;颜色;产品编号;';
    end;
    3: begin  //半成品
      LxKeys := ';产品名称;产品规格;颜色;产品编号;';
    end;
    4: begin
      LxKeys := ';产品编号;产品名称;';
    end
    else begin    //默认为辅料
      LxKeys := ';产品名称;产品规格;工厂简称;';
    end;
  end;
  for Idx := 1 to 12 do begin
    sChk := 'Chk'+Inttostr(Idx);
    Cmp := FindComponent(sChk);
    if Assigned(Cmp)=False then Continue;
    Chk := Cmp as TCheckBox;
    Chk.Checked := Pos(';'+Chk.Caption+';',LxKeys)>0;
  end;
  
  case SeeKind of
    skHzb: OpenHzData;   //打开汇总数据
    skMxz: OpenMxData;  //打开数据;
  end;
end;

procedure TFrmKCCx.SetSeeKind(Value: TSeeKind);
begin
  if FSeeKind=Value then Exit;
  FSeeKind := Value;
  case Value of
    skHzb: begin
             if RbHzb.Checked=False then RbHzb.Checked := True;
             cxPage1.ActivePageIndex := 0;
             TopPnl2.Height := 30;
           end;
    skMxz: begin
             if RbMxz.Checked=False then RbMxz.Checked := True;
             cxPage1.ActivePageIndex := 1;
             TopPnl2.Height := 1 ;
           end;
  end;
end;

procedure TFrmKCCx.CondGrpDblClick(Sender: TObject);
var
  MinHeight:Integer;
begin
  inherited;
  MinHeight := 14 ;
  if CondGrp.Height<=MinHeight then begin
    CondGrp.Height := CondGrp.Tag;
  end else begin
    if CondGrp.Tag=0 then CondGrp.Tag := 90 ;
    CondGrp.Tag := CondGrp.Height ;
    CondGrp.Height := MinHeight ;
  end;
end;

procedure TFrmKCCx.AddDefineCond_InPut(SQL: TWideStrings;isQC:Boolean=False);  //加入输入的条件
begin
  with SQL do begin
    case SeeLxBox.ItemIndex of
      0: Add('  and 产品类型 Like '+addYH('辅料'));
      1: Add('  and 产品类型 Like '+addYH('面料'));
      2: Add('  and 产品类型 Like '+addYH('成品'));
      3: Add('  and 产品类型 Like '+addYH('半成品'));
      4: Add('  and 产品类型 Like '+addYH('网购商品'));
    end;

    if isQC=True then begin  //如果是定义期初查询条件
       Add('  and CONVERT(varchar(8),日期,112)<' + AddYH(FormatDateTime('yyyymmdd',cxDate1.Date)) );
    end else begin
      if YearOf(cxDate1.Date)>1900 then begin
        Add('  and CONVERT(varchar(8),日期,112)>=' + AddYH(FormatDateTime('yyyymmdd',cxDate1.Date)) );
      end;
      if YearOf(cxDate2.Date)>1900 then begin
        Add('  and CONVERT(varchar(8),日期,112)<=' + AddYH(FormatDateTime('yyyymmdd',cxDate2.Date)) );
      end;
    end;
    if Trim(GYSBox.Text)<>'' then begin
      Add('  and 工厂简称 Like '+addYH('%'+GYSBox.Text+'%'));
    end;
    if Trim(CKBox.Text)<>'' then begin
      Add('  and 仓库 Like '+addYH('%'+ VarToStrDef(CKBox.EditValue,'') +'%'));
    end;
    if Trim(CPMCBox.Text)<>'' then begin
      Add('  and 产品名称 Like '+addYH('%'+CPMCBox.Text+'%'));
    end;
    if Trim(CPGGBox.Text)<>'' then begin
      Add('  and 产品规格 Like '+addYH('%'+CPGGBox.Text+'%'));
    end;
    if Trim(DDHBox.Text)<>'' then begin
      Add('  and 订单号 Like '+addYH('%'+DDHBox.Text+'%'));
    end;
    if Trim(MFBox.Text)<>'' then begin
      Add('  and 门幅 Like '+addYH('%'+MFBox.Text+'%'));
    end;
    if Trim(CPLxBox.Text)<>'' then begin
      Add('  and 产品类型 Like '+addYH('%'+CPLxBox.Text+'%'));
    end;
    if Trim(ColorBox.Text)<>'' then begin
      Add('  and 颜色 Like '+addYH('%'+ColorBox.Text+'%'));
    end;
    if Trim(CPBHBox.Text)<>'' then begin
      Add('  and 客户产品编号 Like '+addYH('%'+CPBHBox.Text+'%'));
    end;
    if Trim(HXMCBox.Text)<>'' then begin
      Add('  and 花型中文名称 Like '+addYH('%'+HXMCBox.Text+'%'));
    end;
    if Trim(GxBox.Text)<>'' then begin
      Add('  and 工序 Like '+addYH('%'+GxBox.Text+'%'));
    end;
    if Trim(BzBox.Text)<>'' then begin
      Add('  and 备注 Like '+addYH('%'+BzBox.Text+'%'));
    end;
    case KcBox.ItemIndex of
      0:;
      1: Add('  and ISNULL(库存,0)=1');
      2: Add('  and ISNULL(库存,0)=0');
    end;
  end;
end;

procedure TFrmKCCx.AddDefineCond(SQL: TWideStrings;isQC:Boolean=False);   //加入定义的条件
begin
  AddDefineCond_InPut(SQL,isQC);  //加入输入的条件
end;

procedure TFrmKCCx.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cdsPic,'花型图片');
end;

procedure TFrmKCCx.cxPage1Change(Sender: TObject);
begin
  inherited;
  case cxPage1.ActivePageIndex of
    0: cxGridPopupMenu1.Grid := cxGrid1;
    1: cxGridPopupMenu1.Grid := cxGrid2;
  end;
end;

procedure TFrmKCCx.exitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;


procedure TFrmKCCx.OpenMxData;  //打开数据
var
  SQL1,SQL2:TWideStrings;
begin
  SQL1 := TWideStringList.Create;
  SQL2 := TWideStringList.Create;
  ShowMsg;
  try
    SQL1.Add('Where 1=1 ');
    SQL2.Add('Where 1=1 ');
    AddDefineCond(SQL1,True);  //加入定义的条件
    AddDefineCond(SQL2,False);  //加入定义的条件

    if cdsMain.Active then cdsMain.Close;
    cdsMain.Connection := SvData.ADOC;
    cdsMain.SQL.Clear;
    cdsMain.SQL.Text := 'dbo.库存流水明细帐 '+AddDblYH(SQL1.Text)+','+AddDblYH(SQL2.Text);
    try
      cdsMain.Open;
      CalcJcSLandJE;  //计算结存数量和金额
      if (IsManager=False) Or (IsCwMan=False) or (Pos('AllowRCKDDJJE',PMenu)=0) then begin
        if View1.GetItemIndex('结存金额')<>-1 then begin
          View1.GetColumnByFieldName('结存金额').Free;
        end;
      end;
    except
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError('打开失败:');
    end;
  finally
    SQL1.Free;
    SQL2.Free;
    HideMsg;
  end;
end;

procedure TFrmKCCx.CalcJcSLandJE;  //计算结存数量和金额
var
  Lx:string;
  JYSL,JYJE:Double;
begin
  if cdsMain.Active=False then Exit;
  JYSL := 0;
  JYJE := 0;
  try
    cdsMain.DisableControls;
    cdsMain.First;
    While not cdsMain.Eof do begin
      Lx := Trim(cdsMain.FieldByName('类型').AsString);
      if SameText('初',Lx) then begin
        JYSL := cdsMain.FieldByName('结存数量').AsFloat;
        JYJE := cdsMain.FieldByName('结存金额').AsFloat;
      end else
      if SameText('入',Lx) then begin
        JYSL := JYSL + cdsMain.FieldByName('进库数').AsFloat;
        JYJE := JYJE + cdsMain.FieldByName('含税金额').AsFloat;
      end else
      if SameText('出',Lx) then begin
        JYSL := JYSL - cdsMain.FieldByName('出库数').AsFloat;
        JYJE := JYJE - cdsMain.FieldByName('含税金额').AsFloat;
      end;
      SampleData(cdsMain,'结存数量',JYSL);
      SampleData(cdsMain,'结存金额',JYJE);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
  finally
    cdsMain.EnableControls;
  end;
end;

procedure TFrmKCCx.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshHXPic();  //刷新产品图片
end;

function TFrmKCCx.GetGrpFld:string;  //返回分组字段列表
var
  Idx:Integer;
  sChk,sFld,GrpFld:string;
  Cmp:TComponent;
  Chk:TCheckBox;
begin
  GrpFld:='';
  for Idx := 1 to 12 do begin
    sChk := 'Chk'+Inttostr(Idx);
    Cmp := FindComponent(sChk);
    if Assigned(Cmp)=False then begin
      Continue;
      raise Exception.Create(Format('未发现控件s%',[sChk]));
    end;
    Chk := Cmp as TCheckBox;
    sFld := Chk.Caption;
    if View1.GetItemIndex(sFld)<>-1 then begin
      View1.GetColumnByFieldName(sFld).Visible := Chk.Checked;
    end;
    if Chk.Checked then begin
      if GrpFld<>'' then GrpFld := GrpFld+',';
      GrpFld := GrpFld+ sFld;
    end;
  end;
  Result := GrpFld;
end;

function TFrmKCCx.GetItmSign(dSet:TDataSet):string;  //获取标识码
var
  Idx:Integer;
  sChk,sFld,ItmSign:string;
  Cmp:TComponent;
  Chk:TCheckBox;
begin
  ItmSign:='';
  for Idx := 1 to 12 do begin
    sChk := 'Chk'+Inttostr(Idx);
    Cmp := FindComponent(sChk);
    if Assigned(Cmp)=False then begin
      raise Exception.Create(Format('未发现控件s%',[sChk]));
    end;
    Chk := Cmp as TCheckBox;
    if Chk.Checked then begin
      sFld := Chk.Caption;
      ItmSign := ItmSign+ GetSS(dSet,sFld)+'|';
    end;
  end;
  Result := ItmSign;
end;

procedure TFrmKCCx.OpenHzData;  //打开汇总数据
var
  SQL1,SQL2:TWideStrings;
  GrpFld:string;
  Qry0,Qry1:TADOQuery;
  ItmSign:string;
begin
  SQL1 := TWideStringList.Create;
  SQL2 := TWideStringList.Create;
  Qry0 := TADOQuery.Create(self);
  Qry1 := TADOQuery.Create(self);
  ShowMsg;
  pBar.Position := 10;
  cdsHzb.DisableControls;
  try
    SQL1.Add('Where 1=1 ');
    SQL2.Add('Where 1=1 ');
    AddDefineCond(SQL1,True);  //加入定义的条件
    AddDefineCond(SQL2,False);  //加入定义的条件
    GrpFld := GetGrpFld;  //返回分组字段列表

    if GrpFld='' then begin
      MessageError('请至少选择一个汇总字段');
      Exit;
    end;

    if cdsHzb.Active then cdsHzb.Close;
    cdsHzb.Open;

    Qry0.Connection := SvData.ADOC;
    Qry0.SQL.Add('Select '+ GrpFld);
    Qry0.SQL.Add('   ,SUM(ISNULL(匹数,0)*ISNULL(方向,1)) as 期初匹数 ');
    Qry0.SQL.Add('   ,SUM(ISNULL(进库数,0)-ISNULL(出库数,0)) as 期初数量 ');
    Qry0.SQL.Add('   ,SUM(ISNULL(方向,1) * ISNULL(含税金额,0)) as 期初金额 ');
    Qry0.SQL.Add('From 库存流水表View ');
    Qry0.SQL.Add(SQL1.Text );
    Qry0.SQL.Add('Group By '+ GrpFld  );

    Qry1.Connection := SvData.ADOC;
    Qry1.SQL.Add('Select '+ GrpFld);
    Qry1.SQL.Add('   ,SUM(CASE 方向 When 1 then ISNULL(匹数,0) else 0 end) as 入库匹数 ');
    Qry1.SQL.Add('   ,SUM(ISNULL(进库数,0)) as 入库数量 ');
    Qry1.SQL.Add('   ,SUM(CASE 方向 When 1 then ISNULL(含税金额,0) else 0 end) as 入库金额 ');
    Qry1.SQL.Add('   ,SUM(CASE 方向 When 1 then 0 else ISNULL(匹数,0)end) as 出库匹数 ');
    Qry1.SQL.Add('   ,SUM(ISNULL(出库数,0)) as 出库数量 ');
    Qry1.SQL.Add('   ,SUM(CASE 方向 When 1 then 0 else ISNULL(含税金额,0)end) as 出库金额 ');
    Qry1.SQL.Add('From 库存流水表View ');
    Qry1.SQL.Add(SQL2.Text );
    Qry1.SQL.Add('Group By '+ GrpFld  );
    try
      Qry0.Open;
    except
      ShowADOCError();
    end;
    try
      Qry1.Open;
    except
      ShowADOCError();
    end;
    pBar.Position := Qry0.RecordCount + Qry1.RecordCount + 12 ;
    Qry0.First;
    while not Qry0.Eof do begin
      pBar.Position := pBar.Position + 1;
      pBar.Update;
      ItmSign := GetItmSign(Qry0);  //获取标识码
      if cdsHzb.Locate('标识码',ItmSign,[])=False then begin
        cdsHzb.Append;
        CopyRecord(Qry0,cdsHzb,'期初数量,期初金额');
        SampleData(cdsHzb,'标识码',ItmSign);
      end;
      SampleData(cdsHzb,'期初匹数',GetFF(cdsHzb,'期初匹数')+ GetFF(Qry0,'期初匹数'),2);
      SampleData(cdsHzb,'期初数量',GetFF(cdsHzb,'期初数量')+ GetFF(Qry0,'期初数量'),2);
      SampleData(cdsHzb,'期初金额',GetFF(cdsHzb,'期初金额')+ GetFF(Qry0,'期初金额'),2);
      SampleData(cdsHzb,'期末匹数',GetFF(cdsHzb,'期初匹数')+GetFF(cdsHzb,'入库匹数')-GetFF(cdsHzb,'出库匹数'),2);
      SampleData(cdsHzb,'期末数量',GetFF(cdsHzb,'期初数量')+GetFF(cdsHzb,'入库数量')-GetFF(cdsHzb,'出库数量'),2);
      SampleData(cdsHzb,'期末金额',GetFF(cdsHzb,'期初金额')+GetFF(cdsHzb,'入库金额')-GetFF(cdsHzb,'出库金额'),2);
      if cdsHzb.State in [dsInsert,dsEdit] then cdsHzb.Post;
      Qry0.Next;
    end;

    Qry1.First;
    while not Qry1.Eof do begin
      pBar.Position := pBar.Position + 1;
      pBar.Update;
      ItmSign := GetItmSign(Qry1);  //获取标识码
      if cdsHzb.Locate('标识码',ItmSign,[])=False then begin
        cdsHzb.Append;
        CopyRecord(Qry1,cdsHzb,'入库匹数,入库数量,入库金额,出库匹数,出库数量,出库金额');
        SampleData(cdsHzb,'标识码',ItmSign);
      end;
      SampleData(cdsHzb,'入库匹数',GetFF(cdsHzb,'入库匹数')+ GetFF(Qry1,'入库匹数'),2);
      SampleData(cdsHzb,'入库数量',GetFF(cdsHzb,'入库数量')+ GetFF(Qry1,'入库数量'),2);
      SampleData(cdsHzb,'入库金额',GetFF(cdsHzb,'入库金额')+ GetFF(Qry1,'入库金额'),2);

      SampleData(cdsHzb,'出库匹数',GetFF(cdsHzb,'出库匹数')+ GetFF(Qry1,'出库匹数'),2);
      SampleData(cdsHzb,'出库数量',GetFF(cdsHzb,'出库数量')+ GetFF(Qry1,'出库数量'),2);
      SampleData(cdsHzb,'出库金额',GetFF(cdsHzb,'出库金额')+ GetFF(Qry1,'出库金额'),2);

      SampleData(cdsHzb,'期末匹数',GetFF(cdsHzb,'期初匹数')+GetFF(cdsHzb,'入库匹数')-GetFF(cdsHzb,'出库匹数'),2);
      SampleData(cdsHzb,'期末数量',GetFF(cdsHzb,'期初数量')+GetFF(cdsHzb,'入库数量')-GetFF(cdsHzb,'出库数量'),2);
      SampleData(cdsHzb,'期末金额',GetFF(cdsHzb,'期初金额')+GetFF(cdsHzb,'入库金额')-GetFF(cdsHzb,'出库金额'),2);
      if cdsHzb.State in [dsInsert,dsEdit] then cdsHzb.Post;
      Qry1.Next;
    end;
    cdsHzb.First;
    Qry0.Close;
    Qry1.Close;
  finally
    cdsHzb.EnableControls;
    SQL1.Free;
    SQL2.Free;
    Qry0.Free;
    Qry1.Free;
    HideMsg;
  end;

end;

end.
