unit PMC_MLgxWeekJH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, PMC_BaseJH, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, ADODB, ExtCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxButtonEdit, StdCtrls, Buttons,
  cxContainer, cxMaskEdit, cxDropDownEdit, cxCalendar, AutoPnl, DateUtils;

type
  TFrmPmcMLGxWeekJH = class(TFrmPMCbaseJH)
    Label3: TLabel;
    Label4: TLabel;
    BtnPWeek: TSpeedButton;
    BtnNWeek: TSpeedButton;
    cxWeek: TcxComboBox;
    Label5: TLabel;
    BoxGX: TcxComboBox;
    View1JZJQ: TcxGridDBBandedColumn;
    View1GX: TcxGridDBBandedColumn;
    procedure ClassTimerTimer(Sender: TObject);
    procedure BtnPWeekClick(Sender: TObject);
    procedure BtnNWeekClick(Sender: TObject);
    procedure cxWeekPropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    FWeekNo:Integer;
    FGxMC:string;
    procedure SetGxMC(Value:string);
    procedure FreshcxWeekItems;  //刷新周的下拉列表
    procedure SetWeekNo(Value:Integer);
    procedure SetBEBoxDate(AYear,AWeek:Integer);  //根据第N周设置起止日期
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); overload; override;
    constructor Create(AOwner: TComponent; sGxMC:string); reintroduce; overload;

    function FindBandByWkNo(WkIdx:Integer):TcxGridBand; virtual;   //查找Band,没有的话创建
    procedure OpenData; override;
    procedure reMakeViewColumn; override;  //重新刷新和创建表格列
    property WeekNo:Integer read FWeekNo write SetWeekNo;
    property GxMC:string read FGxMC write SetGxMC;
  end;

var
  FrmPmcMLGxWeekJH: TFrmPmcMLGxWeekJH;

procedure OpenPmcMLGxWeekJH(GxMC:string='白坯');  //打开PMC面料工序周计划

implementation

uses Sv_Data,MyPublic,Values,MLJH_Edt;

{$R *.dfm}

procedure OpenPmcMLGxWeekJH(GxMC:string);  //打开PMC面料工序周计划
begin
  FrmPmcMLGxWeekJH:=TFrmPmcMLGxWeekJH.Create(Application.MainForm,GxMC);
  ShowMdiForm(FrmPmcMLGxWeekJH);
end;

{ TFrmPmcMLGxWeekJH }

constructor TFrmPmcMLGxWeekJH.Create(AOwner: TComponent);
begin
  inherited;

end;

procedure TFrmPmcMLGxWeekJH.BtnNWeekClick(Sender: TObject);
begin
  cxDateEdit1.Date:=cxDateEdit1.Date+7;
  cxDateEdit2.Date:=cxDateEdit2.Date+7;
  WeekNo:=WeekOf(cxDateEdit1.Date);
  SeeBtn.Click;
end;

procedure TFrmPmcMLGxWeekJH.BtnPWeekClick(Sender: TObject);
begin
  cxDateEdit1.Date:=cxDateEdit1.Date-7;
  cxDateEdit2.Date:=cxDateEdit2.Date-7;
  WeekNo:=WeekOf(cxDateEdit1.Date);
  SeeBtn.Click;
end;

procedure TFrmPmcMLGxWeekJH.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  cxDateEdit1.Date:=Date;
  cxDateEdit2.Date:=Date+7;
  FreshcxWeekItems;    //刷新周的下拉列表
  WeekNo:=WeekOf(Date);
  SetBEBoxDate(0,WeekNo);
  Self.Update;
  FreshComboBox(BoxGX,'面料计划明细View','工序');
  if BoxGX.Properties.Items.IndexOf('白坯')=-1 then begin
    BoxGX.Properties.Items.Insert(0,'白坯');
  end;
  BoxGX.ItemIndex:=0;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;  //打开数据
end;

constructor TFrmPmcMLGxWeekJH.Create(AOwner: TComponent; sGxMC: string);
begin
  Create(AOwner);
  GxMc:=sGxMC;
end;

procedure TFrmPmcMLGxWeekJH.cxDateEdit1PropertiesCloseUp(Sender: TObject);
var
  LastDate:TDateTime;
begin
  LastDate:=cxDateEdit1.Date;
  WeekNo:=WeekOf(LastDate);
  cxDateEdit1.Date:=LastDate;
  cxDateEdit2.Date:=LastDate+6;
end;

procedure TFrmPmcMLGxWeekJH.cxWeekPropertiesCloseUp(Sender: TObject);
var
  sTxt:string;
begin
  sTxt:=cxWeek.Text;
  WeekNo:=StrToInt(sTxt);
end;

function TFrmPmcMLGxWeekJH.FindBandByWkNo(WkIdx: Integer): TcxGridBand;    //查找Band,没有的话创建
var
  Idx:Integer;
  sCap:string;
  OutBand:TcxGridBand;
begin
  OutBand:=nil;
  sCap:=Format('第 %d 周',[WkIdx]);
  for Idx:=1 to View1.Bands.Count-1 do begin
    if View1.Bands[Idx].Caption=sCap then begin
      OutBand:=View1.Bands[Idx];
      Break;
    end;
  end;
  if Assigned(OutBand)=False then begin
    OutBand:=View1.Bands.Add;
    OutBand.Caption:=sCap;
    OutBand.Visible:=True;
  end;
  Result:=OutBand;
end;

procedure TFrmPmcMLGxWeekJH.FreshcxWeekItems;
var
  Idx:Integer;
begin
  cxWeek.Properties.Items.Clear;
  for Idx:=1 to 53 do begin
    cxWeek.Properties.Items.Add(IntToStr(Idx));
  end;
end;

procedure TFrmPmcMLGxWeekJH.OpenData;
var
  sDay1,sDay2,sDDH:string;
begin
  WeekNo:=WeekNo;  //刷新一下标题
  GxMC:=BoxGX.Text;

  sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDDH:=Trim(BoxDDH.Text);
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text:=Format('DBO.PMC面料工序周计划 ''%s'',''%s'',''%s'',''%s'' ',[sDay1,sDay2,GxMC,sDDH]);
  MsgPnl.ShowPnlCenter('正在打开数据,请稍候...');
  View1.BeginUpdate;
  try
    try
      cdsMain.Open;
      MsgPnl.ShowPnlCenter('数据已打开!');
    except on E: Exception do
      CopyTo(cdsMain.SQL.Text,E);
    end;
    reMakeViewColumn;      //重新刷新和创建表格列
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl(1500);
  end;
end;

procedure TFrmPmcMLGxWeekJH.reMakeViewColumn;
var
  Idx,WkIdx:Integer;
  sWkDay,DFld:string;
  ColD:TcxGridDBBandedColumn;
  Band:TcxGridBand;
  DFldRQ:TDateTime;
begin
  try
    DropNo99Column;       //删除所有Tag<>99的列
    WkIdx:=WeekOf(cxDateEdit1.Date);
    View1.Bands[1].Caption:=Format('第 %d 周',[WkIdx]);
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      DFld:=cdsMain.Fields[Idx].FieldName;
      if Copy(DFld,1,1)<>'D' then Continue;       //  ,E,F
      DFldRQ:=GetDFldRQ(DFld);   //返回日期字段对应的日期
      WkIdx:=WeekOf(DFldRQ);     //第多少周

      Band:=FindBandByWkNo(WkIdx);   //查找Band
      
      sWkDay:=GetWeekDayCap(DFldRQ);   //周一       //获取日期字段是周几,并返回标题周几

      ColD:=View1.CreateColumnForFieldName(DFld);
      ColD.Caption:=sWkDay;
      ColD.Width:=70;
      ColD.HeaderAlignmentHorz:=taCenter;
      ColD.PropertiesClass:=TcxTextEditProperties;
      TcxTextEditProperties(ColD.Properties).OnValidate:=ViewDay01PropertiesValidate;
      TcxTextEditProperties(ColD.Properties).Alignment.Horz:=taCenter;
      ColD.Position.BandIndex:=Band.Index;
      ColD.Visible:=True;
    end;
  finally
  end;
end;

procedure TFrmPmcMLGxWeekJH.SetBEBoxDate(AYear, AWeek: Integer);
var
  AStartDate,AEndDate: TDateTime;
begin
  if AYear<=0 then AYear:=YearOf(cxDateEdit2.Date);
  if AYear<=1980 then AYear:=YearOf(Date);
  if AWeek<=0 then AWeek:=1;
  GetWeekDates(AYear,AWeek,AStartDate,AEndDate);   //获取某年某周的日期起止
  cxDateEdit1.Date:=AStartDate;
  cxDateEdit2.Date:=AEndDate;
end;

procedure TFrmPmcMLGxWeekJH.SetGxMC(Value: string);
begin
  if Value='' then Value:='白坯';
  if FGxMC<>Value then FGxMC:=Value;
  PnlTitle.Caption:=Format('PMC 面料工序(第%d周)%s计划',[FWeekNo,FGxMC]);
  Self.Caption:=PnlTitle.Caption;
end;

procedure TFrmPmcMLGxWeekJH.SetWeekNo(Value: Integer);
begin
  if FWeekNo<>Value then begin
    FWeekNo:=Value;
    cxWeek.Text:=IntToStr(FWeekNo);
  end;
  PnlTitle.Caption:=Format('PMC 面料工序(第%d周)%s计划',[FWeekNo,FGxMC]);
  Self.Caption:=PnlTitle.Caption;
  View1.Bands[0].Caption:=Format('面料 (第%d周)',[FWeekNo]);
end;

procedure TFrmPmcMLGxWeekJH.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  vRQ:TDateTime;
  DDH,JHH:string;
begin
  inherited;
  if CurFld='' then Exit;
  if Copy(CurFld,1,1)<>'D' then Exit;
  vRQ:=GetDFldRQ(CurFld);
  DDH:=GetSS(cdsMain,'订单号');
  JHH:=GetFldValue('面料计划明细View','计划号','订单号='+addYH(DDH)+' AND CONVERT(VARCHAR(8),基准交期,112)='+AddYH(vRQ));
  if JHH='' then Exit;
  OpenMLJHEdt(JHH);
end;

end.
