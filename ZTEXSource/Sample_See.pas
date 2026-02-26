Unit Sample_See;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RXCtrls, ExtCtrls, AutoPnl, Buttons, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls,
  cxButtonEdit, cxPC, DB, ADODB, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxBlobEdit, cxImage, cxCurrencyEdit, DateUtils, Menus, StdActns, ActnList,
  Base_Frm;

Type
  TFrmSampleSee = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    RxLabel1: TRxLabel;
    VisBtn: TSpeedButton;
    Pnl2: TAutoPanel;
    ImgDN: TImage;
    ImgUP: TImage;
    cxDate1: TcxDateEdit;
    cxDate2: TcxDateEdit;
    Label3: TLabel;
    KhmcBox: TcxButtonEdit;
    Label4: TLabel;
    KhLxr: TcxTextEdit;
    Label5: TLabel;
    LxBox: TcxComboBox;
    Label6: TLabel;
    GbBox: TcxComboBox;
    Label7: TLabel;
    BmBox: TcxComboBox;
    Label8: TLabel;
    YwyBox: TcxComboBox;
    Label9: TLabel;
    ZdrBox: TcxComboBox;
    SeeBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    Timer1: TTimer;
    Chk1: TCheckBox;
    Chk2: TCheckBox;
    QryList: TADOQuery;
    QryListMx: TADOQuery;
    QryLists: TDataSource;
    QryListMxs: TDataSource;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    GridMenu: TcxGridPopupMenu;
    View1LX: TcxGridDBColumn;
    View1YJDH: TcxGridDBColumn;
    View1YJGS: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1ZZL: TcxGridDBColumn;
    View1MS: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    clearMnu: TMenuItem;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    X1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    A1: TMenuItem;
    U1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    View1YJFY: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    View1HWLX: TcxGridDBColumn;
    Procedure VisBtnClick(Sender: TObject);
    Procedure Timer1Timer(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure KhmcBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure FormShow(Sender: TObject);
    Procedure Chk1Click(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure cxDate1PropertiesEditValueChanged(Sender: TObject);
    Procedure CPMCBoxPropertiesEditValueChanged(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      Var ADone: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure GbBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure View1DblClick(Sender: TObject);
    Procedure clearMnuClick(Sender: TObject);
    procedure View1FilterCustomization(Sender: TcxCustomGridTableView;
      var ADone: Boolean);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  Private
    { Private declarations }
    FHasChangCond1, FHasChangCond2: Boolean; //是否已经修改了条件
    FCond1, FCond2: String;
    FIsOpening: Boolean; //正在打开数据

    Procedure setCond1(Const Value: String);
    Procedure setCond2(Const Value: String);

    Procedure SetCond1andCond2; //设置条件1和条件2
    Procedure OpenMainData;
    Procedure OpenMxData;
    Procedure OpenCurData; //打开当前应打开的数据
  Public
    { Public declarations }
    Property Cond1: String Read FCond1 Write setCond1;
    Property Cond2: String Read FCond2 Write setCond2;
  End;

Var
  FrmSampleSee: TFrmSampleSee;

Implementation

Uses bjd, MyPublic, Sample, SelClient, Sv_Data, Values, Wait;

{$R *.dfm}

Procedure TFrmSampleSee.setCond1(Const Value: String);
Begin
  If FCond1 = Value Then Exit;
  FCond1 := Value;
  If FCond1 <> '' Then FHasChangCond1 := True; //是否已经修改了条件
End;

Procedure TFrmSampleSee.setCond2(Const Value: String);
Begin
  If FCond2 = Value Then Exit;
  FCond2 := Value;
  If FCond2 <> '' Then FHasChangCond2 := True; //是否已经修改了条件
End;

Procedure TFrmSampleSee.VisBtnClick(Sender: TObject);
Begin
  Pnl2.Visible := VisBtn.Down;
  If VisBtn.Down Then
    VisBtn.Glyph.Assign(ImgUP.Picture.Bitmap)
  Else
    VisBtn.Glyph.Assign(ImgDN.Picture.Bitmap);
End;

Procedure TFrmSampleSee.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmSampleSee.Timer1Timer(Sender: TObject);
var
  Cond:string;
Begin
  Timer1.Enabled := False;
  FIsOpening := True;
  cxDate1.Date := GoMonth(Date, -1);
  cxDate2.Date := Date;
  Cond := AddKhJcLimitCond('');
  FreshComboBox(KhmcBox.Properties.LookupItems, '客户表', '客户名称',Cond);
  FreshComboBox(KhLxr.Properties.LookupItems, '样品表', '客户联系人');
  FreshComboBox(GbBox.Properties.Items, 'F_地区国别', '英文名');
  FreshComboBox(BmBox.Properties.Items, '用户表', '部门名称');
  FreshComboBox(YwyBox.Properties.Items, '用户表', '姓名');

  ZdrBox.Properties.Items.Assign(YwyBox.Properties.Items);

  GbBox.Properties.Items.Insert(0, '<所有国家>');
  BmBox.Properties.Items.Insert(0, '<所有部门>');
  YwyBox.Properties.Items.Insert(0, '<所有业务员>');
  ZdrBox.Properties.Items.Insert(0, '<所有人员>');

  FHasChangCond1 := True;
  FHasChangCond2 := True; //是否已经修改了条件
  FIsOpening := False;
  SeeBtn.Click;
  VisBtn.Down := True;
  VisBtn.Glyph.Assign(ImgUP.Picture.Bitmap);
  Pnl2.Visible := True;
End;

Procedure TFrmSampleSee.KhmcBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  KhMc: String;
Begin
  KhMc := MySelClient(False,'客户名称');
  If KhMc <> '' Then
    KhmcBox.Text := KhMc;
End;

Procedure TFrmSampleSee.FormShow(Sender: TObject);
Begin
  cxGrid1.Visible := True;
  cxGrid1.Align := alClient;
  LxBox.ItemIndex := 0;
  View1.CustRestoreFromIni();
End;

Procedure TFrmSampleSee.Chk1Click(Sender: TObject);
Begin
  cxDate1.Enabled := Chk1.Checked;
  SetCond1andCond2; //设置条件1和条件2
  OpenCurData; //打开当前应打开的数据
End;

Procedure TFrmSampleSee.Chk2Click(Sender: TObject);
Begin
  cxDate2.Enabled := Chk2.Checked;
  SetCond1andCond2; //设置条件1和条件2
  OpenCurData; //打开当前应打开的数据
End;

Procedure TFrmSampleSee.OpenCurData; //打开当前应打开的数据
Begin
  If FIsOpening Then Exit;
  FIsOpening := True; //正在打开数据
  Try
    OpenMainData; //打开主表数据
  Finally
    FIsOpening := False; //正在打开数据
  End;
End;

Procedure TFrmSampleSee.SetCond1andCond2; //设置条件1和条件2
Var
  Txt, vCond1, vCond2: String;
Begin
  vCond1 := '';
  vCond2 := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: vCond1 := vCond1+' ((部门名称=' + AddYH(PBmmc) + ')';
    2: vCond1 := vCond1+' ((业务员名称=' + AddYH(PUserName) + ')';
    else
      vCond1 := '((1=1)';
  End;
  vCond1:=vCond1+' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )';
  vCond1:=vCond1+' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )';
  vCond1:=vCond1+' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 )';
  vCond1:=vCond1+')';

  If Chk1.Checked And (YearOf(cxDate1.Date) > 1910) Then Begin
    vCond1 := vCond1 + ' and (Convert(varchar(8),日期,112)>=' + addYH(cxDate1.Date) + ')';
  End;
  If Chk2.Checked And (YearOf(cxDate2.Date) > 1910) and (cxDate2.Date<>Date)  Then Begin
    vCond1 := vCond1 + ' and (Convert(varchar(8),日期,112)<=' + addYH(cxDate2.Date) + ')';
  End;
  If Trim(KhmcBox.Text) <> '' Then Begin
    Txt := Trim(KhmcBox.Text);
    vCond1 := vCond1 + ' and ((客户名称 Like ''%' + Txt + '%'')';
    vCond1 := vCond1 + ' Or (客户简称 Like ''%' + Txt + '%''))';
  End;
  If Trim(KhLxr.Text) <> '' Then Begin
    Txt := Trim(KhLxr.Text);
    vCond1 := vCond1 + ' and (客户联系人 Like ''%' + Txt + '%'')';
  End;
  Case LxBox.ItemIndex Of
    1: vCond1 := vCond1 + ' and (类型=''寄样'')';
    2: vCond1 := vCond1 + ' and (类型<>''寄样'')';
  End;
  If (Trim(GbBox.Text) <> '') And (GbBox.ItemIndex > 0) Then Begin
    Txt := Trim(GbBox.Text);
    vCond1 := vCond1 + ' and (国别 Like ''%' + Txt + '%'')';
  End;
  If (Trim(BMBox.Text) <> '') And (BMBox.ItemIndex > 0) Then Begin
    Txt := Trim(BMBox.Text);
    vCond1 := vCond1 + ' and (部门名称 Like ''%' + Txt + '%'')';
  End;
  If (Trim(YwyBox.Text) <> '') And (YWYBox.ItemIndex > 0) Then Begin
    Txt := Trim(YwyBox.Text);
    vCond1 := vCond1 + ' and (业务员名称 Like ''%' + Txt + '%'')';
  End;
  If (Trim(ZdrBox.Text) <> '') And (ZdrBox.ItemIndex > 0) Then Begin
    Txt := Trim(ZdrBox.Text);
    vCond1 := vCond1 + ' and (录入员 Like ''%' + Txt + '%'')';
  End;
  vCond1 := Trim(vCond1);
  vCond2 := Trim(vCond2);
  if vCond2 = '(1=1)' then vCond2:='';
  vCond1 := AddKhJcLimitCond(vCond1);   //加入限制客户简称的限制条件
  vCond2 := AddKhJcLimitCond(vCond2);   //加入限制客户简称的限制条件
  Cond1 := vCond1;
  Cond2 := vCond2;
End;

Procedure TFrmSampleSee.OpenMainData; //打开主表数据
Var
  sCond1, sCond2: String;
Begin
  Try
    Screen.Cursor := crHourGlass;
    Try
      If FHasChangCond1 Then Begin //是否已经修改了条件
//        FHasChangCond2:=True;
        sCond1 := Cond1;
        sCond2 := Cond2;
        With QryList Do Begin
          If Active Then Close;
          SQL.Clear;
          SQL.Text := 'Select * From 样品表';
          SQL.Add('Where ' + sCond1);
          If (Cond2 <> '') Then Begin
            SQL.Add(' and (样品单号 in (Select 样品单号 From 样品明细 Where ' + sCond2 + '))');
          End;
          SQL.Add('Order By 样品单号');
        End;
      End;
      QryList.Open;
      FHasChangCond1 := False; //是否已经修改了条件
    Except
      CopyTo(QryList.SQL.Text);
      ShowADOCError('Error:');
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmSampleSee.OpenMxData; //打开明细数据
Var
  sCond1, sCond2: String;
Begin
  Try
    Screen.Cursor := crHourGlass;
    Try
      If FHasChangCond2 Then Begin //是否已经修改了条件
//        FHasChangCond1:=True;
        sCond1 := Cond1;
        sCond2 := Cond2;
        if sCond2='' then sCond2:='(1=1)';
        With QryListMx Do Begin
          If Active Then Close;
          SQL.Clear;
          SQL.Text := 'Select * From 样品明细';
          SQL.Add('Where ' + sCond2);
          If (Cond1 <> '') Then Begin
            SQL.Add(' and (样品单号 in (Select 样品单号 From 样品表 Where ' + sCond1 + '))');
          End;
          SQL.Add('Order By 样品单号,序号');
        End;
      End;
      QryListMx.Open;
      FHasChangCond2 := False; //是否已经修改了条件
    Except
      CopyTo(QryListMX.SQL.Text);
      ShowADOCError('Error:');
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmSampleSee.SeeBtnClick(Sender: TObject);
Begin
  SetCond1andCond2; //设置条件1和条件2
  FHasChangCond1 := True;
  FHasChangCond2 := True;
  FIsOpening := False;
  Try
    SeeBtn.Enabled := False;
//    CopyTo(QryList.SQL.Text + #13#10 + QryListMx.SQL.Text);
    Pnl2.Visible := Not Pnl2.Visible;
    If Pnl2.Visible Then Begin
      VisBtn.Down := True;
      VisBtn.Glyph.Assign(ImgUP.Picture.Bitmap);
    End
    Else Begin
      VisBtn.Down := False;
      VisBtn.Glyph.Assign(ImgDN.Picture.Bitmap);
    End;
    Application.ProcessMessages;
    OpenCurData; //打开当前应打开的数据
  Finally
    SeeBtn.Enabled := True;
  End;
End;

Procedure TFrmSampleSee.cxDate1PropertiesEditValueChanged(Sender: TObject);
Begin
  SetCond1andCond2; //设置条件1和条件2
  OpenCurData; //打开当前应打开的数据
End;

Procedure TFrmSampleSee.CPMCBoxPropertiesEditValueChanged(Sender: TObject);
Begin
  SetCond1andCond2; //设置条件1和条件2
  OpenCurData; //打开当前应打开的数据
End;

Procedure TFrmSampleSee.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

Procedure TFrmSampleSee.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  Var ADone: Boolean);
//Var
//  Kdx: Integer;
//  Lx: String;
//  vv: Variant;
Begin
//  Kdx := (Sender As TcxGridDBTableView).GetItemIndex('类型');
//  If Kdx = -1 Then Exit;
//  If Kdx <> AViewInfo.Item.Index Then Exit;
//  vv := AViewInfo.Value;
//  If VarType(vv) In [varNull, varEmpty] Then Exit;
//  Lx := Trim(VarAsType(vV, varString));
//  If Lx <> '寄样' Then Begin
//    ACanvas.Brush.Color := clRed;
//  End
//  Else Begin
//    ACanvas.Brush.Color := clBlue;
//  End;
End;

Procedure TFrmSampleSee.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmSampleSee.FormCreate(Sender: TObject);
Begin
  FIsOpening := True;
End;

Procedure TFrmSampleSee.GbBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Begin
  SetCond1andCond2; //设置条件1和条件2
  OpenCurData; //打开当前应打开的数据
End;

Procedure TFrmSampleSee.View1DblClick(Sender: TObject);
Var
  Kdx: Integer;
  vv: Variant;
  Bh: String;
Begin
  With View1 Do Begin
    Kdx := GetItemIndex('样品单号');
    If Kdx = -1 Then Exit;
    If DataController.Controller.SelectedRecordCount = 0 Then Exit;
    vv := DataController.Controller.SelectedRecords[0].Values[Kdx];
    If VarType(vv) In [varNULL, varEmpty] Then Exit;
    Bh := Trim(VarAsType(vv, varString));
    If Bh = '' Then Exit;
    OpenSimple(Bh, psAuto, True, False);
  End;
End;

Procedure TFrmSampleSee.clearMnuClick(Sender: TObject);
Begin
  If MessageDlg('您确实想清除所有条件吗?',mtConfirmation,[mbYes,mbCancel],0)<>MrYes Then Exit;
  FIsOpening := True;
  Chk1.Checked := False;
  Chk2.Checked := False;
  KhmcBox.Text := '';
  KhLxr.Text := '';
  lxBox.ItemIndex := 0;
  GbBox.Text := '';
  BmBox.Text := '';
  YwyBox.Text := '';
  ZdrBox.Text := '';
  Pnl2.Visible := True;
  VisBtn.Down := True;
  VisBtn.Glyph.Assign(ImgUP.Picture.Bitmap);
  FHasChangCond1:=True;
  FHasChangCond2:=True;
  FIsOpening := False ;
  SetCond1andCond2; //设置条件1和条件2
  OpenCurData; //打开当前应打开的数据
End;

procedure TFrmSampleSee.View1FilterCustomization(
  Sender: TcxCustomGridTableView; var ADone: Boolean);
begin
  View1.ApplyDataSetFilterandOrder;
end;

procedure TFrmSampleSee.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    if Assigned(View1.DataController.DataSet) then begin
      if (View1.DataController.DataSet is TADOQuery) then begin
        CopyTo((View1.DataController.DataSet as TADOQuery).SQL.Text);
        ShowMessage((View1.DataController.DataSet as TADOQuery).SQL.Text);
      end;
      if (View1.DataController.DataSet is TADODataSet) then begin
        CopyTo((View1.DataController.DataSet as TADODataSet).CommandText);
        ShowMessage((View1.DataController.DataSet as TADODataSet).CommandText);
      end;
    end;
  end;

end;

End.

