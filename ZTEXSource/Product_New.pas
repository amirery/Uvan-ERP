Unit Product_New;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, VirtualTrees, DB, ADODB, Grids, DBGrids, Clipbrd,
  Buttons, ComCtrls, ToolWin, ImgList, ExtCtrls, AutoPnl, DBActns, ActnList,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  BTOdeum, cxGridCustomPopupMenu, cxGridPopupMenu, cxSplitter,
  cxCurrencyEdit, Menus, cxLookAndFeelPainters, cxBlobEdit, siComp, siLngLnk,
  cxContainer, cxImage, cxDBEdit, cxPC, RxGIF, cxCheckBox, cxTextEdit, jpeg,
  Pgt_Controls, PgtPanel, cxGridBandedTableView, cxGridDBBandedTableView, cxDropDownEdit,
  GIFImage;

Type
  TFrmProductNew = Class(TForm)
    Bar1: TStatusBar;
    Imgs: TImageList;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    NewCatBtn: TToolButton;
    NewSubBtn: TToolButton;
    DelCatBtn: TToolButton;
    ToolButton3: TToolButton;
    NewBtn: TToolButton;
    EdtBtn: TToolButton;
    DelBtn: TToolButton;
    SaveBtn: TToolButton;
    ToolButton13: TToolButton;
    ExitBtn: TToolButton;
    FreshBtn: TToolButton;
    ToolButton8: TToolButton;
    LTreeBtn: TToolButton;
    ToolButton14: TToolButton;
    ToolButton15: TToolButton;
    Splitter1: TSplitter;
    AutoPanel1: TAutoPanel;
    ToolButton1: TToolButton;
    Acti1: TActionList;
    ActAddCate: TAction;
    ActAddSubCate: TAction;
    ActDelCate: TAction;
    ActAddPro: TAction;
    ActDelPro: TAction;
    ActAddPrice: TAction;
    ActDelPrice: TAction;
    ActEdtPro: TAction;
    Bp1: TBTBeeper;
    Product: TADOQuery;
    Products: TDataSource;
    ActSave: TDataSetPost;
    cxMenu: TcxGridPopupMenu;
    cxSplitter1: TcxSplitter;
    PopupMenu1: TPopupMenu;
    WhMnu: TMenuItem;
    SyBmSzMnu: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    XgLbMc: TMenuItem;
    N3: TMenuItem;
    nocatemnu: TMenuItem;
    siLangLinked1: TsiLangLinked;
    LeftPnl: TAutoPanel;
    Vst: TVirtualStringTree;
    Splitter2: TSplitter;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    GridProduct: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    SetBtn: TToolButton;
    ToolButton2: TToolButton;
    OkBtn: TToolButton;
    CancelBtn: TToolButton;
    PnlPic: TAutoPanel;
    cdsHxPic: TADOQuery;
    dsHxPic: TDataSource;
    BoxHxPic: TcxDBImage;
    LblHxPic: TStaticText;
    ImgNo: TcxImage;
    New2Btn: TToolButton;
    CopyToBtn: TToolButton;
    View1CPBH: TcxGridDBColumn;
    PrnBtn: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    MsgPnl: TAutoPanel;
    Pnltop: TAutoPanel;
    Label1: TLabel;
    BoxCPBH: TcxTextEdit;
    Label2: TLabel;
    BoxCPMC: TcxTextEdit;
    Label3: TLabel;
    BoxCPGG: TcxTextEdit;
    Label4: TLabel;
    BoxKHCPBH: TcxTextEdit;
    Label5: TLabel;
    BoxHXMC: TcxTextEdit;
    Label6: TLabel;
    BoxCOLOR: TcxTextEdit;
    BtnSEE: TSpeedButton;
    BtnClear: TSpeedButton;
    btnInport: TToolButton;
    btn2: TToolButton;
    ImgYesNo: TImage;
    PnlBom: TPgtPanel;
    PnlTool2: TAutoPanel;
    LvBom: TcxGridLevel;
    BomGrid: TcxGrid;
    ViewBom: TcxGridDBBandedTableView;
    cdsBOM: TADOQuery;
    dsBOM: TDataSource;
    ViewXH: TcxGridDBBandedColumn;
    ViewLB: TcxGridDBBandedColumn;
    ViewBM: TcxGridDBBandedColumn;
    ViewMC: TcxGridDBBandedColumn;
    ViewGX: TcxGridDBBandedColumn;
    ViewDH: TcxGridDBBandedColumn;
    ViewDW: TcxGridDBBandedColumn;
    ViewID: TcxGridDBBandedColumn;
    importBtn: TSpeedButton;
    InsRecBtn: TSpeedButton;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    FreshBomBtn: TSpeedButton;
    ToolButton7: TToolButton;
    BomBtn: TToolButton;
    BtnSaveBom: TSpeedButton;
    SaveDialog1: TSaveDialog;
    ViewML: TcxGridDBBandedColumn;
    ViewYS: TcxGridDBBandedColumn;
    ViewBZ: TcxGridDBBandedColumn;
    ViewMF: TcxGridDBBandedColumn;
    ViewCC: TcxGridDBBandedColumn;
    ViewCZ: TcxGridDBBandedColumn;
    ViewGYS: TcxGridDBBandedColumn;
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FreshBtnClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure LTreeBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure ActAddCateExecute(Sender: TObject);
    Procedure ActAddSubCateExecute(Sender: TObject);
    Procedure ActDelCateExecute(Sender: TObject);
    Procedure ProductAfterOpen(DataSet: TDataSet);
    Procedure ProductAfterClose(DataSet: TDataSet);
    Procedure FormCreate(Sender: TObject);
    Procedure ActAddProExecute(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure ActEdtProExecute(Sender: TObject);
    Procedure ActDelProExecute(Sender: TObject);
    Procedure ProductAfterPost(DataSet: TDataSet);
    Procedure ProductAfterCancel(DataSet: TDataSet);
    Procedure ProductBeforeOpen(DataSet: TDataSet);
    Procedure AdsPriceNewRecord(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure SyBmSzMnuClick(Sender: TObject);
    procedure XgLbMcClick(Sender: TObject);
    procedure WhMnuClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure nocatemnuClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure View1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure BoxCpPicDblClick(Sender: TObject);
    procedure ActDelCateUpdate(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure SetBtnClick(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure View1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure New2BtnClick(Sender: TObject);
    procedure CopyToBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure VstGetHint(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; var LineBreakStyle: TVTTooltipLineBreakStyle;
      var HintText: WideString);
    procedure PrnBtnClick(Sender: TObject);
    procedure BtnSEEClick(Sender: TObject);
    procedure BtnClearClick(Sender: TObject);
    procedure BoxCPBHKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnInportClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormResize(Sender: TObject);
    procedure FreshBomBtnClick(Sender: TObject);
    procedure cdsBOMAfterOpen(DataSet: TDataSet);
    procedure cdsBOMAfterClose(DataSet: TDataSet);
    procedure AppRecBtnClick(Sender: TObject);
    procedure InsRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure cdsBOMNewRecord(DataSet: TDataSet);
    procedure importBtnClick(Sender: TObject);
    procedure BomBtnClick(Sender: TObject);
    procedure cdsBOMAfterEdit(DataSet: TDataSet);
    procedure cdsBOMAfterInsert(DataSet: TDataSet);
    procedure BtnSaveBomClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FisSelMode:Boolean;
    FDisRun: Boolean; //在某些状态下禁止运行某些代码
    FModifiedData: Integer;
    OpenHxBH:string; //打开的花型图片编号
    OldLbMc:string;
    FCurBigCate:string;
    procedure SetisSelMode(const Value:Boolean);
    procedure SetCurBigCate(Value:string);
    Procedure ShowMsg(Msg: String = ''); //显示信息
    Procedure HideMsg; //隐藏信息

    Procedure OpenProductData(Path: String = ''); //打开产品表的数据
    Procedure OpenProductDataBySeaech; //根据搜索条件打开产品表的数据
//    Procedure ShowProductEditDlg(ModiData: integer = 1; Moditype: integer = 0); //打开编辑产品对话框

    Procedure CngLbName(Node: PVirtualNode; Level: Integer; alevelTxt: String);
    Procedure ChangLbToNewLb(OldCode,OldPath, NewPath: String);

    procedure ApplyHxIMG;  //打开花型图片

    procedure SetNodePage(Node:PVirtualNode);  //设置节点对应的显示页面
    function GetNode1stCate(Node:PVirtualNode):string; //获取节点的一级大类名称
    procedure SetViewBackPic(LbMc:string);  //设置表格的背景图片
    procedure SetCateViewColumn(LbMc:string);  //设置类别可显示的列
    procedure SaveCateViewColumn(LbMc:string);  //保存设置类别可显示的列
    function GetFldLstByCate(LbMc:String):string;   //根据类别获取显示的字段列表
    procedure CreateMustComfirmColumn;  //建立"需确认"列
    procedure rePostionPnlBOM;   //调整位置
    procedure OpencdsBOM(SKU:string); //打开SKU对应的BOM清单

    function GetDefaLB():string;
  Public
    { Public declarations }
    PinitWhere:string;  //初始化的查询条件
    Procedure OpenProductDataByInit(initWhere:string=''); //根据初始化条件打开产品表的数据
    property isSelMode:Boolean read FisSelMode write SetisSelMode;
    property CurBigCate:string read FCurBigCate write SetCurBigCate;  //当前的大类名称
  End;

function SelProduct(WrtSet:TDataSet=nil;UseCN:Boolean=False;UseHX:Boolean=False;initWhere:string=''):String;   //选择产品,返回产品编号
procedure WrtProductInfo(CpBH:string;WrtSet:TDataSet;UseCN:Boolean=False;UseHX:Boolean=False;NoCover:Boolean=False);   //写入产品信息

Function AutoAddCPInfo(CPLX,sPM,sGG,sYs:string):string;   //自动增加产品信息,如果不存在话

Var
  FrmProductNew: TFrmProductNew;

Implementation

Uses Values, Sv_Data, uAddCategory, MyPublic, uProductEdit, CateCreateUnit,
     uProductPrice, Select_DEPT, MyDialog , View_Pic, Grid_Style,
     PrtCateFldSet, uSelectCategory, PreviewForm, Product_XlsImport, Ean13unit,
     STRBarcodeFun,Material_Library;

{$R *.dfm}

procedure WrtProductInfo(CpBH:string;WrtSet:TDataSet;UseCN:Boolean;UseHX:Boolean;NoCover:Boolean);   //写入产品信息
var
  Qry:TADOQuery;
  Ids:String;
  BhList:TStrings;
  Idx,Cnt:Integer;
begin
  if Trim(CpBH)='' then Exit;
  BhList := TStringList.Create;
  Qry := TADOQuery.Create(nil);
  try
    SetStrToList(CpBH,BhList);
    Ids := '';
    for Idx := 0 to BhList.Count - 1 do begin
      if Ids<>'' then Ids := Ids +',';
      Ids := Ids + addYH(BhList.Strings[Idx]);
    end;
    if Ids='' then Ids := addYH('');
    Ids := '('+ Ids +')';
    
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 产品表 ';
    Qry.SQL.Add('Where 产品编号 in '+ Ids);
    Qry.SQL.Add(' Or 产品名称 in ' + Ids);
    Qry.Open;
    Qry.First;
    Cnt := 0;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt>1 then WrtSet.Append;
      if NoCover=False then begin
        CopyRecord(Qry,WrtSet,'ID,备注');
      end else begin
        CopyRecordNoOver(Qry,WrtSet);
      end;
      Sv_Data.SampleData(WrtSet,'来源类型','产品表');
      Sv_Data.SampleData(WrtSet,'工厂简称',Qry,'供应商');
      if WrtSet.FindField('产品分类')<>nil then begin
        Sv_Data.SampleData(WrtSet,'产品分类',Qry,'产品类别');
      end;
      if WrtSet.FindField('面料名称')<>nil then begin
        Sv_Data.SampleData(WrtSet,'面料名称',Qry,'花型名称');
      end;
      if WrtSet.FindField('颜色或坯布')<>nil then begin
        Sv_Data.SampleData(WrtSet,'颜色或坯布',Qry,'颜色');
      end;
      if WrtSet.FindField('工艺')<>nil then begin
        Sv_Data.SampleData(WrtSet,'工艺',Qry,'做工');
      end;
      if WrtSet.FindField('包型')<>nil then begin
        Sv_Data.SampleData(WrtSet,'包型',Qry,'产品款式');
      end;
      if WrtSet.FindField('产品中文名称')<>nil then begin
        Sv_Data.SampleData(WrtSet,'产品中文名称',Qry,'中文名称');
      end;
      if WrtSet.FindField('单位')<>nil then begin
        Sv_Data.SampleData(WrtSet,'单位',Qry,'数量单位');
      end;
//      Sv_Data.SampleData(WrtSet,'花型编号',Qry,'客户产品编号');

      Sv_Data.SampleData(WrtSet,'单箱数',MyStrToFloatDef(GetSS(Qry,'装箱数量'),0));

//      ShowMessage('1: UseHX:'+ IIF(UseHX,'True','False') +'UseCN:'+IIF(UseCN,'True','False'));

      if SameText('ZTEX',DefaDataBase)=True then begin
        if UseHX=True then  begin  //如果使用花型名称代替产品名称
          Sv_Data.SampleData(WrtSet,'产品名称',Qry,IIF(UseCN,'花型名称','花型英文名称'));
        end else begin
          Sv_Data.SampleData(WrtSet,'产品名称',Qry,IIF(UseCN,'中文名称','产品名称'));
        end;
      end else begin
        if UseCN then begin
          Sv_Data.SampleData(WrtSet,'产品名称',Qry,'中文名称');
        end;
      end;

      if WrtSet.FindField('辅料图')<>nil then begin
        if GetSS(WrtSet,'客户产品编号')<>'' then begin
          GetHXPiC(WrtSet,'辅料图',GetSS(WrtSet,'客户产品编号'));  //获取产品的图片
        end;
      end;

      if WrtSet.FindField('花型图片')<>nil then begin
        if GetSS(Qry,'客户产品编号')<>'' then begin
          GetHXPiC(WrtSet,'花型图片',GetSS(Qry,'客户产品编号'));  //获取产品的图片
        end;
      end;

      if WrtSet.FindField('产品图片')<>nil then begin
        if GetSS(Qry,'客户产品编号')<>'' then begin
          GetHXPiC(WrtSet,'产品图片',GetSS(Qry,'客户产品编号'));  //获取产品的图片
        end;
      end;

      Qry.Next;
    end;
    if WrtSet.State in [dsInsert,dsEdit] then WrtSet.Post;
  finally
    BhList.Free;
    Qry.Free;
  end;
end;

function SelProduct(WrtSet:TDataSet=nil;UseCN:Boolean=False;UseHX:Boolean=False;initWhere:string=''):String;   //选择产品,返回产品编号
var
  Cpbhs,Cpbh:string;
  Idx,Kdx:Integer;
begin
  Result := '';
  if SameText('ZTEX',DefaDataBase)=False then begin
    UseHX := False;               //强制产品名称不使用花型名称
  end;
  if SameText('JHMData',DefaDataBase)=True then begin
    UseHX := False;               //强制产品名称不使用花型名称
    UseCN := True;                //强制使用中文产品名称
  end;
  With TFrmProductNew.Create(Application) do begin
    isSelMode := True;
    PinitWhere:=initWhere;
    if ShowModal=mrOk then begin
      if View1.Controller.SelectedRowCount>0 then begin
        Kdx := View1.GetItemIndex('产品编号');
        if Kdx=-1 then begin
          MessageError('表格中,不能定位产品编号列');
          Free;
          Exit;
        end;
        Cpbhs:='';
        for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
          Cpbh := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
          if Cpbhs<>'' then Cpbhs := Cpbhs +',';
          Cpbhs := Cpbhs+ Cpbh;
        end;
      end else begin
        Cpbhs := Product.FieldByName('产品编号').AsString;
      end;
      Result := Cpbhs;
      if Assigned(WrtSet) and WrtSet.Active then begin
        WrtProductInfo(Cpbhs,WrtSet,UseCN,UseHX);
      end;
    end;
    Free;
  end;
end;

Procedure SplitPath(Var Path: String; Var Item: String); //将路径拆分为父路径和当前条目
Var
  I, Idx: Integer;
  VPath: String;
Begin
  vPath := Path;
  While Path[Length(VPath)] = '\' Do
    VPath := Copy(VPath, 1, Length(VPath) - 1);
  Item := '';
  Idx := 1;
  For I := Length(VPath) Downto 1 Do Begin
    If vPath[i] = '\' Then Begin
      Idx := I;
      Break;
    End;
    Item := vPath[i] + Item;
  End;
  Path := Copy(VPath, 1, Idx - 1);
End;

procedure TFrmProductNew.SetBtnClick(Sender: TObject);
begin
  if not (IsManager or (Pos('ALLOWSETCATEFLD',UpperCase(PMenu))>0)) then begin
    MessageError('您没有权限设置产品类别显示字段!');
    Exit;
  end;
  SetPrtCateFld(CurBigCate);  //设置产品大类字段显示
  if MessageYesCancel('你需要重建当前表格有显示格式吗?')=mrYes then begin
    View1.ClearItems ;
    OldLbMc := '';
    SetNodePage(Vst.FocusedNode);  //设置节点对应的显示页面
  end;
end;

procedure TFrmProductNew.SetisSelMode(const Value: Boolean);
begin
  if Value=True then begin
    PnlBom.Visible:=False;
    View1.OptionsSelection.CellMultiSelect := False;
    View1.OptionsSelection.MultiSelect := True;
    if View1.GetItemIndex('产品编号')=-1 then begin
      with View1.CreateColumn do begin
        DataBinding.FieldName := '产品编号';
        Width := 80;
      end;
    end;

    NewCatBtn.Visible := False;
    NewSubBtn.Visible := False;
    DelCatBtn.Visible := False;
    ToolButton3.Visible := False;

    DelBtn.Visible := False;
    ToolButton2.Visible := False;
    SetBtn.Visible := False;
    ToolButton13.Visible := False;
    SaveBtn.Visible := False;
    ToolButton14.Visible := False;
    ExitBtn .Visible := False;
    ToolButton1.Visible := False;

    OkBtn.Visible := True;
    CancelBtn.Visible := True;
  end;
  if FisSelMode=Value then Exit;
  FisSelMode := Value;
end;



procedure TFrmProductNew.SetNodePage(Node: PVirtualNode);
var
  Lv:Integer;
  LbData: PLbData;
begin
  if Assigned(Node)=False then Exit;
  Lv := Vst.GetNodeLevel(Node);
  while Lv>0 do begin
    if Assigned(Node.Parent)=False then Break;
    Node := Node.Parent;
    Lv := Vst.GetNodeLevel(Node);
  end;
  LbData := Vst.GetNodeData(Node);

  CurBigCate:= LbData.Mc;  //当前的大类名称

  SetCateViewColumn(LbData.Mc);  //设置类别可显示的列

  SetViewBackPic(LbData.Mc);  //设置表格的背景图片
end;

procedure TFrmProductNew.SetViewBackPic(LbMc: string);
var
  Bmp:TBitmap;
  toX,toY:Integer;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.Canvas.Brush.Color := clWhite;
    Bmp.Width := cxPage1.Width;
    Bmp.Height := cxPage1.Height;
    Bmp.Canvas.Font.Size := 40;
    Bmp.Canvas.Font.Color := clBtnFace;

    toX := (Bmp.Width - Bmp.Canvas.TextWidth(LbMc)) div 2;
    toY := Trunc((Bmp.Height - Bmp.Canvas.TextHeight(LbMc)) * (4/5));

    Bmp.Canvas.TextOut(toX,toY,LbMc);
    View1.BackgroundBitmaps.Background.Assign(Bmp);
  finally
    Bmp.Free;
  end;
end;

Procedure TFrmProductNew.ShowMsg(Msg: String = ''); //显示信息
Begin
  Screen.Cursor := crSQLWait;
  If MsgPnl.Tag < 1 Then Begin
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
    MsgPnl.Tag := 1;
    MsgPnl.BringToFront;
  End;
  If Not MsgPnl.Visible Then MsgPnl.Visible := True;
  If Msg <> '' Then
    MsgPnl.Caption := Msg;
  Application.ProcessMessages;
End;

Procedure TFrmProductNew.HideMsg; //隐藏信息
Begin
  Screen.Cursor := crDefault;
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

procedure TFrmProductNew.importBtnClick(Sender: TObject);
begin
  SelectMaterial(cdsBOM);      //选择物料
end;

procedure TFrmProductNew.VstGetHint(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex;
  var LineBreakStyle: TVTTooltipLineBreakStyle; var HintText: WideString);
Var
  LbData: PLbData;
Begin
  If Not Assigned(Node) Then Exit;
  LbData := Sender.GetNodeData(Node);
  HintText := Format('%s [%s]',[LbData.Mc,LbData.Code]);
end;

Procedure TFrmProductNew.VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
  Column: TColumnIndex; TextType: TVSTTextType; Var CellText: WideString);
Var
  LbData: PLbData;
Begin
  If Not Assigned(Node) Then Exit;
  LbData := Sender.GetNodeData(Node);
  CellText := LbData.Mc;
End;

procedure TFrmProductNew.OkBtnClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TFrmProductNew.OpencdsBOM(SKU: string);    //打开SKU对应的BOM清单
begin
  if cdsBOM.Tag=-1 then Exit;
  if cdsBOM.Tag=0 then begin
    if TblExist('BOM清单')=False then begin
      PnlBom.Hide;
      cdsBOM.Tag:=-1;
      Exit;
    end else begin
      cdsBOM.Tag:=1;
    end;
  end;
  if BtnSaveBom.Enabled and cdsBOM.Active then BtnSaveBom.Click;  //如果有修改数据,先保存数据

  if SKU='' then SKU:=GetSS(Product,'产品编号');
  PnlBom.Hint:=SKU;
  PnlBom.Caption:=Format('BOM 清单(SKU:%s)',[SKU]);
  ViewBom.BeginUpdate;
  try
    ReplaceSQLSet(cdsBOM,'SKU='+addYH(SKU));
    cdsBOM.Open;
  finally
    ViewBom.EndUpdate;
  end;
end;

Procedure TFrmProductNew.OpenProductData(Path: String = ''); //打开产品表的数据
Var
  TranSQL,FldLst: String;
Begin
  if Product.State in [dsInsert,dsEdit] then Product.Post;
  FldLst := GetFldLstByCate(Path);   //根据类别获取显示的字段列表
  if Pos('花型编号',FldLst)=0 then FldLst:=FldLst+',花型编号';
  if Pos('客户产品编号',FldLst)=0 then FldLst:=FldLst+',客户产品编号';
  TranSQL := '(类别=''' + Path + ''') Or (类别 Like ''' + Path + '\%'')';
  If Trim(Path) = '' Then TranSQL := 'ISNULL(类别,'''')=''''';
  if ProDuct.Active then Product.Close;
  Product.SQL.Clear;
  Product.SQL.Add('Select '+ FldLst+' From 产品表 ');
  ReplaceSQLSet(ProDuct, TranSQL);
  Try
    ShowMsg(); //显示信息
    Try
      Product.Open;
    Except
      CopyTo(Product.SQL.Text);
    End;
  Finally
    HideMsg;
  End;
End;

Procedure TFrmProductNew.OpenProductDataByInit(initWhere:string=''); //根据初始化条件打开产品表的数据
Var
  FldLst: String;
Begin
  FldLst := GetFldLstByCate('成品');   //根据类别获取显示的字段列表
  if Pos('花型编号',FldLst)=0 then FldLst:=FldLst+',花型编号';
  if Pos('客户产品编号',FldLst)=0 then FldLst:=FldLst+',客户产品编号';
  if ProDuct.Active then Product.Close;
  Product.SQL.Clear;
  Product.SQL.Add('Select '+ FldLst+' From 产品表 ');
  Product.SQL.Add('Where (1=1) ');
  if initWhere='' then initWhere:=PinitWhere;
  initWhere := Trim(initWhere);
  if initWhere<>'' then begin
    if SameText('and ',Copy(initWhere,1,4))=False then initWhere:='and '+initWhere;
    Product.SQL.Add(initWhere);
  end;
  Try
    ShowMsg(); //显示信息
    Try
      Product.Open;
    Except
      CopyTo(Product.SQL.Text);
    End;
  Finally
    HideMsg;
  End;
end;

procedure TFrmProductNew.OpenProductDataBySeaech; //根据搜索条件打开产品表的数据
Var
  TranSQL: String;
Begin
  TranSQL:='(1=1)';
  if Trim(BoxCPBH.Text)<>'' then begin
    TranSQL := TranSQL+ ' and 产品编号 like '+ AddYH('%'+Trim(BoxCPBH.Text)+'%');
  end;
  if Trim(BoxCPMC.Text)<>'' then begin
    TranSQL := TranSQL+ ' and (中文名称 like '+ AddYH('%'+Trim(BoxCPMC.Text)+'%');
    TranSQL := TranSQL+ ' OR 产品名称 like '+ AddYH('%'+Trim(BoxCPMC.Text)+'%') +')';
  end;
  if Trim(BoxCPGG.Text)<>'' then begin
    TranSQL := TranSQL+ ' and 产品规格 like '+ AddYH('%'+Trim(BoxCPGG.Text)+'%');
  end;
  if Trim(BoxKHCPBH.Text)<>'' then begin
    TranSQL := TranSQL+ ' and 客户产品编号 like '+ AddYH('%'+Trim(BoxKHCPBH.Text)+'%');
  end;
  if Trim(BoxHXMC.Text)<>'' then begin
    TranSQL := TranSQL+ ' and (花型名称 like '+ AddYH('%'+Trim(BoxHXMC.Text)+'%');
    TranSQL := TranSQL+ ' OR 花型英文名称 like '+ AddYH('%'+Trim(BoxHXMC.Text)+'%') +')';
  end;
  if Trim(BoxCOLOR.Text)<>'' then begin
    TranSQL := TranSQL+ ' and 颜色 like '+ AddYH('%'+Trim(BoxCOLOR.Text)+'%');
  end;

  ReplaceSQLSet(ProDuct, TranSQL);
  Try
    ShowMsg(); //显示信息
    Try
      Product.Open;
    Except
      CopyTo(Product.SQL.Text);
    End;
  Finally
    HideMsg;
  End;
end;

Procedure TFrmProductNew.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  LbData: PLbData;
  Path: String;
Begin
  ActAddSubCate.Enabled := Assigned(Node);
  ActDelCate.Enabled := Assigned(Node);
  ActAddPro.Enabled := Assigned(Node);
  New2Btn.Enabled := Assigned(Node);
  If Not Assigned(Node) Then Exit;
  SetNodePage(Node);  //设置节点对应的显示页面
  LbData := Vst.GetNodeData(Node);
  Bar1.Panels[0].Text := LbData.Mc;
  Path := Vst.GetNodePath(Node);
  Bar1.Panels[1].Text := Format('(%s)%s',[LbData.Code,Path]);
  OpenProductData(Path); //打开产品表的数据
End;

Procedure TFrmProductNew.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

procedure TFrmProductNew.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Product.State in [dsInsert,dsEdit] then Product.Post;
  if BtnSaveBom.Enabled and cdsBOM.Active then BtnSaveBom.Click;  //保存BOM数据
end;

Procedure TFrmProductNew.FreshBtnClick(Sender: TObject);
Var
  UseTime: String;
Begin
  Try
    Screen.Cursor := crSQLWait;
    Bar1.Panels[0].Text := '正在刷新目录树...';
    Bar1.Panels[1].Text := '';
    UseTime := ReFreshTreeAdv(Vst); //高级刷新树
    Bar1.Panels[0].Text := '本次刷新共用了' + UseTime + '毫秒';
    if OldLbMc='' then begin
      if Vst.FindNodeByPath('成品')<>nil then begin
        SetNodePage(Vst.FindNodeByPath('成品'));
      end else
      if Vst.GetFirst<>nil then begin
        SetNodePage(Vst.GetFirst);
      end;
    end;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

function TFrmProductNew.GetDefaLB: string;
var
  sDefaLB:string;
  Node:PVirtualNode;
begin
  sDefaLB:='';
  Node:=Vst.FocusedNode;
  if Assigned(Node) then begin
    sDefaLB:=Vst.GetNodePath(Node);
  end;
  Result:=sDefaLB;
end;

function TFrmProductNew.GetFldLstByCate(LbMc: String):String;  //根据类别获取显示的字段列表
var
  Qry:TADOQuery;
  Flds,Fld:string;
  Pat:Integer;
begin
  Result :='*';
  if LbMc='' then begin
    Exit;
  end;
  Pat := Pos('\',LbMc);
  if Pat>0 then LbMc := Copy(LbMc,1,Pat-1);   //仅第一大类
  Flds :='';
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select 字段名称 From 产品表分类字段 ');
    Qry.SQL.Add('Where 产品大类='+addYH(LbMc));
    Qry.SQL.Add('  and (显示=''显示'' ');
    Qry.SQL.Add('   Or 字段名称=''产品编号'' ');
    Qry.SQL.Add('   Or 字段名称=''类别'' ');
    Qry.SQL.Add('   Or 字段名称=''需确认'' ');
    Qry.SQL.Add('   Or 字段名称=''产品名称'' ');
    Qry.SQL.Add('   Or 字段名称=''中文名称'' ');
    Qry.SQL.Add('   Or 字段名称=''使用部门'') ');

    Qry.SQL.Add('Order By 序号 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Fld := GetSS(Qry,'字段名称');
      if Flds<>'' then Flds := Flds +',';
      Flds := Flds + Fld;
      Qry.Next;
    end;
    if Flds='' then Flds:='*';
    Result := Flds ;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

function TFrmProductNew.GetNode1stCate(Node: PVirtualNode): string;  //获取节点的一级大类名称
var
  Lv:Integer;
  LbData: PLbData;
begin
  Result := '';
  if Assigned(Node)=False then Exit;
  Lv := Vst.GetNodeLevel(Node);
  while Lv>0 do begin
    if Assigned(Node.Parent)=False then Break;
    Node := Node.Parent;
    Lv := Vst.GetNodeLevel(Node);
  end;
  LbData := Vst.GetNodeData(Node);
  Result := lbData.Mc;
end;

Procedure TFrmProductNew.LTreeBtnClick(Sender: TObject);
Begin
  LeftPnl.Visible := Not LeftPnl.Visible;
  If LeftPnl.Visible Then
    LTreeBtn.Caption := '隐藏'
  Else
    LTreeBtn.Caption := '显示';
End;

procedure TFrmProductNew.New2BtnClick(Sender: TObject);
var
  Cpbh,NewCpBh,sLeft:string;
  Qry0,Qry1:TADOQuery;
Begin
  Cpbh:=GetSS(Product,'产品编号');
  if Cpbh='' then begin
    MessageError('请先选择一个有效的产品记录!');
    Exit;
  end;
  sLeft:=Cpbh;
  if Pos('-',sLeft)>0 then begin
    sLeft:=Copy(sLeft,1,Pos('-',sLeft)-1);
  end;
  NewCpBh:=GetNextMaxNo('产品表','产品编号',sLeft+'-',2);

  FDisRun := True;
  Qry0:=CreateAdoQ(ltBatchOptimistic);
  Qry1:=CreateAdoQ(ltOptimistic);
  try
    Qry0.SQL.Text:='Select * FROM 产品表 WHERE 产品编号='+addYH(CPbh);
    Qry1.SQL.Text:='Select * FROM 产品表 WHERE 产品编号='+addYH(NewCpBh);
    Qry0.Open;
    if Qry0.RecordCount=0 then raise Exception.Create('SKU:'+cpbh+'没有数据!');
    Qry1.Open;
    if Qry1.RecordCount>0 then raise Exception.Create('SKU:'+NewCpBh+'已经存在,请重试!');
    Qry1.Append;
    CopyRecord(Qry0,Qry1,'ID,产品编号');
    SampleData(Qry1,'产品编号',NewCpBh);
    Qry1.Post;
  finally
    Qry0.Free;
    Qry1.Free;
    FDisRun := False;
  end;
  EditProduct(NewCpBh,GetDefaLB); //编辑新产品资料
end;

Procedure TFrmProductNew.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmProductNew.ActAddCateExecute(Sender: TObject);
Var
  LbData: PLbData;
  Node: PVirtualNode;
  NewCate,CateBH: String;
Begin
  NewCate := ShowAddCategory('<顶级目录>', Self);
  if Pos('|',NewCate)>0 then begin
    CateBH := Copy(NewCate,Pos('|',NewCate)+1,100);
    NewCate := Copy(NewCate,1,Pos('|',NewCate)-1);
  end;
  If NewCate = '' Then Exit;
  If FldValueExist('产品类别', '类别名称', NewCate) Then Begin
    ShowMessage('类别名称:' + NewCate + #13 + '已经存在,不能增加!');
    Exit;
  End;
  If NewCate <> '' Then Begin
    Vst.BeginUpdate;
    Try
      SaveNewCate(NewCate,CateBH); //保存新类
      Node := Vst.AddChild(Nil);
      LbData := Vst.GetNodeData(Node);
      LbData.Mc := NewCate;
      Vst.FocusedNode := Node;
      Vst.Selected[Node] := True;
    Finally
      Vst.EndUpdate;
    End;
  End;
End;

Procedure TFrmProductNew.ActAddSubCateExecute(Sender: TObject);
Var
  Lv: Integer;
  LbData: PLbData;
  Node, Pd: PVirtualNode;
  NewCate, Path, CateBH: String;
Begin
  Pd := Vst.FocusedNode;
  If Not Assigned(Pd) Then Exit;
  Lv := Vst.GetNodeLevel(Pd);
  If Lv >= High(CnNum) - 1 Then Begin
    Bp1.PlayDefaultSound;
    ShowMessage('子类增加超出上限,不能再增子类!' + #13 + '最大子类的级别' + CnNum[High(CnNum)] + '级!');
    Exit;
  End;
  Path := Vst.GetNodePath(Pd);
  NewCate := ShowAddCategory('上级目录:' + Path, Self);
  if Pos('|',NewCate)>0 then begin
    CateBH := Copy(NewCate,Pos('|',NewCate)+1,100);
    NewCate := Copy(NewCate,1,Pos('|',NewCate)-1);
  end;
  If NewCate = '' Then Exit;
  If FldValueExist('产品类别', '类别名称', Path + '\' + NewCate) Then Begin
    Bp1.PlayDefaultSound;
    ShowMessage('类别名称:' + NewCate + #13 + '已经存在,不能增加!');
    Exit;
  End;
  If NewCate <> '' Then Begin
    Try
      SaveNewCate(Path + '\' + NewCate,CateBH); //保存新类
      Vst.BeginUpdate;
      Node := Vst.AddChild(Pd);
      LbData := Vst.GetNodeData(Node);
      LbData.Mc := NewCate;
      Vst.Expanded[Pd] := True;
      Vst.FocusedNode := Node;
      Vst.Selected[Node] := True;
    Finally
      Vst.EndUpdate;
    End;
  End;
End;

Procedure TFrmProductNew.ActDelCateExecute(Sender: TObject);
Var
  Node: PVirtualNode;
  Path: String;
  Qry: TAdoQuery;
Begin
  Node := Vst.FocusedNode;
  If Not Assigned(Node) Then Exit;
  if not (IsManager or (Pos('ALLOWDELCATE',UpperCase(PMenu))>0)) then begin
    MessageError('您没有权限删除产品类别!');
    Exit;
  end;

  Bp1.PlayDefaultSound;
  If MessageDlg('是否删除当前产品类别?' + #13 + '警告:如果选择"是",那么对应的子类及相关产品信息都将被删除.',
    MtWarning, [MbYes, MbCancel], 0) <> MrYes Then Exit;
  Path := Vst.GetNodePath(Node);
  Qry := TAdoQuery.Create(Self);
  Vst.BeginUpdate;
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Delete 厂家价格 ';
    Qry.SQL.Add('Where 产品编号 in ( Select 产品编号 From 产品表 ');
    Qry.SQL.Add('  Where (类别 =''' + Path + ''') or (类别 like ''' + Path + '\%''))');
    Qry.ExecSQL;
    If Qry.Active Then Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Text := 'Delete 产品表 ';
    Qry.SQL.Add('Where (类别 =''' + Path + ''') or (类别 like ''' + Path + '\%'')');
    Qry.ExecSQL;
    If Qry.Active Then Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Text := 'Delete 产品类别 ';
    Qry.SQL.Add('Where (类别名称 =''' + Path + ''') or (类别名称 like ''' + Path + '\%'')');
    Qry.ExecSQL;
    If Qry.Active Then Qry.Close;
    Vst.DeleteNode(Node);
  Finally
    Vst.EndUpdate;
    Qry.Free;
    Bp1.PlayDefaultSound;
  End;
End;

procedure TFrmProductNew.ActDelCateUpdate(Sender: TObject);
begin
  ActDelCate.Enabled := IsManager or (Pos('ALLOWDELCATE',UpperCase(PMenu))>0) ;
end;

Procedure TFrmProductNew.ProductAfterOpen(DataSet: TDataSet);
Begin
  ActAddPro.Enabled := True;
  ActEdtPro.Enabled := True And (DataSet.RecordCount > 0);
  ActDelPro.Enabled := True And (DataSet.RecordCount > 0);
  FDisRun := False; //在某些状态下禁止运行某些代码
  View1.CreateDefaultFooter();
  ApplyHxIMG;
  OpencdsBOM('');    //打开SKU对应的BOM清单
End;

Procedure TFrmProductNew.ProductAfterClose(DataSet: TDataSet);
Begin
  FDisRun := True; //在某些状态下禁止运行某些代码
  ActAddPro.Enabled := False;
  ActEdtPro.Enabled := False;
  ActDelPro.Enabled := False;
End;

//Procedure TFrmProductNew.ShowProductEditDlg(ModiData: integer = 1; Moditype: integer = 0); //打开编辑产品对话框
//Var
//  NewForm: TFrmProductEdit;
//  Node: PVirtualNode;
//  Path,BigCate,CPZWMC,CPYWMC,oldCPBH,CpBh,Category: String;
//  LbData: PLbData;
//  Qry:TADOQuery;
//  cpxhLen:Integer;
//Begin
//  oldCPBH := 'PRT';
//  Node := Vst.FocusedNode;
//  if Assigned(Node) then begin
//    LbData := Vst.GetNodeData(Node);
//    oldCPBH := LbData.Code;
//  end;
//  cpxhLen := Length(oldCPBH)-3;
//  if cpxhLen<5 then cpxhLen := 5;
//
////  oldCPBH := Copy(oldCPBH,1,3);
////  if oldCPBH='' then oldCPBH:='PRT';
//  case Moditype of
//    0:CpBh := Sv_Data.GetSS(Product,'产品编号');
//    1,2:CpBh := GetNextMaxNo('产品表','产品编号',oldCPBH,cpxhLen);
//  end;
//  Path := '';
//  Node := Vst.FocusedNode;
//  If Assigned(Node) Then
//    Path := Vst.GetNodePath(Node);
//  BigCate := GetNode1stCate(Node);  //获取一级大类名称
//  if Moditype=1 then begin  //在加空记录的时候
//    Category := '';
//    If Assigned(Vst.FocusedNode) Then
//      category := Vst.GetNodePath(Vst.FocusedNode);
//    If copy(category, length(category), 1) = '\' Then
//      category := copy(category, 1, length(category) - 1);
//  end;
//  NewForm := TFrmProductEdit.Create(Self);
//  Try
//    With NewForm Do Begin
//      PModiType := Moditype;
//      PDefaLeft := oldCPBH;
//      if EdtProduct.Active then EdtProduct.Close;
//      EdtProduct.SQL.Add('Select * From 产品表 ');
//      EdtProduct.SQL.Add('Where 产品编号='+AddYH(CpBh));
//      EdtProduct.Open;
//      isNew := EdtProduct.RecordCount=0 ;
//      dsEditProduct.DataSet := EdtProduct;
//      SetCateEditPage(BigCate);  //设置编辑页面
//      CreateEdtRowByCate(BigCate);
//      If ModiData = 0 Then Begin
//        BtnOk.Enabled := False;
//        SetControlsReadOnly;
//      End;
//      case Moditype of
//        0:;  //编辑旧数据
//        1: begin   //加空记录
//              LbData := Vst.GetNodeData(Node);
//              CPZWMC := LbData.Mc;
//              CPYWMC := GetFldValue('F_产品类别中英文对照','类别英文名称','类别中文名称='+addYH(CPZWMC));
//              EdtProduct.Append;
//              EdtProduct.FieldByName('产品编号').AsString := CPBH;
//              EdtProduct.FieldByName('产品类别').AsString := BigCate;
//              EdtProduct.FieldByName('类别').AsString := Path;
//              EdtProduct.FieldByName('产品名称').AsString := CPYWMC;
//              EdtProduct.FieldByName('中文名称').AsString := CPZWMC;
//              EdtProduct.FieldByname('类别').AsString := Category;
//              EdtProduct.FieldByname('使用部门').AsString := ';' + Pbmmc + ';';
//           end;
//        2: begin //复制并加新数据
//              Qry:=TADOQuery.Create(nil);
//              try
//                Qry.Connection := SvData.ADOC;
//                Qry.SQL.Add('Select * From 产品表 ');
//                Qry.SQL.Add('Where 产品编号='+ADDYH(Sv_Data.GetSS(Product,'产品编号')));
//                Qry.Open;
//                EdtProduct.Append;
//                CopyRecord(Qry,EdtProduct,'产品编号,流转码,ID');
//                EdtProduct.FieldByName('产品编号').AsString := CPBH;
//                Qry.Close;
//              finally
//                Qry.Free;
//              end;   
//           end;
//      end;
//      If ShowModal = mrOk Then Begin
//        If (EdtProduct.State in [dsInsert, dsEdit]) Then EdtProduct.Post;
//        Product.Close;
//        Product.Open;
//        if Product.Locate('产品编号',CpBh,[])=False then  Product.First;
//        ApplyHxIMG;
//      End
//      Else
//        EdtProduct.Cancel;
//    End;
//  Finally
//    NewForm.Free;
//  End;
//End;
//

procedure TFrmProductNew.FreshBomBtnClick(Sender: TObject);
begin
  OpencdsBOM(''); //打开SKU对应的BOM清单
end;

procedure TFrmProductNew.BtnClearClick(Sender: TObject);
begin
  if MessageYesCancel('确认要清除所有搜索条件吗？')<>mrYes then Exit;
  BoxCPBH.Text := '';
  BoxCPMC.Text := '';
  BoxCPGG.Text := '';
  BoxKHCPBH.Text := '';
  BoxHXMC.Text := '';
  BoxCOLOR.Text := '';
  BtnSEE.Click;
end;

procedure TFrmProductNew.btnInportClick(Sender: TObject);
begin
  if Product.Active=False then Product.Open;
  if LoadPDExcelFile(Product,MsgPnl)>'' then begin  //引入PDExcel文件数据
    FreshBtn.Click;
    Product.Close;
    Product.Open;
  end;
end;

procedure TFrmProductNew.BtnSaveBomClick(Sender: TObject);
begin
  if cdsBOM.State in [dsInsert,dsEdit] then cdsBOM.Post;
  SaveDataSet(cdsBom);   //保存数据
  BtnSaveBom.Enabled:=False;
end;

procedure TFrmProductNew.BtnSEEClick(Sender: TObject);
begin
  OpenProductDataBySeaech; //根据搜索条件打开产品表的数据
end;

Procedure TFrmProductNew.FormCreate(Sender: TObject);
Begin
  FModifiedData := 1; //允许修改产品
  FDisRun := True; //在某些状态下禁止运行某些代码
End;

Procedure TFrmProductNew.ActAddProExecute(Sender: TObject);
var sCPBH:string;
Begin
  FDisRun := True;
  sCPBH:='';
  EditProduct(sCPBH,GetDefaLB);
  FDisRun := False;
End;

Procedure TFrmProductNew.View1DblClick(Sender: TObject);
Begin
  if isSelMode=False then begin
    EdtBtn.Click;
  end else begin
    ModalResult := mrOk;
  end;
End;

procedure TFrmProductNew.View1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if Assigned(AFocusedRecord)=False then Exit;
  if Product.Active=False then Exit;
  OpencdsBOM('');    //打开SKU对应的BOM清单
end;

procedure TFrmProductNew.View1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F4: begin
      CopyTo(Product.SQL.Text);
      MessageInformation(Product.SQL.Text);
    end;
  end;
end;

Procedure TFrmProductNew.ActEdtProExecute(Sender: TObject);
var
  sCPBH:string;
Begin
  If (Product.Active) Then begin
    If (Product.RecordCount > 0) Then begin
      FDisRun := True;
      sCPBH:=GetSS(Product,'产品编号');
      EditProduct(sCPBH,GetDefaLB);
      FDisRun := False;
    end;
  end;
End;

Procedure TFrmProductNew.ActDelProExecute(Sender: TObject);
Begin
  if View1.Controller.SelectedRowCount=0 then Exit;
//  if View1.Controller.SelectedRowCount>1 then begin
//    if not (IsManager or IsAdmin) then begin
//      MessageWarning('要删除多条产品记录,需要管理级人员身份!');
//      Exit;
//    end;
//  end;
  if MessageYesCancel('是否删除当前产品信息')<>mrYes then Exit;
  View1.Controller.DeleteSelection;
End;

Procedure TFrmProductNew.ProductAfterPost(DataSet: TDataSet);
Begin
  ActEdtPro.Enabled := True;
  ActDelPro.Enabled := True;
End;

procedure TFrmProductNew.PrnBtnClick(Sender: TObject);
Var
  MainTbl, KeyFld, vCap, VMail, DDH,sID: String;
  Idx,Kdx:Integer;
Begin
  if View1.Controller.SelectedRowCount=0 then begin
    MessageWarning('要打印,请按住Ctrl或Shift键选择多条商品,然后打印!');
    Exit;
  end;
  MsgPnl.ShowPnlCenter;
  try
    MainTbl:='产品表';
    if TblExistFld(MainTbl,'打印')=False then begin
      RunSQL('ALTER TABLE '+MainTbl+' ADD 打印 Bit null ');
    end;

    RunSQL('UPDATE '+MainTbl+' SET 打印=0 ');

    Kdx := View1.GetItemIndex('产品编号');
    if Kdx=-1 then raise Exception.Create('错误:未发现[产品编号]列!');
    DSQL.Clear;
    for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
      sID := VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
      DSQL.Add('UPDATE '+MainTbl+' SET 打印=1 Where 产品编号='+ADDYH(sID));
    end;
    if DSQL.Count=0 then raise Exception.Create('错误:无可打印数据!');
    RunSQL(DSQL);  //做上要打印的标记

    AddPrnTask(MainTbl,MainTbl);
    vMail := '';
    vCap := GetRptList(MainTbl,'产品资料单页');
    ViewReport(Self, vCap, vCap, vMail, MainTbl, KeyFld, DDH,True);
  finally
    MsgPnl.HidePnl;
  end;

end;

Procedure TFrmProductNew.ProductAfterCancel(DataSet: TDataSet);
Begin
  ActEdtPro.Enabled := True And (DataSet.RecordCount > 0);
  ActDelPro.Enabled := True And (DataSet.RecordCount > 0);
End;

Procedure TFrmProductNew.ProductBeforeOpen(DataSet: TDataSet);
Begin
  FDisRun := True; //在某些状态下禁止运行某些代码
End;

procedure TFrmProductNew.rePostionPnlBOM;   //调整位置
begin
  PnlBom.Left:=Self.Width-PnlBom.Width-60;
  PnlBom.Top:=Self.Height-PnlBom.Height-80;
  if cdsBOM.Tag=0 then begin
    if TblExist('BOM清单')=False then begin
      PnlBom.Hide;
      cdsBOM.Tag:=-1;
      Exit;
    end else begin
      cdsBOM.Tag:=1;
    end;
  end;
end;

procedure TFrmProductNew.BomBtnClick(Sender: TObject);
begin
  PnlBom.Visible:=not PnlBom.Visible;
  if PnlBom.Visible then begin
    PnlBom.BringToFront;
    OpencdsBOM(''); //打开SKU对应的BOM清单
  end;
end;

procedure TFrmProductNew.BoxCPBHKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_RETURN then begin
    BtnSEE.Click;
  end;
end;

procedure TFrmProductNew.BoxCpPicDblClick(Sender: TObject);
begin
  ViewPic((Sender as TcxDBImage).Picture);
end;

Procedure TFrmProductNew.AdsPriceNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('产品编号').AsString := Product.FieldByName('产品编号').AsString;
    FieldByName('中文名称').AsString := Product.FieldByName('中文名称').AsString;
  End;
End;


Procedure TFrmProductNew.FormShow(Sender: TObject);
Begin
  SetBtn.Enabled := (IsManager or (Pos('ALLOWSETCATEFLD',UpperCase(PMenu))>0));
  CurBigCate:='成品';
  View1.LoadViewFromDB(SvData.ADOC,CurBigCate);
  FreshBtn.Click;
  if PinitWhere<>'' then begin
    Caption := Format('产品资料管理 (%s)',[PinitWhere]);
    OpenProductDataByInit(PinitWhere);
  end;
  rePostionPnlBOM;   //调整位置
End;

Procedure TFrmProductNew.PopupMenu1Popup(Sender: TObject);
Begin
  WhMnu.Visible := IsManager;
End;

Procedure TFrmProductNew.SyBmSzMnuClick(Sender: TObject);
Var
  R: String;
  UsedDept: String;
  SelectNode: PVirtualNode;
  Category: String;
  adqtemp: TAdoQuery;
Begin
  SelectNode := Vst.FocusedNode;
  If SelectNode = Nil Then Exit;
  Category := Vst.GetNodePath(SelectNode);
  If Copy(Category, length(Category), 1) = '\' Then
    Category := Copy(Category, 1, length(Category) - 1);

  UsedDept := GetFldValue('产品类别', '使用部门', '类别名称=''' + Category + '''');
  R := SelectDept(Self, UsedDept);
  If (R = '') Or (R = UsedDept) Then exit;
  adqtemp := TAdoQuery.Create(Self);
  Try
    adqtemp.Connection := SvData.ADOC;
    With adqtemp Do Begin
      Close;
      Sql.Add(' Update 产品类别 Set 使用部门=''' + R + '''');
      Sql.Add(' Where ((类别名称 =''' + Category + ''') or (类别名称 like ''' + Category + '\%''))');
      ExecSql;
    End;

    With adqtemp Do Begin
      Close;
      Sql.Add(' Update 产品表 Set 使用部门=''' + R + '''');
      Sql.Add(' Where ((类别 =''' + Category + ''') or (类别 like ''' + Category + '\%''))');
      ExecSql;
    End;
  Finally
    adqtemp.Free;
  End;

End;

procedure TFrmProductNew.CancelBtnClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmProductNew.cdsBOMAfterClose(DataSet: TDataSet);
begin
  importBtn.Enabled:=False;
  InsRecBtn.Enabled:=False;
  AppRecBtn.Enabled:=False;
  DelRecBtn.Enabled:=False;
  BtnSaveBom.Enabled:=False;
end;

procedure TFrmProductNew.cdsBOMAfterEdit(DataSet: TDataSet);
begin
  BtnSaveBom.Enabled:=True;
end;

procedure TFrmProductNew.cdsBOMAfterInsert(DataSet: TDataSet);
begin
  BtnSaveBom.Enabled:=True;
end;

procedure TFrmProductNew.cdsBOMAfterOpen(DataSet: TDataSet);
begin
  importBtn.Enabled:=True;
  InsRecBtn.Enabled:=True;
  AppRecBtn.Enabled:=True;
  DelRecBtn.Enabled:=True;
  BtnSaveBom.Enabled:=False;
  if TcxComboBoxProperties(ViewGX.Properties).Items.Count=0 then
    FreshComboBox(ViewGX,'F_车间工序','工序名称');
  if TcxComboBoxProperties(ViewDW.Properties).Items.Count=0 then
    FreshComboBox(ViewDW,'F_数量单位','数量单位');
end;

procedure TFrmProductNew.cdsBOMNewRecord(DataSet: TDataSet);
var
  NewXH,SKU:string;
begin
  SKU:=PnlBom.Hint;
  NewXH:=GetNext_XHNO(cdsBOM,'序号');
  Sv_Data.SampleData(cdsBOM,'SKU',SKU);
  Sv_Data.SampleData(cdsBOM,'序号',NewXH);
end;

Procedure TFrmProductNew.ChangLbToNewLb(oldCode,OldPath, NewPath: String);
Var
  Qry: TAdoQuery;
  aOldPath,vStr,Fld: String;
  lvStrList:TStringList;
  Idx:Integer;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.LockType := ltBatchOptimistic;
  If Copy(OldPath, Length(OldPath), 1) = '\' Then
    aOldPath := Copy(OldPath, 1, Length(OldPath) - 1)
  Else
    aOldPath := OldPath + '\';
  lvStrList:=TStringList.Create;
  Try
    SetStrToList(NewPath,lvStrList,'\');
    while lvStrList.Count<9 do begin
      lvStrList.Add('');      //如果不够9项，添加空白
    end;
    Qry.SQL.Clear;
    Qry.SQL.Add('Update 产品类别');
    Qry.SQL.Add('Set 类别名称=' + AddYH(NewPath));
    for Idx := 1 to 9 do begin
      vStr := lvStrList.Strings[Idx-1];
      Fld := CnNum[Idx] + '级';
      Qry.SQL.Add(Format(',%s=%s',[Fld,AddYH(vStr)]));
    end;
    Qry.SQL.Add('Where 类别名称=''' + OldPath + '''');
    Qry.SQL.Add(' Or 类别名称=''' + aOldPath + '''');
    Qry.SQL.Add('');

    Qry.SQL.Add('Update 产品表');
    Qry.SQL.Add('Set 类别=''' + NewPath + '''');
    Qry.SQL.Add('Where 类别=''' + OldPath + '''');
    Qry.SQL.Add(' Or 类别=''' + aOldPath + '''');
    Qry.SQL.Add('');

    try
      Qry.ExecSQL;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    end;
    If Qry.Active Then Qry.Close;

  Finally
    lvStrList.Free;
    Qry.Free;
  End;

End;

Procedure TFrmProductNew.CngLbName(Node: PVirtualNode; Level: Integer; alevelTxt: String);
Var
  i: Integer;
  List: TStringList;
  OldPath, NewPath: String;
  vData:PLbData;
//  child,FC,EC,Nd: PVirtualNode;
Begin
  vData:=Vst.GetNodeData(Node);
  List := TStringList.Create;
  Try
    OldPath := Vst.GetNodePath(Node);
    SetStrToList(OldPath, List);
    If List.Count > Level Then
      List.Strings[Level] := ALevelTxt;
    NewPath := '';
    For i := 0 To List.Count - 1 Do Begin
      If Trim(NewPath) <> '' Then NewPath := NewPath + '\';
      NewPath := NewPath + List.Strings[i];
    End;
    ChangLbToNewLb(vData.Code,OldPath, NewPath);

{    Node.Path := NewPath;
    Fc:=Node.FirstChild ;
    Ec:=Node.LastChild ;
    For i := 0 To Node.ChildCount - 1 Do Begin
      Child := Node.
      CngLbName(Child, Level, alevelTxt);
    End;    }
  Finally
    List.Free;
  End;
End;

procedure TFrmProductNew.CopyToBtnClick(Sender: TObject);
Var
  R,PR,Cpbh,CPbhS,OldCPBH,NewBHS: String;
  Pat,Idx,Kdx,cpxhLen:Integer;
  QryS,QryW,QryO:TADOQuery;
Begin
  if View1.Controller.SelectedRowCount=0 then begin
    MessageWarning('要复制,请先选择产品记录');
    Exit;
  end;
  R := SelectCategoryDlg(0, self,'成品');
  If R = '' Then exit;

  PR := R;
  Pat := Pos('\',PR);
  if Pat>0 then PR := Copy(PR,1,Pat-1);
  Kdx := View1.GetItemIndex('产品编号');
  if Kdx=-1 then Exit;
  CPBhs:='';
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    Cpbh := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if CPbhS<>'' then CPbhS := CPbhS +',';
    CPbhS := CPbhS + AddYH(Cpbh);
  end;
  if CPbhS='' then Exit;
  CPbhS := '('+CpbhS+')';
  QryS := TADOQuery.Create(Self);
  QryW := TADOQuery.Create(Self);
  QryO := TADOQuery.Create(Self);
  try
    Qrys.Connection := svData.ADOC;
    QryW.Connection := svData.ADOC;
    QryO.Connection := svData.ADOC;
    QryO.SQL.Text := 'Select MAX(产品编号) as 产品编号 FROM 产品表 where len(产品编号)<8 and 类别 like '+addYH(R+'%');
    QryS.SQL.Text := 'Select * From 产品表 ';
    QryS.SQL.Add('Where 产品编号 In '+CPBHs);
    QryW.SQL.Text := 'Select * From 产品表 Where ID=0';
    QryS.Open;
    QryW.Open;
    QryO.Open;
    OldCPBH := Trim(QryO.FieldByName('产品编号').AsString);
    cpxhLen := Length(OldCPBH)-3;
    NewBHS := '';
    QryS.First;
    while not QryS.Eof do begin
      QryW.Append;
      CpBh := GetNextMaxNo('产品表','产品编号',copy(OldCPBH,1,3),cpxhLen);
      CopyRecord(QryS,QryW,'流转码;产品编号;产品规格;产品名称;中文名称;ID');
      Sv_Data.SampleData(QryW,'产品编号',Cpbh);
      Sv_Data.SampleData(QryW,'类别',R);
      Sv_Data.SampleData(QryW,'产品类别',PR);
      Sv_Data.SampleData(QryW,'需确认',True);
      if NewBHS<>'' then NewBHS := NewBHS + '，';
      NewBHS := NewBHS + Cpbh;
      if QryW.State in [dsInsert,dsEdit] then QryW.Post;
      QryS.Next;
    end;
    if QryW.State in [dsInsert,dsEdit] then QryW.Post;
    QryS.Close;
    QryW.Close;
    MessageWarning('成功复制 '+inttostr(View1.Controller.SelectedRowCount)+' 产品至"'+R+'"'+#13+'编号:'+NewBHS);
  finally
    QryS.Free;
    QryW.Free;
    QryO.Free;
  end;
end;

procedure TFrmProductNew.CreateMustComfirmColumn;  //建立"需确认"列
begin
  if View1.GetItemIndex('需确认')<>-1 then Exit;
  With View1.CreateColumn do begin
    DataBinding.FieldName := '需确认';
    Caption := '需确认';
    HeaderAlignmentHorz := taCenter;
    HeaderAlignmentVert := vaCenter;
    Width :=60;
    Visible := False;
    PropertiesClass := TcxCheckBoxProperties;
    with TcxCheckBoxProperties(Properties) do begin
      Glyph.Assign(ImgYesNo.Picture.Graphic);
      GlyphCount:=3;
    end;
  end;
end;

procedure TFrmProductNew.DelRecBtnClick(Sender: TObject);
begin
 if cdsBOM.Active and (cdsBOM.IsEmpty=False) then cdsBOM.Delete;
end;

procedure TFrmProductNew.XgLbMcClick(Sender: TObject);
Var
  OldTxt, NewTxt: String;
  Data:PLbData;
  Lv:Integer;
Begin
  If Vst.FocusedNode = Nil Then Exit;
  Data:=Vst.GetNodeData(Vst.FocusedNode);
  OldTxt := Data.Mc ;
  NewTxt := OldTxt;
  If MyInputQuery('修改类别', '原类别:' + OldTxt, NewTxt) = False Then Exit;
  If (Trim(OldTxt) = Trim(NewTxt)) Or (Trim(NewTxt) = '') Then Exit;
  Lv:=Vst.GetNodeLevel(Vst.FocusedNode);
  cngLbName(Vst.FocusedNode, Lv, NewTxt);
  Vst.BeginUpdate ;
  Data.Mc := NewTxt;
  Vst.EndUpdate ;
end;

procedure TFrmProductNew.WhMnuClick(Sender: TObject);
Var
  Qry:TAdoQuery;
begin
  If MessageDlg('您确实要维护类别数据表吗?',mtWarning,[MbYes,MbCancel],0)<>MrYes Then Exit;
  Qry:=TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC ;
  Try
    ShowMsg('');
    Qry.SQL.Text :='Select * From 产品类别 Order By 类别名称';
    Qry.Open ;
    Qry.First ;
    While Not Qry.Eof Do Begin
      WtDetailLB(Qry);
      Qry.Next ;
    End;
    If Qry.State in [dsInsert,dsEdit] Then Qry.Post ;
    Qry.Close ;
    ShowMessage('类别维护完成!');
  Finally
    HideMsg;
    Qry.Free ;
  End;
end;

procedure TFrmProductNew.FormDestroy(Sender: TObject);
begin
  //注:Tag>0,表示该表格有修改过表格显示格式
//  Grid_Style.SaveGridStyle(View1,OldLbMc);
end;

procedure TFrmProductNew.FormResize(Sender: TObject);
begin
  rePostionPnlBOM;   //调整位置
end;

procedure TFrmProductNew.nocatemnuClick(Sender: TObject);
begin
  OpenProductData(''); //打开产品表的数据
end;

procedure TFrmProductNew.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  sQR:string;
begin
  if Product.Active=False then Exit;
  if Assigned(AViewInfo)=False then Exit;

  Kdx := View1.GetItemIndex('花型确认');            //已确认,拍照确认,未寄样,等待确认,重打
  if (Kdx<>-1) and (AViewInfo.Item.Index=Kdx) then begin
    sQR:=VarToStr(AViewInfo.GridRecord.Values[Kdx]);
    if sQR='已确认' then begin
      ACanvas.Brush.Color:=clLime;
    end else
    if sQR='修改中' then begin
      ACanvas.Brush.Color:=clWebOrange;
    end else begin
      ACanvas.Brush.Color:=clRed;
      ACanvas.Font.Color:=clWhite;
    end;
  end;
end;

procedure TFrmProductNew.View1CustomDrawIndicatorCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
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

procedure TFrmProductNew.ApplyHxIMG;  //打开花型图片
var
  HxBH:string;
begin
  if FDisRun then Exit;
  if Product.FindField('花型编号')=nil then begin
    BoxHxPic.Picture.Assign(ImgNo.Picture);
    Exit;
  end;

  HxBH := Trim(Product.FieldByName('花型编号').AsString);
  if HxBH='' then HxBH := Trim(Product.FieldByName('客户产品编号').AsString);
  if HxBH='' then begin
    BoxHxPic.Properties.Caption := '<花型图片> (无客户产品编号)';
  end else begin
    BoxHxPic.Properties.Caption := '<花型图片>';
  end;
  if OpenHxBH=HxBH then Exit;
  if HxBH='' then HxBH := '!@#$%';
  HxBH := StringReplace(HxBH,'''','',[rfReplaceAll]);
  HxBH := StringReplace(HxBH,'"','',[rfReplaceAll]);
  ReplaceSQLSet(cdsHxPic,'花型编号='+addYH(HxBH));
  BoxHxPic.DataBinding.DataField := '花型图片';
  cdsHxPic.Open;
  if cdsHxPic.FieldByName('花型图片').IsNull=False then begin
    BoxHxPic.DataBinding.DataField := '花型图片';
  end else
  if cdsHxPic.FieldByName('产品图1').IsNull=False then begin
    BoxHxPic.DataBinding.DataField := '产品图1';
  end else
  if cdsHxPic.FieldByName('产品图2').IsNull=False then begin
    BoxHxPic.DataBinding.DataField := '产品图2';
  end else
  if cdsHxPic.FieldByName('彩卡图').IsNull=False then begin
    BoxHxPic.DataBinding.DataField := '彩卡图';
  end;
  LblHxPic.Caption := BoxHxPic.DataBinding.DataField ;
  if BoxHxPic.Picture.Graphic=nil then begin
    BoxHxPic.Picture.Assign(ImgNo.Picture);
  end;
  OpenHxBH := HxBH;
end;

procedure TFrmProductNew.InsRecBtnClick(Sender: TObject);
var
  ThisXH,sXH,SKU:string;
begin
  ViewBom.BeginUpdate;
  try
    SKU:=PnlBom.Hint;
    ThisXH:=GetSS(cdsBOM,'序号');
    if ThisXH='' then ThisXH:='0001';
    cdsBOM.Sort:='';
    cdsBOM.First;
    while not cdsBOM.Eof do begin
      sXH:=GetSS(cdsBOM,'序号');
      if sXH>=ThisXH then begin
        sXH:=LeftWith0(StrToIntDef(sXH,0)+1,4);
        Sv_Data.SampleData(cdsBOM,'序号',sXH);
        if cdsBOM.State in [dsInsert,dsEdit] then cdsBOM.Post;
      end;
      cdsBOM.Next;
    end;
    cdsBOM.Append;
    Sv_Data.SampleData(cdsBOM,'SKU',SKU);
    Sv_Data.SampleData(cdsBOM,'序号',ThisXH);
    if cdsBOM.State in [dsInsert,dsEdit] then cdsBOM.Post;
    ViewBom.Controller.ClearSelection;
    cdsBOM.Sort:='序号 ASC';
    if cdsBOM.Locate('序号',ThisXH,[])=False then cdsBOM.First;
  finally
    ViewBom.EndUpdate;
  end;
end;

procedure TFrmProductNew.AppRecBtnClick(Sender: TObject);
begin
  cdsBOM.Append;
end;

procedure TFrmProductNew.View1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  ApplyHxIMG;
end;

procedure TFrmProductNew.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  SaveCateViewColumn(CurBigCate);  //保存设置类别可显示的列
  View1.SaveViewToDB(SvData.ADOC,CurBigCate);
end;

procedure TFrmProductNew.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  SaveCateViewColumn(CurBigCate);  //保存设置类别可显示的列
  View1.SaveViewToDB(SvData.ADOC,CurBigCate);
end;

procedure TFrmProductNew.SetCateViewColumn(LbMc: string);   //设置类别可显示的列
var
  Qry,Qcp:TAdoQuery;
  Col:TcxGridDBColumn;
  sFld,sCap,Vis:string;
  Wid:Integer;
begin
  if SameText(OldLbMc,LbMc)=True then Exit;
  View1.LoadViewFromDB(SvData.ADOC,LbMC);

  OldLbMc := LbMc;
  Qry:=CreateAdoQ();
  Qcp:=CreateAdoQ();
  view1.BeginUpdate;
  FDisRun := True;
  try
    Qcp.SQL.Text:='SELECT TOP 0 * FROM 产品表';
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 产品表分类字段 ');
    Qry.SQL.Add('Where 产品大类=' + addYH(LbMc));
    Qry.SQL.Add('  and (显示=''显示'' ');
    Qry.SQL.Add('   Or 字段名称=''产品编号'' ');
    Qry.SQL.Add('   Or 字段名称=''中文名称'' ');
    Qry.SQL.Add('   Or 字段名称=''需确认'') ');
    Qry.SQL.Add('Order By 序号,字段名称 ');

    Qcp.Open;
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if (LbMc='成品') then begin
        if Qry.Locate('字段名称','产品条码',[])=False then begin
          Qry.Append;
          Sv_Data.SampleData(Qry,'产品大类',LbMc);
          Sv_Data.SampleData(Qry,'序号','0002');
          Sv_Data.SampleData(Qry,'字段名称','产品条码');
          Sv_Data.SampleData(Qry,'显示标题','产品条码');
          Sv_Data.SampleData(Qry,'默认宽度',80);
          Sv_Data.SampleData(Qry,'显示','显示');
          if Qry.State in [dsInsert,dsEdit] then Qry.Post;
        end;
      end;
      View1.ClearItems;
      Qry.First;
      while not Qry.Eof do begin
        sFld := Qry.FieldByName('字段名称').AsString;
        sCap := Qry.FieldByName('显示标题').AsString;
        Wid := Qry.FieldByName('默认宽度').AsInteger;
        Vis := Qry.FieldByName('显示').AsString;
        if Wid<5 then Wid := 80;
        if sCap='' then sCap := sFld;
        Col := View1.CreateColumn;
        Col.DataBinding.FieldName := sFld;
        Col.Caption := sCap;
        Col.HeaderAlignmentHorz := taCenter;
        Col.HeaderAlignmentVert := vaCenter;
        Col.Width := Wid;
        Col.Visible := SameText(Vis,'显示') or SameText(sFld,'产品编号') or SameText(sFld,'中文名称');
        if (LbMc='成品') and (sFld='产品条码') then Begin
          Col.Visible := True;
          Col.Index := 2;
        End;
        if (Qcp.FindField(sFld)<>nil) and (Qcp.FindField(sFld).DataType in [ftBoolean]) then begin
          Col.PropertiesClass := TcxCheckBoxProperties;
          With TcxCheckBoxProperties(Col.Properties) do begin
            Glyph.Assign(ImgYesNo.Picture.Graphic);
            GlyphCount:=3;
          end;
        end;
        Qry.Next;
      end;
    end;
    Qry.Close;
    View1.CreateDefaultFooter();
  finally
    View1.EndUpdate;
    FDisRun := False;
    Qry.Free;
    Qcp.Free;
  end;
  CreateMustComfirmColumn;  //建立"需确认"列
  Col:=View1.GetColumnByFieldName('产品编号');
  if Assigned(Col) then begin
    Col.Options.Editing:=False;
    Col.Styles.Content:=SvData.cxStyle4;
  end;
end;

procedure TFrmProductNew.SetCurBigCate(Value: string);
begin
  if Value='' then Value:='成品';
  if FCurBigCate<>Value then FCurBigCate:=Value;
  cxPage1.Pages[0].Caption:=FCurBigCate;
end;

procedure TFrmProductNew.SaveBtnClick(Sender: TObject);
begin
  if Product.State in [dsInsert,dsEdit] then Product.Post;
  if BtnSaveBom.Enabled then BtnSaveBom.Click;
end;

procedure TFrmProductNew.SaveCateViewColumn(LbMc:string);  //保存设置类别可显示的列
var
  Qry:TAdoQuery;
  Col:TcxGridDBColumn;
  sFld:string;
  Idx:Integer;
begin
  Qry := TAdoquery.Create(Self);
  view1.BeginUpdate;
  FDisRun := True;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 产品表分类字段 ');
    Qry.SQL.Add('Where 产品大类=' + addYH(LbMc));
    Qry.SQL.Add('Order By 序号,字段名称 ');

    Qry.Open;

    Qry.First;
    while not Qry.Eof do begin
      Sv_Data.SampleData(Qry,'序号','9999');
      if GetSS(Qry,'显示')='显示' then Sv_Data.SampleData(Qry,'显示','隐藏');
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Qry.Next;
    end;
    Qry.First;

    for Idx := 0 to View1.ColumnCount-1 do begin
      Col := View1.Columns[Idx];
      sFld := Col.DataBinding.FieldName;
      if Qry.Locate('字段名称',sFld,[])=False then Begin
        Qry.Append;
        Sv_Data.SampleData(Qry,'产品大类',LbMc);
        Sv_Data.SampleData(Qry,'字段名称',sFld);
      End;
      Sv_Data.SampleData(Qry,'序号',LeftWith0(Idx+1,4));
      Sv_Data.SampleData(Qry,'默认宽度',Col.Width);
      Sv_Data.SampleData(Qry,'显示',IIF(Col.Visible,'显示','隐藏'));
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    View1.EndUpdate;
    FDisRun := False;
    Qry.Free;
  end;
end;

Function AutoAddCPInfo(CPLX,sPM,sGG,sYs:string):string;   //自动增加产品信息,如果不存在话
var
  Qry:TAdoQuery;
  sBH,sLeft:string;
begin
  Qry := CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Add('Select * From 产品表 ');
    Qry.SQL.Add('Where 产品规格=' + addYH(sGG));
    Qry.SQL.Add(Format('  And (中文名称=''%s'' OR 产品名称=''%s'') ',[sPM,sPM]));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      sBH:=Getss(Qry,'产品编号');
    end Else begin
      sLeft:=SearchPY(CPLX)+FormatDateTime('yymm',Date);
      sBH:=GetNextMaxNo('产品表','产品编号',sLeft,6);
      Qry.Append;
      Sv_Data.SampleData(Qry,'产品编号',sBH);
      Sv_Data.SampleData(Qry,'产品名称',sPM);
      Sv_Data.SampleData(Qry,'中文名称',sPM);
      Sv_Data.SampleData(Qry,'颜色',sYS);
      Sv_Data.SampleData(Qry,'类别',CPLX);
      Sv_Data.SampleData(Qry,'产品类别',CPLX);
      Sv_Data.SampleData(Qry,'数量单位','个');
      Sv_Data.SampleData(Qry,'使用部门',';仓库;');

      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;

    Result:=sBH;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

End.

