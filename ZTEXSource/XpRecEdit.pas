Unit XpRecEdit;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxMRUEdit, cxDropDownEdit,
  cxTextEdit, cxCurrencyEdit, cxButtonEdit, RM_dset, RM_dbset, ExtCtrls,
  ADODB, Buttons, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  StdCtrls, cxCheckBox, cxDBEdit, cxSpinEdit, DBCtrls, RXDBCtrl,
  cxMaskEdit, cxCalendar, cxPC, dxPageControl, cxContainer, cxLabel, Mask,
  AutoPnl, StdActns, ActnList, ComCtrls, cxBlobEdit, cxMemo, cxGridDBBandedTableView,
  siComp, siLngLnk, Base_Frm;

Type
  TFrmXPRecEdit = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Image1: TImage;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    Wxht: TADOQuery;
    Wxhts: TDataSource;
    Timer1: TTimer;
    Label1: TLabel;
    TtlLbl: TcxLabel;
    OpenTimer: TTimer;
    RMWXHT: TRMDBDataSet;
    ZfPnl: TAutoPanel;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    PopupMenu1: TPopupMenu;
    X1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    U1: TMenuItem;
    A1: TMenuItem;
    N1: TMenuItem;
    FromBjdMnu: TMenuItem;
    N2: TMenuItem;
    MustMnu: TMenuItem;
    MsgPnl: TPanel;
    Label51: TLabel;
    SpeedButton1: TSpeedButton;
    PBar: TProgressBar;
    N3: TMenuItem;
    batchMnu: TMenuItem;
    siLangLinked1: TsiLangLinked;
    Mpnl: TAutoPanel;
    ZDRQBox: TcxDBDateEdit;
    Label2: TLabel;
    Label8: TLabel;
    SLBox: TcxDBTextEdit;
    NoBox: TcxButtonEdit;
    Label7: TLabel;
    DDFromBox: TcxDBComboBox;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label9: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label12: TLabel;
    cxDBComboBox1: TcxDBComboBox;
    Label13: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label14: TLabel;
    cxDBMemo1: TcxDBMemo;
    Procedure FormShow(Sender: TObject);
    Procedure WxhtNewRecord(DataSet: TDataSet);
    Procedure WxhtAfterEdit(DataSet: TDataSet);
    Procedure NewBtnClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure NoBoxButtonClick(Sender: TObject);
    Procedure WbjeEditExit(Sender: TObject);
    Procedure SaveAsBtnClick(Sender: TObject);
    Procedure DelBtnClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure Timer1Timer(Sender: TObject);
    Procedure WxhtAfterOpen(DataSet: TDataSet);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure WxhtAfterClose(DataSet: TDataSet);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure MustMnuClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure batchMnuClick(Sender: TObject);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBButtonEdit3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  Private
    { Private declarations }
    FStopBatch:Boolean;
    FLocateXh:String;
    FHasQs: Boolean;
    FMaxXh: String; //记录当前合同的最大序号
    FHasOpen: Boolean; //是否执行了打开数据对话
    FOpenNo: String; //打开的号码
    FModi: Boolean; //是否已经修改数据
    FIsNew: Boolean; //当前是否是新的单证  此属性是确保在保数据时保证合同号不重复
    FOnlyView: Boolean; //当前是否仅仅是浏览数据状态

    Procedure ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
    Procedure HidePnl;
    
    Procedure SetOpenNO(Const Value: String);
    Procedure SetModi(Const Value: Boolean);
    Procedure SetIsNew(Const Value: Boolean);
    Procedure SetOnLyView(Const Value: Boolean);
    Procedure UpDateClient(KhBh: String); //从客户表中更新客户数据
    Procedure SaveData; //保存数据
  Public
    { Public declarations }
    LinkTbl:TDataSet;
    ISZFHT:Boolean;
    Property OpenNo: String Read FOpenNO Write SetOpenNO;
    Property Modi: Boolean Read FModi Write SetModi;
    Property IsNew: Boolean Read FIsNew Write SetIsNew;
    Property OnlyView: Boolean Read FOnlyView Write SetOnlyView;

    Procedure OpenData(aOpenNo: String); //打开数据
  End;

function CreateNewXPno:string;  //创建一个新的询盘单号

Procedure OpenXPRec(sOpenNO: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MDiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开外销合同

Var
  FrmXPRecEdit: TFrmXPRecEdit;

Implementation

Uses
  MyPublic, Set_Color, Sv_Data, Values, SelClient, Sel_Tbl, Move_Rec,
  uSelectProduct, uSelectFactroyPrice, PreviewForm, Sel_CommTbl,
  Wait, ShowMemou, WxhtMng, CateCreateUnit, Set_MustInput, SelKhXjdMxToHT;

{$R *.dfm}

function CreateNewXPno:string;  //创建一个新的询盘单号
var
  NewNo, DefaLeft,Yea: String;
Begin
  Yea:=FormatDateTime('yyyy',Date);
  Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
  DefaLeft := 'XP' +Yea;
  NewNo := GetNextMaxNo('询盘记录表', '询盘单号', DefaLeft, 4);
  Result := NewNO;
end;

Procedure OpenXPREC(sOpenNO: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False;
    MDiChild: Boolean = True;aIsZFHt:Boolean=False{是否是作废合同}); //打开外销合同
Begin
  FrmXPRecEdit := TFrmXPRecEdit.Create(Application.MainForm);
  FrmXPRecEdit.OpenNo := sOpenNO;
  FrmXPRecEdit.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmXPRecEdit, Application.MainForm);
End;

Procedure TFrmXPRecEdit.SaveData; //保存数据
Var
  CurNO,JgTk, LastErr: String;
  MustLb,MustFOB:Boolean;
  NewNo, DefaLeft,Yea: String;
Begin
  If Trim(NoBox.Text) = '' Then Begin
    ShowMessage('批次号为空,不能保存数据!');
    Abort;
    Exit;
  End;
  If (OpenNO <> Trim(NoBox.Text)) Then
    OpenNo := Trim(NoBox.Text);
  If IsNew Then Begin //如果是新单,保存时检查合同号是否唯一
    CurNo := OpenNO;
    If FldValueExist('询盘记录表', '询盘单号', CurNO) Then Begin
      NewNo := XpRecEdit.CreateNewXPno;  //创建一个新的询盘单号
      if MessageDlg('询盘单号[' + CurNo + ']已经存在!,您需要改为['+NewNo+']吗?',mtConfirmation,[mbYes,mbCancel],0)<>MrYes then begin
        abort;
        Exit;
      end;
      OpenNo:=NewNo;
      NoBox.Text:=OpenNo;
    End;
    If FldValueExist('询盘记录表', '询盘单号', OpenNo) Then Begin
      MessageDlg('询盘单号[' + OpenNo + ']已经存在!',mtwarning,[mbOk],0);
      Abort;
    end;
  End;
  With Wxht Do Begin
    First;
    SampleData(Wxht, '询盘单号', OpenNO); //比较数据是否相同,如果不同,修改
    Next;
    While Not Eof Do
      Delete;
    First;
  End;
  If CheckMustInput(Self,'询盘记录表',Wxht,'询盘单号,客户简称,客户名称') then begin
    Abort;
    exit;
  end;

  If WxHt.State In [dsInsert, dsEdit] Then Wxht.Post;

  Try
    SaveDaily('修改并保存询盘单号申请[' + OpenNo + ']');
    SvData.ADOC.BeginTrans;
    WxHt.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    IsNew := False;
    ShowMessage('保存成功!');
  Except
    LastErr:=GetADOCError;
    LastErr := LastErr +#13 + GetException();
    SvData.ADOC.RollbackTrans;
    if Pos('PRIMARY KEY',UpperCase(LastErr))>0 then begin
      MessageDlg('号码重复,请修改号码!',mtError,[mbOK],0);
      Abort;
    end;
    If SaveAgain(Wxht) Then Begin
      Modi := False;
      IsNew := False;
    End
    Else Begin
      ShowMessage('不能保存数据,请重试或联系管理员!'+#13+LastErr);
      Abort;
    End;
  End;
End;

Procedure TFrmXPRecEdit.OpenData(aOpenNo: String); //打开数据
Var
  TranSQL,FromSQL: String;
  Cl: TcxGridDBColumn;
  YwyMan:String;
Begin
  If Modi Then Begin
    Case MessageDlg('询盘单号[' + OpenNO + ']数据已经修改,您需要保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveData; //保存数据
      MrCancel: Begin
          If Trim(NoBox.Text) <> FOpenNO Then NoBox.Text := FOpenNO;
          Exit;
        End;
    End;
  End;
  aOpenNo := Trim(aOpenNo);
  if aOpenNo='' then aOpenNo := CreateNewXPno;
  TranSQL := '询盘单号=''' + aOpenNO + '''';
  ReplaceSQLSet(WxHt, TranSQL);
  Try
    WxHt.Open;
    OpenNO := aOpenNo;
    If Trim(aOpenNo) <> '' Then Begin
      If Wxht.RecordCount = 0 Then
        Wxht.Append;
    End;
    If Wxht.State In [dsInsert, DsEdit] Then Wxht.Post;
    Modi := False; //初始化为示修改数据状态
    FHasOpen := True; //是否执行了打开数据对话
    YwyMan:=Trim(Wxht.FieldByName('业务员名称').AsString);
    If FOnlyView Then begin
      SetColor(Self, Not FOnlyView);
      if Pos('[只读]',Caption)=0 then Caption:=Caption+'  [只读]';
    end else begin
      if DataCanEdit(Self,YwyMan) then begin
        SetColor(Self,True);
      end else begin
        SetColor(Self, False);
      end;
    end;
  Except
    ShowMessage('不能打开数据集!');
  End;
End;

Procedure TFrmXPRecEdit.SetOnLyView(Const Value: Boolean);
Begin
  If FOnlyView = Value Then Exit;
  FOnlyView := Value;
End;

Procedure TFrmXPRecEdit.SetIsNew(Const Value: Boolean);
Begin
  If FIsNew = Value Then Exit;
  FIsNew := Value;
  DelBtn.Enabled := (Not FIsNew) And AllowDel; //允许点击删除按钮;
  SaveAsBtn.Enabled := (Not FIsNew);
  If Not FOnlyView Then Begin
    DelBtn.Enabled := False;
    SaveBtn.Enabled := False;
  End;
End;

Procedure TFrmXPRecEdit.SetOpenNO(Const Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNO = Value Then Exit;
  FOpenNO := Value;
  SaveBtn.Enabled := FModi And (Trim(FOpenNo) <> '') And (Not FOnlyView);
  If Not FOnlyView Then Begin
    DelBtn.Enabled := False;
    SaveBtn.Enabled := False;
  End;
End;

Procedure TFrmXPRecEdit.SetModi(Const Value: Boolean);
Begin
  If Value = False Then Begin
    If Wxht.State In [dsInsert, dsEdit] Then Wxht.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
  SaveBtn.Enabled := FModi And (Trim(FOpenNo) <> '') And (Not FOnlyView);
  If FOnlyView Then Begin
    DelBtn.Enabled := False;
    SaveBtn.Enabled := False;
  End;
End;

Procedure TFrmXPRecEdit.FormCreate(Sender: TObject);
Begin
  FHasOpen := False; //是否执行了打开数据对话
  OpenNo := '';
  HideDBField; 
End;

Procedure TFrmXPRecEdit.FormShow(Sender: TObject);
Begin
  NewBtn.Enabled := AllowNew; //允许点击新建按钮
  DelBtn.Enabled := AllowDel; //允许点击删除按钮
  PrintBtn.Enabled := AllowPrn; //允许点击打印按钮
  OpenTimer.Enabled := True;
  NewBtn.Enabled := isYWMan;
  SaveAsBtn.Enabled := isYWMan;
End;

Procedure TFrmXPRecEdit.WxhtNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
      Exit;
    end;
//    SetNull(DataSet);
    Edit;
    FieldByName('询盘单号').AsString := OpenNo;
    FieldByName('日期').AsDateTime := Date;

    FieldByName('部门编号').AsString := PBmBh;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员编号').AsString := PUserId;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('使用人员').AsString := PUseMans ;
  End;
End;

Procedure TFrmXPRecEdit.WxhtAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

Procedure TFrmXPRecEdit.NewBtnClick(Sender: TObject);
Var
  NewNo, DefaLeft,Yea: String;
Begin
  Yea:=FormatDateTime('yyyy',Date);
  Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
  DefaLeft := 'XP' +Yea+ PGSDMBM;
  NewNo := GetNextMaxNo('询盘记录表', '询盘单号', DefaLeft, 4);
  OpenData(NewNo);
End;

Procedure TFrmXPRecEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmXPRecEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveData; //保存数据
      MrCancel: CanClose := False;
    End;
  End;
End;

Procedure TFrmXPRecEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmXPRecEdit.SaveBtnClick(Sender: TObject);
Begin
  SaveData; //保存数据
  if Assigned(LinkTbl) and LinkTbl.Active then begin
    LinkTbl.Close;
    LinkTbl.Open;
  end;
End;

Procedure TFrmXPRecEdit.NoBoxButtonClick(Sender: TObject);
Var
  aNo, Cond: String;
Begin
  Cond := '';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := ' 部门编号=''' + PBmmc + '''';
    2: Cond := ' 使用人员 Like ''%;' + PUserId + ';%'' Or 业务员编号=''' + PUserId + '''';
  End;
  Cond := AddKhJcLimitCond(Cond);   //加入限制客户简称的限制条件
  aNo := SelTbl('外销合同', '合同号', Cond, '日期');
  If ANo <> '' Then Begin
    OpenData(aNo);
  End;
End;

procedure TFrmXPRecEdit.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  NewNo, Id: String;
  NewExist: Boolean;
Begin
  NewNo := VarToStrDef(DisplayValue,'');
  If NewNo = OpenNo Then Exit;
  if NewNo='' then Exit;
  
  Id := '0';
  If Wxht.Active Then
    Id := InttoStr(Wxht.FieldByName('ID').AsInteger);
  NewExist := FldValueExist('询盘记录表', '询盘单号', NewNo, 'ID<>' + Id);
  If NewExist Then Begin
    if AllowAccessBill('询盘记录表', '询盘单号', NewNo)=False then begin
      Exit;
    end;
    ShowMessage('询盘单号[' + NewNO + '已经存在!' + #13#10 +
      '如果需要打开,请从打开按钮打开!');
    NoBox.Text := OpenNO;
    Exit;
  End;
  If MessageDlg('您需要改变号码吗?' + #13 + '原号码:' + OpenNo + #13 + '新号码:' + NewNO,
    MtWarning, [MbYes, Mbcancel], 0) = MrYes Then Begin
    OpenNo := NewNO; //0811
    If Wxht.Active Then Begin
      WxHt.Edit;
      Wxht.FieldByName('询盘单号').AsString := NewNo;
    End;
  End
  Else Begin
    NoBox.Text := OpenNO;
    Exit;
  End;
end;

Procedure TFrmXPRecEdit.WbjeEditExit(Sender: TObject);
Begin
  If Sender Is TDbEdit Then Begin
    If (Sender As TDbEdit).Modified Then Begin
      (Sender As TDbEdit).Modified := False;
      If Wxht.Active And (Wxht.State In [dsInsert, dsEdit]) Then
        Wxht.Post;
    End;
  End;
End;

Procedure TFrmXPRecEdit.SaveAsBtnClick(Sender: TObject);
Var
  NewNo: String;
Begin
  NewNo := XpRecEdit.CreateNewXPno;  //创建一个新的询盘单号

  If InputQuery('另存为:', '请输入另存为的号码:', NewNo) Then Begin
    If FldValueExist('询盘记录表', '询盘单号', NewNo) Then Begin
      ShowMessage(Format('号码[%s]已经存在!', [NewNo]));
      Exit;
    End;
    Try
      SaveDaily('将询盘单号[' + OpenNo + ']另存为[' + NewNo + ']');
      SaveAsData(Wxht, '询盘记录表', '询盘单号', NewNo,'');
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
End;

Procedure TFrmXPRecEdit.DelBtnClick(Sender: TObject);
Var
  Qry: TAdoQuery;
  Bh: String;
Begin
  BH := Trim(Wxht.Fieldbyname('询盘单号').AsString);
  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('询盘记录表', '询盘单号', Bh)) Then Begin
    ShowMessage('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  If MessageDlg('您确实想删除此询盘单号吗？', MtWarnIng, [MbYes, MbNo], 0) = MrYes Then Begin
    Modi := False;
    Wxht.Close;
    Qry := TAdoQuery.Create(Self);
    Try
      With Qry Do Begin
        Connection := SvData.AdoC;
        Close;
        Sql.Clear;
        Sql.Add('Delete 询盘记录表 Where 询盘单号=''' + BH + '''');
        ExecSql;

        SaveDaily(Format('删除询盘记录表[%s]!', [BH]));
      End;
      Modi := False;
      NewBtn.Click;
      Modi := False;
    Finally
      Qry.Free;
    End;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      LinkTbl.Close;
      LinkTbl.Open;
    end;
  End;
End;

Procedure TFrmXPRecEdit.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, VMail: String;
  CanPrint:Boolean;
Begin
  If Modi Then SaveBtn.Click;
  CanPrint:=True;
  SetIni('中文名', Wxht.Name, '询盘记录表', '');
  vGsMc := Trim(Wxht.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  AddPrnTask('询盘记录表',NoBox.Text);
  SetINI('报表', '询盘记录表报表标题','','');
  SetINI('报表', '询盘记录表报表文件','','');
  vCap := GetRptList('询盘记录表','询盘记录表');
  vMail := '';
  ViewReport(Self, VCap, vCap, VMail, '询盘记录表', '询盘单号', NoBox.Text,CanPrint);
End;

Procedure TFrmXPRecEdit.Timer1Timer(Sender: TObject);
Var
  Cl: TcxGridDBColumn;
Begin
  Timer1.Enabled := False;
//  FreshComboBox(WbbbBox.Properties.LookupItems, 'F_外币汇率表', '简写');
//  FreshComboBox(MDGBox.Properties.Items,'F_目的港口','港口');
//  FreshComboBox(CZRBox.Properties.Items,'用户表','姓名','部门名称 Like ''%业务%''');
//  FreshComboBox(DDFromBox.Properties.Items,'F_订单来源','订单来源');
End;

procedure TFrmXPRecEdit.UpDateClient(KhBh: String);
Begin

end;

Procedure TFrmXPRecEdit.WxhtAfterOpen(DataSet: TDataSet);
Begin
  IsNew := (Wxht.RecordCount = 0);
  SaveAsBtn.Enabled := (Not IsNew);
End;

Procedure TFrmXPRecEdit.OpenTimerTimer(Sender: TObject);
Begin
  OpenTimer.Enabled := False;
  If FHasOpen Then Exit; //是否执行了打开数据对话
  OpenData(OpenNo);
End;

Procedure TFrmXPRecEdit.WxhtAfterClose(DataSet: TDataSet);
Begin
  SaveAsBtn.Enabled := False;
End;

procedure TFrmXPRecEdit.batchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmXPRecEdit.cxDBButtonEdit3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  CID, WhereStr: String;
Begin
  WhereStr := ' (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(True);
  CID := GetFldValue('客户表','客户简称','客户编号='+addYH(CID));
  SampleData(Wxht,'加工单位',CID);
end;

Procedure TFrmXPRecEdit.ShowPnl(aPos: Integer = -1; aMax: Integer = -1);
Begin
  If MsgPnl.Visible = False Then Begin
    MsgPnl.Visible := True;
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
  End;
  MsgPnl.BringToFront;
  If aMax <> -1 Then PBar.Max := aMax;
  If aPos <> -1 Then Begin
    If aPos = 1 Then
      PBar.Position := PBar.Position + 1
    Else
      PBar.Position := aPos;
  End;
  Application.ProcessMessages;
End;

Procedure TFrmXPRecEdit.HidePnl;
Begin
  If MsgPnl.Visible = True Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

procedure TFrmXPRecEdit.PopupMenu1Popup(Sender: TObject);
begin
  MustMnu.Visible := IsManager or IsAdmin;
end;

procedure TFrmXPRecEdit.MustMnuClick(Sender: TObject);
begin
  SetMustFld('询盘记录表');
end;

procedure TFrmXPRecEdit.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssAlt in Shift) and (Key=vk_F4) then begin
    Key := 0;  
    Close;
  end;
end;

End.

