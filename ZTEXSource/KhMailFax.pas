Unit KhMailFax;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, StdCtrls,
  AutoGrpBox, cxSplitter, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ExtCtrls, AutoPnl, Buttons, ADODB,
  cxDropDownEdit, cxMRUEdit, cxMaskEdit;

Type
  TFrmKhMailFax = Class(TForm)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    AutoPanel1: TAutoPanel;
    NewBtn: TBitBtn;
    DelBtn: TBitBtn;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    Mails: TADOQuery;
    Mailss: TDataSource;
    cxTextEdit1: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    cxTextEdit3: TcxTextEdit;
    View1YZRM: TcxGridDBColumn;
    View1YJDZ: TcxGridDBColumn;
    View1YJLY: TcxGridDBColumn;
    View1ZFJL: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1ZFYWY: TcxGridDBColumn;
    View1SFZD: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1KHBH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1GLYSFCL: TcxGridDBColumn;
    View1GLYCLSJ: TcxGridDBColumn;
    View1BMJLSFZF: TcxGridDBColumn;
    View1BMJLZFSJ: TcxGridDBColumn;
    Procedure MailsAfterEdit(DataSet: TDataSet);
    Procedure MailsAfterClose(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure NewBtnClick(Sender: TObject);
    Procedure MailsNewRecord(DataSet: TDataSet);
  Private
    { Private declarations }
    FModi: Boolean;
    Procedure SetModi(Const Value: Boolean);
  Public
    { Public declarations }
    OnlyView: Boolean;
    Khbh, KhJc, KhMc: String;
    Property Modi: Boolean Read FModi Write SetModi;
    Procedure OpenData(aKhJc: String = ''); //打开客户邮件列表
  End;

Var
  FrmKhMailFax: TFrmKhMailFax;

Procedure ModiKhMail(aKhBh, aKhJc, aKhMc: String; AOnlyView: Boolean = False; MdiChild: Boolean = False);

Implementation

Uses MyPublic, Sv_Data, Values, Set_Color;

{$R *.dfm}

Procedure ModiKhMail(aKhBh, aKhJc, aKhMc: String; AOnlyView: Boolean = False; MdiChild: Boolean = False);
Begin
  FrmKhMailFax := TFrmKhMailFax.Create(Application);
  With FrmKhMailFax Do Begin
    KhBh := aKhBh;
    KhJc := aKhJc;
    KhMc := aKhMc;
    cxTextEdit1.Text := KhBh;
    cxTextEdit2.Text := KhJc;
    cxTextEdit3.Text := KhMc;
    OnlyView := aOnlyView;
    OpenData(aKhJc);
    If MdiChild Then Begin
      ShowMdiForm(FrmKhMailFax, Application.MainForm);
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmKhMailFax.OpenData(aKhJc: String = ''); //打开客户邮件列表
Var
  Cond: String;
Begin
  Cond := '((客户简称=' + ADDYH(KhJc) + ') OR (客户编号=' + ADDYH(KHJC) + '))';
  With Mails Do Begin
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From 邮件地址管理';
    SQL.Add('Where ' + Cond);
  End;
  Try
    Mails.Open;
    KhJc := aKhJc;
  Except
    ShowADOCError; //显示ADOC的错误
  End;
End;

Procedure TFrmKhMailFax.SetModi(Const Value: Boolean);
Begin
  If FModi = Value Then Exit;
  FModi := Value;
  SaveBtn.Enabled := FModi And (OnlyView = False);
  If FModi = False Then Begin
    If Mails.State In [dsInsert, dsEdit] Then Mails.Post;
  End;
End;

Procedure TFrmKhMailFax.MailsAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmKhMailFax.MailsAfterClose(DataSet: TDataSet);
Begin
  Modi := False;
End;

Procedure TFrmKhMailFax.FormShow(Sender: TObject);
Begin
  If Mails.Active = False Then OpenData(KhJc);
  FreshComboBox((View1YJDz.Properties As TcxMRUEditProperties).LookupItems,'邮件地址管理','邮件地址');
End;

Procedure TFrmKhMailFax.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmKhMailFax.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmKhMailFax.SaveBtnClick(Sender: TObject);
Begin
  If Not (Mails.Active) Then Exit;
  With Mails Do Begin
    First;
    While Not Eof Do Begin
      Edit;
      SampleData(Mails, '客户编号', KhBh);
      SampleData(Mails, '客户简称', KhJc);
      SampleData(Mails, '客户名称', KhMc);
      If State In [dsInsert, dsEdit] Then Post;
      Next;
    End;
    First;
  End;
  Try
    SvData.ADOC.BeginTrans;
    Mails.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
  Except
    SvData.ADOC.RollbackTrans ;
    ShowADOCError; //显示ADOC的错误
    Abort;
  End;
End;

Procedure TFrmKhMailFax.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您想保存数据吗?', mtConfirmation, MbYesNoCancel, 0) Of
      MrYes: SaveBtn.Click;
      MrCancel: CanClose := False;
    End;
  End;
End;

Procedure TFrmKhMailFax.NewBtnClick(Sender: TObject);
Begin
  If Not (Mails.Active) Then Exit;
  With Mails Do Begin
    Append;
    SampleData(Mails, '客户编号', KhBh);
    SampleData(Mails, '客户简称', KhJc);
    SampleData(Mails, '客户名称', KhMc);
    If State In [dsInsert, dsEdit] Then Post;
  End;
End;

Procedure TFrmKhMailFax.MailsNewRecord(DataSet: TDataSet);
Begin
  SetNull(DataSet);
  SampleData(Mails, '客户编号', KhBh);
  SampleData(Mails, '客户简称', KhJc);
  SampleData(Mails, '客户名称', KhMc);
End;

End.

