unit CTDmx_Prt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, Buttons, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ADODB,
  cxDropDownEdit, cxCalendar, cxCurrencyEdit, ImgList, cxPC, Grids, DBGrids;

type
  TFrmCTDmxPrt = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    DDHBox: TcxTextEdit;
    Label2: TLabel;
    HXZWMCBOX: TcxTextEdit;
    Label3: TLabel;
    CPGGBox: TcxTextEdit;
    AutoPanel3: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsDtl: TADOQuery;
    dsDtl: TDataSource;
    OpenTimer: TTimer;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    View1MAN: TcxGridDBColumn;
    View1Date: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1editdate: TcxGridDBColumn;
    View1GS: TcxGridDBColumn;
    View1ChkMan: TcxGridDBColumn;
    View1Mark: TcxGridDBColumn;
    View1CPS: TcxGridDBColumn;
    btnToPrev: TBitBtn;
    btnToNext: TBitBtn;
    View1JYHGS: TcxGridDBColumn;
    Label4: TLabel;
    ColorBox: TcxTextEdit;
    cdsDtlField: TFloatField;
    cdsDtlSysID: TStringField;
    cdsDtlFROM_ID: TIntegerField;
    cdsDtlEdit_Date: TDateTimeField;
    cdsDtlStringField: TStringField;
    cdsDtlBooleanField: TBooleanField;
    cdsDtlStringField2: TStringField;
    cdsDtlStringField3: TStringField;
    cdsDtlStringField4: TStringField;
    cdsDtlStringField5: TStringField;
    cdsDtlStringField6: TStringField;
    cdsDtlStringField7: TStringField;
    cdsDtlStringField8: TStringField;
    cdsDtlDateTimeField: TDateTimeField;
    cdsDtlFloatField: TFloatField;
    cdsDtlID: TAutoIncField;
    cdsDtlStringField9: TStringField;
    cdsDtlFloatField11: TFloatField;
    cdsDtlFloatField2: TFloatField;
    cdsDtlIntegerField: TIntegerField;
    cdsDtlStringField10: TStringField;
    cdsDtlFloatField3: TFloatField;
    cdsDtlStringField11: TStringField;
    cdsDtlFloatField4: TFloatField;
    cdsDtlFloatField5: TFloatField;
    cdsDtlStringField12: TStringField;
    cdsDtlLDUUID: TStringField;
    View1ID: TcxGridDBColumn;
    cdsDtlStringField13: TStringField;
    View1YKMan: TcxGridDBColumn;
    cdsDtlFloatField6: TFloatField;
    AutoPanel4: TAutoPanel;
    BtnAddRow: TSpeedButton;
    BtnDelRow: TSpeedButton;
    btn1: TSpeedButton;
    btnRQ: TSpeedButton;
    cxTab1: TcxTabControl;
    ImageList1: TImageList;
    View1Dept: TcxGridDBColumn;
    cdsDtlStringField14: TStringField;
    LblGxs: TLabel;
    GxsBox: TcxTextEdit;
    cdsDtlStringField15: TStringField;
    View1Fac: TcxGridDBColumn;
    InitGxTimer1: TTimer;
    MsgPnl: TAutoPanel;
    cdsDtlStringField16: TStringField;
    View1BGRY: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure ExitBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BtnAddRowClick(Sender: TObject);
    procedure BtnDelRowClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cdsDtlAfterEdit(DataSet: TDataSet);
    procedure View1GSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btn1Click(Sender: TObject);
    procedure btnToPrevClick(Sender: TObject);
    procedure btnToNextClick(Sender: TObject);
    procedure cdsDtlCalcFields(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
    procedure btnRQClick(Sender: TObject);
    procedure View1MANPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxTab1Change(Sender: TObject);
    procedure InitGxTimer1Timer(Sender: TObject);
  private
    { Private declarations }
    FModi:Boolean;
    FEdtFld:string;
    GSFld:string;   // 工时字段
    SlField,GsField:TFloatField;
    procedure SetEdtFld(const Value:string);
    procedure SetModi(const Value:Boolean);
    function GetNextXHNo(XhLen: Integer=4;XHFld:string='序号'): string;
    procedure AutoAddJYManData(JYMan,sGx:string); //自动追加检验人员的数据
    procedure SaveCurData;  //保存当前数据
    function GetCurFac():string;  //返回当前的工厂名称
    procedure OpenData;  //打开数据
    procedure InitCxTab1;  //刷新CxTab1
    procedure InitGXMans;  //刷新工序员工列表并增加空白员工数据
  public
    { Public declarations }
    MainDt:TDataSet;
    property EdtFld:string read FEdtFld write SetEdtFld;
    property Modi:Boolean read FModi write SetModi;
  end;

function EdtCTDPrtMx(aMainDT:TDataSet;aEdtFld:string):Boolean;

var
  FrmCTDmxPrt: TFrmCTDmxPrt;

implementation

uses Sv_Data, MyPublic, Values, Sel_CTDMx, Sel_DateDlg;

{$R *.dfm}

{ TFrmCTDmxPrt }

procedure ChkEdtGSFld(EdtFld:string);  //检查工时字段是否存在，如果不存在，创建
var
  GXFld,GsFld:string;    // 工序名称 ，工时字段 
begin
  GXFld:=EdtFld;
  GXFld := StringReplace(GXFld,'数','',[]);
  GsFld := GXFld+'工时';
  if TblExistFld('生产传递单明细_生产',GsFld)=False then begin
    RunSQL('Alter Table 生产传递单明细_生产 add '+GSFld+' float null ');
  end;
  if TblExistFld('生产传递单明细_生产','检验人员')=False then begin
    RunSQL('Alter Table 生产传递单明细_生产 add 检验人员 varchar(32) null ');
  end;
  if TblExistFld('生产传递单明细_生产','次品')=False then begin
    RunSQL('Alter Table 生产传递单明细_生产 add 次品 float null ');
  end;
  if TblExistFld('生产传递单明细_生产','标记')=False then begin
    RunSQL('Alter Table 生产传递单明细_生产 add 标记 int null ');
  end;
end;

function EdtCTDPrtMx(aMainDT:TDataSet;aEdtFld:string):Boolean;
begin
  FreeAndNil(FrmCTDmxPrt);
  ChkEdtGSFld(aEdtFld);  //检查工时字段是否存在，如果不存在，创建
  FrmCTDmxPrt := TFrmCTDmxPrt.Create(Application);
  try
    With FrmCTDmxPrt do begin
      MainDt := aMainDT;
      EdtFld := aEdtFld;
      Result := ShowModal=mrOk;
    end;
  finally
//    FrmCTDmxPrt.Free;
  end;
end;


procedure TFrmCTDmxPrt.btn1Click(Sender: TObject);
var
  oldFromID,NewFromID:string;
  Mark:TBookmark;
begin
  inherited;
  oldFromID := GetSS(MainDt,'ID');
  NewFromID := SelCtDMx(oldFromID,TADOQuery(MainDT));   //返回选择的ID
  if NewFromID<>'' then begin
    Mark := MainDt.GetBookmark;
    if Modi then SaveCurData;  //保存当前已修改的数据
    if MainDt.Locate('ID',NewFromID,[])=True then Begin
      OpenData;
    End else begin
      MainDt.GotoBookmark(Mark);
    end;
  end;
end;

procedure TFrmCTDmxPrt.BtnAddRowClick(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
end;

procedure TFrmCTDmxPrt.BtnDelRowClick(Sender: TObject);
begin
  inherited;
  View1.Controller.DeleteSelection;
end;

procedure TFrmCTDmxPrt.btnRQClick(Sender: TObject);
var
  toDate:TDateTime;
  Idx,Kdx:Integer;
  sID:string;
  Mark:TBookmark;
begin
  inherited;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then Exit;
  if View1.Controller.SelectedRowCount<=1 then View1.Controller.SelectAll;
  toDate:=GetDD(cdsDtl,'生产日期');
  if SelDateDlg(toDate)=False then Exit;    //选择日期
  Mark:=cdsDtl.GetBookmark;
  View1.BeginUpdate;
  try
    for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
      sID:=toS(toI(View1.Controller.SelectedRows[Idx].Values[Kdx]));
      if cdsDtl.Locate('ID',sID,[])=True then begin
        SampleData(cdsDtl,'生产日期',toDate,True);
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      end;
    end;
    if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark);
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCTDmxPrt.btnToNextClick(Sender: TObject);
begin
  inherited;
  try
    if Modi then SaveCurData;  //保存当前数据
  except
  end;
  if not MainDt.Eof then begin
    MainDt.Next;
    OpenData;
  end;
  if MainDt.Eof then begin
    btnToPrev.Enabled := True;
    btnToNext.Enabled := False;
  end;
end;

procedure TFrmCTDmxPrt.btnToPrevClick(Sender: TObject);
begin
  inherited;
  try
    if Modi then SaveCurData;  //保存当前数据
  except
  end;
  if not MainDt.Bof then begin
    MainDt.Prior;
    OpenData;
  end;
  if MainDt.Bof then begin
    btnToPrev.Enabled := False;
    btnToNext.Enabled := True;
  end;
end;

procedure TFrmCTDmxPrt.cdsDtlAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmCTDmxPrt.cdsDtlCalcFields(DataSet: TDataSet);
begin
  inherited;
  if DataSet.Active=False then Exit;
  if DataSet.FindField(EdtFld)=nil then Exit;
  if DataSet.FindField('次品')=nil then Exit;
  if DataSet.FindField('检验合格数')=nil then Exit;
  with DataSet do begin
    if (FieldByName(EdtFld).AsFloat - FieldByName('次品').AsFloat)<>0 then begin
      FieldByName('检验合格数').AsFloat := FieldByName(EdtFld).AsFloat - FieldByName('次品').AsFloat;
    end;
  end;
end;

function TFrmCTDmxPrt.GetCurFac: string;     //返回当前的工厂名称
var
  sFac:string;
  Pat:Integer;
begin
  sFac:='';
  if cxTab1.TabIndex<>-1 then begin
    sFac:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  end;
  Pat:=Pos('(',sFac);
  if Pat>0 then begin
    sFac:=Trim(Copy(sFac,1,Pat-1));
  end;
  Result:=sFac;
end;

function TFrmCTDmxPrt.GetNextXHNo(XhLen: Integer=4;XHFld:string='序号'): string;
var
  Qry:TADOQuery;
  sMaxXH,sXH:string;
  vXh:Integer;
begin
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := cdsDtl.Connection;
    Qry.Clone(cdsDtl);
    sMaxXH:='';
    Qry.First;
    while not Qry.Eof do begin
      sXH:= Trim(Qry.FieldByName(XHFld).AsString);
      if sXH>sMaxXH then sMaxXH := sXH;
      Qry.Next;
    end;
    Qry.Close;
    vXh := StrToIntDef(sMaxXH,0);
    sMaxXH := LeftWith0(vXh+1,XhLen);
    Result := sMaxXH;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCTDmxPrt.InitCxTab1;    //刷新CxTab1
var
  Kdx,iSL,allSL:Integer;
  sFac,GxMc,FromID:string;
  Qry:TADOQuery;
begin
  FreshComboBox(FList,'F_车间员工表','工厂','工厂>SPACE(0)');
  if PBindFac>'' then begin
    if FList.IndexOf(PBindFac)<>-1 then begin
      FList.Delete(FList.IndexOf(PBindFac));
      FList.Insert(0,PBindFac);  //将PBindFac置顶
    end;
  end;
  cxTab1.Tabs.Clear;
  cxTab1.Tabs.AddStrings(FList);
  TcxComboBoxProperties(View1Fac.Properties).Items.Assign(FList);

  FromID:=GetSS(MainDt,'ID');
  GxMc:=StringReplace(EdtFld,'数','',[]);
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT 生产工厂,工序名称,SUM(ISNULL(报工数量,0)) AS 报工数量 ');
    Qry.SQL.Add('  FROM 生产传递单明细_生产 ');
    Qry.SQL.Add('WHERE FROM_ID='+FromID);
    Qry.SQL.Add('  AND 工序名称='+addYH(GxMC) );
    Qry.SQL.Add('GROUP BY 生产工厂,工序名称 ');
    try
      Qry.Open;
      Qry.First;
      allSL:=0;
      while not Qry.Eof do begin
        sFac:=GetSS(Qry,'生产工厂');
        iSL:=GetII(Qry,'报工数量');
        allSL:=allSL+iSL;
        Kdx:=cxTab1.Tabs.IndexOf(sFac);
        if Kdx=-1 then Kdx:=cxTab1.Tabs.Add(sFac);
        cxTab1.Tabs[Kdx].Caption:=Format('%s (%d)',[sFac,iSL]);
        if FList.IndexOf(sFac)<>-1 then FList.Delete(FList.IndexOf(sFac));
        Qry.Next;
      end;
      GxsBox.Text := IntToStr(allSL);
      Qry.Close;
      if FList.Count>0 then begin   //余下的
        for Kdx:=0 to FList.Count-1 do begin
          sFac:=FList.Strings[Kdx];
          if cxTab1.Tabs.IndexOf(sFac)<>-1 then begin
            cxTab1.Tabs[cxTab1.Tabs.IndexOf(sFac)].Caption:=Format('%s (%d)',[sFac,0]);
          end;
        end;
      end;
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
    cxTab1.TabIndex:=0;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCTDmxPrt.InitGXMans;    //刷新工序员工列表并增加空白员工数据
var
  sFac,GxMc,sMan,Cond1,Cond2,Cond3,manFac:string;
  Pat:Integer;
  GxMans:TStrings;
  QMan:TADOQuery;
begin
  GxMc:=StringReplace(EdtFld,'数','',[]);    //工序名称
  if cxTab1.Tabs.Count=0 then Exit;
  if cxTab1.TabIndex=-1 then cxTab1.TabIndex:=0;
  sFac:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  Pat:=Pos('(',sFac);
  if Pat>0 then begin
    sFac:=Trim(Copy(sFac,1,Pat-1));
  end;
  GxMans:=TStringList.Create;
  QMan:=CreateAdoQ();
  try
    Cond1:='';Cond2:='';Cond3:='';
    if sFac>'' then begin
      Cond1:=Format('工厂=''%s'' And ',[sFac]);
      Cond2:=Format('工厂=''%s'' And ',[sFac]);
      Cond3:=Format('工厂=''%s'' And ',[sFac]);
    end;
    Cond1:=Cond1+Format('CHARINDEX(''、%s、'', ''、'' + LTRIM(RTRIM(工序)) + ''、'') > 0 ',[GxMC]);
    Cond2:=Cond2+Format('CHARINDEX(''、%s、'', ''、'' + LTRIM(RTRIM(工序)) + ''、'') > 0 ',['检验']);
    Cond3:=Cond3+Format('CHARINDEX(''、%s、'', ''、'' + LTRIM(RTRIM(工序)) + ''、'') > 0 ',['验扣']);
    QMan.SQL.Text:='SELECT * FROM F_车间员工表 ';
    QMan.SQL.Add('WHERE '+Cond1);
    QMan.SQL.Add('  AND 员工姓名>SPACE(0) ');
    CopyTo(QMan.SQL.Text);
    QMan.Open;
    QMan.First;
    while not QMan.Eof do begin
      sMan:=GetSS(QMan,'员工姓名');
      GxMans.Add(sMan);
      cdsDtl.Append;
      manFac:=Getss(QMan,'工厂');
      SampleData(cdsDtl,'生产工厂',manFac);
      SampleData(cdsDtl,'生产部门',QMan,'所属部门');
      SampleData(cdsDtl,'生产人员',QMan,'员工姓名');
      SampleData(cdsDtl,'工序名称',QMan,'工序');
      SampleData(cdsDtl,'报工人员',PUserName);
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      QMan.Next;
    end;
    cdsDtl.First;
    QMan.Close;
    TcxComboBoxProperties(View1MAN.Properties).Items.Assign(GxMans);
    FreshComboBox(TcxComboBoxProperties(View1ChkMan.Properties).Items,'F_车间员工表','员工姓名',Cond2); //工序 LIKE '%检验%'
    FreshComboBox(TcxComboBoxProperties(View1YKMan.Properties).Items,'F_车间员工表','员工姓名',Cond3);  //工序 LIKE '%验扣%'
  finally
    QMan.Free;
    GxMans.Free;
  end;
end;

procedure TFrmCTDmxPrt.InitGxTimer1Timer(Sender: TObject);
begin
  inherited;
  MsgPnl.ShowPnlCenter();
  View1.BeginUpdate;
  try
    InitGxTimer1.Enabled:=False;
    InitGXMans;   //添加当前工序可用的员工列表
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl();
  end;
end;

procedure TFrmCTDmxPrt.cdsDtlNewRecord(DataSet: TDataSet);
var
  SysID,sXH,sGX,sFac:string;
begin
  if Assigned(MainDt)=False then raise Exception.Create('数据对象不能访问！');
  if MainDt.Active=False then raise Exception.Create('数据对象没有打开。');
  inherited;
  sXH := LeftWith0(cdsDtl.RecordCount+1,4);    //GetNextXHNo(4,'项号');
  sGX:= StringReplace(EdtFld,'数','',[]);
  SysID := GetSS(MainDt,'生产传递单号')+'-'+SearchPY(sGX)+'-'+sXH+'-'+formatdatetime('yymmddhhnnsszzz',Now);;
  SampleData(cdsDtl,'SysID',SysID);
  SampleData(cdsDtl,'项号',sXH);
  SampleData(cdsDtl,'LDUUID',MainDt,'UUID');
  SampleData(cdsDtl,'FROM_ID',MainDt,'ID');
  SampleData(cdsDtl,'Edit_Date',Now,True);
  SampleData(cdsDtl,'订单号',MainDt,'订单号');
  SampleData(cdsDtl,'生产传递单号',MainDt,'生产传递单号');
  SampleData(cdsDtl,'序号',MainDt,'序号');

  SampleData(cdsDtl,'产品编号',MainDt,'产品编号');
  SampleData(cdsDtl,'花型中文名称',MainDt,'花型中文名称');
  SampleData(cdsDtl,'产品规格',MainDt,'产品规格');
  SampleData(cdsDtl,'颜色',MainDt,'颜色');
  SampleData(cdsDtl,'生产日期',Date-1,True);
  SampleData(cdsDtl,'工序名称',sGX);
  SampleData(cdsDtl,'报工人员',PuserName);
  sFac:=GetCurFac;    //当前工厂
  SampleData(cdsDtl,'生产工厂',sFac);  //当前工厂
  SampleData(cdsDtl,'生产码','人工-'+GetUUID);
end;

procedure TFrmCTDmxPrt.cxTab1Change(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmCTDmxPrt.ExitBtnClick(Sender: TObject);
begin
//  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmCTDmxPrt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then begin
    case MessageYesNo('数据已经修改，需要保存数据吗？') of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    end;
  end;
  inherited;
end;

procedure TFrmCTDmxPrt.FormDestroy(Sender: TObject);
begin
  if Assigned(SlField) then SlField.Free;
  if Assigned(GsField) then GsField.Free;
  inherited;
end;

procedure TFrmCTDmxPrt.OpenData;  //打开数据
var
  FromID,sGX,GSFld,LikeDDH:string;
  sFac,sCond:string;
begin
  View1.BeginUpdate;
  MsgPnl.ShowPnlCenter();
  try
    if Modi and cdsDtl.Active then begin
      SaveCurData;  //保存当前数据
    end;
    if cdsDtl.Active then cdsDtl.Close;    
    sFac:=GetCurFac;  //当前工厂名称
    sGX := StringReplace(EdtFld,'数','',[]);    //工序名称
    GSFld := sGX+'工时';
    if cdsDtl.FindField(EdtFld)=nil then begin
      SlField := TFloatField.Create(Self);
      SlField.FieldKind := fkData;
      SlField.FieldName := EdtFld;
      SlField.DataSet := cdsDtl;
    end;
    if cdsDtl.FindField(GSFld)=nil then begin
      GsField := TFloatField.Create(Self);
      GsField.FieldKind := fkData;
      GsField.FieldName := GSFld;
      GsField.DataSet := cdsDtl;
    end;

    BtnAddRow.Enabled := False;
    BtnDelRow.Enabled := False;
    btnRQ.Enabled := False;

    if Assigned(MainDt) and MainDt.Active then begin
      DDHBox.Text := GetSS(MainDt,'订单号');
      HXZWMCBOX.Text := GetSS(MainDt,'花型中文名称');
      CPGGBox.Text := GetSS(MainDt,'产品规格');
      ColorBox.Text := GetSS(MainDt,'颜色');

      if GetFF(MainDt,EdtFld)<>StrToFloatDef(GxsBox.Text,0) then begin
        LikeDDH:=GetSS(MainDt,'订单号');
        ReCalcCTDBGTotal(LikeDDH);  //重新计算传递单报工合计数
      end;

      FromID := GetSS(MainDt,'ID');
      sCond:=Format('From_ID=%s and %s<>0 and ISNULL(生产工厂,SPACE(0))=''%s''',[FromID,EdtFld,sFac]);
      ReplaceSQLSet(cdsDtl,sCond);
      try
        cdsDtl.Open;
        InitGxTimer1.Enabled:=True;
        View1SL.DataBinding.FieldName := EdtFld;
        View1GS.DataBinding.FieldName := GSFld;
        Self.Caption := Format('生产记录 ID:(%s) 当前工序 <%s> ',[FromID,sGX]);
        BtnAddRow.Enabled := True;
        BtnDelRow.Enabled := True;
        btnRQ.Enabled := True;
      except
        CopyTo(cdsDtl.SQL.Text);
        ShowADOCError();
      end;
    end;
    cdsDtl.First;
    Modi := False;
  finally
    View1.EndUpdate;
    MsgPnl.HidePnl();
  end;
end;

procedure TFrmCTDmxPrt.OpenTimerTimer(Sender: TObject);
begin
//  inherited;
  OpenTimer.Enabled := False;
  InitCxTab1;  //刷新CxTab1
  OpenData;  //打开数据
end;

procedure TFrmCTDmxPrt.AutoAddJYManData(JYMan,sGx: string);    //自动追加检验人员的数据
var
  cdsJY:TAdoQuery;
  SysID,sXH,ss,FromID,UUID:string;
  AllJYsl:Double;
begin
  if sGx='' then begin
    MessageError('工序名称为空,不允许操作!');
    Exit;
  end;
  if SameText(sGx+'数',edtFld)=True then begin
    MessageError(sGx+'工序时，不允许重复检验人员列，请直接输入在生产人员列！');
    Exit;
  end;

  if GetFF(cdsDtl,'标记')=1 then begin
    Exit;   //如果标记=1，则说明数据已被使用，不允许再做追加操作
  end;

  sXH := GetNextXHNo(4,'项号');
  ss:= StringReplace(EdtFld,'数','',[]);
  ss:=SearchPY(ss);  //拼音首写字母
  SysID := GetSS(MainDt,'生产传递单号')+'-'+ss+'-'+sXH+'-'+formatdatetime('yymmddhhnnsszzz',Now)+'-A';
  UUID := GetSS(MainDt,'UUID');
  if UUID='' then begin
    UUID:=Format('%s-%s',[GetSS(MainDt,'生产传递单号'),GetSS(MainDt,'序号')]);
    SampleData(MainDt,'UUID',UUID);
    try
      if MainDt.State in [dsInsert,dsEdit] then MainDt.Post;
    except on E: Exception do
      ShowADOCError('重置UUID失败:');
    end;
  end;

  cdsJY := CreateAdoQ(ltOptimistic);
  cdsJY.SQL.Text := 'Select * From 生产传递单明细_生产 ';
  cdsJY.SQL.Add('Where ID=0 ');
  try
    cdsJY.Open;
    cdsJY.Append;
    CopyRecord(cdsDtl,cdsJY,'生产码,ID');
    SampleData(cdsJY,'生产码','人工'+sGX+'-'+GETUUID);
    SampleData(cdsJY,'报工人员',PuserName);
    SampleData(cdsJY,'生产工厂',GetCurFac);  //获取默认工厂);
    SampleData(cdsJY,'报工数量',cdsJY,EdtFld);

    SampleData(cdsJY,'生产部门',sGx);
    SampleData(cdsJY,'工序名称',sGx);   //'检验'
    SampleData(cdsJY,'LDUUID',UUID);
    SampleData(cdsJY,'SysID',SysID);
    SampleData(cdsJY,'项号',sXH);
    SampleData(cdsJY,'FROM_ID',MainDt,'ID');
    SampleData(cdsJY,'Edit_Date',Now,True);
    SampleData(cdsJY,sGX+'数',cdsJY,EdtFld);
    SampleData(cdsJY,'生产人员',JYMan);
    SampleData(cdsJY,EdtFld,0);   //原数量清0
    SampleData(cdsJY,GSFld,0);    //原工时清0
    cdsJY.Post;
    cdsJY.Close;

    SampleData(cdsDtl,'标记',1);

    FromID:=GetSS(cdsDtl,'FROM_ID');
    cdsJY.SQL.Clear;
    cdsJY.SQL.Add('Select SUM(ISNULL('+sGX+'数,0)) as allJY From 生产传递单明细_生产 ');
    cdsJY.SQL.Add('Where FROM_ID='+addYH(FromID));
    cdsJY.Open;
    AllJYsl := GetFF(cdsJY,'allJY');
    SampleData(MainDt,sGx+'数',AllJYsl);
    cdsJY.Close;
  finally
    cdsJY.Free;
  end;
end;

procedure GetFromIDSumSL(FromID:Integer;gxsFld:string;out gxSL,jySL,ykSL:Integer);
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT FROM_ID,SUM(ISNULL(#GFLD#,0)) AS #GFLD#, ');
    Qry.SQL.Add('       SUM(ISNULL(检验数,0)) AS 检验数, ');
    Qry.SQL.Add('       SUM(ISNULL(验扣数,0)) AS 验扣数 ');
    Qry.SQL.Add('FROM 生产传递单明细_生产 ');
    Qry.SQL.Add('Where From_ID='+Inttostr(FromID));
    Qry.SQL.Add('GROUP BY From_ID ');
    Qry.SQL.Text:=StringReplace(Qry.SQL.Text,'#GFLD#',gxsFld,[rfReplaceAll, rfIgnoreCase]);
    try
      Qry.Open;
      gxSL:=GetII(Qry,gxsFld);
      jySL:=GetII(Qry,'检验数');
      ykSL:=GetII(Qry,'验扣数');
      Qry.Close;
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    Qry.Free;
  end;
end;


procedure TFrmCTDmxPrt.SaveCurData;  //保存当前数据
var
  AllSL,SL:Double;
  JYMan,YKMan:string;  //检验人员
  FromID,gxSL,jySL,ykSL:Integer;
begin
  try
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      SL := GetFF(cdsDtl,EdtFld);
      if SL=0 then begin
        cdsDtl.Delete;  //删除无效的行
        Continue;
      end else begin
        SampleData(cdsDtl,'报工数量',SL);
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      end;
      cdsDtl.Next;
    end;
    AllSL := 0;
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      SL := GetFF(cdsDtl,EdtFld);
      AllSL := AllSL + SL;
      JYMan := GetSS(cdsDtl,'检验人员');
      YKMan := GetSS(cdsDtl,'验扣人员');
      if Trim(JYMan)<>'' then begin
        AutoAddJYManData(JYMan,'检验'); //自动追加检验人员的数据
      end;
      if Trim(YKMan)<>'' then begin
        AutoAddJYManData(YKMan,'验扣'); //自动追加验扣人员的数据
      end;
      cdsDtl.Next;
    end;
    cdsDtl.First;
    SaveDataSet(cdsDtl);

    FromID:=GetII(MainDt,'ID');
    GetFromIDSumSL(FromID,EdtFld,gxSL,jySL,ykSL);
    SampleData(MainDt,EdtFld,gxSL);
    SampleData(MainDt,'检验数',jySL);
    SampleData(MainDt,'验扣数',ykSL);
    if MainDt.State in [dsInsert,dsEdit] then MainDt.Post;
    Modi := False;
  except on E: Exception do
    MessageError(E.Message);
  end;
end;

procedure TFrmCTDmxPrt.SaveBtnClick(Sender: TObject);
begin
  try
    SaveCurData;  //保存当前数据
  except
  end;
  ModalResult := mrOk;
end;

procedure TFrmCTDmxPrt.SetEdtFld(const Value: string);
var
  GXFld:string;
begin
  GXFld := StringReplace(Value,'数','',[]);
  GSFld := GXFld+'工时';
  if FEdtFld<>Value then FEdtFld := Value;
  LblGxs.Caption:=Value;
end;

procedure TFrmCTDmxPrt.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  end;
  if FModi<>Value then FModi:= Value;
end;

procedure TFrmCTDmxPrt.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  vv:Variant;
  vDate:TDateTime;
begin
  inherited;
  Kdx := View1.GetItemIndex('Edit_Date');
  if Kdx=-1 then Exit;
  vv := AViewInfo.GridRecord.Values[Kdx];
  vDate := VarToDateTime(vv);
  if FormatDateTime('yyyymmdd',vDate)<>FormatDateTime('yyyymmdd',Date) then begin
    if AViewInfo.Selected then begin
      ACanvas.Brush.Color := clSkyBlue;
    end else begin
      ACanvas.Brush.Color := clBtnFace;
    end;
    ACanvas.Font.Color := clBlack;
  end;
end;

procedure TFrmCTDmxPrt.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Kdx,Kdx2:Integer;  // ,Kdx3
  Bj:Double;
begin
  inherited;
  Kdx := View1.GetItemIndex('检验人员');
  Kdx2 := View1.GetItemIndex('标记');
  if (Kdx<>-1) and (Kdx2<>-1) then begin
    Bj := VariantAsNumber(View1.Controller.FocusedRow.Values[Kdx2]);
    if Bj=1 then begin   //如果已被标记，则只读 
      AAllow := False;
    end;
  end;
//  Kdx3:=View1.GetItemIndex('报工人员');
//  if (Kdx3<>-1) and AAllow then begin
//    bgMan:=tos(View1.Controller.FocusedRow.Values[Kdx3]);
//    if bgMan<>PuserName then begin
////      AAllow:=False;
//    end;
//  end;
end;

procedure TFrmCTDmxPrt.View1GSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv,vH:Double;
begin
  inherited;
  vv:=VariantAsNumber(DisplayValue);
  vH:=vv;
  if vv>12 then begin     //输入的分钟
    vH:= RoundFloat(vv/60,2);   //分钟转换为小时
    DisplayValue := vH;
  end;
  SampleData(cdsDtl,GSFld,vH);
end;

procedure TFrmCTDmxPrt.View1MANPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sName,sDept,GXFld,sFac,sCond:string;
begin
  sFac:=GetCurFac();  //当前工厂
  GXFld:=EdtFld;
  GXFld:=StringReplace(GXFld,'数','',[]);
  sName:=VarToStr(DisplayValue);
  SampleData(cdsDtl,'生产人员',sName);
  sCond:=Format('工厂=''%s'' and 员工姓名=''%s'' AND 工序=''%s''',[sFac,sName,GXFld]);
  sDept:=GetFldValue('F_员工码表','所属部门',sCond);       //,员工姓名,工序
  if sDept='' then begin
    sCond:=Format('员工姓名=''%s''',[sName]);
    sDept:=GetFldValue('F_员工码表','所属部门',sCond);
  end;
  SampleData(cdsDtl,'生产部门',sDept);
end;

end.
