unit PMC_WeekGxSCJH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, PMC_MonSCJH, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxDropDownEdit, ADODB, ExtCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, Buttons, cxContainer,
  cxMaskEdit, cxCalendar, AutoPnl, DateUtils, Menus, cxButtonEdit;

type
  TFrmPMCWeekGxSCJH = class(TFrmPMCmonSCJH)
    Label3: TLabel;
    cxWeek: TcxComboBox;
    Label4: TLabel;
    BtnPWeek: TSpeedButton;
    BtnNWeek: TSpeedButton;
    BtnSaveTo: TBitBtn;
    PopupMenu1: TPopupMenu;
    MnuSasCJjhB: TMenuItem;
    MnuSasFRjhB: TMenuItem;
    MnuSasKKjhB: TMenuItem;
    MnuSasBZjhB: TMenuItem;
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxWeekPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxWeekPropertiesCloseUp(Sender: TObject);
    procedure BtnPWeekClick(Sender: TObject);
    procedure BtnNWeekClick(Sender: TObject);
    procedure BtnSaveToClick(Sender: TObject);
    procedure MnuSasCJjhBClick(Sender: TObject);
    procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
  private
    { Private declarations }
    FWeekNo:Integer;
    FGxMC:string;
    procedure SetGxMC(Value:string);
    procedure FreshcxWeekItems;  //刷新周的下拉列表
    procedure SetWeekNo(Value:Integer);
    procedure SetBEBoxDate(AYear,AWeek:Integer);  //根据第N周设置起止日期
    procedure MakeZJBandAndColumn;  //创建总计Band和列
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); overload; override;
    constructor Create(AOwner: TComponent; sGxMC:string); reintroduce; overload;

    procedure OpenData; override;
    procedure reMakeViewColumn; override;  //重新刷新和创建表格列
    property WeekNo:Integer read FWeekNo write SetWeekNo;
    property GxMC:string read FGxMC write SetGxMC;
  end;

var
  FrmPMCWeekGxSCJH: TFrmPMCWeekGxSCJH;

procedure OpenPMCWeekGxSCJH(sGxMC:string='');  //打开PMC工序周生产计划

implementation

uses Sv_Data,MyPublic,Values,PMC_CopyWeekSCJH, PMC_WeekSCJH;

{$R *.dfm}

procedure OpenPMCWeekGxSCJH(sGxMC:string='');  //打开PMC工序周生产计划
begin
  FrmPMCWeekGxSCJH:=TFrmPMCWeekGxSCJH.Create(Application.MainForm,sGxMC);
  ShowMdiForm(FrmPMCWeekGxSCJH,Application.MainForm);
end;

{ TFrmPMCWeekSCJH }

procedure TFrmPMCWeekGxSCJH.BtnNWeekClick(Sender: TObject);
var
  vWk:Integer;
  BDate,EDate:TDateTime;
begin
  inherited;
  vWk:=WeekNo+1;
  if vWk>52 then begin
    BDate:=cxDateEdit1.Date+7;
    EDate:=cxDateEdit2.Date+7;
    cxDateEdit1.Date:=BDate;
    cxDateEdit2.Date:=EDate;
    vWk:=WeekOf(BDate);
  end;
  WeekNo:=vWk;
  SeeBtn.Click;
end;

procedure TFrmPMCWeekGxSCJH.BtnPWeekClick(Sender: TObject);
var
  vWk:Integer;
  BDate,EDate:TDateTime;
begin
  inherited;
  vWk:=WeekNo-1;
  if vWk<=0 then begin
    BDate:=cxDateEdit1.Date-7;
    EDate:=cxDateEdit2.Date-7;
    cxDateEdit1.Date:=BDate;
    cxDateEdit2.Date:=EDate;
    vWk:=WeekOf(BDate);
  end;
  WeekNo:=vWk;
  SeeBtn.Click;
end;

procedure TFrmPMCWeekGxSCJH.BtnSaveToClick(Sender: TObject);
var
  pt:TPoint;
begin
  inherited;
  pt.X:=BtnSaveTo.Left;
  pt.Y:=BtnSaveTo.Top+BtnSaveTo.Height+PnlTool.Top;
  pt:=ClientToScreen(pt);
  PopupMenu1.Popup(pt.X,pt.Y);
end;

procedure TFrmPMCWeekGxSCJH.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  FreshcxWeekItems;    //刷新周的下拉列表
  WeekNo:=WeekOf(Date);
  SetBEBoxDate(0,WeekNo);
  Self.Update;
  FreshComboBox(View1GX,'F_车间工序','工序名称');
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;  //打开数据
end;

constructor TFrmPMCWeekGxSCJH.Create(AOwner: TComponent);
begin
  inherited;
end;

constructor TFrmPMCWeekGxSCJH.Create(AOwner: TComponent; sGxMC: string);
begin
  Create(AOwner);
  GxMc:=sGxMC;
end;

procedure TFrmPMCWeekGxSCJH.cxDateEdit1PropertiesCloseUp(Sender: TObject);
var
  LastDate:TDateTime;
begin
  LastDate:=cxDateEdit1.Date;
  WeekNo:=WeekOf(LastDate);
  cxDateEdit1.Date:=LastDate;
  cxDateEdit2.Date:=LastDate+6;
end;

procedure TFrmPMCWeekGxSCJH.cxWeekPropertiesCloseUp(Sender: TObject);
var
  sTxt:string;
begin
  inherited;
  sTxt:=cxWeek.Text;
  WeekNo:=StrToInt(sTxt);
end;

procedure TFrmPMCWeekGxSCJH.cxWeekPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
//  WeekNo:=StrToIntDef(VarToStr(DisplayValue),1);
//  Sleep(200);
//  SeeBtn.Click;
end;

procedure TFrmPMCWeekGxSCJH.FreshcxWeekItems;    //刷新周的下拉列表
var
  Idx:Integer;
begin
  cxWeek.Properties.Items.Clear;
  for Idx:=1 to 53 do begin
    cxWeek.Properties.Items.Add(IntToStr(Idx));
  end;
end;

procedure TFrmPMCWeekGxSCJH.MnuSasCJjhBClick(Sender: TObject);
var
  SouLX,toGxMC:string;
begin
  inherited;
  SouLX:='月';
  toGxMC:=TMenuItem(Sender).Hint;
  if MessageYesCancel(Format('确认要另存为"%s"周计划表吗?',[toGxMC]))<>mrYes then Exit;
  if PMCCopyWeekSCJH(cxDateEdit1.Date,cxDateEdit2.Date,toGxMC,SouLX)=True then begin  //复制周生产计划至工序周生产计划
    MessageConfirmation(Format('恭喜,另存为"%s"周计划表成功.',[toGxMC]));
  end;
end;

procedure TFrmPMCWeekGxSCJH.OpenData;
var
  sDay1,sDay2,sDDH:string;
begin
  WeekNo:=WeekNo;  //刷新一下标题

  sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDDH:=Trim(BoxDDH.Text);
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text:=Format('DBO.PMC周工序生产计划表 ''%s'',''%s'',''%s'',''%s'' ',[sDay1,sDay2,GxMC,sDDH]);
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

procedure TFrmPMCWeekGxSCJH.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  MnuSasCJjhB.Visible:=(GxMC<>MnuSasCJjhB.Hint);
  MnuSasFRjhB.Visible:=(GxMC<>MnuSasFRjhB.Hint);
  MnuSasKKjhB.Visible:=(GxMC<>MnuSasKKjhB.Hint);
  MnuSasBZjhB.Visible:=(GxMC<>MnuSasBZjhB.Hint);

  MnuSasCJjhB.Enabled:=HasRight('AllowEdtPMCCjWeekSCJH');
  MnuSasFRjhB.Enabled:=HasRight('AllowEdtPMCFrWeekSCJH');
  MnuSasKKjhB.Enabled:=HasRight('AllowEdtPMCKkWeekSCJH');
  MnuSasBZjhB.Enabled:=HasRight('AllowEdtPMCBzWeekSCJH');
end;

procedure TFrmPMCWeekGxSCJH.reMakeViewColumn;      //重新刷新和创建表格列
var
  Idx,AYear:Integer;
  Fld,sWkDay,DFld,EFld,FFld:string;
  ColD,ColE,ColF:TcxGridDBBandedColumn;
  Band:TcxGridBand;
begin
  AYear:=YearOf(cxDateEdit1.Date);
  try
    DropNo99Column;       //删除所有Tag<>99的列
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      Fld:=cdsMain.Fields[Idx].FieldName;
      if Pos(Copy(Fld,1,1),'D')=0 then Continue;       //  ,E,F
      DFld:='D'+Copy(Fld,2,Length(Fld));
      EFld:='E'+Copy(Fld,2,Length(Fld));
      FFld:='F'+Copy(Fld,2,Length(Fld));
      sWkDay:=GetWeekDayCap(AYear,Fld);   //周一       //获取日期字段是周几,并返回标题周几
      Band:=View1.Bands.Add;
      Band.Caption:=sWkDay;

      ColD:=View1.CreateColumnForFieldName(DFld);
      ColD.Caption:='计划';
      ColD.Width:=70;
      ColD.HeaderAlignmentHorz:=taCenter;
      ColD.PropertiesClass:=TcxTextEditProperties;
      TcxTextEditProperties(ColD.Properties).OnValidate:=ViewDay01PropertiesValidate;
      TcxTextEditProperties(ColD.Properties).Alignment.Horz:=taCenter;
      ColD.Position.BandIndex:=Band.Index;
      ColD.Visible:=True;

      ColE:=View1.CreateColumnForFieldName(EFld);
      ColE.Caption:='实际';
      ColE.Width:=70;
      ColE.HeaderAlignmentHorz:=taCenter;
      ColE.PropertiesClass:=TcxTextEditProperties;
      TcxTextEditProperties(ColE.Properties).OnValidate:=ViewDay01PropertiesValidate;
      TcxTextEditProperties(ColE.Properties).Alignment.Horz:=taCenter;
      ColE.Position.BandIndex:=Band.Index;
      ColE.Visible:=True;

      ColF:=View1.CreateColumnForFieldName(FFld);
      ColF.Caption:='差异';
      ColF.Width:=70;
      ColF.HeaderAlignmentHorz:=taCenter;
      ColF.PropertiesClass:=TcxTextEditProperties;
      TcxTextEditProperties(ColF.Properties).OnValidate:=ViewDay01PropertiesValidate;
      TcxTextEditProperties(ColF.Properties).Alignment.Horz:=taCenter;
      ColF.Position.BandIndex:=Band.Index;
      ColF.Visible:=True;

    end;
    //总计Band
    MakeZJBandAndColumn;  //创建总计Band和列

  finally
  end;
end;

procedure TFrmPMCWeekGxSCJH.MakeZJBandAndColumn;  //创建总计Band和列
var
  DFld,EFld,FFld:string;
  ColD,ColE,ColF:TcxGridDBBandedColumn;
  Band:TcxGridBand;
begin
  DFld:='总计';
  EFld:='总计E';
  FFld:='总计F';
  Band:=View1.Bands.Add;
  Band.Caption:='总计';

  ColD:=View1.CreateColumnForFieldName(DFld);
  ColD.Caption:='计划';
  ColD.Width:=70;
  ColD.HeaderAlignmentHorz:=taCenter;
  ColD.PropertiesClass:=TcxTextEditProperties;
  TcxTextEditProperties(ColD.Properties).OnValidate:=ViewDay01PropertiesValidate;
  TcxTextEditProperties(ColD.Properties).Alignment.Horz:=taCenter;
  ColD.Position.BandIndex:=Band.Index;
  ColD.Visible:=True;

  ColE:=View1.CreateColumnForFieldName(EFld);
  ColE.Caption:='实际';
  ColE.Width:=70;
  ColE.HeaderAlignmentHorz:=taCenter;
  ColE.PropertiesClass:=TcxTextEditProperties;
  TcxTextEditProperties(ColE.Properties).OnValidate:=ViewDay01PropertiesValidate;
  TcxTextEditProperties(ColE.Properties).Alignment.Horz:=taCenter;
  ColE.Position.BandIndex:=Band.Index;
  ColE.Visible:=True;

  ColF:=View1.CreateColumnForFieldName(FFld);
  ColF.Caption:='差异';
  ColF.Width:=70;
  ColF.HeaderAlignmentHorz:=taCenter;
  ColF.PropertiesClass:=TcxTextEditProperties;
  TcxTextEditProperties(ColF.Properties).OnValidate:=ViewDay01PropertiesValidate;
  TcxTextEditProperties(ColF.Properties).Alignment.Horz:=taCenter;
  ColF.Position.BandIndex:=Band.Index;
  ColF.Visible:=True;

end;


procedure TFrmPMCWeekGxSCJH.SetBEBoxDate(AYear,AWeek:Integer);    //根据第N周设置起止日期
var
  AStartDate,AEndDate: TDateTime;
begin
  if AYear<=0 then AYear:=YearOf(cxDateEdit1.Date);
  if AYear<=1980 then AYear:=YearOf(Date);
  if AWeek<=0 then AWeek:=1;
  GetWeekDates(AYear,AWeek,AStartDate,AEndDate);   //获取某年某周的日期起止
  cxDateEdit1.Date:=AStartDate;
  cxDateEdit2.Date:=AEndDate;
end;

procedure TFrmPMCWeekGxSCJH.SetGxMC(Value: string);
begin
  if Value='' then Value:='裁剪';
  if FGxMC<>Value then FGxMC:=Value;
  PnlTitle.Caption:=Format('PMC (第%d周)%s工序生产计划',[FWeekNo,FGxMC]);
  Self.Caption:=PnlTitle.Caption;
end;

procedure TFrmPMCWeekGxSCJH.SetWeekNo(Value: Integer);
begin
  if FWeekNo<>Value then begin
    FWeekNo:=Value;
    cxWeek.Text:=IntToStr(FWeekNo);
    SetBEBoxDate(0,FWeekNo);    //根据第N周设置起止日期
  end;
  PnlTitle.Caption:=Format('PMC (第%d周)%s工序生产计划',[FWeekNo,FGxMC]);
  Self.Caption:=PnlTitle.Caption;
  View1.Bands[0].Caption:=Format('订单 (第%d周)',[FWeekNo]);
end;

procedure TFrmPMCWeekGxSCJH.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Fld,Ddh:string;
begin
  Fld:=AItem.DataBinding.FilterFieldName;
  AAllow:=((Copy(Fld,1,1)='D') or (MyPos(Fld,'工厂,瓶颈工序,生产ST',',')>0)) and HasRight('AllowEdtPMCWeekSCJH');     //如果有编辑月生产计划的权限
  Ddh:=Copy(GetSS(cdsMain,'订单号'),1,5);
  if Ddh='=====' then begin
    AAllow:=False;
  end else
  if Ddh='--#1#' then begin //排产时间自动计算
    AAllow:=False;
  end else
  if Ddh='--#4#' then begin //可用时间自动计算
    AAllow:=False;
  end else
  if Ddh='--#5#' then begin //负荷率（%）自动计算
    AAllow:=False;
  end;
end;

end.
