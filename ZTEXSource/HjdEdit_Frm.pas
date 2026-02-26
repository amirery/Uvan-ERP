Unit HjdEdit_Frm;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ExtCtrls, DB, ADODB, cxStyles, cxGraphics, cxEdit,
  cxVGrid, cxDBVGrid, cxControls, cxInplaceContainer, AutoPnl, cxSplitter,
  cxContainer, cxImage, cxDBEdit, StdCtrls, Buttons, CalcUnit, Menus,
  cxCurrencyEdit, cxDropDownEdit, cxButtonEdit, cxCalendar, cxTextEdit, ShellAPI,
  TypePublic, Base_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, cxMaskEdit,
  cxLabel, Sign_RSFrame, ActnList, StdActns;

Type
  TFrmHjdEdit = Class(TFrmBaseEdt)
    MPanel: TAutoPanel;
    VGrid1: TcxDBVerticalGrid;
    RowCPLB: TcxDBEditorRow;
    RowHX: TcxDBEditorRow;
    RowGB: TcxDBEditorRow;
    RowKHJC: TcxDBEditorRow;
    RowBJRQ: TcxDBEditorRow;
    RowCPGG: TcxDBEditorRow;
    RowPB: TcxDBEditorRow;
    RowSL: TcxDBEditorRow;
    RowRS: TcxDBEditorRow;
    RowYF: TcxDBEditorRow;
    RowTC: TcxDBEditorRow;
    RowFSFHFM: TcxDBEditorRow;
    RowYG: TcxDBEditorRow;
    RowYL: TcxDBEditorRow;
    RowCBDJ: TcxDBEditorRow;
    RowCBYL: TcxDBEditorRow;
    RowZG: TcxDBEditorRow;
    RowDZ: TcxDBEditorRow;
    RowCB: TcxDBEditorRow;
    RowCBan: TcxDBEditorRow;
    RowQT: TcxDBEditorRow;
    VGrid2: TcxDBVerticalGrid;
    RowMC: TcxDBEditorRow;
    RowSHK: TcxDBEditorRow;
    RowGG: TcxDBEditorRow;
    RowKK: TcxDBEditorRow;
    RowYCHD: TcxDBEditorRow;
    RowZX: TcxDBEditorRow;
    RowYH: TcxDBEditorRow;
    RowQTGY: TcxDBEditorRow;
    RowHL: TcxDBEditorRow;
    RowLYL: TcxDBEditorRow;
    RowYJ: TcxDBEditorRow;
    RowBJ: TcxDBEditorRow;
    RowJGTJ: TcxDBEditorRow;
    RowDW: TcxDBEditorRow;
    RowMemo: TcxDBEditorRow;
    cxSplitter1: TcxSplitter;
    CalcUnit1: TCalcUnit;
    PopupMenu1: TPopupMenu;
    ModiCalcExpMnu: TMenuItem;
    RowCPMC: TcxDBEditorRow;
    RowMLYQ: TcxDBEditorRow;
    RowBZYQ: TcxDBEditorRow;
    RowHY: TcxDBEditorRow;
    RowBJR: TcxDBEditorRow;
    RowYXQ: TcxDBEditorRow;
    RowQDL: TcxDBEditorRow;
    RowColor: TcxDBEditorRow;
    N1: TMenuItem;
    SaveAsMnu: TMenuItem;
    LoadMnu: TMenuItem;
    RowCM: TcxDBEditorRow;
    RowSJBJ: TcxDBEditorRow;
    RowSXB: TcxDBEditorRow;
    RowBB: TcxDBEditorRow;
    RowHJDH: TcxDBEditorRow;
    RowYWY: TcxDBEditorRow;
    PnlRIght: TAutoPanel;
    cxDBImage1: TcxDBImage;
    PnlAttach: TAutoPanel;
    pnlTool: TAutoPanel;
    btnaddattach: TSpeedButton;
    btndelattach: TSpeedButton;
    btndownattach: TSpeedButton;
    lstAttach: TListBox;
    N2: TMenuItem;
    reloadMnu: TMenuItem;
    RowMH: TcxDBEditorRow;
    RowKZ: TcxDBEditorRow;
    RowYiaoLi: TcxDBEditorRow;
    RowLama: TcxDBEditorRow;
    RowHuhe: TcxDBEditorRow;
    RowTangJin: TcxDBEditorRow;
    RowYahua: TcxDBEditorRow;
    RowGsb: TcxDBEditorRow;
    RowLalian: TcxDBEditorRow;
    RowFDB: TcxDBEditorRow;
    RowSJD: TcxDBEditorRow;
    RowBangdai: TcxDBEditorRow;
    RowYijia: TcxDBEditorRow;
    Rowbgjtz: TcxDBEditorRow;
    RowJianHua: TcxDBEditorRow;
    RowXiuhua: TcxDBEditorRow;
    RowShougyh: TcxDBEditorRow;
    RowShangBiao: TcxDBEditorRow;
    RowSMYH: TcxDBEditorRow;
    RowMianHua: TcxDBEditorRow;
    RowDiaoPai: TcxDBEditorRow;
    RowZhiHe: TcxDBEditorRow;
    RowYHSL: TcxDBEditorRow;
    RowJGSH: TcxDBEditorRow;
    RowBLCB: TcxDBEditorRow;
    RowMLCA: TcxDBEditorRow;
    CalcBtn: TBitBtn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure cdsMainAfterEdit(DataSet: TDataSet);
    Procedure cdsMainNewRecord(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure ModiCalcExpMnuClick(Sender: TObject);
    Procedure cdsMainAfterInsert(DataSet: TDataSet);
    Procedure CalcBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormKeyDown(Sender: TObject; Var Key: Word; Shift: TShiftState);
    Procedure RowPBEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure RowMCEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure SaveAsMnuClick(Sender: TObject);
    Procedure LoadMnuClick(Sender: TObject);
    Procedure RowKHJCEditPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure RowKHJCEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure RowHJDHEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    Procedure cdsMainAfterOpen(DataSet: TDataSet);
    Procedure btnaddattachClick(Sender: TObject);
    Procedure btndelattachClick(Sender: TObject);
    Procedure btndownattachClick(Sender: TObject);
    Procedure lstAttachDblClick(Sender: TObject);
    Procedure reloadMnuClick(Sender: TObject);
    procedure NewBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
//    FModi: Boolean;
//    FisNew: Boolean;
//    FHasTJ: Boolean;
    Procedure CalcMLCB;  //计算面料成本
    Procedure CalcBJ;   //计算报价,注意:报价应该在计算面料成本之后
//    Procedure setModi(Const Value: Boolean);
    Procedure LoadModuleData(ErrWarn: Boolean = True);
//    Procedure SetisNew(Const Value: Boolean);
//    Procedure SetHasTJ(Const Value: Boolean);
    Procedure HideGridControl; //隐藏禁用的控件
  Public
    { Public declarations }
//    OpenNo: String;
//    OnlyView: Boolean;
//    LinkTbl: TDataSet;
//    Procedure OpenData(vOpenNo: String);
    procedure OpenData(sOpenNo:string); override;   //打开数据
//    Property Modi: Boolean Read FModi Write setModi;
//    Property isNew: Boolean Read FisNew Write SetisNew;
//    Property hasTJ: Boolean Read FhasTJ Write SethasTJ;
  End;

Var
  FrmHjdEdit: TFrmHjdEdit;

Procedure OpenHjdEdit(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string=''); //打开

Implementation

Uses
  Sv_Data, MyPublic, Values, Set_Color, Modi_Expfrm, SelClient, MyDialog,
  uPushTOExamTask, Get_TJ_Users, uAttach, HjdFldSet, Sign_unit;

{$R *.dfm}

Procedure OpenHjdEdit(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string=''); //打开
Var
  NewForm: TFrmHjdEdit;
Begin
  NewForm := TFrmHjdEdit.Create(Application.MainForm);
  NewForm.OpenNo := sOpenNo;
  NewForm.BllState := aBllState;
  NewForm.LinkTbl := ALinkTbl;
  NewForm.ExTaskID:=sExTaskID;
  ShowMdiForm(NewForm, Application.MainForm);
End;

{ TFrmHjdEdit }

Procedure TFrmHjdEdit.cdsMainAfterEdit(DataSet: TDataSet);
Begin
  Inherited;
  Modi := True;
End;

Procedure TFrmHjdEdit.cdsMainAfterInsert(DataSet: TDataSet);
Begin
  Inherited;
  Modi := True;
End;

Procedure TFrmHjdEdit.cdsMainAfterOpen(DataSet: TDataSet);
Begin
  Inherited;
  hasTJ := GetBB(cdsMain, '提交');
  FreshAttachList(lstAttach, '核价单明细', OpenNo);
End;

Procedure TFrmHjdEdit.cdsMainNewRecord(DataSet: TDataSet);
Begin
  Inherited;
  With DataSet Do Begin
    If RecordCount > 0 Then Begin
      Cancel;
      First;
      Edit;
      Exit;
    End;
    SetNull(DataSet);
    Edit;
    FieldByName('SysID').AsString := OpenNo;
    FieldByName('报价日期').AsDateTime := GetSrvDate;  //获取服务器日期
    FieldByName('汇率').AsFloat := GetUSDHL('USD');
    FieldByName('本公司名称').AsString := GetFldValue('公司名称', '英文名称', '默认=1');

    FieldByName('部门编号').AsString := PBmBh;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员编号').AsString := PUserId;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('报价人').AsString := PUserName;
    FieldByName('使用人员').AsString := PUseMans;

    FieldByName('价格填写人').AsString := GetExamMans('核价单明细价格填写人', 1);
    FieldByName('审批人').AsString := GetExamMans('核价单明细', 0);
  End;
End;

Procedure TFrmHjdEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  Inherited;
  If FormStyle = FsMdiChild Then
    Action := CaFree;
End;

Procedure TFrmHjdEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  Inherited;
  If Modi Then Begin
    Case MessageYesNo('数据已经修改,您需要保存吗?') Of
      mrYes:
        SaveBtn.Click;
      mrCancel:
        CanClose := False;
    End;
  End;
End;

procedure TFrmHjdEdit.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='核价单明细';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='SysID';  //主表主键字段名

end;

Procedure TFrmHjdEdit.FormKeyDown(Sender: TObject; Var Key: Word; Shift: TShiftState);
Begin
//  inherited;
  If Key = VK_RETURN Then Begin
    Key := VK_DOWN;
  End;
End;

Procedure TFrmHjdEdit.FormShow(Sender: TObject);
Begin
  Inherited;
  FreshComboBox(TcxComboBoxProperties(RowBB.Properties.EditProperties).Items, 'F_外币汇率表', '简写');
  FreshComboBox(TcxComboBoxProperties(RowDW.Properties.EditProperties).Items, 'F_数量单位', '数量单位');
  FreshComboBox(TcxComboBoxProperties(RowJGTJ.Properties.EditProperties).Items, 'F_价格条款表', '价格条款');
  FreshComboBox(TcxComboBoxProperties(RowYWY.Properties.EditProperties).Items, '用户表', '姓名');
  FreshComboBox(TcxComboBoxProperties(RowBJR.Properties.EditProperties).Items, '用户表', '姓名');

  OpenData(OpenNo);
  HideGridControl; //隐藏禁用的控件

  NewBtn.Visible := IsAdmin Or IsManager Or (Pos('AllowSetHJDitem', PMenu) > 0);
  NewBtn.Enabled := NewBtn.Visible;

  If VGrid1.Enabled = False Then Begin
    VGrid1.Enabled := True;
    VGrid1.OptionsData.Editing := False;
  End;
  If VGrid2.Enabled = False Then Begin
    VGrid2.Enabled := True;
    VGrid2.OptionsData.Editing := False;
  End;
End;

Procedure TFrmHjdEdit.LoadMnuClick(Sender: TObject);
Begin
  Inherited;
  If MessageYesCancel('您确实想加载模板的数据吗?' + #13 + '警告:加载模板将覆盖当前录入的数据!') <> mrYes Then
    Exit;
  LoadModuleData;  //加载模板数据
End;

Procedure TFrmHjdEdit.LoadModuleData(ErrWarn: Boolean = True);   //加载模板数据
Var
  MBH: String;
  Qry: TADOQuery;
Begin
  MBH := Get_Prop('核价单模板单据号', '');
  If MBH = '' Then Begin
    If ErrWarn Then
      MessageConfirmation('系统未设置模板数据,请先设置!');
    Exit;
  End;
  Qry := TADOQuery.Create(nil);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 核价单明细 ';
    Qry.SQL.Add('Where SysID=' + addYH(MBH));
    Qry.Open;
    If Qry.IsEmpty Then Begin
      If ErrWarn Then
        MessageError('核价单模板数据为空! 模板编号[' + MBH + ']');
    End
    Else Begin
      CopyRecord(Qry, cdsMain, 'SysID,报价日期,部门编号,部门名称,业务员编号,业务员名称,打印,使用人员,报价单号');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmHjdEdit.lstAttachDblClick(Sender: TObject);
Var
  sFile: String;
Begin
  Inherited;
  sFile := DownAttachFile(lstAttach, '核价单明细', OpenNo, True);
  LockWindowUpdate(Self.Handle);
  Try
    shellexecute(handle, 'open', pchar(sFile), nil, nil, sw_show);
  Finally
    LockWindowUpdate(0);
  End;
  Self.Refresh;
End;

Procedure TFrmHjdEdit.ModiCalcExpMnuClick(Sender: TObject);
Begin
  Inherited;
  If setModiExp('核价单明细', cdsMain) Then Begin
    CalcBJ;
  End;
End;

procedure TFrmHjdEdit.NewBtnClick(Sender: TObject);
begin
  FrmHjdFldSet := TFrmHjdFldSet.Create(Self);
  FrmHjdFldSet.vGrid1 := Self.VGrid1;
  FrmHjdFldSet.vGrid2 := Self.VGrid2;
  If FrmHjdFldSet.ShowModal = mrOK Then Begin
  End;
  FrmHjdFldSet.Free;
end;


procedure TFrmHjdEdit.OpenData(sOpenNo: string);
begin
  inherited;

end;

//Procedure TFrmHjdEdit.OpenData(vOpenNo: String);
//Var
//  TranSQL, sDay: String;
//  YwyMan: String;
//Begin
//  If Trim(vOpenNo) = '' Then Begin
//    sDay := 'H' + FormatDateTime('yymmdd', Date);
//    vOpenNo := GetNextMaxNo('核价单明细', 'SysID', sDay, 4);
//  End;
//  OpenNo := Trim(vOpenNo);
//  TranSQL := 'SysID=''' + vOpenNo + '''';
//  ReplaceSQLSet(cdsMain, TranSQL);
//  Try
//    cdsMain.Open;
//    isNew := cdsMain.isEmpty;
//    If cdsMain.RecordCount = 0 Then
//      cdsMain.Append;
//    If cdsMain.State In [dsInsert, DsEdit] Then
//      cdsMain.Post;
//    YwyMan := Trim(cdsMain.FieldByName('业务员名称').AsString);
//    If OnlyView Then Begin
//      SetColor(Self, Not OnlyView);
//      CalcBtn.Enabled := Not OnlyView;
//    End
//    Else Begin
//      If DataCanEdit(Self, YwyMan) Or DataCanEdit(Self, cdsMain) Or (GetSS(cdsMain, '填写价格人') = '') Or (Pos(PuserName + ';', GetSS(cdsMain, '价格填写人')) > 0) Then Begin
//        SetColor(Self, True);
//        CalcBtn.Enabled := True;
//      End
//      Else Begin
//        SetColor(Self, False);
//        CalcBtn.Enabled := False;
//        Self.Caption := Self.Caption + '  【只读】';
//        If GetSS(cdsMain, '填写价格人') <> '' Then Begin
//          Self.Caption := Self.Caption + format('  【只读,已被%s填写价格!】', [GetSS(cdsMain, '填写价格人')]);
//        End;
////        ShowMessage(Format('Can1:%s Can2:%s',[IIF(DataCanEdit(Self,YwyMan),'True','False'),IIF(DataCanEdit(cdsMain),'True','False')]));
////        ShowMessage('价格填写人:'+GetSS(cdsMain,'价格填写人')+'|'+PuserName+';'+'|'+inttostr(Pos(PuserName+';',GetSS(cdsMain,'价格填写人'))));
//      End;
//    End;
////    ShowMessage('a01');
//    Modi := False; //初始化为示修改数据状态
//  Except
//    ShowMessage('不能打开数据集!');
//  End;
//
//End;

Procedure TFrmHjdEdit.PopupMenu1Popup(Sender: TObject);
Begin
  Inherited;
  ModiCalcExpMnu.Enabled := IsAdmin Or IsManager Or (Pos('AllowSetHJDitem', PMenu) > 0);
End;

Procedure TFrmHjdEdit.reloadMnuClick(Sender: TObject);
Begin
  Inherited;
  HideGridControl; //隐藏禁用的控件
End;

Procedure TFrmHjdEdit.RowHJDHEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  hjdh: String;
Begin
  Inherited;
  hjdh := VarToStrDef(DisplayValue, '');
  If isNew Then Begin
    If FldValueExist('核价单明细', 'SysID', hjdh) = true Then Begin
      ErrorText := '警告：核价单重复,请重输!';
      Error := True;
      Exit;
    End;
  End;
End;

Procedure TFrmHjdEdit.RowKHJCEditPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  KhJC: String;
Begin
  Inherited;
  KhJC := MySelClient('客户简称', 0, '', True);   //允许意向客户
  SampleData(cdsMain, '客户简称', KhJC);
End;

Procedure TFrmHjdEdit.RowKHJCEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  KhJC: String;
Begin
  Inherited;
  KhJC := VarToStrDef(DisplayValue, '');
  If KhJC = '' Then
    Exit;
//  if FldValueExist('客户表','客户简称',KhJC)=False then begin
//    ErrorText := '错误:输入的客户不存在,请重输!';
//    Error := True;
//    Exit;
//  end;
  SampleData(cdsMain, '客户简称', KhJC);
End;

Procedure TFrmHjdEdit.RowMCEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Row: TcxDBEditorRow;
  vv: Double;
  sFld: String;
Begin
  Inherited;
  If Not (Sender Is TcxCurrencyEdit) Then
    Exit;
  If Assigned(VGrid2.FocusedRow) = False Then
    Exit;
  Row := TcxDBEditorRow(VGrid2.FocusedRow);
  sFld := Row.Properties.DataBinding.FieldName;
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain, sFld, vv);
  CalcBJ;
End;

Procedure TFrmHjdEdit.RowPBEditPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  Row: TcxDBEditorRow;
  vv: Double;
  sFld: String;
Begin
  Inherited;
  If Not (Sender Is TcxCurrencyEdit) Then
    Exit;
  If Assigned(VGrid1.FocusedRow) = False Then
    Exit;
  Row := TcxDBEditorRow(VGrid1.FocusedRow);
  sFld := Row.Properties.DataBinding.FieldName;
  vv := VariantAsNumber(DisplayValue);
  If cdsMain.FindField(sFld) <> nil Then
    SampleData(cdsMain, sFld, vv);
  CalcBJ;
End;

//procedure TFrmHjdEdit.RowPBPropertiesGetDisplayText(
//  Sender: TcxCustomEditorRowProperties; ARecord: Integer; var AText: string);
//var
//  Fld,Fmt:string;
//  ARow:TcxDBEditorRow;
//  VV:Double;
//begin
//  inherited;
//  if cdsMain.Active=False then Exit;
//  if Sender is TcxDBEditorRowProperties then begin
//    Fld := TcxDBEditorRowProperties(Sender).DataBinding.FieldName;
//    if GetFF(cdsMain,Fld,0,False)=0 then begin
//      AText := '';
//    end else begin
//      if TcxDBEditorRowProperties(Sender).EditProperties is TcxCurrencyEditProperties then begin
//        Fmt := TcxCurrencyEditProperties(TcxDBEditorRowProperties(Sender).EditProperties).DisplayFormat;
//        VV := GetFF(cdsMain,Fld,0,False);
//        AText := FormatFloat(Fmt,VV);
//      end;
//    end;
//  end;
//end;

Procedure TFrmHjdEdit.SaveAsMnuClick(Sender: TObject);
Begin
  Inherited;
  If MessageYesCancel('确实想将当前的数据设置为模板数据吗?') <> mrYes Then
    Exit;
  Set_Prop('核价单模板单据号', OpenNo);
  MessageInformation('恭喜,设置成功!');
End;

procedure TFrmHjdEdit.SaveBtnClick(Sender: TObject);
Var
  LastErr, ss: String;
Begin
//  Inherited;
  Try
    If Modi Then CalcBJ;   //计算报价
    If GetSS(cdsMain, '填写价格人') = '' Then Begin
      ss := GetSS(cdsMain, '价格填写人');
      If Pos(PuserName + ';', ss) > 0 Then Begin   //如果当前人员是价格填写人
        SampleData(cdsMain, '填写价格人', PuserName);
        If cdsMain.State In [dsInsert, dsEdit] Then
          cdsMain.Post;
      End;
    End;

    cdsMain.CheckBrowseMode;
    SaveDaily('修改并保存核价单单[' + OpenNo + ']');
    SvData.ADOC.BeginTrans;
    cdsMain.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    isNew := False;
    MessageConfirmation('恭喜,恭喜:核价单保存成功!');
  Except
    LastErr := GetADOCError;
    LastErr := LastErr + #13 + GetException();
    SvData.ADOC.RollbackTrans;
    If Pos('PRIMARY KEY', UpperCase(LastErr)) > 0 Then Begin
      MessageDlg('号码重复,请修改号码!', mtError, [mbOK], 0);
      Abort;
    End;
    If SaveAgain(cdsMain) Then Begin
      Modi := False;
      isNew := False;
    End
    Else Begin
      MessageError('不能保存数据,请重试或联系管理员!' + #13 + LastErr);
      Abort;
    End;
  End;
  If Assigned(LinkTbl) And LinkTbl.Active Then Begin
    LinkTbl.Close;
    LinkTbl.Open;
  End;
end;


Procedure TFrmHjdEdit.CalcBtnClick(Sender: TObject);
Begin
  Inherited;
  CalcBJ;  //计算报价
End;

Procedure TFrmHjdEdit.CalcMLCB;  //计算面料成本
Var
  CalcExp: String;
  sValue: Double;
Begin
  CalcExp := Get_Prop('核价单明细-面料成本公式', HJD_MlcbCalcExp);
  CalcUnit1.MainData := cdsMain;
  CalcUnit1.DetailData := nil;
  CalcUnit1.CalcStr := CalcExp;
  sValue := StrToFloatDef(CalcUnit1.CalcValue, 0);
  SampleData(cdsMain, '面料成本', sValue, 2);
End;

Procedure TFrmHjdEdit.btnaddattachClick(Sender: TObject);
Begin
  Inherited;
  AddAttachFile(lstAttach, '核价单明细', OpenNo);
End;

Procedure TFrmHjdEdit.btndelattachClick(Sender: TObject);
Begin
  Inherited;
  DelAttachFile(lstAttach, '核价单明细', OpenNo);
End;

Procedure TFrmHjdEdit.btndownattachClick(Sender: TObject);
Begin
  Inherited;
  DownAttachFile(lstAttach, '核价单明细', OpenNo, False);
End;

Procedure TFrmHjdEdit.CalcBJ;  //计算报价
Var
  List: TStrings;
  sObj, sKey, CalcExp: String;
  Idx: Integer;
  sValue: Double;
Begin
  List := TStringList.Create;
  Try
    FreshCalcObjtoList('核价单明细', List);  //刷新计算公式列表
    For Idx := 0 To List.Count - 1 Do Begin
      sObj := List.Strings[Idx];
      sKey := Format('核价单明细-%s公式', [sObj]);
      CalcExp := Get_Prop(sKey, '');
      CalcUnit1.MainData := cdsMain;
      CalcUnit1.DetailData := nil;
      CalcUnit1.CalcStr := CalcExp;
      sValue := StrToFloatDef(CalcUnit1.CalcValue, 0);
      SampleData(cdsMain, sObj, sValue, 2);
    End;
  Finally
    List.Free;
  End;

//  CalcMLCB;  //计算面料成本   先计算
//  CalcExp := Get_Prop('核价单明细-报价公式',HJD_BJCalcExp);

End;

Procedure TFrmHjdEdit.HideGridControl; //隐藏禁用的控件
Var
  Qry1, Qry2: TADOQuery;
  Fld, Fmt, DisFlds: String;
  Row: TcxCustomRow;
  Vis: Boolean;
Begin
  Qry1 := CreateAdoQ();
  Qry2 := CreateAdoQ();
  VGrid1.BeginUpdate;
  VGrid2.BeginUpdate;
  Try
    DisFlds := '';
    Qry1.SQL.Text := 'Select * from 核价单字段';
    Qry1.SQL.Add('Where 表格号=1');
    Qry1.SQL.Add('Order By 位置序号 ASC ');
    Qry2.SQL.Text := 'Select * from 核价单字段';
    Qry2.SQL.Add('Where 表格号=2');
    Qry2.SQL.Add('Order By 位置序号 ASC ');
    Qry1.Open;
    Qry1.First;
    While Not Qry1.Eof Do Begin
      Fld := GetSS(Qry1, '字段名称');
      Row := VGrid1.RowByFieldName(Fld);
      If Assigned(Row) Then Begin
        Vis := (GetBB(Qry1, '禁用') = False) And (GetBB(Qry1, '已删除') = False);
        Row.Visible := Vis;
        DisFlds := DisFlds + IIF(Vis, '', Fld + ';');
        Fmt := GetSS(Qry1, '显示格式');
        If (Trim(Fmt) <> '') And (Row Is TcxDBEditorRow) And (TcxDBEditorRow(Row).Properties.EditProperties Is TcxCurrencyEditProperties) Then Begin  //数字框
          TcxCurrencyEditProperties(TcxDBEditorRow(Row).Properties.EditProperties).DisplayFormat := Fmt;
        End;
        If GetBB(Qry1, '已删除') = True Then Begin
          Row.Free;
        End;
      End;
      Qry1.Next;
    End;

    Qry2.Open;
    Qry2.First;
    While Not Qry2.Eof Do Begin
      Fld := GetSS(Qry2, '字段名称');
      Row := VGrid2.RowByFieldName(Fld);
      If Assigned(Row) Then Begin
        Vis := (GetBB(Qry2, '禁用') = False) And (GetBB(Qry2, '已删除') = False);
        Row.Visible := Vis;
        DisFlds := DisFlds + IIF(Vis, '', Fld + ';');
        Fmt := GetSS(Qry2, '显示格式');
        If (Trim(Fmt) <> '') And (Row Is TcxDBEditorRow) And (TcxDBEditorRow(Row).Properties.EditProperties Is TcxCurrencyEditProperties) Then Begin  //数字框
          TcxCurrencyEditProperties(TcxDBEditorRow(Row).Properties.EditProperties).DisplayFormat := Fmt;
        End;
        If GetBB(Qry2, '已删除') = True Then Begin
          Row.Free;
        End;
      End;
      Qry2.Next;
    End;
    Qry1.Close;
    Qry2.Close;
    NewBtn.Hint := '禁用的字段:' + DisFlds;
//    ShowMessage('禁用的字段:'+DisFlds);
  Finally
    VGrid1.EndUpdate;
    VGrid2.EndUpdate;
    Qry1.Free;
    Qry2.Free;
  End;
End;

End.

