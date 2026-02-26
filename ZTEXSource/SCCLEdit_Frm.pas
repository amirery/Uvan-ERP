unit SCCLEdit_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, cxGraphics, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxPC, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, Buttons, Classes, Menus,
  cxLookAndFeelPainters, cxButtons, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxCalendar, cxButtonEdit, cxDBLookupComboBox, cxGridBandedTableView,
  cxGridDBBandedTableView, cxDBEdit, cxLabel, cxDBLabel, cxGridExportLink;

type
  TFrmSCCLEdit = class(TFrmBase)
    PnlTop: TAutoPanel;
    Label1: TLabel;
    AutoPanel1: TAutoPanel;
    Label2: TLabel;
    Label3: TLabel;
    cxGrid1: TcxGrid;
    Level1: TcxGridLevel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    SeeBtn: TcxButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    PrnBtn: TcxButton;
    BtnAddRow: TSpeedButton;
    BtnDelRow: TSpeedButton;
    Label5: TLabel;
    BoxMan: TcxTextEdit;
    View1: TcxGridDBBandedTableView;
    View1DDH: TcxGridDBBandedColumn;
    View1CTDH: TcxGridDBBandedColumn;
    View1CPBH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1DDS: TcxGridDBBandedColumn;
    View1SLDW: TcxGridDBBandedColumn;
    View1GX: TcxGridDBBandedColumn;
    View1PRICE: TcxGridDBBandedColumn;
    View1HJCL: TcxGridDBBandedColumn;
    View1KHCPBH: TcxGridDBBandedColumn;
    View1EMP: TcxGridDBBandedColumn;
    View1FDGJ: TcxGridDBBandedColumn;
    BtnSave: TSpeedButton;
    View1GXMEMO: TcxGridDBBandedColumn;
    cdsShow: TADOQuery;
    dsShow: TDataSource;
    cdsDtl: TADOQuery;
    dsDtl: TDataSource;
    cdsEmpCL: TADOQuery;
    dsEmpCL: TDataSource;
    boxRQ: TcxDBDateEdit;
    Label4: TLabel;
    cxDBLabel1: TcxDBLabel;
    boxDept: TcxDBButtonEdit;
    cxButton1: TcxButton;
    View1LJCL: TcxGridDBBandedColumn;
    View1HXZWMC: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    SaveTimer: TTimer;
    BtnGetGJ: TcxButton;
    View1GUIX: TcxGridDBBandedColumn;
    View1HGSL: TcxGridDBBandedColumn;
    View1LFS: TcxGridDBBandedColumn;
    PopupMenu1: TPopupMenu;
    mnuReName: TMenuItem;
    N1: TMenuItem;
    MnuDelete: TMenuItem;
    BtnFreshGXData: TcxButton;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxDeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1EMPPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SeeBtnClick(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure BtnAddRowClick(Sender: TObject);
    procedure BtnDelRowClick(Sender: TObject);
    procedure View1CPBHPropertiesCloseUp(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure BoxManPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BtnSaveClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cdsShowNewRecord(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure cdsEmpCLNewRecord(DataSet: TDataSet);
    procedure cdsShowAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsShowAfterPost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1DDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CTDHGetPropertiesForEdit(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsShowAfterClose(DataSet: TDataSet);
    procedure cdsShowAfterOpen(DataSet: TDataSet);
    procedure boxDeptPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxButton1Click(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure boxDeptEnter(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cdsShowBeforePost(DataSet: TDataSet);
    procedure View1PRICEHeaderClick(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1DblClick(Sender: TObject);
    procedure View1XHHeaderClick(Sender: TObject);
    procedure SaveTimerTimer(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure View1PRICEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BtnGetGJClick(Sender: TObject);
    procedure boxRQPropertiesCloseUp(Sender: TObject);
    procedure mnuReNameClick(Sender: TObject);
    procedure MnuDeleteClick(Sender: TObject);
    procedure BtnFreshGXDataClick(Sender: TObject);
  private
    { Private declarations }
    QryGJ:TADOQuery;
    FModi:Boolean;
    FCurDEPT:string;
    FisNEW:Boolean;
    disScroll:Boolean;
    DeptManList:TStrings;   //部门人员列表
    procedure FreshCtdListByDDH(DDH:String);  //根据订单号刷新传递单列表
//    function GetRealDDH(DDH:string):string;  //获取真正的订单号
//    procedure FreshColumnItems(sDDH,sCTD:string);   //刷新各列的下拉列表
    procedure CalcTTLCL;  //计算合计产量
    procedure SaveEmpCL(sUUID,sEmp:string;vCL:Double);  //存储员工产量
    procedure SetModi(const Value:Boolean);
    procedure SetCurDEPT(const Value:string);
    function GetCdsMD5Code(cdsSet:TDataSet):string;  //获取当前数据集记录的 MD5 码
    function GetCdsMD5Code2(cdsSet:TDataSet):string;  //获取当前数据集记录的 MD5 码2
    function GetMD5TtlCL(MD5:string):Double;   //获取 MD5 码的累计产量

    function GetMD52GJ(MD52:string):Double;  //获取MD52的最新工价
  public
    { Public declarations }
    OpenNO:string;
    procedure OpenData;
    procedure reOpenShowData;
    procedure ReFreshEmpColumn(sMan:string='');  //刷新员工列
    property Modi:Boolean read FModi write SetModi;
    property CurDEPT:string read FCurDEPT write SetCurDEPT;  //当前生产部门
  end;

procedure OpenSCCLEdit(sOpenNo,sDept:string);

var
  FrmSCCLEdit: TFrmSCCLEdit;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_Tbl, ScclPrintSel, Sel_DDH, SCCLdtl_Frm, Sign_unit;

{$R *.dfm}

{ TFrmSCCLEdit }

procedure OpenSCCLEdit(sOpenNo,sDept:string);
begin
  FrmSCCLEdit := TFrmSCCLEdit.Create(Application.MainForm);
  FrmSCCLEdit.OpenNO := sOpenNo;
  FrmSCCLEdit.CurDEPT := sDept;
  ShowMdiForm(FrmSCCLEdit, Application.MainForm);
end;

procedure TFrmSCCLEdit.boxDeptEnter(Sender: TObject);
begin
  inherited;
  if boxDept.Style.Color = clRed then boxDept.Style.Color := clWhite;
end;

procedure TFrmSCCLEdit.boxDeptPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sDept:string;
begin
  inherited;
  sDept := SelTbl('F_生产部门','生产部门');
  if sDept='' then Exit;
  SampleData(cdsMain,'生产部门',sDept);
  CurDEPT := sDept;
  reOpenShowData;   //打开子数据
end;

procedure TFrmSCCLEdit.BoxDeptPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDept:string;
begin
  inherited;
  sDept:= VariantAsString(DisplayValue);
  SampleData(cdsMain,'生产部门',sDept);
  CurDEPT := sDept;
  reOpenShowData;   //打开子数据
end;

procedure TFrmSCCLEdit.BoxManPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDept,sMans,sMan,sSQL,sYeaMon:string;
  sManList:TStrings;
  Jdx:Integer;
begin
  inherited;
  sDept := GetSS(cdsMain,'生产部门');
  if sDept='' then begin
    MessageError('请先选择生产部门！');
    Exit;
  end;
  sYeaMon := FormatDateTime('yyyymm',cdsMain.FieldByName('日期').AsDateTime);
  if sYeaMon='' then begin
    MessageError('请先选择日期!');
    Exit;
  end;
  sMans := VariantAsString(DisplayValue);
  if (sMans<>'') then begin
    sManList := TStringList.Create;
    SetStrToList(sMans,sManList);
    for Jdx := 0 to sManList.Count - 1 do begin
      sMan := sManList.Strings[Jdx];
      if Trim(sMan)='' then Continue;
      if (FldValueExist('F_生产部门_员工','员工姓名',sMan,'生产部门='+ADDYH(sDept)+
        ' and 年月='+AddYH(sYeaMon))=False) then Begin
        if MessageYesCancel(Format('【%s】是一个新员工，车间[%s]，确定需要增加吗？',[sMan,sDept]))<>mrYes then begin
          ErrorText := Format('员工【%s】不存在,请输入正确员工姓名',[sMan]);
          Error:=True;
          Exit;
        end;
        sSQL := Format('INSERT INTO F_生产部门_员工 (年月,生产部门,员工姓名) VALUES (''%s'',''%s'',''%s'')',[sYeaMon,sDept,sMan]);
        RunSQL(sSQL);
      end;
    end;
  end;
  if sMans<>'' then begin
    reOpenShowData;
  end;

end;

procedure TFrmSCCLEdit.boxRQPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if GetSS(cdsMain,'生产部门')<>'' then begin
    reOpenShowData;
  end;
end;

procedure TFrmSCCLEdit.BtnAddRowClick(Sender: TObject);
begin
  inherited;
  cdsShow.Append;
end;

procedure TFrmSCCLEdit.BtnDelRowClick(Sender: TObject);
var
  sUUID:string;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  if MessageYesCancel(Format('确实要删除当前记录吗?',[]))<>MrYes then Exit;
  sUUID  := GetSS(cdsShow,'UUID');
  cdsDtl.First;
  while not cdsDtl.Eof do begin
    if GetSS(cdsDtl,'UUID')=sUUID then begin
      cdsDtl.Delete;
      Break;
    end;
    cdsDtl.Next;
  end;
  cdsDtl.First;
  cdsEmpCL.First;
  while not cdsEmpCL.Eof do begin
    if GetSS(cdsEmpCL,'UUID')=sUUID then begin
      cdsEmpCL.Delete;
      Continue;
    end;
    cdsEmpCL.Next;
  end;
  cdsEmpCL.First;
  cdsShow.Delete;
End;

procedure TFrmSCCLEdit.BtnFreshGXDataClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确实要刷新生产传递单中的装柜数据吗？注意，刷新将覆盖已录入数据！')<>mrYes then Exit;



end;

procedure TFrmSCCLEdit.BtnGetGJClick(Sender: TObject);
var
  Mark:TBookmark;
  MD52:string;
  Kdx:Integer;
  oldGJ,NewGJ:Double;
begin
  inherited;
  if cdsShow.RecordCount=0 then Exit;
  
  if MessageYesCancel('确实要获取历史工价吗？注意，工价大于0的数据不会修改！')<>mrYes then Exit;
  Mark := cdsShow.GetBookmark;
  cdsShow.DisableControls;
  try
    MsgPnl.ShowPnlCenter('正在计算工价数据,请稍候......');
    Kdx:=0;
    cdsShow.First;
    while not cdsShow.Eof do begin
      Inc(Kdx);
      MD52:=GetSS(cdsShow,'MD52');
      oldGJ := GetFF(cdsShow,'工价');
      if oldGJ=0 then begin
        NewGJ := GetMD52GJ(MD52);  //获取MD52的最新工价
        SampleData(cdsShow,'工价',NewGj);
        if cdsShow.State in [dsInsert,dsEdit] then cdsShow.Post;
        MsgPnl.ShowPnlCenter(format('%d-正在计算工价数据,请稍候......%s',[Kdx,FloatToStr(NewGJ)]));
      end;
      cdsShow.Next;
    end;
    cdsShow.GotoBookmark(Mark);
  finally
    cdsShow.EnableControls;
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmSCCLEdit.BtnSaveClick(Sender: TObject);
begin     //订单号,生产传递单号,客户产品编号,产品编号,产品名称,产品规格,日期,生产部门,员工姓名,工序,工序备注
//  inherited;
  if cdsShow.State in [dsInsert,dsEdit] then cdsShow.Post;
  try
    SvData.ADOC.BeginTrans;
    cdsMain.UpdateBatch();
    cdsDtl.UpdateBatch();
    cdsEmpCL.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    MessageInformation('恭喜，数据保存成功！');
  except
    SvData.ADOC.RollbackTrans;
    if SaveAgain(cdsMain) and SaveAgain(cdsDtl) and SaveAgain(cdsEmpCL) then begin
      Modi:=False;
      MessageInformation('恭喜，数据保存成功！');
    end else begin
      ShowADOCError('错误：数据保存失败！');
    end;
  end;
end;

procedure TFrmSCCLEdit.CalcTTLCL;  //计算合计产量
var
  Jdx:Integer;
  sFld:string;
  ttlCL:Double;    //合计产量
begin
  if cdsShow.Active=False then Exit;
  ttlCL:=0;
  for Jdx := 0 to DeptManList.Count - 1 do begin
    sFld := DeptManList.Strings[Jdx];
    if cdsShow.FindField(sFld)<>nil then begin
      ttlCL := ttlCL + GetFF(cdsShow,sFld);
    end;
  end;
  SampleData(cdsShow,'合计产量',ttlCL);
//  if cdsShow.State in [dsInsert,dsEdit] then cdsShow.Post;

end;

procedure TFrmSCCLEdit.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'报工单号',OpenNo);
end;

procedure TFrmSCCLEdit.cdsEmpCLNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'报工单号',OpenNo);
end;

procedure TFrmSCCLEdit.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmSCCLEdit.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  CurDEPT := GetSS(cdsMain,'生产部门');
end;

procedure TFrmSCCLEdit.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'报工单号',OpenNo);
  SampleData(cdsMain,'日期',Date);
  SampleData(cdsMain,'生产部门',CurDept);
  SampleData(cdsMain,'制单部门',Pbmmc);
  SampleData(cdsMain,'制单人员',PUserName);
end;

procedure TFrmSCCLEdit.cdsShowAfterClose(DataSet: TDataSet);
begin
  inherited;
  BtnAddRow.Enabled := DataSet.Active;
  BtnDelRow.Enabled := DataSet.Active;
end;

procedure TFrmSCCLEdit.cdsShowAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmSCCLEdit.cdsShowAfterOpen(DataSet: TDataSet);
begin
  inherited;
  BtnAddRow.Enabled := DataSet.Active;
  BtnDelRow.Enabled := DataSet.Active;
end;

procedure TFrmSCCLEdit.cdsShowAfterPost(DataSet: TDataSet);
var
  sUUID:string;
begin
  inherited;
  if cdsDtl.Active=False then Exit;

  sUUID := GetSS(cdsShow,'UUID');
  if cdsDtl.Locate('UUID',sUUID,[])=False then begin
    cdsDtl.Append;
    SampleData(cdsDtl,'UUID',sUUID);
  end;
  CopyRecord(cdsShow,cdsDtl,'ID');
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  
end;

function TFrmSCCLEdit.GetMD52GJ(MD52: string): Double;  //获取MD52的最新工价
begin
  Result :=0;
  if Assigned(QryGJ)=False then QryGJ := CreateAdoQ();
  if QryGJ.Active then QryGJ.Close;
  QryGJ.SQL.Clear;
  QryGJ.SQL.Add('Select MD52,工价,HDR.日期 ');
  QryGJ.SQL.Add('From 生产_报工产品 MX,生产_报工单 HDR ');
  QryGJ.SQL.Add('WHERE HDR.报工单号=MX.报工单号 ');
  QryGJ.SQL.Add('  and ISNULL(工价,0)>0 ');
  QryGJ.SQL.Add('  AND MD52=' + AddYH(MD52) );
  QryGJ.SQL.Add('ORDER BY HDR.日期 DESC,MX.ID DESC ');
  try
    QryGJ.Open;
    Result := QryGJ.FieldByName('工价').AsFloat;
    QryGJ.Close;
  except
    CopyTo(QryGJ.SQL.Text);
    ShowADOCError();
  end;
end;

function TFrmSCCLEdit.GetMD5TtlCL(MD5:string):Double;   //获取 MD5 码的累计产量
var
  Qry:TADOQuery;
  LJCL:Double;  //累计产量
begin
  DSQL.Clear;
  DSQL.Add('Select A.MD5,SUM(ISNULL(B.产量,0)) as LJCL ');
  DSQL.Add('FROM 生产_报工产品 A,生产_报工产品产量 B ');
  DSQL.Add('WHERE A.UUID=B.UUID ');
  DSQL.Add('  AND A.MD5=' + AddYH(MD5) );
  DSQL.Add('GROUP BY A.MD5 ');

  Qry:=CreateAdoQ();
  try
    Qry.SQL.Assign(DSQL);
    Qry.Open;
    LJCL := Qry.FieldByName('LJCL').AsFloat;
    Result := LJCL;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function TFrmSCCLEdit.GetCdsMD5Code(cdsSet:TDataSet):string;  //获取当前数据集记录的 MD5 码
Const
  MD5Fld: Array[0..7] Of String =
     ('订单号','生产传递单号','产品编号','产品名称','产品规格','花型中文名称',
      '客户产品编号','工序');
var
  allStr,MD5,Fld:string;
  Idx:Integer;
begin   //订单号,生产传递单号,产品编号,客户产品编号,工序
  allStr := '';
  for Idx := 0 to High(MD5Fld) do begin
    Fld := MD5Fld[Idx];
    allStr := allStr + GetSS(cdsSet,Fld);
  end;
  MD5 := GetMD5Code(allStr);
  Result := MD5;
end;

function TFrmSCCLEdit.GetCdsMD5Code2(cdsSet:TDataSet):string;  //获取当前数据集记录的 MD5 码2
Const
  MD5Fld: Array[0..4] Of String =
     ('产品编号','产品名称','产品规格','工序','工序备注');
  //产品编号+产品名称+产品规格+工序+工序备注
var
  allStr,MD5,Fld:string;
  Idx:Integer;
begin   //订单号,生产传递单号,产品编号,客户产品编号,工序
  allStr := '';
  for Idx := 0 to High(MD5Fld) do begin
    Fld := MD5Fld[Idx];
    allStr := allStr + GetSS(cdsSet,Fld);
  end;
  MD5 := GetMD5Code(allStr);
  Result := MD5;
end;

procedure TFrmSCCLEdit.cdsShowBeforePost(DataSet: TDataSet);
var
  MD5,MD52:string;
begin
  inherited;     //订单号,生产传递单号,产品编号,客户产品编号,工序
 // OldMD5 := GetSS(cdsShow,'MD5');
  MD5 := GetCdsMD5Code(DataSet);  //获取当前数据集记录的 MD5 码
  MD52 := GetCdsMD5Code(DataSet);  //获取当前数据集记录的 MD5 码2
  SampleData(cdsShow,'MD5',MD5);
  SampleData(cdsShow,'MD52',MD52);
end;

procedure TFrmSCCLEdit.cdsShowNewRecord(DataSet: TDataSet);
var
  sUUID,sXH:string;
begin
  inherited;
  sUUID := GetUUID;
  sXH := GetNext_XHNO(cdsShow);
  SampleData(cdsShow,'UUID',sUUID);
  SampleData(cdsShow,'报工单号',OpenNo);
  SampleData(cdsShow,'序号',sXH);
end;

procedure TFrmSCCLEdit.ClassTimerTimer(Sender: TObject);
begin
  inherited;
  RegisterFormClass('生产_报工单');   //在数据库中注册窗体类和窗口标题
end;

procedure TFrmSCCLEdit.cxButton1Click(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:String;
begin
  sFile := Format('%s产量报工表-%s.xlsx',[GetSS(cdsMain,'生产部门'),OpenNo]);
  if msgPnl.Visible then msgPnl.Visible := False;
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.FileName := sFile;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmSCCLEdit.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if Modi then begin
    case MessageYesNo('数据已修改未做保存，您需要保存数据吗？') of
      mrYes: BtnSave.Click;
      mrNo: ;
      mrCancel:CanClose := False;
    end;
  end;
end;

procedure TFrmSCCLEdit.FormCreate(Sender: TObject);
begin
  inherited;
  DeptManList := TStringList.Create;
end;

procedure TFrmSCCLEdit.FormDestroy(Sender: TObject);
begin
  FreeAndNil(DeptManList);
  inherited;
end;

procedure TFrmSCCLEdit.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if View1.Controller.IsEditing then begin
    if Key=VK_LEFT then begin
      keybd_event(VK_SHIFT,0,0,0); //模拟先按下Shift键
      keybd_event(VK_TAB,0,0,0);  // 在没有弹出来的情况下按左键盘的数字“2”按键
      keybd_event(VK_TAB,0,KEYEVENTF_KEYUP,0);  //然后松开键盘
      keybd_event(VK_SHIFT,0,KEYEVENTF_KEYUP,0);//然后松开键盘
    end else
    if Key=VK_RIGHT then begin
      Keybd_event(VK_TAB, 0, 0, 0);
    end;
  end;
end;


procedure TFrmSCCLEdit.FreshCtdListByDDH(DDH: String);     //根据订单号刷新传递单列表
begin
  if (DDH='') and (cdsShow.Active) then begin
    DDH := GetSS(cdsShow,'订单号');
  end;
  FreshComboBox(TcxComboBoxProperties(View1CTDH.Properties).Items,
      '生产传递单明细VIEW','生产传递单号','订单号='+addYH(DDH));
end;


procedure TFrmSCCLEdit.MnuDeleteClick(Sender: TObject);
var
  sXM:string;
  Kdx:Integer;
  Qry:TADOQuery;
begin
  inherited;
  sXM := View1.FocucedItem;
  Kdx := View1.GetItemIndex(sXM);
  if Kdx=-1 then begin
    MessageError(Format('意外了，没发现%s列',[sXM]));
    Exit;
  end;
  if View1.Columns[Kdx].Tag=99 then begin
    MessageWarning('请选择员工姓名列！');
    Exit;
  end;
  if MessageYesCancel(Format('确认要删除员工[%s]吗？'+#13+'注意：删除后数据将不能恢复！',
    [sXM]))<>mrYes then Exit;

  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('DELETE FROM  F_生产部门_员工 ');
    Qry.SQL.Add('  WHERE 生产部门=' + AddYH(CurDEPT) );
    Qry.SQL.Add('    AND 员工姓名=' + AddYH(sXM) );
    Qry.SQL.Add('  ');
    Qry.SQL.Add('DELETE FROM  生产_报工产品产量 ');
    Qry.SQL.Add('  WHERE 报工单号=' + AddYH(OpenNO) );
    Qry.SQL.Add('    AND 员工姓名=' + AddYH(sXM) );

    try
      Qry.ExecSQL;
      View1.Columns[Kdx].Free;
      MessageConfirmation('提示：员工删除成功!,请重新刷新数据！');
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;

end;

procedure TFrmSCCLEdit.mnuReNameClick(Sender: TObject);
var
  sXM,toXM,sRQ:string;
  Kdx:Integer;
  Qry:TADOQuery;
begin
  inherited;
  sRQ := formatDatetime('yyyymm',GETDD(cdsMain,'日期'));
  sXM := View1.FocucedItem;
  Kdx := View1.GetItemIndex(sXM);
  if Kdx=-1 then begin
    MessageError(Format('意外了，没发现%s列',[sXM]));
    Exit;
  end;
  if View1.Columns[Kdx].Tag=99 then begin
    MessageWarning('请选择员工姓名列！');
    Exit;
  end;
  toXM := sXM;
  if InputQuery('员工重命名','姓名['+sXM+']改名为：',toXM)=False then Exit;
  if toXM='' then Exit;
  if toXM=sXM then begin
    MessageWarning('姓名相同，未做修改！');
    Exit;
  end;
  if FldValueExist('F_生产部门_员工','员工姓名',toXM,'生产部门='+AddYH(CurDEPT)+' AND 年月='+addYH(sRQ))=True then begin
    MessageError(Format('%s的"%s",姓名已存在，改名失败!',[CurDEPT,toXM]));
    Exit;
  end;
  if MessageYesCancel(Format('确认将[%s]改名为[%s]吗？'+#13+'注意：修改将影响历史数据！',
    [sXM,toXM]))<>mrYes then Exit;

  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('UPDATE  F_生产部门_员工 ');
    Qry.SQL.Add('    SET 员工姓名=' + AddYH(toXM) );
    Qry.SQL.Add('  WHERE 生产部门=' + AddYH(CurDEPT) );
    Qry.SQL.Add('    AND 员工姓名=' + AddYH(sXM) );
    Qry.SQL.Add('    AND 年月=' + AddYH(sRQ) );
    Qry.SQL.Add('  ');
    Qry.SQL.Add('UPDATE  生产_报工产品产量 ');
    Qry.SQL.Add('    SET 员工姓名=' + AddYH(toXM) );
    Qry.SQL.Add('  WHERE 报工单号=' + AddYH(OpenNO) );
    Qry.SQL.Add('    AND 员工姓名=' + AddYH(sXM) );

    try
      Qry.ExecSQL;
      MessageConfirmation('恭喜：改名成功!,请重新刷新数据！');
      reOpenShowData;  //重新打开数据
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSCCLEdit.OpenData;
var
  sSQL,TranSQL,sDefaLeft,Zdr:string;
  isReadOnly:Boolean;
begin
  if OpenNO='' then begin
    sDefaLeft := FormatDateTime('yy',Date);
    OpenNO := GetNextMaxNo('生产_报工单','报工单号',sDefaLeft,5);
  end;

//  sMon := FormatDateTime('yyyymm',GetDD(cdsMain,'日期'));
//  AddPrnTask('生产报工单数据编辑月份',sMon);

  sSQL := Format('DBO.生产报工单数据编辑表 ''%s'',''%s'' ',[OpenNO,CurDEPT]);
  if SameText(sSQL,cdsDtl.SQL.Text) and cdsDtl.Active then Exit;
  TranSQL := '报工单号='+addYH(OpenNo);

  if cdsShow.Active then cdsShow.Close;
  
  cdsShow.SQL.Text := sSQL;
  ReplaceSQLSet(cdsMain,TranSQL);
  ReplaceSQLSet(cdsDtl,TranSQL);
  ReplaceSQLSet(cdsEmpCL,TranSQL);

  disScroll:=True;
  try
    MsgPnl.ShowPnlCenter;
    try
      cdsMain.Open;
      FisNEW := (cdsMain.RecordCount=0);
      if FisNEW then cdsMain.Append;

      cdsShow.Open;
      if cdsShow.RecordCount=0 then
        cdsShow.Append;
      
      cdsDtl.Open;
      cdsEmpCL.Open;
      ReFreshEmpColumn;  //刷新员工列
      Modi := False;
    except
      ShowADOCError('错误:');
    end;
  finally
    MsgPnl.HidePnl;
    disScroll := False;
  end;
  Zdr := GetSS(cdsMain,'制单人员');
  isReadOnly := False;
  if DataCanEdit(Self,Zdr)=False then begin
    isReadOnly := True;
  end;
  if isReadOnly=False then isReadOnly := DataHasSigned(cdsMain);

  if isReadOnly=True then begin
    View1.OptionsData.Editing := False;
    View1.Styles.Content := SvData.cxStyle2;
    Caption := '月产量填报 <只读> ';
    BtnAddRow.Enabled := False;
    BtnDelRow.Enabled := False;
    boxRQ.Enabled := False;
    boxDept.Enabled := False;
    SeeBtn.Enabled := False;
    BtnFreshGXData.Enabled := False;
    BtnGetGJ.Enabled := False;
  end;

end;

procedure TFrmSCCLEdit.reOpenShowData;
var
  sSQL,sMans,sMon:string;
  RQ:TDateTime;
begin
  RQ := GetDD(cdsMain,'日期');
  sMon := FormatDateTime('yyyymm',RQ);
  AddPrnTask('生产报工单数据编辑月份',sMon);
  sMans := Trim(BoxMan.Text);
  sSQL := Format('DBO.生产报工单数据编辑表 ''%s'',''%s'' ',[OpenNO,CurDEPT]);
  if cdsShow.Active then cdsShow.Close;
  cdsShow.SQL.Text := sSQL;
  try
    MsgPnl.ShowPnlCenter;
    try
      cdsShow.Open;
      if cdsShow.RecordCount=0 then cdsShow.Append;
      ReFreshEmpColumn(sMans);  //刷新员工列
      if DeptManList.Count<=0 then begin
        MessageError(Format('[%s]部门[%s]月没有配置员工名单!',[CurDEPT,sMon]));
      end;
    except
      CopyTo(sSQL);
      ShowADOCError('错误:');
    end;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmSCCLEdit.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  MsgPnl.ShowPnlCenter;
  FreshComboBox(TcxComboBoxProperties(View1GUIX.Properties).Items,
      'F_货柜柜型','柜型','','编码');
  OpenData;

end;


procedure TFrmSCCLEdit.PrnBtnClick(Sender: TObject);
begin
  inherited;
  SelScclPrint;  //打印
end;

procedure TFrmSCCLEdit.SeeBtnClick(Sender: TObject);
begin
  inherited;
  reOpenShowData;
end;


procedure TFrmSCCLEdit.SetCurDEPT(const Value: string);
var
  sDefaGx:string;
  isZG:Boolean;    //是否是装柜部门
begin
  if FCurDEPT=Value then Exit;
  FCurDEPT := Value;
  if Value<>'' then begin
    sDefaGx := GetFldValue('F_生产部门','部门工序','生产部门='+ADDYH(Value));
    SetStrToList(sDefaGx,TcxComboBoxProperties(View1GX.Properties).Items);
  end;
  isZG := Pos('装柜',Value)>0;
  View1GUIX.Visible := isZG;   //柜型
  View1HGSL.Visible := isZG;   //货柜数量
  View1LFS.Visible := isZG;    //立方数

end;

procedure TFrmSCCLEdit.SetModi(const Value: Boolean);
begin
  BtnSave.Enabled := Value;
  if Value=False then begin
    if cdsShow.State in [dsInsert,dsEdit] then cdsShow.Post;
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    if cdsDtl.State  in [dsInsert,dsEdit] then cdsDtl.Post;
    if cdsEmpCL.State in [dsInsert,dsEdit] then cdsEmpCL.Post;
  end;
  if FModi<>Value then begin
    FModi := Value;
  end;
  if FModi then begin
    SaveTimer.Enabled := False;
    SaveTimer.Enabled := True;
  end;
end;

procedure TFrmSCCLEdit.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  Fld,Md5:string;
begin
  inherited;
  Fld := ACellViewInfo.Item.DataBinding.FilterFieldName;
  if SameText(Fld,'合计产量') or SameText(Fld,'订单数') then begin
    Md5 := GetSS(cdsShow,'MD5');
    OpenSCCLDtl(Md5,cdsShow);
  end;

end;

procedure TFrmSCCLEdit.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH,IDS:string;
  Qry:TADOQuery;
  Idx:Integer;
begin
  inherited;
  if CurDEPT='' then begin
    MessageConfirmation('请先选择生产部门！');
    boxDept.Style.Color := clRed;  
    Exit;
  end;
  DDH:=GetSS(cdsShow,'订单号');
  if DDH='' then begin
    MessageError('请先输入订单号！');
    Exit;
  end;
  IDS := SelTbl('生产传递单明细View','ID','订单号='+addYH(DDH),'','*',True);
  if IDS='' then Exit;
  IDS:='('+IDS+')';
  ShowMessage(IDS);
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * from 生产传递单明细View Where ID in '+IDS;
    Qry.Open;
    Qry.First;
    Idx:=0;
    while not Qry.Eof do begin
      if Idx>0 then cdsShow.Append;
      CopyRecord(Qry,cdsShow,'ID,序号');
      SampleData(cdsShow,'订单数',Qry,'数量');
      SampleData(cdsShow,'计量单位',Qry,'数量单位');
      inc(Idx);
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSCCLEdit.View1CPBHPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  View1.FocuceToIndex(View1CPBH.Index+1);
end;

procedure TFrmSCCLEdit.View1CTDHGetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
var
  DDH:string;
begin
  inherited;
  if cdsShow.Active=False then Exit;
  DDH := GetSS(cdsShow,'订单号');
  FreshCtdListByDDH(DDH);     //根据订单号刷新传递单列表
end;

procedure TFrmSCCLEdit.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  DDsl,ttSL,ljSL:Double;
  colA,colB,ColC:Integer;
begin
  inherited;
  colA := View1.GetItemIndex('订单数');
  colB := View1.GetItemIndex('合计产量');
  colC := View1.GetItemIndex('累计产量');
  if (colA=-1) or (colB=-1)or (colC=-1) then Exit;

  DDsl := VariantAsNumber(AViewInfo.GridRecord.Values[colA]);
  ttSL := VariantAsNumber(AViewInfo.GridRecord.Values[colB]);
  ljSL := VariantAsNumber(AViewInfo.GridRecord.Values[colC]);
  if (ttSL>DDsl) and (AViewInfo.Item.Index in [colA,colB]) then begin
    ACanvas.Brush.Color := clRed;
    ACanvas.Font.Color := clWhite;
  end;
  if (ljSL>DDsl) and (AViewInfo.Item.Index in [colA,colC]) then begin
    if ljSL>ttSL then begin
      ACanvas.Brush.Color := clMaroon;
      ACanvas.Font.Color := clWhite;
    end;
  end;
end;

procedure TFrmSCCLEdit.View1DblClick(Sender: TObject);
var
  MD5:string;
begin
  inherited;
  Md5 := GetSS(cdsShow,'MD5');
  OpenSCCLDtl(Md5,cdsShow);
end;

procedure TFrmSCCLEdit.View1DDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  if CurDEPT='' then begin
    MessageConfirmation('请先选择生产部门！');
    boxDept.Style.Color := clRed;  
    Exit;
  end;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsShow,'订单号',DDH);
  FreshCtdListByDDH(DDH);  //根据订单号刷新传递单列表
end;

procedure TFrmSCCLEdit.View1DDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sForceDDH,sCTDH:string;
begin
  inherited;
  sForceDDH := VariantAsString(DisplayValue);
  sForceDDH := GetRealDDH(sForceDDH);
  sCTDH := GetFldValue('生产传递单','生产传递单号','订单号='+addYH(sForceDDH));
  SampleData(cdsShow,'订单号',sForceDDH);
  SampleData(cdsShow,'生产传递单号',sCTDH);
end;

procedure TFrmSCCLEdit.View1EMPPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sEmp, sUUID, Md5:string;
  vCL,LJCL:Double;  //产量
begin     //订单号,生产传递单号,客户产品编号,产品编号,产品名称,产品规格,日期,生产部门,员工姓名,工序
  inherited;
  try
    View1.BeginUpdate;
    vCL := VariantAsNumber(DisplayValue);  //产量
    sEmp := View1.FocucedItem;  //员工姓名字段
    sUUID := GetSS(cdsShow,'UUID');
    SampleData(cdsShow,sEmp,vCL);
    SaveEmpCL(sUUID,sEmp,vCL);  //存储员工产量
    CalcTTLCL;  //计算合计产量

    //根据MD5计算该MD5码的累计产量
    MD5 := GetCdsMD5Code(cdsShow);  //获取当前数据集记录的 MD5 码
    LJCL := GetMD5TtlCL(MD5);   //获取 MD5 码的累计产量
    SampleData(cdsShow,'累计产量',LJCL);
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmSCCLEdit.View1PRICEHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridTableView;
begin
  if (CtrlisDown=False) and (ShiftisDown=False) then Exit;   //注:只有按住CTRL键时单击鼠标左键才执行批量复制
  if (Sender is TcxGridDBColumn) then begin
    Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
    Grid := (Sender as TcxGridDBColumn).GridView as TcxGridDBTableView;
    Dt := TcxGridDBTableView(Grid).DataController.DataSet;
  end else if (Sender is TcxGridDBBandedColumn) then begin
    Fld := (Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
    Grid := (Sender as TcxGridDBBandedColumn).GridView as TcxGridDBBandedTableView;
    Dt := TcxGridDBBandedTableView(Grid).DataController.DataSet;
  end else begin
    Exit;
  end;
  if SameText('序号',Fld)=True then Exit;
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
    if ShiftisDown then Oldss := Trim(Dt.FieldByName(Fld).AsString);
    dType := Dt.FieldByName(Fld).DataType;
    while not Dt.Eof do begin
      case dType of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            if (StrToFloatDef(ss, 0) <> 0) and (ShiftisDown=False) then begin
              Oldss := ss;
            end;
            if (StrToFloatDef(ss, 0) = 0) or ShiftisDown then begin
              SampleData(Dt, Fld, OLDss);
            end;
          end
      else begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          if (ss <> '') and (ShiftisDown=False) then begin
            Oldss := ss;
          end;
          if (ss = '')  or ShiftisDown then begin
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

procedure TFrmSCCLEdit.View1PRICEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  GJ:Double;
begin
  inherited;
  GJ:=VariantAsNumber(DisplayValue);
  SampleData(cdsShow,'工价',GJ);
end;

procedure TFrmSCCLEdit.View1XHHeaderClick(Sender: TObject);
var
  Jdx:Integer;
  sXH,Md52:string;
begin
  inherited;
  if cdsShow.Active=False then Exit;
  cdsShow.DisableControls;
  try
    Jdx:=1;
    cdsShow.First;
    while not cdsShow.Eof do begin
      sXH:=LeftWith0(Jdx,4);
      SampleData(cdsShow,'序号',sXH);
      Md52 := GetSS(cdsShow,'Md52');
      if Md52='' then begin
        Md52 := GetCdsMD5Code2(cdsShow);
        SampleData(cdsShow,'Md52',Md52);
      end;
      Inc(Jdx);
      if cdsShow.State in [dsInsert,dsEdit] then cdsShow.Post;
      cdsShow.Next;
    end;
    cdsShow.First;
  finally
    cdsShow.EnableControls;
  end;
end;

procedure TFrmSCCLEdit.ReFreshEmpColumn(sMan:string);   //刷新员工列
var
  Jdx:Integer;
  Clm:TcxGridDBBandedColumn;
  sFld:string;
begin
  if cdsMain.Active=False then Exit;
  if cdsShow.Active=False then Exit;

  View1.BeginUpdate;
  try
    DeptManList.Clear;
    for Jdx := View1.ColumnCount-1 downto 0 do begin
      Clm := View1.Columns[Jdx];
      if Clm.Tag=0 then Clm.Free;
    end;
    for Jdx := 0 to cdsShow.FieldCount - 1 do begin
      sFld := cdsShow.Fields[Jdx].FieldName;
      Clm := View1.GetColumnByFieldName(sFld);
      if Assigned(Clm)=True then Continue;
      if not (cdsShow.Fields[Jdx].DataType in [ftInteger, ftWord, ftFloat, ftCurrency, ftBCD]) then Continue;
      if cdsDtl.FindField(sFld)<>nil then Continue;

      DeptManList.Add(sFld);    //部门人员列表
      Clm := View1.CreateColumnForFieldName(sFld);
      Clm.Position.BandIndex := 1;
      if Length(sFld)<=6 then begin
        Clm.Width := 50;       //一个员工
      end else begin
        Clm.Width := 90;        //多个员工
      end;
      Clm.Visible := True;
      Clm.HeaderAlignmentHorz := taCenter;
      Clm.HeaderAlignmentVert := vaCenter;
      Clm.PropertiesClass := TcxTextEditProperties;
      Clm.Properties.OnValidate := View1EMPPropertiesValidate;
      if (sMan<>'') and (Pos(sFld,sMan)=0) then begin
        Clm.Visible := False;
      end;
    end;
    BoxMan.Properties.LookupItems.Assign(DeptManList);
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmSCCLEdit.SaveEmpCL(sUUID,sEmp: string; vCL: Double);  //存储员工产量
begin
  if cdsEmpCL.Active=False then Exit;
  if cdsEmpCL.Locate('UUID;员工姓名',VarArrayOf([sUUID, sEmp]),[])=False then Begin
    cdsEmpCL.Append;
    SampleData(cdsEmpCL,'UUID',sUUID);
    SampleData(cdsEmpCL,'员工姓名',sEmp);
  End;
  SampleData(cdsEmpCL,'报工单号',OpenNO);
  SampleData(cdsEmpCL,'产量',vCL);
  if cdsEmpCL.State in [dsInsert,dsEdit] then cdsEmpCL.Post;
end;



procedure TFrmSCCLEdit.SaveTimerTimer(Sender: TObject);
begin
  inherited;
  if Modi then begin
    BtnSave.Click;
  end;
end;

end.
