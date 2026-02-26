unit BaseMng_Frm;

interface

uses            
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, BaseMng0_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCheckBox, cxCurrencyEdit,
  cxBlobEdit, siComp, siLngLnk, RM_dset, RM_dbset, ADODB, cxSplitter,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, Buttons,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  RXCtrls, AutoPnl, cxGridCustomPopupMenu, cxGridPopupMenu, cxImage, cxDBEdit,
  Menus, cxGridExportLink, TypePublic, cxLookAndFeelPainters, Clipbrd;

type
  TFrmBaseMng = class(TFrmBaseMng0)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Bevel1: TBevel;
    BmBtn: TSpeedButton;
    GbBtn: TSpeedButton;
    KHBtn: TSpeedButton;
    YeaBtn: TSpeedButton;
    Bevel2: TBevel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Vst: TVirtualStringTree;
    AutoPanel3: TAutoPanel;
    PnlTool: TAutoPanel;
    AddBtn: TBitBtn;
    EdtBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExtBtn: TBitBtn;
    MsgPnl: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    BllLst: TADOQuery;
    dsBllLst: TDataSource;
    siLangLinked1: TsiLangLinked;
    OpenTimer: TTimer;
    cxGridPopupMenu1: TcxGridPopupMenu;
    CateBtn: TSpeedButton;
    CpmcBtn: TSpeedButton;
    cxDBImage1: TcxDBImage;
    Splitter1: TSplitter;
    GCBtn: TSpeedButton;
    GridSaveMenu: TPopupMenu;
    SaveGridStyleMnu: TMenuItem;
    LoadGridStyleMnu: TMenuItem;
    GridSplitN1: TMenuItem;
    ClearGridStyleMnu: TMenuItem;
    ReCreateStyleMnu: TMenuItem;
    DataPopupMenu1: TPopupMenu;
    MnuSetOK: TMenuItem;
    MnuSetNO: TMenuItem;
    mnuN3spc1: TMenuItem;
    MnuOnly1: TMenuItem;
    MnuOnly2: TMenuItem;
    MnuAll: TMenuItem;
    mnuN1spc1: TMenuItem;
    MnuExportXLS: TMenuItem;
    TreePopupMenu: TPopupMenu;
    refehDataMnu: TMenuItem;
    LblFS: TLabel;
    GoBtn: TSpeedButton;
    PnlTimeCount: TAutoPanel;
    imgChkGraph: TImage;
    chkDtlMx: TcxCheckBox;
    mnuN2spc1: TMenuItem;
    mnuShowMx: TMenuItem;
    Lv2: TcxGridLevel;
    ViewMx: TcxGridDBTableView;
    N1: TMenuItem;
    MnuPrnGrid: TMenuItem;
    procedure OpenTimerTimer(Sender: TObject);
    procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure VstCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
    procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType; var CellText: WideString);
    procedure VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ExtBtnClick(Sender: TObject);
    procedure BmBtnClick(Sender: TObject);
    procedure VstInitNode(Sender: TBaseVirtualTree; ParentNode,
      Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
    procedure FormCreate(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure BllLstAfterOpen(DataSet: TDataSet);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DelBtnClick(Sender: TObject);
    procedure SaveGridStyleMnuClick(Sender: TObject);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ClearGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure DataPopupMenu1Popup(Sender: TObject);
    procedure MnuSetOKClick(Sender: TObject);
    procedure MnuSetNOClick(Sender: TObject);
    procedure MnuOnly1Click(Sender: TObject);
    procedure MnuExportXLSClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure refehDataMnuClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure GoBtnClick(Sender: TObject);
    procedure PnlTimeCountDblClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chkDtlMxClick(Sender: TObject);
    procedure mnuShowMxClick(Sender: TObject);
    procedure ViewMxCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure MnuPrnGridClick(Sender: TObject);
    procedure ViewMxColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure ViewMxColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure ViewMxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FMainTblName:string;
    FBllName:string;  //单据名称
    FLstFields:string;  //列表的字段
    FisSelMode:Boolean;      //是否是选择模式
    procedure SetLstFields(Value:string);
    function GetLstFields():string;
    procedure SetCateBtnVisible;   //设置分类按钮的可见性
    procedure SetRealMainTbl;  //设置RealMainTbl对应的表名
    procedure AutoSetGridFooter;
    function GetBackMons: Integer;
    procedure SetBackMons(const Value: Integer);   //自动设置表格的汇总行
    procedure SetMainTblName(const Value:string);
    procedure SetisSelMode(const Value:Boolean);
    function GetBllName():string;
    procedure SetBllName(const Value:string);
  public
    { Public declarations }
    MYDocType:string;     //单据类型，如：入库单，出库单，委外加工入库，委外加工出库，退货单
    FBackMons:Integer;
    FShowType:Integer;  //显示类型
    FShowTypeField:string;  //区分FShowType内容的字段,默认为完成
    FTyp: Integer; //分组的类型
    FOldCond:string;
    DeptFldName:string;   //部门字段的名称
    YWYFldName:string;    //业务员字段的名称
    KeyField:string;   //主键关键字段
    RQFldName:string;     //日期字段
    LBFldName:string;     //类别字段名称;默认为"类别"
    KHJCFldName:string;   //客户的字段名;默认"客户简称"
    GCJCFldName:string;   //工厂简称字段名
    DelTblList:string;  //删除时所渗及的表,用;分隔
    RealMainTbl:string;  //真正的对应主表
    OrderByField:string;  //打开时默认的排序字段与规则 //如何 订单号 ASC
    MustReOpenLstData:Boolean;  //是否需要重新打开BllLst的数据
    LastOpenNO:string;     //最后打开的单据号码
    FDtlViewName:string;   //显示明细数据的视图名称

    FcdsBllMx:TADOQuery;    //显示明细数据的数据集
    FdsBllMx:TDataSource;   //显示明细数据的数据源

    function GetShowTypeFld():string;   //返回区分FShowType内容的字段,默认为完成
    Procedure setGridLinkMnu; virtual;  //根据主表是否有"完成"字段设定表格弹出菜单
    Function GetViewCond(addWhere: Boolean = True):String; virtual; //获取查询条件
    Function GetViewCondAdv():String; virtual; //获取扩展查询条件
    function GetDtlViewName():string; virtual;
    procedure SetDtlViewName(const value:string); virtual;
    function GetcdsBllMx():TADOQuery; virtual;
    function GetdsBllMx():TDataSource; virtual;
    function GetQStateColor(qsState:string):TColor; virtual; //根据签审状态返回要显示的颜色

    Procedure OpenAllData; virtual;//打开所有的数据
    procedure OpenCdsBll; virtual; //打开主列表数据
    procedure OpenCdsBllMx; virtual; //打开明细数据

    Procedure InitTree;       virtual; //刷新树
    Procedure InitTreeByBm;   virtual; //按部门分组     FTyp:=1
    Procedure InitTreeByGb;   virtual; //按国别分组     FTyp:=2
    Procedure InitTreeByKHJC; virtual; //按客户分组  FTyp:=3
    Procedure InitTreeByYea;  virtual; //按年月分组    FTyp:=4
    Procedure InitTreeByCate; virtual; //按类别分组      FTyp:=5
    Procedure InitTreeByPrd;  virtual; //按贸易产品分组  FTyp:=6
    Procedure InitTreeByGC;   virtual; //按工厂分组
    procedure GotoLastOpenNO; //定位至最后打开的单据号码

    Procedure OpenBmData(BmMc, YhMc: String); //打开部门数据
    Procedure OpenGbData(Gb: String); //打开国别数据
    Procedure OpenKHData(KHJC: String); //打开客户数据
    Procedure OpenYeaData(Yea, Mon: String); //打开年度数据
    Procedure OpenCateData(Cate: String);  //根据类别打开数据
    Procedure OpenCpmcData(Cpmc: String);  //根据产品名称打开数据
    Procedure OpenGCData(GCJC: String); //打开客户数据
    procedure SetORAddWCColumn;  //设置或增加完成列

    procedure OnDelRecord(KeyIDs:string); virtual;  //当前执行删除时执行的操作
    procedure AfterRePosPanelToolBtn;  virtual;    //重新排版顶部工具按钮的位置后执行的事件
    procedure rePosToolBtn; virtual;        //重新排版顶部工具按钮的位置
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); virtual;  //打开单据
    procedure UpdateCurrentRecord(sID:string); virtual;  //更新当前记录，sID=''时，默认是当前记录
    procedure DelInvalidColumn; //删除表格中无效的字段

    property LstFields:string read GetLstFields write SetLstFields;
    property BackMons:Integer read GetBackMons write SetBackMons;
    property MainTblName:string read FMainTblName write SetMainTblName;   //主表名称
    property BllName:string read GetBllName write SetBllName;
    property isSelMode:Boolean read FisSelMode write SetisSelMode;

    property DtlViewName:string read GetDtlViewName write SetDtlViewName;
    property cdsBllMx:TADOQuery read GetcdsBllMx;
    property dsBllMx:TDataSource read GetdsBllMx;
  end;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

function BaseMngSel(FormClass: TFormClass; Var Fm):string; //打开选择窗口

var
  FrmBaseMng: TFrmBaseMng;

implementation

uses
  Sv_Data, MyPublic, DateUtils, DelTblFunc, DsetOpr, Values, TimeHistory, Sign_unit, PrintGrid;

{$R *.dfm}

{ TFrmBaseMng }

function BaseMngSel(FormClass: TFormClass; Var Fm):string; //打开选择窗口
Var
  Child: TForm;
  SelNo:string;
Begin
  SelNo:='';
  Child := TForm(FormClass.NewInstance);
  TForm(fm) := Child;
  Child.Create(Application.MainForm);
  if Child is TFrmBaseMng then begin
    TFrmBaseMng(Child).isSelMode := True;
  end;
  Child.ShowModal;
  if Child is TFrmBaseMng then begin
    SelNo := TFrmBaseMng(Child).LastOpenNO;
  end;
  Result := SelNo;
  Child.Free;
End;


procedure TFrmBaseMng.SaveGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmBaseMng.SetBackMons(const Value: Integer);
begin
  if FBackMons=Value then Exit;
  FBackMons:= Value;
end;

function TFrmBaseMng.GetBllName: string;
var
  sName:string;
begin
  sName := FBllName;
  if sName='' then sName := FMainTblName;
  Result := sName;
end;

function TFrmBaseMng.GetcdsBllMx: TADOQuery;
begin
  if Assigned(FcdsBllMx)=False then begin
    FcdsBllMx:=CreateAdoQ();
  end;
  Result:=FcdsBllMx;
end;

function TFrmBaseMng.GetdsBllMx: TDataSource;
begin
  if Assigned(FdsBllMx)=False then begin
    FdsBllMx:=TDataSource.Create(Self);
    FdsBllMx.DataSet:=cdsBllMx;
  end;
  Result:=FdsBllMx;
end;

procedure TFrmBaseMng.SetBllName(const Value: string);
var
  sValue:string;
begin
  sValue:=Value;
  if Pos('(',Value)>0 then begin
    sValue := Copy(Value,1,Pos('(',Value)-1);
  end;
  if FBllName<>sValue then FBllName:=sValue;
  if FBllName<>'' then begin
    BillIsOpenSubmit(FBllName,'');
  end;
end;

procedure TFrmBaseMng.SetCateBtnVisible;    //设置分类按钮的可见性
var
  Qry:TADOQuery;
  BtnLeft:Integer;
begin
  if MainTblName='' then begin
    raise Exception.Create('主表名称还没有定义');
  end;
  if KHJCFldName='' then KHJCFldName := '客户简称';
  if DeptFldName='' then DeptFldName := '部门名称';
  if YWYFldName='' then  YWYFldName  := '业务员名称';

  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select Top 0 * From '+MainTblName;
    Qry.Open;
    BmBtn.Visible := Assigned(Qry.FindField(DeptFldName));
    GbBtn.Visible := Assigned(Qry.FindField('国别'));
    YeaBtn.Visible := Assigned(Qry.FindField(RQFldName));
    KHBtn.Visible := Assigned(Qry.FindField(KHJCFldName));
    GCBtn.Visible := Assigned(Qry.FindField(GCJCFldName));
    CateBtn.Visible := Assigned(Qry.FindField(LBFldName));
    CpmcBtn.Visible := Assigned(Qry.FindField('产品名称'));

    BtnLeft := BmBtn.Left;
    if BmBtn.Visible then BtnLeft := BtnLeft + BmBtn.Width + 2 ;
    if GbBtn.Visible then begin
      GbBtn.Left := BtnLeft ;
      BtnLeft := BtnLeft + GbBtn.Width + 2 ;
    end;
    if YeaBtn.Visible then begin
      YeaBtn.Left := BtnLeft ;
      BtnLeft := BtnLeft + YeaBtn.Width + 2 ;
    end;
    if KHBtn.Visible then begin
      KHBtn.Left := BtnLeft ;
      BtnLeft := BtnLeft + KHBtn.Width + 2 ;
    end;
    if GCBtn.Visible then begin
      GCBtn.Left := BtnLeft ;
      BtnLeft := BtnLeft + GCBtn.Width + 2 ;
    end;
    if CateBtn.Visible then begin
      CateBtn.Left := BtnLeft ;
      BtnLeft := BtnLeft + CateBtn.Width + 2 ;
    end;
    if CpmcBtn.Visible then begin
      CpmcBtn.Left := BtnLeft ;
//      BtnLeft := BtnLeft + CpmcBtn.Width + 2 ;
    end;
  finally
    Qry.Free;
  end;
end;

function TFrmBaseMng.GetDtlViewName: string;
var
  sDtlView:string;
begin
  sDtlView:=FDtlViewName;
  if sDtlView>'' then begin
    Result:=sDtlView;
    Exit;
  end;
  sDtlView:=StringReplace(MainTblName,'明细View','',[rfReplaceAll, rfIgnoreCase]);
  sDtlView:=StringReplace(sDtlView,'View','',[rfReplaceAll, rfIgnoreCase]);
  sDtlView:=StringReplace(sDtlView,'主表','',[rfReplaceAll, rfIgnoreCase]);
  sDtlView:=sDtlView+'明细View';
  if TblExist(sDtlView)=True then begin
    FDtlViewName:=sDtlView;
    Result:=sDtlView;
  end else begin
    Result:='';
  end;
end;

procedure TFrmBaseMng.SetDtlViewName(const value: string);
begin
  if FDtlViewName<>Value then begin
    FDtlViewName:=value;
  end;
end;

procedure TFrmBaseMng.setGridLinkMnu;  //根据主表是否有"完成"字段设定表格弹出菜单
begin
  SetRealMainTbl;  //设置RealMainTbl对应的表名
  if TblExistFld(RealMainTbl,GetShowTypeFld())=True then begin
    View1.PopupMenu := DataPopupMenu1;
  end;
end;

procedure TFrmBaseMng.SetisSelMode(const Value: Boolean);
begin
  if FisSelMode<>Value then begin
    FisSelMode := Value;
  end;
  if FisSelMode then begin
    AddBtn.Visible := False;
    DelBtn.Visible := False;
    EdtBtn.Caption := '确认(&O)';
  end else begin
    AddBtn.Visible := True;
    DelBtn.Visible := True;
    EdtBtn.Caption := '编辑';
  end;

end;

procedure TFrmBaseMng.SetLstFields(Value: string);
begin
  if FLstFields=Value then Exit;
  if MyPos('打印',Value,',')=0 then Begin
    if TblExistFld(MainTblName,'打印') then begin
      Value:=Value+',打印';
    end;
  End;
  if MyPos('提交',Value,',')=0 then Begin
    if TblExistFld(MainTblName,'提交') then begin
      Value:=Value+',提交';
    end;
  End;
  if MyPos('签审状态',Value,',')=0 then Begin
    if TblExistFld(MainTblName,'签审状态') then begin
      Value:=Value+',签审状态';
    end;
  End;
  if SameText('珍妮',PUserName)=True then begin
    if Pos('TOP ',Value)=0 then begin
      Value:='TOP 5 '+Value;
    end;
  end;
  FLstFields := Value;
end;

procedure TFrmBaseMng.SetMainTblName(const Value: string);
var
  sFld:string;
begin
  if FMainTblName=Value then Exit;
  FMainTblName := Value;

  sFld:=GetShowTypeFld;
  if TblxType(FMainTblName)='U' then begin
    if TblExistFld(FMainTblName,sFld)=False then begin
      DSQL.Text:=Format('ALTER TABLE %s ADD %s bit null ',[FMainTblName,sFld]);
      RunSQL(DSQL);
    end;
  end;

end;

procedure TFrmBaseMng.SetORAddWCColumn;  //设置或增加完成列
var
  wcFld:string;
  clm:TcxGridDBColumn;
begin
  wcFld:=GetShowTypeFld;
  if BllLst.Active=False then Exit;
  if BllLst.FindField(wcFld)=nil then Exit;
  clm :=View1.GetColumnByFieldName(wcFld);
  if clm=nil then begin
    clm:=View1.CreateColumnForFieldName(wcFld,False);
  end;
  clm.PropertiesClass := TcxCheckBoxProperties;
  TcxCheckBoxProperties(clm.Properties).GlyphCount:=3;
  TcxCheckBoxProperties(clm.Properties).Glyph.Assign(imgChkGraph.Picture.Graphic);
end;

procedure TFrmBaseMng.SetRealMainTbl;
begin
  if RealMainTbl<>'' then Exit;
  if SameText('View',Copy(MainTblName,Length(MainTblName)-3,4)) then begin
    RealMainTbl := Copy(MainTblName,1,Length(MainTblName)-4);
  end else begin
    RealMainTbl := MainTblName;
  end;
  if GetFldValue('sysobjects','xtype','name='+addYH(RealMainTbl))='U' then Begin  //如果主表不是数据表
    Self.RegisterFormClass(RealMainTbl);
  end;
end;

procedure TFrmBaseMng.UpdateCurrentRecord(sID: string);   //更新当前记录，sID=''时，默认是当前记录
var
  Qry:TADOQuery;
begin
  if StrToIntDef(sID,0)=0 then sID:='0';
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT * FROM '+ MainTblName);
    Qry.SQL.Add('WHERE ID='+sID);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if GetSS(BllLst,'ID')<>sID then begin
        if BllLst.Locate('ID',sID,[])=True then begin
          CopyRecord(Qry,BllLst,'ID');
        end else begin
          MessageConfirmation(Format('未发现ID为 %d 的记录，无法更新！',[sID]));
        end;
      end else begin
        CopyRecord(Qry,BllLst,'ID');
      end;
    end else begin
      MessageConfirmation(Format('未发现ID为 %d 的记录，无法更新！',[sID]));
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmBaseMng.AddBtnClick(Sender: TObject);
begin
  inherited;
//  MustReOpenLstData:=True;  //是否需要重新打开BllLst的数据
  OpenBll('',BllLst);
end;

procedure TFrmBaseMng.BllLstAfterOpen(DataSet: TDataSet);
begin
  inherited;
  if View1.ColumnCount=0 then begin   //自动填充表格
    View1.CreateDefaultColumn();
  end;
  AutoSetGridFooter;  //自动设置表格的汇总行
end;

procedure TFrmBaseMng.BmBtnClick(Sender: TObject);
begin
  inherited;
  MsgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  FTyp := (Sender as TSpeedButton).Tag;
  InitTree;
  OpenAllData;
  MsgPnl.HidePnl();
end;

procedure TFrmBaseMng.chkDtlMxClick(Sender: TObject);
begin
  inherited;
  if chkDtlMx.Checked and (DtlViewName>'') then begin
    Set_Prop(Format('%s.显示表',[ClassName]),DtlViewName);
    OpenCdsBllMx;  //打开明细数据
  end else begin
    Set_Prop(Format('%s.显示表',[ClassName]),MainTblName);
    Lv1.Visible:=True;
    Lv2.Visible:=False;
    OpenCdsBll;  //打开主列表数据
  end;
end;

procedure TFrmBaseMng.ClearGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  View1.ClearViewFromDB(SvData.ADOC,PuserName);
end;

procedure TFrmBaseMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenAllData;
end;

procedure TFrmBaseMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenAllData;
end;

procedure TFrmBaseMng.DataPopupMenu1Popup(Sender: TObject);
var
  HasCP:Boolean;
  sFld:string;
begin
  if BllLst.Active=False then Exit;
  if BllLst.FindField(GetShowTypeFld())=nil then begin
    HasCP := False;
  end else begin
    HasCP := GetBB(BllLst,GetShowTypeFld());
  end;

  sFld:=GetShowTypeFld();
  sFld := StringReplace(sFld,'是否','',[]);
  MnuOnly1.Caption := Format('仅显示未 %s 数据',[sFld]);
  MnuOnly2.Caption := Format('仅显示已 %s 数据',[sFld]);

  MnuSetOK.Enabled := (View1.Controller.SelectedRowCount>0) and (HasCP=False);
  MnuSetNO.Enabled := (View1.Controller.SelectedRowCount>0) and (HasCP=True);
  MnuAll.Checked := FShowType=0;    //0表示全部
  MnuOnly1.Checked := FShowType=1;
  MnuOnly2.Checked := FShowType=2;

  mnuShowMx.Checked := Lv2.Visible;
  
end;

procedure TFrmBaseMng.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  TblList:TStrings;
  Idx,Kdx:Integer;
  sTbl,KeyIDs,sID:String;
  ChkQS:Boolean;  //是否有签审状态字段  HasQsZT,
  View:TcxGridDBTableView;
begin
  inherited;
  if DelTblList='' then begin
    DelTblList := DelTblFunc.GetDelTblList(Self);
  end;
  if DelTblList='' then begin
    MessageWarning('程序设计时没有规划当前数据删除时所涉及的表,请联系开发人员!'+#13+'或者请在系统辅助表中设置.');
    Exit;
  end;
  if chkDtlMx.Checked then View:=ViewMx
  else View:=View1;

  if (View.Controller.SelectedRowCount=0) then begin
    MessageWarning('要删除数据,请先选择一行数据');
    Exit;
  end;

  if MessageYesCancel('确实想删除选择的数据吗?')<>mrYes then Exit;

  View.OptionsData.DeletingConfirmation := False;
  KeyIDs := '';
  Kdx := View.GetItemIndex(KeyField);
  if Kdx=-1 then begin
    MessageWarning('失败,表格中未发现系统关键字列['+KeyField+']');
    Exit;
  end;
  
  ChkQS:=BillIsOpenSign(BllName,'');  //单据是否开通了签审功能

  For Idx:=0 to View.Controller.SelectedRowCount-1 do begin
    sID := VarToStrDef(View.Controller.SelectedRows[Idx].Values[Kdx],'');
    if sID='' then Continue;
    if MyPos(sID,KeyIDs,',')>0 then Continue;

    if DataCanDeleted(TForm(Self),RealMainTbl,KeyField,sID,ChkQS)=False then begin
      KeyIDs:='';    //清空可删除的号码
      Exit;
    end;

    if KeyIDs<>'' then KeyIDs:=KeyIDs+',';
    KeyIDs:=KeyIDs+addYH(sID);

  end;
  if KeyIDs='' then Exit;
  KeyIDs := '('+KeyIDs+')';

  TblList:=TStringList.Create;
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    SetStrToList(DelTblList,TblList);
    For Idx:=0 to TblList.Count-1 do begin
      sTbl:=Trim(TblList.Strings[Idx]);
      if sTbl='' then Continue;
      if Qry.SQL.Count>0 then Qry.SQL.Add(';');
      Qry.SQL.Add('Delete From '+sTbl);
      Qry.SQL.Add('Where '+ KeyField+' in '+ KeyIDs);
    end;

    try
      Qry.ExecSQL;
      OnDelRecord(KeyIDs);
      View.Controller.DeleteSelection;
      MessageInformation('删除数据成功!');
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
    TblList.Free;
  end;
end;

procedure TFrmBaseMng.DelInvalidColumn; //删除表格中无效的字段
var
  Idx:Integer;
  clm:TcxGridDBColumn;
  Fld:string;
begin
  for Idx := View1.ColumnCount-1 downto 0 do begin
    Clm:= View1.Columns[Idx];
    Fld := clm.DataBinding.FieldName;
    if BllLst.FindField(Fld)=nil then begin
      clm.Free;
    end;
  end;
end;

procedure TFrmBaseMng.EdtBtnClick(Sender: TObject);
var
  BllNo:string;
  mDt:TDataSet;
begin
  inherited;
  mDt:=BllLst;
  if chkDtlMx.Checked and Assigned(cdsBllMx) and cdsBllMx.Active then begin
    mDt:=cdsBllMx;
  end;
  if Assigned(mDt)=False then Exit;
  if mDt.Active=False then Exit;
  if mDt.FindField(KeyField)=nil then Exit;
  if isSelMode=False then begin
    MustReOpenLstData:=False;  //是否需要重新打开BllLst的数据
    BllNo := Trim(mDt.FieldByName(KeyField).AsString);
    OpenBll(BllNo,mDt);
  end else begin
    LastOpenNO:=Trim(mDt.FieldByName(KeyField).AsString);
    ModalResult := mrOk;
  end;
end;

procedure TFrmBaseMng.ExtBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmBaseMng.FormActivate(Sender: TObject);
var
  lastNo:string;
  mDt:TDataSet;
begin
  if MustReOpenLstData=True then begin
    mDt:=BllLst;
    if chkDtlMx.Checked and Assigned(cdsBllMx) and cdsBllMx.Active then begin
      mDt:=cdsBllMx;
    end;
    if Assigned(mDt)=False then Exit;
    lastNo:=GetSS(mDt,KeyField);
    mDt.Close;
    mDt.Open;
    if (lastNo>'') and (mDt.Locate(KeyField,lastNo,[])=False) then begin
      mDt.First;
    end;
  end;
  Self.ActiveControl := cxGrid1;
end;

procedure TFrmBaseMng.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  If FormStyle = FsMdiChild Then Action := CaFree;
end;

procedure TFrmBaseMng.FormCreate(Sender: TObject);
begin
  inherited;
  if SysFontSize>9 then begin
    Self.Font.Size:=SysFontSize;
    cxGrid1.Font.Size:=SysFontSize;
  end;
  FTyp := 1;
  FShowType := 0;  //默认为1仅显示未完成的
  FBackMons := -4;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);

end;

procedure TFrmBaseMng.FormDestroy(Sender: TObject);
begin
  inherited;
//  if FGridMustSave then Grid_Style.SaveGridStyle(View1);  //保存表格格式
end;

procedure TFrmBaseMng.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  case Key of
    VK_F5: begin
        refehDataMnu.Click;   //刷新数据
      end;
  end;
end;

procedure TFrmBaseMng.FormResize(Sender: TObject);
begin
  inherited;
  rePosPanelToolBtn(PnlTool);  //重置面板上的按钮列表
  AfterRePosPanelToolBtn;      //重新排版顶部工具按钮的位置后执行的事件
end;

procedure TFrmBaseMng.FormShow(Sender: TObject);
begin
  inherited;
  rePosPanelToolBtn(PnlTool);  //重置面板上的按钮列表
  AfterRePosPanelToolBtn;      //重新排版顶部工具按钮的位置后执行的事件
end;

function TFrmBaseMng.GetBackMons: Integer;
begin
  Result:=FBackMons;
end;

function TFrmBaseMng.GetLstFields: string;
var
  wcFld:string;
begin
  wcFld:=GetShowTypeFld;
  if Trim(FLstFields)='' then FLstFields:='*';
  if (wcFld>'') and (FLstFields<>'*') then begin
    if MyPos(wcFld,FLstFields,',')=0 then begin
      if RealMainTbl='' then RealMainTbl:=MainTblName;
      if TblExistFld(RealMainTbl,wcFld) then
        FLstFields:=FLstFields+','+wcFld;
    end;
  end;
  Result := FLstFields;
end;

function TFrmBaseMng.GetShowTypeFld: string;  //返回区分FShowType内容的字段,默认为完成
var
  sFld:string;
begin
  sFld := FShowTypeField;
  if Trim(sFld)='' then sFld:='完成';
  Result := sFld;
end;

function TFrmBaseMng.GetViewCond(addWhere: Boolean): String;
var
  KeyRqFld,Rs:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin

  KeyRqFld:=RQFldName;

  if RealMainTbl='' then RealMainTbl:= MainTblName;

  GetFormEdtViewMans(RealMainTbl,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象

  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  if TblExistFld(MainTblName,GetShowTypeFld)=True then begin
    case FShowType of
      1: CondList.Add(' and ISNULL('+GetShowTypeFld+',0)=0 ');
      2: CondList.Add(' and ISNULL('+GetShowTypeFld+',0)=1 ');
    end;
  end;
  try
    //加入查看权限
    if (IsManager=False) and (IsCwMan=False) and (MyPos('所有人员',ReadMans,';')=0) then begin  //(SameText(DefaDataBase,'ZTEX')=True) and
      CondList.Add(' and ((CHARINDEX('';''+'+YWYFldName+'+'';'','+ AddYH(ReadMans)+')>0 or '+YWYFldName+'=SPACE(0))');
      if TblExistFld(MainTblName,'录入员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+录入员+'';'','+ AddYH(ReadMans)+')>0  or 录入员=SPACE(0))');
      end;
      if TblExistFld(MainTblName,'制单员名称')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+制单员名称+'';'','+ AddYH(ReadMans)+')>0 or 制单员名称=SPACE(0))');
      end;
      if TblExistFld(MainTblName,'操作员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+操作员+'';'','+ AddYH(ReadMans)+')>0 or 操作员=SPACE(0))');
      end;
      if TblExistFld(MainTblName,'业务员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+业务员+'';'','+ AddYH(ReadMans)+')>0 or 业务员=SPACE(0) )');
      end;
      if SameText(MainTblName,'生产传递单')=True then begin
        CondList.Text := '((1=1)';  //重置条件
      end;
      rs := GetViewCondAdv();
      if rs<>'' then begin
        CondList.Add(Rs);
      end;
      CondList.Add(')');
    end else begin
      CondList.Text:=' ((2=2) ';
      rs := GetViewCondAdv();      
      if rs<>'' then begin
        CondList.Add(Rs);
      end;
      CondList.Text := CondList.Text+')';
    end;

    if (Trim(MYDocType)<>'') and TblExistFld(MainTblName,'单据类型') then begin
      CondList.Add(' And (单据类型='+addYH(MYDocType)+' OR ISNULL(单据类型,'''')='''' )' );
    end;
    //加入是否提交
    if TblExistFld(MainTblName,'提交')=True then begin
      if IsManager=False then begin
//        CondList.Add(' and (isnull(提交,0)=1 or 业务员名称='+addYH(PuserName)+')');
      end;
    end;
    //加入是否完成
    if TblExistFld(MainTblName,GetShowTypeFld())=True then begin
      case FShowType of
        0:;    //全部
        1: CondList.Add(' and isnull('+GetShowTypeFld()+',0)=0');
        2: CondList.Add(' and isnull('+GetShowTypeFld()+',0)=1');
        3: CondList.Add(' and isnull('+GetShowTypeFld()+',0)=0');
        4: CondList.Add(' and isnull('+GetShowTypeFld()+',0)=1');
        5: CondList.Add(' and 签审状态=''已通过'' and isnull('+GetShowTypeFld()+',0)=0');
      end;
    end;
    if YearOf(cxDateEdit1.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+' OR '+KeyRqFld+' IS NULL)');
    end;
    if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    If addWhere Then CondList.Insert(0,'Where ');
    Result := CondList.Text;
  finally
    CondList.Free;
  end;
end;

function TFrmBaseMng.GetViewCondAdv: String;
begin
  Result := '';
end;

procedure TFrmBaseMng.GoBtnClick(Sender: TObject);
begin
  inherited;
  InitTree;
end;

procedure TFrmBaseMng.GotoLastOpenNO;  //定位至最后打开的单据号码
begin
  if BllLst.Active=False then Exit;
  if LastOpenNO<>'' then begin      //最后打开的单据号码
    if BllLst.Locate(KeyField,LastOpenNO,[])=False then
      BllLst.First;
  end;
  if cxGrid1.CanFocus then begin
//    Self.ActiveControl := cxGrid1;
    cxGrid1.SetFocus;
  end;
  Keybd_event(VK_RETURN, 0, 0, 0);

  end;

procedure TFrmBaseMng.InitTree;
Var
  Fd: PVirtualNode;
Begin
  Case FTyp Of
    1: InitTreeByBm; //按部门分组
    2: InitTreeByGb; //按国别分组
    3: InitTreeByKHJC; //按客户分组
    4: InitTreeByYea; //按年月分组
    5: InitTreeByCate; //按类别分组
    6: InitTreeByPrd;  //按贸易产品分组
    7: InitTreeByGC;   //按工厂分组
    Else
      Exit;
  End;
  Fd := Vst.GetFirst;
  If Assigned(Fd) Then Begin
    Vst.Expanded[Fd] := True;
    Vst.Selected[Fd] := True;
    Vst.FocusedNode := Fd;
  End;
end;

procedure TFrmBaseMng.InitTreeByBm;
Var
  Qry: TAdoQuery;
  Cond, OldBm, Bm, Yh: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '部门';
    Qry.SQL.Text := Format('Select DISTINCT %s,%s From %s',[DeptFldName,YWYFldName,MainTblName]);
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add(Format('Order By %s,%s',[DeptFldName,YWYFldName]));
    Qry.Open;
    Qry.First;
    Vst.NodeDataSize := SizeOf(TData);
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    OldBm := '!@#$%';
    Pd := Nil;
    While Not Qry.Eof Do Begin
      Bm := Trim(Qry.FieldByName(DeptFldName).AsString);
      Yh := Trim(Qry.FieldByName(YWYFldName).AsString);
      If OldBm <> Bm Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := BM;
        OldBm := Bm;
      End;
      Nd := Vst.AddChild(Pd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Yh;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

procedure TFrmBaseMng.InitTreeByGb;
var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '国别';
    Qry.SQL.Text := 'Select DISTINCT 国别 From '+MainTblName;
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 国别');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    While Not Qry.Eof Do Begin
      Gb := Trim(Qry.FieldByName('国别').AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Gb;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

procedure TFrmBaseMng.InitTreeByGC;
var
  Qry: TAdoQuery;
  Cond, GC: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := GCJCFldName;
    Qry.SQL.Text := 'Select DISTINCT '+ GCJCFldName +' From '+MainTblName;
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By '+GCJCFldName);
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    While Not Qry.Eof Do Begin
      GC := Trim(Qry.FieldByName(GCJCFldName).AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := GC;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

procedure TFrmBaseMng.InitTreeByKHJC;
var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  if KHJCFldName='' then KHJCFldName := '客户简称';
  Cond := GetViewCond;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := KHJCFldName;
    Qry.SQL.Text := 'Select DISTINCT '+KHJCFldName+' From '+MainTblName;
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By '+KHJCFldName);
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    While Not Qry.Eof Do Begin
      Gb := Trim(Qry.FieldByName(KHJCFldName).AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Gb;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

procedure TFrmBaseMng.InitTreeByYea;
Var
  Qry: TAdoQuery;
  Cond, OldYea, Yea, Mon: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  if RQFldName='' then raise Exception.Create('未指定日期字段的名称!');
  Cond := GetViewCond;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '年月';
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),'+RQFldName+',112) As 年,SUBSTRING(Convert(VarChar(6),'+RQFldName+',112),5,2) As 月 From ' + MainTblName ;
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 年 DESC,月 DESC');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    OldYea := '!@#$%';
    Pd := Nil;
    While Not Qry.Eof Do Begin
      Yea := Trim(Qry.FieldByName('年').AsString);
      Mon := Trim(Qry.FieldByName('月').AsString);
      If OldYea <> Yea Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := Yea;
        OldYea := Yea;
      End;
      Nd := Vst.AddChild(Pd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Mon;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

procedure TFrmBaseMng.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
end;

procedure TFrmBaseMng.MnuExportXLSClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';             
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmBaseMng.MnuOnly1Click(Sender: TObject);
var
  vTag:Integer;
begin
  vTag := (Sender as TMenuItem).Tag;
  FShowType := vTag;
  OpenAllData;
end;

procedure TFrmBaseMng.MnuPrnGridClick(Sender: TObject);
var
  MTitle,STitle,sCompany:string;
begin
  inherited;
  sCompany:=GetFldValue('公司名称','中文名称','简称='+addYH(PGSDM));
  if chkDtlMx.Checked=False then begin
    MTitle:= sCompany+'-'+StringReplace(Self.Caption,'管理','',[]);
    STitle:= View1.DataController.Filter.FilterText;
    PrintGridView(View1,nil,MTitle,STitle);
  end else begin
    MTitle:= sCompany+'-'+StringReplace(Self.Caption,'管理','',[])+'-明细';
    STitle:= View1.DataController.Filter.FilterText;
    PrintGridView(ViewMx,nil,MTitle,STitle);
  end;
end;

procedure TFrmBaseMng.MnuSetNOClick(Sender: TObject);
var
  DDH,SFld:string;
  Qry:TADOQuery;
begin
  if BllLst.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  SFld := GetShowTypeFld();
  DDH := BllLst.FieldByName(KeyField).AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update ' + RealMainTbl;
    Qry.SQL.Add('  Set '+SFld+'=0 ');
    Qry.SQL.Add('  Where '+ KeyField +'='+addYH(DDH));
    Qry.ExecSQL;
    DsetOpr.SampleData(BllLst,SFld,False);
    BllLst.CheckBrowseMode;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmBaseMng.MnuSetOKClick(Sender: TObject);
var
  sNo,SFld,QkStr:string;
  Qry:TADOQuery;
begin
  if BllLst.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  SFld := GetShowTypeFld();
  sNo := BllLst.FieldByName(KeyField).AsString;

  if MainTblName<>'生产传递单' then begin
    if (DataCanEdit(BllLst,MainTblName,KeyField,sNo,PUserName)=False)
      and (IsCwMan=False) and (isExmineMan(MainTblName,KeyField,sNo,PUserName)=False) then begin
      MessageError(Format('您没有操作%s:%s的权限,请检查!',[KeyField,sNo]));
      Exit;
    end;
  end;

  if TblExistFld(RealMainTbl,'完成情况')=True then begin
    QkStr:=GetFldValue(RealMainTbl,'完成情况',KeyField+'='+addYH(sNo));
    if InputQuery('完成情况','情况说明:',QkStr)=False then Exit;
  end;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update ' + RealMainTbl ;
    Qry.SQL.Add('  Set '+SFld+'=1 ');
    if TblExistFld(RealMainTbl,'完成情况')=True then begin
      Qry.SQL.Add('      ,完成情况='+addYH(Qkstr) );
    end;
    if TblExistFld(RealMainTbl,'完成时间')=True then begin
      Qry.SQL.Add('      ,完成时间=GETDATE()');
    end;
    Qry.SQL.Add('  Where '+ KeyField +'='+addYH(sNo));
    Qry.ExecSQL;
    DsetOpr.SampleData(BllLst,SFld,True);
    BllLst.CheckBrowseMode;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmBaseMng.mnuShowMxClick(Sender: TObject);
begin
  inherited;
  if Lv2.Visible=False then begin
    OpenCdsBllMx;  //打开明细数据
  end else begin
    Lv1.Visible:=True;
    Lv2.Visible:=False;
  end;
  chkDtlMx.Checked:=Lv2.Visible;
end;

Procedure TFrmBaseMng.InitTreeByCate; //按类别分组      FTyp:=5
Var
  Qry: TAdoQuery;
  Cond, OldCate, Cate: String;
  Rd, Pd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;   //获取查询条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := LBFldName;
    Qry.SQL.Text := 'Select DISTINCT '+LBFldName+' From '+MainTblName;
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By '+LBFldName);
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    OldCate := '~!@#$';
    While Not Qry.Eof Do Begin
      Cate := Trim(Qry.FieldByName(LBFldName).AsString);
      If OldCate <> Cate Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := Cate;
        OldCate := Cate;
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

Procedure TFrmBaseMng.InitTreeByPrd;  //按贸易产品分组  FTyp:=6
Var
  Qry: TAdoQuery;
  Cond, OldCate, Cate: String;
  Rd, Pd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;   //获取查询条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '产品名称';
    Qry.SQL.Text := 'Select DISTINCT 产品名称 From '+MainTblName;
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 产品名称 ');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有数据';
    OldCate := '~!@#$';
    While Not Qry.Eof Do Begin
      Cate := Trim(Qry.FieldByName('产品名称').AsString);
      If OldCate <> Cate Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := Cate;
        OldCate := Cate;
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
end;

procedure TFrmBaseMng.OnDelRecord(KeyIDs: string);
begin

end;

procedure TFrmBaseMng.OpenAllData;
begin
  if chkDtlMx.Checked=False then begin
    OpenCdsBll;  //打开主列表数据
  end else begin
    OpenCdsBllMx;  //打开明细数据
  end;
end;

procedure TFrmBaseMng.OpenCdsBll;  //打开主列表数据
Var
  Cond: String;
Begin
  Cond := GetViewCond;
  if BllLst.Active and SameText(FOldCond,Cond) then Exit;
  FOldCond := Cond;
  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+LstFields+' From '+ MainTblName;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;
  Try
    BllLst.Open;
    GotoLastOpenNO; //定位至最后打开的单据号码
  Except
    CopyTo(BllLst.SQL.Text);
    MessageError('不能打开数据! ' + GetADOCError );
  End;

  if View1.DataController.Summary.FooterSummaryItems.Count=0 then begin
    View1.CreateDefaultFooter();
  end;
End;



procedure TFrmBaseMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  LastOpenNO := sOpenNo;
end;

procedure TFrmBaseMng.OpenBmData(BmMc, YhMc: String);
Var
  Cond: String;
Begin
  BmMc := Trim(BmMC);
  YhMc := Trim(YhMc);
  Cond := GetViewCond;
  If (BmMc <> '') And (Bmmc <> '-1') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '('+DeptFldName+'=''' + Bmmc + ''')';
  End;
  If (YhMc <> '') And (YhMc <> '-1') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '('+YWYFldName+'=''' + Yhmc + ''')';
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+ LstFields+' From '+ MainTblName  ;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;

  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;

end;

procedure TFrmBaseMng.OpenGbData(Gb: String);
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := GetViewCond;
  If (Gb <> '') And (Gb <> '-1') Then Begin
    If Cond = '' Then
      Cond := 'Where ' + Cond
    Else
      Cond := Cond + ' And ';
    Cond := Cond + '国别=''' + GB + '''';
  End
  Else Begin
    If Gb = '' Then Begin
      If Cond = '' Then
        Cond := 'Where ' + Cond
      Else
        Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL(国别,'''')=''' + GB + '''';
    End;
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+ LstFields+' From '+ MainTblName  ;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;

  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;

end;

procedure TFrmBaseMng.OpenGCData(GCJC: String);
Var
  Cond: String;
Begin
  GCJC := Trim(GCJC);
  Cond := GetViewCond;
  If (GCJC <> '') And (GCJC <> '-1') Then Begin
    If Cond = '' Then
      Cond := 'Where ' + Cond
    Else
      Cond := Cond + ' And ';
    Cond := Cond + GCJCFldName+ '=''' + GCJC + '''';
  End
  Else Begin
    If GCJC = '' Then Begin
      If Cond = '' Then
        Cond := 'Where ' + Cond
      Else
        Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL('+GCJCFldName+','''')=''' + GCJC + '''';
    End;
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+ LstFields+' From '+ MainTblName  ;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;
  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;
end;

procedure TFrmBaseMng.OpenKHData(KHJC: String);
Var
  Cond: String;
Begin
  if KHJCFldName='' then KHJCFldName := '客户简称';
  KHJC := Trim(KHJC);
  Cond := GetViewCond;
  If (KHJC <> '') And (KHJC <> '-1') Then Begin
    If Cond = '' Then
      Cond := 'Where ' + Cond
    Else
      Cond := Cond + ' And ';
    Cond := Cond + KHJCFldName+ '=''' + KHJC + '''';
  End
  Else Begin
    If KHJC = '' Then Begin
      If Cond = '' Then
        Cond := 'Where ' + Cond
      Else
        Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL('+KHJCFldName+','''')=''' + KHJC + '''';
    End;
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+ LstFields+' From '+ MainTblName  ;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;
  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;
end;

procedure TFrmBaseMng.OpenTimerTimer(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  OpenTimer.Enabled := False;
  OpenTimer.Tag := GetTickCount;
  PnlTimeCount.Caption := '开始于'+formatDatetime('nn:ss zzz',Now());

  SaveTickCount('设置弹出菜单',True);
  setGridLinkMnu; //根据主表是否有"完成"字段设定表格弹出菜单
  SaveTickCount('设置分类按钮的可见性');
  SetCateBtnVisible;    //设置分类按钮的可见性
  SaveTickCount('设置分隔条');
  If GetIniDef('配置',MainTblName+'状态','','打开')='打开' Then
    cxSplitter1.OpenSplitter
  Else
    cxSplitter1.CloseSplitter ;
  SaveTag := StrtoIntDef(GetIniDef('配置', MainTblName+'列表', '', '1'), 1);
  If Not SaveTag In [1..7] Then SaveTag := 1;
  FTyp := SaveTag;
  Case Ftyp Of
    1: BmBtn.Down := True;
    2: GbBtn.Down := True;
    3: KHBtn.Down := True;
    4: YeaBtn.Down := True;
    5: CateBtn.Down := True;
    6: CpmcBtn.Down := True;
    7: GCBtn.Down := True;
  End;

  if FBackMons=0 then FBackMons := BackMons;

  SaveTickCount('设置日期框');
  if YearOf(cxDateEdit1.Date)<1910 then
    cxDateEdit1.Date := GoMonth(Date,FBackMons);
  if YearOf(cxDateEdit2.Date)<1910 then
    cxDateEdit2.Date := Date;
  cxDateEdit1.Update;
  cxDateEdit2.Update;

  SaveTickCount('重新排版顶部工具');
  rePosToolBtn;       //重新排版顶部工具按钮的位置

  SaveTickCount('刷新左边树');
  InitTree;
  SaveTickCount('打开所有的数据');

  if View1.ColumnCount<=2 then begin
    View1.ClearItems;
    View1.CreateViewColumnByData(BllLst);
    View1.SaveViewToDB(SvData.ADOC,PuserName);
  end;

  SetORAddWCColumn;  //设置或增加完成列
  SaveTickCountEnd('');
  DelInvalidColumn; //删除表格中无效的字段

  mnuShowMx.Enabled := TblExist(DtlViewName);
  chkDtlMx.Visible:=mnuShowMx.Enabled;

  MsgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  LockWindowUpdate(Self.Handle);
  try
    if Get_Prop(Format('%s.显示表',[ClassName]))=DtlViewName then begin
      chkDtlMx.Checked:=True;       //    OpenCdsBllMx;  //打开明细数据
    end else begin
      OpenAllData; //打开所有的数据
    end;
    PnlTimeCount.Caption := Format('耗时 %d 毫秒',[(GetTickCount-OPenTimer.Tag)]);
    MsgPnl.ShowPnlCenter('恭喜,数据已经打开,本次'+PnlTimeCount.Caption);
  finally
    LockWindowUpdate(0);
    MsgPnl.HidePnl(1000);
  end;
end;

procedure TFrmBaseMng.OpenYeaData(Yea, Mon: String);
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := GetViewCond;
  If (Yea <> '') And (Yea <> '-1') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + 'Convert(varchar(4),'+ RQFldName+',112)='+addYH(Yea);
  End;
  If (Mon <> '') And (Mon <> '-1') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + 'SUBSTRING(Convert(VarChar(6),'+RQFldName+',112),5,2)='+addYH(Mon);
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+ LstFields+' From '+ MainTblName  ;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;
  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;
end;

procedure TFrmBaseMng.PnlTimeCountDblClick(Sender: TObject);
begin
  inherited;
  OpenTimeHisFile;  //打开记录文件
end;

procedure TFrmBaseMng.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  View1.ClearItems;
  View1.ClearViewFromDB(SvData.ADOC,PuserName);
  View1.CreateViewColumnByData(BllLst);                //根据表字段创建表格
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmBaseMng.refehDataMnuClick(Sender: TObject);
begin
  inherited;
  if Assigned(Vst.FocusedNode) then begin
    Vst.OnChange(Vst,Vst.FocusedNode);
  end;
end;

procedure TFrmBaseMng.rePosToolBtn;
begin
  rePosPanelToolBtn(PnlTool);  //重置面板上的按钮列表
  AfterRePosPanelToolBtn;      //重新排版顶部工具按钮的位置后执行的事件
end;

Procedure TFrmBaseMng.OpenCateData(Cate: String);  //根据类别打开数据
Var
  Cond: String;
Begin
  Cate := Trim(Cate);
  Cond := GetViewCond;   //获取查询条件
  If Cate <> '' Then Begin
    If Cond = '' Then
      Cond := 'Where ' + Cond
    Else
      Cond := Cond + ' And ';
    Cond := Cond + LBFldName+'=''' + Cate + '''';
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+LstFields+' From '+MainTblName;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;
  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;
end;

Procedure TFrmBaseMng.OpenCpmcData(Cpmc: String);  //根据产品名称打开数据
Var
  Cond: String;
Begin
  Cpmc := Trim(Cpmc);
  Cond := GetViewCond;   //获取查询条件
  If Cpmc <> '' Then Begin
    If Cond = '' Then
      Cond := 'Where ' + Cond
    Else
      Cond := Cond + ' And ';
    Cond := Cond + '产品名称=''' + Cpmc + '''';
  End;

  If BllLst.Active Then BllLst.Close;
  BllLst.SQL.Clear;
  BllLst.SQL.Text := 'Select '+LstFields+' From '+MainTblName;
  If Cond <> '' Then BllLst.SQL.add(Cond);
  if OrderByField='' then begin
    BllLst.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
  end else begin
    BllLst.SQL.Add(Format('ORDER BY %s',[OrderByField]));
  end;
  Try
    BllLst.Open;
  Except
    Copyto(BllLst.SQl.Text);
    MessageError('不能打开数据!');
  End;
end;

procedure TFrmBaseMng.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  EdtBtn.Click;
end;

procedure TFrmBaseMng.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);   //保存格式
end;

procedure TFrmBaseMng.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);   //保存格式 
end;

procedure TFrmBaseMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxCol:Integer;
  isPrn:Boolean;
  ss:string;
  toColor:TColor;
begin
  KdxCol := (Sender as TcxGridDBTableView).GetItemIndex(GetShowTypeFld());
  if KdxCol<>-1 then begin
    ss:= VarToStrDef(AViewInfo.GridRecord.Values[KdxCol],'0');
    if (ss='1') or SameText(ss,'True') then begin
      ACanvas.Brush.Color := clLtGray;
    end;
  end;

  KdxCol := (Sender as TcxGridDBTableView).GetItemIndex('打印');
  if KdxCol<>-1 then begin
    isPrn := VartoBoolean(AViewInfo.GridRecord.Values[KdxCol]);
    if isPrn then begin
      ACanvas.Brush.Color := clLime;       //该行已打印
    end;
  end;

  KdxCol := (Sender as TcxGridDBTableView).GetItemIndex('签审状态');
  if KdxCol<>-1 then begin
    ss:= VarToStrDef(AViewInfo.GridRecord.Values[KdxCol],'');    //签审状态:未提交，待审，审批中，已退回，已通过，已中止
    toColor := GetQStateColor(ss);  //根据签审状态返回要显示的颜色
    if (AViewInfo.Item.Index=KdxCol) and (toColor<>clWindow) then begin  //如果是签审状态单元格
      ACanvas.Brush.Color := toColor;
      ACanvas.Font.Color:=clBlack;
    end;
  end;

  KdxCol:=AViewInfo.Item.Index;
  if KdxCol<>-1 then begin
    ss:= VarToStrDef(AViewInfo.GridRecord.Values[KdxCol],'');    //签审状态:未提交，待审，审批中，已退回，已通过，已中止
    if Pos('已完成',ss)>0 then begin
      ACanvas.Brush.Color := clLime;
    end;
  end;

end;

function TFrmBaseMng.GetQStateColor(qsState: string): TColor;  //根据签审状态返回要显示的颜色
var
  rsColor:TColor;
begin
  rsColor := clWindow;
  if SameText('待审',qsState) then rsColor:= clYellow
  else if SameText('变更',qsState) then rsColor:= clRed
  else if SameText('审批中',qsState) then rsColor:= clAqua
  else if SameText('已退回',qsState) then rsColor:= clRed
  else if SameText('已中止',qsState) then rsColor:= clFuchsia
  else if SameText('已通过',qsState) then rsColor:= clLime ;
  Result:=rsColor;
end;


procedure TFrmBaseMng.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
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

procedure TFrmBaseMng.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  ss,s:string;
begin
  inherited;
  if Key=VK_F4 then begin
    ss:=IIF(IsManager,'是总经理;','非总经理;')+IIF(isCwMan,'是财务;','非财务;')+#13;
    if Assigned(View1.DataController.DataSet) then begin
      if (View1.DataController.DataSet is TADOQuery) then begin
        CopyTo((View1.DataController.DataSet as TADOQuery).SQL.Text);
        MessageError(SS+(View1.DataController.DataSet as TADOQuery).SQL.Text);
      end;
      if (View1.DataController.DataSet is TADODataSet) then begin
        CopyTo((View1.DataController.DataSet as TADODataSet).CommandText);
        MessageError(SS+(View1.DataController.DataSet as TADODataSet).CommandText);
      end;
    end;
  end else
  if (ssCtrl in Shift) and ((Key = Ord('C')) or (Key = Ord('c')) ) then // 检测 Ctrl+C
  begin
    s := View1.DataController.Values[View1.Controller.FocusedRowIndex,
                                     View1.Controller.FocusedColumnIndex];
    Clipboard.AsText := s;  // 将值复制到剪贴板
    Key := 0; // 可选：阻止后续默认处理
  end;
end;

procedure TFrmBaseMng.ViewMxCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  EdtBtn.Click;
end;

procedure TFrmBaseMng.ViewMxColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmBaseMng.ViewMxColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmBaseMng.ViewMxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  s:string;
begin
  inherited;
  if (ssCtrl in Shift) and ((Key = Ord('C')) or (Key = Ord('c')) ) then // 检测 Ctrl+C
  begin
    s := ViewMx.DataController.Values[ViewMx.Controller.FocusedRowIndex,
                                      ViewMx.Controller.FocusedColumnIndex];
    Clipboard.AsText := s;  // 将值复制到剪贴板
    Key := 0; // 可选：阻止后续默认处理
  end;
end;

procedure TFrmBaseMng.VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
  BmMc, YhMc, Gb, KHJC, Yea, Mon, Cate, Cpmc, GCJC: String;
  Pd: PVirtualNode;
Begin
  If Not Assigned(Node) Then Exit;
  FOldCond := '';
  Try
    Screen.Cursor := crSQLWait;
    MsgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
    Application.ProcessMessages;
    Lv := Vst.GetNodeLevel(Node);
    Data := Vst.GetNodeData(Node);
    Case Lv Of
      0: OpenAllData; //打开所有的数据
      1: Begin
          Case FTyp Of
            1: Begin
                BmMc := Data.Mc;
                YhMc := '-1';
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            2: Begin
                Gb := Data.Mc;
                OpenGbData(Gb); //打开国别数据
              End;
            3: Begin
                KHJC := Data.Mc;
                OpenKHData(KHJC); //打开客户数据
              End;
            4: Begin
                Yea := Data.Mc;
                Mon := '-1';
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
            5: begin
                 Cate := Data.Mc;
                 OpenCateData(Cate);  //根据类别打开数据
               end;
            6: begin
                 Cpmc := Data.Mc;
                 OpenCpmcData(Cpmc);  //根据产品名称打开数据
               end;
            7: begin
                 GCJC := Data.Mc;
                 OpenGCData(GCJC);   //打开工厂数据
               end;
          End;
        End;
      2: Begin
          Case FTyp Of
            1: Begin
                YhMc := Data.Mc;
                Pd := Node.Parent;
                If Assigned(Pd) Then Begin
                  Data := Vst.GetNodeData(Pd);
                  BmMc := Data.Mc;
                End else begin
                  Bmmc := '-1';
                end;
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            4: Begin
                Mon := Data.Mc;
                Yea := '-1';
                Pd := Node.Parent;
                If Assigned(Pd) Then Begin
                  Data := Vst.GetNodeData(Pd);
                  Yea := Data.Mc;
                End;
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
          End;
        End;
    End;
  Finally
    MsgPnl.HidePnl(300);
    Screen.Cursor := crDefault;
  End;
end;

procedure TFrmBaseMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
Var
  Data1, Data2: PData;
Begin
  Data1 := Sender.GetNodeData(Node1);
  Data2 := Sender.GetNodeData(Node2);
  Case Column Of
    0: Result := CompareText(Data1.Mc, Data2.Mc);
  End;
end;

procedure TFrmBaseMng.VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
  Column: TColumnIndex; TextType: TVSTTextType; var CellText: WideString);
Var
  Data: PData;
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  Lv := Vst.GetNodeLevel(Node);
  CellText := Data.Mc;
  If Trim(CellText) = '' Then CellText := '<无名称>';
  If FTyp = 4 Then Begin
    Case Lv Of
      1: CellText := CellText + '年';
      2: CellText := CellText + '月';
    End;
  End;
end;

procedure TFrmBaseMng.VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  If Button = mbLeft Then Begin
    With Sender, Treeview Do Begin
      If SortColumn > NoColumn Then
        Columns[SortColumn].Options := Columns[SortColumn].Options + [coParentColor];
      If (SortColumn = NoColumn) Or (SortColumn <> Column) Then Begin
        SortColumn := Column;
        SortDirection := sdAscending;
      End
      Else
        If SortDirection = sdAscending Then
        SortDirection := sdDescending
      Else
        SortDirection := sdAscending;
      SortTree(SortColumn, SortDirection, False);
    End;
  End;
end;

procedure TFrmBaseMng.VstInitNode(Sender: TBaseVirtualTree; ParentNode,
  Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
begin
  inherited;
  Vst.NodeDataSize := SizeOf(TData);
end;

procedure TFrmBaseMng.AfterRePosPanelToolBtn; //重新排版顶部工具按钮的位置后执行的事件
begin

end;

procedure TFrmBaseMng.AutoSetGridFooter;  //自动设置表格的汇总行
var
  Idx:Integer;
  sFld:string;
  Col:TcxGridDBColumn;
  Fld:TField;
begin
  if BllLst.Active=False then Exit;
  View1.DataController.Summary.FooterSummaryItems.Clear;
  if View1.ColumnCount=0 then Exit;
  View1.DataController.Summary.FooterSummaryItems.Add(View1.Columns[0],spFooter,skCount,'共0行');
  for Idx := 0 to View1.ColumnCount - 1 do begin
    Col := View1.Columns[Idx];
    sFld := View1.Columns[Idx].DataBinding.FieldName ;
    Fld := BllLst.FindField(sFld);
    if Fld=nil then Continue;
    if not (Fld.DataType in [ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD]) then Continue;
    View1.DataController.Summary.FooterSummaryItems.Add(Col,spFooter,skSum,'0.00');
  end;
end;

procedure TFrmBaseMng.OpenCdsBllMx;   //打开明细数据
var
  DtlView,Cond,sAdv:string;
begin
  DtlView:=DtlViewName;
  if DtlView='' then Exit;
  if TblExist(DtlView)=False then Exit;

  MsgPnl.ShowPnlCenter(Format('正在打开"%s"的数据,请稍候...',[DtlView]));
  try
    Cond:=GetViewCond();
    sAdv:=GetViewCondAdv();

    if cdsBllMx.Active then cdsBllMx.Close;
  
    cdsBllMx.SQL.Clear;
    cdsBllMx.SQL.Add('SELECT * FROM '+DtlView);
    cdsBllMx.SQL.Add(Cond);
    cdsBllMx.SQL.Add(sAdv);
    if (OrderByField='') and TblExistFld(DtlView,RQFldName) then begin
      cdsBllMx.SQL.Add('ORDER BY Convert(varchar(8),'+ RQFldName +',112) DESC ');
    end else
    if TblExistFld(DtlView,OrderByField) then begin
      cdsBllMx.SQL.Add(Format('ORDER BY %s',[OrderByField]));
    end else begin
      cdsBllMx.SQL.Add(Format('ORDER BY %s DESC,序号 ASC',[KeyField]));
    end;

    try
      cdsBllMx.Open;
      MsgPnl.ShowPnlCenter(Format('"%s"的数据已打开完成.',[DtlView]));
    except
      MsgPnl.HidePnl();
      CopyTo(cdsBllMx.SQL.Text);
      ShowADOCError(cdsBllMx.SQL.Text);
    end;

    ViewMx.DataController.DataSource:=dsBllMx;
    if cdsBllMx.Active and (ViewMx.ColumnCount=0) then begin
      ViewMx.CreateDefaultColumn();
    end;

    Lv1.Visible:=not cdsBllMx.Active;
    Lv2.Visible:=cdsBllMx.Active;
    chkDtlMx.Checked:=Lv2.Visible;
  finally
    MsgPnl.HidePnl(500);
  end;

end;


end.
