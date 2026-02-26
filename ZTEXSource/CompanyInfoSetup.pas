Unit CompanyInfoSetup;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, ADODB, StdCtrls, Mask, DBCtrls, ExtCtrls, Grids, DBGridEh, Buttons,
  ComCtrls, fcLabel, DBSearch, Menus, AutoPnl, Pgt_controls, PgtPanel,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxContainer, cxImage, cxDBEdit, cxTextEdit, cxMemo;

Type
  TFrmCompanyInfo = Class(TForm)
    cdsList: TADOQuery;
    cdsCorp: TADOQuery;
    dsCorp: TDataSource;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    PopupMenu1: TPopupMenu;
    snMnu: TMenuItem;
    AutoPanel1: TAutoPanel;
    SBSave: TSpeedButton;
    SBExit: TSpeedButton;
    SBNew: TSpeedButton;
    SBDel: TSpeedButton;
    SBNext: TSpeedButton;
    SBPrior: TSpeedButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1JM: TcxGridDBColumn;
    View1JC: TcxGridDBColumn;
    View1ZWMC: TcxGridDBColumn;
    View1YWMC: TcxGridDBColumn;
    View1ZWDZ: TcxGridDBColumn;
    View1HGDM: TcxGridDBColumn;
    View1FRDB: TcxGridDBColumn;
    View1ZJL: TcxGridDBColumn;
    View1BC: TcxGridDBColumn;
    View1MR: TcxGridDBColumn;
    ScrollBox1: TScrollBox;
    AutoPanel3: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    lblSN: TLabel;
    Label23: TLabel;
    Label14: TLabel;
    DBEdit1: TcxDBTextEdit;
    DBEdit2: TcxDBTextEdit;
    DBEdit3: TcxDBTextEdit;
    DBEdit4: TcxDBTextEdit;
    DBEdit5: TcxDBTextEdit;
    DBEdit6: TcxDBTextEdit;
    DBEdit7: TcxDBTextEdit;
    DBEdit8: TcxDBTextEdit;
    DBEdit9: TcxDBTextEdit;
    DBEdit10: TcxDBTextEdit;
    DBEdit11: TcxDBTextEdit;
    DBEdit12: TcxDBTextEdit;
    DBEdit13: TcxDBTextEdit;
    DBEdit14: TcxDBTextEdit;
    DBEdit15: TcxDBTextEdit;
    DBEdit16: TcxDBTextEdit;
    DBEdit18: TcxDBTextEdit;
    DBEdit19: TcxDBTextEdit;
    DBEdit20: TcxDBTextEdit;
    SNBox: TcxDBTextEdit;
    DBEdit22: TcxDBTextEdit;
    DBEdit23: TcxDBTextEdit;
    Label24: TLabel;
    cxDBImage1: TcxDBImage;
    Label25: TLabel;
    cxDBImage2: TcxDBImage;
    Label26: TLabel;
    cxDBImage3: TcxDBImage;
    Label27: TLabel;
    DBEdit24: TcxDBTextEdit;
    Label28: TLabel;
    DBEdit25: TcxDBTextEdit;
    PgtPanel1: TPgtPanel;
    DBMemo1: TcxDBMemo;
    PgtPanel2: TPgtPanel;
    DBMemo2: TcxDBMemo;
    lbl1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    lbl2: TLabel;
    cxDBImage4: TcxDBImage;
    N1: TMenuItem;
    DefMnu: TMenuItem;
    tmrOpen: TTimer;
    dsList: TDataSource;
    N2: TMenuItem;
    BCMnu: TMenuItem;
    MsgPnl: TAutoPanel;
    Procedure SBExitClick(Sender: TObject);
    Procedure SBSaveClick(Sender: TObject);
    Procedure SBNewMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure SBDelMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure SBSaveMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure SBExitMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure DBEdit1KeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure SBPriorMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure SBNextMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    Procedure PgtPanel1Button1Click(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure DBMemo1KeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure DBGridEh1DblClick(Sender: TObject);
    procedure PgtPanel2Button1Click(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure cdsCorpAfterEdit(DataSet: TDataSet);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure snMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure DefMnuClick(Sender: TObject);
    procedure tmrOpenTimer(Sender: TObject);
    procedure BCMnuClick(Sender: TObject);
    procedure SBDelClick(Sender: TObject);
    procedure SBNewClick(Sender: TObject);
    procedure SBPriorClick(Sender: TObject);
    procedure SBNextClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
  Private
    { Private declarations }
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);

    procedure OpenDataList;  //打开公司列表
    procedure OpenDataEdit(edtID:string='');  //打开某ID的公司详细数据以用于编辑
  Public
    { Public declarations }
    property Modi:Boolean read FModi write SetModi;
  End;

Var
  FrmCompanyInfo: TFrmCompanyInfo;

Implementation

Uses Sv_Data, Set_Color, Values, View_Pic, MyPublic;

{$R *.DFM}

Procedure TFrmCompanyInfo.SBExitClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmCompanyInfo.SBSaveClick(Sender: TObject);
Begin
  try
    SvData.ADOC.BeginTrans;
    cdsCorp.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi:=False;
    OpenDataList;  //重新刷新列表 
  except
    SvData.ADOC.RollbackTrans;
  end;
End;

procedure TFrmCompanyInfo.SBNewClick(Sender: TObject);
begin
  if Modi then begin
    case MessageYesNo('数据已经修改，需要保存数据吗？') of
      mrYes:SBSave.Click;
      mrCancel:Exit;
    end;
  end;
  OpenDataEdit(); //打开新的空数据 
end;

Procedure TFrmCompanyInfo.SBNewMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBNew.Font.Style := [fsBold];
End;

procedure TFrmCompanyInfo.SBDelClick(Sender: TObject);
var
  sID:string;
begin
  sID:=IntToStr(GetII(cdsCorp,'ID'));
  if sID='' then sID:='0';
  DSQL.Text:=Format('DELETE FROM 公司名称 WHERE ID=%s ',[sID]);
  RunSQL(DSQL);
  OpenDataEdit();  //重新打开新的数据
end;

Procedure TFrmCompanyInfo.SBDelMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBDel.Font.Style := [fsBold];
End;

Procedure TFrmCompanyInfo.SBSaveMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBSave.Font.Style := [fsBold];
End;

procedure TFrmCompanyInfo.SetModi(const Value: Boolean);
begin
  if FModi<>Value then begin
    FModi:=Value;
  end;
  if (Value=False) and cdsCorp.Active then begin
    if cdsCorp.State in [dsInsert,dsEdit] then cdsCorp.Post;
  end;
  SBSave.Enabled := Value;
end;

procedure TFrmCompanyInfo.snMnuClick(Sender: TObject);
begin
  if snMnu.Checked=False then begin //如果不是显示注册码状态
    lblSN.Caption := '注册码:';     // 电传代码:
    SNBox.DataBinding.DataField := 'REG';
    lblSN.Font.Color := clBlue;
  end else begin
    lblSN.Caption := '电传代码:';     // 电传代码:
    SNBox.DataBinding.DataField := '电传代码';
  end;
end;

procedure TFrmCompanyInfo.tmrOpenTimer(Sender: TObject);
begin
  tmrOpen.Enabled := False;
  PageControl1.ActivePageIndex := 0 ;
  OpenDataList;  //打开公司列表 
end;

Procedure TFrmCompanyInfo.SBExitMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBExit.Font.Style := [fsBold];
End;

Procedure TFrmCompanyInfo.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Var
  ResultAnswer: integer;
Begin
  If Modi Then Begin
    ResultAnswer := application.MessageBox(pchar('是否保存对公司信息的修改?'), Pchar('公司信息'), MB_YESNOCANCEL + MB_ICONQUESTION);
    Case ResultAnswer Of
      IDNo: Action := cafree;
      IDYes: Begin
          SBSave.Click;
          Action := caFree;
        End;
      IDCancel: Action := caNone;
    End;
  End
  Else
    Action := caFree;
End;

Procedure TFrmCompanyInfo.DBEdit1KeyDown(Sender: TObject; Var Key: Word;
  Shift: TShiftState);
Begin
  SBSave.Enabled := true And AllowEdit ;    //允许点击编辑按钮;
End;

Procedure TFrmCompanyInfo.FormMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBNew.Font.Style := [];
  SBDel.Font.Style := [];
  SBSave.Font.Style := [];
  SBExit.Font.Style := [];
  SBPrior.Font.Style := [];
  SBNext.Font.Style := [];
End;

procedure TFrmCompanyInfo.OpenDataEdit(edtID: string='');  //打开某ID的公司详细数据以用于编辑
begin
  try
    MsgPnl.ShowPnlCenter();
    LockWindowUpdate(Handle);
    if StrToIntDef(edtID,0)=0 then edtID:='0';
    if cdsCorp.Active then cdsCorp.Close;
    cdsCorp.SQL.Text := Format('SELECT * FROM 公司名称 WHERE ID=%s ',[edtID]);
    try
      cdsCorp.Open;
      if cdsCorp.IsEmpty then cdsCorp.Append;
      Modi := False;
    except
      MsgPnl.HidePnl;
      CopyTo(cdsCorp.SQL.Text);
      ShowADOCError();
    end;
  finally
    LockWindowUpdate(0);
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmCompanyInfo.OpenDataList;   //打开公司列表 
var
  sID:string;
begin
  try
    MsgPnl.ShowPnlCenter();
    sID:='';
    if cdsList.Active then begin
      sID:=GetSS(cdsList,'ID');
      cdsList.Close;
    end;
    try
      cdsList.Open;
      cdsList.First;
      if sID<>'' then begin
        if cdsList.Locate('ID',sID,[])=False then cdsList.First;
      end;
      Modi:=False;
    except
      MsgPnl.HidePnl;
      CopyTo(cdsList.SQL.Text);
      ShowADOCError();
    end;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmCompanyInfo.SBPriorClick(Sender: TObject);
var
  sID:string;
begin
  if cdsList.Active=False then Exit;
  if not cdsList.Bof then cdsList.Prior
  else begin
    cdsList.First;
    Exit;
  end;
  sID := IntToStr(GetII(cdsList,'ID'));
  if Modi then SBSave.Click;
  OpenDataEdit(sID);
end;

Procedure TFrmCompanyInfo.SBPriorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBPrior.Font.Style := [fsBold];
End;

procedure TFrmCompanyInfo.SBNextClick(Sender: TObject);
var
  sID:string;
begin
  if cdsList.Active=False then Exit;
  if not cdsList.Eof then cdsList.Next
  else begin
    cdsList.Last;
    Exit;
  end;
  sID := IntToStr(GetII(cdsList,'ID'));
  if Modi then SBSave.Click;
  OpenDataEdit(sID);
end;

Procedure TFrmCompanyInfo.SBNextMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
Begin
  SBNext.Font.Style := [fsBold];
End;

procedure TFrmCompanyInfo.PageControl1Change(Sender: TObject);
var
  sID:string;
begin
  if cdsList.Active=False then Exit;

  if PageControl1.ActivePageIndex=1 then begin
    sID := IntToStr(GetII(cdsList,'ID'));
    if cdsCorp.Active then begin
      if GetSS(cdsCorp,'ID')=sID then Exit;  //如果数据已经打开 
    end;
    if Modi then SBSave.Click;
    OpenDataEdit(sID);
  end;
end;

Procedure TFrmCompanyInfo.PgtPanel1Button1Click(Sender: TObject);
Var
  s: String;
Begin
  If Not AllowEdit Then Exit;    //允许点击编辑按钮
  With cdsCorp Do Begin
    s := Trim(FieldByName('受益人资料').AsString);
    If s <> '' Then Begin
      If MessageDlg('重新生成格式将清除原有的爱益人资料,确实要操作吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then Exit;
    End;
    s := 'Beneficiary:' + Trim(FieldByName('英文名称').AsString) + #13#10;
    S := S + 'Address:' + Trim(FieldByName('英文地址').AsString) + #13#10;
    S := S + 'BANKER:' + Trim(FieldByName('开户银行').AsString) + #13#10;
    S := S + 'Address:' + Trim(FieldByName('开户行地址').AsString) + #13#10;
    S := S + 'A/C Number:' + Trim(FieldByName('国内帐号').AsString) + #13#10;
    S := S + 'SWIFT NUMBER:' + Trim(FieldByName('电传代码').AsString);
    Edit;
    FieldByName('受益人资料').AsString := S;
    SBSave.Enabled := true;
  End;

End;

Procedure TFrmCompanyInfo.FormDestroy(Sender: TObject);
Var
  OldId: String;
Begin
  If Assigned(SvData) And Assigned(SvData.GsMc) And SvData.GsMc.Active Then Begin
    OldId := InttoStr(SvData.GsMc.FieldByName('ID').AsInteger);
    SvData.GsMc.Close;
    SvData.GsMc.Open;
    If Not SvData.GsMc.Locate('ID', OldId, []) Then
      SvData.GsMc.First;
  End;
End;

Procedure TFrmCompanyInfo.DBMemo1KeyDown(Sender: TObject; Var Key: Word;
  Shift: TShiftState);
Begin
  SBSave.Enabled := true And AllowEdit ;    //允许点击编辑按钮;
End;

procedure TFrmCompanyInfo.DefMnuClick(Sender: TObject);
var
  sJc,sMsg:string;
begin
  sJc:=GetSS(cdsList,'简称');
  if sJc='' then begin
    MessageError('失败！不允许公司简称为空的公司设为默认公司！');
    Exit;
  end;
  sMsg:=Format('确认要将"%s"设为默认的公司吗？',[sJc]);
  if MessageYesCancel(sMsg,mbYes)<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Add('UPDATE 公司名称 ');
  DSQL.Add(Format('SET 默认=CASE WHEN 简称=''%s'' THEN 1 ELSE 0 END ',[sJc]));
  RunSQL(DSQL);
  OpenDataList;
  MessageInformation('设置成功！');
end;

Procedure TFrmCompanyInfo.DBGridEh1DblClick(Sender: TObject);
Begin
  PageControl1.ActivePageIndex := 0;
End;

procedure TFrmCompanyInfo.PgtPanel2Button1Click(Sender: TObject);
Var
  s: String;
Begin
  If Not AllowEdit Then Exit;    //允许点击编辑按钮
  With cdsCorp Do Begin
    s := Trim(FieldByName('受益人2').AsString);
    If s <> '' Then Begin
      If MessageDlg('重新生成格式将清除原有的爱益人资料,确实要操作吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then Exit;
    End;
    s := 'Beneficiary:' + Trim(FieldByName('英文名称').AsString) + #13#10;
    S := S + 'Address:' + Trim(FieldByName('英文地址').AsString) + #13#10;
    S := S + 'BANKER:' + Trim(FieldByName('开户银行').AsString) + #13#10;
    S := S + 'Address:' + Trim(FieldByName('开户行地址').AsString) + #13#10;
    S := S + 'A/C Number:' + Trim(FieldByName('国内帐号').AsString) + #13#10;
    S := S + 'SWIFT NUMBER:' + Trim(FieldByName('电传代码').AsString);
    Edit;
    FieldByName('受益人2').AsString := S;
    SBSave.Enabled := true;
  End;

end;

procedure TFrmCompanyInfo.PopupMenu1Popup(Sender: TObject);
begin
  DefMnu.Enabled := PageControl1.ActivePageIndex=0;
  BCMnu.Enabled := PageControl1.ActivePageIndex=0;
  snMnu.Enabled := PageControl1.ActivePageIndex=1;
  
  snMnu.Checked := SameText('REG',SNBox.DataBinding.DataField);
end;

procedure TFrmCompanyInfo.View1DblClick(Sender: TObject);
var
  sID:string;
begin
  if cdsList.Active=False then Exit;
  PageControl1.ActivePageIndex := 1 ;
  sID := IntToStr(GetII(cdsList,'ID'));
  OpenDataEdit(sID);
end;

procedure TFrmCompanyInfo.BCMnuClick(Sender: TObject);
var
  sJc,sMsg:string;
begin
  sJc:=GetSS(cdsList,'简称');
  if sJc='' then begin
    MessageError('失败！不允许公司简称为空的公司设为版权公司！');
    Exit;
  end;
  sMsg:=Format('确认要将"%s"设为版权公司吗？',[sJc]);
  if MessageYesCancel(sMsg,mbYes)<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Add('UPDATE 公司名称 ');
  DSQL.Add(Format('SET 版权=CASE WHEN 简称=''%s'' THEN 1 ELSE 0 END ',[sJc]));
  RunSQL(DSQL);
  OpenDataList;
  MessageInformation('设置成功！');
end;

procedure TFrmCompanyInfo.cxDBImage1DblClick(Sender: TObject);
begin
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmCompanyInfo.cdsCorpAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

End.

