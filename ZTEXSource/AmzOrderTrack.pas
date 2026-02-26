unit AmzOrderTrack;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, mxOutlookBar, ExtCtrls, cxPC, cxControls, ImgList,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  DB, cxDBData, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel,
  cxGrid, AutoPnl, XLSSheetData5, XLSReadWriteII5, StdCtrls, Buttons, ComCtrls,
  ADODB, cxLookAndFeelPainters, cxContainer, cxTextEdit, cxMaskEdit,
  cxButtonEdit, Pgt_Controls, PgtPanel, cxCheckListBox, cxDropDownEdit,
  cxCalendar, DateUtils, cxCheckBox, cxMemo, cxRadioGroup;

type
  TFrmAmzOdTrack = class(TFrmBase)
    mxBar1: TmxOutlookBar;
    Header1: TmxOutlookBarHeader;
    mxBtnInvenTory: TOutlookButton;
    ImageList1: TImageList;
    mxBtnShip: TOutlookButton;
    BtnShipMx: TOutlookButton;
    BtnSkuList: TOutlookButton;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    PnlTitle1: TAutoPanel;
    PnlTool1: TAutoPanel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    PnlTitle2: TAutoPanel;
    PnlTool2: TAutoPanel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBBandedTableView;
    Lv2: TcxGridLevel;
    PnlTitle3: TAutoPanel;
    PnlTool3: TAutoPanel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBBandedTableView;
    Lv3: TcxGridLevel;
    PnlTitle4: TAutoPanel;
    PnlTool4: TAutoPanel;
    cxGrid4: TcxGrid;
    View4: TcxGridDBBandedTableView;
    Lv4: TcxGridLevel;
    BtnSkuIm: TBitBtn;
    OpenDialog1: TOpenDialog;
    MsgPnl: TAutoPanel;
    PBar1: TProgressBar;
    cdsSKU: TADOQuery;
    dsSKU: TDataSource;
    View4FNSKU: TcxGridDBBandedColumn;
    View4SKU: TcxGridDBBandedColumn;
    View4Mc: TcxGridDBBandedColumn;
    View4GG: TcxGridDBBandedColumn;
    View4MS: TcxGridDBBandedColumn;
    View4PS: TcxGridDBBandedColumn;
    View4DS: TcxGridDBBandedColumn;
    View4ZXS: TcxGridDBBandedColumn;
    View4DJ: TcxGridDBBandedColumn;
    View4KY: TcxGridDBBandedColumn;
    View4BZ: TcxGridDBBandedColumn;
    View4ASIN: TcxGridDBBandedColumn;
    View4SHEET: TcxGridDBBandedColumn;
    View4GX: TcxGridDBBandedColumn;
    View4XJ: TcxGridDBBandedColumn;
    View4ID: TcxGridDBBandedColumn;
    BtnSkuout: TBitBtn;
    BtnSkuSave: TBitBtn;
    BtnPLim: TBitBtn;
    BtnPLout: TBitBtn;
    BtnPLSave: TBitBtn;
    dsShip: TDataSource;
    cdsShip: TADOQuery;
    PgtPanelShip: TPgtPanel;
    Label1: TLabel;
    BoxFile: TcxButtonEdit;
    Label2: TLabel;
    SheetListBox1: TcxCheckListBox;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label4: TLabel;
    BoxShipDate: TcxDateEdit;
    View2PCH: TcxGridDBBandedColumn;
    View2HH: TcxGridDBBandedColumn;
    View2RQ: TcxGridDBBandedColumn;
    View2FNSKU: TcxGridDBBandedColumn;
    View2SKU: TcxGridDBBandedColumn;
    View2PM: TcxGridDBBandedColumn;
    View2XS: TcxGridDBBandedColumn;
    View2ZC: TcxGridDBBandedColumn;
    View2DXS: TcxGridDBBandedColumn;
    View2CHSL: TcxGridDBBandedColumn;
    View2FHR: TcxGridDBBandedColumn;
    View2YPSL: TcxGridDBBandedColumn;
    View2SYSL: TcxGridDBBandedColumn;
    View2WC: TcxGridDBBandedColumn;
    View2GXSJ: TcxGridDBBandedColumn;
    View2ID: TcxGridDBBandedColumn;
    BtnPlPD: TBitBtn;
    BtnPlDel: TBitBtn;
    PgtPanelPD: TPgtPanel;
    Label8: TLabel;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BoxFacDate: TcxDateEdit;
    Label5: TLabel;
    BoxBatchNos: TcxMemo;
    Label6: TLabel;
    RB1: TcxRadioButton;
    RB2: TcxRadioButton;
    RB3: TcxRadioButton;
    Label7: TLabel;
    BoxDDH: TcxButtonEdit;
    Label9: TLabel;
    BoxSee: TcxTextEdit;
    BtnSeeA: TBitBtn;
    BtnExportA: TBitBtn;
    cdsKC: TADOQuery;
    dsKC: TDataSource;
    View1DDH: TcxGridDBBandedColumn;
    View1JQ: TcxGridDBBandedColumn;
    View1FNSKU: TcxGridDBBandedColumn;
    View1SKU: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1MS: TcxGridDBBandedColumn;
    View1PS: TcxGridDBBandedColumn;
    View1DS: TcxGridDBBandedColumn;
    View1ZXS: TcxGridDBBandedColumn;
    View1DJ: TcxGridDBBandedColumn;
    View1KS: TcxGridDBBandedColumn;
    View1ASIN: TcxGridDBBandedColumn;
    View1DDS: TcxGridDBBandedColumn;
    View1CHS: TcxGridDBBandedColumn;
    View1SYS: TcxGridDBBandedColumn;
    BtnPDMx: TBitBtn;
    dsShipMX: TDataSource;
    cdsShipMX: TADOQuery;
    PgtPanelcxMX: TPgtPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    BtnCxMX: TBitBtn;
    BitBtn6: TBitBtn;
    BoxCHRQ1: TcxDateEdit;
    Label13: TLabel;
    BoxCHRQ2: TcxDateEdit;
    cxPCHBox: TcxCheckListBox;
    BtnSeeMX: TBitBtn;
    View2BZ: TcxGridDBBandedColumn;
    View2XQ: TcxGridDBBandedColumn;
    View3Shipuuid: TcxGridDBBandedColumn;
    View3PCH: TcxGridDBBandedColumn;
    View3Row: TcxGridDBBandedColumn;
    View3RQ: TcxGridDBBandedColumn;
    View3FNSKU: TcxGridDBBandedColumn;
    View3SKU: TcxGridDBBandedColumn;
    View3PM: TcxGridDBBandedColumn;
    View3XS: TcxGridDBBandedColumn;
    View3ZC: TcxGridDBBandedColumn;
    View3DXS: TcxGridDBBandedColumn;
    View3CHSL: TcxGridDBBandedColumn;
    View3FHR: TcxGridDBBandedColumn;
    View3YPSL: TcxGridDBBandedColumn;
    View3SYSL: TcxGridDBBandedColumn;
    View3WC: TcxGridDBBandedColumn;
    View3BZ: TcxGridDBBandedColumn;
    View3XQ: TcxGridDBBandedColumn;
    View3Column1: TcxGridDBBandedColumn;
    View3Column2: TcxGridDBBandedColumn;
    BitBtn5: TBitBtn;
    BtnFresh: TBitBtn;
    BtnODSplit: TOutlookButton;
    cxTabSheet5: TcxTabSheet;
    PnlTitle5: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label14: TLabel;
    BoxDDHE: TcxButtonEdit;
    BtnSeeE: TBitBtn;
    BtnExportE: TBitBtn;
    cxGrid5: TcxGrid;
    View5: TcxGridDBBandedTableView;
    View5DDH: TcxGridDBBandedColumn;
    View5JQ: TcxGridDBBandedColumn;
    View5FNSKU: TcxGridDBBandedColumn;
    View5SKU: TcxGridDBBandedColumn;
    View5MC: TcxGridDBBandedColumn;
    View5GG: TcxGridDBBandedColumn;
    View5MS: TcxGridDBBandedColumn;
    View5PS: TcxGridDBBandedColumn;
    View5DS: TcxGridDBBandedColumn;
    View5ZXS: TcxGridDBBandedColumn;
    View5DJ: TcxGridDBBandedColumn;
    View5KS: TcxGridDBBandedColumn;
    View5ASIN: TcxGridDBBandedColumn;
    View5DDSL: TcxGridDBBandedColumn;
    View5YCSL: TcxGridDBBandedColumn;
    View5SYSL: TcxGridDBBandedColumn;
    Lv5: TcxGridLevel;
    cdsKCmx: TADOQuery;
    dsKCmx: TDataSource;
    View1TCE: TcxGridDBBandedColumn;
    procedure mxBtnInvenToryClick(Sender: TObject);
    procedure BtnSkuImClick(Sender: TObject);
    procedure cdsSKUAfterEdit(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View4CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure cxPage1Change(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnSkuSaveClick(Sender: TObject);
    procedure BtnSkuoutClick(Sender: TObject);
    procedure BtnPLSaveClick(Sender: TObject);
    procedure cdsSKUBeforePost(DataSet: TDataSet);
    procedure BoxFilePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BitBtn1Click(Sender: TObject);
    procedure BtnPLimClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BtnPLoutClick(Sender: TObject);
    procedure View2CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure View3CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BtnPlPDClick(Sender: TObject);
    procedure cdsShipAfterClose(DataSet: TDataSet);
    procedure BtnSeeAClick(Sender: TObject);
    procedure RB1Click(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnExportAClick(Sender: TObject);
    procedure BtnPlDelClick(Sender: TObject);
    procedure BtnPDMxClick(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BtnSeeMXClick(Sender: TObject);
    procedure BoxCHRQ1PropertiesCloseUp(Sender: TObject);
    procedure BoxCHRQ2PropertiesCloseUp(Sender: TObject);
    procedure BtnCxMXClick(Sender: TObject);
    procedure cdsShipMXAfterOpen(DataSet: TDataSet);
    procedure BitBtn5Click(Sender: TObject);
    procedure BtnFreshClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View2FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View3FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View4FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure BtnExportEClick(Sender: TObject);
    procedure BoxDDHEPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnSeeEClick(Sender: TObject);
    procedure cdsKCmxAfterOpen(DataSet: TDataSet);
    procedure View5CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View4CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
    FView1Fld,FView2Fld,FView3Fld,FView4Fld:string;
    FLastKCcond:string;
    FBindDDH,FBindFNSKU:string;
    procedure FreshSheetList2(sFile:string);   //刷新Sheel列表
    procedure OpenKCData;  //打开库存数据
    procedure OpencdsShipMx;  //打开排单明细
    procedure FreshPCHbyCHRQ;  //根据出货日期刷新批次号列表
    procedure ReLoadAndMakeView3Columns;  //重新加载和创建View3的列
    procedure ReMakeView5Column; //重新刷新View5的列
  public
    { Public declarations }
  end;

var
  FrmAmzOdTrack: TFrmAmzOdTrack;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_PdtRptType, Sel_DDH,
  AmzLoadSku, AmzLoadShip, AmzOrderToShip;

{$R *.dfm}

procedure TFrmAmzOdTrack.BitBtn1Click(Sender: TObject);
var
  sFile,Sheets,sDate:string;
  Idx:Integer;
  ShipDate:TDateTime;
begin
  sFile:=Trim(BoxFile.Text);
  if FileExists(sFile)=False then begin
    MessageError('文件不存在!'+sFile);
    Exit;
  end;
  Sheets:='';
  for Idx:=0 to SheetListBox1.Items.Count-1 do begin
    if SheetListBox1.Items[Idx].Checked=True then begin
      if Sheets>'' then Sheets:=Sheets+',';
      Sheets:=Sheets+Inttostr(Idx);
    end;
  end;
  if Sheets='' then begin
    MessageError('要导入数据,请至少要选择1个或多个工作表');
    Exit;
  end;
  ShipDate:=BoxShipDate.Date;
  if YearOf(ShipDate)<2000 then begin
    MessageError('要出货,请先选择正确的出货日期!');
    Exit;
  end;

  sDate:=Formatdatetime('yyyymmdd',ShipDate);
  if FldValueExist('AmzShip','发货批次',sDate)=True then begin
    if MessageYesCancel(Format('已经存在发货批次"%s"的数据,需要继续导入吗?',[sDate]))<>mrYes then Exit;
  end;
  PgtPanelShip.Hide;
  Application.ProcessMessages;
  
  LoadFiletoAmzShip(sFile,Sheets,ShipDate,cdsShip,MsgPnl);

end;

procedure TFrmAmzOdTrack.BitBtn2Click(Sender: TObject);
begin
  inherited;
  PgtPanelShip.Hide;
end;

Function GetAMZShipMxCnt(BatchNos:string;out FnEmptyCnt:Integer):Integer; //获取已配货明细
var
  Qry:TADOQuery;
begin
  Result:=0;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT COUNT(1) AS MxCnt FROM AmzShipMx ');
    Qry.SQL.Add('WHERE Shipuuid IN ');
    Qry.SQL.Add('(SELECT Shipuuid FROM AmzShip ');
    Qry.SQL.Add(Format(' WHERE 发货批次 in %s)',[BatchNos]));
    try
      Qry.Open;
      Result:=Qry.Fields[0].AsInteger;
      Qry.Close;
    except on E: Exception do
      MessageError(E.Message);
    end;

    if Qry.Active then Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add('SELECT SUM(CASE WHEN ISNULL(FNSKU,SPACE(0))=SPACE(0) THEN 1 ELSE 0 END) AS FNEmptyCnt ');
    Qry.SQL.Add('FROM AmzShip ');
    Qry.SQL.Add(Format(' WHERE 发货批次 in %s',[BatchNos]));
    try
      Qry.Open;
      FnEmptyCnt:=Qry.Fields[0].AsInteger;
      Qry.Close;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmAmzOdTrack.BitBtn3Click(Sender: TObject);
var
  FacDate:TDateTime;    //工厂交期
  BatchNos:string;
  MxCnt,FnEmptyCnt:Integer;
begin
  FacDate:=BoxFacDate.Date;
  if YearOf(FacDate)<2000 then begin
    MessageError('要排单,请先选择需要截止的工厂日期!');
    Exit;
  end;
  BatchNos:=Trim(BoxBatchNos.Text);
  if BatchNos='' then begin
    MessageError('要排单,请先选择需要的排单批次号!');
    Exit;
  end;
  SetStrToList(BatchNos,GList,',');
  BatchNos:=ListToArrayString(GList);
  MxCnt:=GetAMZShipMxCnt(BatchNos,FnEmptyCnt); //获取已配货明细
  if FnEmptyCnt>0 then begin
    MessageConfirmation(Format('温馨提示:发现有 %d 行数据"FNSKU"是空白的,请注意维护数据!',[FnEmptyCnt]));
  end;
  if MxCnt>0 then begin
    if MessageYesCancel('温馨提示:当前批次的出货计划已经排单过,需要重新排单吗?'+#13+
          '警告:重新排单将删除已排单数据!.')<>mrYes then Exit;
  end;

  PgtPanelPD.Hide;
  MsgPnl.ShowPnlCenter('正在排单,请稍候...');
  try
    AmzOrderToPlan(FacDate,BatchNos,MsgPnl); //排单
    cdsShip.Close;
    cdsShip.Open;
  finally
    MsgPnl.Hide;
  end;
end;

procedure TFrmAmzOdTrack.BitBtn4Click(Sender: TObject);
begin
  inherited;
  PgtPanelPD.Hide;
end;

procedure TFrmAmzOdTrack.BitBtn5Click(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsShipMX,'','出货计划排单明细',MsgPnl,View3);
end;

procedure TFrmAmzOdTrack.BitBtn6Click(Sender: TObject);
begin
  inherited;
  PgtPanelcxMX.Hide;
end;

procedure TFrmAmzOdTrack.BoxCHRQ1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FreshPCHbyCHRQ;   //根据出货日期刷新批次号列表
end;

procedure TFrmAmzOdTrack.BoxCHRQ2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FreshPCHbyCHRQ;   //根据出货日期刷新批次号列表
end;

procedure TFrmAmzOdTrack.BoxDDHEPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH:=SelDDH(True);  //可多选
  if DDH>'' then begin
    TcxButtonEdit(Sender).Text:=DDH;
    BtnSeeE.Click;
  end;
end;

procedure TFrmAmzOdTrack.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH:=SelDDH('');
  if DDH>'' then begin
    TcxButtonEdit(Sender).Text:=DDH;
    BtnSeeA.Click;
  end;
end;

procedure TFrmAmzOdTrack.BoxFilePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  if OpenDialog1.Execute=False then Exit;
  BoxFile.Text:=OpenDialog1.FileName;
  FreshSheetList2(OpenDialog1.FileName);   //刷新Sheel列表

end;

procedure TFrmAmzOdTrack.BtnCxMXClick(Sender: TObject);
var
  Idx:Integer;
  PCH,PCHs:string;
begin
  inherited;
  PCHs:='';
  for Idx:=0 to cxPCHBox.Items.Count-1 do begin
    if cxPCHBox.Items[Idx].Checked then begin
      PCH:=cxPCHBox.Items[Idx].Text;
      if PCHs>'' then PCHs:=PCHs+',';
      PCHs:=PCHs+PCH;
    end;
  end;
  if PCHs='' then begin
    MessageError('批次号为空,请先选择要查看的发货批次!');
    Exit;
  end;
  AddPrnTask('AMZ明细发货批次',PCHs);

  OpencdsShipMx;   //打开排单明细 
end;

procedure TFrmAmzOdTrack.OpencdsShipMx;   //打开排单明细 
begin
  if cdsShipMX.Active then cdsShipMX.Close;
  cdsShipMX.SQL.Text:='DBO.AMZ查询批次出货明细 ';
  View3.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter('正在查询批次出货明细,请稍候......');
    try
      cdsShipMX.Open;
      MsgPnl.ShowPnlCenter('恭喜,恭喜,查询完成!');
    except on E: Exception do
      MessageError('查询批次出货明细出错:'+E.Message);
    end;
  finally
    MsgPnl.HidePnl();
    View3.EndUpdate; 
  end;
end;


procedure TFrmAmzOdTrack.BtnExportAClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsKC,'','AMZ订单库存',MsgPnl,View1);
end;

procedure TFrmAmzOdTrack.BtnExportEClick(Sender: TObject);
begin
  inherited;
   ExportDataSetToExcel(cdsKCmx,'',PnlTitle5.Caption,MsgPnl,View5);
end;

procedure TFrmAmzOdTrack.BtnFreshClick(Sender: TObject);
begin
  inherited;
  MsgPnl.ShowPnlCenter('正在刷新数据,请稍候.....');
  View2.BeginUpdate;
  try
    try
      if cdsShip.Active then cdsShip.Close;
      cdsShip.Open;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    View2.EndUpdate;
    MsgPnl.Hide;
  end;
end;

procedure TFrmAmzOdTrack.BtnPDMxClick(Sender: TObject);
var
  BatchNo:string;
begin
  inherited;
  BatchNo:=GetSS(cdsShip,'发货批次');
  if BatchNo='' then Exit;
  AddPrnTask('AMZ明细发货批次',BatchNo);
  cxPage1.ActivePageIndex:=2;
  OpencdsShipMx;  //打开排单明细 

end;

procedure TFrmAmzOdTrack.BtnPlDelClick(Sender: TObject);
var
  Kdx,Idx,DelCnt:Integer;
  sID,IDs:string;
begin
  inherited;
  DelCnt:=View2.Controller.SelectedRowCount;
  if DelCnt=0 then begin
    MessageError('要删除,请先选择要删除的数据! Ctrl或Shift多选.');
    Exit;
  end;
  Kdx:=View2.GetItemIndex('ID');
  if Kdx=-1 then raise Exception.Create('表格中未发现"ID"列,请联系管理员.');
  IDs:='';
  for Idx:=0 to View2.Controller.SelectedRowCount-1 do begin
    sID:=IntToStr(toI(View2.Controller.SelectedRows[Idx].Values[Kdx]));
    if IDs>'' then IDs:=IDs+',';
    IDs:=IDs+sID;
  end;
  if IDs='' then Exit;
  if MessageYesCancel(Format('确认要删除选择的 %d 行数据吗?',[DelCnt]))<>mrYes then Exit;

  View2.BeginUpdate;
  try
    DSQL.Clear;
    DSQL.Add('DELETE FROM AmzShipMx ');
    DSQL.Add('WHERE Shipuuid IN ');
    DSQL.Add('(SELECT Shipuuid FROM AmzShip WHERE ID IN ('+IDs+'))');
    RunSQL(DSQL);
    DSQL.Clear;
    DSQL.Add('DELETE FROM AmzShip ');
    DSQL.Add(' ID IN ('+IDs+')');
    RunSQL(DSQL);
    View2.Controller.DeleteSelection;
  finally
    View2.EndUpdate;
  end;
end;

procedure TFrmAmzOdTrack.BtnPLimClick(Sender: TObject);
begin
  inherited;
  PgtPanelShip.ShowCenter();
end;

procedure TFrmAmzOdTrack.BtnPLoutClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsShip,'','出货计划',MsgPnl,View2);
end;

procedure TFrmAmzOdTrack.BtnPlPDClick(Sender: TObject);
begin
  inherited;
  if YearOf(BoxFacDate.Date)<2000 then Begin
    BoxFacDate.Date:=GetDD(cdsShip,'出货日期');
  End;
  if BoxBatchNos.Text='' then begin
    BoxBatchNos.Text:=GetSS(cdsShip,'发货批次');
  end;
  PgtPanelPD.ShowCenter();
end;

procedure TFrmAmzOdTrack.BtnPLSaveClick(Sender: TObject);
begin
  inherited;
  try
    SaveDataSet(cdsShip);
    MessageConfirmation('恭喜,恭喜,数据保存成功!');
  except on E: Exception do
    MessageError(E.Message);
  end;
end;

procedure TFrmAmzOdTrack.BtnSeeAClick(Sender: TObject);
begin
  inherited;
  OpenKCData;  //打开徊存数据
end;

procedure TFrmAmzOdTrack.BtnSeeEClick(Sender: TObject);
var
  sDDH:string;
begin
  inherited;
  sDDH:=Trim(BoxDDHE.Text);
  if sDDH='' then begin
    MessageError('要查询发货一览表,请先选择一个或几个订单号!');
    Exit;
  end;
  AddPrnTask('Amz发货订单号',sDDH);
  View5.BeginUpdate;
  try
    try
      if cdsKCmx.Active then cdsKCmx.Close;
      cdsKCmx.Open;
    except on E: Exception do
      ShowADOCError(cdsKCmx,E);
    end;
  finally
    View5.EndUpdate;
  end;

end;

procedure TFrmAmzOdTrack.BtnSeeMXClick(Sender: TObject);
var
  aNeed:Boolean;
  sRQ:string;
begin
  inherited;
  aNeed:=False;
  if YearOf(BoxCHRQ1.Date)<2000 then begin
    sRQ:=GetMaxValue('AmzShip','出货日期','');
    if sRQ='' then BoxCHRQ1.Date:=Date
    else begin
      try
        BoxCHRQ1.Date:=StrToDateDef(sRQ,Date);
      except
        BoxCHRQ1.Date:=Date;
      end;
    end;
    aNeed:=True;
  end;
 if YearOf(BoxCHRQ2.Date)<2000 then begin
    sRQ:=GetMaxValue('AmzShip','出货日期','');
    if sRQ='' then BoxCHRQ2.Date:=Date
    else begin
      try
        BoxCHRQ2.Date:=StrToDateDef(sRQ,Date);
      except
        BoxCHRQ2.Date:=Date;
      end;
    end;
    aNeed:=True;
  end;
  if aNeed=True then begin
    FreshPCHbyCHRQ;   //根据出货日期刷新批次号列表
  end;
  PgtPanelcxMX.ShowCenter();
end;

procedure TFrmAmzOdTrack.BtnSkuImClick(Sender: TObject);
var
  LastDir,sFile:string;
begin
  LastDir:=GetINI('历史记录','上次导入SKU目录','');
  OpenDialog1.InitialDir:=LastDir;
  if OpenDialog1.Execute=False then Exit;
  sFile:=OpenDialog1.FileName;
  LastDir:=ExtractFilePath(sFile);
  SetINI('历史记录','上次导入SKU目录',LastDir,'');
  try
    LoadFiletoAmzSKU(sFile,cdsSKU,MsgPnl);
  finally

  end;
end;


procedure TFrmAmzOdTrack.BtnSkuoutClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsSKU,'','SKU清单',MsgPnl,View4);
end;

procedure TFrmAmzOdTrack.BtnSkuSaveClick(Sender: TObject);
begin
  inherited;
  try
    SaveDataSet(cdsSKU);
    MessageConfirmation('恭喜,恭喜,数据保存成功!');
  except on E: Exception do
    MessageError(E.Message);
  end;
end;

procedure TFrmAmzOdTrack.cdsKCmxAfterOpen(DataSet: TDataSet);
begin
  inherited;
  ReMakeView5Column; //重新刷新View5的列
end;

procedure TFrmAmzOdTrack.cdsShipAfterClose(DataSet: TDataSet);
begin
  inherited;
  BoxFacDate.Clear;
  BoxBatchNos.Clear;
end;

procedure TFrmAmzOdTrack.cdsShipMXAfterOpen(DataSet: TDataSet);
begin
  inherited;
  TADOQuery(DataSet).Tag:=0;
  ReLoadandMakeView3Columns;  //重新加载和创建View3的列
end;

procedure TFrmAmzOdTrack.cdsSKUAfterEdit(DataSet: TDataSet);
begin
  inherited;
  TADOQuery(DataSet).Tag:=1;
end;

procedure TFrmAmzOdTrack.cdsSKUBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'更新时间',Now,True);
  SampleData(DataSet,'更新人',PUserName);
end;

procedure TFrmAmzOdTrack.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  cxPage1.ActivePageIndex:=0;
  OpenKCData;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  if HasRight('AllowEdtAMZPDData')=False then begin
    View2.OptionsData.Editing:=False;
    View2.OptionsData.Deleting:=False;
    View4.OptionsData.Editing:=False;
    View4.OptionsData.Deleting:=False;
    BtnPLim.Enabled:=False;
    BtnPlPD.Enabled:=False;
    BtnPlDel.Enabled:=False;
    BtnPLSave.Enabled:=False;
    BtnSkuIm.Enabled:=False;
    BtnSkuSave.Enabled:=False;
  end;
end;

procedure TFrmAmzOdTrack.cxPage1Change(Sender: TObject);
begin
  inherited;
  MsgPnl.ShowPnlCenter('正在打开数据中,请稍候...');
  try
    Application.ProcessMessages;
    try
      case cxPage1.ActivePageIndex of
        0:begin
          if View1.Tag=0 then begin
            View1.LoadViewFromDB(SvData.ADOC,PuserName);
            View1.Tag:=1;
          end;
          if cdsKC.Active=False then cdsKC.Open;
          if cxGrid1.CanFocus then cxGrid1.SetFocus;
        end;
        1:begin
          if View2.Tag=0 then begin
            View2.LoadViewFromDB(SvData.ADOC,PuserName);
            View2.Tag:=1;
          end;
          if cdsShip.Active=False then cdsShip.Open;
          if cxGrid2.CanFocus then cxGrid2.SetFocus;
        end;
        2:begin
          if View3.Tag=0 then begin
            View3.LoadViewFromDB(SvData.ADOC,PuserName);
            View3.Tag:=1;
          end;
          if cdsShipMx.Active=False then cdsShipMx.Open;
//          ReLoadAndMakeView3Columns;  //重新加载和创建View3的列
          if cxGrid3.CanFocus then cxGrid3.SetFocus;
        end;
        3:begin
          if View4.Tag=0 then begin
            View4.LoadViewFromDB(SvData.ADOC,PuserName);
            View4.Tag:=1;
          end;
          if cdsSKU.Active=False then cdsSKU.Open;
          if cxGrid4.CanFocus then cxGrid4.SetFocus;
        end;
        4:begin
          if View5.Tag=0 then begin
            View5.LoadViewFromDB(SvData.ADOC,PuserName);
            View5.Tag:=1;
          end;
          if cdsKCmx.Active=False then cdsKCmx.Open;
          if cxGrid5.CanFocus then cxGrid5.SetFocus;
        end;
      end;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    MsgPnl.HidePnl();
  end;
end;

procedure TFrmAmzOdTrack.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsSKU.Tag=1 then begin
    SaveDataSet(cdsSKU); //保存数据
    cdsSKU.Tag:=0;
  end;
end;

procedure TFrmAmzOdTrack.FormCreate(Sender: TObject);
begin
  inherited;
  cxPage1.HideTabs:=True;
end;

procedure TFrmAmzOdTrack.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ssCtrl in Shift then begin
    if Key in [Word('a'),Word('A')] then begin
      case cxPage1.ActivePageIndex of
        0:View1.Controller.SelectAll;
        1:View2.Controller.SelectAll;
        2:View3.Controller.SelectAll;
        3:View4.Controller.SelectAll;
      end;
    end;
  end;
end;

procedure TFrmAmzOdTrack.FreshPCHbyCHRQ;   //根据出货日期刷新批次号列表
var
  Qry:TADOQuery;
  Pch:string;
  Itm:TcxCheckListBoxItem;
begin
  Qry:=CreateAdoQ();
  cxPCHBox.Items.BeginUpdate;
  try
    Qry.SQL.Add('SELECT DISTINCT 发货批次 FROM AmzShip ');
    Qry.SQL.Add('WHERE (1=1) ');
    if YearOf(BoxCHRQ1.Date)>2000 then begin
      Qry.SQL.Add('  AND CONVERT(VARCHAR(8),出货日期,112)>='+addYH(BoxCHRQ1.Date));
    end;
    if YearOf(BoxCHRQ2.Date)>2000 then begin
      Qry.SQL.Add('  AND CONVERT(VARCHAR(8),出货日期,112)<='+addYH(BoxCHRQ2.Date));
    end;
    Qry.SQL.Add('ORDER BY 发货批次 ');
    try
      Qry.Open;
      cxPCHBox.Items.Clear;
      Qry.First;
      while not Qry.Eof do begin
        Pch:=GetSS(Qry,'发货批次');
        Itm:=cxPCHBox.Items.Add;
        Itm.Text:=Pch;
        Itm.Checked:=True;
        Qry.Next;
      end;
      Qry.Close;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    cxPCHBox.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmAmzOdTrack.FreshSheetList2(sFile: string);
var
  XLS:TXLSReadWriteII5;
  Idx:Integer;
  Itm:TcxCheckListBoxItem;
begin
  if FileExists(sFile)=False then Exit;
  XLS:=TXLSReadWriteII5.Create(nil);
  try
    SheetListBox1.Items.Clear;
    try
      XLS.Filename:=sFile;
      XLS.Read;
      for Idx:=0 to XLS.Count-1 do begin
        Itm:=SheetListBox1.Items.Add;
        Itm.Text:=XLS[Idx].Name;
        Itm.Checked:=(Idx=0);
      end;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    XLS.Free;
  end;
end;

procedure TFrmAmzOdTrack.mxBtnInvenToryClick(Sender: TObject);
var
  aTag:Integer;
begin
  inherited;
  if not (Sender is TOutlookButton) then Exit;
  aTag:=TOutlookButton(Sender).Tag;
  if (aTag>=0) and (aTag<cxPage1.PageCount) then begin
    cxPage1.ActivePageIndex:=aTag;
  end;
end;

procedure TFrmAmzOdTrack.OpenKCData;    //打开库存数据
var
  DDH,sTxt:string;
begin
  DSQL.Clear;
  DSQL.Add('WHERE (1=1)');
  if RB1.Checked then DSQL.Add(' AND ISNULL(剩余数量,0)<>0')
  else if RB2.Checked then DSQL.Add('  AND ISNULL(剩余数量,0)=0');
  DDH:=Trim(BoxDDH.Text);
  if DDH>'' then begin
    if FldValueExist('订单号表','订单号',DDH)=True then begin
      DSQL.Add('  AND 订单号='+addYH(DDH));
    end else begin
      DSQL.Add('  AND 订单号 LIKE '+addYH('%'+DDH+'%'));
    end;
  end;
  sTxt:=Trim(BoxSee.Text);
  if sTxt>'' then begin
    sTxt:='''%'+sTxt+'%''';
    DSQL.Add('  AND ((FNSKU LIKE #Txt#) OR (SKU LIKE #Txt#) OR (产品中文名称 LIKE #Txt#)'+
             ' OR (面部颜色 LIKE #Txt#) OR (拼接颜色 LIKE #Txt#) OR (大扣颜色 LIKE #Txt#))');
    DSQL.Text:=StringReplace(DSQL.Text,'#Txt#',sTxt,[rfReplaceAll, rfIgnoreCase]);
  end;
  if (FLastKCcond=DSQL.Text) and cdsKC.Active then Exit;
  FLastKCcond:=DSQL.Text;
  if cdsKC.Active then cdsKC.Close;
  cdsKC.SQL.Text:='SELECT * FROM AMZOrderFullView ';
  cdsKC.SQL.AddStrings(DSQL);  //添加查询条件
  cdsKC.SQL.Add('ORDER BY 订单号,SKU');

  MsgPnl.ShowPnlCenter('正在查询打开库存结余数据,请稍候...');
  View1.BeginUpdate;
  try
    cdsKC.Open;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl();
  end;
  try
    if cxGrid1.CanFocus then cxGrid1.SetFocus;
  except
  end;
end;

procedure TFrmAmzOdTrack.RB1Click(Sender: TObject);
begin
  inherited;
  if ClassTimer.Enabled then Exit;
  BtnSeeA.Click;
end;

procedure TFrmAmzOdTrack.ReLoadAndMakeView3Columns;    //重新加载和创建View3的列
var
  Idx,addCnt:Integer;
  sFld,DDHfld,BCap,FldXs,FldSl:string;
  Band:TcxGridBand;
  ClmXs,ClmSl:TcxGridDBBandedColumn;
  ClmStyle:TcxStyle;
begin
  View3.BeginUpdate;
  try
    DList.Clear;
    for Idx:=View3.ColumnCount-1 downto 0 do begin
      if View3.Columns[Idx].Tag=0 then begin
        View3.Columns[Idx].Free;
      end;
    end;
    for Idx:=View3.Bands.Count-1 downto 0 do begin
      if View3.Bands[Idx].Tag=0 then View3.Bands[Idx].Free;
    end;
    if cdsShipMX.Active=False then Exit;
    addCnt:=0;
    for Idx:=0 to cdsShipMX.FieldCount-1 do begin
      sFld:=cdsShipMX.Fields[Idx].FieldName;
      if Copy(sFld,1,2)<>'DD' then Continue;
      DDHfld:=Copy(sFld,1,Length(sFld)-2);
      if DList.IndexOf(DDHfld)<>-1 then Continue;
      
      DList.Add(DDHfld);

      Inc(addCnt);

      if (addCnt mod 2)=1 then begin
        ClmStyle:=SvData.cxStyle5;
      end else begin
        ClmStyle:=SvData.cxStyle6;
      end;
      ClmStyle.Font.Size:=cxGrid3.Font.Size;

      BCap:=StringReplace(DDHfld,'DD','',[rfReplaceAll]);
      BCap:=StringReplace(BCap,'_','-',[rfReplaceAll]);
      Band:=View3.Bands.Add;
      Band.Caption:=BCap;
      Band.Visible:=True;
      Band.Options.HoldOwnColumnsOnly:=True;

      FldXs:=DDHfld+'XS';
      FldSl:=DDHfld+'SL';
      ClmXs:=View3.CreateColumn;
      ClmXs.DataBinding.FieldName:=FldXs;
      ClmXs.FooterAlignmentHorz:=taCenter;
      ClmXs.HeaderAlignmentHorz:=taCenter;
      ClmXs.HeaderAlignmentVert:=vaCenter;
      ClmXs.Width:=40;
      ClmSl:=View3.CreateColumn;
      ClmSl.DataBinding.FieldName:=FldSl;
      ClmSl.FooterAlignmentHorz:=taCenter;
      ClmSl.HeaderAlignmentHorz:=taCenter;
      ClmSl.HeaderAlignmentVert:=vaCenter;
      ClmSl.Width:=40;
      ClmXs.Caption:='箱数';
      ClmSl.Caption:='数量';

      ClmXs.Position.BandIndex:=Band.Index;
      ClmSl.Position.BandIndex:=Band.Index;
      ClmXs.Styles.Content:=ClmStyle;
      ClmSl.Styles.Content:=ClmStyle;

    end;
  finally
    View3.EndUpdate;
  end;
end;

procedure TFrmAmzOdTrack.ReMakeView5Column;     //重新刷新View5的列
var
  Idx,addCnt:Integer;
  sFld,sDay,sCap:string;
  ClmSl:TcxGridDBBandedColumn;
  ClmStyle:TcxStyle;
begin
  View5.BeginUpdate;
  try
    DList.Clear;
    for Idx:=View5.ColumnCount-1 downto 0 do begin
      if View5.Columns[Idx].Tag=0 then begin
        View5.Columns[Idx].Free;
      end;
    end;
    if cdsKCmx.Active=False then Exit;
    addCnt:=0;
    for Idx:=0 to cdsKCmx.FieldCount-1 do begin
      sFld:=cdsKCmx.Fields[Idx].FieldName;
      if Copy(sFld,1,2)<>'DD' then Continue;
      sDay:=Copy(sFld,3,Length(sFld));
      if DList.IndexOf(sDay)<>-1 then Continue;

      DList.Add(sDay);

      Inc(addCnt);

      if (addCnt mod 2)=1 then begin
        ClmStyle:=SvData.cxStyle5;
      end else begin
        ClmStyle:=SvData.cxStyle6;
      end;
      ClmStyle.Font.Size:=cxGrid5.Font.Size;

      sCap:=Copy(sDay,5,2)+'.'+Copy(sDay,7,2);

      ClmSl:=View5.CreateColumn;
      ClmSl.DataBinding.FieldName:=sFld;
      ClmSl.FooterAlignmentHorz:=taCenter;
      ClmSl.HeaderAlignmentHorz:=taCenter;
      ClmSl.HeaderAlignmentVert:=vaCenter;
      ClmSl.Width:=80;
      ClmSl.Caption:=sCap;
      ClmSl.Position.BandIndex:=2;
      ClmSl.Styles.Content:=ClmStyle;
    end;
  finally
    View5.EndUpdate;
  end;
end;

procedure TFrmAmzOdTrack.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  FBindDDH:=GetSS(cdsKC,'订单号');
  FBindFNSKU:=GetSS(cdsKC,'FNSKU');
  AddPrnTask('Amz发货订单号',FBindDDH);
  BoxDDHE.Text:=FBindDDH;
  cxPage1.ActivePageIndex:=4;
  Application.ProcessMessages;
  BtnSeeE.Click;
end;

procedure TFrmAmzOdTrack.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  TcxGridDBBandedTableView(Sender).SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmAmzOdTrack.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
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

procedure TFrmAmzOdTrack.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    FView1Fld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmAmzOdTrack.View2CustomDrawIndicatorCell(Sender: TcxGridTableView;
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

procedure TFrmAmzOdTrack.View2FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    FView2Fld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmAmzOdTrack.View3CustomDrawIndicatorCell(Sender: TcxGridTableView;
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

procedure TFrmAmzOdTrack.View3FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    FView3Fld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmAmzOdTrack.View4CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  ss:string;
begin
  inherited;
  if Assigned(AViewInfo)=False then Exit;
  if SameText('FNSKU',AViewInfo.Item.DataBinding.FilterFieldName)=True then begin
    ss:=tos(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if ss='' then begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmAmzOdTrack.View4CustomDrawIndicatorCell(Sender: TcxGridTableView;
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

procedure TFrmAmzOdTrack.View4FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    FView4Fld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmAmzOdTrack.View5CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  sFld,ss1,ss2:string;
  Kdx1,Kdx2,vv1,vv2:Integer;
  View:TcxGridDBBandedTableView;
begin
  inherited;
  if not (Sender is TcxGridDBBandedTableView) then Exit;
  if Assigned(AViewInfo)=False then Exit;
  View:=Sender as TcxGridDBBandedTableView;
  sFld:=AViewInfo.Item.DataBinding.FilterFieldName;
  if (FBindDDH>'') and (FBindFNSKU>'') and (MyPos(sFld,'订单号,FNSKU',',')>0) then begin
    Kdx1:=View.GetItemIndex('订单号');
    Kdx2:=View.GetItemIndex('FNSKU');
    ss1:=tos(AViewInfo.GridRecord.Values[Kdx1]);
    ss2:=tos(AViewInfo.GridRecord.Values[Kdx2]);
    if (FBindDDH=ss1) and (FBindFNSKU=ss2) then begin
      ACanvas.Brush.Color:=clLime;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
  if sFld='剩余数量' then begin
    Kdx1:=AViewInfo.Item.Index;
    vv1:=toI(AViewInfo.GridRecord.Values[Kdx1]);
    if vv1<0 then begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
  if sFld='已出货数量' then begin
    Kdx1:=View.GetItemIndex('订单数量');
    Kdx2:=View.GetItemIndex('已出货数量');
    vv1:=toI(AViewInfo.GridRecord.Values[Kdx1]);
    vv2:=toI(AViewInfo.GridRecord.Values[Kdx2]);
    if vv2>vv1 then begin     //已出货数量比订单数量多
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end;
  end;

end;

end.
