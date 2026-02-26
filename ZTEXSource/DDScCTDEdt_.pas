unit DDScCTDEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, cxImage, DB, ADODB, cxPC,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxBlobEdit,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, RM_dset, RM_dbset;

type
  TFrmDDScCTDEdt = class(TFrmBaseEdt)
    cxPage1: TcxPageControl;
    TabKD: TcxTabSheet;
    TabYL: TcxTabSheet;
    TabCL: TcxTabSheet;
    cxPageKD: TcxPageControl;
    TabBaseKD: TcxTabSheet;
    TabMXKD: TcxTabSheet;
    ScrollBox1: TScrollBox;
    Bevel1: TBevel;
    EdtPnl: TAutoPanel;
    StaticText1: TStaticText;
    cxDBTextEdit1: TcxDBTextEdit;
    StaticText2: TStaticText;
    cxDBComboBox1: TcxDBComboBox;
    StaticText3: TStaticText;
    cxDBTextEdit2: TcxDBTextEdit;
    StaticText4: TStaticText;
    cxDBTextEdit3: TcxDBTextEdit;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    cxDBMemo1: TcxDBMemo;
    StaticText11: TStaticText;
    cxDBTextEdit5: TcxDBTextEdit;
    StaticText12: TStaticText;
    cxDBMemo4: TcxDBMemo;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1BHMC: TcxGridDBColumn;
    View1HXGT: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1CC: TcxGridDBColumn;
    View1TM: TcxGridDBColumn;
    View1QTYQ: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AutoPanel7: TAutoPanel;
    Bevel2: TBevel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    ToRmbBtn: TBitBtn;
    ToUSDBtn: TBitBtn;
    inportBtn: TBitBtn;
    cxDBImage2: TcxDBImage;
    cxPageYL: TcxPageControl;
    cxTabSheet6: TcxTabSheet;
    ScrollBox2: TScrollBox;
    Bevel3: TBevel;
    AutoPanel3: TAutoPanel;
    StaticText15: TStaticText;
    cxDBTextEdit8: TcxDBTextEdit;
    StaticText16: TStaticText;
    cxDBComboBox2: TcxDBComboBox;
    StaticText17: TStaticText;
    cxDBTextEdit9: TcxDBTextEdit;
    StaticText18: TStaticText;
    cxDBTextEdit10: TcxDBTextEdit;
    StaticText19: TStaticText;
    StaticText20: TStaticText;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    StaticText21: TStaticText;
    StaticText22: TStaticText;
    cxDBMemo5: TcxDBMemo;
    StaticText23: TStaticText;
    cxDBMemo6: TcxDBMemo;
    StaticText25: TStaticText;
    cxDBTextEdit12: TcxDBTextEdit;
    StaticText26: TStaticText;
    cxDBMemo8: TcxDBMemo;
    cxDBImage3: TcxDBImage;
    cxTabSheet7: TcxTabSheet;
    AutoPanel4: TAutoPanel;
    Bevel4: TBevel;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    BitBtn13: TBitBtn;
    cxDBImage4: TcxDBImage;
    cxPageCL: TcxPageControl;
    cxTabSheet8: TcxTabSheet;
    ScrollBox3: TScrollBox;
    Bevel5: TBevel;
    AutoPanel6: TAutoPanel;
    StaticText29: TStaticText;
    cxDBTextEdit15: TcxDBTextEdit;
    StaticText30: TStaticText;
    cxDBComboBox3: TcxDBComboBox;
    StaticText31: TStaticText;
    cxDBTextEdit16: TcxDBTextEdit;
    StaticText32: TStaticText;
    cxDBTextEdit17: TcxDBTextEdit;
    StaticText33: TStaticText;
    StaticText34: TStaticText;
    cxDBDateEdit5: TcxDBDateEdit;
    cxDBDateEdit6: TcxDBDateEdit;
    StaticText35: TStaticText;
    StaticText36: TStaticText;
    cxDBMemo9: TcxDBMemo;
    StaticText39: TStaticText;
    cxDBTextEdit19: TcxDBTextEdit;
    StaticText40: TStaticText;
    cxDBMemo12: TcxDBMemo;
    cxDBImage5: TcxDBImage;
    StaticText41: TStaticText;
    cxDBTextEdit20: TcxDBTextEdit;
    StaticText42: TStaticText;
    cxDBTextEdit21: TcxDBTextEdit;
    cxTabSheet9: TcxTabSheet;
    AutoPanel8: TAutoPanel;
    Bevel6: TBevel;
    BitBtn14: TBitBtn;
    BitBtn15: TBitBtn;
    BitBtn16: TBitBtn;
    BitBtn17: TBitBtn;
    BitBtn18: TBitBtn;
    BitBtn19: TBitBtn;
    BitBtn20: TBitBtn;
    BitBtn21: TBitBtn;
    cxDBImage6: TcxDBImage;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2XH: TcxGridDBColumn;
    View2HXMC: TcxGridDBColumn;
    View2HXGT: TcxGridDBColumn;
    View2CC: TcxGridDBColumn;
    View2HXBH: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2KKSL: TcxGridDBColumn;
    View2SBJCK: TcxGridDBColumn;
    View2MXBZ: TcxGridDBColumn;
    Level2: TcxGridLevel;
    cxDBMemo13: TcxDBMemo;
    cxDBMemo2: TcxDBMemo;
    cxDBMemo14: TcxDBMemo;
    AutoPanel5: TAutoPanel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    View3XH: TcxGridDBColumn;
    View3CC: TcxGridDBColumn;
    View3Color1: TcxGridDBColumn;
    View3Color2: TcxGridDBColumn;
    View3Color3: TcxGridDBColumn;
    View3Color4: TcxGridDBColumn;
    View3SL: TcxGridDBColumn;
    View3SLDW: TcxGridDBColumn;
    View3SYMF: TcxGridDBColumn;
    View3YL: TcxGridDBColumn;
    View3MxMemo: TcxGridDBColumn;
    Level3: TcxGridLevel;
    GroupBox1: TGroupBox;
    cxDBMemo10: TcxDBMemo;
    View3Color5: TcxGridDBColumn;
    View3Color6: TcxGridDBColumn;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    cxTabSheet5: TcxTabSheet;
    cxTabSheet10: TcxTabSheet;
    BZYQBox: TcxDBMemo;
    FRYQBox: TcxDBMemo;
    cdsHXMX: TADOQuery;
    dsHXMX: TDataSource;
    RMHXMX: TRMDBDataSet;
    procedure FormCreate(Sender: TObject);
    procedure cxTabChange(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure CPLXBoxPropertiesCloseUp(Sender: TObject);
    procedure CPLXBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure PrintBtnClick(Sender: TObject);
    procedure View3Color1HeaderClick(Sender: TObject);
    procedure View3Color1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View3Color2PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View3Color3PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View3Color4PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View3Color5PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View3Color6PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBImage2DblClick(Sender: TObject);
  private
    { Private declarations }
    FPrdType:string;
    procedure SetPrdType(const Value:string);
    procedure ApplyPrdType(setValue:string='');    //应用产品类型
    procedure ApplyColumnCaption;    //应用表格列的标题
    procedure PrepareHxmxData;   //准备花型明细的数据
  public
    { Public declarations }
    property PrdType:string read FPrdType write SetPrdType;
  end;

var
  FrmDDScCTDEdt: TFrmDDScCTDEdt;

procedure OpenDDScCTDEdt(sOpenNO:string; ALinkTbl: TDataSet = Nil; OnLyView: Boolean = False);

implementation

uses
  MyPublic, Sv_Data, Values, PreviewForm, View_Pic;

{$R *.dfm}

procedure OpenDDScCTDEdt(sOpenNO:string; ALinkTbl: TDataSet = Nil; OnLyView: Boolean = False);
begin
  FrmDDScCTDEdt := TFrmDDScCTDEdt.Create(Application.MainForm);
  FrmDDScCTDEdt.OpenNo := sOpenNO;
  FrmDDScCTDEdt.OnLyView := OnLyView;
  FrmDDScCTDEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmDDScCTDEdt, Application.MainForm);
end;

procedure TFrmDDScCTDEdt.SetPrdType(const Value: string);
begin
  if Value='靠垫' then begin
    cxPage1.ActivePageIndex := 0;
    cxPageKD.ActivePageIndex := cxTab.TabIndex;
  end else
  if Value='浴帘' then begin
    cxPage1.ActivePageIndex := 1;
    cxPageYL.ActivePageIndex := cxTab.TabIndex;
  end else
  if Value='窗帘' then begin
    cxPage1.ActivePageIndex := 2;
    cxPageCL.ActivePageIndex := cxTab.TabIndex;
    ApplyColumnCaption;  //应用表格列的标题
 end;
  if FPrdType=Value then Exit;
  FPrdType := Value;
end;

procedure TFrmDDScCTDEdt.ApplyPrdType(setValue: string);   //应用产品类型
begin
  if setValue='' then begin
    if cdsMain.Active=True then begin
      setValue := Trim(cdsMain.FieldByName('产品类型').AsString);
    end;
  end;
  if setValue='' then setValue := '靠垫';
  PrdType := setValue;
end;

procedure TFrmDDScCTDEdt.BitBtn1Click(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
end;

procedure TFrmDDScCTDEdt.BitBtn2Click(Sender: TObject);
begin
  inherited;
  cdsDtl.Delete;
end;

procedure TFrmDDScCTDEdt.BitBtn3Click(Sender: TObject);
begin
  inherited;
  cdsDtl.First;
end;

procedure TFrmDDScCTDEdt.BitBtn6Click(Sender: TObject);
begin
  inherited;
  cdsDtl.Last;
end;

procedure TFrmDDScCTDEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  cdsDtl.CheckBrowseMode;
end;

procedure TFrmDDScCTDEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  ApplyPrdType();
end;

procedure TFrmDDScCTDEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'产品类型','靠垫');
  cdsMain.CheckBrowseMode;
end;

procedure TFrmDDScCTDEdt.CPLXBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  ApplyPrdType(CPLXBox.Text);
end;

procedure TFrmDDScCTDEdt.CPLXBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sCPLx:String;
begin
  inherited;
  sCPLx := VarToStrDef(DisplayValue,'');
  ApplyPrdType(sCPLx);
end;

procedure TFrmDDScCTDEdt.cxDBImage2DblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmDDScCTDEdt.cxTabChange(Sender: TObject);
begin
  inherited;
  case cxPage1.ActivePageIndex of
    0:  begin
          cxPageKD.ActivePageIndex := cxTab.TabIndex;
          BZYQBox.Parent := cxPageKD.Pages[2];
          FRYQBox.Parent := cxPageKD.Pages[3];
        end;
    1:  begin
          cxPageYL.ActivePageIndex := cxTab.TabIndex;
          BZYQBox.Parent := cxPageYL.Pages[2];
          FRYQBox.Parent := cxPageYL.Pages[3];
        end;
    2:  begin
          cxPageCL.ActivePageIndex := cxTab.TabIndex;
          BZYQBox.Parent := cxPageCL.Pages[2];
          FRYQBox.Parent := cxPageCL.Pages[3];
        end;
  end;
end;

procedure TFrmDDScCTDEdt.FormCreate(Sender: TObject);
begin
  inherited;
  cxTab.TabIndex := 0;
  cxPage1.HideTabs := True;
  cxPage1.ActivePageIndex := 0;
  cxPageKD.HideTabs := True;
  cxPageYL.HideTabs := True;
  cxPageCL.HideTabs := True;
  cxPageKD.ActivePageIndex := 0;
  cxPageYL.ActivePageIndex := 0;
  cxPageYL.ActivePageIndex := 0;

  MainTbl := '生产传递单'; //主表名,
  DtlTbl :='生产传递单明细' ;  //明细表名
  KeyFld :='生产传递单号';  //主表主键字段名
end;

procedure TFrmDDScCTDEdt.PrepareHxmxData;
var
  Hxbh:string;
  HxBHs:TStrings;
begin
  if  cdsHXMX.Active then cdsHXMX.Close;
  cdsHXMX.SQL.Clear;
  cdsHXMX.SQL.Clear;
  cdsHXMX.SQL.Add('Select 花型编号,花型名称,序号,花型稿图 From 生产传递单明细 ');
  cdsHXMX.SQL.Add('Where 生产传递单号='+ AddYH(OpenNo));
  cdsHXMX.SQL.Add('Order By 序号');
  cdsHXMX.Open;
  cdsHXMX.First;
  HxBHs := TStringList.Create;
  while not cdsHXMX.Eof do begin
    Hxbh := Trim(cdsHXMX.FieldByName('花型编号').AsString);
    if HxBHs.IndexOf(Hxbh)<>-1 then begin
      cdsHXMX.Delete;
      Continue;
    end else begin
      HxBHs.Add(Hxbh);
    end;
    cdsHXMX.Next;
  end;
  cdsHXMX.First;
//  ShowMessage(IntToStr(cdsHXMX.RecordCount));
  HxBHs.Free;
end;

procedure TFrmDDScCTDEdt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, vFile, VMail: String;
Begin
  If Modi Then SaveBtn.Click;
  If cdsMain.Active=False Then Exit;
  AddPrnTask(MainTbl,OpenNo);
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  SetIni('中文名', cdsDtl.Name, DtlTbl, '');
  vGsMc := '';
  if cdsMain.FindField('本公司名称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  PrepareHxmxData;   //准备花型明细的数据
  vCap := '订单生产传递表-'+PrdType+';生产传递表包装要求;生产传递表缝纫要求';
  vFile := '订单生产传递表-'+PrdType+'.Rmf'+';生产传递表包装要求.Rmf;生产传递表缝纫要求.Rmf';
  vMail := '';
  ViewReport(Self, vCap, vFile, vMail, MainTbl, KeyFld, OpenNo,True);
end;

procedure TFrmDDScCTDEdt.ApplyColumnCaption;  //应用表格列的标题
var
  Qry:TADOQuery;
  sFld,sCap:string;
  Col:TcxGridDBColumn;
begin
  if Trim(OpenNo)='' then Exit;
  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Add('Select * From 生产传递单列标题表 ');
  Qry.SQL.Add('Where 生产传递单号='+AddYH(OpenNo));
  Qry.SQL.Add('Order By 颜色字段 ');
  try
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sFld := Trim(Qry.FieldByName('颜色字段').AsString);
      sCap := Trim(Qry.FieldByName('字段标题').AsString);
      if (sFld<>'') and (sCap<>'') then begin
        Col := View3.GetColumnByFieldName(sFld);
        if Assigned(Col) then begin
          Col.Caption := sCap;
        end;
      end;
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.View3Color1HeaderClick(Sender: TObject);
var
  Col:TcxGridDBColumn;
  sCap,NewCap, sFld:string;
  Qry:TADOQuery;
begin
  inherited;
  if not (Sender is TcxGridDBColumn) then Exit;
  Col := (Sender as TcxGridDBColumn);
  sCap := Col.Caption;
  NewCap := sCap;
  if InputQuery('修改标题','列标题',NewCap)=False then Exit;
  if NewCap=sCap then Exit;
  sFld := Col.DataBinding.FieldName;

  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Add('Select * From 生产传递单列标题表 ');
  Qry.SQL.Add('Where 生产传递单号='+AddYH(OpenNo));
  Qry.SQL.Add('  and 颜色字段='+addYH(sFld) );
  try
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'生产传递单号',OpenNo);
      SampleData(Qry,'颜色字段',sFld);
    end;
    SampleData(Qry,'字段标题',NewCap);
    Qry.CheckBrowseMode;
    Col.Caption := NewCap;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDEdt.View3Color1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv,allVv:Double;
begin
  inherited;
  sFld := 'Color1';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,sFld,vv);
  allVv := GetFloatFld(cdsDtl,'Color1') + GetFloatFld(cdsDtl,'Color2') +
           GetFloatFld(cdsDtl,'Color3') + GetFloatFld(cdsDtl,'Color4') +
           GetFloatFld(cdsDtl,'Color5') + GetFloatFld(cdsDtl,'Color6');
  SampleData(cdsDtl,'数量',allVv);
end;

procedure TFrmDDScCTDEdt.View3Color2PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv,allVv:Double;
begin
  inherited;
  sFld := 'Color2';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,sFld,vv);
  allVv := GetFloatFld(cdsDtl,'Color1') + GetFloatFld(cdsDtl,'Color2') +
           GetFloatFld(cdsDtl,'Color3') + GetFloatFld(cdsDtl,'Color4') +
           GetFloatFld(cdsDtl,'Color5') + GetFloatFld(cdsDtl,'Color6');
  SampleData(cdsDtl,'数量',allVv);
end;

procedure TFrmDDScCTDEdt.View3Color3PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv,allVv:Double;
begin
  inherited;
  sFld := 'Color3';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,sFld,vv);
  allVv := GetFloatFld(cdsDtl,'Color1') + GetFloatFld(cdsDtl,'Color2') +
           GetFloatFld(cdsDtl,'Color3') + GetFloatFld(cdsDtl,'Color4') +
           GetFloatFld(cdsDtl,'Color5') + GetFloatFld(cdsDtl,'Color6');
  SampleData(cdsDtl,'数量',allVv);

end;

procedure TFrmDDScCTDEdt.View3Color4PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv,allVv:Double;
begin
  inherited;
  sFld := 'Color4';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,sFld,vv);
  allVv := GetFloatFld(cdsDtl,'Color1') + GetFloatFld(cdsDtl,'Color2') +
           GetFloatFld(cdsDtl,'Color3') + GetFloatFld(cdsDtl,'Color4') +
           GetFloatFld(cdsDtl,'Color5') + GetFloatFld(cdsDtl,'Color6');
  SampleData(cdsDtl,'数量',allVv);
end;

procedure TFrmDDScCTDEdt.View3Color5PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv,allVv:Double;
begin
  inherited;
  sFld := 'Color5';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,sFld,vv);
  allVv := GetFloatFld(cdsDtl,'Color1') + GetFloatFld(cdsDtl,'Color2') +
           GetFloatFld(cdsDtl,'Color3') + GetFloatFld(cdsDtl,'Color4') +
           GetFloatFld(cdsDtl,'Color5') + GetFloatFld(cdsDtl,'Color6');
  SampleData(cdsDtl,'数量',allVv);
end;

procedure TFrmDDScCTDEdt.View3Color6PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFld:string;
  vv,allVv:Double;
begin
  inherited;
  sFld := 'Color6';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,sFld,vv);
  allVv := GetFloatFld(cdsDtl,'Color1') + GetFloatFld(cdsDtl,'Color2') +
           GetFloatFld(cdsDtl,'Color3') + GetFloatFld(cdsDtl,'Color4') +
           GetFloatFld(cdsDtl,'Color5') + GetFloatFld(cdsDtl,'Color6');
  SampleData(cdsDtl,'数量',allVv);
end;

end.
