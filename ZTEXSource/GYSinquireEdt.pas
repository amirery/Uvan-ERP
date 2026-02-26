Unit GYSinquireEdt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB, ADODB,
  ExtCtrls, Sign_RSFrame, StdCtrls, Buttons, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, TypePublic,
  jpeg, cxDropDownEdit, cxCalendar, cxDBEdit, cxCheckBox, cxGroupBox,
  cxRadioGroup, AutoGrpBox, ComCtrls, cxListView, cxMemo, cxGraphics, ActnList,
  StdActns;

Type
  TFrmGYSinquire = Class(TFrmBaseEdt)
    ScrollBox1: TScrollBox;
    BoxGYSBH: TcxDBTextEdit;
    attGrpBox: TAutoGrpBox;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    cxDBMemo1: TcxDBMemo;
    cxDBDateEdit1: TcxDBDateEdit;
    BackImg: TImage;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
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
    cxDBTextEdit49: TcxDBTextEdit;
    cxDBTextEdit50: TcxDBTextEdit;
    cxDBTextEdit51: TcxDBTextEdit;
    cxDBTextEdit52: TcxDBTextEdit;
    cxDBTextEdit53: TcxDBTextEdit;
    cxDBTextEdit54: TcxDBTextEdit;
    cxDBTextEdit23: TcxDBTextEdit;
    cxDBTextEdit24: TcxDBTextEdit;
    cxDBTextEdit25: TcxDBTextEdit;
    cxDBTextEdit26: TcxDBTextEdit;
    cxDBTextEdit27: TcxDBTextEdit;
    cxDBTextEdit28: TcxDBTextEdit;
    cxDBTextEdit29: TcxDBTextEdit;
    cxDBTextEdit30: TcxDBTextEdit;
    cxDBTextEdit55: TcxDBTextEdit;
    cxDBTextEdit56: TcxDBTextEdit;
    cxDBTextEdit57: TcxDBTextEdit;
    cxDBTextEdit58: TcxDBTextEdit;
    cxDBTextEdit59: TcxDBTextEdit;
    cxDBTextEdit60: TcxDBTextEdit;
    cxDBTextEdit61: TcxDBTextEdit;
    cxDBTextEdit62: TcxDBTextEdit;
    cxDBTextEdit63: TcxDBTextEdit;
    cxDBTextEdit64: TcxDBTextEdit;
    cxDBTextEdit65: TcxDBTextEdit;
    cxDBTextEdit66: TcxDBTextEdit;
    cxDBTextEdit67: TcxDBTextEdit;
    cxDBTextEdit68: TcxDBTextEdit;
    cxDBTextEdit69: TcxDBTextEdit;
    cxDBTextEdit70: TcxDBTextEdit;
    KhlxBox: TcxDBComboBox;
    cxDBTextEdit71: TcxDBTextEdit;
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
    procedure cdsMainNewRecord(DataSet: TDataSet);
  Private
    { Private declarations }
    SignLv:Integer;  //当前正在签审的级别
    LiveTag:Integer;  //可激活的TAG
    MX, MY: Integer;
    isMDown: Boolean;
    Procedure CenterControl;  //将控件水平置中
    procedure SetColorByTag(vTag:Integer;CanEdit,TagCanEdit:Boolean);  //根据TAG设置是否可读写
    Procedure ValidDDH(sDDH: String);
  Public
    { Public declarations }
    Procedure OpenData(sOpenNo: String); Override;   //打开数据
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
    procedure FreshExamineInfo(Lv:Integer=1); override; //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
  End;

Var
  FrmGYSinquire: TFrmGYSinquire;

Procedure OpenGYSinquire(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);

Implementation

Uses
  Sv_Data, Values, MyPublic, uAttach, Set_Color, Sign_unit, Sel_DDH;

{$R *.dfm}

Procedure OpenGYSinquire(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);
Begin
  FrmGYSinquire := TFrmGYSinquire.Create(Application.MainForm);
  FrmGYSinquire.OpenNo   := sOpenNo;
  FrmGYSinquire.BllState := aBllState;
  FrmGYSinquire.LinkTbl  := ALinkTbl;
  FrmGYSinquire.ExTaskID:=sExTaskID;
  FrmGYSinquire.SignLv   := vSignLv;
  ShowMdiForm(FrmGYSinquire, Application.MainForm);
End;

Procedure TFrmGYSinquire.BackImgMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  If Button <> mbLeft Then
    Exit;
  Screen.Cursor := crDrag;
  MX := X;
  MY := Y;
  isMDown := True;
End;

Procedure TFrmGYSinquire.BackImgMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  If isMDown = False Then
    Exit;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - Y + MY;
End;

Procedure TFrmGYSinquire.BackImgMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  isMDown := False;
  Screen.Cursor := crDefault;
End;

Procedure TFrmGYSinquire.btn1Click(Sender: TObject);
Begin
  Inherited;
  AddAttachFile(cxListView1, MainTbl, OpenNo); //新增附件
End;

Procedure TFrmGYSinquire.btn2Click(Sender: TObject);
Begin
  Inherited;
  DelAttachFile(cxListView1, MainTbl, OpenNo);   //删除附件
End;

Procedure TFrmGYSinquire.btn3Click(Sender: TObject);
Begin
  Inherited;
  DownAttachFile(cxListView1, MainTbl, OpenNo, False);   //下载附件
End;

procedure TFrmGYSinquire.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'填表日期',Date,True);
  SampleData(cdsMain,'申请人',PuserName);
end;

Procedure TFrmGYSinquire.CenterControl;    //将控件水平置中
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

procedure TFrmGYSinquire.SetColorByTag(vTag: Integer; CanEdit,TagCanEdit: Boolean);   //根据TAG设置是否可读写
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
      0: sMan := GetSS(cdsMain,'主管签字');
      1: sMan := GetSS(cdsMain,'责任部门签字');
      2: sMan := GetSS(cdsMain,'总经理签字');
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

procedure TFrmGYSinquire.ValidDDH(sDDH: String);
Var
  Qry: TADOQuery;
Begin
  If Trim(sDDH) = '' Then Exit;
  Qry := CreateAdoQ();
  Qry.SQL.Text := 'Select a.订单号,a.客户订单号,a.客户简称,a.产品名称,a.数量,a.目的港,a.船期,a.操作人, ';
  Qry.SQL.Add('  b.客户编号,b.客户名称,b.客户地址,b.客户电话,b.客户传真 ');
  Qry.SQL.Add('FROM 订单号表 a ');
  Qry.SQL.Add('LEFT JOIN 客户表 b on a.客户简称=b.客户简称 ');
  Qry.SQL.Add('Where a.订单号=' + addYH(sDDH));
  Try
    Qry.Open;
    CopyRecord(Qry, cdsMain, '');
    Qry.Close;
  Finally
    Qry.Free;
  End;

end;

Procedure TFrmGYSinquire.cxListView1DblClick(Sender: TObject);
Begin
  Inherited;
  OpenAttachFile(Self, cxListView1, MainTbl, OpenNo); //打开附件
End;

Procedure TFrmGYSinquire.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '供应商调查表';  //主表名
  DtlTbl := '';  //明细表名
  KeyFld := '供应商ID';  //主表主键字段名
End;

Procedure TFrmGYSinquire.FormMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
Begin
  Inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position + 10;
End;

Procedure TFrmGYSinquire.FormMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
Begin
  Inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - 10;
End;

Procedure TFrmGYSinquire.FormResize(Sender: TObject);
Begin
  Inherited;
  If cxListView1.Columns.Count > 0 Then
    cxListView1.Column[0].Width := cxListView1.Width - 4;
End;

procedure TFrmGYSinquire.FreshExamineInfo(Lv: Integer);
begin          //SignLv:Integer;  //当前正在签审的级别
  inherited;
  LiveTag:=GetDataCurSignLevel(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求
  if QSBtn.Enabled then QSBtn.Enabled := (SignLv=LiveTag);   //检查是否正处于当前签审级
  unQsBtn.Enabled := (LiveTag-SignLv)=1 ;//如果刚签审过
end;

procedure TFrmGYSinquire.OnAfterSetColor(CanEdit: Boolean);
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

Procedure TFrmGYSinquire.OpenData(sOpenNo: String);
Begin
  Inherited;
  attGrpBox.Caption := Format('随付单据 ( %d 附件)', [GetAttachCount(MainTbl, OpenNo)]);
  FreshAttachList(cxListView1, MainTbl, OpenNO);
End;

Procedure TFrmGYSinquire.OpenTimerTimer(Sender: TObject);
Begin
  FreshComboBox(KhlxBox.Properties.Items,'F_客户类型','客户类型');
  ScrollBox1.HorzScrollBar.Position := 0;
  ScrollBox1.VertScrollBar.Position := 0;
  CenterControl;  //将控件水平置中

  Inherited;
  NoBox.Visible := True;
  NoBox.Left := Label1.Left + Label1.Width + 4;
End;

End.

