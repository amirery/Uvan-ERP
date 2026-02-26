Unit HXD_CX;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ADODB, StdCtrls, Buttons, Grids, DBGridEh, ComCtrls, ExtCtrls, DateUtils,
  RM_dset, RM_dbset, RM_class, cxControls, cxPC, AutoPnl, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxCheckBox, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxGridCustomPopupMenu, cxGridPopupMenu;

Type
  TfrmHXD_CX = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    LbBox: TcxComboBox;
    Label2: TLabel;
    Rb0: TRadioButton;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    Chk1: TCheckBox;
    Chk2: TCheckBox;
    cxDate1: TcxDateEdit;
    cxDate2: TcxDateEdit;
    Bevel1: TBevel;
    Bevel2: TBevel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    HxdQry: TADOQuery;
    HxdQrys: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1HXDH: TcxGridDBColumn;
    View1MRRQ: TcxGridDBColumn;
    View1LYRQ: TcxGridDBColumn;
    View1SYQK: TcxGridDBColumn;
    View1SFTH: TcxGridDBColumn;
    View1SFHX: TcxGridDBColumn;
    View1SFTS: TcxGridDBColumn;
    View1FPH: TcxGridDBColumn;
    View1HWMC: TcxGridDBColumn;
    View1HDGS: TcxGridDBColumn;
    View1CKKA: TcxGridDBColumn;
    View1CKJE: TcxGridDBColumn;
    View1THRQ: TcxGridDBColumn;
    View1HXRQ: TcxGridDBColumn;
    View1TSJE: TcxGridDBColumn;
    View1TSRQ: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    CustBtn: TSpeedButton;
    UseChk: TCheckBox;
    Bevel3: TBevel;
    GridMenu1: TcxGridPopupMenu;
    RMReport1: TRMReport;
    View1RMBJE: TcxGridDBColumn;
    RMHxdQry: TRMDBDataSet;
    View1TTJC: TcxGridDBColumn;
    View1FPRQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCreate(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure LbBoxPropertiesEditValueChanged(Sender: TObject);
    Procedure Chk1Click(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure Rb0Click(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure UseChkClick(Sender: TObject);
    Procedure CustBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure RMReport1GetValue(const ParName: String;
      var ParValue: Variant);
    procedure PrintBtnClick(Sender: TObject);
    procedure View1DataControllerSortingChanged(Sender: TObject);
  Private
    { Private declarations }
    FAdvCond: String; //其他高级的查询条件
    FRbIdx: Integer; //默认是0
    Function AddDataCond: String; //增加人员的数据查询权限
    Procedure SeeBuyHxd; //查询买入的核销单
    Procedure SeeUseHxd; //查询领用的核销单
    Procedure SeeBackHxd; //查询退回的核销单
    Procedure SeeHxHxd; //查询核销的核销单
    Procedure SeeTaxBackHxd; //查询退税的核销单
  Public
    { Public declarations }
  End;

Var
  frmHXD_CX: TfrmHXD_CX;

Implementation

Uses MyPublic, HXD_REG, PreviewForm, Sv_Data, Values, Get_Cond;

{$R *.DFM}

Procedure TfrmHXD_CX.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := caFree;
End;

Procedure TfrmHXD_CX.FormCreate(Sender: TObject);
Var
  initDate: TDateTime;
Begin
  LbBox.ItemIndex := 0;
  If DayOf(Date) < 15 Then
    InitDate := GoMonth(Date, -1)
  Else
    InitDate := Date;
  CxDate1.Date := MonFirstDay(InitDate);
  cxDate2.Date := MonEndDay(InitDate);
  FRbIdx := 0;
End;

Procedure TfrmHXD_CX.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TfrmHXD_CX.LbBoxPropertiesEditValueChanged(Sender: TObject);
Begin
  Rb1.Enabled := True;
  Rb2.Enabled := True;
  Case LbBox.ItemIndex Of
    0: {//购入清单} Begin
        Rb1.Caption := '领用';
        Rb2.Caption := '未用';
      End;
    1: {//领用清单} Begin
        Rb1.Caption := '退回';
        Rb2.Caption := '未退';
      End;
    2: {//退回清单} Begin
        Rb1.Caption := '核销';
        Rb2.Caption := '未核';
      End;
    3: {//核销清单} Begin
        Rb1.Caption := '退税';
        Rb2.Caption := '未退';
      End;
    4: {//退税清单} Begin
        Rb1.Caption := '退税';
        Rb2.Caption := '未退';
        Rb1.Enabled := False;
        Rb2.Enabled := False;
      End;
  End;
  SeeBtn.Click ;
End;

Procedure TfrmHXD_CX.Chk1Click(Sender: TObject);
Begin
  CxDate1.Enabled := Chk1.Checked;
  SeeBtn.Click ;
End;

Procedure TfrmHXD_CX.Chk2Click(Sender: TObject);
Begin
  CxDate2.Enabled := Chk2.Checked;
  SeeBtn.Click ;
End;

Procedure TfrmHXD_CX.Rb0Click(Sender: TObject);
Begin
  FRbIdx := (Sender As TRadioButton).Tag;
  SeeBtn.Click ;
End;

Procedure TfrmHXD_CX.UseChkClick(Sender: TObject);
Begin
  If UseChk.Checked Then Begin
    If Trim(FAdvCond) = '' Then Begin
      FAdvCond := GetCond('核销单', Self, '', '核销单号;部门名称;业务员名称'); //其他高级的查询条件
      If Trim(FAdvCond) = '' Then
        UseChk.Checked := False;
      SeeBtn.Click ;
    End;
  End
  Else Begin
    FAdvCond := ''; //其他高级的查询条件
    SeeBtn.Click ;
  End;
End;

Procedure TfrmHXD_CX.CustBtnClick(Sender: TObject);
Begin
  FAdvCond := GetCond('核销单', Self, '', '核销单号;部门名称;业务员名称'); //其他高级的查询条件
  UseChk.Checked := Trim(FAdvCond) <> '';
  SeeBtn.Click ;
End;

Function TfrmHXD_CX.AddDataCond: String; //增加人员的数据查询权限
Var
  Rs: String;
Begin
  Rs := '';
  Case InnerManType Of //返回人员的类型
    1: Rs := '((部门名称=''' + PBMMc + ''') Or (业务员名称=''' + PUserName + ''') Or (操作员名称=''' + PUserName + '''))'; //部门经理级人员
    2: Rs := '((业务员名称=''' + PUserName + ''') Or (操作员名称=''' + PUserName + '''))'; //个人级人员
  End;
  If Rs <> '' Then Rs := ' And ' + Rs;
  Result := Rs;
End;

Procedure TfrmHXD_CX.SeeBuyHxd; //查询买入的核销单
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Cond := Cond + AddDataCond; //增加人员的数据查询权限
  Case FRbIdx Of
    0: ;
    1: Cond := Cond + ' And (IsNULL(使用情况,0)=1)';
    2: Cond := Cond + ' And (IsNULL(使用情况,0)=0)';
  End;
  If Chk1.Checked And (YearOf(CxDate1.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),买入日期,112)>=''' + FormatDateTime('yyyymmdd', CxDate1.Date) + ''')';
  End;
  If Chk2.Checked And (YearOf(CxDate2.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),买入日期,112)<=''' + FormatDateTime('yyyymmdd', CxDate2.Date) + ''')';
  End;
  If Trim(FAdvCond) <> '' Then Begin //其他高级的查询条件
    Cond := Cond + ' And ' + FAdvCond; //其他高级的查询条件
  End;
  ReplaceSQLSet(HxdQry, Cond);
  Try
    Screen.Cursor := crSQLWait;
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    Try
      HxdQry.Open;
      PrintBtn.Enabled := True;
    Except
      Copyto(HxdQry.SQL.Text);
      ShowMessage('不能执行查询!' + #13#10 + HxdQry.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
    SeeBtn.Enabled := True;
  End;
End;

Procedure TfrmHXD_CX.SeeUseHxd; //查询领用的核销单
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Cond := Cond + AddDataCond; //增加人员的数据查询权限
  Cond := Cond + ' and (IsNULL(使用情况,0)=1)'; //只查询已经领用的清单
  Case FRbIdx Of
    0: ;
    1: Cond := Cond + ' And (IsNULL(是否退回,0)=1)';
    2: Cond := Cond + ' And (IsNULL(是否退回,0)=0)';
  End;
  If Chk1.Checked And (YearOf(CxDate1.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),领用日期,112)>=''' + FormatDateTime('yyyymmdd', CxDate1.Date) + ''')';
  End;
  If Chk2.Checked And (YearOf(CxDate2.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),领用日期,112)<=''' + FormatDateTime('yyyymmdd', CxDate2.Date) + ''')';
  End;
  If Trim(FAdvCond) <> '' Then Begin //其他高级的查询条件
    Cond := Cond + ' And ' + FAdvCond; //其他高级的查询条件
  End;
  ReplaceSQLSet(HxdQry, Cond);
  Try
    Screen.Cursor := crSQLWait;
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    Try
      HxdQry.Open;
      PrintBtn.Enabled := True;
    Except
      Copyto(HxdQry.SQL.Text);
      ShowMessage('不能执行查询!' + #13#10 + HxdQry.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
    SeeBtn.Enabled := True;
  End;
End;

Procedure TfrmHXD_CX.SeeBackHxd; //查询退回的核销单
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Cond := Cond + AddDataCond; //增加人员的数据查询权限
  Cond := Cond + ' and (IsNULL(是否退回,0)=1)'; //只查询已经领用的清单
  Case FRbIdx Of
    0: ;
    1: Cond := Cond + ' And (IsNULL(是否核销,0)=1)';
    2: Cond := Cond + ' And (IsNULL(是否核销,0)=0)';
  End;
  If Chk1.Checked And (YearOf(CxDate1.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),退回日期,112)>=''' + FormatDateTime('yyyymmdd', CxDate1.Date) + ''')';
  End;
  If Chk2.Checked And (YearOf(CxDate2.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),退回日期,112)<=''' + FormatDateTime('yyyymmdd', CxDate2.Date) + ''')';
  End;
  If Trim(FAdvCond) <> '' Then Begin //其他高级的查询条件
    Cond := Cond + ' And ' + FAdvCond; //其他高级的查询条件
  End;
  ReplaceSQLSet(HxdQry, Cond);
  Try
    Screen.Cursor := crSQLWait;
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    Try
      HxdQry.Open;
      PrintBtn.Enabled := True;
    Except
      Copyto(HxdQry.SQL.Text);
      ShowMessage('不能执行查询!' + #13#10 + HxdQry.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
    SeeBtn.Enabled := True;
  End;
End;

Procedure TfrmHXD_CX.SeeHxHxd; //查询核销的核销单
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Cond := Cond + AddDataCond; //增加人员的数据查询权限
  Cond := Cond + ' and (IsNULL(是否核销,0)=1)'; //只查询已经领用的清单
  Case FRbIdx Of
    0: ;
    1: Cond := Cond + ' And (IsNULL(是否退税,0)=1)';
    2: Cond := Cond + ' And (IsNULL(是否退税,0)=0)';
  End;
  If Chk1.Checked And (YearOf(CxDate1.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),核销日期,112)>=''' + FormatDateTime('yyyymmdd', CxDate1.Date) + ''')';
  End;
  If Chk2.Checked And (YearOf(CxDate2.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),核销日期,112)<=''' + FormatDateTime('yyyymmdd', CxDate2.Date) + ''')';
  End;
  If Trim(FAdvCond) <> '' Then Begin //其他高级的查询条件
    Cond := Cond + ' And ' + FAdvCond; //其他高级的查询条件
  End;
  ReplaceSQLSet(HxdQry, Cond);
  Try
    Screen.Cursor := crSQLWait;
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    Try
      HxdQry.Open;
      PrintBtn.Enabled := True;
    Except
      Copyto(HxdQry.SQL.Text);
      ShowMessage('不能执行查询!' + #13#10 + HxdQry.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
    SeeBtn.Enabled := True;
  End;
End;

Procedure TfrmHXD_CX.SeeTaxBackHxd; //查询退税的核销单
Var
  Cond: String;
Begin
  Cond := '(1=1)';
  Cond := Cond + AddDataCond; //增加人员的数据查询权限
  Cond := Cond + ' and (IsNULL(是否退税,0)=1)'; //只查询已经领用的清单
  If Chk1.Checked And (YearOf(CxDate1.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),退税日期,112)>=''' + FormatDateTime('yyyymmdd', CxDate1.Date) + ''')';
  End;
  If Chk2.Checked And (YearOf(CxDate2.Date) > 1910) Then Begin
    Cond := Cond + ' And (Convert(VarChar(8),退税日期,112)<=''' + FormatDateTime('yyyymmdd', CxDate2.Date) + ''')';
  End;
  If Trim(FAdvCond) <> '' Then Begin //其他高级的查询条件
    Cond := Cond + ' And ' + FAdvCond; //其他高级的查询条件
  End;
  ReplaceSQLSet(HxdQry, Cond);
  Try
    Screen.Cursor := crSQLWait;
    SeeBtn.Enabled := False;
    PrintBtn.Enabled := False;
    Try
      HxdQry.Open;
      PrintBtn.Enabled := True;
    Except
      Copyto(HxdQry.SQL.Text);
      ShowMessage('不能执行查询!' + #13#10 + HxdQry.SQL.Text);
    End;
  Finally
    Screen.Cursor := crDefault;
    SeeBtn.Enabled := True;
  End;
End;

Procedure TfrmHXD_CX.SeeBtnClick(Sender: TObject);
Begin
  Case LbBox.ItemIndex Of
    0: SeeBuyHxd; //查询买入的核销单   //购入清单
    1: SeeUseHxd; //查询领用的核销单   //领用清单
    2: SeeBackHxd; //查询退回的核销单  //退回清单
    3: SeeHxHxd; //查询核销的核销单 //核销清单
    4: SeeTaxBackHxd; //查询退税的核销单  //退税清单
  End;
End;

procedure TfrmHXD_CX.FormShow(Sender: TObject);
begin
  View1.CustRestoreFromIni();
end;

procedure TfrmHXD_CX.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni(); 
end;

procedure TfrmHXD_CX.RMReport1GetValue(const ParName: String;
  var ParValue: Variant);
begin
  If ParName = '业务员电话' Then
    ParValue := YwyTel;
  If ParName = '业务员传真' Then
    ParValue := YwyFax;
  If ParName = '业务员邮件' Then
    ParValue := YwyMail;
  If ParName = '部门编号' Then
    ParValue := PBmbh;
  If ParName = '部门名称' Then
    ParValue := PBmMc;
  If ParName = '操作员编号' Then
    ParValue := PUserId;
  If ParName = '操作员名称' Then
    ParValue := PUserName;
  If ParName = '子标题' Then Begin
    Case FRbIdx Of
      0: ParValue := Rb0.Caption ;
      1: ParValue := Rb1.Caption ;
      2: ParValue := Rb2.Caption ;
      Else
        ParValue :='';
    End;
  End;
  If (ParName = '日期1') Or (ParName = '日期一') Or (ParName = '起始日期') Then
    ParValue := CxDate1.Date ;
  If (ParName = '日期2') Or (ParName = '日期二') Or (ParName = '终止日期') Then
    ParValue := CxDate2.Date ;

end;

procedure TfrmHXD_CX.PrintBtnClick(Sender: TObject);
Var
  Rpt,FRpt:String;
begin
  SetIni('中文名', HxdQry.Name, '核销单查询结果', '');
  Case LbBox.ItemIndex Of
    0: Rpt:='核销单购入情况一览表'; //查询买入的核销单   //购入清单
    1: Rpt:='核销单领用情况一览表'; //查询领用的核销单   //领用清单
    2: Rpt:='核销单退回情况一览表'; //查询退回的核销单  //退回清单
    3: Rpt:='核销单核销情况一览表'; //查询核销的核销单 //核销清单
    4: Rpt:='核销单退税情况一览表'; //查询退税的核销单  //退税清单
    Else Exit;
  End;
  FRpt:=Rpt+'.RMF';
  If Not ReportExist(FRpt) Then Begin
    If MessageDlg('报表文件['+Rpt+']不存在!,您需要设计吗?',MtWarning,[MbYes,Mbcancel],0)<>MrYes Then Exit;
    Copyto(Rpt);
    RmReport1.DesignReport ;
  End;
  Try
    HxdQry.DisableControls ;
    RmReport1.LoadFromFile(FRpt);
    RmReport1.ShowReport ;
  Finally
    HxdQry.EnableControls ;
  End;
end;

procedure TfrmHXD_CX.View1DataControllerSortingChanged(Sender: TObject);
Var
  I:Integer;
  SrtFld:String;
begin
  SrtFld:='';
  For i:=0 To View1.ColumnCount-1 Do Begin
    If View1.Columns[i].SortIndex=0 Then Begin
      srtFld:=View1.Columns[i].DataBinding.FieldName ;
      If View1.Columns[i].SortOrder=soDescending Then
        srtFld:=srtFld+' DESC '
      Else
        srtFld:=srtFld+' ASC ';
      Break;
    End;
  End;
  If (SrtFld<>'') And HxdQry.Active Then Begin
    TCustomADODataSet(HxdQry).Sort := SrtFld ;
  End;

end;

End.

