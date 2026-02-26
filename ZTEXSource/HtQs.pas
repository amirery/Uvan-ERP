Unit HtQs;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Pgt_Controls, PgtPanel, VirtualTrees, ExtCtrls,
  AutoPnl, ImgList, DB, ADODB, cxControls, cxSplitter, Menus, RM_dset,
  RM_dbset, RM_view, Buttons, RM_class, Grids, DBGrids, DBGridEh,
  cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit, siComp, siLngLnk;

Type
  TFrmHtQs = Class(TForm)
    AutoPanel1: TAutoPanel;
    Vst: TVirtualStringTree;
    PgtPanel1: TPgtPanel;
    Memo1: TMemo;
    Timer1: TTimer;
    ImageList1: TImageList;
    cxSplitter1: TcxSplitter;
    AutoPanel2: TAutoPanel;
    PopupMenu1: TPopupMenu;
    BmMnu: TMenuItem;
    ZdMnu: TMenuItem;
    N3: TMenuItem;
    WsMnu: TMenuItem;
    YsMnu: TMenuItem;
    AllMnu: TMenuItem;
    RMPreview1: TRMPreview;
    AutoPanel3: TAutoPanel;
    Bevel1: TBevel;
    OkBtn: TSpeedButton;
    NoBtn: TSpeedButton;
    XxBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    RMReport1: TRMReport;
    Timer2: TTimer;
    PopupMenu2: TPopupMenu;
    MenuItem1: TMenuItem;
    N5: TMenuItem;
    N4: TMenuItem;
    O1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    cxSplitter2: TcxSplitter;
    AutoPanel4: TAutoPanel;
    Lbl1: TLabel;
    Image1: TImage;
    Lbl2: TLabel;
    Image2: TImage;
    Lbl3: TLabel;
    Image3: TImage;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Image4: TImage;
    ImgNo: TImage;
    ImgOk: TImage;
    Lbl4: TLabel;
    MlPnl: TAutoPanel;
    Label1: TLabel;
    cxBox1: TcxCurrencyEdit;
    Label2: TLabel;
    cxBox2: TcxCurrencyEdit;
    Label3: TLabel;
    cxBox3: TcxCurrencyEdit;
    Label4: TLabel;
    cxBox4: TcxCurrencyEdit;
    siLangLinked1: TsiLangLinked;
    Procedure VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure VstCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure Timer1Timer(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCreate(Sender: TObject);
    Procedure VstGetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
    Procedure BmMnuClick(Sender: TObject);
    Procedure ZdMnuClick(Sender: TObject);
    Procedure WsMnuClick(Sender: TObject);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure Timer2Timer(Sender: TObject);
    Procedure MenuItem1Click(Sender: TObject);
    Procedure N5Click(Sender: TObject);
    Procedure N4Click(Sender: TObject);
    Procedure VstGetCursor(Sender: TBaseVirtualTree; Var Cursor: TCursor);
    Procedure XxBtnClick(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
    Procedure NoBtnClick(Sender: TObject);
    Procedure Memo1DblClick(Sender: TObject);
  Private
    { Private declarations }
    FRqFld: String; {日期字段}
    FNowOpenNo: String; //当前打开的合同号
    FHasCreateTbl: Boolean; //是否已经创建了表
    FKeyFld: String; //显示号码的关键字; 如合同号;合同编号
    FSpFld: String; //当前显示审批状态的字段
    FSpFldKey: String; //审批的关键字 如:主管,经理,总经理
    FTyp: Integer; //显示类型 0:未审批;1:已经审批;2:全部

    FMainTbl: String; //主表表名
    FDetailTbl: String; //从表表名
    FMSetName: String; //主表数据集名称
    FMxSetName: String; //从表数据集名称
    FRptFile: String; //显示的报表文件名

    QryM, QryMx: TAdoQuery; //主从表数据集
    Procedure CreateTbl; //建立审批合同有关的表
    Procedure ClearTbl; //删除数据集
    Procedure OpenData(OpenNo: String = ''); //打开审批合同有关的数据
    Procedure OpenReport; //打开审批的合同
    Procedure ShowQsTxt; //显示签审信息
    Procedure ShowMlText; //显示销售毛利
    Function CheckNxhtIsOK: Boolean; //检查采购合同是否审批OK
  Public
    { Public declarations }
    FTreeTyp: Integer; //默认的树显示格式 如: 0:按部门人员;1:已审未审
    FSpTyp: Integer; //审批类型 如0:外销合同;1:内销合同
    FSpJb: Integer; //审批级别  1:主管;2:经理;3:总经理

    Procedure InitSpConfig; //初始化审批的关键变量
    Procedure InitTree(TreeTyp: Integer = 0); //刷新目录
    Procedure InitTreeBy0; //0:按部门人员
    Procedure InitTreeBy1; //1:已审未审

  End;

Type
  PData = ^TData;
  TData = Packed Record
    No, //合同编号 注:只记录合同编号  不显示
    Mc, //显示的名称     第一列
    Rq, //日期           第二列
    Jc //客户简称      第三列
    : String;
    Zd: Boolean;
  End;

Var
  FrmHtQs: TFrmHtQs;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values, PreviewForm, WxHt, Wait, QsTxt,
  Show_Memo, Trade_GN, NxHt, WxcgYe;

{$R *.dfm}

Procedure TFrmHtQs.ShowQsTxt; //显示签审信息
Var
  s: String;
Begin
  If Not (Assigned(QryM) And QryM.Active) Then Exit;
  Memo1.Lines.Clear;
  S := Trim(QryM.FieldByName('主管意见').AsString);
  If s <> '' Then Begin
    s := '签审人:' + Trim(QryM.FieldByName('主管签名').AsString) +
      FormatDateTime('  yyyy"-"mm"-"dd', Qrym.FieldByName('主管日期').AsDateTime) + #13#10 + S;
  End;
  If Trim(QryM.FieldByName('经理意见').AsString) <> '' Then Begin
    If S <> '' Then S := #13#10 + S;
    s := Trim(QryM.FieldByName('经理意见').AsString) + s;
    s := '签审人:' + Trim(QryM.FieldByName('经理签名').AsString) +
      FormatDateTime('  yyyy"-"mm"-"dd', Qrym.FieldByName('经理日期').AsDateTime) + #13#10 + S;
  End;
  If Trim(QryM.FieldByName('总经理意见').AsString) <> '' Then Begin
    If S <> '' Then S := #13#10 + S;
    s := Trim(QryM.FieldByName('总经理意见').AsString) + s;
    s := '签审人:' + Trim(QryM.FieldByName('总经理签名').AsString) +
      FormatDateTime('  yyyy"-"mm"-"dd', Qrym.FieldByName('总经理日期').AsDateTime) + #13#10 + S;
  End;
  Memo1.Text := S;
End;

Procedure TFrmHtQs.ShowMlText; //显示销售毛利
Var
  Zmjje, zRmbJe, XsML, Bfb: Double;
Begin
  If Not (Assigned(QryM) And QryM.Active) Then Exit;
  If QryM.Active = False Then Exit;
  If fSpTyp <> 0 Then Begin
    MlPnl.Visible := False;
    Exit;
  End;
  Zmjje := 0;
  zRmbJe := 0;
  XsML := 0;
  Bfb := 0;
  If QryM.FindField('折美元金额') <> Nil Then Begin
    Zmjje := QryM.FieldByName('折美元金额').AsCurrency;
  End;
  If QryM.FindField('折人民币金额') <> Nil Then Begin
    zRmbJe := QryM.FieldByName('折人民币金额').AsCurrency;
  End;
  If QryM.FindField('销售毛利') <> Nil Then Begin
    XsML := QryM.FieldByName('销售毛利').AsCurrency;
  End;
  If zRmbJe <> 0 Then
    Bfb := StrToFloatDef(FormatFloat('0.00', (XsML / zRmbJe) * 100), 0);
  cxBox1.Value := Zmjje;
  cxBox2.Value := zRmbJe;
  cxBox3.Value := XsML;
  cxBox4.Value := Bfb;
  If XsML <= 0 Then
    cxBox3.Style.Color := clRed
  Else
    cxBox3.Style.Color := clBtnFace;
End;

Procedure TFrmHtQs.OpenReport; //打开审批的合同
Var
  RptFile, vGsMc: String;
Begin
  If Not (Assigned(QryM) And Assigned(QryMx) And QryM.Active And QryMx.Active) Then Exit;
  Case FSpTyp Of
    0: vGsMc := Trim(QryM.FieldByName('本公司名称').AsString);
    1: vGsMc := Trim(QryM.FieldByName('本公司名称').AsString);
    Else
      vGsMc := '';
  End;
  LocateGsMc(vGsMc);
  RptFile := FRptFile; //显示的报表文件名
  If Not ReportExist(RptFile) Then Begin
    FreeWait;
    ShowMessage('报表文件[' + FRptFile + ']不存在!');
    Exit;
  End;
  OkBtn.Enabled := Not QryM.FieldByName(FSpFld).AsBoolean;
  NoBtn.Enabled := Not OkBtn.Enabled;

  RmReport1.LoadFromFile(RptFile); //显示的报表文件名)
  TranLateName(Self, RmReport1); //将数据集的名称转换为中文名称
  FreeWait;
  RmReport1.ShowReport;
End;

Procedure TFrmHtQs.OpenData(OpenNo: String = ''); //打开审批合同有关的数据
Begin
  If Not FHasCreateTbl Then Begin //是否已经创建了表
    CreateTbl; //建立审批合同有关的表
  End;
  If Not (Assigned(QryM) And Assigned(QryMx)) Then Begin
    FreeWait;
    Exit;
  End;
  FNowOpenNo := OpenNo; //当前打开的合同号
  With QryM Do Begin
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From ' + FMainTbl;
    SQL.Add('Where ' + FKeyFld + '=''' + OpenNO + '''');
    Open;
  End;
  ShowQsTxt; //显示签审信息
  ShowMlText; //显示销售毛利
  With QryMx Do Begin
    If Active Then Close;
    SQL.Clear;
    SQL.Text := 'Select * From ' + FDetailTbl;
    SQL.Add('Where ' + FKeyFld + '=''' + OpenNO + '''');
    Open;
  End;
End;

Procedure TFrmHtQs.CreateTbl; //建立审批合同有关的表
Begin
  QryM := TAdoQuery.Create(Self);
  With QryM Do Begin
    Name := FMSetName;
    Connection := SvData.ADOC;
    LockType := ltBatchOptimistic;
  End;
  QryMx := TAdoQuery.Create(Self);
  With QryMx Do Begin
    Name := FMXSetName;
    Connection := SvData.ADOC;
    LockType := ltBatchOptimistic;
  End;
  With TDataSource.Create(Self) Do Begin
    Name := FMSetName + 'S';
    DataSet := QryM;
  End;

  With TDataSource.Create(Self) Do Begin
    Name := FMxSetName + 'S';
    DataSet := QryMx;
  End;
  With TRmDbDataSet.Create(Self) Do Begin
    Name := 'RM' + FMSetName;
    DataSet := QryM;
  End;
  With TRmDbDataSet.Create(Self) Do Begin
    Name := 'RM' + FMxSetName;
    DataSet := QryMx;
  End;
  FHasCreateTbl := True;
End;

Procedure TFrmHtQs.ClearTbl; //删除数据集
Var
  i: Integer;
  MustLoop: Boolean;
Begin
  While True Do Begin
    MustLoop := False;
    For i := 0 To ComponentCount - 1 Do Begin
      If Components[i] Is TDataSet Then Begin
        Components[i].Free;
        MustLoop := True;
        Break;
      End;
      If Components[i] Is TDataSource Then Begin
        Components[i].Free;
        MustLoop := True;
        Break;
      End;
      If Components[i] Is TRmDbDataSet Then Begin
        Components[i].Free;
        MustLoop := True;
        Break;
      End;
    End;
    If Not MustLoop Then Break;
  End;
End;

Procedure TFrmHtQs.InitSpConfig; //初始化审批的关键变量
Begin
 
End;

Procedure TFrmHtQs.InitTreeBy0; //0:按部门人员
Var
  Qry: TAdoQuery;
  AddWhere: Boolean;
  OldBmmc, OldYhMc: String; //部门名称,用户名称
  aBmMc, AyhMc, aMc, aRq, aJc: String;
  aZd: Boolean; //审批状态

  Pd1, Pd2, Nd: PVirtualNode;
  Data: PData;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Clear;
    Qry.SQL.Text := 'Select 部门名称,业务员名称,' + FKeyFld + ',' + FRqFld {日期字段} + ',客户简称,' + FSpFld + ' From ' + FMainTbl;
    AddWhere := True;
    Case FTyp Of
      0: Qry.SQL.Add('Where isnull(' + FSpFld + ',0)=0');
      1: Qry.SQL.Add('Where isnull(' + FSpFld + ',0)=1');
      Else
        AddWhere := False;
    End;
    If StopDate <> '' Then Begin
      If AddWhere Then
        Qry.SQL.Add('And ' + FRqFld {日期字段} + '>=''' + StopDate + '''')
      Else
        Qry.SQL.Add('Where ' + FRqFld {日期字段} + '>=''' + StopDate + '''');
    End;
    Qry.SQL.Add('Order By 部门名称,业务员名称,' + FSpFld + ',' + FKeyFld + ',' + FRqFld {日期字段} + ',客户简称');
    Qry.Open;
    OldBmmc := '';
    OldYhMc := '';
    Qry.First;
    Pd1 := Nil;
    Pd2 := Nil;
    While Not Qry.Eof Do Begin
      ABmmc := Trim(Qry.FieldByName('部门名称').AsString);
      If aBmmc <> OldBmMc Then Begin
        if Assigned(Pd1) then Vst.FullExpand(Pd1);
        Pd1 := Vst.AddChild(Nil);
        Data := Vst.GetNodeData(Pd1);
        Data.Mc := aBmmc;
        OldBmMc := ABmmc;
      End;
      While (Not Qry.Eof) And (Trim(Qry.FieldByName('部门名称').AsString) = aBmmc) Do Begin
        aYhMc := Trim(Qry.FieldByName('业务员名称').AsString);
        If aYhMc <> OldYhMc Then Begin
          Pd2 := Vst.AddChild(Pd1);
          Data := Vst.GetNodeData(Pd2);
          Data.Mc := aYhMc;
          OldYhMc := AYhMc;
        End;
        aMc := Trim(Qry.FieldByName(FKeyFld).AsString);
        aRq := FormatDateTime('yyyy"-"mm"-"dd', Qry.FieldByName(FRqFld {日期字段}).AsDateTime);
        aJc := UpperCase(Trim(Qry.FieldByName('客户简称').AsString));
        aZd := Qry.FieldByName(FSpFld).AsBoolean;
        Nd := Vst.AddChild(Pd2);
        Data := Vst.GetNodeData(Nd);
        Data.No := aMc;
        Data.Mc := aMc;
        Data.Rq := aRq;
        Data.Jc := aJc;
        Data.Zd := aZd;
        Qry.Next;
      End;
    End;
    if Assigned(Pd1) then Vst.FullExpand(Pd1);
    Qry.Close;
  Finally
    Vst.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmHtQs.InitTreeBy1; //1:已审未审
Var
  Qry: TAdoQuery;
  AddWhere: Boolean;
  OldZd, SZd: String; //部门名称,用户名称
  aMc, aRq, aJc: String;
  aZd: Boolean; //审批状态

  Pd1, Nd: PVirtualNode;
  Data: PData;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Clear;
    Qry.SQL.Text := 'Select 部门名称,业务员名称,' + FKeyFld + ',' + FRqFld {日期字段} + ',客户简称,' + FSpFld + ' From ' + FMainTbl;
    AddWhere := True;
    Case FTyp Of
      0: Qry.SQL.Add('Where isnull(' + FSpFld + ',0)=0');
      1: Qry.SQL.Add('Where isnull(' + FSpFld + ',0)=1');
      Else
        AddWhere := False;
    End;
    If StopDate <> '' Then Begin
      If AddWhere Then
        Qry.SQL.Add('And ' + FRqFld {日期字段} + '>=''' + StopDate + '''')
      Else
        Qry.SQL.Add('Where ' + FRqFld {日期字段} + '>=''' + StopDate + '''');
    End;
    Qry.SQL.Add('Order By ' + FSpFld + ',' + FKeyFld + ',部门名称,业务员名称,' + FRqFld {日期字段} + ',客户简称');
    Qry.Open;
    OldZd := '';
    Qry.First;
    Pd1 := Nil;
    While Not Qry.Eof Do Begin
      aZd := Qry.FieldByName(FSpFld).AsBoolean;
      aMc := Trim(Qry.FieldByName(FKeyFld).AsString);
      aRq := FormatDateTime('yyyy"-"mm"-"dd', Qry.FieldByName(FRqFld {日期字段}).AsDateTime);
      aJc := UpperCase(Trim(Qry.FieldByName('客户简称').AsString));
      If aZd Then
        sZd := '已通过合同'
      Else
        sZd := '未审批合同';
      If sZd <> OldZd Then Begin
        if Assigned(Pd1) then Vst.FullExpand(Pd1);
        Pd1 := Vst.AddChild(Nil);
        Data := Vst.GetNodeData(Pd1);
        Data.Mc := sZd;
        OldZd := sZd;
      End;
      Nd := Vst.AddChild(Pd1);
      Data := Vst.GetNodeData(Nd);
      Data.No := aMc;
      Data.Mc := aMc;
      Data.Rq := aRq;
      Data.Jc := aJc;
      Data.Zd := aZd;
      Qry.Next;
    End;
    if Assigned(Pd1) then Vst.FullExpand(Pd1);
    Qry.Close;
  Finally
    Vst.EndUpdate;
    Qry.Free;
  End;
End;

Procedure TFrmHtQs.InitTree(TreeTyp: Integer = 0); //刷新目录
Var
  Nd: PVirtualNode;
  Data: PData;
Begin
  InitSpConfig; //初始化审批的关键变量
  Vst.NodeDataSize := SizeOf(TData);
  FTreeTyp := TreeTyp;
  Case TreeTyp Of
    0: InitTreeBy0;
    1: InitTreeBy1;
  End;
  If Vst.RootNodeCount = 0 Then Begin
    Vst.BeginUpdate;
    Nd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Nd);
    Case FTyp Of
      0: Data.Mc := '没有未审批合同';
      1: Data.Mc := '没有已通过合同';
      2: Data.Mc := '没有合同';
      Else
        Data.Mc := '没有数据';
    End;
    Vst.EndUpdate;
  End;
  Nd := Vst.GetFirst;
  If Assigned(Nd) Then
    Vst.FullExpand(Nd);
  Timer2.Enabled := True;
End;

Procedure TFrmHtQs.VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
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

Procedure TFrmHtQs.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
Var
  Data1, Data2: PData;

  Function CompareBool(Bool1, Bool2: Boolean): Integer;
  Begin
    If Bool1 And Bool2 Then
      Result := 0
    Else
      If Bool1 And (Not Bool2) Then
      Result := 1
    Else
      If (Not Bool1) And (Not Bool2) Then
      Result := 0
    Else
      If (Not Bool1) And Bool2 Then
      Result := -1
    Else
      Result := 1;
  End;
Begin
  Data1 := Sender.GetNodeData(Node1);
  Data2 := Sender.GetNodeData(Node2);
  Case Column Of
    0: Result := CompareText(Data1.Mc, Data2.Mc);
    1: Result := CompareText(Data1.Rq, Data2.Rq);
    2: Result := CompareBool(Data1.Zd, Data2.Zd);
    3: Result := CompareText(Data1.Jc, Data2.Jc);
  End;
End;

Procedure TFrmHtQs.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := CaFree;
End;

Procedure TFrmHtQs.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  InitTree(0); //刷新目录
End;

Procedure TFrmHtQs.FormCreate(Sender: TObject);
Begin
  FSpJb := 2;
End;

Procedure TFrmHtQs.VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
  Column: TColumnIndex; TextType: TVSTTextType; Var CellText: WideString);
Var
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  CellText := '';
  Case Column Of
    0: CellText := Data.Mc;
    1: CellText := Data.Rq;
    2: ;
    3: CellText := Data.Jc;
  End;
End;

Procedure TFrmHtQs.VstGetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Var
  Data: PData;
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  If FTreeTyp = 0 Then Begin
    Case Column Of
      0: Begin
          Case Lv Of
            0: ImageIndex := 0;
            1: ImageIndex := 1;
            2:
              If Data.Zd Then
                ImageIndex := 2
              Else
                ImageIndex := 3;
          End;
        End;
      2: Begin
          If Lv = 2 Then Begin
            If Data.Zd Then
              ImageIndex := 2
            Else
              ImageIndex := 3;
          End;
        End;
    End;
  End;
  If FTreeTyp = 1 Then Begin
    Case Column Of
      0: Begin
          Case Lv Of
            0: Begin
                If Data.Mc = '已通过合同' Then
                  ImageIndex := 4
                Else
                  ImageIndex := 5;
              End;
            1: Begin
                If Data.Zd Then
                  ImageIndex := 2
                Else
                  ImageIndex := 3;
              End;
          End;
        End;
      2: Begin
          If Lv = 2 Then Begin
            If Data.Zd Then
              ImageIndex := 2
            Else
              ImageIndex := 3;
          End;
        End;
    End;
  End;
End;

Procedure TFrmHtQs.FormDestroy(Sender: TObject);
Begin
  SetIni('配置', FMainTbl + '签审列表宽度', Inttostr(AutoPanel1.Width), '');
  SetIni('配置', FMainTbl + '签审号码列表宽度', Inttostr(Vst.Header.Columns[0].Width), '');
End;

Procedure TFrmHtQs.FormShow(Sender: TObject);
Var
  Wd, Lv: Integer;
  AloLv: String;
Begin
  Case FSpTyp {审批类型 如0:外销合同;1:内销合同} Of
    1: FRqFld {日期字段} := '签订时间';
    Else
      FRqFld {日期字段} := '日期';
  End;
  Memo1.Lines.Clear;
  InitSpConfig; //初始化审批的关键变量
  Wd := StrtoIntDef(GetIni('配置', FMainTbl + '签审列表宽度', ''), 0);
  If Wd <> 0 Then AutoPanel1.Width := Wd;
  Wd := StrtoIntDef(GetIni('配置', FMainTbl + '签审号码列表宽度', ''), 0);
  If Wd <> 0 Then Vst.Header.Columns[0].Width := Wd;
  Caption := '合同审批';
  Case FSpTyp Of //审批类型 如外销合同;内销合同
    0: Caption := Caption + '  [审批外销合同]' + '  当前审批级别:' + FSpFld;
    1: Caption := Caption + '  [审批购销合同]' + '  当前审批级别:' + FSpFld;
  End;
  aloLv := Get_Prop('合同需审批的级别', '2');
  Lv := StrtoIntDef(aloLv, 1);
  If Not (Lv In [1..3]) Then Lv := 1;
  Lbl1.Visible := Lv >= 1;
  Image1.Visible := Lv >= 1;
  Lbl2.Visible := Lv >= 2;
  Image2.Visible := Lv >= 2;
  Lbl3.Visible := Lv >= 3;
  Image3.Visible := Lv >= 3;
End;

Procedure TFrmHtQs.PopupMenu1Popup(Sender: TObject);
Begin
  BmMnu.Checked := FTreeTyp = 0;
  ZdMnu.Checked := FTreeTyp = 1;
  WsMnu.Checked := FTyp = 0;
  YsMnu.Checked := FTyp = 1;
  AllMnu.Checked := FTyp = 2;
End;

Procedure TFrmHtQs.BmMnuClick(Sender: TObject);
Begin
  InitTree(0); //按部门刷新目录
End;

Procedure TFrmHtQs.ZdMnuClick(Sender: TObject);
Begin
  InitTree(1); //按状态刷新目录
End;

Procedure TFrmHtQs.WsMnuClick(Sender: TObject);
Begin
  FTyp := (Sender As TMenuItem).Tag;
  InitTree(FTreeTyp);
End;

Procedure TFrmHtQs.VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
Var
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  If Trim(Data.No) = '' Then Begin
    RMPreview1.Visible := False;
    OkBtn.Enabled := False;
    NoBtn.Enabled := False;
    XxBtn.Enabled := False;
  End
  Else Begin
    RMPreview1.Visible := True;
    OkBtn.Enabled := True;
    NoBtn.Enabled := True;
    XxBtn.Enabled := True;
    ShowWait('正在打开数据,请等待...');
    OpenData(Data.No);
    OpenReport; //打开审批的合同
  End;

End;

Procedure TFrmHtQs.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHtQs.Timer2Timer(Sender: TObject);
Var
  Nd: PVirtualNode;
Begin
  Timer2.Enabled := False;
  Nd := Vst.GetFirst;
  If Assigned(Nd) Then Begin
    Vst.Selected[Nd] := True;
    Vst.FocusedNode := Nd;
    If Nd.ChildCount > 0 Then Begin
      Vst.Expanded[Nd] := True;
      Nd := Vst.GetFirstChild(Nd);
      If Assigned(Nd) Then Begin
        Vst.Selected[Nd] := True;
        Vst.FocusedNode := Nd;
        If Nd.ChildCount > 0 Then Begin
          Vst.Expanded[Nd] := True;
          Nd := Vst.GetFirstChild(Nd);
          If Assigned(Nd) Then Begin
            Vst.Selected[Nd] := True;
            Vst.FocusedNode := Nd;
          End;
        End;
      End;
    End;
  End;
End;

Procedure TFrmHtQs.MenuItem1Click(Sender: TObject);
Begin
  RmPreview1.Zoom := 100;
End;

Procedure TFrmHtQs.N5Click(Sender: TObject);
Begin
  RmPreview1.OnePage;
End;

Procedure TFrmHtQs.N4Click(Sender: TObject);
Begin
  RmPreview1.PageWidth;
End;

Procedure TFrmHtQs.VstGetCursor(Sender: TBaseVirtualTree;
  Var Cursor: TCursor);
Begin
  Cursor := crHandPoint;
End;

Procedure TFrmHtQs.XxBtnClick(Sender: TObject);
Begin
  Case FSpTyp Of //审批类型 如外销合同;内销合同
    0: OpenWxht(FNowOpenNo, Nil);
    1: OpenNxht(FNowOpenNo, Nil);
  End;
End;

Function TFrmHtQs.CheckNxhtIsOK: Boolean; //检查采购合同是否审批OK
Var
  Qry: TADOQuery;
  NoOkHth: String;
Begin
  result := true;
  If FSpTyp <> 0 Then Exit;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := svData.ADOC;
  NoOkHth := '';
  Try
    Qry.SQL.Text := 'Select 外销合同号,合同编号,审批OK From 购销合同';
    Qry.SQL.Add('Where 外销合同号=' + AddYH(FNowOpenNo));
    Try
      Qry.Open;
    Except
      CopyTo(Qry.SQL.Text);
    End;
    If Qry.RecordCount > 0 Then Begin
      Qry.First;
      While Not Qry.Eof Do Begin
        If Qry.FieldByName('审批OK').AsBoolean = False Then Begin
          If NoOkHth = '' Then Begin
            NoOkHth := '以下采购合同未通过审批:';
          End;
          If NoOkHth <> '' Then NoOkHth := NoOkHth + #13;
          NoOkHth := NoOkHth + Trim(Qry.FieldByName('合同编号').AsString);
        End;
        Qry.Next;
      End;
      Qry.Close;
    End
    Else Begin
      NoOkHth := ' 外销合同号=[' + FNowOpenNo + ']没有制作采购合同,不能审批!';
    End;
  Finally
    Qry.Free;
  End;
  If NoOkHth <> '' Then Begin
    Result := False;
    ShowMessage(NoOkHth + #13 + '请先审批对应的采购合同!');
  End
  Else Begin
    If WarnWxhtYe(FNowOpenNo) = True Then Begin //警告外销合同余额  //有余额返回True
      Result := (MessageDlg('外销合同[' + FNowOpenNo + ']的采购任务没有完成,您需要通过审批吗?', mtWarning,
        [mbYes, mbCancel], 0) = mrYes);
    End;
  End;
End;

Procedure TFrmHtQs.OkBtnClick(Sender: TObject);
//Var
//  Txt: String;
//  Data: PData;
Begin
//  If Not Assigned(Vst.FocusedNode) Then Exit;
//  If Not (Assigned(QryM) And QryM.Active) Then Exit;
//  If MlPnl.Visible And (cxBox3.Value < 1000) Then Begin
//    If MessageDlg('该外销合同的销售毛利小于1000,您想通过审批吗?', mtWarning, [mbYes, mbCancel], 0) <> MrYes Then
//      Exit;
//  End;
//  //  if CheckNxhtIsOK{/检查采购合同是否审批OK}=False then Exit;
//  Txt := Trim(QryM.FieldByName(FSpFldKey + '意见').AsString);
//  If GetQsTxt(Txt) Then Begin
//    QryM.Edit;
//    QryM.FieldByName(FSpFldKey + '签名').AsString := PUserName;
//    QryM.FieldByName(FSpFldKey + '日期').AsDateTime := Date;
//    QryM.FieldByName(FSpFldKey + '意见').AsString := Txt;
//    QryM.FieldByName(FSpFldKey + '审核').AsBoolean := True;
//    If FSpJb {审批级别  1:主管;2:经理;3:总经理} = 3 {总经理} Then Begin
//      QryM.FieldByName('审批OK').AsBoolean := True;
//    End;
//    QryM.Post;
//    Vst.BeginUpdate;
//    Data := Vst.GetNodeData(Vst.FocusedNode);
//    Data.Zd := True;
//    Vst.EndUpdate;
//    Try
//      QryM.Connection.BeginTrans;
//      QryM.UpdateBatch(arCurrent);
//      QryM.Connection.CommitTrans;
//      ShowQsTxt; //显示签审信息
//      OpenReport;
//    Except
//      QryM.Connection.RollbackTrans;
//      If SaveAgain(QryM) Then Begin
//        ShowQsTxt; //显示签审信息
//        OpenReport;
//      End
//      Else Begin
//        ShowMessage('不能保存数据!');
//      End;
//    End;
//  End;
End;

Procedure TFrmHtQs.NoBtnClick(Sender: TObject);
//Var
//  Txt: String;
//  Data: PData;
Begin
//  If Not Assigned(Vst.FocusedNode) Then Exit;
//  If Not (Assigned(QryM) And QryM.Active) Then Exit;
//  Txt := Trim(QryM.FieldByName(FSpFldKey + '意见').AsString);
//  If GetQsTxt(Txt) Then Begin
//    Txt := Txt + #13#10 + PUserName + '于' + FormatDateTime('yyyy"-"mm"-"dd', Date) + '否定!';
//    QryM.Edit;
//    QryM.FieldByName(FSpFldKey + '签名').AsString := PUserName;
//    QryM.FieldByName(FSpFldKey + '日期').AsDateTime := Date;
//    QryM.FieldByName(FSpFldKey + '意见').AsString := Txt;
//    QryM.FieldByName(FSpFldKey + '审核').AsBoolean := False;
//    If FSpJb {审批级别  1:主管;2:经理;3:总经理} = 3 {总经理} Then Begin
//      QryM.FieldByName('审批OK').AsBoolean := False;
//    End;
//    QryM.Post;
//    Vst.BeginUpdate;
//    Data := Vst.GetNodeData(Vst.FocusedNode);
//    Data.Zd := False;
//    Vst.EndUpdate;
//    Try
//      QryM.Connection.BeginTrans;
//      QryM.UpdateBatch(arCurrent);
//      QryM.Connection.CommitTrans;
//      ShowQsTxt; //显示签审信息
//      OpenReport;
//    Except
//      QryM.Connection.RollbackTrans;
//      ShowMessage('不能保存数据!');
//    End;
//  End;
End;

Procedure TFrmHtQs.Memo1DblClick(Sender: TObject);
Var
  Txt: String;
Begin
  Txt := Trim(Memo1.Text);
  If Txt = '' Then Exit;
  ShowMemo(Txt);
End;

End.

