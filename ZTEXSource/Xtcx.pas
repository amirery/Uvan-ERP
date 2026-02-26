Unit Xtcx;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, AutoPnl;

Type
  TFrmXtcx = Class(TForm)
    AutoPanel1: TAutoPanel;
    GroupBox1: TGroupBox;
    Chk1: TRadioButton;
    Chk2: TRadioButton;
    Chk6: TRadioButton;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    TotalBtn: TBitBtn;
    ExitBtn: TBitBtn;
    MPnl: TAutoPanel;
    Chk3: TRadioButton;
    Chk4: TRadioButton;
    Chk5: TRadioButton;
    GroupBox2: TGroupBox;
    RqChk: TCheckBox;
    KhChK: TCheckBox;
    BmChk: TCheckBox;
    YwyChk: TCheckBox;
    LBChk: TCheckBox;
    CpChk: TCheckBox;
    GbChk: TCheckBox;
    ZdyChk: TCheckBox;
    Chk7: TRadioButton;
    Timer1: TTimer;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure Chk1Click(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure RqChkClick(Sender: TObject);
    Procedure KhChKClick(Sender: TObject);
    Procedure BmChkClick(Sender: TObject);
    Procedure YwyChkClick(Sender: TObject);
    Procedure LBChkClick(Sender: TObject);
    Procedure CpChkClick(Sender: TObject);
    Procedure GbChkClick(Sender: TObject);
    Procedure ZdyChkClick(Sender: TObject);
    Procedure PrintBtnClick(Sender: TObject);
    Procedure TotalBtnClick(Sender: TObject);
    Procedure Chk3Click(Sender: TObject);
    Procedure Chk4Click(Sender: TObject);
    Procedure Chk5Click(Sender: TObject);
    Procedure Chk6Click(Sender: TObject);
    procedure Chk7Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
    CurFram: TFrame; //当前Grame
    FRqCond: String; //日期条件
    FKhCond: String; //客户条件
    FBmCond: String; //部门条件
    FYwyCond: String; //业务员条件
    FLBCond: String; //大类知件
    FCPCond: String; //产品条件
    FGBCond: String; //国别条件
    FZdyCond: String; //其他条件

    FChkTag:Integer;  //当前选择的类型

    FWxRqCond,FNxRqCond,FJHRqCond,FCqRqCond,FZxRqCond,FDzRqCond,FJFRqCond:string;
    FWxRqFld,FNxRqFLd,FJHRqFld,FCqRqFLd,FZxRqFld,FDzRqFld,FJfRqFld:string;

    Procedure SetSeeCond; //合并查询条件
    Procedure ClearCond; //清空条件
    Procedure ShowGetRqCond;  //显示获取日期对话框
  Public
    { Public declarations }
    ForceReOpen: Boolean;
    MainCond: String; //主表查询条件
    MxCond: String; //明细表查询条件
  End;

Var
  FrmXtcx: TFrmXtcx;

Implementation

Uses Nxhtcx, WxhtCx, Get_Client, Get_Comm, Get_Cond, Get_Dept, Get_GB,
  Get_Lb, Get_RQ, Get_User, Values, XjJHCx, CQJHCx, ZxdCx, DzSjCx, DzFYCx;

{$R *.dfm}

Procedure TFrmXtcx.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmXtcx.ClearCond; //清空条件
Begin
  FRqCond := ''; //日期条件
  FKhCond := ''; //客户条件
  FBmCond := ''; //部门条件
  FYwyCond := ''; //业务员条件
  FLBCond := ''; //大类知件
  FCPCond := ''; //产品条件
  FGBCond := ''; //国别条件
  FZdyCond := ''; //其他条件

  FWxRqCond:= ''; //外销合同日期条件
  FNxRqCond:= ''; //内销合同日期条件
  FJHRqCond:= ''; //计划日期条件
  FCqRqCond:= ''; //船期日期条件
  FZxRqCond:= ''; //装箱日期条件
  FDzRqCond:= ''; //单证日期条件
  FJFRqCond:= ''; //结汇日期条件

  FWxRqFld:= ''; //外销合同日期条件
  FNxRqFLd:= ''; //内销合同日期条件
  FJHRqFld:= ''; //计划日期条件
  FCqRqFLd:= ''; //船期日期条件
  FZxRqFld:= ''; //装箱日期条件
  FDzRqFld:= ''; //单证日期条件
  FJfRqFld:= ''; //结汇日期条件

  RqChk.Checked := False;
  KhChk.Checked := False;
  BmChk.Checked := False;
  YwyChk.Checked := False;
  LbChk.Checked := False;
  CpChk.Checked := False;
  GbChk.Checked := False;
  ZdyChk.Checked := False;
End;

Procedure TFrmXtcx.ShowGetRqCond;  //显示获取日期对话框
begin
  Case FChkTag{当前选择的类型} of
    1: FWxRqCond:=GetRqCond(FChkTag,Self,'','外销合同View');
    2: FNxRqCond:=GetRqCond(FChkTag,Self,'','购销合同VIEW');
    3: FJHRqCond:=GetRqCond(FChkTag,Self,'','衔接计划VIEW');
    4: FCqRqCond:=GetRqCond(FChkTag,Self,'','船期计划View');
    5: FZxRqCond:=GetRqCond(FChkTag,Self,'','装箱单View');
    6: FDzRqCond:=GetRqCond(FChkTag,Self,'','单证数据View');
    7: FJFRqCond:=GetRqCond(FChkTag,Self,'','单证费用View');
  End;
end;

Procedure TFrmXtcx.Chk1Click(Sender: TObject);
Begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramWxhtCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramWxhtCx).PMainCond := MainCond;
    (CurFram as TFramWxhtCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
End;

Procedure TFrmXtcx.Chk2Click(Sender: TObject);
Begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramNxhtCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramNxhtCx).PMainCond := MainCond;
    (CurFram as TFramNxhtCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
End;

Procedure TFrmXtcx.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmXtcx.SeeBtnClick(Sender: TObject);
Begin
  ForceReOpen := True;
  If Assigned(CurFram) = False Then Exit;
  If SeeBtn.Enabled = False Then Exit; //如果正在执行查询,则退出

  Try
    SeeBtn.Enabled := False;
    SetSeeCond; //合并查询条件

    If (CurFram Is TFramWxhtCx) Then Begin //外销合同查询
      (CurFram As TFramWxhtCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
    If (CurFram Is TFramNxhtCx) Then Begin //购销合同查询
      (CurFram As TFramNxhtCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
    If (CurFram Is TFramXjJHCx) Then Begin //衔接计划查询
      (CurFram As TFramXjJHCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
    If (CurFram Is TFramCQJHCx) Then Begin //船期计划查询
      (CurFram As TFramCQJHCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
    If (CurFram Is TFramZxdCx) Then Begin //装箱单查询
      (CurFram As TFramZxdCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
    If (CurFram Is TFramDzSJCx) Then Begin //单证数据查询
      (CurFram As TFramDzSJCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
    If (CurFram Is TFramDzFYCx) Then Begin //单证费用查询
      (CurFram As TFramDzFYCx).ExecSearch(MainCond, MxCond, ForceReOpen);
    End;
  Finally
    SeeBtn.Enabled := True;
  End;
End;

Procedure TFrmXtcx.SetSeeCond; //合并查询条件
Var
  aCond: String;
Begin
  aCond:='';
  Case FChkTag{当前选择的类型} of
    1: aCond:=FWxRqCond;
    2: aCond:=FNxRqCond;
    3: aCond:=FJHRqCond;
    4: aCond:=FCqRqCond;
    5: aCond:=FZxRqCond;
    6: aCond:=FDzRqCond;
    7: aCond:=FJFRqCond;
    else begin
      ShowMessage('超出设计范围.');
      Exit;
    end;
  end;

  aCond := Trim(aCond); //日期条件
  if aCond='' then begin
    ShowGetRqCond;  //显示获取日期对话框
  end;
  Case FChkTag{当前选择的类型} of
    1: aCond:=FWxRqCond;
    2: aCond:=FNxRqCond;
    3: aCond:=FJHRqCond;
    4: aCond:=FCqRqCond;
    5: aCond:=FZxRqCond;
    6: aCond:=FDzRqCond;
    7: aCond:=FJFRqCond;
    else
      Exit;
  end;
  If aCond = '' Then ACond := '(1=1)';
  case ViewDataType of
    0:;  //不加条件
    1:begin
        ACond:='((部门名称='''+PBmmc+''')';
        ACond:=ACond+' Or (业务员名称='''+PUserName+''')';
        ACond:=ACond+' Or (使用人员 Like ''%;'+PUserName+';%''))';
      end;
    2:begin
        ACond:='(((部门名称='''+PBmmc+''')';
        ACond:=ACond+' and (业务员名称='''+PUserName+'''))';
        ACond:=ACond+' Or (使用人员 Like ''%;'+PUserName+';%''))';
      end;
  end;
  If (Trim(FKhCond) <> '') And KhChK.Checked Then //客户条件
    aCond := aCond + ' and ' + FKhCond;
  If (Trim(FBmCond) <> '') And BmChk.Checked Then //部门条件
    aCond := aCond + ' and ' + FBmCond;
  If (Trim(FYwyCond) <> '') And YwyChk.Checked Then //业务员条件
    aCond := aCond + ' and ' + FYwyCond;
  If (Trim(FGBCond) <> '') And GbChk.Checked Then //国别条件
    aCond := aCond + ' and ' + FGBCond;
  If aCond = '(1=1)' Then aCond := '';
  MainCond := aCond;

  //以下明细条件
  aCond := '(1=1)';
  If (Trim(FLBCond) <> '') And LBChk.Checked Then //大类知件
    aCond := aCond + ' and ' + FLBCond;
  If (Trim(FCPCond) <> '') And CpChk.Checked Then //产品条件
    aCond := aCond + ' and ' + FCPCond;
  If (Trim(FZdyCond) <> '') And ZdyChk.Checked Then //其他条件
    aCond := aCond + ' and ' + FZdyCond;
  If aCond = '(1=1)' Then aCond := '';
  MxCond := aCond;
End;

Procedure TFrmXtcx.RqChkClick(Sender: TObject);
Begin
  If RqChk.Checked = True Then Begin
    ShowGetRqCond;  //显示获取日期对话框
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.KhChKClick(Sender: TObject);
Begin
  If KhChK.Checked = True Then Begin
    FKhCond := GetClient(0, Self);
    If FKhCond = '' Then Begin
      KhChK.Checked := False;
      KhChK.Hint := '按客户查询,支持模糊查询.';
      Exit;
    End;
    KhChK.Hint := FKhCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.BmChkClick(Sender: TObject);
Begin
  If BMChK.Checked = True Then Begin
    FBMCond := GetDept(Self);
    If FBMCond = '' Then Begin
      BMChK.Checked := False;
      BMChK.Hint := '按部门查询,支持模糊查询.';
      Exit;
    End;
    BMChK.Hint := FBMCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.YwyChkClick(Sender: TObject);
Begin
  If YwyChK.Checked = True Then Begin
    FYwyCond := GetUser(Self);
    If FYwyCond = '' Then Begin
      YwyChK.Checked := False;
      YwyChK.Hint := '按业务查询,支持模糊查询.';
      Exit;
    End;
    YwyChK.Hint := FYwyCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.LBChkClick(Sender: TObject);
Begin
  If LBChK.Checked = True Then Begin
    FLBCond := GetLb(Self);
    If FLBCond = '' Then Begin
      LBChK.Checked := False;
      LBChK.Hint := '按产品大类查询,支持模糊查询.';
      Exit;
    End;
    LBChK.Hint := FLBCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.CpChkClick(Sender: TObject);
Begin
  If CPChK.Checked = True Then Begin
    FCPCond := GetComm(0, Self);
    If FCPCond = '' Then Begin
      CPChK.Checked := False;
      CPChK.Hint := '按产品名称查询,支持模糊查询.';
      Exit;
    End;
    CPChK.Hint := FCPCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.GbChkClick(Sender: TObject);
Begin
  If GBChK.Checked = True Then Begin
    FGBCond := GetGb(0, Self);
    If FGBCond = '' Then Begin
      GBChK.Checked := False;
      GBChK.Hint := '按国别查询,支持模糊查询.';
      Exit;
    End;
    GBChK.Hint := FGBCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.ZdyChkClick(Sender: TObject);
Var
  ZdyTbl: String;
Begin
  If Chk1.Checked Then
    ZdyTbl := '外销合同明细View'
  Else
    If Chk2.Checked Then
    ZdyTbl := '购销合同明细VIEW'
  Else
    If Chk3.Checked Then
    ZdyTbl := '衔接计划明细VIEW'
  Else
    If Chk4.Checked Then
    ZdyTbl := '船期计划明细VIEW'
  Else
    If Chk5.Checked Then
    ZdyTbl := '装箱单明细VIEW'
  Else
    If Chk6.Checked Then
    ZdyTbl := '单证数据明细VIEW'
  Else Begin
    ZdyChk.Checked := False;
    Exit;
  End;
  If ZdyChK.Checked = True Then Begin
    FZdyCond := GetCond(ZdyTbl, Self);
    If FZdyCond = '' Then Begin
      ZdyChK.Checked := False;
      ZdyChK.Hint := '按自定义方式查询,支持模糊查询.';
      Exit;
    End;
    ZdyChK.Hint := FZdyCond;
  End;
  SeeBtn.Click;
End;

Procedure TFrmXtcx.PrintBtnClick(Sender: TObject);
Begin
  If Assigned(CurFram) = False Then Exit;

  If (CurFram Is TFramWxhtCx) Then Begin //外销合同打印查询
    (CurFram As TFramWxhtCx).PrintData;
  End;
  If (CurFram Is TFramNxhtCx) Then Begin //购销合同打印查询
    (CurFram As TFramNxhtCx).PrintData;
  End;
  If (CurFram Is TFramXjJHCx) Then Begin //衔接计划打印查询
    (CurFram As TFramXjJHCx).PrintData;
  End;
  If (CurFram Is TFramCQJHCx) Then Begin //船期计划打印查询
    (CurFram As TFramCQJHCx).PrintData;
  End;
  If (CurFram Is TFramZxdCx) Then Begin //装箱单打印
    (CurFram As TFramZxdCx).PrintData;
  End;
  If (CurFram Is TFramDzSJCx) Then Begin //单证数据打印
    (CurFram As TFramDzSJCx).PrintData;
  End;
  If (CurFram Is TFramDzFYCx) Then Begin //单证费用打印
    (CurFram As TFramDzFYCx).PrintData;
  End;
End;

Procedure TFrmXtcx.TotalBtnClick(Sender: TObject);
Begin
  If Assigned(CurFram) = False Then Exit;

  If (CurFram Is TFramWxhtCx) Then Begin //外销合同查询
    (CurFram As TFramWxhtCx).ExecSumView; //执行汇总数据
  End;
  If (CurFram Is TFramNxhtCx) Then Begin //购销合同查询
    (CurFram As TFramNxhtCx).ExecSumView; //执行汇总数据
  End;
  If (CurFram Is TFramXjJHCx) Then Begin //衔接计划查询
    (CurFram As TFramXjJHCx).ExecSumView; //执行汇总数据
  End;
  If (CurFram Is TFramCQJHCx) Then Begin //船期计划查询
    (CurFram As TFramCQJHCx).ExecSumView; //执行汇总数据
  End;
  If (CurFram Is TFramZxdCx) Then Begin //装箱单查询
    (CurFram As TFramZxdCx).ExecSumView; //执行汇总数据
  End;
  If (CurFram Is TFramDzSJCx) Then Begin //单证数据查询
    (CurFram As TFramDzSJCx).ExecSumView; //执行汇总数据
  End;
  If (CurFram Is TFramDzFYCx) Then Begin //单证费用查询
    (CurFram As TFramDzFYCx).ExecSumView; //执行汇总数据
  End;
End;

Procedure TFrmXtcx.Chk3Click(Sender: TObject);
Begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramXjJHCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramXjJHCx).PMainCond := MainCond;
    (CurFram as TFramXjJHCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
End;

Procedure TFrmXtcx.Chk4Click(Sender: TObject);
Begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramCQJHCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramCQJHCx).PMainCond := MainCond;
    (CurFram as TFramCQJHCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
End;

Procedure TFrmXtcx.Chk5Click(Sender: TObject);
Begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramZxdCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramZxdCx).PMainCond := MainCond;
    (CurFram as TFramZxdCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
End;

Procedure TFrmXtcx.Chk6Click(Sender: TObject);
Begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramDzSJCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramDzSJCx).PMainCond := MainCond;
    (CurFram as TFramDzSJCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
End;

procedure TFrmXtcx.Chk7Click(Sender: TObject);
begin
  FChkTag:=(Sender as TRadioButton).Tag;  //当前选择的类型
  ClearCond; //清空条件
  SetSeeCond; //合并查询条件
  If Assigned(CurFram) Then Begin
    CurFram.Free;
    CurFram := Nil;
  End;
  CurFram := TFramDzFYCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramDzFYCx).PMainCond := MainCond;
    (CurFram as TFramDzFYCx).PMxCond := MxCond;
    Parent := MPnl;
    Show;
  End;
end;

procedure TFrmXtcx.FormCreate(Sender: TObject);
begin
  FChkTag:=1;  //当前选择的类型
end;

procedure TFrmXtcx.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  Chk1.Checked := True;
  Chk1.OnClick(Chk1);
end;

procedure TFrmXtcx.FormShow(Sender: TObject);
begin
  CurFram := TFramWxhtCx.Create(MPnl);
  With CurFram Do Begin
    (CurFram as TFramWxhtCx).Timer1.Enabled := False;
    Parent := MPnl;
    Show;
  End;
end;

End.

