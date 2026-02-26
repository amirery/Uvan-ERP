Unit ClientAdv;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, dxPageControl, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, cxGridCardView, cxGridDBCardView, DBCtrls,
  StdCtrls, Mask, DbHstEdit, cxGridCustomPopupMenu, cxGridPopupMenu, Buttons,
  AutoPnl, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, cxPC,
  cxCurrencyEdit, Menus, cxCheckBox, cxLookAndFeelPainters, siComp, siLngLnk,
  Base_Frm;

Type
  TFrmAdvClient = Class(TFrmBase)
    Page1: TdxPageControl;
    Tab1: TdxTabSheet;
    Tab2: TdxTabSheet;
    Panel1: TAutoPanel;
    Tab3: TdxTabSheet;
    Tab4: TdxTabSheet;
    QClient: TADOQuery;
    Clients: TDataSource;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    View2BH: TcxGridDBColumn;
    View2MC: TcxGridDBColumn;
    View2JC: TcxGridDBColumn;
    View2GB: TcxGridDBColumn;
    View2DZ: TcxGridDBColumn;
    ScrollBox1: TScrollBox;
    cxGrid3: TcxGrid;
    Level3: TcxGridLevel;
    View3: TcxGridDBCardView;
    View3BH: TcxGridDBCardViewRow;
    View3MC: TcxGridDBCardViewRow;
    View3JC: TcxGridDBCardViewRow;
    View3DZ: TcxGridDBCardViewRow;
    View3GB: TcxGridDBCardViewRow;
    GridMenu: TcxGridPopupMenu;
    Opt: TCheckBox;
    cxTab: TcxTabControl;
    NewBtn: TBitBtn;
    DelBtn: TBitBtn;
    EditBtn: TBitBtn;
    ExitBtn: TBitBtn;
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    AutoPanel3: TAutoPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label15: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    sbtnCopyDown: TSpeedButton;
    SpeedButton1: TSpeedButton;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    DBMemo3: TDBMemo;
    dxTabSheet2: TdxTabSheet;
    AutoPanel4: TAutoPanel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBMemo4: TDBMemo;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    dxTabSheet3: TdxTabSheet;
    AutoPanel2: TAutoPanel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    DBMemo5: TDBMemo;
    DBHstEdit1: TDBHstEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    DBMemo6: TDBMemo;
    DBMemo7: TDBMemo;
    DBEdit20: TDBEdit;
    DBEdit21: TDBEdit;
    Label31: TLabel;
    DBEdit22: TDBEdit;
    AutoPanel5: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1GB: TcxGridDBColumn;
    View1SF: TcxGridDBColumn;
    View1CS: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1JC: TcxGridDBColumn;
    View1YWMC: TcxGridDBColumn;
    View1DH: TcxGridDBColumn;
    View1CZ: TcxGridDBColumn;
    View1DZ: TcxGridDBColumn;
    View1YWDZ: TcxGridDBColumn;
    View1YPDZ: TcxGridDBColumn;
    View1LXR: TcxGridDBColumn;
    View1YB: TcxGridDBColumn;
    View1KHYX: TcxGridDBColumn;
    View1YXZH: TcxGridDBColumn;
    View1ZCBM: TcxGridDBColumn;
    View1SYBM: TcxGridDBColumn;
    View1ZCR: TcxGridDBColumn;
    View1SYRY: TcxGridDBColumn;
    View1KZTSX: TcxGridDBColumn;
    View1FZJE: TcxGridDBColumn;
    View1HKTS: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AutoPanel6: TAutoPanel;
    btnSetRight: TSpeedButton;
    GoBtn: TSpeedButton;
    PopupMenu1: TPopupMenu;
    N2: TMenuItem;
    EditMnu: TMenuItem;
    DelMnu: TMenuItem;
    N5: TMenuItem;
    FreshMnu: TMenuItem;
    NewMnu: TMenuItem;
    View1Lock: TcxGridDBColumn;
    View1XJRQ: TcxGridDBColumn;
    View1ZXXGRQ: TcxGridDBColumn;
    View1KFR: TcxGridDBColumn;
    View1KFZT: TcxGridDBColumn;
    siLangLinked1: TsiLangLinked;
    View1KHKLX: TcxGridDBColumn;
    ShowDelMnu: TMenuItem;
    View1Stop: TcxGridDBColumn;
    khBox: TcxTextEdit;
    lbl1: TLabel;
    fpright: TMenuItem;
    Procedure cxGrid1DblClick(Sender: TObject);
    Procedure View2DblClick(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure View1DblClick(Sender: TObject);
    Procedure Page1Change(Sender: TObject);
    Procedure FormResize(Sender: TObject);
    Procedure EditBtnClick(Sender: TObject);
    Procedure OptClick(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure NewBtnClick(Sender: TObject);
    Procedure QClientBeforePost(DataSet: TDataSet);
    Procedure QClientNewRecord(DataSet: TDataSet);
    Procedure FormDestroy(Sender: TObject);
    Procedure QClientAfterOpen(DataSet: TDataSet);
    Procedure DelBtnClick(Sender: TObject);
    Procedure View1SelectionChanged(Sender: TcxCustomGridTableView);
    Procedure cxTabChange(Sender: TObject);
    Procedure GoBtnClick(Sender: TObject);
    Procedure KhBoxKeyPress(Sender: TObject; Var Key: Char);
    Procedure btnSetRightClick(Sender: TObject);
    Procedure FreshMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
    Procedure ShowDelMnuClick(Sender: TObject);
    Procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
    Procedure khBoxKeyUp(Sender: TObject; Var Key: Word; Shift: TShiftState);
    Procedure khBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure fprightClick(Sender: TObject);
  Private
    { Private declarations }
    OnlyView: Boolean; //仅仅能查询数据
    Function FRightCond: String; //根据人员属性定义的查询条件
    Procedure FilterPage; //过滤显示页面
    Procedure FilterData; //过滤数据
    Procedure addDelColumn;  //增加“删除”列

  Public
    { Public declarations }
    IsChina: Boolean; //是否是在编辑国内客户的数据
  End;

Procedure ReSetPanelBtnLeft(ResetPanel: TCustomPanel; SkipTag: integer = 99); //重新分配PANEL的按钮的左边位置

Procedure SubmitClientInfo(Client: TDataSet; isChina: Boolean);  //提交审批

Var
  FrmAdvClient: TFrmAdvClient;

Implementation

Uses
  MyPublic, Sv_Data, Values, EditClient, EditCnClient, SetClientRight, Mail_List,
  Sign_unit;

{$R *.dfm}

Procedure SubmitClientInfo(Client: TDataSet; isChina: Boolean);  //提交审批
Var
  Mess, DDHNo, ExamMan, MainTbl: String;
  canSign: Boolean;  //单据是否需要签审
  QsLv:Integer;
Begin
  DDHNo := GetSS(Client, '客户简称');

  If isChina Then
    MainTbl := '国内工厂'
  Else
    MainTbl := '国外客户';
  Mess := Format('%s已提交%s"%s"来签审.', [PuserName, MainTbl, DDHNo]);

  QsLv := 1;
  canSign := BillIsOpenSign(MainTbl,'');  //单据是否开启了签审功能
  ExamMan := GetBillSignMan(MainTbl,MainTbl,'客户简称',DDHNo, PuserName,'', 0, QsLv); //获取单据某制单人员的审批人员
  If canSign And (ExamMan <> '') Then Begin  //如果开启了签审
    AddSignTask(MainTbl,'客户表', '客户简称', DDHNo, DDHNo, Mess, ExamMan, 1,'',0);  //添加签审任务
  End;
End;

Procedure ReSetPanelBtnLeft(ResetPanel: TCustomPanel; SkipTag: integer = 99); //重新分配PANEL的按钮的左边位置
Type
  PMyList = ^AList;

  AList = Record
    btn: TButton;
  End;
Var
  MyList: TList;
  ARecord: PMyList;
  i: Integer;
  b: TButton;
  aWid, aSpc, aLeft: Integer;
Begin
  aWid := ResetPanel.Width;
  MyList := TList.Create;
  Try
    For i := 0 To ResetPanel.ControlCount - 1 Do Begin
      If ResetPanel.Controls[i] Is TButton Then Begin
        b := ResetPanel.Controls[i] As TButton;
        New(ARecord);
        ARecord.btn := b;
        MyList.Add(ARecord);
        aWid := aWid - b.Width;
      End;
    End;
    aSpc := aWid Div (MyList.Count + 1);
    aLeft := 0;
    For i := 0 To MyList.Count - 1 Do Begin
      ARecord := MyList.Items[i];
      ARecord.btn.Left := aLeft + aSpc;
      aLeft := aLeft + aSpc + ARecord.btn.Width;
    End;
  Finally
    MyList.Free;
  End;
End;

Procedure TFrmAdvClient.FilterPage; //过滤显示页面
Var
  i: integer;
Begin
  OnLyView := True;
  For i := 0 To 3 Do Begin
    If Pos(JobBh[i], Pjob) <> 0 Then //如果是管理员,总经理,经理,业务员则可以修改数据
      OnlyView := False;
  End;
  If Pos(JobBh[7], Pjob) <> 0 Then
    OnlyView := False;
  Page1.Pages[0].TabVisible := Not OnlyView;
  Page1.Pages[1].TabVisible := Not OnlyView;
  Page1.Pages[2].TabVisible := OnlyView;
  Page1.Pages[3].TabVisible := OnlyView;
  If OnlyView Then
    Page1.ActivePageIndex := 2
  Else
    Page1.ActivePageIndex := 0;

  //以下设置按钮属性
  NewBtn.Enabled := (Not OnLyView) And AllowNew; //允许点击新建按钮
  DelBtn.Enabled := (Not OnlyView) And (View1.DataController.Controller.SelectedRecordCount > 0) And AllowDel; //允许点击删除按钮
  //  DelBtn.Enabled := Not OnLyView ;
  EditBtn.Enabled := (Not OnLyView) And AllowEdit; //允许点击编辑按钮
  Opt.Enabled := (Not OnLyView) And AllowEdit; //允许点击编辑按钮
End;

Function TFrmAdvClient.FRightCond: String; //根据人员属性定义的查询条件
Var
  Rs: String;
Begin
  Rs := '';
  If (Pos('A', PJob) <> 0) Or (Pos('B', PJob) <> 0) Or (Pos('H', PJob) <> 0) Then Begin
    //不过滤数据
  End
  Else If (Pos('C', PJob) <> 0) Then Begin //如果是部门经理,只能修改部门数据
    Rs := '(CHARINDEX(''' + PBmmc + ''',使用部门)>0)';
  End
  Else If (Pos('D', PJob) <> 0) Then Begin //如果是业务员,只能修改个人数据
    Rs := '(CHARINDEX(''' + PUserName + ''',使用人员)>0)';
  End
  Else Begin
    If (Pos('E', PJob) <> 0) Or (Pos('F', PJob) <> 0) Or (Pos('G', PJob) <> 0) Then Begin
      //不过滤数据
    End;
  End;
  If ManType = 7 Then Begin
    Rs := 'CHARINDEX(客户简称+'';'',' + AddYH(PKHJCStrs) + ')>0 ';
  End;
  If Rs <> '' Then
    Rs := Rs + ' And ';
  If isChina Then Begin
    Rs := Rs + '(国别=''中国'')';
  End
  Else Begin
    Rs := Rs + '(IsNULL(国别,'''')<>''中国'')';
  End;
  Result := Trim(Rs);
End;

Procedure TFrmAdvClient.FilterData; //过滤数据
Var
  s, s1: String;
Begin
  With QClient Do Begin
    If Active Then
      Close;
    SQL.Clear;
    SQL.Text := 'Select * From 客户表';
    SQL.Add('Where (1=1)');
    SQL.Add('  And dbo.GetUserCompany(注册人)=' + AddYH(PGSJC));    //所属公司相同
    If ShowDelMnu.Checked = False Then Begin
      SQL.Add('  and (ISNULL(删除,0)=0)');
    End;
    If ManType <> 7 Then Begin
      Case ViewClientType Of
        0:
          ; //全部数据
        1:
          Begin //部门经理
            SQL.Add(' And ((CHARINDEX(' + AddYH(PBmmc) + ',使用部门)>0)');
            SQL.Add(' OR (注册人=' + AddYH(PuserName) + ')');
            SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
          End;
        2:
          Begin //业务员
            SQL.Add(' And ((注册人=' + AddYH(PuserName) + ')');
            SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
          End;
      End;
    End
    Else Begin
      SQL.Add(' and ' + 'CHARINDEX(客户简称+'';'',' + AddYH(PKHJCStrs) + ')>0 ');
    End;
    If Not isChina Then Begin
      SQL.Add(' AND (国别<>''中国'')')
    End
    Else Begin
      SQL.Add(' AND (国别=''中国'')')
    End;
    If isChina And Assigned(View1GB) Then
      View1GB.Free;

    If CxTab.TabIndex > 0 Then Begin
      s := UpperCase(CxTab.Tabs[CxTab.TabIndex].Caption);
      s1 := LowerCase(s);
      If Not isChina Then Begin
        SQL.Add(' And (客户名称 Like ''' + s + '%'' Or 客户名称 Like ''' + s1 + '%'')')
      End
      Else Begin
        SQL.Add(' And (声母 Like ''' + s + '%'' Or 声母 Like ''' + s1 + '%'')')
      End;
    End;
    Screen.Cursor := crSQLWait;
    Try
      Try
        Open;
      Except
        Screen.Cursor := crDefault;
        Copyto(SQL.Text);
        ShowMessage('不能打开数据!' + #13 + SQL.Text);
      End;
    Finally
      Screen.Cursor := crDefault;
    End;
  End;
End;

Procedure TFrmAdvClient.cxGrid1DblClick(Sender: TObject);
Begin
  Page1.ActivePageIndex := 1;
End;

Procedure TFrmAdvClient.View2DblClick(Sender: TObject);
Begin
  Page1.ActivePageIndex := 3;
End;

Procedure TFrmAdvClient.FormShow(Sender: TObject);
Begin
  CxTab.TabIndex := 0;
  NewBtn.Enabled := AllowNew; //允许点击新建按钮
  DelBtn.Enabled := AllowDel; //允许点击删除按钮
  EditBtn.Enabled := AllowEdit; //允许点击编辑按钮
  FilterPage; //过滤显示页面
  FilterData; //过滤数据
  FreshComboBox(KhBox.Properties.LookupItems, '客户表', '客户名称', FRightCond, '客户名称');
End;

Procedure TFrmAdvClient.fprightClick(Sender: TObject);
Begin
  Inherited;
  btnSetRight.Click;
End;

Procedure TFrmAdvClient.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then
    Action := caFree;
End;

Procedure TFrmAdvClient.View1DblClick(Sender: TObject);
Begin
  If Opt.Checked Then
    EditBtn.Click
  Else
    Page1.ActivePageIndex := 1;
End;

Procedure TFrmAdvClient.Page1Change(Sender: TObject);
Begin
  Case Page1.ActivePageIndex Of
    0:
      GridMenu.Grid := CxGrid1;
    2:
      GridMenu.Grid := CxGrid2;
    3:
      GridMenu.Grid := CxGrid3;
  End;
End;

Procedure TFrmAdvClient.FormResize(Sender: TObject);
Begin
  ReSetPanelBtnLeft(Panel1);
  Opt.Left := Width - Opt.Width - 15;
End;

Procedure TFrmAdvClient.EditBtnClick(Sender: TObject);
Var
  aEditId, KhBh: String;
Begin
  If Not QClient.Active Then
    Exit;
  aEditId := QClient.FieldByName('ID').AsString;
  If Not isChina Then Begin
    With TFrmClientEdit.Create(Self) Do Begin
      sIsChina := isChina;
      Company := QClient;
      Clients.DataSet := Company;
      IsNew := False;
      EditId := aEditId;
      If ShowModal = MrOk Then Begin
        If MustFresh = True Then Begin //必须刷新数据
          KhBh := Trim(QClient.FieldByName('客户编号').AsString);
          QClient.Close;
          QClient.Open;
          If QClient.Locate('客户编号', KhBh, []) = False Then
            QClient.First;
        End;
      End;
      Free;
    End;
  End
  Else Begin
    With TFrmCnClientEdit.Create(Self) Do Begin
      sIsChina := isChina;
      Company := QClient;
      Clients.DataSet := Company;
      IsNew := False;
      EditId := aEditId;
      If ShowModal = MrOk Then Begin
        If MustFresh = True Then Begin //必须刷新数据
          KhBh := Trim(QClient.FieldByName('客户编号').AsString);
          QClient.Close;
          QClient.Open;
          If QClient.Locate('客户编号', KhBh, []) = False Then
            QClient.First;
        End;
      End;
      Free;
    End;
  End;
End;

Procedure TFrmAdvClient.OptClick(Sender: TObject);
Begin
  If Opt.Checked Then
    Opt.Caption := '双击修改数据'
  Else
    Opt.Caption := '双击显示详细'
End;

Procedure TFrmAdvClient.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmAdvClient.NewBtnClick(Sender: TObject);
Var
  aEditId, khbh: String;
Begin
  If Not QClient.Active Then
    Exit;
  aEditId := '0';
  If isChina Then Begin
    With TFrmCnClientEdit.Create(Self) Do Begin
      sIsChina := isChina;
      QClient.Append;
      Company := QClient;
      Clients.DataSet := Company;
      IsNew := True;
      EditId := aEditId;
      If ShowModal = MrOk Then Begin
        khbh := Trim(QClient.FieldByName('客户编号').AsString);
        QClient.Close;
        QClient.Open;
        If QClient.Locate('客户编号', khbh, []) = False Then
          QClient.First;
      End;
      Free;
    End;
  End
  Else Begin
    With TFrmClientEdit.Create(Self) Do Begin
      sIsChina := isChina;
      QClient.Append;
      Company := QClient;
      Clients.DataSet := Company;
      IsNew := True;
      EditId := aEditId;
      If ShowModal = MrOk Then Begin
        khbh := Trim(QClient.FieldByName('客户编号').AsString);
        QClient.Close;
        QClient.Open;
        If QClient.Locate('客户编号', khbh, []) = False Then
          QClient.First;
      End;
      Free;
    End;
  End;
End;

Procedure TFrmAdvClient.QClientBeforePost(DataSet: TDataSet);
Var
  KhMc: String;
Begin
  If (Trim(QClient.FieldByName('注册部门').AsString) = '') Or (Trim(QClient.FieldByName('注册人').AsString) = '') Then Begin
    QClient.Edit;
    QClient.FieldByName('注册部门').AsString := PBmmc;
    QClient.FieldByName('注册人').AsString := PuserName;
  End;
  KhMc := Trim(QClient.FieldByName('客户名称').AsString);
  KhMc := SearchPY(KhMc);
  If Trim(QClient.FieldByName('声母').AsString) <> KhMc Then Begin
    QClient.Edit;
    QClient.FieldByName('声母').AsString := KhMc;
  End;
End;

Procedure TFrmAdvClient.QClientNewRecord(DataSet: TDataSet);
Var
  KhBh, Defa: String;
Begin
  If isChina Then Begin
    Defa := 'CN' + FormatDateTime('yymm', Date);
  End
  Else Begin
    Defa := 'EN' + FormatDateTime('yymm', Date);
  End;
  KhBh := GetNextMaxNo('客户表', '客户编号', Defa, 4);

  SampleData(DataSet, '客户编号', KhBh);
  SampleData(DataSet, '注册部门', PBmmc);
  SampleData(DataSet, '注册人', PuserName);
  SampleData(DataSet, '使用部门', ';' + PBmmc + ';');
  SampleData(DataSet, '使用人员', PUseMans);
  SampleData(DataSet, '客户网址', 'http://www.');
  SampleData(DataSet, '开发状态', '正式');
  If isChina Then
    SampleData(DataSet, '国别', '中国');

//  ShowMessage('使用人员:'+PUseMans);
End;

Procedure TFrmAdvClient.FormDestroy(Sender: TObject);
Begin
  View1.SaveToIni;
  View2.SaveToIni;
End;

Procedure TFrmAdvClient.QClientAfterOpen(DataSet: TDataSet);
Var
  Cl: TcxGridDBColumn;
Begin
  View1.RestoreFromIni;
  View2.RestoreFromIni;
  View1.DataController.Groups.FullExpand;
  View2.DataController.Groups.FullExpand;
  Cl := View1.GetColumnByFieldName('省份');
  If Assigned(Cl) Then Begin
    Cl.Visible := isChina;
    If Cl.Visible Then
      Cl.Index := 1;
  End;
  addDelColumn; //增加“删除”列
End;

Procedure TFrmAdvClient.DelBtnClick(Sender: TObject);
Var
  I, v, kdx: Integer;
  s, DelList: String;
  Qry: TAdoQuery;
  DelDis: Boolean;
  vv: Variant;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Begin
    ShowMessage('要删除数据,请先选择行!(注:可以选择多行)');
    Exit;
  End;
  v := View1.GetItemIndex('客户编号');
  If v = -1 Then Begin
    ShowMessage('错误:未发现客户编号列');
    Exit;
  End;
  kdx := View1.GetItemIndex('审批');
  If kdx = -1 Then
    Exit;
  If MessageDlg('您确实想删除这' + Inttostr(View1.DataController.Controller.SelectedRecordCount) + '行记录吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  DelList := '';
  DelDis := False;
  For I := 0 To View1.DataController.Controller.SelectedRecordCount - 1 Do Begin
    vv := View1.DataController.Controller.SelectedRecords[I].Values[kdx];
    If Not (VarType(vv) In [varNULL, varEmpty]) Then Begin
      If VarAsType(vv, varBoolean) = True Then Begin
        DelDis := True;
        Break;
      End;
    End;
    vv := View1.DataController.Controller.SelectedRecords[I].Values[v];
    If VarType(vv) In [varNULL, varEmpty] Then
      s := ''
    Else
      s := VarAsType(vv, VarString);
    If Trim(DelList) <> '' Then
      DelList := DelList + ',';
    DelList := DelList + '''' + s + '''';
  End;
  If DelDis = True Then Begin
    ShowMessage('您要删除的数据已经审批,不能删除!');
    Abort;
    Exit;
  End;
  If DelList = '' Then
    Exit;
  DelList := '(' + DelList + ')';
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'UpDate 客户表 ';
  Qry.SQL.Add('Set 删除=1');
  Qry.SQL.Add('Where 客户编号 In ' + DelList);
  Try
    Try
      Qry.ExecSQL;
      View1.DataController.DeleteSelection;
      ShowMessage('恭喜,恭喜:数据已经删除!');
    Except
      ShowMessage('不能删除数据,请重试!');
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmAdvClient.View1SelectionChanged(Sender: TcxCustomGridTableView);
Begin
  DelBtn.Enabled := (Not OnlyView) And (View1.DataController.Controller.SelectedRecordCount > 0) And AllowDel; //允许点击删除按钮;
End;

Procedure TFrmAdvClient.cxTabChange(Sender: TObject);
Begin
  If QClient.Active Then
    FilterData; //过滤数据
End;

Procedure TFrmAdvClient.GoBtnClick(Sender: TObject);
Var
  Txt, sTxt: String;
  SCond: String;
  cList: TStringList;
  Idx: Integer;
Begin
  cList := TStringList.Create;
  Txt := Trim(KhBox.Text);
  SetStrToList(Txt, cList, ' ');
  SCond := '(1=2)';
  For Idx := 0 To cList.Count - 1 Do Begin
    sTxt := cList.Strings[Idx];
    If Trim(sTxt) = '' Then
      Continue;
    SCond := SCond + ' Or (客户名称 like ' + addYH('%' + sTxt + '%') + ')';
    SCond := SCond + ' Or (客户简称 like ' + addYH('%' + sTxt + '%') + ')';
    SCond := SCond + ' Or (客户地址 like ' + addYH('%' + sTxt + '%') + ')';
    SCond := SCond + ' Or (客户电话 like ' + addYH('%' + sTxt + '%') + ')';
  End;
  If cList.Count = 0 Then
    SCond := '(1=1)'; //没有条件


  If SCond <> '' Then
    SCond := 'Where ' + SCond;
  Screen.Cursor := crSQLWait;
  With QClient Do Begin
    If Active Then
      Close;
    Try
      SQL.Clear;
      SQL.Text := 'Select * From 客户表';
      If SCond <> '' Then
        SQL.Add(SCond);
      Try
        Open;
      Except
        Screen.Cursor := crDefault;
        Copyto(SQL.Text);
        ShowMessage('不能打开数据!' + #13 + SQL.Text);
      End;
    Finally
      Screen.Cursor := crDefault;
      freeAndNil(cList);
    End;
  End;
End;

Procedure TFrmAdvClient.addDelColumn; //增加“删除”列
Begin
  If View1.GetColumnByFieldName('删除') <> nil Then
    Exit;
  With View1.CreateColumn Do Begin
    DataBinding.FieldName := '删除';
    Width := 80;
    Visible := False;
  End;
End;

Procedure TFrmAdvClient.KhBoxKeyPress(Sender: TObject; Var Key: Char);
Begin
  If Key = #13 Then
    GoBtn.Click;
End;

Procedure TFrmAdvClient.khBoxKeyUp(Sender: TObject; Var Key: Word; Shift: TShiftState);
Begin
  Inherited;
  If (Key = VK_RETURN) Or (Trim(khBox.Text) = '') Then
    GoBtn.Click;
End;

Procedure TFrmAdvClient.khBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Begin
  Inherited;
  GoBtn.Click;
End;

Procedure TFrmAdvClient.ShowDelMnuClick(Sender: TObject);
Begin
  Inherited;
  ShowDelMnu.Checked := Not ShowDelMnu.Checked;
  FilterData; //过滤数据
End;

Procedure TFrmAdvClient.btnSetRightClick(Sender: TObject);
Var
  KhbhLists, sKhbh: String;
  Idx, Kdx: Integer;
Begin
  KhbhLists := '';
  Kdx := View1.GetItemIndex('客户编号');
  If Kdx <> -1 Then Begin
    For Idx := 0 To View1.Controller.SelectedRowCount - 1 Do Begin
      sKhbh := VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
      KhbhLists := KhbhLists + sKhbh + ',';
    End;
  End;
  SetCRight(FRightCond, isChina, KhbhLists);
  QClient.Close;
  QClient.Open;
End;

Procedure TFrmAdvClient.FreshMnuClick(Sender: TObject);
Begin
  Try
    FilterData; //过滤数据
  Except
  End;
End;


Procedure TFrmAdvClient.PopupMenu1Popup(Sender: TObject);
Var
  Kdx, Idx: Integer;
  LockIt, bb: Boolean;
  vv: Variant;
Begin
  Kdx := View1.GetItemIndex('审批');
  If Kdx = -1 Then
    Exit;
  LockIt := False;
  For Idx := 0 To View1.DataController.Controller.SelectedRecordCount - 1 Do Begin
    vv := View1.DataController.Controller.SelectedRecords[Idx].Values[Kdx];
    If VarType(vv) In [varnull, varEmpty] Then
      Continue;
    bb := VarAsType(vv, varBoolean);
    If bb Then Begin
      LockIt := True;
      Break;
    End;
  End;
  DelMnu.Enabled := (LockIt = False);
  ShowDelMnu.Enabled := IsAdmin Or IsManager Or HasRight('AllowViewDelClient');
End;

Procedure TFrmAdvClient.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
Var
  Kdx: Integer;
Begin
  Inherited;
  Kdx := View1.GetItemIndex('删除');
  If Kdx = -1 Then
    Exit;
  If VariantAsBoolean(AViewInfo.GridRecord.Values[Kdx]) = True Then Begin
    ACanvas.Font.Style := [fsStrikeOut];
    ACanvas.Brush.Color := clRed;
  End;
End;

Procedure TFrmAdvClient.View1CustomDrawIndicatorCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo; Var ADone: Boolean);
Var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
Begin
  If Not (AViewInfo Is TcxGridIndicatorRowItemViewInfo) Then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo As TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  If AIndicatorViewInfo.GridRecord.Selected Then
    AStyle := SvData.styleSelected
  Else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds, ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter, False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1), AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
End;

End.

