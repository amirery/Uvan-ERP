unit PMC_CHJH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel,
  cxGrid, ADODB, cxLookAndFeelPainters, cxGridExportLink,DateUtils, cxButtonEdit;

type
  TFrmPMCchjh = class(TFrmBase)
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
    View1XH: TcxGridDBBandedColumn;
    View1KHMC: TcxGridDBBandedColumn;
    View1CPLB: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1DDSL: TcxGridDBBandedColumn;
    View1XM: TcxGridDBBandedColumn;
    View1JQ: TcxGridDBBandedColumn;
    View1LJ: TcxGridDBBandedColumn;
    ViewDay01: TcxGridDBBandedColumn;
    View1HJ: TcxGridDBBandedColumn;
    MsgPnl: TAutoPanel;
    BtnExport: TBitBtn;
    BtnExit: TBitBtn;
    Label3: TLabel;
    BoxDDH: TcxButtonEdit;
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
    procedure SeeBtnClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure ViewDay01PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
  private
    { Private declarations }
    CurFld:string;  //当前正在编辑的单元格对应的字段
    procedure OpenData;  //打开数据
    procedure DropNo99Column;    //删除所有Tag<>99的列
    procedure reMakeViewColumn;  //重新刷新和创建表格列
    function GetCurMonth(Date1,Date2:TDateTime):Integer;    //获取两个日期之间归于哪一个月度

    function GetDFldRQ(DFld:string):TDateTime; virtual;   //根据日期字段返回日期
    procedure UpdateDDSJSLJQ(RqFld,DDH:string;vSL:Double);   //更新PMC订单实际交期
    procedure FreshDdhCYData(DDH:string);       //更新订单号差异行数据
  public
    { Public declarations }
  end;

var
  FrmPMCchjh: TFrmPMCchjh;

procedure OpenPMCCHJH;  //打开PMC出货计划

implementation

uses
  Sv_Data,MyPublic,Values,Sel_PdtRptType,Sel_DDH;

{$R *.dfm}

procedure OpenPMCCHJH;  //打开PMC出货计划
begin
  OpenAsMDIForm(TFrmPMCchjh,FrmPMCchjh,Application.MainForm);
end;

procedure TFrmPMCchjh.BtnExportClick(Sender: TObject);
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

procedure TFrmPMCchjh.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sDDH:string;
begin
  inherited;
  sDDH:=SelDDH('');
  if sDDH='' then Exit;
  BoxDDH.Text:=sDDH;
end;

procedure TFrmPMCchjh.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmPMCchjh.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  reMakeViewColumn;      //重新刷新和创建表格列
end;

procedure TFrmPMCchjh.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  cxDateEdit1.Date:=MonFirstDay(Date);
  cxDateEdit2.Date:=MonEndDay(Date);
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;  //打开数据
end;

procedure TFrmPMCchjh.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Date:=MonEndDay(cxDateEdit1.Date);
  SeeBtn.Click;
end;

procedure TFrmPMCchjh.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;


procedure TFrmPMCchjh.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmPMCchjh.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmPMCchjh.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmPMCchjh.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  RowIdx:Integer;
//  Fld,FixFlds:string;
begin
  inherited;
//  FixFlds:='订单号,客户名称,产品类别,订单数量,项目,上月累计,合计';
//  ACanvas.Font.Color:=clBlack;
//  Fld:=AViewInfo.Item.DataBinding.FilterFieldName;
  RowIdx:=(AViewInfo.GridRecord.Index mod 3);
  case RowIdx of
    2: begin
         ACanvas.Font.Color:=clBlack;
         ACanvas.Brush.Color:=clInfoBk;
       end;
  end;
//  case RowIdx of
//    0,2:
//      begin
//        ACanvas.Brush.Color:=clInfoBk;
//      end;
//    3,5:
//      begin
//        ACanvas.Brush.Color:=clSkyBlue;
//      end;
//    1:begin
//        if MyPos(Fld,FixFlds,',')>0 then begin
//          ACanvas.Brush.Color:=clInfoBk;
////        end else begin
////          if HasRight('AllowEdtPMCchjh') then begin //如果有编辑出货计划的权限
////            ACanvas.Brush.Color:=clLime;
////          end else begin
////            ACanvas.Brush.Color:=clInfoBk;
////          end;
//        end;
//      end;
//    4:begin
//        if MyPos(Fld,FixFlds,',')>0 then begin
//          ACanvas.Brush.Color:=clSkyBlue;
////        end else begin
////          if HasRight('AllowEdtPMCchjh') then begin //如果有编辑出货计划的权限
////            ACanvas.Brush.Color:=clLime;
////          end else begin
////            ACanvas.Brush.Color:=clSkyBlue;
////          end;
//        end;
//      end;
//  end;
end;

procedure TFrmPMCchjh.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmPMCchjh.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
//var
//  vXH:Integer;
//  Fld:string;
begin
  inherited;
//  Fld:=AItem.DataBinding.FilterFieldName;
//  vXH:=GetII(cdsMain,'项号');
//  AAllow:=(vXH=2) and (Copy(Fld,1,1)='D') and HasRight('AllowEdtPMCchjh');     //允许修改PMC出货计划
  AAllow:=False;
end;

procedure TFrmPMCchjh.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CurFld:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmPMCchjh.ViewDay01PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vSL:Double;
  DDH:string;
begin
  inherited;
  vSL:=toF(DisplayValue);
  DDH:=GetSS(cdsMain,'订单号');
  SampleData(cdsMain,CurFld,vSL);
  UpdateDDSJSLJQ(CurFld,DDH,vSL);   //更新PMC订单实际交期
end;

procedure TFrmPMCchjh.DropNo99Column;       //删除所有Tag<>99的列
var
  Idx:Integer;
begin
  for Idx:=View1.ColumnCount-1 downto 0 do begin
    if View1.Columns[Idx].Tag<>99 then View1.Columns[Idx].Free;
  end;
end;


procedure TFrmPMCchjh.reMakeViewColumn;      //重新刷新和创建表格列
var
  Idx:Integer;
  Fld:string;
  Col:TcxGridDBBandedColumn;
begin
  DropNo99Column;       //删除所有Tag<>99的列
  for Idx:=0 to cdsMain.FieldCount-1 do begin
    Fld:=cdsMain.Fields[Idx].FieldName;
    if Copy(Fld,1,1)<>'D' then Continue;
    Col:=View1.CreateColumnForFieldName(Fld);
    Col.Caption:=Format('%d号',[StrtointDef(Copy(Fld,4,2),0)]);
    Col.Width:=50;
    Col.HeaderAlignmentHorz:=taCenter;
    Col.PropertiesClass:=TcxTextEditProperties;
    TcxTextEditProperties(Col.Properties).OnValidate:=ViewDay01PropertiesValidate;
    Col.Position.BandIndex:=1;
  end;
  View1HJ.Position.ColIndex:=999;
end;

procedure TFrmPMCchjh.OpenData;  //打开数据
var
  sDay1,sDay2,sDDH,sMon:string;
begin
  sMon:=IntToStr(GetCurMonth(cxDateEdit1.Date,cxDateEdit2.Date));
  PnlTitle.Caption:=Format('PMC出货计划表(%s月份)',[sMon]);
  Self.Caption:=PnlTitle.Caption;
  View1.Bands[1].Caption:=Format('%s月份',[sMon]);
  PnlTitle.Update;

  sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDDH:=Trim(BoxDDH.Text);
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text:=Format('DBO.PMC出货计划 ''%s'',''%s'',''%s''',[sDay1,sDay2,sDDH]);
  MsgPnl.ShowPnlCenter('正在打开数据,请稍候...');
  View1.BeginUpdate;
  try
    try
      cdsMain.Open;
      MsgPnl.ShowPnlCenter('数据已打开!');
    except on E: Exception do
      CopyTo(cdsMain.SQL.Text,E);
    end;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl(1500);
  end;
end;

procedure TFrmPMCchjh.UpdateDDSJSLJQ(RqFld, DDH: string; vSL: Double);     //更新PMC订单实际交期
var
  Qry:TADOQuery;
  vRQ:TDateTime;
begin
  if DDH='' then raise Exception.Create('订单号为空');
  if Copy(RqFld,1,1)<>'D' then raise Exception.Create(RqFld+'为非有效的日期字段!');

  vRQ:=GetDFldRQ(RqFld);   //根据日期字段返回日期

  Qry:=CreateAdoQ(ltOptimistic);
  MsgPnl.ShowPnlCenter('正在更新和计算数据中,请稍候...');
  try
    Qry.SQL.Add('SELECT * FROM PMC订单实际交期 ');
    Qry.SQL.Add('WHERE 订单号='+addYH(DDH) );
    Qry.SQL.Add('  AND CONVERT(varchar(8),实际交期,112)='+addYH(vRQ));
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'订单号',DDH);
      SampleData(Qry,'实际交期',vRQ,True);
    end;
    SampleData(Qry,'交货数量',vSL);
    SampleData(Qry,'填报人',PuserName);
    SampleData(Qry,'填报时间',Now,True);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    FreshDdhCYData(DDH);    //更新订单号差异行数据
    Qry.Close;
  finally
    MsgPnl.HidePnl();
    Qry.Free;
  end;
end;

procedure TFrmPMCchjh.FreshDdhCYData(DDH: string);    //更新订单号差异行数据
var
  Qry:TADOQuery;
  sDay1,sDay2:string;
  Mark:TBookmark;
begin
  Mark:=cdsMain.GetBookmark;
  sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  Qry:=CreateAdoQ(ltBatchOptimistic);
  try
    Qry.SQL.Text:=Format('DBO.PMC出货计划 ''%s'',''%s'',''%s''',[sDay1,sDay2,DDH]);
    Qry.Open;
    if Qry.Locate('订单号;项号',VarArrayOf([DDH,3]),[])=True then begin
      if cdsMain.Locate('订单号;项号',VarArrayOf([DDH,3]),[])=True then begin
        CopyRecord(Qry,cdsMain,'');
      end;
      if cdsMain.BookmarkValid(Mark) then cdsMain.GotoBookmark(Mark);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function TFrmPMCchjh.GetCurMonth(Date1, Date2: TDateTime): Integer;   //获取两个日期之间归于哪一个月度
var
  Days1,Days2:Integer;
begin
  if MonthOf(Date1)=MonthOf(Date2) then begin
    Result:=MonthOf(Date1);
    Exit;
  end;
  Days1:=DaysBetween(Date1,MonthEndDay(Date1));
  Days2:=DaysBetween(MonFirstDay(Date2),Date2);
  if Days1>Days2 then begin
    Result:=MonthOf(Date1);
  end else begin
    Result:=MonthOf(Date2);
  end;
end;

function TFrmPMCchjh.GetDFldRQ(DFld: string): TDateTime;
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
