Unit BillMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, RM_dset, RM_dbset, DB, ADODB, cxControls,
  cxSplitter, ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl,
  fcButton, fcImgBtn, fcShapeBtn, fcClearPanel, fcButtonGroup, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxMRUEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, cxTextEdit,
  cxBlobEdit, cxCalendar, cxCheckBox,cxLookAndFeelPainters, siComp, siLngLnk;

Type
  TFrmBillMng = Class(TForm)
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
    WxhtList: TADOQuery;
    WxhtLists: TDataSource;
    RxLabel2: TRxLabel;
    EdtBtn: TBitBtn;
    ExtBtn: TBitBtn;
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1FPH: TcxGridDBColumn;
    View1TDRQ: TcxGridDBColumn;
    View1MYGB: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1TDH: TcxGridDBColumn;
    View1QYG: TcxGridDBColumn;
    View1MDG: TcxGridDBColumn;
    View1ZYQ: TcxGridDBColumn;
    View1FPRQ: TcxGridDBColumn;
    View1XYZH: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1Lock: TcxGridDBColumn;
    siLangLinked1: TsiLangLinked;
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
    Procedure ExtBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型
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
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

Var
  FrmBillMng: TFrmBillMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values ,
  Sel_Tbl, HYGKXX;

{$R *.dfm}

Procedure TFrmBillMng.InitTree; //刷新树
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

Procedure TFrmBillMng.InitTreeByBm; //按部门分组
Var
  Qry: TAdoQuery;
  Cond, OldBm, Bm, Yh: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := '';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := 'Where 部门名称=''' + PBmmc + '''';
    2: Cond := 'Where 业务员名称=''' + PUserName + '''';
  End;

  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '部门';
    Qry.SQL.Text := 'Select DISTINCT ISNULL(部门名称,'''') as 部门名称,ISNULL(业务员名称,'''') as 业务员名称 From 信用证条款';
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 部门名称,业务员名称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有单据';
    OldBm := '!@#$%^';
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

Procedure TFrmBillMng.InitTreeByGb; //按国别分组
Var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := '';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := 'Where 部门名称=''' + PBmmc + '''';
    2: Cond := 'Where 业务员名称=''' + PUserName + '''';
  End;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '国别';
    Qry.SQL.Text := 'Select DISTINCT 贸易国别 From 信用证条款';
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 贸易国别');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有单据';
    While Not Qry.Eof Do Begin
      Gb := Trim(Qry.FieldByName('贸易国别').AsString);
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

Procedure TFrmBillMng.InitTreeByGys; //按客户分组
Var
  Qry: TAdoQuery;
  Cond, Gys: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := 'Where (1=1) ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := 'Where 部门名称=''' + PBmmc + '''';
    2: Cond := 'Where 业务员名称=''' + PUserName + '''';
  End;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '客户';
    Qry.SQL.Text := 'Select DISTINCT 客户简称 From 信用证条款';
    Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 客户简称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有单据';
    While Not Qry.Eof Do Begin
      Gys := Trim(Qry.FieldByName('客户简称').AsString);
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

Procedure TFrmBillMng.InitTreeByYea; //按年月分组
Var
  Qry: TAdoQuery;
  Cond, OldYea, Yea, Mon: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := '';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := 'Where 部门名称=''' + PBmmc + '''';
    2: Cond := 'Where 业务员名称=''' + PUserName + '''';
  End;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '年月';
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),提单日期,112) As 年,SUBSTRING(Convert(VarChar(6),提单日期,112),5,2) As 月 From 货运港口信息';
    If Cond <> '' Then begin
      Qry.SQL.Add('Where 发票号 in (Select 发票号 From 信用证条款 '+Cond+')');
    end;
    Qry.SQL.Add('Order By 年 DESC,月 DESC');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有单据';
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

Procedure TFrmBillMng.FormCreate(Sender: TObject);
Begin
  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  FSelSQL := 'Select a.发票号,c.提单日期,a.贸易国别,a.客户简称,c.提单号,c.起运港,c.目的港,c.装运期,a.发票日期,a.信用证号,a.部门名称,a.业务员名称,a.锁定';
  FSelSQL := FSelSQL +' from 信用证条款 a,货运港口信息 c';
  FSelSQL := FSelSQL +' Where a.发票号=c.发票号'; //列表字段的代码
  View1.CustRestoreFromIni();
End;

Procedure TFrmBillMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmBillMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', '出运数据管理列表', IntToStr(FTyp), '');
  InitTree;
End;

Procedure TFrmBillMng.VstGetText(Sender: TBaseVirtualTree;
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

Procedure TFrmBillMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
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

Procedure TFrmBillMng.VstHeaderClick(Sender: TVTHeader;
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

Procedure TFrmBillMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  If GetIniDef('配置', '出运数据列表状态', '', '打开') = '打开' Then
    cxSplitter1.OpenSplitter
  Else
    cxSplitter1.CloseSplitter;
  //  View1.CustRestoreFromIni();
  SaveTag := StrtoIntDef(GetIniDef('配置', '出运数据管理列表', '', '1'), 1);
  If Not SaveTag In [1..4] Then SaveTag := 1;
  FTyp := SaveTag;
  Case Ftyp Of
    1: BmBtn.Down := True;
    2: GbBtn.Down := True;
    3: GysBtn.Down := True;
    4: YeaBtn.Down := True;
  End;
  InitTree; //刷新树
  EdtBtn.Enabled := AllowEdit; //允许点击编辑按钮
End;

Procedure TFrmBillMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := '';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := '部门名称=''' + PBmmc + '''';
    2: Cond := '业务员名称=''' + PUserName + '''';
  End;
  If WxhtList.Active Then WxhtList.Close;
  with WxhtList.SQL do begin
    Clear;
    Text:='Select a.发票号,c.提单日期,a.贸易国别,a.客户简称,c.提单号,c.起运港,c.目的港,c.装运期,a.发票日期,a.信用证号,a.部门名称,a.业务员名称,a.锁定';
    Add(' From 信用证条款 a,货运港口信息 c');
    Add(' Where a.发票号=c.发票号'); //列表字段的代码
    If Cond<>'' then begin
      Add(' and (a.发票号 in (Select 发票号 From 信用证条款 Where '+Cond+'))');
    end;
    Add('Order By a.发票号');
  end;
  Try
    WxhtList.Open;
  Except
    Copyto(WxhtList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
Var
  Cond: String;
Begin
  BmMc := Trim(BmMC);
  YhMc := Trim(YhMc);
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := '部门名称=''' + PBmmc + '''';
    2: Cond := '业务员名称=''' + PUserName + '''';
  End;
  If (BmMc <> '-1') and (BmMc<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '部门名称=''' + Bmmc + '''';
  End else begin
    If BmMc='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL(部门名称,'''')=''''';
    end;
  end;
  If (YhMc <> '-1') and (YhMc<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '业务员名称=''' + Yhmc + '''';
  End else begin
    If YhMc='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL(业务员名称,'''')=''''';
    end;
  end;
  If WxhtList.Active Then WxhtList.Close;
  with WxhtList.SQL do begin
    Clear;
    Text:='Select a.发票号,c.提单日期,a.贸易国别,a.客户简称,c.提单号,c.起运港,c.目的港,c.装运期,a.发票日期,a.信用证号,a.部门名称,a.业务员名称,a.锁定';
    Add(' From 信用证条款 a,货运港口信息 c');
    Add(' Where a.发票号=c.发票号'); //列表字段的代码
    If Cond<>'' then begin
      Add(' and (a.发票号 in (Select 发票号 From 信用证条款 Where '+Cond+'))');
    end;
    Add('Order By a.发票号');
  end;
  Try
    WxhtList.Open;
  Except
    Copyto(WxhtList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillMng.OpenGbData(Gb: String); //打开国别数据
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := '部门名称=''' + PBmmc + '''';
    2: Cond := '业务员名称=''' + PUserName + '''';
  End;
  If Gb <> '' Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '贸易国别=''' + GB + '''';
  End;
  If WxhtList.Active Then WxhtList.Close;
  with WxhtList.SQL do begin
    Clear;
    Text:='Select a.发票号,c.提单日期,a.贸易国别,a.客户简称,c.提单号,c.起运港,c.目的港,c.装运期,a.发票日期,a.信用证号,a.部门名称,a.业务员名称,a.锁定';
    Add(' From 信用证条款 a,货运港口信息 c');
    Add(' Where a.发票号=c.发票号'); //列表字段的代码
    If Cond<>'' then begin
      Add(' and (a.发票号 in (Select 发票号 From 信用证条款 Where '+Cond+'))');
    end;
    Add('Order By a.发票号');
  end;

  Try
    WxhtList.Open;
  Except
    Copyto(WxhtList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillMng.OpenGysData(Gys: String); //打开供应商数据
Var
  Cond: String;
Begin
  Gys := Trim(Gys);
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := '部门名称=''' + PBmmc + '''';
    2: Cond := '业务员名称=''' + PUserName + '''';
  End;
  If Gys <> '' Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + ' 客户简称=' + AddYH(Gys);
  End;
  If WxhtList.Active Then WxhtList.Close;
  with WxhtList.SQL do begin
    Clear;
    Text:='Select a.发票号,c.提单日期,a.贸易国别,a.客户简称,c.提单号,c.起运港,c.目的港,c.装运期,a.发票日期,a.信用证号,a.部门名称,a.业务员名称,a.锁定';
    Add(' From 信用证条款 a,货运港口信息 c');
    Add(' Where a.发票号=c.发票号'); //列表字段的代码
    If Cond<>'' then begin
      Add(' and (a.发票号 in (Select 发票号 From 信用证条款 Where '+Cond+'))');
    end;
    Add('Order By a.发票号');
  end;

  Try
    WxhtList.Open;
  Except
    Copyto(WxhtList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := '(1=1)';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := '部门名称=''' + PBmmc + '''';
    2: Cond := '业务员名称=''' + PUserName + '''';
  End;
  If (Yea <> '-1') and (Yea<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(a.发票号 in (Select 发票号 From 货运港口信息 Where Convert(VarChar(4),提单日期,112)='+AddYH(Yea)+'))';
  End else begin
    if Yea='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '(a.发票号 in (Select 发票号 From 货运港口信息 Where (提单日期 IS NULL) Or  (Convert(VarChar(4),提单日期,112)='+AddYH(Yea)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),提单日期,112)=''1900''))';
    end;
  end;
  If (Mon <> '-1') and (Mon<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(a.发票号 in (Select 发票号 From 货运港口信息 Where SUBSTRING(Convert(VarChar(6),提单日期,112),5,2)='+AddYH(Mon)+'))';
  End Else begin
    If Mon='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '(a.发票号 in (Select 发票号 From 货运港口信息 Where (提单日期 IS NULL) Or (SUBSTRING(Convert(VarChar(6),提单日期,112),5,2)='+AddYH(Mon)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),提单日期,112)=''1900''))';
    end;
  end;

  If WxhtList.Active Then WxhtList.Close;
  with WxhtList.SQL do begin
    Clear;
    Text:='Select a.发票号,c.提单日期,a.贸易国别,a.客户简称,c.提单号,c.起运港,c.目的港,c.装运期,a.发票日期,a.信用证号,a.部门名称,a.业务员名称,a.锁定';
    Add(' From 信用证条款 a,货运港口信息 c');
    Add(' Where a.发票号=c.发票号'); //列表字段的代码
    If Cond<>'' then begin
      Add(' and (a.发票号 in (Select 发票号 From 信用证条款 Where '+Cond+'))');
    end;
    Add('Order By a.发票号');
  end;

  Try
    WxhtList.Open;
  Except
    Copyto(WxhtList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillMng.VstChange(Sender: TBaseVirtualTree;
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
                YhMc := '-1';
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
                Mon := '-1';
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
          End;
        End;
      2: Begin
          Case FTyp Of
            1: Begin
                BmMc := '-1'; //因为系统中用户名唯一,所以无需判断部门
                YhMc := Data.Mc;
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            4: Begin
                Mon := Data.Mc;
                Yea := '-1';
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

Procedure TFrmBillMng.FormDestroy(Sender: TObject);
Begin
  If cxSplitter1.State = ssOpened Then
    SetIni('配置', '出运数据列表状态', '打开', '')
  Else
    SetIni('配置', '出运数据列表状态', '关闭', '');
  View1.CustSaveToIni();
End;

Procedure TFrmBillMng.ExtBtnClick(Sender: TObject);
Begin
  Close;
End;

procedure TFrmBillMng.EdtBtnClick(Sender: TObject);
var
  Kdx:Integer;
  vv:Variant;
  Fph:String;
begin
  If View1.DataController.Controller.SelectedRecordCount=0 then Exit;
  Kdx:=View1.GetItemIndex('发票号');
  if Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then exit;
  Fph:=VarAsType(vv,varString);
  EditHyggxxNoTree(Fph);
end;

procedure TFrmBillMng.View1CustomDrawIndicatorCell(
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


