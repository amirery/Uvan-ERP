unit CTD_to_FRWeekPlan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCalendar, cxDropDownEdit,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxContainer, cxMaskEdit, cxButtonEdit, Buttons,
  StdCtrls, AutoPnl, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, DateUtils,
  cxGridExportLink;

type
  TFrmCtdFrWKPlan = class(TFrmBase)
    pnlTop: TAutoPanel;
    lbl1: TLabel;
    btnSeeBtn: TSpeedButton;
    btnExportBtn: TSpeedButton;
    btnExitBtn: TSpeedButton;
    btnBtn: TSpeedButton;
    Label1: TLabel;
    DDHBox: TcxButtonEdit;
    PBRQBox: TcxDateEdit;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    Level1: TcxGridLevel;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    cdsSCWK: TADOQuery;
    dsSCWK: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1LDuuid: TcxGridDBBandedColumn;
    View1RQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1KB: TcxGridDBBandedColumn;
    View1SKU: TcxGridDBBandedColumn;
    View1HX: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1SMSL: TcxGridDBBandedColumn;
    View1KS: TcxGridDBBandedColumn;
    View1QR: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1JQ: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1DH: TcxGridDBBandedColumn;
    View1XPSXRQ: TcxGridDBBandedColumn;
    View1XPJHS: TcxGridDBBandedColumn;
    View1XPPDS: TcxGridDBBandedColumn;
    View1XPWCS: TcxGridDBBandedColumn;
    View1XPCPS: TcxGridDBBandedColumn;
    View1XPQS: TcxGridDBBandedColumn;
    View1JYWCS: TcxGridDBBandedColumn;
    View100JHS: TcxGridDBBandedColumn;
    View100JYS: TcxGridDBBandedColumn;
    View101JHS: TcxGridDBBandedColumn;
    View101JYS: TcxGridDBBandedColumn;
    LblInfo: TLabel;
    procedure View101JHSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ClassTimerTimer(Sender: TObject);
    procedure btnSeeBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure btnExportBtnClick(Sender: TObject);
    procedure btnBtnClick(Sender: TObject);
    procedure btnExitBtnClick(Sender: TObject);
    procedure cdsSCWKBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FCurDate:TDateTime;
    FCurCellFld:string;
    procedure SetCurCellFld(Value:string);
    procedure AutoMakeWeekColumn;  //自动创建每周列
    procedure AddPrnTaskCond;     //添加打印任务条件 
    procedure CalcLJJHS;  //计算累计计划数
    procedure UpdateBBWkPlan(LDuuid,LDid:string;nYea,nWk,Jhs:Integer);  //更新包包周计划
  public
    { Public declarations }
    procedure OpenData;  //打开数据
    procedure LoadLastDDHData;   //打开最后一次打开的订单号数据
    property CurCellFld:string read FCurCellFld write SetCurCellFld;
  end;

var
  FrmCtdFrWKPlan: TFrmCtdFrWKPlan;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH, CTDmx_XPRK, Sel_PdtRptType;

{$R *.dfm}

{ TFrmCtdFrWKPlan }

procedure TFrmCtdFrWKPlan.AddPrnTaskCond;
var
  DDH,TranSQL,TranSQLB,GsLX:string;
  Idx:Integer;
begin
  DDH := Trim(DDHBox.Text);
  if DDH='' then Exit;
  FCurDate:=PBRQBox.Date;
  if YearOf(FCurDate)<1901 then FCurDate:=GetSrvDate;

  DDH:=StringReplace(DDH,';',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'"',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'''',',',[rfReplaceAll]);

  SetStrToList(DDH,GList,',');
  if GList.Count=0 then Exit;

  SetINI('传递单周排单','最后订单号',DDH,'');

  if FldValueExist('生产传递单','订单号',DDH)=True then Begin
    TranSQL:='订单号='+AddYH(DDH);
  End else begin
    TranSQL:='';
    for Idx:=0 to GList.Count-1 do begin
      DDH:=GList[Idx];
      DDH:=StringReplace(DDH,'?','',[rfReplaceAll]);
      if FldValueExist('生产传递单','订单号',DDH)=True then Begin
        if TranSQL>'' then TranSQL:=TranSQL+' OR ';
        TranSQL:=TranSQL+'订单号='+AddYH(DDH);
      End else begin
        if TranSQL>'' then TranSQL:=TranSQL+' OR ';
        TranSQL:=TranSQL+'订单号 like '+AddYH('%'+DDH+'%');
      end;
    end;
    if TranSQL>'' then TranSQL:=Format('(%s)',[TranSQL]);
  end;
  TranSQLB:=StringReplace(TranSQL,'A.','',[rfReplaceAll, rfIgnoreCase]);
  FreshComboBox(GList,'生产传递单','订单号',TranSQLB);
  AddPrnTask('生产排单订单号',ListToString(GList));
  AddPrnTask('生产排单日期',FormatDatetime('yyyymmdd',FCurDate));
end;

procedure TFrmCtdFrWKPlan.AutoMakeWeekColumn;    //自动创建每周列
var
  WkIdx:Integer;
  wJhFld,wJyFld:string;
  wkBand:TcxGridBand;
  wJhClm,wJyClm:TcxGridDBBandedColumn;
begin
  for WkIdx:=2 to 53 do begin
    wkBand:=View1.Bands.Add;
    wkBand.Caption:=Format('第%d周',[WkIdx]);
    wJhFld:=Format('第%d周计划数',[WkIdx]);
    wJyFld:=Format('第%d周检验数',[WkIdx]);
    wJhClm:=View1.CreateColumnForFieldName(wJhFld);
    wJhClm.Caption:='计划数';
    wJhClm.Position.BandIndex :=wkBand.Index;
    wJhClm.PropertiesClass:=TcxTextEditProperties;
    wJhClm.Options.Editing:=HasRight('AllowEditFRwkJH');
    if wJhClm.Options.Editing=False then begin
      wJhClm.Styles.Content:=SvData.cxStyle11;
    end;
    TcxTextEditProperties(wJhClm.Properties).OnValidate:=View101JHSPropertiesValidate;
    wJyClm:=View1.CreateColumnForFieldName(wJyFld);
    wJyClm.Caption:='检验数';
    wJyClm.Position.BandIndex :=wkBand.Index;
    wJyClm.Options.Editing:=False;
    wJyClm.Styles.Content:=SvData.cxStyle1;
  end;
end;

procedure TFrmCtdFrWKPlan.btnBtnClick(Sender: TObject);
begin
  inherited;
  SelPdtRptType;  //选择生产报表类型
end;

procedure TFrmCtdFrWKPlan.btnExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCtdFrWKPlan.btnExportBtnClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmCtdFrWKPlan.btnSeeBtnClick(Sender: TObject);
begin
  inherited;
  try
    msgPnl.ShowPnlCenter();
    AddPrnTaskCond;
    OpenData;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCtdFrWKPlan.CalcLJJHS;   //计算累计计划数
var
  Jhs,LJJhs,Idx:Integer;
  JhFld:string;
begin
  LJJhs:=0;
  for Idx:=0 to 53 do begin
    JhFld:=Format('第%d周计划数',[Idx]);
    Jhs:=GetII(cdsSCWK,JhFld);
    LJJhs:=LJJhs+Jhs;
  end;
  SampleData(cdsSCWK,'累计计划数',LJJhs);
end;

procedure TFrmCtdFrWKPlan.cdsSCWKBeforePost(DataSet: TDataSet);
begin
  inherited;
  CalcLJJHS;  //计算累计计划数
end;

procedure TFrmCtdFrWKPlan.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  AutoMakeWeekColumn;    //自动创建每周列
  LoadLastDDHData;  //打开最后一次打开的订单号数据
end;

procedure TFrmCtdFrWKPlan.FormCreate(Sender: TObject);
begin
  inherited;
  PBRQBox.Date:=Date;
end;

procedure TFrmCtdFrWKPlan.LoadLastDDHData;  //打开最后一次打开的订单号数据
var
  DDH:string;
begin
  if DDHBox.Text>'' then DDH:=DDHBox.Text
  else DDH := GetINI('传递单周排单','最后订单号','');
  if DDH='' then DDH := GetINI('传递单排单','最后订单号','');
  if DDH='' then Exit;
  DDHBox.Text := DDH;
  OpenData;  //打开数据
end;

procedure TFrmCtdFrWKPlan.OpenData;    //打开数据
begin
  if cdsSCWK.Active Then cdsSCWK.Close;
  cdsSCWK.SQL.Text:='DBO.包包排单周计划 ';
  try
    msgPnl.ShowPnlCenter;
    try
      cdsSCWK.Open;
    except
      CopyTo(cdsSCWK.SQL.Text);
      ShowADOCError();
    end;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCtdFrWKPlan.SetCurCellFld(Value: string);
begin
  if FCurCellFld<>Value then FCurCellFld:=Value;
  LblInfo.Caption:=Format('当前字段:%s',[FCurCellFld]);
end;

procedure TFrmCtdFrWKPlan.UpdateBBWkPlan(LDuuid, LDid: string; nYea, nWk,
  Jhs: Integer);    //更新包包周计划
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Add('SELECT * FROM 生产_包包周计划 ');
    Qry.SQL.Add('WHERE LDuuid='+addYH(LDuuid));
    Qry.SQL.Add('  AND 年='+Inttostr(nYea));
    Qry.SQL.Add('  AND 周='+Inttostr(nWk));
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'uuid',GetUUID);
      SampleData(Qry,'LDuuid',LDuuid);
      SampleData(Qry,'LDid',LDid);
      SampleData(Qry,'年',nYea);
      SampleData(Qry,'周',nWk);
    end;
    SampleData(Qry,'计划数',Jhs);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCtdFrWKPlan.View101JHSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sWk,LDuuid,LDid:string;
  nWk,Jhs,nYea:Integer;
begin
  inherited;
  //此处代码不要删除,否则会报错
  sWk:=CurCellFld;
  sWk:=StringReplace(sWk,'周计划数','',[rfReplaceAll,rfIgnoreCase]);
  sWk:=StringReplace(sWk,'第','',[rfReplaceAll,rfIgnoreCase]);
  nWk:=StrToIntDef(sWk,0);
  if nWk<=0 then Exit;
  Jhs:=Trunc(VariantAsNumber(DisplayValue));
  SampleData(cdsSCWK,CurCellFld,Jhs);
  nYea:=YearOf(PBRQBox.Date);
  LDid:=GetSS(cdsSCWK,'LDid');
  LDuuid:=GetSS(cdsSCWK,'LDuuid');
  UpdateBBWkPlan(LDuuid,LDid,nYea,nWk,Jhs);  //更新包包周计划
  if cdsSCWK.State in [dsInsert,dsEdit] then cdsSCWK.Post;
end;

procedure TFrmCtdFrWKPlan.View1FocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CurCellFld:=AFocusedItem.DataBinding.FilterFieldName;
end;

end.
