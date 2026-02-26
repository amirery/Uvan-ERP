Unit SelClientNew;

Interface            

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxSplitter, dxPageControl, cxControls, ExtCtrls, AutoPnl,
  VirtualTrees, ImgList, DB, ADODB, Buttons, cxContainer, cxEdit, Clipbrd,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, StdCtrls, DBCtrls,
  Mask, Menus, cxPC, cxGraphics, Base_Frm;

Type
  TFrmNewSelClinet = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    EditPnl: TAutoPanel;
    cxSplitter1: TcxSplitter;
    ImageList1: TImageList;
    MsgPnl: TPanel;
    Label2: TLabel;
    CjListBox: TcxMRUEdit;
    GoBtn2: TSpeedButton;
    Timer1: TTimer;
    KhInfo: TADOQuery;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    KhInfos: TDataSource;
    Label3: TLabel;
    DBEdit2: TDBEdit;
    Label4: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    Label6: TLabel;
    DBMemo2: TDBMemo;
    Label7: TLabel;
    DBEdit4: TDBEdit;
    Label8: TLabel;
    DBEdit5: TDBEdit;
    Label9: TLabel;
    DBEdit6: TDBEdit;
    Label10: TLabel;
    DBEdit7: TDBEdit;
    Label11: TLabel;
    DBEdit8: TDBEdit;
    Label12: TLabel;
    DBEdit9: TDBEdit;
    Label13: TLabel;
    DBEdit10: TDBEdit;
    Label14: TLabel;
    DBEdit11: TDBEdit;
    Label15: TLabel;
    DBEdit12: TDBEdit;
    Label16: TLabel;
    DBEdit13: TDBEdit;
    SBtnAdd: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SaveBtn: TSpeedButton;
    AutoPanel3: TAutoPanel;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    Vst1: TVirtualStringTree;
    dxTabSheet2: TdxTabSheet;
    Vst2: TVirtualStringTree;
    PopupMenu1: TPopupMenu;
    FreshMnu: TMenuItem;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cxTabSheet1: TcxTabSheet;
    Vst3: TVirtualStringTree;
    Procedure Vst2GetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure Vst2GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure Vst1GetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure Vst1GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure Timer1Timer(Sender: TObject);
    Procedure dxPageChange(Sender: TObject);
    Procedure Vst1Change(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FreshMnuClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure Vst2DblClick(Sender: TObject);
    Procedure BitBtn1Click(Sender: TObject);
    Procedure SBtnAddClick(Sender: TObject);
    Procedure KhInfoAfterEdit(DataSet: TDataSet);
    Procedure SpeedButton2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
    Procedure InitKhTree; //刷新厂家树
    Procedure InitCjTree; //刷新厂家树
    Procedure InitHDTree; //刷新货代树

    Procedure ShowMsg(Msg: String = ''); //显示信息
    Procedure HideMsg; //隐藏信息
  Public
    { Public declarations }
    aRetuFld: String; //返回的字段名称
    aClientType: Integer; {0:全部;1:国外;2:中国}
    aReValue: String; {返回的值}
  End;

Type
  PData = ^TData; //厂家
  TData = Packed Record
    CJBH, {厂家编号}
    CJMc, {厂家名称}
    CJJc: {厂家简称} String;
  End;

Function _GetClientInfo(ReturnFieldName {返回的字段名称}: String = ''; ClientType {0:全部;1:国外;2:中国}: Integer = 0): String;
Procedure _Update_ClientInfo(BhOrJc: String; WrtDataSet: TDataSet); //将客户信息写入表

Var
  FrmNewSelClinet: TFrmNewSelClinet;

Implementation

Uses MyPublic, Sv_Data, Values, Set_Color;

{$R *.dfm}

Function _GetClientInfo(ReturnFieldName {返回的字段名称}: String = ''; ClientType {0:全部;1:国外;2:中国}: Integer = 0): String;
var
  sValue:string;
Begin
  Result := '';
  If Not Assigned(FrmNewSelClinet) Then Begin
    FrmNewSelClinet := TFrmNewSelClinet.Create(Application);
  End
  Else Begin
    If (FrmNewSelClinet.aRetuFld <> ReturnFieldName) Or
      (FrmNewSelClinet.aClientType <> ClientType) Then Begin
      FrmNewSelClinet.Free;
      FrmNewSelClinet := TFrmNewSelClinet.Create(Application);
    End;
  End;
  FrmNewSelClinet.aRetuFld := ReturnFieldName;
  FrmNewSelClinet.aClientType := ClientType;
  If FrmNewSelClinet.ShowModal = MrOk Then Begin
    sValue:= Trim(FrmNewSelClinet.aReValue); {返回的值}
    Result := sValue; {返回的值}
    if FrmNewSelClinet.dxPage.ActivePageIndex=2 then begin
      Result := '[HD]'+ sValue; {返回的值}
    end;
  End;
End;

Procedure _Update_ClientInfo(BhOrJc: String; WrtDataSet: TDataSet); //将客户信息写入表
Var
  Qry: TAdoQuery;
  isHD:Boolean;
Begin
  isHD:= SameText(Copy(BhOrJc,1,4),'[HD]');
  Qry := TAdoQuery.Create(Nil);
  Qry.Connection := SvData.ADOC;
  if isHD=False then begin
    Qry.SQL.Text := 'Select * From 客户表 ';
    Qry.SQL.Add('Where (客户编号=' + AddYH(BhOrJc) +
               ') Or (客户简称=' + AddYH(BhOrJc) +
               ') Or (客户名称=' + AddYH(BhOrJc) + ')');
  end else begin
    Delete(BhOrJc,1,4);
    Qry.SQL.Text := 'Select ''货代'' as 城市,编码 as 客户编号,货代名称 as 客户名称,';
    Qry.SQL.Add(' 简称 as 客户简称,电话 as 客户电话,联系人 as 客户联系人,''中国'' as 国别, ');
    Qry.SQL.Add(' 邮编 as 客户邮编');
    Qry.SQL.Add(' From F_贷代公司' );
    Qry.SQL.Add('Where (编码=' + AddYH(BhOrJc) +
               ') Or (简称=' + AddYH(BhOrJc) +
               ') Or (货代名称=' + AddYH(BhOrJc) + ')');
  end;
  Try
    Qry.Open;
    If Qry.RecordCount > 0 Then Begin
      CopyRecord(Qry, WrtDataSet,'使用人员,备注');
      SampleData(WrtDataSet,'工厂编号',Qry,'客户编号');
      SampleData(WrtDataSet,'工厂简称',Qry,'客户简称');
      SampleData(WrtDataSet,'工厂名称',Qry,'客户名称');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;

End;

Procedure TFrmNewSelClinet.ShowMsg(Msg: String = ''); //显示信息
Begin
  If MsgPnl.Tag < 1 Then Begin
    MsgPnl.Left := (Width - MsgPnl.Width) Div 2;
    MsgPnl.Top := (Height - MsgPnl.Height) Div 2;
    MsgPnl.Tag := 1;
    MsgPnl.BringToFront;
  End;
  If Not MsgPnl.Visible Then MsgPnl.Visible := True;
  If Msg <> '' Then
    MsgPnl.Caption := Msg;
  Application.ProcessMessages;
End;

Procedure TFrmNewSelClinet.HideMsg; //隐藏信息
Begin
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

Procedure TFrmNewSelClinet.InitKhTree; //刷新外商树
Var
  Qry: TAdoQuery;
  Pd1, Nd: PVirtualNode;
  OldGb: String;
  Gb, Khbh, KhMc, KhJc: String;
  Data: PData;
Begin
  OldGb := '@#$%^';
  Vst1.NodeDataSize := SizeOf(TData);
  Vst1.BeginUpdate;
  Vst1.Clear;
  Qry := TAdoQuery.Create(Self);
  Screen.Cursor := CrSqlWait;
  Try
    ShowMsg('正在刷新国外客户资料库,请等待...'); //显示信息
    CjListBox.Properties.LookupItems.Clear;
    Pd1 := Nil;
    With Vst1, Qry Do Begin
      Connection := SvData.AdoC;
      SQL.Text := 'Select Upper(国别) As 国别,客户编号,客户名称,客户简称 From 客户表';
      SQL.Add('Where (开发状态<>''意向'')');
      SQL.Add(' and (国别<>''中国'' And Upper(国别)<>''CHINA'') And (ISNULL(删除,0)=0)');
      Case ViewClientType Of
        0: begin
             if (Pos('H', PJob) <> 0){采购人员} then begin 
               Qry.SQL.Add(' And ((CHARINDEX(' + AddYH(PBmmc) + ',使用部门)>0)');
               Qry.SQL.Add(' OR (注册人=' + AddYH(PuserName) + ')');
               Qry.SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
             end;
           end;
        1: Begin //部门经理
            SQL.Add(' And ((CHARINDEX(' + AddYH(PBmmc) + ',使用部门)>0)');
            SQL.Add(' OR (注册人=' + AddYH(PuserName) + ')');
            SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
          End;
        2: Begin //业务员
            SQL.Add(' And ((注册人=' + AddYH(PuserName) + ')');
            SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
          End;
      End;
      if AddKhJcLimitCond('')<>'' then begin
        SQL.Add(' and '+ AddKhJcLimitCond(''));
      end;
      SQL.Add('Order By Upper(国别),客户名称');
      Try
        Open;
      Except
        Clipboard.AsText := SQL.Text;
      End;
      First;
      While (Not Eof) Do Begin
        Gb := Trim(FieldByName('国别').AsString);
        If Gb <> OldGb Then Begin
          Pd1 := AddChild(Nil);
          Data := GetNodeData(Pd1);
          Data.CJBH := Gb;
          Data.CJMc := Gb;
          OldGb := Gb;
          CjListBox.Properties.LookupItems.Add(Gb);
        End;
        KhBh := Trim(FieldByName('客户编号').AsString);
        KhMc := Trim(FieldByName('客户名称').AsString);
        KhJc := Trim(FieldByName('客户简称').AsString);
        CjListBox.Properties.LookupItems.Add(KhMc);
        ShowMsg(KhMc); //显示信息
        Nd := AddChild(Pd1);
        Data := GetNodeData(Nd);
        Data.CjBH := KhBh;
        Data.CjMc := KhMc;
        Data.CJJc := KhJc;
        Next;
      End;
      Close;
    End;
  Finally
    Screen.Cursor := CrDefault;
    HideMsg; //隐藏信息
    Vst1.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmNewSelClinet.InitCjTree; //刷新厂家树
Var
  Qry: TAdoQuery;
  Pd1, Nd: PVirtualNode;
  OldCity: String;
  City, Cjbh, CjMc, CJJC: String;
  Data: PData;
Begin
  OldCity := '@#$%^';
  Vst2.NodeDataSize := SizeOf(TData);
  Vst2.BeginUpdate;
  Vst2.Clear;
  Qry := TAdoQuery.Create(Self);
  Screen.Cursor := CrSqlWait;
  Try
    ShowMsg('正在刷新厂商资料库,请等待...'); //显示信息
    CjListBox.Properties.LookupItems.Clear;
    Pd1 := Nil;
    With Vst2, Qry Do Begin
      Connection := SvData.AdoC;
      SQL.Text := 'Select 城市,客户编号,客户名称,客户简称 From 客户表';
      SQL.Add(' Where (开发状态<>''意向'')');
      SQL.Add(' and (国别=''中国'' Or Upper(国别)=''CHINA'') And (ISNULL(删除,0)=0)');
      Case ViewClientType Of
        0: ; //全部数据
        1: Begin //部门经理
            SQL.Add(' And ((CHARINDEX(' + AddYH(PBmmc) + ',使用部门)>0)');
            SQL.Add(' OR (注册人=' + AddYH(PuserName) + ')');
            SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
          End;
        2: Begin //业务员
            SQL.Add(' And ((注册人=' + AddYH(PuserName) + ')');
            SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
          End;
      End;
      SQL.Add('Order By 城市,客户名称');
      Try
        Open;
      Except
        Clipboard.AsText := SQL.Text;
      End;
      First;
      While (Not Eof) Do Begin
        City := Trim(FieldByName('城市').AsString);
        If City <> OldCity Then Begin
          Pd1 := AddChild(Nil);
          Data := GetNodeData(Pd1);
          Data.CJBH := City;
          Data.CJMc := City;
          OldCity := City;
          CjListBox.Properties.LookupItems.Add(City);
        End;
        CjBh := Trim(FieldByName('客户编号').AsString);
        CjMc := Trim(FieldByName('客户名称').AsString);
        CJJC := Trim(FieldByName('客户简称').AsString);
        CjListBox.Properties.LookupItems.Add(CjMc);
        ShowMsg(CjMc); //显示信息
        Nd := AddChild(Pd1);
        Data := GetNodeData(Nd);
        Data.CjBH := CjBh;
        Data.CjMc := CjMc;
        Data.CJJc := CjJC;
        Next;
      End;
      Close;
    End;
  Finally
    Screen.Cursor := CrDefault;
    HideMsg; //隐藏信息
    Vst2.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmNewSelClinet.InitHDTree; //刷新货代树
Var
  Qry: TAdoQuery;
  Pd1, Nd: PVirtualNode;
  OldCity: String;
  City, Cjbh, CjMc, CJJC: String;
  Data: PData;
Begin
  OldCity := '@#$%^';
  Vst3.NodeDataSize := SizeOf(TData);
  Vst3.BeginUpdate;
  Vst3.Clear;
  Qry := TAdoQuery.Create(Self);
  Screen.Cursor := CrSqlWait;
  Try
    ShowMsg('正在刷新货代资料库,请等待...'); //显示信息
    CjListBox.Properties.LookupItems.Clear;
    Pd1 := Nil;
    With Vst3, Qry Do Begin
      Connection := SvData.AdoC;
      SQL.Text := 'Select ''货代'' as 城市,编码 as 客户编号,货代名称 as 客户名称,简称 as 客户简称 From F_贷代公司';
      SQL.Add('Order By 货代名称');
      Try
        Open;
      Except
        Clipboard.AsText := SQL.Text;
        ShowADOCError(SQL.Text);
      End;
      First;
      While (Not Eof) Do Begin
        City := Trim(FieldByName('城市').AsString);
        If City <> OldCity Then Begin
          Pd1 := AddChild(Nil);
          Data := GetNodeData(Pd1);
          Data.CJBH := City;
          Data.CJMc := City;
          OldCity := City;
          CjListBox.Properties.LookupItems.Add(City);
        End;
        CjBh := Trim(FieldByName('客户编号').AsString);
        CjMc := Trim(FieldByName('客户名称').AsString);
        CJJC := Trim(FieldByName('客户简称').AsString);
        CjListBox.Properties.LookupItems.Add(CjMc);
        ShowMsg(CjMc); //显示信息
        Nd := AddChild(Pd1);
        Data := GetNodeData(Nd);
        Data.CjBH := CjBh;
        Data.CjMc := CjMc;
        Data.CJJc := CjJC;
        Next;
      End;
      Close;
    End;
  Finally
    Screen.Cursor := CrDefault;
    HideMsg; //隐藏信息
    Vst3.EndUpdate;
    Qry.Free;
  End;
  Vst3.FullExpand();
End;

Procedure TFrmNewSelClinet.Vst2GetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Var
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Sender.GetNodeLevel(Node);
  Case Lv Of
    0: ImageIndex := 0;
    1: Begin
        If Node = Sender.FocusedNode Then
          ImageIndex := 2
        Else
          ImageIndex := 1;
      End;
  End;
End;

Procedure TFrmNewSelClinet.Vst2GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Lv: Integer;
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Sender.GetNodeLevel(Node);
  Data := Sender.GetNodeData(Node);
  CellText := Trim(Data.CJMc);
  If CellText = '' Then Begin
    Case Lv Of
      0: CellText := '无名省份';
      1: CellText := '无名厂家';
    End;
  End;
End;

Procedure TFrmNewSelClinet.Vst1GetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Var
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst1.GetNodeLevel(Node);
  Case Lv Of
    0: ImageIndex := 0;
    1: Begin
        If Node = Vst1.FocusedNode Then
          ImageIndex := 2
        Else
          ImageIndex := 1;
      End;
  End;
End;

Procedure TFrmNewSelClinet.Vst1GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Lv: Integer;
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst1.GetNodeLevel(Node);
  Data := Vst1.GetNodeData(Node);
  CellText := Trim(Data.CJMc);
  If CellText = '' Then Begin
    Case Lv Of
      0: CellText := 'None';
      1: CellText := 'None Name';
    End;
  End;
End;

Procedure TFrmNewSelClinet.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  Case aClientType Of
    0, 1: InitKhTree; //刷新厂家树
    2: InitCjTree; //刷新厂家树
  End;
End;

Procedure TFrmNewSelClinet.dxPageChange(Sender: TObject);
Begin
  Case DxPage.ActivePageIndex Of
    0:
      If Vst1.RootNodeCount = 0 Then InitKhTree; //刷新厂家树
    1:
      If Vst2.RootNodeCount = 0 Then InitCjTree; //刷新厂家树
    2:If Vst3.RootNodeCount = 0 Then InitHDTree; //刷新货代树
  End;
End;

Procedure TFrmNewSelClinet.Vst1Change(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Data: PData;
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Sender.GetNodeLevel(Node);
  Data := Sender.GetNodeData(Node);
  If aRetuFld {返回的字段名称} = '客户编号' Then
    aReValue {返回的值} := Data.CJBH
  Else
    If aRetuFld = '客户名称' Then
    aReValue {返回的值} := Data.CJMc
  Else
    If aRetuFld = '客户简称' Then
    aReValue {返回的值} := Data.CJJc
  Else
    aReValue {返回的值} := Data.CJBH;
  if Trim(aReValue)='' then begin
    if Trim(Data.CJBH)<>'' then
      aReValue:=Data.CJBH
    else if Trim(Data.CJJc)<>'' then
      aReValue:=Data.CJJc
    else
      aReValue:=Data.CJMc;
  end;
  SetColor(EditPnl, (Lv <> 0) And IsAdmin and (ManType=0));
  if (dxPage.ActivePageIndex in [0,1]) then begin
    if KhInfo.Active then KhInfo.Close;
    KhInfo.SQL.Text:='Select * From 客户表 Where 客户编号=''''';
    ReplaceSQLSet(KhInfo, '客户编号=''' + Data.CJBH + '''');
  end else begin
    if KhInfo.Active then KhInfo.Close;
    KhInfo.SQL.Clear;
    KhInfo.SQL.Text := 'Select ''货代'' as 城市,编码 as 客户编号,货代名称 as 客户名称,';
    KhInfo.SQL.Add(' 简称 as 客户简称,电话 as 客户电话,联系人 as 客户联系人,''中国'' as 国别, ');
    KhInfo.SQL.Add(' 邮编 as 客户邮编,地址 as 客户地址,地址 as 样品地址,传真 as 客户传真,');
    KhInfo.SQL.Add(' EMail as 电子邮件,'''' as 客户网址,'''' as 开户银行,'''' as 银行帐号');
    KhInfo.SQL.Add(' From F_贷代公司' );
    KhInfo.SQL.Add('Where (编码=' + AddYH(Data.CJBH) +
               ') Or (简称=' + AddYH(Data.CJJc) +
               ') Or (货代名称=' + AddYH(Data.CJMc) + ')');
  end;
  Try
    KhInfo.Open;
  Except
    Copyto(KhInfo.SQL.Text);
  End;
End;

procedure TFrmNewSelClinet.FormCreate(Sender: TObject);
begin
  Case aClientType Of
    0: Begin
        DxPage.HideTabs := False;
        DxPage.Pages[0].Enabled := True;
        DxPage.Pages[1].Enabled := True;
        DxPage.ActivePageIndex := 0;
      End;
    1: Begin
        DxPage.HideTabs := True;
        DxPage.Pages[0].Enabled := True;
        DxPage.Pages[1].Enabled := False;
        DxPage.ActivePageIndex := 0;
      End;
    2: Begin
        DxPage.HideTabs := False;
        DxPage.Pages[0].Enabled := False;
        DxPage.Pages[1].Enabled := True;
        DxPage.ActivePageIndex := 1;
      End;
  End;
  SetColor(EditPnl, False);
end;

Procedure TFrmNewSelClinet.FreshMnuClick(Sender: TObject);
Begin
  Case DxPage.ActivePageIndex Of
    0: InitKhTree; //刷新厂家树
    1: InitCjTree; //刷新厂家树
    2: InitHDTree; //刷新货代树
  End;
End;

Procedure TFrmNewSelClinet.SaveBtnClick(Sender: TObject);
Begin
  if not (dxPage.ActivePageIndex in [0,1]) then exit;
  If KhInfo.State In [DsEdit, DsInsert] Then
    KhInfo.Post;
  SaveBtn.Enabled := False;
End;

Procedure TFrmNewSelClinet.Vst2DblClick(Sender: TObject);
Var
  Node: PVirtualNode;
  Data: PData;
  Lv: Integer;
Begin
  Node := (Sender As TBaseVirtualTree).FocusedNode;
  If Not Assigned(Node) Then Exit;
  Lv := (Sender As TBaseVirtualTree).GetNodeLevel(Node);
  If Lv = 0 Then Exit;
  Data := (Sender As TBaseVirtualTree).GetNodeData(Node);
  If aRetuFld {返回的字段名称} = '客户编号' Then
    aReValue {返回的值} := Data.CJBH
  Else
    If aRetuFld = '客户名称' Then
    aReValue {返回的值} := Data.CJMc
  Else
    If aRetuFld = '客户简称' Then
    aReValue {返回的值} := Data.CJJc
  Else
    aReValue {返回的值} := Data.CJBH;
  MoDalResult := MrOk;
End;

Procedure TFrmNewSelClinet.BitBtn1Click(Sender: TObject);
Var
  Node: PVirtualNode;
  Lv: Integer;
Begin
  Node := Nil;
  Lv := -1;
  Case DxPage.ActivePageIndex Of
    0: Begin
        Node := Vst1.FocusedNode;
        If Not Assigned(Node) Then Exit;
        Lv := Vst1.GetNodeLevel(Node);
      End;
    1: Begin
        Node := Vst2.FocusedNode;
        If Not Assigned(Node) Then Exit;
        Lv := Vst2.GetNodeLevel(Node);
      End;
    2: Begin
        Node := Vst3.FocusedNode;
        If Not Assigned(Node) Then Exit;
        Lv := Vst3.GetNodeLevel(Node);
      End;
  End;
  If Not Assigned(Node) Then Exit;
  If Lv <= 0 Then Begin
    ShowMessage('请选择具体的客户');
    Exit;
  End;
  ModalResult := MrOk;
End;

Procedure TFrmNewSelClinet.SBtnAddClick(Sender: TObject);
Var
  Gb, GbBh, KhBh: String;
Begin
  if not (dxPage.ActivePageIndex in [0,1]) then exit;
  If Not KhInfo.Active Then Exit;
  If Not AllowNew {允许点击新建按钮} Then Exit;
  If DxPage.ActivePageIndex = 0 Then
    Gb := Trim(KhInfo.FieldByName('国别').AsString)
  Else
    Gb := Trim(KhInfo.FieldByName('城市').AsString);
  GbBh := GetFldValue('F_地区国别', '编号', '英文名=''' + Gb + '''');
  If GbBh = '' Then Begin
    ShowMessage('[' + Gb + ']没有设立编号或不存在!');
    Exit;
  End;
  KhBh := GetNextMaxNo('客户表', '客户编号', Gbbh, 4);
  KhInfo.Append;
  KhInfo.FieldByName('客户编号').AsString := KhBh;
  KhInfo.FieldByName('客户名称').AsString := '新客户名称';
  If DxPage.ActivePageIndex = 0 Then Begin
    KhInfo.FieldByName('国别').AsString := Gb;
  End
  Else Begin
    KhInfo.FieldByName('中国').AsString := '中国';
    KhInfo.FieldByName('城市').AsString := Gb;
  End;
  KhInfo.FieldByName('注册部门').AsString := PBmMc;
  KhInfo.FieldByName('注册人').AsString := PUserName;
  KhInfo.FieldByName('使用部门').AsString := ';' + PBmMc + ';';
  KhInfo.FieldByName('使用人员').AsString := ';' + PUserName + ';';
  KhInfo.Post;
End;

Procedure TFrmNewSelClinet.KhInfoAfterEdit(DataSet: TDataSet);
Begin
  If IsAdmin And AllowEdit {允许点击编辑按钮} Then
    SaveBtn.Enabled := True;
End;

Procedure TFrmNewSelClinet.SpeedButton2Click(Sender: TObject);
Begin
  if not (dxPage.ActivePageIndex in [0,1]) then exit;
  If Not (AllowDel And IsAdmin) Then Exit; //允许点击删除按钮
  If MessageDlg('你确认想删除该客户资料吗?', MtWarning, [MbYes, MbCancel], 0) <> MrYes Then
    Exit;
  KhInfo.Delete;
End;

End.

