unit SCDDGzd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, DB, ADODB, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, cxButtonEdit;

type
  TFrmSCDDGzd = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlTop: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    SeeBtn: TcxButton;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    V1SCCTDH: TcxGridDBColumn;
    v1DDH: TcxGridDBColumn;
    v1GDY: TcxGridDBColumn;
    v1YHSJ: TcxGridDBColumn;
    v1ZGSHSJ: TcxGridDBColumn;
    v1CQ: TcxGridDBColumn;
    v1KHJC: TcxGridDBColumn;
    v1KHDDH: TcxGridDBColumn;
    v1CPMC: TcxGridDBColumn;
    v1SL: TcxGridDBColumn;
    v1SCGC: TcxGridDBColumn;
    v1GDRY: TcxGridDBColumn;
    v1CJ: TcxGridDBColumn;
    v1FZ: TcxGridDBColumn;
    v1CX: TcxGridDBColumn;
    v1MLDWQ: TcxGridDBColumn;
    v1SBDWQ: TcxGridDBColumn;
    v1CKDWQ: TcxGridDBColumn;
    v1BZDDWQ: TcxGridDBColumn;
    v1ZXDWQ: TcxGridDBColumn;
    v1ML: TcxGridDBColumn;
    v1CHZT: TcxGridDBColumn;
    OpenTimer1: TTimer;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveBtn: TcxButton;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxTab1: TcxTabControl;
    cxTab2: TcxTabControl;
    Label3: TLabel;
    V1DEPT: TcxGridDBColumn;
    V1YWY: TcxGridDBColumn;
    V1CZR: TcxGridDBColumn;
    V1WCDWQ: TcxGridDBColumn;
    V1BZ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    V1PSJQ: TcxGridDBColumn;
    BoxDDH: TcxButtonEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure OpenTimer1Timer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxTab1Change(Sender: TObject);
    procedure cxTab2Change(Sender: TObject);
    procedure v1SCGCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxDDHKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenData;
  end;

var
  FrmSCDDGzd: TFrmSCDDGzd;

implementation

uses
  Sv_Data, Values, MyPublic, DateUtils, PrintGrid, cxGridExportLink, SelClient, Sel_DDH;

{$R *.dfm}

procedure TFrmSCDDGzd.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  SaveBtn.Enabled := False;
end;

procedure TFrmSCDDGzd.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmSCDDGzd.v1SCGCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  CID := MySelClient('客户简称',2,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  if CID='' then Exit;
  SampleData(cdsMain,'生产工厂',CID);
end;

procedure TFrmSCDDGzd.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmSCDDGzd.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmSCDDGzd.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  chState:String;
begin
  inherited;
  Kdx := View1.GetItemIndex('出货状态');
  if Kdx<>-1 then begin
    chState := variantAsString(aviewInfo.GridRecord.Values[Kdx]);
    if chState='出货中' then Begin
      ACanvas.Brush.Color := $0047D5FE;
    End else
    if chState='已出货' then Begin
      ACanvas.Brush.Color := clLime;
    End;
  end;
end;

procedure TFrmSCDDGzd.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmSCDDGzd.BoxDDHKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=13 then begin
    OpenData;
  end;
end;

procedure TFrmSCDDGzd.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  BoxDDH.Text := DDH;
end;

procedure TFrmSCDDGzd.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  SaveBtn.Enabled := True;
end;

procedure TFrmSCDDGzd.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  SaveBtn.Enabled := False;
end;

procedure TFrmSCDDGzd.cxButton1Click(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;

end;

procedure TFrmSCDDGzd.cxButton2Click(Sender: TObject);
var
  sTitle,sSub:string;
begin
  inherited;
  sTitle := Format('生产订单-跟踪单',[]);
  sSub := Format('日期：%s至%s',[formatdatetime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDateEdit1.Date),
                                 formatdatetime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDateEdit2.Date)]);
  PrintGridView(View1,nil,sTitle,sSub);
end;

procedure TFrmSCDDGzd.cxTab1Change(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmSCDDGzd.cxTab2Change(Sender: TObject);
begin
  inherited;
  case cxTab2.TabIndex of
    0: cxdateEdit1.Date := Date - 7;
    1: cxdateEdit1.Date := goMonth(Date,-1);
    2: cxdateEdit1.Date := goMonth(Date,-3);
    3: cxdateEdit1.Date := goMonth(Date,-6);
    4: begin
         cxdateEdit1.Clear;
         cxdateEdit2.Clear;
       end;
  end;
  OpenData;
end;

procedure TFrmSCDDGzd.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmSCDDGzd.FormCreate(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Date := Date-7;
  cxDateEdit2.Date := Date;
end;

procedure TFrmSCDDGzd.OpenData;
var
  TranSQL,sTab:string;
begin
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  TranSQL:='(1=1)';
  if cxTab2.TabIndex<(cxTab2.Tabs.Count-1) then begin   //如果不是最后一个全部选项卡
    if YearOf(cxDateEdit1.Date)>1910 then begin
      TranSQL := TranSQL + ' AND CONVERT(varChar(8),验货时间,112)>=' +ADDYH(cxDateEdit1.Date);
    end;
    if YearOf(cxDateEdit2.Date)>1910 then begin
      TranSQL := TranSQL + ' AND CONVERT(varChar(8),验货时间,112)<=' +ADDYH(cxDateEdit2.Date);
    end;
  end;

  sTab:='';
  if cxTab1.TabIndex<>-1 then begin
    sTab := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  end;
  if sTab='全部' then sTab:='';

  if cxTab1.TabIndex=0 then begin
    TranSQL := TranSQL +' AND (出货状态='+addYH(sTab)+' OR ISNULL(出货状态,SPACE(0))=SPACE(0) )';
  end else begin
    if sTab<>'' then begin
      TranSQL := TranSQL +' AND (出货状态='+addYH(sTab)+')';
    end;
  end;
  if TRIM(boxDDH.Text)<>'' then Begin        //如果指定查询订单号，则强制搜索订单号
    TranSQL := '订单号 LIKE ' +ADDYH('%'+boxDDH.Text+'%');
  End;
  ReplaceSQLSet(cdsMain,TranSQL);
  try
    cdsMain.Open;
  except
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmSCDDGzd.OpenTimer1Timer(Sender: TObject);
begin
  inherited;
  OpenTimer1.Enabled := False;
  View1.LoadGridSet();

  OpenData;
  
  FreshComboBox(TcxComboBoxProperties(v1GDRY.Properties).Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(v1CHZT.Properties).Items,'F_出货状态','出货状态','','编码');
  if TcxComboBoxProperties(v1CHZT.Properties).Items.Count=0 then begin
    SetStrToList('未出货;出货中;已出货;待定;暂停;全部',TcxComboBoxProperties(v1CHZT.Properties).Items);
  end;
  cxTab1.Tabs.Assign(TcxComboBoxProperties(v1CHZT.Properties).Items);
end;

end.
