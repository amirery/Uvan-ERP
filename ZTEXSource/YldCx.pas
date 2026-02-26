Unit YldCx;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ExtCtrls, AutoPnl, StdCtrls, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid;

Type
  TFrmYldCx = Class(TForm)
    YldCx: TADOQuery;
    YldCxs: TDataSource;
    AutoPanel1: TAutoPanel;
    Timer1: TTimer;
    ChkBox: TCheckBox;
    SeeBtn: TBitBtn;
    BtnPrint: TSpeedButton;
    BtnExit: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1YLDH: TcxGridDBColumn;
    View1BGDH: TcxGridDBColumn;
    View1SDRQ: TcxGridDBColumn;
    View1JBR: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1BMBH: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYBH: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    Procedure Timer1Timer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure ChkBoxClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure BtnPrintClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  Private
    { Private declarations }
    FCond: String;
    Procedure OpenYldCx; //打开预录单数据
  Public
    { Public declarations }
  End;

Var
  FrmYldCx: TFrmYldCx;

Implementation

Uses MyPublic, Set_Color, Values, Sv_Data, Get_Cond, PrintGrid ;

{$R *.dfm}

Procedure TFrmYldCx.OpenYldCx; //打开预录单数据
Begin
  Try
    Screen.Cursor := CrSQLWait;
    With YldCx Do Begin
      If Active Then Close;
      SQL.Clear;
      SQL.Text := 'Select * From 预录单登记表';
      SQl.Add('Where (ID>0)');
      If StopDate <> '' Then
        SQL.Add('And 收到日期>=''' + StopDate + '''');
      Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
        1: SQL.Add('And 部门编号=''' + PBmmc + ''' Or 经办人=''' + PUserName + '''');
        2: SQL.Add('And (使用人员 Like ''%;' + PUserId + ';%'' Or 业务员编号=''' + PUserId + ''') Or 经办人=''' + PUserName + '''');
      End;
      FCond := Trim(FCond);
      If (FCond <> '') And ChkBox.Checked Then
        SQL.Add('And ' + FCond);
      Try
        Open;
      Except
        CopyTo(SQL.Text);
        ShowMessage('不能查询预录单数据!');
      End;
    End;
  Finally
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmYldCx.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  OpenYldCx; //打开预录单数据
End;

procedure TFrmYldCx.SeeBtnClick(Sender: TObject);
begin
  OpenYldCx; //打开预录单数据
end;

procedure TFrmYldCx.ChkBoxClick(Sender: TObject);
Var
  Cond:String;
begin
  If ChkBox.Checked Then Begin
    Cond:=GetCond('预录单登记表');
    If Cond<>'' Then
      FCond:=Cond;
  End;
  SeeBtn.Click;
end;

procedure TFrmYldCx.BtnExitClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmYldCx.BtnPrintClick(Sender: TObject);
begin
  PrintGridView(View1,Nil,'预录单查询','');
end;

procedure TFrmYldCx.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then Action := CaFree ;
end;

End.

