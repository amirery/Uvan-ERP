unit CTD_to_Excel_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,Dialogs, Base_Frm, ExtCtrls, cxDBEdit,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit, Buttons, StdCtrls, AutoPnl, cxStyles,
  cxCustomData, cxGraphics,cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, ADODB,
  cxCurrencyEdit, cxGridExportLink, Menus, TypePublic, cxGridCustomPopupMenu,
  cxGridPopupMenu, Math, cxLookAndFeelPainters;

type
  TFrmCTDtoExcel = class(TFrmBase)
    pnlTop: TAutoPanel;
    lbl1: TLabel;
    btnSeeBtn: TSpeedButton;
    btnExportBtn: TSpeedButton;
    btnExitBtn: TSpeedButton;
    lblHint: TLabel;
    btnBtn: TSpeedButton;
    lbl2: TLabel;
    btnSet: TSpeedButton;
    btnSel: TSpeedButton;
    DDHBox: TcxButtonEdit;
    GJFABox: TcxDBTextEdit;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    View1DDH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1Color: TcxGridDBBandedColumn;
    View1MF: TcxGridDBBandedColumn;
    View1KZ: TcxGridDBBandedColumn;
    View1HXZWMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1CPBH: TcxGridDBBandedColumn;
    View1KHCPBH: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1CJGJ: TcxGridDBBandedColumn;
    View1CPZSL: TcxGridDBBandedColumn;
    View1CPSL: TcxGridDBBandedColumn;
    View1MLCKSL: TcxGridDBBandedColumn;
    View1CPGJ: TcxGridDBBandedColumn;
    View1XJCC: TcxGridDBBandedColumn;
    View1SLYL: TcxGridDBBandedColumn;
    View1TKSL: TcxGridDBBandedColumn;
    View1SHS: TcxGridDBBandedColumn;
    View1SHL: TcxGridDBBandedColumn;
    View1TKS: TcxGridDBBandedColumn;
    View1BGZT: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    LoadTimer: TTimer;
    SpeedButton1: TSpeedButton;
    pm1: TPopupMenu;
    mnuBatch: TMenuItem;
    N1: TMenuItem;
    mnuWhHzs: TMenuItem;
    View1MBYS: TcxGridDBBandedColumn;
    View1PJYS: TcxGridDBBandedColumn;
    View1DKYS: TcxGridDBBandedColumn;
    View1SMRKSL: TcxGridDBBandedColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1KS: TcxGridDBBandedColumn;
    View1QR: TcxGridDBBandedColumn;
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1InitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure View1CJGJHeaderClick(Sender: TObject);
    procedure DDHBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btnSeeBtnClick(Sender: TObject);
    procedure btnExportBtnClick(Sender: TObject);
    procedure btnBtnClick(Sender: TObject);
    procedure btnExitBtnClick(Sender: TObject);
    procedure btnSelClick(Sender: TObject);
    procedure btnSetClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CPZSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure LoadTimerTimer(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure mnuBatchClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure mnuWhHzsClick(Sender: TObject);
    procedure pm1Popup(Sender: TObject);
    procedure lblMsgDblClick(Sender: TObject);
    procedure View1CustomDrawFooterCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FDisWH:Boolean;    //中止维护
    CurCellField:string;
    ssCtrlisDown:Boolean;
    ssShiftisDown:Boolean;
    DefaDepts:string;  //默认的工序部门

    procedure ShowLblMsg(initNum:Integer=-1);   //显示等待标签
    function GetGxFlds:string;    //返回工序字段列表
    procedure DropNo99Column;   //删除tag<>99的列

    procedure ApplyGJPlan(sPlan,SelHXMCs:string);  //应用工价方案
    
    procedure RestoreForceHideColumn;    //恢复被强制隐藏的列

    procedure BatchFillData(WrtFld:string);  //批量填写数据
    function GetMultiSumValue(ColKdx:Integer;Fld:string):string;    //获取多选行的求和值
    procedure ShowHideColorFld(GsLX:string);  //显示隐藏颜色字段

    procedure ShowIDCaption;  //在标题里显示ID
  public
    { Public declarations }
    GXList:TStrings;
    PubGXFlds:string;   //公用变量，工序字段列表

    procedure OpenData;    //打开数据
    procedure CalcData;  //计算
    procedure InitGXFieldAndColumn;    //初始化工序字段和表格工序列

    procedure FreshColorColumn(sDDH:string);  //根据订单号刷新颜色列
    procedure LoadLastDDHData;   //打开最后一次打开的订单号数据
  end;

var
  FrmCTDtoExcel: TFrmCTDtoExcel;

procedure OpenCTDtoExcel(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit);   //打开单据

implementation

uses Sv_Data, Values, MyPublic, DsetOpr, CTDmx_Prt, Sel_PdtRptType, GjPlanEdt,
     Sel_Tbl, SelGxDept, Sel_DDH, SC_RK_CX,CTDmx_XPRK;

{$R *.dfm}

procedure OpenCTDtoExcel(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit);  //打开单据
begin
  FrmCTDtoExcel:=TFrmCTDtoExcel.Create(Application.MainForm);
  FrmCTDtoExcel.DDHBox.Text:=sOpenNo;
  ShowMdiForm(FrmCTDtoExcel);
end;

{ TFrmCTDtoExcel }

function CanEditGJPrice: Boolean;  //是否允许编辑工价
var
  alEdt:Boolean;
begin
  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;   //是否允许编辑工价
  Result := alEdt;
end;

function AllowVisPrice:Boolean;       //是否允许查看工价
var
  vis:Boolean;
begin
  Vis := (Pos(UpperCase('AllowSeePrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;  //是否允许查看工价
  Result := vis;
end;

function AllowEdtPrice:Boolean;       //是否允许编辑工价
var
  alEdt:Boolean;
begin
  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;   //是否允许编辑工价
  Result := alEdt;
end;

procedure TFrmCTDtoExcel.ApplyGJPlan(sPlan, SelHXMCs: string);   //应用工价方案
var
  cdsGJ:TADOQuery;
  cpGG,sGX,GjFld,HxMC:String;
  Idx,Cnt:Integer;
  vGJ:Double;
  Mark:TBookMark;
begin
  if MessageYesCancel(Format('确认要应用工价方案【%s】吗？',[sPlan]),mbYes)<>mrYes then Exit;

  Cnt :=0;
  Mark := cdsMain.GetBookmark;
  cdsGJ:=CreateAdoQ();
  try
    cdsGJ.SQL.Add('Select * from 生产传递单_工价方案 ');
    cdsGJ.SQL.Add('Where 工价方案名称='+ADDYH(sPlan) );
    cdsGJ.SQL.Add('Order By 工价方案名称,工序名称,序号 ');
    cdsGJ.Open;
    cdsMain.First;
    while not cdsMain.Eof do begin
      HxMC := ';'+ GetSS(cdsMain,'花型中文名称') + ';';
      if Pos(HxMC,SelHXMCs)>0 then Begin
        cpGG := GetSS(cdsMain,'产品规格');
        for Idx := 0 to GXList.Count - 1 do begin
          sGX := GXList.Strings[Idx];
          GjFld := sGX + '工价';
          if cdsGJ.Locate('产品规格;工序名称',VarArrayOf([cpGG,sGX]),[loCaseInsensitive])=True then begin
            vGJ := GetFF(cdsGJ,'工价');
            sv_Data.SampleData(cdsMain,GjFld,vGJ);
            inc(Cnt);
          end;
        end;
      End;
      cdsMain.Next;
    end;
    if cdsMain.BookmarkValid(Mark) and (cdsMain.RecordCount>0) then begin
      cdsMain.GotoBookmark(Mark);
    end else begin
      cdsMain.First;
    end;
  finally
    cdsGJ.Free;
  end;
  MessageInformation(Format('恭喜，本次共更新了 %d 个工价！',[Cnt]));
end;

procedure TFrmCTDtoExcel.BatchFillData(WrtFld: string);  //批量填写数据
var
  Svv:string;
  Mark:TBookmark;
  Clm:TcxGridDBBandedColumn;
  TFld:TField;
  Idx,KdxID,vID,Cnt:Integer;
begin
  Clm:= View1.GetColumnByFieldName(WrtFld);
  if Clm=nil then begin
    MessageError(Format('错误:View1未发现字段列"%s"',[WrtFld]));
    Exit;
  end;
  if Clm.Options.Editing=False then begin
    MessageWarning(Format('温馨提示:列"%s"目前是只读的,不允许批量填写数据!',[WrtFld]));
    Exit;
  end;
  TFld:=cdsMain.FindField(WrtFld);
  if TFld=nil then begin
    MessageError(Format('错误:cdsMain未发现字段列"%s"',[WrtFld]));
    Exit;
  end;
  
  if InputQuery('请输入要批量填写的值',WrtFld+':',Svv)=False then Exit;
  Mark:=cdsMain.GetBookmark;
  View1.BeginUpdate;
  try
    msgPnl.ShowPnlCenter();
    if View1.Controller.SelectedRowCount<=1 then begin    //未多选记录时,批量填写全部记录
      Cnt:=cdsMain.RecordCount+1;
      lblMsg.Caption:=IntToStr(Cnt);
      cdsMain.First;
      while not cdsMain.Eof do begin
        case TFld.DataType of
          ftFloat,ftCurrency,ftBCD:Sv_Data.SampleData(cdsMain,WrtFld,StrToFloatDef(Svv,0),4);
          ftSmallint, ftInteger:Sv_Data.SampleData(cdsMain,WrtFld,StrToIntDef(Svv,0));
          else Sv_Data.SampleData(cdsMain,WrtFld,Svv);
        end;
        if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
        Dec(Cnt);
        lblMsg.Caption:=IntToStr(Cnt);
        lblMsg.Update;
        cdsMain.Next;
      end;
    end else begin
      KdxID:=View1.GetItemIndex('ID');
      if KdxID<>-1 then begin
        Cnt:=View1.Controller.SelectedRowCount+1;
        lblMsg.Caption:=IntToStr(Cnt);
        for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
          vID:=toI(View1.Controller.SelectedRows[Idx].Values[KdxID]);
          if cdsMain.Locate('ID',vID,[])=True then begin
            case TFld.DataType of
              ftFloat,ftCurrency,ftBCD:Sv_Data.SampleData(cdsMain,WrtFld,StrToFloatDef(Svv,0),4);
              ftSmallint, ftInteger:Sv_Data.SampleData(cdsMain,WrtFld,StrToIntDef(Svv,0));
              else Sv_Data.SampleData(cdsMain,WrtFld,Svv);
            end;
            if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
          end else begin
            MessageError(Format('未发现可修改记录ID:%d.',[vID]));
          end;
          Dec(Cnt);
          lblMsg.Caption:=IntToStr(Cnt);
          lblMsg.Update;
        end;
      end;
    end;
    if cdsMain.BookmarkValid(Mark) and (cdsMain.RecordCount>0) then begin
      cdsMain.GotoBookmark(Mark);
    end else begin
      cdsMain.First;
    end;
    lblMsg.Caption:='OK';
  finally
    View1.EndUpdate;
    msgPnl.HidePnl();
  end;
end;

procedure TFrmCTDtoExcel.btnBtnClick(Sender: TObject);
begin
  inherited;
  SelPdtRptType;  //选择生产报表类型
end;

procedure TFrmCTDtoExcel.btnExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCTDtoExcel.btnExportBtnClick(Sender: TObject);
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

procedure TFrmCTDtoExcel.btnSeeBtnClick(Sender: TObject);
begin
  inherited;
  try
    msgPnl.ShowPnlCenter();
    OpenData;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoExcel.btnSelClick(Sender: TObject);
var
  initPlan,GetPlan,DDH,SelHXMCs:string;
begin
  inherited;
  if CanEditGJPrice=False then begin
    MessageConfirmation('您无权选择工价方案来修改工价！');
    Exit;
  end;
  SelHXMCs:='';
  initPlan := GetSS(cdsMain,'明细工价方案');
  DDH := Trim(DDHBox.Text);
  GetPlan := SeleGJPlan(DDH,SelHXMCs,initPlan);  //编辑工价方案
  if GetPlan<>'' then begin
    sv_Data.SampleData(cdsMain,'工价方案',GetPlan);
    RunSQL('UPDATE 生产传递单 SET 工价方案='+ADDYH(GetPlan)+' Where 订单号='+addYH(DDH) );
    DSQL.Clear;
    DSQL.Add('UPDATE 生产传递单明细 SET 明细工价方案='+ADDYH(GetPlan));
    DSQL.Add(' FROM 生产传递单明细 A,生产传递单 B ');
    DSQL.Add(' Where A.生产传递单号=B.生产传递单号 ' );
    DSQL.Add('   And B.订单号='+addYH(DDH) );
    DSQL.Add('   and PATINDEX('+AddYH('%;')+'+花型中文名称+'+addYH(';%')+','+addYH(SelHxMCs)+')>0' );
    RunSQL(DSQL);
    ApplyGJPlan(GetPlan,SelHXMCs);  //应用工价方案
  end;
end;

procedure TFrmCTDtoExcel.btnSetClick(Sender: TObject);
var
  initPlan:string;
begin
  if CanEditGJPrice=False then begin
    MessageConfirmation('您无权选择工价方案来修改工价！请联系管理员！');
    Exit;
  end;
  EditGJPlan(initPlan);  //编辑工价方案
end;

procedure TFrmCTDtoExcel.CalcData;
var
  Idx:Integer;
  sGX,PFld,QFld,BTFld:string;
  CPGJ,CPSL,GXSL:Double;
  OutCPSL:Boolean;  //报工数是否超出成品数量
begin
//  Exit;
  if cdsMain.Active=False then Exit;
    //实际用料=裁剪尺寸*裁剪数量

  OutCPSL := False;  //默认报工数没有超出成品数量
  CPSL := GetFF(cdsMain,'成品数量');
  if cdsMain.FindField('裁剪数')<>nil then begin
    sv_Data.SampleData(cdsMain,'实际用料','裁剪尺寸','裁剪数',2);
  end;
  CPGJ := 0;    //产品工价
  for Idx := 0 to GXList.Count - 1 do begin
    sGX := GXList[Idx];
    PFld:= sGX+'工价';
    QFld := sGX+'数';
    BTFld := sGX+'补贴工价';
    CPGJ := CPGJ + GetFF(cdsMain,PFld) + GetFF(cdsMain,BTFld)  ;   //累计工价
    GXSL := GetFF(cdsMain,QFld);
    if GXSL>CPSL then begin
      OutCPSL := True;  //报工数超出成品数量
    end;
  end;

  if OutCPSL=True then begin
    sv_Data.SampleData(cdsMain,'报工状态',1);  //超出
  end else begin
    sv_Data.SampleData(cdsMain,'报工状态',0);   //未超出
  end;

  sv_Data.SampleData(cdsMain,'产品工价',CPGJ,4);
  //损耗=仓库出库数-实际用料-退库数   损耗率=损耗数/实际用料
  sv_Data.SampleData(cdsMain,'损耗数',GETFF(cdsMain,'面料出库数量')-GETFF(cdsMain,'实际用料')-GETFF(cdsMain,'退库数'));
  sv_Data.SampleData(cdsMain,'损耗率','损耗数','实际用料',2,'/');

end;

procedure TFrmCTDtoExcel.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  if Pos(' (*)',Caption)=0 then Caption := Caption + ' (*)';
end;

procedure TFrmCTDtoExcel.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  ShowIDCaption;
end;

procedure TFrmCTDtoExcel.cdsMainAfterPost(DataSet: TDataSet);
var
  Idx:Integer;
  upID,sGX,QFld,PFld,BTFld:string;
begin
  inherited;
  upID := GetSS(cdsMain,'ID');
  DSQL.Clear;
  DSQL.Add('Update 生产传递单明细 Set ');
  for Idx := 0 to GXList.Count - 1 do begin
    sGX := GXList[Idx];
    QFld:= sGX+'数';
    PFld:= sGX+'工价';
    BTFld:= sGX+'补贴工价';
    DSQL.Add(QFld+'='+ FloatToStr(GetFF(cdsMain,QFld))+',');
    DSQL.Add(PFld+'='+ FloatToStr(GetFF(cdsMain,PFld))+',');
    DSQL.Add(BTFld+'='+ FloatToStr(GetFF(cdsMain,BTFld))+',');
  end;

  DSQL.Add('产品工价='+ FloatToStr(GetFF(cdsMain,'产品工价'))+',');
  DSQL.Add('裁剪尺寸='+ AddYH(GetSS(cdsMain,'裁剪尺寸'))+',');
  DSQL.Add('实际用料='+ FloatToStr(GetFF(cdsMain,'实际用料'))+',');
  DSQL.Add('退库数量='+ FloatToStr(GetFF(cdsMain,'退库数量'))+',');
  DSQL.Add('损耗数='+ FloatToStr(GetFF(cdsMain,'损耗数'))+',');
  DSQL.Add('损耗率='+ FloatToStr(GetFF(cdsMain,'损耗率'))+',');
  DSQL.Add('退库数='+ FloatToStr(GetFF(cdsMain,'退库数'))+',');
  DSQL.Add('成品折算率='+ FloatToStr(GetFF(cdsMain,'成品折算率'))+',');
  DSQL.Add('成品数量='+ FloatToStr(GetFF(cdsMain,'成品数量'))+',');
  DSQL.Add('报工状态='+ IntToStr(GetII(cdsMain,'报工状态'))+',');

  DSQL.Add('面料出库数量='+ FloatToStr(GetFF(cdsMain,'面料出库数量'))+',');
  DSQL.Add('门幅='+ ADDYH(GetSS(cdsMain,'门幅'))+' ');

  DSQL.Add('Where ID='+addYH(upID));

  RunSQL(DSQL.Text);

  Caption := StringReplace(Caption,' (*)','',[]);
end;

procedure TFrmCTDtoExcel.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  CalcData;  //计算
end;

procedure TFrmCTDtoExcel.DDHBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then begin
    try
      msgPnl.ShowPnlCenter();
      ShowLblMsg(0);  //显示等待标签并初始
      OpenData;
      Key:=0;
    finally
      msgPnl.HidePnl;
    end;
  end;
end;

procedure TFrmCTDtoExcel.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH(True);      //允许多选
  if DDH='' then Exit;
  DDHBox.Text := DDH;
  try
    msgPnl.ShowPnlCenter();
    ShowLblMsg(0);  //显示等待标签并初始
    OpenData;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoExcel.DropNo99Column;  //删除tag<>99的列
var
  Idx:Integer;
begin
  for Idx := View1.ColumnCount-1 downto 1 do begin
    if View1.Columns[Idx].Tag<>99 then begin
      View1.Columns[Idx].Free;
      Continue;
    end;
  end;
end;



procedure TFrmCTDtoExcel.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmCTDtoExcel.FormCreate(Sender: TObject);
begin
  inherited;
  GXList:=TStringList.Create;
end;

procedure TFrmCTDtoExcel.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  ssCtrlisDown := ssCtrl in Shift;
  ssShiftisDown := ssShift in Shift;
  if ssCtrlisDown and ((Key=Word('s')) or (Key=Word('S'))) then begin  //如果按下了 Ctrl+S 保存键
    if cdsMain.Active and (cdsMain.State in [dsInsert,dsEdit]) then cdsMain.Post;
  end;
end;

procedure TFrmCTDtoExcel.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  oldValue,thisValue:string;
  alEdt:Boolean;
begin
  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
        or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
        or isAdmin or isManager;   //是否允许编辑工价
        
  if (Key=VK_RETURN) and (alEdt=True) and (CurCellField<>'') then Begin    //Ctrl+Enter或Shift+Enter批量填写数据
    if ssCtrlisDown Or ssShiftisDown then begin
      View1.BeginUpdate;
      try
        msgPnl.ShowPnlCenter;
        if ssCtrlisDown then begin     //仅更新0值
          if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
          oldValue := GetSS(cdsMain,CurCellField);
          while not cdsMain.Eof do begin
            thisValue := GetSS(cdsMain,CurCellField);
            if (thisValue='') or (StrToFloatDef(thisValue,0)=0) then begin
              if (thisValue<>oldValue) and (oldValue<>'') then begin
                sv_Data.SampleData(cdsMain,CurCellField,oldValue);
                if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
              end;
            end else begin
              oldValue := thisValue;
            end;
            cdsMain.Next;
          end;
        end;

        if ssShiftisDown then  begin   //强制全部更新
          if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
          oldValue := GetSS(cdsMain,CurCellField);
          while not cdsMain.Eof do begin
            sv_Data.SampleData(cdsMain,CurCellField,oldValue);
            if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
            cdsMain.Next;
          end;
        end;
      finally
        View1.EndUpdate;
        msgPnl.HidePnl;
      end;
    end;
  End;

  if (Key=VK_UP) or (Key=VK_DOWN) then begin  //如果按下的是向上或向下箭头
    Keybd_event(VK_F2, 0, 0, 0);    //模拟按下 F2 键，立即进入编辑状态
  end;

  ssCtrlisDown := False;
  ssShiftisDown := False;
end;

procedure TFrmCTDtoExcel.FormShow(Sender: TObject);
begin
  inherited;
  Lbl2.Visible:=AllowVisPrice;  //是否允许查看工价
  GJFABox.Visible:=AllowVisPrice;  //是否允许查看工价
  btnSel.Visible:=AllowVisPrice;  //是否允许查看工价
  btnSet.Visible:=AllowVisPrice;  //是否允许查看工价
end;

procedure TFrmCTDtoExcel.FreshColorColumn(sDDH: string);  //根据订单号刷新颜色列
var
  sLx,sLxFlds,Fld:string;
  Idx:Integer;
  Clm:TcxGridDBBandedColumn;
begin
  sLx:=GetFldValue('生产传递单','格式类型','订单号='+addYH(sDDH));
  if sLx='' then Exit;
  sLxFlds:=GetFldValue('F_传递单格式类型','显示字段','序号='+addYH(sLx));
  SetStrToList(sLxFlds,DList,',');
  if DList.Count=0 then begin
    FreshComboBox(DList,'S_单据明细显示列','字段名称','单据类型=''生产传递单'' AND 是否可见=1','列序号');
  end;
  if DList.Count=0 then Exit;
  View1.BeginUpdate;
  try
    for Idx:=0 to View1.ColumnCount-1 do begin
      Clm:=View1.Columns[Idx];
      if Clm.Tag<>99 then Continue;
      Fld:=Clm.DataBinding.FieldName;
      if Pos('颜色',Fld)>0 then begin
        Clm.Visible:=False;
      end;
    end;
    for Idx:=0 to DList.Count-1 do begin
      Fld:=DList.Strings[Idx];
      if Pos('颜色',Fld)>0 then begin
        Clm:=View1.GetColumnByFieldName(Fld);
        if Assigned(Clm)=False then begin
          Clm:=View1.CreateColumnForFieldName(Fld);
          Clm.Tag:=99;
          Clm.Position.BandIndex:=0;
        end;
        Clm.Visible:=True;
      end;
    end;
  finally
    View1.EndUpdate;
  end;
end;

function TFrmCTDtoExcel.GetGxFlds: string;
var
  Idx:Integer;
  sGX,QFld,PFld,BTFld,rsFlds:string;
//const ZtexGx:array[0..6] of string=('裁剪','缝纫','检验','打孔','拷扣','验扣','包装');
//const UanGx:array[0..5] of string=('绣花','仓库','缝制','首检','尾检','包装');
begin
  if GXList.Count=0 then FreshComboBox(GXList,'F_车间工序','工序名称','ISNULL(禁用,0)<>1','编码');
  rsFlds:='';
  for Idx := 0 to GXList.Count - 1 do begin
    sGX := GXList[Idx];
    QFld:= sGX+'数';
    PFld:= sGX+'工价';
    BTFld:= sGX+'补贴工价';

    if rsFlds<>'' then rsFlds := rsFlds +',';
    if (Idx mod 3)=2 then begin
      rsFlds:=rsFlds+#13;
    end;
    rsFlds := rsFlds+QFld+',' + PFld+','+BTFld;
  end;
  Result := rsFlds;
end;

function TFrmCTDtoExcel.GetMultiSumValue(ColKdx: Integer; Fld: string): string;  //获取多选行的求和值
var
  Idx,Cnt:Integer;
  vSum:Double;
  rsSum:string;
begin
  Cnt:=View1.Controller.SelectedRowCount;
  if Fld='订单号' then begin
    rsSum:=Format('共选 %d 行',[Cnt]);
    result:=rsSum;
    Exit;
  end;
  vSum:=0;
  for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
    vSum:=vSum+VartoFloat(View1.Controller.SelectedRows[Idx].Values[ColKdx]);
  end;
  vSum:=RoundFloat(vSum,2);
  rsSum:=FloatToStr(vSum);
  Result:=rsSum;
end;

function GetColumnWidth(sCaption:string):Integer;  //计算列的宽度
var
  vWid,addWid:Integer;
  BaseStr:string;
begin
  BaseStr := '四个汉字';
  vWid:=60;
  if Length(sCaption)>Length(BaseStr) then Begin
    addWid := (Length(sCaption)-Length(BaseStr))*5;   //超出的汉字，每字占位5
    vWid := vWid + addWid;
  End;
  Result := vWid;
end;

procedure TFrmCTDtoExcel.InitGXFieldAndColumn;  //初始化工序字段和表格工序列
var
  Idx,BGKdx:Integer;
  sGX,QFld,PFld,BTFld:string;
  ClmSL:TcxGridDBBandedColumn;
  FootItem:TcxDataSummaryItem;
begin
  View1.BeginUpdate;
  try
    DropNo99Column;   //删除tag<>99的列
    FreshComboBox(GXList,'F_车间工序','工序名称','(ISNULL(禁用,0)=0) and (CHARINDEX('';''+工序名称+'';'','+ADDYH(DefaDepts)+')>0) ','编码');
    BGKdx := 0;
    for Idx := 0 to GXList.Count - 1 do begin
      sGX := GXList[Idx];
      QFld  := sGX+'数';
      PFld  := sGX+'工价';
      BTFld := sGX+'补贴工价';

      ClmSL := View1.CreateColumn;  //报工数量列
      with ClmSL do begin  
        DataBinding.FieldName := sGX+'数';
        Options.Editing := False;
        Width := GetColumnWidth(Caption);  //计算列的宽度
        Position.BandIndex := 1;
        Position.ColIndex := BGKdx;
        Visible := True;
        Styles.Content := SvData.cxStyle10;
        OnHeaderClick := View1CJGJHeaderClick;
        HeaderAlignmentHorz := taCenter;
        HeaderAlignmentVert := vaCenter;

        //创建汇总
        FootItem := View1.DataController.Summary.FooterSummaryItems.Add;
        FootItem.ItemLink := ClmSL;
        FootItem.Format := '0';
        FootItem.Kind := skSum;

        Inc(BGKdx);
      end;


      if AllowVisPrice then begin      //是否允许查看工价     //False and 
        with View1.CreateColumn do begin       //报工工价
          DataBinding.FieldName := sGX+'工价';
          Options.Editing := AllowEdtPrice;       //是否允许编辑工价
          Styles.Content := SvData.cxStyle11;
          Width := GetColumnWidth(Caption);  //计算列的宽度
          Position.BandIndex := 1;
          Position.ColIndex := BGKdx;
          Visible := True;
          OnHeaderClick := View1CJGJHeaderClick;
          HeaderAlignmentHorz := taCenter;
          HeaderAlignmentVert := vaCenter;
          Inc(BGKdx);
        end;

        with View1.CreateColumn do begin       //报工补贴工价
          DataBinding.FieldName := sGX+'补贴工价';
          Caption :=  sGX+'补贴';
          Options.Editing := AllowEdtPrice;       //是否允许编辑工价
          Styles.Content := SvData.cxStyle5;
          Width := GetColumnWidth(Caption);  //计算列的宽度
          Position.BandIndex := 1;
          Position.ColIndex := BGKdx;
          Visible := True;
          OnHeaderClick := View1CJGJHeaderClick;
          HeaderAlignmentHorz := taCenter;
          HeaderAlignmentVert := vaCenter;
          Inc(BGKdx);
        end;
      end;
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCTDtoExcel.lblMsgDblClick(Sender: TObject);
begin
  inherited;
  FDisWH:=True;
end;

procedure TFrmCTDtoExcel.LoadLastDDHData;   //打开最后一次打开的订单号数据
var
  DDH:string;
begin
  if DDHBox.Text>'' then DDH:=DDHBox.Text
  else DDH := GetINI('传递单输出','最后订单号','');
  if DDH='' then Exit;
  DDHBox.Text := DDH;
  OpenData;  //打开数据
end;

procedure TFrmCTDtoExcel.LoadTimerTimer(Sender: TObject);
begin
  inherited;
  LoadTimer.Enabled := False;   //打开最后一次打开的订单号数据
  LoadLastDDHData;   //打开最后一次打开的订单号数据
end;

procedure TFrmCTDtoExcel.mnuBatchClick(Sender: TObject);
begin
  inherited;
  if CurCellField='' then begin
    MessageError('CurCellField为空,不可编辑!');
    Exit;
  end;
  BatchFillData(CurCellField);  //批量填写数据
end;

procedure TFrmCTDtoExcel.mnuWhHzsClick(Sender: TObject);
begin
  if IsAdmin=False then begin
    MessageError('您不是系统管理员,无法进行当前操作!');
    Exit;
  end;
  if MessageYesCancel('确认要根据实际报工产量维护报工统计数据吗?',mbYes)<>mrYes then Exit;
  FDisWH:=False;

  msgPnl.ShowPnlCenter('正在重新计算传递单报工合计数,请稍候....');
  try
    ReCalcCTDBGTotal('');  //重新计算传递单报工合计数
    msgPnl.ShowPnlCenter('OK,已完成,重新计算传递单报工合计数.',1500);
  finally
    msgPnl.HidePnl(200);
  end;
end;

procedure TFrmCTDtoExcel.OpenData;  //打开数据
var
  DDH,GXFlds,TranSQL,GsLX:string;
  Idx:Integer;
begin
  DDH := Trim(DDHBox.Text);
  if DDH='' then begin
    MessageError('请先录入订单号!');
    Abort;
    Exit;
  end;
  DDH:=StringReplace(DDH,';',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'"',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'''',',',[rfReplaceAll]);

  SetStrToList(DDH,GList,',');
  if GList.Count=0 then Exit;

  FreshColorColumn(GList[0]);  //根据订单号刷新颜色列

  if cdsMain.Active and (cdsMain.State in [dsInsert,dsEdit]) then cdsMain.Post;
  
  SetINI('传递单输出','最后订单号',DDH,'');

  if FldValueExist('生产传递单','订单号',DDH)=True then Begin
    TranSQL := 'HDR.订单号='+AddYH(DDH);
  End else begin
    TranSQL:='';
    for Idx:=0 to GList.Count-1 do begin
      DDH:=GList[Idx];
      DDH:=StringReplace(DDH,'?','',[rfReplaceAll]);
      if FldValueExist('生产传递单','订单号',DDH)=True then Begin
        if TranSQL>'' then TranSQL:=TranSQL+' OR ';
        TranSQL:=TranSQL+'HDR.订单号='+AddYH(DDH);
      End else begin
        if TranSQL>'' then TranSQL:=TranSQL+' OR ';
        TranSQL:=TranSQL+'HDR.订单号 like '+AddYH('%'+DDH+'%');
      end;
    end;
    if TranSQL>'' then TranSQL:=Format('(%s)',[TranSQL]);
  end;
  GsLX:=GetFldValue('生产传递单','格式类型',StringReplace(TranSQL,'HDR.','',[rfReplaceAll, rfIgnoreCase]));
  ShowHideColorFld(GsLX);  //显示隐藏颜色字段

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  if PubGXFlds='' then
    PubGXFlds := GetGxFlds;    //返回工序字段列表

  GXFlds := PubGXFlds;
  if GXFlds<>'' then GXFlds:= GXFlds+',';

  with cdsMain.SQL do begin
    Add('SELECT MX.UUID,MX.生产传递单号,MX.序号,HDR.订单号,MX.产品编号,MX.产品名称,CP.中文名称,MX.花型中文名称,MX.产品规格,');
    Add('MX.颜色,MX.面布颜色,MX.拼接颜色,MX.大扣颜色,MX.流转码,MX.扫码入库数量,CP.产品款式,CP.花型确认,');
    Add('MX.门幅,MX.克重,MX.客户产品编号,MX.数量,MX.成品折算率,MX.成品数量,');
    Add(GXFlds);
    Add('MX.面料出库数量,MX.产品工价,HDR.工价方案,MX.明细工价方案,');
    Add('MX.裁剪尺寸,MX.实际用料,MX.退库数量,MX.损耗数,MX.损耗率,MX.退库数,MX.报工状态,MX.ID,MX.UUID');
    Add('FROM 生产传递单明细 MX ');
    Add('LEFT JOIN 生产传递单 HDR ON HDR.生产传递单号=MX.生产传递单号');
    Add('LEFT JOIN 产品表 CP ON CP.产品编号=MX.产品编号 ');
    Add('LEFT JOIN F_产品款式 KS ON KS.产品款式=CP.产品款式 ');
    Add('WHERE '+ TranSQL );
    Add('ORDER BY MX.生产传递单号,MX.序号,MX.ID ');
  end;
  try
    msgPnl.ShowPnlCenter;
    try
      cdsMain.Open;
    except
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError();
    end;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoExcel.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  DefaDepts  := SelGXDepts;   //选择

  View1.BeginUpdate;
  try
    msgPnl.ShowPnlCenter();
    ShowLblMsg(0);  //显示等待标签并初始

    InitGXFieldAndColumn;     //初始化工序字段和表格工序列
    View1.CreateDefaultFooter();
    RestoreForceHideColumn;    //恢复被强制隐藏的列

    LoadTimer.Enabled := True;   //启动计时器，打开最后一次打开的订单号数据
    
  finally
    msgPnl.HidePnl;
    View1.EndUpdate;
  end;
end;

procedure TFrmCTDtoExcel.pm1Popup(Sender: TObject);
begin
  inherited;
  mnuWhHzs.Enabled:=IsAdmin;
end;

procedure TFrmCTDtoExcel.RestoreForceHideColumn;  //恢复被强制隐藏的列
var
  sFld,HideFlds:string;
  Idx:Integer;
begin
  hideFlds:=GetINI('配置','CtdToHideCol','');
  if HideFlds='' then Exit;
  if HideFlds=';' then Exit;

  for Idx := 0 to View1.ColumnCount-1 do begin
    if  View1.Columns[Idx].Visible=True then Begin
      sFld := View1.Columns[Idx].DataBinding.FieldName;
      if Pos(';'+sFld+';',HideFlds)>0 then begin
        View1.Columns[Idx].Visible := False;
      end;
    End;
  end;
end;

procedure TFrmCTDtoExcel.ShowHideColorFld(GsLX: string);    //显示隐藏颜色字段
Const
  YsFlds: Array[0..3] Of String = ('颜色', '面布颜色', '拼接颜色', '大扣颜色');
var
  ShowFlds,ysFld:string;
  Idx:Integer;
  clVis:Boolean;
  Colm:TcxGridDBBandedColumn;
begin
  ShowFlds:=GetFldValue('F_传递单格式类型','显示字段','序号='+addYH(GsLX));
  if ShowFlds='' then ShowFlds:='颜色';
  ShowFlds:=','+ShowFlds+',';
  for Idx:=Low(ysFlds) to High(YsFlds) do begin
    ysFld:=YsFlds[Idx];
    clVis:=MyPos(ysFld,ShowFlds,',')>0;
    Colm:=View1.GetColumnByFieldName(ysFld);
    if Assigned(Colm) then Colm.Visible:=clVis;
  end;
end;

procedure TFrmCTDtoExcel.ShowIDCaption;
var
  vID:Integer;
begin
  if cdsMain.Active=False then Exit;
  vID:=GetII(cdsMain,'ID');
  if vID=0 then Exit;  //异常
  Caption:=Format('传递单输出   ID:(%d)',[vID]);
end;

procedure TFrmCTDtoExcel.ShowLblMsg(initNum: Integer);
var
  vSec:Integer;
begin
  if initNum=0 then begin
    lblMsg.Tag := GetTickCount;
  end;
  vSec := Trunc((Integer(GetTickCount) - lblMsg.Tag)/100);
  lblMsg.Caption := IntToStr(vSec);
  lblMsg.Update;
end;

procedure TFrmCTDtoExcel.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  MessageInformation('请在表格中选择要编辑的产量单元格，然后双击鼠标左键。');
end;

procedure TFrmCTDtoExcel.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  edtFld,sDDH,sLZM:string;
begin
  if cdsMain.Active=False then Exit;
  inherited;
  if Assigned(ACellViewInfo)=False then Exit;
  edtFld := ACellViewInfo.Item.DataBinding.FilterFieldName ;
  if edtFld='' then raise Exception.Create('被编辑的字段为空');
  if (Pos('数',edtFld)>0) and (Rightstr(edtFld,2)='数') and (SameText('数量',edtFld)=False) then begin
    EdtCTDPrtMx(cdsMain,edtFld);
  end else
  if SameText('扫码入库数量',edtFld)=True then begin
    sDDH:=GetSS(cdsMain,'订单号');
    sLZM:=GetSS(cdsMain,'流转码');
    OpenSCRKCX(sDDH,sLZM,'',CurSrvArea='柬埔寨');  //打开生产扫码入库查询
  end;
end;

procedure TFrmCTDtoExcel.View1CJGJHeaderClick(Sender: TObject);
var
  thisFld,oldValue,thisValue:string;
  alEdt:Boolean;
begin
  inherited;
  thisFld := (Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
  if Pos('工价',thisFld)=0 then Exit;

  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
        or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
        or isAdmin or isManager;   //是否允许编辑工价
  if alEdt=False then Exit;
  
  if MessageYesCancel('确实要批量修改工价吗？')<>mrYes then Exit;

  View1.BeginUpdate;
  try
    msgPnl.ShowPnlCenter;
    ShowLblMsg(0);  //显示等待标签并初始
    cdsMain.First;
    oldValue := GetSS(cdsMain,CurCellField);
    while not cdsMain.Eof do begin
      ShowLblMsg();  //显示等待标签
      thisValue := GetSS(cdsMain,CurCellField);
      if (thisValue='') or (StrToFloatDef(thisValue,0)=0) then begin
        if (thisValue<>oldValue) and (oldValue<>'') then begin
          sv_Data.SampleData(cdsMain,CurCellField,oldValue);
          if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
        end;
      end else begin
        oldValue := thisValue;
      end;
      cdsMain.Next;
    end;
    cdsMain.First;
  finally
    View1.EndUpdate;
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoExcel.View1CPZSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  zsl,sl,cpsl:Double;
begin
  inherited;
  zsl := VariantAsNumber(DisplayValue);
  if zsl=0 then zsl := 1;    //默认折算率 100%

  sv_Data.SampleData(cdsMain,'成品折算率',zsl);
  sl := GetFF(cdsMain,'数量');
  cpsl := Round(sl * zsl);     //成品数量
  sv_Data.SampleData(cdsMain,'成品数量',cpsl);
end;

function GetRecordValue(View:TcxGridDBBandedTableView;sRec:TcxCustomGridRecord;sFld:string):Variant;
var
  Kdx:Integer;
begin
  Kdx:=View.GetItemIndex(sFld);
  if Kdx<>-1 then begin
    Result:=sRec.Values[Kdx];
  end else begin
    Result:=Null;
  end;
end;

procedure TFrmCTDtoExcel.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  CellFld:string;
  CellSL,cpSL:Double;
  slIdx:Integer;
begin
  if cdsMain.Active=False then Exit;
  if cdsMain.RecordCount=0 then Exit;
//  if View1.Controller.SelectedRowCount=0 then Exit;

  CellFld := AViewInfo.Item.DataBinding.FilterFieldName;
  if SameText('数',Copy(CellFld,length(cellFld)-1,2))=False then Exit;

//  cpSL := GetFF(cdsMain,'成品数量');
//  if cpSL=0 then cpSL :=  ROUND(GetFF(cdsMain,'数量')* GetFF(cdsMain,'成品折算率')) ;
//  if cpSL=0 then cpSL := GetFF(cdsMain,'数量');
  slIdx:=View1.GetItemIndex('数量');
  if slIdx<>-1 then begin
    cpSL:= VariantAsNumber(AViewInfo.GridRecord.Values[slIdx]);
    CellSL := VariantAsNumber(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if (Ceil(CellSL)>Ceil(cpSL)) and (cpSL>0) then begin
      if AViewInfo.Selected=False then begin
        ACanvas.Brush.Color := clRed;
        ACanvas.Font.Color := clWhite;
      end else begin
        ACanvas.Font.Color := clRed;
      end;
    end;
  end;

end;

procedure TFrmCTDtoExcel.View1CustomDrawFooterCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
var
  Fld:string;
  Kdx:Integer;
begin
  inherited;
  if View1.Controller.SelectedRowCount>1 then begin
    if Assigned(AViewInfo.Column) then begin
      Kdx:=TcxGridDBBandedColumn(AViewInfo.Column).Index;
      Fld:=TcxGridDBBandedColumn(AViewInfo.Column).DataBinding.FieldName;
      AViewInfo.Text:=GetMultiSumValue(Kdx,Fld);    //获取多选行的求和值
    end;
  end;
end;

procedure TFrmCTDtoExcel.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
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

procedure TFrmCTDtoExcel.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  if cdsMain.RecordCount=0 then Exit;
  CurCellField:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmCTDtoExcel.View1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  ShowIDCaption;  //在标题里显示ID
end;

procedure TFrmCTDtoExcel.View1InitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
begin
  inherited;
  CurCellField := AItem.DataBinding.FilterFieldName;
end;

end.
