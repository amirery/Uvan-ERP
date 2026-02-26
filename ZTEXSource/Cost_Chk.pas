unit Cost_Chk;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxGroupBox,
  cxRadioGroup, cxButtonEdit, Buttons, DateUtils, Menus, DB, ADODB, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxCheckBox,
  cxGridBandedTableView, cxGridDBBandedTableView, Pgt_Controls, PgtPanel,
  Cost_Frame;

type
  TFrmCostChk = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlCond: TAutoPanel;
    LblRQ: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label1: TLabel;
    cxDateEdit2: TcxDateEdit;
    RGWDstate: TcxRadioGroup;
    RGHSstate: TcxRadioGroup;
    Label2: TLabel;
    BoxDDH: TcxButtonEdit;
    Label3: TLabel;
    BtnSee: TSpeedButton;
    BtnEpt: TSpeedButton;
    BtnPrn: TSpeedButton;
    PopRQMenu1: TPopupMenu;
    mnuWDRQ: TMenuItem;
    mnuGCJQ: TMenuItem;
    N3: TMenuItem;
    cdsCBB: TADOQuery;
    dsCBB: TDataSource;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    MsgPnl: TAutoPanel;
    View1: TcxGridDBBandedTableView;
    View1DDH: TcxGridDBBandedColumn;
    View1WDRQ: TcxGridDBBandedColumn;
    View1GCJQ: TcxGridDBBandedColumn;
    View1LX: TcxGridDBBandedColumn;
    View1KHMC: TcxGridDBBandedColumn;
    View1YWY: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1DDSL: TcxGridDBBandedColumn;
    View1FHSL: TcxGridDBBandedColumn;
    View1BB: TcxGridDBBandedColumn;
    View1FH: TcxGridDBBandedColumn;
    View1XSJE: TcxGridDBBandedColumn;
    View1HL: TcxGridDBBandedColumn;
    View1RMBJE: TcxGridDBBandedColumn;
    View1MLCB: TcxGridDBBandedColumn;
    View1WGCB: TcxGridDBBandedColumn;
    View1FLCB: TcxGridDBBandedColumn;
    View1BGZF: TcxGridDBBandedColumn;
    View1GLF: TcxGridDBBandedColumn;
    View1YF: TcxGridDBBandedColumn;
    View1YHF: TcxGridDBBandedColumn;
    View1GCJGF: TcxGridDBBandedColumn;
    View1WJGF: TcxGridDBBandedColumn;
    View1YJ: TcxGridDBBandedColumn;
    View1ZBF: TcxGridDBBandedColumn;
    View1CSF: TcxGridDBBandedColumn;
    View1QTZF: TcxGridDBBandedColumn;
    View1FYXJ: TcxGridDBBandedColumn;
    View1KHLY: TcxGridDBBandedColumn;
    View1LYL: TcxGridDBBandedColumn;
    View1CHWC: TcxGridDBBandedColumn;
    View1YCBHS: TcxGridDBBandedColumn;
    View1HSR: TcxGridDBBandedColumn;
    View1HSRQ: TcxGridDBBandedColumn;
    N1: TMenuItem;
    MnuHsRQ: TMenuItem;
    BtnViewMLCRK: TSpeedButton;
    PopHSMenu1: TPopupMenu;
    mnuHasHS: TMenuItem;
    N4: TMenuItem;
    mnuUNhs: TMenuItem;
    View1ID: TcxGridDBBandedColumn;
    PnlMFLCBmx: TPgtPanel;
    CostFrame1: TCostFrame;
    cxLimitChk: TcxCheckBox;
    cxDateEdit0: TcxDateEdit;
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure PopRQMenu1Popup(Sender: TObject);
    procedure LblRQClick(Sender: TObject);
    procedure mnuWDRQClick(Sender: TObject);
    procedure BtnEptClick(Sender: TObject);
    procedure BtnSeeClick(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure BtnPrnClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure RGWDstateClick(Sender: TObject);
    procedure RGHSstateClick(Sender: TObject);
    procedure View1HLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1WGCBPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1WJGFPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1YJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure BtnViewMLCRKClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure PopHSMenu1Popup(Sender: TObject);
    procedure mnuHasHSClick(Sender: TObject);
    procedure mnuUNhsClick(Sender: TObject);
    procedure View1MLCBPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxDDHKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1FLCBPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure CostFrame1View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure CostFrame1View1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure CostFrame1View1JEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure CostFrame1ViewCb1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxLimitChkClick(Sender: TObject);
    procedure cxDateEdit0PropertiesCloseUp(Sender: TObject);
    procedure View1RMBJEPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1GCJGFPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure PnlMFLCBmxButtonClick(Sender: TObject);
    procedure CostFrame1ViewCb1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure CostFrame1ViewCb1JEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FRQFld:string;
    procedure SetRQFld(Value:string);
    procedure SetPnlTitle; //设置面板标题
    procedure SetSearchCond;  //设置查询条件
    procedure FreshColumnStyle;  //刷新列样式

    procedure OpenData;  //打开数据

    function GetItemValue(AViewInfo:TcxGridTableDataCellViewInfo;ItemFld:string):Double; 
  public
    { Public declarations }
    property RQFld:string read FRQFld write SetRQFld;
  end;

var
  FrmCostChk: TFrmCostChk;

implementation

uses
  Sv_Data, Sel_DDH, MyPublic, Values, Sel_PdtRptType, PreviewForm, PrintGrid, CRK_mlrpt, Cost_ViewMx;

{$R *.dfm}

procedure TFrmCostChk.BoxDDHKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  inherited;
  if Key=VK_RETURN then begin
    BtnSee.Click;
  end;
end;

procedure TFrmCostChk.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sDDH:string;
begin
  inherited;
  sDDH:=SelDDH('');
  if sDDH='' then Exit;
  BoxDDH.Text:=sDDH;
  BtnSee.Click;
end;

procedure TFrmCostChk.BtnEptClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsCBB,'',PnlTitle.Caption,MsgPnl,View1);
end;

procedure TFrmCostChk.BtnPrnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,PnlTitle.Caption);
end;

procedure TFrmCostChk.SetSearchCond;  //设置查询条件
var
  sDay0,sDay1,sDay2,sDDH,sWdZT,sHsZT:string;
begin
  inherited;
  sDay0:=''; sDay1:=''; sDay2:='';
  if cxLimitChk.Checked and (YearOf(cxDateEdit0.Date)>1910) then begin
    sDay0:=FormatDateTime('yyyymmdd',cxDateEdit0.Date);
  end;
  if YearOf(cxDateEdit1.Date)>1910 then begin
    sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  end;
  if YearOf(cxDateEdit2.Date)>1910 then begin
    sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  end;
  sDDH:=Trim(BoxDDH.Text);
  case RGWDstate.ItemIndex of
    0: sWdZT:='全部';
    1: sWdZT:='已完单';
    2: sWdZT:='未完单';
    else sWdZT:='全部';
  end;
  case RGHSstate.ItemIndex of
    0: sHsZT:='全部';
    1: sHsZT:='已核算';
    2: sHsZT:='未核算';
    else sHsZT:='全部';
  end;
  AddPrnTask('成本起始交期',sDay0);
  AddPrnTask('成本日期字段',RQFld);
  AddPrnTask('成本开始日期',sDay1);
  AddPrnTask('成本结束日期',sDay2);
  AddPrnTask('成本订单号'  ,sDDH);
  AddPrnTask('成本完单状态',sWdZT);
  AddPrnTask('成本核算状态',sHsZT);
end;

procedure TFrmCostChk.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  oldHS:Boolean;
  sDDH:string;
begin
  inherited;
  if HasRight('AllowEdtCBHSB') and (ACellViewInfo.Item.DataBinding.FilterFieldName='已成本核算') then begin
    sDDH:=GetSS(cdsCBB,'订单号');
    oldHS:=GetBB(cdsCBB,'已成本核算');
    oldHS:=not oldHS;   //反转
    if oldHS=True then begin
      SampleData(cdsCBB,'已成本核算',oldHS);
      SampleData(cdsCBB,'核算人',PuserName);
      SampleData(cdsCBB,'核算日期',Now);
      RunSQL(Format('UPDATE 订单号表 SET 已成本核算=1,核算人=''%s'',核算日期=GETDATE() WHERE 订单号=''%s'' ',[PuserName,sDDH]));
    end else begin
      cdsCBB.Edit;
      cdsCBB.FieldByName('已成本核算').Clear;
      cdsCBB.FieldByName('核算人').Clear;
      cdsCBB.FieldByName('核算日期').Clear;
      RunSQL(Format('UPDATE 订单号表 SET 已成本核算=0,核算人=''%s取消'',核算日期=NULL WHERE 订单号=''%s'' ',[PuserName,sDDH]));
    end;
  end;
end;

procedure TFrmCostChk.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

function TFrmCostChk.GetItemValue(AViewInfo: TcxGridTableDataCellViewInfo;
  ItemFld: string): Double;
begin
  Result:=0;
  if AViewInfo.Item.DataBinding.FilterFieldName=ItemFld then begin
    Result:=VariantAsNumber(AViewInfo.Value);
  end;
end;

procedure TFrmCostChk.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if GetItemValue(AViewInfo,'汇率')>1 then begin   //说明非RMB
    ACanvas.Brush.Color:=clWebOrange;
  end else
  if GetItemValue(AViewInfo,'考核利润')<0 then begin   //亏损
    ACanvas.Brush.Color:=clRed;
  end else
  if GetItemValue(AViewInfo,'利润率')<0 then begin   //亏损
    ACanvas.Brush.Color:=clRed;
  end;
end;

procedure TFrmCostChk.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  YcbHS:Boolean;
begin
  inherited;
  YcbHS:=GetBB(cdsCBB,'已成本核算');
  AAllow:=HasRight('AllowEdtCBHSB') and (YcbHS=False) ;  //允许编辑《成本核算表》
end;

procedure TFrmCostChk.View1HLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDDH:string;
  vHL:Double;
begin
  inherited;
  sDDH:=GetSS(cdsCBB,'订单号');
  vHL:=VariantAsNumber(DisplayValue);
  SampleData(cdsCBB,'汇率',vHL,2);
  RunSQL(Format('UPDATE 订单号表 SET 汇率=%.2f WHERE 订单号=''%s'' ',[vHL,sDDH]));
end;

procedure TFrmCostChk.View1MLCBPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Pt:TPoint;
  sLX,sDDH:string;
begin
  inherited;
  sLX:='面料';
  sDDH:=GetSS(cdsCBB,'订单号');
  PnlMFLCBmx.Caption:=Format('订单:%s %s成本表',[sDDH,sLX]);
  GetCursorPos(Pt);
  PnlMFLCBmx.Left:=Pt.X-PnlMFLCBmx.Width;
  PnlMFLCBmx.Top:=Pt.Y-10-PnlTitle.Height-PnlCond.Height;
  if (PnlMFLCBmx.Top+PnlMFLCBmx.Height)>Screen.Height then begin   //超出屏幕下限范围
    PnlMFLCBmx.Top:=PnlMFLCBmx.Top- PnlMFLCBmx.Height-60;
  end;
  PnlMFLCBmx.Visible:=True;
  PnlMFLCBmx.BringToFront;
  CostFrame1.OpenMFCostData(cdsCBB,sLX,sDDH);
end;

procedure TFrmCostChk.View1RMBJEPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sDDH,sJEFld:string;
begin
  inherited;
  sJEFld:='销售金额';
  sDDH:=GetSS(cdsCBB,'订单号');
  ViewFHMx(cdsCBB,sDDH,sJEFld);  //查看发货明细
end;

procedure TFrmCostChk.View1FLCBPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Pt:TPoint;
  sLX,sDDH:string;
begin
  inherited;
  sLX:='辅料';
  sDDH:=GetSS(cdsCBB,'订单号');
  PnlMFLCBmx.Caption:=Format('订单:%s %s成本表',[sDDH,sLX]);
  GetCursorPos(Pt);
  PnlMFLCBmx.Left:=Pt.X-PnlMFLCBmx.Width;
  PnlMFLCBmx.Top:=Pt.Y-10-PnlTitle.Height-PnlCond.Height;
  if (PnlMFLCBmx.Top+PnlMFLCBmx.Height)>Screen.Height then begin   //超出屏幕下限范围
    PnlMFLCBmx.Top:=PnlMFLCBmx.Top- PnlMFLCBmx.Height-60;
  end;
  PnlMFLCBmx.Visible:=True;
  PnlMFLCBmx.BringToFront;
  CostFrame1.OpenMFCostData(cdsCBB,sLX,sDDH);
end;


procedure TFrmCostChk.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  newDDH:string;
begin
  inherited;
  if PnlMFLCBmx.Visible then begin
    newDDH:=GetSS(cdsCBB,'订单号');
    CostFrame1.OpenMFCostData(cdsCBB,CostFrame1.BindLX,newDDH);
  end;
end;

procedure TFrmCostChk.View1GCJGFPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sDDH,sJEFld:string;
begin
  inherited;
  sJEFld:='工厂加工费';
  sDDH:=GetSS(cdsCBB,'订单号');
  ViewFHMx(cdsCBB,sDDH,sJEFld);  //查看发货明细
end;

procedure TFrmCostChk.View1WGCBPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDDH:string;
  vJE:Double;
begin
  inherited;
  sDDH:=GetSS(cdsCBB,'订单号');
  vJE:=VariantAsNumber(DisplayValue);
  SampleData(cdsCBB,'外购成本',vJE,2);
  RunSQL(Format('UPDATE 订单号表 SET 外购成本=%.2f WHERE 订单号=''%s'' ',[vJE,sDDH]));
end;

procedure TFrmCostChk.View1WJGFPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDDH:string;
  vJE:Double;
begin
  inherited;
  sDDH:=GetSS(cdsCBB,'订单号');
  vJE:=VariantAsNumber(DisplayValue);
  SampleData(cdsCBB,'外加工费',vJE,2);
  RunSQL(Format('UPDATE 订单号表 SET 外加工费=%.2f WHERE 订单号=''%s'' ',[vJE,sDDH]));
end;

procedure TFrmCostChk.View1YJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDDH:string;
  vJE:Double;
begin
  inherited;
  sDDH:=GetSS(cdsCBB,'订单号');
  vJE:=VariantAsNumber(DisplayValue);
  SampleData(cdsCBB,'佣金',vJE,2);
  RunSQL(Format('UPDATE 订单号表 SET 佣金=%.2f WHERE 订单号=''%s'' ',[vJE,sDDH]));
end;

procedure TFrmCostChk.BtnSeeClick(Sender: TObject);
begin
  PnlMFLCBmx.Visible:=False;
  SetSearchCond;  //设置查询条件
  OpenData;  //打开数据
end;

procedure TFrmCostChk.BtnViewMLCRKClick(Sender: TObject);
begin
  inherited;
  OpenAsMDIForm(TFrmCRKmlrpt,FrmCRKmlrpt,Application.MainForm);
end;

procedure TFrmCostChk.ClassTimerTimer(Sender: TObject);
begin
  ClassTimer.Enabled:=False;
  SetPnlTitle; //设置面板标题
  BtnSee.Click;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  View1.DeleteInvalidColumn;  //删除无效的列
  View1.CreateDefaultFooter();
  View1.Tag:=1;
  FreshColumnStyle;     //刷新列样式
end;

procedure TFrmCostChk.CostFrame1View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  //
end;

procedure TFrmCostChk.CostFrame1View1JEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  //
end;

procedure TFrmCostChk.CostFrame1View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  //
end;

procedure TFrmCostChk.CostFrame1ViewCb1ColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  //
end;

procedure TFrmCostChk.CostFrame1ViewCb1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv:Double;
begin
  sFld:='单价';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(CostFrame1.cdsMF,sFld,vv);
  SampleData(CostFrame1.cdsMF,'金额','出库米数','单价',2);
  if CostFrame1.cdsMF.State in [dsInsert,dsEdit] then begin
    CostFrame1.cdsMF.Post;
  end;
end;

procedure TFrmCostChk.CostFrame1ViewCb1JEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv:Double;
begin
  sFld:='金额';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(CostFrame1.cdsMF,sFld,vv,2);
  SampleData(CostFrame1.cdsMF,'单价','金额','出库米数',4,'/');
  if CostFrame1.cdsMF.State in [dsInsert,dsEdit] then begin
    CostFrame1.cdsMF.Post;
  end;
end;

procedure TFrmCostChk.cxDateEdit0PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  BtnSee.Click;
end;

procedure TFrmCostChk.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if YearOf(cxDateEdit1.Date)>1910 then begin
    cxDateEdit2.Date:=MonEndDay(cxDateEdit1.Date);
  end;
  SetPnlTitle;  //设置面板标题
  BtnSee.Click;
end;

procedure TFrmCostChk.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SetPnlTitle;  //设置面板标题
  BtnSee.Click;
end;

procedure TFrmCostChk.cxLimitChkClick(Sender: TObject);
begin
  inherited;
  cxDateEdit0.Enabled:=cxLimitChk.Checked;
  BtnSee.Click;
end;

procedure TFrmCostChk.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if Assigned(CostFrame1) and CostFrame1.cdsMF.Active then begin
    if CostFrame1.cdsMF.State in [dsInsert,dsEdit] then CostFrame1.cdsMF.Post;
  end;
end;

procedure TFrmCostChk.FormCreate(Sender: TObject);
begin
  inherited;
  RQFld:='完单日期';
  cxDateEdit0.Date:=MonFirstDay(GoMonth(Date,-6));  //默认半年
  cxDateEdit1.Date:=MonFirstDay(Date);
  cxDateEdit2.Date:=MonEndDay(Date);
  SetPnlTitle;  //设置面板标题
end;

procedure TFrmCostChk.FormResize(Sender: TObject);
begin
  inherited;
  BtnViewMLCRK.Left:=BtnSee.Left;
  cxDateEdit0.Left:=cxLimitChk.Left+cxLimitChk.Width+4;
end;

procedure TFrmCostChk.FreshColumnStyle;     //刷新列样式
var
  Idx:Integer;
  Clm:TcxGridDBBandedColumn;
begin
  for Idx:=0 to View1.ColumnCount-1 do begin
    Clm:=View1.Columns[Idx];
    if Clm.Options.Editing=False then begin
      Clm.Styles.Content:=SvData.cxStyle1;
    end else
    if HasRight('AllowEdtCBHSB')=True then begin
      if MyPos(Clm.DataBinding.FieldName,'面料成本,辅料成本',',')>0 then begin
        Clm.Styles.Content:=SvData.cxStyle11;
      end;
    end else begin  //无修改权限
      Clm.Styles.Content:=SvData.cxStyle6;     //clMoneyGreen
    end;
  end;
end;

procedure TFrmCostChk.LblRQClick(Sender: TObject);
var
  Pt:TPoint;
begin
  inherited;
  Pt.X:=LblRQ.Left+PnlCond.Left+Self.Left;
  Pt.Y:=LblRQ.Top+LblRQ.Height+PnlCond.Top+Self.Top;
  Pt:=ClientToScreen(Pt);
  PopRQMenu1.Popup(Pt.X,Pt.Y);
end;

procedure TFrmCostChk.mnuHasHSClick(Sender: TObject);
var
  Idx,Kdx,Cnt,LastID:Integer;
  sID,IDs:string;
begin
  inherited;
  if HasRight('AllowEdtCBHSB')=False then begin
    MessageError('错误,您没有编辑成本核算的权限!请联系管理员.');
    Exit;
  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('错误,请先选择数据,按住CTRL或SHIFT多选.');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('错误,表格中未发现ID列!请联系管理员或用双击操作.');
    Exit;
  end;
  IDs:='';
  Cnt:=0;
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    sID:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then Continue;
    if IDs>'' then IDs:=IDs+',';
    IDs:=IDs+sID;
    Inc(Cnt);
  end;
  if IDs='' then Exit;
  if MessageYesCancel(Format('确认要将 %d 行数据标记为"已成本核算"吗?',[Cnt]))<>MrYes then Exit;
  DSQL.Clear;
  DSQL.Add(Format('UPDATE 订单号表 SET 已成本核算=1,核算人=''%s'',核算日期=GETDATE()',[PUserName]));
  DSQL.Add(Format('WHERE ID IN (%s)',[IDs]));
  try
    LastID:=GetII(cdsCBB,'ID');
    RunSQL(DSQL);
    if cdsCBB.Active then cdsCBB.Close;
    cdsCBB.Open;
    if cdsCBB.Locate('ID',LastID,[])=False then cdsCBB.First;
  except on E: Exception do
    ShowADOCError(cdsCBB,E);
  end;
end;

procedure TFrmCostChk.mnuUNhsClick(Sender: TObject);
var
  Idx,Kdx,Cnt,LastID:Integer;
  sID,IDs:string;
begin
  inherited;
  if HasRight('AllowEdtCBHSB')=False then begin
    MessageError('错误,您没有编辑成本核算的权限!请联系管理员.');
    Exit;
  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('错误,请先选择数据,按住CTRL或SHIFT多选.');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('错误,表格中未发现ID列!请联系管理员或用双击操作.');
    Exit;
  end;
  IDs:='';
  Cnt:=0;
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    sID:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then Continue;
    if IDs>'' then IDs:=IDs+',';
    IDs:=IDs+sID;
    Inc(Cnt);
  end;
  if IDs='' then Exit;
  if MessageYesCancel(Format('确认要将 %d 行数据标撤消吗?',[Cnt]))<>MrYes then Exit;
  DSQL.Clear;
  DSQL.Add(Format('UPDATE 订单号表 SET 已成本核算=0,核算人=''%s取消'',核算日期=NULL',[PUserName]));
  DSQL.Add(Format('WHERE ID IN (%s)',[IDs]));
  try
    LastID:=GetII(cdsCBB,'ID');
    RunSQL(DSQL);
    if cdsCBB.Active then cdsCBB.Close;
    cdsCBB.Open;
    if cdsCBB.Locate('ID',LastID,[])=False then cdsCBB.First;
  except on E: Exception do
    ShowADOCError(cdsCBB,E);
  end;
end;

procedure TFrmCostChk.mnuWDRQClick(Sender: TObject);
var
  aTag:Integer;
begin
  inherited;
  aTag:=(Sender as TMenuItem).Tag;
  if aTag=1 then RQFld:='完单日期'
  else if aTag=2 then RQFld:='工厂交期'
  else RQFld:='核算日期';
  BtnSee.Click;
end;

procedure TFrmCostChk.OpenData;   //打开数据
begin
  PnlMFLCBmx.Visible:=False;
  BtnSee.Enabled:=False;
  MsgPnl.ShowPnlCenter('正在查询数据中,请稍候......');
  try
    if cdsCBB.Active then cdsCBB.Close;
    try
      cdsCBB.Open;
    except on E: Exception do
      ShowADOCError(cdsCBB,E);
    end;
  finally
    MsgPnl.HidePnl();
    BtnSee.Enabled:=True;
  end;
end;

procedure TFrmCostChk.PnlMFLCBmxButtonClick(Sender: TObject);
begin
  inherited;
  if Assigned(CostFrame1) and CostFrame1.cdsMF.Active then begin
    if CostFrame1.cdsMF.State in [dsInsert,dsEdit] then CostFrame1.cdsMF.Post;
  end;
end;

procedure TFrmCostChk.PopHSMenu1Popup(Sender: TObject);
var
  hasHS:Boolean;
begin
  inherited;
  hasHS:=GetBB(cdsCBB,'已成本核算');
  mnuHasHS.Enabled:=not hasHS;
  mnuUNhs.Enabled:=hasHS;
end;

procedure TFrmCostChk.PopRQMenu1Popup(Sender: TObject);
begin
  inherited;
  mnuWDRQ.Checked:=(RQFld='完单日期');
  mnuGCJQ.Checked:=(RQFld='工厂交期');
  MnuHsRQ.Checked:=(RQFld='核算日期');
end;

procedure TFrmCostChk.RGHSstateClick(Sender: TObject);
begin
  inherited;
  BtnSee.Click;
end;

procedure TFrmCostChk.RGWDstateClick(Sender: TObject);
begin
  inherited;
  BtnSee.Click;
end;

procedure TFrmCostChk.SetPnlTitle;  //设置面板标题
var
  vYea,vMon1,vMon2:Integer;
begin
  vYea:=YearOf(cxDateEdit1.Date);
  if vYea=0 then vYea:=YearOf(Date);
  vMon1:=MonthOf(cxDateEdit1.Date);
  vMon2:=MonthOf(cxDateEdit2.Date);
  if vMon1=vMon2 then begin
    PnlTitle.Caption:=Format('%d年%d月成本核算表',[vYea,vMon1]);
  end else begin
    PnlTitle.Caption:=Format('%d年%d-%d月成本核算表',[vYea,vMon1,vMon2]);
  end;
end;

procedure TFrmCostChk.SetRQFld(Value: string);
begin
  if Value='' then Value:='完单日期';
  if FRQFld<>Value then FRQFld:=Value;
  LblRQ.Caption:=Format('%s ∨:',[FRQFld]);
end;

end.
