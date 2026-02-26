Unit Post;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  RXDBCtrl, StdCtrls, DBCtrls, Mask, Buttons, Db, ADODB,
  RM_dset, RM_dbset, DbHstEdit, ExtCtrls, ComCtrls, Grids, DBGridEh,
  ImgList, AutoPnl, cxControls, cxContainer, cxEdit, cxImage, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxGraphics, rxToolEdit;

Type
  TFrmPost = Class(TForm)
    GroupBox1: TGroupBox;
    PostInfo: TADODataSet;
    PostInfos: TDataSource;
    RMPostInfo: TRMDBDataSet;
    Panel1: TAutoPanel;
    SaveBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    PostMx: TADODataSet;
    PostMxs: TDataSource;
    RMPostMx: TRMDBDataSet;
    Page: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox2: TGroupBox;
    GroupBox4: TGroupBox;
    GroupBox3: TGroupBox;
    TabSheet2: TTabSheet;
    Panel2: TAutoPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    RxDBComboEdit1: TRxDBComboEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit14: TDBEdit;
    DBMemo2: TDBMemo;
    DBNavigator1: TDBNavigator;
    DBGridEh1: TDBGridEh;
    ImageList1: TImageList;
    Panel3: TAutoPanel;
    GroupBox5: TGroupBox;
    DBCheckBox1: TDBCheckBox;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ComboEdit1: TComboEdit;
    DBComboBox1: TDBComboBox;
    DBDateEdit1: TDBDateEdit;
    AutoPanel2: TAutoPanel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label28: TLabel;
    DBEdit3: TDBHstEdit;
    DBEdit12: TDBHstEdit;
    DBEdit13: TDBHstEdit;
    DBMemo4: TDBMemo;
    DBEdit15: TDBHstEdit;
    DBEdit16: TDBHstEdit;
    RxDBComboEdit2: TRxDBComboEdit;
    AutoPanel3: TAutoPanel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label6: TLabel;
    DBEdit8: TDBHstEdit;
    DBEdit9: TDBHstEdit;
    DBEdit10: TDBHstEdit;
    DBEdit11: TDBHstEdit;
    DBEdit2: TDBHstEdit;
    DBMemo1: TDBMemo;
    AutoPanel4: TAutoPanel;
    Label24: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBComboBox5: TDBComboBox;
    DBComboBox2: TDBComboBox;
    DBEdit1: TDBHstEdit;
    Label14: TLabel;
    cxDBImage1: TcxDBImage;
    Label15: TLabel;
    Label16: TLabel;
    cxDBComboBox1: TcxDBComboBox;
    Procedure ComboEdit1ButtonClick(Sender: TObject);
    Procedure ComboEdit1Exit(Sender: TObject);
    Procedure PostInfoNewRecord(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure RxDBComboEdit2ButtonClick(Sender: TObject);
    Procedure RxDBComboEdit2Exit(Sender: TObject);
    Procedure DBComboBox1Enter(Sender: TObject);
    Procedure DBComboBox1Exit(Sender: TObject);
    Procedure DelBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure PostMxNewRecord(DataSet: TDataSet);
    Procedure PostInfoAfterEdit(DataSet: TDataSet);
    Procedure RxDBComboEdit1ButtonClick(Sender: TObject);
    Procedure RxDBComboEdit1Exit(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormDestroy(Sender: TObject);
    Procedure DBEdit7Exit(Sender: TObject);
    Procedure PostMxBeforePost(DataSet: TDataSet);
    Procedure PostMxAfterOpen(DataSet: TDataSet);
    Procedure DBMemo1DblClick(Sender: TObject);
    Procedure DBMemo4DblClick(Sender: TObject);
    Procedure DBMemo2DblClick(Sender: TObject);
  Private
    { Private declarations }
    FModiData: Boolean;
    Procedure SetModiData(Const Value: Boolean);
    Procedure FreshGsInfo(Vs: String);
  Public
    { Public declarations }
    OnLyView: Boolean; {仅仅查询不能修改}
    PostNo: String;
    Property ModiData: Boolean Read FModiData Write SetModiData;
    Procedure OpenPost(aPostNo: String);
  End;

Procedure Open_Post(OpenNo: String = ''; OnLyView: Boolean = False); //打开样品邮寄单

Var
  FrmPost: TFrmPost;

Implementation

Uses MyPublic, Sv_Data, Values, Sel_Tbl, SelClient,
  PreviewForm, uSelectProduct, Set_Color, ShowMemou;

{$R *.DFM}

Procedure Open_Post(OpenNo: String = ''; OnLyView: Boolean = False); //打开样品邮寄单
Begin
  FrmPost := TFrmPost.Create(Application.MainForm);
  FrmPost.PostNo := Trim(OpenNo);
  FrmPost.OnLyView := OnLyView;
  FrmPost.ShowModal;
  FrmPost.Free;
End;

Procedure TFrmPost.SetModiData(Const Value: Boolean);
Begin
  If Value <> FModiData Then FModiData := Value;
  SaveBtn.Enabled := FModiData And (Not OnLyView {仅仅查询不能修改});
End;

Procedure TFrmPost.OpenPost(aPostNo: String);
Var
  SQLStr, TranSQL: String;
Begin
  APostNo := Trim(aPostNo);
  PostNo := aPostNo;
  If Trim(ComboEdit1.Text) <> PostNo Then
    ComboEdit1.Text := PostNo;
  TranSQL := '邮寄单号=''' + aPostNo + '''';
  If PostInfo.Active Then PostInfo.Close;
  If PostMx.Active Then PostMx.Close;
  SQLStr := PostInfo.CommandText;
  SQLStr := ReplaceSQL(SQLStr, TranSQL, 'Where');
  PostInfo.CommandText := SQLStr;
  SQLStr := PostMx.CommandText;
  SQLStr := ReplaceSQL(SQLStr, TranSQL, 'Where');
  PostMx.CommandText := SQLStr;
  Try
    PostInfo.Open;
    PostMx.Open;
    DelBtn.Enabled := (Not PostMx.IsEmpty) And (Not OnLyView {仅仅查询不能修改});
    If PostInfo.IsEmpty Then Begin
      PostInfo.Append;
      PostInfo.Post;
    End;
    If PostMx.IsEmpty Then Begin
      PostMx.Append;
      PostMx.Post;
    End;
    ModiData := False;
    If OnLyView {仅仅查询不能修改} Then Begin
      SetColor(Self, False);
    End;
  Except
    ShowMessage('错误:不能打开数据!');
  End;
End;

Procedure TFrmPost.ComboEdit1ButtonClick(Sender: TObject);
Var
  GetValue: String;
Begin
  GetValue := SelTbl('样品表', '邮寄单号', '');
  If GetValue <> '' Then Begin
    ComboEdit1.Text := GetValue;
    ComboEdit1.Modified := True;
    ComboEdit1.OnExit(Nil);
  End;
End;

Procedure TFrmPost.ComboEdit1Exit(Sender: TObject);
Var
  No, Id: String;
Begin
  If ComboEdit1.Modified Then Begin
    ComboEdit1.Modified := False;
    No := Trim(ComboEdit1.Text);
    If NO = PostNo Then Exit;
    Id := '0';
    If PostInfo.Active Then Begin
      Id := InttoStr(PostInfo.FieldByName('ID').AsInteger);
    End;
    If (FldValueExist('样品表', '邮寄单号', NO, 'ID<>' + ID)) Or (PostInfo.Active = False) Then Begin
      OpenPost(No);
    End
    Else Begin
      PostNo := NO;
      With PostInfo Do Begin
        Edit;
        FieldByName('邮寄单号').AsString := PostNo;
      End;
      With PostMx Do Begin
        First;
        While Not Eof Do Begin
          Edit;
          FieldByName('邮寄单号').AsString := PostNo;
          Next;
        End;
        First;
      End;
    End;
  End;
End;

Procedure TFrmPost.PostInfoNewRecord(DataSet: TDataSet);
Var
  Vs: String;
Begin
  With DataSet Do Begin
    If RecordCount > 0 Then Begin
      Cancel;
      First;
      Edit;
      Exit;
    End;
    Edit;
    FieldByName('邮寄单号').AsString := PostNo;
    FieldByName('收寄类型').AsString := '寄出';
    FieldByName('日期').AsDateTime := Date;
    FieldByName('录入员').AsString := PuserName;
    If FindField('业务员编号') <> Nil Then
      FieldByName('业务员编号').AsString := PuserId;
    If FindField('业务员名称') <> Nil Then
      FieldByName('业务员名称').AsString := PUserName;
    If FindField('部门编号') <> Nil Then
      FieldByName('部门编号').AsString := PBmbh;
    If FindField('部门名称') <> Nil Then
      FieldByName('部门名称').AsString := PBmmc;

    If DbCombobox5.Items.Count = 0 Then
      FreshCombobox(DbComboBox5, '公司名称', '英文名称', '');
    If DbCombobox5.Items.Count > 0 Then
      Vs := DbCombobox5.Items[0]
    Else
      Vs := '';
    FreshGsInfo(Vs);

  End;
End;

Procedure TFrmPost.FreshGsInfo(Vs: String);
Var
  Tbl: TAdoDataSet;
Begin
  If Not PostInfo.Active Then Exit;
  Tbl := TAdoDataSet.Create(Self);
  Tbl.Connection := SvData.AdoC;
  Tbl.CommandText := 'Select * From 公司名称 Where 英文名称=''' + Trim(Vs) + '''';
  Try
    Tbl.Open;
    PostInfo.Edit;
    PostInfo.FieldByName('寄件人公司').AsString := Trim(Tbl.FieldByName('英文名称').AsString);
    PostInfo.FieldByName('寄件人名称').AsString := PuserName;
    PostInfo.FieldByName('寄件人地址').AsString := Trim(Tbl.FieldByName('英文地址').AsString);
    PostInfo.FieldByName('寄件人城市').AsString := 'XiaoShan';
    PostInfo.FieldByName('寄件人国家').AsString := 'CHINA';
    PostInfo.FieldByName('寄件人邮编').AsString := Trim(Tbl.FieldByName('邮编').AsString);
    PostInfo.FieldByName('寄件人电话').AsString := Trim(Tbl.FieldByName('电话').AsString);
    Tbl.Close;
  Finally
    Tbl.Free;
  End;

End;

Procedure TFrmPost.FormShow(Sender: TObject);
Begin
  FreshCombobox(DbCombobox5, '公司名称', '英文名称', '');
  FreshCombobox(DBComboBox2, '用户表', '英文名', '');
  ModiData := False;
  Page.ActivePageIndex := 0;
  OpenPost(PostNo);
End;

Procedure TFrmPost.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmPost.SaveBtnClick(Sender: TObject);
Begin
  If Trim(ComboEdit1.Text) = '' Then Begin
    ShowMessage('请先输入邮寄单号码!');
    Exit;
  End;
  PostNo := Trim(ComboEdit1.Text);
  With PostInfo Do Begin
    First;
    Next;
    While Not Eof Do
      Delete;
    First;
  End;
  With PostInfo Do Begin
    Edit;
    FieldByName('邮寄单号').AsString := PostNo;
  End;
  With PostMx Do Begin
    First;
    While Not Eof Do Begin
      Edit;
      FieldByName('邮寄单号').AsString := PostNo;
      Next;
    End;
    First;
  End;
  If PostInfo.State In [dsInsert, DsEdit] Then PostInfo.Post;
  If PostMx.State In [dsInsert, DsEdit] Then PostMx.Post;
  Try
    PostInfo.Connection.BeginTrans;
    PostInfo.UpdateBatch();
    PostMx.UpdateBatch();
    PostInfo.Connection.CommitTrans;
    ModiData := False;
    DelBtn.Enabled := True And (Not OnLyView {仅仅查询不能修改});
  Except
    PostInfo.Connection.RollbackTrans;
    If SaveAgain(PostInfo) And SaveAgain(PostMx) Then Begin
      ModiData := False;
      DelBtn.Enabled := True And (Not OnLyView {仅仅查询不能修改});
    End
    Else Begin
      ShowMessage('不能保存数据,请检查!');
    End;
  End;
End;

Procedure TFrmPost.RxDBComboEdit2ButtonClick(Sender: TObject);
Var
  GetValue: String;
Begin
  GetValue := MySelClient(False,'客户名称');
  PostInfo.Edit;
  PostInfo.FieldByName('收件人公司').AsString := GetValue;
  RxDBComboEdit2.Modified := True;
  RxDBComboEdit2.OnExit(Nil);
End;

Procedure TFrmPost.RxDBComboEdit2Exit(Sender: TObject);
Var
  KhMc: String;
  List: TStringList;
Begin
  If Not RxDBComboEdit2.Modified Then Exit;
  KhMc := Trim(RxDBComboEdit2.Text);
  If KhMc <> '' Then Begin
    List := TStringList.Create;
    SetValuetoLists(SvData.Adoc, '客户表', '客户名称,城市,国别,样品地址,客户邮编', '客户名称=''' + KhMc + '''', List);
    PostInfo.Edit;
    // PostInfo.FieldByName('收件人名称').AsString := List.Strings[0] ;
    PostInfo.FieldByName('收件人城市').AsString := List.Strings[1];
    PostInfo.FieldByName('收件人国家').AsString := List.Strings[2];
    PostInfo.FieldByName('收件人地址').AsString := List.Strings[3];
    PostInfo.FieldByName('收件人邮编').AsString := List.Strings[4];
    // PostInfo.FieldByName('收件人电话').AsString := List.Strings[5] ;
    List.Free;
  End;
  RxDBComboEdit2.Modified := False;
End;

Procedure TFrmPost.DBComboBox1Enter(Sender: TObject);
Begin
  FreshComboboxFromini(DbCombobox1, '配置', '邮递公司', '');
End;

Procedure TFrmPost.DBComboBox1Exit(Sender: TObject);
Var
  s: String;
  i: integer;
Begin
  s := Trim(DbComboBox1.Text);
  If DbComboBox1.Items.IndexOf(S) = -1 Then
    DbComboBox1.Items.IndexOf(S);
  s := '';
  For i := 0 To DbComboBox1.Items.Count - 1 Do
    s := s + DbComboBox1.Items[i] + ';';
  UpdateListIni(s, DbComboBox1, '配置', '邮递公司', '');
End;

Procedure TFrmPost.DelBtnClick(Sender: TObject);
Var
  Qry: TAdoQuery;
Begin
  If MessageDlg('您确实想删除该号码?', MtWarning, [MbYes, MbCancel], 0) = MrYes Then Begin
    Qry := TAdoQuery.Create(Self);
    Qry.Connection := SvData.AdoC;
    Qry.SQL.Text := 'Delete From 样品表 Where 邮寄单号=''' + PostNo + ''';';
    Qry.SQL.Add('Delete From PostMx Where 邮寄单号=''' + PostNo + '''');
    Try
      Qry.ExecSQL;
      ModiData := False;
      OpenPost('');
      ModiData := False;
      ShowMessage('邮寄单号[' + PostNo + ']已经删除!');
      If ComboEdit1.CanFocus Then ComboEdit1.SetFocus;
    Except
      ShowMessage('不能删除数据!');
    End;
  End;
End;

Procedure TFrmPost.PrintBtnClick(Sender: TObject);
Var
  CaptionList, ReportList: TStrings;
  Captions, Reports, MailAddress: String;

  Procedure SetStrList(St: TStrings; SouStr: String);
  Var
    i: Integer;
    s: String;
  Begin
    St.Clear;
    SouStr := Trim(SouStr);
    If Copy(SouStr, Length(SouStr), 1) <> ';' Then SouStr := SouStr + ';';
    s := '';
    For i := 1 To Length(SouStr) Do Begin
      If SouStr[i] <> ';' Then
        S := S + SouStr[i]
      Else Begin
        If Trim(S) <> '' Then St.Add(Trim(S));
        S := '';
      End;
    End;
  End;
Begin
  If SaveBtn.Enabled Then SaveBtn.Click;
  Captions := Trim(GetIniDef('报表', '新邮寄报表标题', '', '寄样清单;SAMPLE_INVOICE'));
  Reports := Trim(GetIniDef('报表', '新邮寄报表文件', '', '寄样清单.RMF;SAMPLEINVOICE.RMF'));
  CaptionList := TStringList.Create;
  ReportList := TStringList.Create;
  SetStrList(CaptionList, Captions);
  SetStrList(ReportList, Reports);
  MailAddress := GetFldValue('客户表', '电子邮件', '客户名称=''' + Trim(postinfo.FieldByName('收件人公司').AsString) + '''');
  ViewMoreReport(Self, CaptionList, ReportList, MailAddress, '样品表', '邮寄单号', ComboEdit1.Text);
End;

Procedure TFrmPost.PostMxNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('邮寄单号').AsString := PostNo;
  End;
End;

Procedure TFrmPost.PostInfoAfterEdit(DataSet: TDataSet);
Begin
  ModiData := True;
End;

Procedure TFrmPost.RxDBComboEdit1ButtonClick(Sender: TObject);
Var
  List: TStrings;
  Cpbh: String;
  i: Integer;
Begin
  If Not PostMx.Active Then Exit;
  List := ShowSelProduct(Self);
  If Not Assigned(List) Then Exit;
  For i := 0 To List.Count - 1 Do Begin
    If I <> 0 Then PostMx.Append;
    If PostMx.IsEmpty Then PostMx.Append;
    CpBh := Trim(List.Strings[i]);
    GetProductInfo(PostMx, Cpbh);
  End;
  If Assigned(List) Then List.Free;
End;

Procedure TFrmPost.RxDBComboEdit1Exit(Sender: TObject);
Var
  Cpbh: String;
Begin
  If Not RxDBComboEdit1.Modified Then Exit;
  RxDBComboEdit1.Modified := False;
  Cpbh := Trim(RxDBComboEdit1.Text);
  If CpBh <> '' Then
    GetProductInfo(PostMx, Cpbh);
End;

Procedure TFrmPost.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If ModiData Then Begin
    Case MessageDlg('数据已经修改,您想保存数据吗?', MtWarning, [MbYes, MbNo, MbCancel], 0) Of
      MrYes: SaveBtn.Click;
      MrCancel: CanClose := False;
    End;
  End;
End;

Procedure TFrmPost.FormDestroy(Sender: TObject);
Begin
  If PostInfo.Active Then PostInfo.Close;
  If PostMx.Active Then PostMx.Close;
End;

Procedure TFrmPost.DBEdit7Exit(Sender: TObject);
Begin
  If DbEdit7.Modified Then Begin
    DbEdit7.Modified := False;
    If (DbEdit7.DataField = '数量单位') And (PostMx.FindField('批号') <> Nil) Then Begin
      PostMx.Edit;
      PostMx.FieldByName('批号').AsString := PostMx.FieldByName('数量单位').AsString;
    End;
  End;
End;

Procedure TFrmPost.PostMxBeforePost(DataSet: TDataSet);
Begin
  If (DbEdit7.DataField = '数量单位') And (PostMx.FindField('批号') <> Nil) Then Begin
    PostMx.Edit;
    PostMx.FieldByName('批号').AsString := PostMx.FieldByName('数量单位').AsString;
  End;
  PostMx.Edit;
  PostMx.FieldByName('金额').AsFloat := PostMx.FieldByName('数量').AsFloat * PostMx.FieldByName('单价').AsFloat;
End;

Procedure TFrmPost.PostMxAfterOpen(DataSet: TDataSet);
Var
  Cl: TColumnEh;
Begin
  If PostMx.FindField('批号') <> Nil Then Begin
    DbEdit7.DataField := '批号';
    Cl := DbGridEh1.FindColumn('数量单位');
    If Cl <> Nil Then
      Cl.FieldName := '批号';
  End;
End;

Procedure TFrmPost.DBMemo1DblClick(Sender: TObject);
Begin
  ShowDBMemo(Sender As TDbMemo, '编辑', True);
End;

Procedure TFrmPost.DBMemo4DblClick(Sender: TObject);
Begin
  ShowDBMemo(Sender As TDbMemo, '编辑', True);
End;

Procedure TFrmPost.DBMemo2DblClick(Sender: TObject);
Begin
  ShowDBMemo(Sender As TDbMemo, '编辑', True);
End;

End.

