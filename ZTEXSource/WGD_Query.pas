unit WGD_Query;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, Menus, cxLookAndFeelPainters,
  cxButtons, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ADODB,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Grids, DBGrids;

type
  TFrmWGDQuery = class(TFrmBase)
    PnlTTl: TAutoPanel;
    PnlHdr: TAutoPanel;
    SeeBtn: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer1: TTimer;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1DDH: TcxGridDBColumn;
    View1HXZWMC: TcxGridDBColumn;
    View1DDSL: TcxGridDBColumn;
    View1CJS: TcxGridDBColumn;
    View1FRS: TcxGridDBColumn;
    View1JYS: TcxGridDBColumn;
    View1JYCPS: TcxGridDBColumn;
    View1KKS: TcxGridDBColumn;
    View1KKCPS: TcxGridDBColumn;
    View1BZS: TcxGridDBColumn;
    View1DXS: TcxGridDBColumn;
    View1KCS: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    GridSaveMenu: TPopupMenu;
    SaveGridStyleMnu: TMenuItem;
    LoadGridStyleMnu: TMenuItem;
    GridSplitN1: TMenuItem;
    ReCreateStyleMnu: TMenuItem;
    ClearGridStyleMnu: TMenuItem;
    Label1: TLabel;
    DDHBox: TcxLookupComboBox;
    cdsDDH: TADOQuery;
    dsDDH: TDataSource;
    View1KHCPBH: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    Label2: TLabel;
    Chk1: TCheckBox;
    Chk2: TCheckBox;
    Chk5: TCheckBox;
    Chk4: TCheckBox;
    View1CPMC: TcxGridDBColumn;
    Chk3: TCheckBox;
    View1TJPM: TcxGridDBColumn;
    View1sKey: TcxGridDBColumn;
    View1BIEZHI: TcxGridDBColumn;
    View1sKey2: TcxGridDBColumn;
    procedure OpenTimer1Timer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure SaveGridStyleMnuClick(Sender: TObject);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure ClearGridStyleMnuClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure Chk1Click(Sender: TObject);
    procedure DDHBoxPropertiesCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure OpenData;
    procedure FreeMoneyColumn;  //删除单价金额列
    procedure AddScctdData(sDDH:string);  //增加生产传递单的订单号+花型数据
    procedure AddWgdData(sDDH:string);    //增加完工单的工序完成数据
    procedure CalcCiPingSL;      //计算次品数据
    function GetGrpFld(vType:Integer; BfAdd:Boolean=True):string;   //获取分组字段(可变部分)
    function GetSKey(vSet:TDataSet;vType:Integer=0):string;  //获取关键字内容
    procedure SetsKey(vSet:TDataSet;vType:Integer=0);   //设置关键字内容
  public
    { Public declarations }
  end;

var
  FrmWGDQuery: TFrmWGDQuery;

implementation

uses Sv_Data, MyPublic, Values, DateUtils, PrintGrid, Grid_Style, Total;

{$R *.dfm}

procedure TFrmWGDQuery.OpenTimer1Timer(Sender: TObject);
begin
  inherited;
  OpenTimer1.Enabled := False;
  Grid_Style.LoadGridStyle(View1);
  cdsDDH.Open;
  FreeMoneyColumn;  //删除单价金额列
  OpenData;
end;

procedure TFrmWGDQuery.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmWGDQuery.SaveGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmWGDQuery.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Fld:string;
  vv,vv2:string;
  Kdx:Integer;
begin
  inherited;
  Kdx := AViewInfo.Item.Index -1;
  if Kdx=-1 then Exit;
  Fld := AViewInfo.Item.DataBinding.FilterFieldName ;
  if Pos('数',Fld)=0 then Exit;
  vv := VarToStrDef(AViewInfo.Value,'');
  vv2 := VarToStrDef(AViewInfo.GridRecord.Values[Kdx],'');
  if (StrToFloatDef(vv2,0)>0) and (StrToFloatDef(vv,0)>StrToFloatDef(vv2,0)) then begin
    ACanvas.Brush.Color := clRed;
  end;
end;

procedure TFrmWGDQuery.SeeBtnClick(Sender: TObject);
begin
  inherited;
  if VarToStrDef(DDHBox.EditValue,'')='' then Exit;
  OpenData;
end;

procedure TFrmWGDQuery.cxButton2Click(Sender: TObject);
begin
  inherited;
  OpenTotalData(cdsMain,nil,'完工单汇总表');
end;

procedure TFrmWGDQuery.cxButton3Click(Sender: TObject);
var
  MainTitle,SubTitle:string;
begin
  inherited;
  MainTitle := PnlTTl.Caption;
  SubTitle := '订单号:'+ DDHBox.Text;
  PrintGridView(View1,nil,MainTitle,SubTitle);
end;

procedure TFrmWGDQuery.cxButton4Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmWGDQuery.DDHBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;

procedure TFrmWGDQuery.FormCreate(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmWGDQuery.FormDestroy(Sender: TObject);
begin
  Grid_Style.SaveGridStyle(View1);
  inherited;
end;

procedure TFrmWGDQuery.FreeMoneyColumn;
begin
  if not (IsManager or IsCwMan) then begin
    if View1.GetColumnByFieldName('工价')<>nil then begin
      View1.GetColumnByFieldName('工价').Free;
    end;
    if View1.GetColumnByFieldName('金额')<>nil then begin
      View1.GetColumnByFieldName('金额').Free;
    end;
  end;
end;

function TFrmWGDQuery.GetGrpFld(vType:Integer;BfAdd:Boolean=True): string; //获取分组字段(可变部分)
var
  GrpFld:string;
begin
  //客户产品编号,花型中文名称,统计品名,WGMX.产品名称,WGMX.产品规格
  GrpFld := '';
  if Chk1.Checked then begin    //客户产品编号
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+ Chk1.Caption;
  end;
  if Chk2.Checked then begin    //花型中文名称
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+ Chk2.Caption;
  end;
  if Chk3.Checked and (vType<>1) then begin   //统计品名
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+ 'GJMX.'+ Chk3.Caption;
  end;
  if Chk4.Checked and (vType<>1) then begin   //产品名称
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+ 'WGMX.'+Chk4.Caption;
  end;
  if Chk5.Checked then begin        //   产品规格
    if GrpFld<>'' then GrpFld := GrpFld+',';
    if vType<>0 then begin
      GrpFld := GrpFld+ Chk5.Caption;
    end else begin
      GrpFld := GrpFld+ 'WGMX.'+ Chk5.Caption;
    end;
  end;
  if BfAdd and (GrpFld<>'') then begin
    GrpFld := ','+GrpFld;
  end;
  Result := GrpFld;
end;

function TFrmWGDQuery.GetSKey(vSet: TDataSet;vType:Integer): string;  //获取关键字内容
var
  sKey:string;
begin
  sKey := '';
  if Chk1.Checked then begin
    sKey := sKey + GetSS(vSet,Chk1.Caption)+';';
  end;
  if Chk2.Checked then begin
    sKey := sKey + GetSS(vSet,Chk2.Caption)+';';
  end;
  if Chk3.Checked and (vType=0) then begin
    sKey := sKey + GetSS(vSet,Chk3.Caption)+';';
  end;
  if Chk4.Checked then begin
    sKey := sKey + GetSS(vSet,Chk4.Caption)+';';
  end;
  if Chk5.Checked then begin
    sKey := sKey + GetSS(vSet,Chk5.Caption)+';';
  end;
  Result := sKey;
end;

procedure TFrmWGDQuery.SetsKey(vSet: TDataSet;vType:Integer); //设置关键字内容
var
  sKey:string;
begin
  sKey := '';
  if Chk1.Checked then begin
    sKey := sKey + GetSS(vSet,Chk1.Caption)+';';
  end;
  if Chk2.Checked then begin
    sKey := sKey + GetSS(vSet,Chk2.Caption)+';';
  end;
  if Chk3.Checked and (vType=0) then begin
    sKey := sKey + GetSS(vSet,Chk3.Caption)+';';
  end;
  if Chk4.Checked then begin
    sKey := sKey + GetSS(vSet,Chk4.Caption)+';';
  end;
  if Chk5.Checked then begin
    sKey := sKey + GetSS(vSet,Chk5.Caption)+';';
  end;
  if vType=0 then begin
    SampleData(vSet,'关键字',sKey);
  end else begin
    SampleData(vSet,'关键字2',sKey);
  end;
end;

procedure TFrmWGDQuery.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmWGDQuery.OpenData;
var
  DDH:string;
begin
  DDH:=VarToStrDef(DDHBox.Text,'');
  with cdsMain do begin
    if Active then Close;
    SQL.Clear;
    SQL.Add('Select top 0 * From 完工工序汇总表 ');
    try
      Open;
      AddWgdData(DDH);    //增加完工单的工序完成数据
      AddScctdData(DDH);  //增加生产传递单的订单号+花型数据
      CalcCiPingSL;      //计算次品数据
      cdsMain.Sort := '订单号';
      View1KHCPBH.Visible := Chk1.Checked;
      View1HXZWMC.Visible := Chk2.Checked;
      View1TJPM.Visible := Chk3.Checked;
      View1CPMC.Visible := Chk4.Checked;
      View1CPGG.Visible := Chk5.Checked;
    except
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError();
    end;
  end;
end;

procedure TFrmWGDQuery.AddScctdData(sDDH:string);   //增加生产传递单的订单号+花型数据
var
  Qry:TADOQuery;
  DDH,KHCPBH,HXMC,TJPM,CPMC,CPGG,sKey:string;
begin
  Qry:=TADOQuery.Create(Self);
  cdsMain.DisableControls;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select Hdr.订单号'+GetGrpFld(1)+',Sum(ISNULL(Dtl.数量,0)) as 订单数量 ');
    Qry.SQL.Add('From 生产传递单明细 Dtl ');
    Qry.SQL.Add('Left Join 生产传递单 Hdr On Hdr.生产传递单号=Dtl.生产传递单号 ');
    Qry.SQL.Add('Where Hdr.订单号='+addYH(sDDH));
    Qry.SQL.Add('Group By Hdr.订单号'+GetGrpFld(1)+' ');

    Try
      Qry.Open;
    except
      CopyTo(Qry.SQL.Text);
    End;

    Qry.First;
    while not Qry.Eof do begin
      DDH    := GetSS(Qry,'订单号');
      KHCPBH := GetSS(Qry,'客户产品编号','',False);
      HXMC   := GetSS(Qry,'花型中文名称','',False);
      TJPM   := GetSS(Qry,'统计品名','',False);
      CPMC   := GetSS(Qry,'产品名称','',False);
      CPGG   := GetSS(Qry,'产品规格','',False);

      if Chk1.Checked=False then KHCPBH := '';
      if Chk2.Checked=False then HXMC := '';
      if Chk3.Checked=False then TJPM := '';
      if Chk4.Checked=False then CPMC := '';
      if Chk5.Checked=False then CPGG := '';

      sKey := GetSKey(Qry,1);  //获取关键字内容
      if cdsMain.Locate('关键字2',sKey,[])=False then begin
        cdsMain.Append;
        SampleData(cdsMain,'标志','传递单');
        SampleData(cdsMain,'订单号',DDH);
        SampleData(cdsMain,'客户产品编号',KHCPBH);
        SampleData(cdsMain,'统计品名',TJPM);
        SampleData(cdsMain,'产品名称',CPMC);
        SampleData(cdsMain,'花型中文名称',HXMC);
        SampleData(cdsMain,'产品规格',CPGG);
        SetsKey(cdsMain,1); //设置关键字内容
      end;
      SampleData(cdsMain,'订单数量',Qry,'订单数量');
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    cdsMain.EnableControls;
    Qry.Free;
  end;
end;

procedure TFrmWGDQuery.AddWgdData(sDDH:string);   //增加完工单的工序完成数据
var
  Qry:TADOQuery;
  DDH,KHCPBH,TJPM,CPMC,HXMC,CPGG,GX,GxFld, sKey:string;
  WGSL:Double;
begin
  Qry:=TADOQuery.Create(Self);
  cdsMain.DisableControls;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select WGMX.订单号'+GetGrpFld(0)+',WGMX.工序,SUM(ISNULL(完工数量,0)) as 完工数量 ');
    Qry.SQL.Add('From 完工单明细 WGMX ');
    Qry.SQL.Add('Left Join 工价明细表 GJMX On GJMX.工价单号=WGMX.来源工价单号 and GJMX.序号=WGMX.来源序号 ');
    Qry.SQL.Add('Left Join 工价主表 GJZB On GJZB.工价单号=GJMX.工价单号 and GJZB.订单号=WGMx.订单号 ');
    Qry.SQL.Add('Where WGMX.订单号='+ AddYH(sDDH));
    Qry.SQL.Add('  and ISNULL(GJMX.统计品名,'''')<>'''' ');
    Qry.SQL.Add('Group By WGMX.订单号'+GetGrpFld(0)+',WGMX.工序 ');

    Try
      Qry.Open;
    except
      CopyTo(Qry.SQL.Text);
    End;
    Qry.First;
    while not Qry.Eof do begin
      DDH    := GetSS(Qry,'订单号');
      KHCPBH := GetSS(Qry,'客户产品编号','',False);
      TJPM   := GetSS(Qry,'统计品名','',False);
      CPMC   := GetSS(Qry,'产品名称','',False);
      HXMC   := GetSS(Qry,'花型中文名称','',False);
      CPGG   := GetSS(Qry,'产品规格','',False);
      GX     := GetSS(Qry,'工序');
      WGSL   := GetFF(Qry,'完工数量');
      GxFld := Gx +'数';

      if cdsMain.FindField(GxFld)=nil then begin
        Qry.Next;
        Continue;
      end;
      sKey := GetSKey(Qry);  //获取关键字内容
      if cdsMain.Locate('关键字',sKey,[])=False then begin
        cdsMain.Append;
        SampleData(cdsMain,'标志','完工单');
        SampleData(cdsMain,'订单号',DDH);
        SampleData(cdsMain,'客户产品编号',KHCPBH);
        SampleData(cdsMain,'统计品名',TJPM);
        SampleData(cdsMain,'产品名称',CPMC);
        SampleData(cdsMain,'花型中文名称',HXMC);
        SampleData(cdsMain,'产品规格',CPGG);
        SetsKey(cdsMain,0); //设置关键字内容
        SetsKey(cdsMain,1); //设置关键字2内容
      end;
      SampleData(cdsMain,GxFld,WGSL);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    cdsMain.EnableControls;
    Qry.Free;
  end;
end;

procedure TFrmWGDQuery.CalcCiPingSL;   //计算次品数据
begin
  cdsMain.DisableControls;
  try
    cdsMain.First;
    While not cdsMain.Eof do begin
      if GetFF(cdsMain,'检验数')>0 then SampleData(cdsMain,'检验次品数','缝纫数','检验数',0,'-');
      if GetFF(cdsMain,'拷扣数')>0 then SampleData(cdsMain,'拷扣次品数','检验数','拷扣数',0,'-');
      if GetFF(cdsMain,'打箱数')>0 then SampleData(cdsMain,'库存数','包装数','打箱数',0,'-');
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
    cdsMain.First;
  finally
    cdsMain.EnableControls;
  end;
end;

procedure TFrmWGDQuery.Chk1Click(Sender: TObject);
begin
  inherited;
  View1KHCPBH.Visible := Chk1.Checked;
  View1HXZWMC.Visible := Chk2.Checked;
  View1TJPM.Visible := Chk3.Checked;
  View1CPMC.Visible := Chk4.Checked;
  View1CPGG.Visible := Chk5.Checked;
  SeeBtn.Click;
end;

procedure TFrmWGDQuery.ClearGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.ClearGridStyle(View1);
end;

end.
