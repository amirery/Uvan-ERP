unit CPkckwCx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, cxContainer, cxTextEdit, cxMaskEdit, cxButtonEdit,
  StdCtrls, Buttons, ADODB, ComCtrls, cxCurrencyEdit, DBClient, jpeg;

type
  TOpenDataThread = class(TThread)
  private
    FQry: TADOQuery;
    MsgPnl:TAutoPanel;
    PBar:TProgressBar;
  protected
    procedure Execute; override;
  public
    constructor Create(AQry: TADOQuery;AMsgPnl:TAutoPanel;APBar:TProgressBar);
  end;

  TFrmCPKCkwCx = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlTool: TAutoPanel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    Label1: TLabel;
    BoxDDH: TcxButtonEdit;
    Label2: TLabel;
    BoxLZM: TcxButtonEdit;
    SeeBtn: TSpeedButton;
    Label3: TLabel;
    BoxMC: TcxTextEdit;
    dsMain: TDataSource;
    View1LZM: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1HXMC: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1RXS: TcxGridDBBandedColumn;
    View1RSL: TcxGridDBBandedColumn;
    View1CXS: TcxGridDBBandedColumn;
    View1CSL: TcxGridDBBandedColumn;
    View1KXS: TcxGridDBBandedColumn;
    View1KSL: TcxGridDBBandedColumn;
    View1KX000: TcxGridDBBandedColumn;
    View1KS000: TcxGridDBBandedColumn;
    MsgPnl: TAutoPanel;
    PBar: TProgressBar;
    cdsMain: TClientDataSet;
    Image1: TImage;
    ExportBtn: TSpeedButton;
    BtnExit: TBitBtn;
    KwAdjBtn: TBitBtn;
    lblInfo: TLabel;
    procedure SeeBtnClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxLZMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure ExportBtnClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure KwAdjBtnClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1DblClick(Sender: TObject);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    CurFld:string;   //当前单元格对应的字段
    ViewisCollapsed:Boolean;   //是否已收缩
    procedure OpenData;   //打开数据
    procedure ReMakeKWColumn;  //重新创建库位各列
    procedure CollOrExpandView(toCollapsed:Boolean);  //展开或收缩View1
  public
    { Public declarations }
  end;

var
  FrmCPKCkwCx: TFrmCPKCkwCx;

  procedure OpenDataThread(AQry: TADOQuery;AMsgPnl:TAutoPanel;APBar:TProgressBar);

implementation

uses
  Sv_Data,MyPublic,Values,Sel_DDH,Sel_CommTbl,ThreadOpenClientSet,Sel_PdtRptType,KcKw_Adj;

{$R *.dfm}

procedure OpenDataThread(AQry: TADOQuery;AMsgPnl:TAutoPanel;APBar:TProgressBar);
var
  myThd:TOpenDataThread;
begin
  myThd:=TOpenDataThread.Create(AQry,AMsgPnl,APBar);
  myThd.FreeOnTerminate:=True;
  myThd.Resume;
end;

procedure TFrmCPKCkwCx.SeeBtnClick(Sender: TObject);
var
  sPMGG:string;
begin
  inherited;
  sPMGG:=Trim(BoxMC.Text);
  AddPrnTask('库位查询品规',sPMGG);
  OpenData;
end;

procedure TFrmCPKCkwCx.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCPKCkwCx.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCPKCkwCx.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld:=AViewInfo.Item.DataBinding.FilterFieldName;
  if (Pos('数',Fld)>0) OR (Pos('KX',Fld)>0) OR (Pos('KS',Fld)>0) then begin
    vv:=toF(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if vv<0 then begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmCPKCkwCx.View1DblClick(Sender: TObject);
begin
  inherited;
  if MyPos(CurFld,'库存箱数,库存数量')>0 then begin
    CollOrExpandView(not ViewisCollapsed);  //展开或收缩View1
  end;
end;

procedure TFrmCPKCkwCx.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem) then begin
    CurFld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmCPKCkwCx.View1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if Assigned(AFocusedRecord) and ViewisCollapsed then begin
    CollOrExpandView(ViewisCollapsed);  //展开或收缩View1
  end;
end;

procedure TFrmCPKCkwCx.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sDDH:string;
begin
  inherited;
  sDDH:=SelDDH('');
  if sDDH>'' then begin
    BoxDDH.Text:=sDDH;
  end;
end;

procedure TFrmCPKCkwCx.BoxLZMPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sLZM,sIDs,sID:string;
begin
  inherited;
  sIDs:=SelCommTbl('生产传递单明细OkView','','流转码');
  if sIDs='' then Exit;
  SetStrToList(sIDs,DList,',');
  sID:=DList.Strings[0];
  sLZM:=GetFldValue('生产传递单明细OkView','流转码','ID='+sID);
  if sLZM>'' then begin
    BoxLZM.Text:=sLZM;
  end;
end;

procedure TFrmCPKCkwCx.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCPKCkwCx.ClassTimerTimer(Sender: TObject);
begin
  ClassTimer.Enabled:=False;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  SvData.cxStyle6.Font.Size:=cxGrid1.Font.Size;
  SvData.cxStyle11.Font.Size:=cxGrid1.Font.Size;
  SvData.cxStyle1.Font.Size:=cxGrid1.Font.Size;
 // OpenData;  //打开数据
end;

procedure TFrmCPKCkwCx.CollOrExpandView(toCollapsed: Boolean);
var
  Idx:Integer;
  Fld,sKey,FldXS,FldSL:string;
  isKcFld:Boolean;
  XS,SL:Integer;
  ClmXS,ClmSL:TcxGridDBBandedColumn;
  Band:TcxGridBand;
begin
  if cdsMain.Active=False then Exit;
  ViewisCollapsed:=toCollapsed;   //是否已收缩
  View1.BeginUpdate;
  try
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      Fld:=cdsMain.Fields[Idx].FieldName;
      sKey:=Copy(Fld,1,2);
      isKcFld:=SameText(sKey,'KS');
      if isKcFld=False then Continue;
      FldXS:=StringReplace(Fld,sKey,'KX',[rfIgnoreCase]);
      FldSL:=StringReplace(Fld,sKey,'KX',[rfIgnoreCase]);
      XS:=GetII(cdsMain,FldXS);
      SL:=GetII(cdsMain,FldSL);
      ClmXS:=View1.GetColumnByFieldName(FldXS);
      ClmSL:=View1.GetColumnByFieldName(FldSL);
      if Assigned(ClmXS) and Assigned(ClmSL) then begin
        Band:=ClmXS.Position.Band;
        if ViewisCollapsed=True then begin
          Band.Visible:=((XS<>0) OR (SL<>0));
          ClmXS.Visible:=((XS<>0) OR (SL<>0));
          ClmSL.Visible:=((XS<>0) OR (SL<>0));
        end else begin
          Band.Visible:=True;   //强制显示
          ClmXS.Visible:=True;  //强制显示
          ClmSL.Visible:=True;  //强制显示
        end;
      end;
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCPKCkwCx.ExportBtnClick(Sender: TObject);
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

procedure TFrmCPKCkwCx.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_F4 then begin
    CopyTo(cdsMain.CommandText);
    MessageInformation(cdsMain.CommandText);
  end;
end;

procedure TFrmCPKCkwCx.KwAdjBtnClick(Sender: TObject);
var
  sLZM:string;
begin
  inherited;
  sLZM:=GetSS(cdsMain,'流转码');
  OpenKckwAdj(sLZM);   //打开库存库位调整
end;

procedure TFrmCPKCkwCx.OpenData;   //打开数据
var
  sDDH,sLZM,sMC0,sSQL:string;
begin
  MsgPnl.ShowPnlCenter('正在计算成品库位库存中,可能需要一会儿,请稍候 ... ... ');
  try
    sDDH:=Trim(BoxDDH.Text);
    sLZM:=Trim(BoxLZM.Text);
    sMC0:=Trim(BoxMC.Text);
    sSQL:=Format('DBO.获取流转码库位库存 ''%s'',''%s'',''%s''',[sDDH,sLZM,sMC0]);
    cdsMain.Close;
    cdsMain.CommandText:=sSQL;

//    OpenClientByThread(cdsMain,sSQL,0,MsgPnl,PBar,View1);
    OpenClientDataSet(cdsMain,sSQL);
    ReMakeKWColumn;  //重新创建库位各列
    MsgPnl.ShowPnlCenter(Format('数据已打开,共 %d 条记录.',[cdsMain.RecordCount]));

  finally
    MsgPnl.HidePnl(3000);
  end;
end;

{ TOpenDataThread }

constructor TOpenDataThread.Create(AQry: TADOQuery; AMsgPnl: TAutoPanel;APBar:TProgressBar);
begin
  inherited Create(False);
  FQry:=AQry;
  MsgPnl:=AMsgPnl;
  PBar:=APBar;
  FreeOnTerminate := True; // 线程执行完毕后自动释放
end;

procedure TOpenDataThread.Execute;
begin
  inherited;
  while (not Terminated) and MsgPnl.Visible do begin
    PBar.Position:=PBar.Position+1;
    PBar.Update;
    if PBar.Position=PBar.Max then begin
      PBar.Position:=10;
    end;
  end;
end;


procedure TFrmCPKCkwCx.ReMakeKWColumn;     //重新创建库位各列
var
  Idx,iKw:Integer;
  Bnd:TcxGridBand;
  Clm,Clm1,Clm2:TcxGridDBBandedColumn;
  xsFld,slFld,sKw:string;
begin
  if cdsMain.Active=False then Exit;
  View1.BeginUpdate;
  try
    for Idx:=View1.ColumnCount-1 downto 0 do begin
      Clm:=View1.Columns[Idx];
      if Clm.Tag<>99 then Clm.Free;
    end;
    for Idx:=View1.Bands.Count-1 downto 0 do begin
      if View1.Bands[Idx].Tag<>99 then begin
        View1.Bands[Idx].Free;
      end;
    end;
    for Idx:=0 to cdsMain.FieldCount-1 do begin
      xsFld:=cdsMain.Fields[Idx].FieldName;
      if Copy(xsFld,1,2)='KX' then begin
        sKw:=Copy(xsFld,3,Length(xsFld));
        iKw:=StrToIntDef(sKw,0);
        slFld:='KS'+sKw;    //数量
        Bnd:=View1.Bands.Add;
        Bnd.Caption:=Format('库位%d',[iKw]);
        Clm1:=View1.CreateColumnForFieldName(xsFld);
        Clm1.Caption:='箱数';
        Clm1.Position.BandIndex:=Bnd.Index;
        Clm1.PropertiesClass:=TcxCurrencyEditProperties;
        TcxCurrencyEditProperties(Clm1.Properties).DisplayFormat:='0';
        Clm1.Position.ColIndex:=0;
        Clm1.Visible:=True;
        Clm1.Width:=60;

        Clm2:=View1.CreateColumnForFieldName(slFld);
        Clm2.Caption:='数量';
        Clm2.Position.BandIndex:=Bnd.Index;
        Clm2.PropertiesClass:=TcxCurrencyEditProperties;
        TcxCurrencyEditProperties(Clm2.Properties).DisplayFormat:='0';
        Clm2.Position.ColIndex:=1;
        Clm2.Visible:=True;
        Clm2.Width:=60;
        Bnd.Width:=120;
      end;
    end;
    ViewisCollapsed:=False;   //是否已收缩
    View1.CreateDefaultFooter();
  finally
    View1.EndUpdate;
  end;
end;

end.
