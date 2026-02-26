unit SCSM_Log;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxGraphics, Buttons, DB, ADODB, cxButtonEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, DateUtils,
  cxLookAndFeelPainters, RM_dset, RM_dbset, cxCheckBox;

type
  TFrmSCSMLog = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlTool: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    BoxMan: TcxComboBox;
    Label4: TLabel;
    BoxGX: TcxComboBox;
    SeeBtn: TSpeedButton;
    PrnBtn: TSpeedButton;
    ExPortBtn: TSpeedButton;
    CloseBtn: TSpeedButton;
    cdsSCLog: TADOQuery;
    dsSCLog: TDataSource;
    Label5: TLabel;
    BoxDDH: TcxButtonEdit;
    Label6: TLabel;
    BoxHxMC: TcxTextEdit;
    Label7: TLabel;
    BoxSCM: TcxTextEdit;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    MsgPnl: TAutoPanel;
    View1SCM: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1MAN: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    RMSCLog: TRMDBDataSet;
    View1YS: TcxGridDBColumn;
    View1SCRQ: TcxGridDBColumn;
    View1SEL: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2SEL: TcxGridDBColumn;
    View2SCM: TcxGridDBColumn;
    View2BH: TcxGridDBColumn;
    View2SJ: TcxGridDBColumn;
    View2DDH: TcxGridDBColumn;
    View2MC: TcxGridDBColumn;
    View2GG: TcxGridDBColumn;
    View2YS: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2GX: TcxGridDBColumn;
    View2RY: TcxGridDBColumn;
    View2RQ: TcxGridDBColumn;
    Lv2: TcxGridLevel;
    cdsPrn: TADOQuery;
    View2CB: TcxGridDBColumn;
    procedure CloseBtnClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure ExPortBtnClick(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure View1SELHeaderClick(Sender: TObject);
    procedure cdsSCLogAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    CellFld:string;
    procedure OpenData;  //打开数据

    procedure CopyDataTocdsPrn; //先复制数据至要打印的数据集
  public
    { Public declarations }
  end;

var
  FrmSCSMLog: TFrmSCSMLog;

procedure OpenSCSMLog(vsMan:string='';vGxMC:string='';vSMRQ:string='');   //打开生产扫码记录

implementation

uses
  Sv_Data,MyPublic,Values,Sel_DDH,Sel_PdtRptType,PreviewForm;

{$R *.dfm}

procedure OpenSCSMLog(vsMan:string='';vGxMC:string='';vSMRQ:string='');   //打开生产扫码记录
begin
  FrmSCSMLog:=TFrmSCSMLog.Create(Application.MainForm);
  FrmSCSMLog.BoxMan.Text:=vsMan;
  FrmSCSMLog.BoxGX.Text:=vGxMC;
  if vSMRQ>'' then begin
    FrmSCSMLog.cxDateEdit1.Date:=Date;
    FrmSCSMLog.cxDateEdit2.Date:=Date;
  end;
  if vsMan>'' then begin
    FrmSCSMLog.ShowModal;
    FrmSCSMLog.Free;
  end else begin
    ShowMdiForm(FrmSCSMLog);
  end;
end;

procedure TFrmSCSMLog.cdsSCLogAfterOpen(DataSet: TDataSet);
begin
  inherited;
  if cdsPrn.Active then cdsPrn.Close;
  cdsPrn.SQL.Assign(cdsSCLog.SQL);
end;

procedure TFrmSCSMLog.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  cxDateEdit1.Date:=Date;
  cxDateEdit2.Date:=Date;
  FreshComboBox(BoxMan,'F_员工码表','员工姓名');
  FreshComboBox(BoxGX,'F_员工码表','工序');
  OpenData;  //打开数据
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  View1.CreateDefaultFooter('编号');
  CellFld:=View1.Columns[0].DataBinding.FieldName;
end;

procedure TFrmSCSMLog.CloseBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmSCSMLog.CopyDataTocdsPrn;    //先复制数据至要打印的数据集
var
  SelCnt:Integer;
begin
  if cdsSCLog.Active=False then Exit;
  if cdsPrn.Active then cdsPrn.Close;
  cdsPrn.SQL.Assign(cdsSCLog.SQL);
  try
    cdsPrn.Clone(cdsSCLog);
    SelCnt:=0;
    cdsPrn.First;
    while not cdsPrn.Eof do begin
      if GetBB(cdsPrn,'选择')=True then Inc(SelCnt);
      cdsPrn.Next;
    end;
    cdsPrn.First;
    if SelCnt>0 then begin
      while not cdsPrn.Eof do begin
        if GetBB(cdsPrn,'选择')=False then begin
          cdsPrn.Delete;
          Continue;
        end;
        cdsPrn.Next;
      end;
      cdsPrn.First;
    end;
  except on E: Exception do
    MessageError(e.Message);
  end;
end;

procedure TFrmSCSMLog.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Date:=cxDateEdit1.Date;
end;

procedure TFrmSCSMLog.ExPortBtnClick(Sender: TObject);
var
  toFile:string;
begin
  inherited;
  ExportDataSetToExcel(cdsSCLog,toFile,PnlTitle.Caption,MsgPnl,View1);
end;

procedure TFrmSCSMLog.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;   //打开数据
end;

procedure TFrmSCSMLog.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  if CellFld='订单号' then begin
    BoxDDH.Text:=GetSS(cdsSCLog,CellFld);
  end else
  if CellFld='生产人员' then begin
    BoxMan.Text:=GetSS(cdsSCLog,CellFld);
  end else
  if CellFld='工序名称' then begin
    BoxGX.Text:=GetSS(cdsSCLog,CellFld);
  end else
  if MyPos(CellFld,'花型中文名称,产品规格',',')>0 then begin
    BoxHxMC.Text:=GetSS(cdsSCLog,CellFld);
  end else
  if CellFld='生产码' then begin
    BoxSCM.Text:=GetSS(cdsSCLog,CellFld);
  end;
  CopyTo(GetSS(cdsSCLog,CellFld));
end;

procedure TFrmSCSMLog.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmSCSMLog.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmSCSMLog.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    CellFld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmSCSMLog.View1SELHeaderClick(Sender: TObject);
var
  sCap:string;
  SelAll:Boolean;
begin
  inherited;
  if cdsSCLog.Active=False then Exit;
  sCap:=View1SEL.Caption;
  if Pos('√',sCap)=0 then  begin
    sCap:='√ '+'选择';
    SelAll:=True;
  end else begin
    sCap:='选择';
    SelAll:=False;
  end;

  View1.BeginUpdate;
  try
    View1SEL.Caption:=sCap;
    cdsSCLog.First;
    while not cdsSCLog.Eof do begin
      SampleData(cdsSCLog,'选择',SelAll);
      if cdsSCLog.State in [dsInsert,dsEdit] then cdsSCLog.Post;
      cdsSCLog.Next;
    end;
    cdsSCLog.First;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmSCSMLog.OpenData;   //打开数据
begin
  cdsSCLog.Close;
  cdsSCLog.SQL.Clear;
  cdsSCLog.SQL.Add('SELECT A.选择,A.生产码,B.编号,A.生产日期 AS 扫码时间,A.订单号,A.产品编号,A.花型中文名称,A.产品规格,A.颜色,A.报工数量,A.工序名称,A.生产人员,A.生产日期 ');
  cdsSCLog.SQL.Add('FROM 生产传递单明细_生产 A ');
  cdsSCLog.SQL.Add('LEFT JOIN 生产_生产码表 B ON A.生产码=B.生产码 ');
  cdsSCLog.SQL.Add('WHERE (1=1) ');
  if YearOf(cxDateEdit1.Date)>1900 then begin
    cdsSCLog.SQL.Add('  AND CONVERT(varchar(8),A.生产日期,112)>='+addYH(cxDateEdit1.Date) );
  end;
  if YearOf(cxDateEdit2.Date)>1900 then begin
    cdsSCLog.SQL.Add('  AND CONVERT(varchar(8),A.生产日期,112)<='+addYH(cxDateEdit2.Date) );
  end;
  if BoxMan.Text>'' then begin
   cdsSCLog.SQL.Add('  AND A.生产人员 LIKE '+addYH('%'+BoxMan.Text+'%'));
  end;
  if BoxGX.Text>'' then begin
   cdsSCLog.SQL.Add('  AND A.工序名称 LIKE '+addYH('%'+BoxGX.Text+'%'));
  end;
  if BoxDDH.Text>'' then begin
   cdsSCLog.SQL.Add('  AND A.订单号 LIKE '+addYH('%'+BoxDDH.Text+'%'));
  end;
  if BoxHxMC.Text>'' then begin
   cdsSCLog.SQL.Add('  AND A.花型中文名称 LIKE '+addYH('%'+BoxHxMC.Text+'%'));
  end;
  if BoxSCM.Text>'' then begin
   cdsSCLog.SQL.Add('  AND A.生产码 LIKE '+addYH('%'+BoxSCM.Text+'%'));
  end;
  cdsSCLog.SQL.Add('ORDER BY A.订单号,B.编号 ');

  msgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  try
    try
      cdsSCLog.Open;
      View1.DataController.Filter.Clear;
      MsgPnl.ShowPnlCenter('恭喜,恭喜,数据已经打开.');
      if cxGrid1.CanFocus then cxGrid1.SetFocus;
    except on E: Exception do
      CopyTo(cdsSCLog.SQL.Text,E);
    end;
  finally
    MsgPnl.HidePnl(2000);
  end;
end;

procedure TFrmSCSMLog.PrnBtnClick(Sender: TObject);
var
  sRpt,MTbl:string;
begin
  inherited;
  if cdsSCLog.State in [dsInsert,dsEdit] then cdsSCLog.Post;
  CopyDataTocdsPrn; //先复制数据至要打印的数据集
  MTbl:='员工扫码报表';
  sRpt:=GetRptList(MTbl,MTbl);
  ViewReport(Self,sRpt,sRpt,'',MTbl,MTbl);
end;

end.
