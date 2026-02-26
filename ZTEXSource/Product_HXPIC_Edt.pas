unit Product_HXPIC_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, DB, ADODB, cxImage, Buttons, cxPC, cxGraphics,
  cxMaskEdit, cxDropDownEdit, cxButtonEdit;

type
  TFrmHxPicEdt = class(TFrmBase)
    PnlTop: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    BoxHxBh: TcxDBTextEdit;
    BoxHxZwMc: TcxDBTextEdit;
    BoxHxywMC: TcxDBTextEdit;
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
    cxDBImage1: TcxDBImage;
    cxDBImage2: TcxDBImage;
    cxDBImage3: TcxDBImage;
    Label4: TLabel;
    BoxHxPicLx: TcxDBComboBox;
    cxTabSheet4: TcxTabSheet;
    cxDBImage4: TcxDBImage;
    Label5: TLabel;
    boxHXLX: TcxDBComboBox;
    Label6: TLabel;
    BoxYFFS: TcxDBComboBox;
    BoxJWX: TcxDBComboBox;
    Label7: TLabel;
    Label8: TLabel;
    BoxKHJC: TcxDBButtonEdit;
    Label9: TLabel;
    BoxGCJC: TcxDBButtonEdit;
    Label10: TLabel;
    BoxKBCC: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label12: TLabel;
    BoxSFKB: TcxDBComboBox;
    Label13: TLabel;
    BoxKBSJ: TcxDBTextEdit;
    procedure ExitBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure FormResize(Sender: TObject);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure BoxKHJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxGCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxHxBhPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);
    procedure OpenData(sOpenNO:string);  //打开数据
    procedure FitPicBoxData;  //自适应图片尺寸
  public
    { Public declarations }
    OpenNO:String;
    HasSave:Boolean;
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmHxPicEdt: TFrmHxPicEdt;

Function OpenHxPicEdt(var sOpenNO:string):Boolean;

implementation

uses Sv_Data, Values, MyPublic, View_Pic, SelClient;

{$R *.dfm}

Function OpenHxPicEdt(var sOpenNO:string):Boolean;
begin
  with TFrmHxPicEdt.Create(Application) do begin
     OpenNO := sOpenNO;
     Result := ShowModal = mrOk ;
     sOpenNO := OpenNO;
     Free;
  end;
end;

procedure TFrmHxPicEdt.BoxGCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  CID := MySelClient('客户简称',2,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  if CID='' then Exit;
  SampleData(cdsMain,'印花工厂',CID);
end;

procedure TFrmHxPicEdt.BoxHxBhPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sBH:string;
begin
  inherited;
  sBH:=VarToStr(DisplayValue);
  sBH:=StringReplace(sBH,'-','',[rfReplaceAll]);
  SampleData(cdsMain,'花型编号',sBH);
end;

procedure TFrmHxPicEdt.BoxKHJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别<>''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient('客户简称',1,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  if CID='' then Exit;
  SampleData(cdsMain,'客户简称',CID);
end;

procedure TFrmHxPicEdt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmHxPicEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'类型','花型');
end;

procedure TFrmHxPicEdt.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmHxPicEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmHxPicEdt.FitPicBoxData;
begin
  if cdsMain.Active and (cdsMain.FieldByName('花型图片').IsNull=False) then begin
    if Assigned(cxDBImage1.Picture) then begin
      cxDBImage1.Properties.Stretch :=
        (cxDBImage1.Picture.Width > cxDBImage1.Width) or
        (cxDBImage1.Picture.Height > cxDBImage1.Height);
    end;
  end;
end;

procedure TFrmHxPicEdt.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if HasSave then begin
    ModalResult := mrOk;
  end else begin
    ModalResult := mrCancel;
  end;
end;

procedure TFrmHxPicEdt.FormCreate(Sender: TObject);
begin
  inherited;
  cxPage1.ActivePageIndex := 0 ;
end;

procedure TFrmHxPicEdt.FormResize(Sender: TObject);
begin
  inherited;
  FitPicBoxData;
end;

procedure TFrmHxPicEdt.OpenData(sOpenNO: string);
var
  newHxBH:string;
begin
  if Modi then SaveBtn.Click;
  if cdsMain.Active then cdsMain.Close;

  if Trim(sOpenNO)='' then begin
    sOpenNO := FormatDatetime('yymm',Date);
    sOpenNO := GetNextMaxNo('产品表花型图片库','花型编号',sOpenNo,3);
  end;

  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From 产品表花型图片库 ');
  cdsMain.SQL.Add('Where 花型编号=' + addYH(sOpenNO));
  try
    cdsMain.Open;
    if cdsMain.RecordCount=0 then begin
      newHxBH := FormatDateTime('yymm',Date);
      newHxBH := GetNextMaxNo('产品表花型图片库','花型编号',newHxBH,3);
      cdsMain.Append;
      SampleData(cdsMain,'花型编号',newHxBH);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end;
    Modi := False;
    FitPicBoxData;
  except
    ShowADOCError();
  end;
end;

procedure TFrmHxPicEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxHxPicLx.Properties.Items,'F_花型图片类型','图片类型');
  FreshComboBox(boxHXLX.Properties.Items,'F_花型类型','花型类型');
  FreshComboBox(BoxYFFS.Properties.Items,'F_花型印花方式','印花方式');
  FreshComboBox(BoxJWX.Properties.Items,'F_花型经纬向','经纬向');

  OpenTimer.Enabled := False;
  OpenData(OpenNO);
end;

procedure TFrmHxPicEdt.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  try
    OpenNO := GetSS(cdsMain,'花型编号');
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

procedure TFrmHxPicEdt.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

end.
