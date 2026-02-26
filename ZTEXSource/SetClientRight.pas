Unit SetClientRight;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxSplitter,
  VirtualTrees, DB, ADODB, Menus;

Type
  TFrmSetCLient = Class(TForm)
    Vst1: TVirtualStringTree;
    cxSplitter1: TcxSplitter;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    SaveBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    Vst2: TVirtualStringTree;
    MsgPnl: TAutoPanel;
    PopupMenu1: TPopupMenu;
    SelAllMnu: TMenuItem;
    N2: TMenuItem;
    ClearMnu: TMenuItem;
    PopupMenu2: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    Rb3: TRadioButton;
    Procedure Rb1Click(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure Vst1GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure Vst2GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure Vst1Checked(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure Vst2Checked(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure SelAllMnuClick(Sender: TObject);
    Procedure ClearMnuClick(Sender: TObject);
    Procedure MenuItem1Click(Sender: TObject);
    Procedure MenuItem3Click(Sender: TObject);
    Procedure Rb3Click(Sender: TObject);
  Private
    { Private declarations }
    FModi: Boolean; //是否已经修改了数据
    FRbIdx: Integer;
    Procedure SetModi(Const Value: Boolean);
    Procedure FreshKhRight(KhMc: String; Init: Boolean = False); //刷新某客户的使用人员权限
  Public
    { Public declarations }
    isChina: Boolean;
    aCond: String; //传递过来的权限
    KhbhLists :string;  //默认传递过来的客户
    Procedure CreateClientTree; //创建客户权限树
    Procedure CreateUserTree; //创建用户树
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Type
  PKhData = ^TKHData;
  TKHData = Packed Record
    BH: string[50];
    Mc: String[200];   //名称
  End;

Type
  PYHData = ^TYHData;
  TYHData = Packed Record
    Mc //名称
    : String;
  End;

Function SetCRight(Cond: String; aIsChina: Boolean = False; aKhbhLists:string=''): Boolean;

Var
  FrmSetCLient: TFrmSetCLient;

Implementation

Uses Sv_Data, MyPublic;

{$R *.dfm}

Function SetCRight(Cond: String; aIsChina: Boolean = False; aKhbhLists:string=''): Boolean;
Begin
  With TFrmSetCLient.Create(Application) Do Begin
    aCond := Cond;
    isChina := aIsChina;
    KhbhLists := ','+aKhbhLists+',';
    ShowModal;
    Result := FModi;
    Free;
  End;
End;

Procedure TFrmSetCLient.SetModi(Const Value: Boolean);
Begin
  If FModi = Value Then Exit;
  FModi := Value;
  SaveBtn.Enabled := FModi;
End;

Procedure TFrmSetCLient.CreateUserTree; //创建用户树
Var
  Qry: TAdoQuery;
  Rd, Pd, Nd: PVirtualNode;
  YhData: PYhData;
  BM, OldBM, Mc: String;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst2.BeginUpdate;
  Try
    With Qry Do Begin
      SQL.Text := 'Select Distinct 部门名称,姓名 From 用户表';
      SQL.Add('Where 姓名>''''');
      SQL.Add('Order By 部门名称,姓名');
      Open;
      First;
      Vst2.Clear;
      Rd := Vst2.AddChild(Nil);
      YhData := Vst2.GetNodeData(Rd);
      YhData.Mc := '所有部门';
      Rd.CheckType := ctTriStateCheckBox;
      Rd.CheckState := csUncheckedNormal;
      Pd := Nil;
      OldBM := '!@#$';
      While Not Eof Do Begin
        BM := Trim(FieldByName('部门名称').AsString);
        Mc := Trim(FieldByName('姓名').AsString);
        If (BM <> OldBM) Then Begin
          Pd := Vst2.AddChild(Rd);
          YhData := Vst2.GetNodeData(Pd);
          YhData.Mc := BM;
          Pd.CheckType := ctTriStateCheckBox;
          Pd.CheckState := csUncheckedNormal;
          OldBM := BM;
        End;
        If FRbIdx = 2 Then Begin
          Nd := Vst2.AddChild(Pd);
          YhData := Vst2.GetNodeData(Nd);
          YhData.Mc := Mc;
          Nd.CheckType := ctTriStateCheckBox;
          Nd.CheckState := csUncheckedNormal;
        End;
        Next;
      End;
      Close;
      Vst2.Expanded[Rd] := True;
    End;
  Finally
    Vst2.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmSetCLient.CreateClientTree; //创建客户权限树
Var
  Qry: TAdoQuery;
  Rd, Pd, Nd: PVirtualNode;
  KhData: PKhData;
  Gb, OldGb,BH, Mc: String;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst1.BeginUpdate;
  Try
    With Qry Do Begin
      SQL.Text := 'Select Distinct 国别,客户编号,客户名称 From 客户表';
      SQL.Add('Where (客户名称>'''') And (ISNULL(删除,0)=0)');
      If isChina Then
        SQL.Add(' and 国别=''中国''')
      Else
        SQL.Add(' and 国别=''中国''');
      SQL.Add('Order By 国别,客户名称');
      Open;
      First;
      Vst1.Clear;
      Rd := Vst1.AddChild(Nil);
      KhData := Vst1.GetNodeData(Rd);
      KhData.Mc := '所有客户';
      Rd.CheckType := ctTriStateCheckBox;
      Rd.CheckState := csUncheckedNormal;
      Pd := Nil;
      OldGb := '!@#$';
      While Not Eof Do Begin
        Gb := Trim(FieldByName('国别').AsString);
        BH := Trim(FieldByName('客户编号').AsString);
        Mc := Trim(FieldByName('客户名称').AsString);
        If (Gb <> OldGb) Then Begin
          Pd := Vst1.AddChild(Rd);
          KhData := Vst1.GetNodeData(Pd);
          KhData.Mc := Gb;
          Pd.CheckType := ctTriStateCheckBox;
          Pd.CheckState := csUncheckedNormal;
          OldGb := Gb;
        End;
        Nd := Vst1.AddChild(Pd);
        KhData := Vst1.GetNodeData(Nd);
        KhData.BH := BH;
        KhData.Mc := Mc;
        Nd.CheckType := ctTriStateCheckBox;
        if Pos(','+BH+',',KhbhLists)>0 then begin
          Nd.CheckState := csCheckedNormal;
        end else begin
          Nd.CheckState := csUncheckedNormal;
        end;
        Next;
      End;
      Close;
    End;
    Vst1.Expanded[Rd] := True;
  Finally
    Vst1.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmSetCLient.Rb1Click(Sender: TObject);
Begin
  FRbIdx := (Sender As TRadioButton).Tag;
  CreateUserTree; //创建用户树
  SaveBtn.Enabled := Modi;
End;

Procedure TFrmSetCLient.FormShow(Sender: TObject);
Begin
  CreateClientTree; //创建客户权限树
  CreateUserTree; //创建用户树
End;

Procedure TFrmSetCLient.FormCreate(Sender: TObject);
Begin
  Vst1.NodeDataSize := SizeOf(TKHData);
  Vst2.NodeDataSize := SizeOf(TYHData);
  Rb2.Checked := True;
  FRbIdx := 2;
End;

Procedure TFrmSetCLient.Vst1GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  KhData: PKhData;
Begin
  If Not Assigned(Node) Then Exit;
  KhData := Vst1.GetNodeData(Node);
  CellText := KhData.Mc;
  If CellText = '' Then CellText := '无名称';
End;

Procedure TFrmSetCLient.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmSetCLient.Vst2GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  YhData: PYhData;
Begin
  If Not Assigned(Node) Then Exit;
  YhData := Vst2.GetNodeData(Node);
  CellText := YhData.Mc;
  If CellText = '' Then CellText := '无名称';
End;

Procedure TFrmSetCLient.SaveBtnClick(Sender: TObject);
Var
  KhMcs, BmMcs, Users: String;
  Node: PVirtualNode;
  Lv: Integer;
  KhData: PKhData;
  YhData: PYhData;
  Qry: TAdoQuery;
Begin
  KhMcs := '';
  Node := Vst1.GetFirst;
  While Assigned(Node) Do Begin
    Lv := Vst1.GetNodeLevel(Node);
    If (Lv = 2) And (Node.CheckState = csCheckedNormal) Then Begin
      KhData := Vst1.GetNodeData(Node);
      If khMcs <> '' Then KhMcs := KhMcs + ',';
      khMcs := KhMcs + '''' + KhData.Mc + '''';
    End;
    Node := Vst1.GetNext(Node);
  End;
  If Khmcs = '' Then Begin
    ShowMessage('没有选择要设置权限的客户,不能保存!');
  End;
  If KhMcs = '' Then KhMcs := '''''';
  KhMcs := '(' + KhMcs + ')';
  If FRbIdx = 3 Then Begin //仅仅跟注册人绑定
    Qry := TAdoQuery.Create(Application);
    Try
      With Qry Do Begin
        Connection := SvData.ADOC;
        SQL.Text := 'Update 客户表';
        SQL.Add('Set');
        SQL.Add('使用部门='';''+ISNULL(注册部门,''业务部'')+'';'',');
        SQL.Add('使用人员='';''+ISNULL(注册人,''管理员'')+'';''');
        SQL.Add('Where 客户名称 in ' + KhMcs);
        Try
          ExecSQL;
          SaveBtn.Enabled := False;
        Except
          ShowADOCError;
        End;
      End;
    Finally
      Qry.Free;
    End;
    Exit;
  End;
  Node := Vst2.GetFirst;
  BMmcs := '';
  Users := '';
  While Assigned(Node) Do Begin
    Lv := Vst2.GetNodeLevel(Node);
    If (Lv = 1) And (Node.CheckState = csCheckedNormal) Then Begin
      YhData := Vst2.GetNodeData(Node);
      If BMMcs <> '' Then BMMcs := BMMcs + ';';
      BMMcs := BMMcs + YhData.Mc;
    End;
    If (Lv = 2) And (Node.CheckState = csCheckedNormal) Then Begin
      YhData := Vst2.GetNodeData(Node);
      If USERs <> '' Then USERs := USERs + ';';
      USERs := USERs + YhData.Mc;
    End;
    Node := Vst2.GetNext(Node);
  End;
  If (BmMcs = '') And (Users = '') Then Begin
    ShowMessage('没有设置可使用的用户或部门!,不能保存数据');
    Exit;
  End;
  If BmMcs <> '' Then
    Bmmcs := ';' + Bmmcs + ';';
  If Users <> '' Then
    Users := ';' + Users + ';';
  If (BmMcs = '') And (Users = '') Then Exit;
  Qry := TAdoQuery.Create(Application);
  Try
    With Qry Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Update 客户表';
      SQL.Add('Set');
      If (BMMcs <> '') And (FRbIdx = 1) Then Begin
        SQL.Add('使用部门=''' + Bmmcs + '''');
      End;
      If (Users <> '') And (FRbIdx = 2) Then Begin
        If (BMMcs <> '') And (FRbIdx = 1) Then SQL.Add(',');
        SQL.Add('使用人员=''' + Users + '''');
      End;
      SQL.Add('Where 客户名称 in ' + KhMcs);
      Qry.ExecSQL;
      Modi := False;
    End;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmSetCLient.FreshKhRight(KhMc: String; Init: Boolean = False); //刷新某客户的使用人员权限
Var
  Lv: Integer;
  Qry: TAdoQuery;
  Node: PVirtualNode;
  YhData: PYhData;
  ZcBm, UseBm, ZcMan, UseMan: String;
Begin
  KhMc := Trim(KhMc);
  If KhMc = '' Then Exit;
  Qry := TAdoQuery.Create(Self);
  Vst2.BeginUpdate;
  Screen.Cursor := crSQLWait;
  Try
    MsgPnl.Visible := True;
    MsgPnl.BringToFront;
    Application.ProcessMessages;
    With Qry Do Begin
      Connection := SvData.ADOC;
      SQL.Text := 'Select 注册部门,使用部门,注册人,使用人员 From 客户表';
      SQL.Add('Where 客户名称=''' + KhMc + '''');
      Open;
      Application.ProcessMessages;
      If RecordCount > 0 Then Begin
        ZcBm := Trim(FieldByName('注册部门').AsString);
        ZcMan := Trim(FieldByName('注册人').AsString);
        UseBm := Trim(FieldByName('使用部门').AsString);
        UseMan := Trim(FieldByName('使用人员').AsString);
        If Pos(';' + ZcBm + ';', UseBm) = 0 Then
          UseBm := ';' + ZcBm + ';' + ZcBm;
        If Pos(';' + ZcMan + ';', UseMan) = 0 Then
          UseMan := ';' + ZcMan + ';' + UseMan;
        UseBm := ';' + UseBm + ';';
        UseMan := ';' + UseMan + ';';
        Node := Vst2.GetFirst;
        While Assigned(Node) Do Begin
          Application.ProcessMessages;
          If Init Then Node.CheckState := csUncheckedNormal;
          Lv := Vst2.GetNodeLevel(Node);
          YhData := Vst2.GetNodeData(Node);
          Case Lv Of
            1: Begin
                If Pos(';' + YhData.Mc + ';', UseBm) > 0 Then
                  Node.CheckState := cscheckedNormal;
              End;
            2: Begin
                If Pos(';' + YhData.Mc + ';', UseMan) > 0 Then
                  Node.CheckState := cscheckedNormal;
              End;
          End;
          Node := Vst2.GetNext(Node);
        End;
      End;
    End;
  Finally
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
    Screen.Cursor := crDefault;
    Vst2.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmSetCLient.Vst1Checked(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  KhData: PKhData;
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  If Node.CheckState = csUncheckedNormal Then Exit;
  Lv := Vst1.GetNodeLevel(Node);
  If Lv < 2 Then Exit;
  Khdata := Vst1.GetNodeData(Node);
  FreshKhRight(KhData.Mc); //刷新某客户的使用人员权限
End;

Procedure TFrmSetCLient.Vst2Checked(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Begin
  Modi := True;
End;

Procedure TFrmSetCLient.SelAllMnuClick(Sender: TObject);
Var
  Node: PVirtualNode;
Begin
  Vst1.BeginUpdate;
  Try
    Node := Vst1.GetFirst;
    While Assigned(Node) Do Begin
      Node.CheckState := cscheckedNormal;
      Node := Vst1.GetNext(Node);
    End;
  Finally
    Vst1.EndUpdate;
  End;
End;

Procedure TFrmSetCLient.ClearMnuClick(Sender: TObject);
Var
  Node: PVirtualNode;
Begin
  Vst1.BeginUpdate;
  Try
    Node := Vst1.GetFirst;
    While Assigned(Node) Do Begin
      Node.CheckState := csuncheckedNormal;
      Node := Vst1.GetNext(Node);
    End;
  Finally
    Vst1.EndUpdate;
  End;
End;

Procedure TFrmSetCLient.MenuItem1Click(Sender: TObject);
Var
  Node: PVirtualNode;
Begin
  Vst2.BeginUpdate;
  Try
    Node := Vst2.GetFirst;
    While Assigned(Node) Do Begin
      Node.CheckState := cscheckedNormal;
      Node := Vst2.GetNext(Node);
    End;
    Modi := True;
  Finally
    Vst2.EndUpdate;
  End;
End;

Procedure TFrmSetCLient.MenuItem3Click(Sender: TObject);
Var
  Node: PVirtualNode;
Begin
  Vst2.BeginUpdate;
  Try
    Node := Vst2.GetFirst;
    While Assigned(Node) Do Begin
      Node.CheckState := csuncheckedNormal;
      Node := Vst2.GetNext(Node);
    End;
    Modi := False;
  Finally
    Vst2.EndUpdate;
  End;
End;

Procedure TFrmSetCLient.Rb3Click(Sender: TObject);
Begin
  FRbIdx := (Sender As TRadioButton).Tag;
  SaveBtn.Enabled := True;
End;

End.

