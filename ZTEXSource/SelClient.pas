Unit SelClient;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, VirtualTrees, DB, ADODB, ImgList, cxProgressBar, cxControls,
  cxContainer, cxEdit, cxLabel, ExtCtrls, AutoPnl, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxMRUEdit, StdCtrls, Buttons, cxGraphics, Base_Frm, cxPC;

Type
  TFrmSelClient = Class(TFrmBase)
    ImageList1: TImageList;
    MsgPnl: TAutoPanel;
    cxLabel1: TcxLabel;
    cBar: TcxProgressBar;
    Timer1: TTimer;
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    GoBtn: TSpeedButton;
    AbtSeeBtn: TSpeedButton;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    ALLBtn: TSpeedButton;
    SeeBox: TcxTextEdit;
    PnlMain: TAutoPanel;
    Vst: TVirtualStringTree;
    PnlLx: TAutoPanel;
    cxTab1: TcxTabControl;
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure VstGetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure Timer1Timer(Sender: TObject);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure VstCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
    Procedure VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure GoBtnClick(Sender: TObject);
    Procedure AbtSeeBtnClick(Sender: TObject);
    Procedure VstKeyPress(Sender: TObject; Var Key: Char);
    Procedure VstDblClick(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxPage1Change(Sender: TObject);
    procedure ALLBtnClick(Sender: TObject);
    procedure SeeBoxKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxTab1Change(Sender: TObject);
  Private
    { Private declarations }
    FKhType:Integer;   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
    StopChange: Boolean;
    procedure SetKhType(const Value:Integer);
    Procedure InitTree; //初始化树
  Public
    { Public declarations }
    aReFld: String; //返回的字段
    aCond: String; //刷选条件
    ReBh: String; //返回的客户编号
    AllowYX:Boolean;  //{允许使用意向客户}
    WrtSet:TDataSet;   
    property KhType:Integer read FKhType write SetKhType;       {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Bh, //编号
    Mc, //名称
    JM, //简码
    PY, //拼音简码
    QSZT, //签审状态
    Lx    //客户类型
    : String;
  End;

Function MySelClient(ReFld: String ; aKhType:Integer=0; Cond: String = '';
         aAllowYX:Boolean=False{允许使用意向客户}): String; overload; //返回客户
Function MySelClient(aIsChina: Boolean; ReFld: String = ''; Cond: String = '';
          aAllowYX:Boolean=False): String; overload; //返回客户
Function MySelClient(aWrtSet:TDataSet): String; overload; //返回客户简称


procedure WriteClientInfo(WrtSet:TDataSet;KhJcOrBh:string); overload;  //根据客户简称写入客户信息
procedure WriteClientInfo(WrtSet:TDataSet;KhJcOrBh:string;BhJcMcFld:string{'客户编号;客户简称;客户名称'}); overload;  //根据客户简称写入客户信息

Var
  FrmSelClient: TFrmSelClient;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values, Sign_unit;

{$R *.dfm}

Function MySelClient(ReFld: String ; aKhType:Integer=0; Cond: String = '';aAllowYX:Boolean=False{允许使用意向客户}): String; overload; //返回客户
begin
  if ReFld='' then ReFld :='客户简称';
  Result := '';
  FrmSelClient := TFrmSelClient.Create(Application);
  FrmSelClient.KhType := aKhType;
  FrmSelClient.aReFld := ReFld;
  FrmSelClient.aCond := Cond;
  FrmSelClient.AllowYX := aAllowYX;
  If FrmSelClient.ShowModal = MrOk Then Begin
    Result := Trim(FrmSelClient.ReBh); //返回的客户编号
  End;
  FrmSelClient.Free;
end;


Function MySelClient(aIsChina: Boolean; ReFld: String = ''; Cond: String = '';aAllowYX:Boolean=False): String; overload; //返回客户
var
  aKhType:Integer;
Begin
  if aIsChina then  aKhType := 2    //工厂
  else aKhType := 1;             //客户
  Result := MySelClient(ReFld,aKhType,Cond,aAllowYX);
End;

Function MySelClient(aWrtSet:TDataSet): String; overload; //返回客户简称
var
  Khbh:string;
  Qry:TADOQuery;
begin
  Khbh :=  MySelClient('客户编号',0);
  if Khbh='' then Exit;

  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * From 客户表 Where 客户编号='+AddYH(Khbh);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,aWrtSet);
    end;
    Qry.Close;
  finally
    Qry.Free;
  end; 
end;

procedure WriteClientInfo(WrtSet:TDataSet;KhJcOrBh:string);  //根据客户简称写入客户信息
var
  Qry:TADOQuery;
begin
  if Trim(KhJcOrBh)='' then Exit;
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select 客户编号,客户简称,客户名称,英文名称,客户电话,客户传真,客户地址,样品地址,英文地址,国别,省份,城市,客户联系人,客户邮编,电子邮件,移动电话,客户网址 From 客户表';
  Qry.SQL.Add('Where 客户编号='+addYH(KhJcOrBh));
  Qry.SQL.Add('Or 客户简称='+addYH(KhJcOrBh));
  Qry.SQL.Add('Or 客户名称='+addYH(KhJcOrBh));
  Qry.SQL.Add('Or 英文名称='+addYH(KhJcOrBh));
  try
    try
      Qry.Open;
      if Qry.RecordCount>0 then begin
        CopyRecord(Qry,WrtSet);
      end;
      Qry.Close;
    except
    end;
  finally
    Qry.Free;
  end;
end;

procedure WriteClientInfo(WrtSet:TDataSet;KhJcOrBh:string;BhJcMcFld:string{'客户编号;客户简称;客户名称'});  //根据客户简称写入客户信息
var
  Qry:TADOQuery;
  FldList:TStrings;
begin
  if Trim(KhJcOrBh)='' then Exit;
  FldList := TStringList.Create;
  Qry:=TADOQuery.Create(Application);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select 客户编号,客户简称,客户名称,英文名称,客户电话,客户传真,客户地址,样品地址,英文地址,国别,省份,城市,客户联系人,客户邮编,电子邮件,移动电话,客户网址 From 客户表';
  Qry.SQL.Add('Where 客户编号='+addYH(KhJcOrBh));
  Qry.SQL.Add('Or 客户简称='+addYH(KhJcOrBh));
  Qry.SQL.Add('Or 客户名称='+addYH(KhJcOrBh));
  Qry.SQL.Add('Or 英文名称='+addYH(KhJcOrBh));
  try
    SetStrToList(BhJcMcFld+';;;;',FldList,';');
    try
      Qry.Open;
      if Qry.RecordCount>0 then begin
        if FldList[0]<>'' then SampleData(WrtSet,FldList[0],Qry,'客户编号');
        if FldList[1]<>'' then SampleData(WrtSet,FldList[1],Qry,'客户简称');
        if FldList[2]<>'' then SampleData(WrtSet,FldList[2],Qry,'客户名称');
      end;
      Qry.Close;
    except
    end;
  finally
    FldList.Free;
    Qry.Free;
  end;
end;

Procedure TFrmSelClient.InitTree; //初始化树
Var
  Data: PData;
  Qry: TAdoQuery;
  OldGrp, aGrp: String; //分组标志
  aBh, aMc, aJM, aDz, aGb, aSF,aZT, aLx: String; //编号 //名称 //简码 //地址 //国别 //省份 //签审状态
  Nd: PVirtualNode;
  SignEn,SignCN:Boolean;   //国外国内客户是否需要签审
Begin
  if StopChange then Exit;
  aCond := Trim(aCond);
  Vst.NodeDataSize := SizeOf(TData);
  Vst.BeginUpdate;
  Qry := TAdoQuery.Create(Self);
  Try
    SeeBox.Properties.LookupItems.Clear;
    MsgPnl.ShowPnlCenter;
    cBar.Position := 0;
    Application.ProcessMessages;
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Clear;
    case cxPage1.ActivePageIndex of
      0: begin
           Vst.Header.Columns[0].Text:='客户简称';
           Vst.Header.Columns[1].Text:='客户名称';
           Vst.Header.Columns[2].Text:='客户类型';
           Qry.SQL.Text := 'Select 客户编号,客户简称,客户名称,客户类型,0 as 类型,签审状态 From 客户表 ';
           Qry.SQL.Add('Where (1=1)');
           if AllowYX=False then Qry.SQL.Add('and (开发状态<>''意向'')');
           Qry.SQL.Add('and (国别<>''中国'')');
         end;
      1: begin
           Vst.Header.Columns[0].Text:='供应商简称';
           Vst.Header.Columns[1].Text:='供应商名称';
           Vst.Header.Columns[2].Text:='供应商类型';
           Qry.SQL.Text := 'Select 客户编号,客户简称,客户名称,客户类型,1 as 类型,签审状态 From 客户表 ';
           Qry.SQL.Add('Where (1=1)');
           if AllowYX=False then Qry.SQL.Add('and (ISNULL(开发状态,SPACE(0))<>''意向'')');
           Qry.SQL.Add('and (国别=''中国'')');
         end;
      2: begin
           Vst.Header.Columns[0].Text:='货代简称';
           Vst.Header.Columns[1].Text:='货代名称';
           Vst.Header.Columns[2].Text:='类型';
           Qry.SQL.Text := 'Select 编码 as 客户编号,简称 as 客户简称,货代名称 as 客户名称,''货代'' as 客户类型,2 as 类型,''已通过'' as 签审状态 From F_贷代公司';
         end;
    end;
    case cxPage1.ActivePageIndex of
      0: begin
             if (IsManager=False) and (IsCwMan=False) and (aCond='') then begin
                Case ViewClientType Of
                  0: begin   //全部数据
                       if (KhType<>2) and (Pos('H', PJob) <> 0){采购人员} then begin
                         Qry.SQL.Add(' And ((CHARINDEX(' + AddYH(PBmmc) + ',使用部门)>0)');
                         Qry.SQL.Add(' OR (注册人=' + AddYH(PuserName) + ')');
                         Qry.SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
                       end;
                     end;
                  1: Begin //部门经理
                      Qry.SQL.Add(' And ((CHARINDEX(' + AddYH(PBmmc) + ',使用部门)>0)');
                      Qry.SQL.Add(' OR (注册人=' + AddYH(PuserName) + ')');
                      Qry.SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
                    End;
                  2: Begin //业务员
                      Qry.SQL.Add(' And ((注册人=' + AddYH(PuserName) + ')');
                      Qry.SQL.Add(' OR (CHARINDEX(' + AddYH(PuserName) + ',使用人员)>0))');
                    End;
                End;
             end else if (aCond<>'') then begin
               if SameText('All',aCond)=False then begin    //注:传递"All"参数,将不限制权限
                 Qry.SQL.Add(' And ' + aCond);
               end;
             end;
             If (IsManager=False) and (AddKhJcLimitCond('')<>'') then begin
                Qry.SQL.Add(' And '+AddKhJcLimitCond(''));  //加入限制客户的条件
             end;
             Qry.SQL.Add(' And (ISNULL(删除,0)=0)');
          end;
      1:begin
           if cxTab1.TabIndex>0 then begin
             aZT:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
             Qry.SQL.Add(' AND 客户类型='+addYH(aZT) );
           end;
        end;
    end;
    Qry.SQL.Add('Order By 客户简称,客户名称');

    try
      Qry.Open;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
    if Qry.Active then begin
      Vst.Clear;
      Qry.First;
      OldGrp := '';
      cBar.Properties.Max := Qry.RecordCount + 5;
      Application.ProcessMessages;
      While Not Qry.Eof Do Begin
        cBar.Position := cBar.Position + 1;
        Application.ProcessMessages;
        aBh := Trim(Qry.FieldByName('客户编号').AsString); //编号
        aJM := Trim(Qry.FieldByName('客户简称').AsString); //简码
        aMc := Trim(Qry.FieldByName('客户名称').AsString); //名称
        aZT := Trim(Qry.FieldByName('签审状态').AsString); //签审状态
        aLx := GetSS(Qry,'类型');
        if (Pos('往来客户',aLX)>0) then aZT:='已通过';
        Nd := Vst.AddChild(Nil);
        Data := Vst.GetNodeData(Nd);
        Data.Bh := aBh;
        Data.JM := aJM;
        Data.Mc := aMc;
        Data.PY := SearchPY(aMC);  //拼音简码
        Data.QSZT := aZT;
        Data.Lx := aLx;
//        SeeBox.Properties.LookupItems.Add(aMc);
        Qry.Next;
      End;
      Qry.Close;
    end;
  Finally
    Vst.EndUpdate;
    MsgPnl.Visible := False;
    Qry.Free;
  End;
End;

Procedure TFrmSelClient.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  Case Column Of
    0: CellText := Data.JM;
    1: CellText := Data.Mc;
    2: CellText := Data.QSZT;
    Else
      CellText := '';
  End;
End;

Procedure TFrmSelClient.VstGetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Var
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  if Column<>0 then Exit;
  if Kind=ikSelected then
    ImageIndex := 1
  Else
    ImageIndex := 0;
End;

Procedure TFrmSelClient.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  FreshComboBox(DList,'客户表','客户类型','国别=''中国'' ');
  DList.Insert(0,'所有供应商');
  cxTab1.Tabs.Clear;
  cxTab1.Tabs.Text := DList.Text;
  InitTree; //初始化树
End;

Procedure TFrmSelClient.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
Begin
  aReFld := Trim(aReFld);
  If StopChange Then Exit;
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  If aReFld = '客户简称' Then
    ReBh := Trim(Data.JM)
  Else
    If aReFld = '客户名称' Then
    ReBh := Trim(Data.Mc)
  Else
    ReBh := Trim(Data.Bh);
End;

Procedure TFrmSelClient.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
Var
  Data1, Data2: PData;
Begin
  Data1 := Sender.GetNodeData(Node1);
  Data2 := Sender.GetNodeData(Node2);
  Case Column Of
    0: Result := CompareText(Data1.JM, Data2.JM);
    1: Result := CompareText(Data1.Mc, Data2.Mc);
    2: Result := CompareText(Data1.QSZT, Data2.QSZT);
  End;
End;

Procedure TFrmSelClient.VstHeaderClick(Sender: TVTHeader;
  Column: TColumnIndex; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
Begin
  If Button = mbLeft Then Begin
    With Sender, Treeview Do Begin
      If SortColumn > NoColumn Then
        Columns[SortColumn].Options := Columns[SortColumn].Options + [coParentColor];
      If (SortColumn = NoColumn) Or (SortColumn <> Column) Then Begin
        SortColumn := Column;
        SortDirection := sdAscending;
      End
      Else
        If SortDirection = sdAscending Then
        SortDirection := sdDescending
      Else
        SortDirection := sdAscending;
      SortTree(SortColumn, SortDirection, False);
    End;
  End;
End;

Procedure TFrmSelClient.GoBtnClick(Sender: TObject);
Var
  Txt: String;
  lv: Integer;
  Data: PData;
  Nd, Pd: PVirtualNode;
  sv: Boolean;
Begin
  Txt := UpperCase(Trim(SeeBox.Text));
  Vst.BeginUpdate;
  Nd := Vst.GetFirst;
  While Assigned(Nd) Do Begin
    lv := Vst.GetNodeLevel(Nd);
    Data := Vst.GetNodeData(Nd);
    sv := (Txt='') or 
          (Pos(Txt, UpperCase(Data.Mc)) > 0) Or
          (Pos(Txt, UpperCase(Data.Jm)) > 0) Or
          (Pos(UpperCase(Txt), Data.PY) > 0) or
          (Pos(UpperCase(Txt), SearchPY(Data.JM)) > 0) ;
    If Sv Then Begin
      Nd.States := Nd.States + [vsVisible];
    end else Begin
      Nd.States := Nd.States - [vsVisible];
    end;
    Nd := Vst.GetNext(Nd);
  End;
  Vst.EndUpdate;
End;

Procedure TFrmSelClient.AbtSeeBtnClick(Sender: TObject);
Var
  Nd: PVirtualNode;
Begin
  Nd := Vst.GetFirst;
  Vst.BeginUpdate;
  While Assigned(Nd) Do Begin
    If Not (vsVisible In Nd.States) Then
      Nd.States := Nd.States + [vsVisible];
    Nd := Vst.GetNext(Nd);
  End;
  Vst.EndUpdate;
End;

Procedure TFrmSelClient.VstKeyPress(Sender: TObject; Var Key: Char);
Begin
  If Key = #13 Then
    OkBtn.Click;
End;

Procedure TFrmSelClient.VstDblClick(Sender: TObject);
Var
  Lv: Integer;
  Data: PData;
Begin
  If Not Assigned(Vst.FocusedNode) Then Exit;
  StopChange := True;
  If OkBtn.CanFocus Then OkBtn.SetFocus;
  Data := Vst.GetNodeData(Vst.FocusedNode);
  If aReFld = '客户简称' Then
    ReBh := Trim(Data.JM)
  Else
    If aReFld = '客户名称' Then
    ReBh := Trim(Data.Mc)
  Else
    ReBh := Trim(Data.Bh);
  StopChange := False;
  ModalResult := MrOk;
  StopChange := False;
End;

Procedure TFrmSelClient.OkBtnClick(Sender: TObject);
Var
  lv: Integer;
  Data:PData;
Begin
  If Not Assigned(Vst.FocusedNode) Then Begin
    ShowMessage('请先选择一个客户');
    Exit;
  End;
  Data := Vst.GetNodeData(Vst.FocusedNode);
  if Data.QSZT<>'已通过' then Begin
    MessageError(Format('"%s"还没有通过审批，目前暂不能使用，请联系领导审批！',[Data.Mc]));
//    Exit;
  End;
  ModalResult := MrOk;
End;

procedure TFrmSelClient.SeeBoxKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then GoBtn.Click;
end;

procedure TFrmSelClient.SetKhType(const Value: Integer);
begin
  StopChange := True;
  ALLBtn.Down := False;
  case Value of
    0: begin    //全部
         cxPage1.Visible := True;
         cxPage1.HideTabs := False;
         cxPage1.Pages[0].TabVisible := True;  //国外客户
         cxPage1.Pages[1].TabVisible := True;  //国内工厂
         cxPage1.Pages[2].TabVisible := True;   //货代公司
         cxPage1.ActivePageIndex := 0;
         ALLBtn.Down := True;
       end;
    1: begin       //国外客户
         cxPage1.Visible := True;
         cxPage1.HideTabs := False;
         cxPage1.Pages[0].TabVisible := True;  //国外客户
         cxPage1.Pages[1].TabVisible := False;  //国内工厂
         cxPage1.Pages[2].TabVisible := False;   //货代公司
         cxPage1.ActivePageIndex := 0;
       end;
     2: begin    //国内工厂
         cxPage1.Visible := True;
         cxPage1.HideTabs := False;
         cxPage1.Pages[0].TabVisible := False;  //国外客户
         cxPage1.Pages[1].TabVisible := True;  //国内工厂
         cxPage1.Pages[2].TabVisible := False;   //货代公司
         cxPage1.ActivePageIndex := 1;
       end;
     3: begin       //货代公司
         cxPage1.Visible := True;
         cxPage1.HideTabs := False;
         cxPage1.Pages[0].TabVisible := False;  //国外客户
         cxPage1.Pages[1].TabVisible := False;  //国内工厂
         cxPage1.Pages[2].TabVisible := True;   //货代公司
         cxPage1.ActivePageIndex := 2;
       end;
  end;
  StopChange := False;
  if FKhType=Value then Exit;
  FKhType := Value;
end;

procedure TFrmSelClient.ALLBtnClick(Sender: TObject);
var
  oldIdx:Integer;
begin
  inherited;
  StopChange := True;
  oldIdx := cxPage1.ActivePageIndex;
  if ALLBtn.Down then begin
    cxPage1.Visible := True;
    cxPage1.HideTabs := False;
    cxPage1.Pages[0].TabVisible := True;
    cxPage1.Pages[1].TabVisible := True;
    cxPage1.Pages[2].TabVisible := True;
  end else begin
    cxPage1.Visible := False;
    cxPage1.HideTabs := True;
    cxPage1.Pages[0].TabVisible := False;
    cxPage1.Pages[1].TabVisible := False;
    cxPage1.Pages[2].TabVisible := False;
  end;
  cxPage1.ActivePageIndex := oldIdx;
  StopChange := False;
end;

procedure TFrmSelClient.cxPage1Change(Sender: TObject);
begin
  inherited;
  PnlLx.Visible := cxPage1.ActivePageIndex=1;
  InitTree;
end;

procedure TFrmSelClient.cxTab1Change(Sender: TObject);
begin
  InitTree;
end;

procedure TFrmSelClient.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sTxt:string;
begin
  inherited;
  if SeeBox.IsFocused then Exit;
  case Key of
    VK_F3: begin
             ALLBtn.Down := not ALLBtn.Down;
             ALLBtn.Click;
           end;
    VK_F5: InitTree;  //刷新
    VK_BACK: begin
               sTxt:=Trim(SeeBox.Text);
               case Length(sTxt) of
                 0: if Vst.RootNodeCount=0 then InitTree;
                 1: begin
                      SeeBox.Text := '';
                      InitTree;
                    end;
                 else begin
                   sTxt := Copy(sTxt,1,Length(sTxt)-1);
                   SeeBox.Text := sTxt;
                   GoBtn.Click;
                 end;
               end;
             end;
    else begin
      if Key>=127 then Exit;  //如果是汉字,不处理
      sTxt:=SeeBox.Text;
      sTxt:=sTxt + Char(Key);
      SeeBox.Text := sTxt;
      GoBtn.Click;
    end;
  end;
end;

procedure TFrmSelClient.FormShow(Sender: TObject);
Var
  sFont, sSize: String;
  fFont: TFont;
Begin
  sFont := GetINIDef(Self.Name, '字体名称', '', 'Times New Roman');
  sSize := GetINIDef(Self.Name, '字体大小', '', '8');
  If StrToIntDef(sSize, 0) = 0 Then sSize := '8';
  fFont := TFont.Create;
  Vst.BeginUpdate;
  Try
    fFont.Name := sFont;
    fFont.Size := StrToIntDef(sSize, 8);
    Vst.Font.Assign(fFont);
  Finally
    Vst.EndUpdate;
    fFont.Free;
  End;
end;

End.

