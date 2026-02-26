Unit uProductEdit;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DBCtrls, Mask, DB, ADODB, ComCtrls,
  cxControls, cxContainer, cxEdit, cxImage, cxDBEdit, ExtCtrls, ExtDlgs, jpeg,
  DbHstEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, cxGraphics, cxPC,
  AutoPnl, cxStyles, cxButtonEdit, cxVGrid, cxDBVGrid, cxInplaceContainer,
  cxBlobEdit, Menus, cxCheckBox, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxGridCustomView, cxGrid, TntStdCtrls,
  TntDBCtrls;

Type
  TFrmProductEdit = Class(TForm)
    dsEditProduct: TDataSource;
    Panel1: TPanel;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    Bevel1: TBevel;
    OpenPicDlg: TOpenPictureDialog;
    SavePicDlg: TSavePictureDialog;
    cxPage1: TcxPageControl;
    cxSheetCate: TcxTabSheet;
    Grid1: TcxDBVerticalGrid;
    ARowCPBH: TcxDBEditorRow;
    ARowCPLB: TcxDBEditorRow;
    ARowCPMC: TcxDBEditorRow;
    ARowHXMC: TcxDBEditorRow;
    ARowHXYWMC: TcxDBEditorRow;
    ARowColor: TcxDBEditorRow;
    ARowKHCPBH: TcxDBEditorRow;
    ARowCPGG: TcxDBEditorRow;
    ARowPACKGE: TcxDBEditorRow;
    ARowZXSL: TcxDBEditorRow;
    ARowZXCC: TcxDBEditorRow;
    ARowDJMZ: TcxDBEditorRow;
    ARowDJJZ: TcxDBEditorRow;
    ARowHGBM: TcxDBEditorRow;
    ARowSSLB: TcxDBEditorRow;
    ARowMemo: TcxDBEditorRow;
    cxPage2: TcxPageControl;
    cxSheetPIC: TcxTabSheet;
    ScrollBox1: TScrollBox;
    ARowZWMC: TcxDBEditorRow;
    ARowKHJC: TcxDBEditorRow;
    ARowGYS: TcxDBEditorRow;
    BtnSet: TSpeedButton;
    EdtProduct: TADOQuery;
    cxImage: TcxImage;
    pm1: TPopupMenu;
    mnuLoadPic: TMenuItem;
    N1: TMenuItem;
    ARowSCGG: TcxDBEditorRow;
    ImgYesNo: TImage;
    cxSheetBOM: TcxTabSheet;
    PnlTool2: TAutoPanel;
    importBtn: TSpeedButton;
    InsRecBtn: TSpeedButton;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    FreshBomBtn: TSpeedButton;
    BtnSaveBom: TSpeedButton;
    BomGrid: TcxGrid;
    ViewBom: TcxGridDBBandedTableView;
    ViewXH: TcxGridDBBandedColumn;
    ViewLB: TcxGridDBBandedColumn;
    ViewBM: TcxGridDBBandedColumn;
    ViewMC: TcxGridDBBandedColumn;
    ViewGX: TcxGridDBBandedColumn;
    ViewDH: TcxGridDBBandedColumn;
    ViewDW: TcxGridDBBandedColumn;
    ViewID: TcxGridDBBandedColumn;
    LvBom: TcxGridLevel;
    cdsBOM: TADOQuery;
    dsBOM: TDataSource;
    ViewML: TcxGridDBBandedColumn;
    ViewYS: TcxGridDBBandedColumn;
    ViewBZ: TcxGridDBBandedColumn;
    ViewMF: TcxGridDBBandedColumn;
    ViewCC: TcxGridDBBandedColumn;
    ViewCZ: TcxGridDBBandedColumn;
    ViewGYS: TcxGridDBBandedColumn;
    TntGroupBox1: TTntGroupBox;
    TntLabel1: TTntLabel;
    TntKmMC: TTntDBEdit;
    TntLabel2: TTntLabel;
    TntKmYS: TTntDBEdit;
    TntLabel3: TTntLabel;
    TntKmLLYS: TTntDBEdit;
    TntLabel4: TTntLabel;
    TntKmSB: TTntDBEdit;
    OpenTimer: TTimer;
    LblTran: TTntLabel;
    Procedure FormCreate(Sender: TObject);
    Procedure DBEdit7Exit(Sender: TObject);
    procedure cxDBImageDblClick(Sender: TObject);
    procedure ARowSSLBEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BRowGYSEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BRowGYSEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ARowKHJCEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure ARowGYSEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnSetClick(Sender: TObject);
    procedure ARowKHCPBHEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BtnOkClick(Sender: TObject);
    procedure ARowCPMCEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure mnuLoadPicClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure ARowKHCPBHEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxPage2Change(Sender: TObject);
    procedure FreshBomBtnClick(Sender: TObject);
    procedure importBtnClick(Sender: TObject);
    procedure InsRecBtnClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure BtnSaveBomClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  Private
    { Private declarations }
    FEditCate:string;  //表格的编辑类型,默认"成品"
    procedure SetEditCate(Value:string);
    procedure ValidHXBH(HxBH:String);
    procedure LoadCpHxPic(HxBH:string);  //装载花型图片
    procedure OpencdsBOM(SKU:string); //打开SKU对应的BOM清单
    function MakeNewCPBH():string;      //生产新的产品编号
  Public
    { Public declarations }
    isNew:Boolean;
    CurCPBH:string;  //当前正在编辑的产品编号
    DefaLB:string;   //默认的所属类别
    procedure OpenData(CPBH:string);  //打开产品编号的数据
    Procedure SetControlsReadOnly;
    procedure SetCateEditPage(Cate:string);  //根据大类显示编辑页面
    procedure CreateEdtRowByCate(sCate:string);  //根据类别创建编辑行
    property EditCate:string read FEditCate write SetEditCate;
  End;

Var
  FrmProductEdit: TFrmProductEdit;

procedure EditProduct(var sCPBH:string;sDefaLB:string;sEditCate:string='成品');   //编辑产品资料

Implementation

Uses Sv_Data, uSelectCategory, MyPublic, Values, View_Pic, SelClient,
  Grid_Style, PrtCateFldSet, Product_HXPIC, Ean13unit, Material_Library;

{$R *.dfm}

procedure EditProduct(var sCPBH:string;sDefaLB:string;sEditCate:string='成品');   //编辑产品资料
begin
  FrmProductEdit:=TFrmProductEdit.Create(Application.MainForm);
  try
    FrmProductEdit.CurCPBH:=sCPBH;
    FrmProductEdit.DefaLB:=sDefaLB;
    FrmProductEdit.EditCate:=sEditCate;
    if FrmProductEdit.ShowModal=mrOk then begin
      sCPBH:=FrmProductEdit.CurCPBH;
    end;
  finally
    FrmProductEdit.Free;
  end;
end;

procedure TFrmProductEdit.SetCateEditPage(Cate: string);
begin
  if Cate='' then Cate:='成品';
  cxPage1.ActivePageIndex := 0 ;
  cxPage1.Pages[0].Caption := Cate;
end;

procedure TFrmProductEdit.SetEditCate(Value: string);
begin
  if FEditCate<>Value then FEditCate:=Value;
  if FEditCate='' then FEditCate:='成品';
  SetCateEditPage(FEditCate);
end;

Procedure TFrmProductEdit.SetControlsReadOnly;
Var
  i: integer;
Begin
  For i := 0 To ComponentCount - 1 Do Begin
    If (Components[i] Is TDBEdit) Then Begin
      (Components[i] As TDBEdit).ReadOnly := True;
      (Components[i] As TDBEdit).Color := clBtnFace;
    End;

    If (Components[i] Is TDBMemo) Then Begin
      (Components[i] As TDBMemo).ReadOnly := True;
      (Components[i] As TDBMemo).Color := clBtnFace;
    End;
  End;
End;

procedure TFrmProductEdit.BtnSetClick(Sender: TObject);
begin
  if not (IsManager or (Pos('ALLOWSETCATEFLD',UpperCase(PMenu))>0)) then begin
    MessageError('您没有权限设置产品类别显示字段!');
    Exit;
  end;
  SetPrtCateFld(EditCate);  //设置产品大类字段显示
end;

procedure TFrmProductEdit.ValidHXBH(HxBH: String);
var
  Qry:TADOQuery;
begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select 花型编号,花型中文名称,花型英文名称 From 产品表花型图片库 ');
    Qry.SQL.Add('Where 花型编号='+AddYH(HxBH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if SameText('面料',cxPage1.Pages[0].Caption) then begin
        SampleData(EdtProduct,'产品名称',Qry,'花型英文名称');
        SampleData(EdtProduct,'中文名称',Qry,'花型中文名称');
      end;
      SampleData(EdtProduct,'花型名称',Qry,'花型中文名称');
      SampleData(EdtProduct,'花型英文名称',Qry,'花型英文名称');
    end;
    LoadCpHxPic(HxBH);
  finally
    Qry.Free;
  end;   
end;

Procedure TFrmProductEdit.FormCreate(Sender: TObject);
Begin
  cxPage2.ActivePageIndex:=0;
End;

procedure TFrmProductEdit.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Row:TcxDBEditorRow;
  sFld,sSQL:string;
begin
  if (Key=VK_F6) and (Grid1.FocusedRow<>nil) then begin
    Row:=TcxDBEditorRow(Grid1.FocusedRow);
    sFld:=Row.Properties.DataBinding.FieldName;
    if sFld='' then Exit;
    if FldValueExist('F_产品标准字段','字段名称',sFld,'产品类别='+addYH(EditCate))=True then begin
      sSQL:=Format('DELETE FROM F_产品标准字段 WHERE 字段名称=''%s'' AND 产品类别=''%s''',[sFld,EditCate]);
      RunSQL(sSQL);
      Row.Styles.Header := nil;
    end else begin
      sSQL:=Format('INSERT INTO F_产品标准字段 (字段名称,产品类别) VALUES (''%s'',''%s'')',[sFld,EditCate]);
      RunSQL(sSQL);
      Row.Styles.Header := SvData.cxStyle5;
    end;
  end;
end;

procedure TFrmProductEdit.FreshBomBtnClick(Sender: TObject);
begin
  OpencdsBOM('');   //打开SKU对应的BOM清单
end;

procedure TFrmProductEdit.importBtnClick(Sender: TObject);
begin
  SelectMaterial(cdsBOM);      //选择物料
end;

procedure TFrmProductEdit.InsRecBtnClick(Sender: TObject);
var
  ThisXH,sXH,SKU:string;
begin
  ViewBom.BeginUpdate;
  try
    SKU:=GetSS(EdtProduct,'产品编号');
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

procedure TFrmProductEdit.LoadCpHxPic(HxBH: string);
var
  Qry:TADOQuery;
  Jpg:TJPEGImage;
  strm:TMemoryStream;
  Fld:string;
begin
  if HxBH='' then HxBH := GetSS(EdtProduct,'花型编号','',False);
  if HxBH='' then HxBH := GetSS(EdtProduct,'客户产品编号','',False);
  if HxBH='' then begin
    cxImage.Clear;
    Exit;
  end;
  cxPage2.Tabs[0].Caption := Format('产品/花型图片 <%s>',[HxBH]);
  Qry := TADOQuery.Create(Self);
  Jpg := TJPEGImage.Create;
  strm := TMemoryStream.Create;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select 花型图片,产品图1,产品图2,彩卡图 From 产品表花型图片库 ');
    Qry.SQL.Add('Where 花型编号='+addYH(HxBH));
    Qry.Open;
    if (Qry.RecordCount>0) then begin
      if Qry.FieldByName('花型图片').IsNull=False then begin
        Fld := '花型图片';
      end else
      if Qry.FieldByName('产品图1').IsNull=False then begin
        Fld := '产品图1';
      end else
      if Qry.FieldByName('产品图2').IsNull=False then begin
        Fld := '产品图2';
      end else
      if Qry.FieldByName('彩卡图').IsNull=False then begin
        Fld := '彩卡图';
      end else begin
        Fld :='';
      end;
      if Fld<>'' then begin
        strm.Position;
        TBlobField(Qry.FieldByName(Fld)).SaveToStream(Strm);
        strm.Position := 0;
        Jpg.LoadFromStream(strm);
        cxImage.Picture.Assign(Jpg);
      end else begin
        cxImage.Clear;
        cxImage.Properties.Caption:=Format('花型编号:%s',[HxBH]);
      end;
    end else begin
      cxImage.Clear;
    end;
    Qry.Close;
  finally
    strm.Free;
    Jpg.Free;
    Qry.Free;
  end;
end;

function TFrmProductEdit.MakeNewCPBH(): string;      //生产新的产品编号
var
  sLeft,rCPBH:string;
begin
  sLeft:=FormatDateTime('yymm',Date);
  rCPBH:=GetNextMaxNo('产品表','产品编号',sLeft,4);
  Result:=rCPBH;
end;

procedure TFrmProductEdit.mnuLoadPicClick(Sender: TObject);
begin
  ARowKHCPBHEditPropertiesButtonClick(nil,0);
end;

procedure TFrmProductEdit.N1Click(Sender: TObject);
begin
  SampleData(dsEditProduct.DataSet,'花型编号','');
  cxImage.Clear;
end;

Procedure TFrmProductEdit.DBEdit7Exit(Sender: TObject);
Var
  t: TDBEdit;
  d: TDataSet;
Begin
  t := Sender As TDBEdit;
  If t.Modified Then Begin
    t.Modified := False;
    If Assigned(t.DataSource) And Assigned(t.DataSource.DataSet) And
      t.DataSource.DataSet.Active Then Begin
      d := t.DataSource.DataSet;
      d.Edit;
      d.FieldByName('单件体积').AsString := FormatFloat('0.000',
        d.fieldbyName('长').AsFloat * d.fieldbyName('宽').AsFloat * d.fieldbyName('高').AsFloat / 1000000);
    End;
  End;
End;

procedure TFrmProductEdit.DelRecBtnClick(Sender: TObject);
begin
  if cdsBOM.Active and (cdsBOM.IsEmpty=False) then cdsBOM.Delete;
end;

procedure TFrmProductEdit.cxDBImageDblClick(Sender: TObject);
begin
  ViewPic(cxImage.Picture);
end;

procedure TFrmProductEdit.cxPage2Change(Sender: TObject);
begin
  if cxPage2.ActivePageIndex=1 then begin
    OpencdsBOM('');
  end;
end;

procedure TFrmProductEdit.AppRecBtnClick(Sender: TObject);
begin
  cdsBOM.Append;
end;

procedure TFrmProductEdit.ARowCPMCEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sStr:string;
begin

end;

procedure TFrmProductEdit.ARowGYSEditPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhJC,OldKHjc:string;
begin
  KhJC := MySelClient('客户简称',2);
  if KhJC='' then Exit;
  OldKHjc := GetSS(dsEditProduct.DataSet,'供应商');
  if OldKHjc<>'' then OldKHjc := OldKHjc +';';
  OldKHjc := OldKHjc + KhJC;
  Grid1.BeginUpdate;
  try
    SampleData(dsEditProduct.DataSet,'供应商',OldKHjc);
  finally
    Grid1.EndUpdate;
  end;
end;

procedure TFrmProductEdit.ARowKHCPBHEditPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  HxBH:string;
begin
  HxBH := SelHxPic;
  if HxBH='' then Exit;
  Grid1.BeginUpdate;
  try
    SampleData(dsEditProduct.DataSet,'花型编号',HxBH);
    if SameText('ZTEX',DefaDataBase)=True then begin
      SampleData(dsEditProduct.DataSet,'客户产品编号',HxBH);
    end;
    ValidHXBH(HxBH);
  finally
    Grid1.EndUpdate;
  end;
end;

procedure TFrmProductEdit.ARowKHCPBHEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  HxBH:string;
begin
  HxBH := VariantAsString(DisplayValue);
  ValidHXBH(HxBH);
end;

procedure TFrmProductEdit.ARowKHJCEditPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhJC,OldKHjc:string;
begin
  KhJC := MySelClient('客户简称',1);
  if KhJC='' then Exit;
  OldKHjc := GetSS(dsEditProduct.DataSet,'客户简称');
  if OldKHjc<>'' then OldKHjc := OldKHjc +';';
  OldKHjc := OldKHjc + KhJC;
  Grid1.BeginUpdate;
  try
    SampleData(dsEditProduct.DataSet,'客户简称',OldKHjc);
  finally
    Grid1.EndUpdate;
  end;
end;

procedure TFrmProductEdit.ARowSSLBEditPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  R,PR: String;
  Pat:Integer;
Begin
  R := SelectCategoryDlg(0, self,GetSS(dsEditProduct.DataSet,'类别'));
  If R = '' Then exit;
  PR := R;
  Pat := Pos('\',PR);
  if Pat>0 then PR := Copy(PR,1,Pat-1);
  With dsEditProduct.DataSet Do Begin
    Edit;
    FieldByName('产品类别').AsString := PR;
    FieldByName('类别').AsString := R;
  End;
end;

procedure TFrmProductEdit.BRowGYSEditPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  JC:string;
begin
  JC := MySelClient('客户简称',2);
  if JC='' then Exit;
  Grid1.BeginUpdate;
  try
    SampleData(dsEditProduct.DataSet,'供应商',JC);
  finally
    Grid1.EndUpdate;
  end;
end;

procedure TFrmProductEdit.BRowGYSEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC:string;
begin
  JC := VarToStrDef(DisplayValue,'');
  if JC='' then Exit;
  if FldValueExist('客户表','客户简称',JC)=False then begin
    ErrorText := '错误,供应商不存在!';
    Error := True;
    Exit;
  end;
  SampleData(dsEditProduct.DataSet,'供应商',JC);
end;

procedure TFrmProductEdit.BtnOkClick(Sender: TObject);
var
  ZWMC,CPKS,CPBH,SKU,Khcpbh,Khjc,ID, Cond:string;
begin
  ZWMC:=GetSS(EdtProduct,'中文名称');
  if Pos('包',ZWMC)>0 then begin
    CPKS:=GetSS(EdtProduct,'产品款式');  //包型
    if CPKS='' then begin
      MessageError('温馨提示:系统识别到您输入SKU是包包,产品款式(包型)禁止为空,请输入产品款式!');
      Exit;
    end;
  end;

  CPBH := GetSS(EdtProduct,'产品编号','',False);
  if isNew and (CPBH='') then begin
    CPBH := MakeNewCPBH();      //生产新的产品编号
    SampleData(EdtProduct,'产品编号',CPBH);
    CurCPBH:=CPBH;
  end else
  if isNew and (CPBH>'') then begin
    CPBH := MakeNewCPBH();      //生产新的产品编号
    SampleData(EdtProduct,'产品编号',CPBH);
    CurCPBH:=CPBH;
  end;
  if EdtProduct.State in [dsInsert,dsEdit] then EdtProduct.Post;
  if cdsBOM.Active and (cdsBOM.RecordCount>0) then begin
    cdsBOM.First;
    while not cdsBOM.Eof do begin
      SV_Data.SampleData(cdsBOM,'SKU',CPBH);
      if cdsBOM.State in [dsInsert,dsEdit] then cdsBOM.Post;
      cdsBOM.Next;
    end;
    cdsBOM.First;
  end;
  try
    SvData.ADOC.BeginTrans;
    EdtProduct.UpdateBatch();
    cdsBOM.UpdateBatch();
    SvData.ADOC.CommitTrans;
  except
    SvData.ADOC.RollbackTrans;
    SaveDataSet(EdtProduct);  //重新试图保存
    SaveDataSet(cdsBOM);      //重新试图保存
  end;
  ModalResult := mrOk;
end;

procedure TFrmProductEdit.BtnSaveBomClick(Sender: TObject);
begin
  if cdsBOM.State in [dsInsert,dsEdit] then cdsBOM.Post;
  SaveDataSet(cdsBom);   //保存数据
  BtnSaveBom.Enabled:=False;
end;

procedure TFrmProductEdit.CreateEdtRowByCate(sCate: string);  //根据类别创建编辑行
var
  Qry,Qcp:TADOQuery;
  Fld,sCap:string;
  Row:TcxDBEditorRow;
  FixFlds:TStrings;
begin
  FixFlds:=GetProductCateFixField(sCate);  //获取产品类别固定字段的列表
  Qcp:=CreateAdoQ();
  Qry:=CreateAdoQ();
  try
    Qcp.SQL.Text:='SELECT TOP 0 * FROM 产品表';
    Qry.SQL.Add('Select 字段名称,显示标题 From 产品表分类字段 ');
    Qry.SQL.Add('Where (产品大类=' + addYH(sCate) +')' );
    Qry.SQL.Add('  and ((显示=''显示'') ');
    Qry.SQL.Add('        Or (字段名称=''产品编号'')');
    Qry.SQL.Add('        Or (字段名称=''产品名称'')');
    Qry.SQL.Add('        Or (字段名称=''中文名称'')');
    Qry.SQL.Add('        Or (字段名称=''产品规格'')');
    Qry.SQL.Add('        Or (字段名称=''生产规格'')');

    Qry.SQL.Add(' ) ');
    Qry.SQL.Add(' Order By 序号 ');
    Qcp.Open;
    Qry.Open;
    Qry.First;
    Grid1.ClearRows;
    while not Qry.Eof do begin
      Fld := GetSS(Qry,'字段名称');
      sCap := GetSS(Qry,'显示标题');
      if SameText(Fld,'类别') then begin
        Qry.Next;
        Continue;
      end;
      if sCap='' then sCap := Fld;
      Row := TcxDBEditorRow(Grid1.Add(TcxDBEditorRow));
      Row.Properties.DataBinding.FieldName := Fld;
      Row.Properties.Caption := sCap;
      Row.Visible := True;
      Row.Tag := 98;
      if SameText(Fld,'产品规格') then begin
        Row.Properties.EditPropertiesClass := TcxComboBoxProperties;
        if SameText('成品',cxPage1.Pages[0].Caption) then begin
          FreshComboBox(TcxComboBoxProperties(Row.Properties.EditProperties).Items,'F_产品规格','产品规格','规格大类='+addYH('成品规格'));
        end else
        if SameText('面料',cxPage1.Pages[0].Caption) then begin
          FreshComboBox(TcxComboBoxProperties(Row.Properties.EditProperties).Items,'F_产品规格','产品规格','规格大类='+addYH('面料规格'));
        end else begin
          FreshComboBox(TcxComboBoxProperties(Row.Properties.EditProperties).Items,'F_产品规格','产品规格','');
        end;
      end else
      if SameText(Fld,'备注') then begin
        Row.Properties.EditPropertiesClass := TcxBlobEditProperties;
        TcxBlobEditProperties(Row.Properties.EditProperties).BlobEditKind := bekMemo;
        TcxBlobEditProperties(Row.Properties.EditProperties).BlobPaintStyle := bpsText;
        Row.Height := 40 ;
      end else
      if SameText(Fld,'数量单位') then begin
        Row.Properties.EditPropertiesClass := TcxComboBoxProperties;
        FreshComboBox(TcxComboBoxProperties(Row.Properties.EditProperties).Items,'F_数量单位','数量单位');
      end else
      if SameText(Fld,'花型确认') then begin
        Row.Properties.EditPropertiesClass := TcxComboBoxProperties;
        FreshComboBox(TcxComboBoxProperties(Row.Properties.EditProperties).Items,'F_花型确认','花型确认','','编码');
      end else
      if SameText(Fld,'产品款式') then begin
        Row.Properties.EditPropertiesClass := TcxComboBoxProperties;
        FreshComboBox(TcxComboBoxProperties(Row.Properties.EditProperties).Items,'F_产品款式','产品款式','','编码');
      end else
      if SameText(Fld,'经纬向') then begin
        Row.Properties.EditPropertiesClass := TcxComboBoxProperties;
        TcxComboBoxProperties(Row.Properties.EditProperties).Items.Add('经向');
        TcxComboBoxProperties(Row.Properties.EditProperties).Items.Add('纬向');
      end else
      if SameText(Fld,'客户简称') then begin
        Row.Properties.EditPropertiesClass := TcxButtonEditProperties;
        TcxButtonEditProperties(Row.Properties.EditProperties).OnButtonClick := ARowKHJCEditPropertiesButtonClick;
      end else
      if SameText(Fld,'客户产品编号') then begin
        Row.Properties.EditPropertiesClass := TcxButtonEditProperties;
        TcxButtonEditProperties(Row.Properties.EditProperties).OnButtonClick := ARowKHCPBHEditPropertiesButtonClick;
      end else
      if SameText(Fld,'供应商') then begin
        Row.Properties.EditPropertiesClass := TcxButtonEditProperties;
        TcxButtonEditProperties(Row.Properties.EditProperties).OnButtonClick := ARowGYSEditPropertiesButtonClick;
      end else begin
        Row.Properties.EditPropertiesClass := TcxTextEditProperties;
        if (Qcp.FindField(Fld)<>nil) and (Qcp.FindField(Fld).DataType in [ftBoolean]) then begin
          Row.Properties.EditPropertiesClass := TcxCheckBoxProperties;
          With TcxCheckBoxProperties(Row.Properties.EditProperties) do begin
            Glyph.Assign(ImgYesNo.Picture.Graphic);
            GlyphCount:=3;
          end;
        end;
      end;

      if Assigned(FixFlds) and (FixFlds.IndexOf(Fld)<>-1) then begin
        Row.Styles.Header := SvData.cxStyle5;
      end;

      Qry.Next;
    end;
    //专门增加类别编辑行
    Row := TcxDBEditorRow(Grid1.Add(TcxDBEditorRow));
    Row.Properties.DataBinding.FieldName := '类别';
    Row.Properties.Caption := '所属类别';
    Row.Visible := True;
    Row.Tag := 98;
    Row.Styles.Header := SvData.cxStyle1;
    Row.Styles.Content := SvData.cxStyle1;
    Row.Properties.EditPropertiesClass := TcxButtonEditProperties;
    TcxButtonEditProperties(Row.Properties.EditProperties).ReadOnly := True;
    TcxButtonEditProperties(Row.Properties.EditProperties).OnButtonClick := ARowSSLBEditPropertiesButtonClick;
    //专门增加类别编辑行

    Qry.Close;
  finally
    Qcp.Free;
    Qry.Free;
    if Assigned(FixFlds) then FreeAndNil(FixFlds);
  end;
end;

procedure TFrmProductEdit.OpencdsBOM(SKU: string);   //打开SKU对应的BOM清单
begin
  if cdsBOM.Tag=-1 then Exit;
  if cdsBOM.Tag=0 then begin
    if TblExist('BOM清单')=False then begin
      cdsBOM.Tag:=-1;
      Exit;
    end else begin
      cdsBOM.Tag:=1;
    end;
  end;
  if BtnSaveBom.Enabled and cdsBOM.Active then BtnSaveBom.Click;  //如果有修改数据,先保存数据

  if SKU='' then SKU:=GetSS(EdtProduct,'产品编号');
  cxSheetBOM.Hint:=SKU;
  cxSheetBOM.Caption:=Format('BOM 清单(SKU:%s)',[SKU]);
  ViewBom.BeginUpdate;
  try
    ReplaceSQLSet(cdsBOM,'SKU='+addYH(SKU));
    cdsBOM.Open;
  finally
    ViewBom.EndUpdate;
  end;
end;

procedure TFrmProductEdit.OpenData(CPBH: string);     //打开产品编号的数据
begin
  if CPBH='' then begin
    CPBH:=MakeNewCPBH();      //生产新的产品编号
  end;
  EdtProduct.Close;
  EdtProduct.SQL.Text:='SELECT * FROM 产品表 WHERE 产品编号='+addYH(CPBH);
  try
    EdtProduct.Open;
    CurCPBH:=CPBH;
    isNew:=EdtProduct.RecordCount=0;
    if EdtProduct.RecordCount=0 then begin
      EdtProduct.Append;
      SampleData(EdtProduct,'产品编号',CPBH);
      SampleData(EdtProduct,'产品类别','成品');
      SampleData(EdtProduct,'类别',DefaLB);
      EdtProduct.Post;
    end;
    LoadCpHxPic('');  //装载花型图片
    OpencdsBOM(CurCPBH); //打开SKU对应的BOM清单
  except on E: Exception do
    ShowADOCError(EdtProduct,E);
  end;
end;

procedure TFrmProductEdit.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled:=False;
  CreateEdtRowByCate(EditCate);
  Grid1.Styles.Selection:=SvData.cxStyleBlodSelected;
  OpenData(CurCPBH);
end;

End.

