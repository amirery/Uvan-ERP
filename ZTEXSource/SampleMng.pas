Unit SampleMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, RM_dset, RM_dbset, DB, ADODB, cxControls,
  cxSplitter, ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl,
  fcButton, fcImgBtn, fcShapeBtn, fcClearPanel, fcButtonGroup, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxMRUEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, cxBlobEdit,
  cxTextEdit, cxImage, Values, cxCheckBox, cxContainer, cxMaskEdit,
  cxCalendar, DateUtils, Base_Frm;

Type
  TFrmSampleMng = Class(TFrmBase)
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
    SampList: TADOQuery;
    SampLists: TDataSource;
    RxLabel2: TRxLabel;
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1YPDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1YJGS: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHLXR: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1LRY: TcxGridDBColumn;
    View1MS: TcxGridDBColumn;
    PostInfo: TADOQuery;
    PostInfos: TDataSource;
    RMPostInfo: TRMDBDataSet;
    PostMx: TADOQuery;
    PostMxs: TDataSource;
    RMPostMx: TRMDBDataSet;
    View1LOCK: TcxGridDBColumn;
    EditPanel: TAutoPanel;
    AddBtn: TBitBtn;
    EdtBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrnBtn: TBitBtn;
    ExtBtn: TBitBtn;
    AutoPanel6: TAutoPanel;
    AllBtn: TSpeedButton;
    OutBtn: TSpeedButton;
    InBtn: TSpeedButton;
    QsPnl: TAutoPanel;
    LockBtn: TBitBtn;
    UnLockBtn: TBitBtn;
    BitBtn1: TBitBtn;
    Bevel2: TBevel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    View1KDDH: TcxGridDBColumn;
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
    procedure AllBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure AddBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure LockBtnClick(Sender: TObject);
    procedure UnLockBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型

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

    Function OpenOneData(aOpenNo:string):Boolean ;  //打开数据
  Public
    { Public declarations }
    FSta:TPutState;
    FRSta:TRunState;   //当前的运行状态是编辑还是签审
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

Var
  FrmSampleMng: TFrmSampleMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, WxHt, PreviewForm, Get_Cond,
  Sel_Tbl, Trade_GN, Sample, Sel_SmpType;

{$R *.dfm}

function TFrmSampleMng.GetViewCond(addWhere:Boolean):String;   //定义列表查询范围的条件
var
  KeyRqFld,MainTblName:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin
  KeyRqFld:='日期';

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
//    if TblExistFld(MainTblName,'提交')=True then begin
//      if IsManager=False then begin
//        CondList.Add(' and (isnull(提交,0)=1 or 业务员名称='+addYH(PuserName)+')');
//      end;
//    end;
    //加入是否完成
//    if TblExistFld(MainTblName,'完成')=True then begin
//      case FShowType of
//        0: CondList.Add(' and isnull(完成,0)=0');
//        1: CondList.Add(' and isnull(完成,0)=1');
//      end;
//    end;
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
End;

Procedure TFrmSampleMng.InitTree; //刷新树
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

Procedure TFrmSampleMng.InitTreeByBm; //按部门分组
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
    Qry.SQL.Text := 'Select DISTINCT 部门名称,业务员名称 From 样品表';
    Qry.SQL.Add('Where '+Cond);
    Qry.SQL.Add('Order By 部门名称,业务员名称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有记录';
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

Procedure TFrmSampleMng.InitTreeByGb; //按国别分组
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
    Qry.SQL.Text := 'Select DISTINCT 国别 From 样品表';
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

Procedure TFrmSampleMng.InitTreeByGys; //按客户简称分组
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
    Qry.SQL.Text := 'Select DISTINCT 客户简称 From 样品表';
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

Procedure TFrmSampleMng.InitTreeByYea; //按年月分组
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
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),日期,112) As 年,SUBSTRING(Convert(VarChar(6),日期,112),5,2) As 月 From 样品表';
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

Procedure TFrmSampleMng.FormCreate(Sender: TObject);
Var
  FldS: String;
Begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  FRSta:=rsEdit;
  FSta:=psAuto;
  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  Flds := Get_Prop('样品表管理列表字段', '样品单号,日期,货物类型,邮寄公司,邮寄单号,客户简称,客户联系人,国别,部门名称,业务员名称,录入员,描述,ISNULL(锁定,0) as 锁定');
  FSelSQL := 'Select ' + Flds + ' From 样品表'; //列表字段的代码
  View1.CustRestoreFromIni();
End;

Procedure TFrmSampleMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmSampleMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', '样品管理列表', IntToStr(FTyp), '');
  InitTree;
End;

Procedure TFrmSampleMng.VstGetText(Sender: TBaseVirtualTree;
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

Procedure TFrmSampleMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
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

Procedure TFrmSampleMng.VstHeaderClick(Sender: TVTHeader;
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

Procedure TFrmSampleMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  EditPanel.Visible := FRSta=rsEdit;
  QsPnl.Visible := FRSta=rsQs;
  EditPanel.Align := alNone;
  QsPnl.Align := alNone;
  if EditPanel.Visible then
    EditPanel.Align := alClient;
  if QsPnl.Visible then
    QsPnl.Align := alClient;

  SaveTag := StrtoIntDef(GetIniDef('配置', '样品管理列表', '', '1'), 1);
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
  PrnBtn.Enabled := AllowPrn; //允许点击打印按钮
End;

Procedure TFrmSampleMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := GetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If SampList.Active Then SampList.Close;
  SampList.SQL.Clear;
  SampList.SQL.Text := FSelSQL; //列表字段的代码
  SampList.SQL.add(Cond);
  case FSta of
    psAuto:;
    psOut: begin
             SampList.SQL.add(' and (类型='+AddYH('寄样')+')');
           end;
    psIn:  begin
             SampList.SQL.add(' and (类型<>'+AddYH('寄样')+')');
           end;
  End;
  SampList.SQL.Add('Order By 样品单号 DESC');
  Try
    SampList.Open;
  Except
    Copyto(SampList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmSampleMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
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

  If SampList.Active Then SampList.Close;
  SampList.SQL.Clear;
  SampList.SQL.Text := FSelSQL;
  SampList.SQL.add(Cond);
  case FSta of
    psAuto:;
    psOut: begin
             SampList.SQL.add(' and (类型='+AddYH('寄样')+')');
           end;
    psIn:  begin
             SampList.SQL.add(' and (类型<>'+AddYH('寄样')+')');
           end;
  End;
  SampList.SQL.Add('Order By 样品单号');
  Try
    SampList.Open;
  Except
    Copyto(SampList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmSampleMng.OpenGbData(Gb: String); //打开国别数据
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := GetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If Gb <> '' Then Begin
    Cond := Cond + ' and (国别=' + AddYH(Gb) + ')';
  End;

  If SampList.Active Then SampList.Close;
  SampList.SQL.Clear;
  SampList.SQL.Text := FSelSQL; //列表字段的代码
  SampList.SQL.add(Cond);
  case FSta of
    psAuto:;
    psOut: begin
             SampList.SQL.add(' and (类型='+AddYH('寄样')+')');
           end;
    psIn:  begin
             SampList.SQL.add(' and (类型<>'+AddYH('寄样')+')');
           end;
  End;
  SampList.SQL.Add('Order By 样品单号');
  Try
    SampList.Open;
  Except
    Copyto(SampList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmSampleMng.OpenGysData(Gys: String); //打开供应商数据
Var
  Cond: String;
Begin
  Gys := Trim(Gys);
  Cond := GetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If Gys <> '' Then Begin
    Cond := Cond + ' and (客户简称=' + AddYH(Gys) + ')';
  End;

  If SampList.Active Then SampList.Close;
  SampList.SQL.Clear;
  SampList.SQL.Text := FSelSQL; //列表字段的代码
  SampList.SQL.add(Cond);
  case FSta of
    psAuto:;
    psOut: begin
             SampList.SQL.add(' and (类型='+AddYH('寄样')+')');
           end;
    psIn:  begin
             SampList.SQL.add(' and (类型<>'+AddYH('寄样')+')');
           end;
  End;
  SampList.SQL.Add('Order By 样品单号');
  Try
    SampList.Open;
  Except
    Copyto(SampList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmSampleMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := GetViewCond;   //定义列表查询范围的条件
  Cond:='Where '+Cond;
  If Yea <> '' Then Begin
    Cond := Cond + ' and (Convert(varchar(4),日期,112)='+AddYH(Yea)+')';
  End;
  If Mon <> '' Then Begin
    Cond := Cond + ' and (Convert(varchar(6),日期,112)='+AddYH(Yea+Mon)+')';
  End;

  If SampList.Active Then SampList.Close;
  SampList.SQL.Clear;
  SampList.SQL.Text := FSelSQL; //列表字段的代码
  SampList.SQL.add(Cond);
  case FSta of
    psAuto:;
    psOut: begin
             SampList.SQL.add(' and (类型='+AddYH('寄样')+')');
           end;
    psIn:  begin
             SampList.SQL.add(' and (类型<>'+AddYH('寄样')+')');
           end;
  End;
  SampList.SQL.Add('Order By 样品单号');
  Try
    SampList.Open;
  Except
    Copyto(SampList.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmSampleMng.VstChange(Sender: TBaseVirtualTree;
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

Procedure TFrmSampleMng.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

procedure TFrmSampleMng.AllBtnClick(Sender: TObject);
begin
  case (Sender as TSpeedButton).Tag Of
    0: FSta:=psAuto;
    1: FSta:=psOut;
    2: FSta:=psIn;
  End;
  If Assigned(Vst.FocusedNode) Then begin
    Vst.OnChange(Vst,Vst.FocusedNode);
  end;
end;

procedure TFrmSampleMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx: Integer;
  Lx:String;
  vv: Variant;
begin
  Kdx:=View1.GetItemIndex('类型');
  If Kdx=-1 Then Exit;
  If Kdx<>AViewInfo.Item.Index Then Exit;
  vv:=AViewInfo.Value ;
  If VarType(vv) in [varNull,varEmpty] Then Exit;
  Lx:=Trim(VarAsType(vV,varString));
  If Lx<>'寄样' Then begin
    ACanvas.Brush.Color := clRed ;
  end else Begin
    ACanvas.Brush.Color := clBlue ;
  end;
end;

procedure TFrmSampleMng.AddBtnClick(Sender: TObject);
var
  atyp:TPutState;
begin
  atyp := FSta ;
  If FSta = psAuto Then begin
    atyp := SetSmpType;   //选择新样品单的类型
    If atyp=psAuto Then Exit;
  End;
  OpenSimple('',atyp);
end;

procedure TFrmSampleMng.EdtBtnClick(Sender: TObject);
var
  Kdx:Integer;
  OpenBH:string;
  vv:Variant;
begin
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要编辑单据,请先选择一行数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('样品单号');
  If Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if VarType(vv) in [varNull,varEmpty] Then Exit;
  OpenBH := VarAsType(vv,varString);
  case FRSta of
    rsEdit: OpenSimple(OpenBH);
    rsQs: OpenSimple(OpenBH,psOut,True);
  end;
end;

procedure TFrmSampleMng.DelBtnClick(Sender: TObject);
var
  Kdx,Idx,unCnt:Integer;
  BH,DelList,Warns:string;
  vv:Variant;
  Qry:TADOQuery;
begin
  If Not SampList.Active Then Exit;
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要删除单据,请先选择数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('样品单号');
  If Kdx=-1 then Exit;
  DelList:='';
  unCnt:=0;
  for Idx:=0 to View1.DataController.Controller.SelectedRecordCount-1 do begin
    vv:=View1.DataController.Controller.SelectedRecords[Idx].Values[Kdx];
    if VarType(vv) in [varNull,varEmpty] Then Continue ;
    BH:=VarAsType(vv,varString);
    If (Get_Prop('打印过的数据必须管理员删除','是')='是') And
      (GetHasPrint('样品表','样品单号',BH)) Then Begin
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
  Qry.SQL.Text := 'Delete From 样品表';
  Qry.SQL.Add(' Where 样品单号 in '+DelList+';');
  Qry.SQL.Add(' ');
  Qry.SQL.Add('Delete From 样品明细');
  Qry.SQL.Add(' Where 样品单号 in '+DelList );

  Try
    Try
      Qry.ExecSQL;
      View1.DataController.DeleteSelection ;
      SaveDaily(Format('删除样品表[%s]!',[DelList]));
    Except
      CopyTo(Qry.SQL.Text);
      ShowMessage('删除样品表时出错,请重试!');
    End;
  Finally
    Qry.Free;
  End;
end;

function TFrmSampleMng.OpenOneData(aOpenNo:string):Boolean;  //打开数据
var
  TranSQl:string;
begin
  TranSQl:='样品单号='+ADDYH(aOpenNO);
  ReplaceSQLSet(PostInfo,TranSQL);
  ReplaceSQLSet(PostMx,TranSQL);
  try
    PostInfo.Open ;
    PostMx.Open ;
    Result:=True;
  except
    raise ;
  End;
End;

procedure TFrmSampleMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmSampleMng.PrnBtnClick(Sender: TObject);
var
  Kdx:Integer;
  OpenBH:string;
  vv:Variant;
  CaptionList, ReportList: TStrings;
  Captions, Reports, MailAddress: String;
begin
  If View1.DataController.Controller.SelectedRecordCount =0 then begin
    ShowMessage('要编辑单据,请先选择一行数据!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('样品单号');
  If Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if VarType(vv) in [varNull,varEmpty] Then Exit;
  OpenBH := VarAsType(vv,varString);
  OpenOneData(OpenBH);

  If Trim(PostInfo.FieldByName('类型').AsString)='寄样' then Begin
    Captions := Trim(GetIniDef('报表', '样品寄出-标题', '', '寄样清单;SAMPLE_INVOICE'));
    Reports := Trim(GetIniDef('报表', '样品寄出-文件', '', '寄样清单.RMF;SAMPLEINVOICE.RMF'));
  end Else begin
    Captions := Trim(GetIniDef('报表', '样品收到-标题', '', '收样清单'));
    Reports := Trim(GetIniDef('报表', '样品收到-文件', '', '收样清单.RMF'));
  end;
  CaptionList := TStringList.Create;
  ReportList := TStringList.Create;
  SetStrToList(Captions,CaptionList);
  SetStrToList(Reports, ReportList);
  MailAddress := GetFldValue('客户表', '电子邮件', '客户名称=' + AddYH(Postinfo.FieldByName('客户名称').AsString));
  ViewMoreReport(Self, CaptionList, ReportList, MailAddress, '样品表', '邮寄单号', OpenBH);
  CaptionList.Free ;
  ReportList.Free ;
end;

procedure TFrmSampleMng.LockBtnClick(Sender: TObject);
var
  Kdx,Idx:Integer;
  Recs,ss:String;
  vv:Variant;
  Qry:TADOQuery;
begin
  if View1.DataController.Controller.SelectedRecordCount=0 then begin
    ShowMessage('请先选择记录!');
  end;
  Kdx:=View1.GetItemIndex('样品单号');
  if Kdx=-1 then begin
    ShowMessage('未发现[样品单号]列,程序不能继续!');
    exit;
  end;
  if MessageDlg('您确实想对该 '+IntToStr(View1.DataController.Controller.SelectedRecordCount)+' 条单据通过审批吗?',
    mtConfirmation,[mbYes,mbCancel],0)<>MrYes then Exit;
  Recs:='';
  With View1.DataController.Controller do begin
    for Idx:=0 to SelectedRecordCount-1 Do begin
      vv:=SelectedRecords[Idx].Values[Kdx];
      if VarType(vv) in [varNULL,varEmpty] then Continue;
      if Recs<>'' then Recs:=Recs+',';
      ss:=VarAsType(vv,varString);
      Recs:=Recs+AddYH(ss);
    end;
  end;
  If Recs='' then Exit;
  Recs:='('+Recs+')';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text:='Update 样品表';
  Qry.SQL.Add('  Set 锁定=1');
  Qry.SQL.Add(' Where 样品单号 in '+Recs);
  try
    Idx:= Qry.ExecSQL;
    ShowMessage('恭喜,通过审批了['+IntToStr(Idx)+']条单据!');
  finally
    Qry.Free;
  end;
  SampList.Close;
  SampList.Open;
end;

procedure TFrmSampleMng.UnLockBtnClick(Sender: TObject);
var
  Kdx,Idx:Integer;
  Recs,ss:String;
  vv:Variant;
  Qry:TADOQuery;
begin
  if View1.DataController.Controller.SelectedRecordCount=0 then begin
    ShowMessage('请先选择记录!');
  end;
  Kdx:=View1.GetItemIndex('样品单号');
  if Kdx=-1 then begin
    ShowMessage('未发现[样品单号]列,程序不能继续!');
    exit;
  end;
  if MessageDlg('您确实想对该 '+IntToStr(View1.DataController.Controller.SelectedRecordCount)+' 条单据撤消审批吗?',
    mtConfirmation,[mbYes,mbCancel],0)<>MrYes then Exit;
  Recs:='';
  With View1.DataController.Controller do begin
    for Idx:=0 to SelectedRecordCount-1 Do begin
      vv:=SelectedRecords[Idx].Values[Kdx];
      if VarType(vv) in [varNULL,varEmpty] then Continue;
      if Recs<>'' then Recs:=Recs+',';
      ss:=VarAsType(vv,varString);
      Recs:=Recs+AddYH(ss);
    end;
  end;
  If Recs='' then Exit;
  Recs:='('+Recs+')';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text:='Update 样品表';
  Qry.SQL.Add('  Set 锁定=0');
  Qry.SQL.Add(' Where 样品单号 in '+Recs);
  try
    Idx:= Qry.ExecSQL;
    ShowMessage('恭喜,撤消审批了['+IntToStr(Idx)+']条单据!');
  finally
    Qry.Free;
  end;
  SampList.Close;
  SampList.Open;
end;

End.

