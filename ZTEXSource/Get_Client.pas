unit Get_Client;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxSplitter, dxPageControl, cxControls, ExtCtrls, AutoPnl,
  VirtualTrees, ImgList, DB, ADODB, Buttons, cxContainer, cxEdit, Clipbrd,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, StdCtrls, DBCtrls,
  Mask, Menus, RXCtrls, cxPC, cxGraphics;

Type
  PData = ^TData; //厂家
  TData = Packed Record
    CJBH, {厂家编号}
    CJMc, {厂家名称}
    CJJc: {厂家简称}String;
  End;

type
  TFrmGetClient = class(TForm)
    AutoPanel1: TAutoPanel;
    ImageList1: TImageList;
    MsgPnl: TPanel;
    Timer1: TTimer;
    PopupMenu1: TPopupMenu;
    FreshMnu: TMenuItem;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    Vst1: TVirtualStringTree;
    dxTabSheet2: TdxTabSheet;
    Vst2: TVirtualStringTree;
    AutoPanel4: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxTab1: TcxTabControl;
    AutoPanel5: TAutoPanel;
    AutoPanel6: TAutoPanel;
    OkBtn: TBitBtn;
    Label1: TLabel;
    BhRdo: TRadioButton;
    McRdo: TRadioButton;
    Bevel1: TBevel;
    RxLabel1: TRxLabel;
    MLbl: TLabel;
    CjListBox: TcxMRUEdit;
    JcChk: TRadioButton;
    procedure Vst2GetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      var Ghosted: Boolean; var ImageIndex: Integer);
    procedure Vst2GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      var CellText: WideString);
    procedure Vst1GetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      var Ghosted: Boolean; var ImageIndex: Integer);
    procedure Vst1GetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      var CellText: WideString);
    procedure Timer1Timer(Sender: TObject);
    procedure dxPageChange(Sender: TObject);
    procedure Vst1Change(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure FreshMnuClick(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
    procedure BhRdoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure Vst1DblClick(Sender: TObject);
  private
    { Private declarations }
    FLv:Integer;   {0:按编号;1:名称;2:简称}
    SelData:PData;  //当前选择的DATA
    EnMcList,CnMcList:TStringList;
    EnBhList,CnBHList:TStringList;
    EnJCList,CnJCList:TStringList;

    Procedure InitList;   {初始列表}
    Procedure InitKhTree; //刷新国外客户树
    Procedure InitCjTree; //刷新厂家树
    Function FRightCond(Khlb:Integer=1): String; //根据人员属性定义的查询条件

    Procedure ShowMsg(Msg: String = ''); //显示信息
    Procedure HideMsg; //隐藏信息
  public
    { Public declarations }
    aL:String;     //字段左边附加值 如: a.  B. 等
    aType:Integer;  //数据类型
    aRes:String;    //返回的条件
  end;

Function GetClient(aType:Integer;Owner:TForm=Nil;aL:String=''):String; {返回定义客户条件}

var
  FrmGetClient: TFrmGetClient;

implementation

uses MyPublic, Sv_Data, Values, Set_Color;

{$R *.dfm}

Function GetClient(aType:Integer;Owner:TForm=Nil;aL:String=''):String; {返回定义客户条件}
Begin
  Result:='';
  If Not Assigned(FrmGetClient) Then Begin
    FrmGetClient:=TFrmGetClient.Create(Owner);
  End;
  FrmGetClient.aType := aType ;
  FrmGetClient.aL := aL ;
  If FrmGetClient.ShowModal = MrOk Then Begin
    Result := Trim(FrmGetClient.aRes);  {返回的条件}
  End;
  FrmGetClient.Free ;
  FrmGetClient:=Nil;
End;

Function TFrmGetClient.FRightCond(Khlb:Integer=1): String; //根据人员属性定义的查询条件
Var
  Rs: String;
Begin
  Rs := ViewClientCond(Khlb=2); //查询客户资料的权限条件
  if Trim(Rs)='' then Rs:='(1=1)';
  Result := Trim(Rs);
End;


Procedure TFrmGetClient.ShowMsg(Msg: String = ''); //显示信息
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

Procedure TFrmGetClient.HideMsg; //隐藏信息
Begin
  MsgPnl.Tag := -1;
  If MsgPnl.Visible Then Begin
    MsgPnl.Visible := False;
    MsgPnl.SendToBack;
  End;
End;

Procedure TFrmGetClient.InitList; {初始列表}
Begin
  If Not Assigned(EnBhList) Then EnBhList:=TStringList.Create ;
  If Not Assigned(CnBhList) Then CnBhList:=TStringList.Create ;
  If Not Assigned(EnMcList) Then EnMcList:=TStringList.Create ;
  If Not Assigned(CnMcList) Then CnMcList:=TStringList.Create ;
  If Not Assigned(EnJCList) Then EnJCList:=TStringList.Create ;
  If Not Assigned(CnJCList) Then CnJCList:=TStringList.Create ;
End;

Procedure TFrmGetClient.InitKhTree; //刷新国外客户树
Var
  Qry: TAdoQuery;
  Pd1, Nd: PVirtualNode;
  OldGb: String;
  Gb, Khbh, KhMc,KhJc: String;
  Data: PData;
Begin
  OldGb := '@#$%^';
  Vst1.NodeDataSize := SizeOf(TData);
  Vst1.BeginUpdate;
  Vst1.Clear;
  InitList;    {初始列表}
  Qry := TAdoQuery.Create(Self);
  Screen.Cursor := CrSqlWait;
  Try
    ShowMsg('正在刷新国外客户资料库,请等待...'); //显示信息
    EnBhList.Clear ;
    EnJCList.Clear ;
    EnMcList.Clear ;
    Pd1 := Nil;
    With Vst1, Qry Do Begin
      Connection := SvData.AdoC;
      SQL.Text := 'Select Upper(国别) As 国别,客户编号,客户名称,客户简称 From 客户表';
      SQL.Add('Where '+FRightCond(1));
      SQL.Add('and (开发状态<>''意向'')');
      SQL.Add(' and 国别<>''中国'' and 国别<>''CHINA''');
      SQL.Add('Order By Upper(国别),客户名称');
      Try
        Open;
      Except
        Clipboard.AsText := SQL.Text ;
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
        End;
        KhBh := Trim(FieldByName('客户编号').AsString);
        KhMc := Trim(FieldByName('客户名称').AsString);
        KhJc := Trim(FieldByName('客户简称').AsString);
        EnBhList.Add(KhBh);
        EnJCList.Add(KhJC);
        EnMcList.Add(KhMc);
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
    EnBhList.Sort ;
    EnJCList.Sort ;
    EnMcList.Sort ;
    Case FLv Of
      0: CjListBox.Properties.LookupItems.Assign(EnBHList);
      1: CjListBox.Properties.LookupItems.Assign(EnMcList);
      2: CjListBox.Properties.LookupItems.Assign(EnJcList);
    End;
  Finally
    Screen.Cursor := CrDefault;
    HideMsg; //隐藏信息
    Vst1.EndUpdate;
    Qry.Free;
  End;
End;


Procedure TFrmGetClient.InitCjTree; //刷新厂家树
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
  InitList;     {初始列表}
  Qry := TAdoQuery.Create(Self);
  Screen.Cursor := CrSqlWait;
  Try
    ShowMsg('正在刷新厂商资料库,请等待...'); //显示信息
    CnBhList.Clear ;
    CnJCList.Clear ;
    CnMcList.Clear ;
    Pd1 := Nil;
    With Vst2, Qry Do Begin
      Connection := SvData.AdoC;
      SQL.Text := 'Select 城市,客户编号,客户名称,客户简称 From 客户表';
      SQL.Add('Where '+FRightCond(1));
      SQL.Add('and (开发状态<>''意向'')');
      SQL.Add(' and  国别=''中国''');
      SQL.Add('Order By 城市,客户名称');
      Try
        Open;
      Except
        Clipboard.AsText := SQL.Text ;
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
        End;
        CjBh := Trim(FieldByName('客户编号').AsString);
        CjMc := Trim(FieldByName('客户名称').AsString);
        CJJC := Trim(FieldByName('客户简称').AsString);
        CnBhList.Add(CjBh);
        CnJCList.Add(CjJc);
        CnMcList.Add(CjMc);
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
    CnBhList.Sort ;
    CnJCList.Sort ;
    CnMcList.Sort ;
    Case FLv Of
      0: CjListBox.Properties.LookupItems.Assign(CnBhList);
      1: CjListBox.Properties.LookupItems.Assign(CnMcList);
      2: CjListBox.Properties.LookupItems.Assign(CnJCList);
    End;
  Finally
    Screen.Cursor := CrDefault;
    HideMsg; //隐藏信息
    Vst2.EndUpdate;
    Qry.Free;
  End;
End;

procedure TFrmGetClient.Vst2GetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  var Ghosted: Boolean; var ImageIndex: Integer);
Var
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst2.GetNodeLevel(Node);
  Case Lv Of
    0: ImageIndex := 0;
    1: Begin
        If Node = Vst2.FocusedNode Then
          ImageIndex := 2
        Else
          ImageIndex := 1;
      End;
  End;
end;

procedure TFrmGetClient.Vst2GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: WideString);
Var
  Lv: Integer;
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst2.GetNodeLevel(Node);
  Data := Vst2.GetNodeData(Node);
  CellText := Trim(Data.CJMc);
  If CellText = '' Then Begin
    Case Lv Of
      0: CellText := '无名省份';
      1: CellText := '无名厂家';
    End;
  End;
end;

procedure TFrmGetClient.Vst1GetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  var Ghosted: Boolean; var ImageIndex: Integer);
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
end;

procedure TFrmGetClient.Vst1GetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: WideString);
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
end;

procedure TFrmGetClient.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := False ;
  InitKhTree; //刷新客户树
end;

procedure TFrmGetClient.dxPageChange(Sender: TObject);
begin
  Case DxPage.ActivePageIndex Of
    0: If Vst1.RootNodeCount=0 Then InitKhTree; //刷新厂家树
    1: If Vst2.RootNodeCount=0 Then InitCjTree; //刷新厂家树
  End;
end;

procedure TFrmGetClient.Vst1Change(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Data:PData;
  Lv:Integer;
begin
  If Not Assigned(Node) Then Exit;
  Lv:=Sender.GetNodeLevel(Node);
  If Lv=0 Then Exit;
  Data:=Sender.GetNodeData(Node);
  SelData:=Data;
  If BhRdo.Checked Then
    CjListBox.Text := Data.CJBH
  Else
    CjListBox.Text := Data.CJMc ;
end;

procedure TFrmGetClient.FreshMnuClick(Sender: TObject);
begin
  Case DxPage.ActivePageIndex Of
    0: InitKhTree; //刷新厂家树
    1: InitCjTree; //刷新厂家树
  End;
end;

procedure TFrmGetClient.cxTab1Change(Sender: TObject);
begin
  DxPage.ActivePageIndex := CxTab1.TabIndex ;
end;

procedure TFrmGetClient.BhRdoClick(Sender: TObject);
begin
  InitList;  {初始列表}
  FLv:=(Sender As TRadioButton).Tag ;   {0:按编号;1:名称;2:简称}
  If Not (Flv In [0..2]) Then FLv:=1;
  Case FLv{0:按编号;1:名称;2:简称} Of
    0: Begin
         MLbl.Caption := '编号:';
         If Assigned(SelData) Then
           CjListBox.Text := SelData.CJBH ;
         If CxTab1.TabIndex = 0 Then
           CjListBox.Properties.LookupItems.Assign(EnBhList)
         Else
           CjListBox.Properties.LookupItems.Assign(CnBhList);
       End;
    1: Begin
         MLbl.Caption := '名称:';
         If Assigned(SelData) Then
           CjListBox.Text := SelData.CJMc ;
         If CxTab1.TabIndex = 0 Then
           CjListBox.Properties.LookupItems.Assign(EnMcList)
         Else
           CjListBox.Properties.LookupItems.Assign(CnMcList);
       End;
    2: Begin
         MLbl.Caption := '简称:';
         If Assigned(SelData) Then
           CjListBox.Text := SelData.CJJc ;
         If CxTab1.TabIndex = 0 Then
           CjListBox.Properties.LookupItems.Assign(EnJCList)
         Else
           CjListBox.Properties.LookupItems.Assign(CnJCList);
       End;
  End;
end;

procedure TFrmGetClient.FormShow(Sender: TObject);
begin
  DxPage.HideTabs := True ;
  FLv:=1;   {0:按编号;1:名称;2:简称}
  McRdo.Checked := True ;
end;

procedure TFrmGetClient.FormCreate(Sender: TObject);
begin
  EnBhList:=TStringList.Create ;
  CnBhList:=TStringList.Create ;
  EnJCList:=TStringList.Create ;
  CnJCList:=TStringList.Create ;
  EnMcList:=TStringList.Create ;
  CnMcList:=TStringList.Create ;
end;

procedure TFrmGetClient.FormDestroy(Sender: TObject);
begin
  If Assigned(EnBhList) Then EnBhList.Free ;
  If Assigned(CnBhList) Then CnBHList.Free ;
  If Assigned(EnJCList) Then EnJCList.Free ;
  If Assigned(CnJCList) Then CnJCList.Free ;
  If Assigned(EnMcList) Then EnMcList.Free ;
  If Assigned(CnMcList) Then CnMcList.Free ;
end;

procedure TFrmGetClient.OkBtnClick(Sender: TObject);
Var
  KhFld,Rs,Txt:String;
begin
  Txt:=Trim(CjListBox.Text);
  If Txt='' Then Begin
    MoDalResult:=MrOk ;
    Exit;
  End;
  aL:=Trim(aL);  //日期字段左边值 如: a.  B. 等
  Case FLv Of {0:按编号;1:名称;2:简称}
    0: KhFld:='客户编号';   //外销合同
    1: KhFld:='客户名称';   //购销合同
    2: KhFld:='客户简称';   //单证数据
    Else Begin
      ShowMessage('超出设计范围!,请联系程序提供者!');
      Exit;
    End;
  End;
  KhFld:=aL+KhFld;
  Rs:='';
  Case FLv Of {0:按编号;1:名称;2:简称}
    0: Rs:= 'Upper('+KhFld+')='''+UpperCase(Txt)+'''';
    1: Rs:= KhFld+' Like ''%'+Txt+'%''';
    2: Rs:= 'Upper('+KhFld+')='''+UpperCase(Txt)+'''';
  End;
  aRes := Rs;
  ModalResult:=MrOk;
end;

procedure TFrmGetClient.Vst1DblClick(Sender: TObject);
Var
  Data:PData;
  Lv:Integer;
  Node: PVirtualNode;
  KhFld,Rs,Txt:String;
begin
  Node:=Vst1.FocusedNode ;
  If Not Assigned(Node) Then Exit;
  Lv:=Vst1.GetNodeLevel(Node);
  If Lv=0 Then Exit;
  Data:=Vst1.GetNodeData(Node);
  SelData:=Data;
  
  aL:=Trim(aL);  //日期字段左边值 如: a.  B. 等
  Case FLv Of {0:按编号;1:名称;2:简称}
    0: KhFld:='客户编号';   //外销合同
    1: KhFld:='客户名称';   //购销合同
    2: KhFld:='客户简称';   //单证数据
    Else Begin
      ShowMessage('超出设计范围!,请联系程序提供者!');
      Exit;
    End;
  End;
  KhFld:=aL+KhFld;
  Rs:='';
  Case FLv Of {0:按编号;1:名称;2:简称}
    0: Rs:= 'Upper('+KhFld+')='''+UpperCase(Txt)+'''';
    1: Rs:= KhFld+' Like ''%'+Txt+'%''';
    2: Rs:= 'Upper('+KhFld+')='''+UpperCase(Txt)+'''';
  End;
  aRes := Rs;
  ModalResult:=MrOk;
end;

end.
