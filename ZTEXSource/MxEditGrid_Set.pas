unit MxEditGrid_Set;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxSpinEdit, cxDropDownEdit,
  Menus, ADODB, StdCtrls, Buttons, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, cxPC, AutoPnl, cxCheckBox;

type
  TSetType = (stRKD, stCKD, stCGJGHT, stBill, stSCCTD, stCOMM, stCBCS);  //设置的类型

const
  BillMxType: Array[0..4] Of String = ('议付数据','报关数据','其他数据','议付装箱','报关装箱');
  BillMxTable: Array[0..4] Of String = ('明细数据一','明细数据二','明细数据三','明细数据四','明细数据五');


type
  TFrmMxEditGridSet = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    cxTab1: TcxTabControl;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1CPDL: TcxGridDBColumn;
    View1Fld: TcxGridDBColumn;
    View1ListCap: TcxGridDBColumn;
    View1DefWid: TcxGridDBColumn;
    View1Visble: TcxGridDBColumn;
    Level1: TcxGridLevel;
    pnlTool: TAutoPanel;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    AutoPanel3: TAutoPanel;
    FreshBtn: TSpeedButton;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    PopupMenu1: TPopupMenu;
    mnuCleanNo: TMenuItem;
    mnuFreshOrd: TMenuItem;
    SpeedButton1: TSpeedButton;
    procedure OpenTimerTimer(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FreshBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mnuCleanNoClick(Sender: TObject);
    procedure mnuFreshOrdClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure View1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure View1DragDrop(Sender, Source: TObject; X, Y: Integer);
  private
    { Private declarations }
    tabKeys:TStrings;
    BllType:string;
    procedure InitCateTab;  //刷新分类列表
    procedure OpenData(sCate:string='');  //打开数据
    procedure FreshTblDtlField;  //刷新表的字段
    procedure DeleteTblDtlField(sLiense:Boolean=False);  //删除表的字段
    function GetCurGrpLx(sCate:string):string;
  public
    { Public declarations }
    SetType: TSetType ;
    DefGrpLx:string;
    ViewDef: TcxGridDBTableView;
  end;

var
  FrmMxEditGridSet: TFrmMxEditGridSet;

procedure SetBillMxGrid(sType:TSetType;aDefGrpLx:string;aViewDef: TcxGridDBTableView);  //设置产品大类字段显示
procedure LoadMxGridView(sType:TSetType;sGrpLx:String;aViewDef: TcxGridDBTableView;ForceShowFld:string='');  //根据分组类型刷新表格
procedure SaveMxGridView(sType:TSetType;sGrpLx:String;aViewDef: TcxGridDBTableView);  //保存分组类型刷新表格
procedure ClearMxGridView(sType:TSetType;sGrpLx:String;aViewDef: TcxGridDBTableView);  //清除表格

function  GetTypeBillType(SType: TSetType):string;  //根据操作类型返回对应的操作单据名称
function  GetTypeBaseTblName(SType: TSetType;GrpLx:String):string;  //根据操作类型返回对应的表名
function  GetTypeTabSQL(SType: TSetType;GrpLx:String):string;  //根据操作类型返回对应的SQL语句
function GetMXListFields(SType: TSetType;GrpLx:String;FldHdr:String='';InCludeNotVisible:Boolean=False):string; //返回单据类型对应的字段

implementation

uses Sv_Data, MyPublic, DsetOpr, Grid_Style, Values;

{$R *.dfm}

procedure SetBillMxGrid(sType:TSetType;aDefGrpLx:string;aViewDef: TcxGridDBTableView);  //设置产品大类字段显示
begin
  with TFrmMxEditGridSet.Create(Application) do begin
    SetType := sType;
    DefGrpLx := aDefGrpLx;
    ViewDef:= aViewDef;
    ShowModal;
    Free;
    LoadMxGridView(sType,aDefGrpLx,aViewDef);
  end;
end;

function GetTypeBillType(SType: TSetType):string;  //根据操作类型返回对应的操作单据名称
begin
  case SType of
    stRKD: Result := '入库单';
    stCKD: Result := '出库单';
    stCGJGHT: Result := '采购加工合同';
    stBill: Result := '单证数据';
    stSCCTD: Result := '生产传递单';
    stCOMM: Result := '产品选择';
    stCBCS: Result := '订单成本';
    else begin
      raise Exception.Create('未知的操作类型,无法确知明细对应的表名');
    end;
  end;
end;

function GetBillTypeFirstGrpLx(BllType:string):string;  //招架单据类型的第一个默认类型
var
  Qry:TADOQuery;
  sGrpLx:string;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('Select top 1 分组类型 From S_单据明细显示列 ');
    Qry.SQL.Add('    Where 单据类型='+ addYH(BllType));
    Qry.SQL.Add('    Order By ID ASC ');
    Qry.Open;
    Result := GetSS(Qry,'分组类型');
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function  GetTypeBaseTblName(SType: TSetType;GrpLx:String):string;  //根据操作类型返回对应的表名
begin
  case SType of
    stRKD: Result := '入库单明细';
    stCKD: Result := '出库单明细';
    stCGJGHT: Result := '采购加工合同明细';
    stSCCTD: Result := '生产传递单明细';
    stCOMM: Result := GrpLx;
    stCBCS: Result := GrpLx;
    stBill:begin
      if ArrayInDex(GrpLx,BillMxType)=-1 then begin
        raise Exception.Create('单证数据的类型不在设计范围内');
      end;
      Result := BillMxTable[ArrayInDex(GrpLx,BillMxType)];
    end
    else begin
      raise Exception.Create('未知的操作类型,无法确知明细对应的表名');
    end;
  end;
end;

function  GetTypeTabSQL(SType: TSetType;GrpLx:String):string;  //根据操作类型返回对应的SQL语句
var
  Idx:Integer;
  SQL:TStrings;
begin
  case SType of
    stRKD: Result := 'Select Distinct 一级 as 标题,一级 as 编码 From 产品类别 ';
    stCKD: Result := 'Select Distinct 一级 as 标题,一级 as 编码 From 产品类别 '+
                     'UNION Select ''成品外销'' as 标题,''成品外销'' as 编码 '+
                     'UNION Select ''成品内销'' as 标题,''成品内销'' as 编码 ';
    stCGJGHT: Result := 'Select Distinct 合同类型 as 标题,编号 as 编码 From F_采购加工合同类型 order by 编号';
    stSCCTD: Result := 'Select Distinct 格式类型 as 标题,序号 as 编码 From F_传递单格式类型 Where ISNULL(禁用,0)=0 order by 序号';
    stCOMM: Result := 'Select '+ AddYH(GrpLx) +' as 标题,'+ AddYH(GrpLx) +' as 编码 ';
    stCBCS: Result := 'Select '+ AddYH(GrpLx) +' as 标题,'+ AddYH(GrpLx) +' as 编码 ';
    stBill: begin
              SQL := TStringList.Create;
              for Idx := Low(BillMxType) to High(BillMxType) do begin
                if SQL.Count>0 then SQL.Add(' union ');
                SQL.Add('Select ' + AddYH(BillMxType[Idx]) + ' as 标题 ,' + IntToStr(Idx)+' as 编码 ' );
              end;
              SQL.Add(' Order By 编码 ');
              Result := SQL.Text;
              FreeAndNil(SQL);
            end
    else begin
      raise Exception.Create('未知的操作类型,无法确知对应的SQL语句');
    end;
  end;
end;

procedure LoadMxGridView(sType:TSetType;sGrpLx:String;aViewDef: TcxGridDBTableView;ForceShowFld:string='');  //根据分组类型刷新表格
var
  Qry:TADOQuery;
  Idx,ColIdx,Wid:Integer;
  sFld,sCap,BllType,defaGrpLx:string;
  Vis:Boolean;
  Column:TcxGridDBColumn;
  Dt:TDataSet;
begin
  if sGrpLx='' then Exit;

  Dt := aViewDef.DataController.DataSet;
  if Assigned(Dt) and Dt.Active then begin
    for Idx := 0 to aViewDef.ColumnCount - 1 do begin
      sFld := aViewDef.Columns[Idx].DataBinding.FieldName;
      if Dt.FindField(sFld)=nil then begin
        aViewDef.Columns[Idx].Visible := False;
      end;
    end;
  end;

  BllType := GetTypeBillType(sType); //根据操作类型返回对应的操作单据名称
  defaGrpLx := GetBillTypeFirstGrpLx(BllType);  //招架单据类型的第一个默认类型
  if FldValueExist('S_单据明细显示列','分组类型',sGrpLx,'单据类型='+addYH(BllType))=False then begin
    if defaGrpLx<>'' then sGrpLx := defaGrpLx;
  end;

  Qry := TADOQuery.Create(nil);
  aViewDef.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From S_单据明细显示列 ');
    Qry.SQL.Add('Where 单据类型='+addYH(BllType));
    Qry.SQL.Add('  and 分组类型='+addYH(sGrpLx));
    Qry.SQL.Add('Order By 列序号 ');
    Qry.Open;
    if ForceShowFld>'' then begin    //强制加入强制显示字段
      SetStrToList(ForceShowFld,DSQL,',');
      for Idx := 0 to DSQL.Count - 1 do Begin
        sFld := DSQL[Idx];
        if (sFld<>'') and (Dt.FindField(sFld)<>nil) then begin
          if Qry.Locate('字段名称',sFld,[])=False then Begin
            Qry.Append;
            DsetOpr.SampleData(Qry,'单据类型',BllType);
            DsetOpr.SampleData(Qry,'分组类型',sGrpLx);
            DsetOpr.SampleData(Qry,'字段名称',sFld);
            DsetOpr.SampleData(Qry,'显示标题',sFld);
            DsetOpr.SampleData(Qry,'列序号',Idx+2);
            DsetOpr.SampleData(Qry,'显示宽度',80);
            DsetOpr.SampleData(Qry,'是否可见',True);
            if Qry.State in [dsInsert,dsEdit] then Qry.Post;
          End;
        end;
      End;
    end;

    if Qry.RecordCount>0 then begin
      for Idx := 0 to aViewDef.ColumnCount - 1 do begin
        aViewDef.Columns[Idx].Visible := False;
      end;
      Qry.First;
      while not Qry.Eof do begin
        ColIdx := Qry.FieldByName('列序号').AsInteger;
        sFld   := Trim(Qry.FieldByName('字段名称').AsString);
        sCap   := Trim(Qry.FieldByName('显示标题').AsString);
        Wid    := Qry.FieldByName('显示宽度').AsInteger;
        Vis    := Qry.FieldByName('是否可见').AsBoolean;
        if Wid<5 then Wid:=80;

        if SameText('生产传递单',BllType)=True then begin
          if (Rightstr(sFld,2)='数') Or (Rightstr(sFld,4)='工价') then begin
            if MyPos(sFld,ForceShowFld,',')=0 then begin
              Qry.Next;
              Continue;
            end;
          end;
        end;
//        if sFld='产品条码' then begin
//          Vis := True;
//        end;
        if MyPos(sFld,ForceShowFld,',')>0 then begin
          Vis := True;
          ColIdx:=2;
        end;

        if Assigned(Dt) and Dt.Active then begin
          if Dt.FindField(sFld)=nil then begin
            Qry.Next;
            Continue;
          end;
        end;

        Column := aViewDef.GetColumnByFieldName(sFld);
        if Assigned(Column)=False then begin
          Column := aViewDef.CreateColumn;
          Column.DataBinding.FieldName := sFld;
          Column.HeaderAlignmentHorz := taCenter;
          Column.HeaderAlignmentVert := vaCenter;
        end;
        Column.Caption := sCap;
        Column.Width := Wid;
        Column.Visible := Vis;
        Column.Index := ColIdx;
        Qry.Next;
      end;
    end;
    Qry.Close;
  finally
    aViewDef.EndUpdate;
    Qry.Free;
  end;
end;

procedure ClearMxGridView(sType:TSetType;sGrpLx:String;aViewDef: TcxGridDBTableView);  //清除表格
var
  Qry:TADOQuery;
  BllType:string;
begin
  BllType := GetTypeBillType(sType); //根据操作类型返回对应的操作单据名称
  if MessageYesCancel(Format('确认要清除单据【%s】的表格格式吗？',[BllType]))<>mrYes then Exit;
  
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Delete From S_单据明细显示列 ');
    Qry.SQL.Add('Where 单据类型='+addYH(BllType));
    try
      Qry.ExecSQL;
      MessageInformation('清除表格格式完成！');
    except
      MessageError(GetADOCError);
    end;
  finally
    Qry.Free;
  end;

end;

procedure SaveMxGridView(sType:TSetType;sGrpLx:String;aViewDef: TcxGridDBTableView);  //保存分组类型刷新表格
var
  Qry:TADOQuery;
  Idx,ColIdx,Wid:Integer;
  sFld,sCap, BllType:string;
  Vis:Boolean;
begin
  if sGrpLx='' then Exit;
  BllType := GetTypeBillType(sType); //根据操作类型返回对应的操作单据名称
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From S_单据明细显示列 ');
    Qry.SQL.Add('Where 单据类型='+addYH(BllType));
    Qry.SQL.Add('  and 分组类型='+addYH(sGrpLx));
    Qry.SQL.Add('Order By 列序号 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      DsetOpr.SampleData(Qry,'临时标记','1');
      Qry.Next;
    end;
    Qry.First;
    for Idx := 0 to aViewDef.ColumnCount - 1 do begin
      ColIdx := aViewDef.Columns[Idx].Index;
      sFld := aViewDef.Columns[Idx].DataBinding.FieldName;
      sCap := aViewDef.Columns[Idx].Caption;
      Wid  := aViewDef.Columns[Idx].Width;
      Vis  := aViewDef.Columns[Idx].Visible;
      if Qry.Locate('分组类型;字段名称',VarArrayOf([sGrpLx,sFld]),[])=False then begin
        Qry.Append;
        DsetOpr.SampleData(Qry,'单据类型',BllType);
        DsetOpr.SampleData(Qry,'分组类型',sGrpLx);
        DsetOpr.SampleData(Qry,'字段名称',sFld);
      end;
      DsetOpr.SampleData(Qry,'临时标记','');
      DsetOpr.SampleData(Qry,'列序号',ColIdx);
      DsetOpr.SampleData(Qry,'显示宽度',Wid);
      DsetOpr.SampleData(Qry,'显示标题',sCap);
      DsetOpr.SampleData(Qry,'是否可见',Vis);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    Qry.First;
    while not Qry.Eof do begin
      if GetSS(Qry,'临时标记')='1' then begin
        Qry.Delete;
        Continue;
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

{ TFrmRkdEdtSet }

procedure TFrmMxEditGridSet.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  SaveBtn.Enabled := True;
end;

procedure TFrmMxEditGridSet.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  SaveBtn.Enabled := False;
end;

procedure TFrmMxEditGridSet.cxTab1Change(Sender: TObject);
begin
  inherited;
  OpenData();
end;

procedure TFrmMxEditGridSet.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmMxEditGridSet.FormCreate(Sender: TObject);
begin
  inherited;
  tabKeys := TStringList.Create;
end;

procedure TFrmMxEditGridSet.FormDestroy(Sender: TObject);
begin
  SaveBtn.Click;
  if Assigned(tabKeys) then FreeAndNil(tabKeys);
  inherited;
end;

procedure TFrmMxEditGridSet.FormResize(Sender: TObject);
begin
  inherited;
  pnlTool.Left := Self.Width - pnlTool.Width - 10 ;
end;

procedure TFrmMxEditGridSet.FormShow(Sender: TObject);
begin
  inherited;
  pnlTool.Left := Self.Width - pnlTool.Width - 10 ;
end;

procedure TFrmMxEditGridSet.FreshBtnClick(Sender: TObject);
begin
  inherited;
  FreshTblDtlField; //刷新表的字段
end;

procedure TFrmMxEditGridSet.DeleteTblDtlField(sLiense:Boolean=False); //删除表的字段
var
  sCate:string;
  Qry:TADOQuery;
begin
  sCate := GetCurGrpLx(sCate);

  if sLiense=False then begin
    if MessageYesCancel(Format('确认要清除 "%s" 的格式吗?',[sCate]))<>MrYes then Exit;
  end;

  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('DELETE FROM S_单据明细显示列 ');
    Qry.SQL.Add('Where 单据类型=' + AddYH(BllType));
    Qry.SQL.Add('  and 分组类型=' + AddYH(sCate));
    Qry.ExecSQL;

    cdsMain.Close;
    cdsMain.Open;
  finally
    Qry.Free;
  end;
end;

procedure TFrmMxEditGridSet.FreshTblDtlField; //刷新表的字段
var
  Qry:TADOQuery;
  Idx,ColIdx,MaxIdx:Integer;
  sFld,sGrpLx,sTbl,sXH:string;
  IdxLst:TStrings;
begin
  if cxTab1.TabIndex=-1 then Exit;
  sGrpLx := GetCurGrpLx('');
  if cdsMain.Active=False then Exit;
  Qry:=TADOQuery.Create(Self);
  IdxLst := TStringList.Create;
  try
    Qry.Connection := SvData.ADOC;
    sTbl := GetTypeBaseTblName(SetType, DefGrpLx);  //根据操作类型返回对应的表名
    Qry.SQL.Text := 'Select Top 0 * From '+ sTbl;
    Qry.Open;
    MaxIdx := 0;
    if Assigned(ViewDef) then begin
      for Idx :=0 to ViewDef.ColumnCount - 1 do begin
        sFld := ViewDef.Columns[Idx].DataBinding.FieldName;
        if Qry.FindField(sFld)=nil then begin
          if cdsMain.Locate('单据类型;分组类型;字段名称',VarArrayOf([BllType,sGrpLx,sFld]),[])=True then begin
            cdsMain.Delete;
            Continue;
          end;
        end;
        ColIdx := ViewDef.Columns[Idx].Index;
        IdxLst.Add(IntToStr(ColIdx));
        if MaxIdx<=ColIdx then MaxIdx := ColIdx;
        if cdsMain.Locate('单据类型;分组类型;字段名称',VarArrayOf([BllType,sGrpLx,sFld]),[])=False then begin
          cdsMain.Append;
          DsetOpr.SampleData(cdsMain,'单据类型',BllType);
          DsetOpr.SampleData(cdsMain,'列序号',ViewDef.Columns[Idx].Index);
          DsetOpr.SampleData(cdsMain,'分组类型',sGrpLx);
          DsetOpr.SampleData(cdsMain,'字段名称',sFld);
          DsetOpr.SampleData(cdsMain,'显示标题',sFld);
          DsetOpr.SampleData(cdsMain,'显示宽度',ViewDef.Columns[Idx].Width);
          DsetOpr.SampleData(cdsMain,'是否可见',ViewDef.Columns[Idx].Visible);
          if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
        end;
      end;
    end;
    For Idx:=0 to Qry.FieldCount -1 do begin
      sFld := Qry.Fields[Idx].FieldName;
      if SameText(sFld,'ID') then Continue;
      if cdsMain.Locate('单据类型;分组类型;字段名称',VarArrayOf([BllType,sGrpLx,sFld]),[])=False then begin
        cdsMain.Append;
        inc(MaxIdx);
        DsetOpr.SampleData(cdsMain,'单据类型',BllType);
        DsetOpr.SampleData(cdsMain,'列序号',MaxIdx);
        DsetOpr.SampleData(cdsMain,'分组类型',sGrpLx);
        DsetOpr.SampleData(cdsMain,'字段名称',sFld);
        DsetOpr.SampleData(cdsMain,'显示标题',sFld);
        DsetOpr.SampleData(cdsMain,'显示宽度',80);
        DsetOpr.SampleData(cdsMain,'是否可见',(Assigned(ViewDef)=False));
        if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      end;
    end;
    Qry.Close;
  finally
    IdxLst.Free;
    Qry.Free;
  end;
end;

function TFrmMxEditGridSet.GetCurGrpLx(sCate: string): string;
var
  sXH:string;
  Kdx:Integer;
begin
  if sCate='' then begin
    Kdx := cxTab1.TabIndex;
    sCate := tabKeys.Strings[Kdx];
  end;
  if SetType=stSCCTD then begin
    if FldValueExist('F_传递单格式类型','序号',sCate)=False then begin
      sXH := GetFldValue('F_传递单格式类型','序号','格式类型='+addYH(sCate));
      if sXH='' then sXH := '01';
      sCate := sXH;
    end;
  end;
  Result := sCate;
end;

procedure TFrmMxEditGridSet.InitCateTab;
var
  Qry:TADOQuery;
  sSQL, sTab:string;
  Kdx:Integer;
begin
  sSQL := GetTypeTabSQL(SetType, DefGrpLx);  //根据操作类型返回对应的SQL语句
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := sSQL;
    Qry.Open;
    Qry.First;
    cxTab1.Tabs.Clear;
    tabKeys.Clear;
    while not Qry.Eof do begin
      sTab := Trim(Qry.Fields[0].AsString);
      cxTab1.Tabs.Add(sTab);
      tabKeys.Add(Qry.Fields[1].AsString);
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

  Kdx := tabKeys.IndexOf(DefGrpLx);
  if Kdx = -1 then Kdx := 0 ;
  cxTab1.TabIndex := Kdx ;
end;

procedure TFrmMxEditGridSet.mnuCleanNoClick(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  if MessageYesCancel('确认要清除可见为否的字段吗?')<>mrYes then Exit;
  cdsMain.First;
  Idx:=0;
  while not cdsMain.Eof do begin
    if GetBB(cdsMain,'是否可见')=False then begin
      cdsMain.Delete;
      Continue;
    end;
    inc(Idx);
    DsetOpr.SampleData(cdsMain,'列序号',LeftWith0(Idx,2));
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsMain.Next;
  end;
  cdsMain.First;
end;

procedure TFrmMxEditGridSet.mnuFreshOrdClick(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  if MessageYesCancel('确认要重新生成序号吗?')<>mrYes then Exit;
  cdsMain.First;
  Idx:=0;
  while not cdsMain.Eof do begin
    inc(Idx);
    DsetOpr.SampleData(cdsMain,'列序号',LeftWith0(Idx,2));
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    cdsMain.Next;
  end;
  cdsMain.First;
end;

procedure TFrmMxEditGridSet.OpenData(sCate: string);
var
  sXH:string;
begin
  sCate := GetCurGrpLx(sCate);

  if cdsMain.Active and (cdsMain.State in [dsInsert,dsEdit]) then cdsMain.Post;
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From S_单据明细显示列 ');
  cdsMain.SQL.Add('Where 单据类型=' + AddYH(BllType));
  cdsMain.SQL.Add('  and 分组类型=' + AddYH(sCate));
  cdsMain.SQL.Add('Order By 列序号 ');
  cdsMain.Open;
  if cdsMain.RecordCount=0 then begin
    FreshTblDtlField; //刷新表的字段
  end;
end;

procedure TFrmMxEditGridSet.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  BllType := GetTypeBillType(SetType); //根据操作类型返回对应的操作单据名称
  InitCateTab;  //刷新分类列表
  OpenData;
end;

procedure TFrmMxEditGridSet.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsMain.Active and (cdsMain.State in [dsInsert,dsEdit]) then cdsMain.Post;
end;

procedure TFrmMxEditGridSet.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  DeleteTblDtlField; //删除表的字段
end;

procedure TFrmMxEditGridSet.UpRecBtnClick(Sender: TObject);
var
  RowIndex,toIndex:Integer;
  thisXH,ToXH,XH,sCate:String;
begin
  inherited;
  if cdsMain.RecordCount<=1 then Exit;
  sCate := GetCurGrpLx('');

  RowIndex := View1.Controller.FocusedRowIndex ;
  toIndex := RowIndex -1 ;
  if toIndex=-1 then Exit;
  thisXH := GetS(cdsMain,'列序号');
  View1.Controller.FocusedRowIndex := toIndex;
  toXH := GetS(cdsMain,'列序号');
  cdsMain.Sort := '';
  cdsMain.First;
  while not cdsMain.Eof do begin
    XH := GetS(cdsMain,'列序号');
    if SameText(ToXH,XH)=True then begin
      DsetOpr.SampleData(cdsMain,'列序号',thisXH);
    end else
    if SameText(ThisXH,XH)=True then begin
      DsetOpr.SampleData(cdsMain,'列序号',toXH);
    end;
    cdsMain.Next;
  end;
  cdsMain.Sort := '列序号 ';
  cdsMain.First;
  cdsMain.Locate('单据类型;分组类型;列序号',VarArrayOf([BllType,sCate,ToXH]),[loCaseInsensitive]) ;
end;

procedure TFrmMxEditGridSet.View1DragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
  inherited;
 // View1.GetHitTest(X,y).ViewInfo.
end;

procedure TFrmMxEditGridSet.View1DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  inherited;
  Accept:=True;
end;

procedure TFrmMxEditGridSet.DnRecBtnClick(Sender: TObject);
var
  RowIndex,toIndex:Integer;
  thisXH,ToXH,XH,sCate:String;
begin
  inherited;
  if cdsMain.RecordCount<=1 then Exit;
  sCate := GetCurGrpLx('');
  RowIndex := View1.Controller.FocusedRowIndex ;
  toIndex := RowIndex + 1 ;
  if toIndex=-1 then Exit;
  if toIndex>=cdsMain.RecordCount then Exit;
  thisXH := GetS(cdsMain,'列序号');
  View1.Controller.FocusedRowIndex := toIndex;
  toXH := GetS(cdsMain,'列序号');
  cdsMain.Sort := '';
  cdsMain.First;
  while not cdsMain.Eof do begin
    XH := GetS(cdsMain,'列序号');
    if SameText(ToXH,XH)=True then begin
      DsetOpr.SampleData(cdsMain,'列序号',thisXH);
    end else
    if SameText(ThisXH,XH)=True then begin
      DsetOpr.SampleData(cdsMain,'列序号',toXH);
    end;
    cdsMain.Next;
  end;
  cdsMain.Sort := '列序号 ';
  cdsMain.First;
  cdsMain.Locate('单据类型;分组类型;列序号',VarArrayOf([BllType,sCate,toXH]),[loCaseInsensitive]) ;
end;

function GetMXListFields(SType: TSetType;GrpLx:String;FldHdr:String='';InCludeNotVisible:Boolean=False):string; //返回单据类型对应的字段
var
  Qry:TADOQuery;
  Flds,Fld:string;
begin
  Qry:=TADOQuery.Create(nil);
  try
    Flds:='';
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select 字段名称 From S_单据明细显示列 ');
    Qry.SQL.Add('Where 单据类型='+ AddYH(GetTypeBillType(SType)) );
    Qry.SQL.Add('and 分组类型=' + AddYH(GrpLx) );
    if InCludeNotVisible=False then begin
      Qry.SQL.Add(' and ISNULL(是否可见,0)=1');
    end;
    Qry.SQL.Add('Order By 列序号 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Fld := Trim(Qry.Fields[0].AsString);
      if Flds<>'' then Flds := Flds +',';
      Flds := Flds + FldHdr+Fld;         //FldHdr内容例如 "Dtl."
      Qry.Next;
    end;
    if Flds='' then Flds:='*';
    Result := Flds;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.
