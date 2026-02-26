unit YwChd_KWPP;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxListBox, StdCtrls,
  AutoGrpBox, cxSplitter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, Buttons, cxGridBandedTableView,
  cxGridDBBandedTableView, ADODB, cxCheckBox, XLSSheetData5, XLSReadWriteII5, ComCtrls, Math, Menus, RM_dset, RM_dbset;

type
  TFrmYWchdKWPP = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlTool: TAutoPanel;
    AutoGrpBox1: TAutoGrpBox;
    cxListBox1: TcxListBox;
    cxSplitter1: TcxSplitter;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    BoxSee: TcxTextEdit;
    Label1: TLabel;
    SeeBtn: TSpeedButton;
    View1: TcxGridDBBandedTableView;
    BtnLoad: TBitBtn;
    BtnCalc: TBitBtn;
    cdsYWCHD: TADOQuery;
    dsYWCHD: TDataSource;
    View1MC: TcxGridDBBandedColumn;
    View1GG: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1XS: TcxGridDBBandedColumn;
    View1ZXSL: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1XZ: TcxGridDBBandedColumn;
    View1ZZL: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1ZT: TcxGridDBBandedColumn;
    View1LZM: TcxGridDBBandedColumn;
    View1KW: TcxGridDBBandedColumn;
    View1KCXS: TcxGridDBBandedColumn;
    View1KCSL: TcxGridDBBandedColumn;
    View1FHXS: TcxGridDBBandedColumn;
    View1FHSL: TcxGridDBBandedColumn;
    View1MEMO: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    ExportBtn: TBitBtn;
    OpenDlg: TOpenDialog;
    XLSRW: TXLSReadWriteII5;
    MsgPnl: TAutoPanel;
    BtnClose: TBitBtn;
    PBar1: TProgressBar;
    SaveBtn: TBitBtn;
    View1RQ: TcxGridDBBandedColumn;
    View1YCK: TcxGridDBBandedColumn;
    View1CKDH: TcxGridDBBandedColumn;
    View1CKUUID: TcxGridDBBandedColumn;
    MakeBtn: TBitBtn;
    PopupMenu1: TPopupMenu;
    mnuImport: TMenuItem;
    N1: TMenuItem;
    MnuDel: TMenuItem;
    rmCHD: TRMDBDataSet;
    PrnBtn: TBitBtn;
    procedure BtnLoadClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure cxListBox1Click(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure BtnCloseClick(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure BtnCalcClick(Sender: TObject);
    procedure cdsYWCHDAfterEdit(DataSet: TDataSet);
    procedure cdsYWCHDAfterDelete(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure View1KWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1DblClick(Sender: TObject);
    procedure MakeBtnClick(Sender: TObject);
    procedure mnuImportClick(Sender: TObject);
    procedure MnuDelClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
  private
    { Private declarations }
    FModi:Boolean;
    TmpQ,Qkc:TADOQuery;
    BatchList:TStrings;
    procedure SetModi(const Value:Boolean);
    procedure FreshBatchList;  //刷新批次列表
    procedure LoadDataFromExcel(sFile:string);
    procedure OpenLastBatchData(sBatch:string;sFile:string='');   //打开最后一次的数据

    procedure AnalyAllKwKc(unCkdh:string);  //分析所有的出库库位库存
    procedure AnalyKwKc(DDH,sMC,sGG,unCkdh:string);  //分析出库库位库存
    function GetLZMbyMCGG(DDH,sMC,sGG:string):string;  //根据品名规格获取流转码
    procedure AutoMakeCPCKD(out Ckdh:string);  //自动生成成品出库单
    procedure AddCkMxByFHInfo(QMx:TADOQuery;Ckdh,CKuuid,FHInfo:string;out vXH,allSL:Integer);  //根据发货信息生成出库明细,可能多行
    procedure GetCtdMxInfoByLZM(QMx:TADOQuery);   //根据流转码获取产品信息
  public
    { Public declarations }
    BatchNo:string;   //当前打开的批次号
    CurFile:string;   //当前打开的文件名
    CellFld:string;   //当前单元格对应的字段
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmYWchdKWPP: TFrmYWchdKWPP;

implementation

uses
  Sv_Data,MyPublic,Values,YwChd_ImportXls, Sel_PdtRptType, CPCkdEdt, PreviewForm;

{$R *.dfm}

procedure SplitOneToKwXsSl(FHinfo:string;out fhKW:string;out fhXS,fhSL:Integer);  //根据文本分析出"库位","箱数","数量"
var
  sKW,sXS,sSL:string;
  Pat1,Pat2:Integer;
begin                              //库位[333]:1箱,数量18;
  fhKW:='';fhXS:=0;fhSL:=0;
  Pat1:=Pos(':',FHinfo);
  Pat2:=Pos(',',FHinfo);
  if (Pat1*Pat2)=0 then Exit;  //格式不符合要求  (Pat1=0 or Pat2=0)
  sKW:=Copy(FHinfo,1,Pat1-1);               //库位[333]
  sXS:=Copy(FHinfo,Pat1+1,Pat2-Pat1-1);       //1箱
  sSL:=Copy(FHinfo,Pat2+1,Length(FHinfo));     //数量18
  sKW:=StringReplace(sKW,'库位','',[rfReplaceAll, rfIgnoreCase]);
  sKW:=StringReplace(sKW,'[','',[rfReplaceAll, rfIgnoreCase]);
  sKW:=StringReplace(sKW,']','',[rfReplaceAll, rfIgnoreCase]);
  sKW:=StringReplace(sKW,':','',[rfReplaceAll, rfIgnoreCase]);
  sKW:=StringReplace(sKW,',','',[rfReplaceAll, rfIgnoreCase]);
  sKW:=StringReplace(sKW,';','',[rfReplaceAll, rfIgnoreCase]);

  sXS:=StringReplace(sXS,'箱','',[rfReplaceAll, rfIgnoreCase]);
  sXS:=StringReplace(sXS,':','',[rfReplaceAll, rfIgnoreCase]);
  sXS:=StringReplace(sXS,',','',[rfReplaceAll, rfIgnoreCase]);
  sXS:=StringReplace(sXS,';','',[rfReplaceAll, rfIgnoreCase]);

  sSL:=StringReplace(sSL,'数量','',[rfReplaceAll, rfIgnoreCase]);
  sSL:=StringReplace(sSL,':','',[rfReplaceAll, rfIgnoreCase]);
  sSL:=StringReplace(sSL,',','',[rfReplaceAll, rfIgnoreCase]);
  sSL:=StringReplace(sSL,';','',[rfReplaceAll, rfIgnoreCase]);

  sKw:=Trim(sKW);
  sXS:=Trim(sXS);
  sSL:=Trim(sSL);
  
  fhKW:=sKW;
  fhXS:=Ceil(StrToFloatDef(sXS,0));
  fhSL:=Ceil(StrToFloatDef(sSL,0));
end;

procedure SplitToFhXSSL(sFHKW:string;out fhXS,fhSL:Integer);  //根据文本分析出"发货箱数","发货数量 "汇总数
var
  Txt,sKW:string;
  Idx,vXS,vSL:Integer;
begin                   //库位[000]:1箱,数量18;库位[333]:1箱,数量18;
  fhXS:=0;fhSL:=0;
  SetStrToList(sFHKW,DList,';');
  for Idx:=0 to DList.Count-1 do begin
    Txt:=DList.Strings[Idx];
    if Txt='' then Continue;
    SplitOneToKwXsSl(Txt,sKW,vXS,vSL);  //根据文本分析出"库位","箱数","数量"
    fhXS:=fhXS+vXS;
    fhSL:=fhSL+vSL;
  end;
end;

function TFrmYWchdKWPP.GetLZMbyMCGG(DDH, sMC, sGG: string): string;      //根据订单号品名规格获取流转码
var
  LZM:string;
begin
  Result:='';
  TmpQ.Close;
  TmpQ.SQL.Clear;
  TmpQ.SQL.Add('SELECT 流转码 FROM 生产传递单明细OkView ');
  TmpQ.SQL.Add('WHERE 订单号='+addYH(DDH));
  TmpQ.SQL.Add('  AND 产品规格='+addYH(sGG));
  TmpQ.SQL.Add('  AND (花型中文名称=''#MC#'' OR 产品名称=''#MC#'' OR 中文名称=''#MC#'') ');
  TmpQ.SQL.Text:=StringReplace(TmpQ.SQL.Text,'#MC#',sMC,[rfReplaceAll]);
  try
    TmpQ.Open;
    if TmpQ.RecordCount>0 then begin
      TmpQ.First;
      LZM:=GetSS(TmpQ,'流转码');
      if LZM='' then LZM:='未匹配,流转码为空白';
    end else begin
      LZM:='未匹配到生产流转码';
    end;
    Result:=LZM;
    TmpQ.Close;
  except on E: Exception do
    CopyTo(TmpQ.SQL.Text,E);
  end;
end;

procedure TFrmYWchdKWPP.ExportBtnClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsYWCHD,'',PnlTop.Caption,MsgPnl,View1);
end;

procedure TFrmYWchdKWPP.BtnCalcClick(Sender: TObject);
var
  Ckdh:string;
begin
  inherited;
  if (cdsYWCHD.Active=False) or (cdsYWCHD.RecordCount=0) then begin
    MessageError('要匹配库存,请先打开数据!');
    Exit;
  end;
  Ckdh:=GetFldValue('业务出货单','出库单号','批次码='+addYH(BatchNo)+' AND 出库单号>SPACE(0) ');
  if Ckdh>'' then begin
    if MessageYesCancel(Format('已经生成过"%s",需要重新匹配吗?',[Ckdh]))<>mrYes then Exit;
  end;
  AddPrnTask('库位查询品规','');
  AnalyAllKwKc(Ckdh);  //分析所有的出库库位库存
  
end;

procedure TFrmYWchdKWPP.BtnCloseClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmYWchdKWPP.BtnLoadClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  if OpenDlg.Execute=False then Exit;
  sFile:=OpenDlg.FileName;
  LoadDataFromExcel(sFile);
end;

procedure TFrmYWchdKWPP.cdsYWCHDAfterDelete(DataSet: TDataSet);
begin
  inherited;
  if cdsYWCHD.LockType=ltBatchOptimistic then Modi:=True;
end;

procedure TFrmYWchdKWPP.cdsYWCHDAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmYWchdKWPP.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  FreshBatchList;  //刷新批次列表
  OpenLastBatchData('');   //打开最后一次的数据
  View1.CreateDefaultFooter('装箱数');
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
end;

procedure TFrmYWchdKWPP.cxListBox1Click(Sender: TObject);
var
  sBatch:string;
begin
  inherited;
  if cxListBox1.ItemIndex=-1 then Exit;
  sBatch:=BatchList.Strings[cxListBox1.ItemIndex];
  OpenLastBatchData(sBatch);
end;

procedure TFrmYWchdKWPP.FormCreate(Sender: TObject);
begin
  inherited;
  TmpQ:=CreateAdoQ();
  Qkc:=CreateAdoQ();
  BatchList:=TStringList.Create;
end;

procedure TFrmYWchdKWPP.FormDestroy(Sender: TObject);
begin
  if Assigned(BatchList) then BatchList.Free;
  if Assigned(TmpQ) then TmpQ.Free;
  if Assigned(Qkc) then Qkc.Free;
  inherited;
end;

procedure TFrmYWchdKWPP.FreshBatchList;  //刷新批次列表
var
  sBatch,sFile,sTxt:string;
  Qry:TADOQuery;
begin
  sTxt:=Trim(BoxSee.Text);
  Qry:=CreateAdoQ();
  cxListBox1.Items.BeginUpdate;
  try
    Qry.SQL.Add('SELECT DISTINCT 批次码,文件名称 FROM 业务出货单 ');
    if sTxt>'' then begin
      Qry.SQL.Add('WHERE 文件名称 LIKE '+addYH('%'+sTxt+'%') );
    end;
    Qry.SQL.Add('ORDER BY 文件名称 ');
    Qry.Open;
    BatchList.Clear;
    cxListBox1.Items.Clear;
    Qry.First;
    while not Qry.Eof do begin
      sBatch:=GetSS(Qry,'批次码');
      sFile :=GetSS(Qry,'文件名称');
      if sBatch>'' then begin
        BatchList.Add(sBatch);
        cxListBox1.Items.Add(sFile);
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    cxListBox1.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmYWchdKWPP.LoadDataFromExcel(sFile: string);
var
  sBatch:string;
  QCH:TADOQuery;
begin
  sBatch:=GetMD5Code16(sFile);
  if FldValueExist('业务出货单','批次码',sBatch)=True then begin
    if MessageYesCancel('当前Excel文件的数据已经存在,需要覆盖吗?'+#13+sFile,mbCancel)<>mrYes then Exit;
  end;

  BatchNo:=sBatch;
  MsgPnl.ShowPnlCenter('正在导入Excel数据,请稍候......');
  QCH:=CreateAdoQ(ltOptimistic);
  try
    QCH.SQL.Text:='SELECT * FROM 业务出货单 ';
    QCH.SQL.Add('WHERE 批次码='+addYH(sBatch));
    QCH.SQL.Add('ORDER BY 批次码,序号 ');
    QCH.Open;
    if QCH.RecordCount>0 then begin
      QCH.First;
      while not QCH.Eof do QCH.Delete;
    end;
    LoadYWChdFromExcel(QCH,sBatch,sFile,MsgPnl);     //从Excel导入业务出货单
    if BatchList.IndexOf(sBatch)=-1 then begin
      BatchList.Add(sBatch);
      cxListBox1.Items.Add(ExtractFileName(sFile));
    end;
    cxListBox1.ItemIndex:=BatchList.IndexOf(sBatch);
    OpenLastBatchData(sBatch);   //打开或重新打开数据
  finally
    MsgPnl.HidePnl(2000);
    QCH.Free;
  end;
end;

procedure TFrmYWchdKWPP.MakeBtnClick(Sender: TObject);
var
  Ckdh:string;
begin
  inherited;
  if (cdsYWCHD.Active=False) or (cdsYWCHD.RecordCount=0) then begin
    MessageError('要生成出库单,请先打开数据!');
    Exit;
  end;
  Ckdh:=GetFldValue('业务出货单','出库单号','批次码='+addYH(BatchNo)+' AND 出库单号>SPACE(0) ');
  if Ckdh>'' then begin
    if MessageYesCancel(Format('出库单已经生成过"%s",需要覆盖重新生成吗?',[Ckdh]))<>mrYes then Exit;
    if FldValueExist('仓库_成品出库单','出库单号',Ckdh)=True then begin
      if MessageYesCancel(Format('警告:重新生成将覆盖"%s"的原有数据,确认继续生成吗?',[Ckdh]))<>mrYes then Exit;
    end;
  end else begin
    if MessageYesCancel('确认要生成出库单吗?')<>mrYes then Exit;
  end;
  AutoMakeCPCKD(Ckdh);  //自动生成成品出库单

end;

procedure TFrmYWchdKWPP.MnuDelClick(Sender: TObject);
var
  sBatch,sFile:string;
  Kdx:Integer;
begin
  inherited;
  Kdx:=cxListBox1.ItemIndex;
  if Kdx=-1 then begin
    MessageError('要删除,请先选择一个出货单!');
    Exit;
  end;
  sFile:=cxListBox1.Items.Strings[Kdx];
  sBatch:=BatchList.Strings[Kdx];
  if MessageYesCancel(Format('确认要删除出货单"%s"吗?',[sFile]),mbCancel)<>MrYes then Exit;
  DSQL.Text:='DELETE FROM 业务出货单 WHERE 批次码='+addYH(sBatch);
  try
    RunSQL(DSQL);
    cxListBox1.Items.Delete(Kdx);
    BatchList.Delete(Kdx);
    Kdx:=Kdx-1;
    if Kdx=-1 then Kdx:=0;
    cxListBox1.ItemIndex:=Kdx;
    cdsYWCHD.Close;
    if cxListBox1.ItemIndex<>-1 then begin
      sBatch:=BatchList.Strings[cxListBox1.ItemIndex];
      OpenLastBatchData(sBatch);
    end;
  except on E: Exception do
    CopyTo(DSQL.Text,E);
  end;
end;

procedure TFrmYWchdKWPP.mnuImportClick(Sender: TObject);
begin
  inherited;
  BtnLoad.Click;
end;

procedure TFrmYWchdKWPP.OpenLastBatchData(sBatch, sFile: string);   //打开最后一次的数据
var
  sID:string;
begin
  MsgPnl.ShowPnlCenter('正在打开数据,请稍候......');
  if sBatch='' then begin
    sID:=GetMaxValue('业务出货单','ID','批次码>SPACE(0)');
    if sID='' then sID:='0';
    sBatch:=GetFldValue('业务出货单','批次码','ID='+sID);
    sFile := GetFldValue('业务出货单','文件名称','ID='+sID);
  end;
  if (sFile='') and (sBatch>'') then begin
    sFile := GetFldValue('业务出货单','文件名称','批次码='+addYH(sBatch));
  end;
  CurFile:=ChangeFileExt(sFile,'');
  PnlTop.Caption:=Format('业务出货单 (%s)',[CurFile]);
  MsgPnl.ShowPnlCenter('正在打开'+PnlTop.Caption);
  cdsYWCHD.Close;
  cdsYWCHD.LockType:=ltBatchOptimistic;
  cdsYWCHD.SQL.Text:='SELECT * FROM 业务出货单 ';
  cdsYWCHD.SQL.Add('WHERE 批次码='+addYH(sBatch));
  cdsYWCHD.SQL.Add('ORDER BY 批次码,序号 ');
  try
    BatchNo:=sBatch;
    cdsYWCHD.Open;
  except on E: Exception do
    CopyTo(cdsYWCHD.SQL.Text,E);
  end;
  MsgPnl.HidePnl();
end;

procedure TFrmYWchdKWPP.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  MnuDel.Enabled:=cxListBox1.ItemIndex<>-1;
end;

procedure TFrmYWchdKWPP.PrnBtnClick(Sender: TObject);
var
  sRpt:string;
begin
  inherited;
  sRpt:='库位出货单';
  ViewReport(Self,sRpt,sRpt);
end;

procedure TFrmYWchdKWPP.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsYWCHD.State in [dsInsert,dsEdit] then cdsYWCHD.Post;
  if cdsYWCHD.LockType=ltBatchOptimistic then begin
    SaveDataSet(cdsYWCHD);  //保存
  end;
  Modi:=False;
end;

procedure TFrmYWchdKWPP.SeeBtnClick(Sender: TObject);
begin
  inherited;
  FreshBatchList;  //刷新批次列表
end;

procedure TFrmYWchdKWPP.SetModi(const Value: Boolean);
begin
  if FModi<>Value then FModi:=Value;
  if Value=False then begin
    if cdsYWCHD.State in [dsInsert,dsEdit] then cdsYWCHD.Post;
  end;
  SaveBtn.Enabled:=Value;
end;

procedure TFrmYWchdKWPP.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmYWchdKWPP.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  sBZ:string;
  Kdx:Integer;
begin
  inherited;
  if Assigned(AViewInfo)=False then Exit;
  Kdx:=View1.GetItemIndex('备注');
  if (Kdx<>-1) and (MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'产品名称,规格,下单数量,备注',',')>0) then begin
    sBZ:=tos(AViewInfo.GridRecord.Values[Kdx]);
    if Pos('没有库存',sBZ)>0 then begin
      ACanvas.Brush.Color:=clRed;
    end else
    if Pos('库存不足',sBZ)>0 then begin
      ACanvas.Brush.Color:=clWebOrange;
    end;
  end;
end;

procedure TFrmYWchdKWPP.View1DblClick(Sender: TObject);
var
  Ckdh:string;
begin
  inherited;
  if CellFld='出库单号' then begin
    Ckdh:=GetSS(cdsYWCHD,'出库单号');
    if Ckdh>'' then OpenCPCkdEdt(Ckdh);
  end;
end;

procedure TFrmYWchdKWPP.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CellFld:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmYWchdKWPP.View1KWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFHKW:string;
  fhXS,fhSL:Integer;
begin
  inherited;
  sFHKW:=toS(DisplayValue);
  SampleData(cdsYWCHD,'发货库位',sFHKW);
  SplitToFhXSSL(sFHKW,fhXS,fhSL);  //根据文本分析出"发货箱数","发货数量 "汇总数
  SampleData(cdsYWCHD,'发货箱数',fhXS);
  SampleData(cdsYWCHD,'发货数量',fhSL);
end;

procedure TFrmYWchdKWPP.AnalyAllKwKc(unCkdh:string);   //分析所有的出库库位库存
var
  DDH,sMC,sGG:string;
  Cnt:Integer;
begin
  MsgPnl.ShowPnlCenter('正在匹配库存库位数据,请稍候...');
  View1.BeginUpdate;
  try
    MsgPnl.ShowProgressBar(PBar1,0,cdsYWCHD.RecordCount+1);
    Cnt:=0;
    cdsYWCHD.First;
    while not cdsYWCHD.Eof do begin
      Inc(Cnt);
      DDH:=GetSS(cdsYWCHD,'订单号');
      sMC:=GetSS(cdsYWCHD,'产品名称');
      sGG:=GetSS(cdsYWCHD,'规格');
      MsgPnl.ShowPnlCenter(Format('正在匹配"%s,%s",请稍候...',[sMC,sGG]));
      AnalyKwKc(DDH,sMC,sGG,unCkdh);  //分析出库库位库存
      MsgPnl.ShowProgressBar(PBar1,Cnt);
      cdsYWCHD.Next;
    end;
    cdsYWCHD.First;
    MsgPnl.ShowPnlCenter('正在保存数据,请稍候...');
    SaveDataSet(cdsYWCHD);  //保存数据
    Modi:=False;
    MsgPnl.ShowPnlCenter('OK,数据已匹配完成.');
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl(1000);
  end;
end;

procedure TFrmYWchdKWPP.AnalyKwKc(DDH, sMC, sGG,unCkdh: string);
var
  LZM,Fld,sKW,KsFld,KxFld,FHinfo,slDW,sBZ:string;
  kcSL,kcXS,xdSL,xdXS,kwSL,kwXS:Integer;
  Idx,outXS,outSL:Integer;
begin
  LZM:=GetLZMbyMCGG(DDH,sMC,sGG);  //根据品名规格获取流转码
  SampleData(cdsYWCHD,'流转码',LZM);
  if Pos('未匹配',LZM)>0 then begin
    SampleData(cdsYWCHD,'备注',LZM);
    Exit;
  end;
  Qkc.Close;
  Qkc.SQL.Text:=Format('DBO.获取流转码库位库存 '''',''%s'',''%s'' ',[LZM,unCkdh]);
  Qkc.Open;
  slDW:=GetSS(Qkc,'数量单位');
  kcSL:=CEIL(GetFF(Qkc,'库存数量'));
  kcXS:=CEIL(GetFF(Qkc,'库存箱数'));
  if kcSL=0 then begin
    SampleData(cdsYWCHD,'备注','库存为0,没有库存.');
    Exit;
  end;
  SampleData(cdsYWCHD,'现有库存箱数',kcXS);
  SampleData(cdsYWCHD,'现有库存数量',kcSL);
  xdSL:=CEIL(GetFF(cdsYWCHD,'下单数量'));
  xdXS:=CEIL(GetFF(cdsYWCHD,'整箱数'));
  outXS:=0;
  outSL:=0;
  FHinfo:='';
  for Idx:=0 to Qkc.FieldCount-1 do begin
    Fld:=Qkc.Fields[Idx].FieldName;
    if Copy(Fld,1,2)<>'KS' then Continue;

    sKW:=Copy(Fld,3,Length(Fld));
    KsFld:=Fld;
    kxFld:='KX'+sKW;
    kwSL:=CEIL(GetFF(Qkc,KsFld));
    kwXS:=CEIL(GetFF(Qkc,KxFld));
    if (kwSL<=0) then Continue;
    if kwSL>xdSL then begin
      FHinfo:=FHinfo+Format('库位[%s]:%d箱,数量%d;',[sKW,xdXS,xdSL]);
      outXS:=outXS+xdXS;
      outSL:=outSL+xdSL;
      xdXS:=xdXs-xdXS;
      xdSL:=xdSL-xdSL;
    end else begin
      FHinfo:=FHinfo+Format('库位[%s]:%d箱,数量%d;',[sKW,kwXS,kwSL]);
      outXS:=outXS+kwXS;
      outSL:=outSL+kwSL;
      xdXS:=xdXs-kwXS;
      xdSL:=xdSL-kwSL;
    end;
    if xdSL<=0 then Break;
  end;
  SampleData(cdsYWCHD,'发货库位',FHinfo);
  SampleData(cdsYWCHD,'发货箱数',outXS);
  SampleData(cdsYWCHD,'发货数量',outSL);
  if xdSL>0 then begin   //如何下单数量没有抵扣完
    SampleData(cdsYWCHD,'备注',Format('库存不足:缺少%d箱%d%s',[xdXS,xdSL,slDW]));
  end else begin
    SampleData(cdsYWCHD,'匹配状态',True);
    sBZ:=GetSS(cdsYWCHD,'备注');
    if (Pos('库存为0',sBZ)>0) OR (Pos('库存不足',sBZ)>0) then begin
      SampleData(cdsYWCHD,'备注','');
    end;
  end;
  if cdsYWCHD.State in [dsInsert,dsEdit] then cdsYWCHD.Post;
end;

procedure TFrmYWchdKWPP.GetCtdMxInfoByLZM(QMx:TADOQuery);   //根据流转码获取产品信息
var
  Lzm:string;
begin
  Lzm:=GetSS(cdsYWCHD,'流转码');
  if Lzm='' then begin
    MessageError('当前发货明细行没有匹配到有效的流转码数据,流转码为空!');
    Exit;
  end;
  TmpQ.Close;
  TmpQ.SQL.Text:='SELECT 业务员名称,订单号,产品编号,产品名称,产品规格,花型中文名称,颜色,数量单位,客户产品编号,产品条码,流转码,装箱数量 ';
  TmpQ.SQL.Add('FROM 生产传递单明细OkView ');
  TmpQ.SQL.Add('WHERE 流转码='+addYH(Lzm));
  TmpQ.Open;
  if TmpQ.RecordCount>0 then begin
    CopyRecord(TmpQ,QMx);
  end;
  TmpQ.Close;
end;

procedure TFrmYWchdKWPP.AddCkMxByFHInfo(QMx:TADOQuery;Ckdh,CKuuid,FHInfo: string; out vXH,allSL: Integer);      //根据发货信息生成出库明细,可能多行
var
  Idx,fhXS,fhSL:Integer;
  sTxt,fhKW,touuid:string;
begin
  SetStrToList(FHInfo,DList,';');
  Idx:=0;
  for Idx:=0 to DList.Count-1 do begin
    sTxt:=DList.Strings[Idx];
    SplitOneToKwXsSl(sTxt,fhKW,fhXS,fhSL);
    if Idx=0 then begin
      touuid:=CKuuid;
    end else begin
      touuid:=CKuuid+'-'+IntToStr(Idx);
    end;
    inc(vXH);
    if QMx.Locate('CKUUID',touuid,[])=False then begin
      QMx.Append;
    end;
    SampleData(QMx,'出库单号',Ckdh);
    SampleData(QMx,'序号',LeftWith0(vXH,4));
    SampleData(QMx,'CKUUID',touuid);
    SampleData(QMx,'日期',Date,True);
    GetCtdMxInfoByLZM(QMx);   //根据流转码获取产品信息
    SampleData(QMx,'产品名称',cdsYwCHD,'产品名称');
    SampleData(QMx,'产品规格',cdsYwCHD,'规格');
    SampleData(QMx,'数量',fhSL);           //,,,,
    SampleData(QMx,'结算数量',fhSL);
    SampleData(QMx,'箱数',fhXS);
    SampleData(QMx,'每箱数量',cdsYwCHD,'装箱数');
    SampleData(QMx,'库位',fhKW);
    SampleData(QMx,'包装重量',cdsYwCHD,'箱重');
    SampleData(QMx,'重量','箱数','箱重',3,'*');
    allSL:=allSL+fhSL;
    if QMx.State in [dsInsert,dsEdit] then QMx.Post;
  end;
  while True do begin    //删除其他的相同CKUUID前缀的历史记录
    touuid:=CKuuid+'-'+IntToStr(Idx);
    if QMx.Locate('CKUUID',touuid,[])=True then begin
      QMx.Delete;
    end else begin
      Break;
    end;
    inc(Idx);
  end;
end;

procedure TFrmYWchdKWPP.AutoMakeCPCKD(out Ckdh: string);   //自动生成成品出库单
var
  QCk,QMx:TADOQuery;
  DDH,CKuuid,FHInfo,PmDesp,sMC:string;
  OkCnt,vXH,allSL:Integer;
begin
  if Ckdh='' then begin
    Ckdh:=GetNextMaxNo('仓库_成品出库单','出库单号','C'+FormatDateTime('yymm',Date),4);
  end;
  MsgPnl.ShowPnlCenter(Format('正在生成成品出库单号:"%s",请稍候...',[Ckdh]));
  QCk:=CreateAdoQ(ltBatchOptimistic);
  QMx:=CreateAdoQ(ltBatchOptimistic);
  try
    QCk.SQL.Text:='SELECT * FROM 仓库_成品出库单 WHERE 出库单号='+addYH(Ckdh);
    QMx.SQL.Text:='SELECT * FROM 仓库_成品出库单明细 WHERE 出库单号='+addYH(Ckdh)+' ORDER BY 序号 ';
    QCk.Open;
    QMx.Open;
    if QCk.IsEmpty then begin           //,,,,订单号,,品名简述,,
      QCk.Append;
      SampleData(QCk,'出库单号',Ckdh);
      SampleData(QCk,'日期',Date,True);
      SampleData(QCk,'产品类型','成品');
      SampleData(QCk,'公司抬头','绿岸');
      SampleData(QCk,'仓库名称','车间产品库');
    end;
    SampleData(QCk,'出库日期',Date,True);
    SampleData(QCk,'部门名称',PBmmc);
    SampleData(QCk,'制单员名称',PUserName);

    OkCnt:=0;    //OK计数
    vXH:=0;      //行序号
    PmDesp:='';
    allSL:=0;
    EList.Clear;  //用于记忆订单号列表
    cdsYWCHD.First;
    while not cdsYWCHD.Eof do begin
      FHInfo:=GetSS(cdsYWCHD,'发货库位');
      if FHInfo='' then begin
        cdsYWCHD.Next;
        Continue;
      end;
      Inc(OKCnt);
      MsgPnl.ShowPnlCenter(Format('正在生成"%s",请稍候... (%d)',[FHInfo,OKCnt]));
      SampleData(cdsYWCHD,'出库单号',Ckdh);
      DDH:=GetSS(cdsYWCHD,'订单号');
      if (DDH>'') and (EList.IndexOf(DDH)=-1) then EList.Add(DDH);
      sMC:=GetSS(cdsYWCHD,'产品名称');
      if Pos(sMC,PmDesp)=0 then begin
        PmDesp:=PmDesp+sMC+';';
      end;
      CKuuid:=GetSS(cdsYWCHD,'CKUUID');
      if CKuuid='' then begin
        CKuuid:=GetUUID;
        SampleData(cdsYWCHD,'CKUUID',CKuuid);
      end;
      AddCkMxByFHInfo(QMx,Ckdh,CKuuid,FHInfo,vXH,allSL);  //根据发货信息生成出库明细,可能多行
      SampleData(cdsYWCHD,'已出库',True);
      cdsYWCHD.Next;
    end;
    SampleData(QCk,'订单号',ListToString(EList));
    SampleData(QCk,'品名简述',PmDesp);
    SampleData(QCk,'合计数量',allSL);
    SaveDataSet(QCk);         //保存
    
    SaveDataSet(QMx);         //保存
    SaveDataSet(cdsYWCHD);    //保存

    MsgPnl.ShowPnlCenter('恭喜:成品出库单已生成,单据号:'+Ckdh,2000);
  finally
    QCk.Free;
    QMx.Free;
  end;
end;

end.
