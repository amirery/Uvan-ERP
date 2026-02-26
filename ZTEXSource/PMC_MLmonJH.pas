unit PMC_MLmonJH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel,
  cxGrid, ADODB, cxLookAndFeelPainters, cxGridExportLink,DateUtils, cxButtonEdit;

type
  TFrmPMCmlMonJH = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlTool: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    SeeBtn: TBitBtn;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1DDH: TcxGridDBBandedColumn;
    View1KHMC: TcxGridDBBandedColumn;
    View1CPLB: TcxGridDBBandedColumn;
    View1DDSL: TcxGridDBBandedColumn;
    View1JQ: TcxGridDBBandedColumn;
    ViewDay01: TcxGridDBBandedColumn;
    MsgPnl: TAutoPanel;
    BtnExport: TBitBtn;
    BtnExit: TBitBtn;
    View1CPMC: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    lblDDH: TLabel;
    BoxDDH: TcxButtonEdit;
    View1PSJQ: TcxGridDBBandedColumn;
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
    procedure SeeBtnClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    CurFld:string;  //当前正在编辑的单元格对应的字段
    procedure OpenData; virtual; //打开数据
    procedure reOpenData;  virtual; //重新刷新打开数据
    procedure DropNo99Column; virtual;   //删除所有Tag<>99的列
    procedure reMakeViewColumn; virtual;  //重新刷新和创建表格列
    function GetCurMonth(Date1,Date2:TDateTime):Integer; virtual;   //获取两个日期之间归于哪一个月度
    function GetDayofWeek(DFld:string):Integer; virtual; //获取日期字段对应是星期几,星期日=1,星期六=7
    function GetDFldRQ(DFld:string):TDateTime; virtual;   //根据日期字段返回日期
  end;

var
  FrmPMCmlMonJH: TFrmPMCmlMonJH;

procedure OpenPmcMlMonJH;  //打开PMC面料月计划

implementation

uses
  Sv_Data,MyPublic,Values,Sel_PdtRptType,Sel_DDH, MLJH_Edt;

{$R *.dfm}

procedure OpenPmcMlMonJH;  //打开PMC面料月计划
begin
  OpenAsMDIForm(TFrmPMCmlMonJH,FrmPMCmlMonJH,Application.MainForm);
end;

procedure TFrmPMCmlMonJH.BtnExportClick(Sender: TObject);
var
  toFile,sTitle:string;
  Dlg:TSaveDialog;
begin
  sTitle:=PnlTitle.Caption;
  Dlg:=TSaveDialog.Create(Self);
  try
    toFile:=PnlTitle.Caption+'.xlsx';
    toFile:=StringReplace(toFile,'(','_',[rfReplaceAll]);
    toFile:=StringReplace(toFile,')','',[rfReplaceAll]);

    Dlg.FileName:=toFile;
    Dlg.Filter:='Excel2007文件(*.xlsx)|*.xlsx|Excel95文件(*.xls)|*.xls';
    Dlg.DefaultExt:='.xlsx';
    Dlg.FilterIndex:=0;
    if Dlg.Execute then begin
      toFile:=Dlg.FileName;
      Case Dlg.FilterIndex of
        0: toFile:=ChangeFileExt(toFile,'.xlsx');
        1: toFile:=ChangeFileExt(toFile,'.xls');
      End;
      ExportDataSetToExcel(cdsMain,toFile,sTitle,MsgPnl,View1);   //将数据集导出至EXCEL
      msgPnl.ShowPnlCenter('已导出:'+toFile);
      MsgPnl.HidePnl(5000);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmPMCmlMonJH.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sDDH:string;
begin
  inherited;
  sDDH:=SelDDH('');
  if sDDH='' then Exit;
  BoxDDH.Text:=sDDH;
end;

procedure TFrmPMCmlMonJH.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmPMCmlMonJH.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  cxDateEdit1.Date:=MonFirstDay(Date);
  cxDateEdit2.Date:=MonEndDay(Date);
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;  //打开数据
end;

procedure TFrmPMCmlMonJH.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Date:=MonEndDay(cxDateEdit1.Date);
end;

procedure TFrmPMCmlMonJH.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;


procedure TFrmPMCmlMonJH.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmPMCmlMonJH.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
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

procedure TFrmPMCmlMonJH.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmPMCmlMonJH.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmPMCmlMonJH.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  RowIdx:Integer;
  Fld,FixFlds,sTxt:string;
begin
  if Assigned(AViewInfo)=False then Exit;
//  inherited;
  FixFlds:='订单号,评审交期,产品名称,订单数量,产品类别,工厂,瓶颈工序,生产ST,合计,总计,ID';
  ACanvas.Font.Color:=clBlack;
  Fld:=AViewInfo.Item.DataBinding.FilterFieldName;
  RowIdx:=(AViewInfo.GridRecord.Index mod 4);
  case RowIdx of
    3:begin
        if MyPos(Fld,FixFlds,',')>0 then begin
          ACanvas.Brush.Color:=clSkyBlue;
        end else begin
          if HasRight('AllowEdtPMCMonSCJH') then begin //如果有编辑月生产计划的权限
            ACanvas.Brush.Color:=clSkyBlue;
          end else begin
            ACanvas.Brush.Color:=clWebOrange;
          end;
        end;
        if GetDayofWeek(Fld) in [1] then begin
          ACanvas.Brush.Color:=clBtnFace;
          ACanvas.Font.Color:=clBlue;
        end;
      end;
  end;
  sTxt:=tos(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
  if Pos('☆',sTxt)>0 then begin
    if AViewInfo.Selected then begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end else begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmPMCmlMonJH.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmPMCmlMonJH.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Fld,Ddh:string;
begin
  inherited;
  Fld:=AItem.DataBinding.FilterFieldName;
  AAllow:=((Copy(Fld,1,1)='D') or (MyPos(Fld,'工厂,瓶颈工序,生产ST',',')>0)) and HasRight('AllowEdtPMCMonSCJH');     //如果有编辑月生产计划的权限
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

procedure TFrmPMCmlMonJH.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CurFld:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmPMCmlMonJH.DropNo99Column;       //删除所有Tag<>99的列
var
  Idx:Integer;
begin
  for Idx:=View1.ColumnCount-1 downto 0 do begin
    if View1.Columns[Idx].Tag<>99 then View1.Columns[Idx].Free;
  end;
  for Idx:=View1.Bands.Count-1 downto 0 do begin
    if View1.Bands[Idx].Tag<>99 then begin
      View1.Bands.Delete(Idx);
    end;
  end;
end;

procedure TFrmPMCmlMonJH.reMakeViewColumn;      //重新刷新和创建表格列
var
  Idx:Integer;
  Fld,sDay1,sDay2:string;
  Col:TcxGridDBBandedColumn;
  ShowMon:Boolean;   //是否显示月份
begin
  try
    sDay1:=FormatDateTime('yyyymm',cxDateEdit1.Date);
    sDay2:=FormatDateTime('yyyymm',cxDateEdit2.Date);
    ShowMon:=sDay1<>sDay2;
    if ShowMon=False then begin
      View1.Bands[1].Caption:=Format('%d月份',[Monthof(cxDateEdit1.Date)]);
    end else begin
      View1.Bands[1].Caption:=Format('%d-%d月份',[Monthof(cxDateEdit1.Date),Monthof(cxDateEdit2.Date)]);
    end;
    DropNo99Column;       //删除所有Tag<>99的列
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      Fld:=cdsMain.Fields[Idx].FieldName;
      if Copy(Fld,1,1)<>'D' then Continue;
      Col:=View1.CreateColumnForFieldName(Fld);
      if ShowMon=False then begin
        Col.Caption:=Format('%d号',[StrtointDef(Copy(Fld,4,2),0)]);
      end else begin
        Col.Caption:=Format('%d.%d',[StrtointDef(Copy(Fld,2,2),0),StrtointDef(Copy(Fld,4,2),0)]);
      end;
      Col.Width:=100;
      Col.HeaderAlignmentHorz:=taCenter;
      Col.PropertiesClass:=TcxTextEditProperties;
      TcxTextEditProperties(Col.Properties).Alignment.Horz:=taCenter;
      Col.Position.BandIndex:=1;
    end;
  finally
  end;
end;

procedure TFrmPMCmlMonJH.reOpenData;   //重新刷新打开数据
var
  LastDDH:string;
begin
  LastDDH:=GetSS(cdsMain,'订单号');
  View1.BeginUpdate;
  Try
    MsgPnl.ShowPnlCenter('正在重新计算数据,请稍候...');
    cdsMain.Close;
    cdsMain.Open;
    if (LastDDH>'') and (cdsMain.Locate('订单号',LastDDH,[])=True) then begin
      //重新定位到了上次行
    end else begin
      cdsMain.First;
    end;
  Finally
    View1.EndUpdate;
    MsgPnl.HidePnl(100);
  End;
end;

procedure TFrmPMCmlMonJH.OpenData;  //打开数据
var
  sDay1,sDay2,sDDH,sMon:string;
begin
  sMon:=IntToStr(GetCurMonth(cxDateEdit1.Date,cxDateEdit2.Date));
  PnlTitle.Caption:=Format('PMC 面料(%s月)计划',[sMon]);
  Self.Caption:=PnlTitle.Caption;
  View1.Bands[1].Caption:=Format('%s月份',[sMon]);
  PnlTitle.Update;

  sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDDH:=Trim(BoxDDH.Text);
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text:=Format('DBO.PMC面料月计划 ''%s'',''%s'',''%s''',[sDay1,sDay2,sDDH]);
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

function TFrmPMCmlMonJH.GetCurMonth(Date1, Date2: TDateTime): Integer;   //获取两个日期之间归于哪一个月度
var
  Days1,Days2:Integer;
  Day0,Day2:TDateTime;
begin
  if MonthOf(Date1)=MonthOf(Date2) then begin
    Result:=MonthOf(Date1);
    Exit;
  end;
  Day2:=MonEndDay(Date1);
  Day0:=MonFirstDay(Date2);
  Days1:=DaysBetween(Date1,Day2);
  Days2:=DaysBetween(Day0,Date2);
  if Days1>Days2 then begin
    Result:=MonthOf(Date1);
  end else begin
    Result:=MonthOf(Date2);
  end;
end;

function TFrmPMCmlMonJH.GetDayofWeek(DFld: string): Integer;    //获取日期字段对应是星期几,星期日=1,星期六=7
var
  sYea,sMon,sDay,FullDay:string;
  vDate:TDateTime;
begin
  if Copy(DFld,1,1)<>'D' then begin
    Result:=-1;
    Exit;
  end;
  sYea:=FormatDateTime('yyyy',cxDateEdit1.Date);
  sMon:=Copy(DFld,2,2);
  sDay:=Copy(DFld,4,2);
  FullDay:=Format('%s-%s-%s',[sYea,sMon,sDay]);
  FullDay:=StringReplace(FullDay,'-',DateSeparator,[rfReplaceAll]);
  vDate:=StrToDateTimeDef(FullDay,Date);
  Result:=DayOfWeek(vDate);
end;

function TFrmPMCmlMonJH.GetDFldRQ(DFld: string): TDateTime;   //根据日期字段返回日期
var
  vYea:Integer;
  sMon,sDay,rqStr:string;
  vRQ:TDateTime;
  label reDO;
begin
  if Copy(DFld,1,1)<>'D' then raise Exception.Create(DFld+'为非有效的日期字段!');
  vYea:=YearOf(cxDateEdit1.Date);

  reDO:
  sMon:=Copy(DFld,2,2);
  sDay:=Copy(DFld,4,2);
  rqStr:=format('%d-%s-%s',[vYea,sMon,sDay]);
  rqStr:=StringReplace(rqStr,'-',DateSeparator,[rfReplaceAll]);
  vRQ:=StrToDateDef(rqStr,Date-3650);
  if vRQ<cxDateEdit1.Date then begin
    Inc(vYea);
    goto reDO;
  end;
  Result:=vRQ;
end;

end.
