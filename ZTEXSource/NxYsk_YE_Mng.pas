Unit NxYsk_YE_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, Buttons, RXCtrls, AutoPnl, ADODB,
  cxButtonEdit, cxGridExportLink;

Type
  TFrmNxYskYE = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Bevel4: TBevel;
    rxlbl1: TRxLabel;
    LblInit: TLabel;
    LblSET: TLabel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    ExportBtn: TBitBtn;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    Label3: TLabel;
    BoxGS: TcxComboBox;
    View1GS: TcxGridDBColumn;
    View1MON: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1QCYE: TcxGridDBColumn;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    BatchBtn: TSpeedButton;
    BtnSave: TSpeedButton;
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure BoxGSPropertiesCloseUp(Sender: TObject);
    Procedure ExportBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure BatchBtnClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure DelRecBtnClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure LblSETClick(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure View1KHJCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1KHJCPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnSaveClick(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure cdsMainAfterDelete(DataSet: TDataSet);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
    HasModiData:Boolean;  //是否已经修改了数据
    InitMon: String;
    Procedure FreshLblInit;   //刷新初始年月标签
    Function GetSSGS(): String;   //获取所属公司
    procedure DeleteNoQCYE;  //删除没有期初余额的数据
  Public
    { Public declarations }
    Procedure OpenData;  //打开数据
  End;

Var
  FrmNxYskYE: TFrmNxYskYE;

procedure OpenNxyskQCYE;  //打开内销应收期初余额

Implementation

Uses
  Sv_Data, MyPublic, Values, NxYszk_HZB, PrintGrid,SelClient;

{$R *.dfm}

{ TFrmNxYskYE }

procedure OpenNxyskQCYE;  //打开内销应收期初余额
begin
  FrmNxYskYE:=TFrmNxYskYE.Create(Application.MainForm);
  ShowMdiForm(FrmNxYskYE);
end;

procedure TFrmNxYskYE.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  cdsMain.Append;
end;

procedure TFrmNxYskYE.BatchBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  JC,toJC:string;
  Mark:TBookmark;
begin
  inherited;
  if MessageYesCancel('批量增加会将未添加的所有国内工厂自动加入列表中!'+#13+'注:退出时,期初余额为0的数据行将自动删除!')<>mrYes then Exit;
  Qry:=CreateAdoQ();
  View1.BeginUpdate;
  try
    toJC:='';
    Qry.SQL.Add('SELECT 客户简称 FROM 客户表 ');
    Qry.SQL.Add('WHERE 国别=''中国'' AND ISNULL(删除,0)=1 ');
    Qry.SQL.Add('ORDER BY 客户简称 ');
    Qry.Open;
    while not Qry.Eof do begin
      JC:=GetSS(Qry,'客户简称');
      if JC<>'' then begin
        if cdsMain.Locate('客户简称',JC,[])=False then begin
          if toJC='' then toJC:=JC;
          cdsMain.Append;
          SampleData(cdsMain,'客户简称',JC);
          HasModiData:=True;  //是否已经修改了数据
        end;
      end;
      Qry.Next;
    end;
    Qry.Close;
    if toJC<>'' then begin
      if cdsMain.Locate('客户简称',toJC,[])=False then begin
        cdsMain.First;
      end;
    end;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

Procedure TFrmNxYskYE.BoxGSPropertiesCloseUp(Sender: TObject);
Begin
  Inherited;
  SeeBtn.Click;
End;

procedure TFrmNxYskYE.BtnSaveClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  BtnSave.Enabled := False;
end;

procedure TFrmNxYskYE.cdsMainAfterDelete(DataSet: TDataSet);
begin
  inherited;
  BtnSave.Enabled := False;
end;

procedure TFrmNxYskYE.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  BtnSave.Enabled := True;
end;

procedure TFrmNxYskYE.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  HasModiData:=False;  //是否已经修改了数据
end;

procedure TFrmNxYskYE.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  BtnSave.Enabled := False;
end;

procedure TFrmNxYskYE.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'所属公司',GetSSGS());
  SampleData(cdsMain,'年月',InitMon);
  SampleData(cdsMain,'客户简称',' ');
  SetNull(DataSet);
  if InitMon='' then MessageError('所属年月为空值!');
end;

procedure TFrmNxYskYE.DeleteNoQCYE;   //删除没有期初余额的数据
begin
  if cdsMain.Active=False then Exit;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  cdsMain.Filter := '期初余额=0';
  try
    cdsMain.Filtered := True;
    cdsMain.First;
    while not cdsMain.Eof do begin
      cdsMain.Delete;
    end;
  finally
    cdsMain.Filtered:= False;
    cdsMain.Filter:='';
  end;
end;

procedure TFrmNxYskYE.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要删除选择的记录吗?')<>mrYes then Exit;
  View1.Controller.DeleteSelection;
end;

Procedure TFrmNxYskYE.ExitBtnClick(Sender: TObject);
Begin
  Inherited;
  Close;
End;

Procedure TFrmNxYskYE.ExportBtnClick(Sender: TObject);
Var
  Dlg: TSaveDialog;
Begin
  Dlg := TSaveDialog.Create(Self);
  Try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter := 'Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := Format('%s-%s.xls',[rxlbl1.Caption,FormatDateTime('yyyymmdd',Date)]);
    If Dlg.Execute Then Begin
      ExportGridToExcel(Dlg.FileName, cxGrid1, True, True);
    End;
  Finally
    Dlg.Free;
  End;
End;

procedure TFrmNxYskYE.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if HasModiData then DeleteNoQCYE;  //删除没有期初余额的数据
end;

procedure TFrmNxYskYE.FormResize(Sender: TObject);
begin
  inherited;
  LblSET.Left := LblInit.Left + LblInit.Width + 8;
end;

procedure TFrmNxYskYE.FormShow(Sender: TObject);
begin
  inherited;
  Self.OnResize(Self);
end;

Procedure TFrmNxYskYE.FreshLblInit;   //刷新初始年月标签
Var
  SSGS: String;
Begin
  SSGS := GetSSGS();   //获取所属公司;
  InitMon := GetNxYSInitMon(SSGS, LblInit);  //获取所属公司的内销应收的初始年月
End;

Function TFrmNxYskYE.GetSSGS: String;
Var
  SSGS: String;
Begin
  If BoxGS.ItemIndex = -1 Then
    BoxGS.ItemIndex := 0;
  If BoxGS.ItemIndex >= 0 Then Begin
    SSGS := BoxGS.Properties.Items[BoxGS.ItemIndex];
  End
  Else Begin
    SSGS := PGSJC;
  End;
  Result := SSGS;
End;

procedure TFrmNxYskYE.LblSETClick(Sender: TObject);
var
  sMon:string;
begin
  inherited;
  sMon := InitMon;
  if InputQuery('修改内销应收初始年月','初始年月',sMon)=False then Exit;
  sMon := Trim(sMon);
  if Length(sMon)<>6 then begin
    MessageError(Format('格式错误! 初始年月格式必须如"%s",长度为6位!',[sMon]));
    Exit;
  end;

  DSQL.Clear;
  DSQL.Add('UPDATE 内销应收款期初余额表 ');
  DSQL.Add('   SET 年月='+addYH(sMon) );
  DSQL.Add('WHERE 所属公司='+addYH(GetSSGS()) );
  DSQL.Add('  AND 年月='+addYH(InitMon) );
  DSQL.Add('  AND ISNULL(停用,0)=0 ' );
  try
    RunSQL(DSQL);
    InitMon := sMon;
    FreshLblInit;   //刷新初始年月标签
    OpenData;
  except on E: Exception do begin
      CopyTo(DSQL.Text);
      MessageError('错误:'+E.Message+#13+DSQL.Text);
    end;
  end;
end;

Procedure TFrmNxYskYE.OpenData;   //打开数据
Var
  SSGS, TranSQL: String;  //获取所属公司;
Begin
  If InitMon = '' Then
    FreshLblInit;   //刷新初始年月标签
  SSGS := GetSSGS();   //获取所属公司;
  If cdsMain.Active Then
    cdsMain.Close;
  TranSQL := '所属公司=' + addYH(SSGS) + ' AND 年月=' + addYH(InitMon)+' AND ISNULL(停用,0)=0 ';
  ReplaceSQLSet(cdsMain, TranSQL);
  Try
    cdsMain.Open;
  Except
    On E: Exception Do
      ShowADOCError(cdsMain, E);
  End;

End;

Procedure TFrmNxYskYE.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  FreshComboBox(BoxGS.Properties.Items, '公司名称', '简称', '', '默认 DESC');
  BoxGS.ItemIndex := 0;
  View1.LoadGridSet();
  FreshLblInit;   //刷新初始年月标签
  OpenData;
End;

Procedure TFrmNxYskYE.PrintBtnClick(Sender: TObject);
Begin
  Inherited;
  PrintGridView(View1, nil, '内销应收账款余额表');
End;

procedure TFrmNxYskYE.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmNxYskYE.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmNxYskYE.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmNxYskYE.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmNxYskYE.View1KHJCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  JC:string;
begin
  inherited;
  JC := MySelClient('客户简称',1);   //默认选择国内工厂
  if JC='' then Exit;
  SampleData(cdsMain,'客户简称',JC);
end;

procedure TFrmNxYskYE.View1KHJCPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JC:string;
begin
  inherited;
  JC := VarToStr(DisplayValue);
  if JC='' then Exit;
  if FldValueExist('客户表','客户简称',JC)=False then begin
    MessageConfirmation(Format('客户"%s"在客户表中不存在,请确认是否是新客户!',[JC]));
  end;
  SampleData(cdsMain,'客户简称',JC);
end;

End.

