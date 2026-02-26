Unit CJKLD_Edt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, Sign_RSFrame, cxDBEdit, cxDropDownEdit, TypePublic, cxCalendar;

Type
  TFrmCjkldEdt = Class(TFrmBaseDtlEdt)
    Label2: TLabel;
    BoxZH: TcxDBComboBox;
    Label3: TLabel;
    BoxDDH: TcxDBButtonEdit;
    View1CPBH: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1ZJCC: TcxGridDBColumn;
    View1DDSL: TcxGridDBColumn;
    View1DWYL: TcxGridDBColumn;
    View1CJKDS: TcxGridDBColumn;
    View1JHYL: TcxGridDBColumn;
    View1SJCJS: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1SJLLYL: TcxGridDBColumn;
    View1SJTL: TcxGridDBColumn;
    Label4: TLabel;
    BoxRQ: TcxDBDateEdit;
    View1LJ1: TcxGridDBColumn;
    View1LJ2: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
    Procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure BoxDDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CJKDSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DWYLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JHYLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SJCJSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SJLLYLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
  Private
    { Private declarations }
    procedure CalcLJKDSL;  //计算累计开单数
    function GetOldSL(CtdMxID,tID:Integer;Fld:string):Double;  //计算累计已开单数
  Public
    { Public declarations }
  End;

Var
  FrmCjkldEdt: TFrmCjkldEdt;

Procedure OpenCjkldEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit);

Implementation

Uses
  Sv_Data, MyPublic, Values, Sel_DDH;

{$R *.dfm}

Procedure OpenCjkldEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit);
Begin
  FrmCjkldEdt := TFrmCjkldEdt.Create(Application.MainForm);
  FrmCjkldEdt.OpenNo := sOpenNo;
  FrmCjkldEdt.BllState := aBllState;
  FrmCjkldEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmCjkldEdt, Application.MainForm);
End;

Procedure TFrmCjkldEdt.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH: String;
Begin
  If BoxDDH.Properties.ReadOnly Then
    Exit;
  Inherited;
  DDH := SelDDH('');
  If DDH = '' Then
    Exit;
  SampleData(cdsMain, '订单号', DDH);
End;

Procedure TFrmCjkldEdt.BoxDDHPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  sDDH: String;
Begin
  Inherited;
  sDDH := VarToStr(DisplayValue);
  If sDDH = '' Then
    Exit;
  sDDH := GetRealDDH(sDDH);
  SampleData(cdsMain, '订单号', sDDH);
End;

procedure TFrmCjkldEdt.CalcLJKDSL;  //计算累计开单数
var
  CtdMxID,tID:Integer;
  Qry:TADOQuery;
  Lj1,Lj2:Double;
begin
  CtdMxID:= GetII(cdsDtl,'CTDMXID');
  tID := GetII(cdsDtl,'ID');
  if CtdMxID=0 then Exit;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT CTDMXID,SUM(ISNULL(裁剪开单数,0)) as 累计裁剪开单数, ');
    Qry.SQL.Add('       SUM(ISNULL(实际裁剪数,0)) as 累计实际裁剪数 ');
    Qry.SQL.Add(' FROM 裁剪开料单明细 ');
    Qry.SQL.Add('WHERE CTDMXID='+inttostr(CtdMxID) );
    Qry.SQL.Add('  AND ID<>'+ inttostr(tID) );
    Qry.SQL.Add('GROUP BY CTDMXID ');
    Qry.Open;
    Lj1 := GetFF(Qry,'累计裁剪开单数') + GetFF(cdsDtl,'裁剪开单数');
    Lj2 := GetFF(Qry,'累计实际裁剪数') + GetFF(cdsDtl,'实际裁剪数');
    SampleData(cdsDtl,'累计裁剪开单数',Lj1);
    SampleData(cdsDtl,'累计实际裁剪数',Lj2);
  finally
    Qry.Free;
  end;
end;

procedure TFrmCjkldEdt.cdsDtlBeforePost(DataSet: TDataSet);
begin
  inherited;
  CalcLJKDSL;  //计算累计开单数
end;

Procedure TFrmCjkldEdt.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '裁剪开料单';  //主表名
  DtlTbl := '裁剪开料单明细';  //明细表名
  KeyFld := '开料单号';  //主表主键字段名
  BllName := '裁剪开料单';  //单据名称，默认与MainTbl相同 ,用于显示标题和控制审批
End;

function TFrmCjkldEdt.GetOldSL(CtdMxID, tID: Integer; Fld: string): Double;  //计算累计已开单数
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := Format('SELECT CTDMXID,SUM(ISNULL(%s,0)) as %s ',[Fld,Fld]);
    Qry.SQL.Add(' FROM 裁剪开料单明细 ');
    Qry.SQL.Add('WHERE CTDMXID='+inttostr(CtdMxID) );
    Qry.SQL.Add('  AND ID<>'+inttostr(tID) );
    Qry.SQL.Add('GROUP BY CTDMXID ');
    Qry.Open;
    Result := Qry.FieldByName(Fld).AsFloat;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCjkldEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxZH.Properties.Items,'F_生产部门','生产部门');
end;

procedure TFrmCjkldEdt.View1CJKDSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Dds,Kds,oldKds,CanKds,JHYL:Double;
  Fld:string;
  CtdMxID,tID:Integer;
begin
  inherited;
  Fld := '裁剪开单数';
  CtdMxID := GetII(cdsDtl,'CTDMXID');
  tID := GetII(cdsDtl,'ID');
  oldKds := GetOldSL(CtdMxID,tID,Fld);  //计算累计已开单数

  Kds := VariantAsNumber(DisplayValue);
  Dds := GetFF(cdsDtl,'订单数');
  CanKds := Dds*1.1;  //允许超出10%
  if (Kds+oldKds)>CanKds then begin
    ErrorText := Format('订单数:%0f,最大限值:%0f,',[Dds,CanKds])+#13;
    ErrorText := ErrorText + Format('历史累计数:%0f,本次数:%0f,合计:%0f',[Dds,CanKds,oldKds+Kds])+#13;
    ErrorText := ErrorText + '数量超过允许上限,请检查!';
    Error := True;
    Exit;
  end;

  SampleData(cdsDtl,Fld,Kds);
  JHYL := GetFF(cdsDtl,'单位用料')* GetFF(cdsDtl,'裁剪开单数')*1.03 ;  //计划用料，公式为：单位用料*裁剪开单数*1.03
  SampleData(cdsDtl,'计划用料',JHYL,2);

end;

Procedure TFrmCjkldEdt.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Begin
  Inherited;
  InportRecBtn.Click;
End;

procedure TFrmCjkldEdt.View1DWYLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv,JHYL,LLYL:Double;
  Fld:string;
begin
  inherited;
  Fld := '单位用料';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsdtl,Fld,vv);
  JHYL := GetFF(cdsDtl,'单位用料')* GetFF(cdsDtl,'裁剪开单数')*1.03 ;     //计划用料=单位用料*裁剪开单数*1.03
  LLYL := GetFF(cdsDtl,'单位用料')* GetFF(cdsDtl,'实际裁剪数')*1.03 ;   //实际理论用料=单位用料*实际裁剪数*1.03
  SampleData(cdsDtl,'计划用料',JHYL,2);
  SampleData(cdsDtl,'实际理论用料',LLYL,2);
end;

procedure TFrmCjkldEdt.View1JHYLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '计划用料';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsdtl,Fld,vv);
  if GetFF(cdsDtl,'单位用料')<>0 then begin
    SampleData(cdsDtl,'裁剪开单数','计划用料','单位用料',2,'/');
  end else begin
    SampleData(cdsDtl,'单位用料','计划用料','裁剪开单数',2,'/');
  end;
end;

procedure TFrmCjkldEdt.View1SJCJSPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Dds,Kds,oldKds,CanKds,LLYL:Double;
  Fld:string;
  CtdMxID,tID:Integer;
begin
  inherited;
  Fld := '实际裁剪数';
  CtdMxID := GetII(cdsDtl,'CTDMXID');
  tID := GetII(cdsDtl,'ID');
  oldKds := GetOldSL(CtdMxID,tID,Fld);  //计算累计已开单数

  Kds := VariantAsNumber(DisplayValue);
  Dds := GetFF(cdsDtl,'订单数');
  CanKds := Dds*1.1;  //允许超出10%
  if (Kds+oldKds)>CanKds then begin
    ErrorText := Format('订单数:%0f,最大限值:%0f,',[Dds,CanKds])+#13;
    ErrorText := ErrorText + Format('历史累计数:%0f,本次数:%0f,合计:%0f',[Dds,CanKds,oldKds+Kds])+#13;
    ErrorText := ErrorText + '数量超过允许上限,请检查!';
    Error := True;
    Exit;
  end;

  SampleData(cdsDtl,Fld,Kds);
  LLYL := GetFF(cdsDtl,'单位用料')* GetFF(cdsDtl,'实际裁剪数')*1.03 ;  //实际理论用料=单位用料*实际裁剪数*1.03
  SampleData(cdsDtl,'实际理论用料',LLYL,2);
end;

procedure TFrmCjkldEdt.View1SJLLYLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  inherited;
  Fld := '实际理论用料';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsdtl,Fld,vv);
  if GetFF(cdsDtl,'单位用料')<>0 then begin
    SampleData(cdsDtl,'实际裁剪数','实际理论用料','单位用料',2,'/');
  end else begin
    SampleData(cdsDtl,'单位用料','实际理论用料','实际裁剪数',2,'/');
  end;

end;

End.

