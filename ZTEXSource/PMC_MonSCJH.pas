unit PMC_MonSCJH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel,
  cxGrid, ADODB, cxLookAndFeelPainters, cxGridExportLink,DateUtils, cxButtonEdit, cxSplitter, Grids, DBGrids;

type
  TFrmPMCmonSCJH = class(TFrmBase)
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
    View1SL: TcxGridDBBandedColumn;
    View1DDSL: TcxGridDBBandedColumn;
    View1JQ: TcxGridDBBandedColumn;
    ViewDay01: TcxGridDBBandedColumn;
    View1HJ: TcxGridDBBandedColumn;
    MsgPnl: TAutoPanel;
    BtnExport: TBitBtn;
    BtnExit: TBitBtn;
    View1CPMC: TcxGridDBBandedColumn;
    View1FAC: TcxGridDBBandedColumn;
    View1GX: TcxGridDBBandedColumn;
    View1ST: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1SQJY: TcxGridDBBandedColumn;
    lblDDH: TLabel;
    BoxDDH: TcxButtonEdit;
    View1scSL: TcxGridDBBandedColumn;
    cxGrid2: TcxGrid;
    View2: TcxGridDBBandedTableView;
    Lv2: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    cdsFix: TADOQuery;
    dsFix: TDataSource;
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
    procedure SeeBtnClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure ViewDay01PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnExportClick(Sender: TObject);
    procedure View1FACPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1GXPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1STPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View2Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure View2FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure UpdateSCSTByLBGX(sCate,sPjGX,scST:string;BindDDH:string='');  //根据类别工序批量更新生产ST
  public
    { Public declarations }
    CurFld:string;  //当前正在编辑的单元格对应的字段
    ShowFixBottom:Boolean;  //是否显示底部固定行
    function GetDFldRQ(DFld:string):TDateTime; virtual;   //根据日期字段返回日期
    procedure OpenData; virtual; //打开数据
    procedure reOpenData;  virtual; //重新刷新打开数据
    procedure DropNo99Column; virtual;   //删除所有Tag<>99的列
    procedure reMakeViewColumn; virtual;  //重新刷新和创建表格列
    function GetCurMonth(Date1,Date2:TDateTime):Integer; virtual;   //获取两个日期之间归于哪一个月度
    function GetDayofWeek(DFld:string):Integer; virtual; //获取日期字段对应是星期几,星期日=1,星期六=7

    procedure UpdateDDmonSCJH(RqFld,DDH:string;vSL:Double); overload;   //更新PMC月生产计划表
    procedure UpdateDDmonSCJH(RqFld,DDH,vStr:string); overload;   //更新PMC月生产计划表
    procedure UpdateDDScPC(RqFld,DDH:string;vSL:double);  //更新至订单PMC生产排产
    procedure ReCalcLodeRate(RqFld:string;WrtSet:TDataSet;sLX:string);  //重新计算当天的负荷率
    procedure ReCalcZJValue; virtual; //重新计算总计值
    procedure CloneView1toView2; virtual;  //克隆View1
    procedure CloneDataToFixed; virtual;   //复制底部数据
  end;

var
  FrmPMCmonSCJH: TFrmPMCmonSCJH;

procedure OpenPMCMonSCJH;  //打开PMC月生产计划

implementation

uses
  Sv_Data,MyPublic,Values,Sel_PdtRptType,Sel_DDH;

{$R *.dfm}

procedure OpenPMCMonSCJH;  //打开PMC月生产计划
begin
  OpenAsMDIForm(TFrmPMCmonSCJH,FrmPMCmonSCJH,Application.MainForm);
end;

procedure TFrmPMCmonSCJH.BtnExportClick(Sender: TObject);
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

procedure TFrmPMCmonSCJH.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sDDH:string;
begin
  inherited;
  sDDH:=SelDDH('');
  if sDDH='' then Exit;
  BoxDDH.Text:=sDDH;
end;

procedure TFrmPMCmonSCJH.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmPMCmonSCJH.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  ReCalcZJValue;  //重新计算总计值
end;

procedure TFrmPMCmonSCJH.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ShowFixBottom:=True;
  ClassTimer.Enabled:=False;
  FreshComboBox(View1GX,'F_车间工序','工序名称');
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  OpenData;  //打开数据
end;

procedure TFrmPMCmonSCJH.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Date:=cxDateEdit1.Date+30;
end;

procedure TFrmPMCmonSCJH.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;


procedure TFrmPMCmonSCJH.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmPMCmonSCJH.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmPMCmonSCJH.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmPMCmonSCJH.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  RowIdx,KdxSL,KdxZJ:Integer;
  Fld,FixFlds:string;
  ddSL,zjSL:Double;  //订单数量,总计数量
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
  if MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'订单数量,总计')>0 then begin
    KdxSL:=View1DDSL.Index;
    KdxZJ:=View1HJ.Index;
    if (KdxSL<>-1) and (KdxZJ<>-1) then begin
      ddSL:=toF(AViewInfo.GridRecord.Values[KdxSL]);
      zjSL:=toF(AViewInfo.GridRecord.Values[KdxZJ]);
      if (ddSL<>0) and(zjSL>ddSL) then begin   //超出
        ACanvas.Brush.Color:=clRed;
      end else
      if (ddSL<>0) and (zjSL>0) then begin
        ACanvas.Brush.Color:=clLime;
      end;
    end;
  end;
end;

procedure TFrmPMCmonSCJH.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmPMCmonSCJH.View1Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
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

procedure TFrmPMCmonSCJH.View1FACPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,vStr:string;
begin
  inherited;
  vStr:=toS(DisplayValue);
  DDH:=GetSS(cdsMain,'订单号');
  SampleData(cdsMain,CurFld,vStr);
  UpdateDDmonSCJH(CurFld,DDH,vStr);   //更新PMC月生产计划表
end;

procedure TFrmPMCmonSCJH.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CurFld:=AFocusedItem.DataBinding.FilterFieldName;
  View2.FocuceToIndex(AFocusedItem.Index);
end;

procedure TFrmPMCmonSCJH.View1GXPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,vStr,sCate,scST:string;
begin
  inherited;
  vStr:=toS(DisplayValue);
  DDH:=GetSS(cdsMain,'订单号');
  SampleData(cdsMain,CurFld,vStr);
  UpdateDDmonSCJH(CurFld,DDH,vStr);   //更新PMC月生产计划表
  if CurFld='瓶颈工序' then begin    //获取 生产ST
    sCate:=GetSS(cdsMain,'产品类别');
    scST:=GetFldValue('F_生产工序ST','生产ST','工序名称='+addYH(vStr)+' AND 产品类别='+addYH(sCate));
    if StrToFloatDef(scST,0)>0 then begin
      SampleData(cdsMain,'生产ST',scST);
      UpdateDDmonSCJH('生产ST',DDH,scST);   //更新生产ST
    end;
  end;
//  reOpenData;   //重新刷新打开数据
end;

procedure TFrmPMCmonSCJH.View1STPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,vStr,sCate,sPjGX:string;      // ,sMsg
begin
  inherited;
  vStr:=toS(DisplayValue);
  if vStr='' then vStr:='0';
  DDH:=GetSS(cdsMain,'订单号');
  sCate:=GetSS(cdsMain,'产品类别');
  sPjGX:=GetSS(cdsMain,'瓶颈工序');
  SampleData(cdsMain,'生产ST',vStr);
  UpdateDDmonSCJH(CurFld,DDH,vStr);   //更新PMC月生产计划表

//  sMsg:=Format('需要批量将所有当前"%s"的"%s"的生产标准时间设置为%s吗?',[sCate,sPjGX,vStr]);
//  if MessageYesCancel(sMsg)=mrYes then begin
//    UpdateSCSTByLBGX(sCate,sPjGX,vStr);  //根据类别工序批量更新生产ST
////    reOpenData;   //重新刷新打开数据
//  end else begin
    UpdateSCSTByLBGX(sCate,sPjGX,vStr,DDH);  //根据类别工序批量更新生产ST
//  end;
end;

procedure TFrmPMCmonSCJH.View2CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Item.DataBinding.FilterFieldName=CurFld then begin
    ACanvas.Brush.Color:=clWebOrange;
    ACanvas.Font.Color:=clBlack;
  end else begin
    ACanvas.Brush.Color:=clWhite;
    ACanvas.Font.Color:=clBlack;
  end;
end;

procedure TFrmPMCmonSCJH.View2Editing(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Fld,Ddh:string;
begin
  inherited;
  Fld:=AItem.DataBinding.FilterFieldName;
  AAllow:=((Copy(Fld,1,1)='D') or (MyPos(Fld,'工厂,瓶颈工序,生产ST',',')>0)) and HasRight('AllowEdtPMCMonSCJH');     //如果有编辑月生产计划的权限
  Ddh:=Copy(GetSS(cdsFix,'订单号'),1,5);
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

procedure TFrmPMCmonSCJH.View2FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CurFld:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmPMCmonSCJH.ViewDay01PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vSL:Double;
  DDH:string;
  xView:TcxCustomGridView;
  View:TcxGridDBBandedTableView;
  dSet:TDataSet;
begin
  inherited;   //TcxGridSite  TcxGrid
  if not (Sender is TcxTextEdit) then Exit;
  if Assigned(TcxTextEdit(Sender).Parent)=False then Exit;
  xView:=TcxGridSite(TcxTextEdit(Sender).Parent).GridView;
  if Assigned(xView)=False then Exit;
  if not (xView is TcxGridDBBandedTableView) then Exit;
  View:=(xView as TcxGridDBBandedTableView);
  dSet:=View.DataController.DataSet;
  if Assigned(dSet)=False then Exit;
  vSL:=toF(DisplayValue);
  DDH:=GetSS(dSet,'订单号');
  SampleData(dSet,CurFld,vSL);
  UpdateDDmonSCJH(CurFld,DDH,vSL);   
  if dSet.State in [dsInsert,dsEdit] then dSet.Post;
end;

procedure TFrmPMCmonSCJH.DropNo99Column;       //删除所有Tag<>99的列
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

procedure TFrmPMCmonSCJH.FormShow(Sender: TObject);
var
  sDay1,sDay2:string;
begin
  inherited;
  sDay1:=GetINI(Self.ClassName,'开始日期','');
  sDay2:=GetINI(Self.ClassName,'结束日期','');
  if sDay1='' then begin
    sDay1:=FormatDateTime('yyyy-mm-dd',Date);
  end;
  if sDay2='' then begin
    sDay2:=FormatDateTime('yyyy-mm-dd',Date+30);
  end;
  sDay1:=StringReplace(sDay1,'-',DateSeparator,[rfReplaceAll]);
  sDay1:=StringReplace(sDay1,'/',DateSeparator,[rfReplaceAll]);
  sDay2:=StringReplace(sDay2,'-',DateSeparator,[rfReplaceAll]);
  sDay2:=StringReplace(sDay2,'/',DateSeparator,[rfReplaceAll]);
  try
    cxDateEdit1.Date:=StrToDateDef(sDay1,Date);
    cxDateEdit2.Date:=StrToDateDef(sDay2,Date+30);
  except on E: Exception do
  end;
end;

procedure TFrmPMCmonSCJH.reMakeViewColumn;      //重新刷新和创建表格列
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
      Col.Width:=60;
      Col.HeaderAlignmentHorz:=taCenter;
      Col.PropertiesClass:=TcxTextEditProperties;
      TcxTextEditProperties(Col.Properties).OnValidate:=ViewDay01PropertiesValidate;
      TcxTextEditProperties(Col.Properties).Alignment.Horz:=taCenter;
      Col.Position.BandIndex:=1;
    end;
    //总计Band
    View1HJ.Position.BandIndex:=1;
    View1HJ.Position.ColIndex:=999;
  finally
  end;
end;

procedure TFrmPMCmonSCJH.reOpenData;   //重新刷新打开数据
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

procedure TFrmPMCmonSCJH.OpenData;  //打开数据
var
  sDay1,sDay2,sDDH,sMon:string;
begin
  sMon:=IntToStr(GetCurMonth(cxDateEdit1.Date,cxDateEdit2.Date));
  PnlTitle.Caption:=Format('PMC 月生产计划表(%s月份)',[sMon]);
  Self.Caption:=PnlTitle.Caption;
  View1.Bands[1].Caption:=Format('%s月份',[sMon]);
  PnlTitle.Update;

  sDay1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDay2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  SetINI(Self.ClassName,'开始日期',FormatDatetime('yyyy-mm-dd',cxDateEdit1.Date),'');
  SetINI(Self.ClassName,'结束日期',FormatDatetime('yyyy-mm-dd',cxDateEdit2.Date),'');

  sDDH:=Trim(BoxDDH.Text);
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text:=Format('DBO.PMC月生产计划表 ''%s'',''%s'',''%s''',[sDay1,sDay2,sDDH]);
  MsgPnl.ShowPnlCenter('正在打开数据,请稍候...');
  View1.BeginUpdate;
  try
    try
      cdsMain.Open;
      sDDH:=GetSS(cdsMain,'订单号');
      if cdsFix.Active then cdsFix.Close;
      cdsFix.SQL.Text:=Format('DBO.PMC月生产计划表 ''%s'',''%s'',''%s''',[sDay1,sDay2,sDDH]);
      cdsFix.Open;
      CloneDataToFixed;   //复制底部数据
      MsgPnl.ShowPnlCenter('数据已打开!');
    except on E: Exception do
      CopyTo(cdsMain.SQL.Text,E);
    end;
    reMakeViewColumn;      //重新刷新和创建表格列
    CloneView1toView2;  //克隆View1
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl(1500);
  end;
end;

function TFrmPMCmonSCJH.GetDFldRQ(DFld: string): TDateTime;   //根据日期字段返回日期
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


procedure TFrmPMCmonSCJH.UpdateDDmonSCJH(RqFld, DDH: string; vSL: Double);     //更新PMC月生产计划表
var
  Qry:TADOQuery;
  vRQ:TDateTime;
begin
  if DDH='' then raise Exception.Create('订单号为空');
  if Copy(RqFld,1,1)<>'D' then raise Exception.Create(RqFld+'为非有效的日期字段!');
  if Copy(DDH,1,3)='===' then Exit;
  if Copy(DDH,1,3)='--#' then begin
    UpdateDDScPC(RqFld,DDH,vSL);  //更新至订单PMC生产排产
    Exit;
  end;

  vRQ:=GetDFldRQ(RqFld);   //根据日期字段返回日期

  Qry:=CreateAdoQ(ltOptimistic);
  MsgPnl.ShowPnlCenter('正在更新和计算数据中,请稍候...');
  try
    Qry.SQL.Add('SELECT * FROM PMC生产计划 ');
    Qry.SQL.Add('WHERE 订单号='+addYH(DDH) );
    Qry.SQL.Add('  AND CONVERT(varchar(8),生产日期,112)='+addYH(vRQ));
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'类型','月');
      SampleData(Qry,'订单号',DDH);
      SampleData(Qry,'生产日期',vRQ,True);
    end;
    SampleData(Qry,'生产数量',vSL);
    SampleData(Qry,'填报人',PuserName);
    SampleData(Qry,'填报时间',Now,True);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    MsgPnl.HidePnl();
    Qry.Free;
  end;
end;

procedure TFrmPMCmonSCJH.UpdateDDmonSCJH(RqFld, DDH, vStr: string);   //更新PMC月生产计划表
var
  Qry:TADOQuery;
  vRQ:TDateTime;
begin
  if DDH='' then raise Exception.Create('订单号为空');
  if MyPos(RqFld,'工厂,瓶颈工序,生产ST',',')>0 then begin
    DSQL.Text:=Format('UPDATE 订单号表 SET %s=''%s'' WHERE 订单号=''%s'' ',[RqFld,vStr,DDH]);
    RunSQL(DSQL);
  end else
  if Copy(RqFld,1,1)='D' then begin
    vRQ:=GetDFldRQ(RqFld);   //根据日期字段返回日期

    Qry:=CreateAdoQ(ltOptimistic);
    MsgPnl.ShowPnlCenter('正在更新和计算数据中,请稍候...');
    try
      Qry.SQL.Add('SELECT * FROM PMC生产计划 ');
      Qry.SQL.Add('WHERE 订单号='+addYH(DDH) );
      Qry.SQL.Add('  AND CONVERT(varchar(8),生产日期,112)='+addYH(vRQ));
      Qry.Open;
      if Qry.RecordCount=0 then begin
        Qry.Append;
        SampleData(Qry,'类型','月');
        SampleData(Qry,'订单号',DDH);
        SampleData(Qry,'生产日期',vRQ,True);
      end;
      SampleData(Qry,'生产数量',StrToFloatDef(vStr,0));
      SampleData(Qry,'填报人',PuserName);
      SampleData(Qry,'填报时间',Now,True);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Qry.Close;
    finally
      MsgPnl.HidePnl();
      Qry.Free;
    end;
  end;
end;

procedure TFrmPMCmonSCJH.UpdateSCSTByLBGX(sCate, sPjGX, scST: string;BindDDH:string='');  //根据类别工序批量更新生产ST
begin
  DSQL.Text:='UPDATE PMC订单评审交期View ';
  DSQL.add(Format('SET 生产ST=''%s'', ',[scST]));
  DSQL.add('    瓶颈工序=ISNULL(瓶颈工序,''缝纫'') ');
  DSQL.add('WHERE 产品类别='+addYH(sCate) );
  DSQL.add(Format('  AND (瓶颈工序=''%s'' OR ISNULL(瓶颈工序,SPACE(0))=SPACE(0)) ',[sPjGX]));
  if BindDDH>'' then begin
    DSQL.add('  AND 订单号='+addYH(BindDDH));
  end else begin
    DSQL.add('  AND CONVERT(VARCHAR(8),评审交期,112)>='+addYH(cxDateEdit1.Date));
    DSQL.add('  AND CONVERT(VARCHAR(8),评审交期,112)<='+addYH(cxDateEdit2.Date));
  end;
  RunSQL(DSQL);
end;

procedure TFrmPMCmonSCJH.UpdateDDScPC(RqFld, DDH: string; vSL: double);
var
  Qry:TADOQuery;
  upFld:string;
  vRQ:TDateTime;
begin
  if DDH='' then raise Exception.Create('订单号为空');
  if Copy(RqFld,1,1)<>'D' then begin
    Exit;
  end;

  if DDH='--#1#' then upFld:='排产时间'
  else if DDH='--#2#' then upFld:='工作时间'
  else if DDH='--#3#' then upFld:='人数'
  else if DDH='--#4#' then upFld:='可用时间'
  else if DDH='--#5#' then upFld:='负荷率'
  else Exit;

  vRQ:=GetDFldRQ(RqFld);   //根据日期字段返回日期

  Qry:=CreateAdoQ(ltOptimistic);
  MsgPnl.ShowPnlCenter('正在更新和计算数据中,请稍候...');
  try
    Qry.SQL.Add('SELECT * FROM PMC生产排产 ');
    Qry.SQL.Add('WHERE CONVERT(varchar(8),生产日期,112)='+addYH(vRQ));
    Qry.SQL.Add('  AND 类型=''月''');
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'生产日期',vRQ,True);
      SampleData(Qry,'类型','月');
    end;
    SampleData(Qry,upFld,vSL);
    SampleData(Qry,'可用时间',GetFF(Qry,'工作时间')*GetFF(Qry,'人数'),0);
    SampleData(Qry,'填报人',PuserName);
    SampleData(Qry,'填报时间',Now,True);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;

    ReCalcLodeRate(RqFld,Qry,'月');  //重新计算当天的负荷率

    Qry.Close;
  finally
    MsgPnl.HidePnl();
    Qry.Free;
  end;
end;

procedure TFrmPMCmonSCJH.ReCalcLodeRate(RqFld:string;WrtSet:TDataSet;sLX:string);    //重新计算当天的负荷率
var
  PcSJ,WkSJ,nMan,KySJ,FHL,HjPcSJ,HjKySJ:Double;
  Mark:TBookmark;
begin
  if Copy(RqFld,1,1)<>'D' then Exit;
  PcSJ:=0; WkSJ:=0; nMan:=0; KySJ:=0; HjPcSJ:=0; HjKySJ:=0; 
  Mark:=cdsMain.GetBookmark;
  View1.BeginUpdate;
  try
    if cdsMain.Locate('订单号','--#1#',[])=True then begin    //排产时间
      PcSJ:=GetFF(cdsMain,RqFld);
      SampleData(WrtSet,'排产时间',PcSJ);
      HjPcSJ:=GetFF(cdsMain,'总计');
    end;
    if cdsMain.Locate('订单号','--#2#',[])=True then begin     //工作时间
      WkSJ:=GetFF(cdsMain,RqFld);
    end;
    if cdsMain.Locate('订单号','--#3#',[])=True then begin     //人数
      nMan:=GetFF(cdsMain,RqFld);
    end;
    if cdsMain.Locate('订单号','--#4#',[])=True then begin     //可用时间
      KySJ:=WkSJ*nMan;   //可用时间=工作时间(小时)*人数
      SampleData(cdsMain,RqFld,KySJ);       //可用时间
    end;
    if cdsMain.Locate('订单号','--#5#',[])=True then begin     //负荷率（%）
      if KySJ<>0 then begin
        FHL:=RoundTo(PcSJ/KySJ*100,2);
        SampleData(cdsMain,RqFld,FHL);
        SampleData(WrtSet,'负荷率',FHL);
      end else begin
        SampleData(cdsMain,RqFld,0);
        SampleData(WrtSet,'负荷率',0);
      end;
      if HjKySJ<>0 then begin
        FHL:=RoundTo(HjPcSJ/HjKySJ*100,2);
        SampleData(cdsMain,'总计',FHL);
      end else begin
        SampleData(cdsMain,'总计',0);
      end;
    end;
    if cdsMain.BookmarkValid(Mark) then cdsMain.GotoBookmark(Mark);
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmPMCmonSCJH.ReCalcZJValue;   //重新计算总计值
var
  Idx,Cnt:Integer;
  Fld,DDH:string;
  sVV,zjVV:Double;
begin
  DDH:=GetSS(cdsMain,'订单号');
  if MyPos(DDH,'=====,--#2#,--#3#,--#5#',',')=0 then begin     //合计
    zjVV:=0;
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      Fld:=cdsMain.Fields[Idx].FieldName;
      if Copy(Fld,1,1)<>'D' then Continue;
      sVV:=GetFF(cdsMain,Fld);
      zjVV:=zjVV+sVV;
    end;
    SampleData(cdsMain,'总计',zjVV);
  end else
  if MyPos(DDH,'--#2#,--#3#',',')>0 then begin              //取平均值
    zjVV:=0;
    Cnt:=0;
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      Fld:=cdsMain.Fields[Idx].FieldName;
      if Copy(Fld,1,1)<>'D' then Continue;
      sVV:=GetFF(cdsMain,Fld);
      if sVV>0 then begin
        zjVV:=zjVV+sVV;
        Inc(Cnt);
      end;
    end;
    if Cnt>0 then begin
      zjVV:=RoundTo(zjVV/Cnt,2);
    end;
    SampleData(cdsMain,'总计',zjVV);
  end;
end;

function TFrmPMCmonSCJH.GetCurMonth(Date1, Date2: TDateTime): Integer;   //获取两个日期之间归于哪一个月度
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

function TFrmPMCmonSCJH.GetDayofWeek(DFld: string): Integer;    //获取日期字段对应是星期几,星期日=1,星期六=7
var
  vDate:TDateTime;
begin
  if Copy(DFld,1,1)<>'D' then begin
    Result:=-1;
    Exit;
  end;
  vDate:=GetDFldRQ(DFld);   //根据日期字段返回日期
  Result:=DayOfWeek(vDate);
end;

procedure TFrmPMCmonSCJH.CloneView1toView2;    //克隆View1
var
  Idx:Integer;
  ColA,ColB:TcxGridDBBandedColumn;
  Fld:string;
begin
  View2.BeginUpdate;
  try
    View2.ClearItems;
    for Idx:=0 to View1.ColumnCount-1 do begin
      ColA:=View1.Columns[Idx];
      Fld:=ColA.DataBinding.FieldName;
      ColB:=View2.CreateColumnForFieldName(Fld);
      ColB.Width:=ColA.Width;
      ColB.Position.BandIndex:=ColA.Position.BandIndex;
      ColB.Position.ColIndex:=ColA.Position.ColIndex;
      ColB.Visible:=ColA.Visible;
      ColB.Caption:=ColA.Caption;
      ColB.Options.Editing:=ColA.Options.Editing;
      ColB.PropertiesClass:=ColA.PropertiesClass;
      if ColB.PropertiesClass=TcxTextEditProperties then begin
        if Assigned(ColA.Properties.OnValidate) then begin
          ColB.Properties.OnValidate:=ColA.Properties.OnValidate;
        end;
      end;
    end;
  finally
    View2.EndUpdate;
  end;
end;

procedure TFrmPMCmonSCJH.CloneDataToFixed;   //复制底部数据
begin
  cdsMain.Filter:='订单号 LIKE ''--#%''';
  cdsMain.Filtered:=True;
  if cdsMain.RecordCount>0 then begin
    cdsFix.First;
    while not cdsFix.Eof do cdsFix.Delete;
    cdsMain.First;
    while not cdsMain.Eof do begin
      cdsFix.Append;
      CopyRecord(cdsMain,cdsFix,'ID');
      cdsMain.Delete;
    end;
    cdsFix.First;
  end;
  cdsMain.Filtered:=False;
  cdsMain.First;
end;

end.
