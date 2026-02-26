unit LKBX;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, ExtCtrls,
  AutoPnl, cxCheckBox, cxDBEdit, cxCurrencyEdit, cxDropDownEdit,
  cxMaskEdit, cxCalendar, DB, ADODB, cxMemo, Buttons, cxButtonEdit, Menus,
  StdActns, ActnList, cxGraphics, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxDBData, cxBlobEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxListBox, ShellAPI, cxMRUEdit, ComCtrls;

type
  TLKBillType=(LKEdit,LKSP);

type
  TFrmLKBX = class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    NoBox: TcxTextEdit;
    pnlMain: TAutoPanel;
    LKBX: TADOQuery;
    LKBXs: TDataSource;
    AutoPanel3: TAutoPanel;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    Timer1: TTimer;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    PopupMenu1: TPopupMenu;
    U1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    U2: TMenuItem;
    A1: TMenuItem;
    N1: TMenuItem;
    SetMnu: TMenuItem;
    SaveAsBtn: TBitBtn;
    LKBXMx: TADOQuery;
    LKBXMxs: TDataSource;
    MsgPnl: TAutoPanel;
    pm1: TPopupMenu;
    Mnu31: TMenuItem;
    Mnu32: TMenuItem;
    MenuItem1: TMenuItem;
    addattMnu: TMenuItem;
    delattmnu: TMenuItem;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    AttMx: TADOQuery;
    AttMxs: TDataSource;
    PnlHdr: TAutoPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label18: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label36: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    ZyBox: TcxDBTextEdit;
    LBRBox: TcxDBComboBox;
    ZFFSBox: TcxDBComboBox;
    PJHBox: TcxDBTextEdit;
    ZFJEBox: TcxDBCurrencyEdit;
    ZFYHBox: TcxDBComboBox;
    JBRBox: TcxDBComboBox;
    BBBox: TcxDBComboBox;
    BoxSFSDFP: TcxDBCheckBox;
    SPRQBox: TcxDBDateEdit;
    FPJEBox: TcxDBCurrencyEdit;
    SJFKRQBox: TcxDBDateEdit;
    DDHBox: TcxDBButtonEdit;
    LKDWBox: TcxDBMRUEdit;
    Label16: TLabel;
    KHJCBox: TcxDBButtonEdit;
    Label14: TLabel;
    SDFPHBox: TcxDBTextEdit;
    PnlDtl: TAutoPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    PnlTool: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1XM: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1SM: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AttGrpBox: TGroupBox;
    attListBox: TcxListBox;
    cxDBMemo1: TcxDBMemo;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Bevel1: TBevel;
    sBar: TStatusBar;
    Label13: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label15: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label17: TLabel;
    SubmitBtn: TBitBtn;
    QSInfoPnl: TAutoPanel;
    QsJLPnl: TAutoPanel;
    Label12: TLabel;
    Label33: TLabel;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBTextEdit3: TcxDBTextEdit;
    LockBtn: TBitBtn;
    UnLockBtn: TBitBtn;
    QsZJLPnl: TAutoPanel;
    Label34: TLabel;
    Label35: TLabel;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBTextEdit6: TcxDBTextEdit;
    LockBtn2: TBitBtn;
    unLockBtn2: TBitBtn;
    QsCWPnl: TAutoPanel;
    Label19: TLabel;
    Label20: TLabel;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBTextEdit7: TcxDBTextEdit;
    lockBtnCW: TBitBtn;
    unLockBtnCW: TBitBtn;
    BoxSFYF: TcxDBCheckBox;
    cxDBDateEdit2: TcxDBDateEdit;
    Splitter3: TSplitter;
    procedure NewBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure LKBXAfterEdit(DataSet: TDataSet);
    procedure LKBXNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure LockBtnClick(Sender: TObject);
    procedure UnLockBtnClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure LKBXAfterOpen(DataSet: TDataSet);
    procedure SetMnuClick(Sender: TObject);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure LKBXMxNewRecord(DataSet: TDataSet);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure LKBXMxAfterDelete(DataSet: TDataSet);
    procedure Mnu31Click(Sender: TObject);
    procedure Mnu32Click(Sender: TObject);
    procedure addattMnuClick(Sender: TObject);
    procedure delattmnuClick(Sender: TObject);
    procedure attListBoxKeyPress(Sender: TObject; var Key: Char);
    procedure attListBoxMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure pm1Popup(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure KHJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure KHJCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure LKDWBoxPropertiesButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Splitter1Moved(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ZFJEBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SubmitBtnClick(Sender: TObject);
    procedure QSInfoPnlClick(Sender: TObject);
    procedure QsJLPnlDblClick(Sender: TObject);
  private
    { Private declarations }
    FBillType:TLKBillType;
    IsNew: Boolean;
    FModi: Boolean;
    FOpenNO: String;
    Procedure setModi(Const Value: Boolean);
    Procedure SetOpenNO(Const Value: String);
    procedure SetBillType(Value:TLKBillType);
    procedure SetLockBtnStatus;  //设置审批按钮的状态
    procedure FreshSPInfo;  //刷新审批信息
    procedure ValidDDH(DDH:String);
    procedure ValidKHJC(KHJC:String);
    procedure SetQsPnlPosttion;  //设置签审面板的位置
  Public
    { Public declarations }
    OnLyView: Boolean; //是否仅仅是查看
    LinkTbl:TDataSet;

    Procedure OpenData(aOpenNo: String); //打开打样记录
    Function GetNextNewNo:string; //打开一个新的打样记录  GetNextNewNo

    Property Modi: Boolean Read FModi Write setModi;
    Property OpenNO: String Read FOpenNo Write SetOpenNo;
    property BillType:TLKBillType read FBillType write SetBillType;
  end;

Procedure OpenLKBX(aOpenNo: String = ''; aOnlyView: Boolean = False;
          aLinkTbl:TDataSet=nil; EdtType:TLKBillType=LKEdit; aMdiChild: Boolean = True);


var
  FrmLKBX: TFrmLKBX;

implementation

uses MyPublic, Sel_Tbl, SelClient, Sv_Data, Values, Set_Color,
  PreviewForm, Set_MustInput, Sel_DDH, Get_TJ_Users, uPushTOExamTask;

{$R *.dfm}

Procedure OpenLKBX(aOpenNo: String = ''; aOnlyView: Boolean = False;
          aLinkTbl:TDataSet=nil; EdtType:TLKBillType=LKEdit; aMdiChild: Boolean = True);
Begin
  FrmLKBX := TFrmLKBX.Create(Application);
  With FrmLKBX Do Begin
    OnLyView := aOnlyView; //是否仅仅是查看
    BillType := EdtType;
    LinkTbl:=aLinkTbl;
    If (aOpenNo = '') Then begin
      aOpenNo :=  GetNextNewNo; //获取一个新号码
    end;
    OpenData(aOpenNo);
    If aMdiChild Then Begin
      ShowMdiForm(FrmLKBX, Application.MainForm);
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmLKBX.OpenData(aOpenNo: String); //打开打样记录
Var
  TranSQL: String;
  Lock:Boolean;
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtConfirmation, [MbYes, MbNo, MbCancel], 0) Of
      mrYes:
        If SaveDataSet(LKBX) Then Modi := False;
      mrNo: Modi := False;
      mrCancel: Exit;
    End;
  End;
  if aOpenNo='' then aOpenNo := GetNextNewNo ;
  TranSQL := '(报销单号=' + AddYH(aOpenNo) + ')';
  ReplaceSQLSet(LKBX, TranSQL);
  ReplaceSQLSet(LKBXMx, TranSQL);
  ReplaceSQLSet(AttMx, TranSQL);
  Try
    OpenNO := aOpenNo;
    LKBX.Open;
    LKBXMx.Open;
    AttMx.Open;
    IsNew := (LKBX.RecordCount = 0);
    If aOpenNo <> '' Then Begin
      LKBX.Append;
    End;
    FreshComboBox(attListBox.Items,'领款报销附件','文件名','报销单号='+addYH(aOpenNO));
    SaveAsBtn.Enabled:=not IsNew;
    Lock:=LKBX.FieldByName('经理审批').AsBoolean;
    Lock:=Lock or LKBX.FieldByName('总经理审批').AsBoolean;
    Lock := Lock Or (BillType=LKSP);
    SetColor(Self,not Lock);
    SetColor(SJFKRQBox,IsCwMan,99);   //仅针对财务人员
    SetColor(BoxSFYF,IsCwMan,99);   //仅针对财务人员
    SetColor(BoxSFSDFP,IsCwMan,99);   //仅针对财务人员
    SetColor(SPRQBox,IsCwMan,99);   //仅针对财务人员
    SetColor(FPJEBox,IsCwMan,99);   //仅针对财务人员
    SetColor(SDFPHBox,IsCwMan,99);   //仅针对财务人员


    If OnLyView Then SetColor(Self, False);
    addattMnu.Enabled:= not (Lock or OnLyView);
    delattmnu.Enabled:= not (Lock or OnLyView);
    Modi := False;
  Except
    ShowMessage('不能打开表[领款报销]:'+GetException  );
  End;
End;

procedure TFrmLKBX.pm1Popup(Sender: TObject);
begin
  attListBox.Enabled := True;
  if attListBox.ItemIndex=-1 then attListBox.ItemIndex:=0;
  Mnu31.Enabled := attListBox.ItemIndex<>-1;
  Mnu32.Enabled := attListBox.ItemIndex<>-1;
  addattMnu.Enabled := True;
  delattmnu.Enabled := not OnLyView;
end;

Procedure TFrmLKBX.setModi(Const Value: Boolean);
Begin
  SaveBtn.Enabled:=Value;
  If Value = False Then Begin
    If LKBX.State In [dsInsert, dsEdit] Then LKBX.Post;
    if AttMx.State In [dsInsert, dsEdit] Then AttMx.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Procedure TFrmLKBX.SetOpenNO(Const Value: String);
Begin
  If FOpenNO = Value Then Exit;
  FOpenNO := Value;
  NoBox.Text := FOpenNO;
End;

procedure TFrmLKBX.SetQsPnlPosttion;    //设置签审面板的位置
var
  JLSP,ZJLSP,CWSP:Boolean;
  oldVis:Boolean;
begin
  ZJLSP := (Pos(UpperCase('AllowLKBXZJLSP'),UpperCase(Pmenu))>0) or SameText('AllMenu',PMenu) ;
  JLSP  := (Pos(UpperCase('AllowLKBXJLSP'),UpperCase(Pmenu))>0) or SameText('AllMenu',PMenu) ;
  CWSP  := (Pos(UpperCase('AllowLKBXCWSP'),UpperCase(Pmenu))>0) or SameText('AllMenu',PMenu) ;
  
  oldVis := QSInfoPnl.Visible;

  QSInfoPnl.ShowPnlCenter();
  QSInfoPnl.Top := QSInfoPnl.Top - QsJLPnl.Height -8 ;
  QSInfoPnl.Visible := oldVis;

  if BillType<> LKSP then Exit;

  if ZJLSP then begin
    QsZJLPnl.ShowPnlCenter();
  end;
  if JLSP then begin
    QsJLPnl.ShowPnlCenter();
    if ZJLSP then begin
      QsJLPnl.Left := QsZJLPnl.Left + QsZJLPnl.Width;
    end;
  end;
  if CWSP then begin
    QsCWPnl.ShowPnlCenter();
    if ZJLSP then begin
      QsCWPnl.Left := QsZJLPnl.Left + QsZJLPnl.Width;
    end;
  end;
end;

procedure TFrmLKBX.Splitter1Moved(Sender: TObject);
begin
  SetQsPnlPosttion;  //设置签审面板的位置
end;

procedure TFrmLKBX.SubmitBtnClick(Sender: TObject);
var
  TJ:Boolean;
  Mess,MessMemo,ToUsers,sMan,DDH,MainTbl,KeyFld, SubmitMessage, ExamTblKeyName:string;
  Qry:TADOQuery;
  sLst:TStrings;
  Idx:Integer;
  ExamMan:String;
begin
  MainTbl := '领款报销';  KeyFld := '报销单号';
//  ExamMan := GetExamMans(MainTbl,1);   //获取一级审批人
//  SampleData(LKBX,'审批领导',ExamMan);
  if Modi then begin  //如果是当前单据正在修改状态
    try
      SaveBtn.Click;
    except
      ShowADOCError('保存失败!');
    end;
  end;
  DDH := GetSS(LKBX,KeyFld,'',False);
  TJ := LKBX.FieldByName('提交').AsBoolean;
  TJ := not TJ ;
  if isNew then begin
    Mess := Format('%s-%s已提交.%s',[DDH,MainTbl,PuserName]);
    MessMemo := '新单';
  end else begin
    Mess := Format('%s-%s的内容%s有更改,备注为改的内容.',[DDH,MainTbl,PuserName]);
    MessMemo := '';
  end;

  if SubmitMessage<>'' then Mess := SubmitMessage;
  if TJ=True then begin
    ToUsers := GetTJUser(Mess,MessMemo,ExamMan); //获取需要提交的用户列表
    if ToUsers='' then Exit;
  end;

  sLst := TStringList.Create;
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Update '+ MainTbl);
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
//    ShowMessage('AAAAA');
    if TJ=True then begin
      if ExamTblKeyName='' then ExamTblKeyName := MainTbl;
      if GetExamMans(ExamTblKeyName,-1)='1' then begin     //是否开启了审批
        PushTOExamTask(ExamTblKeyName,KeyFld,OpenNo,ExamMan,'1',LKBX);  //提交单据至审批
//        ShowMessage('已提交一级审核!');
      end else begin
        ShowMessage('['+ExamTblKeyName+']没有开启审批！ '+GetExamMans(ExamTblKeyName,-1) );
      end;
    end else begin
      ShowMessage('非提交状态,无需提交审核!');
    end;
//    ShowMessage('BBBBB');

    try
      Qry.ExecSQL;
      SampleData(LKBX,'提交',Tj);
      if LKBX.State in [dsInsert,dsEdit] then LKBX.Post;
      Modi := False;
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

function TFrmLKBX.GetNextNewNo:string; //打开一个新的打样记录
Var
  NewNo, DefaLeft: String;
Begin
  if PGSDM='OCHUN' then begin
    DefaLeft := 'LK' + FormatDateTime('yymm', Date);
  end else
  if PGSDM='TRIWIN' then begin
    DefaLeft := 'XL' + FormatDateTime('yymm', Date);
  end else begin
    DefaLeft := PGSDMBM + FormatDateTime('yymm', Date);
  end;
  NewNo := GetNextMaxNo('领款报销', '报销单号', DefaLeft);
  Result := NewNo ;
End;

procedure TFrmLKBX.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH,oldDDH:string;
begin
  DDH := SelDDH(True);
  if DDH='' then Exit;
  DDH := StringReplace(DDH,'''','',[rfReplaceAll]);
  oldDDH := Trim(GetSS(LKBX,'订单号'));
  if oldDDH<>'' then Begin
    if Copy(oldDDH,length(oldDDH),1)<>',' then oldDDH := oldDDH +',';
    DDH := oldDDH+DDH;
  end;

  SampleData(LKBX,'订单号',DDH);
//  ValidDDH(DDH);
end;

procedure TFrmLKBX.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  Exit;
  DDH := VarToStr(DisplayValue);
  if DDH='' then Exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在!';
    Error := True;
    Exit;
  end;
//  ValidDDH(DDH);
end;

procedure TFrmLKBX.NewBtnClick(Sender: TObject);
begin
  OpenData(GetNextNewNo); //打开一个新的打样记录
end;

procedure TFrmLKBX.SaveAsBtnClick(Sender: TObject);
Var
  NewNo, DefaLeft: String;
Begin
  if PGSDM='OCHUN' then begin
    DefaLeft := 'LK' + FormatDateTime('yymm', Date);
  end else
  if PGSDM='TRIWIN' then begin
    DefaLeft := 'XL' + FormatDateTime('yymm', Date);
  end else begin
    DefaLeft := PGSDMBM + FormatDateTime('yymm', Date);
  end;
  NewNo := GetNextMaxNo('领款报销', '报销单号', DefaLeft);
  if MessageDlg('您确实需要将当前数据另存吗?'+#13+'当前单据号:['+OpenNO+']'+#13+'新的单据号:['+NewNo+']',mtConfirmation,[mbYes,mbCancel],0)<>mrYes then begin
    Exit;
  end;

  Try
      SaveDaily('将付款申请单[' + OpenNo + ']另存为[' + NewNo + ']');
      SaveAsData(LKBX, '领款报销', '报销单号', NewNo,'');
      SaveAsData(LKBXMx, '领款报销明细', '报销单号', NewNo,'');
      SaveAsData(AttMx, '领款报销附件', '报销单号', NewNo,'');
      OpenData(NewNO);
      ShowMessage('另存为的新单号为:'+NewNo);
      Modi := False;
    Except
      Raise;
    End;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      if LinkTbl.Locate('报销单号',NewNo,[])=False then begin
        LinkTbl.Append;
      end;
      CopyRecord(LKBX,LinkTbl);
    end;
end;

procedure TFrmLKBX.SaveBtnClick(Sender: TObject);
var
  Jdx:Integer;
  aSUM,ZFJE:Double;
  NewNo:string;
begin
  if isNew then begin  //如果是新单，则检查号码是否重复
    NewNo := GetNextNewNo;
    if OpenNO<>NewNo then OpenNO := NewNo;
  end;
  SampleData(LKBX,'报销单号',OpenNO);
  if CheckMustInput(Self,'领款报销',LKBX,
       '报销单号;日期;领款单位;支付币别;支付金额')=True then
    Abort;
  SampleData(LKBX,'报销单号',OpenNO);
  View1.ApplyDataSetFilterandOrder;
  aSum:=0;
  with LKBXMx do begin
    Filtered:=False;
    First;
    Jdx:=0;
    while not Eof do begin
      inc(Jdx);
      SampleData(LKBXMX,'报销单号',OpenNO);
      SampleData(LKBXMx,'序号',LeftWith0(Jdx,4));
      aSUM:=aSUM+FieldByName('金额').AsCurrency;
      Next;
    end;
    First;
  end;

  With AttMx Do Begin
    DisableControls;
    First;
    While Not Eof Do Begin
      SampleData(AttMx, '报销单号', OpenNO);
      Next;
    End;
    First;
    EnableControls;
  End;

  ZFJE:=LKBX.FieldByName('支付金额').AsCurrency;
  if Round(aSUM)<>0 then begin
    if aSUM<>ZFJE then begin
     if MessageDlg('项目金额合计'+formatFloat('0.00',aSUM)+'与支付金额'+formatFloat('0.00',ZFJE)+'有差额,'+
        #13+'差额为:'+formatFloat('0.00',ZFJE-aSum)+#13+'用项目金额合计填写吗',mtWarning,[mbYes,mbCancel],0)=mrYes then begin
          SampleData(LKBX,'支付金额',aSUM,2);
        end;
    end;
  end;
  if LKBX.State in [dsInsert,dsEdit] then LKBX.Post;
  if LKBXMX.State in [dsInsert,dsEdit] then LKBXMX.Post;
  If AttMx.State In [dsInsert, dsEdit] Then AttMx.Post;
  If SaveDataSet(LKBX) and SaveDataSet(LKBXMx) and SaveDataSet(AttMx) Then Begin
    SaveAsBtn.Enabled:=True;
    Modi := False;
    IsNew := False;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      if LinkTbl.Locate('报销单号',OpenNO,[])=False then begin
        LinkTbl.Append;
      end;
      CopyRecord(LKBX,LinkTbl);
    end;
  End;
end;

procedure TFrmLKBX.DelBtnClick(Sender: TObject);
Var
  KeyNo: String;
  Qry: TAdoQuery;
Begin
  If Not (LKBX.Active) Then Exit;
  if IsAdmin=False then begin
    ShowMessage('要删除单据,您必须有管理员权限!');
    Exit;
  end;
  if LKBX.FieldByName('审批').AsBoolean or
    LKBX.FieldByName('总经理审批').AsBoolean then begin
    ShowMessage('数据已经审批,您不能删除单据!');
    Exit;
  end;
  KeyNo := Trim(LKBX.FieldByName('报销单号').AsString);
  If MessageDlg('您确实想删除该数据吗?', mtConfirmation, [MbYes, MbCancel], 0) <> MrYes Then Exit;
  Qry := TAdoQuery.Create(Self);
  Try
    With Qry Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Delete From 领款报销';
      SQL.Add('Where (报销单号=' + AddYH(KeyNo) + ');');
      SQL.Add(' Delete From 领款报销明细');
      SQL.Add('Where (报销单号=' + AddYH(KeyNo) + ')');
      ExecSQL;
      if Assigned(LinkTbl) and LinkTbl.Active then begin
        if LinkTbl.Locate('报销单号',KeyNo,[])=True then begin
          LinkTbl.Delete;
        end;
      end;
      ShowMessage('该数据已经删除!');
      OpenData('');
      Modi := False;
    End;
  Except
  End;
end;

procedure TFrmLKBX.DelRecBtnClick(Sender: TObject);
begin
  if View1.Controller.SelectedRowCount=0 then Exit;
  View1.Controller.DeleteSelection;
end;

procedure TFrmLKBX.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmLKBX.PrintBtnClick(Sender: TObject);
Var
  No, cs: String;
Begin
  If Modi Then SaveBtn.Click ;
  No :=  Trim(LKBX.FieldByName('报销单号').AsString);
  If No = '' Then Begin
    ShowMessage('报销单号空白,不能打印!');
    Exit;
  End;
  AddPrnTask('领款报销', NO); //添加打印任务
  cs := GetRptList('领款报销', '领款报销单.rmf', True);
  ViewReport(Self, cs, cs, '', '领款报销', '报销单号', No,True);
end;

procedure TFrmLKBX.QSInfoPnlClick(Sender: TObject);
begin
  QSInfoPnl.HidePnl;
end;

procedure TFrmLKBX.QsJLPnlDblClick(Sender: TObject);
begin
  (Sender as TAutoPanel).HidePnl;
end;

procedure TFrmLKBX.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?',mtWarning,MbYesNoCancel,0) of
      MrYes:SaveBtn.Click;
      MrCancel:CanClose:=False;
    end;
  end;
end;

procedure TFrmLKBX.FormCreate(Sender: TObject);
begin
  BillType := LKEdit;
end;

procedure TFrmLKBX.FormResize(Sender: TObject);
begin
  SetQsPnlPosttion;    //设置签审面板的位置
end;

procedure TFrmLKBX.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild then Action:=caFree;
end;

procedure TFrmLKBX.LKBXAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmLKBX.LKBXNewRecord(DataSet: TDataSet);
begin
  With DataSet Do begin
    If RecordCount>0 then begin
      Cancel;
      First;
      Edit;
      Exit;
    end;
    Edit;
    SampleData(DataSet,'报销单号',OpenNO);
    SampleData(DataSet,'日期',Date,True);
    SampleData(DataSet,'所属公司',PGSDM);
    SampleData(DataSet,'部门名称',Pbmmc);
    SampleData(DataSet,'业务员名称',PuserName);
    SampleData(DataSet,'录入员',PuserName);
    SampleData(DataSet,'使用人员',PUseMans);
    SampleData(DataSet,'支付币别','RMB');
    SampleData(DataSet,'浮动汇率',1);  //获取外币的汇率    //GetUSDHL('USD')
  end;
end;

procedure TFrmLKBX.LKDWBoxPropertiesButtonClick(Sender: TObject);
var
  KHMC:string;
begin
  KHMC := MySelClient('客户名称',2);
  if KHMC='' then Exit;
  SampleData(LKBX,'领款单位',KHMC);
  ValidKHJC(KHMC);
end;

procedure TFrmLKBX.FormShow(Sender: TObject);
begin
  FreshComboBox(ZFFSBox.Properties.Items, 'F_支付方式表', '支付方式');
  SetLockBtnStatus;   //设置审批按钮的状态
  if IsManager or IsAdmin then
    Self.PopupMenu:=PopupMenu1;
end;

procedure TFrmLKBX.FreshSPInfo;  //刷新审批信息
begin
  if GetBB(LKBX,'提交')=True then begin

  end else begin

  end;
  sBar.Panels[1].Text := IIF(GetBB(LKBX,'提交'),'已提交','未提交');

  sBar.Panels[3].Text := IIF(GetBB(LKBX,'总经理审批'),'已审','未审');
  sBar.Panels[4].Text := GetSS(LKBX,'总经理签名');
  sBar.Panels[5].Text := IIF(GetBB(LKBX,'总经理审批'),GetSS(LKBX,'总经理日期'),'');

  sBar.Panels[7].Text := IIF(GetBB(LKBX,'经理审批'),'已审','未审');
  sBar.Panels[8].Text := GetSS(LKBX,'经理签名');
  sBar.Panels[9].Text := IIF(GetBB(LKBX,'经理审批'),GetSS(LKBX,'经理日期'),'');

  sBar.Panels[11].Text := IIF(GetBB(LKBX,'财务审批'),'已审','未审');
  sBar.Panels[12].Text := GetSS(LKBX,'财务签名');
  sBar.Panels[9].Text := IIF(GetBB(LKBX,'财务审批'),GetSS(LKBX,'财务日期'),'');

  if GetBB(LKBX,'总经理审批') or GetBB(LKBX,'经理审批')
     or GetBB(LKBX,'财务审批') then Begin
    QSInfoPnl.ShowPnlCenter();
    if QsJLPnl.Visible or QsZJLPnl.Visible or QsCWPnl.Visible then begin
      QSInfoPnl.Top := QsJLPnl.Top - QSInfoPnl.Height - 8;
    end;
  End;

end;

procedure TFrmLKBX.KHJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KHJC:string;
begin
  KHJC := MySelClient('客户简称',2);
  if KHJC='' then Exit;
  ValidKHJC(KHJC);
end;

procedure TFrmLKBX.KHJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KHJC:string;
begin
  KHJC := VarToStr(DisplayValue);
  if KHJC='' then Exit;
  if FldValueExist('客户表','客户简称',KHJC)=False then begin
    ErrorText := '客户简称不存在!';
    Error := True;
    Exit;
  end;
  ValidKHJC(KHJC);
end;

procedure TFrmLKBX.LockBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  SPFld,QMFld,RQFld:string;
begin
  if Modi then begin
    MessageDlg('要审批，请先保存数据！',mtWarning,[mbOK],0);
    Abort;
    Exit;
  end;
  case (Sender as TBitBtn).Tag of
    99: begin
      SPFld := '经理审批';
      QMFld := '经理签名';
      RQFld := '经理日期';
    end;
    100: begin
      SPFld := '总经理审批';
      QMFld := '总经理签名';
      RQFld := '总经理日期';
    end;
    101: begin
      SPFld := '财务审批';
      QMFld := '财务签名';
      RQFld := '财务日期';
    end;
    else begin
      MessageDlg('未知的审批类型，请先联系系统管理员！',mtWarning,[mbOK],0);
      Abort;
      Exit;
    end;
  end;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Update 领款报销 ';
  Qry.SQL.Add(' set '+SPFld+'=1,');
  Qry.SQL.Add('     '+QMFld+'='+addyh(PuserName)+',');
  Qry.SQL.Add('     '+RQFld+'=GetDate()');
  Qry.SQL.Add(' Where 报销单号='+addYH(OpenNO));
  MsgPnl.ShowPnlCenter;
  try
    try
      Qry.ExecSQL;
      SampleData(LKBX,SPFld,True);
      SampleData(LKBX,QMFld,PuserName);
      SampleData(LKBX,RQFld,Date,True);
      Modi:=False;
      if Assigned(LinkTbl) and LinkTbl.Active and (LinkTbl.FindField('报销单号')<>nil) then begin
        if LinkTbl.Locate('报销单号',OpenNO,[])=False then begin
          LinkTbl.Append;
        end;
        CopyRecord(LKBX,LinkTbl);
      end;
      FreshSPInfo;  //刷新审批信息
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmLKBX.Mnu31Click(Sender: TObject);
var
  Buf: String[250];
  Pbuf: Pchar;
  ss,sPath,sFile:string;
  Qry:TADOQuery;
begin
  if attListBox.ItemIndex=-1 then Exit;
  ss:=attListBox.Items[attListBox.ItemIndex];
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 领款报销附件 ';
  Qry.SQL.Add('Where 报销单号='+addYH(OpenNo));
  Qry.SQL.Add('and 文件名='+addYH(ss));
  PBuf := @buf;
  GetTempPath(250, Pbuf);
  sPath := String(PBuf);
  sPath := Trim(sPath);
  If Copy(sPath, Length(sPath), 1) <> '\' Then
    sPath := sPath + '\';
  try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      sFile:=sPath+ss;
      TBlobField(Qry.FieldByName('文件内容')).SaveToFile(sFile);
      if FileExists(sFile) then begin
        ShellExecute(handle,'open',PAnsiChar(sFile),nil,nil,SW_ShowNormal);
      end;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmLKBX.Mnu32Click(Sender: TObject);
var
  ss,sFile:string;
  Qry:TADOQuery;
begin
  if attListBox.ItemIndex=-1 then Exit;
  ss:=attListBox.Items[attListBox.ItemIndex];
  if SaveDialog1.Execute then begin
    sFile:=SaveDialog1.FileName;
    Qry:=TADOQuery.Create(Self);
    Qry.Connection:=SvData.ADOC;
    Qry.SQL.Text:='Select * From 领款报销附件 ';
    Qry.SQL.Add('Where 报销单号='+addYH(OpenNo));
    Qry.SQL.Add('and 文件名='+addYH(ss));
    try
      Qry.Open;
      if Qry.RecordCount>0 then begin
        TBlobField(Qry.FieldByName('文件内容')).SaveToFile(sFile);
        if FileExists(sFile) then begin
          ShowMessage('保存为文件:'+sFile+' 成功!');
        end;
      end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmLKBX.addattMnuClick(Sender: TObject);
var
  Idx:Integer;
  sFile,aFile:string;
  Qry:TADOQuery;
begin
  if Trim(OpenNo)='' then begin
    ShowMessage('请先确定合同号码!');
    Exit;
  end;
  if OpenDialog1.Execute then begin
    if (MyGetFileSize(OpenDialog1.FileName)/1024)>300 then begin
      Messagedlg('附件文件大小不能大于300K',mtWarning,[mbOk],0);
      Exit;
    end;

    Qry:=TADOQuery.Create(Self);
    Qry.Connection:=SvData.ADOC;
    Qry.LockType:=ltBatchOptimistic;
    Qry.SQL.Text:='Select * From 领款报销附件 ';
    Qry.SQL.Add('Where 报销单号='+addYH(OpenNo));
    try
    Qry.Open;
    for Idx:=0 to OpenDialog1.Files.Count-1 do begin
      sFile:=OpenDialog1.Files.Strings[Idx];
      aFile:=ExtractFileName(sFile);
      Qry.Append;
      SampleData(Qry,'报销单号',OpenNo);
      SampleData(Qry,'文件名',aFile);
      TBlobField(Qry.FieldByName('文件内容')).LoadFromFile(sFile);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      attListBox.Items.Add(aFile);
    end;
    try
      SvData.ADOC.BeginTrans;
      Qry.UpdateBatch();
      SvData.ADOC.CommitTrans;
      AttMx.Close;
      AttMx.Open;
    except
      SvData.ADOC.RollbackTrans;
      ShowADOCError();
    end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmLKBX.delattmnuClick(Sender: TObject);
var
  ss:string;
  Qry:TADOQuery;
begin
  if attListBox.ItemIndex=-1 then Exit;
  ss:=attListBox.Items[attListBox.ItemIndex];
  if MessageDlg('您确实想删除附件['+ss+']吗?注意:删除不能恢复!',mtWarning,[mbYes,mbCancel],0)<>mrYes then Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='DELETE From 领款报销附件 ';
  Qry.SQL.Add('Where 报销单号='+addYH(OpenNo));
  Qry.SQL.Add('and 文件名='+addYH(ss));
  try
    try
      Qry.ExecSQL;
      attListBox.Items.Delete(attListBox.ItemIndex);
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmLKBX.UnLockBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  SPFld,QMFld,RQFld:string;
begin
  if Modi then begin
    MessageDlg('要审批，请先保存数据！',mtWarning,[mbOK],0);
    Abort;
    Exit;
  end;
  case (Sender as TBitBtn).Tag of
    99: begin
      SPFld := '经理审批';
      QMFld := '经理签名';
      RQFld := '经理日期';
    end;
    100: begin
      SPFld := '总经理审批';
      QMFld := '总经理签名';
      RQFld := '总经理日期';
    end;
    101: begin
      SPFld := '财务审批';
      QMFld := '财务签名';
      RQFld := '财务日期';
    end;
    else begin
      MessageDlg('未知的审批类型，请先联系系统管理员！',mtWarning,[mbOK],0);
      Abort;
      Exit;
    end;
  end;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Update 领款报销 ';
  Qry.SQL.Add(' set '+SPFld+'=0,');
  Qry.SQL.Add('     '+QMFld+'='+addyh('否定->'+PuserName)+',');
  Qry.SQL.Add('     '+RQFld+'=GetDate()');
  Qry.SQL.Add(' Where 报销单号='+addYH(OpenNO));
  MsgPnl.ShowPnlCenter;
  try
    try
      Qry.ExecSQL;
      SampleData(LKBX,SPFld,False);
      SampleData(LKBX,QMFld,'否定->'+PuserName);
      SampleData(LKBX,RQFld,Date,True);
      Modi:=False;
      if Assigned(LinkTbl) and LinkTbl.Active and (LinkTbl.FindField('报销单号')<>nil) then begin
        if LinkTbl.Locate('报销单号',OpenNO,[])=False then begin
          LinkTbl.Append;
        end;
        CopyRecord(LKBX,LinkTbl);
      end;
      FreshSPInfo;  //刷新审批信息
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmLKBX.ValidDDH(DDH: String);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select Hdr.订单号,Hdr.客户简称,ISNULL(Dtl.客户名称,Hdr.客户简称) as 领款单位 ');
    Qry.SQL.Add('  From 订单号表 Hdr ');
    Qry.SQL.Add('  Left Join 客户表 Dtl on Hdr.客户简称=Dtl.客户简称 ');
    Qry.SQL.Add('Where 订单号='+ AddYH(DDH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,LKBX);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmLKBX.ValidKHJC(KHJC: String);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add(' Select 客户简称,客户名称 as 领款单位,开户银行 as 支付银行,银行帐号 as 银行账号 ');
    Qry.SQL.Add('  FROM 客户表 ');
    Qry.SQL.Add('  WHERE (客户简称='+ AddYH(KHJC)+' OR 客户名称='+ AddYH(KHJC)+') ');
    Qry.SQL.Add('  UNION ALL ');
    Qry.SQL.Add('  Select 简称 as 客户简称,货代名称 as 领款单位,开户银行 as 支付银行,银行帐号 as 银行账号 ');
    Qry.SQL.Add('  FROM F_贷代公司 ');
    Qry.SQL.Add('  WHERE (简称='+ AddYH(KHJC)+' OR 货代名称='+ AddYH(KHJC)+') ');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,LKBX);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmLKBX.ZFJEBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  JE:Double;
begin
  JE := VariantAsNumber(DisplayValue);
  SampleData(LKBX,'支付金额',JE,2);
  if LKBXMx.RecordCount=0 then begin
    AppRecBtn.Click;
  end;
end;

procedure TFrmLKBX.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := False;
  FreshComboBox(ZyBox.Properties.LookupItems, '领款报销', '摘要');
  FreshComboBox(ZfyhBox.Properties.Items, 'F_开户银行', '银行名称');
  FreshComboBox(JbrBox.Properties.Items, '用户表', '姓名');
  FreshComboBox(BBBox.Properties.Items,'F_外币汇率表','简写');
  LBRBox.Properties.Items.Assign(JbrBox.Properties.Items);
end;

procedure TFrmLKBX.AppRecBtnClick(Sender: TObject);
var
  ZJE,MxJE,YE:Double;  //支付金额
begin
  ZJE := GetFF(LKBX,'支付金额');
  MxJE :=0 ;
  try
    LKBXMx.DisableControls;
    LKBXMx.First;
    while not LKBXMx.Eof do begin
      MxJE := MxJE + GetFF(LKBXMx,'金额');
      LKBXMx.Next;
    end;
    LKBXMx.First;
    YE := ZJE - MxJE;
    LKBXMx.Append;
    SampleData(LKBXMx,'项目','--付款--');
    SampleData(LKBXMx,'金额',YE,2);
    SampleData(LKBXMx,'报销单号',OpenNO);
    if LKBXMx.State in [dsInsert,dsEdit] then LKBXMx.Post;
  finally
    LKBXMx.EnableControls;
  end;
  
end;

procedure TFrmLKBX.attListBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=#13 then begin
    if attListBox.ItemIndex=-1 then Exit;
    Mnu31.Click;
  end;
end;

procedure TFrmLKBX.attListBoxMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    Mnu31.Click;
  end;
end;

procedure TFrmLKBX.LKBXAfterOpen(DataSet: TDataSet);
begin
  Modi:=False;
  FreshSPInfo;  //刷新审批信息
  if IsCwMan then begin
    BoxSFYF.Enabled := True;
    BoxSFYF.Properties.ReadOnly := False;
    SJFKRQBox.Enabled := True;
    SJFKRQBox.Properties.ReadOnly := False;
    SJFKRQBox.Style.Color := clWhite;
  end;
end;

procedure TFrmLKBX.LKBXMxAfterDelete(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmLKBX.LKBXMxNewRecord(DataSet: TDataSet);
var
  sXH:string;
begin
  sXH := GetNext_XHNO(LKBXMx);
  With DataSet Do begin
    SampleData(DataSet,'报销单号',OpenNO);
    SampleData(DataSet,'序号',sXH);
  end;
end;

procedure TFrmLKBX.SetBillType(Value: TLKBillType);
begin
  case Value of
    LKEdit: begin
              QsJLPnl.Visible := False;
              QsZJLPnl.Visible := False;
            end;
    LKSP  : begin
              SetColor(Self,False);
              QsJLPnl.Visible := False;
              QsZJLPnl.Visible := False;
              SetQsPnlPosttion;  //设置签审面板的位置
            end;
  end;
  if FBillType=Value then Exit;
  FBillType := Value;
end;

procedure TFrmLKBX.SetLockBtnStatus;   //设置审批按钮的状态
begin

end;

procedure TFrmLKBX.SetMnuClick(Sender: TObject);
begin
  SetMustFld('领款报销');
end;

end.
