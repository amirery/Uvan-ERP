Unit Wxht_NxHt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, cxDropDownEdit, cxCalendar,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit,
  Buttons, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  DateUtils, ADODB, cxGridCustomPopupMenu, cxGridPopupMenu, cxCurrencyEdit,
  Menus, cxMRUEdit, cxBlobEdit, cxGridExportLink, cxCheckBox, Printers,
  Pgt_Controls, PgtPanel, VirtualTrees, TypePublic;

Type
  TFrmWxhtNxht = Class(TForm)
    TopPnl: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    WxhthBox: TcxButtonEdit;
    KhMcBox: TcxButtonEdit;
    NxHthBox: TcxButtonEdit;
    GcmcBox: TcxButtonEdit;
    cxDateEdit1: TcxDateEdit;
    SeeBtn: TSpeedButton;
    SpeedButton2: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    Label5: TLabel;
    cxDateEdit2: TcxDateEdit;
    WxhtNxht: TADOQuery;
    WxhtNxhts: TDataSource;
    Timer1: TTimer;
    GridMenu: TcxGridPopupMenu;
    PopupMenu1: TPopupMenu;
    WxMnu: TMenuItem;
    NxMnu: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    View1WXHTH: TcxGridDBColumn;
    View1WXHTQDRQ: TcxGridDBColumn;
    View1WXHTJE: TcxGridDBColumn;
    View1SHJE: TcxGridDBColumn;
    View1SHRQ: TcxGridDBColumn;
    View1CQ: TcxGridDBColumn;
    View1NXHT: TcxGridDBColumn;
    View1GC: TcxGridDBColumn;
    View1CHRQ: TcxGridDBColumn;
    View1FKRQ: TcxGridDBColumn;
    View1CGHTJE: TcxGridDBColumn;
    View1YJJHSJ: TcxGridDBColumn;
    View1SJJHSJ: TcxGridDBColumn;
    View1FKJE: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    PrnBtn: TSpeedButton;
    N1: TMenuItem;
    ExportMnu: TMenuItem;
    View1JHSJYQ: TcxGridDBColumn;
    View1ZX: TcxGridDBColumn;
    Label7: TLabel;
    cxDateEdit3: TcxDateEdit;
    Label8: TLabel;
    cxDateEdit4: TcxDateEdit;
    Label9: TLabel;
    Label10: TLabel;
    cxDateEdit5: TcxDateEdit;
    cxDateEdit6: TcxDateEdit;
    Label11: TLabel;
    cxDateEdit7: TcxDateEdit;
    Label12: TLabel;
    cxDateEdit8: TcxDateEdit;
    Label13: TLabel;
    Label14: TLabel;
    cxDateEdit9: TcxDateEdit;
    cxDateEdit10: TcxDateEdit;
    Label15: TLabel;
    cxDateEdit11: TcxDateEdit;
    Label16: TLabel;
    cxDateEdit12: TcxDateEdit;
    Label17: TLabel;
    cxDateEdit13: TcxDateEdit;
    Label18: TLabel;
    cxDateEdit14: TcxDateEdit;
    Bevel1: TBevel;
    InfoPnl: TPgtPanel;
    Vst: TVirtualStringTree;
    N2: TMenuItem;
    LinkMnu: TMenuItem;
    View1Cgzx: TcxGridDBColumn;
    View1RKRQ: TcxGridDBColumn;
    View1RKJE: TcxGridDBColumn;
    Procedure SeeBtnClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure Timer1Timer(Sender: TObject);
    Procedure SpeedButton2Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure WxhthBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure NxHthBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure KhMcBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure N4Click(Sender: TObject);
    Procedure WxMnuClick(Sender: TObject);
    Procedure NxMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure PrnBtnClick(Sender: TObject);
    Procedure ExportMnuClick(Sender: TObject);
    Procedure WxhtNxhtAfterOpen(DataSet: TDataSet);
    Procedure WxhtNxhtBeforeClose(DataSet: TDataSet);
    Procedure FormCreate(Sender: TObject);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure LinkMnuClick(Sender: TObject);
    Procedure VstDblClick(Sender: TObject);
    procedure InfoPnlMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure InfoPnlMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure InfoPnlMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure VstMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure InfoPnlMouseLeave(Sender: TObject);
  Private
    { Private declarations }
    FDown:Boolean;
    FPosX,FPosY:Integer;
    
    Procedure ShowPnl(wxhth: String = '');
    Procedure HidePnl;
    Procedure FreshWxhtInfo(wxhth: String = ''); //刷新外销合同的相关数据
    Procedure CreateNxhthNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立内销合同列表
    Procedure CreateBillNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立单证列表
    Procedure CreateSKJLNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立收款记录列表
    Procedure CreateFKJLNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立付款记录列表
    Procedure CreateRKDNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立入库单列表
    Procedure MyWxhtNxhtAfterScroll(DataSet: TDataSet);
  Public
    { Public declarations }
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Typ: Integer; //类型      0:外销;1:内销;2:单证;3:收款记录;4:付款记录
    Cap, //标题
    No, //编号
    info: String; //相关信息
  End;

Var
  FrmWxhtNxht: TFrmWxhtNxht;

Implementation

Uses MyPublic, Sv_Data, Values, Sel_Tbl, SelClient, PrintGrid, WxHt,
  NxHt, uBillInput, InMoney, OutMoney, uJCDGL;

{$R *.dfm}

Procedure TFrmWxhtNxht.SeeBtnClick(Sender: TObject);
Var
  SQLS: String;
  Dates: Array[1..14] Of String;
  Kdx: Integer;
  Cm: String;
  vCm: TComponent;
  Ded: TcxDateEdit;
Begin
  SQLS := '外销合同执行情况 ';
  SQLS := SQLS + AddYH(WxhthBox.Text);
  SQLS := SQLS + ',' + AddYH(NxHthBox.Text);
  SQLS := SQLS + ',' + AddYH(KhMcBox.Text);
  SQLS := SQLS + ',' + AddYH(GcMcBox.Text);
  For Kdx := 1 To High(Dates) Do
    Dates[Kdx] := '';
  For Kdx := 1 To High(Dates) Do Begin
    cm := 'cxDateEdit' + Trim(IntToStr(Kdx));
    vCm := FindComponent(CM);
    If Assigned(vCm) And (vCm Is TcxDateEdit) Then Begin
      Ded := (vCm As TcxDateEdit);
      If YearOf(Ded.Date) > 1910 Then
        Dates[Kdx] := FormatDateTime('yyyymmdd', Ded.Date);
    End;
  End;

  For Kdx := 1 To High(Dates) Do Begin
    SQLS := SQLS + ',' + AddYH(Dates[Kdx]);
  End;

  If WxhtNxht.Active Then WxhtNxht.Close;
  WxhtNxht.SQL.Text := SQLS;
  Try
    Screen.Cursor := crSQLWait;
    SeeBtn.Enabled := False;
    Try
      WxhtNxht.Open;
    Except
      CopyTo(SQLS);
      ShowADOCError;
    End;
  Finally
    SeeBtn.Enabled := True;
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmWxhtNxht.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmWxhtNxht.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  FreshComboBox(WxhthBox.Properties.LookupItems, '外销合同', '合同号');
  FreshComboBox(NxhthBox.Properties.LookupItems, '购销合同', '合同编号');
  FreshComboBox(KhMcBox.Properties.LookupItems, '客户表', '客户名称',
    '国别<>''中国'' and 国别<>''CHINA''');
  FreshComboBox(GcMcBox.Properties.LookupItems, '客户表', '客户名称',
    '国别=''中国'' OR 国别=''CHINA''');
  If SeeBtn.Enabled Then SeeBtn.Click;
End;

Procedure TFrmWxhtNxht.SpeedButton2Click(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmWxhtNxht.FormShow(Sender: TObject);
Var
  Idx: Integer;
Begin
  View1.CustRestoreFromIni();
  For Idx := 0 To View1.ColumnCount - 1 Do Begin
    View1.Columns[Idx].SortOrder := soNone;
  End;
End;

Procedure TFrmWxhtNxht.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

Procedure TFrmWxhtNxht.WxhthBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Wxhth: String;
Begin
  Wxhth := SelTbl('外销合同', '合同号', '', '日期', '合同号,日期,客户简称,客户名称,装船时间,业务员名称,合计金额');
  If Wxhth <> '' Then
    WxhthBox.Text := Wxhth;
End;

Procedure TFrmWxhtNxht.NxHthBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Nxhth: String;
Begin
  Nxhth := SelTbl('购销合同', '合同编号', '', '签订时间', '合同编号,签订时间,外销合同号,客户名称,合计金额,业务员名称');
  If Nxhth <> '' Then
    NxhthBox.Text := Nxhth;
End;

Procedure TFrmWxhtNxht.KhMcBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Mc: String;
Begin
  Mc := MySelClient((Sender As TcxButtonEdit).Tag=1,'客户名称');
  If Mc <> '' Then
    (Sender As TcxButtonEdit).Text := Mc;
End;

Procedure TFrmWxhtNxht.N4Click(Sender: TObject);
Begin
  PrintGridView(View1, Nil, Caption);
End;

Procedure TFrmWxhtNxht.WxMnuClick(Sender: TObject);
Var
  Kdx: Integer;
  Hth: String;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Exit;
  Kdx := View1.GetItemIndex('外销合同号');
  If Kdx = -1 Then exit;
  Hth := VarAsType(View1.DataController.Controller.SelectedRecords[0].Values[Kdx], varString);
  If Trim(Hth) = '' Then exit;
  OpenWxht(Hth,nil, btReadOnly);
End;

Procedure TFrmWxhtNxht.NxMnuClick(Sender: TObject);
Var
  Kdx: Integer;
  Hth: String;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Exit;
  Kdx := View1.GetItemIndex('内销合同');
  If Kdx = -1 Then exit;
  Hth := VarAsType(View1.DataController.Controller.SelectedRecords[0].Values[Kdx], varString);
  If Trim(Hth) = '' Then exit;
  OpenNXHT(Hth,nil, True, False);
End;

Procedure TFrmWxhtNxht.PopupMenu1Popup(Sender: TObject);
Begin
  LinkMnu.Checked := InfoPnl.Visible;
  WxMnu.Enabled := View1.DataController.Controller.SelectedRecordCount > 0;
  NxMnu.Enabled := View1.DataController.Controller.SelectedRecordCount > 0;
End;

Procedure TFrmWxhtNxht.PrnBtnClick(Sender: TObject);
Begin
  PrintGridView(View1, Nil, Caption, '', poLandscape);
End;

Procedure TFrmWxhtNxht.ExportMnuClick(Sender: TObject);
Var
  FName: String;
  SDlg: TSaveDialog;
Begin
  SDlg := TSaveDialog.Create(Application);
  SDlg.Filter := 'Excel 文件(*.XLS)|*.XLS|HTML文件(*.HTM)|*.HTM|XML文件(*.XML)|*.XML|文本文件(*.TXT)|*.TXT';
  SDlg.FilterIndex := 1;
  If SDlg.Execute Then Begin
    FName := SDlg.FileName;
    Case SDlg.FilterIndex Of
      1: Begin
          FName := ChangeFileExt(FName, '.XLS');
          ExportGridToExcel(FName, CxGrid1, False);
          ShowMessage('数据已经成功导出至:' + FName);
        End;
      2: Begin
          FName := ChangeFileExt(FName, '.HTM');
          ExportGridToHTML(FName, CxGrid1, False);
          ShowMessage('数据已经成功导出至:' + FName);
        End;
      3: Begin
          FName := ChangeFileExt(FName, '.XML');
          ExportGridToXML(FName, CxGrid1, False);
          ShowMessage('数据已经成功导出至:' + FName);
        End;
      4: Begin
          FName := ChangeFileExt(FName, '.TXT');
          ExportGridToText(FName, CxGrid1, False);
          ShowMessage('数据已经成功导出至:' + FName);
        End;
    End;
  End;
  SDlg.Free;
End;

Procedure TFrmWxhtNxht.CreateNxhthNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立内销合同列表
Var
  node: PVirtualNode;
  Qry: TADOQuery;
  No: String;
  Data1: PData;
Begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select Distinct 合同编号,客户简称 From 购销合同';
    Qry.SQL.Add('Where 外销合同号=' + AddYH(wxhth));
    Qry.SQL.Add('Order By 合同编号 desc');
    Qry.Open;
    While Not Qry.Eof Do Begin
      Application.ProcessMessages;
      No := Trim(Qry.FieldByName('合同编号').AsString);
      If No <> '' Then Begin
        node := Vst.AddChild(PNode);
        Data1 := Vst.GetNodeData(node);
        Data1.Typ := aIdx;
        Data1.Cap := No;
        Data1.No := No;
        Data1.info := Trim(Qry.FieldByName('客户简称').AsString);
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmWxhtNxht.CreateBillNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立单证列表
Var
  node: PVirtualNode;
  Qry: TADOQuery;
  No: String;
  Data1: PData;
Begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select Distinct 发票号 From 明细数据一 ';
    Qry.SQL.Add('Where 合同号=' + AddYH(wxhth));
    Qry.SQL.Add('Order By 发票号 Desc');
    Qry.Open;
    While Not Qry.Eof Do Begin
      Application.ProcessMessages;
      No := Trim(Qry.FieldByName('发票号').AsString);
      If No <> '' Then Begin
        node := Vst.AddChild(PNode);
        Data1 := Vst.GetNodeData(node);
        Data1.Typ := aIdx;
        Data1.Cap := No;
        Data1.No := No;
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmWxhtNxht.CreateSKJLNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立收款记录列表
Var
  node: PVirtualNode;
  Qry: TADOQuery;
  No: String;
  Data1: PData;
Begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select Distinct 收款编号,款项项目,美金金额 From 收款记录 ';
    Qry.SQL.Add('Where 外销合同号=' + AddYH(wxhth));
    Qry.SQL.Add('Order By 收款编号 Desc');
    Qry.Open;
    While Not Qry.Eof Do Begin
      Application.ProcessMessages;
      No := Trim(Qry.FieldByName('收款编号').AsString);
      If No <> '' Then Begin
        node := Vst.AddChild(PNode);
        Data1 := Vst.GetNodeData(node);
        Data1.Typ := aIdx;
        Data1.Cap := No;
        Data1.No := No;
        Data1.info := Trim(Qry.FieldByName('款项项目').AsString) + '('
          + FormatFloat('0.00', Qry.FieldByName('美金金额').AsCurrency) + ')';
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmWxhtNxht.CreateFKJLNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立付款记录列表
Var
  node: PVirtualNode;
  Qry: TADOQuery;
  No: String;
  Data1: PData;
Begin
  Exit;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select Distinct 付款编号,款项项目,付款金额 From 付款记录 ';
    Qry.SQL.Add('Where 采购合同号 in ');
    Qry.SQL.Add('  (Select distinct 合同编号 from 购销合同 where 外销合同号=' + AddYH(Wxhth) + ')');
    Qry.SQL.Add('Order By 付款编号 Desc');
    Qry.Open;
    While Not Qry.Eof Do Begin
      Application.ProcessMessages;
      No := Trim(Qry.FieldByName('付款编号').AsString);
      If No <> '' Then Begin
        node := Vst.AddChild(PNode);
        Data1 := Vst.GetNodeData(node);
        Data1.Typ := aIdx;
        Data1.Cap := No;
        Data1.No := No;
        Data1.info := Trim(Qry.FieldByName('款项项目').AsString) + '('
          + FormatFloat('0.00', Qry.FieldByName('人民币金额').AsCurrency) + ')';
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmWxhtNxht.CreateRKDNode(PNode: PVirtualNode; Wxhth: String; aIdx: Integer); //建立入库单列表
Var
  node: PVirtualNode;
  Qry: TADOQuery;
  No: String;
  Data1: PData;
Begin
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select 入库单号,入库日期,合计金额 From 入库单 ';
    Qry.SQL.Add('Where 内销合同号 in ');
    Qry.SQL.Add('  (Select distinct 合同编号 from 购销合同 where 外销合同号=' + AddYH(Wxhth) + ')');
    Qry.SQL.Add('Order By 入库单号 Desc');
    Qry.Open;
    While Not Qry.Eof Do Begin
      Application.ProcessMessages;
      No := Trim(Qry.FieldByName('入库单号').AsString);
      If No <> '' Then Begin
        node := Vst.AddChild(PNode);
        Data1 := Vst.GetNodeData(node);
        Data1.Typ := aIdx;
        Data1.Cap := No;
        Data1.No := No;
        Data1.info := Trim(Qry.FieldByName('入库日期').AsString) + '('
          + FormatFloat('0.00', Qry.FieldByName('合计金额').AsCurrency) + ')';
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;


Procedure TFrmWxhtNxht.FreshWxhtInfo(wxhth: String = ''); //刷新外销合同的相关数据
Const
  aCate: Array[0..5] Of String = ('外销合同', '采购合同', '单证数据', '收款记录', '付款记录','入库单据');
  //0:外销;1:内销;2:单证;3:收款记录;4:付款记录
Var
  Idx: Integer;
  Data1: PData;
  node, Pd0, Pd1: PVirtualNode;
  No: String;
Begin
  wxhth := Trim(wxhth);
  If wxhth = '' Then Begin
    If WxhtNxht.Active Then
      wxhth := Trim(WxhtNxht.FieldByName('外销合同号').AsString);
  End;
  If wxhth = '' Then Begin
    Try
      Vst.BeginUpdate;
      Vst.Clear;
      For Idx := Low(acate) To High(aCate) Do Begin
        Application.ProcessMessages;
        node := Vst.AddChild(Nil);
        Data1 := Vst.GetNodeData(node);
        Data1.Typ := idx;
        Data1.Cap := acate[Idx];
        Data1.No := '';
      End;
    Finally
      Vst.EndUpdate;
    End;
    Exit;
  End;

  Vst.BeginUpdate;
  Try
    Vst.Clear;
    Pd0 := Vst.AddChild(Nil);
    Data1 := Vst.GetNodeData(Pd0);
    Data1.Typ := 0;
    Data1.Cap := wxhth;
    Data1.No := wxhth;
    Data1.info := GetFldValue('外销合同','客户名称','合同号='+AddYH(wxhth));
    For Idx := Low(aCate)+1 To High(aCate) Do Begin
      Application.ProcessMessages;
      Pd1 := Vst.AddChild(Pd0); //建立采购合同目录
      Data1 := Vst.GetNodeData(Pd1);
      Data1.Typ := Idx;
      Data1.Cap := aCate[idx];
      Case Idx Of
        1: CreateNxhthNode(Pd1, Wxhth, idx); //建立内销合同列表
        2: CreateBillNode(Pd1, Wxhth, idx); //建立单证列表
        3: CreateSKJLNode(Pd1, Wxhth, idx); //建立收款记录列表
        4: CreateFKJLNode(Pd1, Wxhth, idx); //建立付款记录列表
        5: CreateRKDNode(Pd1, Wxhth, idx); //建立入库单列表
      End;
    End;
    Vst.FullExpand(pd0);
  Finally
    Vst.EndUpdate;
  End;
End;

Procedure TFrmWxhtNxht.ShowPnl(wxhth: String = '');
Begin
  If (InfoPnl.Visible = False) Or (wxhth = '') Then Begin
    InfoPnl.Left := (Width - InfoPnl.Width) - 20;
    InfoPnl.Top := (Height - InfoPnl.Height) - 40;
    InfoPnl.Visible := True;
    InfoPnl.BringToFront;
    Application.ProcessMessages;
  End;
  If wxhth <> '' Then FreshWxhtInfo(wxhth); //刷新外销合同的相关数据
End;

Procedure TFrmWxhtNxht.MyWxhtNxhtAfterScroll(DataSet: TDataSet);
Var
  wxhth: String;
Begin
  If InfoPnl.Visible = False Then Exit;
  wxhth := Trim(DataSet.FieldByName('外销合同号').AsString);
  FreshWxhtInfo(wxhth); //刷新外销合同的相关数据
End;

Procedure TFrmWxhtNxht.HidePnl;
Begin
  InfoPnl.Visible := False;
  InfoPnl.SendToBack;
  Application.ProcessMessages;
End;

Procedure TFrmWxhtNxht.WxhtNxhtAfterOpen(DataSet: TDataSet);
Begin
  WxhtNxht.AfterScroll := MyWxhtNxhtAfterScroll;
  ShowPnl;
  WxhtNxht.AfterScroll(WxhtNxht);
End;

Procedure TFrmWxhtNxht.WxhtNxhtBeforeClose(DataSet: TDataSet);
Begin
  WxhtNxht.AfterScroll := Nil;
End;

Procedure TFrmWxhtNxht.FormCreate(Sender: TObject);
Begin
  Vst.NodeDataSize := SizeOf(TData);
End;

Procedure TFrmWxhtNxht.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  data1: PData;
  lv, cnt: Integer;
Begin
  If Not Assigned(node) Then exit;
  lv := Vst.GetNodeLevel(Node);
  cnt := Vst.ChildCount[Node];
  data1 := Vst.GetNodeData(node);
  Case Column Of
    0: Begin
        If (data1.Typ > 0) And (lv = 1) Then Begin
          CellText := data1.Cap + ' (' + IntToStr(cnt) + ')';
        End
        Else Begin
          CellText := data1.Cap;
        End;
      End;
    1: CellText := Data1.info;
  End;
End;

Procedure TFrmWxhtNxht.LinkMnuClick(Sender: TObject);
Var
  wxhth: String;
Begin
  If InfoPnl.Visible Then Begin
    HidePnl;
  End
  Else Begin
    wxhth := '';
    If WxhtNxht.Active Then
      wxhth := Trim(WxhtNxht.FieldByName('外销合同号').AsString);
    ShowPnl(wxhth);
  End;
End;

Procedure TFrmWxhtNxht.VstDblClick(Sender: TObject);
Var
  node: PVirtualNode;
  Data: PData;
Begin
  Node := Vst.FocusedNode;
  If Assigned(node) = False Then Exit;
  Data := Vst.GetNodeData(Node);
  If Trim(Data.No) = '' Then exit;
  Case Data.Typ Of
    0: OpenWxht(Data.No,nil,btReadOnly);
    1: OpenNXHT(Data.No,nil, True, False);
    2: OpenBill(Data.No, Nil, False, False);
    3: OpenInMoney(Data.No,nil, BtReadOnly, False);
    4: OpenOutMoney(Data.No, btReadOnly, False);
    5: OpenJcd(Data.No,btReadOnly,False);
  End;
End;

procedure TFrmWxhtNxht.InfoPnlMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FDown:=True;
  FPosX:=X;
  FPosY:=Y;
 // InfoPnl.Caption:='FPosX:'+inttostr(FPosX)+'FPosY:'+inttostr(FPosY);
end;

procedure TFrmWxhtNxht.InfoPnlMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FDown:=False;
end;

procedure TFrmWxhtNxht.InfoPnlMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  If FDown=False then Exit;
//  InfoPnl.Caption:='FPosX:'+inttostr(FPosX)+'FPosY:'+inttostr(FPosY)+
//     ' X:'+inttostr(X)+' Y:'+inttostr(Y);
  InfoPnl.Left:=InfoPnl.Left+X-FPosX;
  InfoPnl.Top:=InfoPnl.Top+Y-FPosY;
end;

procedure TFrmWxhtNxht.VstMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  if (FPosX>(Vst.Width-10)) and (FPosY>(Vst.Height-10)) then begin
//    InfoPnl.Caption:='FPosX:'+inttostr(FPosX)+'FPosY:'+inttostr(FPosY)+
//     ' X:'+inttostr(X)+' Y:'+inttostr(Y);
    InfoPnl.Width:=InfoPnl.Width+X-FPosX ;
    InfoPnl.Height:=InfoPnl.Height+X-FPosX ;
  end;
end;

procedure TFrmWxhtNxht.InfoPnlMouseLeave(Sender: TObject);
begin
  FDown:=False;
end;

End.

