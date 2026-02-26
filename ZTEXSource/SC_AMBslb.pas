unit SC_AMBslb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxPC, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, StdCtrls, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid,
  ADODB, ComCtrls, cxLookAndFeelPainters, cxGridExportLink, Menus;

type
  TFrmAMBslb = class(TFrmBase)
    PnlTop: TAutoPanel;
    cxTab1: TcxTabControl;
    Label1: TLabel;
    BoxDDH: TcxButtonEdit;
    BtnSee: TSpeedButton;
    LblTitle: TLabel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    MsgPnl: TAutoPanel;
    pBar: TProgressBar;
    OpenTimer: TTimer;
    BtnExport: TBitBtn;
    dlgSave1: TSaveDialog;
    View1RQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1MLDJ: TcxGridDBBandedColumn;
    View1MLYL: TcxGridDBBandedColumn;
    View1MZCB: TcxGridDBBandedColumn;
    View1KYSL: TcxGridDBBandedColumn;
    View1QXSL: TcxGridDBBandedColumn;
    View1GJSL: TcxGridDBBandedColumn;
    View1DZSL: TcxGridDBBandedColumn;
    View1CKSL: TcxGridDBBandedColumn;
    View1ZXSL: TcxGridDBBandedColumn;
    View1XBSL: TcxGridDBBandedColumn;
    View1JGDJ: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    DataPopMnu: TPopupMenu;
    MnuOne: TMenuItem;
    MnuAll: TMenuItem;
    N1: TMenuItem;
    E1: TMenuItem;
    View1SHL: TcxGridDBBandedColumn;
    View1LX: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1CPBH: TcxGridDBBandedColumn;
    View1MBYS: TcxGridDBBandedColumn;
    View1PJYS: TcxGridDBBandedColumn;
    View1DKYS: TcxGridDBBandedColumn;
    View1hasInit: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxDDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BtnSeeClick(Sender: TObject);
    procedure cxTab1DblClick(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure cdsMainFetchProgress(DataSet: TCustomADODataSet; Progress,
      MaxProgress: Integer; var EventStatus: TEventStatus);
    procedure BtnExportClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1MLDJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1MLYLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure E1Click(Sender: TObject);
    procedure MnuOneClick(Sender: TObject);
    procedure MnuAllClick(Sender: TObject);
  private
    { Private declarations }
    FOldCond:string;
    procedure InitDDH;    //初始一下历史订单号

    procedure SyncCPBaseInfo(var QCP:TADOQuery);  //同步产品的基础信息
  public
    { Public declarations }
    CurItem:string;  //当前聚焦的字段
    procedure OpenData;  //打开数据
  end;

var
  FrmAMBslb: TFrmAMBslb;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH;

{$R *.dfm}

{ TFrmDDHShzb }

procedure TFrmAMBslb.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH:=SelDDH('');
  if DDH='' then Exit;
  BoxDDH.Text:=DDH;
  BtnSee.Click;
end;

procedure TFrmAMBslb.BoxDDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH:=VarToStr(DisplayValue);
  if DDH='' then Exit;
  BoxDDH.Text:=DDH;
  BtnSee.Click;
end;

procedure TFrmAMBslb.BtnExportClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  dlgSave1.InitialDir:=ExtractFilePath(ParamStr(0));
  dlgSave1.FileName := Format('%s-%s.xlsx', [LblTitle.Caption, cxTab1.Tabs[cxTab1.TabIndex].Caption]);
  If dlgSave1.Execute = False Then Exit;
  sFile := dlgSave1.FileName;
  ExportGridToExcel(sFile, cxGrid1, True, True);
  MessageInformation('温馨提示：已导出至文件' + sFile);
end;

procedure TFrmAMBslb.BtnSeeClick(Sender: TObject);
var
  DDH:string;
  Kdx:Integer;
begin
  inherited;
  DDH:=Trim(BoxDDH.Text);
  if DDH='' then begin
    cxTab1.TabIndex:=0;
    OpenData;  //打开数据
  end else begin
    Kdx := cxTab1.Tabs.IndexOf(DDH);
    if Kdx=-1 then begin
      Kdx:=cxTab1.Tabs.Add(DDH);
    end;
    cxTab1.TabIndex:=Kdx;
    OpenData; //打开对应订单号的数据
  end;
end;

procedure TFrmAMBslb.cdsMainFetchProgress(DataSet: TCustomADODataSet; Progress,
  MaxProgress: Integer; var EventStatus: TEventStatus);
begin
  inherited;
//  pBar.Max:=MaxProgress;
  pBar.Position:=Progress;
  pBar.Update;
end;

procedure TFrmAMBslb.cxTab1Change(Sender: TObject);
begin
  inherited;
  OpenData;  //切换标签时打开数据
end;

procedure TFrmAMBslb.cxTab1DblClick(Sender: TObject);
var
  Kdx:Integer;
begin
  inherited;
  Kdx:=cxTab1.TabIndex;
  if Kdx<=0 then Exit;
  cxTab1.Tabs.Delete(Kdx);
  cxTab1.TabIndex:=Kdx-1;
  OpenData;  //重新打开数据
end;

procedure TFrmAMBslb.E1Click(Sender: TObject);
begin
  inherited;
  BtnExport.Click;
end;

procedure TFrmAMBslb.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmAMBslb.InitDDH;  //初始一下历史订单号
var
  HisDDH:string;
begin
  HisDDH:=Get_Prop(Format('[%s]之阿米巴订单号',[PuserName]),'');  //获取存储的历史订单号
  HisDDH:=StringReplace(HisDDH,'所有订单','',[]);
  BoxDDH.Text:=HisDDH;
end;

procedure TFrmAMBslb.MnuAllClick(Sender: TObject);
var
  QCP:TADOQuery;
  Mark:TBookmark;
begin
  inherited;
  if MessageYesCancel('确认要同步本表所有产品编码的基础数据吗?')<>mrYes then Exit;
  View1.BeginUpdate;
  try
    Mark:=cdsMain.GetBookmark;
    cdsMain.First;
    while not cdsMain.Eof do begin
      MsgPnl.ShowPnlCenter(Format('正在刷新"%s-%s",请稍候...',[Getss(cdsMain,'花型中文名称'),Getss(cdsMain,'产品规格')]));
      SyncCPBaseInfo(QCP);  //同步产品的基础信息
      cdsMain.Next;
    end;
    if cdsMain.BookmarkValid(Mark) then cdsMain.GotoBookmark(Mark)
    else cdsMain.First;
    MsgPnl.ShowPnlCenter('恭喜,恭喜,同步完成.');
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl(800);
    if Assigned(QCP) then QCP.Free;
  end;
end;

procedure TFrmAMBslb.MnuOneClick(Sender: TObject);
var
  QCP:TADOQuery;
begin
  inherited;
  if MessageYesCancel('确认要同步本行产品编码的基础数据吗?')<>mrYes then Exit;
  SyncCPBaseInfo(QCP);  //同步产品的基础信息
  if Assigned(QCP) then QCP.Free;
end;

procedure TFrmAMBslb.OpenData;  //打开数据
var
  DDH,Cond:string;
  recCnt:Integer;
begin
  Cond:='(1=1)';
  if cxTab1.TabIndex>0 then begin
    DDH:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
    if FldValueExist('生产_阿米巴算料表View','订单号',DDH)=True then begin
      Cond:=Format('订单号=''%s''',[DDH]);
    end else begin
      Cond:=Format('订单号 LIKE ''%s''',['%'+DDH+'%']);
    end;
  end;
  if cdsMain.Active and SameText(Cond,FOldCond) then Exit;  //如果是同一个历史查询条件,则略过

  if DDH='' then DDH:='所有订单';
  Set_Prop(Format('[%s]之阿米巴订单号',[PuserName]),DDH);  //存储历史订单号

  //配置SQL
  if cdsMain.Active then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsMain.Close;
  end;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('SELECT * FROM 生产_阿米巴算料表View ');
  cdsMain.SQL.Add('WHERE '+Cond );
  cdsMain.SQL.Add('ORDER BY 日期 DESC,订单号,序号');

  //打开数据
  View1.BeginUpdate;
  try
    BtnSee.Enabled:=False;
    cxTab1.Enabled:=False;
    MsgPnl.ShowPnlCenter;
    recCnt:=GetRecCount('生产_阿米巴算料表View','ID',Cond);
    try
      pBar.Max:=recCnt;
      pBar.Position:=0;
      pBar.Update;
      if recCnt=0 then begin
        cdsMain.ExecuteOptions:=[];
        cdsMain.Open;
      end else begin
        cdsMain.ExecuteOptions:=[eoAsyncFetchNonBlocking];  // [eoAsyncExecute];  //
        cdsMain.Open;
        while cdsMain.RecordCount<recCnt do begin
//          MsgPnl.ShowPnlCenter(Format('已获取 %d 行数据,请稍候...',[cdsMain.RecordCount]));
          Application.ProcessMessages;
        end;
        pBar.Position:=pBar.Max;
      end;
      MsgPnl.ShowPnlCenter(Format('OK,获取数据成功,共 %d 行数据,正在刷新表格...',[cdsMain.RecordCount]));
    except
      MsgPnl.HidePnl();
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError;
    end;
  finally
    View1.EndUpdate;
    BtnSee.Enabled:=True;
    cxTab1.Enabled:=True;
    MsgPnl.HidePnl(300);
  end;
end;

procedure TFrmAMBslb.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled:=False;
  RunSQL('DBO.维护更新阿米巴算料表 ');   //第一次打开时
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  InitDDH; //初始一下历史订单号
  BtnSee.Click;
  View1.CreateDefaultFooter();
  View1.OptionsData.Editing:=HasRight('AllowEdtAMBSlb');  //允许编辑-阿米巴算料表
end;

procedure TFrmAMBslb.SyncCPBaseInfo(var QCP:TADOQuery);     //同步产品的基础信息
var
  Cpbh:string;
begin
  Cpbh:=GetSS(cdsMain,'产品编号');
  if Cpbh='' then Exit;
  if Assigned(QCP)=False then QCP:=CreateAdoQ();
  if QCP.Active then QCP.Close;
  QCP.SQL.Clear;
  QCP.SQL.Add('SELECT 产品编号,数量单位,面料单价,面料用料,扣眼数量,铅线数量,挂钩数量,袋子数量,彩卡数量,纸箱数量,洗标数量,加工单价 ');
  QCP.SQL.Add('FROM 产品表 ');
  QCP.SQL.Add('WHERE 产品编号='+addYH(Cpbh));
  try
    QCP.Open;
    if QCP.RecordCount>0 then begin
      CopyRecord(QCP,cdsMain,'产品编号,ID');
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end;
    QCP.Close;
  except
  
  end;
end;

procedure TFrmAMBslb.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  Idx,Bdx:Integer;
  DDH:string;
begin
  inherited;
  if View1.Controller.FocusedItemIndex<>-1 then begin
    Idx:=View1.Controller.FocusedItemIndex;
    Bdx:=View1.Columns[Idx].Position.BandIndex;
    if Bdx=0 then begin
      DDH:=GetSS(cdsMain,'订单号');
      if DDH>'' then begin
        if BoxDDH.Text=DDH then begin
          Exit;
        end;
        BoxDDH.Text:=DDH;
        BtnSee.Click;
      end;
    end;
  end;
end;

procedure TFrmAMBslb.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmAMBslb.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

procedure TFrmAMBslb.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    CurItem:=AFocusedItem.DataBinding.FilterFieldName;
  end else begin
    CurItem:='';
  end;
end;

procedure TFrmAMBslb.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv,zcb:Double;
begin
  inherited;
  Fld:='数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,0);

  if GetFF(cdsMain,'面料用料')=0 then SampleData(cdsMain,'面料用料',1,0);
  zcb:=GetFF(cdsMain,'数量')*GetFF(cdsMain,'面料单价')*GetFF(cdsMain,'面料用料');
  SampleData(cdsMain,'面料总成本',zcb,2);
end;

procedure TFrmAMBslb.View1MLDJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv,zcb:Double;
begin
  inherited;
  Fld:='面料单价';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);

  if GetFF(cdsMain,'面料用料')=0 then SampleData(cdsMain,'面料用料',1,0);
  zcb:=GetFF(cdsMain,'数量')*GetFF(cdsMain,'面料单价')*GetFF(cdsMain,'面料用料');
  SampleData(cdsMain,'面料总成本',zcb,2);
end;

procedure TFrmAMBslb.View1MLYLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv,zcb:Double;
begin
  inherited;
  Fld:='面料用料';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv);

  zcb:=GetFF(cdsMain,'数量')*GetFF(cdsMain,'面料单价')*GetFF(cdsMain,'面料用料');
  SampleData(cdsMain,'面料总成本',zcb,2);
end;

end.
