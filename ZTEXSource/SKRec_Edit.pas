Unit SKRec_Edit;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB, ADODB,
  ExtCtrls, Sign_RSFrame, StdCtrls, Buttons, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, TypePublic,
  jpeg, cxDropDownEdit, cxCalendar, cxDBEdit, cxCheckBox, cxGroupBox,
  cxRadioGroup, AutoGrpBox, ComCtrls, cxListView, cxMemo, cxGraphics, cxCurrencyEdit,
  ActnList, StdActns;

Type
  TFrmSKRecEdit = Class(TFrmBaseEdt)
    ScrollBox1: TScrollBox;
    attGrpBox: TAutoGrpBox;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    BoxSKRQ: TcxDBDateEdit;
    BackImg: TImage;
    ImgXJ: TImage;
    ImgYH: TImage;
    BoxLX: TcxDBRadioGroup;
    BoxSKR: TcxDBButtonEdit;
    BoxSKYH: TcxDBButtonEdit;
    BoxFKFS: TcxDBComboBox;
    BoxKXLB: TcxDBComboBox;
    BoxSJFKR: TcxDBButtonEdit;
    BoxJSDW: TcxDBButtonEdit;
    BBBox: TcxDBComboBox;
    JEBox: TcxDBCurrencyEdit;
    BoxDXJE: TcxMemo;
    BoxMemo: TcxDBMemo;
    BoxZY: TcxDBMemo;
    BoxDDH: TcxDBButtonEdit;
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
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure BoxLXPropertiesChange(Sender: TObject);
    procedure BBBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure JEBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxSKRPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxJSDWPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxFKRPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxFKYHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure SaveBtnClick(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxDDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure JEBoxPropertiesEditValueChanged(Sender: TObject);
  Private
    { Private declarations }
    SignLv:Integer;  //当前正在签审的级别
    LiveTag:Integer;  //可激活的TAG
    MX, MY: Integer;
    isMDown: Boolean;
    FAccType:TAccType;  //账目类型
    FZMLX:string;       //文字账目类型
    Procedure CenterControl;  //将控件水平置中
    procedure SetColorByTag(vTag:Integer;CanEdit,TagCanEdit:Boolean);  //根据TAG设置是否可读写
    Procedure ValidDDH(sDDH: String);
    procedure SetAccType(Value:TAccType);
    procedure SetZMLX(Value:string);
    procedure TranBigJE;  //转换大写金额
  Public
    { Public declarations }
    Procedure OpenData(sOpenNo: String); Override;   //打开数据
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
    procedure FreshExamineInfo(Lv:Integer=1); override; //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
    property AccType:TAccType read FAccType write SetAccType;
    property ZMLX:string read FZMLX write SetZMLX;
  End;

Var
  FrmSKRecEdit: TFrmSKRecEdit;

Procedure OpenSKRecEdit(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);

Implementation

Uses
  Sv_Data, Values, MyPublic, uAttach, Set_Color, Sign_unit, Sel_DDH, Sel_Tbl, RM_PGTFunction, SelClient, Sel_Bank;

{$R *.dfm}

Procedure OpenSKRecEdit(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);
Begin
  FrmSKRecEdit := TFrmSKRecEdit.Create(Application.MainForm);
  FrmSKRecEdit.OpenNo   := sOpenNo;
  FrmSKRecEdit.BllState := aBllState;
  FrmSKRecEdit.LinkTbl  := ALinkTbl;
  FrmSKRecEdit.ExTaskID:=sExTaskID;
  FrmSKRecEdit.SignLv   := vSignLv;
  ShowMdiForm(FrmSKRecEdit, Application.MainForm);
End;

Procedure TFrmSKRecEdit.BackImgMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  If Button <> mbLeft Then
    Exit;
  Screen.Cursor := crDrag;
  MX := X;
  MY := Y;
  isMDown := True;
End;

Procedure TFrmSKRecEdit.BackImgMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  If isMDown = False Then
    Exit;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - Y + MY;
End;

Procedure TFrmSKRecEdit.BackImgMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Begin
  Inherited;
  isMDown := False;
  Screen.Cursor := crDefault;
End;

procedure TFrmSKRecEdit.BBBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  BB:string;
begin
  inherited;
  BB:=VarToStr(DisplayValue);
  SampleData(cdsMain,'币别',BB);
  TranBigJE;  //转换大写金额

end;

procedure TFrmSKRecEdit.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  if (Sender as TcxDBButtonEdit).Properties.ReadOnly then  Exit;  //只读时
  inherited;

  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);

end;

procedure TFrmSKRecEdit.BoxDDHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  DDH := GetRealDDH(DDH);
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmSKRecEdit.BoxFKRPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTT,sBK:string;
begin
  if (Sender as TcxDBButtonEdit).Properties.ReadOnly then  Exit;  //只读时
  inherited;
  sTT := GetSS(cdsMain,'收款人');
  sBK := GetSS(cdsMain,'收款银行');
  if SelBank(sTT,sBK)=True then begin
    SampleData(cdsMain,'收款人',sTT);
    SampleData(cdsMain,'收款银行',sBK);
  end;
end;

procedure TFrmSKRecEdit.BoxFKYHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTT,sBK:string;
begin
  if (Sender as TcxDBButtonEdit).Properties.ReadOnly then  Exit;  //只读时
  inherited;
  sTT := GetSS(cdsMain,'收款人');
  sBK := GetSS(cdsMain,'收款银行');
  if SelBank(sTT,sBK)=True then begin
    SampleData(cdsMain,'收款人',sTT);
    SampleData(cdsMain,'收款银行',sBK);
  end;
end;

procedure TFrmSKRecEdit.BoxJSDWPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  aJC:string;
begin
  if BoxJSDW.Properties.ReadOnly then Exit;
  inherited;
  if AccType=atBank then begin
    aJC := MySelClient('客户简称',2);
    if aJC='' then Exit;
    SampleData(cdsMain,'结算单位',aJC);
  end;
end;

procedure TFrmSKRecEdit.BoxLXPropertiesChange(Sender: TObject);
begin
  inherited;
  ZMLX := VarToStrDef(BoxLX.EditValue,'现金');
end;

procedure TFrmSKRecEdit.BoxSKRPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  aJC:string;
  isSame:Boolean;
begin
  if BoxSJFKR.Properties.ReadOnly then Exit;
  inherited;
  if AccType=atBank then begin
    aJC := MySelClient('客户简称',2);
    if aJC='' then Exit;
    isSame := GetSS(cdsMain,'付款人')=GetSS(cdsMain,'结算单位');
    SampleData(cdsMain,'付款人',aJC);
    if isSame or (GetSS(cdsMain,'付款人')='') then begin
      SampleData(cdsMain,'结算单位',aJC);
    end;
  end else begin
    aJC := SelTbl('用户表','姓名','','','编号,姓名,部门名称,职务');
    if aJC='' then Exit;
    SampleData(cdsMain,'付款人',aJC);
    SampleData(cdsMain,'结算单位',aJC);
  end;
end;

Procedure TFrmSKRecEdit.btn1Click(Sender: TObject);
Begin
  Inherited;
  AddAttachFile(cxListView1, MainTbl, OpenNo); //新增附件
End;

Procedure TFrmSKRecEdit.btn2Click(Sender: TObject);
Begin
  Inherited;
  DelAttachFile(cxListView1, MainTbl, OpenNo);   //删除附件
End;

Procedure TFrmSKRecEdit.btn3Click(Sender: TObject);
Begin
  Inherited;
  DownAttachFile(cxListView1, MainTbl, OpenNo, False);   //下载附件
End;

procedure TFrmSKRecEdit.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  ZMLX := GetSS(cdsMain,'账目类别');
  TranBigJE;  //转换大写金额
end;

procedure TFrmSKRecEdit.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'日期',Date,True);
  SampleData(cdsMain,'业务员',PuserName);
  SampleData(cdsMain,'币别','RMB');
  SampleData(cdsMain,'账目类别','现金');
  SampleData(cdsMain,'收款人','绿岸');
  SampleData(cdsMain,'收款银行','工行人民币户');
  ZMLX := GetSS(cdsMain,'账目类别');
end;

Procedure TFrmSKRecEdit.CenterControl;    //将控件水平置中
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

procedure TFrmSKRecEdit.SaveBtnClick(Sender: TObject);
begin
  if AccType=atBank then begin
    if GetSS(cdsMain,'收款人')='' then begin
      MessageError('银行收款时必须录入“收款人”！');
      Abort;
      Exit;
    end;
    if GetSS(cdsMain,'收款银行')='' then begin
      MessageError('银行收款时必须录入“收款银行”！');
      Abort;
      Exit;
    end;
    if Pos('内销应收',GetSS(cdsMain,'款项类别'))>0 then Begin
      if GetSS(cdsMain,'结算单位')='' then begin
        MessageError('当款项类型是“内销应收"时，必须录入结算单位！');
        Abort;
        Exit;
      end;
    End;
  end;
  inherited;

end;

procedure TFrmSKRecEdit.SetAccType(Value: TAccType);
begin
  if FAccType<>Value then begin
    FAccType := Value;
  end;
  if FAccType=atCash then begin  //如果是现金账
    BackImg.Picture.Assign(ImgXJ.Picture);
    BoxSKR.Width := BoxZY.Width;
    BoxSKYH.Visible := False;
    BoxJSDW.DataBinding.DataField := '有否单据';
    FreshComboBox(BoxFKFS.Properties.Items,'F_支付方式表','支付方式','类型=''现金'' ');
  end else begin    //如果是银行账
    BackImg.Picture.Assign(ImgYH.Picture);
    BoxSKR.Width := BoxFKFS.Width;
    BoxSKYH.Visible := True;
    BoxJSDW.DataBinding.DataField := '结算单位';
    FreshComboBox(BoxFKFS.Properties.Items,'F_支付方式表','支付方式','类型=''银行'' ');
  end;
end;

procedure TFrmSKRecEdit.SetColorByTag(vTag: Integer; CanEdit,TagCanEdit: Boolean);   //根据TAG设置是否可读写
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

procedure TFrmSKRecEdit.SetZMLX(Value: string);
begin
  if FZMLX<>Value then FZMLX:=Value;
  if FZMLX='' then FZMLX:='现金';
  if FZMLX='现金' then AccType:=atCash
  else AccType := atBank;
end;

procedure TFrmSKRecEdit.TranBigJE;  //转换大写金额
var
  BB,BigJE:string;
  JE:Double;
begin
  if cdsMain.Active=False then begin
    BB:='RMB';
    JE:=0;
  end else begin
    BB := GetSS(cdsMain,'币别');
    JE := GetFF(cdsMain,'金额');
  end;
  BigJE := NumToCn(Je);
  if SameText(BB,'RMB') then BB:='人民币'
  else if SameText(BB,'USD') then BB:='美金';
  BoxDXJE.Lines.Text := Format('%s%s',[BB,BigJE]);
end;

procedure TFrmSKRecEdit.ValidDDH(sDDH: String);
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

Procedure TFrmSKRecEdit.cxListView1DblClick(Sender: TObject);
Begin
  Inherited;
  OpenAttachFile(Self, cxListView1, MainTbl, OpenNo); //打开附件
End;

Procedure TFrmSKRecEdit.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '收款记录';  //主表名
  DtlTbl := '';  //明细表名
  KeyFld := '收款编号';  //主表主键字段名
End;

Procedure TFrmSKRecEdit.FormMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
Begin
  Inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position + 10;
End;

Procedure TFrmSKRecEdit.FormMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; Var Handled: Boolean);
Begin
  Inherited;
  ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - 10;
End;

Procedure TFrmSKRecEdit.FormResize(Sender: TObject);
Begin
  Inherited;
  If cxListView1.Columns.Count > 0 Then
    cxListView1.Column[0].Width := cxListView1.Width - 4;
End;

procedure TFrmSKRecEdit.FreshExamineInfo(Lv: Integer);
begin          //SignLv:Integer;  //当前正在签审的级别
  inherited;
  LiveTag:=GetDataCurSignLevel(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在被审批的级别，-1表示已完成签审了，0代表还未发起签审请求
  if QSBtn.Enabled then QSBtn.Enabled := (SignLv=LiveTag);   //检查是否正处于当前签审级
  unQsBtn.Enabled := (LiveTag-SignLv)=1 ;//如果刚签审过
end;

procedure TFrmSKRecEdit.JEBoxPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  TranBigJE;  //转换大写金额
end;

procedure TFrmSKRecEdit.JEBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
begin
  inherited;
  vv:= VariantAsNumber(DisplayValue);
  SampleData(cdsMain,'金额',vv,2);
  TranBigJE;  //转换大写金额
end;

procedure TFrmSKRecEdit.OnAfterSetColor(CanEdit: Boolean);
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

Procedure TFrmSKRecEdit.OpenData(sOpenNo: String);
Begin
  Inherited;
  attGrpBox.Caption := Format('随付单据 ( %d 附件)', [GetAttachCount(MainTbl, OpenNo)]);
  FreshAttachList(cxListView1, MainTbl, OpenNO);
End;

Procedure TFrmSKRecEdit.OpenTimerTimer(Sender: TObject);
Begin
  ScrollBox1.HorzScrollBar.Position := 0;
  ScrollBox1.VertScrollBar.Position := 0;
  CenterControl;  //将控件水平置中

  Inherited;
  NoBox.Visible := True;
  NoBox.Left := Label1.Left + Label1.Width + 4;

  FreshComboBox(BoxKXLB.Properties.Items,'F_款项类别_收款','款项类别','','编码,款项类别');
  FreshComboBox(BBBox.Properties.Items,'F_外币汇率表','简写');

  if Pos('只读',Caption)=0 then begin
    CenterControl;  //将控件水平置中
  end;
End;

End.

