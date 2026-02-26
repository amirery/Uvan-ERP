Unit HXD_REG;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db, RXDBCtrl, DBCtrlsEh, ADODB, DateUtils,
  ExtCtrls, Buttons, DosMove, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxMRUEdit, cxDBEdit, Variants, AutoPnl,
  AutoGrpBox, cxCalendar, cxGraphics, cxMemo, rxToolEdit;

Type
  TFrmHXD_Reg = Class(TForm)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label11: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label12: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    DBNumberEditEh1: TDBNumberEditEh;
    DBNumberEditEh2: TDBNumberEditEh;
    DBNumberEditEh3: TDBNumberEditEh;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    RxDBComboEdit2: TRxDBComboEdit;
    DBEdit4: TDBEdit;
    HdGsBox: TcxDBMRUEdit;
    HXD_DJs: TDataSource;
    HXD_DJ: TADODataSet;
    Query1: TADOQuery;
    AutoGrpBox2: TAutoGrpBox;
    lbl13: TLabel;
    lbl12: TLabel;
    DBCheck1: TDBCheckBox;
    DBCboEdit: TRxDBComboEdit;
    AutoGrpBox3: TAutoGrpBox;
    DBCheck2: TDBCheckBox;
    lbl15: TLabel;
    lbl14: TLabel;
    DBNumberEdit: TDBNumberEditEh;
    AutoGrpBox4: TAutoGrpBox;
    DBCheck3: TDBCheckBox;
    lbl17: TLabel;
    lbl18: TLabel;
    DBNumberEditEh4: TDBNumberEditEh;
    AutoPanel1: TAutoPanel;
    BtnDel: TBitBtn;
    BtnSave: TBitBtn;
    BtnExit: TBitBtn;
    cxDBDateEdit1: TcxDBDateEdit;
    FphBox: TcxDBMRUEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    Label13: TLabel;
    cxDBDateEdit5: TcxDBDateEdit;
    Label14: TLabel;
    HxdTtBox: TcxDBMRUEdit;
    Label15: TLabel;
    DBNumberEditEh5: TDBNumberEditEh;
    Label16: TLabel;
    cxDBDateEdit6: TcxDBDateEdit;
    Label17: TLabel;
    Label18: TLabel;
    DBNumberEditEh6: TDBNumberEditEh;
    CxSBBox: TcxDBComboBox;
    Label19: TLabel;
    SDSBHBox: TcxDBMRUEdit;
    HxdhBox: TcxDBTextEdit;
    AutoGrpBox5: TAutoGrpBox;
    cxDBMemo1: TcxDBMemo;
    Procedure RxDBComboEdit2ButtonClick(Sender: TObject);
    Procedure BtnExitClick(Sender: TObject);
    Procedure BtnSaveClick(Sender: TObject);
    Procedure BtnDelClick(Sender: TObject);
    Procedure HXD_DJAfterEdit(DataSet: TDataSet);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure DBCboEditButtonClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure FormClick(Sender: TObject);
    Procedure FphBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure HXD_DJAfterOpen(DataSet: TDataSet);
    Procedure DBCheck3Click(Sender: TObject);
    procedure cxDBMemo1DblClick(Sender: TObject);
  Private
    { Private declarations }
    FOldNo: String;
    FModi: Boolean;
    Procedure SetModi(Const Value: Boolean);
    Procedure ControlsEnabled;
    Procedure ControlsDisabled;
  Public
    { Public declarations }
    OpenNO: String;
    OnlyView: Boolean;
    LinkSet: TDataSet;
    ZDepth: integer; //标识要完成的功能 1--处理登记 2--处理退回  3--处理核销
    Procedure OpenDataSet(Hxdh: String); //打开要编辑的数据集
    Property Modi: Boolean Read FModi Write SetModi Stored False;
  End;

Procedure OpenHxd(aOpenNO: String; aDepth: Integer; aOnlyView: Boolean = False; aLinkSet: TDataSet = Nil);

Var
  FrmHXD_Reg: TFrmHXD_Reg;

Implementation

Uses Sv_Data, MyPublic, Sel_Tbl, Values, Set_Color, InputMemo;

{$R *.DFM}

Procedure OpenHxd(aOpenNO: String; aDepth: Integer; aOnlyView: Boolean = False; aLinkSet: TDataSet = Nil);
Begin
  With TFrmHXD_REG.Create(Application) Do Begin
    OpenNO := aOpenNO;
    ZDepth := aDepth;
    OnlyView := aOnlyView;
    LinkSet := aLinkSet;
    ShowModal;
    Free;
  End;
End;

Procedure TFrmHXD_REG.SetModi(Const Value: Boolean);
Begin
  BtnSave.Enabled := Value;
  If Value = False Then Begin
    If Hxd_Dj.State In [dsInsert, dsEdit] Then Hxd_Dj.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Procedure TFrmHXD_REG.ControlsDisabled;
Begin
  SetColor(Self, False);
  AutoGrpBox1.Enabled := True;
  AutoGrpBox2.Enabled := True;
  AutoGrpBox3.Enabled := True;
  AutoGrpBox4.Enabled := True;
End;

Procedure TFrmHXD_REG.ControlsEnabled;
Begin
  SetColor(Self, False);
  Case ZDepth Of
    1: SetColor(AutoGrpBox1, True);
    2: SetColor(AutoGrpBox2, True);
    3: SetColor(AutoGrpBox3, True);
    4: SetColor(AutoGrpBox4, True);
    Else
      SetColor(Self, True);
  End;
  DBCheck1.Font.Color := clGray;
  DBCheck2.Font.Color := clGray;
  DBCheck3.Font.Color := clGray;
  Case ZDepth Of
    2: Begin
        DBCheck1.Font.Color := ClRed;
        SetColor(AutoGrpBox1, True, 2);
      End;
    3: DBCheck2.Font.Color := ClBlue; //clGray
    4: DBCheck3.Font.Color := clPurple;
  End;
  AutoGrpBox1.Enabled := True;
  AutoGrpBox2.Enabled := True;
  AutoGrpBox3.Enabled := True;
  AutoGrpBox4.Enabled := True;
End;

Procedure TFrmHXD_REG.OpenDataSet(Hxdh: String); //打开要编辑的数据集
Var
  TranSQL: String;
Begin
  TranSQL := '核销单号=''' + Hxdh + '''';
  ReplaceSQLSet(HXD_DJ, TranSQL);
  With HXD_DJ Do Begin
    Open;
    ControlsEnabled;
    If RecordCount = 0 Then Begin
      ShowMessage('没有该核销单号,请重新输入!');
    End;
  End;
End;

Procedure TFrmHXD_Reg.RxDBComboEdit2ButtonClick(Sender: TObject);
Var
  tt: String;
Begin
  tt := trim(SelTbl('用户表', '姓名', '编号<>''999''', '', '编号,姓名,英文名,部门编号,部门名称'));
  If tt <> '' Then Begin
    RxDBComboEdit2.Text := tt;
    With Query1 Do Begin
      Close;
      Sql.Text := 'Select * from 用户表 Where 姓名=''' + tt + '''';
      Open;
      If Not Eof Then Begin
        HXD_DJ.Edit;
        HXD_DJ.FieldByName('操作员代码').Asstring := trim(FieldByName('编号').Asstring);
      End;
    End;
  End;
End;

Procedure TFrmHXD_Reg.BtnExitClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHXD_Reg.BtnSaveClick(Sender: TObject);
Var
  Tt: String;
  Hxdh, Cond: String;
  HasSave:Boolean;
  Mark:TBookmark;
Begin
  If HXD_DJ.Active = False Then Begin
    showmessage('不能保存，您没有选择核销单。');
    exit;
  End;
  If ZDepth = 1 Then Begin
    HXD_DJ.Edit;
    HXD_DJ.FieldByName('使用情况').AsBoolean := True;
    If YearOf(HXD_DJ.FieldByName('领用日期').AsDateTime) < 1950 Then
      HXD_DJ.FieldByName('领用日期').AsDateTime := Date;
  End;
  If Trim(HXD_DJ.FieldByName('申报状态').AsString) = '' Then Begin
    HXD_DJ.Edit;
    HXD_DJ.FieldByName('申报状态').AsString := '未审报';
  End;
  SampleData(HXD_DJ, '核销单号', OpenNO);
  If HXD_DJ.State In [DsInsert, dsEdit] Then HXD_DJ.Post;

  HasSave:=False;
  Try
    SvData.Adoc.BeginTrans;
    HXD_DJ.UpdateBatch;
    SvData.Adoc.CommitTrans;
    Modi:=False;
    HasSave:=True;
    Hxdh := Trim(HXD_DJ.FieldByName('核销单号').AsString);
    Cond := 'Where  发票号 not In (Select 发票号 From 核销单 Where 核销单号<>''' + Hxdh + ''')';
    FreshComboBox(FphBox.Properties.LookupItems, '信用证条款', '发票号', Cond); //设置列表框列表
  Except
    SvData.Adoc.RollbackTrans;
    if SaveAgain(HXD_DJ) then begin
    HasSave:=True;
      Modi:=False;
    Hxdh := Trim(HXD_DJ.FieldByName('核销单号').AsString);
    Cond := 'Where  发票号 not In (Select 发票号 From 核销单 Where 核销单号<>''' + Hxdh + ''')';
    FreshComboBox(FphBox.Properties.LookupItems, '信用证条款', '发票号', Cond); //设置列表框列表
    end else begin
       ShowADOCError;
       Abort;
    end;
  End;
  if HasSave and Assigned(LinkSet) and LinkSet.Active then begin
    Mark:=LinkSet.GetBookmark;
    if LinkSet.Locate('核销单号',OpenNO,[])=True then begin
      CopyRecord(HXD_DJ,LinkSet);
    end;
    if LinkSet.BookmarkValid(Mark) and (LinkSet.RecordCount>0) then
      LinkSet.GotoBookmark(Mark)
    else
      LinkSet.First;
    LinkSet.FreeBookmark(Mark);
  end;
End;

Procedure TFrmHXD_Reg.BtnDelClick(Sender: TObject);
Var
  hxdno: String;
Begin
  If HXD_DJ.Active = False Then Begin
    showmessage('不能删除，您没有选择核销单。');
    exit;
  End;

  hxdno := trim(HxdhBox.Text);
  If (Application.MessageBox(pchar('真的要删除[' + hxdno + ']核销单吗？'), pchar('删除确认'),
    MB_ICONQUESTION + mb_OKCancel) = idOK) Then Begin
    With Query1 Do Begin
      Close;
      Sql.Text := 'Delete 核销单 Where 核销单号=''' + HxdNo + '''';
      ExecSql;
      Hxd_Dj.Close;
      Hxd_Dj.Open;
    End;
  End;

End;

Procedure TFrmHXD_Reg.HXD_DJAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmHXD_Reg.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  If HXD_DJ.Modified Then Begin
    Case application.MessageBox(pchar('核销单 [' + trim(HxdhBox.Text) + '] 数据已改变，是否保存?'), Pchar('进口订单'), MB_YESNOCancel + MB_ICONQUESTION) Of
      IDCancel: Begin
          CanClose := False;
          exit;
        End;
      IDYes: Begin
          BtnSave.Click;
          CanClose := True;
          Close;
        End;
      IDNo: Begin

        End;
    End;
  End;
End;

Procedure TFrmHXD_Reg.DBCboEditButtonClick(Sender: TObject);
Var
  tt: String;
Begin
  tt := trim(SelTbl('用户表', '姓名', '', '', '编号,姓名,英文名,部门编号,部门名称'));
  If tt <> '' Then Begin
    RxDBComboEdit2.Text := tt;
    With Query1 Do Begin
      Close;
      Sql.Text := 'Select * from 用户表 Where 姓名=''' + tt + '''';
      Open;
      If Not Eof Then Begin
        HXD_DJ.Edit;
        HXD_DJ.FieldByName('退回人').Asstring := trim(FieldByName('姓名').Asstring);
      End;
    End;
  End;

End;

Procedure TFrmHXD_Reg.FormCreate(Sender: TObject);
Var
  Hxdh, Cond: String;
Begin
  Hxdh := '';
  Cond := ' Where 发票号 not In (Select 发票号 From 核销单 Where 核销单号<>''' + Hxdh + ''')';
  FreshComboBox(FphBox.Properties.LookupItems, '信用证条款', '发票号', Cond); //设置列表框列表
End;

Procedure TFrmHXD_Reg.FormShow(Sender: TObject);
Begin
  Case ZDepth Of
    1: FreshComboBox(HxdhBox.Properties.LookupItems, '核销单', '核销单号', ' (ISNULL(使用情况,0)=0) ');
    Else
      FreshComboBox(HxdhBox.Properties.LookupItems, '核销单', '核销单号', ' (IsNULL(使用情况,0)=1) '); //设置列表框列表
  End;
  FreshComboBox(HdGsBox.Properties.LookupItems, 'F_贷代公司', '货代名称');
  FreshComboBox(HxdTtBox.Properties.LookupItems, '公司名称', '英文名称');
  FreshComboBox(SDSBHBox.Properties.LookupItems, '核销单', '水单申报号', '');
  ControlsDisabled;
  OpenDataSet(OpenNO);
  Modi := False;
End;

Procedure TFrmHXD_Reg.FormClick(Sender: TObject);
Var
  Hxdh: String;
Begin
  If HxdhBox.ModifiedAfterEnter Then Begin
    Hxdh := Trim(HxdhBox.Text);
    OpenDataSet(Hxdh);
    HxdhBox.ModifiedAfterEnter := False;
  End;
End;

Procedure TFrmHXD_Reg.FphBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  ss: String;
Begin
  If VarType(DisplayValue) = VarNULL Then Exit;
  ss := Trim(VarAsType(DisplayValue, VarString));
  If ss <> '' Then Begin
    With Query1 Do Begin
      Close;
      Sql.Text := 'Select 发票号,发票日期,客户简称,品名简述,单证抬头,贸易国别,业务员名称 from 信用证条款 Where 发票号=''' + ss + '''';
      Open;
      If Not Eof Then Begin
        HXD_DJ.Edit;
        HXD_DJ.FieldByName('发票日期').AsDateTime := FieldByName('发票日期').AsDateTime;
        HXD_DJ.FieldByName('客户简称').Asstring := trim(FieldByName('客户简称').Asstring);
        HXD_DJ.FieldByName('货物名称').Asstring := trim(FieldByName('品名简述').Asstring);
        HXD_DJ.FieldByName('国家').Asstring := trim(FieldByName('贸易国别').Asstring);
        HXD_DJ.FieldByName('操作员名称').Asstring := trim(FieldByName('业务员名称').Asstring);
        HXD_DJ.FieldByName('核销单抬头').Asstring := trim(FieldByName('单证抬头').Asstring);
      End;
    End;

    With Query1 Do Begin
      Close;
      Sql.Text := 'Select 总金额,报关总金额,应收出口退税 From 统计资料 Where 发票号=''' + ss + '''';
      Open;
      If Not Eof Then Begin
        HXD_DJ.Edit;
        HXD_DJ.FieldByName('出口金额').AsFloat := FieldByName('总金额').AsFloat;
        If HXD_DJ.FieldByName('报关金额').AsFloat = 0 Then
          HXD_DJ.FieldByName('报关金额').AsFloat := FieldByName('报关总金额').AsFloat;
        SampleData(HXD_DJ, '应退税金额', Query1, '应收出口退税');
      End;
    End;

    With Query1 Do Begin
      Close;
      Sql.Text := 'Select 起运港 From 货运港口信息 Where 发票号=''' + ss + '''';
      Open;
      If Not Eof Then Begin
        HXD_DJ.Edit;
        HXD_DJ.FieldByName('出口口岸').Asstring := trim(FieldByName('起运港').Asstring);
      End;
    End;
  End;
End;

Procedure TFrmHXD_Reg.HXD_DJAfterOpen(DataSet: TDataSet);
var
  sWhere,sHxdh:string;
Begin
  With DataSet Do Begin
    If (RecordCount > 0) And (ZDepth = 1) Then Begin
      If YearOf(FieldByName('领用日期').AsDateTime) < 1950 Then Begin
        Edit;
        FieldByName('领用日期').AsDateTime := Date;
      End;
      Modi := False;
    End;
  End;
  sHxdh := DataSet.FieldByName('核销单号').AsString;
  sWhere := ' Where 发票号 not in (Select isnull(发票号,SPACE(0)) From 核销单 Where 核销单号<>'+ AddYH(sHxdh)+') ';
  FreshComboBox(FphBox.Properties.LookupItems,'信用证条款','发票号',sWhere);
End;

Procedure TFrmHXD_Reg.DBCheck3Click(Sender: TObject);
Begin
  If DbCheck3.Checked Then Begin
    Hxd_Dj.Edit;
    Hxd_Dj.FieldByName('申报状态').AsString := '已退';
  End;
End;

procedure TFrmHXD_Reg.cxDBMemo1DblClick(Sender: TObject);
Var
  Dm: TcxDBMemo;
  Fld: String;
  Txt: String;
Begin
  If Not (Sender Is TcxDBMemo) Then Exit;
  Dm := (Sender As TcxDBMemo);
  Fld := Dm.DataBinding.DataField;
  Txt := HXD_DJ.FieldByName(Fld).AsString;
  If ZGetMemoValue(Txt, Txt, '编辑:[' + Fld + ']') Then
    SampleData(HXD_DJ, Fld, Txt);
end;

End.

