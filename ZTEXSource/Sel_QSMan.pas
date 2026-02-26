Unit Sel_QSMan;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, DB,
  ADODB, Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxTextEdit, StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxControls, cxContainer, cxEdit, cxCheckBox,
  AutoGrpBox, Buttons;

Type
  TFrmSelQSMan = Class(TFrmBase)
    AutoGrpBox1: TAutoGrpBox;
    CHk1: TcxCheckBox;
    Mc1: TcxComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Tj1: TcxComboBox;
    Label3: TLabel;
    Je1: TcxTextEdit;
    CHk2: TcxCheckBox;
    Mc2: TcxComboBox;
    Tj2: TcxComboBox;
    Je2: TcxTextEdit;
    CHk3: TcxCheckBox;
    Mc3: TcxComboBox;
    Tj3: TcxComboBox;
    Je3: TcxTextEdit;
    Bevel1: TBevel;
    LblMsg: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenTimer: TTimer;
    lbl1: TLabel;
    Fld1: TcxComboBox;
    Fld2: TcxComboBox;
    Fld3: TcxComboBox;
    CHk4: TcxCheckBox;
    Mc4: TcxComboBox;
    Tj4: TcxComboBox;
    Je4: TcxTextEdit;
    Fld4: TcxComboBox;
    CHk5: TcxCheckBox;
    Mc5: TcxComboBox;
    Tj5: TcxComboBox;
    Je5: TcxTextEdit;
    Fld5: TcxComboBox;
    CHk6: TcxCheckBox;
    Mc6: TcxComboBox;
    Tj6: TcxComboBox;
    Je6: TcxTextEdit;
    CHk7: TcxCheckBox;
    Mc7: TcxComboBox;
    Tj7: TcxComboBox;
    Je7: TcxTextEdit;
    CHk8: TcxCheckBox;
    Mc8: TcxComboBox;
    Tj8: TcxComboBox;
    Je8: TcxTextEdit;
    Fld6: TcxComboBox;
    Fld7: TcxComboBox;
    Fld8: TcxComboBox;
    CHk9: TcxCheckBox;
    Mc9: TcxComboBox;
    Tj9: TcxComboBox;
    Je9: TcxTextEdit;
    Fld9: TcxComboBox;
    CHk10: TcxCheckBox;
    Mc10: TcxComboBox;
    Tj10: TcxComboBox;
    Je10: TcxTextEdit;
    Fld10: TcxComboBox;
    LblNote: TLabel;
    Procedure OpenTimerTimer(Sender: TObject);
    procedure Mc1PropertiesCloseUp(Sender: TObject);
    procedure Je1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure LblMsgClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  Private
    { Private declarations }
    Procedure SplitRules(sRules: String);  //拆分规则
    Procedure FreshSPMans;  //刷新审批人员
    procedure FreshFldName;  //刷新字段列表
    procedure FreshNewRules;  //根据配置刷新新的审批规则

    function FindChkBox(Kdx:Integer):TcxCheckBox;
    function FindComboBox(sMc:string;Kdx:Integer):TcxComboBox;
    function FindJeBox(Kdx:Integer):TcxTextEdit;
  Public
    { Public declarations }
    WrtSet:TDataSet;   //写入的数据集
    WrtFld:string;     //写入的字段
    stTB:string;       //对应的实体表
    OldRule: String; //老的签审设置
    NewRule: String;  //返回的新签审设置
  End;

Var
  FrmSelQSMan: TFrmSelQSMan;

function SelQSMan(vWrtSet:TDataSet;vWrtFld,vstTB:string):string;

Implementation

Uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function SelQSMan(vWrtSet:TDataSet;vWrtFld,vstTB:string):string;
begin
  Result := '';
  FrmSelQSMan := TFrmSelQSMan.Create(Application.MainForm);
  FrmSelQSMan.WrtSet := vWrtSet;
  FrmSelQSMan.WrtFld := vWrtFld;
  FrmSelQSMan.stTB := vstTB;
  if FrmSelQSMan.ShowModal=mrOK then begin
    Result := FrmSelQSMan.NewRule;
  end;
  FrmSelQSMan.Free;
end;

{ TFrmSelQSMan }

Procedure TFrmSelQSMan.OpenTimerTimer(Sender: TObject);
Begin
  Inherited;
  OpenTimer.Enabled := False;
  if Assigned(WrtSet) and WrtSet.Active then begin
    OldRule := GetSS(WrtSet,WrtFld);
  end;
  FreshSPMans;  //刷新审批人员
  FreshFldName;   //刷新字段列表
  SplitRules(OldRule);  //拆分规则
End;

procedure TFrmSelQSMan.BitBtn1Click(Sender: TObject);
begin
  inherited;
  FreshNewRules;   //根据配置刷新新的审批规则
  if NewRule<>'' then begin
    if Assigned(WrtSet) and WrtSet.Active then begin
      SampleData(WrtSet,WrtFld,NewRule);
    end;
    ModalResult := mrOk;
  end else begin
    MessageError('请先设置签审规则!');
  end;
end;

function TFrmSelQSMan.FindComboBox(sMc: string; Kdx: Integer): TcxComboBox;
var
  Cmp:TComponent;
begin
  Result:=nil;
  sMc:=Format('%s%d',[sMc,Kdx]);
  Cmp:=FindComponent(sMc);
  if (Cmp<>nil) and (Cmp is TcxComboBox) then begin
    Result:=TcxComboBox(Cmp);
  end;
end;

function TFrmSelQSMan.FindChkBox(Kdx: Integer): TcxCheckBox;
var
  Cmp:TComponent;
  sMc:string;
begin
  Result:=nil;
  sMc:=Format('CHk%d',[Kdx]);
  Cmp:=FindComponent(sMc);
  if (Cmp<>nil) and (Cmp is TcxCheckBox) then begin
    Result:=TcxCheckBox(Cmp);
  end;
end;

function TFrmSelQSMan.FindJeBox(Kdx: Integer): TcxTextEdit;
var
  Cmp:TComponent;
  sMc:string;
begin
  Result:=nil;
  sMc:=Format('Je%d',[Kdx]);
  Cmp:=FindComponent(sMc);
  if (Cmp<>nil) and (Cmp is TcxTextEdit) then begin
    Result:=TcxTextEdit(Cmp);
  end;
end;

procedure TFrmSelQSMan.FreshFldName;   //刷新字段列表
var
  Qry:TADOQuery;
  Idx,Kdx:Integer;
  Fld:string;
  BFld:TcxComboBox;
begin
  if stTB='' then Exit;
  Qry:=CreateAdoQ();
  try
    Fld1.Properties.Items.Clear;
    Qry.SQL.Text:='SELECT TOP 0 * FROM '+stTB;
    Qry.Open;
    for Idx := 0 to Qry.FieldCount - 1 do begin
      Fld:=Qry.Fields[Idx].FieldName;
      Fld1.Properties.Items.Add(Fld);
    end;
    Qry.Close;

    for Kdx := 2 to 99 do begin
      BFld:=FindComboBox('Fld',Kdx);
      if BFld=nil then Break;
      BFld.Properties.Items.Assign(Fld1.Properties.Items);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSelQSMan.FreshNewRules;   //根据配置刷新新的审批规则
var
  sRl, sXm, sFd, sTj, sJe: String;
  BChk:TcxCheckBox;
  BMc,BFld,BTj:TcxComboBox;
  Bje:TcxTextEdit;
  Kdx:Integer;
begin
  NewRule := '';

  for Kdx := 1 to 99 do begin
    BChk:=FindChkBox(Kdx);
    if Assigned(BChk)=False then Break;
    if BChk.Checked=False then Continue;

    BMc :=FindComboBox('Mc',Kdx);
    BFld:=FindComboBox('Fld',Kdx);
    BTj :=FindComboBox('Tj',Kdx);
    Bje :=FindJeBox(Kdx);

    sXm := Trim(BMc.Text);
    sFd := Trim(BFld.Text);
    sTj := Trim(BTj.Text);
    sJe := Trim(Bje.Text);

    if (sXm='') or (sJe='') then Continue;
    if sTj='' then begin
      sTj := '>';
      BTj.Text := sTj;
    end;

    sRl := Format('%s(%s%s%s)',[sXm,sFd,sTj,sje]);
    if NewRule<>'' then NewRule := NewRule+';';
    NewRule := NewRule + sRl;
  end;

  LblMsg.Caption := NewRule;
  LblMsg.Update;
end;

Procedure TFrmSelQSMan.FreshSPMans;  //刷新审批人员
var
  BMc:TcxComboBox;
  Kdx:Integer;
Begin
  Mc1.Properties.Items.Clear;
  FreshComboBox(Mc1.Properties.Items, '用户表', '姓名', '状态<>''已离职''');
  With Mc1.Properties.Items Do Begin
    Insert(0,'[订单跟单人员]');
    Insert(0,'[订单操作员]');
    Insert(0,'[订单业务主管]');
    Insert(0,'[订单理单人员]');
    Insert(0,'[订单业务员]');
    Insert(0,'[发票业务员]');
    Insert(0,'[辅料采购]');
    Insert(0,'[面料采购]');
    Insert(0,'[财务主管]');
    Insert(0,'[总经理]');
    Insert(0,'[主管]');
  End;
  for Kdx := 2 to 99 do begin
    BMc:=FindComboBox('Mc',Kdx);
    if BMc=nil then Break;
    BMc.Properties.Items.Assign(Mc1.Properties.Items);
  end;
End;

procedure TFrmSelQSMan.Je1PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  FreshNewRules;   //根据配置刷新新的审批规则
end;

procedure TFrmSelQSMan.LblMsgClick(Sender: TObject);
begin
  inherited;
  FreshNewRules;   //根据配置刷新新的审批规则
  CopyTo(LblMsg.Caption);
  MessageInformation(LblMsg.Caption);
end;

procedure TFrmSelQSMan.Mc1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FreshNewRules;   //根据配置刷新新的审批规则
end;

Procedure TFrmSelQSMan.SplitRules(sRules: String);  //拆分规则
Var
  LList: TStrings;
  Idx, Pat, aPos,Kdx: Integer;
  sRl, sXm, sFd, sTj, sJe: String;
  BChk:TcxCheckBox;
  BMc,BFld,BTj:TcxComboBox;
  Bje:TcxTextEdit;
Begin
  LblMsg.Caption := sRules;
  LList := TStringList.Create;
  Try
    SetStrToList(sRules, LList, ';');
    For Idx := 0 To LList.Count - 1 Do Begin
      sRl := LList.Strings[Idx];
      Pat := Pos('(', sRl);
      If Pat <= 0 Then Begin
        sXm := sRl;
        sFd :='';
        sTj := '';
        sJe := '';
      End
      Else Begin
        sXm := Copy(sRl, 1, Pat - 1);
        Delete(sRl, 1, Pat);
        sRl := StringReplace(sRl, '(', '', [rfReplaceAll, rfIgnoreCase]);
        sRl := StringReplace(sRl, ')', '', [rfReplaceAll, rfIgnoreCase]);
        If Pos('>=', sRl) > 0 Then Begin
          aPos := Pos('>=', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '>=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('>', sRl) > 0 Then Begin
          aPos := Pos('>', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '>';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('<=', sRl) > 0 Then Begin
          aPos := Pos('<=', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '<=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('<', sRl) > 0 Then Begin
          aPos := Pos('<', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '<';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('!=', sRl) > 0 Then Begin
          aPos := Pos('!=', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '!=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('=', sRl) > 0 Then Begin
          aPos := Pos('=', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '=';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('∈∈', sRl) > 0 Then Begin   //包含，相当于LIKE
          aPos := Pos('∈∈', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '∈∈';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else If Pos('!∈', sRl) > 0 Then Begin  //不包含
          aPos := Pos('!∈', sRl);
          sFd := Copy(sRl,1,aPos-1);  //获取字段名称
          sTj := '!∈';
          sRl := StringReplace(sRl, sFd+sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := sRl;
        End
        Else Begin
          sFd := '';
          sTj := '';
          sRl := StringReplace(sRl, sTj, '', [rfReplaceAll, rfIgnoreCase]);
          sJe := '';
        End;
      End;

      Kdx:=Idx+1;
      BChk:=FindChkBox(Kdx);
      BMc :=FindComboBox('Mc',Kdx);
      BFld:=FindComboBox('Fld',Kdx);
      BTj :=FindComboBox('Tj',Kdx);
      Bje :=FindJeBox(Kdx);
      
      if Assigned(BChk)=False then Break;

      BMc.Text:=sXm;
      BFld.Text:=sFd;
      BTj.Text:=sTj;
      Bje.Text:=sJe;
      BChk.Checked:=sXm<>'';
    End;
  Finally
    LList.Free;
  End;
End;

End.

