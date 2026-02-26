Unit LKBXMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh,Values, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxMRUEdit,
  cxTextEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, ADODB,
  cxSplitter, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl, cxCheckBox,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeelPainters, cxContainer,
  cxMaskEdit, cxCalendar, cxBlobEdit, DateUtils, cxMemo, Menus;

Type
  TFrmLKBXMng = Class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxSplitter1: TcxSplitter;
    AutoPanel4: TAutoPanel;
    BmBtn: TSpeedButton;
    GbBtn: TSpeedButton;
    GysBtn: TSpeedButton;
    YeaBtn: TSpeedButton;
    Vst: TVirtualStringTree;
    RxLabel1: TRxLabel;
    Bevel1: TBevel;
    ListTbl: TADOQuery;
    ListTbls: TDataSource;
    RxLabel2: TRxLabel;
    AddBtn: TBitBtn;
    EdtBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExtBtn: TBitBtn;
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGridPopup: TcxGridPopupMenu;
    View1BXDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    View1LKBXDW: TcxGridDBColumn;
    View1LKBXR: TcxGridDBColumn;
    View1YDFKQ: TcxGridDBColumn;
    View1PJH: TcxGridDBColumn;
    View1ZFJE: TcxGridDBColumn;
    View1ZFYX: TcxGridDBColumn;
    View1JBR: TcxGridDBColumn;
    View1JLSP: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1ZFBB: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    View1DDH: TcxGridDBColumn;
    Bevel2: TBevel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    View1ZJLSP: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    View1SJFKSJ: TcxGridDBColumn;
    SPBtn: TBitBtn;
    View1SFYF: TcxGridDBColumn;
    View1CWSP: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    mnuhasPay: TMenuItem;
    mnuNoPay: TMenuItem;
    View1TJ: TcxGridDBColumn;
    Procedure FormCreate(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure BmBtnClick(Sender: TObject);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure VstCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
    Procedure VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure FormShow(Sender: TObject);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FormDestroy(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SPBtnClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure mnuhasPayClick(Sender: TObject);
    procedure mnuNoPayClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型
    FSb:Integer;  //1未付;2已付;0全部
    FDisRun:Boolean;
    
    function SetViewCond:String;   //定义列表查询范围的条件
    Procedure InitTree; //刷新树
    Procedure InitTreeByBm; //按部门分组     FTyp:=1
    Procedure InitTreeByGb; //按国别分组     FTyp:=2
    Procedure InitTreeByGys; //按供应商分组  FTyp:=3
    Procedure InitTreeByYea; //按年月分组    FTyp:=4

    Procedure OpenAllData; //打开所有的数据
    Procedure OpenBmData(BmMc, YhMc: String); //打开部门数据
    Procedure OpenGbData(Gb: String); //打开国别数据
    Procedure OpenGysData(Gys: String); //打开供应商数据
    Procedure OpenYeaData(Yea, Mon: String); //打开年度数据
  Public
    { Public declarations }
    KeyTbl:String;
    KeyTblMx:String;
    KeyFld:String;
    KeyRqFld:String;
    SelFlds:string;
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

Var
  FrmLKBXMng: TFrmLKBXMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, PreviewForm, Get_Cond,
  Sel_Tbl , LKBX;

{$R *.dfm}

Procedure TFrmLKBXMng.FormCreate(Sender: TObject);
Begin
  FDisRun:=True;
  FSb:=1;   //未付
  KeyTbl:='领款报销';
  KeyTblMx := '';
  KeyFld:='报销单号';
  KeyRqFld:='日期';
  SelFlds := '*';
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  
  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  SelFlds := Get_Prop(KeyTbl+'管理列表字段', SelFlds);
  SelFlds := '*';
  FSelSQL := 'Select * From '+KeyTbl; //列表字段的代码
  View1.CustRestoreFromIni();
End;

function TFrmLKBXMng.SetViewCond:String;   //定义列表查询范围的条件
var
  Cond:String;
begin
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: Cond := '((1=1)';
    1: Cond := Cond+' ((部门名称=' + AddYH(PBmmc) + ')';
    2: Cond := Cond+' ((业务员名称=' + AddYH(PUserName) + ')';
    else
     Cond := Cond+' ((业务员名称=' + AddYH(PUserName) + ')';
  End;
  if IsCwMan then begin  //如果是财务人员
     Cond := '((1=1)';
  end;
  Cond:=Cond+' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )';
  Cond:=Cond+' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )';
  Cond:=Cond+' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 )';
  Cond:=Cond+' Or (charindex(录入员,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )';
  cond:=Cond+')';

  Case FSb of
    1: Cond:=Cond+' and (ISNULL(是否已付,0)=0)';  //未付
    2: Cond:=Cond+' and (ISNULL(是否已付,0)=1)';  //已付
  end;
  if YearOf(cxDateEdit1.Date)>1910 then begin
    Cond:=Cond+' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+')';
  end;
  if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
    Cond:=Cond+' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')';
  end;
  Result:=Cond;
End;

procedure TFrmLKBXMng.SPBtnClick(Sender: TObject);
var
  Kdx:Integer;
  OpenBH:string;
  vv:Variant;
begin
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要审批单据,请先选择一行数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex(KeyFld);
  If Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if VarType(vv) in [varNull,varEmpty] Then Exit;
  OpenBH := VarAsType(vv,varString);
  OpenLKBX(OpenBH,False,ListTbl,LKSP);
end;

Procedure TFrmLKBXMng.InitTree; //刷新树
Var
  Fd: PVirtualNode;
Begin
  Case FTyp Of
    1: InitTreeByBm; //按部门分组
    2: InitTreeByGb; //按国别分组
    3: InitTreeByGys; //按供应商分组
    4: InitTreeByYea; //按年月分组
    Else
      Exit;
  End;
  Fd := Vst.GetFirst;
  If Assigned(Fd) Then Begin
    Vst.Expanded[Fd] := True;
    Vst.Selected[Fd] := True;
    Vst.FocusedNode := Fd;
  End;
End;

Procedure TFrmLKBXMng.InitTreeByBm; //按部门分组
Var
  Qry: TAdoQuery;
  Cond, OldBm, Bm, Yh: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := SetViewCond;   //定义列表查询范围的条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '部门';
    Qry.SQL.Text := 'Select DISTINCT 部门名称,业务员名称 From '+KeyTbl;
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 部门名称,业务员名称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
    OldBm := '!@#$%';
    Pd := Nil;
    While Not Qry.Eof Do Begin
      Bm := Trim(Qry.FieldByName('部门名称').AsString);
      Yh := Trim(Qry.FieldByName('业务员名称').AsString);
      If OldBm <> Bm Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := BM;
        OldBm := Bm;
      End;
      Nd := Vst.AddChild(Pd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Yh;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

Procedure TFrmLKBXMng.InitTreeByGb; //按国别分组
Var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := SetViewCond;   //定义列表查询范围的条件

  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '国别';
    Qry.SQL.Text := 'Select DISTINCT 国别 From '+KeyTbl;
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 国别');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
    While Not Qry.Eof Do Begin
      Gb := Trim(Qry.FieldByName('国别').AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Gb;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

Procedure TFrmLKBXMng.InitTreeByGys; //按经办人
Var
  Qry: TAdoQuery;
  Cond, Gys: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := SetViewCond;   //定义列表查询范围的条件

  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '经办人';
    Qry.SQL.Text := 'Select DISTINCT 经办人 From '+KeyTbl;
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 经办人');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
    While Not Qry.Eof Do Begin
      Gys := Trim(Qry.FieldByName('经办人').AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Gys;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

Procedure TFrmLKBXMng.InitTreeByYea; //按年月分组
Var
  Qry: TAdoQuery;
  Cond, OldYea, Yea, Mon: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := SetViewCond;   //定义列表查询范围的条件

  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '年月';
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),'+KeyRqFld+',112) As 年,SUBSTRING(Convert(VarChar(6),'+KeyRqFld+',112),5,2) As 月 From '+KeyTbl;
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 年 DESC,月 DESC');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
    OldYea := '';
    Pd := Nil;
    While Not Qry.Eof Do Begin
      Yea := Trim(Qry.FieldByName('年').AsString);
      Mon := Trim(Qry.FieldByName('月').AsString);
      If OldYea <> Yea Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := Yea;
        OldYea := Yea;
      End;
      Nd := Vst.AddChild(Pd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Mon;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

procedure TFrmLKBXMng.mnuhasPayClick(Sender: TObject);
var
  sNo:string;
begin
  if MessageYesCancel('确认要设置为已付款吗？')<>mrYes then Exit;
  sNo := GetSS(ListTbl,'报销单号');
  DSQL.Clear;
  DSQL.Text := 'UPDATE 领款报销 SET 是否已付=1 ';
  DSQL.Add('Where 报销单号='+AddYH(sNo));
  try
    RunSQL(DSQL.Text);
    SampleData(ListTbl,'是否已付',True);
    if ListTbl.State in [dsInsert,dsEdit] then ListTbl.Post;
  except
    CopyTo(DSQL.Text);
    ShowADOCError(DSQL.Text);
  end;

end;

procedure TFrmLKBXMng.mnuNoPayClick(Sender: TObject);
var
  sNo:string;
begin
  if MessageYesCancel('确认要设置为未付款吗？')<>mrYes then Exit;
  sNo := GetSS(ListTbl,'报销单号');
  DSQL.Clear;
  DSQL.Text := 'UPDATE 领款报销 SET 是否已付=0 ';
  DSQL.Add('Where 报销单号='+AddYH(sNo));
  try
    RunSQL(DSQL.Text);
    SampleData(ListTbl,'是否已付',False);
    if ListTbl.State in [dsInsert,dsEdit] then ListTbl.Post;
  except
    CopyTo(DSQL.Text);
    ShowADOCError(DSQL.Text);
  end;

end;

Procedure TFrmLKBXMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmLKBXMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', KeyTbl+'管理列表', IntToStr(FTyp), '');
  InitTree;
End;

procedure TFrmLKBXMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  if FDisRun then Exit;
  OpenAllData;
end;

procedure TFrmLKBXMng.cxDateEdit1PropertiesEditValueChanged(Sender: TObject);
begin
  if FDisRun then Exit;
  OpenAllData;
end;

Procedure TFrmLKBXMng.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Data: PData;
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  Lv := Vst.GetNodeLevel(Node);
  CellText := Data.Mc;
  If Trim(CellText) = '' Then CellText := '<无名称>';
  If FTyp = 4 Then Begin
    Case Lv Of
      1: CellText := CellText + '年';
      2: CellText := CellText + '月';
    End;
  End;
End;

Procedure TFrmLKBXMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
Var
  Data1, Data2: PData;
Begin
  Data1 := Sender.GetNodeData(Node1);
  Data2 := Sender.GetNodeData(Node2);
  Case Column Of
    0: Result := CompareText(Data1.Mc, Data2.Mc);
  End;
End;

Procedure TFrmLKBXMng.VstHeaderClick(Sender: TVTHeader;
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

Procedure TFrmLKBXMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
  JLSP,ZJLSP:Boolean;
begin
  JLSP  := (Pos(UpperCase('AllowLKBXJLSP'),UpperCase(Pmenu))>0) or SameText('AllMenu',PMenu) ;
  ZJLSP := (Pos(UpperCase('AllowLKBXZJLSP'),UpperCase(Pmenu))>0) or SameText('AllMenu',PMenu) ;

  SPBtn.Enabled := JLSP Or ZJLSP;

  FDisRun:=False;
  SaveTag := StrtoIntDef(GetIniDef('配置', KeyTbl+'管理列表', '', '1'), 1);
  If Not SaveTag In [1..4] Then SaveTag := 1;
  FTyp := SaveTag;
  Case Ftyp Of
    1: BmBtn.Down := True;
    2: GbBtn.Down := True;
    3: GysBtn.Down := True;
    4: YeaBtn.Down := True;
  End;
  InitTree; //刷新树
  AddBtn.Enabled := AllowNew; //允许点击新建按钮
  EdtBtn.Enabled := AllowEdit; //允许点击编辑按钮
  DelBtn.Enabled := AllowDel; //允许点击删除按钮

  Self.Caption := '付款申请单';
  
  SPBtn.Enabled := (Pos(UpperCase('AllowLKBXZJLSP'),UpperCase(Pmenu))>0) or
                   (Pos(UpperCase('AllowLKBXJLSP'),UpperCase(Pmenu))>0) or
                   (Pos(UpperCase('AllowLKBXCWSP'),UpperCase(Pmenu))>0) or
                   SameText('AllMenu',PMenu) ;

End;

Procedure TFrmLKBXMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := SetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If ListTbl.Active Then ListTbl.Close;
  ListTbl.SQL.Clear;
  ListTbl.SQL.Text := FSelSQL; //列表字段的代码
  ListTbl.SQL.add(Cond);
  ListTbl.SQL.Add('Order By '+KeyFld+' DESC');
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    ShowADOCError('不能打开数据');
  End;
End;

Procedure TFrmLKBXMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
Var
  Cond: String;
Begin
  BmMc := Trim(BmMC);
  YhMc := Trim(YhMc);
  Cond := SetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;

  If BmMc <> '' Then Begin
    Cond := Cond + ' and (部门名称=' + AddYH(Bmmc) + ')';
  End;
  If YhMc <> '' Then Begin
    Cond := Cond + ' and (业务员名称=' + AddYH(Yhmc) + ')';
  End;

  If ListTbl.Active Then ListTbl.Close;
  ListTbl.SQL.Clear;
  ListTbl.SQL.Text := FSelSQL;
  ListTbl.SQL.add(Cond);
  ListTbl.SQL.Add('Order By '+KeyFld+' DESC' );
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmLKBXMng.OpenGbData(Gb: String); //打开国别数据
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := SetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If Gb <> '' Then Begin
    Cond := Cond + ' and (国别=' + AddYH(Gb) + ')';
  End;

  If ListTbl.Active Then ListTbl.Close;
  ListTbl.SQL.Clear;
  ListTbl.SQL.Text := FSelSQL; //列表字段的代码
  ListTbl.SQL.add(Cond);
  ListTbl.SQL.Add('Order By '+KeyFld+' DESC');
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmLKBXMng.OpenGysData(Gys: String); //打开供应商数据
Var
  Cond: String;
Begin
  Gys := Trim(Gys);
  Cond := SetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If Gys <> '' Then Begin
    Cond := Cond + ' and (经办人=' + AddYH(Gys) + ')';
  End;

  If ListTbl.Active Then ListTbl.Close;
  ListTbl.SQL.Clear;
  ListTbl.SQL.Text := FSelSQL; //列表字段的代码
  ListTbl.SQL.add(Cond);
  ListTbl.SQL.Add('Order By '+KeyFld+' DESC');
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmLKBXMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := SetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If Yea <> '' Then Begin
    Cond := Cond + ' and (Convert(varchar(4),'+KeyRqFld+',112)='+AddYH(Yea)+')';
  End;
  If Mon <> '' Then Begin
    Cond := Cond + ' and (Convert(varchar(6),'+KeyRqFld+',112)='+AddYH(Yea+Mon)+')';
  End;

  If ListTbl.Active Then ListTbl.Close;
  ListTbl.SQL.Clear;
  ListTbl.SQL.Text := FSelSQL; //列表字段的代码
  ListTbl.SQL.add(Cond);
  ListTbl.SQL.Add('Order By '+KeyFld+' DESC ');
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

procedure TFrmLKBXMng.PopupMenu1Popup(Sender: TObject);
begin
   mnuhasPay.Enabled := IsCwMan or IsManager or IsAdmin;
   mnuNoPay.Enabled := IsCwMan or IsManager or IsAdmin;
end;

Procedure TFrmLKBXMng.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
  BmMc, YhMc, Gb, ScCj, Yea, Mon: String;
  Pd: PVirtualNode;
Begin
  If Not Assigned(Node) Then Exit;
  Try
    Screen.Cursor := crSQLWait;
    MsgPnl.Visible := True;
    Application.ProcessMessages;
    Lv := Vst.GetNodeLevel(Node);
    Data := Vst.GetNodeData(Node);
    Case Lv Of
      0: OpenAllData; //打开所有的数据
      1: Begin
          Case FTyp Of
            1: Begin
                BmMc := Data.Mc;
                YhMc := '';
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            2: Begin
                Gb := Data.Mc;
                OpenGbData(Gb); //打开国别数据
              End;
            3: Begin
                Sccj := Data.Mc;
                OpenGysData(Sccj); //打开供应商数据
              End;
            4: Begin
                Yea := Data.Mc;
                Mon := '';
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
          End;
        End;
      2: Begin
          Case FTyp Of
            1: Begin
                BmMc := ''; //因为系统中用户名唯一,所以无需判断部门
                YhMc := Data.Mc;
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            4: Begin
                Mon := Data.Mc;
                Yea := '';
                Pd := Node.Parent;
                If Assigned(Pd) Then Begin
                  Data := Vst.GetNodeData(Pd);
                  Yea := Data.Mc;
                End;
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
          End;
        End;
    End;
  Finally
    MsgPnl.Visible := False;
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmLKBXMng.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

procedure TFrmLKBXMng.DelBtnClick(Sender: TObject);
var
  Kdx,KdxSP,KdxZJLSP,Idx,unCnt:Integer;
  BH,DelList,Warns:string;
  vv:Variant;
  Qry:TADOQuery;
  hasSP:Boolean;
begin
  If Not ListTbl.Active Then Exit;
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要删除单据,请先选择数据!');
    Exit;
  end;
//  if IsAdmin=False then begin
//    ShowMessage('要删除单据,您必须有管理员权限!');
//    Exit;
//  end;
  Kdx:=View1.GetItemIndex(KeyFld);
  If Kdx=-1 then Exit;
  KdxSP:=View1.GetItemIndex('经理审批');
  KdxZJLSP:=View1.GetItemIndex('总经理审批');
  hasSP:=False;
  DelList:='';
  unCnt:=0;
  for Idx:=0 to View1.DataController.Controller.SelectedRecordCount-1 do begin
    vv:=View1.DataController.Controller.SelectedRecords[Idx].Values[Kdx];
    if VarType(vv) in [varNull,varEmpty] Then Continue ;
    BH:=VarAsType(vv,varString);
    If (Get_Prop('打印过的数据必须管理员删除','是')='是') And
      (GetHasPrint(KeyTbl,KeyFld,BH)) and (IsAdmin=False) Then Begin
        Inc(unCnt);
        Continue;   //不能删除已经打印的数据
    End;
    If DelList<>'' Then DelList := DelList+',';
    DelList := DelList+AddYH(BH);
    if KdxSP<>-1 then begin
      if VariantAsBoolean(View1.DataController.Controller.SelectedRecords[Idx].Values[KdxSP])=True then begin
        hasSP:=True;
      end;
    end;
    if KdxZJLSP<>-1 then begin
      if VariantAsBoolean(View1.DataController.Controller.SelectedRecords[Idx].Values[KdxZJLSP])=True then begin
        hasSP:=True;
      end;
    end;
  end;
  if hasSP=True then begin
    ShowMessage('数据已经审批,您不能删除单据!');
    Exit;
  end;

  If DelList<>'' Then DelList := DelList+',';
  DelList := DelList+AddYH('');
  DelList := '('+DelList+')';
  Warns := '您确实想删除这['+IntToStr(View1.DataController.Controller.SelectedRecordCount)+']条单据吗?';
  If unCnt>0 Then begin
    Warns:=Warns+#13#10+'注意:有['+IntToStr(unCnt)+']条记录因为已经打印不能删除!';
    Warns:=Warns+#13#10+'要删除已打印的单据,请联系系统管理员!';
  end;
  Warns:=Warns+#13#10+'警告:删除后不能恢复!';

  If MessageDlg(Warns , MtWarning, [MbYes, MbCancel], 0) <> MrYes Then Exit;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From '+KeyTbl;
  Qry.SQL.Add(' Where '+KeyFld+' in '+DelList+';');
  If KeyTblMx<>'' Then begin
    Qry.SQL.Add(' ');
    Qry.SQL.Add('Delete From '+KeyTblMx);
    Qry.SQL.Add(' Where '+KeyFld+' in '+DelList );
  End;
  Try
    Try
      Qry.ExecSQL;
      View1.DataController.DeleteSelection ;
      SaveDaily(Format('删除[%s] [%s]!',[KeyTbl,DelList]));
    Except
      CopyTo(Qry.SQL.Text);
      ShowMessage('删除'+KeyTbl+'时出错,请重试!');
    End;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmLKBXMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmLKBXMng.AddBtnClick(Sender: TObject);
begin
  OpenLKBX('',False,ListTbl,LKEdit);
end;

procedure TFrmLKBXMng.EdtBtnClick(Sender: TObject);
var
  Kdx:Integer;
  OpenBH:string;
  vv:Variant;
begin
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要编辑单据,请先选择一行数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex(KeyFld);
  If Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if VarType(vv) in [varNull,varEmpty] Then Exit;
  OpenBH := VarAsType(vv,varString);
  OpenLKBX(OpenBH,False,ListTbl,LKEdit);
end;

procedure TFrmLKBXMng.View1DblClick(Sender: TObject);
begin
  If Assigned(EdtBtn.OnClick) Then
    EdtBtn.Click ; 
end;

procedure TFrmLKBXMng.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    if Assigned(View1.DataController.DataSet) then begin
      if (View1.DataController.DataSet is TADOQuery) then begin
        CopyTo((View1.DataController.DataSet as TADOQuery).SQL.Text);
        ShowMessage((View1.DataController.DataSet as TADOQuery).SQL.Text);
      end;
      if (View1.DataController.DataSet is TADODataSet) then begin
        CopyTo((View1.DataController.DataSet as TADODataSet).CommandText);
        ShowMessage((View1.DataController.DataSet as TADODataSet).CommandText);
      end;
    end;
  end;
end;

procedure TFrmLKBXMng.SpeedButton1Click(Sender: TObject);
var
  Nd: PVirtualNode;
begin
  FSb:=(Sender as TSpeedButton).Tag;
  InitTree;
  Nd:=Vst.FocusedNode;
  Vst.OnChange(Vst,Nd);
end;

procedure TFrmLKBXMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Jdx,Kdx:Integer;
  hasTJ,hasPay:Boolean;
begin
  Kdx := View1.GetItemIndex('提交');
  Jdx := View1.GetItemIndex('是否已付');
  if Kdx<>-1 then begin
    hasTJ := VariantAsBoolean(AViewInfo.GridRecord.Values[Kdx]); //是否已提交
    if hasTJ then begin
      ACanvas.Brush.Color := clSkyBlue;
    end;
  end;

  if Jdx<>-1 then begin
    hasPay := VariantAsBoolean(AViewInfo.GridRecord.Values[Jdx]); //是否已付
    if hasPay then begin
      ACanvas.Brush.Color := clLime;
    end;
  end;
end;

procedure TFrmLKBXMng.View1CustomDrawIndicatorCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

End.

