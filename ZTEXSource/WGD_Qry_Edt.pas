unit WGD_Qry_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxGraphics,
  cxButtonEdit, Buttons, cxStyles, cxInplaceContainer, cxVGrid, cxDBVGrid,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxMRUEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, ADODB, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TFrmWGDQryEdt = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlHdr: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    TJMCBox: TcxComboBox;
    Label4: TLabel;
    CPMCBox: TcxComboBox;
    Label5: TLabel;
    Label6: TLabel;
    WGGXBox: TcxComboBox;
    Label8: TLabel;
    WGRYBox: TcxComboBox;
    SeeBtn: TSpeedButton;
    saveBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    HdrGrid: TcxDBVerticalGrid;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cdsDtl: TADOQuery;
    dsDtl: TDataSource;
    MsgPnl: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1HXZWMC: TcxGridDBColumn;
    View1WGBM: TcxGridDBColumn;
    View1WGRY: TcxGridDBColumn;
    View1WGSL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1TJPM: TcxGridDBColumn;
    Level1: TcxGridLevel;
    RowWGDH: TcxDBEditorRow;
    RowRQ: TcxDBEditorRow;
    RowZDY: TcxDBEditorRow;
    FldBox: TcxComboBox;
    FldValueBox: TcxComboBox;
    OpenTimer: TTimer;
    cdsDDH: TADOQuery;
    dsDDH: TDataSource;
    DDHBox: TcxLookupComboBox;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1GJ: TcxGridDBColumn;
    procedure SeeBtnClick(Sender: TObject);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure cdsDtlAfterEdit(DataSet: TDataSet);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure View1DDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1GXPropertiesCloseUp(Sender: TObject);
    procedure View1KHCPBHPropertiesCloseUp(Sender: TObject);
    procedure View1KHCPBHPropertiesPopup(Sender: TObject);
    procedure View1KHCPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HXZWMCPropertiesCloseUp(Sender: TObject);
    procedure View1WGBMPropertiesCloseUp(Sender: TObject);
    procedure View1WGBMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1WGSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ExitBtnClick(Sender: TObject);
    procedure saveBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FldBoxPropertiesCloseUp(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure DDHBoxPropertiesCloseUp(Sender: TObject);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FOldWGDH:string;
    FModi:Boolean;
    procedure OpenData;  //打开数据
    procedure OpenMData(WGDH:string='');  //打开完工单主表的数据
    procedure SetModi(const Value:Boolean);

    procedure FreshCPMC(DDH:string='');  //根据订单号从订单工价表刷新产品名称
    procedure FreshKHCPBH(DDH:string='');  //根据订单号刷新客户产品编号
    procedure FreshHXZWMC(DDH:string=''); //根据订单号刷新花型中文名称列表
    procedure FreshWGRY(WGBM:string=''); //根据完工部门刷新完工人员列表
    procedure ValidGx(sGX:string);       //根据工序设置完工部门
    procedure ValidKhcpBh(KhcpBh:String);  //导入与客户产品编号有关的数据
    procedure VaildHXZWMC(hxzwmc:string); //关联花型其他信息

    procedure FreshMxFld;  //刷新明细字段列表
    procedure FreshItemByDDH(sDDH:string);  //根据订单号刷新下拉列表项目
  public
    { Public declarations }
    AutoOpenData:Boolean;
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmWGDQryEdt: TFrmWGDQryEdt;

implementation

uses Sv_Data, Values, MyPublic, DsetOpr, DateUtils, WGD_Edt_Frm;

{$R *.dfm}

procedure TFrmWGDQryEdt.SetModi(const Value: Boolean);
begin
  saveBtn.Enabled := Value;
  if Value=False then begin
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmWGDQryEdt.VaildHXZWMC(hxzwmc: string);
var
  Qry:TADOQuery;
  DDH:string;
begin
  DDH := GetSS(cdsDtl,'订单号');
  if DDH='' then Exit;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 客户产品编号,花型中文名称,产品规格 From 生产传递单明细View ');
    Qry.SQL.add('Where 订单号='+addYH(DDH));
    Qry.SQL.add('  and 花型中文名称='+addYH(hxzwmc));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      DsetOpr.SampleData(cdsDtl,'客户产品编号',Qry,'客户产品编号');
      DsetOpr.SampleData(cdsDtl,'花型中文名称',Qry,'花型中文名称');
      DsetOpr.SampleData(cdsDtl,'产品规格',Qry,'产品规格');
    end;
    Qry.Close;
  Finally
    Qry.Free;
  End;

end;

procedure TFrmWGDQryEdt.ValidGx(sGX: string);
var
  Qry:TADOQuery;
  sBM,sMan:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Text := 'Select * From F_车间工序';
    Qry.SQL.Add('Where 工序名称='+addYH(sGX));
    Qry.Open;
    sBM := GetSS(Qry,'所属部门');
    sMan := '';
    if sBM<>'' then begin
      DsetOpr.SampleData(cdsDtl,'完工部门',sBM);
      FreshWGRY(sBM);
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    end;
    if sMan<>'' then begin
      DsetOpr.SampleData(cdsDtl,'完工人员',sMan);
    end;
  finally
    Qry.Free;
  end;

end;

procedure TFrmWGDQryEdt.ValidKhcpBh(KhcpBh: String);
var
  Qry:TADOQuery;
  DDH:string;
begin
  DDH := GetSS(cdsDtl,'订单号');
  if DDH='' then Exit;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 客户产品编号,花型中文名称,产品规格 From 生产传递单明细View ');
    Qry.SQL.add('Where 订单号='+addYH(DDH));
    Qry.SQL.add('  and 客户产品编号='+addYH(KhcpBh));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      DsetOpr.SampleData(cdsDtl,'客户产品编号',Qry,'客户产品编号');
      DsetOpr.SampleData(cdsDtl,'花型中文名称',Qry,'花型中文名称');
      DsetOpr.SampleData(cdsDtl,'产品规格',Qry,'产品规格');
    end;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmWGDQryEdt.View1DblClick(Sender: TObject);
var
  Wgdh:string;
begin
  inherited;
  Wgdh := GetSS(cdsDtl,'完工单号');
  OpenWGDEdt(Wgdh,cdsMain);
end;

procedure TFrmWGDQryEdt.View1DDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,KhcpBh:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在!';
    Error := True;
    Exit;
  end;
  DsetOpr.SampleData(cdsDtl,'订单号',DDH);
  FreshCPMC(DDH);  //根据订单号从订单工价表刷新产品名称
  FreshKHCPBH(DDH);  //根据订单号刷新客户产品编号
  FreshHXZWMC(DDH);  //根据订单号刷新花型中文名称
  KhcpBh := GetSS(cdsDtl,'客户产品编号');
  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWGDQryEdt.View1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if Assigned(AFocusedRecord)=False then Exit;
  OpenMData;
  FreshCPMC();  //根据订单号从订单工价表刷新产品名称
  FreshKHCPBH();  //根据订单号刷新客户产品编号
  FreshHXZWMC(); //根据订单号刷新花型中文名称列表
  FreshWGRY();
end;

procedure TFrmWGDQryEdt.View1GXPropertiesCloseUp(Sender: TObject);
var
  sGX:string;
begin
  inherited;
  sGX := (Sender as TcxCustomTextEdit).Text;
  DsetOpr.SampleData(cdsDtl,'工序',sGX);
  ValidGx(sGX);
end;

procedure TFrmWGDQryEdt.View1HXZWMCPropertiesCloseUp(Sender: TObject);
var
  hxzwmc:string;
begin
  inherited;
  hxzwmc := (Sender as TcxCustomTextEdit).Text;
  if hxzwmc='' then Exit;
  VaildHXZWMC(hxzwmc); //关联花型其他信息
end;

procedure TFrmWGDQryEdt.View1KHCPBHPropertiesCloseUp(Sender: TObject);
var
  KhcpBh:String;
begin
  inherited;
  KhcpBh := (Sender as TcxCustomTextEdit).Text;
  if KhcpBh='' then Exit;
  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWGDQryEdt.View1KHCPBHPropertiesPopup(Sender: TObject);
begin
  inherited;
  if TcxComboBoxProperties(View1KHCPBH.Properties).Items.Count=0 then begin
    FreshKHCPBH();
  end;
end;

procedure TFrmWGDQryEdt.View1KHCPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhcpBh:string;
begin
  inherited;
  KhcpBh := VarToStr(DisplayValue);
  if KhcpBh='' then Exit;

  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWGDQryEdt.View1WGBMPropertiesCloseUp(Sender: TObject);
var
  WGBM:string;
begin
  inherited;
  WGBM := (Sender as TcxComboBox).Text ;
  FreshWGRY(WGBM);
end;

procedure TFrmWGDQryEdt.View1WGBMPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  WGBM:string;
begin
  inherited;
  WGBM := VarToStr(DisplayValue);
  FreshWGRY(WGBM);
end;

procedure TFrmWGDQryEdt.View1WGSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '完工数量';
  vv:= VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  DsetOpr.SampleData(cdsDtl,'金额','完工数量','工价',2,'*');
end;

procedure TFrmWGDQryEdt.cdsDtlAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmWGDQryEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
  OpenMData;
end;

procedure TFrmWGDQryEdt.DDHBoxPropertiesCloseUp(Sender: TObject);
var
  sDDH:string;
begin
  inherited;
  sDDH := Trim(DDHBox.Text);
  if sDDH='' then Exit;
  FreshItemByDDH(sDDH);  //根据订单号刷新下拉列表项目
  OpenData;
end;

procedure TFrmWGDQryEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sDDH:string;
begin
  inherited;
  sDDH := VarToStrDef(DisplayValue,'');
  FreshItemByDDH(sDDH);  //根据订单号刷新下拉列表项目
end;

procedure TFrmWGDQryEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmWGDQryEdt.FldBoxPropertiesCloseUp(Sender: TObject);
var
  sFld,Cond:String;
begin
  inherited;
  sFld := Trim(FldBox.Text);
  if sFld='' then Exit;
  Cond := Trim(DDHBox.Text);
  if Cond<>'' then Cond := '订单号='+addYH(Cond);
  FreshComboBox(TcxComboBoxProperties(FldValueBox.Properties).Items,'完工单明细',sFld,Cond);
end;

procedure TFrmWGDQryEdt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if Modi then begin
    Case MessageYesCancel('数据已经修改,需要保存数据吗?') of
      mrYes: saveBtn.Click;
      mrCancel: CanClose := False;
    End;
  end;
end;

procedure TFrmWGDQryEdt.FreshCPMC(DDH: string);
begin
  FreshComboBox(TcxMRUEditProperties(View1CPMC.Properties).LookupItems,'工价明细表View','产品名称','订单号='+addYH(DDH));
end;

procedure TFrmWGDQryEdt.FreshHXZWMC(DDH: string);
begin
  if DDH='' then DDH := GetSS(cdsDtl,'订单号','',False);
  if DDH='' then Exit;
  DSQL.Clear;
  DSQL.Add('Select DISTINCT 花型中文名称 From 生产传递单明细 Dtl ');
  DSQL.Add('Left Join 生产传递单 Hdr On Hdr.生产传递单号=Dtl.生产传递单号 ');
  DSQL.Add('Where Hdr.订单号='+addYH(DDH));
  FreshComboBox(View1HXZWMC,DSQL.Text,'花型中文名称');
end;

procedure TFrmWGDQryEdt.FreshItemByDDH(sDDH: string);  //根据订单号刷新下拉列表项目
var
  Qry:TADOQuery;
  tjpm,cpmc,gx:string;  // cpgg
begin

  if sDDH<>'' then begin
    Qry := TADOQuery.Create(Self);
    Qry.Connection := SvData.ADOC;
    try
      Qry.SQL.Add('Select Hdr.订单号,Dtl.统计品名,产品名称,产品规格,工序 From 工价明细表 Dtl ');
      Qry.SQL.Add('Left Join 工价主表 Hdr On Hdr.工价单号=Dtl.工价单号 ');
      Qry.SQL.Add('Where (1=1) ');
      if sDDH<>'' then begin
        Qry.SQL.Add('  and Hdr.订单号='+ AddYH(sDDH));
      end;
      TJMCBox.Properties.Items.Clear;
      CPMCBox.Properties.Items.Clear;
      WGGXBox.Properties.Items.Clear;
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        tjpm := GetSS(Qry,'统计品名');
        cpmc := GetSS(Qry,'产品名称');   //      cpgg := GetSS(Qry,'产品规格');
        gx   := GetSS(Qry,'工序');
        if (tjpm<>'') and (TJMCBox.Properties.Items.IndexOf(tjpm)=-1) then begin
          TJMCBox.Properties.Items.Add(tjpm);
        end;
        if (cpmc<>'') and (CPMCBox.Properties.Items.IndexOf(cpmc)=-1) then begin
          CPMCBox.Properties.Items.Add(cpmc);
        end;
        if (gx<>'') and (WGGXBox.Properties.Items.IndexOf(gx)=-1) then begin
          WGGXBox.Properties.Items.Add(gx);
        end;
        Qry.Next;
      end;
      Qry.Close;
    finally
      Qry.Free;
    end;
    FreshComboBox(WGRYBox.Properties.Items,'完工单明细','完工人员','订单号='+addYH(sDDH));
  end else begin
    FreshComboBox(WGGXBox.Properties.Items,'F_车间工序','工序名称');
    FreshComboBox(TJMCBox.Properties.Items,'工价明细表','统计品名');
    FreshComboBox(CPMCBox.Properties.Items,'工价明细表','产品名称');
    FreshComboBox(WGRYBox.Properties.Items,'完工单明细','完工人员');
  end;
end;

procedure TFrmWGDQryEdt.FreshKHCPBH(DDH: string);
begin
  if DDH='' then DDH := GetSS(cdsDtl,'订单号');
  if DDH='' then Exit;
  FreshComboBox(View1KHCPBH,'生产传递单View','客户产品编号','订单号='+addYH(DDH));
end;

procedure TFrmWGDQryEdt.FreshMxFld;  //刷新明细字段列表
var
  Qry:TADOQuery;
  Idx:Integer;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Text := 'Select Top 0 * From 完工单明细 ';
    Qry.Open;
    FldBox.Properties.Items.Clear;
    for Idx:= 0 to Qry.FieldCount - 1 do begin
      FldBox.Properties.Items.Add(Qry.Fields[Idx].FieldName);
    end;
    FldBox.ItemIndex := -1;
  finally
    Qry.Free;
  end;   
end;

procedure TFrmWGDQryEdt.FreshWGRY(WGBM: string);
begin
  if WGBM='' then WGBM := GetSS(cdsDtl,'完工部门','',False);
  if WGBM='' then Exit;
//  FreshComboBox(View1WGRY,'F_车间员工表','员工姓名','所属部门='+addYH(WGBM));
  FreshComboBox(View1WGRY,'Sys员工信息表','姓名','所属部门 like '+addYH('%'+WGBM+'%'));
end;

procedure TFrmWGDQryEdt.OpenData;   //打开数据
var
  MSQL:String;
begin
  if cdsDtl.Active then cdsDtl.Close;
  cdsDtl.SQL.Clear;
  cdsDtl.SQL.Add('Select * From 完工单明细 ');
  cdsDtl.SQL.Add('Where (1=1) ');
  if Trim(DDHBox.Text)<>'' then begin
    cdsDtl.SQL.Add(' and 订单号='+addYH(DDHBox.Text) );
  end;
  if Trim(TJMCBox.Text)<>'' then begin
    cdsDtl.SQL.Add(' and 统计品名 Like '+addYH('%'+TJMCBox.Text+'%') );
  end;
  if Trim(CPMCBox.Text)<>'' then begin
    cdsDtl.SQL.Add(' and 产品名称 Like '+addYH('%'+CPMCBox.Text+'%') );
  end;
  if Trim(WGGXBox.Text)<>'' then begin
    cdsDtl.SQL.Add(' and 工序='+addYH(WGGXBox.Text) );
  end;
  if Trim(WGRYBox.Text)<>'' then begin
    cdsDtl.SQL.Add(' and 完工人员 Like '+addYH('%'+WGRYBox.Text+'%') );
  end;
  if (Trim(FldValueBox.Text)<>'') and (FldBox.ItemIndex<>-1) then begin
    cdsDtl.SQL.Add(' and '+ FldBox.Text +' Like '+addYH('%'+FldValueBox.Text+'%') );
  end;
  MSQL :='';
  if YearOf(cxDateEdit1.Date)>1910 then begin
    MSQL :='Convert(varchar(8),日期,112)>='+ AddYH(cxDateEdit1.Date) ;
  end;
  if YearOf(cxDateEdit2.Date)>1910 then begin
    if MSQL<>'' then MSQL := MSQL + ' and ';
    MSQL := MSQL + 'Convert(varchar(8),日期,112)<='+ AddYH(cxDateEdit2.Date) ;
  end;
  if MSQL<>'' then begin
    cdsDtl.SQL.Add('  and 完工单号 in (Select 完工单号 From 完工单 '+'Where '+MSQL +') ' );
  end;
  MsgPnl.ShowPnlCenter;
  try
    try
      cdsDtl.Open;
    except
      CopyTo(cdsDtl.SQL.Text);
      ShowADOCError();
    end;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmWGDQryEdt.OpenMData(WGDH: string);
begin
  if WGDH='' then WGDH := GetSS(cdsDtl,'完工单号','',False);
  if WGDH='' then Exit;
  if FOldWGDH=WGDH then Exit;
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select 完工单号,日期,业务员名称 From 完工单 ' );
  cdsMain.SQL.Add('Where 完工单号='+addYH(WGDH) );
  try
    cdsMain.Open;
    FOldWGDH := WGDH;
  except
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError();
  end;  
end;

procedure TFrmWGDQryEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshItemByDDH('');  //根据订单号刷新下拉列表项目

  cdsDDH.Open;
  FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_车间工序','工序名称','','工序编号');
  FreshComboBox(TcxComboBoxProperties(View1WGBM.Properties).Items,'F_车间工序','所属部门');
  FreshComboBox(TcxComboBoxProperties(View1WGRY.Properties).Items,'Sys员工信息表','姓名');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  FreshMxFld;  //刷新明细字段列表
  if AutoOpenData then OpenData;
end;

procedure TFrmWGDQryEdt.saveBtnClick(Sender: TObject);
begin
  inherited;
  if SaveDataSet(cdsDtl) then begin
    Modi := False;
  end else begin
    raise Exception.Create('保存数据失败!');
  end;
end;

procedure TFrmWGDQryEdt.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

end.
