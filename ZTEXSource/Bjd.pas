Unit Bjd;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, Sign_RSFrame, cxDBEdit, cxDropDownEdit, cxMRUEdit, cxCalendar,
  cxImage, cxCurrencyEdit, cxBlobEdit,TypePublic, AutoGrpBox, ComCtrls, cxListView, cxMemo;

Type
  TFrmBjd = Class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    GbLabel: TLabel;
    KHJCBox: TcxDBButtonEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    WbbbBox: TcxDBMRUEdit;
    JgTkBox: TcxDBMRUEdit;
    QYGKBox: TcxDBMRUEdit;
    MdGkBox: TcxDBMRUEdit;
    GbBox: TcxDBComboBox;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1KHSPBH: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1MLYQ: TcxGridDBColumn;
    View1ZGYQ: TcxGridDBColumn;
    View1BZYQ: TcxGridDBColumn;
    View1HY: TcxGridDBColumn;
    View1BJR: TcxGridDBColumn;
    View1BJYXQ: TcxGridDBColumn;
    View1QDL: TcxGridDBColumn;
    View1CKTP: TcxGridDBColumn;
    View1HXYWMC: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    BtntoUSD: TSpeedButton;
    BtntoRMB: TSpeedButton;
    Label14: TLabel;
    BgsMcBox: TcxDBMRUEdit;
    PnlMemo: TAutoPanel;
    AutoGrpBox1: TAutoGrpBox;
    attGrpBox: TAutoGrpBox;
    PnlAttach: TAutoPanel;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    cxDBMemo1: TcxDBMemo;
    procedure FormCreate(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1CPBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormShow(Sender: TObject);
    procedure BtntoUSDClick(Sender: TObject);
    procedure BtntoRMBClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cxListView1DblClick(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    procedure OpenData(sOpenNo: string); override;   //打开数据
  End;

Var
  FrmBjd: TFrmBjd;

procedure OpenBJD(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit);

Implementation

Uses
  Sv_Data, MyPublic, Values, Product_New, SelClient, Sel_DDH, Sign_unit, uAttach;

{$R *.dfm}

procedure OpenBJD(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit);
begin
  FrmBjd := TFrmBjd.Create(Application.MainForm);
  FrmBjd.OpenNo := sOpenNO;
  FrmBjd.BllState := aBllState;
  FrmBjd.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmBjd, Application.MainForm);
end;

procedure TFrmBjd.btn1Click(Sender: TObject);
begin
  inherited;
  AddAttachFile(cxListView1,MainTbl,OpenNo); //新增附件
end;

procedure TFrmBjd.btn2Click(Sender: TObject);
begin
  inherited;
  DelAttachFile(cxListView1,MainTbl,OpenNo);   //删除附件
end;

procedure TFrmBjd.btn3Click(Sender: TObject);
begin
  inherited;
  DownAttachFile(cxListView1,MainTbl,OpenNo,False);   //下载附件
end;

procedure TFrmBjd.BtntoRMBClick(Sender: TObject);
Var
  RmbHl, HhCb, Mjdj, RmbDj: Double;
  Mark: TBookmark;
Begin
  If MessageDlg('USD -> RMB' + #13#10 + '您想根据美金价格转换至人民币价格吗?',
    mtConfirmation, [mbYes, mbCancel], 0) <> mrYes Then Exit;
  RmbHl := cdsMain.FieldByName('折人民币汇率').AsFloat;
  With cdsDtl Do Begin
    Mark := cdsDtl.GetBookmark;
    DisableControls;
    First;
    While Not Eof Do Begin
      HhCb := FieldByName('换汇成本').AsFloat;
      Mjdj := FieldByName('产品单价').AsFloat;
      If HhCb = 0 Then HhCb := RmbHl;
      SampleData(cdsDtl, '换汇成本', HhCb);
      RmbDj := Mjdj * HhCb;
      SampleData(cdsDtl, '收购单价', RmbDj);
      SampleData(cdsDtl, '收购金额', '产品数量', '收购单价', 2, '*');
      Next;
    End;
    First;
    GotoBookmark(Mark);
    EnableControls;
  End;
end;

procedure TFrmBjd.BtntoUSDClick(Sender: TObject);
Var
  RmbHl, HhCb, Mjdj, RmbDj: Double;
  Mark: TBookmark;
Begin
  If MessageDlg('RMB -> USD' + #13#10 + '您想根据人民币价格转换至美金价格吗?',
    mtConfirmation, [mbYes, mbCancel], 0) <> mrYes Then Exit;
  RmbHl := cdsMain.FieldByName('折人民币汇率').AsFloat;
  With cdsDtl Do Begin
    Mark := cdsDtl.GetBookmark;
    DisableControls;
    First;
    While Not Eof Do Begin
      HhCb := FieldByName('换汇成本').AsFloat;
      RmbDj := FieldByName('收购单价').AsFloat;
      If HhCb = 0 Then HhCb := RmbHl;
      SampleData(cdsDtl, '换汇成本', HhCb);
      If HhCb = 0 Then
        Mjdj := 0
      Else
        MjDj := RmbDj / HhCb;
      SampleData(cdsDtl, '产品单价', MjDj);
      SampleData(cdsDtl, '总金额', '产品数量', '产品单价', 2, '*');
      Next;
    End;
    First;
    GotoBookmark(Mark);
    EnableControls;
  End;
end;

procedure TFrmBjd.cxListView1DblClick(Sender: TObject);
begin
  inherited;
  OpenAttachFile(Self,cxListView1,MainTbl,OpenNo); //打开附件
end;

procedure TFrmBjd.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '报价单';
  DtlTbl  := '报价单明细';
  KeyFld  := '报价单号';
end;

procedure TFrmBjd.FormResize(Sender: TObject);
begin
  inherited;
  cxListView1.Column[0].Width := cxListView1.Width;
end;

procedure TFrmBjd.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(WbbbBox, 'F_外币汇率表', '简写');
  FreshComboBox(JgtkBox, 'F_价格条款表', '价格条款');
  FreshComboBox(QyGkBox, 'F_起运港口', '港口');
  FreshComboBox(MdGkBox, 'F_目的港口', '港口');
  FreshComboBox(GbBox, 'F_地区国别', '英文名','ISNULL(类型,0)=0 and IsChina=0');
  FreshComboBox(View1CPGG,'F_产品规格','产品规格','规格大类='+addYH('成品规格'));
  FreshComboBox(View1BJR,'用户表','姓名');
  FreshComboBox(BgsMcBox, '公司名称', '简称');
end;

procedure TFrmBjd.OpenData(sOpenNo: string);
begin
  inherited;
  attGrpBox.Caption := Format('随付单据 ( %d 附件)',[GetAttachCount(MainTbl,OpenNo)]);
  FreshAttachList(cxListView1,MainTbl,OpenNo);  //刷新附件列表
end;

procedure TFrmBjd.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmBjd.View1CPBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  CPBh: String;
Begin
  CPBh := VarToStr(DisplayValue);
  If Trim(CPBh) = '' Then Exit;
  SampleData(cdsDtl, '产品编号', CPBh);
  WrtProductInfo(CPBh,cdsDtl);
end;

End.

