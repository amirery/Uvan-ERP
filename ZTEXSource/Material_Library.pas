unit Material_Library;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, ImgList, cxGraphics, cxControls, cxPC,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  StdCtrls, Buttons, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, ADODB, cxClasses, cxGridLevel, cxGrid,
  cxMaskEdit, cxDropDownEdit, cxDBEdit, cxContainer, cxTextEdit, Menus, Math,
  ComCtrls;
  
type
  TFrmMaterialLibrary = class(TFrmBase)
    PnlTool: TAutoPanel;
    cxTab1: TcxTabControl;
    cxImageList1: TcxImageList;
    PnlMain: TAutoPanel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    Lv2: TcxGridLevel;
    cdsML: TADOQuery;
    dsML: TDataSource;
    cdsFL: TADOQuery;
    dsFL: TDataSource;
    ViewML: TcxGridDBBandedTableView;
    ViewFL: TcxGridDBBandedTableView;
    ViewMLBM: TcxGridDBBandedColumn;
    ViewMLMC: TcxGridDBBandedColumn;
    ViewMLDH: TcxGridDBBandedColumn;
    ViewMLDW: TcxGridDBBandedColumn;
    ViewMLMMC: TcxGridDBBandedColumn;
    ViewMLKZ: TcxGridDBBandedColumn;
    ViewMLMF: TcxGridDBBandedColumn;
    ViewMLGX: TcxGridDBBandedColumn;
    ViewMLYS: TcxGridDBBandedColumn;
    ViewMLHX: TcxGridDBBandedColumn;
    ViewMLCL: TcxGridDBBandedColumn;
    ViewMLID: TcxGridDBBandedColumn;
    ViewFLBM: TcxGridDBBandedColumn;
    ViewFLMC: TcxGridDBBandedColumn;
    ViewFLDH: TcxGridDBBandedColumn;
    ViewFLDW: TcxGridDBBandedColumn;
    ViewFLDL: TcxGridDBBandedColumn;
    ViewFLID: TcxGridDBBandedColumn;
    OpenTimer: TTimer;
    AddBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExtBtn: TBitBtn;
    EdtBtn: TBitBtn;
    ViewMLZT: TcxGridDBBandedColumn;
    OKBtn: TBitBtn;
    PopupMenu1: TPopupMenu;
    mnuCopyAdd: TMenuItem;
    N3: TMenuItem;
    MnuDelSel: TMenuItem;
    N1: TMenuItem;
    MnuRemake: TMenuItem;
    MsgPnl: TAutoPanel;
    PBar1: TProgressBar;
    N2: TMenuItem;
    mnureNew: TMenuItem;
    N4: TMenuItem;
    MnureAll: TMenuItem;
    ViewFLGG: TcxGridDBBandedColumn;
    ViewFLCC: TcxGridDBBandedColumn;
    ViewFLYS: TcxGridDBBandedColumn;
    ViewFLCZ: TcxGridDBBandedColumn;
    ViewFLGYS: TcxGridDBBandedColumn;
    ViewFLBZ: TcxGridDBBandedColumn;
    ViewFLURQ: TcxGridDBBandedColumn;
    N5: TMenuItem;
    MnuExcel1: TMenuItem;
    Dlg1: TOpenDialog;
    ViewMLXJR: TcxGridDBBandedColumn;
    ViewMLXJRQ: TcxGridDBBandedColumn;
    ViewFLXJR: TcxGridDBBandedColumn;
    ViewFLXJRQ: TcxGridDBBandedColumn;
    N6: TMenuItem;
    MnuF51: TMenuItem;
    procedure cxTab1Change(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure ViewMLColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure ViewMLColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure ViewFLColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure ViewFLColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cdsMLAfterOpen(DataSet: TDataSet);
    procedure cdsFLAfterOpen(DataSet: TDataSet);
    procedure AddBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure ViewMLCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure DelBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure ViewMLDblClick(Sender: TObject);
    procedure ViewFLDblClick(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MnuDelSelClick(Sender: TObject);
    procedure mnuCopyAddClick(Sender: TObject);
    procedure MnuRemakeClick(Sender: TObject);
    procedure mnureNewClick(Sender: TObject);
    procedure MnuExcel1Click(Sender: TObject);
    procedure MnureAllClick(Sender: TObject);
    procedure MnuF51Click(Sender: TObject);
  private
    { Private declarations }
    FCurLB:string;
    FisSelMode:Boolean;  //是否是选择模式
    procedure SetCurLB(Value:string);
    procedure SetisSelMode(Value:Boolean);
    procedure OpenMLData(reOpen:Boolean=False);   //打开面料物料数据
    procedure OpenFLData(reOpen:Boolean=False);   //打开辅料物料数据
  public
    { Public declarations }
    WrtSet:TDataSet;
    SelIDS:string;   //已选择的ID列表,各ID之间用,分隔,没有()
    property CurLB:string read FCurLB write SetCurLB;
    property isSelMode:Boolean read FisSelMode write SetisSelMode;
  end;

var
  FrmMaterialLibrary: TFrmMaterialLibrary;

function SelectMaterial(vWrtSet:TDataSet=nil):string;   //选择物料

function GetDDHMTCount(DDH:string;mtLX:string=''):Integer;   //获取订单号的物料类型(面料/辅料)对应的物料信息统计数
procedure ImportMaterial(wSet:TDataSet;DDH:string;mtLX:string='';msgPnl:TAutoPanel=nil);   //引入物料

implementation

uses
  Sv_Data, MyPublic, Values, Material_ML_Edt, Material_Code, LoadMtFromExcel;

{$R *.dfm}

function SelectMaterial(vWrtSet:TDataSet=nil):string;
begin
  FrmMaterialLibrary:=TFrmMaterialLibrary.Create(Application.MainForm);
  FrmMaterialLibrary.WrtSet:=vWrtSet;
  FrmMaterialLibrary.isSelMode:=True;
  if FrmMaterialLibrary.ShowModal=MrOK then begin
    Result:=FrmMaterialLibrary.SelIDS;
  end else begin
    Result:='';
  end;
  FrmMaterialLibrary.Free;
end;

function GetDDHMTCount(DDH:string;mtLX:string=''):Integer;   //获取订单号的物料类型(面料/辅料)对应的物料信息统计数
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ(ltBatchOptimistic);
  try
    Qry.SQL.Add('SELECT COUNT(DISTINCT MTuuid) AS RecCnt FROM BOM清单 ');
    Qry.SQL.Add('WHERE SKU IN ');
    Qry.SQL.Add('   (SELECT 产品编号 FROM 生产传递单明细OkView ');
    Qry.SQL.Add('     WHERE 产品编号>SPACE(0) ');
    Qry.SQL.Add('       AND 订单号=''#DDH#'') ');
    if mtLX>'' then begin
      Qry.SQL.Add('  AND 物料类别='+addYH(mtLX));
    end;
    Qry.SQL.Text:=StringReplace(Qry.SQL.Text,'#DDH#',DDH,[rfReplaceAll]);
    Qry.Open;
    Result:=Qry.Fields[0].AsInteger;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function CalcZYLByMcGgSL(sMC,sGG:string;zYL:Double):Double;  //根据名称,规格,加上损耗后重新计算总用量
var
  vSH,nZYL:Double;
begin  //拉链的损耗：数量500以内7%，500-2000按5%，2000以上3% ;条码标、吊卡,水洗标放3个点的损耗，有些数量少 损耗不足3个的按3个算
  nZYL:=zYL;
  if Pos('拉链',sMC)>0 then begin
    if zYL<=500 then vSH:=7
    else if (zYL=500) and (zYL<=2000) then vSH:=5
    else vSH:=3;
    nZYL:=Round(zYL*(100+vSH)/100);
  end else
  if (Pos('条码标',sMC)>0) OR (Pos('吊卡',sMC)>0) OR (Pos('水洗标',sMC)>0)then begin    //=ROUNDUP(IF(E327*0.03<3,E327+3,E327*1.03),0)
    if Floor(zYL*0.03)<3 then begin
      nZYL:=zYL+3;
    end else begin
      vSH:=3;
      nZYL:=Round(zYL*(100+vSH)/100);
    end;
  end;
  Result:=nZYL;
end;

procedure ImportMaterial(wSet:TDataSet;DDH:string;mtLX:string='';msgPnl:TAutoPanel=nil);   //引入物料
var
  Qry:TADOQuery;
  sMC,sGG:string;
  Cnt:Integer;
  zYL:Double; //总用量
begin
  if Assigned(msgPnl) then msgPnl.ShowPnlCenter('正在导入物料编码库数据,请稍候...');
  Qry:=CreateAdoQ(ltBatchOptimistic);
  try
    Qry.SQL.Text:=Format('DBO.PMC订单号BOM汇总表 ''%s'',''%s''',[DDH,mtLX]);
    Qry.Open;
    Qry.First;  Cnt:=0;
    while not Qry.Eof do begin
      sMC:=GetSS(Qry,'物料名称');
      sGG:=GetSS(Qry,'产品规格');
      if Assigned(msgPnl) then begin
        msgPnl.ShowPnlCenter(Format('正在导入物料"%s"数据,请稍候...',[sMC]));
      end;
      Inc(Cnt);
      if (Cnt=1) then begin    //如果是第1行
        if wSet.RecordCount=0 then begin
          wSet.Append;
        end else begin
          if (GetSS(wSet,'产品名称')>'') then Begin
            wSet.Append;
          End  else begin
            //使用当前空白行
          end;
        end;
      end else begin
        wSet.Append;
      end;

      CopyRecord(Qry,wSet,'ID,序号');
      SampleData(wSet,'MTuuid',Qry,'MTuuid');
      SampleData(wSet,'工序',Qry,'工序');
      SampleData(wSet,'产品编号',Qry,'物料编码');
      SampleData(wSet,'产品类别',Qry,'物料类别');
      if mtLX='面料' then begin
        SampleData(wSet,'产品名称',Qry,'物料名称');         // 面料名称
      end else begin
        SampleData(wSet,'产品名称',Qry,'物料名称');
      end;
      SampleData(wSet,'数量单位',Qry,'物料单位');
      SampleData(wSet,'门幅',Qry,'门幅');
      SampleData(wSet,'颜色',Qry,'颜色');
      SampleData(wSet,'花型编号',Qry,'花型编号');
      SampleData(wSet,'克重',Qry,'克重');
      SampleData(wSet,'处理',Qry,'处理');
      SampleData(wSet,'单耗',Qry,'单耗');

      zYL:=GetFF(Qry,'总用量'); //总用量

      zYL:=CalcZYLByMcGgSL(sMC,sGG,zYL);  //根据名称,规格,加上损耗后重新计算总用量

      SampleData(wSet,'计划用量',zYL,0);   //面料计算用量
      SampleData(wSet,'下单总数量',zYL,0); //辅料计算用量

      SampleData(wSet,'备注',Qry,'BOM备注');
      SampleData(wSet,'供应商',Qry,'供应商');
      wSet.Post;
      Qry.Next;
    end;
    Qry.Close;
    if Assigned(msgPnl) then msgPnl.ShowPnlCenter(Format('OK,BOM表数据导入成功,共 %d 个物料.',[Cnt]),1000);
  finally
    Qry.Free;
    if Assigned(msgPnl) then msgPnl.HidePnl();
  end;
end;


{ TFrmMaterialLibrary }

procedure TFrmMaterialLibrary.AddBtnClick(Sender: TObject);
begin
  inherited;
  if CurLB='面料' then begin
    OpenMTEdit('',CurLB,cdsML);
  end else begin
    OpenMTEdit('',CurLB,cdsFL);
  end;
end;

procedure TFrmMaterialLibrary.cdsFLAfterOpen(DataSet: TDataSet);
begin
  inherited;
    with ViewFL do begin
    if (OptionsView.Footer=True) and (ColumnCount>0) and (DataController.Summary.FooterSummaryItems.Count<=1) then begin
      CreateDefaultFooter();
    end;
  end;
end;

procedure TFrmMaterialLibrary.cdsMLAfterOpen(DataSet: TDataSet);
begin
  inherited;
  with ViewML do begin
    if (OptionsView.Footer=True) and (ColumnCount>0) and (DataController.Summary.FooterSummaryItems.Count<=1) then begin
      CreateDefaultFooter();
    end;
  end;
end;

procedure TFrmMaterialLibrary.cxTab1Change(Sender: TObject);
begin
  inherited;
  if cxTab1.TabIndex=-1 then Exit;
  CurLB:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  case cxTab1.TabIndex of
    0: begin
         cxGrid1.ActiveLevel:=Lv1;
         OpenMLData;   //打开面料物料数据
       end;
    1: Begin
         cxGrid1.ActiveLevel:=Lv2;
         OpenFLData;   //打开辅料物料数据
       End;
  end;
end;

procedure TFrmMaterialLibrary.DelBtnClick(Sender: TObject);
var
  Kdx,Zdx,Idx,BomCnt:Integer;
  sZT,sID,AllID:string;
  Dset:TDataSet;
  View:TcxGridDBBandedTableView;
begin
  inherited;
  if CurLB='面料' then begin
    DSet:=cdsML;
    View:=ViewML;
  end else begin
    DSet:=cdsFL;
    View:=ViewFL;
  end;
  if Dset.Active=False then Exit;
  if Dset.RecordCount=0 then Exit;
  DList.Clear;
  if View.Controller.SelectedRowCount<=1 then begin
    sZT:=GetSS(Dset,'签审状态');
    if sZT='已通过' then begin
      MessageError('签审状态为"'+sZT+'",禁止删除');
      Exit;
    end;
    DList.Add(GetSS(Dset,'ID'));
  end else begin
    Kdx:=View.GetItemIndex('ID');
    if Kdx=-1 then begin
      MessageError('表格中未发现"ID"列,无法多行删除!');
      Exit;
    end;
    Zdx:=View.GetItemIndex('签审状态');
    for Idx:=0 to View.Controller.SelectedRowCount-1 do begin
      if Zdx<>-1 then begin
        sZT:=VarToStr(View.Controller.SelectedRows[Idx].Values[Zdx]);
        if sZT='已通过' then begin
          DList.Clear;
          MessageError('签审状态为"'+sZT+'",禁止删除');
          Exit;
        end;
      end;
      sID:=VarToStr(View.Controller.SelectedRows[Idx].Values[Kdx]);
      if sID='' then Continue;
      DList.Add(sID);
    end;
  end;
  if DList.Count=0 then Exit;
  if MessageYesCancel(Format('确认要删除选择的 %d 个物料吗?,警告,删除后无法恢复!',[DList.Count]))<>mrYes then Exit;


  AllID:=ListToString(DList,',');
  BomCnt:=GetRecCount('BOM清单','MTuuid','MTuuid IN (SELECT MTuuid FROM 物料编码库 WHERE ID IN ('+AllID+'))');
  if BomCnt>0 then begin
    if MessageYesCancel(Format('要删除选择的%d个物料吗,已经加入了BOM表,需要继续删除吗?',[DList.Count]))<>mrYes then Exit;
  end;
  DSQL.Clear;
  DSQL.Text:=Format('DELETE FROM 物料编码库 WHERE ID IN (%s)',[AllID]);
  try
    RunSQL(DSQL);
    if View.Controller.SelectedRowCount<=1 then begin
      Dset.Delete;
    end else begin
      View.Controller.DeleteSelection;
    end;
    DSQL.Clear;
    DSQL.Text:='DELETE FROM BOM清单 WHERE NOT MTuuid IN (SELECT MTuuid FROM 物料编码库) ';
    RunSQL(DSQL);
  except on E: Exception do
    CopyTo(DSQL.Text+#13+E.Message,False,True);
  end;
end;

procedure TFrmMaterialLibrary.EdtBtnClick(Sender: TObject);
var
  MTuuid:string;
begin
  inherited;
  if cxTab1.TabIndex=0 then begin
    MTuuid:=GetSS(cdsML,'MTuuid');
    OpenMTEdit(MTuuid,CurLB,cdsML);
  end else begin
    MTuuid:=GetSS(cdsFL,'MTuuid');
    OpenMTEdit(MTuuid,CurLB,cdsFL);
  end;
end;

procedure TFrmMaterialLibrary.ExtBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmMaterialLibrary.mnuCopyAddClick(Sender: TObject);
var
  View:TcxGridDBBandedTableView;
  sMsg,sID,IDs,sBM:string;
  Idx,KdxID:Integer;
  QryCP,QryTO:TADOQuery;
  DSet:TDataSet;
begin
  View:=cxGrid1.ActiveView as TcxGridDBBandedTableView;
  if View.Controller.SelectedRowCount=0 then Exit;
  sMsg:=Format('确认要复制并新建选择的 %d 行记录吗?',[View.Controller.SelectedRowCount]);
  if MessageYesCancel(sMsg)<>mrYes then Exit;
  KdxID:=View.GetItemIndex('ID');
  if KdxID=-1 then begin
    MessageError('表格中未发现 ID 列,请联系管理员.');
    Exit;
  end;
  IDs:='';
  for Idx:=0 to View.Controller.SelectedRowCount-1 do begin
    sID:=IntToStr(toI(View.Controller.SelectedRows[Idx].Values[KdxID]));
    if IDs>'' then IDs:=IDs+',';
    IDs:=IDs+sID;
  end;
  if IDs='' then Exit;
  IDs:='('+IDs+')';
  QryCP:=CreateAdoQ();
  QryTO:=CreateAdoQ();
  try
    QryCP.SQL.Add('SELECT * FROM 物料编码库 WHERE ID IN '+IDs );
    QryCP.SQL.Add('ORDER BY ID ');
    QryTO.SQL.Text:='SELECT * FROM 物料编码库 WHERE ID=0 ';
    QryCP.Open;
    QryTO.Open;
    QryCP.First;
    while not QryCP.Eof do begin
      QryTO.Append;
      sBM:=GetSS(QryCP,'物料编码')+'-1';
      CopyRecord(QryCP,QryTO,'MTuuid,物料编码,ID');
      SampleData(QryTO,'MTuuid',GetUUID);
      SampleData(QryTO,'物料编码',sBM);
      QryCP.Next;
    end;
    if QryTO.State in [dsInsert,dsEdit] then QryTO.Post;
    SaveDataSet(QryTO);
    DSet:=View.DataController.DataSet;
    QryTO.First;
    while not QryTO.Eof do begin
      DSet.Append;
      CopyRecord(QryTO,DSet,'ID');
      QryTO.Next;
    end;
  finally
    QryCP.Free;
    QryTO.Free;
  end;
end;

procedure TFrmMaterialLibrary.MnuDelSelClick(Sender: TObject);
begin
  inherited;
  DelBtn.Click;
end;

procedure TFrmMaterialLibrary.MnuExcel1Click(Sender: TObject);
var
  sLx,sFile:string;
begin
  inherited;
  if Dlg1.Execute=False then Exit;
  sFile:=Dlg1.FileName;
  sLx:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  LoadMaterialFromExcel(sFile,sLx,MsgPnl);   //从Excel中导入物料编码数据和BOM表数据
  cdsML.Close;
  cdsFL.Close;
  cxTab1.OnChange(cxTab1);
end;

procedure TFrmMaterialLibrary.MnuF51Click(Sender: TObject);
begin
  inherited;
  if cxTab1.TabIndex=0 then begin
    OpenMLData(True);
  end else begin
    OpenFLData(True);
  end;
end;

procedure TFrmMaterialLibrary.MnureAllClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要重新生成所有的MD5码吗?')<>mrYes then Exit;
  if cdsML.Active=False then cdsML.Open;
  if cdsFL.Active=False then cdsFL.Open;
  cdsML.First;
  while not cdsML.Eof do begin
    GetWLMD5Code(cdsML,'面料');
    if cdsML.State in [dsInsert,dsEdit] then cdsML.Post;
    cdsML.Next;
  end;
  cdsFL.First;
  while not cdsFL.Eof do begin
    GetWLMD5Code(cdsFL,'辅料');
    if cdsFL.State in [dsInsert,dsEdit] then cdsFL.Post;
    cdsFL.Next;
  end;
  SaveDataSet(cdsML);
  SaveDataSet(cdsFL);
  MsgPnl.ShowPnlCenter('恭喜,重新生成所有的MD5码已经完成。',5000);
end;

procedure TFrmMaterialLibrary.MnuRemakeClick(Sender: TObject);
var
  Qwl,Qdel:TADOQuery;
  Wllb,sBM,sMD5,sID,SKU,MTuuid,sCond:string;
  Cnt,allCnt:Integer;
begin
  //第一步:生产每行的MD5码
  //第二步:关联更新BOM清单中的MD5码
  //第三步:物料编码库中MD5码去重,并生成物料编码
  //第四步:根据MD5码更新BOM表中的MTuuid和物料编码
  
  if MessageYesCancel('确认要重新生成物料编码并去重吗?')<>mrYes then Exit;
  MsgPnl.ShowPnlCenter('正在重新生成物料编码...');
  Qwl:=CreateAdoQ(ltOptimistic);
  Qdel:=CreateAdoQ(ltOptimistic);
  try
    Qwl.SQL.Add('SELECT MTuuid,MD5,物料编码,物料名称,物料类别,单耗,物料单位,面料名称,克重,门幅,工序,颜色,花型编号,处理,');
    Qwl.SQL.Add('   辅料大类,产品规格,外型尺寸,材质,备注,ID ');
    Qwl.SQL.Add('FROM 物料编码库 ');
    Qwl.SQL.Add('ORDER BY MD5,物料类别,物料编码,ID ');
    Qwl.Open;
    Qwl.First;
    MsgPnl.ShowProgressBar(PBar1,0,Qwl.RecordCount);
    Cnt:=0;
    allCnt:=Qwl.RecordCount;
    while not Qwl.Eof do begin
      Inc(Cnt);
      MsgPnl.ShowPnlCenter(Format('第一步:正在重新生成 MD5 码...(%d/%d)',[Cnt,allCnt]));
      MsgPnl.ShowProgressBar(Cnt);
      Wllb:=GetSS(Qwl,'物料类别');
      GetWLMD5Code(Qwl,Wllb);   //根据面料类型(物料类别)生产该物料的MD5码
      SampleData(Qwl,'物料编码','');   //先清空物料编码
      if Qwl.State in [dsInsert,dsEdit] then Qwl.Post;
      Qwl.Next;
    end;
    MsgPnl.ShowPnlCenter('第二步:关联更新BOM清单中的MD5码,请稍候......');
    DSQL.Clear;
    DSQL.Add('UPDATE BOM清单 ');
    DSQL.Add('  SET MD5=B.MD5 ');
    DSQL.Add('FROM BOM清单 A,物料编码库 B ');
    DSQL.Add('WHERE A.MTuuid=B.MTuuid ');
    RunSQL(DSQL);    //第二步:关联更新BOM清单中的MD5码

    MsgPnl.ShowPnlCenter('正在重新打开数据,以便去重');
    Qdel.Close;
    Qdel.SQL.Clear;
    Qdel.SQL.Add('SELECT MD5,MIN(ID) AS MinID FROM 物料编码库 ');
    Qdel.SQL.Add('GROUP BY MD5 ');
    Qdel.SQL.Add('ORDER BY MD5 ');
    Qdel.Open;
    Cnt:=0;
    allCnt:=Qdel.RecordCount;
    MsgPnl.ShowProgressBar(PBar1,0,Qdel.RecordCount);
    Qdel.First;
    while not Qdel.Eof do begin
      inc(Cnt);
      MsgPnl.ShowPnlCenter(Format('第三步:正在去重 MD5 码...(%d/%d)',[Cnt,allCnt]));
      MsgPnl.ShowProgressBar(Cnt,allCnt);
      sMD5:=GetSS(Qdel,'MD5');
      sID:=GetSS(Qdel,'MinID');
      DSQL.Clear;
      DSQL.Add(Format('DELETE FROM 物料编码库 WHERE MD5=''%s'' AND ID<>%s ',[sMD5,sID]));
      RunSQL(DSQL);
      Qdel.Next;
    end;
    Qdel.Close;

    Qwl.Close;
    Qwl.Open;
    Cnt:=0;
    allCnt:=Qwl.RecordCount;
    while not Qwl.Eof do begin
      Inc(Cnt);
      MsgPnl.ShowPnlCenter(Format('第四步:正在生成物料编码...(%d/%d)',[Cnt,allCnt]));
      MsgPnl.ShowProgressBar(Cnt,allCnt);
      Wllb:=GetSS(Qwl,'物料类别');
      if Wllb='面料' then begin
        sBM:=MakeWlBMforML(Qwl);  //生成面料编码
      end else begin
        sBM:=MakeWlBMforFL(Qwl);  //生成辅料编码
      end;
      SampleData(Qwl,'物料编码',sBM);
      if Qwl.State in [dsInsert,dsEdit] then Qwl.Post;
      Qwl.Next;
    end;
    Qwl.Close;

    MsgPnl.ShowPnlCenter('第五步,根据MD5码更新BOM表中的MTuuid和物料编码');
    DSQL.Clear;
    DSQL.Add('UPDATE BOM清单 ');
    DSQL.Add('  SET MTuuid=B.MTuuid, ');
    DSQL.Add('      物料编码=B.物料编码 ');
    DSQL.Add('FROM BOM清单 A,物料编码库 B ');
    DSQL.Add('WHERE A.MD5=B.MD5 ');
    RunSQL(DSQL);    //第五步,根据MD5码更新BOM表中的MTuuid和物料编码

    MsgPnl.ShowPnlCenter('第六步,根据SKU+MTuuid去重');

    Qwl.SQL.Clear;
    Qwl.SQL.Add('SELECT SKU,MTuuid,COUNT(1) AS MTCnt FROM BOM清单 ');
    Qwl.SQL.Add('GROUP BY SKU,MTuuid ');
    Qwl.SQL.Add('HAVING COUNT(1)>1 ');
    Qwl.Open;
    Qwl.First;
    while not Qwl.Eof do begin
      SKU:=GetSS(Qwl,'SKU');
      MTuuid:=GetSS(Qwl,'MTuuid');
      sCond:=Format('SKU=''%s'' AND MTuuid=''%s''',[SKU,MTuuid]);
      sID:=GetFldValue('BOM清单','ID',sCond);
      DSQL.Clear;
      DSQL.Add('DELETE FROM BOM清单 ');
      DSQL.Add('WHERE ID<>'+sID);
      DSQL.Add(' AND '+sCond);
      RunSQL(DSQL);
      Qwl.Next;
    end;
    Qwl.Close;
    case cxTab1.TabIndex of
      0:OpenMLData(True); //打开面料物料数据
      1:OpenFLData(True);
    end;

  finally
    MsgPnl.HidePnl();
    Qwl.Free;
  end;
end;

procedure TFrmMaterialLibrary.mnureNewClick(Sender: TObject);
var
  Qwl:TADOQuery;
  Wllb,sBM:string;
  Cnt,allCnt:Integer;
begin
  //第一步:生产每行的MD5码

  if MessageYesCancel('确认要重新生成空白的物料编码吗?')<>mrYes then Exit;
  MsgPnl.ShowPnlCenter('正在重新生成物料编码...');
  Qwl:=CreateAdoQ(ltOptimistic);
  try
    Qwl.SQL.Add('SELECT MTuuid,MD5,物料编码,物料名称,物料类别,单耗,物料单位,面料名称,克重,门幅,工序,颜色,花型编号,处理,');
    Qwl.SQL.Add('   辅料大类,产品规格,外型尺寸,材质,备注,ID ');
    Qwl.SQL.Add('FROM 物料编码库 ');
    Qwl.SQL.Add('WHERE ISNULL(物料编码,SPACE(0))=SPACE(0) ');
    Qwl.SQL.Add('ORDER BY MD5,物料类别,物料编码,ID ');
    Qwl.Open;
    Qwl.First;
    MsgPnl.ShowProgressBar(PBar1,0,Qwl.RecordCount);
    Cnt:=0;
    allCnt:=Qwl.RecordCount;
    while not Qwl.Eof do begin
      Inc(Cnt);
      MsgPnl.ShowPnlCenter(Format('第一步:正在重新生成 MD5 码...(%d/%d)',[Cnt,allCnt]));
      MsgPnl.ShowProgressBar(Cnt);
      Wllb:=GetSS(Qwl,'物料类别');
      GetWLMD5Code(Qwl,Wllb);   //根据面料类型(物料类别)生产该物料的MD5码
      SampleData(Qwl,'物料编码','');   //先清空物料编码
      if Qwl.State in [dsInsert,dsEdit] then Qwl.Post;
      Qwl.Next;
    end;
    MsgPnl.ShowPnlCenter('第二步:关联更新BOM清单中的MD5码,请稍候......');
    DSQL.Clear;
    DSQL.Add('UPDATE BOM清单 ');
    DSQL.Add('  SET MD5=B.MD5 ');
    DSQL.Add('FROM BOM清单 A,物料编码库 B ');
    DSQL.Add('WHERE A.MTuuid=B.MTuuid ');
    DSQL.Add('  AND ISNULL(B.物料编码,SPACE(0))=SPACE(0) ');

    RunSQL(DSQL);    //第二步:关联更新BOM清单中的MD5码

    Qwl.Close;
    Qwl.Open;
    Cnt:=0;
    allCnt:=Qwl.RecordCount;
    while not Qwl.Eof do begin
      Inc(Cnt);
      MsgPnl.ShowPnlCenter(Format('第四步:正在生成物料编码...(%d/%d)',[Cnt,allCnt]));
      MsgPnl.ShowProgressBar(Cnt,allCnt);
      Wllb:=GetSS(Qwl,'物料类别');
      if Wllb='面料' then begin
        sBM:=MakeWlBMforML(Qwl);  //生成面料编码
      end else begin
        sBM:=MakeWlBMforFL(Qwl);  //生成辅料编码
      end;
      SampleData(Qwl,'物料编码',sBM);
      if Qwl.State in [dsInsert,dsEdit] then Qwl.Post;
      Qwl.Next;
    end;
    Qwl.Close;

    MsgPnl.ShowPnlCenter('第五步,根据MD5码更新BOM表中的MTuuid和物料编码');
    DSQL.Clear;
    DSQL.Add('UPDATE BOM清单 ');
    DSQL.Add('  SET MTuuid=B.MTuuid, ');
    DSQL.Add('      物料编码=B.物料编码 ');
    DSQL.Add('FROM BOM清单 A,物料编码库 B ');
    DSQL.Add('WHERE A.MD5=B.MD5 ');
    DSQL.Add('WHERE ISNULL(A.物料编码,SPACE(0))=SPACE(0) ');
    RunSQL(DSQL);    //第五步,根据MD5码更新BOM表中的MTuuid和物料编码

    case cxTab1.TabIndex of
      0:OpenMLData(True); //打开面料物料数据
      1:OpenFLData(True);
    end;

  finally
    MsgPnl.HidePnl();
    Qwl.Free;
  end;
end;


procedure TFrmMaterialLibrary.SetCurLB(Value: string);
var
  Kdx:Integer;
begin
  if Value='' then Value:='面料';
  if FCurLB<>Value then FCurLB:=Value;
  Caption:=Format('物料编码库  (当前类别:%s)',[FCurLB]);
  Kdx:=cxTab1.Tabs.IndexOf(FCurLB);
  if Kdx=-1 then begin
    Kdx:=0;
    CurLB:=cxTab1.Tabs[Kdx].Caption;
  end;
  cxTab1.TabIndex:=Kdx;
end;

procedure TFrmMaterialLibrary.SetisSelMode(Value: Boolean);
begin
  if FisSelMode<>Value then FisSelMode:=Value;
  AddBtn.Visible:=not FisSelMode;
  EdtBtn.Visible:=not FisSelMode;
  DelBtn.Visible:=not FisSelMode;
  OKBtn.Visible:=FisSelMode;
end;

procedure TFrmMaterialLibrary.ViewFLColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  ViewFL.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmMaterialLibrary.ViewFLColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  ViewFL.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmMaterialLibrary.ViewFLDblClick(Sender: TObject);
begin
  if isSelMode=False then begin //编辑模式
    EdtBtn.Click;
  end else begin    //选择模式
    OKBtn.Click;
  end;
end;

procedure TFrmMaterialLibrary.ViewMLColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  ViewML.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmMaterialLibrary.ViewMLColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  ViewML.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmMaterialLibrary.ViewMLCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx:Integer;
begin
  inherited;
  if AViewInfo.Item.DataBinding.FilterFieldName='签审状态' then begin
    Kdx:=AViewInfo.Item.Index;
    if VarToStr(AViewInfo.GridRecord.Values[Kdx])='已通过' then begin
      ACanvas.Brush.Color:=clLime;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmMaterialLibrary.ViewMLDblClick(Sender: TObject);
begin
  if isSelMode=False then begin //编辑模式
    EdtBtn.Click;
  end else begin    //选择模式
    OKBtn.Click;
  end;
end;

procedure TFrmMaterialLibrary.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled:=False;
  ViewML.LoadViewFromDB(SvData.ADOC,PuserName);
  ViewFL.LoadViewFromDB(SvData.ADOC,PuserName);
  CurLB:='面料';
  OpenMLData(); //打开面料物料数据
end;

procedure TFrmMaterialLibrary.PopupMenu1Popup(Sender: TObject);
var
  View:TcxGridDBBandedTableView;
begin
  inherited;
  View:=cxGrid1.ActiveView as TcxGridDBBandedTableView;
  mnuCopyAdd.Enabled:=View.Controller.SelectedRowCount>0;
  MnuDelSel.Enabled:=mnuCopyAdd.Enabled;
end;

procedure TFrmMaterialLibrary.OpenMLData(reOpen: Boolean);    //打开面料物料数据
var
  MTuuid:string;
begin
  ViewML.BeginUpdate;
  try
    MTuuid:=GetSS(cdsML,'MTuuid');
    if reOpen then cdsML.Close;
    try
      if cdsML.Active=False Then cdsML.Open;
      if (MTuuid>'') then begin
        if cdsML.Locate('MTuuid',MTuuid,[])=False then begin
          cdsML.First;
        end;
      end;
    except on E: Exception do
      CopyTo(cdsML.SQL.Text+#13+'--'+E.Message);
    end;
  finally
    ViewML.EndUpdate;
  end;
end;

procedure TFrmMaterialLibrary.OKBtnClick(Sender: TObject);
var
  Idx,Kdx:Integer;
  sID:string;
  OSet:TDataSet;
  View:TcxGridDBBandedTableView;
  Mark:TBookmark;
begin
  if cxTab1.TabIndex=0 then begin
    OSet:=cdsML;
    View:=ViewML;
  end else begin
    OSet:=cdsFL;
    View:=ViewFL;
  end;
  Kdx:=View.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('错误:表格中未发现"ID"列!,无法选择!');
    Exit;
  end;
  Mark:=OSet.GetBookmark;
  SelIDS:='';
  for Idx:=0 to View.Controller.SelectedRowCount-1 do begin
    sID:=VarToStr(View.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then sID:='0';
    if SelIDS>'' then SelIDS:=SelIDS+',';
    SelIDS:=SelIDS+sID;
    if Assigned(WrtSet) and WrtSet.Active then begin
      if OSet.Locate('ID',sID,[])=True then begin
        if Idx=0 then begin
          if WrtSet.RecordCount=0 then WrtSet.Append;
        end else begin
          WrtSet.Append;
        end;
        CopyRecord(OSet,WrtSet,'ID');
        if GetFF(OSet,'单耗')=0 then
          SampleData(OSet,'单耗',1);
        SampleData(WrtSet,'产品编号',OSet,'物料编码');
        SampleData(WrtSet,'产品名称',OSet,'物料名称');
        if WrtSet.FindField('产品中文名称')<>nil then begin
          SampleData(WrtSet,'产品中文名称',OSet,'物料名称');
        end;
        if WrtSet.FindField('单位')<>nil then begin
          SampleData(WrtSet,'单位',OSet,'物料单位');
        end;
        if WrtSet.FindField('数量单位')<>nil then begin
          SampleData(WrtSet,'数量单位',OSet,'物料单位');
        end;
        if WrtSet.State in [dsInsert,dsEdit] then WrtSet.Post;
      end;
    end;
  end;
  if SelIDS='' then begin
    MessageError('表格中请先选择至少一行以上的数据行!');
    Exit;
  end;
  if OSet.BookmarkValid(Mark) then OSet.GotoBookmark(Mark)
  else OSet.First;
  ModalResult:=mrOk;
end;

procedure TFrmMaterialLibrary.OpenFLData(reOpen: Boolean);    //打开辅料物料数据
var
  MTuuid:string;
begin
  ViewFL.BeginUpdate;
  try
    MTuuid:=GetSS(cdsFL,'MTuuid');
    if reOpen then cdsFL.Close;
    try
      if cdsFL.Active=False Then cdsFL.Open;
      if (MTuuid>'') then begin
        if cdsFL.Locate('MTuuid',MTuuid,[])=False then begin
          cdsFL.First;
        end;
      end;
    except on E: Exception do
      CopyTo(cdsFL.SQL.Text+#13+'--'+E.Message);
    end;
  finally
    ViewFL.EndUpdate;
  end;
end;

end.
