unit Emplo_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, Menus, cxLookAndFeelPainters, cxButtons,
  StdCtrls, Buttons, AutoPnl, jpeg, DB, ADODB, cxControls, cxContainer, cxEdit,
  cxImage, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit,
  cxGraphics, cxMemo, cxCurrencyEdit, ComCtrls, cxListView, ShellAPI, AutoGrpBox;

type
  TFrmEmploEdt = class(TFrmBase)
    PnlButtom: TAutoPanel;
    NewBtn: TcxButton;
    SaveBtn: TcxButton;
    SaveAsBtn: TcxButton;
    DelBtn: TcxButton;
    PrintBtn: TcxButton;
    ExitBtn: TcxButton;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    PnlDel: TAutoPanel;
    ScrollBox1: TScrollBox;
    BackImg: TImage;
    cxDBImage1: TcxDBImage;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBComboBox1: TcxDBComboBox;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit12: TcxDBTextEdit;
    cxDBTextEdit13: TcxDBTextEdit;
    cxDBTextEdit14: TcxDBTextEdit;
    cxDBTextEdit15: TcxDBTextEdit;
    cxDBTextEdit16: TcxDBTextEdit;
    cxDBTextEdit17: TcxDBTextEdit;
    cxDBTextEdit18: TcxDBTextEdit;
    cxDBTextEdit19: TcxDBTextEdit;
    cxDBTextEdit20: TcxDBTextEdit;
    cxDBTextEdit21: TcxDBTextEdit;
    cxDBTextEdit22: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    cxDBTextEdit23: TcxDBTextEdit;
    cxDBTextEdit24: TcxDBTextEdit;
    cxDBTextEdit25: TcxDBTextEdit;
    cxDBTextEdit26: TcxDBTextEdit;
    cxDBTextEdit27: TcxDBTextEdit;
    cxDBTextEdit28: TcxDBTextEdit;
    cxDBTextEdit29: TcxDBTextEdit;
    cxDBTextEdit30: TcxDBTextEdit;
    cxDBTextEdit31: TcxDBTextEdit;
    cxDBTextEdit32: TcxDBTextEdit;
    cxDBTextEdit33: TcxDBTextEdit;
    cxDBTextEdit34: TcxDBTextEdit;
    cxDBTextEdit35: TcxDBTextEdit;
    cxDBTextEdit36: TcxDBTextEdit;
    cxDBTextEdit37: TcxDBTextEdit;
    cxDBTextEdit38: TcxDBTextEdit;
    cxDBTextEdit39: TcxDBTextEdit;
    cxDBTextEdit40: TcxDBTextEdit;
    cxDBTextEdit41: TcxDBTextEdit;
    cxDBTextEdit42: TcxDBTextEdit;
    cxDBTextEdit43: TcxDBTextEdit;
    cxDBTextEdit44: TcxDBTextEdit;
    cxDBTextEdit45: TcxDBTextEdit;
    cxDBTextEdit46: TcxDBTextEdit;
    cxDBTextEdit47: TcxDBTextEdit;
    cxDBTextEdit48: TcxDBTextEdit;
    cxDBMemo2: TcxDBMemo;
    cxDBComboBox2: TcxDBComboBox;
    ZGXLBox: TcxDBComboBox;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBComboBox4: TcxDBComboBox;
    SSGSBox: TcxDBComboBox;
    SSBMBox: TcxDBComboBox;
    BoxYGBH: TcxDBTextEdit;
    JBGZBox: TcxDBCurrencyEdit;
    boxGWJB: TcxDBComboBox;
    GrpBox1: TAutoGrpBox;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    lstBox1: TListBox;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure BackImgMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BackImgMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BackImgMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure NewBtnClick(Sender: TObject);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure ExitBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure SSGSBoxPropertiesCloseUp(Sender: TObject);
    procedure SSGSBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxYGBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure lstBox1DblClick(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
  private
    { Private declarations }
    MainTbl:string;
    KeyFld:string;
    FModi:Boolean;
    FisNew:Boolean;

    MX,MY:Integer;
    isMDown:Boolean;
    procedure SetModi(const Value:Boolean);
    procedure SetisNew(Const Value:Boolean);
    procedure OpenData(aOpenNO:string);
    procedure CenterControl;  //将控件水平置中
    procedure FreshDelState;  //刷新删除状态
    procedure ReOpenLinkTbl;  //刷新主表数据
    procedure FreshBMItems(gsJc:string='');  //根据公司简称刷新部门名称
  public
    { Public declarations }
    OpenNO:String;
    OnlyVIew:Boolean;
    LinkTbl:TDataSet;
    property Modi:Boolean read FModi write SetModi;
    property isNew:Boolean read FisNew write SetisNew;
  end;

procedure OpenEmploEdit(sOpenNo:string;ALinkTbl: TDataSet = Nil; OnLyView: Boolean = False);

var
  FrmEmploEdt: TFrmEmploEdt;

implementation

uses Sv_Data, MyPublic, Values, DsetOpr, PreviewForm, uAttach;

{$R *.dfm}

procedure OpenEmploEdit(sOpenNo:string;ALinkTbl: TDataSet = Nil; OnLyView: Boolean = False);
begin
  FrmEmploEdt := TFrmEmploEdt.Create(Application.MainForm);
  FrmEmploEdt.OpenNo := sOpenNO;
  FrmEmploEdt.OnLyView := OnLyView;
  FrmEmploEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmEmploEdt, Application.MainForm);
end;

procedure TFrmEmploEdt.BackImgMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Button<>mbLeft then Exit;
  Screen.Cursor := crDrag;
  MX := X ;
  MY := Y ;
  isMDown := True;
end;

procedure TFrmEmploEdt.BackImgMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  if isMDown=False then Exit;
//  if ScrollBox1.VertScrollBar.Position =0 then Exit;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - Y + MY ;

end;

procedure TFrmEmploEdt.BackImgMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  isMDown := False;
  Screen.Cursor := crDefault;
end;

procedure TFrmEmploEdt.BoxYGBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sBH,sID:string;
begin
  inherited;
  sBH := VarToStr(DisplayValue);
  sID := GetSS(cdsMain,'ID');
  if FldValueExist('Sys员工信息表','编号',sBH,'ID<>'+addYH(sID))=True then begin
    ErrorText := '';
    Error:=True;
    Exit;
  end;
  DsetOpr.SampleData(cdsMain,'编号',sBH);
end;

procedure TFrmEmploEdt.btn1Click(Sender: TObject);
begin
  inherited;
  AddAttachFile(lstBox1,'Sys员工信息表',OpenNO);
end;

procedure TFrmEmploEdt.btn2Click(Sender: TObject);
begin
  inherited;
  DelAttachFile(lstBox1,'Sys员工信息表',OpenNO);
end;

procedure TFrmEmploEdt.btn3Click(Sender: TObject);
begin
  inherited;
  DownAttachFile(lstBox1,'Sys员工信息表',OpenNo,True);
end;

procedure TFrmEmploEdt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmEmploEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshDelState;   //刷新删除状态
end;

procedure TFrmEmploEdt.cdsMainBeforePost(DataSet: TDataSet);
var
  XM,PYM,SysID:string;
begin
  inherited;
  SysID := Trim(GetS(DataSet,'SysID'));
  if SysID='' then begin
    SysID := GetNextSysID(MainTbl,True);
    DsetOpr.SampleData(DataSet,'SysID',SysID);
    OpenNO := SysID;
  end;

  XM := DsetOpr.GetS(DataSet,'姓名');
  PYM := SearchPY(XM);
  DsetOpr.SampleData(DataSet,'拼音码',PYM);
end;

procedure TFrmEmploEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'制表人员',PuserName);
  DsetOpr.SampleData(cdsMain,'制表日期',Date);
end;

procedure TFrmEmploEdt.FormCreate(Sender: TObject);
begin
  MainTbl:='Sys员工信息表';
  KeyFld:='SysID';
  inherited;
  ScrollBox1.VertScrollBar.Position := 0 ;
  ScrollBox1.HorzScrollBar.Position := 0 ;
  BackImg.Left := 0 ;
  BackImg.Top := 0 ;
end;

procedure TFrmEmploEdt.FormMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position + 10 ;
end;

procedure TFrmEmploEdt.FormMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - 10 ;
end;

procedure TFrmEmploEdt.FormResize(Sender: TObject);
begin
  inherited;
  CenterControl;  //将控件水平置中
  PnlButtom.RePostionPnlButton();
end;

procedure TFrmEmploEdt.FormShow(Sender: TObject);
begin
  inherited;
  Self.FormResize(Self);
end;

procedure TFrmEmploEdt.FreshBMItems(gsJc: string);    //根据公司简称刷新部门名称
begin
  if (gsJc='') and cdsMain.Active then gsJc := GetSS(cdsMain,'所属公司');
  if SameText('庄野',gsJc)=True then begin
    FreshComboBox(SSBMBox.Properties.Items,'用户表','部门名称');
  end else begin
    FreshComboBox(SSBMBox.Properties.Items,'F_生产部门','生产部门');
  end;
end;

procedure TFrmEmploEdt.FreshDelState;   //刷新删除状态
var
  isDel:Boolean;
begin
  if cdsMain.Active=False then Exit;
  isDel := DsetOpr.GetB(cdsMain,'删除');
  if isDel then begin
    PnlDel.ShowPnlCenter;
  end else begin
    PnlDel.HidePnl;
  end;
end;

procedure TFrmEmploEdt.NewBtnClick(Sender: TObject);
begin
  inherited;
  if Modi then begin
    case MessageYesCancel('资料已经修改,需要保存数据吗?') of
      mrYes: SaveBtn.Click;
      mrCancel: Exit;
    end;
  end;
  OpenData(''); //新打开数据
end;

procedure TFrmEmploEdt.SaveAsBtnClick(Sender: TObject);
var
  sXM,newSysID:string;
  label abc;
begin
  inherited;
  sXM := DsetOpr.GetS(cdsMain,'姓名');
  abc:
  if InputQuery('另存为','另存为的新的姓名:',sXM)=False then begin
    Exit;
  end;
  if FldValueExist(MainTbl,'姓名',sXM)=True then begin
    MessageError('姓名['+sXM+']已经存在,请重新输入!');
    goto abc;
  end;
  newSysID := GetNextSysID(MainTbl,True);
  if SaveAsData(cdsMain,MainTbl,'SysID',newSysID,'')=True then begin
    FldValueUpdate(MainTbl,'姓名',sXM,'SysID='+addYH(newSysID));  //直接更新姓名
    OpenData(newSysID);
    ReOpenLinkTbl;  //刷新主表数据
  end;
end;

procedure TFrmEmploEdt.SaveBtnClick(Sender: TObject);
var
  SysID:string;
begin
  inherited;
  SysID := Trim(GetS(cdsMain,'SysID'));
  if SysID='' then begin
    SysID := GetNextSysID(MainTbl,True);
    DsetOpr.SampleData(cdsMain,'SysID',SysID);
    OpenNO := SysID;
  end;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  cdsMain.Connection.BeginTrans;
  try
    cdsMain.UpdateBatch();
    cdsMain.Connection.CommitTrans;
    Modi := False;
    isNew := False;
    MessageInformation('恭喜,保存成功!');
    ReOpenLinkTbl;  //刷新主表数据
  except
    cdsMain.Connection.RollbackTrans;
    if SaveAgain(cdsMain)=False then begin
      ShowADOCError();
    end else begin
      Modi := False;
      isNew := False;
      MessageInformation('恭喜,重新保存成功!');
      ReOpenLinkTbl;  //刷新主表数据
    end;
  end;
end;

procedure TFrmEmploEdt.SetisNew(const Value: Boolean);
begin
  SaveAsBtn.Enabled := not Value ;
  if FisNew=Value then Exit;
  FisNew := Value;
end;

procedure TFrmEmploEdt.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmEmploEdt.SSGSBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FreshBMItems(SSGSBox.Text);    //根据公司简称刷新部门名称
end;

procedure TFrmEmploEdt.SSGSBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  FreshBMItems(VarToStr(DisplayValue));    //根据公司简称刷新部门名称
end;

procedure TFrmEmploEdt.OpenData(aOpenNO: string);
begin
  if Trim(aOpenNO)='' then begin
    aOpenNO := GetNextSysID(MainTbl,True);
  end;
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From '+ MainTbl );
  cdsMain.SQL.Add('  Where SysID='+ AddYH(aOpenNO));
  try
    cdsMain.Open;
    isNew := cdsMain.IsEmpty;
    if isNew then begin
      cdsMain.Append;
      DsetOpr.SampleData(cdsMain,'SysID',aOpenNO);
    end;
    OpenNO := aOpenNo;
    Modi := False;
  except
    ShowADOCError();
  end;
end;

procedure TFrmEmploEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshComboBox(SSGSBox.Properties.Items,'公司名称','简称');
  if TblExist('F_岗位级别') then
    FreshComboBox(boxGWJB.Properties.Items,'F_岗位级别','岗位级别');
  OpenData(OpenNO);
  FreshBMItems();    //根据公司简称刷新部门名称
  FreshAttachList(lstBox1,'Sys员工信息表',OpenNO);
end;

procedure TFrmEmploEdt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, vFile, VMail: String;
Begin
  If Modi Then SaveBtn.Click;
  AddPrnTask(MainTbl,OpenNo);
  If cdsMain.Active=False Then Exit;
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  vGsMc := '';
  if cdsMain.FindField('本公司名称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  vCap := GetIniDef('报表', MainTbl+'报表', '', MainTbl);
  vFile := GetIniDef('报表', MainTbl+'文件', '', MainTbl+'.Rmf');
  vMail := '';
  ViewReport(Self, vCap, vFile, vMail, MainTbl, KeyFld, OpenNo,True);
end;

procedure TFrmEmploEdt.ReOpenLinkTbl;  //刷新主表数据
begin
  if Assigned(LinkTbl)=False then Exit;
  LinkTbl.Close;
  LinkTbl.Open;
end;

procedure TFrmEmploEdt.CenterControl;  //将控件水平置中
var
  toLeft,MoveX,Idx:Integer;
  Ctl:TComponent;
begin
  toLeft := (ScrollBox1.Width - BackImg.Width) div 2 ;
  if toLeft<=0 then Exit;
  MoveX := toLeft - BackImg.Left;
  BackImg.Left := toLeft;
  for Idx := 0 to Self.ComponentCount - 1 do begin
    Ctl := Self.Components[Idx];
    if Ctl is TcxCustomEdit then begin
      (Ctl as TcxCustomEdit).Left := (Ctl as TcxCustomEdit).Left + MoveX;
    end;
  end;
  GrpBox1.Left := BackImg.Left + BackImg.Width + 20 ;
end;

procedure TFrmEmploEdt.lstBox1DblClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;

  sFile := DownAttachFile(lstBox1,'Sys员工信息表',OpenNo,True);

  LockWindowUpdate(Self.Handle);
  try
    shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
  finally
    LockWindowUpdate(0);
  end;
  Self.Refresh;
end;

procedure TFrmEmploEdt.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  WarnInfo:string;
begin
  inherited;
  if IsManager then begin
    WarnInfo := '您确实想(彻底)删除['+dsetopr.GetS(cdsMain,'姓名')+']的信息吗?';
    WarnInfo := WarnInfo + #13#13 +'警告:您是系统管理员,将彻底删除该数据!';
  end else begin
    WarnInfo := '确实想删除['+dsetopr.GetS(cdsMain,'姓名')+']的信息吗?';
  end;
  if MessageYesCancel(WarnInfo)<>mrYes then Exit;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    if IsManager then begin
      Qry.SQL.Add('Delete '+ MainTbl);
      Qry.SQL.Add('Where SysID='+addYH(OpenNO));
    end else begin
      Qry.SQL.Add('UpDate '+ MainTbl);
      Qry.SQL.Add('   Set 删除=1');
      Qry.SQL.Add('Where SysID='+addYH(OpenNO));
    end;
    try
      Qry.ExecSQL;
      DsetOpr.SampleData(cdsMain,'删除',True);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      Modi := False;
      FreshDelState;  //刷新删除状态
      MessageInformation('删除成功!');
      ReOpenLinkTbl;  //刷新主表数据
    except
      CopyTo(Qry.SQL.Text);
      MessageError('删除失败!'+#13+Qry.SQL.Text);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmEmploEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

end.
