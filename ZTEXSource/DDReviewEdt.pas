Unit DDReviewEdt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB, ADODB,
  ExtCtrls, Sign_RSFrame, StdCtrls, Buttons, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, TypePublic,
  jpeg, cxDropDownEdit, cxCalendar, cxDBEdit, cxCheckBox, cxGroupBox,
  cxRadioGroup, AutoGrpBox, ComCtrls, cxListView, ActnList, StdActns;

Type
  TFrmDDReview = Class(TFrmBaseEdt)
    cxDBButtonEdit3: TcxDBButtonEdit;
    Image2: TImage;
    ScrollBox1: TScrollBox;
    BackImg: TImage;
    cxDBTextEdit1: TcxDBTextEdit;
    BoxTJSJ: TcxDBDateEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBDateEdit6: TcxDBDateEdit;
    cxDBDateEdit8: TcxDBDateEdit;
    cxDBDateEdit10: TcxDBDateEdit;
    cxDBDateEdit12: TcxDBDateEdit;
    cxDBDateEdit14: TcxDBDateEdit;
    cxDBDateEdit16: TcxDBDateEdit;
    cxDBDateEdit18: TcxDBDateEdit;
    cxDBDateEdit20: TcxDBDateEdit;
    cxDBDateEdit21: TcxDBDateEdit;
    cxDBDateEdit23: TcxDBDateEdit;
    cxDBDateEdit24: TcxDBDateEdit;
    cxDBDateEdit32: TcxDBDateEdit;
    cxDBDateEdit33: TcxDBDateEdit;
    cxDBDateEdit35: TcxDBDateEdit;
    cxDBDateEdit36: TcxDBDateEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit26: TcxDBDateEdit;
    cxDBDateEdit27: TcxDBDateEdit;
    cxDBDateEdit29: TcxDBDateEdit;
    cxDBDateEdit30: TcxDBDateEdit;
    cxDBDateEdit39: TcxDBDateEdit;
    cxDBDateEdit40: TcxDBDateEdit;
    cxDBDateEdit41: TcxDBDateEdit;
    cxDBDateEdit43: TcxDBDateEdit;
    cxDBDateEdit44: TcxDBDateEdit;
    cxDBDateEdit46: TcxDBDateEdit;
    cxDBDateEdit47: TcxDBDateEdit;
    cxDBDateEdit49: TcxDBDateEdit;
    cxDBDateEdit50: TcxDBDateEdit;
    cxDBDateEdit52: TcxDBDateEdit;
    cxDBDateEdit53: TcxDBDateEdit;
    cxDBDateEdit54: TcxDBDateEdit;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBTextEdit9: TcxDBTextEdit;
    attGrpBox: TAutoGrpBox;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    boxKHJC: TcxDBButtonEdit;
    cxDBDateEdit5: TcxDBDateEdit;
    cxDBDateEdit7: TcxDBDateEdit;
    cxDBDateEdit9: TcxDBDateEdit;
    cxDBDateEdit11: TcxDBDateEdit;
    cxDBDateEdit13: TcxDBDateEdit;
    cxDBDateEdit15: TcxDBDateEdit;
    cxDBDateEdit17: TcxDBDateEdit;
    cxDBDateEdit19: TcxDBDateEdit;
    cxDBDateEdit22: TcxDBDateEdit;
    cxDBDateEdit25: TcxDBDateEdit;
    cxDBDateEdit28: TcxDBDateEdit;
    cxDBDateEdit31: TcxDBDateEdit;
    cxDBDateEdit34: TcxDBDateEdit;
    cxDBDateEdit37: TcxDBDateEdit;
    cxDBDateEdit38: TcxDBDateEdit;
    cxDBDateEdit42: TcxDBDateEdit;
    cxDBDateEdit45: TcxDBDateEdit;
    cxDBDateEdit48: TcxDBDateEdit;
    cxDBDateEdit51: TcxDBDateEdit;
    cxDBDateEdit55: TcxDBDateEdit;
    cxDBDateEdit56: TcxDBDateEdit;
    cxDBDateEdit57: TcxDBDateEdit;
    cxDBDateEdit58: TcxDBDateEdit;
    cxDBDateEdit59: TcxDBDateEdit;
    cxDBDateEdit60: TcxDBDateEdit;
    cxDBDateEdit61: TcxDBDateEdit;
    cxDBButtonEdit1: TcxDBButtonEdit;
    cxDBButtonEdit2: TcxDBButtonEdit;
    cxDBButtonEdit4: TcxDBButtonEdit;
    PMCBtn: TcxDBButtonEdit;
    cxDBButtonEdit6: TcxDBButtonEdit;
    Procedure FormCreate(Sender: TObject);
    Procedure FormResize(Sender: TObject);
    Procedure cxListView1DblClick(Sender: TObject);
    Procedure btn1Click(Sender: TObject);
    Procedure btn2Click(Sender: TObject);
    Procedure btn3Click(Sender: TObject);
    Procedure OpenTimerTimer(Sender: TObject);
    Procedure BackImgMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure BackImgMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    Procedure BackImgMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
    Procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
    procedure QSBtnClick(Sender: TObject);
    procedure boxKHJCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit6PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure PMCBtnPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure SaveAsBtnClick(Sender: TObject);
  Private
    { Private declarations }
    SignLv:Integer;  //当前正在签审的级别
    LiveTag:Integer;  //可激活的TAG
    MX, MY: Integer;
    isMDown: Boolean;
    Procedure CenterControl;  //将控件水平置中
    procedure SetColorByTag(vTag:Integer;CanEdit,TagCanEdit:Boolean);  //根据TAG设置是否可读写
  Public
    { Public declarations }
    Procedure OpenData(sOpenNo: String); Override;   //打开数据
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
    procedure FreshExamineInfo(Lv:Integer=1); override; //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
  End;

Var
  FrmDDReview: TFrmDDReview;

Procedure OpenDDReview(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);

Implementation

Uses
  Sv_Data, Values, MyPublic, uAttach, Set_Color, Sign_unit, SelClient;

{$R *.dfm}

Procedure OpenDDReview(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);
Begin
  FrmDDReview := TFrmDDReview.Create(Application.MainForm);
  FrmDDReview.OpenNo   := sOpenNo;
  FrmDDReview.BllState := aBllState;
  FrmDDReview.LinkTbl  := ALinkTbl;
  FrmDDReview.ExTaskID:=sExTaskID;
  FrmDDReview.SignLv   := vSignLv;
  ShowMdiForm(FrmDDReview, Application.MainForm);
End;

Procedure TFrmDDReview.BackImgMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  If Button <> mbLeft Then
    Exit;
  Screen.Cursor := crDrag;
  MX := X;
  MY := Y;
  isMDown := True;
End;

Procedure TFrmDDReview.BackImgMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  If isMDown = False Then
    Exit;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - Y + MY;
End;

Procedure TFrmDDReview.BackImgMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  isMDown := False;
  Screen.Cursor := crDefault;
End;

procedure TFrmDDReview.boxKHJCPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  JC:string;
begin
  if boxKHJC.Properties.ReadOnly then Exit;
  inherited;
  JC := MySelClient('客户简称');
  SampleData(cdsMain,'客户简称',JC);
end;

Procedure TFrmDDReview.btn1Click(Sender: TObject);
Begin
  Inherited;
  AddAttachFile(cxListView1, MainTbl, OpenNo); //新增附件
End;

Procedure TFrmDDReview.btn2Click(Sender: TObject);
Begin
  Inherited;
  DelAttachFile(cxListView1, MainTbl, OpenNo);   //删除附件
End;

Procedure TFrmDDReview.btn3Click(Sender: TObject);
Begin
  Inherited;
  DownAttachFile(cxListView1, MainTbl, OpenNo, False);   //下载附件
End;

Procedure TFrmDDReview.CenterControl;    //将控件水平置中
Var
  toLeft, MoveX, Idx: Integer;
  Ctl: TComponent;
Begin
  toLeft := (ScrollBox1.Width - BackImg.Width) Div 2;
  If toLeft <= 0 Then
    Exit;
  LockWindowUpdate(Self.Handle);
  try
    MoveX := toLeft - BackImg.Left;
    BackImg.Left := toLeft;
    For Idx := 0 To Self.ComponentCount - 1 Do Begin
      Ctl := Self.Components[Idx];
      If Ctl Is TcxCustomEdit Then Begin
        (Ctl As TcxCustomEdit).Left := (Ctl As TcxCustomEdit).Left + MoveX;
        (Ctl As TcxCustomEdit).Style.BorderStyle := ebsNone;
        (Ctl As TcxCustomEdit).Style.Color := clInfoBk;
      End;
    End;
    attGrpBox.Left := BackImg.Left + BackImg.Width + 20;
  finally
    LockWindowUpdate(0);
  end;
End;

procedure TFrmDDReview.SaveAsBtnClick(Sender: TObject);
begin
  inherited;
  SubmitBtn.Visible:=False;
end;

procedure TFrmDDReview.SetColorByTag(vTag: Integer; CanEdit,TagCanEdit: Boolean);   //根据TAG设置是否可读写
Var
  Idx,MTag: Integer;
  Ctl: TComponent;
  Edt: TcxCustomEdit;
  othEdit:Boolean;
  chkMan:string;

  function GetTagChkMan(aTag:Integer):string;
  var sMan:string;
  begin
    aTag := aTag mod 10;
    case aTag of
      0: sMan := GetSS(cdsMain,'业务签名');
      1: sMan := GetSS(cdsMain,'采购签名');
      2: sMan := GetSS(cdsMain,'生产签名');
      3: sMan := GetSS(cdsMain,'PMC签名');
      4: sMan := GetSS(cdsMain,'业务审核判定签名');
      else sMan := '!@#$';
    end;
    Result := sMan;
  end;
Begin

  Exit;

  MTag:=vTag+10;

  For Idx := 0 To Self.ComponentCount - 1 Do Begin
    Ctl := Self.Components[Idx];
    If (Ctl is TcxCustomEdit) Then Begin
      Edt := (Ctl As TcxCustomEdit);
      chkMan := GetTagChkMan(Edt.Tag);
      if Edt.Tag=vTag then begin
        SetColor(Edt,TagCanEdit);
        if TagCanEdit then Edt.Style.Color := clInfoBk
        else Edt.Style.Color := clWindow;
      end else
      if Edt.Tag=MTag then begin
        othEdit := SameText(chkMan,PuserName) or TagCanEdit;   //如果是当前数据的签审人员，则可以修改当前数据的完成时间
        SetColor(Edt,othEdit);
        if othEdit then Edt.Style.Color := clInfoBk
        else Edt.Style.Color := clWindow;
      end else
      if (vTag=999) and (Edt.Tag>0) then begin
        othEdit := SameText(chkMan,PuserName);   //如果是当前数据的签审人员，则可以修改当前数据的完成时间
        SetColor(Edt,othEdit);
        if othEdit then Edt.Style.Color := clInfoBk
        else Edt.Style.Color := clWindow;
      end else begin
        othEdit := SameText(chkMan,PuserName);   //如果是当前数据的签审人员，则可以修改当前数据的完成时间
        SetColor(Edt,CanEdit or othEdit);
        if (CanEdit or othEdit) then Edt.Style.Color := clInfoBk
        else Edt.Style.Color := clWindow;
      end;
    End;
  End;
end;

procedure TFrmDDReview.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  EdtBox:TcxDBButtonEdit;
begin
  inherited;
  EdtBox:=Sender as TcxDBButtonEdit;
  if EdtBox.Properties.ReadOnly then Exit;
  SampleData(cdsMain,EdtBox.DataBinding.DataField,PuserName);
end;

procedure TFrmDDReview.cxDBButtonEdit6PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  EdtBox:TcxDBButtonEdit;
begin
  inherited;
  EdtBox:=Sender as TcxDBButtonEdit;
  if EdtBox.Properties.ReadOnly then Exit;
  SampleData(cdsMain,EdtBox.DataBinding.DataField,PuserName);
end;

Procedure TFrmDDReview.cxListView1DblClick(Sender: TObject);
Begin
  Inherited;
  OpenAttachFile(Self, cxListView1, MainTbl, OpenNo); //打开附件
End;

Procedure TFrmDDReview.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '订单评审表';  //主表名
  DtlTbl := '';  //明细表名
  KeyFld := '评审号';  //主表主键字段名
End;

Procedure TFrmDDReview.FormMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
Begin
  Inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position + 10;
End;

Procedure TFrmDDReview.FormMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
Begin
  Inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - 10;
End;

Procedure TFrmDDReview.FormResize(Sender: TObject);
Begin
  Inherited;
  If cxListView1.Columns.Count > 0 Then
    cxListView1.Column[0].Width := cxListView1.Width - 4;
End;

procedure TFrmDDReview.FreshExamineInfo(Lv: Integer);
begin          //SignLv:Integer;  //当前正在签审的级别
  inherited;
  LiveTag:=GetDataCurSignLevel(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求
  if QSBtn.Enabled then QSBtn.Enabled := (SignLv=LiveTag);   //检查是否正处于当前签审级
  unQsBtn.Enabled := (LiveTag-SignLv)=1 ;//如果刚签审过
end;

procedure TFrmDDReview.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  if BllState=btEdit then begin      //处于编辑状态
    LiveTag := 0;     //可激活的TAG
    SetColorByTag(0,False,CanEdit);   //根据TAG设置是否可读写
  end else
  if BllState= btExamine then begin     //处于签审状态
    LiveTag:=GetDataCurSignLevel(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求
    if LiveTag<>SignLv then begin  //数据当前正在被审批的级别 与 签审任务对应的级别 不符
      LiveTag := 999;
    end;
    SetColorByTag(LiveTag,CanEdit,True);   //根据TAG设置是否可读写
  end;
end;

Procedure TFrmDDReview.OpenData(sOpenNo: String);
Begin
  Inherited;
  attGrpBox.Caption := Format('随付单据 ( %d 附件)', [GetAttachCount(MainTbl, OpenNo)]);
  FreshAttachList(cxListView1, MainTbl, OpenNO);
End;

Procedure TFrmDDReview.OpenTimerTimer(Sender: TObject);
Begin
  ScrollBox1.HorzScrollBar.Position := 0;
  ScrollBox1.VertScrollBar.Position := 0;
  CenterControl;  //将控件水平置中

  Inherited;
  NoBox.Visible := True;
  NoBox.Left := Label1.Left + Label1.Width + 4;

  SetColor(Self,True);
  SubmitBtn.Visible:=False;
End;

procedure TFrmDDReview.PMCBtnPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  EdtBox:TcxDBButtonEdit;
  ToUsers,Mess:string;
begin
  inherited;
  EdtBox:=Sender as TcxDBButtonEdit;
  if EdtBox.Properties.ReadOnly then Exit;
  SampleData(cdsMain,EdtBox.DataBinding.DataField,PuserName);
  SampleData(cdsMain,'PMC签名时间',Now,True);

  ToUsers:=GetSS(cdsMain,'业务员名称');
  Mess:=Format('订单评审表"%s":PMC:%s已签名',[OpenNo,PuserName]);
  SendSubmitMessage(ToUsers,Mess,Mess);  //发送提交消息
end;

procedure TFrmDDReview.QSBtnClick(Sender: TObject);
var
  oldLiveTag:Integer;
begin
  if Modi then SaveBtn.Click;
  
  oldLiveTag:=GetDataCurSignLevel(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求
  
  inherited;

  LiveTag:=GetDataCurSignLevel(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求

  if (oldLiveTag<>LiveTag) then begin
    case oldLiveTag of
      1: begin   //采购
         SampleData(cdsMain,'采购签名',PUserName);
         SampleData(cdsMain,'采购签名时间',Now,True);
         if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
         RunSQL(Format('UPDATE 订单评审表 SET 采购签名=''%s'',采购签名时间=GETDATE() WHERE 评审号=''%s'' ',[PUserName,OpenNo]));
      end;
      2: begin   //生产
         SampleData(cdsMain,'生产签名',PUserName);
         SampleData(cdsMain,'生产签名时间',Now,True);
         if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
         RunSQL(Format('UPDATE 订单评审表 SET 生产签名=''%s'',生产签名时间=GETDATE() WHERE 评审号=''%s'' ',[PUserName,OpenNo]));
      end;
      3: begin   //PMC
         SampleData(cdsMain,'PMC签名',PUserName);
         SampleData(cdsMain,'PMC签名时间',Now,True);
         if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
         RunSQL(Format('UPDATE 订单评审表 SET PMC签名=''%s'',PMC签名时间=GETDATE() WHERE 评审号=''%s'' ',[PUserName,OpenNo]));
      end;
      4: begin   //业务判定
         SampleData(cdsMain,'业务审核判定签名',PUserName);
         SampleData(cdsMain,'业务审核判定签名时间',Now,True);
         if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
         RunSQL(Format('UPDATE 订单评审表 SET 业务审核判定签名=''%s'',业务审核判定签名时间=GETDATE() WHERE 评审号=''%s'' ',[PUserName,OpenNo]));
      end;
    end;
    Modi := False;
  end;
end;

End.

