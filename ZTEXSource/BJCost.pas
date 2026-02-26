Unit BJCost;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, cxDBEdit, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, StdCtrls, cxPC, DB, ADODB,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Buttons, fcLabel, cxCurrencyEdit;

Const
  XMStr: Array[1..49] Of String =
  ('表1', '表2', '表3', '表4', '表5', '中1', '中2', '中3', '里1', '里2', '里3', '辅1', '辅2', '辅3', '辅4', '辅5',
    '绗缝车间', '裁剪车间', '缝制车间', '检验车间', '人工及委外利润',
    '间接工资及福利', '折旧费用', '水电', '机物料',
    '工资及福利', '折旧费用', '办公费用', '差旅及通讯费用', '邮寄费用', '养老保险', '税费',
    '银行结算费用', '银行资金调度贷款费用', '运费及装卸', '检品费、样品费', '参展费', '其他',
    '国外银行费用', '海运费', '保险费', '包干费', 'THC费用', '查验费', '其他',
    '银行费用', 'L/C通知费', 'FORMA费用', 'DHL');

Type
  TFrmBjCost = Class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    WLBMBox: TcxDBButtonEdit;
    Label2: TLabel;
    CPBMBox: TcxDBTextEdit;
    Label3: TLabel;
    CpmcBox: TcxDBTextEdit;
    cxPage: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    BjCbMain: TADOQuery;
    BjCbMains: TDataSource;
    BjCbMx1: TADOQuery;
    BjCbMx1s: TDataSource;
    BjCbMx2: TADOQuery;
    BjCbMx2s: TDataSource;
    BjCbMx3: TADOQuery;
    BjCbMx3s: TDataSource;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1XH: TcxGridDBColumn;
    View1DL: TcxGridDBColumn;
    View1XL: TcxGridDBColumn;
    View1XM: TcxGridDBColumn;
    View1JTMC: TcxGridDBColumn;
    View1JLDW: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1ZJE: TcxGridDBColumn;
    AutoPanel3: TAutoPanel;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxTabSheet5: TcxTabSheet;
    fcLabel1: TfcLabel;
    fcLabel2: TfcLabel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    Level2: TcxGridLevel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    Level3: TcxGridLevel;
    Label4: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label5: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label6: TLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    Label7: TLabel;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    Procedure BjCbMainNewRecord(DataSet: TDataSet);
    Procedure BjCbMx1NewRecord(DataSet: TDataSet);
    Procedure BjCbMx1AfterOpen(DataSet: TDataSet);
    Procedure BjCbMx2AfterOpen(DataSet: TDataSet);
    Procedure BjCbMx3AfterOpen(DataSet: TDataSet);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormShow(Sender: TObject);
    Procedure BjCbMainAfterOpen(DataSet: TDataSet);
    Procedure NewBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure SaveAsBtnClick(Sender: TObject);
    Procedure DelBtnClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure BjCbMainAfterEdit(DataSet: TDataSet);
    Procedure View1SLPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DJPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1ZJEPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxGridDBColumn7PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxGridDBColumn8PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxGridDBColumn9PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxGridDBColumn16PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxGridDBColumn17PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxGridDBColumn18PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    Procedure View2DataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    Procedure View3DataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    Procedure cxDBCurrencyEdit5PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure cxDBCurrencyEdit6PropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    procedure WLBMBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure PrintBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FModi: Boolean;
    FViewTab1, FViewTab2, FViewTab3, FViewTab4: Boolean; //是否允许查看Tab1,2,3,4
    Procedure SetModi(Const Value: Boolean);
    Function GetItemDL0(ItemIdx: Integer): String; Overload; //获取第一大类名称
    Function GetItemDL0(ItemStr: String): String; Overload; //获取第一大类名称
    Function GetItemXm(ItemIdx: Integer): String; Overload; //获取第二类项目名称
    Function GetItemXm(ItemStr: String): String; Overload; //获取第二类项目名称
    Function GetItemMc(ItemIdx: Integer): String; //返回某些项目的初始化具体名称
    Procedure SetViewTab; //设置可查看页面
    Procedure CalcBjCbJe; //计算报价成本和出口报价
  Public
    { Public declarations }
    OnlyView: Boolean; //是否仅仅查看数据
    ItemNo: String;
    Property Modi: Boolean Read FModi Write SetModi;
    Procedure OpenData(aItemNo: String = '' {物料编码}); //打开数据
  End;

Var
  FrmBjCost: TFrmBjCost;

Procedure OpenBjCost(OpenItemNo: String = ''; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Implementation

Uses MyPublic, Sel_Tbl, Set_Color, Sv_Data, Values,
  PreviewForm, uSelectProduct;

{$R *.dfm}

Procedure OpenBjCost(OpenItemNo: String = ''; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmBjCost := TFrmBjCost.Create(Application);
  With FrmBjCost Do Begin
    OnlyView := aOnlyView;
    OpenData(OpenItemNo);
    If MdiChild Then Begin
      ShowMdiForm(FrmBjCost, Application.MainForm);
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmBjCost.SetModi(Const Value: Boolean);
Begin
  If FModi = Value Then Exit;
  FModi := Value;
  If FModi = False Then Begin
    If BjCbMain.State In [dsInsert, dsEdit] Then BjCbMain.Post;
    If BjCbMx1.State In [dsInsert, dsEdit] Then BjCbMx1.Post;
    If BjCbMx2.State In [dsInsert, dsEdit] Then BjCbMx2.Post;
    If BjCbMx3.State In [dsInsert, dsEdit] Then BjCbMx3.Post;
  End;
  SaveBtn.Enabled := FModi And (OnlyView = False);
End;

Function TFrmBjCost.GetItemDL0(ItemIdx: Integer): String; //获取第一大类名称
Begin
  Case ItemIdx Of
    1..16: Result := '料';
    17..21: Result := '工';
    22..38: Result := '间接费用';
    39..49: Result := '销售费用';
    Else
      Result := '其他';
  End;
End;

Function TFrmBjCost.GetItemDL0(ItemStr: String): String; //获取第一大类名称
Var
  Idx, Kdx: Integer;
Begin
  Kdx := 0;
  For Idx := 1 To High(XMStr) Do Begin
    If XMStr[Idx] = ItemStr Then Begin
      Kdx := Idx;
      Break;
    End;
  End;
  Result := GetItemDL0(Kdx);
End;

Function TFrmBjCost.GetItemXm(ItemIdx: Integer): String; //获取第二类项目名称
Begin
  Case ItemIdx Of
    1..5: Result := '表';
    6..8: Result := '中';
    9..11: Result := '里';
    12..16: Result := '辅料';
    17..20: Result := '工人直接人工';
    21: Result := '委外加工';
    22..25: Result := '制造费用';
    26..32: Result := '管理费用';
    33..34: Result := '财务费用';
    35..38: Result := '销售费用';
    39..41: Result := '杂费';
    42..45: Result := '国内运费';
    46..49: Result := '其他费用';
    Else
      Result := '其他';
  End;
End;

Function TFrmBjCost.GetItemXm(ItemStr: String): String; //获取第二类项目名称
Var
  Idx, Kdx: Integer;
Begin
  Kdx := 0;
  For Idx := 1 To High(XMStr) Do Begin
    If XMStr[Idx] = ItemStr Then Begin
      Kdx := Idx;
      Break;
    End;
  End;
  Result := GetItemXm(Kdx);
End;

Procedure TFrmBjCost.OpenData(aItemNo: String = '' {物料编码或产品编码}); //打开数据
Var
  TranSQL: String;
Begin
  TranSQL := '(物料编码=' + AddYH(aItemNo) + ')';
  ReplaceSQLSet(BjCBMain, TranSQL);
  TranSQL := '(物料编码=' + AddYH(aItemNo) + ')';
  TranSQL := TranSQL + ' and (大类=''料'' Or 大类=''工'')';
  ReplaceSQLSet(BJCBMx1, TranSQL);
  TranSQL := '(物料编码=' + AddYH(aItemNo) + ')';
  TranSQL := TranSQL + ' and (大类=''间接费用'')';
  ReplaceSQLSet(BJCBMx2, TranSQL);
  TranSQL := '(物料编码=' + AddYH(aItemNo) + ')';
  TranSQL := TranSQL + ' and (大类=''销售费用'')';
  ReplaceSQLSet(BJCBMx3, TranSQL);
  Try
    ItemNo := aItemNo;
    BjCbMain.Open;
    BjCbMx1.Open;
    BjCbMx2.Open;
    BjCbMx3.Open;
    Modi := False;
    SaveAsBtn.Enabled := True And (OnlyView = False);
    DelBtn.Enabled := True And (OnlyView = False);
    CxPage.ActivePageIndex := 0;
  Except

  End;
End;

Function TFrmBjCost.GetItemMc(ItemIdx: Integer): String; //返回某些项目的初始化具体名称
Begin
  Case ItemIdx Of
    22: Result := '非管理人员非直接人工工资部分及福利、保险类';
    23: Result := '生产用折旧';
    24: Result := '生产用水电';
    25: Result := '生产领用维修等费用';
    26: Result := '管理人员工资及福利、保险类';
    27: Result := '管理用固定资产折旧';
    28: Result := '办公物料、汽车费用等';
    45: Result := '倒箱费、落箱费etc.';
    Else
      Result := '';
  End;
End;

Procedure TFrmBjCost.BjCbMainNewRecord(DataSet: TDataSet);
Var
  SLyL: String;
Begin
  With DataSet Do Begin
    If RecordCount > 0 Then Begin
      Cancel;
      First;
      Exit;
    End;
    FieldByName('物料编码').AsString := ItemNO;
    FieldByName('部门编号').AsString := PBMBH;
    FieldByName('部门名称').AsString := PBmMc;
    FieldByName('业务员编号').AsString := PUserId;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('使用人员').AsString := ';' + PuserName + ';';
    FieldByName('录入日期').AsDateTime := Date;
    SLyL := Get_Prop('报价成本默认利润率', '10');
    If IsNumber(sLyL) = False Then SLYL := '10';
    FieldByName('利润率').AsString := SLYL;
  End;
End;

Procedure TFrmBjCost.BjCbMx1NewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    FieldByName('物料编码').AsString := ItemNO;
  End;
End;

Procedure TFrmBjCost.BjCbMx1AfterOpen(DataSet: TDataSet);
Var
  Idx: Integer;
Begin
  With DataSet Do Begin
    If RecordCount > 0 Then Exit;
    For Idx := 1 To 21 Do Begin
      Append;
      FieldByName('行号').AsInteger := Idx;
      FieldByName('大类').AsString := GetItemDL0(Idx);
      FieldByName('细类').AsString := GetItemXM(Idx);
      FieldByName('项目').AsString := XmStr[Idx];
      FieldByName('具体名称').AsString := GetItemMc(Idx); //返回某些项目的初始化具体名称
      Post;
    End;
    First;
  End;
End;

Procedure TFrmBjCost.BjCbMx2AfterOpen(DataSet: TDataSet);
Var
  Idx: Integer;
Begin
  With DataSet Do Begin
    If RecordCount > 0 Then Exit;
    For Idx := 22 To 38 Do Begin
      Append;
      FieldByName('行号').AsInteger := Idx;
      FieldByName('大类').AsString := GetItemDL0(Idx);
      FieldByName('细类').AsString := GetItemXM(Idx);
      FieldByName('项目').AsString := XmStr[Idx];
      FieldByName('具体名称').AsString := GetItemMc(Idx); //返回某些项目的初始化具体名称
      Post;
    End;
    First;
  End;
End;

Procedure TFrmBjCost.BjCbMx3AfterOpen(DataSet: TDataSet);
Var
  Idx: Integer;
Begin
  With DataSet Do Begin
    If RecordCount > 0 Then Exit;
    For Idx := 39 To 49 Do Begin
      Append;
      FieldByName('行号').AsInteger := Idx;
      FieldByName('大类').AsString := GetItemDL0(Idx);
      FieldByName('细类').AsString := GetItemXM(Idx);
      FieldByName('项目').AsString := XmStr[Idx];
      FieldByName('具体名称').AsString := GetItemMc(Idx); //返回某些项目的初始化具体名称
      Post;
    End;
    First;
  End;
End;

Procedure TFrmBjCost.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmBjCost.SetViewTab; //设置可查看页面
Begin
  FViewTab1 := (Pos(UpperCase(';AllowBJGYCB;'), UpperCase(PMenu)) > 0) Or (InnerManType = 0); //允许查看或编辑报价工艺成本
  FViewTab2 := (Pos(UpperCase(';AllowBJJJFY;'), UpperCase(PMenu)) > 0) Or (InnerManType = 0); //允许查看或编辑报价间接费用
  FViewTab3 := (Pos(UpperCase(';AllowBJWLFY;'), UpperCase(PMenu)) > 0) Or (InnerManType = 0); //允许查看或编辑报价物流费用
  FViewTab4 := (Pos(UpperCase(';AllowBJLYBJ;'), UpperCase(PMenu)) > 0) Or (InnerManType = 0); //允许查看或编辑报价利润
  cxTabSheet1.Enabled := FViewTab1;
  cxTabSheet2.Enabled := FViewTab2;
  cxTabSheet3.Enabled := FViewTab3;
  cxTabSheet4.Enabled := FViewTab4;
  If FViewTab1 Or FViewTab2 Or FViewTab3 Or FViewTab4 Then Begin
    cxTabSheet1.TabVisible := True;
    cxTabSheet2.TabVisible := True;
    cxTabSheet3.TabVisible := True;
    cxTabSheet4.TabVisible := True;
    cxTabSheet5.TabVisible := False;
    If FViewTab1 Then
      CxPage.ActivePageIndex := 0
    Else
      If FViewTab2 Then
      CxPage.ActivePageIndex := 1
    Else
      If FViewTab3 Then
      CxPage.ActivePageIndex := 2
    Else
      CxPage.ActivePageIndex := 3;
    AutoPanel2.Enabled := True;
  End
  Else Begin
    cxTabSheet1.TabVisible := False;
    cxTabSheet2.TabVisible := False;
    cxTabSheet3.TabVisible := False;
    cxTabSheet4.TabVisible := False;
    cxTabSheet5.TabVisible := True;
    CxPage.ActivePageIndex := 4;
    AutoPanel2.Enabled := False;
    Modi := False;
  End;
End;

Procedure TFrmBjCost.FormShow(Sender: TObject);
Begin
  cxPage.ActivePageIndex := 0;
  SetViewTab; //设置可查看页面
  If OnlyView Then Begin
    SetColor(Self, False);
  End;
End;

Procedure TFrmBjCost.BjCbMainAfterOpen(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    If RecordCount = 0 Then
      Append;
  End;
End;

Procedure TFrmBjCost.NewBtnClick(Sender: TObject);
Var
  Ls: TStrings;
  NewNo: String;
Begin
  If Modi Then Begin
    Case MessageDlg('当前打开的数据已经修改,您想先保存数据吗?', mtConfirmation, [MbYes, MbNo, MbCancel], 0) Of
      MrYes: SaveBtn.Click;
      MrCancel: Exit;
    End;
  End;
  Ls := SelComm(Self, Nil, False);
  If Assigned(Ls) Then Begin
    NewNo := Ls.Strings[0];
    If NewNO <> '' Then Begin
      OpenData(NewNO);
      WrtComm(NewNo,BjCbMain);
      Modi := False;
    End;
  End;
End;

Procedure TFrmBjCost.SaveBtnClick(Sender: TObject);
Var
  KeyNo, ErrTxt: String;
Begin
  If Not (BjCbMain.Active And BjCbMx1.Active And BjcbMx2.Active And BjCbMx3.Active) Then Exit;
  KeyNo := Trim(BjCbMain.FieldByName('物料编码').AsString);
  If KeyNo = '' Then Begin
    ShowMessage('要保存数据,请先输入物料编码!');
    abort;
    Exit;
  End;
  ItemNo := KeyNo;
  If BjCbMain.RecordCount = 0 Then BjCbMain.Append;
  With BjCbMx1 Do Begin
    First;
    While Not Eof Do Begin
      SampleData(BjCbMx1, '物料编码', KeyNO);
      Next;
    End;
    First;
  End;
  With BjCbMx2 Do Begin
    First;
    While Not Eof Do Begin
      SampleData(BjCbMx2, '物料编码', KeyNO);
      Next;
    End;
    First;
  End;
  With BjCbMx3 Do Begin
    First;
    While Not Eof Do Begin
      SampleData(BjCbMx3, '物料编码', KeyNO);
      Next;
    End;
    First;
  End;
  If BjCbMain.State In [dsInsert, dsEdit] Then BjCbMain.Post;
  If BjCbMx1.State In [dsInsert, dsEdit] Then BjCbMx1.Post;
  If BjCbMx2.State In [dsInsert, dsEdit] Then BjCbMx2.Post;
  If BjCbMx3.State In [dsInsert, dsEdit] Then BjCbMx3.Post;
  Try
    SvData.ADOC.BeginTrans;
    BjCbMain.UpdateBatch(arCurrent);
    BjCbMx1.UpdateBatch();
    BjCbMx2.UpdateBatch();
    BjCbMx3.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
  Except
    ErrTxt := GetADOCError; //获取ADOC的错误
    If SaveAgain(BjCbMain) And
      SaveAgain(BjCbMx1) And
      SaveAgain(BjCbMx2) And
      SaveAgain(BjCbMx3) Then Begin
      Modi := False;
    End
    Else Begin
      ShowMessage(Errtxt);
    End;
  End;

End;

Procedure TFrmBjCost.SaveAsBtnClick(Sender: TObject);
Var
  KeyNo: String;
Begin
  If Not (BjCbMain.Active And BjCbMx1.Active And BjcbMx2.Active And BjCbMx3.Active) Then Exit;
  KeyNo := Trim(BjCbMain.FieldByName('物料编码').AsString);
  If InputQuery('新编码', '新物料编码', KeyNO) Then Begin
    If FldValueExist('报价成本', '物料编码', KeyNo) Then Begin
      ShowMessage('您录入的物料编码已经存在!');
      Abort;
      Exit;
    End;
    Try
      SaveAsData(BjCbMain, '报价成本', '物料编码', KeyNo,'');
      SaveAsData(BjCbMx1, '报价成本明细', '物料编码', KeyNo,'', '(大类=''料'' Or 大类=''工'')');
      SaveAsData(BjCbMx2, '报价成本明细', '物料编码', KeyNo,'', '(大类=''间接费用'')');
      SaveAsData(BjCbMx3, '报价成本明细', '物料编码', KeyNo,'', '(大类=''销售费用'')');
      OpenData(KeyNo);
    Except
    End;
  End;
End;

Procedure TFrmBjCost.DelBtnClick(Sender: TObject);
Var
  KeyNo: String;
  Qry: TAdoQuery;
Begin
  If Not (BjCbMain.Active And BjCbMx1.Active And BjcbMx2.Active And BjCbMx3.Active) Then Exit;
  KeyNo := Trim(BjCbMain.FieldByName('物料编码').AsString);
  If MessageDlg('您确实想删除该报价成本数据吗?', mtConfirmation, [MbYes, MbCancel], 0) <> MrYes Then Exit;
  Qry := TAdoQuery.Create(Self);
  Try
    With Qry Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Delete From 报价成本明细';
      SQL.Add('Where (物料编码=' + AddYH(KeyNo) + ') Or (IsNULL(物料编码,'''')='''');');

      SQL.Text := 'Delete From 报价成本';
      SQL.Add('Where (物料编码=' + AddYH(KeyNo) + ') Or (IsNULL(物料编码,'''')='''')');
      ExecSQL;
      ShowMessage('该报价成本数据已经删除!');
      OpenData('');
      Modi := False;
    End;
  Except
  End;
End;

Procedure TFrmBjCost.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmBjCost.BjCbMainAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmBjCost.View1SLPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View1 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Sl := VarAsType(DisplayValue, VarDouble);
    Dj := Dt.FieldByName('单价').AsFloat;
    Je := StrtoFloat(FormatFloat('0.00', Sl * Dj));
    With Dt Do Begin
      Edit;
      FieldByName('数量').AsCurrency := Sl;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.View1DJPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View1 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Dj := VarAsType(DisplayValue, VarDouble);
    SL := Dt.FieldByName('数量').AsFloat;
    Je := StrtoFloat(FormatFloat('0.00', Sl * Dj));
    With Dt Do Begin
      Edit;
      FieldByName('单价').AsCurrency := DJ;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.View1ZJEPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View1 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Je := VarAsType(DisplayValue, VarDouble);
    SL := Dt.FieldByName('数量').AsFloat;
    Dj := 0;
    If Sl <> 0 Then
      Dj := Je / Sl;
    With Dt Do Begin
      Edit;
      FieldByName('单价').AsCurrency := DJ;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.cxGridDBColumn7PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View2 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Sl := VarAsType(DisplayValue, VarDouble);
    Dj := Dt.FieldByName('单价').AsFloat;
    Je := StrtoFloat(FormatFloat('0.00', Sl * Dj));
    With Dt Do Begin
      Edit;
      FieldByName('数量').AsCurrency := Sl;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.cxGridDBColumn8PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View2 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Dj := VarAsType(DisplayValue, VarDouble);
    SL := Dt.FieldByName('数量').AsFloat;
    Je := StrtoFloat(FormatFloat('0.00', Sl * Dj));
    With Dt Do Begin
      Edit;
      FieldByName('单价').AsCurrency := DJ;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.cxGridDBColumn9PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View2 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Je := VarAsType(DisplayValue, VarDouble);
    SL := Dt.FieldByName('数量').AsFloat;
    Dj := 0;
    If Sl <> 0 Then
      Dj := Je / Sl;
    With Dt Do Begin
      Edit;
      FieldByName('单价').AsCurrency := DJ;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.cxGridDBColumn16PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View3 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Sl := VarAsType(DisplayValue, VarDouble);
    Dj := Dt.FieldByName('单价').AsFloat;
    Je := StrtoFloat(FormatFloat('0.00', Sl * Dj));
    With Dt Do Begin
      Edit;
      FieldByName('数量').AsCurrency := Sl;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.cxGridDBColumn17PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View3 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Dj := VarAsType(DisplayValue, VarDouble);
    SL := Dt.FieldByName('数量').AsFloat;
    Je := StrtoFloat(FormatFloat('0.00', Sl * Dj));
    With Dt Do Begin
      Edit;
      FieldByName('单价').AsCurrency := DJ;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.cxGridDBColumn18PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Sl, Dj, Je: Double;
  Dt: TDataSet;
Begin
  With View3 Do Begin
    If Not (Assigned(DataController.DataSource) And
      assigned(DataController.DataSource.DataSet)
      And DataController.DataSource.DataSet.Active) Then Exit;
    Dt := DataController.DataSource.DataSet;
    If VarType(DisplayValue) = VarNull Then Exit;
    Je := VarAsType(DisplayValue, VarDouble);
    SL := Dt.FieldByName('数量').AsFloat;
    Dj := 0;
    If Sl <> 0 Then
      Dj := Je / Sl;
    With Dt Do Begin
      Edit;
      FieldByName('单价').AsCurrency := DJ;
      FieldByName('总金额').AsCurrency := Je;
    End;
  End;
End;

Procedure TFrmBjCost.CalcBjCbJe; //计算报价成本和出口报价
Var
  OldModi: Boolean;
  BjCb, Fyl, Lyl, CKBj: Double;
Begin
  OldModi := Modi;
  With BjCbMain Do Begin
    If Not Active Then Exit;
    Edit;
    FieldByName('合计成本').AsCurrency := FieldByName('料工金额').AsCurrency +
      FieldByName('间接费用').AsCurrency + FieldByName('销售费用').AsCurrency;
    BjCb := FieldByName('合计成本').AsCurrency;
    Fyl := FieldByName('付佣率').AsCurrency;
    LyL := FieldByName('利润率').AsCurrency;
    CkBj := BjCb * (100 + FYL + LYL) / 100; //实际出口报价
    FieldByName('出口报价').AsCurrency := CkBJ;
  End;
  Modi := OldModi;
End;

Procedure TFrmBjCost.View1DataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
Var
  Value: Double;
  OldModi: Boolean;
Begin
  If Not BjCbMain.Active Then Exit;
  View1.GetFooterSumItemValue(Value, '总金额');
  OldModi := Modi;
  With BjCbMain Do Begin
    Edit;
    FieldByName('料工金额').AsCurrency := Value;
    CalcBjCbJe; //计算报价成本和出口报价
  End;
  Modi := OldModi;
End;

Procedure TFrmBjCost.View2DataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
Var
  Value: Double;
  OldModi: Boolean;
Begin
  If Not BjCbMain.Active Then Exit;
  View2.GetFooterSumItemValue(Value, '总金额');
  OldModi := Modi;
  With BjCbMain Do Begin
    Edit;
    FieldByName('间接费用').AsCurrency := Value;
    CalcBjCbJe; //计算报价成本和出口报价
  End;
  Modi := OldModi;
End;

Procedure TFrmBjCost.View3DataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
Var
  Value: Double;
  OldModi: Boolean;
Begin
  If Not BjCbMain.Active Then Exit;
  View3.GetFooterSumItemValue(Value, '总金额');
  OldModi := Modi;
  With BjCbMain Do Begin
    Edit;
    FieldByName('销售费用').AsCurrency := Value;
    CalcBjCbJe; //计算报价成本和出口报价
  End;
  Modi := OldModi;
End;

Procedure TFrmBjCost.cxDBCurrencyEdit5PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Value: Double;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  Value := VarAsType(DisplayValue, VarDouble);
  With BjCbMain Do Begin
    Edit;
    FieldByName('付佣率').AsCurrency := Value;
    CalcBjCbJe; //计算报价成本和出口报价
  End;
End;

Procedure TFrmBjCost.cxDBCurrencyEdit6PropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Value: Double;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  Value := VarAsType(DisplayValue, VarDouble);
  With BjCbMain Do Begin
    Edit;
    FieldByName('利润率').AsCurrency := Value;
    CalcBjCbJe; //计算报价成本和出口报价
  End;
End;

procedure TFrmBjCost.WLBMBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Wlbm,Flds,Cond:String;
begin
  If Modi Then Begin
    Case MessageDlg('当前打开的数据已经修改,您想先保存数据吗?', mtConfirmation, [MbYes, MbNo, MbCancel], 0) Of
      MrYes: SaveBtn.Click;
      MrCancel: Exit;
    End;
  End;
  Flds := Get_Prop('[报价成本]管理列表字段', '物料编码,录入日期,产品名称,合计成本,出口报价,业务员名称');
  Cond:='(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := ' and (部门编号=' + AddYH(PBmbh) + ')';
    2: Cond := ' and ((使用人员 Like ''%;' + PUserName + ';%'') Or (业务员编号=''' + PUserId + '''))';
  End;
  WlBm:=SelTbl('报价成本','物料编码',Cond,'录入日期',Flds);
  If WlBm='' Then Exit;
  OpenData(WlBM);
end;

procedure TFrmBjCost.PrintBtnClick(Sender: TObject);
Var
  No, cs: String;
Begin
  If Modi Then SaveBtn.Click ;
  No := Trim(BjCbMain.FieldByName('物料编码').AsString);
  If No = '' Then Begin
    ShowMessage('物料编码空白,不能打印!');
    Exit;
  End;
  AddPrnTask('报价成本', NO); //添加打印任务
  cs := GetRptList('报价成本', '报价成本', True);
  ViewReport(Self, cs, cs, '', '报价成本', '物料编码', No);
end;

End.

