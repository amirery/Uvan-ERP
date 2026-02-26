unit WGD_Edt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDropDownEdit, cxCurrencyEdit, cxCalendar, cxDBEdit, cxMRUEdit,
  TypePublic, Sign_RSFrame, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmWgdEdt = class(TFrmBaseDtlEdt)
    View1DDH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1WGBM: TcxGridDBColumn;
    View1WGRY: TcxGridDBColumn;
    View1WGSL: TcxGridDBColumn;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    View1SLDW: TcxGridDBColumn;
    View1HXZWMC: TcxGridDBColumn;
    CopyAddBtn: TSpeedButton;
    View1KHCPBH: TcxGridDBColumn;
    View1TJPM: TcxGridDBColumn;
    SaveTimer: TTimer;
    View1GJ: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1DDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1DDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1GJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure View1WGBMPropertiesCloseUp(Sender: TObject);
    procedure View1WGBMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure CopyAddBtnClick(Sender: TObject);
    procedure cdsDtlAfterScroll(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure View1GXPropertiesCloseUp(Sender: TObject);
    procedure InportRecBtnClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure View1KHCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1KHCPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1KHCPBHPropertiesCloseUp(Sender: TObject);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject);
    procedure View1KHCPBHPropertiesPopup(Sender: TObject);
    procedure View1HXZWMCPropertiesCloseUp(Sender: TObject);
    procedure SaveTimerTimer(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    ThisDDH:string;
    procedure DelMoneyColumn;  //删除单价金额相关列
    procedure FreshCPMC(DDH:string='');  //根据订单号从订单工价表刷新产品名称
    procedure FreshKHCPBH(DDH:string='');  //根据订单号刷新客户产品编号
    procedure FreshHXZWMC(DDH:string=''); //根据订单号刷新花型中文名称列表
    procedure FreshWGRY(WGBM:string=''); //根据完工部门刷新完工人员列表
    procedure ValidGx(sGX:string);       //根据工序设置完工部门
    procedure ValidKhcpBh(KhcpBh:String);  //导入与客户产品编号有关的数据
    procedure VaildHXZWMC(hxzwmc:string); //关联花型其他信息

    procedure AddTJPMField;   //临时增加统计品名字段
  public
    { Public declarations }
    procedure OnSetModi(var Value:Boolean); override;
    procedure OpenData(sOpenNo:string); override;   //打开数据
  end;

var
  FrmWgdEdt: TFrmWgdEdt;

procedure OpenWGDEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
function canEditBllByDate(bllDate:TDateTime):Boolean;  //根据日期返回是否可以编辑单据

implementation

uses
  Sv_Data, MyPublic, DsetOpr, Product_New, Sel_Tbl, Sel_CommTbl, Values,
  Show_Error, DateUtils, Sel_DDH;

{$R *.dfm}

procedure OpenWGDEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmWgdEdt := TFrmWgdEdt.Create(Application.MainForm);
  FrmWgdEdt.OpenNo := sOpenNO;
  FrmWgdEdt.BllState := aBllState;
  FrmWgdEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmWgdEdt, Application.MainForm);
end;

function canEditBllByDate(bllDate:TDateTime):Boolean;  //根据日期返回是否可以编辑单据
var
  thisDate:TDateTime;
  thisMon,piroMon,BllMon:string;
  thisDay:Integer;
  canEdit:Boolean;
begin
  //每月7日后不允许修改完工单
  if wgdreadonlyafterdays=0 then wgdreadonlyafterdays := StrToIntDef(Get_Prop('完工单在多少天后只读','10'),10);
  
  thisDate := GetSrvDate;
  piroMon := formatdatetime('yyyymm',GoMonth(thisDate,-1));
  thisMon := formatdatetime('yyyymm',thisDate);
  bllMon := formatdatetime('yyyymm',bllDate);
  canEdit := (bllMon=thisMon);   //如果本月的单据，允许修改

  if bllMon<>thisMon then begin
    if BllMon=piroMon then begin  //如果是上个月的单据
      thisDay := DayOf(thisDate);
      if thisDay <= wgdreadonlyafterdays then begin
        canEdit := True;
      end;
    end;
  end;
  if wgdreadonlyafterdays<=0 then begin
    canEdit := True;     //强制可写
  end;
  Result := canEdit;
end;

procedure TFrmWgdEdt.AddTJPMField;
var
  i:Integer;
begin
  //ADOQuery已打开
   //在数据集打开的情况下新增加一个字段
  with Self.cdsDtl do
  begin
    TDataSetDesigner.Create(Self.cdsDtl);
    try
      Designer.BeginDesign;
      //Keep Old Field
      //保留旧的字段
      Designer.DataSet.Fields.Clear;
      for i := 0 to FieldDefList.Count - 1 do
      begin
        with FieldDefList.FieldDefs[i].CreateField(Self) do
        begin
          DisplayLabel := IntToStr(i);
        end;
      end;

      //Add New Field
      //增加新的字段
      with DB.DefaultFieldClasses[TFieldType(2)].Create(Self) do
      begin
        FieldKind := TFieldKind(1);
        FieldName := 'FieldName' + IntToStr(i + 1);
        Name := 'FieldName1' + IntToStr(i + 1);
        DataSet := Self.cdsDtl;
      end;
      //用于做后续增加字段的标志
      DesignerData := 'Design';
    finally
      Designer.EndDesign;
      Designer.Free;
//      Self.RefreshListBox;
    end;
  end;
end;

procedure TFrmWgdEdt.AppRecBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
//  inherited;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.LockType := ltBatchOptimistic;
    Qry.SQL.Add('Select Top 0 * From '+ DtlTbl );
    Qry.Open;
    Qry.Append;
    CopyRecord(cdsDtl,Qry);
    cdsDtl.Append;
    CopyRecord(Qry,cdsDtl,'序号,完工数量');
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    View1.Controller.ClearSelection;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmWgdEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshHXZWMC();
  FreshWGRY();
  ThisDDH := GetSS(cdsDtl,'订单号');
end;

procedure TFrmWgdEdt.cdsDtlAfterScroll(DataSet: TDataSet);
var
  DDH:string;
begin
  inherited;
  DDH := GetSS(cdsDtl,'订单号');
  if DDH<>'' then ThisDDH := DDH;  
end;

procedure TFrmWgdEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsDtl,'订单号',ThisDDH);
end;

procedure TFrmWgdEdt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  SaveTimer.Enabled := False;
  SaveTimer.Enabled := True;   //重新计时
end;

procedure TFrmWgdEdt.CopyAddBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  inherited;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.LockType := ltBatchOptimistic;
    Qry.SQL.Add('Select Top 0 * From '+ DtlTbl );
    Qry.Open;
    Qry.Append;
    CopyRecord(cdsDtl,Qry);
    cdsDtl.Append;
    CopyRecord(Qry,cdsDtl,'序号');
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    View1.Controller.ClearSelection;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

procedure TFrmWgdEdt.DelMoneyColumn;  //删除单价金额相关列
begin
  Exit;
  if isManager=False then begin
    if View1.GetColumnByFieldName('工价')<>nil then begin
      View1.GetColumnByFieldName('工价').Free;
    end;
    if View1.GetColumnByFieldName('金额')<>nil then begin
      View1.GetColumnByFieldName('金额').Free;
    end;
  end;
end;

procedure TFrmWgdEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='完工单';  //主表名
  DtlTbl:='完工单明细';  //明细表名
  KeyFld:='完工单号';  //主表主键字段名
end;

procedure TFrmWgdEdt.FreshCPMC(DDH: string); //根据订单号从订单工价表刷新产品名称
begin
  FreshComboBox(TcxMRUEditProperties(View1CPMC.Properties).LookupItems,'工价明细表View','产品名称','订单号='+addYH(DDH));
end;

procedure TFrmWgdEdt.FreshHXZWMC(DDH: string);    //根据订单号刷新花型中文名称列表
begin
  if DDH='' then DDH := GetSS(cdsDtl,'订单号','',False);
  if DDH='' then Exit;
  DSQL.Clear;
  DSQL.Add('Select DISTINCT 花型中文名称 From 生产传递单明细 Dtl ');
  DSQL.Add('Left Join 生产传递单 Hdr On Hdr.生产传递单号=Dtl.生产传递单号 ');
  DSQL.Add('Where Hdr.订单号='+addYH(DDH));
  FreshComboBox(View1HXZWMC,DSQL.Text,'花型中文名称');
end;

procedure TFrmWgdEdt.FreshKHCPBH(DDH: string);  //根据订单号刷新客户产品编号
begin
  if DDH='' then DDH := GetSS(cdsDtl,'订单号');
  if DDH='' then Exit;
  FreshComboBox(View1KHCPBH,'生产传递单View','客户产品编号','订单号='+addYH(DDH));
end;

procedure TFrmWgdEdt.FreshWGRY(WGBM: string);   //根据完工部门刷新完工人员列表
begin
  if WGBM='' then WGBM := GetSS(cdsDtl,'完工部门','',False);
  if WGBM='' then Exit;
  FreshComboBox(View1WGRY,'Sys员工信息表','姓名','所属部门 like '+addYH('%'+WGBM+'%'));
end;

procedure TFrmWgdEdt.InportRecBtnClick(Sender: TObject);
var
  DDH,Cond,IDs:string;
  Cnt:Integer;
  Qry:TADOQuery;
begin
  inherited;
  DDH := GetSS(cdsDtl,'订单号');
  if DDH='' then begin
    MessageError('要导入数据,请先输入订单号');
    Exit;
  end;
  Cond := '订单号='+addYH(DDH);
  if DDH='' then Cond := '';
  
  IDs := SelCommTbl('工价明细表View',Cond);
  if IDs='' then Exit;
  View1.Controller.ClearSelection;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 工价明细表View');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 工价单号,序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt>1 then begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');
      DsetOpr.SampleData(cdsDtl,'来源工价单号',Qry,'工价单号');
      DsetOpr.SampleData(cdsDtl,'来源序号',Qry,'序号');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

procedure TFrmWgdEdt.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  DelMoneyColumn;  //删除单价金额相关列
end;

procedure TFrmWgdEdt.OnSetModi(var Value: Boolean);
begin
  if isReadOnly then Value:=False;
  inherited;
end;

procedure TFrmWgdEdt.OpenData(sOpenNo: string);
var
  bllDate:TDateTime;
  canEdit:Boolean;
begin
  inherited;
  //每月7日后不允许修改完工单

  bllDate := cdsMain.FieldByName('日期').AsDateTime;
  canEdit := canEditBllByDate(bllDate);  //根据日期返回是否可以编辑单据

  if canEdit=False then begin
    Self.isReadOnly := True;
    BllState := btReadOnly;
    Self.Caption := '完工单编辑  只读（每月7日后不允许删除或修改完工单）';
  end else begin
    Self.Caption := '完工单编辑';
  end;
end;

procedure TFrmWgdEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_车间工序','工序名称','','工序编号');
  FreshComboBox(TcxComboBoxProperties(View1WGBM.Properties).Items,'F_车间工序','所属部门');
  FreshComboBox(TcxComboBoxProperties(View1WGRY.Properties).Items,'Sys员工信息表','姓名');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
end;

procedure TFrmWgdEdt.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  DelMoneyColumn;  //删除单价金额相关列
end;

procedure TFrmWgdEdt.SaveTimerTimer(Sender: TObject);
begin
  inherited;
  if Modi then begin
    SaveBtn.Click;
  end;
end;

procedure TFrmWgdEdt.ValidGx(sGX: string);    //根据工序设置完工部门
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

procedure TFrmWgdEdt.ValidKhcpBh(KhcpBh: String);  //导入与客户产品编号有关的数据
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

procedure TFrmWgdEdt.VaildHXZWMC(hxzwmc: string); //关联花型其他信息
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

procedure TFrmWgdEdt.View1CPMCPropertiesButtonClick(Sender: TObject);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmWgdEdt.View1DDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  DsetOpr.SampleData(cdsDtl,'订单号',DDH);
end;

procedure TFrmWgdEdt.View1DDHPropertiesValidate(Sender: TObject;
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
  if DDH<>'' then ThisDDH := DDH;
  DsetOpr.SampleData(cdsDtl,'订单号',DDH);
  FreshCPMC(DDH);  //根据订单号从订单工价表刷新产品名称
  FreshKHCPBH(DDH);  //根据订单号刷新客户产品编号
  FreshHXZWMC(DDH);  //根据订单号刷新花型中文名称
  KhcpBh := GetSS(cdsDtl,'客户产品编号');
  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWgdEdt.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if Assigned(AFocusedRecord)=False then Exit;
  FreshCPMC();  //根据订单号从订单工价表刷新产品名称
  FreshKHCPBH();  //根据订单号刷新客户产品编号
  FreshHXZWMC(); //根据订单号刷新花型中文名称列表
  FreshWGRY();
end;

procedure TFrmWgdEdt.View1GJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '工价';
  vv:= VariantAsNumber(DisplayValue);
  DsetOpr.SampleData(cdsDtl,Fld,vv);
  DsetOpr.SampleData(cdsDtl,'金额','完工数量','工价',2,'*');
end;

procedure TFrmWgdEdt.View1GXPropertiesCloseUp(Sender: TObject);
var
  sGX:string;
begin
  inherited;
  sGX := (Sender as TcxCustomTextEdit).Text;
  DsetOpr.SampleData(cdsDtl,'工序',sGX);
  ValidGx(sGX);
end;

procedure TFrmWgdEdt.View1HXZWMCPropertiesCloseUp(Sender: TObject);
var
  hxzwmc:string;
begin
  inherited;
  hxzwmc := (Sender as TcxCustomTextEdit).Text;
  if hxzwmc='' then Exit;
  VaildHXZWMC(hxzwmc); //关联花型其他信息
end;

procedure TFrmWgdEdt.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Fld:String;
  FstValue :Variant;
  Idx,Jdx,Kdx:Integer;
  Clm:TcxGridDBColumn;
begin
  inherited;
  if Key=VK_RETURN then begin
    if View1.Controller.SelectedRowCount<=1 then Exit;
    Clm := (View1.Controller.SelectedColumns[0] as TcxGridDBColumn);
    Jdx := Clm.Index;
    FstValue := View1.Controller.SelectedRows[0].Values[Jdx];
    Fld := Clm.DataBinding.FieldName ;
    for Idx := 0 to View1.Controller.SelectedRowCount -1 do begin
      Kdx := View1.DataController.GetSelectedRowIndex(Idx);
      View1.DataController.FocusedRowIndex := Kdx;
      cdsDtl.Edit;
      cdsDtl.FieldByName(Fld).Value := FstValue;
//      View1.Controller.SelectedRows[Idx].Values[Jdx] := FstValue;
    end;
  end;
end;

procedure TFrmWgdEdt.View1KHCPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH, KhcpBh:string;
begin
  inherited;
  DDH := GetSS(cdsDtl,'订单号');
  ShowError(DDH='','请先输入订单号!');
  KhcpBh := SelTbl('生产传递单明细View','客户产品编号','订单号='+AddYH(DDH));
  DsetOpr.SampleData(cdsDtl,'客户产品编号',KhcpBh);
  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWgdEdt.View1KHCPBHPropertiesCloseUp(Sender: TObject);
var
  KhcpBh:String;
begin
  inherited;
  KhcpBh := (Sender as TcxCustomTextEdit).Text;
  if KhcpBh='' then Exit;
  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWgdEdt.View1KHCPBHPropertiesPopup(Sender: TObject);
begin
  inherited;
  if TcxComboBoxProperties(View1KHCPBH.Properties).Items.Count=0 then begin
    FreshKHCPBH();
  end;
end;

procedure TFrmWgdEdt.View1KHCPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhcpBh:string;
begin
  inherited;
  KhcpBh := VarToStr(DisplayValue);
  if KhcpBh='' then Exit;

  ValidKhcpBh(KhcpBh);  //导入与客户产品编号有关的数据
end;

procedure TFrmWgdEdt.View1SLPropertiesValidate(Sender: TObject;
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

procedure TFrmWgdEdt.View1WGBMPropertiesCloseUp(Sender: TObject);
var
  WGBM:string;
begin
  inherited;
  WGBM := (Sender as TcxComboBox).Text ;
  FreshWGRY(WGBM);
end;

procedure TFrmWgdEdt.View1WGBMPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  WGBM:string;
begin
  inherited;
  WGBM := VarToStr(DisplayValue);
  FreshWGRY(WGBM);
end;

end.
