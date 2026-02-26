Unit SeeDaily;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ExtCtrls, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridCustomTableView, cxGridTableView, Dateutils,
  cxGridDBTableView, ADODB, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxDropDownEdit, cxMRUEdit, cxContainer,
  cxTextEdit, cxMaskEdit, cxCalendar, Buttons, StdCtrls, AutoPnl;

Type
  TFrmSeeDaily = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Date1: TcxDateEdit;
    Label2: TLabel;
    Date2: TcxDateEdit;
    Label3: TLabel;
    CxMan: TcxMRUEdit;
    Bevel1: TBevel;
    SeeBtn: TSpeedButton;
    QryDaily: TADOQuery;
    QryDailys: TDataSource;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1CZ: TcxGridDBColumn;
    View1B: TcxGridDBColumn;
    View1HM: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1CZY: TcxGridDBColumn;
    View1JSJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    DelBtn: TSpeedButton;
    SpeedButton2: TSpeedButton;
    OpenTimer1: TTimer;
    Procedure SpeedButton2Click(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure OpenTimer1Timer(Sender: TObject);
    Procedure DelBtnClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    procedure QryDailyAfterOpen(DataSet: TDataSet);
    procedure QryDailyAfterClose(DataSet: TDataSet);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Var
  FrmSeeDaily: TFrmSeeDaily;

Implementation

Uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Procedure TFrmSeeDaily.SpeedButton2Click(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmSeeDaily.SeeBtnClick(Sender: TObject);
Var
  Cond: String;
Begin
  Cond := 'Where (1=1)';
  If YearOf(Date1.Date) > 1910 Then Begin
    Cond := Cond + ' And (Convert(VarChar(10),日期,112)>=''' + FormatDateTime('yyyy"-"mm"-"dd', Date1.Date) + ''')';
  End;
  If YearOf(Date2.Date) > 1910 Then Begin
    Cond := Cond + ' And (Convert(VarChar(10),日期,112)<=''' + FormatDateTime('yyyy"-"mm"-"dd', Date2.Date) + ''')';
  End;
  If Trim(cxMan.Text) <> '' Then Begin
    Cond := Cond + ' And (操作员 Like ''%' + Trim(cxMan.Text) + '%'')';
  End;
  Case InnerManType Of
    1: Begin
        Cond := Cond + ' and (操作员 in (Select 姓名 From 用户表 Where 部门名称=''' + PBMMC + '''))';
      End;
    2: Begin
        Cond := Cond + ' and (操作员=''' + PuserName + ''')';
      End;
  End;
  ReplaceSQLSet(QryDaily, Cond);
  Try
    QryDaily.Open;
  Except;
    CopyTo(QryDaily.SQL.Text);
  End;
End;

Procedure TFrmSeeDaily.FormShow(Sender: TObject);
Begin
  Date1.Date := Date - 7;
  date2.Date := Date;
  FreshComboBox(cxMan.Properties.LookupItems, '操作日志', '操作员');
  View1.CustRestoreFromIni();
  DelBtn.Enabled := IsAdmin Or (InnerManType = 0);
End;

Procedure TFrmSeeDaily.OpenTimer1Timer(Sender: TObject);
Begin
  OpenTimer1.Enabled := False;
  If QryDaily.Active = False Then Begin
    SeeBtn.Click;
  End;
  OpenTimer1.Interval := 60000;
  OpenTimer1.Enabled := Get_Prop('查询操作日志时每分种自动刷新', '是') = '是';
End;

Procedure TFrmSeeDaily.DelBtnClick(Sender: TObject);
Var
  cnt: Integer;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Begin
    ShowMessage('要删除数据,请先选择行!(注:可以选择多行)');
    Exit;
  End;
  cnt := View1.DataController.Controller.SelectedRecordCount;
  If MessageDlg('您确实想删除这' + Inttostr(Cnt) + '行日志吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  Try
    View1.DataController.DeleteSelection;
    QryDaily.Connection.BeginTrans;
    QryDaily.UpdateBatch();
    QryDaily.Connection.CommitTrans;
    SaveDaily('删除' + Inttostr(Cnt) + '行日志.');
    QryDaily.Close;
    QryDaily.Open;
  Except
    QryDaily.Connection.RollbackTrans;
    If SaveAgain(QryDaily) Then Begin
      SaveDaily('删除' + Inttostr(Cnt) + '行日志.');
      QryDaily.Close;
      QryDaily.Open;
    End
    Else Begin
      ShowMessage('不能删除日志记录,请重试!');
      QryDaily.Close;
      QryDaily.Open;
    End;
  End;
End;

Procedure TFrmSeeDaily.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

procedure TFrmSeeDaily.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    CopyTo(QryDaily.SQL.Text);
    ShowMessage(QryDaily.SQL.Text);
  end;
end;

Procedure TFrmSeeDaily.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If Formstyle = FsMdiChild Then Action := CaFree;
End;

procedure TFrmSeeDaily.QryDailyAfterOpen(DataSet: TDataSet);
begin
  DelBtn.Enabled := DataSet.RecordCount>0;
end;

procedure TFrmSeeDaily.QryDailyAfterClose(DataSet: TDataSet);
begin
  DelBtn.Enabled := False;
end;

End.

