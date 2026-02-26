Unit BillEdtMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Base_Frm, Dialogs, Grids, DBGridEh, RM_dset, RM_dbset, DB, ADODB, cxControls,
  cxSplitter, ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl,
  fcButton, fcImgBtn, fcShapeBtn, fcClearPanel, fcButtonGroup, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxLookAndFeelPainters,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxMRUEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, cxTextEdit,
  cxBlobEdit, cxCalendar, cxCheckBox, cxPC, cxContainer, cxMaskEdit, DateUtils,
  siComp, siLngLnk, Menus, cxGridCustomPopupMenu, cxGridPopupMenu, TypePublic;

Type
  TFrmBillEdtMng = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxSplitter1: TcxSplitter;
    PnlTop: TAutoPanel;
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
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    AddBtn: TBitBtn;
    EdtBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExtBtn: TBitBtn;
    Bevel2: TBevel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Timer1: TTimer;
    MsgPnl2: TAutoPanel;
    Timer2: TTimer;
    siLangLinked1: TsiLangLinked;
    GridSaveMenu: TPopupMenu;
    SaveGridStyleMnu: TMenuItem;
    LoadGridStyleMnu: TMenuItem;
    GridSplitN1: TMenuItem;
    ReCreateStyleMnu: TMenuItem;
    ClearGridStyleMnu: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1FPH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1YJSKRQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1TDRQ: TcxGridDBColumn;
    View1CHZT: TcxGridDBColumn;
    View1PMJS: TcxGridDBColumn;
    View1ZSL: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1ZJE: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1MDG: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1ZSZT: TcxGridDBColumn;
    View1SD: TcxGridDBColumn;
    View1ZDBM: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    cxTab1: TcxTabControl;
    ViewPopupMenu: TPopupMenu;
    MnuhasOut: TMenuItem;
    MnuNoOut: TMenuItem;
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
    procedure EdtBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure WxcxTabMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure NxcxTabMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SKcxTabMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure SaveGridStyleMnuClick(Sender: TObject);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure ClearGridStyleMnuClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure MnuhasOutClick(Sender: TObject);
    procedure MnuNoOutClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxTab1Change(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxSplitter1AfterClose(Sender: TObject);
    procedure cxSplitter1AfterOpen(Sender: TObject);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型

    function GetViewCond(addWhere:Boolean=False;addLeft:Boolean=False):string;  //设置查询条件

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

    procedure DisGridSort;  //删除表格的排序

  Public
    { Public declarations }
    KeyRqFld:string;
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

Var
  FrmBillEdtMng: TFrmBillEdtMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values ,
  Sel_Tbl , uBillInput, WxHt, NxHt, InMoney, Grid_Style;

{$R *.dfm}

function TFrmBillEdtMng.GetViewCond(addWhere:Boolean=False;addLeft:Boolean=False):string;  //设置查询条件
var
  KeyRqFld,MainTblName:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin
  KeyRqFld:='发票日期';
  MainTblName:='信用证条款';
  
  GetFormEdtViewMans(Self,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象

  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  try
    if (IsManager=False) and (MyPos('所有人员',ReadMans,';')=0) then begin
      CondList.Add(' and (CHARINDEX('';''+制单员名称+'';'','+ AddYH(ReadMans)+')>0 )');
    end;
    case cxTab1.TabIndex of
      1:  CondList.Add(' and ISNULL(出货状态,SPACE(0))=''已出货'' ');
      2:  CondList.Add(' and ISNULL(出货状态,SPACE(0))<>''已出货'' ');
    end;
    if YearOf(cxDateEdit1.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+')');
    end;
    if YearOf(cxDateEdit2.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    If addWhere Then CondList.Insert(0,'Where ');
    Result := CondList.Text;
  finally
    CondList.Free;
  end;
end;

Procedure TFrmBillEdtMng.FormCreate(Sender: TObject);
Begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  FSelSQL := 'Select 发票号,发票日期,订单号,客户订单号,预计收款日期,客户简称,提单日期,出货状态,品名简述,总数量,币制,总金额,'+#13;
  FSelSQL := FSelSQL+'贸易国别,目的港,业务员名称,提交,签审状态,锁定,制单部门名称,制单员名称 '+#13;
  FSelSQL := FSelSQL+'FROM 信用证条款 ';

  Grid_Style.LoadGridStyle(View1);
End;

Procedure TFrmBillEdtMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  If GetIniDef('配置', '单证数据列表状态', '', '打开') = '打开' Then
    cxSplitter1.OpenSplitter
  Else
    cxSplitter1.CloseSplitter;
  //  View1.CustRestoreFromIni();
  SaveTag := StrtoIntDef(GetIniDef('配置', '单证数据管理列表', '', '1'), 1);
  If Not SaveTag In [1..4] Then SaveTag := 1;
  FTyp := SaveTag;
  Case Ftyp Of
    1: BmBtn.Down := True;
    2: GbBtn.Down := True;
    3: GysBtn.Down := True;
    4: YeaBtn.Down := True;
  End;
  AddBtn.Enabled := AllowNew ;
  EdtBtn.Enabled := AllowEdit; //允许点击编辑按钮
  DelBtn.Enabled := AllowDel ;

  PnlTop.RePostionPnlButton(cxTab1.Width + 4);  //重新排列按钮
End;

Procedure TFrmBillEdtMng.InitTree; //刷新树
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
//  Fd := Vst.GetFirst;
//  If Assigned(Fd) Then Begin
//    Vst.Expanded[Fd] := True;
//    Vst.Selected[Fd] := True;
//    Vst.FocusedNode := Fd;
//  End;
End;

Procedure TFrmBillEdtMng.InitTreeByBm; //按部门分组
Var
  Qry: TAdoQuery;
  Cond, OldBm, Bm, Yh: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond(True);
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  MsgPnl2.ShowPnlCenter;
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
    Data.Mc := '所有单证';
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
    MsgPnl2.HidePnl;
    Vst.FullExpand();
  End;
End;

Procedure TFrmBillEdtMng.InitTreeByGb; //按国别分组
Var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond(True);
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  MsgPnl2.ShowPnlCenter;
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
    Data.Mc := '所有单证';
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
    MsgPnl2.HidePnl;
    Vst.FullExpand();
  End;
End;

Procedure TFrmBillEdtMng.InitTreeByGys; //按客户分组
Var
  Qry: TAdoQuery;
  Cond, Gys: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond(True);
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  MsgPnl2.ShowPnlCenter;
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
    Data.Mc := '所有单证';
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
    MsgPnl2.HidePnl;
    Vst.FullExpand();
  End;
End;

Procedure TFrmBillEdtMng.InitTreeByYea; //按年月分组
Var
  Qry: TAdoQuery;
  Cond, OldYea, Yea, Mon: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond(True);
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  MsgPnl2.ShowPnlCenter;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '年月';
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),发票日期,112) As 年,SUBSTRING(Convert(VarChar(6),发票日期,112),5,2) As 月 From 信用证条款';
    If Cond <> '' Then begin
      Qry.SQL.Add('Where 发票号 in (Select 发票号 From 信用证条款 '+Cond+')');
    end;
    Qry.SQL.Add('Order By 年 DESC,月 DESC');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有单证';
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
    MsgPnl2.HidePnl;
    Vst.FullExpand();
  End;
End;

Procedure TFrmBillEdtMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmBillEdtMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', '单证数据管理列表', IntToStr(FTyp), '');
  InitTree;
End;

procedure TFrmBillEdtMng.ClearGridStyleMnuClick(Sender: TObject);
begin
  Grid_Style.ClearGridStyle(View1);
end;

procedure TFrmBillEdtMng.cxSplitter1AfterClose(Sender: TObject);
begin
  SetIni('配置', '单证数据列表状态', '关闭', '');
end;

procedure TFrmBillEdtMng.cxSplitter1AfterOpen(Sender: TObject);
begin
  SetIni('配置', '单证数据列表状态', '打开', '')
end;

procedure TFrmBillEdtMng.cxTab1Change(Sender: TObject);
begin
  Vst.OnChange(Vst,Vst.FocusedNode);
end;

Procedure TFrmBillEdtMng.VstGetText(Sender: TBaseVirtualTree;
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

Procedure TFrmBillEdtMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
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

Procedure TFrmBillEdtMng.VstHeaderClick(Sender: TVTHeader;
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

Procedure TFrmBillEdtMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := GetViewCond(True);
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    If Cond<>'' then begin
      Add(Cond);
    end;
    Add('Order By 发票号');
  end;
  MsgPnl2.ShowPnlCenter;
  try
    Try
      DisGridSort;  //删除表格的排序
      ListTbl.Open;
    Except
      MsgPnl2.HidePnl;
      Copyto(ListTbl.SQl.Text);
      MessageError('不能打开数据!');
    End;
  finally
    MsgPnl2.HidePnl;
  end;
End;

Procedure TFrmBillEdtMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
Var
  Cond: String;
Begin
  BmMc := Trim(BmMC);
  YhMc := Trim(YhMc);
  Cond := GetViewCond(True);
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
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    If Cond<>'' then begin
      Add(Cond);
    end;
    Add('Order By 发票号');
  end;
  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillEdtMng.OpenGbData(Gb: String); //打开国别数据
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := GetViewCond(True);
  If Gb <> '' Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '贸易国别=''' + GB + '''';
  End;
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    If Cond<>'' then begin
      Add(Cond);
    end;
    Add('Order By 发票号');
  end;

  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillEdtMng.OpenGysData(Gys: String); //打开供应商数据
Var
  Cond: String;
Begin
  Gys := Trim(Gys);
  Cond := GetViewCond(True);
  If Gys <> '' Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + ' 客户简称=' + AddYH(Gys);
  End;
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    Add(Cond);
    Add('Order By 发票号');
  end;

  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBillEdtMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := GetViewCond(True);
  If (Yea <> '-1') and (Yea<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(发票号 in (Select 发票号 From 信用证条款 Where Convert(VarChar(4),发票日期,112)='+AddYH(Yea)+'))';
  End else begin
    if Yea='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '(发票号 in (Select 发票号 From 信用证条款 Where (发票日期 IS NULL) Or  (Convert(VarChar(4),发票日期,112)='+AddYH(Yea)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),发票日期,112)=''1900''))';
    end;
  end;
  If (Mon <> '-1') and (Mon<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(发票号 in (Select 发票号 From 信用证条款 Where SUBSTRING(Convert(VarChar(6),发票日期,112),5,2)='+AddYH(Mon)+'))';
  End Else begin
    If Mon='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '(发票号 in (Select 发票号 From 信用证条款 Where (发票日期 IS NULL) Or (SUBSTRING(Convert(VarChar(6),发票日期,112),5,2)='+AddYH(Mon)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),发票日期,112)=''1900''))';
    end;
  end;

  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    Add(Cond);
    Add('Order By 发票号');
  end;

  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

procedure TFrmBillEdtMng.ReCreateStyleMnuClick(Sender: TObject);
begin
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmBillEdtMng.SaveGridStyleMnuClick(Sender: TObject);
begin
  Grid_Style.SaveGridStyle(View1);
end;

Procedure TFrmBillEdtMng.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
  BmMc, YhMc, Gb, ScCj, Yea, Mon: String;
  Pd: PVirtualNode;
Begin
  If Not Assigned(Node) Then Node := Vst.RootNode;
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

procedure TFrmBillEdtMng.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    CopyTo(ListTbl.SQL.Text);
    MessageConfirmation(ListTbl.SQL.Text);
  end;
end;

procedure TFrmBillEdtMng.FormResize(Sender: TObject);
begin
  PnlTop.RePostionPnlButton(cxTab1.Width + 4);
end;

procedure TFrmBillEdtMng.EdtBtnClick(Sender: TObject);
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
  OpenBill(Fph,ListTbl);
  SetIni('最后打开单证', PuserName,Fph,'');
end;

procedure TFrmBillEdtMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmBillEdtMng.AddBtnClick(Sender: TObject);
var
  DefaLeft,NewNo, Yea:string;
begin
  Yea:=FormatDateTime('yyyy',Date);
  Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
  DefaLeft:=Yea +'OC';
  NewNo:=GetNextMaxNo('信用证条款','发票号',DefaLeft,4);
  OpenBill(NewNo,ListTbl);
end;

procedure TFrmBillEdtMng.DelBtnClick(Sender: TObject);
Var
  Kdx:Integer;
  vv:Variant;
  w: word;
  Qry: TAdoQuery;
  DelNo: String;
  Lock:Boolean;
Begin
  if IsAdmin = False then begin
    MessageConfirmation('要删除单证,您必须具备系统管理员权限!');
    Exit;
  end;
  If View1.DataController.Controller.SelectedRecordCount=0 then Exit;
  if View1.DataController.Controller.SelectedRecordCount>1 then Begin
    MessageConfirmation('删除单证时,只允许一张一张地删除!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('锁定');
  if Kdx=-1 then exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then vv:=False;
  Lock:=VarasType(vv,varBoolean);
  if Lock then Begin
    MessageConfirmation('当前单证已经锁定,不允许删除!');
    Exit;
  end;

  Kdx:=View1.GetItemIndex('发票号');
  if Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then exit;
  DelNo:=VarAsType(vv,varString);

  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('信用证条款', '发票号', DELNO)) Then Begin
    MessageConfirmation('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  w := Application.MessageBox(PansiChar('是否删除当前单证数据?[' + DelNo + ']'), pchar(Caption), MB_YESNO + MB_ICONQUESTION);
  If w = idYes Then Begin
    ListTbl.AfterScroll:=nil;
    Qry := TAdoQuery.Create(Self);
    Try
      Try
        Qry.Connection := SvData.ADOC;
        Qry.SQL.Text := '删除单张单证 ''' + DelNo + '''';
        Qry.ExecSQL;
        ListTbl.Delete;
        MessageConfirmation('单证[' + DelNo + ']已经删除!');
      Except
        Raise;
      End;
    Finally
      Qry.Free;
    End;
  End;
end;

procedure TFrmBillEdtMng.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmBillEdtMng.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmBillEdtMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx1,Kdx2:Integer;
  chZT,str:string;
  skRQ:TDateTime;
begin
  Kdx1:=View1.GetItemIndex('出货状态');
  Kdx2:=View1.GetItemIndex('预计收款日期');
  if (Kdx1<>-1) and (AViewInfo.Item.Index=Kdx1) then begin   //如果是“出货状态”这一列
    chZT := VarToStrDef(AViewInfo.GridRecord.Values[Kdx1],'');
    if SameText('已出货',chZT)=True then Begin
      ACanvas.Brush.Color := clLime;
    End else
    if (Kdx2<>-1) then begin
      str := VarToStrDef(AViewInfo.GridRecord.Values[Kdx2],'');
      if str>'' then begin
        skRQ := VarToDateTime(AViewInfo.GridRecord.Values[Kdx2]);
        if Date>skRQ then begin  //收款日期已过，还是未出货状态，有问题
          ACanvas.Brush.Color := clRed;    //红色警示
        end;
      end;
    end;
  end;
end;

procedure TFrmBillEdtMng.View1CustomDrawIndicatorCell(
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

procedure TFrmBillEdtMng.LoadGridStyleMnuClick(Sender: TObject);
begin
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmBillEdtMng.MnuhasOutClick(Sender: TObject);
Var
  Kdx,Idx:Integer;
  thisFPH,FPH,FPHS: String;
  Qry: TAdoQuery;
Begin

  if View1.Controller.SelectedRowCount<1 then Begin
    MessageConfirmation('要设置出货状态，请至少选择一行以上记录!');
    Exit;
  end;

  Kdx:=View1.GetItemIndex('发票号');
  if Kdx=-1 then Exit;

  if MessageYesCancel('确认设置为【已出货】状态吗？')<>mrYes then Exit;

  thisFPH := GetSS(ListTbl,'发票号');
  FPHS:='';
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    FPH := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if FPH='' then Continue;
    if FPHS<>'' then FPHS := FPHS+',';
    FPHS := FPHS + AddYH(FPH);
  end;
  if FPHS='' then Exit;
  FPHS := '('+FPHS+')';

  View1.BeginUpdate;
  Qry := CreateAdoQ();
  Try
    Try
      Qry.SQL.Text := 'UPDATE 信用证条款 SET 出货状态=''已出货'' WHERE 发票号 IN '+ FPHS ;
      Qry.ExecSQL;
      if ListTbl.Active then ListTbl.Close;
      ListTbl.Open;
      if ListTbl.Locate('发票号',ThisFPH,[])=False then ListTbl.First;     
      MessageConfirmation('恭喜，状态变更数据已成功!');
    Except
      Raise;
    End;
  Finally
    View1.EndUpdate;
    Qry.Free;
  End;

end;

procedure TFrmBillEdtMng.MnuNoOutClick(Sender: TObject);
Var
  Kdx,Idx:Integer;
  thisFPH,FPH,FPHS: String;
  Qry: TAdoQuery;
Begin

  if View1.Controller.SelectedRowCount<1 then Begin
    MessageConfirmation('要设置出货状态，请至少选择一行以上记录!');
    Exit;
  end;

  Kdx:=View1.GetItemIndex('发票号');
  if Kdx=-1 then Exit;

  if MessageYesCancel('确认设置为【未出货】状态吗？')<>mrYes then Exit;

  thisFPH := GetSS(ListTbl,'发票号');
  FPHS:='';
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    FPH := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if FPH='' then Continue;
    if FPHS<>'' then FPHS := FPHS+',';
    FPHS := FPHS + AddYH(FPH);
  end;
  if FPHS='' then Exit;
  FPHS := '('+FPHS+')';

  View1.BeginUpdate;
  Qry := CreateAdoQ();
  Try
    Try
      Qry.SQL.Text := 'UPDATE 信用证条款 SET 出货状态=''未出货'' WHERE 发票号 IN '+ FPHS ;
      Qry.ExecSQL;
      if ListTbl.Active then ListTbl.Close;
      ListTbl.Open;
      if ListTbl.Locate('发票号',ThisFPH,[])=False then ListTbl.First;     
      MessageConfirmation('恭喜，状态变更数据已成功!');
    Except
      Raise;
    End;
  Finally
    View1.EndUpdate;
    Qry.Free;
  End;

end;

procedure TFrmBillEdtMng.WxcxTabMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Kdx:Integer;
  sNo:string;
begin
  Kdx:=(Sender as TcxTabControl).TabIndex;
  if Kdx=-1 then Exit;
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    sNo:=(Sender as TcxTabControl).Tabs[Kdx].Caption;
    if Pos('无[',sNo)>0 then Exit;
    OpenWxht(sNo,nil,btReadOnly);
  end;
end;

procedure TFrmBillEdtMng.NxcxTabMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Kdx:Integer;
  sNo:string;
begin
  Kdx:=(Sender as TcxTabControl).TabIndex;
  if Kdx=-1 then Exit;
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    sNo:=(Sender as TcxTabControl).Tabs[Kdx].Caption;
    if Pos('无[',sNo)>0 then Exit;
    OpenNXHT(sNo,nil,True);
  end;
end;

procedure TFrmBillEdtMng.SKcxTabMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Kdx:Integer;
  sNo:string;
begin
  Kdx:=(Sender as TcxTabControl).TabIndex;
  if Kdx=-1 then Exit;
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    sNo:=(Sender as TcxTabControl).Tabs[Kdx].Caption;
    if Pos('无[',sNo)>0 then Exit;
     OpenInMoney(sNo, nil, btReadOnly);
  end;
end;

procedure TFrmBillEdtMng.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  RegisterFormClass;  //在数据库中注册窗体类和窗口标题
  cxTab1.TabIndex := 0 ;
  InitTree; //刷新树
  Timer2.Enabled:=True;
//  OpenAllData; //打开所有的数据
end;

procedure TFrmBillEdtMng.Timer2Timer(Sender: TObject);
begin
  Timer2.Enabled:=False;
  OpenAllData;
end;

procedure TFrmBillEdtMng.DisGridSort;  //删除表格的排序
var
  Idx:Integer;
begin
  With View1 do begin
    For Idx:=0 to View1.ColumnCount-1 do begin
      if View1.Columns[Idx].SortOrder<>soNone then begin
        View1.Columns[Idx].SortOrder:=soNone;
      end;
    end;
  end;
end;

End.

