Unit KhGCXJDMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh,Values, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxMRUEdit,
  cxTextEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, ADODB,
  cxSplitter, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl, cxCheckBox,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxBlobEdit, cxCalendar, cxImage,
  fcButton, fcImgBtn, fcShapeBtn, fcClearPanel, fcButtonGroup, cxPC, siComp,
  siLngLnk;

Type
  TFrmKhGCXJDMng = Class(TForm)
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
    EdtBtn: TBitBtn;
    ExtBtn: TBitBtn;
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGridPopup: TcxGridPopupMenu;
    View1ZJDH: TcxGridDBColumn;
    View1ZJRQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    Panel1: TPanel;
    AutoPanel5: TAutoPanel;
    StaticText1: TStaticText;
    View1SFWC: TcxGridDBColumn;
    View1YQZJS: TcxGridDBColumn;
    View1WCS: TcxGridDBColumn;
    NoBtn: TSpeedButton;
    OkBtn: TSpeedButton;
    SpeedButton1: TSpeedButton;
    cxTab1: TcxTabControl;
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
    procedure ExtBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure ListTblAfterOpen(DataSet: TDataSet);
    procedure NoBtnClick(Sender: TObject);
    procedure ListTblBeforeOpen(DataSet: TDataSet);
    procedure cxTab1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型
    FOkTyp:Integer; //区分是否完成 1:未完成;2:已完成;0:不区分

    function GetViewCond(addWhere:Boolean=False):String;   //定义列表查询范围的条件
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

    Procedure ListAfterScroll(DataSet: TDataSet);
    Procedure FreshGcXJList(KhXjdh: String); //刷新客户询价相关询价单列表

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
  FrmKhGCXJDMng: TFrmKhGCXJDMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, PreviewForm, Get_Cond,
  Sel_Tbl , Wait, XJD_KH, XJD_GC, GcXJQR;

{$R *.dfm}

Procedure TFrmKhGCXJDMng.FormCreate(Sender: TObject);
Begin
  FOkTyp:=1; //区分是否完成 1:未完成;2:已完成;0:不区分
  KeyTbl:='客户询价单';
  KeyTblMx := '客户询价单明细';
  KeyFld:='询价单号';
  KeyRqFld:='询价日期';
  SelFlds := '询价单号 as 客户询价单号,询价日期,客户简称,业务员名称,是否完成,总记录数 as 要求询价数,完成数';

  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
//  SelFlds := Get_Prop(KeyTbl+'管理列表2字段', SelFlds);
  FSelSQL := 'Select ' + SelFlds + ' From '+KeyTbl; //列表字段的代码
  View1.CustRestoreFromIni();
End;

function TFrmKhGCXJDMng.GetViewCond(addWhere:Boolean):String;   //定义列表查询范围的条件
var
  KeyRqFld,MainTblName:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin
  KeyRqFld:='询价日期';
  MainTblName := '客户询价单';

  GetFormEdtViewMans(Self,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象

  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  try
    //加入查看权限
    if (IsManager=False) and (MyPos('所有人员',ReadMans,';')=0) then begin
      CondList.Add(' and ((CHARINDEX('';''+业务员名称+'';'','+ AddYH(ReadMans)+')>0 )');
      if TblExistFld(MainTblName,'录入员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+录入员+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      if TblExistFld(MainTblName,'制单员名称')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+制单员名称+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      if TblExistFld(MainTblName,'操作员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+操作员+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      CondList.Add(')');
    end;
    //加入是否提交
    if TblExistFld(MainTblName,'提交')=True then begin
      if IsManager=False then begin
//        CondList.Add(' and (isnull(提交,0)=1 or 业务员名称='+addYH(PuserName)+')');
      end;
    end;
    //加入是否完成
    if TblExistFld(MainTblName,'是否完成')=True then begin
      case FOkTyp of //区分是否完成 1:未完成;2:已完成;0:不区分
        1: CondList.Add(' and (IsNULL(是否完成,0)=0)');
        2: CondList.Add(' and (IsNULL(是否完成,0)=1)');
      end;

    end;
//    if YearOf(cxDateEdit1.Date)>1910 then begin
//      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+')');
//    end;
//    if YearOf(cxDateEdit2.Date)>1910 then begin
//      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')');
//    end;
    If addWhere Then CondList.Insert(0,'Where ');
    Result := CondList.Text;
  finally
    CondList.Free;
  end;
End;

Procedure TFrmKhGCXJDMng.InitTree; //刷新树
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

Procedure TFrmKhGCXJDMng.InitTreeByBm; //按部门分组
Var
  Qry: TAdoQuery;
  Cond, OldBm, Bm, Yh: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;   //定义列表查询范围的条件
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

Procedure TFrmKhGCXJDMng.InitTreeByGb; //按国别分组
Var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;   //定义列表查询范围的条件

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

Procedure TFrmKhGCXJDMng.InitTreeByGys; //按客户简称分组
Var
  Qry: TAdoQuery;
  Cond, Gys: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;   //定义列表查询范围的条件

  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '客户简称';
    Qry.SQL.Text := 'Select DISTINCT 客户简称 From '+KeyTbl;
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 客户简称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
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

Procedure TFrmKhGCXJDMng.InitTreeByYea; //按年月分组
Var
  Qry: TAdoQuery;
  Cond, OldYea, Yea, Mon: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;   //定义列表查询范围的条件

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

Procedure TFrmKhGCXJDMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmKhGCXJDMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', KeyTbl+'管理列表2', IntToStr(FTyp), '');
  InitTree;
End;

Procedure TFrmKhGCXJDMng.VstGetText(Sender: TBaseVirtualTree;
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

Procedure TFrmKhGCXJDMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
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

Procedure TFrmKhGCXJDMng.VstHeaderClick(Sender: TVTHeader;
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

Procedure TFrmKhGCXJDMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  Caption := KeyTbl;
  SaveTag := StrtoIntDef(GetIniDef('配置', KeyTbl+'管理列表2', '', '1'), 1);
  If Not SaveTag In [1..4] Then SaveTag := 1;
  FTyp := SaveTag;
  Case Ftyp Of
    1: BmBtn.Down := True;
    2: GbBtn.Down := True;
    3: GysBtn.Down := True;
    4: YeaBtn.Down := True;
  End;
  InitTree; //刷新树
//  AddBtn.Enabled := AllowNew; //允许点击新建按钮
//  EdtBtn.Enabled := AllowEdit; //允许点击编辑按钮
//  DelBtn.Enabled := AllowDel; //允许点击删除按钮
//  PrnBtn.Enabled := AllowPrn; //允许点击打印按钮
End;

Procedure TFrmKhGCXJDMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := GetViewCond;   //定义列表查询范围的条件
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

Procedure TFrmKhGCXJDMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
Var
  Cond: String;
Begin
  BmMc := Trim(BmMC);
  YhMc := Trim(YhMc);
  Cond := GetViewCond;   //定义列表查询范围的条件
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

Procedure TFrmKhGCXJDMng.OpenGbData(Gb: String); //打开国别数据
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := GetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  Cond := Cond + ' and (ISNULL(国别,'''')=' + AddYH(Gb) + ')';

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

Procedure TFrmKhGCXJDMng.OpenGysData(Gys: String); //打开供应商数据
Var
  Cond: String;
Begin
  Gys := Trim(Gys);
  Cond := GetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  Cond := Cond + ' and (ISNULL(客户简称,'''')=' + AddYH(Gys) + ')';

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

Procedure TFrmKhGCXJDMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := GetViewCond;   //定义列表查询范围的条件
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

Procedure TFrmKhGCXJDMng.VstChange(Sender: TBaseVirtualTree;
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

Procedure TFrmKhGCXJDMng.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

procedure TFrmKhGCXJDMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmKhGCXJDMng.EdtBtnClick(Sender: TObject);
var
  Kdx:Integer;
  OpenBH:string;
  vv:Variant;
begin
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要编辑单据,请先选择一行数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('客户询价单号');
  If Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if VarType(vv) in [varNull,varEmpty] Then Exit;
  OpenBH := VarAsType(vv,varString);
  ShowWait('正在打开数据,请等待...');
  OpenGcXjQR(OpenBH,ListTbl);
  FreeWait;
end;

procedure TFrmKhGCXJDMng.View1DblClick(Sender: TObject);
begin
  If Assigned(EdtBtn.OnClick) Then
    EdtBtn.Click ;
end;

Procedure TFrmKhGCXJDMng.ListAfterScroll(DataSet: TDataSet);
Var
  KhXjdh: String;
Begin
  If ListTbl.Active = False Then Exit;
  KhXjdh := Trim(ListTbl.FieldByname('客户询价单号').AsString);
  FreshGcXJList(KhXjdh);
End;

Procedure TFrmKhGCXJDMng.FreshGcXJList(KhXjdh: String); //刷新客户询价相关询价单列表
Var
  GCXjdh: String;
  Cnt: Integer;
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select Distinct 询价单号,询价日期,客户简称,业务员名称 From 工厂询价单';
    Qry.SQL.Add('Where 客户询价单号=''' + KhXjdh + '''');
    Qry.Open;
    Cnt := Qry.RecordCount;
    cxTab1.Tabs.Clear;
    Qry.First;
    While Not Qry.Eof Do Begin
      GCXjdh := Trim(Qry.FieldByName('询价单号').AsString);
      cxTab1.Tabs.Add(GCXjdh);
      Qry.Next;
    End;
    Qry.Close;
    If Cnt = 0 Then Begin
      cxTab1.Tabs.Add('<无>');
    End;
  Finally
    Qry.Free;
  End;
End;


procedure TFrmKhGCXJDMng.ListTblAfterOpen(DataSet: TDataSet);
begin
  ListAfterScroll(ListTbl);
  ListTbl.AfterScroll := ListAfterScroll;
end;

procedure TFrmKhGCXJDMng.NoBtnClick(Sender: TObject);
begin
  FOkTyp :=(Sender as TSpeedButton).Tag;  //区分是否完成 1:未完成;2:已完成;0:不区分
  Vst.OnChange(Vst,Vst.FocusedNode);
end;

procedure TFrmKhGCXJDMng.ListTblBeforeOpen(DataSet: TDataSet);
begin
  ListTbl.AfterScroll := nil;
end;

procedure TFrmKhGCXJDMng.cxTab1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Kdx:Integer;
  sNo:string;
begin
  Kdx:=(Sender as TcxTabControl).TabIndex;
  if Kdx=-1 then Exit;
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    sNo:=(Sender as TcxTabControl).Tabs[Kdx].Caption;
    if Pos('无',sNo)>0 then Exit;
    OpenGcXJD(sNo,nil,True);
  end;
end;

End.

