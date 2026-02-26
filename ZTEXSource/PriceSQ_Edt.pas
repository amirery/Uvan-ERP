unit PriceSQ_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, ComCtrls, ActnList, StdActns,
  cxGridCustomPopupMenu, cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxListView,
  StdCtrls, AutoGrpBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, Buttons,
  cxMaskEdit, cxButtonEdit, cxContainer, cxLabel, AutoPnl, Sign_RSFrame,
  cxDropDownEdit, cxDBEdit, cxCalendar, DateUtils, TypePublic, cxMemo;

type
  TFrmPriceSQEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    BoxLX: TcxDBComboBox;
    Label3: TLabel;
    BoxRQ: TcxDBDateEdit;
    Label4: TLabel;
    BoxZT: TcxDBTextEdit;
    Label5: TLabel;
    BoxZD: TcxDBTextEdit;
    View1LX: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KH: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1KB: TcxGridDBColumn;
    BoxLSJG: TcxDBMemo;
    procedure FormCreate(Sender: TObject);
    procedure View1BHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure InportRecBtnClick(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure cdsDtlAfterPost(DataSet: TDataSet);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure BoxLXPropertiesCloseUp(Sender: TObject);
    procedure BoxLXPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FLastBB:string;  //记忆的币别
    function GetLastBB(sLX:string=''):string;
  public
    { Public declarations }
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    function GetNewKeyNo(OthTbl:string=''):string; override;     //获取最新的单据编号
  end;

  function MakeNewPriceBatchNo(): string;  //生成新的价格批次号

var
  FrmPriceSQEdt: TFrmPriceSQEdt;

procedure OpenPriceSQ(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');

implementation

uses
  Sv_Data, MyPublic, Values, Product_New, Material_Library;

{$R *.dfm}

procedure OpenPriceSQ(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmPriceSQEdt := TFrmPriceSQEdt.Create(Application.MainForm);
  FrmPriceSQEdt.OpenNo := sOpenNO;
  FrmPriceSQEdt.BllState := aBllState;
  FrmPriceSQEdt.LinkTbl := ALinkTbl;
  FrmPriceSQEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmPriceSQEdt, Application.MainForm);
end;

function MakeNewPriceBatchNo(): string;   //生成新的价格批次号
var
  CurrentTime: TDateTime;
  Year, Month, Day, Hour, Min, Sec, MSec: Word;
  GUID: TGUID;
  GUIDStr: string;
begin
  // 生成时间部分 (10位)
  CurrentTime := Now;
  DecodeDate(CurrentTime, Year, Month, Day);
  DecodeTime(CurrentTime, Hour, Min, Sec, MSec);  // 这里只需要前两个参数，但必须提供所有参数
  
  // 生成GUID并取其前4个字符
  CreateGUID(GUID);
  GUIDStr := GUIDToString(GUID);
  
  // 移除括号和破折号，取前4个字符
  GUIDStr := StringReplace(GUIDStr, '{', '', [rfReplaceAll]);
  GUIDStr := StringReplace(GUIDStr, '}', '', [rfReplaceAll]);
  GUIDStr := StringReplace(GUIDStr, '-', '', [rfReplaceAll]);
  GUIDStr := UpperCase(GUIDStr);
  
  // 组合成14位批次号：10位时间 + 4位GUID
  Result := Format('%.2d%.2d%.2d', [
    Year mod 100,
    Month,
    Day
  ]) + Copy(GUIDStr, 1, 6);
end;


{ TFrmPriceSQEdt }

procedure TFrmPriceSQEdt.BoxLXPropertiesCloseUp(Sender: TObject);
var
  sLX:string;
begin
  inherited;
  sLX:=BoxLX.Text;
  FLastBB:=GetLastBB(sLX);
end;

procedure TFrmPriceSQEdt.BoxLXPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sLX:string;
begin
  inherited;
  sLX:=VarToStr(DisplayValue);
  SampleData(cdsMain,'类型',sLx);
  FLastBB:=GetLastBB(sLX);
end;

procedure TFrmPriceSQEdt.cdsDtlAfterOpen(DataSet: TDataSet);
var
  sBB:string;
begin
  inherited;
  sBB:=GetSS(DataSet,'币别');
  FLastBB:=sBB;
end;

procedure TFrmPriceSQEdt.cdsDtlAfterPost(DataSet: TDataSet);
var
  sBB:string;
begin
  inherited;
  sBB:=GetSS(DataSet,'币别');
  if sBB>'' then FLastBB:=sBB;
end;

procedure TFrmPriceSQEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'新建日期',Date,True);
  SampleData(DataSet,'最新日期',Date,True);
  SampleData(DataSet,'制单人',PUserName);
  SampleData(DataSet,'更新人',PUserName);
  SampleData(DataSet,'币别',GetLastBB(Getss(cdsMain,'类型')));
end;

procedure TFrmPriceSQEdt.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  if GetSS(cdsMain,'制单部门')='' then
    SampleData(cdsMain,'制单部门',PBmmc);
  if GetSS(cdsMain,'制单人')='' then
    SampleData(cdsMain,'制单人',PUserName);
  if YearOf(GetDD(cdsMain,'日期'))<2000 then
    SampleData(cdsMain,'日期',Date,True);
end;

procedure TFrmPriceSQEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  if (Pos('采购',PBmmc)>0) OR (Pos('印染',PBmmc)>0) then begin
    SampleData(cdsMain,'类型','采购');
  end else
  if (Pos('电子',PBmmc)>0) OR (Pos('电商',PBmmc)>0) OR (Pos('新媒',PBmmc)>0) then begin
    SampleData(cdsMain,'类型','销售');
  end else begin
    SampleData(cdsMain,'类型','外销');
  end;
  SampleData(cdsMain,'制单部门',PBmmc);
  SampleData(cdsMain,'制单人',PUserName);
  SampleData(cdsMain,'日期',Date,True);
end;

procedure TFrmPriceSQEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '价格审批表';  //主表名
  DtlTbl  := '价格审批表明细';  //明细表名
  KeyFld  := '价格批次';  //主表主键字段名
end;

function TFrmPriceSQEdt.GetLastBB(sLX:string=''): string;
begin
  if sLX='外销' then FLastBB:='USD'
  else if MyPos(sLX,'销售,内销,采购')>0 then FLastBB:='RMB';
  if FLastBB='' then begin
    sLX:=GetSS(cdsMain,'类型');
    if sLX='外销' then FLastBB:='USD'
    else FLastBB:='RMB';
  end;
  Result:=FLastBB;
end;

function TFrmPriceSQEdt.GetNewKeyNo(OthTbl: string): string;
begin
  Result:=MakeNewPriceBatchNo();   //生成新的价格批次号
end;

procedure TFrmPriceSQEdt.InportRecBtnClick(Sender: TObject);
var
  sLx:string;
begin
  sLx:=GetSS(cdsMain,'类型');
  if sLx='' then begin
    sLX:='外销';
    SampleData(cdsMain,'类型',sLx);
  end;
  if MyPos(sLx,'外销,销售',',')>0 then begin
    SelProduct(cdsDtl,True);
  end else begin
    SelectMaterial(cdsDtl);
  end;
end;

procedure TFrmPriceSQEdt.OnReWriteDtlKey;   //在重写明细主键时执行的事务
var
  sLX:string;
begin
  inherited;
  sLX:=GetSS(cdsMain,'类型');
  SampleData(cdsDtl,'cdsMain',sLx);
end;

procedure TFrmPriceSQEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(View1BB,'F_外币汇率表','简写');
  FreshComboBox(View1DW,'F_数量单位','数量单位');
end;

procedure TFrmPriceSQEdt.View1BHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;;
end;

procedure TFrmPriceSQEdt.View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Price:Double;
  Fld,sHis,sDate:string;
begin
  inherited;
  Fld:='单价';
  Price:=VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,Price);
  sDate:=FormatDateTime('m月d日 hh:nn',Now);
  sHis:=Format('单价:%.2f,日期:%s,%s',[Price,sDate,PUserName]);
  GList.Text:=GetSS(cdsDtl,'历史价格');
  GList.Insert(0,sHis);
  SampleData(cdsDtl,'历史价格',GList.Text);

  SampleData(cdsDtl,'最新日期',Date,True);
  SampleData(cdsDtl,'更新人',PUserName);

end;

end.
