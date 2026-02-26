unit OutMoney;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ExtCtrls, AutoPnl, dxPageControl, cxControls, RXCtrls,
  StdCtrls, Buttons, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, RXDBCtrl, Mask, DBCtrls,
  cxMRUEdit, WNNumberEdit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxCurrencyEdit, cxPC, cxCheckBox,
  TypePublic, rxToolEdit;

type
  TFrmOutMoney = class(TForm)
    OutMoney: TADOQuery;
    OutMoneys: TDataSource;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    dxTabSheet2: TdxTabSheet;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    RxLabel1: TRxLabel;
    Label1: TLabel;
    NoBox: TEdit;
    OpenBtn: TSpeedButton;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    RxDBComboEdit1: TRxDBComboEdit;
    Label6: TLabel;
    RxDBComboEdit2: TRxDBComboEdit;
    Label7: TLabel;
    RxDBComboEdit3: TRxDBComboEdit;
    Label8: TLabel;
    DBEdit3: TDBEdit;
    Label9: TLabel;
    RxDBComboEdit4: TRxDBComboEdit;
    Label10: TLabel;
    cxDBMRUEdit1: TcxDBMRUEdit;
    Label11: TLabel;
    cxXmEdit: TcxDBMRUEdit;
    Label12: TLabel;
    DBEdit4: TDBEdit;
    Label13: TLabel;
    DBEdit5: TDBEdit;
    Label14: TLabel;
    DBEdit6: TDBEdit;
    Label15: TLabel;
    DBMemo1: TDBMemo;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExitBtn: TBitBtn;
    AutoPanel4: TAutoPanel;
    Label16: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label17: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label18: TLabel;
    Label19: TLabel;
    ComboEdit1: TComboEdit;
    ComboEdit2: TComboEdit;
    Label20: TLabel;
    NumEdit1: TWNNumberEdit;
    Label21: TLabel;
    NumEdit2: TWNNumberEdit;
    AdvBtn: TSpeedButton;
    SeeBtn: TSpeedButton;
    OutList: TADOQuery;
    OutLists: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1FKBH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1YSDJH: TcxGridDBColumn;
    View1PZH: TcxGridDBColumn;
    View1RKDH: TcxGridDBColumn;
    View1WXFPH: TcxGridDBColumn;
    View1CGHTH: TcxGridDBColumn;
    View1KHBH: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1FKLX: TcxGridDBColumn;
    View1KXXM: TcxGridDBColumn;
    View1MJJE: TcxGridDBColumn;
    View1MJHL: TcxGridDBColumn;
    View1RMBJE: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1YWYBH: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1BMBH: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1LRY: TcxGridDBColumn;
    Label22: TLabel;
    cxDBMRUEdit2: TcxDBMRUEdit;
    Label23: TLabel;
    NxhthBox: TcxDBMRUEdit;
    Label24: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label25: TLabel;
    FKYHBox: TcxDBComboBox;
    cxDBCheckBox1: TcxDBCheckBox;
    Label26: TLabel;
    DBEdit7: TDBEdit;
    View1SFSH: TcxGridDBColumn;
    View1SHSDH: TcxGridDBColumn;
    procedure NewBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure OpenBtnClick(Sender: TObject);
    procedure RxDBComboEdit1ButtonClick(Sender: TObject);
    procedure RxDBComboEdit2ButtonClick(Sender: TObject);
    procedure RxDBComboEdit3ButtonClick(Sender: TObject);
    procedure RxDBComboEdit4ButtonClick(Sender: TObject);
    procedure DBEdit4Exit(Sender: TObject);
    procedure OutMoneyAfterEdit(DataSet: TDataSet);
    procedure OutMoneyAfterInsert(DataSet: TDataSet);
    procedure ExitBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure OutMoneyNewRecord(DataSet: TDataSet);
    procedure SeeBtnClick(Sender: TObject);
    procedure AdvBtnClick(Sender: TObject);
    procedure dxPageChange(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ComboEdit2ButtonClick(Sender: TObject);
    procedure ComboEdit1ButtonClick(Sender: TObject);
    procedure NxhthBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    FCond: string;
    FModi: Boolean;
    FBllState:TBllState;
    function GetDefCond: string; //获取界面上的查询条件
    procedure SetModi(const Value: Boolean);
    procedure SetBllState(const Value:TBllState);
    procedure OpenData(aOpenNo: string);
    function SaveData: Boolean;
    procedure UpdateLinkBill; //保存单证相关数据
  public
    { Public declarations }
    OpenNo: string; //打开的号码
    OnLyView: Boolean; //仅仅浏览数据
    property Modi: Boolean read FModi write SetModi;
    property BllState:TBllState read FBllState write SetBllState;
  end;

procedure OpenOutMoney(aOpenNO: string; aBllState:TBllState = btEdit; MdiChild:
  Boolean = True);

var
  FrmOutMoney: TFrmOutMoney;

implementation

uses MyPublic, Set_Color, Sv_Data, Values, Sel_Tbl, SelClient, Get_Cond;

{$R *.dfm}

procedure OpenOutMoney(aOpenNO: string; aBllState:TBllState = btEdit; MdiChild:
  Boolean = True);
begin
  FrmOutMoney := TFrmOutMoney.Create(Application);
  with FrmOutMoney do begin
    OpenNo := aOpenNO;
    BllState := aBllState;
    if MdiChild then begin
      ShowMdiForm(FrmOutMoney);
    end
    else begin
      ShowModal;
      Free;
    end;
  end;
end;

procedure TFrmOutMoney.SetBllState(const Value: TBllState);
begin
  if FBllState=Value then Exit;
  FBllState := Value;
end;

procedure TFrmOutMoney.SetModi(const Value: Boolean);
begin
  if FModi = Value then Exit;
  if Value then begin
    if OnlyView then Exit;
  end;
  FModi := Value and (not OnLyView);
  SaveBtn.Enabled := FModi and (not OnLyView);
end;

procedure TFrmOutMoney.OpenData(aOpenNo: string);
var
  TranSQL: string;
begin
  aOpenNo := Trim(aOpenNo);
  OpenNo := aOpenNO;
  TranSQL := '付款编号=''' + aOpenNo + '''';
  ReplaceSQLSet(OutMoney, TranSQL);
  try
    NoBox.Text := aOpenNo;
    OutMoney.Open;
    if OutMoney.RecordCount = 0 then begin
      OutMoney.Append;
      OutMoney.FieldByName('付款编号').AsString := aOpenNo;
    end;
    if OutMoney.State in [dsInsert, dsEdit] then OutMoney.Post;
    Modi := False;
  except
  end;
end;

function TFrmOutMoney.SaveData: Boolean;
var
  Kxxm: string;
begin
  Result := False;
  with OutMoney do begin
    if not Active then Exit;
    if Trim(FieldByName('付款编号').AsString) = '' then begin
      ShowMessage('付款编号为空,不允许保存数据!');
      Exit;
    end;
    if FieldByName('人民币金额').AsCurrency = 0 then begin
      ShowMessage('您必须输入金额数据,否则不允许保存数据!');
      Abort;
    end;
    if Trim(FieldByName('款项项目').AsString) = '' then begin
      ShowMessage('您必须输入款项项目,否则不允许保存数据!');
      Abort;
    end;
    Kxxm := Trim(FieldByName('款项项目').AsString);
    if (Trim(FieldByName('采购合同号').AsString) = '') and (Kxxm =
      '支付工厂货款') then begin
      ShowMessage('您必须输入采购合同号,否则不允许保存数据!');
      Abort;
    end;
    if State in [dsInsert, dsEdit] then Post;
    try
      SvData.ADOC.BeginTrans;
      UpdateBatch();
      SvData.ADOC.CommitTrans;
      UpdateLinkBill; //保存单证相关数据
      Result := True;
      Modi := False;
    except
      SvData.ADOC.RollbackTrans;
      Result := SaveAgain(OutMoney);
      if Result then
        Modi := False
      else
        ShowMessage('不能保存数据,请重试!');
    end;
  end;
end;

procedure TFrmOutMoney.NewBtnClick(Sender: TObject);
var
  NewNo, DefaLeft: string;
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存数据吗?', mtWarning,
      MbYesNoCancel, 0) of
      MrYes:
        if not SaveData then Exit;
      MrNo: Modi := False;
      MrCancel: Exit;
    end;
  end;
  DefaLeft := 'FK' + FormatDateTime('yy', Date);
  NewNo := GetNextMaxNo('付款记录', '付款编号', DefaLeft, XhLen);
  OpenData(NewNo);
end;

procedure TFrmOutMoney.FormShow(Sender: TObject);
begin
  DxPage.ActivePageIndex := 0;
  CxDateEdit1.Date := GoMonth(Date,BackMons);
  CxDateEdit2.Date := MonEndDay(Date);
  FreshComboBox(cxXmEdit.Properties.LookupItems, '费用项目', '费用项目',
    '类型<>1');
  FreshComboBox(NxHthBox.Properties.LookupItems, '购销合同', '合同编号',
    '(ISNULL(合计金额,0)-ISNULL(付款金额,0)>0)', '合同编号');
  FreshComboBox(FKYHBox.Properties.Items, '付款记录', '付款银行');
  if Trim(OpenNo) = '' then
    NewBtn.Click
  else
    OpenData(OpenNO);
  if OnLyView then begin
    SetColor(Self, False);
  end;
  View1.OptionsData.Editing := False;
  View1.CustRestoreFromIni();
  CxGrid1.Enabled := True;
end;

procedure TFrmOutMoney.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle = FsMdiChild then Action := CaFree;
end;

procedure TFrmOutMoney.OpenBtnClick(Sender: TObject);
var
  No: string;
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存数据吗?', mtWarning,
      MbYesNoCancel, 0) of
      MrYes:
        if not SaveData then Exit;
      MrNo: Modi := False;
      MrCancel: Exit;
    end;
  end;
  Modi := False;
  No := SelTbl('付款记录', '付款编号', '', '日期');
  if No <> '' then begin
    OpenData(No);
  end;
end;

procedure TFrmOutMoney.RxDBComboEdit1ButtonClick(Sender: TObject);
var
  Fph: string;
begin
  Fph := SelTbl('信用证条款', '发票号', '', '发票日期',
    '发票号,发票日期,合同号,客户订单号,客户简称,客户名称,部门名称,业务员名称,制单员名称');
  if Fph <> '' then begin
    OutMoney.Edit;
    OutMoney.FieldByName('外销发票号').AsString := Fph;
  end;
end;

procedure TFrmOutMoney.RxDBComboEdit2ButtonClick(Sender: TObject);
var
  Hth: string;
  Qry: TAdoQuery;
begin
  Hth := SelTbl('入库单', '入库单号', '', '制单日期',
    '入库单号,制单日期,工厂编号,工厂名称,部门名称,操作员名称');
  if Hth <> '' then begin
    Qry := TAdoQuery.Create(Self);
    try
      Qry.Connection := SvData.ADOC;
      Qry.SQL.Text :=
        'Select 入库单号,内销合同号 As 采购合同号,工厂编号 As 客户编号,工厂名称 As 客户名称,操作员编号 As 业务员编号,操作员名称 As 业务员名称,部门编号,部门名称 From 入库单';
      Qry.SQL.Add('Where 入库单号=''' + Hth + '''');
      Qry.Open;
      if Qry.RecordCount > 0 then begin
        CopyRecord(Qry, OutMoney);
      end;
      Qry.Close;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmOutMoney.RxDBComboEdit3ButtonClick(Sender: TObject);
var
  KhBh, KhMc: string;
begin
  KhBh := MySelClient(True,'客户编号');
  if KhBh <> '' then begin
    Khmc := GetFldValue('客户表', '客户名称', '客户编号=''' + KhBH +
      '''');
    OutMoney.Edit;
    OutMoney.FieldByName('客户编号').AsString := KhBh;
    if KhMc <> '' then
      OutMoney.FieldByName('客户名称').AsString := KhMc;
  end;
end;

procedure TFrmOutMoney.RxDBComboEdit4ButtonClick(Sender: TObject);
var
  YwyMc: string;
  Qry: TAdoQuery;
begin
  YwyMc := SelTbl('用户表', '姓名', '', '',
    '部门编号,部门名称,编号,姓名');
  if YwyMc <> '' then begin
    Qry := TAdoQuery.Create(Self);
    try
      Qry.Connection := SvData.ADOC;
      Qry.SQL.Text :=
        'Select 编号 As 业务员编号,姓名 As 业务员名称,部门编号,部门名称 From 用户表';
      Qry.SQL.Add('Where 姓名=''' + YwyMc + '''');
      Qry.Open;
      if Qry.RecordCount > 0 then begin
        CopyRecord(Qry, OutMoney);
      end;
      Qry.Close;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmOutMoney.DBEdit4Exit(Sender: TObject);
var
  DEdt: TDbEdit;
  MjJe, MjHl, RmbJe: Double;
begin
  DEdt := Sender as TDbEdit;
  if not DEdt.Modified then Exit;
  DEdt.Modified := False;
  with OutMoney do begin
    Mjje := FieldByName('美金金额').AsCurrency;
    MjHl := FieldByName('美金汇率').AsCurrency;
    if MjHl = 0 then begin
      MjHl := GetUSDHL('USD'); //获取外币的汇率
      Edit;
      FieldByName('美金汇率').AsFloat := MjHl;
    end;
    RmbJe := Mjje * MJHl;
    if RmbJe <> 0 then begin
      Edit;
      FieldByName('人民币金额').AsString := MyFormatFloat('0.00', RmbJe);
    end;
  end;
end;

procedure TFrmOutMoney.OutMoneyAfterEdit(DataSet: TDataSet);
begin
  Modi := True;
end;

procedure TFrmOutMoney.OutMoneyAfterInsert(DataSet: TDataSet);
begin
  Modi := True;
end;

procedure TFrmOutMoney.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmOutMoney.SaveBtnClick(Sender: TObject);
begin
  if SaveData and OutList.Active then begin
    OutList.Close;
    OutList.Open;
  end;
end;

procedure TFrmOutMoney.DelBtnClick(Sender: TObject);
var
  FKBh: string;
  Qry: TAdoQuery;
begin
  if IsAdmin=False then begin
    ShowMessage('提示:只有系统管理员才能删除数据!');
    Exit;
  end;
  if not OutMoney.Active then Exit;
  FKBh := Trim(OutMoney.FieldByName('付款编号').AsString);
  if MessageDlg('您确实想删除付款记录[' + FKbh + ']吗?', mtWarning,
    [MbYes, MbCancel], 0) <> MrYes then
    Exit;
  Qry := TAdoQuery.Create(Self);
  try
    Qry.Connection := SvData.Adoc;
    Qry.SQL.Text := 'Delete From 付款记录';
    Qry.SQL.Add('Where 付款编号=''' + FKBH + '''');
    Qry.ExecSQL;
    Modi := False;
    ShowMessage('付款记录[' + FKbh + ']已经删除!');
    if OutList.Active then begin
      OutList.Close;
      OutList.Open;
    end;
    NewBtn.Click;
  finally
    Qry.Free;
  end;
end;

procedure TFrmOutMoney.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存数据吗?', mtWarning,
      MbYesNoCancel, 0) of
      MrYes:
        if not SaveData then CanClose := False;
      MrCancel: CanClose := False;
    end;
  end;
end;

procedure TFrmOutMoney.OutMoneyNewRecord(DataSet: TDataSet);
begin
  OutMoney.Edit;
  OutMoney.FieldByName('付款编号').AsString := OpenNo;
  OutMoney.FieldByName('日期').AsDateTime := Date;
  OutMoney.FieldByName('录入员').AsString := PUserName;
  OutMoney.FieldByName('美金汇率').AsFloat := GetUSDHL('USD');
    //获取外币的汇率
end;

function TFrmOutMoney.GetDefCond: string; //获取界面上的查询条件
var
  Cond: string;
begin
  Cond := '';
  if Year(CxDateEdit1.Date) > 1980 then begin
    if Cond <> '' then Cond := Cond + ' And ';
    Cond := Cond + 'CONVERT(VarChar(8),日期,112)>=''' +
      FormatDateTime('yyyymmdd', CxDateEdit1.Date) + '''';
  end;
  if Year(CxDateEdit2.Date) > 1980 then begin
    if Cond <> '' then Cond := Cond + ' And ';
    Cond := Cond + 'CONVERT(VarChar(8),日期,112)<=''' +
      FormatDateTime('yyyymmdd', CxDateEdit2.Date) + '''';
  end;
  if Trim(ComboEdit1.Text) <> '' then begin
    if Cond <> '' then Cond := Cond + ' And ';
    Cond := Cond + '入库单号=''' + Trim(ComboEdit1.Text) + '''';
  end;
  if Trim(ComboEdit2.Text) <> '' then begin
    if Cond <> '' then Cond := Cond + ' And ';
    Cond := Cond + '(客户编号=''' + Trim(ComboEdit2.Text) + '''';
    Cond := Cond + ' Or 客户名称 Like ''%' + Trim(ComboEdit2.Text) + '%'')';
  end;
  if NumEdit1.Value <> 0 then begin
    if Cond <> '' then Cond := Cond + ' And ';
    Cond := Cond + '人民币金额>=' + FloatToStr(NumEdit1.Value);
  end;
  if NumEdit2.Value <> 0 then begin
    if Cond <> '' then Cond := Cond + ' And ';
    Cond := Cond + '人民币金额<=' + FloatToStr(NumEdit2.Value);
  end;
  Result := Trim(Cond);
end;

procedure TFrmOutMoney.SeeBtnClick(Sender: TObject);
begin
  FCond := GetDefCond;
  if (FCond = '') and (StopDate <> '') then begin
    FCond := 'CONVERT(VarChar(8),日期,112)>=''' + StopDate + '''';
  end;
  ReplaceSQLSet(OutList, FCond);
  try
    OutList.Open;
  except
    CopyTo(OutList.SQL.Text);
  end;
end;

procedure TFrmOutMoney.AdvBtnClick(Sender: TObject);
begin
  FCond := GetCond('付款记录', Self);
  if (FCond = '') and (StopDate <> '') then begin
    FCond := 'CONVERT(VarChar(8),日期,112)>=''' + StopDate + '''';
  end;
  ReplaceSQLSet(OutList, FCond);
  try
    OutList.Open;
  except
    CopyTo(OutList.SQL.Text);
  end;
end;

procedure TFrmOutMoney.dxPageChange(Sender: TObject);
begin
  if DxPage.ActivePageIndex = 1 then begin
    if not OutList.Active then SeeBtn.Click;
  end;
end;

procedure TFrmOutMoney.View1DblClick(Sender: TObject);
var
  FKBh: string;
begin
  FKBh := Trim(OutList.FieldByName('付款编号').AsString);
  if FKBh = '' then Exit;
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存数据吗?', mtWarning,
      MbYesNoCancel, 0) of
      MrYes:
        if not SaveData then Exit;
      MrNo: Modi := False;
      MrCancel: Exit;
    end;
  end;
  OpenData(FKBh);
  DxPage.ActivePageIndex := 0;

end;

procedure TFrmOutMoney.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

procedure TFrmOutMoney.ComboEdit2ButtonClick(Sender: TObject);
var
  KhBh: string;
begin
  KhBh := MySelClient(True,'客户编号');
  if KhBh <> '' then begin
    ComboEdit2.Text := Khbh;
  end;
end;

procedure TFrmOutMoney.ComboEdit1ButtonClick(Sender: TObject);
var
  Hth: string;
begin
  Hth := SelTbl('入库单', '入库单号', '', '制单日期',
    '入库单号,制单日期,工厂编号,工厂名称,部门名称,操作员名称');
  if Hth <> '' then begin
    ComboEdit1.Text := Hth;
  end;
end;

procedure TFrmOutMoney.NxhthBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Hth: string;
  Qry: TAdoQuery;
begin
  if VarType(DisplayValue) = VarNull then Exit;
  Hth := VarAsType(DisplayValue, VarString);
  OutMoney.Edit;
  OutMoney.FieldByName('采购合同号').AsString := Hth;
  Qry := TAdoQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text :=
      'Select 合同编号,Sum(IsNULL(金额,0)) As 合计金额 From 购销合同明细';
    Qry.SQL.Add('Where 合同编号=''' + Hth + '''');
    Qry.SQL.Add('Group By 合同编号');
    Qry.Open;
    OutMoney.Edit;
    OutMoney.FieldByName('采购合同金额').AsCurrency :=
      Qry.FieldByName('合计金额').AsCurrency;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Text :=
      'Select 客户编号,客户简称,客户名称,业务员名称 From 购销合同';
    Qry.SQL.Add('Where 合同编号=''' + Hth + '''');
    Qry.Open;
    OutMoney.Edit;
    OutMoney.FieldByName('客户编号').AsString :=
      Qry.FieldByName('客户编号').AsString;
    OutMoney.FieldByName('客户名称').AsString :=
      Qry.FieldByName('客户名称').AsString;
    OutMoney.FieldByName('业务员名称').AsString :=
      Qry.FieldByName('业务员名称').AsString;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmOutMoney.UpdateLinkBill; //保存单证相关数据
var
  Kxxm, Fph, RQ: string;
  WbJe, RmbJe: Double;
  Qry: TADOQuery;
begin
  Kxxm := Trim(OutMoney.FieldByName('款项项目').AsString);
  Fph := Trim(OutMoney.FieldByName('外销发票号').AsString);
  WbJe := OutMoney.FieldByName('美金金额').AsFloat;
  RmbJe := OutMoney.FieldByName('人民币金额').AsFloat;
  Rq := FormatDateTime('yyyy"-"mm"-"dd',
    OutMoney.FieldByName('日期').asDateTime);
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  if Kxxm = '支付美金运费' then begin
    Qry.SQL.Text := 'Update 统计资料 SET ';
    Qry.SQl.Add(' 运费金额=' + FloatToStr(Wbje) + ',');
    Qry.SQl.Add(' 运费外币支付日期=' + AddYH(RQ));
    Qry.SQL.Add('Where 发票号=' + AddYH(Fph));
  end;
  if Kxxm = '支付人民币运费' then begin
    Qry.SQL.Text := 'Update 统计资料 SET ';
    Qry.SQl.Add(' 人民币运费=' + FloatToStr(Rmbje) + ',');
    Qry.SQl.Add(' 运费本币支付日期=' + AddYH(RQ));
    Qry.SQL.Add('Where 发票号=' + AddYH(Fph));
  end;
  if Kxxm = '支付保险费($)' then begin
    Qry.SQL.Text := 'Update 统计资料 SET ';
    Qry.SQl.Add(' 保险费=' + FloatToStr(Wbje) + ',');
    Qry.SQl.Add(' 保费支付日期=' + AddYH(RQ));
    Qry.SQL.Add('Where 发票号=' + AddYH(Fph));
  end;
  if Kxxm = '支付佣金($)' then begin
    Qry.SQL.Text := 'Update 统计资料 SET ';
    Qry.SQl.Add(' 佣金=' + FloatToStr(Wbje) + ',');
    Qry.SQl.Add(' 佣金支付日期=' + AddYH(RQ));
    Qry.SQL.Add('Where 发票号=' + AddYH(Fph));
  end;
  if Kxxm = '支付其他($)' then begin
    Qry.SQL.Text := 'Update 统计资料 SET ';
    Qry.SQl.Add(' 其他1=' + FloatToStr(Wbje));
    Qry.SQL.Add('Where 发票号=' + AddYH(Fph));
  end;
  if Kxxm = '支付其他(￥)' then begin
    Qry.SQL.Text := 'Update 统计资料 SET ';
    Qry.SQl.Add(' 其他2=' + FloatToStr(Wbje));
    Qry.SQL.Add('Where 发票号=' + AddYH(Fph));
  end;
  try
    if Trim(Qry.SQL.Text) <> '' then begin
      try
        Qry.ExecSQL;
      except
        CopyTo(Qry.SQL.Text);
        ShowMessage('不能更新单证数据!');
      end;
    end;
  finally
    Qry.Free;
  end;

end;

end.

