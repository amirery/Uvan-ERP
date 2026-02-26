Unit Dict_assistant;

Interface

Uses
  Windows, Forms, Messages, SysUtils, Variants, cxLookAndFeelPainters, Math,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, ADODB, ImgList, Controls, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, Clipbrd,
  cxGridDBTableView, cxGrid, ExtCtrls, AutoPnl, cxPC, VirtualTrees,
  Classes, StdCtrls, Grids, Buttons, ActnList, DBActns, DateUtils,
  Menus, cxGridBandedTableView, cxGridDBBandedTableView, cxContainer,
  cxTextEdit, cxMemo, cxDBEdit, ComCtrls, dxtree, dxdbtree, AutoGrpBox,
  cxButtonEdit, cxMaskEdit, cxDropDownEdit, Pgt_Controls, PgtPanel, DBGrids,
  TntDBGrids ;

Type
  TFrmDictassistant = Class(TForm)
    ImageList1: TImageList;
    Splitter1: TSplitter;
    Dictionary: TADOQuery;
    Dictionarys: TDataSource;
    PnlMain: TAutoPanel;
    ActionList1: TActionList;
    DataSetPost1: TDataSetPost;
    DataSetDelete1: TDataSetDelete;
    PM1: TPopupMenu;
    whMnu1: TMenuItem;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    Level1: TcxGridLevel;
    MMoSplitter: TSplitter;
    BoxGrp: TGroupBox;
    BoxMemo: TcxDBMemo;
    AutoPanel2: TAutoPanel;
    AddBtn: TBitBtn;
    DelBtn: TBitBtn;
    ClearBtn: TBitBtn;
    ExitBtn: TBitBtn;
    SaveBtn: TBitBtn;
    cxTabSheet2: TcxTabSheet;
    Splitter2: TSplitter;
    dbTree: TdxDBTreeView;
    AutoPanel1: TAutoPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    cxGrid2: TcxGrid;
    View2ID: TcxGridDBColumn;
    View2ID1: TcxGridDBColumn;
    View2JM: TcxGridDBColumn;
    View2ZWMC: TcxGridDBColumn;
    View2PYMC: TcxGridDBColumn;
    View2CSYB: TcxGridDBColumn;
    cdsSFCity: TADOQuery;
    dsSFCity: TDataSource;
    ImageList2: TImageList;
    BitBtn3: TBitBtn;
    AutoGrpBox1: TAutoGrpBox;
    Vst: TVirtualStringTree;
    AutoPanel3: TAutoPanel;
    BoxSee: TcxTextEdit;
    SeeBtn: TSpeedButton;
    WHBtn: TBitBtn;
    View1SelEdtFld: TcxGridDBBandedColumn;
    cxTabSheet3: TcxTabSheet;
    leftPnl3: TAutoPanel;
    ListBox1: TListBox;
    topPnl3: TAutoPanel;
    Label1: TLabel;
    BoxYeaMon: TcxComboBox;
    SeeBtn3: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    cxGrid3: TcxGrid;
    View3: TcxGridDBBandedTableView;
    Lv3: TcxGridLevel;
    View3DBBandedColumn: TcxGridDBBandedColumn;
    View3DBBandedColumn1: TcxGridDBBandedColumn;
    View3DBBandedColumn2: TcxGridDBBandedColumn;
    View3DBBandedColumn3: TcxGridDBBandedColumn;
    View3DBBandedColumn4: TcxGridDBBandedColumn;
    cxTabSheet4: TcxTabSheet;
    AutoPanel4: TAutoPanel;
    btnAdd100: TBitBtn;
    btn2: TBitBtn;
    btn3: TBitBtn;
    btn4: TBitBtn;
    cxGrid4: TcxGrid;
    View4: TcxGridDBTableView;
    LV4: TcxGridLevel;
    View4DBColumn: TcxGridDBColumn;
    View4DBColumn1: TcxGridDBColumn;
    View4DBColumn2: TcxGridDBColumn;
    View4DBColumn3: TcxGridDBColumn;
    View4ID: TcxGridDBColumn;
    btn5: TBitBtn;
    btnPrn: TBitBtn;
    cxTabSheet5: TcxTabSheet;
    cxGrid5: TcxGrid;
    Lv5: TcxGridLevel;
    View5: TcxGridDBBandedTableView;
    View5TM: TcxGridDBBandedColumn;
    View5BM: TcxGridDBBandedColumn;
    View5MC: TcxGridDBBandedColumn;
    View5YS: TcxGridDBBandedColumn;
    View5CC: TcxGridDBBandedColumn;
    View5GY: TcxGridDBBandedColumn;
    View5XG: TcxGridDBBandedColumn;
    View5XS: TcxGridDBBandedColumn;
    View5SL: TcxGridDBBandedColumn;
    View5ID: TcxGridDBBandedColumn;
    AutoPanel5: TAutoPanel;
    btn1: TBitBtn;
    btn6: TBitBtn;
    btn7: TBitBtn;
    btn8: TBitBtn;
    btn9: TBitBtn;
    PgtPanel1: TPgtPanel;
    cdsTMQC: TADOQuery;
    dsTMQC: TDataSource;
    AutoPanel6: TAutoPanel;
    btnTMQCNew: TBitBtn;
    btn11: TBitBtn;
    btn13: TBitBtn;
    btnTmQCSave: TBitBtn;
    cxGrid6: TcxGrid;
    View6: TcxGridDBBandedTableView;
    Lv6: TcxGridLevel;
    View6TM: TcxGridDBBandedColumn;
    View6RQ: TcxGridDBBandedColumn;
    View6MC: TcxGridDBBandedColumn;
    View6XS: TcxGridDBBandedColumn;
    View6SL: TcxGridDBBandedColumn;
    View6ID: TcxGridDBBandedColumn;
    PM2: TPopupMenu;
    MnuIns: TMenuItem;
    N1: TMenuItem;
    MnuAdd1: TMenuItem;
    N2: TMenuItem;
    MnuWHEmpCode: TMenuItem;
    MsgPnl: TAutoPanel;
    cxTabSheet6: TcxTabSheet;
    AutoPanel7: TAutoPanel;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    TntDBGrid1: TTntDBGrid;
    cxTabSheet7: TcxTabSheet;
    cxGrid7: TcxGrid;
    View7: TcxGridDBTableView;
    Lv7: TcxGridLevel;
    AutoPanel8: TAutoPanel;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    BitBtn13: TBitBtn;
    BitBtn14: TBitBtn;
    BitBtn15: TBitBtn;
    View7KWM: TcxGridDBColumn;
    View7KWMC: TcxGridDBColumn;
    View7AREA: TcxGridDBColumn;
    View7KQ: TcxGridDBColumn;
    View7P: TcxGridDBColumn;
    View7L: TcxGridDBColumn;
    View7C: TcxGridDBColumn;
    View7FX: TcxGridDBColumn;
    View7XG: TcxGridDBColumn;
    View7HWH: TcxGridDBColumn;
    View7DIS: TcxGridDBColumn;
    View7MEMO: TcxGridDBColumn;
    View7ID: TcxGridDBColumn;
    Procedure VstGetNodeDataSize(Sender: TBaseVirtualTree;
      Var NodeDataSize: Integer);
    Procedure VstGetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure FormShow(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure VstGetCursor(Sender: TBaseVirtualTree; Var Cursor: TCursor);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      Var ADone: Boolean);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    procedure AddBtnClick(Sender: TObject);
    procedure ClearBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure dbTreeChange(Sender: TObject; Node: TTreeNode);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure WHBtnClick(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure BoxSeeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SpeedButton3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SeeBtn3Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
    procedure FreshMonList;
    procedure cxPage1Change(Sender: TObject);
    procedure BoxYeaMonPropertiesCloseUp(Sender: TObject);
    procedure whMnu1Click(Sender: TObject);
    procedure btn5Click(Sender: TObject);
    procedure btnAdd100Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure View4CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
    procedure btnPrnClick(Sender: TObject);
    procedure btnTMQCNewClick(Sender: TObject);
    procedure btn11Click(Sender: TObject);
    procedure btnTmQCSaveClick(Sender: TObject);
    procedure btn13Click(Sender: TObject);
    procedure View5XSPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View5SLPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure PgtPanel1Hide(Sender: TObject);
    procedure cdsTMQCAfterEdit(DataSet: TDataSet);
    procedure cdsTMQCAfterPost(DataSet: TDataSet);
    procedure View5FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure MnuInsClick(Sender: TObject);
    procedure MnuAdd1Click(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure PM2Popup(Sender: TObject);
    procedure MnuWHEmpCodeClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DelBtnClick(Sender: TObject);
    procedure BitBtn15Click(Sender: TObject);
  Private
    { Private declarations }
    FDisRun: Boolean; //禁止运行标志
    F_Table: String; //当前正在打开的表
    F_LastSaveTbl:string;   //最后保存格式的表
    FMmoFld: string;

    procedure setMmoFld(const Value:string);
    Procedure InitF_DistTable; //刷新辅助表列表
    Procedure CreateViewColumn(aKeyTbl:string=''); //创建并恢复辅助表格列
    procedure SaveViewColumn(aKeyTbl:string='');    //保存表格格式
    procedure SetCxPageActivePage(sFTbl:string);  //设置显示页面

    procedure FreshSCDeptList;  //刷新生产部门列表

    procedure OpencdsTMQC(TM:string); //打开条码期初的数据

    procedure PrintGXCode; //打印工序码

    function ActiveControlIscxGrid(): Boolean;   //当前控件是否为表格控件
    procedure PasteMultiLineToGrid;  //粘贴多行文本至表格中
  Public
    { Public declarations }
    CurFld:string;
    DictName:String;
    property MmoFld:string read FMmoFld write SetMmoFld;
  End;

Var
  FrmDictassistant: TFrmDictassistant;

procedure OpenDict(vDictName:String;MdiMode:Boolean=False);

Implementation

Uses MyPublic, Sv_Data, Values, PreviewForm, PublicObject, CtdGxAlterProcedure, Ean13unit, Set_Color,PrnEmpCode;

{$R *.dfm}

procedure OpenDict(vDictName:String;MdiMode:Boolean=False);
begin
  FrmDictassistant:=TFrmDictassistant.Create(Application.MainForm);
  FrmDictassistant.DictName := vDictName;
  if MdiMode=True then begin
    ShowMdiForm(FrmDictassistant);
  end else begin
    FrmDictassistant.ShowModal;
    FrmDictassistant.Free;
  end;
end;

Procedure TFrmDictassistant.VstGetNodeDataSize(Sender: TBaseVirtualTree;
  Var NodeDataSize: Integer);
Begin
  NodeDataSize := SizeOf(TUserData);
End;

Procedure TFrmDictassistant.VstGetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Begin
  Case Kind Of
    ikSelected: ImageIndex := 1;
    Else
      ImageIndex := 0;
  End;
End;

Procedure TFrmDictassistant.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  sData: PUserData;
Begin
  If Assigned(Node) = False Then Exit;
  sData := Vst.GetNodeData(Node);
  CellText := sData.Mc;
End;

procedure TFrmDictassistant.WHBtnClick(Sender: TObject);
begin
  if MessageYesCancel('确认要维护工序相关的生产工资报表吗')<>MrYes then Exit;
  
  AlterAllProcedure;  //修改工序相关的所有存储过程
end;

procedure TFrmDictassistant.whMnu1Click(Sender: TObject);
begin
  WHBtn.Click;
end;

Procedure TFrmDictassistant.FormShow(Sender: TObject);
Begin
  InitF_DistTable; //刷新辅助表列表
  Vst.FocusedNode := Vst.GetFirst;
  Vst.Selected[Vst.GetFirst] := True;
  if DictName<>'' then begin
    BoxSee.Text := DictName;
    SeeBtn.Click;
    Vst.FocusedNode := Vst.GetFirst;
    if Assigned(Vst.FocusedNode) then
      Vst.Selected[Vst.FocusedNode] := True;
  end;
End;

procedure TFrmDictassistant.FreshMonList;
var
  sYeaMon,sYea,sMon:string;
  vYea,vMon, Idx, toYea, toMon:Integer;
begin
  sYeaMon := BoxYeaMon.Text ;
  if sYeaMon='' then begin
    sYeaMon := FormatDateTime('yyyymm',Date);
    BoxYeaMon.Text := sYeaMon;
  end;
  sYea := Copy(sYeaMon,1,4);
  sMon := Copy(sYeaMon,5,2);
  vYea := StrToIntDef(sYea,2020);
  vMon := StrToIntDef(sMon,8);
  BoxYeaMon.Properties.Items.Clear;
  for Idx := vMon-11 to vMon+11 do begin
    toMon := Idx;
    toYea := vYea;
    if toMon<=0 then begin
      toMon := toMon + 12;
      toYea := vYea - 1;
    end else
    if toMon>=13 then begin
      toMon := toMon - 12;
      toYea := vYea + 1;
    end;
    BoxYeaMon.Properties.Items.Add(LeftWith0(toYea,4)+LeftWith0(toMon,2));
  end;
  BoxYeaMon.Text := sYeaMon;
end;

procedure TFrmDictassistant.FreshSCDeptList;  //刷新生产部门列表
var
  sYeaMon,sDept:string;
  Qry:TADOQuery;
  LastIdx:Integer;
  Cnt:Integer;
begin
  sYeaMon := Trim(BoxYeaMon.Text);
  Cnt := GetRecCount('F_生产部门_员工','ID','年月='+AddYH(sYeaMon));
  if Cnt=0 then sYeaMon:='';
  
  Qry:=CreateAdoQ();
  try
    LastIdx := ListBox1.ItemIndex;
    Qry.SQL.Text := 'Select Distinct 生产部门 FROM F_生产部门_员工 ';
    Qry.SQL.Add('WHERE ISNULL(年月,SPACE(0))='+AddYH(sYeaMon));
    Qry.SQL.Add('ORDER BY 生产部门 ');
    Qry.Open;
    Qry.First;
    ListBox1.Clear;
    ListBox1.Items.Add('所有部门');
    while not Qry.Eof do begin
      sDept := GetSS(Qry,'生产部门');
      if sDept<>'' then begin
        ListBox1.Items.Add('  '+sDept);
      end;
      Qry.Next;
    end;
    if LastIdx=-1 then LastIdx:=0;
    if LastIdx>=ListBox1.Items.Count then LastIdx := 0;
    ListBox1.ItemIndex := LastIdx;
  finally
    Qry.Free;
  end;
end;

Procedure TFrmDictassistant.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  if F_Table='F_目的港口' then
    PortList(True);     //港口列表
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmDictassistant.VstGetCursor(Sender: TBaseVirtualTree;
  Var Cursor: TCursor);
Begin
  Cursor := crHandPoint;
End;

Procedure TFrmDictassistant.View1CustomDrawIndicatorCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
Var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
Begin
  If Not (AViewInfo Is TcxGridIndicatorRowItemViewInfo) Then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo As TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  If AIndicatorViewInfo.GridRecord.Selected Then
    AStyle := SvData.styleSelected
  Else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
End;

procedure TFrmDictassistant.View1FocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  if Assigned(AFocusedItem) then begin
    CurFld:=AFocusedItem.DataBinding.FilterFieldName;
  end;
end;

procedure TFrmDictassistant.View4CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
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

procedure TFrmDictassistant.View5FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  if PgtPanel1.Visible then OpencdsTMQC('');
end;

procedure TFrmDictassistant.View5SLPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  TM:string;
begin
  TM:=GetSS(Dictionary,'产品条码');
  OpencdsTMQC(TM); //打开条码期初的数据
end;

procedure TFrmDictassistant.View5XSPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  TM:string;
begin
  TM:=GetSS(Dictionary,'产品条码');
  OpencdsTMQC(TM); //打开条码期初的数据
end;

Procedure TFrmDictassistant.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  sData: PUserData;
Begin
  If Assigned(Node) = False Then Exit;
  If FDisRun = True Then Exit;
  cdsSFCity.Close;
  dbTree.DataSource := nil;

  sData := Vst.GetNodeData(Node);
  If (F_Table <> '') And (Dictionary.Active) Then Begin
    SaveViewColumn(F_Table);   //保存表格格式
    if F_Table='F_目的港口' then
      PortList(True);     //港口列表
  End;
  F_Table := sData.BH;

  WHBtn.Visible := F_Table='F_车间工序';

  Dictionary.Filtered := False;
  Dictionary.Filter := '';
  dbTree.DataSource := nil ;

  SetCxPageActivePage(F_Table);  //设置显示页面

  If Dictionary.State In [dsInsert, dsEdit] Then Begin
    If MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, [mbYes, mbCancel], 0) = MrYes Then Begin
      Dictionary.Post; //保存数据
    End;
  End;
  if TblExistFld(sData.BH,'ID')=False then begin
    RunSQL('ALTER TABLE '+sData.BH+' ADD [ID] [int] IDENTITY(1,1) NOT NULL ');
  end;

  With Dictionary Do Begin
    If Active Then Close;
    SQL.Clear;
    SQL.Add('Select * From ' + sData.BH);
    if TblExistFld(sData.BH,'编号')=true then begin
      SQL.Add('Order By 编号,ID ');
    end else
    if TblExistFld(sData.BH,'编码')=true then begin
      SQL.Add('Order By 编码,ID ');
    end else
    if TblExistFld(sData.BH,'部门编码')=true then begin
      SQL.Add('Order By 部门编码,ID ');
    end else
    if TblExistFld(sData.BH,'项号')=true then begin
      SQL.Add('Order By 项号,ID ');
    end else begin
      SQL.Add('Order By ID ');
    end;

    FDisRun := True;
    Screen.Cursor := crSQLWait;
    Vst.Enabled := False;
    Try
      Try
        MmoFld := '';
        Open;
      Except
        CopyTo(SQL.Text);
        ShowADOCError;
      End;
    Finally
      Vst.Enabled := True;
      Screen.Cursor := crDefault;
      CreateViewColumn; //创建并恢复辅助表格列
      FDisRun := False;
    End;
  End;

  case cxPage1.ActivePageIndex of
    1: begin
         dbTree.DataSource := dsSFCity;
         cdsSFCity.Open;
       end;
    2: begin
         FreshSCDeptList;  //刷新生产部门列表
         SeeBtn3.Click;
       end;
  end;

    if F_Table='F_车间工序' then begin
    ClearBtn.Caption:='打印';
    if HasRight('AllowEdtCJGXData')=True then begin
      SetColor(AutoPanel2,True);
      View1.OptionsData.Editing:=True;
      View1.Styles.Content:=nil;
    end else begin
      SetColor(AutoPanel2,False);
      View1.OptionsData.Editing:=False;
      View1.Styles.Content:=SvData.StyleReadOnly;
    end;
  end else
  if F_Table='F_车间员工表' then begin
    ClearBtn.Caption:='打印';
    if HasRight('AllowEdtCJManData')=True then begin
      SetColor(AutoPanel2,True);
      View1.OptionsData.Editing:=True;
      View1.Styles.Content:=nil;
    end else begin
      SetColor(AutoPanel2,False);
      View1.OptionsData.Editing:=False;
      View1.Styles.Content:=SvData.StyleReadOnly;
    end;
  end else begin
    ClearBtn.Caption:='清空';
    SetColor(AutoPanel2,True);
    View1.OptionsData.Editing:=True;
    View1.Styles.Content:=nil;
  end;

End;

Procedure TFrmDictassistant.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  If Dictionary.State In [dsInsert, dsEdit] Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, [mbYes, mbNo, mbCancel], 0) Of
      mrYes: Dictionary.Post; //保存数据
      mrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmDictassistant.FormCreate(Sender: TObject);
begin
  
  BoxYeaMon.Text := FormatDateTime('yyyymm',Date);
end;

procedure TFrmDictassistant.AddBtnClick(Sender: TObject);
begin
  if Dictionary.Active=False then Exit;
  Dictionary.Append;
  try
    SetNull(Dictionary);
    if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
  finally
  end;
end;

procedure TFrmDictassistant.BitBtn15Click(Sender: TObject);
Var
  MainTbl, sIDs, vCap, sID: String;
  Idx,Kdx:Integer;
  Mark:TBookmark;
Begin
  MainTbl:='F_AGV库位表';

  sIDs:='';
  if View7.Controller.SelectedRowCount>1 then begin
    Kdx:=View7.GetItemIndex('ID');
    if Kdx=-1 then begin
      raise Exception.Create('View7不存在ID列，不能执行多选打印！');
      Exit;
    end;
    for Idx := 0 to View7.Controller.SelectedRowCount - 1 do begin
      sID := VarToStr(View7.Controller.SelectedRows[Idx].Values[Kdx]);
      if sIDs<>'' then sIDs:=sIDs+',';
      sIDs:=sIDs+sID;
    end;
  end else begin
    sID:=GetSS(Dictionary,'ID');
    sIDs:=sID;
  end;
  if sIDs='' then Exit;

  AddPrnTask(MainTbl,sIDs);

  vCap := GetRptList(MainTbl,'库位码');

  ViewReport(Self, vCap, vCap, '');

end;

procedure TFrmDictassistant.BitBtn1Click(Sender: TObject);
var
  ss:string;
  Node:TTreeNode;
begin
  ss := '新省份';
  if InputQuery('新省份名称','新省份名称',ss)=False then Exit;
  Node := dbTree.Items.AddChild(nil,ss);
  dbTree.ClearSelection();
  dbTree.Selected := Node;
  Dictionary.Append;
  SampleData(Dictionary,'城市ID',VarToStr(TdxDBTreeNode(Node).KeyFieldValue));
  SampleData(Dictionary,'所属ID','0');
  SampleData(Dictionary,'中文名称',ss);
  if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
end;

procedure TFrmDictassistant.BitBtn3Click(Sender: TObject);
var
  ss:string;
  PNode:TTreeNode;
begin
  PNode := dbTree.Selected;
  if Assigned(PNode)=False then begin
    MessageError('请先在省份列表中选择省份');
    Exit;
  end;
  ss := VarToStr(TdxDBTreeNode(PNode).KeyFieldValue);
  Dictionary.Append;
  SampleData(Dictionary,'城市ID',GetNextMaxNo('F_省份城市','城市ID'));
  SampleData(Dictionary,'所属ID',ss);
  SampleData(Dictionary,'中文名称','城市名称');
  if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
end;

procedure TFrmDictassistant.BoxSeeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_RETURN then begin
    SeeBtn.Click;
  end;
end;

procedure TFrmDictassistant.BoxYeaMonPropertiesCloseUp(Sender: TObject);
begin
  SeeBtn3.Click;
end;

procedure TFrmDictassistant.btnTMQCNewClick(Sender: TObject);
var
  TM:string;
  oldRQ:TDateTime;
  oldKW:string;
begin
  TM:=GETSS(Dictionary,'产品条码');
  if TM='' then Exit;
  oldRQ:=GetDD(cdsTMQC,'日期');
  oldKW:=GetSS(cdsTMQC,'库位名称');
  if yearof(oldRQ)<1900 then oldRQ := Date;

  cdsTMQC.Append;
  SampleData(cdsTMQC,'产品条码',TM);
  SampleData(cdsTMQC,'日期',oldRQ,True);
  SampleData(cdsTMQC,'库位名称',oldKW);
end;

procedure TFrmDictassistant.btn11Click(Sender: TObject);
begin
  View6.Controller.DeleteSelection;
end;

procedure TFrmDictassistant.btn13Click(Sender: TObject);
begin
  PgtPanel1.Hide;
  PgtPanel1.OnHide(PgtPanel1);
end;

procedure TFrmDictassistant.btnTmQCSaveClick(Sender: TObject);
begin
  if cdsTMQC.State in [dsInsert,dsEdit] then cdsTMQC.Post;
  PgtPanel1.OnHide(PgtPanel1);
end;

procedure TFrmDictassistant.cdsTMQCAfterEdit(DataSet: TDataSet);
begin
  btnTmQCSave.Enabled := True;
end;

procedure TFrmDictassistant.cdsTMQCAfterPost(DataSet: TDataSet);
begin
  btnTmQCSave.Enabled := False;
end;

procedure TFrmDictassistant.btn2Click(Sender: TObject);
begin
  View4.Controller.DeleteSelection;
  Ean13List.Clear;
end;

procedure TFrmDictassistant.btn5Click(Sender: TObject);
var
  sCode:string;
label
  reRandom;    //重新产生随机标签
begin
  if Ean13List.Count=0 then FreshEan13List('F_库位条形码','库位条码');  //刷新Ean13List列表
  reRandom:    //重新产生随机标签
  sCode := CreateOneEan13Code('750');  //随机产生一个Ean13条码
  if Ean13List.IndexOf(sCode)<>-1 then goto reRandom;    //重复时，重新随机
  
  Ean13List.Add(sCode);
  Dictionary.Append;
  SampleData(Dictionary,'库位条码',sCode);
end;

//procedure TFrmDictassistant.btnAdd100Click(Sender: TObject);
//var
//  NList:TStrings;
//  Idx,Cnt:Integer;
//  sCode,MaxID,MaxMC,CkMC:string;
//begin
//  if Ean13List.Count=0 then FreshEan13List('F_库位条形码','库位条码');  //刷新Ean13List列表
//  NList:=TStringList.Create;
//  try
//    CreateEan13CodeAuto(NList,100,btnAdd100); //自动创建Ean13条码n个
//    CkMC  := GetMaxValue('F_库位条形码','仓库名称','');
//    MaxID := GetMaxValue('F_库位条形码','ID','库位名称>SPACE(0)');
//    MaxMC := GetFldValue('F_库位条形码','库位名称','ID='+MaxID);
//    Cnt:=0;
//    for Idx := 0 to NList.Count - 1 do begin
//      sCode:=NList.Strings[Idx];
//      if Ean13List.IndexOf(sCode)>=0 then Continue;
//      inc(Cnt);
//      btnAdd100.Caption := Format('提交第%d个中',[Cnt]);
//      Ean13List.Add(sCode);
//      MaxMC := IncString(MaxMC);   //对字符串自动加1
//      Dictionary.Append;
//      SampleData(Dictionary,'库位条码',sCode);
//      SampleData(Dictionary,'库位名称',MaxMC);
//      SampleData(Dictionary,'仓库名称',CkMC);
//      if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
//    end;
//  finally
//    btnAdd100.Caption:='随机生成n个';
//    NList.Free;
//  end;
//end;

procedure TFrmDictassistant.btnAdd100Click(Sender: TObject);
var
  kwM12,kwM13,Jym,sLeft,sNum,sMaxMC:string;
  Idx,vNum,IMax,Cnt:Integer;
begin
  MsgPnl.ShowPnlCenter(Format('正在生成第 %d 个条码,请稍候...',[0]));
  try
    sMaxMC:=GetMaxValue('F_库位条形码','CAST(库位名称 AS INT)','');
    IMax:=StrToIntDef(sMaxMC,0);
    kwM12:=GetMaxEan12Code('F_库位条形码','库位条码','80');
    sLeft:=Copy(kwM12,1,6);
    sNum:=Copy(kwM12,7,6);
    Cnt:=0;
    for Idx:=1 to 100 do begin
      Inc(Cnt);
      MsgPnl.ShowPnlCenter(Format('正在生成第 %d 个条码,请稍候...',[Idx]));
      vNum:=StrToIntDef(sNum,0)+Idx;
      kwM12:=sLeft+Leftwith0(vNum,6);
      Jym:=GetCode12Ean3JYM(kwM12);  //生成前12位数字的Ean13检验码
      kwM13:=kwM12+Jym;
      Dictionary.Append;
      SampleData(Dictionary,'库位条码',kwM13);
      SampleData(Dictionary,'库位名称',Inttostr(IMax+Idx));
      SampleData(Dictionary,'仓库名称','成品库');
      if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
    end;
    MsgPnl.ShowPnlCenter(Format('恭喜,共生成 %d 个条码,OK.',[Cnt]));
  finally
    MsgPnl.HidePnl(2000);
  end;
end;

procedure TFrmDictassistant.btnPrnClick(Sender: TObject);
Var
  MainTbl, sIDs, vCap, sID: String;
  Idx,Kdx:Integer;
  Mark:TBookmark;
Begin
  MainTbl:='F_库位条形码';
  
  sIDs:='';
  if View4.Controller.SelectedRowCount>1 then begin
    Kdx:=View4.GetItemIndex('ID');
    if Kdx=-1 then begin
      raise Exception.Create('View4不存在ID列，不能执行多选打印！');
      Exit;
    end;
    for Idx := 0 to View4.Controller.SelectedRowCount - 1 do begin
      sID := VarToStr(View4.Controller.SelectedRows[Idx].Values[Kdx]);
      if sIDs<>'' then sIDs:=sIDs+',';
      sIDs:=sIDs+sID;
    end;
  end else begin
    Mark:=Dictionary.GetBookmark;
    Dictionary.First;
    while not Dictionary.Eof do begin
      sID:=Getss(Dictionary,'ID');
      if sIDs<>'' then sIDs:=sIDs+',';
      sIDs:=sIDs+sID;
      Dictionary.Next;
    end;
    if Dictionary.BookmarkValid(Mark) then Dictionary.GotoBookmark(Mark)
    else Dictionary.First;
  end;
  if sIDs='' then Exit;

  AddPrnTask(MainTbl,sIDs);

  vCap := GetRptList(MainTbl,'库位条码贴纸');

  ViewReport(Self, vCap, vCap, '');

end;

procedure TFrmDictassistant.ClearBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  Cnt:Integer;
begin
  if F_Table='F_车间员工表' then begin
    PrintEmpCode; //打印员工码
  end else
  if F_Table='F_车间工序' then begin
    MakeGxBarCode(nil);  //生成工序码,如果工序码为空的话
    PrintGXCode; //打印工序码
  end else begin    //打印车间员工码
    if isAdmin=False then begin
      ShowMessage('您不是系统管理员,不能执行此项操作!');
      Exit;
    end;
    if Dictionary.Active=False then Exit;
    if Dictionary.RecordCount=0 then Exit;
    if MessageDlg('您确实想清空表['+F_Table+']的数据吗?'+#13#10+'警告:删除后将不能恢复!',mtConfirmation,[mbYes,mbCancel],0)<>MrYes then Exit;
    Qry:=TADOQuery.Create(Self);
    Qry.Connection:=SvData.ADOC;
    Qry.SQL.Text:='Delete From '+F_Table;
    try
      try
        Cnt:=Qry.ExecSQL;
        ShowMessage('已经成功执行了删除操作,共['+Inttostr(Cnt)+'条记录!');
      except
        CopyTo(Qry.SQL.Text);
        ShowADOCError(Qry.SQL.Text);
      end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmDictassistant.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

Procedure TFrmDictassistant.InitF_DistTable; //刷新辅助表列表
Var
  Qry: TADOQuery;
  Mc,BH: String;
  sData: PUserData;
  Node: PVirtualNode;
Begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Name From dbo.sysobjects ';
  Qry.SQL.Add(' Where (Name like ''F_%'' OR Name=''产品条码表'') ');
  if Trim(BoxSee.Text)<>'' then begin
    Qry.SQL.Add(' And Name Like '+AddYH('%'+Trim(BoxSee.Text)+'%') );
  end;
  Qry.SQL.Add(' And xtype=''U'' ');
  Qry.SQL.Add(' Order by Name ');
  Try
    Vst.BeginUpdate;
    Vst.Clear;
    Qry.Open;
    Qry.First;
    While Not Qry.Eof Do Begin
      BH := Trim(Qry.FieldByName('Name').AsString);
      if (Copy(BH,1,3)='F0_') then begin
        Qry.Next;
        Continue;
      end;
      Mc:=BH;
      if Mc='F_银行帐号' then begin
        if not (IsCwMan or isManager) then begin  //如果不是财务或经理级别,不能看银行帐
          Qry.Next;
          Continue;
        end;
      end;
      if Pos('F_',UpperCase(Mc))=1 then
        Delete(Mc,1,2);
      Node := Vst.AddChild(Nil);
      sData := Vst.GetNodeData(Node);
      sData.Mc := Mc;
      sData.BH := BH;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Vst.EndUpdate;
    Qry.Free;
  End;
End;

procedure TFrmDictassistant.ListBox1Click(Sender: TObject);
var
  sMon,sDept:string;
begin
  sMon := Trim(BoxYeaMon.Text);
  sDept := Trim(ListBox1.Items.Strings[ListBox1.ItemIndex]);

  Dictionary.Close;
  Dictionary.SQL.Clear;
  Dictionary.SQL.Add('Select * FROM F_生产部门_员工 ');
  Dictionary.SQL.Add('WHERE ISNULL(年月,SPACE(0))=' + AddYH(sMon));
  if sDept<>'所有部门' then begin
    Dictionary.SQL.Add('  and 生产部门='+AddYH(sDept));
  end;
  Dictionary.SQL.Add('ORDER BY 生产部门,编码,员工姓名 ');
  try
    Dictionary.Open;
  except
    CopyTo(Dictionary.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmDictassistant.MnuAdd1Click(Sender: TObject);
var
  BFld,CurBH,sBH,sLBH,sRBH:string;
  XLen,vBH,vv:Integer;
  Mark:TBookmark;
begin
  if MessageYesCancel(Format('确认从当前行开始"%s"的编码加壹(+1)吗?',[CurFld]))<>MrYes then Exit;
  if CurFld='' then Exit;
  BFld:=CurFld;

  Mark:=Dictionary.GetBookmark;
  CurBH:=GetSS(Dictionary,BFld);
  sBH:=CurBH;
  if IsNumber(sBH)=False then begin
    MessageError(Format('"%s"列的数据"%s"是非数字型内容字段,不支持操作!',[CurFld,CurBH]));
    Exit;
  end;
  XLen:=Length(CurBH);
  if XLen=0 then XLen:=2;
  vBH:=StrToIntDef(CurBH,0);
  if vBH=0 then vBH:=1;

  View1.BeginUpdate;
  try
    Dictionary.First;
    while not Dictionary.Eof do begin
      sBH:=GetSS(Dictionary,BFld);
      sLBH:=Copy(sBH,1,XLen);
      sRBH:=Copy(sBH,XLen+1,20);
      vv:=StrToIntDef(sLBH,0);
      if vv>=vBH then begin
        vv:=vv+1;
        sBH:=LeftWith0(vv,XLen)+sRBH;
        SampleData(Dictionary,BFld,sBH);
        if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
      end;
      Dictionary.Next;
    end;
    if Dictionary.BookmarkValid(Mark) then Dictionary.GotoBookmark(Mark);
  finally
    View1.EndUpdate;
  end;

end;

procedure TFrmDictassistant.MnuInsClick(Sender: TObject);
var
  BFld,CurBH,sBH,sLBh,sRBH,sCnt:string;
  XLen,vBH,vv,iCnt,Idx:Integer;
begin
  BFld:='';
  if Dictionary.FindField('编码')<>nil then Begin
    BFld:='编码';
  End else
  if Dictionary.FindField('编号')<>nil then Begin
    BFld:='编号';
  End else
  if Dictionary.FindField('项号')<>nil then Begin
    BFld:='项号';
  End else
  if Dictionary.FindField('序号')<>nil then Begin
    BFld:='序号';
  End else
  if Dictionary.FindField('工序编号')<>nil then Begin
    BFld:='工序编号';
  End else
  if Dictionary.FindField('部门编码')<>nil then Begin
    BFld:='部门编码';
  End;
  if BFld='' then begin
    Dictionary.Append;
    Exit;
  end;

  sCnt:='1';
  if InputQuery('插入的行数','新行数',sCnt)=False then Exit;
  iCnt:=StrToIntDef(sCnt,0);
  if iCnt<=0 then iCnt:=1;

  CurBH:=GetSS(Dictionary,BFld);
  XLen:=Length(CurBH);
  if XLen=0 then XLen:=2;
  vBH:=StrToIntDef(CurBH,0);
  if vBH=0 then vBH:=1;

  View1.BeginUpdate;
  try
    Dictionary.First;
    while not Dictionary.Eof do begin
      sBH:=GetSS(Dictionary,BFld);
      sLBH:=Copy(sBH,1,XLen);
      sRBH:=Copy(sBH,XLen+1,20);
      vv:=StrToIntDef(sLBH,0);
      if vv>=vBH then begin
        vv:=vv+iCnt;
        sBH:=LeftWith0(vv,XLen)+sRBH;
        SampleData(Dictionary,BFld,sBH);
        if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
      end;
      Dictionary.Next;
    end;

    for Idx:=0 to iCnt-1 do begin
      Dictionary.Append;
      sBH:=LeftWith0(vBH+Idx,XLen);
      SampleData(Dictionary,BFld,sBH);
      if Dictionary.State in [dsInsert,dsEdit] then Dictionary.Post;
    end;
    Dictionary.Close;
    Dictionary.Open;
    if Dictionary.Locate(BFld,sBH,[])=False then begin
      Dictionary.First;
    end;
  finally
    View1.EndUpdate;
  end;

end;

procedure TFrmDictassistant.MnuWHEmpCodeClick(Sender: TObject);
begin
  MsgPnl.ShowPnlCenter('正在重新生成员工码,请稍候...');
  try
    reMakeEmpBarCode(MsgPnl);  //重新生成员工码,没有码的生成,无效的删除
  finally
    MsgPnl.HidePnl(800);
  end;
end;

procedure TFrmDictassistant.OpencdsTMQC(TM: string); //打开条码期初的数据
var
  TranSQL:string;
begin
  if TM='' then TM:=GetSS(Dictionary,'产品条码');
  PgtPanel1.Hint:=TM;
  PgtPanel1.Caption := Format('条码 %s 的初始库存',[TM]);
  PgtPanel1.Left := cxPage1.Width - PgtPanel1.Width - 20;
  PgtPanel1.Show;
  PgtPanel1.BringToFront;

  if cdsTMQC.State in [dsInsert,dsEdit] then cdsTMQC.Post;
  TranSQL:='产品条码='+addYH(TM);
  ReplaceSQLSet(cdsTMQC,TranSQL);
  cdsTMQC.Open;

  if cdsTMQC.RecordCount=0 then btnTMQCNew.Click;
  
end;

procedure TFrmDictassistant.PgtPanel1Hide(Sender: TObject);
var
  oldTM:string;
begin
  oldTM:=GetSS(Dictionary,'产品条码');
  if oldTM<>'' then begin
    Dictionary.Close;
    Dictionary.Open;
    if Dictionary.Locate('产品条码',oldTM,[])=False then Dictionary.First;
  end;
end;

procedure TFrmDictassistant.PM2Popup(Sender: TObject);
begin
  MnuWHEmpCode.Visible:=(F_Table='F_车间员工表');
end;

procedure TFrmDictassistant.PrintGXCode;
var
  sRpt:string;
begin
  sRpt:='车间工序码';
  ViewReport(Self,sRpt,sRpt,'');
end;

Procedure TFrmDictassistant.CreateViewColumn(aKeyTbl:string=''); //创建并恢复辅助表格列
var
  Qry:TADOQuery;
  ListFld:TStrings;
  Fld:string;
  Idx:Integer;
Begin
  if aKeyTbl='' then aKeyTbl:=F_Table;
  if Trim(aKeyTbl)='' then Exit;
  if Pos('F_',aKeyTbl)=1 then
    aKeyTbl:=Copy(aKeyTbl,3,Length(aKeyTbl));
  if Dictionary.Active=False then Exit;
  ListFld:=TStringList.Create;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From F0_字典格式';
  Qry.SQL.Add('Where 字典名称='+AddYH(aKeyTbl));
  Qry.SQL.Add('Order By 所属BAND ASC,列位置 ASC ');
  View1.BeginUpdate;
  Try
    View1.ClearItems;
    Qry.Open;
    While not Qry.Eof do begin
      Fld:=Trim(Qry.FieldByName('字段名称').AsString);
      if Dictionary.FindField(Fld)=nil then begin
        Qry.Next;
        Continue;
      end;
      with View1.CreateColumn, Qry do begin
         ListFld.Add(Fld);
         DataBinding.FieldName:=Fld;
         Caption:=Fld;
         HeaderAlignmentHorz := taCenter;
         HeaderAlignmentVert := vaCenter;
         Position.BandIndex := FieldByName('所属BAND').AsInteger;
         Position.ColIndex := FieldByName('列位置').AsInteger;
         Visible := FieldByName('列可见').AsBoolean;
         Width := FieldByName('列宽度').AsInteger;
         if (aKeyTbl='银行帐号') and (Pos('余额',Fld)>0) and (not IsCwMan{不是财务}) then begin
           Options.Editing:=False;  //不是财务人员不能更改帐户的期初余额
         end;
      end;
      Qry.Next;
    end;
    Qry.Close;
    for Idx:=0 to Dictionary.FieldCount-1 do begin
      Fld:=Dictionary.Fields[Idx].FullName;
      if MmoFld='' then begin
        if Dictionary.Fields[Idx].DataType in [ftMemo,ftFmtMemo] then begin
          MmoFld := Fld;
        end;
      end;
      if (ListFld.IndexOf(Fld)>-1) or (UpperCase(Fld)='ID') then Continue;
      with View1.CreateColumn do begin
         DataBinding.FieldName:=Fld;
         Caption:=Fld;
         HeaderAlignmentHorz := taCenter;
         HeaderAlignmentVert := vaCenter;
         if ListFld.Count=0 then begin  //如果从没有设置过列
           if Idx=0 then Position.BandIndex:=0   //第一列固定
           else Position.BandIndex:=1;
         end else begin
           Position.BandIndex := 1;   //否则全在可动列
         end;
         //Position.ColIndex := Idx; // 新列无需设置列位置自动置为最后一列
         Visible := True;         //新列默认可见
         Width := 80 ;  //默认宽度为80
      end;
    end;
  Finally
    View1.EndUpdate;
    ListFld.Free;
    Qry.Free;
  end;
End;

procedure TFrmDictassistant.cxPage1Change(Sender: TObject);
begin
  case cxPage1.ActivePageIndex of
    2:begin
      SeeBtn3.Click;
    end;
  end;
end;

procedure TFrmDictassistant.dbTreeChange(Sender: TObject; Node: TTreeNode);
var
  vNode:TdxDBTreeNode;
  sPKey:String;
  oldDIsRun:Boolean;
begin
  if cdsSFCity.Active=False then Exit;
  if FDisRun then Exit;
  if Assigned(Node)=False then Exit;
  if Dictionary.Active=False then exit;
  oldDIsRun := FDisRun;
  FDisRun := True;
  vNode := TdxDBTreeNode(Node);
  case Node.Level of
    0: sPKey := VarToStr(vNode.KeyFieldValue);
    1: sPKey := VarToStr(vNode.ParentFieldValue);
    else Exit;
  end;
  Dictionary.Filtered := False;
  Dictionary.Filter := '所属ID='+sPkey +' Or 城市ID='+ sPKey;
  Dictionary.Filtered := True;
  FDisRun := oldDIsRun;
end;

procedure TFrmDictassistant.DelBtnClick(Sender: TObject);
begin
  case cxPage1.ActivePageIndex of
    0: View1.Controller.DeleteSelection;
    1: View2.Controller.DeleteSelection;
    2: View3.Controller.DeleteSelection;
    3: View4.Controller.DeleteSelection;
    4: View5.Controller.DeleteSelection;
  end;
  case cxPage1.ActivePageIndex of
    0: if cxGrid1.CanFocus then cxGrid1.SetFocus;
    1: if cxGrid2.CanFocus then cxGrid2.SetFocus;
    2: if cxGrid3.CanFocus then cxGrid3.SetFocus;
    3: if cxGrid4.CanFocus then cxGrid4.SetFocus;
    4: if cxGrid5.CanFocus then cxGrid5.SetFocus;
  end;
end;

procedure TFrmDictassistant.SaveViewColumn(aKeyTbl:string='');    //保存表格格式
var
  Qry:TADOQuery;
  Fld:string;
  Idx:Integer;
begin
  if aKeyTbl='' then aKeyTbl:=F_Table;
  if Trim(aKeyTbl)='' then Exit;
  if Pos('F_',aKeyTbl)=1 then
    aKeyTbl:=Copy(aKeyTbl,3,Length(aKeyTbl));
  if Dictionary.Active=False then Exit;
  F_LastSaveTbl:=aKeyTbl;   //最后保存格式的表
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.LockType := ltBatchOptimistic ;
  Qry.SQL.Text:='Select * From F0_字典格式';
  Qry.SQL.Add('Where 字典名称='+AddYH(aKeyTbl));
  Qry.SQL.Add('Order By 所属BAND ASC,列位置 ASC ');
  try
    Qry.Open;
    for Idx:=0 to View1.ColumnCount-1 do begin
      Fld:=View1.Columns[Idx].DataBinding.FieldName;
      if UpperCase(Fld)='ID' then Continue;
      if Qry.Locate('字段名称',Fld,[])=False then
        Qry.Append;
      SampleData(Qry,'字典名称',aKeyTbl);
      SampleData(Qry,'字段名称',Fld);
      SampleData(Qry,'所属BAND',View1.Columns[Idx].Position.BandIndex);
      SampleData(Qry,'列位置',View1.Columns[Idx].Position.ColIndex);
      SampleData(Qry,'列宽度',View1.Columns[Idx].Width);
      SampleData(Qry,'列可见',View1.Columns[Idx].Visible);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    try
      SvData.ADOC.BeginTrans;
      Qry.UpdateBatch();
      SvData.ADOC.CommitTrans;
    except
      SvData.ADOC.RollbackTrans;
      ShowADOCError();
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDictassistant.SeeBtnClick(Sender: TObject);
begin
  InitF_DistTable; //刷新辅助表列表
end;

procedure TFrmDictassistant.SetCxPageActivePage(sFTbl: string);   //设置显示页面
var
  Idx,Kdx:Integer;
begin
  if SameText('F_',Copy(sFTbl,1,2))=True then Delete(sFTbl,1,2);
  Kdx := 0 ;
  cxPage1.Pages[0].Caption :='数据编辑';
  for Idx := 1 to cxPage1.PageCount - 1 do begin
    cxPage1.Pages[Idx].TabVisible := False;
    if SameText(sFTbl,cxPage1.Pages[Idx].Caption)=True then begin
      Kdx := Idx;
    end;
  end;
  if Kdx<>0 then begin
    cxPage1.Pages[0].TabVisible := False;
  end;
  cxPage1.ActivePageIndex := Kdx;
  cxPage1.ActivePage.TabVisible := True;
  cxPage1.ActivePage.Caption := sFTbl;

end;

procedure TFrmDictassistant.setMmoFld(const Value: string);
begin
  if Value<>'' then begin
    BoxGrp.Caption := Value +' 编辑';
    BoxGrp.Visible := True;
    MMoSplitter.Visible := True;
    BoxMemo.DataBinding.DataField := Value;
  end else begin
    BoxGrp.Visible := False;
    MMoSplitter.Visible := False;
    BoxMemo.DataBinding.DataField := '';
  end;
  if FMmoFld=Value then Exit;
end;

procedure TFrmDictassistant.SeeBtn3Click(Sender: TObject);
begin
  if BoxYeaMon.Properties.Items.Count=0 then FreshMonList;
  
  FreshSCDeptList;  //刷新生产部门列表
  ListBox1.OnClick(ListBox1);
end;

procedure TFrmDictassistant.SpeedButton2Click(Sender: TObject);
var
  preMon,ThisMon,sCond:string;
  Cnt:Integer;
  Qry:TADOQuery;
begin
  ThisMon := BoxYeaMon.Text;
  preMon := GoMonth2(ThisMon,-1);
  if MessageYesCancel(Format('确认要继承%s月数据吗',[preMon]))<>mrYes then Exit;
  sCond := '年月='+AddYH(ThisMon);
  Cnt := GetRecCount('F_生产部门_员工','ID',sCond);
  if Cnt>0 then begin
    if MessageYesCancel(Format('%s月已经存在%d条记录，需要覆盖吗？',[preMon,Cnt]))<>mrYes then Exit;
  end;
  sCond := '年月='+AddYH(preMon);
  Cnt := GetRecCount('F_生产部门_员工','ID',sCond);
  if Cnt=0 then begin
    sCond := 'ISNULL(年月,'''')='+AddYH(preMon);
    Cnt := GetRecCount('F_生产部门_员工','ID',sCond);
    if Cnt=0 then begin
      MessageError('提醒：0条 ,没有数据可复制！');
//      Exit;
    end;
    preMon := '';
  end;

  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text:='Delete From F_生产部门_员工 Where 年月='+AddYH(ThisMon)+';';
    Qry.SQL.Add('INSERT INTO F_生产部门_员工 ');
    Qry.SQL.Add('(年月,生产部门,编码,员工姓名,临时工) ');
    Qry.SQL.Add('Select '+ADDYH(ThisMon)+',生产部门,编码,员工姓名,临时工 ');
    Qry.SQL.Add('FROM F_生产部门_员工 ');
    Qry.SQL.Add('WHERE ISNULL(年月,SPACE(0))='+AddYH(preMon));
    Qry.ExecSQL;
    Dictionary.Close;
    Dictionary.Open;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDictassistant.SpeedButton3Click(Sender: TObject);
var
  sYeaMon:string;
begin
  AddBtn.Click;

  if Dictionary.FindField('年月')<>nil then Begin
    sYeaMon := BoxYeaMon.Text;
    SampleData(Dictionary,'年月',sYeaMon);
  End;
end;

procedure TFrmDictassistant.FormDestroy(Sender: TObject);
var
  aKeyTbl:string;
begin
  aKeyTbl:=F_Table;
  if Pos('F_',aKeyTbl)=1 then
    aKeyTbl:=Copy(aKeyTbl,3,Length(aKeyTbl));
  if (F_LastSaveTbl<>aKeyTbl) and (aKeyTbl<>'') then begin
    SaveViewColumn(aKeyTbl);  //保存表格格式
  end;
end;

procedure TFrmDictassistant.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssCtrl in Shift) and ((Key=Word('A')) OR (Key=Word('a'))) then begin
    case cxPage1.ActivePageIndex of
      0: View1.Controller.SelectAll;
      1: View2.Controller.SelectAll;
      2: View3.Controller.SelectAll;
      3: View4.Controller.SelectAll;
      4: View5.Controller.SelectAll;
    end;
  end;
  if (Key=VK_F8) or ((ssCtrl in Shift) and ((Key=Word('V')) or (Key=Word('v')))) then begin
    PasteMultiLineToGrid;  //粘贴多行文本至表格中
  end;
end;

function TFrmDictassistant.ActiveControlIscxGrid(): Boolean;   //当前控件是否为表格控件
var
  isGrid:Boolean;
  Ctl:TWinControl;
begin
  isGrid:=False;
  Ctl:= Self.ActiveControl;
  while assigned(Ctl) do begin
    if Ctl is TcxGrid then begin
      isGrid:=True;
      Break;
    end;
    Ctl:=Ctl.Parent;
  end;
  Result:=isGrid;
end;

procedure TFrmDictassistant.PasteMultiLineToGrid;
var
  Cmp:TComponent;
  View:TcxGridTableView;
  Dt:TDataSet;
  Fld,ss:string;
  Kdx,Idx:Integer;
begin
  if ActiveControlIscxGrid()=False then Exit;   //当前控件是否为表格控件
  
  Cmp := Self.FindComponent('View1');
  if Cmp=nil then Exit;
  if not (Cmp is TcxGridTableView) then Exit;
  View:=Cmp as TcxGridTableView;
  if (View is TcxGridDBTableView) and Assigned(TcxGridDBTableView(View).DataController.DataSource) then begin
    Dt:=TcxGridDBTableView(View).DataController.DataSource.DataSet;
    Fld:=TcxGridDBTableView(View).FocucedItem;
    if TcxGridDBTableView(View).OptionsData.Editing=False then Exit;   //表格只读
    if TcxGridDBTableView(View).GetColumnByFieldName(Fld)<>nil then begin
      if TcxGridDBTableView(View).GetColumnByFieldName(Fld).Options.Editing=False then Exit;  //列只读
    end;
  end else
  if (View is TcxGridDBBandedTableView) and Assigned(TcxGridDBBandedTableView(View).DataController.DataSource) then begin
    Dt:=TcxGridDBBandedTableView(View).DataController.DataSource.DataSet;
    Fld:=TcxGridDBBandedTableView(View).FocucedItem;
    if TcxGridDBBandedTableView(View).OptionsData.Editing=False then Exit;   //表格只读
    if TcxGridDBBandedTableView(View).GetColumnByFieldName(Fld)<>nil then begin
      if TcxGridDBBandedTableView(View).GetColumnByFieldName(Fld).Options.Editing=False then Exit;  //列只读
    end;
  end else begin
    MessageError(Format('%s为未知的表格类型！',[View.Name]));
    Exit;
  end;
  DList.Text := Clipboard.AsText;
  if DList.Count>0 then begin
    Kdx:=0;
    while not Dt.Eof do begin
      if Kdx<DList.Count then begin
        ss:=DList.Strings[Kdx];
        SampleData(Dt,Fld,ss);
//        OnMxChangeFldValue(Fld);   //当明细改变字段的值时,执行的事件
        if Dt.State in [dsInsert,dsEdit] then Dt.Post;
      end else begin
        Break;
      end;
      inc(Kdx);
      Dt.Next;
    end;
  end;

end;


End.

