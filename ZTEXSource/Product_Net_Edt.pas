unit Product_Net_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, DB, ADODB, cxImage, Buttons, cxPC, cxGraphics,
  cxMaskEdit, cxDropDownEdit, cxButtonEdit;

type
  TFrmProductNetEdt = class(TFrmBase)
    PnlTop: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    BoxNetBH: TcxDBTextEdit;
    BoxCPDesp: TcxDBTextEdit;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    PnlBtm: TAutoPanel;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    OpenTimer: TTimer;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    Label4: TLabel;
    BoxHxPicLx: TcxDBComboBox;
    cxTabSheet4: TcxTabSheet;
    Label5: TLabel;
    BoxCPBH: TcxDBButtonEdit;
    Label3: TLabel;
    BoxCPGG: TcxDBTextEdit;
    Label6: TLabel;
    BoxColor: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label8: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label9: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    cxTabSheet5: TcxTabSheet;
    cxImage0: TcxImage;
    cxImage1: TcxImage;
    cxImage2: TcxImage;
    cxImage3: TcxImage;
    cxImage4: TcxImage;
    Label13: TLabel;
    Label14: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    Label18: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    Label19: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    Label20: TLabel;
    cxDBTextEdit14: TcxDBTextEdit;
    Label21: TLabel;
    cxDBTextEdit15: TcxDBTextEdit;
    Label22: TLabel;
    cxDBTextEdit16: TcxDBTextEdit;
    cxDBTextEdit17: TcxDBTextEdit;
    cxDBTextEdit18: TcxDBTextEdit;
    Label23: TLabel;
    cxDBTextEdit19: TcxDBTextEdit;
    Label24: TLabel;
    Label25: TLabel;
    procedure ExitBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure FormResize(Sender: TObject);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BoxCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure cxPage1Change(Sender: TObject);
    procedure cxDBTextEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDBTextEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxDBTextEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);
    procedure OpenData(sOpenNO:string);  //打开数据
    procedure FitPicBoxData;  //自适应图片尺寸
    procedure ValidCPBH(Cpbh:string);
    procedure OpenPagePic(Sender:TObject);
    procedure FreshRKDCBJ;  //更新入库单成本价
  public
    { Public declarations }
    OpenNO:String;
    HasSave:Boolean;
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmProductNetEdt: TFrmProductNetEdt;

Function OpenProductNetEdt(var sOpenNO:string):Boolean;

implementation

uses Sv_Data, Values, MyPublic, View_Pic, Product_New, DsetOpr;

{$R *.dfm}

Function OpenProductNetEdt(var sOpenNO:string):Boolean;
begin
  with TFrmProductNetEdt.Create(Application) do begin
     OpenNO := sOpenNO;
     Result := ShowModal = mrOk ;
     sOpenNO := OpenNO;
     Free;
  end;
end;

procedure TFrmProductNetEdt.BoxCPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  CpBh:string;
begin
  inherited;
  CpBh := SelProduct(cdsMain,True);
  ValidCPBH(CpBh);
end;

procedure TFrmProductNetEdt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmProductNetEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  ShowHttpPic(GetSS(cdsMain,'产品图片'),cxImage0); //从HTTP网站上获取并下载图片并显示
end;

procedure TFrmProductNetEdt.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmProductNetEdt.cxDBTextEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key in [VK_RETURN, VK_TAB] then begin
    OpenPagePic(Sender);
  end;
end;

procedure TFrmProductNetEdt.cxDBTextEdit1PropertiesEditValueChanged(
  Sender: TObject);
//var
//  sFld:string;
//  picFile:string;
begin
  inherited;
//  sFld := (Sender as TcxDBTextEdit).DataBinding.DataField;
//  picFile := (Sender as TcxDBTextEdit).Text;


end;

procedure TFrmProductNetEdt.cxDBTextEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  OpenPagePic(Sender);
end;

procedure TFrmProductNetEdt.cxPage1Change(Sender: TObject);
var
  Fld,sCmp:string;
  Cmp:TComponent;
  cxImg:TcxImage;
begin
  inherited;
  Fld := cxPage1.ActivePage.Caption;
  sCmp := 'cxImage'+ IntToStr(cxPage1.ActivePageIndex);
  Cmp := Self.FindComponent(sCmp);
  if Cmp=nil then Exit;
  cxImg := Cmp as TcxImage;
  ShowHttpPic(GetSS(cdsMain,Fld),cxImg); //从HTTP网站上获取并下载图片并显示
end;

procedure TFrmProductNetEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmProductNetEdt.FitPicBoxData;
begin
  if cdsMain.Active and (cdsMain.FieldByName('产品图片').IsNull=False) then begin
    if Assigned(cxImage0.Picture) then begin
      cxImage0.Properties.Stretch :=
        (cxImage0.Picture.Width > cxImage0.Width) or
        (cxImage0.Picture.Height > cxImage0.Height);
    end;
  end;
end;

procedure TFrmProductNetEdt.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if HasSave then begin
    ModalResult := mrOk;
  end else begin
    ModalResult := mrCancel;
  end;
end;

procedure TFrmProductNetEdt.FormCreate(Sender: TObject);
begin
  inherited;
  cxPage1.ActivePageIndex := 0 ;
end;

procedure TFrmProductNetEdt.FormResize(Sender: TObject);
begin
  inherited;
  FitPicBoxData;
end;

procedure TFrmProductNetEdt.FreshRKDCBJ;  //更新入库单成本价
var
  NetBH:string;
  CbDJ:Double;
begin
  NetBH := GetSS(cdsMain,'网购产品编号');
  CbDJ := GetFF(cdsMain,'成本价');
  DSQL.Clear;
  DSQL.Add('UPDATE 入库单明细 ');
  DSQL.Add('  SET 含税单价='+Floattostr(Cbdj)+',');
  DSQL.Add('      含税金额=结算数量*'+Floattostr(Cbdj));
  DSQL.Add('FROM 入库单明细 a,出库单 b ');
  DSQL.Add('WHERE a.产品编号='+ADDYH(NetBH));
  DSQL.Add('  and a.入库单号=b.入库单号 ');
  DSQL.Add('  and b.产品类型='+addYH('网购商品'));
  RunSQL(DSQL);
end;

procedure TFrmProductNetEdt.OpenData(sOpenNO: string);
begin
  if Modi then SaveBtn.Click;
  if cdsMain.Active then cdsMain.Close;
  if sOpenNO='' then sOpenNO := GetNextMaxNo('产品表网购表','网购产品编号','Net',6);
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From 产品表网购表 ');
  cdsMain.SQL.Add('Where 网购产品编号=' + addYH(sOpenNO));
  try
    cdsMain.Open;
    OpenNO := sOpenNO;
    if cdsMain.RecordCount=0 then begin
      cdsMain.Append;
      DsetOpr.SampleData(cdsMain,'网购产品编号',OpenNO);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end;
    Modi := False;
    FitPicBoxData;
  except
    ShowADOCError();
  end;
end;

procedure TFrmProductNetEdt.OpenPagePic(Sender: TObject);
var
  sFld,sFile:String;
  img:TcxImage;
  Kdx:Integer;
begin
  if not (Sender is TcxDBTextEdit) then Exit;
  sFld := (Sender as TcxDBTextEdit).DataBinding.DataField;
  sFile := Trim((Sender as TcxDBTextEdit).Text);
  if sFile='' then Exit;
  if SameText(sFld,'产品图片') then Kdx := 0
  else if SameText(sFld,'产品细节图片1') then Kdx := 1
  else if SameText(sFld,'产品细节图片2') then Kdx := 2
  else if SameText(sFld,'产品细节图片3') then Kdx := 3
  else if SameText(sFld,'产品细节图片4') then Kdx := 4
  else Kdx := 0;
  cxPage1.ActivePageIndex := Kdx;
  case kdx of
    1: img := cxImage1;
    2: img := cxImage2;
    3: img := cxImage3;
    4: img := cxImage4;
    else
      img := cxImage0;
  end;
  ShowHttpPic(sFile,Img); //从HTTP网站上获取并下载图片并显示

end;

procedure TFrmProductNetEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshComboBox(BoxHxPicLx.Properties.Items,'产品类别','一级');
  OpenData(OpenNO);
end;

procedure TFrmProductNetEdt.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  try
    OpenNO := GetSS(cdsMain,'网购产品编号');
    SvData.ADOC.BeginTrans;
    cdsMain.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    HasSave := True;
  except
    SvData.ADOC.RollbackTrans;
    if SaveAgain(cdsMain)=True then begin
      Modi := False;
      HasSave := True;
    end else begin
      ShowADOCError();
    end;
  end;  
end;

procedure TFrmProductNetEdt.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmProductNetEdt.ValidCPBH(Cpbh: string);
var
  Qry:TADOQuery;
begin
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 产品表 ');
    Qry.SQL.Add(' Where 产品编号=' + AddYH(Cpbh) );
    Qry.Open;
    DsetOpr.SampleData(cdsMain,'绑定产品编号',Qry,'产品编号');
    DsetOpr.SampleData(cdsMain,'产品类别',Qry,'产品类别');
    DsetOpr.SampleData(cdsMain,'产品描述',Qry,'中文名称');
    DsetOpr.SampleData(cdsMain,'产品规格',Qry,'产品规格');
    DsetOpr.SampleData(cdsMain,'产品颜色',Qry,'颜色');
  finally
    Qry.Free;
  end;   
end;

end.
