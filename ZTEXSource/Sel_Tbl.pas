Unit Sel_Tbl;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ADODB,
  ExtCtrls, AutoPnl, StdCtrls, Buttons, cxContainer, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxMRUEdit, Grids, DBGrids, WaitBar;

Type
  TFrmSelTbl = Class(TForm)
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    GridMenu1: TcxGridPopupMenu;
    Qrys: TDataSource;
    AutoPanel1: TAutoPanel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    FldBox: TcxComboBox;
    TxtBox: TcxMRUEdit;
    ChkBox: TCheckBox;
    Qry: TADOQuery;
    MsgPnl: TAutoPanel;
    OpenTimer: TTimer;
    PgtWaitBar1: TPgtWaitBar;
    Procedure FormDestroy(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure View1KeyPress(Sender: TObject; Var Key: Char);
    Procedure FldBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure TxtBoxPropertiesValidate(Sender: TObject;
      Var DisplayValue: Variant; Var ErrorText: TCaption;
      Var Error: Boolean);
    Procedure ChkBoxClick(Sender: TObject);
    Procedure QryAfterScroll(DataSet: TDataSet);
    Procedure TxtBoxKeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure View1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; Var AHandled: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  Private
    { Private declarations }
    aFldList: String;
    Procedure OpenData; //打开数据
    Procedure FreshGrid; //刷新表格
    procedure ShowPnl;
    procedure HidePnl;
  Public
    { Public declarations }
    aTbl: String; //需要选择的表
    aReFld: String; //需要返回值的字段
    aCond: String; //需要限制的条件
    aRqFld: String; //日期字段
    aReValue: String; //存储函数的返回值
    vFldList: String; //默认的字段格式
    aMltSel: Boolean; //是否允许多选
    aISSQL: Boolean;  //是否FLDList传递过来的是SQL语句
  End;

Function SelTbl(Tbl, ReFld: String; Cond: String = ''; RqFld: String = ''; FldList: String = '*'; MltSel: Boolean = False;ISSQL:Boolean=False): String;
//注:SelTbl(表名;返回的字段值;限制条件;包含日期的字段

Var
  FrmSelTbl: TFrmSelTbl;

Implementation

Uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function SelTbl(Tbl, ReFld: String; Cond: String = ''; RqFld: String = ''; FldList: String = '*'; MltSel: Boolean = False;ISSQL:Boolean=False): String;
//注:SelTbl(表名;返回的字段值;限制条件;包含日期的字段
Begin
  Result := '';
  Tbl := Trim(Tbl);
  ReFld := Trim(ReFld);
  If (Tbl = '') Or (ReFld = '') Then Exit;
  FrmSelTbl := TFrmSelTbl.Create(Application);
  FrmSelTbl.aTbl := Tbl;
  FrmSelTbl.aReFld := ReFld;
  FrmSelTbl.aCond := Cond;
  FrmSelTbl.aRqFld := RqFld;
  FrmSelTbl.vFldList := FldList;
  FrmSelTbl.aMltSel := MltSel;
  FrmSelTbl.aISSQL := ISSQL;
  FrmSelTbl.View1.OptionsSelection.MultiSelect := MltSel;
  If FrmSelTbl.ShowModal = MrOK Then Begin
    Result := Trim(FrmSelTbl.aReValue);
  End;
  FrmSelTbl.Free;
End;

Procedure TFrmSelTbl.FreshGrid; //刷新表格
var
  FromTbl:string;
  Kdx:Integer;
Begin
  If Not Qry.Active Then Exit;
  Try
    View1.CreateDefaultColumn;
    FromTbl:=aTbl;
    If Pos('SELECT ', UpperCase(aTbl))> 0 Then Begin
      FromTbl:=GetSQLKey(aTbl,'FROM');
    End;
    if Trim(FromTbl)<>'' then
      View1.CustRestoreFromIni(FromTbl);
    Kdx:=View1.GetItemIndex(aReFld);
    if Kdx=-1 then begin
      with View1.CreateColumn do begin
        DataBinding.FieldName:=aReFld;
      end;
    end;
  Except
    ShowMessage('不能刷新以[' + FromTbl + ']为关键字的表格格式.');
  End;
End;

Procedure TFrmSelTbl.OpenData; //打开数据
Var
  VRqCond, VStopRq: String; //根据日期筛选数据
  I: Integer;
  Dsp: Variant;
  ErrTxt: TCaption;
  Err: Boolean;
Begin
  If Pos('SELECT ', UpperCase(aTbl)) = 0 Then Begin
    aFldList := Get_Prop(aTbl + '选择时列出的字段', vFldList);
  End
  Else Begin
    aFldList := '*';
  End;
  If aFldList = '*' Then Begin
    If aTbl = '外销合同' Then Begin
      aFldList := '合同号,日期,客户名称,合计金额,外币币别,部门名称,业务员名称';
    End
    Else
      If aTbl = '购销合同' Then Begin
      aFldList := '合同编号,签订时间,客户名称,合计金额,部门名称,业务员名称';
    End
    Else
      If aTbl = '报价单' Then Begin
      aFldList := '报价单号,日期,客户名称,合计金额,外币币别,部门名称,业务员名称';
    End;
  End;
  If (Trim(vFldList) <> '*') And (Trim(VFldList) <> '') Then Begin
    aFldList := vFldList;
  End;
  aCond := Trim(aCond);
  if aCond='' then aCond:='(1=1)';
  if SameText('订单号表',aTbl)=True then begin
    aCond := aCond + Format(' and (所属公司=''%s'' or 所属公司 is NULL) ',[PGSDM]);
  end;

  If SameText('WHERE ',Copy(aCond,1,6)) = False Then begin
    aCond := 'Where ' + aCond;
  End;
  aRqFld := Trim(aRqFld);
  VRqCond := aRqFld;
  If (vRqCond <> '') and (Trim(StopDate)<>'') Then Begin
    VStopRq := Trim(StopDate);
    If Copy(vStopRq, 1, 1) <> '''' Then
      VStopRq := '''' + VStopRq;
    If Copy(vStopRq, Length(VStopRq), 1) <> '''' Then
      VStopRq := VStopRq + '''';
    vRqCond := 'And ' + vRqCond;
    vRqCond := vRqCond + '>=' + VStopRq;
  End else begin
    vRqCond :='';
  end;

  If Qry.Active Then Qry.Close;
  Qry.SQL.Clear;
  Qry.SQL.Text := 'Select ' + aFldList + ' From ' + aTbl;
  If Trim(aCond) <> '' Then
    Qry.SQL.Add(aCond);
  If Trim(vRqCond) <> '' Then
    Qry.SQL.Add(vRqCond);
  if SameText('订单号表',aTbl)=True then begin
    Qry.SQL.Add('Order By 订单号 ASC ');
  end else begin
    if Trim(aRqFld)<>'' then begin
      Qry.SQL.Add('Order By '+aRqFld+' DESC ');
    end else begin
      if Trim(aReFld)<>'' then begin
        Qry.SQL.Add('Order By '+aReFld+' DESC ');
      end;
    end;
  end;
  If Pos('SELECT ', UpperCase(aTbl)) > 0 Then Begin
    Qry.SQL.Clear;
    Qry.SQL.Text := aTbl;
  End;
  if aISSQL then begin  //如果是直接传递SQL语句
    Qry.SQL.Clear;
    Qry.SQL.Text := vFldList;
  end;
  Try
    Qry.Open;
//    Copyto(Qry.SQL.Text);
//    ShowMessage(Qry.SQL.Text);
  Except
    Copyto(Qry.SQL.Text);
    ShowMessage('不能打开指定语句'+#13+'[' + Qry.SQL.Text + ']'+#13+GetADOCError);
  End;
  FreshGrid; //刷新表格
  FldBox.Properties.Items.Clear;
  For i := 0 To Qry.FieldCount - 1 Do Begin
    If Qry.Fields[i].DataType In [ftString,ftWideString,ftFixedWideChar] Then
      FldBox.Properties.Items.Add(Qry.Fields[i].FullName);
  End;
  TxtBox.Text := '';
  FldBox.ItemIndex := 1;
  If FldBox.Properties.Items.IndexOf(aReFld) <> -1 Then Begin
    FldBox.ItemIndex := FldBox.Properties.Items.IndexOf(aReFld);
    TxtBox.Text := Trim(Qry.FieldByName(aReFld).AsString);
  End
  Else
    FldBox.ItemIndex := 0;
  Dsp := FldBox.Text;
  ErrTxt := FldBox.Text;
  FldBox.Properties.OnValidate(FldBox, Dsp, ErrTxt, Err);
End;

Procedure TFrmSelTbl.FormDestroy(Sender: TObject);
Begin
  If Pos('SELECT ', UpperCase(aTbl)) = 0 Then Begin
    View1.CustSaveToIni(aTbl);
  End;
End;

Procedure TFrmSelTbl.OkBtnClick(Sender: TObject);
Var
  Idx, Kdx: Integer;
  Txt: String;
  vv: Variant;
Begin
  If Not Qry.Active Then Exit;
  Kdx := View1.GetItemIndex(aReFld);
  If (Kdx = -1) Then Begin
    ShowMessage('错误:系统定义的返回字段[' + aReFld + ']不存在!');
    Exit;
  End;
  If TxtBox.Tag <> 0 Then Begin
    TxtBox.Tag := 0;
    Txt := Trim(TxtBox.Text);
    If Txt <> '' Then Begin
      If Qry.Locate(aReFld, Txt, []) = False Then Begin
        ShowMessage('不能定位记录[' + Txt + ']');
        Exit;
      End;
    End;
    aReValue := Txt;
    ModalResult := mrOk;
    Exit;
  End;
  With View1.DataController.Controller Do Begin
    If SelectedRecordCount = 0 Then Begin
      ShowMessage('请先选择一条记录!');
      Exit;
    End;
    aReValue := '';
    For Idx := 0 To SelectedRecordCount - 1 Do Begin
      vv := View1.DataController.Controller.SelectedRecords[Idx].Values[Kdx];
      If Not (VarType(vv) In [varNULL, varEmpty]) Then Begin
        Txt := Trim(VarAsType(vv, varString));
        If Txt <> '' Then Begin
          If aReValue <> '' Then aReValue := aReValue + ',';
          aReValue := aReValue + Txt;
        End;
      End;
    End;
  End;
  ModalResult := MrOK;
End;

Procedure TFrmSelTbl.View1DblClick(Sender: TObject);
Begin
  If Qry.RecordCount = 0 Then Exit;
  OkBtn.Click;
End;

procedure TFrmSelTbl.View1KeyDown(Sender: TObject; var Key: Word;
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

Procedure TFrmSelTbl.View1KeyPress(Sender: TObject; Var Key: Char);
Begin
  If Key = #13 Then Begin
    If Qry.RecordCount = 0 Then Exit;
    OkBtn.Click;
  End;
End;

Procedure TFrmSelTbl.FldBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld: String;
  Mark: TBookMark;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  Fld := VarAsType(DisplayValue, VarString);
  If FldBox.Properties.Items.IndexOf(Fld) = -1 Then Exit;
  If Qry.FindField(Fld) = Nil Then Exit;
  TxtBox.Properties.LookupItems.Clear;
  Mark := Qry.GetBookmark;
  ShowPnl;
  Qry.DisableControls;
  Qry.First;
  While Not Qry.Eof Do Begin
    Application.ProcessMessages;
    TxtBox.Properties.LookupItems.Add(Trim(Qry.FieldByName(Fld).AsString));
    Qry.Next;
  End;
  Qry.GotoBookmark(Mark);
  Qry.EnableControls;
  TxtBox.Text := Trim(Qry.FieldByName(Fld).AsString);
  HidePnl;
End;

Procedure TFrmSelTbl.TxtBoxPropertiesValidate(Sender: TObject;
  Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Fld, Txt: String;
Begin
  If VarType(DisplayValue) = VarNull Then Exit;
  If FldBox.ItemIndex = -1 Then Exit;
  Fld := FldBox.Text;
  Txt := Trim(VarAsType(DisplayValue, VarString));
  If Txt = '' Then Exit;
  Qry.Filter := Fld + ' Like ''%' + Txt + '%''';
  Qry.Filtered := True;
  ChkBox.Checked := True;
End;

Procedure TFrmSelTbl.ChkBoxClick(Sender: TObject);
Begin
  If Not Qry.Active Then Exit;
  If ChkBox.Checked Then Begin
    If Trim(Qry.Filter) = '' Then Begin
      ChkBox.Checked := False;
    End
    Else Begin
      Qry.Filtered := True;
    End;
  End
  Else
    Qry.Filtered := False;
End;

Procedure TFrmSelTbl.QryAfterScroll(DataSet: TDataSet);
Begin
  If Qry.Active And (Qry.FindField(aReFld) <> Nil) Then
    TxtBox.Text := Trim(Qry.FieldByName(aReFld).AsString);
End;

Procedure TFrmSelTbl.TxtBoxKeyDown(Sender: TObject; Var Key: Word;
  Shift: TShiftState);
Begin
  If Key = 27 Then
    TxtBox.Tag := 0
  Else
    TxtBox.Tag := 1;
End;

Procedure TFrmSelTbl.View1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; Var AHandled: Boolean);
Begin
  TxtBox.Tag := 0;
End;

procedure TFrmSelTbl.ShowPnl;
begin
  MsgPnl.Left:=(Width-MsgPnl.Width) div 2;
  MsgPnl.Top:= (Height-MsgPnl.Height) div 2 ;
  MsgPnl.Visible:=True;
  MsgPnl.BringToFront;
end;

procedure TFrmSelTbl.HidePnl;
begin
  MsgPnl.SendToBack ;
  MsgPnl.Visible:=False;
end;

procedure TFrmSelTbl.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False ;
  try
    ShowPnl;
    OpenData; //打开数据
  finally
    HidePnl;
  end;
end;

End.

