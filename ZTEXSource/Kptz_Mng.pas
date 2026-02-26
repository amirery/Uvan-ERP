Unit Kptz_Mng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh,Values, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxMRUEdit,
  cxTextEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, ADODB,
  cxSplitter, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl, cxCheckBox,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxBlobEdit, cxContainer,
  cxMaskEdit, cxCalendar, DateUtils, Base_Frm;

Type
  TFrmKptzMng = Class(TFrmBase)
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
    ZjlSpBtn: TBitBtn;
    ExtBtn: TBitBtn;
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGridPopup: TcxGridPopupMenu;
    Bevel2: TBevel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Label1: TLabel;
    JlSpBtn: TBitBtn;
    View1KPTZH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1GCMC: TcxGridDBColumn;
    View1FPH: TcxGridDBColumn;
    View1SFYFGHK: TcxGridDBColumn;
    View1SFYSH: TcxGridDBColumn;
    View1YWY: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1XSP: TcxGridDBColumn;
    View1JLSP: TcxGridDBColumn;
    View1JLQM: TcxGridDBColumn;
    View1ZJLSP: TcxGridDBColumn;
    View1ZJLQM: TcxGridDBColumn;
    View1SD: TcxGridDBColumn;
    View1KPZJE: TcxGridDBColumn;
    View1KPCE: TcxGridDBColumn;
    View1KKZJE: TcxGridDBColumn;
    View1FKZJE: TcxGridDBColumn;
    View1YFZK: TcxGridDBColumn;
    View1SHCE: TcxGridDBColumn;
    View1CLWC: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1ZZSFPH: TcxGridDBColumn;
    View1FPJE: TcxGridDBColumn;
    View1KPRQ: TcxGridDBColumn;
    View1PZH: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    View1SM: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    Level2: TcxGridLevel;
    spl1: TSplitter;
    qryYSDJ: TADOQuery;
    dsYSDJ: TDataSource;
    tmr1: TTimer;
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
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FormDestroy(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure cxDateEdit1PropertiesChange(Sender: TObject);
    procedure JlSpBtnClick(Sender: TObject);
    procedure ZjlSpBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure ListTblBeforeClose(DataSet: TDataSet);
    procedure ListTblAfterOpen(DataSet: TDataSet);
    procedure tmr1Timer(Sender: TObject);
    procedure ListTblAfterClose(DataSet: TDataSet);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型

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
    procedure MyListTblAfterScroll(DataSet: TDataSet);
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
  FrmKptzMng: TFrmKptzMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, PreviewForm, Get_Cond,
  Sel_Tbl , Wait, Kptz_Edit;

{$R *.dfm}

Procedure TFrmKptzMng.FormCreate(Sender: TObject);
Begin
  //在timer事件中运行
End;

function TFrmKptzMng.SetViewCond:String;   //定义列表查询范围的条件
var
  Cond:String;
begin
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: Cond := Cond+' ((部门名称=' + AddYH(PBmmc) + ')';
    2: Cond := Cond+' ((业务员名称=' + AddYH(PUserName) + ')';
    else
      Cond := '((1=1)';
  End;
  Cond:=Cond+' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )';
  Cond:=Cond+' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )';
  Cond:=Cond+' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 )';
  cond:=Cond+')';
  if YearOf(cxDateEdit1.Date)>1910 then begin
    Cond:=Cond+' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+')';
  end;
  if YearOf(cxDateEdit2.Date)>1910 then begin
    Cond:=Cond+' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')';
  end;
  Cond := AddKhJcLimitCond(Cond,'工厂简称');   //加入限制客户简称的限制条件
  Result:=Cond;
End;

procedure TFrmKptzMng.tmr1Timer(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  tmr1.Enabled:=False;
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  KeyTbl:='开票通知';
  KeyTblMx := '开票通知明细';
  KeyFld:='开票通知号';
  KeyRqFld:='日期';

  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  SelFlds := Get_Prop(KeyTbl+'管理列表字段', SelFlds);
  SelFlds := '开票通知号,日期,工厂简称,工厂名称,发票号,是否已付过货款,是否已收汇,'+
    '业务员,制单员,需审批,经理审批,经理签名,总经理审批,总经理签名,锁定,处理完成,开票总金额,'+
    '开票差额,扣款总金额,付款总金额,应付帐款,收汇差额';
  FSelSQL := 'Select ' + SelFlds + ' From '+KeyTbl; //列表字段的代码
  View1.CustRestoreFromIni();
  View2.CustRestoreFromIni();
  
  Caption := KeyTbl;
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
  JlSpBtn.Enabled := (Pos(UpperCase('AllowKPTZJLSP'),UpperCase(Pmenu))>0)
    or SameText('AllMenu',PMenu) ;
  ZjlSpBtn.Enabled := (Pos(UpperCase('AllowKPTZZJLSP'),UpperCase(Pmenu))>0)
    or SameText('AllMenu',PMenu) ;

end;

Procedure TFrmKptzMng.InitTree; //刷新树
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
    Vst.FullExpand();
    Vst.Selected[Fd] := True;
    Vst.FocusedNode := Fd;
  End;
End;

Procedure TFrmKptzMng.InitTreeByBm; //按部门分组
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
    OldBm := '';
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

Procedure TFrmKptzMng.InitTreeByGb; //按国别分组
Begin

End;

Procedure TFrmKptzMng.InitTreeByGys; //按客户简称分组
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
    Vst.Header.Columns[0].Text := '工厂名称';
    Qry.SQL.Text := 'Select DISTINCT 工厂名称 From '+KeyTbl;
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 工厂名称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
    While Not Qry.Eof Do Begin
      Gys := Trim(Qry.FieldByName('工厂名称').AsString);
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

Procedure TFrmKptzMng.InitTreeByYea; //按年月分组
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

procedure TFrmKptzMng.JlSpBtnClick(Sender: TObject);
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
  ShowWait('正在打开数据,请等待...');
  OpenKptz(OpenBH,1,ListTbl);
  FreeWait;
end;

procedure TFrmKptzMng.ListTblAfterClose(DataSet: TDataSet);
begin
  ListTbl.AfterScroll:=nil;
end;

procedure TFrmKptzMng.ListTblAfterOpen(DataSet: TDataSet);
begin
  ListTbl.AfterScroll := MyListTblAfterScroll;
  MyListTblAfterScroll(DataSet);
end;

procedure TFrmKptzMng.ListTblBeforeClose(DataSet: TDataSet);
begin
  ListTbl.AfterScroll:=nil;
end;

Procedure TFrmKptzMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmKptzMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', KeyTbl+'管理列表', IntToStr(FTyp), '');
  InitTree;
End;

Procedure TFrmKptzMng.VstGetText(Sender: TBaseVirtualTree;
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

Procedure TFrmKptzMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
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

Procedure TFrmKptzMng.VstHeaderClick(Sender: TVTHeader;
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

procedure TFrmKptzMng.ZjlSpBtnClick(Sender: TObject);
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
  ShowWait('正在打开数据,请等待...');
  OpenKptz(OpenBH,2,ListTbl);
  FreeWait;
end;

Procedure TFrmKptzMng.OpenAllData; //打开所有的数据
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
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmKptzMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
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

Procedure TFrmKptzMng.OpenGbData(Gb: String); //打开国别数据
begin
End;

Procedure TFrmKptzMng.OpenGysData(Gys: String); //打开供应商数据
Var
  Cond: String;
Begin
  Gys := Trim(Gys);
  Cond := SetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  Cond := Cond + ' and (ISNULL(工厂名称,'''')=' + AddYH(Gys) + ')';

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

Procedure TFrmKptzMng.OpenYeaData(Yea, Mon: String); //打开年度数据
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

Procedure TFrmKptzMng.VstChange(Sender: TBaseVirtualTree;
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

Procedure TFrmKptzMng.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
  View2.CustSaveToIni();
End;

procedure TFrmKptzMng.DelBtnClick(Sender: TObject);
var
  Kdx,Idx,unCnt:Integer;
  BH,DelList,Warns:string;
  vv:Variant;
  Qry:TADOQuery;
begin
  If Not ListTbl.Active Then Exit;
  if IsAdmin = False then begin
    MessageDlg('您不是系统管理员,无权删除数据!', mtWarning,[mbOK], 0);
    Abort;
    Exit;
  end;
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要删除单据,请先选择数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex(KeyFld);
  If Kdx=-1 then Exit;
  DelList:='';
  unCnt:=0;
  for Idx:=0 to View1.DataController.Controller.SelectedRecordCount-1 do begin
    vv:=View1.DataController.Controller.SelectedRecords[Idx].Values[Kdx];
    if VarType(vv) in [varNull,varEmpty] Then Continue ;
    BH:=VarAsType(vv,varString);
    If (Get_Prop('打印过的数据必须管理员删除','是')='是') And
      (GetHasPrint(KeyTbl,KeyFld,BH)) Then Begin
        Inc(unCnt);
        Continue;   //不能删除已经打印的数据
    End;
    If DelList<>'' Then DelList := DelList+',';
    DelList := DelList+AddYH(BH);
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

procedure TFrmKptzMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmKptzMng.AddBtnClick(Sender: TObject);
begin
  ShowWait('正在打开数据,请等待...');
  OpenKptz('',0,ListTbl);
  FreeWait;
end;

procedure TFrmKptzMng.EdtBtnClick(Sender: TObject);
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
  ShowWait('正在打开数据,请等待...');
  OpenKptz(OpenBH,0,ListTbl);
  FreeWait;
end;

procedure TFrmKptzMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxCLWC:Integer;
  isCLWC:Boolean;
begin
  KdxCLWC:=View1.GetItemIndex('处理完成');
  if KdxCLWC=-1 then Exit;
  isCLWC:=VariantAsBoolean(AViewInfo.GridRecord.Values[KdxCLWC]);
  if isCLWC=False then begin
    ACanvas.Brush.Color:=clLime;
  end;
end;

procedure TFrmKptzMng.View1DblClick(Sender: TObject);
begin
  If Assigned(EdtBtn.OnClick) Then
    EdtBtn.Click ; 
end;

procedure TFrmKptzMng.cxDateEdit1PropertiesChange(Sender: TObject);
begin
  InitTree; //刷新树
end;


procedure TFrmKptzMng.MyListTblAfterScroll(DataSet: TDataSet);
var
  vKPTZH,tranSQL:string;
begin
  vKPTZH:=Trim(DataSet.FieldByName('开票通知号').AsString);
  tranSQL:='开票通知号='+addYH(vKPTZH);
  ReplaceSQLSet(qryYSDJ,tranSQL);
  try
    qryYSDJ.Open;
  except
    CopyTo(qryYSDJ.SQL.Text);
    ShowADOCError();
  end;
end;

End.

