Unit HtZFMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxRadioGroup, Buttons, cxPC,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  ADODB, cxMRUEdit, cxButtonEdit, cxBlobEdit, cxCalendar,TypePublic;

Type
  TFrmHTZFMng = Class(TForm)
    TopPnl: TAutoPanel;
    Label1: TLabel;
    TopPnl2: TAutoPanel;
    Label2: TLabel;
    HtLxBox: TcxComboBox;
    cxRB1: TcxRadioButton;
    cxRB2: TcxRadioButton;
    Bevel1: TBevel;
    ZFBtn: TBitBtn;
    HYBtn: TBitBtn;
    ViewBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1HJJS: TcxGridDBColumn;
    View1WBBB: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1SKJE: TcxGridDBColumn;
    View1XSML: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1QYGK: TcxGridDBColumn;
    View1MDGK: TcxGridDBColumn;
    View1ZCSJ: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    View1WXHTH: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    View1FKJE: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    View1JHSJYQ: TcxGridDBColumn;
    View1CHRQ: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    View1KHBH: TcxGridDBColumn;
    View1KHLXR: TcxGridDBColumn;
    View1KHDZ: TcxGridDBColumn;
    View1KHDH: TcxGridDBColumn;
    View1KHCZ: TcxGridDBColumn;
    View1DZYJ: TcxGridDBColumn;
    View1BGSMC: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1BGSKHX: TcxGridDBColumn;
    View1BMBH: TcxGridDBColumn;
    View1YWYBH: TcxGridDBColumn;
    View1SPJL: TcxGridDBColumn;
    View1ZGQM: TcxGridDBColumn;
    View1ZGRQ: TcxGridDBColumn;
    View1ZGYJ: TcxGridDBColumn;
    View1ZGSH: TcxGridDBColumn;
    View1JLQM: TcxGridDBColumn;
    View1JLRQ: TcxGridDBColumn;
    View1JLYJ: TcxGridDBColumn;
    View1JLSH: TcxGridDBColumn;
    View1ZJLQM: TcxGridDBColumn;
    View1ZJLRQ: TcxGridDBColumn;
    View1ZJLYJ: TcxGridDBColumn;
    View1ZJLSH: TcxGridDBColumn;
    View1SYRY: TcxGridDBColumn;
    Level2: TcxGridLevel;
    ButtomPbl: TAutoPanel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    Level3: TcxGridLevel;
    Splitter1: TSplitter;
    WxhtList: TADOQuery;
    SGhtList: TADOQuery;
    SGhtLists: TDataSource;
    WxhtLists: TDataSource;
    OpenTimer: TTimer;
    Procedure FormCreate(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure cxRB1Click(Sender: TObject);
    Procedure cxRB2Click(Sender: TObject);
    Procedure HtLxBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure HtLxBoxPropertiesCloseUp(Sender: TObject);
    Procedure ZFBtnClick(Sender: TObject);
    Procedure HYBtnClick(Sender: TObject);
    Procedure ViewBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FDisRun: Boolean;
    FRb: Integer;
    FReOpen: Boolean; //是否强制刷新数据

    Procedure OpenData; //根据条件打开数据
    Procedure ZFWxht(aNO: String); //作废一外销合同
    Procedure HYWxht(aNO: String); //还原一外销合同
    Procedure ZFNxht(aNO: String;MustReOpen:Boolean=True); //作废一采购合同
    Procedure HYNxht(aNO: String); //还原一采购合同
    Procedure AskZFNxht(wxhtNo: String); //询问并废外销合同相关的内销合同
  Public
    { Public declarations }
  End;

Var
  FrmHTZFMng: TFrmHTZFMng;

Implementation

Uses Wait, MyPublic, Sv_Data, Values, WxHt, NxHt;

{$R *.dfm}

Procedure TFrmHTZFMng.FormCreate(Sender: TObject);
Begin
  FDIsRun := True;
  FRb := 1;
  cxRB1.Checked := True;
  ZFBtn.Enabled := True;
  HYBtn.Enabled := False;
  HtLxBox.ItemIndex := 0;
  cxPage1.ActivePageIndex := 0;
  cxPage1.HideTabs := True;
End;

Procedure TFrmHTZFMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmHTZFMng.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
  View2.CustSaveToIni();
  View3.CustSaveToIni();
End;

Procedure TFrmHTZFMng.FormShow(Sender: TObject);
Begin
  View1.CustRestoreFromIni();
  View2.CustRestoreFromIni();
  View3.CustRestoreFromIni();
End;

Procedure TFrmHTZFMng.OpenData; //根据条件打开数据
Begin
  If FDisRun Then Exit;
  Case cxPage1.ActivePageIndex Of
    0: Begin
        If WxhtList.Active And (FReOpen = False) Then Exit;
      End;
    1: Begin
        If SGhtList.Active And (FReOpen = False) Then Exit;
      End;
  End;
  Case HtLxBox.ItemIndex Of
    0: Begin //外销合同
        With WxhtList Do Begin
          If Active Then Close;
          SQL.Clear;
          SQL.Text := 'Select 合同号,日期,国别,客户简称,客户名称,合计数量,外币币别,合计金额,收款金额,销售毛利,客户订单号,起运港口,目的港口,装船时间,部门名称,业务员名称';
          If FRb = 1 Then
            SQL.Add('From 外销合同')
          Else
            SQL.Add('From 作废外销合同');
          SQL.Add('Order By 合同号');
        End;
      End;
    1: Begin
        With SghtList Do Begin
          If Active Then Close;
          SQL.Clear;
          SQL.Text := 'Select 合同编号,签订时间,外销合同号,客户简称,客户名称,合计数量,合计金额,币别,付款金额';
          If FRb = 1 Then
            SQL.Add('From 购销合同')
          Else
            SQL.Add('From 作废购销合同');
          SQL.Add('Order By 合同编号');
        End;
      End;
  End;
  Try
    Screen.Cursor := crSQLWait;
    ShowWait('正在打开数据,请稍候......');
    Try
      Case cxPage1.ActivePageIndex Of
        0: WxhtList.Open;
        1: SGhtList.Open;
      End;
      FReOpen := False;
    Except
      CopyTo(WxhtList.SQL.Text + #13 + SghtList.SQL.Text);
      ShowADOCError;
    End;
  Finally
    Screen.Cursor := crDefault;
    FreeWait;
  End;
End;

Procedure TFrmHTZFMng.OpenTimerTimer(Sender: TObject);
Begin
  OpenTimer.Enabled := False;
  FDisRun := False;
  FReOpen := True;
  OpenData; //根据条件打开数据
End;

Procedure TFrmHTZFMng.cxRB1Click(Sender: TObject);
Begin
  FRb := 1;
  ZFBtn.Enabled := True;
  HYBtn.Enabled := False;
  FReOpen := True;
  OpenData; //根据条件打开数据
  View1.Styles.Content := Nil;
  View2.Styles.Content := Nil;
  View1.Styles.Background := Nil;
  View2.Styles.Background := Nil;
End;

Procedure TFrmHTZFMng.cxRB2Click(Sender: TObject);
Begin
  FRb := 2;
  ZFBtn.Enabled := False;
  HYBtn.Enabled := True;
  FReOpen := True;
  OpenData; //根据条件打开数据
  View1.Styles.Content := SvData.cxStyle6;
  View2.Styles.Content := SvData.cxStyle6;
  View1.Styles.Background := SvData.cxStyle6;
  View2.Styles.Background := SvData.cxStyle6;
End;

Procedure TFrmHTZFMng.HtLxBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  If VarType(DisplayValue) In [varNULL, varEmpty] Then
    ss := ''
  Else
    ss := VarAsType(DisplayValue, varString);
  ss := Trim(ss);
  If ss = '' Then ss := HtLxBox.Properties.Items.Strings[0];
  Case HtLxBox.Properties.Items.IndexOf(ss) Of
    0: cxPage1.ActivePageIndex := 0;
    1: cxPage1.ActivePageIndex := 1;
    Else
      cxPage1.ActivePageIndex := 0;
  End;
  FReOpen := True;
  OpenData; //根据条件打开数据
End;

Procedure TFrmHTZFMng.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHTZFMng.HtLxBoxPropertiesCloseUp(Sender: TObject);
Var
  ss: String;
Begin
  ss := HtLxBox.Text;
  ss := Trim(ss);
  If ss = '' Then ss := HtLxBox.Properties.Items.Strings[0];
  Case HtLxBox.Properties.Items.IndexOf(ss) Of
    0: cxPage1.ActivePageIndex := 0;
    1: cxPage1.ActivePageIndex := 1;
    Else
      cxPage1.ActivePageIndex := 0;
  End;
  FReOpen := True;
  OpenData; //根据条件打开数据
End;

Procedure TFrmHTZFMng.ZFBtnClick(Sender: TObject);
Var
  KeyTbl, KeyFld, aNO: String;
  View: TcxGridDBTableView;
  Kdx: Integer;
  v: Variant;
  Dt: TDataSet;
Begin
  Case HtLxBox.ItemIndex Of
    0: Begin
        KeyTbl := '外销合同';
        KeyFld := '合同号';
        View := View1;
      End;
    1: Begin
        KeyTbl := '购销合同';
        KeyFld := '合同编号';
        View := View2;
      End;
    Else
      exit;
  End;
  If View.DataController.Controller.SelectedRecordCount = 0 Then Begin
    ShowMessage('要作废合同,请先选择合同号!');
    exit;
  End;
  Kdx := View.GetItemIndex(KeyFld);
  If Kdx = -1 Then Begin
    ShowMessage('不能定位列[' + KeyFld + ']!');
    Exit;
  End;
  v := View.DataController.Controller.SelectedRecords[0].Values[Kdx];
  If VarType(v) In [varnull, varempty] Then
    aNO := ''
  Else
    aNo := VarAsType(v, varString);
  aNO := Trim(aNO);
  Dt := View.DataController.DataSource.DataSet;
  If Assigned(Dt) = False Then Exit;
  Kdx := -1;
  If Dt.FindField('收款金额') <> Nil Then Begin
    Kdx := View.GetItemIndex('收款金额');
    v := View.DataController.Controller.SelectedRecords[0].Values[Kdx];
    If Not (VarType(v) In [varnull, varempty]) Then Begin
      If VarAsType(v, varDouble) <> 0 Then Begin
        ShowMessage('合同号[' + aNO + '收款金额大于零,不能作废!');
        Exit;
      End;
    End;
  End;
  If Dt.FindField('付款金额') <> Nil Then Begin
    Kdx := View.GetItemIndex('付款金额');
    v := View.DataController.Controller.SelectedRecords[0].Values[Kdx];
    If Not (VarType(v) In [varnull, varempty]) Then Begin
      If VarAsType(v, varDouble) <> 0 Then Begin
        ShowMessage('合同号[' + aNO + '付款金额大于零,不能作废!');
        Exit;
      End;
    End;
  End;

  If aNO = '' Then Exit;
  If MessageDlg('警告:您确实想作废合同号[' + aNo + ']吗?', mtConfirmation, [mbYes, mbCancel], 0) <> MrYes Then
    Exit;
  Case HtLxBox.ItemIndex Of
    0: Begin
        ZFWxht(aNO); //作废一外销合同
      End;
    1: Begin
        ZFNxht(aNO); //作废一采购合同
      End;
    Else
      exit;
  End;
End;

Procedure TFrmHTZFMng.ZFWxht(aNO: String); //作废一外销合同
Var
  Qry1, Qry2, QryMx1, QryMx2: TADOQuery;
Begin
  Qry1 := TADOQuery.Create(Self);
  Qry2 := TADOQuery.Create(Self);
  QryMx1 := TADOQuery.Create(Self);
  QryMx2 := TADOQuery.Create(Self);
  Qry1.Connection := SvData.ADOC;
  Qry2.Connection := SvData.ADOC;
  QryMx1.Connection := SvData.ADOC;
  QryMx2.Connection := SvData.ADOC;
  Qry1.LockType := ltBatchOptimistic;
  Qry2.LockType := ltBatchOptimistic;
  QryMx1.LockType := ltBatchOptimistic;
  QryMx2.LockType := ltBatchOptimistic;
  Try
    Qry1.SQL.Text := 'Select * From 外销合同 Where 合同号=' + AddYH(aNo);
    Qry2.SQL.Text := 'Select * From 作废外销合同 Where 合同号=' + AddYH(aNo);
    QryMx1.SQL.Text := 'Select * From 外销合同明细 Where 合同号=' + AddYH(aNo) + ' Order By 序号';
    QryMx2.SQL.Text := 'Select * From 作废外销合同明细 Where 合同号=' + AddYH(aNo) + ' Order By 序号';
    Qry1.Open;
    Qry2.Open;
    QryMx1.Open;
    QryMx2.Open;
    If Qry2.RecordCount = 0 Then Begin
      If Qry1.RecordCount > 0 Then Begin
        Qry2.Append;
        CopyRecord(Qry1, Qry2);
        SampleData(Qry2, '作废时间', Date, True);
      End;
      QryMx1.First;
      While Not QryMx1.Eof Do Begin
        QryMx2.Append;
        CopyRecord(QryMx1, QryMx2);
        SampleData(QryMx2, '作废时间', Date, True);
        QryMx1.Next;
      End;
      Qry1.Close;
      Qry1.SQL.Clear;
      Qry1.SQL.Add('Delete From 外销合同明细 Where 合同号=' + AddYH(aNo) + ';');
      Qry1.SQL.Add('Delete From 外销合同 Where 合同号=' + AddYH(aNo) + ';');
      If Qry2.State In [dsInsert, dsEdit] Then Qry2.Post;
      If QryMx2.State In [dsInsert, dsEdit] Then QryMx2.Post;
      Try
        SvData.ADOC.BeginTrans;
        Qry2.UpdateBatch();
        QryMx2.UpdateBatch();
        Qry1.ExecSQL;
        SvData.ADOC.CommitTrans;
        AskZFNxht(aNo); //询问并废外销合同相关的内销合同
      Except
        SvData.ADOC.RollbackTrans;
        ShowADOCError;
      End;
      FReOpen := True;
      OpenData; //根据条件打开数据
    End
    Else Begin
      ShowMessage('错误:已经存在相同号码的作废合同,请删除该作废合同后,再操作!');
    End;
  Finally
    Qry1.Free;
    Qry2.Free;
    QryMx1.Free;
    QryMx2.Free;
  End;
End;

Procedure TFrmHTZFMng.AskZFNxht(wxhtNo: String); //询问并废外销合同相关的内销合同
Var
  Qry: TADOQuery;
  Cnt: Integer;
  aNO: String;
  ZFLink: Boolean;
Begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Distinct 合同编号 From 购销合同';
  Qry.SQL.Add('Where 外销合同号=' + AddYH(wxhtNo));
  Try
    Qry.Open;
    Cnt := Qry.RecordCount;
    ZFLink := False;
    If Cnt = 0 Then Begin
      ShowMessage('外销合同[' + aNo + ']无相关的内销合同,无需同时作废.');
    End
    Else Begin
      If MessageDlg('外销合同[' + aNo + ']有 [' + inttostr(Cnt) + '] 个采购合同,您需要同时作废吗?', mtConfirmation, [mbYes, mbCancel], 0) = MrYes Then Begin
        ZFLink := True;
      End;
    End;
    If ZFLink = True Then Begin
      Qry.First;
      While Not Qry.Eof Do Begin
        aNo := Trim(Qry.FieldByName('合同编号').AsString);
        ZFNxht(aNO,False);
        Qry.Next;
      End;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmHTZFMng.ZFNxht(aNO: String;MustReOpen:Boolean=True); //作废一采购合同
Var
  Qry1, Qry2, QryMx1, QryMx2: TADOQuery;
Begin
  Qry1 := TADOQuery.Create(Self);
  Qry2 := TADOQuery.Create(Self);
  QryMx1 := TADOQuery.Create(Self);
  QryMx2 := TADOQuery.Create(Self);
  Qry1.Connection := SvData.ADOC;
  Qry2.Connection := SvData.ADOC;
  QryMx1.Connection := SvData.ADOC;
  QryMx2.Connection := SvData.ADOC;
  Qry1.LockType := ltBatchOptimistic;
  Qry2.LockType := ltBatchOptimistic;
  QryMx1.LockType := ltBatchOptimistic;
  QryMx2.LockType := ltBatchOptimistic;
  Try
    Qry1.SQL.Text := 'Select * From 购销合同 Where 合同编号=' + AddYH(aNo);
    Qry2.SQL.Text := 'Select * From 作废购销合同 Where 合同编号=' + AddYH(aNo);
    QryMx1.SQL.Text := 'Select * From 购销合同明细 Where 合同编号=' + AddYH(aNo) + ' Order By 序号';
    QryMx2.SQL.Text := 'Select * From 作废购销合同明细 Where 合同编号=' + AddYH(aNo) + ' Order By 序号';
    Qry1.Open;
    Qry2.Open;
    QryMx1.Open;
    QryMx2.Open;
    If Qry2.RecordCount = 0 Then Begin
      If Qry1.RecordCount > 0 Then Begin
        Qry2.Append;
        CopyRecord(Qry1, Qry2);
        SampleData(Qry2, '作废时间', Date, True);
      End;
      QryMx1.First;
      While Not QryMx1.Eof Do Begin
        QryMx2.Append;
        CopyRecord(QryMx1, QryMx2);
        SampleData(QryMx2, '作废时间', Date, True);
        QryMx1.Next;
      End;
      Qry1.Close;
      Qry1.SQL.Clear;
      Qry1.SQL.Add('Delete From 购销合同明细 Where 合同编号=' + AddYH(aNo) + ';');
      Qry1.SQL.Add('Delete From 购销合同 Where 合同编号=' + AddYH(aNo) + ';');
      If Qry2.State In [dsInsert, dsEdit] Then Qry2.Post;
      If QryMx2.State In [dsInsert, dsEdit] Then QryMx2.Post;
      Try
        SvData.ADOC.BeginTrans;
        Qry2.UpdateBatch();
        QryMx2.UpdateBatch();
        Qry1.ExecSQL;
        SvData.ADOC.CommitTrans;
      Except
        SvData.ADOC.RollbackTrans;
        ShowADOCError;
      End;
      FReOpen := True;
      if MustReOpen then OpenData; //根据条件打开数据
    End
    Else Begin
      ShowMessage('错误:已经存在相同号码的作废合同,请删除该作废合同后,再操作!');
    End;
  Finally
    Qry1.Free;
    Qry2.Free;
    QryMx1.Free;
    QryMx2.Free;
  End;
End;

Procedure TFrmHTZFMng.HYWxht(aNO: String); //还原一外销合同
Var
  Qry1, Qry2, QryMx1, QryMx2: TADOQuery;
Begin
  Qry1 := TADOQuery.Create(Self);
  Qry2 := TADOQuery.Create(Self);
  QryMx1 := TADOQuery.Create(Self);
  QryMx2 := TADOQuery.Create(Self);
  Qry1.Connection := SvData.ADOC;
  Qry2.Connection := SvData.ADOC;
  QryMx1.Connection := SvData.ADOC;
  QryMx2.Connection := SvData.ADOC;
  Qry1.LockType := ltBatchOptimistic;
  Qry2.LockType := ltBatchOptimistic;
  QryMx1.LockType := ltBatchOptimistic;
  QryMx2.LockType := ltBatchOptimistic;
  Try
    Qry1.SQL.Text := 'Select * From 作废外销合同 Where 合同号=' + AddYH(aNo);
    Qry2.SQL.Text := 'Select * From 外销合同 Where 合同号=' + AddYH(aNo);
    QryMx1.SQL.Text := 'Select * From 作废外销合同明细 Where 合同号=' + AddYH(aNo) + ' Order By 序号';
    QryMx2.SQL.Text := 'Select * From 外销合同明细 Where 合同号=' + AddYH(aNo) + ' Order By 序号';
    Qry1.Open;
    Qry2.Open;
    QryMx1.Open;
    QryMx2.Open;
    If (Qry2.RecordCount = 0) And (Qry1.RecordCount > 0) Then Begin
      Qry2.Append;
      CopyRecord(Qry1, Qry2);
      SampleData(Qry2, '作废时间', Date, True);

      QryMx1.First;
      While Not QryMx1.Eof Do Begin
        QryMx2.Append;
        CopyRecord(QryMx1, QryMx2);
        QryMx1.Next;
      End;
      Qry1.Close;
      Qry1.SQL.Clear;
      Qry1.SQL.Add('Delete From 作废外销合同明细 Where 合同号=' + AddYH(aNo) + ';');
      Qry1.SQL.Add('Delete From 作废外销合同 Where 合同号=' + AddYH(aNo) + ';');
      If Qry2.State In [dsInsert, dsEdit] Then Qry2.Post;
      If QryMx2.State In [dsInsert, dsEdit] Then QryMx2.Post;
      Try
        SvData.ADOC.BeginTrans;
        Qry2.UpdateBatch();
        QryMx2.UpdateBatch();
        Qry1.ExecSQL;
        SvData.ADOC.CommitTrans;
      Except
        SvData.ADOC.RollbackTrans;
        ShowADOCError;
      End;
      FReOpen := True;
      OpenData; //根据条件打开数据
    End
    Else Begin
      If (Qry1.RecordCount = 0) Then
        ShowMessage('错误:没有可还原的合同数据,不能还原!');
      If (Qry2.RecordCount > 0) Then
        ShowMessage('错误:已经存在相同号码合同,不能还原!');
    End;
  Finally
    Qry1.Free;
    Qry2.Free;
    QryMx1.Free;
    QryMx2.Free;
  End;
End;

Procedure TFrmHTZFMng.HYNxht(aNO: String); //还原一采购合同
Var
  Qry1, Qry2, QryMx1, QryMx2: TADOQuery;
Begin
  Qry1 := TADOQuery.Create(Self);
  Qry2 := TADOQuery.Create(Self);
  QryMx1 := TADOQuery.Create(Self);
  QryMx2 := TADOQuery.Create(Self);
  Qry1.Connection := SvData.ADOC;
  Qry2.Connection := SvData.ADOC;
  QryMx1.Connection := SvData.ADOC;
  QryMx2.Connection := SvData.ADOC;
  Qry1.LockType := ltBatchOptimistic;
  Qry2.LockType := ltBatchOptimistic;
  QryMx1.LockType := ltBatchOptimistic;
  QryMx2.LockType := ltBatchOptimistic;
  Try
    Qry1.SQL.Text := 'Select * From 作废购销合同 Where 合同编号=' + AddYH(aNo);
    Qry2.SQL.Text := 'Select * From 购销合同 Where 合同编号=' + AddYH(aNo);
    QryMx1.SQL.Text := 'Select * From 作废购销合同明细 Where 合同编号=' + AddYH(aNo) + ' Order By 序号';
    QryMx2.SQL.Text := 'Select * From 购销合同明细 Where 合同编号=' + AddYH(aNo) + ' Order By 序号';
    Qry1.Open;
    Qry2.Open;
    QryMx1.Open;
    QryMx2.Open;
    If (Qry2.RecordCount = 0) And (Qry1.RecordCount > 0) Then Begin
      Qry2.Append;
      CopyRecord(Qry1, Qry2);
      SampleData(Qry2, '作废时间', Date, True);

      QryMx1.First;
      While Not QryMx1.Eof Do Begin
        QryMx2.Append;
        CopyRecord(QryMx1, QryMx2);
        QryMx1.Next;
      End;
      Qry1.Close;
      Qry1.SQL.Clear;
      Qry1.SQL.Add('Delete From 作废购销合同明细 Where 合同编号=' + AddYH(aNo) + ';');
      Qry1.SQL.Add('Delete From 作废购销合同 Where 合同编号=' + AddYH(aNo) + ';');
      If Qry2.State In [dsInsert, dsEdit] Then Qry2.Post;
      If QryMx2.State In [dsInsert, dsEdit] Then QryMx2.Post;
      Try
        SvData.ADOC.BeginTrans;
        Qry2.UpdateBatch();
        QryMx2.UpdateBatch();
        Qry1.ExecSQL;
        SvData.ADOC.CommitTrans;
      Except
        SvData.ADOC.RollbackTrans;
        ShowADOCError;
      End;
      FReOpen := True;
      OpenData; //根据条件打开数据
    End
    Else Begin
      If (Qry1.RecordCount = 0) Then
        ShowMessage('错误:没有可还原的合同数据,不能还原!');
      If (Qry2.RecordCount > 0) Then
        ShowMessage('错误:已经存在相同号码合同,不能还原!');
    End;
  Finally
    Qry1.Free;
    Qry2.Free;
    QryMx1.Free;
    QryMx2.Free;
  End;
End;

Procedure TFrmHTZFMng.HYBtnClick(Sender: TObject);
Var
  KeyTbl, KeyFld, aNO: String;
  View: TcxGridDBTableView;
  Kdx: Integer;
  v: Variant;
Begin
  Case HtLxBox.ItemIndex Of
    0: Begin
        KeyTbl := '外销合同';
        KeyFld := '合同号';
        View := View1;
      End;
    1: Begin
        KeyTbl := '购销合同';
        KeyFld := '合同编号';
        View := View2;
      End;
    Else
      exit;
  End;
  If View.DataController.Controller.SelectedRecordCount = 0 Then Begin
    ShowMessage('要作废合同,请先选择合同号!');
    exit;
  End;
  Kdx := View.GetItemIndex(KeyFld);
  If Kdx = -1 Then Begin
    ShowMessage('不能定位列[' + KeyFld + ']!');
    exit;
  End;
  v := View.DataController.Controller.SelectedRecords[0].Values[Kdx];
  aNo := VarAsType(v, varString);
  aNO := Trim(aNO);
  If aNO = '' Then Exit;
  If MessageDlg('警告:您确实想还原合同号[' + aNo + ']吗?', mtConfirmation, [mbYes, mbCancel], 0) <> MrYes Then
    Exit;
  Case HtLxBox.ItemIndex Of
    0: Begin
        HYWxht(aNO); //作废一外销合同
      End;
    1: Begin
        HYNxht(aNO); //作废一采购合同
      End;
    Else
      exit;
  End;
End;

Procedure TFrmHTZFMng.ViewBtnClick(Sender: TObject);
Var
  KeyTbl, KeyFld, aNO: String;
  View: TcxGridDBTableView;
  Kdx: Integer;
  v: Variant;
Begin
  Case HtLxBox.ItemIndex Of
    0: Begin
        KeyTbl := '外销合同';
        KeyFld := '合同号';
        View := View1;
      End;
    1: Begin
        KeyTbl := '购销合同';
        KeyFld := '合同编号';
        View := View2;
      End;
    Else
      exit;
  End;
  If View.DataController.Controller.SelectedRecordCount = 0 Then Begin
    ShowMessage('要作废合同,请先选择合同号!');
    exit;
  End;
  Kdx := View.GetItemIndex(KeyFld);
  If Kdx = -1 Then Begin
    ShowMessage('不能定位列[' + KeyFld + ']!');
    exit;
  End;
  v := View.DataController.Controller.SelectedRecords[0].Values[Kdx];
  aNo := VarAsType(v, varString);
  aNO := Trim(aNO);
  If aNO = '' Then Exit;
  Case HtLxBox.ItemIndex Of
    0: Begin
        Case FRb Of
          1: OpenWxht(aNO,nil,btReadOnly);
          2: OpenWxht(aNO,nil,btReadOnly);
        End;
      End;
    1: Begin
        Case FRb Of
          1: OpenNxht(aNO,nil, True, False, False);
          2: OpenNxht(aNO,nil, True, False, True);
        End;
      End;
  End;
End;

End.

