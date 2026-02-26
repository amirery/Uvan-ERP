unit Hjd2Config;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, AutoPnl, cxControls, cxContainer,
  cxListBox, cxPC, DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxDropDownEdit, cxTextEdit, cxMaskEdit, cxCheckBox, cxCurrencyEdit;

type
  TFrmHJD2Config = class(TForm)
    pnlTool: TAutoPanel;
    BtnFresh: TSpeedButton;
    GroupBox1: TGroupBox;
    ItemListBox: TcxListBox;
    BtnExit: TSpeedButton;
    Bevel1: TBevel;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    cdsCPMC: TADOQuery;
    dsCPMC: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    View1XH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    LV2: TcxGridLevel;
    cdsMLPrice: TADOQuery;
    dsMLPrice: TDataSource;
    View2CPMC: TcxGridDBColumn;
    View2ML: TcxGridDBColumn;
    View2YHFS: TcxGridDBColumn;
    View2MF: TcxGridDBColumn;
    View2Price: TcxGridDBColumn;
    View2MEMO: TcxGridDBColumn;
    PnlCond: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    boxSeeCPMC: TcxComboBox;
    Label3: TLabel;
    boxSeeML: TcxComboBox;
    SpeedButton4: TSpeedButton;
    cdsBZGX: TADOQuery;
    dsBZGX: TDataSource;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    Lv3: TcxGridLevel;
    View3XH: TcxGridDBColumn;
    View3GXMC: TcxGridDBColumn;
    View3YLNR: TcxGridDBColumn;
    View3XSBT: TcxGridDBColumn;
    View3GXLX: TcxGridDBColumn;
    View3MEMO: TcxGridDBColumn;
    View3DefaValue: TcxGridDBColumn;
    View3ZLX: TcxGridDBColumn;
    View3DisFormat: TcxGridDBColumn;
    View3SFTJ: TcxGridDBColumn;
    cxGrid4: TcxGrid;
    View4: TcxGridDBTableView;
    Lv4: TcxGridLevel;
    cdsStdPrice: TADOQuery;
    dsStdPrice: TDataSource;
    View4GXMC: TcxGridDBColumn;
    View4Key: TcxGridDBColumn;
    View4Value: TcxGridDBColumn;
    OpenTimer: TTimer;
    View3Dis: TcxGridDBColumn;
    BtnAddNew: TSpeedButton;
    BtnDelRow: TSpeedButton;
    BtnSave: TSpeedButton;
    BtnJSGS: TSpeedButton;
    View3CJZD: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure ItemListBoxDrawItem(AControl: TcxListBox; ACanvas: TcxCanvas;
      AIndex: Integer; ARect: TRect; AState: TOwnerDrawState);
    procedure ItemListBoxClick(Sender: TObject);
    procedure BtnSaveClick(Sender: TObject);
    procedure cxPage1Change(Sender: TObject);
    procedure BtnFreshClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnAddNewClick(Sender: TObject);
    procedure cdsCPMCNewRecord(DataSet: TDataSet);
    procedure cdsCPMCAfterInsert(DataSet: TDataSet);
    procedure cdsStdPriceNewRecord(DataSet: TDataSet);
    procedure cdsBZGXNewRecord(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BtnDelRowClick(Sender: TObject);
    procedure BtnJSGSClick(Sender: TObject);
    procedure cdsBZGXAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FModi:Boolean;
    CurGxMC:string;  //当前工序名称
    GxItemsList:TStrings;
    procedure SetModi(const Value:Boolean);
    procedure InitListBox;  //刷新左侧列表
    procedure OpencdsCPMC;   //打开产品名称的数据
    procedure OpencdsMLPrice;   //打开面料标准价格的数据
    procedure OpencdsBZGX;   //打开标准工序的数据
    procedure OpencdsStdPrice(GxMC:string);   //打开标准工序的定价的数据
    procedure FreshCaptionByGxMC(gxMC:string);  //根据工序名称刷新工序相关标题
    procedure SaveData;  //保存数据
  public
    { Public declarations }
    property Modi:Boolean read FModi write SetModi;
  end;

function OpenHjd2Config:Boolean;

var
  FrmHJD2Config: TFrmHJD2Config;

implementation

uses
  Sv_Data, Values, MyPublic, Modi_Expfrm;

{$R *.dfm}

function OpenHjd2Config:Boolean;
begin
  FrmHJD2Config:=TFrmHJD2Config.Create(Application.MainForm);
  Result := FrmHJD2Config.ShowModal = mrOk ;
  FrmHJD2Config.Free;
end;

procedure TFrmHJD2Config.cdsBZGXAfterPost(DataSet: TDataSet);
var
  CrtFld:Boolean;
  sFld:string;
begin
  CrtFld := GetBB(DataSet,'主表创建字段');
  sFld := GetSS(DataSet,'价格显示标题');
  if CrtFld then begin
    if (sFld<>'') and (TblExistFld('产品核价表',SFld)=False) then begin
      DSQL.Clear;
      DSQL.Add('Alter Table 产品核价表 add '+sFld+' float null ');
      RunSQL(DSQL);
    end;
  end Else begin
    if (sFld<>'') and (TblExistFld('产品核价表',SFld)=True) then begin
      DSQL.Clear;
      DSQL.Add('Alter Table 产品核价表 Drop Column '+sFld);
      RunSQL(DSQL);
    end;
  end;
end;

procedure TFrmHJD2Config.cdsBZGXNewRecord(DataSet: TDataSet);
var
  NewGX:string;
begin
  NewGX := GetNextMaxNo('产品核价表_标准工序','工序名称','工序名称',1);
  SampleData(DataSet,'工序序号',LeftWith0(DataSet.RecordCount+1,2));
  SampleData(DataSet,'工序名称',NewGX);
  SampleData(DataSet,'值类型','数字型');
  SampleData(DataSet,'值显示格式',',0.00');
  SampleData(DataSet,'是否统计',True);
end;

procedure TFrmHJD2Config.cdsCPMCAfterInsert(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmHJD2Config.cdsCPMCNewRecord(DataSet: TDataSet);
begin
  SampleData(DataSet,'序号',LeftWith0(DataSet.RecordCount+1,2));
end;

procedure TFrmHJD2Config.cdsStdPriceNewRecord(DataSet: TDataSet);
begin
  SampleData(DataSet,'工序名称',CurGxMC);
end;

procedure TFrmHJD2Config.cxPage1Change(Sender: TObject);
begin
  case cxPage1.ActivePageIndex of
    0: OpencdsCPMC;
    1: OpencdsMLPrice;
    2: OpencdsBZGX;
    3: OpencdsStdPrice('');  
  end;
  if cxPage1.ActivePageIndex=1 then begin
    FreshComboBox(boxSeeCPMC.Properties.Items,'产品核价表_产品名称','产品名称');
    TcxComboBoxProperties(View2CPMC.Properties).Items.Assign(boxSeeCPMC.Properties.Items);
  end;
end;

procedure TFrmHJD2Config.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then SaveData;
end;

procedure TFrmHJD2Config.FreshCaptionByGxMC(gxMC: string);
var
  Qry:TADOQuery;
  Djylnr,Jgxsbt,DisplayFmt:string;    //定价依赖内容,价格显示标题
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('Select * from 产品核价表_标准工序 ');
    Qry.SQL.Add('Where 工序名称=' + ADDYH(GxMC) );
    Qry.Open;
    if Qry.RecordCount>0 then begin
      Djylnr:= GetSS(Qry,'定价依赖内容');
      Jgxsbt:= GetSS(Qry,'价格显示标题');
      DisplayFmt := GetSS(Qry,'值显示格式');
    end else begin
      Djylnr:= 'Key值';
      Jgxsbt:= '标准工序价'; // 'Value值';
      DisplayFmt :='0.00';
    end;
    cxTabSheet4.Caption := Jgxsbt;
    View4Key.Caption := Djylnr;
    View4Value.Caption := Jgxsbt;
    TcxCurrencyEditProperties(View4Value.Properties).DisplayFormat := DisplayFmt;
  finally
    Qry.Free;
  end;

end;

procedure TFrmHJD2Config.InitListBox;
var
  Qry:TADOQuery;
  oldIdx:Integer;
  gxMC,gxBT:String;
begin
  if Assigned(GxItemsList)=False then GxItemsList:=TStringList.Create;
  oldIdx:=ItemListBox.ItemIndex;
  Qry:=CreateAdoQ();
  try
    ItemListBox.Items.BeginUpdate;
    Qry.SQL.Add('Select 工序名称,价格显示标题,工序序号 From 产品核价表_标准工序 ');
    Qry.SQL.Add('Order By 工序序号,价格显示标题,工序名称 ');
    Qry.Open;
    ItemListBox.Items.Clear;
    ItemListBox.Items.Add('产品名称');
    ItemListBox.Items.Add('标准面料价格');
    ItemListBox.Items.Add('标准工序');
    ItemListBox.Items.Add('-------------');
    GxItemsList.Assign(ItemListBox.Items);
    Qry.First;
    while not Qry.Eof do begin
      gxMC := GetSS(Qry,'工序名称');
      gxBT := GetSS(Qry,'价格显示标题');
      if gxBT='' then gxBT:=gxMC;
      if gxBT<>'' then begin
        ItemListBox.Items.Add(gxBT);
        GxItemsList.Add(gxMC);
      end;
      Qry.Next;
    end;
    Qry.Close;
    if oldIdx=-1 then oldIdx:=0;
    if oldIdx >= (GxItemsList.Count-1) then oldIdx := GxItemsList.Count-1;
    ItemListBox.ItemIndex := oldIdx;
    ItemListBox.OnClick(ItemListBox);
  finally
    ItemListBox.Items.EndUpdate;
    Qry.Free;
  end;

end;

procedure TFrmHJD2Config.OpencdsCPMC;
begin
  try
    cdsCPMC.Open;
  except on E: Exception do begin
      CopyTo(cdsCPMC.SQL.Text);
      ShowADOCError('打开cdsCPMC失败!');
    end;
  end;
end;

procedure TFrmHJD2Config.OpencdsMLPrice;
var
  CPMC,MLMC,sCond:string;
begin
  if cdsMLPrice.State in [dsInsert,dsEdit] then cdsMLPrice.Post;
  CPMC := Trim(boxSeeCPMC.Text);
  MLMC := Trim(boxSeeML.Text);
  sCond:='Where (1=1)';
  if (CPMC<>'') and (CPMC<>'-') then sCond := sCond +' and 产品名称='+addYH(CPMC);
  if (MLMC<>'') and (MLMC<>'-') then sCond := sCond +' and 面料='+addYH(MLMC);
  ReplaceSQLSet(cdsMLPrice,sCond);
  try
    cdsMLPrice.Open;
  except on E: Exception do begin
      CopyTo(cdsStdPrice.SQL.Text);
      ShowADOCError('打开cdsStdPrice失败!');
    end;
  end;
end;

procedure TFrmHJD2Config.ItemListBoxClick(Sender: TObject);
var
  Idx:Integer;
  GxMC:string;
begin
  case ItemListBox.ItemIndex of
    0: begin
      cxPage1.ActivePageIndex := 0;
      OpencdsCPMC;
    end;
    1: begin
      cxPage1.ActivePageIndex := 1;
      OpencdsMLPrice;
    end;
    2: begin
      cxPage1.ActivePageIndex := 2;
      OpencdsBZGX;
    end;
    3: begin

    end;
    else begin
      cxPage1.ActivePageIndex := 3;
      Idx := ItemListBox.ItemIndex;
      GxMC := GxItemsList.Strings[Idx];
      OpencdsStdPrice(GxMC);
    end;
  end;
  cxTabSheet1.TabVisible := cxPage1.ActivePageIndex = 0;
  cxTabSheet2.TabVisible := cxPage1.ActivePageIndex = 1;
  cxTabSheet3.TabVisible := cxPage1.ActivePageIndex = 2;
  cxTabSheet4.TabVisible := cxPage1.ActivePageIndex = 3;
end;

procedure TFrmHJD2Config.ItemListBoxDrawItem(AControl: TcxListBox;
  ACanvas: TcxCanvas; AIndex: Integer; ARect: TRect; AState: TOwnerDrawState);
begin
  if AIndex=ItemListBox.ItemIndex then begin
    ACanvas.Font.Style := [fsBold];
  end else begin
    ACanvas.Font.Style := [];
  end;
end;

procedure TFrmHJD2Config.OpencdsBZGX;
begin
  try
    cdsBZGX.Open;
  except on E: Exception do begin
      CopyTo(cdsBZGX.SQL.Text);
      ShowADOCError('打开cdsBZGX失败!');
    end;
  end;
end;

procedure TFrmHJD2Config.OpencdsStdPrice(GxMC:string);
var
  TranSQL:String;
begin
  if cdsStdPrice.State in [dsInsert,dsEdit] then cdsStdPrice.Post;
  if GxMC='' then GxMC:=CurGxMC;
  TranSQL:='(1=1)';
  if GxMC<>'' then begin
    TranSQL:='工序名称='+addYH(GxMC);
  end;
  ReplaceSQLSet(cdsStdPrice,TranSQL);
  try
    cdsStdPrice.Open;
    CurGxMC:=GxMC;
    FreshCaptionByGxMC(GxMC);  //根据工序名称刷新工序相关标题
  except on E: Exception do begin
      CopyTo(cdsStdPrice.SQL.Text);
      ShowADOCError('打开cdsStdPrice失败!');
    end;
  end;
end;

procedure TFrmHJD2Config.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  InitListBox;  //刷新左侧列表
  FreshComboBox(TcxComboBoxProperties(View2CPMC.Properties).Items,'产品核价表_标准面料价格','产品名称');
  FreshComboBox(TcxComboBoxProperties(View2ML.Properties).Items,'产品核价表_标准面料价格','面料');
  FreshComboBox(TcxComboBoxProperties(View2YHFS.Properties).Items,'产品核价表_标准面料价格','印花方式');
  FreshComboBox(TcxComboBoxProperties(View2MF.Properties).Items,'产品核价表_标准面料价格','门幅');

  Modi := False;
end;

procedure TFrmHJD2Config.SaveData;
begin
  if cdsCPMC.State in [dsInsert,dsEdit] then cdsCPMC.Post;
  if cdsMLPrice.State in [dsInsert,dsEdit] then cdsMLPrice.Post;
  if cdsBZGX.State in [dsInsert,dsEdit] then cdsBZGX.Post;
  if cdsStdPrice.State in [dsInsert,dsEdit] then cdsStdPrice.Post;
  if Modi=True then Modi := False;
end;

procedure TFrmHJD2Config.SetModi(const Value: Boolean);
begin
  BtnSave.Enabled := Value;
  if Value=False then begin
    if cdsCPMC.State in [dsInsert,dsEdit] then cdsCPMC.Post;
    if cdsMLPrice.State in [dsInsert,dsEdit] then cdsMLPrice.Post;
    if cdsBZGX.State in [dsInsert,dsEdit] then cdsBZGX.Post;
    if cdsStdPrice.State in [dsInsert,dsEdit] then cdsStdPrice.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmHJD2Config.BtnFreshClick(Sender: TObject);
begin
  InitListBox;  //刷新左侧列表
  Modi := False;
end;

procedure TFrmHJD2Config.BtnJSGSClick(Sender: TObject);
var
  cdsHJd2:TADOQuery;
begin
  cdsHJd2:=CreateAdoQ();
  try
    cdsHJd2.SQL.Add('Select * From 产品核价表 Where ID=0');
    cdsHJd2.Open;
    setModiExp('产品核价表',cdsHJd2);
  finally
    cdsHJd2.Free;
  end;

end;

procedure TFrmHJD2Config.BtnDelRowClick(Sender: TObject);
begin
  case cxPage1.ActivePageIndex of
    0: begin
         if not (cdsCPMC.Bof or cdsCPMC.Eof) then cdsCPMC.Delete;
         if cdsCPMC.State in [dsInsert,dsEdit] then cdsCPMC.Post;
       end;
    1: begin
         if not (cdsMLPrice.Bof or cdsMLPrice.Eof) then cdsMLPrice.Delete;
         if cdsMLPrice.State in [dsInsert,dsEdit] then cdsMLPrice.Post;
       end;
    2: begin
         if not (cdsBZGX.Bof or cdsBZGX.Eof) then cdsBZGX.Delete;
         if cdsBZGX.State in [dsInsert,dsEdit] then cdsBZGX.Post;
       end;
    3: begin
         if not (cdsStdPrice.Bof or cdsStdPrice.Eof) then cdsStdPrice.Delete;
         if cdsStdPrice.State in [dsInsert,dsEdit] then cdsStdPrice.Post;
       end;
  end;
end;

procedure TFrmHJD2Config.BtnExitClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TFrmHJD2Config.BtnAddNewClick(Sender: TObject);
var
  CPMC,ML,YHFS,MF:string;
begin
  case cxPage1.ActivePageIndex of
    0: begin
         cdsCPMC.Append;
         if cdsCPMC.State in [dsInsert,dsEdit] then cdsCPMC.Post;
       end;
    1: begin
         CPMC := GetSS(cdsMLPrice,'产品名称');
         ML   := GetSS(cdsMLPrice,'面料');
         YHFS := GetSS(cdsMLPrice,'印花方式');
         MF   := GetSS(cdsMLPrice,'门幅');
         if CPMC='' then CPMC := Trim(boxSeeCPMC.Text);
         if CPMC='' then CPMC := '品名';
         cdsMLPrice.Append;
         SampleData(cdsMLPrice,'产品名称',CPMC);
         SampleData(cdsMLPrice,'面料',ML);
         SampleData(cdsMLPrice,'印花方式',YHFS);
         SampleData(cdsMLPrice,'门幅',MF);

         if cdsMLPrice.State in [dsInsert,dsEdit] then cdsMLPrice.Post;
       end;
    2: begin
         cdsBZGX.Append;
         if cdsBZGX.State in [dsInsert,dsEdit] then cdsBZGX.Post;
       end;
    3: begin
         cdsStdPrice.Append;
//         if CurGxMC<>'' then begin
//           if cdsStdPrice.State in [dsInsert,dsEdit] then cdsStdPrice.Post;
//         end;
       end;
  end;
end;

procedure TFrmHJD2Config.BtnSaveClick(Sender: TObject);
begin
  SaveData;
end;

end.
