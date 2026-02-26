unit KmML_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxPC, AutoPnl, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, 
  cxDBData, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid,
  StdCtrls, Buttons, XLSSheetData5, XLSReadWriteII5, DB, ADODB, ComCtrls,
  XLSMergedCells5, cxTextEdit;

type
  TFrmKmMLMng = class(TFrmBase)
    PnlHead: TAutoPanel;
    cxTab1: TcxTabControl;
    PnlTool: TAutoPanel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    BtnSee: TBitBtn;
    BtnLoadExcel: TBitBtn;
    MsgPnl: TAutoPanel;
    PBar1: TProgressBar;
    View1DDH: TcxGridDBBandedColumn;
    OpenTimer1: TTimer;
    cdsMLTJ: TADOQuery;
    dsMLTJ: TDataSource;
    procedure BtnLoadExcelClick(Sender: TObject);
    procedure OpenTimer1Timer(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxTab1Change(Sender: TObject);
  private
    { Private declarations }
    CurFld:string;
    FDisChange:Boolean;
    procedure AutoWHKmMlDict;  //自动维护柬埔寨面料字典
    procedure InitCxTab1;      //初始化CxTab1
    procedure ClearOldGridBands;  //删除旧的
    procedure MakeOneBands(Qtj:TADOQuery);  //创建一个BAND
    procedure MakeGridBands(mlMC:string);   //根据面料创建表格的BAND标题
  public
    { Public declarations }
  end;

var
  FrmKmMLMng: TFrmKmMLMng;

implementation

{$R *.dfm}

uses Sv_Data, MyPublic, Values, Excel_Dlg;

function GetMergedCellText(Sheet: TXLSWorkSheet; ARow, ACol: Integer): WideString;   //读取合并单元格的文本
var
  i: Integer;
  MergedCell: TXLSMergedCell;
begin
  Result := '';
  
  if not Assigned(Sheet) then
    Exit;
    
  try
    // 检查合并单元格
    for i := 0 to Sheet.MergedCells.Count - 1 do
    begin
      MergedCell := Sheet.MergedCells[i];
      
      // 尝试不同的属性名组合
      if (ARow >= MergedCell.Row1) and (ARow <= MergedCell.Row2) and
         (ACol >= MergedCell.Col1) and (ACol <= MergedCell.Col2) then
      begin
        Result := Sheet.AsString[MergedCell.Col1,MergedCell.Row1];
        Exit;
      end;
    end;
    
    // 读取普通单元格
    Result := Sheet.AsString[ACol,ARow];
  except
    Result := '';
  end;
end;

function PrepareDataSet():TADOQuery;  //准备柬埔寨面料计划数据集
begin
  Result:=CreateAdoQ();
  Result.SQL.Add('SELECT * FROM 柬埔寨面料计划 ORDER BY 面料名称,颜色,订单号');
  try
    Result.Open;
  except on E: Exception do
    MessageError(E.Message);
  end;
end;

procedure GetDDHtoList(var DDHList:TStrings;Sht:TXLSWorksheet;Row:Integer;MsgPnl:TAutoPanel);     //读取新面料对应的订单号列表
var
  DDH:string;
  Col:Integer;
begin
  DDHList.Clear;
  for Col:=2 to Sht.LastCol do begin
    DDH:=GetMergedCellText(Sht,Row,Col);  //读取第Col列单元格数据
    MsgPnl.ShowPnlCenter('正在处理数据,请稍候......'+DDH);
    MsgPnl.ShowProgressBar(1);    //自动加1
    DDHList.Add(DDH);
  end;
end;

function GetColDDH(DDHList:TStrings;Col:Integer):string;   //返回该列对应的订单号
var
  DDH:string;
begin
  Result:='';
  Col:=Col-2;  //需要去除前2列
  if Col<0 then Exit;
  if Col>(DDHList.Count-1) then Exit;
  DDH:=DDHList.Strings[Col];
  Result:=DDH;
end;

function LoadKMMLFromSheet(Sht: TXLSWorksheet;BatchNo:string;MsgPnl:TAutoPanel):Boolean;   //从Sheet引入数据
var
  QKM:TADOQuery;
  Row,Col:Integer;
  DDHList:TStrings;
  LastML,MLmc,sTxt,sYS,DDH:string;
begin
  Result:=False;
  QKM:=PrepareDataSet();  //准备柬埔寨面料计划数据集
  DDHList:=TStringList.Create;
  try
    try
      MsgPnl.ShowPnlCenter('正在处理数据,请稍候......',0,taLeftJustify);
      MsgPnl.ShowProgressBar(0,Sht.LastRow*Sht.LastCol);
      LastML:='!@#$';
      for Row:=1 to Sht.LastRow do begin
        MLmc:=GetMergedCellText(Sht,Row,0);  //读取第1列单元格数据
        sTxt:=GetMergedCellText(Sht,Row,1); //读取第2列单元格数据
        if (MLmc='') and (sTxt='') then Break;
        if (MLmc>'') and (MLmc<>LastML) then begin   //如果是新的面料名称
          LastML:=MLmc;
          GetDDHtoList(DDHList,Sht,Row,MsgPnl);     //读取新面料对应的订单号列表
          Continue;
        end;
        sYS:=GetMergedCellText(Sht,Row,1); //读取第2列单元格数据 - 面料颜色
        if sYS='' then Continue;
        for Col:=2 to Sht.LastCol do begin
          sTxt:=GetMergedCellText(Sht,Row,Col); //读取第Col列单元格数据
          MsgPnl.ShowProgressBar(1);
          if (StrtoFloatDef(sTxt,0)=0) and (Col>2) then Continue;  //第1个颜色需强制写入
          MsgPnl.ShowPnlCenter('正在处理数据,请稍候......'+sTxt,0,taLeftJustify);
          DDH:=GetColDDH(DDHList,Col);   //返回该列对应的订单号
          if QKM.Locate('面料名称;颜色;订单号',VarArrayOf([LastML,sYS,DDH]),[loCaseInsensitive])=False Then begin
            QKM.Append;
            SampleData(QKM,'uuid',GetUUID);
            SampleData(QKM,'面料名称',LastML);
            SampleData(QKM,'颜色',sYS);
            SampleData(QKM,'订单号',DDH);
          end;
          SampleData(QKM,'计划数',StrtoFloatDef(sTxt,0));
          SampleData(QKM,'更新日期',Now,True);
          SampleData(QKM,'更新人',PUserName);
          SampleData(QKM,'导入批次号',BatchNo);
        end;
        if QKM.State in [dsInsert,dsEdit] then QKM.Post;
      end;
      if QKM.State in [dsInsert,dsEdit] then QKM.Post;
      SaveDataSet(QKM);  //保存数据
      Result:=True;
    except on E: Exception do
      ShowADOCError(QKM,E);
    end;
  finally
    DDHList.Free;
    if Assigned(QKM) Then QKM.Free;
  end;
end;

function LoadKMMLDataFromExcel(xlsFile:string;ShtIdx:Integer;BatchNo:string;MsgPnl:TAutoPanel):Boolean;  //从Excel中加载柬埔寨面料计划数据
var
  XLSR:TXLSReadWriteII5;
  Sht:TXLSWorksheet;
begin
  Result:=False;
  if ShtIdx=-1 then begin
    MessageError('请选择要导入的工作表!');
    Exit;
  end;
  XLSR:=TXLSReadWriteII5.Create(Application);
  MsgPnl.ShowPnlCenter();
  try
    try
      XLSR.Filename:=xlsFile;
      XLSR.Read;
      if ShtIdx>(XLSR.Count-1) then Exit;
      Sht:=XLSR[ShtIdx];
      Result:=LoadKMMLFromSheet(Sht,BatchNo,MsgPnl);   //从Sheet引入数据
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    MsgPnl.HidePnl();
    XLSR.Free;
  end;
end;

procedure TFrmKmMLMng.BtnLoadExcelClick(Sender: TObject);
var
  xlsFile,BatchNo,DefaLeft:string;
  ShtIdx:Integer;
begin
  inherited;
  if GetExcelFileSheet(xlsFile,ShtIdx)=False then Exit;
  DefaLeft:='KM'+FormatDatetime('yymm',Date);
  BatchNo:=GetNextMaxNo('柬埔寨面料计划导入日志','导入批次号',DefaLeft,4);
  LoadKMMLDataFromExcel(xlsFile,ShtIdx,BatchNo,MsgPnl);  //从Excel中加载柬埔寨面料计划数据
  AutoWHKmMlDict;     //自动维护柬埔寨面料字典
  MessageConfirmation(Format('文件:%s导入完成.',[ExtractFileName(xlsFile)]));
end;

procedure TFrmKmMLMng.AutoWHKmMlDict;     //自动维护柬埔寨面料字典
begin
  DSQL.Clear;
  DSQL.Add('INSERT INTO F_柬埔寨面料 (编码,面料名称,颜色) ');
  DSQL.Add('SELECT A.ID AS MLid, A.面料名称,A.颜色 ');
  DSQL.Add('FROM 柬埔寨面料颜色IDView A ');
  DSQL.Add('WHERE NOT 面料名称+''|''+颜色 IN (SELECT 面料名称+''|''+颜色 FROM F_柬埔寨面料) ');
  DSQL.Add('ORDER BY A.ID ');
  RunSQL(DSQL);
end;

procedure TFrmKmMLMng.InitCxTab1;  //初始化CxTab1
var
  Qry:TADOQuery;
  sML:string;
  LastML:string;
  goKdx:Integer;
begin
  FDisChange:=True;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT 面料名称,MIN(ID) as mlID FROM dbo.F_柬埔寨面料 ');
    Qry.SQL.Add('WHERE 面料名称>SPACE(0) ');
    Qry.SQL.Add('GROUP BY 面料名称 ');
    Qry.SQL.Add('ORDER BY mlID ');
    try
      LastML:='';
      if cxTab1.TabIndex<>-1 then begin
        LastML:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
      end;
      cxTab1.Tabs.Clear;
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        sML:=GetSS(Qry,'面料名称');
        cxTab1.Tabs.Add(sML);
        Qry.Next;
      end;
      Qry.Close;
      if LastML>'' then begin
        goKdx:=cxTab1.Tabs.IndexOf(LastML);
        if goKdx=-1 then cxTab1.TabIndex:=goKdx
        else cxTab1.TabIndex:=0;
      end else begin
        if cxTab1.Tabs.Count>0 then begin
          cxTab1.TabIndex:=0;
        end else begin
          cxTab1.TabIndex:=-1;
        end;
      end;
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    FDisChange:=False;
    Qry.Free;
  end;
end;

procedure TFrmKmMLMng.OpenTimer1Timer(Sender: TObject);
begin
  inherited;
  OpenTimer1.Enabled:=False;
  InitCxTab1;  //初始化CxTab1
  MakeGridBands('');
end;

procedure TFrmKmMLMng.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if CurFld='' then Exit;
  MessageConfirmation(CurFld);
end;

procedure TFrmKmMLMng.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  CurFld:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmKmMLMng.ClearOldGridBands;  //删除旧的
var
  Idx:Integer;
  sCap:string;
begin
  for Idx:=View1.Bands.Count-1 downto 0 do begin
    sCap:=View1.Bands[Idx].Caption;
    if MyPos(sCap,'品名,颜色,门幅,克重,计划合计数,初始数,累计入库数,累计出库数,库存数',',')=0 then begin
      View1.Bands[Idx].Free;
      Continue;
    end;
  end;
  for Idx:=View1.ColumnCount-1 downto 0 do begin
    sCap:=View1.Columns[Idx].DataBinding.FieldName;
    if SameText('订单号',sCap)=False then begin
      View1.Columns[Idx].Free;
    end;
  end;
end;

procedure TFrmKmMLMng.cxTab1Change(Sender: TObject);
var
  mlMC:string;
begin
  inherited;
  if FDisChange then Exit;
  if cxTab1.TabIndex=-1 then begin
    if cxTab1.Tabs.Count>0 then cxTab1.TabIndex:=0;
  end;
  if cxTab1.TabIndex=-1 then Exit;
  mlMC:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  MakeGridBands(mlMC);    //根据面料创建表格的BAND标题
end;

procedure TFrmKmMLMng.MakeOneBands(Qtj: TADOQuery);   //创建一个BAND
var
  vBM:Integer;
  mlMC,mlYS,mlMF,mlKz:string;       //名称,颜色,门幅,克重
  jhHJ,csS,ljRK,ljCK,kcS:Double;    //计划合计,初始数,累计入库,累计出库,库存数
  BD0,BD1,BD2,BD3,BD4,BD5,BD6,BD7,BD8:TcxGridBand;
  Clm1,Clm2,Clm3:TcxGridDBBandedColumn;
begin
  vBM:=GetII(Qtj,'编码');
  mlMC:=GetSS(Qtj,'面料名称');
  mlYS:=GetSS(Qtj,'颜色');
  mlMF:=GetSS(Qtj,'门幅');
  mlKz:=GetSS(Qtj,'克重');
  jhHJ:=GetFF(Qtj,'计划合计数');
  csS :=GetFF(Qtj,'初始数');
  ljRK:=GetFF(Qtj,'累计入库数');
  ljCK:=GetFF(Qtj,'累计出库数');
  kcS :=GetFF(Qtj,'库存数');
  BD0:=View1.Bands.Add;
  BD0.Tag:=vBM;
  BD0.Caption:=mlMC;
  BD0.Visible:=True;
  
  BD1:=View1.Bands.Add;
  BD1.Caption:=mlYS;
  BD1.Tag:=1;
  BD1.Position.BandIndex:=BD0.Index;
  BD1.Visible:=True;
  BD2:=View1.Bands.Add;
  BD2.Caption:=mlMF;
  BD2.Tag:=2;
  BD2.Position.BandIndex:=BD1.Index;
  BD2.Visible:=True;
  BD3:=View1.Bands.Add;
  BD3.Caption:=mlKz;
  BD3.Tag:=3;
  BD3.Position.BandIndex:=BD2.Index;
  BD3.Visible:=True;
  BD4:=View1.Bands.Add;
  BD4.Caption:=FloatToStr(jhHJ);
  BD4.Tag:=4;
  BD4.Position.BandIndex:=BD3.Index;
  BD4.Visible:=True;
  BD5:=View1.Bands.Add;
  BD5.Caption:=FloatToStr(csS);
  BD5.Tag:=5;
  BD5.Position.BandIndex:=BD4.Index;
  BD5.Visible:=True;
  BD6:=View1.Bands.Add;
  BD6.Caption:=FloatToStr(ljRK);
  BD6.Tag:=6;
  BD6.Position.BandIndex:=BD5.Index;
  BD6.Visible:=True;
  BD7:=View1.Bands.Add;
  BD7.Caption:=FloatToStr(ljCK);
  BD7.Tag:=7;
  BD7.Position.BandIndex:=BD6.Index;
  BD7.Visible:=True;
  BD8:=View1.Bands.Add;
  BD8.Caption:=FloatToStr(kcS);
  BD8.Tag:=8;
  BD8.Position.BandIndex:=BD7.Index;
  BD8.Visible:=True;

  Clm1:=View1.CreateColumnForFieldName(Format('FA_%d',[vBM]));
  Clm1.Caption:='计划';
  Clm1.Width:=50;
  Clm1.Position.BandIndex:=BD8.Index;

  Clm2:=View1.CreateColumnForFieldName(Format('FB_%d',[vBM]));
  Clm2.Caption:='实际出库';
  Clm2.Width:=70;
  Clm2.Position.BandIndex:=BD8.Index;

  Clm3:=View1.CreateColumnForFieldName(Format('FC_%d',[vBM]));
  Clm3.Caption:='未领数';
  Clm3.Width:=50;
  Clm3.Position.BandIndex:=BD8.Index;
  
end;

procedure TFrmKmMLMng.MakeGridBands(mlMC: string);    //根据面料创建表格的BAND标题
var
  Qtj:TADOQuery;
begin
  ClearOldGridBands;  //删除旧的

  if mlMC='' then begin
    if cxTab1.TabIndex=-1 then begin
      if cxTab1.Tabs.Count>0 then cxTab1.TabIndex:=0;
    end;
    if cxTab1.TabIndex=-1 then Exit;
    mlMC:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  end;
  if mlMC='' then Exit;
  Qtj:=CreateAdoQ();
  try
    Qtj.SQL.Text:=Format('DBO.柬埔寨维护面料统计数 ''%s''',[mlMc]);
    try
      Qtj.Open;
      Qtj.First;
      while not Qtj.Eof do begin
        MakeOneBands(Qtj);  //创建一个BAND
        Break;
        Qtj.Next;
      end;
      Qtj.Close;
    except on E: Exception do
      ShowADOCError(Qtj,E);
    end;
  finally
    Qtj.Free;
  end;

end;

end.
