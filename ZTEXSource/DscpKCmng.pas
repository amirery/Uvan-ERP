unit DscpKCmng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid,
  ADODB, ComCtrls, Buttons, Menus, cxGridExportLink, cxTextEdit,Math;

type
  TFrmDscpKC = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlCond: TAutoPanel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1Line: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1ZXSL: TcxGridDBBandedColumn;
    View1XS: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1GW: TcxGridDBBandedColumn;
    View1ZGW: TcxGridDBBandedColumn;
    View1XG: TcxGridDBBandedColumn;
    View1TJ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1YWY: TcxGridDBBandedColumn;
    View1KH: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1KW: TcxGridDBBandedColumn;
    View1JCXS: TcxGridDBBandedColumn;
    View1JCRQ: TcxGridDBBandedColumn;
    View1CCXS: TcxGridDBBandedColumn;
    View1CCRQ: TcxGridDBBandedColumn;
    View1JY: TcxGridDBBandedColumn;
    View1ZDY: TcxGridDBBandedColumn;
    View1ZDRQ: TcxGridDBBandedColumn;
    View1XGR: TcxGridDBBandedColumn;
    View1XGRQ: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    PBar1: TProgressBar;
    SeeBtn: TSpeedButton;
    AddRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    ExportBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    PMExport: TPopupMenu;
    MnuGridEp: TMenuItem;
    N3: TMenuItem;
    MnuXDEp: TMenuItem;
    dlgSave1: TSaveDialog;
    PrnBtn: TSpeedButton;
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DelRecBtnClick(Sender: TObject);
    procedure AddRecBtnClick(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure cdsMainFetchProgress(DataSet: TCustomADODataSet; Progress,
      MaxProgress: Integer; var EventStatus: TEventStatus);
    procedure UpRecBtnClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure MnuGridEpClick(Sender: TObject);
    procedure MnuXDEpClick(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure View1ZXSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XGPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JCXSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CCXSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsMainBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    procedure reMakeLineNo;  //重新编写行号
    procedure PrepareQryData(Qry:TADOQuery;DDH:string='');  //准备Qry的数据
  public
    { Public declarations }
    procedure OpenData;  //打开数据
  end;

var
  FrmDscpKC: TFrmDscpKC;

implementation

uses
  Sv_Data,MyPublic,Values,Sel_PdtRptType,PreviewForm;

{$R *.dfm}

procedure TFrmDscpKC.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled:=False;
  View1.OptionsData.Editing:=HasRight('AllowEdtDSCPKC');  //  //允许维护-电商成品库存表
  if View1.OptionsData.Editing=False then begin
    Caption:='电商成品库存 (只读)';
    View1.Styles.Content:=SvData.cxStyle1;
    AddRecBtn.Enabled:=False;
    DelRecBtn.Enabled:=False;
    UpRecBtn.Enabled:=False;
  end;

  Self.OnResize(Self);
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;  //打开数据
  View1.CreateDefaultFooter('行号;装箱数量;箱重;ID');
end;

procedure TFrmDscpKC.reMakeLineNo;   //重新编写行号
var
  vL:Integer;
  Mark:TBookmark;
begin
  Mark:=cdsMain.GetBookmark;
  cdsMain.Sort:='行号 ASC';
  vL:=0;
  cdsMain.First;
  while not cdsMain.Eof do begin
    inc(vL);
    SampleData(cdsMain,'行号',vL);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsMain.Next;
  end;
  if cdsMain.BookmarkValid(Mark) and (cdsMain.IsEmpty=False) then cdsMain.GotoBookmark(Mark)
  else cdsMain.First;
end;

procedure TFrmDscpKC.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmDscpKC.UpRecBtnClick(Sender: TObject);
var
  sL:string;
  vL,toL,thL:Integer;
begin
  inherited;
  thL:=GetII(cdsMain,'行号');
  sL:=IntToStr(thL);
  if InputQuery('行号移动','移动到的行次:',sL)=False then Exit;
  toL:=StrToIntDef(sL,0);
  if toL<=0 then begin
    MessageError('行号必须大于0');
    Exit;
  end;
  View1.BeginUpdate;
  try
    SampleData(cdsMain,'行号',-1); //先临时将当前行号设为-1
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    
    MsgPnl.ShowPnlCenter('正在排序数据,请稍候.....');
    cdsMain.Sort:='行号';
    cdsMain.Last;
    while not cdsMain.Bof do begin
      vL:=GetII(cdsMain,'行号');
      MsgPnl.ShowPnlCenter(Format('正在排序数据,请稍候..... (%d)',[vL]));
      if (vL>=toL) and (vL<>-1) then begin
        vL:=vL+1;
        SampleData(cdsMain,'行号',vL);
        if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      end;
      cdsMain.Prior;
    end;
    if cdsMain.Locate('行号',-1,[])=True then begin
      SampleData(cdsMain,'行号',toL);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end;
    reMakeLineNo;   //重新编写行号
    cdsMain.Sort:='行号';
    if cdsMain.Locate('行号',toL,[])=False then begin
      cdsMain.First;
    end;
    View1.Controller.ClearSelection;
  finally
    MsgPnl.HidePnl();
    View1.EndUpdate;
  end;
end;

procedure TFrmDscpKC.View1CCXSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='出仓箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,2);
  SampleData(cdsMain,'结余','进仓箱数','出仓箱数',0,'-');
end;

procedure TFrmDscpKC.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmDscpKC.View1JCXSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='进仓箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,2);
  SampleData(cdsMain,'结余','进仓箱数','出仓箱数',0,'-');
end;

procedure TFrmDscpKC.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SL,zxSL,Xs,CBM:Double;
  Fld:string;
begin
  inherited;
  Fld:='数量';
  SL:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,SL,2);

  zxSL:=GetFF(cdsMain,'装箱数量');
  if zxSL<>0 then begin
    Xs:=Ceil(SL/zxSL);  //向上取整
    SampleData(cdsMain,'箱数',Xs,0);
    CBM:=TranSizeToCBM(GetSS(cdsMain,'箱规'),GetFF(cdsMain,'箱数'));  //计算体积
    SampleData(cdsMain,'体积',CBM,3);
  end;
end;

procedure TFrmDscpKC.View1XGPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CBM:Double;
  Fld,XG:string;
begin
  inherited;
  Fld:='箱规';
  XG:=vartostr(DisplayValue);
  SampleData(cdsMain,Fld,XG);

  CBM:=TranSizeToCBM(GetSS(cdsMain,'箱规'),GetFF(cdsMain,'箱数'));  //计算体积
  SampleData(cdsMain,'体积',CBM,3);
end;

procedure TFrmDscpKC.View1XSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv,CBM:Double;
  Fld:string;
begin
  inherited;
  Fld:='箱数';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,2);
  SampleData(cdsMain,'数量','箱数','装箱数量',2,'*');
  SampleData(cdsMain,'总箱重','箱数','箱重',2,'*');

  CBM:=TranSizeToCBM(GetSS(cdsMain,'箱规'),GetFF(cdsMain,'箱数'));  //计算体积
  SampleData(cdsMain,'体积',CBM,3);

end;

procedure TFrmDscpKC.View1ZXSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld:='装箱数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMain,Fld,vv,2);
  SampleData(cdsMain,'数量','箱数','装箱数量',2,'*');
end;

procedure TFrmDscpKC.AddRecBtnClick(Sender: TObject);
var
  vLine,vL:Integer;
begin
  inherited;
  vLine:=GetII(cdsMain,'行号');
  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter('正在排序数据,请稍候.....');
    cdsMain.Sort:='行号';
    cdsMain.Last;
    while not cdsMain.Bof do begin
      vL:=GetII(cdsMain,'行号');
      MsgPnl.ShowPnlCenter(Format('正在排序数据,请稍候..... (%d)',[vL]));
      if vL>vLine then begin
        vL:=vL+1;
        SampleData(cdsMain,'行号',vL);
        if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      end;
      cdsMain.Prior;
    end;
    cdsMain.Append;
    SampleData(cdsMain,'行号',vLine+1);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    reMakeLineNo;   //重新编写行号
    cdsMain.Sort:='行号';
    if cdsMain.Locate('行号',vLine+1,[])=False then begin
      cdsMain.First;
    end;
    View1.Controller.ClearSelection;
  finally
    MsgPnl.HidePnl();
    View1.EndUpdate;
  end;
end;

procedure TFrmDscpKC.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  if DataSet.RecordCount>0 then begin
    DataSet.RecNo:=1;       //此句很重要
  end;
end;

procedure TFrmDscpKC.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'修改人',PuserName);
  SampleData(cdsMain,'修改日期',Now,True);
end;

procedure TFrmDscpKC.cdsMainFetchProgress(DataSet: TCustomADODataSet; Progress,
  MaxProgress: Integer; var EventStatus: TEventStatus);
begin
  inherited;
  PBar1.Position := Progress;
  PBar1.Update;
end;

procedure TFrmDscpKC.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'制单员',PuserName);
  SampleData(cdsMain,'制单日期',Now,True);
end;

procedure TFrmDscpKC.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if View1.Controller.SelectedRowCount>1 then begin
    if MessageYesCancel(Format('确认要删除您选择的%d行数据吗',[View1.Controller.SelectedRowCount]),mbYes)<>mrYes then Exit;
  end;
  View1.BeginUpdate;
  try
    View1.Controller.DeleteSelection;
    reMakeLineNo;   //重新编写行号
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmDscpKC.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmDscpKC.ExportBtnClick(Sender: TObject);
var
  Pt:TPoint;
begin
  inherited;
  Pt.X:=ExportBtn.Left;
  Pt.Y:=PnlTop.Height+ExportBtn.Top+ExportBtn.Height;
  Pt:=ClientToScreen(Pt);
  PMExport.Popup(Pt.X,Pt.Y);
end;

procedure TFrmDscpKC.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmDscpKC.FormResize(Sender: TObject);
begin
  inherited;
  AddRecBtn.Width:=68;
  DelRecBtn.Width:=68;
  UpRecBtn.Width:=68;

  AddRecBtn.Left:=10;
  DelRecBtn.Left:=AddRecBtn.Left+AddRecBtn.Width+10;
  UpRecBtn.Left:=DelRecBtn.Left+DelRecBtn.Width+10;

  SeeBtn.Left:=UpRecBtn.Left+UpRecBtn.Width+40;
  
end;

procedure TFrmDscpKC.FormShow(Sender: TObject);
begin
  inherited;
  Self.OnResize(Self);
end;

procedure TFrmDscpKC.MnuGridEpClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  dlgSave1.InitialDir:=ExtractFilePath(ParamStr(0));
  dlgSave1.FileName := Format('%s.xlsx', [PnlTop.Caption]);
  If dlgSave1.Execute = False Then Exit;
  sFile := dlgSave1.FileName;
  ExportGridToExcel(sFile, cxGrid1, True, True);
  MessageInformation('温馨提示：已导出至文件' + sFile);
end;

procedure TFrmDscpKC.MnuXDEpClick(Sender: TObject);
var
  toFile,sTitle:string;
  Dlg:TSaveDialog;
  Qry:TADOQuery;
begin
  inherited;
  Dlg := TSaveDialog.Create(Self);
  Qry:=CreateAdoQ(ltBatchOptimistic);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xlsx';
    Dlg.FilterIndex := 0;
    Dlg.FileName:=Format('%s.xlsx',[PnlTop.Caption]);
    if Dlg.Execute then begin
      toFile:=Dlg.FileName;
      if ExtractFileExt(toFile)='' then toFile:=ChangeFileExt(toFile,'.xlsx');
      sTitle:=PnlTop.Caption;
      PrepareQryData(Qry,'');  //准备Qry的数据
      ExportDataSetToExcel(Qry,toFile,sTitle,MsgPnl);   //将数据集导出至EXCEL
      msgPnl.ShowPnlCenter('恭喜:导出成功.'+toFile);
    end;
  finally
    msgPnl.HidePnl(300);
    Qry.Free;
    Dlg.Free;
  end;
end;

procedure TFrmDscpKC.OpenData;   //打开数据
var
  recCnt:Integer;
  Cond:string;
begin
  cdsMain.Close;
  Cond:='(1=1)';
  cdsMain.SQL.Clear;
  cdsMain.SQL.Text:='SELECT * FROM 电商成品库存表 ';
  cdsMain.SQL.Add('WHERE '+Cond);
  cdsMain.SQL.Add('ORDER BY 行号 ');

  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter('正在打开数据,请稍候......');
    View1.DataController.DataSource:=nil;
    SeeBtn.Enabled:=False;
    recCnt:=GetRecCount('电商成品库存表','ID',Cond);
    try
      pBar1.Max:=recCnt;
      pBar1.Position:=0;
      pBar1.Update;
      cdsMain.ExecuteOptions:=[eoAsyncFetchNonBlocking];
      cdsMain.Open;
      while cdsMain.RecordCount<recCnt do begin
        if recCnt=0 then Break;
        Application.ProcessMessages;
      end;
      pBar1.Position:=pBar1.Max;
      MsgPnl.ShowPnlCenter(Format('共打开了 %d 条记录.',[recCnt]));
    except
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError;
    end;
  finally
    View1.DataController.DataSource:=dsMain;
    View1.EndUpdate;
    MsgPnl.HidePnl(800);
    SeeBtn.Enabled:=True;
  end;
end;

procedure TFrmDscpKC.PrepareQryData(Qry: TADOQuery; DDH: string);
begin
  if Qry.Active then Qry.Close;
  Qry.SQL.Clear;
  Qry.SQL.Add('SELECT 客户,订单号,花型中文名称,规格,颜色,条形码,装箱数量,箱数,数量,箱重,总箱重,箱规,体积 ');
  Qry.SQL.Add('FROM 电商成品库存表 ');
  Qry.SQL.Add('ORDER BY 行号 ');
  Qry.Open;
  Qry.First;
end;

procedure TFrmDscpKC.PrnBtnClick(Sender: TObject);
var
  Rpt:string;
begin
  inherited;
  Rpt:=PnlTop.Caption;
  ViewReport(Self,Rpt,Rpt);
end;

end.
