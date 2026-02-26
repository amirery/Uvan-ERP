unit DDScCTDEdt_PH;

interface
                      
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, cxImage, DB, ADODB, cxPC,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxBlobEdit,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, RM_dset, RM_dbset, cxGroupBox,
  cxRichEdit, cxDBRichEdit, EditorRich, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, ExtDlgs, Grids, DBGrids, TypePublic, ShellAPI, Sign_RSFrame,
  ActnList, StdActns;

type
  TFrmDDScCTDEdtPH = class(TFrmBaseEdt)
    RMHXMX: TRMDBDataSet;
    cxPage1: TcxPageControl;
    cxSheet1: TcxTabSheet;
    cxSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1HXGT: TcxGridDBColumn;
    View1HXBH: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1KKSL: TcxGridDBColumn;
    View1MXMemo: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AutoPanel4: TAutoPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    InportBtn: TBitBtn;
    View1XB: TcxGridDBColumn;
    View1TM: TcxGridDBColumn;
    View1DZ: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    View1JGT: TcxGridDBColumn;
    View1CJCC: TcxGridDBColumn;
    View1DBCL: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    PnlHdr: TAutoPanel;
    StaticText15: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    StaticText16: TLabel;
    XDRBox: TcxDBComboBox;
    StaticText17: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    StaticText18: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    StaticText19: TLabel;
    StaticText20: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    View1CPBH: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    StaticText1: TLabel;
    DDHBox: TcxDBButtonEdit;
    PopPrnMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    StopBatchMnu: TMenuItem;
    StaticText2: TLabel;
    cxDBMemo1: TcxDBMemo;
    SetGridBtn: TSpeedButton;
    FlashTimer: TTimer;
    LblHtLx: TLabel;
    N4: TMenuItem;
    SetGridMnu: TMenuItem;
    N6: TMenuItem;
    LoadGridMnu: TMenuItem;
    SaveGridMnu: TMenuItem;
    View1MLYQ: TcxGridDBColumn;
    GslxBox: TcxDBLookupComboBox;
    cdsGSLX: TADOQuery;
    dsGSLX: TDataSource;
    StaticText3: TLabel;
    cxDBMemo2: TcxDBMemo;
    ScrollBox1: TScrollBox;
    PnlZGYQJSL: TAutoPanel;
    PnlE: TPanel;
    BoxZGYQ: TcxDBMemo;
    PnlXBT: TAutoPanel;
    PnlF: TPanel;
    Bevel1: TBevel;
    cxGroupBox1: TcxGroupBox;
    BoxXBTPic: TcxDBImage;
    BZMemo: TcxDBMemo;
    OpenPicDlg: TOpenPictureDialog;
    View1XBT: TcxGridDBColumn;
    BoxHXGTPic: TcxDBImage;
    LblHXGT: TStaticText;
    LblXBT: TStaticText;
    View1YL: TcxGridDBColumn;
    View1SH: TcxGridDBColumn;
    View1SouLiu: TcxGridDBColumn;
    RmSXB: TRMDBDataSet;
    View1MLLX: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1MLGG: TcxGridDBColumn;
    dlgOpen1: TOpenDialog;
    dlgSave1: TSaveDialog;
    View1KZ: TcxGridDBColumn;
    CopyAndNewBtn: TBitBtn;
    LblYQ: TLabel;
    Label2: TLabel;
    LDRYBox: TcxDBComboBox;
    View1sfdw: TcxGridDBColumn;
    View1BoxSize: TcxGridDBColumn;
    View1Cweght: TcxGridDBColumn;
    View1NetWeight: TcxGridDBColumn;
    View1FLB: TcxGridDBColumn;
    View1TianCL: TcxGridDBColumn;
    View1TCLiang: TcxGridDBColumn;
    cxSheet3: TcxTabSheet;
    cxSheet4: TcxTabSheet;
    cdsPackList: TADOQuery;
    dsPackList: TDataSource;
    cdsDingED: TADOQuery;
    dsDingED: TDataSource;
    AutoPanel3: TAutoPanel;
    BtnPkNew: TBitBtn;
    BtnPcDel: TBitBtn;
    BtnPkCopy: TBitBtn;
    cxGrid5: TcxGrid;
    View5: TcxGridDBTableView;
    lvZXD: TcxGridLevel;
    View5XH: TcxGridDBColumn;
    View5CPBH: TcxGridDBColumn;
    View5XiangHao: TcxGridDBColumn;
    View5Color: TcxGridDBColumn;
    View5CPGG: TcxGridDBColumn;
    View5DXS: TcxGridDBColumn;
    View5XiangShu: TcxGridDBColumn;
    View5SL: TcxGridDBColumn;
    View5DJGW: TcxGridDBColumn;
    View5DJNW: TcxGridDBColumn;
    View5CBM: TcxGridDBColumn;
    View5BoxSize: TcxGridDBColumn;
    View5Memo: TcxGridDBColumn;
    cxGrid6: TcxGrid;
    View6: TcxGridDBTableView;
    Lv6: TcxGridLevel;
    AutoPanel5: TAutoPanel;
    BtnDENew: TBitBtn;
    BtnDEDel: TBitBtn;
    BtnDECopy: TBitBtn;
    View6XH: TcxGridDBColumn;
    View6CPBH: TcxGridDBColumn;
    View6CPMC: TcxGridDBColumn;
    View6CPGG: TcxGridDBColumn;
    View6JLDW: TcxGridDBColumn;
    View6DES: TcxGridDBColumn;
    View6KZ: TcxGridDBColumn;
    View6Price: TcxGridDBColumn;
    View6JHRQ: TcxGridDBColumn;
    View6GYS: TcxGridDBColumn;
    View6SFS: TcxGridDBColumn;
    View6Memo: TcxGridDBColumn;
    BoxZGYQPic: TcxDBImage;
    View5CPMC: TcxGridDBColumn;
    cxTabAttach: TcxTabSheet;
    PnlAttach: TAutoPanel;
    pnlTool: TAutoPanel;
    btnaddattach: TSpeedButton;
    btndelattach: TSpeedButton;
    btndownattach: TSpeedButton;
    lstAttach: TListBox;
    View1CPMC: TcxGridDBColumn;
    View1UPCode: TcxGridDBColumn;
    ClearGridMnu: TMenuItem;
    BtnFromML: TBitBtn;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    View6MF: TcxGridDBColumn;
    View6SJDHRQ: TcxGridDBColumn;
    View6SJJCRQ: TcxGridDBColumn;
    View6SJCCSL: TcxGridDBColumn;
    View6LYR: TcxGridDBColumn;
    View6LYRQ: TcxGridDBColumn;
    View6KHCPBH: TcxGridDBColumn;
    View5KHCPBH: TcxGridDBColumn;
    BtnImPort2: TBitBtn;
    View1GX: TcxGridDBColumn;
    View1HGSL: TcxGridDBColumn;
    View1LFS: TcxGridDBColumn;
    N5: TMenuItem;
    mnuHG: TMenuItem;
    pm1Attach: TPopupMenu;
    mniO1: TMenuItem;
    mniN7: TMenuItem;
    mniS1: TMenuItem;
    mniN8: TMenuItem;
    mniD1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure PrintBtnClick(Sender: TObject);
    procedure View3Color1HeaderClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1HXBHHeaderClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure InportBtnClick(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PrintBtnMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure N2Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure POPMustInPutPopup(Sender: TObject);
    procedure BoxXBTPicDblClick(Sender: TObject);
    procedure FlashTimerTimer(Sender: TObject);
    procedure GslxBoxEnter(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure CPLxBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SetGridBtnClick(Sender: TObject);
    procedure SetGridMnuClick(Sender: TObject);
    procedure LoadGridMnuClick(Sender: TObject);
    procedure SaveGridMnuClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure GslxBoxPropertiesCloseUp(Sender: TObject);
    procedure BoxZGYQPicDblClick(Sender: TObject);
    procedure View1XBPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1XBPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure PushToBtnClick(Sender: TObject);
    procedure btnaddattachClick(Sender: TObject);
    procedure btndelattachClick(Sender: TObject);
    procedure btndownattachClick(Sender: TObject);
    procedure lstAttachDblClick(Sender: TObject);
    procedure NoBoxDblClick(Sender: TObject);
    procedure cdsFLMxNewRecord(DataSet: TDataSet);
    procedure CopyAndNewBtnClick(Sender: TObject);
    procedure cdsDtlBeforeDelete(DataSet: TDataSet);
    procedure cdsMainAfterDelete(DataSet: TDataSet);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterInsert(DataSet: TDataSet);
    procedure cdsPackListNewRecord(DataSet: TDataSet);
    procedure View5CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnPkNewClick(Sender: TObject);
    procedure BtnPcDelClick(Sender: TObject);
    procedure BtnPkCopyClick(Sender: TObject);
    procedure View6CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnDENewClick(Sender: TObject);
    procedure BtnDEDelClick(Sender: TObject);
    procedure BtnDECopyClick(Sender: TObject);
    procedure View6GYSPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View5MxSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View5XiangShuPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View5SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure LblYQClick(Sender: TObject);
    procedure PnlEDblClick(Sender: TObject);
    procedure ClearGridMnuClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure BtnFromMLClick(Sender: TObject);
    procedure View5BoxSizePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure cdsPackListBeforePost(DataSet: TDataSet);
    procedure View5CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View6CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BitBtn4Click(Sender: TObject);
    procedure BtnImPort2Click(Sender: TObject);
    procedure View5ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View5ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View6ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View6ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure mnuHGClick(Sender: TObject);
    procedure mniD1Click(Sender: TObject);
    procedure pm1AttachPopup(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
  private
    { Private declarations }
    FGridType:string;
    FStopBatch:Boolean;
    procedure SetGridType(const Value:string);
    procedure SetPicBoxVisible;    //设置图片展示框的可见
    procedure VaildXbBh(XbBh:string);  //获取洗标的数据
    procedure ValidKHDDH(DDH:string);   //获取客户订单号的相关数据
    procedure InportMlMXData;  //引入面料明细数据
    procedure SelDtlMxFromMLJH(DDH:string);  //从面料计划中导入明细数据
    procedure SelDtlMxFromFLJH(DDH:string);  //从辅料计划中导入明细数据
    function GetWxhtDdhCpbhSL(DDH,CPBH:string):Double;  //根据订单号+产品编号获取外销合同该商的数量
    procedure SetAllowAddDedInoutDataColumn; //如果有AllowAddDedInoutData权限，则开放列
    procedure SetAllowSCCTDZGDataColumn;  //如果有AllowSCCTDZGData权限，则开放“柜型、货柜数量、立方数”三列
    procedure InportDtlFromWXhtMX;  //从外销合同明细中导入数据
    procedure InportDtlFromXShtMX;  //从销售合同明细中导入数据
    procedure InportZXMXFromWXhtMX;  //从外销合同明细中导入装箱明细
    procedure InportZXMXFromXShtMX;  //从销售合同明细中导入装箱明细
  public
    { Public declarations }
    procedure SetBllLockState; override;  //设置单据锁定状态
    procedure OpenData(sOpenNo:string); override;     //打开数据
    procedure SetPushColumn(canEdit:Boolean=True);  //设置下推相关列
    property GridType:string read FGridType write SetGridType;
  end;

var
  FrmDDScCTDEdtPH: TFrmDDScCTDEdtPH;

procedure OpenDDScCTDEdtPH(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       sExTaskID:string='';vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
function PushToMLPlanPH(Scctdh:string;AddBaiPei:Boolean=False{是否生成白坏}):Boolean;   //从生产传递单下推至面料计划
function PushToFLPlanPH(Scctdh:string):Boolean;   //从生产传递单下推至辅料计划

implementation

uses
  MyPublic, Sv_Data, Values, PreviewForm, Grid_Style, Sel_Tbl, Sel_CommTbl, PrintGrid,
  View_Pic, MxEditGrid_Set, Set_Color, jpeg, Product_HXPIC, MLJH_Edt,FLJH_Edt, uAttach,
  Product_New, SelClient, Show_Error, Sel_DDH, Sign_unit;

{$R *.dfm}

procedure OpenDDScCTDEdtPH(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       sExTaskID:string='';vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
begin
  FrmDDScCTDEdtPH := TFrmDDScCTDEdtPH.Create(Application.MainForm);
  FrmDDScCTDEdtPH.OpenNo := sOpenNO;
  FrmDDScCTDEdtPH.BllState := aBllState;
  FrmDDScCTDEdtPH.LinkTbl := ALinkTbl;
  FrmDDScCTDEdtPH.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmDDScCTDEdtPH, Application.MainForm);
end;

procedure TFrmDDScCTDEdtPH.UpRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin
  inherited;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;
end;

procedure TFrmDDScCTDEdtPH.BtnImPort2Click(Sender: TObject);
begin
  if (PGSDM='XSH') or (PGSDM='协盛和') then Begin
    InportZXMXFromXShtMX;  //从销售合同明细中导入
  End else begin
    InportZXMXFromWXhtMX;  //从外销合同明细中导入
  end;
end;

procedure TFrmDDScCTDEdtPH.BitBtn2Click(Sender: TObject);
var
  sID:string;
  Idx,Kdx:Integer;
begin
//  inherited;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  if View1.Controller.SelectedRowCount<=1 then begin
    sID := GetSS(cdsDtl,'ID');    // Added by pengguotang 2019/6/11 23:48:15
    if sID='' then sID:='0';
    if StrToIntDef(sID,0)>0 then begin
      if FldValueExist('生产传递单明细_生产','FROM_ID',sID)=True then begin
        MessageError(Format('当前记录[ID:s%]已经被报工，不能删除!!!',[sID]));
        Abort;
        Exit;
      end;
    end;
    cdsDtl.Delete;
    Exit;
  end;
  //选择删除多行数据
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    View1.CreateColumnForFieldName('ID',False);
    Kdx:=View1.GetItemIndex('ID');
    if Kdx=-1 then Exit;
  end;
  for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
    sID:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then sID:='0';
    if StrToIntDef(sID,0)>0 then begin
      if FldValueExist('生产传递单明细_生产','FROM_ID',sID)=True then begin
        MessageError(Format('选择的第%d行记录[ID:s%]已经被报工，不能删除!!!',[Idx+1,sID]));
        Abort;
        Exit;
      end;
    end;
  end;
  View1.Controller.DeleteSelection;  //删除已选择的行
end;

procedure TFrmDDScCTDEdtPH.BoxZGYQPicDblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmDDScCTDEdtPH.btnaddattachClick(Sender: TObject);
begin
  inherited;
  AddAttachFile(lstAttach,'生产传递单',OpenNo);
  cxTabAttach.Caption := Format('传递单附件(%d)',[GetAttachCount('生产传递单',OpenNo)]);
  Self.Refresh;
end;

procedure TFrmDDScCTDEdtPH.BtnDECopyClick(Sender: TObject);
begin
  inherited;
  if cdsDingED.State in [dsInsert,dsEdit] then cdsDingED.Post;
  CopyRecordAndAppend(View6,cdsDingED,'ID'); //复制一条记录，并追加至最后
end;

procedure TFrmDDScCTDEdtPH.BtnDEDelClick(Sender: TObject);
var
  Cnt:Integer;
begin
  inherited;
  if cdsDingED.State in [dsInsert,dsEdit] then cdsDingED.Post;
  Cnt:=View6.Controller.SelectedRowCount;
  if Cnt=0 then Exit;
  if (Cnt>1) and (MessageYesCancel(Format('确认要删除选择的 %d 行数据吗?',[Cnt]))<>mrYes) then Exit;
  View6.Controller.DeleteSelection;
end;

procedure TFrmDDScCTDEdtPH.btndelattachClick(Sender: TObject);
begin
  inherited;
  DelAttachFile(lstAttach,'生产传递单',OpenNo);
  cxTabAttach.Caption := Format('附件(%d)',[GetAttachCount('生产传递单',OpenNo)]);
  Self.Refresh;
end;

procedure TFrmDDScCTDEdtPH.BtnDENewClick(Sender: TObject);
begin
  inherited;
  cdsDingED.Append;
  if cdsDingED.State in [dsInsert,dsEdit] then cdsDingED.Post;
end;

procedure TFrmDDScCTDEdtPH.btndownattachClick(Sender: TObject);
begin
  inherited;
  DownAttachFile(lstAttach,'生产传递单',OpenNo,False);
  Self.Refresh;
end;

procedure TFrmDDScCTDEdtPH.BtnFromMLClick(Sender: TObject);
var
  DDH,FromLx:String;
begin
  inherited;
  DDH := Trim(cdsMain.FieldByName('订单号').AsString);
  if DDH='' then begin
    MessageWarning('请先输入订单号');
    Exit;
  end;
  SelDtlMxFromMLJH(DDH);  //从面料计划中导入明细数据

//  SelDtlMxFromFLJH(DDH);  //从辅料计划中导入明细数据

end;

procedure TFrmDDScCTDEdtPH.BtnPcDelClick(Sender: TObject);
var
  Cnt:Integer;
begin
  inherited;
  if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
  Cnt:=View5.Controller.SelectedRowCount;
  if Cnt=0 then Exit;
  if (Cnt>1) and (MessageYesCancel(Format('确认要删除选择的 %d 行数据吗?',[Cnt]))<>mrYes) then Exit;
  View5.Controller.DeleteSelection;
end;

procedure TFrmDDScCTDEdtPH.BtnPkCopyClick(Sender: TObject);
begin
  inherited;
  if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
  CopyRecordAndAppend(View5,cdsPackList,'ID'); //复制一条记录，并追加至最后
end;

procedure TFrmDDScCTDEdtPH.BtnPkNewClick(Sender: TObject);
begin
  inherited;
  if cdsPackList.Active then cdsPackList.Append;
  if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
end;

procedure TFrmDDScCTDEdtPH.cdsDtlBeforeDelete(DataSet: TDataSet);
var
  sID:string;
begin
  inherited;
  sID := GetSS(cdsDtl,'ID');    // Added by pengguotang 2019/6/11 23:48:15
  if sID='' then sID:='0';
  if StrToIntDef(sID,0)>0 then begin
    if FldValueExist('生产传递单明细_生产','FROM_ID',sID)=True then begin
      MessageError(Format('当前记录[ID:s%]已经被报工，不能删除!!!',[sID]));
      Abort;
      Exit;
    end;
  end;
end;

procedure TFrmDDScCTDEdtPH.cdsDtlBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Trim(GetSS(DataSet,'填充料'))='' then begin
    SampleData(DataSet,'填充料','-');
  end;
end;

procedure TFrmDDScCTDEdtPH.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  if not (cdsDtl.State in [dsInsert,dsEdit]) then cdsDtl.Edit;
  cdsDtl.FieldByName('面料要求').AsString := ' ';
  cdsDtl.FieldByName('填充料').AsString := ' ';
  cdsDtl.FieldByName('填充量').AsString := ' ';
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmDDScCTDEdtPH.cdsFLMxNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'生产传递单号',OpenNo);
  SampleData(DataSet,'序号',LeftWith0(DataSet.RecordCount+1,4));
end;

procedure TFrmDDScCTDEdtPH.cdsMainAfterDelete(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmDDScCTDEdtPH.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmDDScCTDEdtPH.cdsMainAfterInsert(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmDDScCTDEdtPH.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  isNew := cdsMain.RecordCount=0;
  GridType := GetSS(cdsMain,'格式类型');
  FreshAttachList(lstAttach,'生产传递单',OpenNo);
  cxTabAttach.Caption := Format('附件(%d)',[GetAttachCount('生产传递单',OpenNo)]);
  
end;

procedure TFrmDDScCTDEdtPH.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'更新日期',Now);
end;

procedure TFrmDDScCTDEdtPH.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'做工要求',#13+'滚边止口:'+#13#13+'针距:'+#13#13+'其他要求:'+#13#13+'包装要求:'+#13);
end;

function TFrmDDScCTDEdtPH.GetWxhtDdhCpbhSL(DDH, CPBH: string): Double;  //根据订单号+产品编号获取外销合同该商的数量
var
  Qry:TADOQuery;
begin
  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('Select SUM(ISNULL(A.产品数量,0)) AS 产品数量 ');
    Qry.SQL.Add('From 外销合同明细 A ');
    Qry.SQL.Add('Left Join 外销合同 B ON A.合同号=B.合同号 ');
    Qry.SQL.Add('Where B.订单号='+ADDYH(DDH));
    Qry.SQL.Add('  And A.产品编号='+ADDYH(CPBH));
    Qry.Open;
    Result := Qry.FieldByName('产品数量').AsFloat;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.GslxBoxEnter(Sender: TObject);
begin
  inherited;
  FlashTimer.Enabled := False;
  GSLxBox.Style.BorderStyle := ebsUltraFlat;
  LblHtLx.Font.Color := clBlack;
end;

procedure TFrmDDScCTDEdtPH.GslxBoxPropertiesCloseUp(Sender: TObject);
var
  sXH:String;
begin
  inherited;
  sXH := VarToStrDef(GslxBox.EditValue,'');
  GridType := sXH;
//  ShowMessage(GridType);
end;

procedure TFrmDDScCTDEdtPH.ClearGridMnuClick(Sender: TObject);
begin
  inherited;
  ClearMxGridView(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdtPH.CopyAndNewBtnClick(Sender: TObject);
begin
  inherited;
  CopyRecordAndAppend(View1,cdsDtl,'ID'); //复制一条记录，并追加至最后
end;

procedure TFrmDDScCTDEdtPH.CPLxBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt, sXH:String;
begin
  inherited;
  sTxt := VarToStrDef(DisplayValue,'');
  if FldValueExist('F_传递单格式类型','序号',sTxt)=False then begin
    sXH := GetFldValue('F_传递单格式类型','序号','格式类型='+addYH(sTxt));
  end else begin
    sXH := sTxt;
  end;
  GridType := sXH;
end;

procedure TFrmDDScCTDEdtPH.BitBtn4Click(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
end;

procedure TFrmDDScCTDEdtPH.BoxXBTPicDblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmDDScCTDEdtPH.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH,KhDDH,sID,sOpenNo:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
//  sID := GetSS(cdsMain,'ID');
//  if sID='' then sID:='0';
//  if FldValueExist('生产传递单','订单号',DDH,'ID<>'+sID)=True then begin
//    MessageError(Format('订单号[%s]已被其他生产传递单占用！(%s)'+#13+'温馨提示：一个订单号只能建一个生产传递单！',[DDH,sID]));
//    Exit;
//  end;

  SampleData(cdsMain,'订单号',DDH);
  KhDDH := GetFldValue('订单号表','客户订单号','订单号='+addYH(DDH));
  SampleData(cdsMain,'客户订单号',KhDDH);
  ValidKHDDH(DDH);   //获取客户订单号的相关数据
end;

procedure TFrmDDScCTDEdtPH.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,KhDDH,sID:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then exit;
  DDH := GetRealDDH(DDH);
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在!';
    Error := True;
    Exit;
  end;

  SampleData(cdsMain,'订单号',DDH);
  KhDDH := GetFldValue('订单号表','客户订单号','订单号='+addYH(DDH));
  SampleData(cdsMain,'客户订单号',KhDDH);
  ValidKHDDH(DDH);   //获取客户订单号的相关数据
end;

procedure TFrmDDScCTDEdtPH.DnRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=cdsDtl.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;   
end;

procedure TFrmDDScCTDEdtPH.FlashTimerTimer(Sender: TObject);
begin
  inherited;
  if GSLxBox.Text='' then begin
    if GSLxBox.Properties.Items.Count>0 then begin
      GSLxBox.Text := GSLxBox.Properties.Items.Strings[0];
      GslxBoxPropertiesCloseUp(GslxBox);
    end;
  end;

  if GSLxBox.Text<>'' then FlashTimer.Enabled := False;
  if (FlashTimer.Tag mod 2)=0 then begin
    GSLxBox.Style.BorderStyle:= ebsNone ;
    LblHtLx.Font.Color := clBlue;
  end else begin
    GSLxBox.Style.BorderStyle := ebsUltraFlat;
    LblHtLx.Font.Color := clBlack;
  end;
  FlashTimer.Tag := FlashTimer.Tag + 1;
end;

procedure TFrmDDScCTDEdtPH.FormCreate(Sender: TObject);
begin
  inherited;
  SetLength(AdvDataSet,2);
  AdvDataSet[0] := cdsPackList;
  AdvDataSet[1] := cdsDingED;

  cxPage1.ActivePageIndex := 0 ;
  ScrollBox1.VertScrollBar.Position := 0 ;
  ScrollBox1.HorzScrollBar.Position := 0;
  MainTbl := '生产传递单'; //主表名,
  DtlTbl :='生产传递单明细' ;  //明细表名
  KeyFld :='生产传递单号';  //主表主键字段名

end;

procedure TFrmDDScCTDEdtPH.FormDestroy(Sender: TObject);
begin
  inherited;
  SaveMxGridView(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdtPH.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(GSLxBox.Properties.Items,'F_传递单格式类型','格式类型');
  FreshComboBox(TcxComboBoxProperties(XDRBox.Properties).Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(LDRYBox.Properties).Items,'用户表','姓名');
  if View1.GetItemIndex('数量单位')<>-1 then begin
    View1.GetColumnByFieldName('数量单位').PropertiesClass := TcxComboBoxProperties;
    FreshComboBox(TcxComboBoxProperties(View1.GetColumnByFieldName('数量单位').Properties).Items,'F_数量单位','数量单位');
  end;
  FreshComboBox(TcxComboBoxProperties(View6JLDW.Properties).Items,'F_数量单位','数量单位');
  FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_货柜柜型','柜型','','编码');
end;

procedure TFrmDDScCTDEdtPH.InportBtnClick(Sender: TObject);
begin
  if (PGSDM='XSH') or (PGSDM='协盛和') then Begin
    InportDtlFromXShtMX;  //从销售合同明细中导入数据
  End else begin
    InportDtlFromWXhtMX;  //从外销合同明细中导入数据
  end;
end;

procedure TFrmDDScCTDEdtPH.InportDtlFromWXhtMX;   //从外销合同明细中导入数据
var
  DDH,IDs,Cond:string;
  Pat,Cnt:Integer;
  Qry:TADOQuery;
  WxhtMustSP:Boolean;      //外销合同是否必须审批才能引用
begin
  WxhtMustSP := BillIsOpenSign('外销合同','');

  DDH := Trim(cdsMain.FieldByName('订单号').AsString);
  if FldValueExist('外销合同','合同号',DDH)=False then begin
    Pat := Pos('-',DDH);
    if Pat>0 then DDH := Copy(DDH,1,Pat-1);
    Pat := Pos('(',DDH);
    if Pat>0 then DDH := Copy(DDH,1,Pat-1);
  end;
  if (DDH='') Or (FldValueExist('外销合同','合同号',DDH)=False) then begin
    DDH := SelTbl('外销合同','合同号',Cond,'日期','合同号,日期,客户简称,目的港口,品名简述,业务员名称');
    if DDH='' then Exit;
  end;
  if WxhtMustSP then begin
    if GetFldValue('外销合同','签审状态','合同号='+addYH(DDH))<>'已通过' then begin
      MessageError(Format('外销合同[%s]还未批完成审批(主管),禁止使用!'+#13+'审批状态必须为"已通过"状态',[DDH]));
      Exit;
    end;
  end;
  IDs := SelCommTbl('外销合同明细','合同号='+addYH(DDH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select bb.客户产品编号 as 客户产品编号2,bb.花型名称,bb.花型英文名称,');
    Qry.SQL.Add('     bb.中文名称,bb.生产规格,BB.裁片尺寸,BB.产品条码 as UPC码,');
    Qry.SQL.Add('     aa.* from 外销合同明细 aa ');
    Qry.SQL.Add('Left Join 产品表 bb on aa.产品编号=bb.产品编号 ');
    Qry.SQL.Add('Where aa.ID in '+IDs);
    Qry.SQL.Add('Order By aa.合同号,aa.序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');
      SampleData(cdsDtl,'WXID',Qry,'ID');
      SampleData(cdsDtl,'花型名称',Qry,'花型名称');
      SampleData(cdsDtl,'花型中文名称',Qry,'花型名称');
      SampleData(cdsDtl,'花型英文名称',Qry,'花型英文名称');
      SampleData(cdsDtl,'外型尺寸',Qry,'产品规格');
      SampleData(cdsDtl,'花型编号',Qry,'客户产品编号');
      SampleData(cdsDtl,'数量',Qry,'产品数量');
      SampleData(cdsDtl,'客户产品编号',Qry,'客户产品编号');
      if GetSS(cdsDtl,'客户产品编号')='' then
        SampleData(cdsDtl,'客户产品编号',Qry,'客户产品编号2');  //从产品表中抓取
      GetHXPiC(cdsDtl,'花型稿图',GetSS(Qry,'客户产品编号'));  //获取产品的图片

      SampleData(cdsDtl,'产品名称',Qry,'中文名称');
      SampleData(cdsDtl,'裁剪尺寸',Qry,'裁片尺寸');
      if GetSS(Qry,'生产规格')<>'' then
        SampleData(cdsDtl,'产品规格',Qry,'生产规格');  //从产品表中抓取

      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmDDScCTDEdtPH.InportDtlFromXShtMX;  //从销售合同明细中导入数据
var
  DDH,HTH,IDs,Cond:string;
  Pat,Cnt:Integer;
  Qry:TADOQuery;
  WxhtMustSP:Boolean;      //外销合同是否必须审批才能引用
begin
  WxhtMustSP := BillIsOpenSign('销售合同','');

  DDH := Trim(cdsMain.FieldByName('订单号').AsString);

  Cond := '订单号='+addYH(DDH);
  Cnt := GetRecCount('销售合同','合同号',Cond);

  if Cnt=0 then Exit;
  if Cnt=1 then Begin
    HTH := GetFldValue('销售合同','合同号',Cond);
  End else
  if Cnt>1 then begin
    HTH := SelTbl('销售合同','合同号',Cond,'日期','合同号,日期,客户简称,目的港口,品名简述,业务员名称');
    if HTH='' then Exit;
  end;
  if WxhtMustSP then Begin
    if GetFldValue('销售合同','签审状态','合同号='+addYH(HTH))<>'已通过' then begin
      MessageError(Format('外销合同[%s]还未批完成审批(主管),禁止使用!'+#13+'审批状态必须为"已通过"状态',[DDH]));
      Exit;
    end;
  End;
  IDs := SelCommTbl('销售合同明细','合同号='+addYH(HTH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select bb.客户产品编号 as 客户产品编号2,bb.花型英文名称,');  //bb.花型名称,
    Qry.SQL.Add('     bb.中文名称,bb.生产规格,BB.裁片尺寸,BB.产品条码 as UPC码,');
    Qry.SQL.Add('     aa.* from 销售合同明细 aa ');
    Qry.SQL.Add('Left Join 产品表 bb on aa.产品编号=bb.产品编号 ');
    Qry.SQL.Add('Where aa.ID in '+IDs);
    Qry.SQL.Add('Order By aa.合同号,aa.序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then cdsDtl.Append;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');
      SampleData(cdsDtl,'花型名称',Qry,'花型名称');
      SampleData(cdsDtl,'花型中文名称',Qry,'花型名称');
      SampleData(cdsDtl,'花型英文名称',Qry,'花型英文名称');
      SampleData(cdsDtl,'外型尺寸',Qry,'产品规格');
      SampleData(cdsDtl,'花型编号',Qry,'客户产品编号');
      SampleData(cdsDtl,'客户产品编号',Qry,'客户产品编号');
      SampleData(cdsDtl,'产品名称',Qry,'中文名称');
      SampleData(cdsDtl,'裁剪尺寸',Qry,'裁片尺寸');
      if GetSS(Qry,'生产规格')<>'' then
        SampleData(cdsDtl,'产品规格',Qry,'生产规格');  //从产品表中抓取

      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.InportMlMXData;  //引入面料明细数据
var
  sDDH,sCond,IDs,sStr:string;
  Qry:TADOQuery;
  sList:TStringList;
begin
  inherited;
  if (BoxZGYQ.Enabled=False) or (BoxZGYQ.Properties.ReadOnly=True) then Exit;

  sDDH:= GetSS(cdsMain,'订单号');
  if sDDH='' then begin
    MessageError('请先输入订单号！');
    Exit;
  end;
  sCond := '订单号='+addYH(sDDH);
  IDs := SelTbl('面料计划明细View','ID',sCond,'日期',
     '订单号,计划号,产品名称,产品规格,门幅,颜色,克重,花型编号,花型名称,计划用量,数量单位,日期,部门名称,业务员名称,产品类别,工序,工厂简称,ID',
     True);
  if IDs='' then Exit;
  IDs := '('+IDs+')';
  sList:=TStringList.Create;
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text:='Select * from 面料计划明细View';
    Qry.SQL.add('Where ID in '+IDs);
    Qry.SQL.Add('Order By ID DESC ');
    Qry.Open;
    Qry.First;
    sList.Text := BoxZGYQ.Lines.Text;
    while not Qry.Eof do begin
       sStr:=GetSS(Qry,'产品名称')+' ';
       sStr:=sStr+GetSS(Qry,'克重')+' ';
       sStr:=sStr+GetSS(Qry,'门幅')+' ';
       sStr:=sStr+GetSS(Qry,'颜色');
       if GetSS(Qry,'花型名称')<>'' then begin
         sStr:=sStr+'/'+GetSS(Qry,'花型名称')+' ';
       end else begin
         sStr:=sStr+' ';
       end;
       sStr:=sStr+GetSS(Qry,'计划用量')+GetSS(Qry,'数量单位');
       sList.Insert(0,sStr);
       Qry.Next;
    end;
    sList.Insert(0,'产品名称    克重  门幅   颜色/花型    数量(单位)');
    SampleData(cdsMain,'做工要求',sList.Text);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Qry.Close;
  finally
    sList.Free;
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.InportZXMXFromWXhtMX;   //从外销合同明细中导入装箱明细
var
  DDH,IDs,Cond,CPBH:string;
  Pat,Cnt:Integer;
  CPSL:Double;
  Qry:TADOQuery;
  WxhtMustSP:Boolean;      //外销合同是否必须审批才能引用
begin
  WxhtMustSP := BillIsOpenSign('外销合同','');
  DDH := Trim(cdsMain.FieldByName('订单号').AsString);
  if FldValueExist('外销合同','合同号',DDH)=False then begin
    Pat := Pos('-',DDH);
    if Pat>0 then DDH := Copy(DDH,1,Pat-1);
    Pat := Pos('(',DDH);
    if Pat>0 then DDH := Copy(DDH,1,Pat-1);
  end;
  if (DDH='') Or (FldValueExist('外销合同','合同号',DDH)=False) then begin
    DDH := SelTbl('外销合同','合同号',Cond,'日期','合同号,日期,客户简称,目的港口,品名简述,业务员名称');
    if DDH='' then Exit;
  end;
  if WxhtMustSP then begin
    if GetFldValue('外销合同','签审状态','合同号='+addYH(DDH))<>'已通过' then begin
      MessageError(Format('外销合同[%s]还未批完成审批(主管),禁止使用!'+#13+'审批状态必须为"已通过"状态',[DDH]));
      Exit;
    end;
  end;
  IDs := SelCommTbl('外销合同明细','合同号='+addYH(DDH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select ID,产品编号,产品规格,产品数量,数量单位');
    Qry.SQL.Add('  FROM 外销合同明细  ');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 合同号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsPackList.RecordCount=0 then cdsPackList.Append;
      end else begin
        cdsPackList.Append;
      end;
      CPBH := GetSS(Qry,'产品编号');
      CPSL := GetFF(Qry,'产品数量');
      SampleData(cdsPackList,'产品编号',Cpbh);
      SampleData(cdsPackList,'数量',CPSL);
      WrtProductInfo(Cpbh,cdsPackList,True);
      if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.InportZXMXFromXShtMX;     //从销售合同明细中导入装箱明细
var
  DDH,HTH,IDs,Cond,CPBH:string;
  Pat,Cnt:Integer;
  CPSL:Double;
  Qry:TADOQuery;
  WxhtMustSP:Boolean;      //销售合同是否必须审批才能引用
begin
  WxhtMustSP := BillIsOpenSign('销售合同','');
  DDH := Trim(cdsMain.FieldByName('订单号').AsString);
  Cond := '订单号='+ ADDYH(DDH);
  Cnt := GetRecCount('销售合同','合同号',Cond);
  if Cnt=0 then begin
    MessageError(format('订单号%s未做销售合同，请先创建销售合同!',[DDH]));
    Exit;
  end;
  if Cnt=1 then Begin
    HTH := GetFldValue('销售合同','合同号',Cond);
  End else begin
    DDH := SelTbl('销售合同','合同号',Cond,'日期','合同号,日期,客户简称,目的港口,品名简述,业务员名称');
    if DDH='' then Exit;
  end;
  if WxhtMustSP then begin
    if GetFldValue('销售合同','签审状态','合同号='+addYH(DDH))<>'已通过' then begin
      MessageError(Format('外销合同[%s]还未批完成审批(主管),禁止使用!'+#13+'审批状态必须为"已通过"状态',[DDH]));
      Exit;
    end;
  end;
  IDs := SelCommTbl('销售合同明细','合同号='+addYH(DDH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select ID,产品编号,产品规格,数量,数量单位');
    Qry.SQL.Add('  FROM 销售合同明细  ');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 合同号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsPackList.RecordCount=0 then cdsPackList.Append;
      end else begin
        cdsPackList.Append;
      end;
      CPBH := GetSS(Qry,'产品编号');
      CPSL := GetFF(Qry,'数量');
      SampleData(cdsPackList,'产品编号',Cpbh);
      SampleData(cdsPackList,'数量',CPSL);
      WrtProductInfo(Cpbh,cdsPackList,True);
      if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.LblYQClick(Sender: TObject);
begin
  inherited;
  InportMlMXData;  //引入面料明细数据
end;

procedure TFrmDDScCTDEdtPH.LoadGridMnuClick(Sender: TObject);
begin
  inherited;
  LoadMxGridView(stSCCTD,GridType,View1);
  SetPicBoxVisible;    //设置图片展示框的可见
end;

procedure TFrmDDScCTDEdtPH.lstAttachDblClick(Sender: TObject);
var sFile:string;
begin
  inherited;
  
  sFile := DownAttachFile(lstAttach,'生产传递单',OpenNo,True);

  LockWindowUpdate(Self.Handle);
  try
    shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
  finally
    LockWindowUpdate(0);
  end;
  Self.Refresh;
end;

procedure TFrmDDScCTDEdtPH.mniD1Click(Sender: TObject);
begin
  inherited;
  if btndelattach.Enabled then btndelattach.Click;
end;

procedure TFrmDDScCTDEdtPH.mnuHGClick(Sender: TObject);
begin
  inherited;
  SetAllowSCCTDZGDataColumn;  //如果有 AllowSCCTDZGData 权限
end;

procedure TFrmDDScCTDEdtPH.N1Click(Sender: TObject);
var
  Ttl:string;
begin
  inherited;
  Ttl := Format('[%s]订单花型数量明细',[cdsMain.FieldByName('订单号').AsString]);
  PrintGridView(View1,nil,Ttl);
end;

procedure TFrmDDScCTDEdtPH.N2Click(Sender: TObject);
begin
  inherited;
  PrintBtn.Click;
end;

procedure TFrmDDScCTDEdtPH.NoBoxDblClick(Sender: TObject);
begin
  inherited;
  NoBox.Properties.ReadOnly := not NoBox.Properties.ReadOnly;
  if NoBox.Properties.ReadOnly then NoBox.Style.Color := clMoneyGreen
  else NoBox.Style.Color := clWhite;
end;

procedure TFrmDDScCTDEdtPH.OpenData(sOpenNo: string);
begin
  inherited;
  if (cdsMain.RecordCount>0) and (GetSS(cdsMain,'订单号')<>'') then begin
    ReplaceSQLSet(cdsPackList,'生产传递单号='+addYH(OpenNo));
    ReplaceSQLSet(cdsDingED,'生产传递单号='+addYH(OpenNo));
  end else begin
    ReplaceSQLSet(cdsPackList,'生产传递单号='+addYH('!@#$'));
    ReplaceSQLSet(cdsDingED,'生产传递单号='+addYH('!@#$'));
  end;
  cdsPackList.Open;
  cdsDingED.Open;
end;

procedure TFrmDDScCTDEdtPH.OpenTimerTimer(Sender: TObject);
begin
  cdsGSLX.Open;
  inherited;
  if SameText('ZTEX',DefaDataBase)=True then begin
    LblYQ.Caption := '做工要求及示例';
  end;

end;

procedure TFrmDDScCTDEdtPH.pm1AttachPopup(Sender: TObject);
begin
  inherited;
  mniD1.Enabled := btndelattach.Enabled;
end;

procedure TFrmDDScCTDEdtPH.PnlEDblClick(Sender: TObject);
begin
  inherited;
  InportMlMXData;  //引入面料明细数据
end;

procedure TFrmDDScCTDEdtPH.POPMustInPutPopup(Sender: TObject);
begin
  inherited;
  StopBatchMnu.Checked := FStopBatch;
end;


procedure TFrmDDScCTDEdtPH.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, sDef,sFile: String;
  sLst:TStrings;
  Idx:Integer;
Begin
  If Modi Then SaveBtn.Click;
  If cdsMain.Active=False Then Exit;
  if cdsPackList.IsEmpty then begin
    cdspackList.Append;
    sampleData(cdspackList,'产品名称',' ');
    if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
  end;

  AddPrnTask(MainTbl,OpenNo);
  AddPrnTask('做工要求文本行数',inttostr(BoxZGYQ.Lines.Count));
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  SetIni('中文名', cdsDtl.Name, DtlTbl, '');
  vGsMc := '';
  if cdsMain.FindField('本公司名称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  vCap := GetRptList(MainTbl,MainTbl);
  ViewReport(Self, vCap, vCap, '', MainTbl, KeyFld, OpenNo,True);
end;

procedure TFrmDDScCTDEdtPH.PrintBtnMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Pt:TPoint;
begin
  inherited;
  Pt.X := PrintBtn.Left + AutoPanel2.Left + Self.Left ;
  Pt.Y := PrintBtn.Top + AutoPanel2.Top + Self.Top ;
  Pt := ClientToScreen(Pt);
  if Button = mbRight then begin
    PopPrnMenu1.Popup(Pt.X,Pt.Y);
  end;
end;

procedure TFrmDDScCTDEdtPH.PushToBtnClick(Sender: TObject);
begin
  inherited;
  if Modi then begin
    MessageWarning('数据已经修改,请先保存数据!');
    exit;
  end;
  if MessageYesCancel('您确实要下推至面辅料计划吗?')<>mrYes then Exit;
  
  PushToMLPlanPH(OpenNo,False); //从生产传递单下推至面料计划
//  PushToFLPlan(OpenNo); //从生产传递单下推至辅料计划

end;

procedure TFrmDDScCTDEdtPH.SaveGridMnuClick(Sender: TObject);
begin
  inherited;
  SaveMxGridView(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdtPH.SelDtlMxFromFLJH(DDH: string);
var
  JHH,IDS,sHdr,sDtl:String;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  ShowError(DDH='','请先输入订单号');
  sHdr := '面料计划';
  sDtl := '面料计划明细';
  Cnt := GetRecCount(sHdr,'计划号','订单号='+addYH(DDH));
  case Cnt of
    0: begin
         MessageError('订单号'+DDH+'在"'+sHdr+'"表中没有数据.');
         Exit;
       end;
    1: begin
         JHH := GetFldValue(sHdr,'计划号','订单号='+addYH(DDH));
       end;
    else begin
      JHH := SelTbl(sHdr,'计划号','订单号='+addYH(DDH));
      if JHH='' then Exit;
    end;
  end;
  IDS := SelCommTbl(sDtl,'计划号='+addYH(JHH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From '+ sDtl);
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 计划号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsPackList.RecordCount=0 then cdsPackList.Append;
      end else begin
        cdsPackList.Append;
      end;
      CopyRecord(Qry,cdsPackList,'序号;ID');
      SampleData(cdsPackList,'数量',Qry,'计划用量');
      if GetFF(Qry,'产品数量')<>0 then SampleData(cdsPackList,'数量',Qry,'产品数量');
      
      if cdsPackList.State in [dsInsert,dsEdit] then cdsPackList.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmDDScCTDEdtPH.SelDtlMxFromMLJH(DDH: string);
var
  JHH,IDS,sHdr,sDtl:String;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  ShowError(DDH='','请先输入订单号');
  sHdr := '面料计划';
  sDtl := '面料计划明细View';
  Cnt := GetRecCount(sHdr,'计划号','订单号='+addYH(DDH));
  case Cnt of
    0: begin
         MessageError('订单号'+DDH+'在"'+sHdr+'"表中没有数据.');
         Exit;
       end;
    1: begin
         JHH := GetFldValue(sHdr,'计划号','订单号='+addYH(DDH));
       end;
    else begin
      JHH := SelTbl(sHdr,'计划号','订单号='+addYH(DDH));
      if JHH='' then Exit;
    end;
  end;
  IDS := SelCommTbl(sDtl,'计划号='+addYH(JHH));
  if IDs='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From '+ sDtl);
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 计划号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDingED.RecordCount=0 then cdsDingED.Append;
      end else begin
        cdsDingED.Append;
      end;
      CopyRecord(Qry,cdsDingED,'序号;ID');
      SampleData(cdsDingED,'数量',Qry,'下单总数量');
      SampleData(cdsDingED,'定额数',Qry,'计划用量');
      if cdsDingED.State in [dsInsert,dsEdit] then cdsDingED.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmDDScCTDEdtPH.SetAllowAddDedInoutDataColumn;   //如果有AllowAddDedInoutData权限，则开放列
Const
  EdtFld: Array[0..4] Of String = ('实际到货日期', '实际进仓数量', '实际出仓数量', '领用人', '领用日期');
var
  Idx:Integer;
  Fld:String;
  Clm:TcxGridDBColumn;
begin
  if Pos('AllowAddDedInoutData',PMenu)=0 then Exit;
  isReadOnly := False;
  ReadOnly := False;
  View6.OptionsData.Editing := True;
  for Idx := 0 to View6.ColumnCount -1 do begin
    Clm := View6.Columns[Idx];
    Clm.Options.Editing := False;
    Clm.Styles.Content := SvData.cxStyle2;
  end;
  for Idx := 0 to High(EdtFld) do begin
    Fld := EdtFld[idx];
    Clm := View6.GetColumnByFieldName(Fld);
    if Clm=nil then Continue;
    Clm.Options.Editing := True;
    Clm.Styles.Content := nil;
  end;
end;

procedure TFrmDDScCTDEdtPH.SetAllowSCCTDZGDataColumn;  //如果有 AllowSCCTDZGData 权限，则开放“柜型、货柜数量、立方数”三列
var
  hasRight:Boolean;
  Kdx,Jdx:Integer;
begin
  hasRight := Pos(UpperCase('AllowSCCTDZGData'),UpperCase(PMenu))>0;
  Kdx := View1.GetItemIndex('数量');
  View1GX.Visible := hasRight;
  View1HGSL.Visible := hasRight;
  View1LFS.Visible := hasRight;
  if hasRight and (Kdx>0) then begin
    View1GX.Index := Kdx+1;
    View1HGSL.Index := Kdx+2;
    View1LFS.Index := Kdx+3;
  end;
  if hasRight and (View1.OptionsData.Editing=False) then begin
    View1.OptionsData.Editing := True;
    for Jdx := 0 to View1.ItemCount- 1 do begin
      View1.Items[Jdx].Options.Editing := False;
    end;
    ReadOnly := False;
    View1GX.Options.Editing := True;
    View1HGSL.Options.Editing := True;
    View1LFS.Options.Editing := True;
  end;
end;

procedure TFrmDDScCTDEdtPH.SetBllLockState;
begin
  inherited;
//  SetAllowSCCTDZGDataColumn;  //如果有AllowSCCTDZGData权限
end;

procedure TFrmDDScCTDEdtPH.SetGridBtnClick(Sender: TObject);
begin
  inherited;
  SetBillMxGrid(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdtPH.SetGridMnuClick(Sender: TObject);
begin
  inherited;
  SetBillMxGrid(stSCCTD,GridType,View1);
end;

procedure TFrmDDScCTDEdtPH.SetGridType(const Value: string);
begin
  FlashTimer.Enabled := (Value='');
  if Value='' then begin    //如果没定义合同类型,全部不允许操作
    SetColor(Self,False,-1,True);
    FlashTimer.Enabled := True;
  end else begin
    if (BllState in [btReadOnly]) or (DataCanEdit(Self,GetSS(cdsMain,'业务员名称'))=False) then begin
      ReadOnly := True;
      cdsMain.DisableControls;
//      cdsDtl.DisableControls;
      SetColor(Self,False,-1,True);
    end else begin
      ReadOnly := False;
      SetColor(Self,True,-1,True);
    end;
  end;
  SaveAsBtn.Enabled := True;
  GslxBox.Enabled := True;
  LoadMxGridView(stSCCTD,Value,View1);  //根据产品类型刷新表格
  SetPicBoxVisible;    //设置图片展示框的可见

  SetAllowAddDedInoutDataColumn;   //如果有AllowAddDedInoutData权限，则开放列
  SetAllowSCCTDZGDataColumn;  //如果有AllowSCCTDZGData权限，则开放“柜型、货柜数量、立方数”三列

  if FGridType=Value then Exit;
  FGridType := Value;
end;

procedure TFrmDDScCTDEdtPH.SetPicBoxVisible;    //设置图片展示框的可见
begin
  BoxHXGTPic.Visible :=  Assigned(View1.GetColumnByFieldName('花型稿图')) and View1.GetColumnByFieldName('花型稿图').Visible;
  BoxXBTPic.Visible :=  Assigned(View1.GetColumnByFieldName('洗标图')) and View1.GetColumnByFieldName('洗标图').Visible;
  LblHXGT.Visible := BoxHXGTPic.Visible ;
  LblHXGT.Left := BoxHXGTPic.Left;
  LblHXGT.top := BoxHXGTPic.top;
  LblXBT.Visible := BoxXBTPic.Visible ;
  LblXBT.Left := BoxXBTPic.Left;
  LblXBT.top := BoxXBTPic.top;
end;


procedure TFrmDDScCTDEdtPH.SetPushColumn(canEdit: Boolean);  //设置下推相关列
var
  Idx:Integer;
  Fld,canEditFlds:string;
  Clm:TcxGridDBColumn;
  fldLst:TStrings;
begin
  if canEdit=False then Exit;

  View1.OptionsData.Editing := canEdit;
  for Idx := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[Idx].Options.Editing := not canEdit;
  end;

  canEditFlds := Get_Prop('生产传递单下推计划时可编辑字段','面料类型,用料,损耗,'+
     '缩率,门幅,颜色,面料类型,面料规格');
  fldLst := TStringList.Create;
  SetStrToList(canEditFlds,fldLst,',');
  for Idx:=0 to fldLst.Count-1 do begin
    Fld := fldLst.Strings[Idx];
    Clm := View1.CreateColumnForFieldName(Fld,True);
    Clm.Options.Editing := True;
  end;

end;

procedure TFrmDDScCTDEdtPH.SpeedButton3Click(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin
  inherited;
  if cdsPackList.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsPackList.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  if (cdsPackList.Locate('序号',toXH,[])=False) and
     (StrToIntDef(toXH,0)>0) then begin
    ReSetDataSetSort(cdsPackList);  //重新初始化序号
    Exit;
  end;

  (Sender as TSpeedButton).Enabled := False;
  cdsPackList.DisableControls;
  try
    TCustomADODataSet(cdsPackList).Sort := '';
    cdsPackList.First;
    while not cdsPackList.Eof do begin
      XH := Trim(cdsPackList.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsPackList,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsPackList,'序号',toXH);
      end;
      cdsPackList.Next;
    end;
    TCustomADODataSet(cdsPackList).Sort := '序号';
    cdsPackList.First;
    cdsPackList.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsPackList.EnableControls;
  end;
end;

procedure TFrmDDScCTDEdtPH.SpeedButton4Click(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if cdsPackList.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsPackList.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=cdsPackList.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  if (cdsPackList.Locate('序号',toXH,[])=False) and
     (StrToIntDef(toXH,0)>cdsPackList.RecordCount) then begin
    ReSetDataSetSort(cdsPackList);  //重新初始化序号
    Exit;
  end;
  (Sender as TSpeedButton).Enabled := False;
  cdsPackList.DisableControls;
  try
    TCustomADODataSet(cdsPackList).Sort := '';
    cdsPackList.First;
    while not cdsPackList.Eof do begin
      XH := Trim(cdsPackList.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsPackList,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsPackList,'序号',toXH);
      end;
      cdsPackList.Next;
    end;
    TCustomADODataSet(cdsPackList).Sort := '序号';
    cdsPackList.First;
    cdsPackList.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsPackList.EnableControls;
  end;
end;

procedure TFrmDDScCTDEdtPH.SpeedButton5Click(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin
  inherited;
  if cdsDingED.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDingED.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  if (cdsDingED.Locate('序号',toXH,[])=False) and
     (StrToIntDef(toXH,0)>0) then begin
    ReSetDataSetSort(cdsDingED);  //重新初始化序号
    Exit;
  end;

  (Sender as TSpeedButton).Enabled := False;
  cdsDingED.DisableControls;
  try
    TCustomADODataSet(cdsDingED).Sort := '';
    cdsDingED.First;
    while not cdsDingED.Eof do begin
      XH := Trim(cdsDingED.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDingED,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDingED,'序号',toXH);
      end;
      cdsDingED.Next;
    end;
    TCustomADODataSet(cdsDingED).Sort := '序号';
    cdsDingED.First;
    cdsDingED.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDingED.EnableControls;
  end;

end;

procedure TFrmDDScCTDEdtPH.SpeedButton6Click(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if cdsDingED.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDingED.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=cdsDingED.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  if (cdsDingED.Locate('序号',toXH,[])=False) and
     (StrToIntDef(toXH,0)>cdsDingED.RecordCount) then begin
    ReSetDataSetSort(cdsDingED);  //重新初始化序号
    Exit;
  end;
  (Sender as TSpeedButton).Enabled := False;
  cdsDingED.DisableControls;
  try
    TCustomADODataSet(cdsDingED).Sort := '';
    cdsDingED.First;
    while not cdsDingED.Eof do begin
      XH := Trim(cdsDingED.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDingED,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDingED,'序号',toXH);
      end;
      cdsDingED.Next;
    end;
    TCustomADODataSet(cdsDingED).Sort := '序号';
    cdsDingED.First;
    cdsDingED.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDingED.EnableControls;
  end;

end;

procedure TFrmDDScCTDEdtPH.StopBatchMnuClick(Sender: TObject);
begin
  inherited;
  FStopBatch := not FStopBatch;
end;

procedure TFrmDDScCTDEdtPH.cdsPackListBeforePost(DataSet: TDataSet);
var
  dxs,xs,sl,vCBM:Double;
  sboxSize,DDH,CPBH:string;
begin
  inherited;
  sl := GetFF(DataSet,'数量');
//  if SL=0 then begin   //如果总数量为零，从外销合同中去获取
//    DDH:=GetSS(cdsMain,'订单号');
//    CPBH := GetSS(DataSet,'产品编号');
//    SL := GetWxhtDdhCpbhSL(DDH, CPBH);  //根据订单号+产品编号获取外销合同该商的数量
//    SampleData(cdsPackList,'数量',sl);
//  end;
  dxs := GetFF(DataSet,'单箱数');
  xs := GetFF(DataSet,'箱数');
  if Trunc(sl)<>Trunc(xs*dxs) then begin
    SampleData(DataSet,'箱数','数量','单箱数',0,'/');
    sboxSize := GetSS(cdsPackList,'纸箱尺寸');
    vCBM := TranSizeToCBM(sboxSize,GetFF(cdsPackList,'箱数'));    //根据纸箱尺寸换算成体积
    SampleData(cdsPackList,'体积',vCBM,2);
  end;
end;

procedure TFrmDDScCTDEdtPH.cdsPackListNewRecord(DataSet: TDataSet);
var
  sXH:string;
begin
  inherited;
  sXH := GetNextXHNo(DataSet,4);
  SampleData(DataSet,'生产传递单号',OpenNo);
  SampleData(DataSet,'序号',sXH);
end;

procedure TFrmDDScCTDEdtPH.VaildXbBh(XbBh: string);
var
  Qry:TADOQuery;
  PicFld:string;
begin
  PicFld := '洗标图';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Text := 'Select * From 产品表花型图片库 ';
    Qry.SQL.Add('Where 花型编号='+addYH(XbBh));
    Qry.SQL.Add('   Or 花型中文名称='+addYH(XbBh));
    Qry.SQL.Add('   Or 花型英文名称='+addYH(XbBh));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if Qry.FieldByName('花型图片').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'花型图片');
      end else
      if Qry.FieldByName('产品图1').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'产品图1');
      end else
      if Qry.FieldByName('产品图2').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'产品图2');
      end else
      if Qry.FieldByName('彩卡图').IsNull=False then begin
        SampleData(cdsDtl,PicFld,Qry,'彩卡图');
      end;
      SampleData(cdsDtl,'洗标',Qry,'花型中文名称');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.ValidKHDDH(DDH: string);   //获取客户订单号的相关数据
var
  Qry:TADOQuery;
  sID,sOpenNo:string;
begin
  OpenNo:=DDH;
  sID := GetSS(cdsMain,'ID');
  if sID='' then sID:='0';
  if isNew=True then begin
    if FldValueExist('生产传递单','订单号',DDH,'ID<>'+sID)=True then begin
      sOpenNo := GetNextMaxNo('生产传递单','生产传递单号',DDH+'-',1);
      OpenNo := sOpenNo;
    end;
    ReplaceSQLSet(cdsPackList,'生产传递单号='+addYH(OpenNo));
    ReplaceSQLSet(cdsDingED,'生产传递单号='+addYH(OpenNo));
    cdsPackList.Open;
    cdsDingED.Open;
  end;

  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * from 订单号表 Where 订单号=' + AddYH(DDH);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsMain,'订单号',Qry,'订单号');
      SampleData(cdsMain,'客户订单号',Qry,'客户订单号');
      SampleData(cdsMain,'下单人',Qry,'业务员名称');
      SampleData(cdsMain,'产品名称',Qry,'产品名称');
      SampleData(cdsMain,'总数量',Qry,'数量');
      SampleData(cdsMain,'下单日期',Qry,'下单日期');
      SampleData(cdsMain,'交货日期',Qry,'工厂交期');
      SampleData(cdsMain,'理单人员',Qry,'理单人员');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

procedure TFrmDDScCTDEdtPH.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportBtn.Click;
end;

procedure TFrmDDScCTDEdtPH.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportBtn.Click;
end;

procedure TFrmDDScCTDEdtPH.View1FocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  GridFocusField:=AFocusedItem.DataBinding.FilterFieldName;   //表格当前焦点字段
end;

procedure TFrmDDScCTDEdtPH.View1HXBHHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
  if CtrlisDown=False then Exit;
  if FStopBatch then Exit; //禁止批量复制
  if (Sender is TcxGridDBColumn) then begin
    Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
  end else begin
    Exit;
  end;
  Grid := (Sender as TcxGridDBColumn).GridView as TcxGridDBTableView;
  Dt := Grid.DataController.DataSet;
  if not (Assigned(Dt) and Dt.Active) then Exit;
  if Dt.FindField(Fld) = nil then Exit;
  if MessageDlg('此操作将批量填写[' + Fld +
    '],您确实想批量填写吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes
    then Exit;
  Mark := Dt.GetBookmark;
  Grid.BeginUpdate;
  try
    Dt.First;
    Oldss := '';
    dType := Dt.FieldByName(Fld).DataType;
    while not Dt.Eof do begin
      case dType of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            if StrToFloatDef(ss, 0) <> 0 then begin
              Oldss := ss;
            end;
            if StrToFloatDef(ss, 0) = 0 then begin
              SampleData(Dt, Fld, OLDss);
            end;
          end
      else begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          if (ss <> '') then begin
            Oldss := ss;
          end;
          if (ss = '') then begin
            SampleData(Dt, Fld, OLDss);
          end;
        end;
      end;
      Dt.Next;
    end;
    if Dt.BookmarkValid(Mark) and (Dt.RecordCount > 0) then
      Dt.GotoBookmark(Mark)
    else
      Dt.First;
  finally
    Grid.EndUpdate;
  end;

end;

procedure TFrmDDScCTDEdtPH.View1XBPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  XbBh:string;
begin
  inherited;
  XbBh := SelHxPic('水洗标');
  VaildXbBh(XbBh);
end;

procedure TFrmDDScCTDEdtPH.View1XBPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  VaildXbBh(VarToStr(DisplayValue));
end;

procedure TFrmDDScCTDEdtPH.View3Color1HeaderClick(Sender: TObject);
var
  Col:TcxGridDBColumn;
  sCap,NewCap, sFld:string;
  Qry:TADOQuery;
begin
  if CtrlisDown=False then Exit;
  inherited;
  if not (Sender is TcxGridDBColumn) then Exit;
  Col := (Sender as TcxGridDBColumn);
  sCap := Col.Caption;
  NewCap := sCap;
  if InputQuery('修改标题','列标题',NewCap)=False then Exit;
  if NewCap=sCap then Exit;
  sFld := Col.DataBinding.FieldName;

  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Add('Select * From 生产传递单列标题表 ');
  Qry.SQL.Add('Where 生产传递单号='+AddYH(OpenNo));
  Qry.SQL.Add('  and 颜色字段='+addYH(sFld) );
  try
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'生产传递单号',OpenNo);
      SampleData(Qry,'颜色字段',sFld);
    end;
    SampleData(Qry,'字段标题',NewCap);
    Qry.CheckBrowseMode;
    Col.Caption := NewCap;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdtPH.View5BoxSizePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sboxSize:string;
  vCBM:Double;
begin
  inherited;
  sboxSize := VariantAsString(DisplayValue);
  SampleData(cdsPackList,'纸箱尺寸',sboxSize);
  vCBM := TranSizeToCBM(sboxSize,GetFF(cdsPackList,'箱数'));    //根据纸箱尺寸换算成体积
  SampleData(cdsPackList,'体积',vCBM,2);
end;

procedure TFrmDDScCTDEdtPH.View5ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  Grid_Style.SaveGridStyle(Sender);   //保存表格格式
end;

procedure TFrmDDScCTDEdtPH.View5ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  Grid_Style.SaveGridStyle(Sender);   //保存表格格式
end;

procedure TFrmDDScCTDEdtPH.View5CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsPackList,True);
end;

procedure TFrmDDScCTDEdtPH.View5CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Cpbh:string;
begin
  inherited;
  Cpbh:= VariantAsString(DisplayValue);
  SampleData(cdsPackList,'产品编号',Cpbh);
  WrtProductInfo(Cpbh,cdsPackList,True);
end;

procedure TFrmDDScCTDEdtPH.View5MxSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '单箱数';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsPackList,Fld,vv);
  SampleData(cdsPackList,'数量','单箱数','箱数',0,'*');
end;

procedure TFrmDDScCTDEdtPH.View5SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
  vCBM:Double;
  sboxSize:string;
begin
  inherited;
  Fld := '数量';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsPackList,Fld,vv);
  SampleData(cdsPackList,'箱数','数量','单箱数',0,'/');

  sboxSize := GetSS(cdsPackList,'纸箱尺寸');
  vCBM := TranSizeToCBM(sboxSize,GetFF(cdsPackList,'箱数'));    //根据纸箱尺寸换算成体积
  SampleData(cdsPackList,'体积',vCBM,2);

end;

procedure TFrmDDScCTDEdtPH.View5XiangShuPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
  vCBM:Double;
  sboxSize:string;
begin
  inherited;
  Fld := '箱数';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsPackList,Fld,vv);
  SampleData(cdsPackList,'数量','单箱数','箱数',0,'*');

  sboxSize := GetSS(cdsPackList,'纸箱尺寸');
  vCBM := TranSizeToCBM(sboxSize,GetFF(cdsPackList,'箱数'));    //根据纸箱尺寸换算成体积
  SampleData(cdsPackList,'体积',vCBM,2);
end;

procedure TFrmDDScCTDEdtPH.View6ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  Grid_Style.SaveGridStyle(Sender);   //保存表格格式
end;

procedure TFrmDDScCTDEdtPH.View6ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  Grid_Style.SaveGridStyle(Sender);   //保存表格格式
end;

procedure TFrmDDScCTDEdtPH.View6CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDingED,True);
end;

procedure TFrmDDScCTDEdtPH.View6CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Cpbh:string;
begin
  inherited;
  Cpbh:= VariantAsString(DisplayValue);
  SampleData(cdsDingED,'产品编号',Cpbh);
  WrtProductInfo(Cpbh,cdsDingED,True);
end;

procedure TFrmDDScCTDEdtPH.View6GYSPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient('客户简称',2,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  if CID='' then Exit;
  SampleData(cdsDingED,'供应商',CID);

end;

function PushToMLPlanPH(Scctdh:string;AddBaiPei:Boolean=False):Boolean;   //从生产传递单下推至面料计划
var
  CtdM,ctdMx:TADOQuery;
  JhM,JhMx:TADOQuery;
  NewJhh,DefaLeft:string;
  CPmll,PByl:Double;
  MLLX,CPMc,CpGG,MF,YS:string;
begin
  DefaLeft := 'ML'+FormatDateTime('yymm',Date);

  CtdM := TADOQuery.Create(nil);
  CtdMX := TADOQuery.Create(nil);
  JhM := TADOQuery.Create(nil);
  JhMX := TADOQuery.Create(nil);
  try
    CtdM.Connection := SvData.ADOC;
    CtdMX.Connection := SvData.ADOC;
    JhM.Connection := SvData.ADOC;
    JhMX.Connection := SvData.ADOC;

    JhM.SQL.Text := 'Select * From 面料计划 ';
    JhM.SQL.Add('Where 来源传递单号='+addYH(Scctdh));
    JhM.Open;
    NewJhh := GetSS(JhM,'计划号','');
    if NewJhh='' then begin
      NewJhh := GetNextMaxNo('面料计划','计划号',DefaLeft,4);
    end;
    if JhM.Active then JhM.Close;

    CtdM.SQL.Text := 'Select * From 生产传递单 ';
    CtdM.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Text := 'Select * From 生产传递单明细 ';
    ctdMx.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Add('Order By 序号 ');

    JhM.SQL.Text := 'Select * From 面料计划 ';
    JhM.SQL.Add('Where 计划号='+addYH(NewJhh));
    JhMX.SQL.Text := 'Select * From 面料计划明细 ';
    JhMX.SQL.Add('Where 计划号='+addYH(NewJhh));

    CtdM.Open;
    ctdMx.Open;
    JhM.Open;
    JhMx.Open;
    Assert(JhM.RecordCount<=1,'错误:出现意外,已经存在多条面料计划号['+newJhh+']');
    if JhM.RecordCount=0 then begin
      JhM.Append;
    end;
    JhMx.First;
    while not JhMx.Eof do JhMx.Delete;
    
    SampleData(JhM,'计划号',NewJhh);
    SampleData(JhM,'订单号',CtdM,'订单号');
    SampleData(JhM,'日期',Date);
    SampleData(JhM,'部门编号',PbmBh);
    SampleData(JhM,'部门名称',Pbmmc);
    SampleData(JhM,'业务员编号',PuserId);
    SampleData(JhM,'业务员名称',PuserName);
    SampleData(JhM,'使用人员',PUseMans);
    SampleData(JhM,'提交',True);
    SampleData(JhM,'来源传递单号',Scctdh);
    if JhM.State in [dsInsert,dsEdit] then JhM.Post;

    //面料用量(色坯)=用料 X 数量 X 损耗(3%);
    //坯布用量(白坯)=面料用量(色坯) X (缩率+100)/100;

    if AddBaiPei=True then begin
      //计算白坯用量 (不含颜色)
      ctdMx.First;
      while not ctdMx.Eof do begin
        MLLX := GetSS(ctdMx,'面料类型');
        CPMc := GetSS(ctdMx,'花型中文名称','-');
        CpGG := GetSS(ctdMx,'面料规格','-');
        MF :=  GetSS(ctdMx,'门幅','-');
        if MLLX='' then begin
          MLLX := CPMc;
          MessageWarning(Format('请输入产品[%s]的面料类型!',[CPMc]));
        end;

        CPmll{面料用量(色坯)} := GetFF(ctdMx,'用料') * GetFF(ctdMx,'数量') * ((GetFF(ctdMx,'损耗')+100) / 100) ;
        PByl{坯布用量(白坯)} := CPmll * (GetFF(ctdMx,'缩率')+100)/100;

        if JhMx.Locate('工序;产品名称;产品规格;门幅',VarArrayOf(['白坯',MLLX,CpGG,MF]),[loCaseInsensitive])=False then begin
          JhMx.Append;
          SampleData(JhMx,'计划号',NewJhh);
          SampleData(JhMx,'序号',GetNext_XHNO(JhMx,'序号',4));
          SampleData(JhMx,'产品编号',ctdMx,'产品编号');
          SampleData(JhMx,'工序','白坯');
          SampleData(JhMx,'产品名称',MLLX);
          SampleData(JhMx,'产品规格',CPGG);
          SampleData(JhMx,'门幅',MF);
        end;
        //计划用量;坯布需用量
        SampleData(JhMx,'计划用量',PByl+GetFF(JhMx,'计划用量'),0);    //累加
        if JhMx.State in [dsInsert,dsEdit] then JhMx.Post;
        ctdMx.Next;
      end;
    end;

    //计算面料用量(含颜色,同时计算白坯用量)
    ctdMx.First;
    while not ctdMx.Eof do begin
      CPMc := GetSS(ctdMx,'花型中文名称','-');
      YS :=  GetSS(ctdMx,'颜色','-');
      MF :=  GetSS(ctdMx,'门幅','-');
      MLLX := GetSS(ctdMx,'面料类型','-');
      CpGG := GetSS(ctdMx,'面料规格','-');
      if (MLLX='-') or (MLLX='') then begin
        MLLX := '-';
        MessageWarning(Format('请输入产品[%s]的面料类型!',[CPMc]));
      end;

      CPmll{面料用量(色坯)} := GetFF(ctdMx,'用料') * GetFF(ctdMx,'数量') * ((GetFF(ctdMx,'损耗')+100) / 100) ;
      PByl{坯布用量(白坯)} := CPmll * (GetFF(ctdMx,'缩率')+100)/100;

      if JhMx.Locate('工序;产品名称;颜色;门幅;面料类型;产品规格',VarArrayOf(['染色',CPMc,YS,MF,MLLX,CpGG]),[loCaseInsensitive])=False then begin
        JhMx.Append;
        SampleData(JhMx,'计划号',NewJhh);
        SampleData(JhMx,'序号',GetNext_XHNO(JhMx,'序号',4));
        SampleData(JhMx,'产品编号',ctdMx,'产品编号');
        SampleData(JhMx,'工序','染色');
        SampleData(JhMx,'产品名称',CPMc);
        SampleData(JhMx,'颜色',YS);
        SampleData(JhMx,'门幅',MF);
        SampleData(JhMx,'面料类型',MLLX);
        SampleData(JhMx,'产品规格',CPGG);
        SampleData(JhMx,'生产传递单明细ID',ctdMx,'ID');
      end;
      //计划用量;坯布需用量
      SampleData(JhMx,'计划用量',CPmll+GetFF(JhMx,'计划用量'),0);    //累加
      SampleData(JhMx,'坯布需用量',PByl+GetFF(JhMx,'坯布需用量'),0);
      if JhMx.State in [dsInsert,dsEdit] then JhMx.Post;
      ctdMx.Next;
    end;
    SampleData(CtdM,'计划号',NewJhh);
    if CtdM.State in [dsInsert,dsEdit] then CtdM.Post;
    OpenMLJHEdt(NewJhh);
  finally
    CtdM.Free;
    CtdMX.Free;
    JhM.Free;
    JhMX.Free;
  end;   
end;

function PushToFLPlanPH(Scctdh:string):Boolean;   //从生产传递单下推至辅料计划
var
  CtdM,ctdMx:TADOQuery;
  JhM,JhMx:TADOQuery;
  NewJhh,DefaLeft:string;
  CPmll,PByl:Double;
  CPMc,CpGG,MF:string;
begin
  DefaLeft := 'FL'+FormatDateTime('yymm',Date);

  CtdM := TADOQuery.Create(nil);
  CtdMX := TADOQuery.Create(nil);
  JhM := TADOQuery.Create(nil);
  JhMX := TADOQuery.Create(nil);
  try
    CtdM.Connection := SvData.ADOC;
    CtdMX.Connection := SvData.ADOC;
    JhM.Connection := SvData.ADOC;
    JhMX.Connection := SvData.ADOC;
    CtdM.SQL.Text := 'Select * From 生产传递单 ';
    CtdM.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Text := 'Select * From 生产传递单明细 ';
    ctdMx.SQL.Add('Where 生产传递单号='+addYH(Scctdh));
    ctdMx.SQL.Add('Order By 序号 ');
    NewJhh := GetNextMaxNo('辅料计划主表','计划号',DefaLeft,4);
    JhM.SQL.Text := 'Select * From 辅料计划主表 ';
    JhM.SQL.Add('Where 计划号='+addYH(NewJhh));
    JhMX.SQL.Text := 'Select * From 辅料计划明细 ';
    JhMX.SQL.Add('Where 计划号='+addYH(NewJhh));

    CtdM.Open;
    ctdMx.Open;
    JhM.Open;
    JhMx.Open;
    Assert(JhM.IsEmpty,'错误:出现意外,已经存在辅料计划号['+newJhh+']');
    JhM.Append;
    SampleData(JhM,'计划号',NewJhh);
    SampleData(JhM,'订单号',CtdM,'订单号');
    SampleData(JhM,'日期',Date);
    SampleData(JhM,'部门编号',PbmBh);
    SampleData(JhM,'部门名称',Pbmmc);
    SampleData(JhM,'业务员编号',PuserId);
    SampleData(JhM,'业务员名称',PuserName);
    SampleData(JhM,'使用人员',PUseMans);
    SampleData(JhM,'提交',True);
    SampleData(JhM,'来源传递单号',Scctdh);
    if JhM.State in [dsInsert,dsEdit] then JhM.Post;

    //先计算用料量
    ctdMx.First;
    while not ctdMx.Eof do begin
      //用料 X 数量 X 损耗(3%) = 成品面料量 X 缩率 = 坯布用量
      CPmll := GetFF(ctdMx,'用料') * GetFF(ctdMx,'数量') * (GetFF(ctdMx,'损耗') / 100) ;
      PByl := CPmll * GetFF(ctdMx,'缩率');
      SampleData(CtdMx,'成品面料量',CPmll,2);
      SampleData(CtdMx,'坯布用量',PByl,2);
      if ctdMx.State in [dsInsert,dsEdit] then ctdMx.Post;
      CPMc := GetSS(ctdMx,'花型中文名称');
      CpGG := GetSS(ctdMx,'产品规格');
      MF :=  GetSS(ctdMx,'门幅');
      if JhMx.Locate('产品名称;产品规格;门幅',VarArrayOf([CPMc,CpGG,MF]),[loCaseInsensitive])=False then begin
        JhMx.Append;
        SampleData(JhMx,'计划号',NewJhh);
        SampleData(JhMx,'序号',GetNext_XHNO(JhMx,'序号',4));
        SampleData(JhMx,'产品编号',ctdMx,'产品编号');
        SampleData(JhMx,'工序','白坯');
        SampleData(JhMx,'产品名称',CPMc);
        SampleData(JhMx,'产品规格',CPGG);
        SampleData(JhMx,'门幅',MF);
      end;
      SampleData(JhMx,'坯布需用量',PByl+GetFF(JhMx,'坯布需用量'),0);
      if JhMx.State in [dsInsert,dsEdit] then JhMx.Post;
      ctdMx.Next;
    end;
    SampleData(CtdM,'计划号',NewJhh);
    if CtdM.State in [dsInsert,dsEdit] then CtdM.Post;
    OpenMLJHEdt(NewJhh);
  finally
    CtdM.Free;
    CtdMX.Free;
    JhM.Free;
    JhMX.Free;
  end;   
end;


end.
