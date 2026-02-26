unit HjdEdit_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, DB, ADODB, cxStyles, cxGraphics, cxEdit, cxVGrid,
  cxDBVGrid, cxControls, cxInplaceContainer, AutoPnl, cxSplitter, cxContainer,
  cxImage, cxDBEdit, StdCtrls, Buttons, CalcUnit, Menus, cxCurrencyEdit,
  cxDropDownEdit, cxButtonEdit, cxCalendar, cxTextEdit, ShellAPI;

type
  TFrmHjdEdit = class(TFrmBase)
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    MPanel: TAutoPanel;
    AutoPanel1: TAutoPanel;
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
    RowMLCB: TcxDBEditorRow;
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
    SaveBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    CalcUnit1: TCalcUnit;
    PopupMenu1: TPopupMenu;
    ModiCalcExpMnu: TMenuItem;
    CalcBtn: TBitBtn;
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
    SaveAsBtn: TBitBtn;
    RowBB: TcxDBEditorRow;
    RowHJDH: TcxDBEditorRow;
    RowYWY: TcxDBEditorRow;
    SubmitBtn: TBitBtn;
    PnlRIght: TAutoPanel;
    cxDBImage1: TcxDBImage;
    PnlAttach: TAutoPanel;
    pnlTool: TAutoPanel;
    btnaddattach: TSpeedButton;
    btndelattach: TSpeedButton;
    btndownattach: TSpeedButton;
    lstAttach: TListBox;
    BtnSet: TSpeedButton;
    N2: TMenuItem;
    reloadMnu: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure ModiCalcExpMnuClick(Sender: TObject);
    procedure cdsMainAfterInsert(DataSet: TDataSet);
    procedure CalcBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure RowPBEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure RowMCEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveAsMnuClick(Sender: TObject);
    procedure LoadMnuClick(Sender: TObject);
    procedure RowKHJCEditPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure RowKHJCEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure RowHJDHEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure SubmitBtnClick(Sender: TObject);
    procedure btnaddattachClick(Sender: TObject);
    procedure btndelattachClick(Sender: TObject);
    procedure btndownattachClick(Sender: TObject);
    procedure lstAttachDblClick(Sender: TObject);
    procedure BtnSetClick(Sender: TObject);
    procedure reloadMnuClick(Sender: TObject);
  private
    { Private declarations }
    FModi:Boolean;
    FisNew:Boolean;
    FHasTJ:Boolean;
    procedure CalcMLCB;  //计算面料成本
    procedure CalcBJ;   //计算报价,注意:报价应该在计算面料成本之后
    procedure setModi(const Value:Boolean);
    procedure LoadModuleData(ErrWarn:Boolean=True);
    procedure SetisNew(const Value: Boolean);
    procedure SetHasTJ(const Value: Boolean);
    procedure ReLoadGridControl; //重新加载表格控件
    procedure ReMoveGridControl; //删除tag<90的控件
  public
    { Public declarations }
    OpenNo:string;
    OnlyView:Boolean;
    LinkTbl:TDataSet;
    procedure OpenData(vOpenNo:string);
    property Modi:Boolean read FModi write setModi;
    property isNew:Boolean read FisNew write SetisNew;
    property hasTJ:Boolean read FhasTJ write SethasTJ;
  end;

var
  FrmHjdEdit: TFrmHjdEdit;

Procedure OpenHjdEdit(aOpenNO: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MDiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开外销合同

implementation

uses
  Sv_Data, MyPublic, Values, Set_Color, Modi_Expfrm, SelClient, MyDialog, uPushTOExamTask, Get_TJ_Users, uAttach, HjdFldSet;

{$R *.dfm}

Procedure OpenHjdEdit(aOpenNO: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MDiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开外销合同
Var
  NewForm: TFrmHjdEdit;
Begin
  NewForm := TFrmHjdEdit.Create(Application.MainForm);
  With NewForm Do Begin
    OnlyView := aOnlyView;
    LinkTbl:=aLinkTbl;
    OpenNo := aOpenNo;
    Modi := False;
    If MDiChild Then Begin
      FormStyle := FsMdiChild;
      ShowWindow(Handle, SW_SHOWNA);
      If (Not Visible) Then Visible := True;
      Top := 0;
      Left := 0;
      Height := Application.MainForm.ClientHeight - 50;
      Width := Application.MainForm.ClientWidth - 6;
      BringToFront;
      Setfocus;
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

{ TFrmHjdEdit }

procedure TFrmHjdEdit.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmHjdEdit.cdsMainAfterInsert(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmHjdEdit.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  hasTJ := GetBB(cdsMain,'提交');
  SubmitBtn.Enabled := DataHasSigned(cdsMain);    //数据是否已被审批
  FreshAttachList(lstAttach,'核价单明细',OpenNo);
end;

procedure TFrmHjdEdit.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
   With DataSet Do Begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
      Exit;
    end;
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
    FieldByName('使用人员').AsString := PUseMans ;
    FieldByName('报价人').AsString := PUserName ;
//    LoadModuleData(False);   //加载模板数据
  End;
end;

procedure TFrmHjdEdit.ExitBtnClick(Sender: TObject);
begin
//  inherited;
  Close;
end;

procedure TFrmHjdEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  If FormStyle = FsMdiChild Then Action := CaFree;
end;

procedure TFrmHjdEdit.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if Modi then begin
    Case MessageYesNo('数据已经修改,您需要保存吗?') of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    End;
  end;
end;

procedure TFrmHjdEdit.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  inherited;
  if Key=VK_RETURN then begin
    Key := VK_DOWN;
  end;
end;

procedure TFrmHjdEdit.FormShow(Sender: TObject);
begin
  inherited;
  BtnSet.Visible := IsManager;
  FreshComboBox(TcxComboBoxProperties(RowBB.Properties.EditProperties).Items,'F_外币汇率表','简写');
  FreshComboBox(TcxComboBoxProperties(RowDW.Properties.EditProperties).Items,'F_数量单位','数量单位');
  FreshComboBox(TcxComboBoxProperties(RowJGTJ.Properties.EditProperties).Items,'F_价格条款表','价格条款');
  FreshComboBox(TcxComboBoxProperties(RowYWY.Properties.EditProperties).Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(RowBJR.Properties.EditProperties).Items,'用户表','姓名');

  OpenData(OpenNo);
end;

procedure TFrmHjdEdit.LoadMnuClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('您确实想加载模板的数据吗?'+#13+'警告:加载模板将覆盖当前录入的数据!')<>mrYes then Exit;
  LoadModuleData;  //加载模板数据
end;

procedure TFrmHjdEdit.LoadModuleData(ErrWarn:Boolean=True);   //加载模板数据
var
  MBH:string;
  Qry:TADOQuery;
begin
  MBH := Get_Prop('核价单模板单据号','');
  if MBH='' then begin
    if ErrWarn then  MessageConfirmation('系统未设置模板数据,请先设置!');
    Exit;
  end;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 核价单明细 ';
    Qry.SQL.Add('Where SysID='+addYH(MBH));
    Qry.Open;
    if Qry.IsEmpty then begin
      if ErrWarn then MessageError('核价单模板数据为空! 模板编号['+MBH+']');
    end else begin
      CopyRecord(Qry,cdsMain,'SysID,报价日期,部门编号,部门名称,业务员编号,业务员名称,打印,使用人员,报价单号');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmHjdEdit.lstAttachDblClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  sFile := DownAttachFile(lstAttach,'核价单明细',OpenNo,True);
  LockWindowUpdate(Self.Handle);
  try
    shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
  finally
    LockWindowUpdate(0);
  end;
  Self.Refresh;
end;

procedure TFrmHjdEdit.ModiCalcExpMnuClick(Sender: TObject);
begin
  inherited;
  if setModiExp(cdsMain) then begin
    CalcBJ;
  end;
end;

procedure TFrmHjdEdit.OpenData(vOpenNo: string);
Var
  TranSQL,FromSQL,sDay: String;
  YwyMan:String;
Begin
  if Trim(vOpenNo)='' then begin
    sDay := 'H'+FormatDateTime('yymmdd',Date);
    vOpenNo := GetNextMaxNo('核价单明细','SysID',sDay,4);
  end;
  OpenNo := Trim(vOpenNo);
  TranSQL := 'SysID=''' + vOpenNO + '''';
  ReplaceSQLSet(cdsMain, TranSQL);
  Try
    cdsMain.Open;
    isNew:=cdsMain.isEmpty;
    If cdsMain.RecordCount = 0 Then
      cdsMain.Append;
    If cdsMain.State In [dsInsert, DsEdit] Then cdsMain.Post;
    YwyMan:=Trim(cdsMain.FieldByName('业务员名称').AsString);
    If OnlyView Then begin
      SetColor(Self, Not OnlyView);
      CalcBtn.Enabled := Not OnlyView;
    end else begin
      if DataCanEdit(Self,YwyMan) and DataCanEdit(cdsMain) then begin
        SetColor(Self,True);
        CalcBtn.Enabled := True;
      end else begin
        SetColor(Self, False);
        CalcBtn.Enabled := False;
        Self.Caption := Self.Caption +'  【只读】';
      end;
    end;
    Modi := False; //初始化为示修改数据状态
  Except
    ShowMessage('不能打开数据集!');
  End;

end;

procedure TFrmHjdEdit.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  ModiCalcExpMnu.Enabled := IsAdmin or IsManager;
end;

procedure TFrmHjdEdit.reloadMnuClick(Sender: TObject);
begin
  inherited;
  ReLoadGridControl; //重新加载表格控件
end;

procedure TFrmHjdEdit.RowHJDHEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  hjdh:string;
begin
  inherited;
  hjdh := VarToStrDef(DisplayValue,'');
  if isNew then begin
    if FldValueExist('核价单明细','SysID',hjdh)=true then begin
        ErrorText := '警告：核价单重复,请重输!';
        Error := True;
        Exit;
    end;
  end;
end;

procedure TFrmHjdEdit.RowKHJCEditPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhJC:string;
begin
  inherited;
  KhJC := MySelClient('客户简称',0,'',True);   //允许意向客户
  SampleData(cdsMain,'客户简称',KhJC);
end;

procedure TFrmHjdEdit.RowKHJCEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhJC:string;
begin
  inherited;
  KhJC := VarToStrDef(DisplayValue,'');
  if KhJC='' then Exit;
//  if FldValueExist('客户表','客户简称',KhJC)=False then begin
//    ErrorText := '错误:输入的客户不存在,请重输!';
//    Error := True;
//    Exit;
//  end;
  SampleData(cdsMain,'客户简称',KhJC);
end;

procedure TFrmHjdEdit.RowMCEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Row:TcxDBEditorRow;
  vv:Double;
  sFld:String;
begin
  inherited;
  if not (Sender is TcxCurrencyEdit) then Exit;
  if Assigned(VGrid2.FocusedRow)=False then Exit;
  Row := TcxDBEditorRow(VGrid2.FocusedRow);
  sFld := Row.Properties.DataBinding.FieldName ;
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain,sFld,vv);
  CalcBJ;
end;

procedure TFrmHjdEdit.RowPBEditPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Row:TcxDBEditorRow;
  vv:Double;
  sFld:String;
begin
  inherited;
  if not (Sender is TcxCurrencyEdit) then Exit;
  if Assigned(VGrid1.FocusedRow)=False then Exit;
  Row := TcxDBEditorRow(VGrid1.FocusedRow);
  sFld := Row.Properties.DataBinding.FieldName ;
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsMain,sFld,vv);
  CalcBJ;
end;

procedure TFrmHjdEdit.SaveAsBtnClick(Sender: TObject);
Var
  NewNo, DefaLeft,Yea,sDay: String;
begin
  sDay := 'H'+FormatDateTime('yymmdd',Date);
  NewNo := GetNextMaxNo('核价单明细','SysID',sDay,2);
  If InputQuery('另存为:', '请输入另存为的号码:', NewNo) Then Begin
    If FldValueExist('核价单明细', 'SysID', NewNo) Then Begin
      ShowMessage(Format('号码[%s]已经存在!', [NewNo]));
      Exit;
    End;
    Try
      SaveDaily('将核价单明细[' + OpenNo + ']另存为[' + NewNo + ']');
      SaveAsData(cdsMain, '核价单明细', 'SysID', NewNo);
      OpenData(NewNO);
      Modi := False;
    Except
      Raise;
    End;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      LinkTbl.Close;
      LinkTbl.Open;
    end;
  End;
end;

procedure TFrmHjdEdit.SaveAsMnuClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确实想将当前的数据设置为模板数据吗?')<>mrYes then Exit;
  Set_Prop('核价单模板单据号',OpenNo);
  MessageInformation('恭喜,设置成功!');
end;

procedure TFrmHjdEdit.SaveBtnClick(Sender: TObject);
var
  LastErr:string;
begin
  inherited;
  Try
    if Modi then CalcBJ;   //计算报价
    cdsMain.CheckBrowseMode;
    SaveDaily('修改并保存核价单单[' + OpenNo + ']');
    SvData.ADOC.BeginTrans;
    cdsMain.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    isNew := False;
    ShowMessage('保存成功!');
//    if GetBB(cdsMain,'提交')=False then  begin
//      if MessageYesCancel('需求提交审核吗？')=mrYes then begin
//        PushTOExamTask('核价单明细','SysID',OpenNo,cdsMain,'一级');  //提交单据至审批
//        Modi := False;
//      end;
//    end;
  Except
    LastErr:=GetADOCError;
    LastErr := LastErr +#13 + GetException();
    SvData.ADOC.RollbackTrans;
    if Pos('PRIMARY KEY',UpperCase(LastErr))>0 then begin
      MessageDlg('号码重复,请修改号码!',mtError,[mbOK],0);
      Abort;
    end;
    If SaveAgain(cdsMain) Then Begin
      Modi := False;
      isNew := False;
    End
    Else Begin
      ShowMessage('不能保存数据,请重试或联系管理员!'+#13+LastErr);
      Abort;
    End;
  End;
  if Assigned(LinkTbl) and LinkTbl.Active then begin
    LinkTbl.Close;
    LinkTbl.Open;
  end;
end;

procedure TFrmHjdEdit.SetHasTJ(const Value: Boolean);
begin
  if Value=True then begin
    SubmitBtn.Caption := '撤消提交';
  end else begin
    SubmitBtn.Caption := '提交';
  end;
  if FHasTJ=Value then Exit;
  FHasTJ := Value;
end;

procedure TFrmHjdEdit.SetisNew(const Value: Boolean);
begin
  SaveAsBtn.Enabled := not Value;
  if FisNew=Value then Exit;
  FisNew := Value;
end;

procedure TFrmHjdEdit.setModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmHjdEdit.SubmitBtnClick(Sender: TObject);
var
  TJ:Boolean;
  Mess,MessMemo,ToUsers,sMan,DDH, MainTbl, KeyFld, ExamTblKeyName:string;
  Qry:TADOQuery;
  sLst:TStrings;
  Idx:Integer;
begin
  inherited;
  MainTbl := '核价单明细';
  KeyFld := 'SysID';
  if cdsMain.FindField('提交')=nil then begin
    MessageError('数据主表未发现“提交”字段');
    Exit;
  end;
  if Modi then begin  //如果是当前单据正在修改状态
    try
      SaveBtn.Click;
    except
      ShowADOCError('保存失败!');
    end;
  end;
  DDH := GetSS(cdsMain,'核价单号','',False);
  TJ := cdsMain.FieldByName('提交').AsBoolean;
  TJ := not TJ ;
  if isNew then begin
    Mess := Format('%s,核价单%s已提交.%s',[DDH,'核价单明细',PuserName]);
    MessMemo := '新单';
  end else begin
    Mess := Format('%核价单%s的内容%s有更改,备注为改的内容.',[DDH,'核价单明细',PuserName]);
    MessMemo := '';
  end;

  if TJ=True then begin
    ToUsers := GetTJUser(Mess,MessMemo); //获取需要提交的用户列表
    if ToUsers='' then Exit;
  end;

  sLst := TStringList.Create;
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Update '+ '核价单明细');
    Qry.SQL.Add('   Set 提交=' + IIF(TJ,'1','0') );
    Qry.SQL.Add('Where '+ KeyFld+'='+addYH(OpenNo) );
    if TJ=True then begin
      SetStrToList(ToUsers,sLst,';');
      for Idx := 0 to sLst.Count - 1 do begin
        sMan := sLst.Strings[Idx];
        Qry.SQL.Add(';');
        Qry.SQL.Add('Insert into S_消息中心 ');
        Qry.SQL.Add('  (收信人,消息内容,消息备注,消息类型,发信人,发送时间,单据名称,单据号码) ');
        Qry.SQL.Add('  Values ('+addYH(sMan)+','+addYH(Mess)+','+addYH(MessMemo)+','+addYH('通知')+','+
                          addYH(PuserName)+',GETDATE(),'+addYH(MainTbl)+','+ AddYH(OpenNo)+')' );
      end;
    end;
    if TJ=True then begin
      if ExamTblKeyName='' then ExamTblKeyName := MainTbl;
//      ShowMessage('7788提交单据至审批');
      PushTOExamTask(ExamTblKeyName,KeyFld,OpenNo,cdsMain,'一级');  //提交单据至审批
//      MessageInformation('单据已提交至审批!!!!!');
    end else begin
//      MessageInformation('不需要提交至审批');
    end;
    try
      Qry.ExecSQL;
      SampleData(cdsMain,'提交',Tj);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      Modi := False;
      HasTJ := TJ;
      MessageInformation(IIF(TJ,'提交','撤消提交')+'成功!');
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
      MessageError(IIF(TJ,'提交','撤消提交')+'失败！!');
    end;
  finally
    sLst.Free;
    Qry.Free;
  end;
end;

procedure TFrmHjdEdit.CalcBtnClick(Sender: TObject);
begin
  inherited;
  CalcBJ;  //计算报价
end;

procedure TFrmHjdEdit.CalcMLCB;  //计算面料成本
var
  CalcExp,sValue:String;
begin
  CalcExp := Get_Prop('核价单-面料成本公式',HJD_MlcbCalcExp);
  CalcUnit1.MainData := cdsMain;
  CalcUnit1.DetailData := nil;
  CalcUnit1.CalcStr := CalcExp;
  sValue := CalcUnit1.CalcValue;
  SampleData(cdsMain,'面料成本',sValue);
end;

procedure TFrmHjdEdit.btnaddattachClick(Sender: TObject);
begin
  inherited;
  AddAttachFile(lstAttach,'核价单明细',OpenNo);
end;

procedure TFrmHjdEdit.btndelattachClick(Sender: TObject);
begin
  inherited;
  DelAttachFile(lstAttach,'核价单明细',OpenNo);
end;

procedure TFrmHjdEdit.btndownattachClick(Sender: TObject);
begin
  inherited;
  DownAttachFile(lstAttach,'核价单明细',OpenNo,False);
end;

procedure TFrmHjdEdit.BtnSetClick(Sender: TObject);
begin
  inherited;
  FrmHjdFldSet := TFrmHjdFldSet.Create(Self);
  if FrmHjdFldSet.ShowModal=mrOK then begin

  end;
  FrmHjdFldSet.Free;
end;

procedure TFrmHjdEdit.CalcBJ;  //计算报价
var
  CalcExp,sValue:String;
begin
  CalcMLCB;  //计算面料成本   先计算
  CalcExp := Get_Prop('核价单-报价公式',HJD_BJCalcExp);
  CalcUnit1.MainData := cdsMain;
  CalcUnit1.DetailData := nil;
  CalcUnit1.CalcStr := CalcExp;
  sValue := CalcUnit1.CalcValue;
  SampleData(cdsMain,'报价',sValue);
end;

procedure TFrmHjdEdit.ReMoveGridControl; //删除tag<90的控件
var
  Idx:Integer;
  Row:TcxCustomRow;
begin
  try
    VGrid1.BeginUpdate;
    for Idx :=VGrid1.Rows.Count-1 downto 0 do begin
      Row := VGrid1.Rows.Items[Idx];
      if Row.Tag<90 then Row.Free;
    end;
  finally
    VGrid1.EndUpdate;
  end;
  try
    VGrid2.BeginUpdate;
    for Idx :=VGrid2.Rows.Count-1 downto 0 do begin
      Row := VGrid2.Rows.Items[Idx];
      if Row.Tag<90 then Row.Free;
    end;
  finally
    VGrid2.EndUpdate;
  end;
end;

procedure TFrmHjdEdit.ReLoadGridControl; //重新加载表格控件
var
  Qry1,Qry2:TADOQuery;
begin
  ReMoveGridControl; //删除tag<90的控件
  Qry1:=CreateAdoQ();
  Qry2:=CreateAdoQ();
  try
    Qry1.SQL.Text:='Select * from 核价单字段';
    Qry1.SQL.Add('Where 表格号=1 ');
    Qry1.SQL.Add('Order By 位置序号 ASC ');
    Qry2.SQL.Text:='Select * from 核价单字段';
    Qry2.SQL.Add('Where 表格号=2 ');
    Qry2.SQL.Add('Order By 位置序号 ASC ');
    Qry1.Open;
    Qry1.First;
    while not Qry1.Eof do begin


      Qry1.Next;
    end;
  finally
    Qry1.Free;
    Qry2.Free;
  end;



end;


end.
