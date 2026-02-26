Unit DDHMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, RM_dset, RM_dbset, DB, ADODB, cxControls, Base_Frm,
  cxSplitter, ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl,
  fcButton, fcImgBtn, fcShapeBtn, fcClearPanel, fcButtonGroup, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxLookAndFeelPainters,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxMRUEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, cxTextEdit,
  cxBlobEdit, cxCalendar, cxCheckBox, cxPC, cxContainer, cxMaskEdit, DateUtils,
  siComp, siLngLnk, cxGridCustomPopupMenu, cxGridPopupMenu, Printers, Menus, cxGridExportLink;

Type
  TFrmDDHMng = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxSplitter1: TcxSplitter;
    TopPnl: TAutoPanel;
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
    MsgPnl: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    EdtBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExtBtn: TBitBtn;
    Bevel2: TBevel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    SpeedButton1: TSpeedButton;
    Timer1: TTimer;
    MsgPnl2: TAutoPanel;
    tmrOpenTimer: TTimer;
    siLangLinked1: TsiLangLinked;
    View1DDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1QTY: TcxGridDBColumn;
    View1MDG: TcxGridDBColumn;
    View1XDRQ: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1CQ: TcxGridDBColumn;
    View1JGDW: TcxGridDBColumn;
    View1CZRY: TcxGridDBColumn;
    AddBtn: TBitBtn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1Complete: TcxGridDBColumn;
    PrnBtn: TBitBtn;
    DataPopupMenu1: TPopupMenu;
    MnuSetOK: TMenuItem;
    MnuSetNO: TMenuItem;
    N3: TMenuItem;
    MnuOnly1: TMenuItem;
    MnuOnly2: TMenuItem;
    MnuOnly0: TMenuItem;
    N1: TMenuItem;
    MnuExportXLS: TMenuItem;
    View1DDFROM: TcxGridDBColumn;
    MnuFactOk: TMenuItem;
    MnuFactNoOK: TMenuItem;
    View1FactOk: TcxGridDBColumn;
    View1LDRY: TcxGridDBColumn;
    View1XSJE: TcxGridDBColumn;
    View1MLQK: TcxGridDBColumn;
    View1FLQK: TcxGridDBColumn;
    View1GY: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    View1YWCSL: TcxGridDBColumn;
    View1WWCSL: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    btnHZ: TBitBtn;
    View1ZDDH: TcxGridDBColumn;
    View1State: TcxGridDBColumn;
    View1YHSTAT: TcxGridDBColumn;
    BtnPlan: TBitBtn;
    View1GCWCSJ: TcxGridDBColumn;
    N2: TMenuItem;
    mnudigitDDH: TMenuItem;
    BtnCHPlan: TBitBtn;
    View1GXRQ: TcxGridDBColumn;
    HZMenu1: TPopupMenu;
    mnuBBTjb: TMenuItem;
    mnuSQHzb: TMenuItem;
    N6: TMenuItem;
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
    procedure EdtBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Timer1Timer(Sender: TObject);
    procedure tmrOpenTimerTimer(Sender: TObject);
    procedure MnuOnly1Click(Sender: TObject);
    procedure MnuSetOKClick(Sender: TObject);
    procedure MnuSetNOClick(Sender: TObject);
    procedure DataPopupMenu1Popup(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure SpeedButton1Click(Sender: TObject);
    procedure MnuExportXLSClick(Sender: TObject);
    procedure MnuFactOkClick(Sender: TObject);
    procedure MnuFactNoOKClick(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure btnHZClick(Sender: TObject);
    procedure BtnPlanClick(Sender: TObject);
    procedure mnudigitDDHClick(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure BtnCHPlanClick(Sender: TObject);
    procedure mnuSQHzbClick(Sender: TObject);
    procedure mnuBBTjbClick(Sender: TObject);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型
    FShowType:Integer;  //1:未完成,2:已完成,0:所有的
    
    function GetViewCond(addWhere:Boolean=False):string;  //设置查询条件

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
    KeyFLD:string;   //默认为“订单号”字段
    KeyRqFld:string;
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

Var
  FrmDDHMng: TFrmDDHMng;

function DDHOrderSQL():string;  //返回订单号列表的排序规则

Implementation

Uses MyPublic, Set_Color, Sv_Data, Values, Sel_Tbl , uBillInput,
     DDHSQEdit, NxHt, InMoney, PrintGrid, DDHHzCond, DDHPlanMng,
     PMC_CHJH, BB_KS_Tjb;

{$R *.dfm}

function DDHOrderSQL():string;  //返回订单号列表的排序规则
var
  sOrder:string;
begin
  if SameText(Copy(DefaDataBase,1,4),'ZTEX')=True then begin
    sOrder:='Order By CONVERT(varchar(4),更新日期,112) DESC,订单号 DESC';
  end else begin
    sOrder:='Order By CONVERT(varchar(4),日期,112) DESC,订单号 DESC';
  end;
  Result:=sOrder;
end;


function TFrmDDHMng.GetViewCond(addWhere:Boolean=False):string;  //设置查询条件
var
  KeyRqFld,MainTblName:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin
  MainTblName := '订单号表';
  KeyRqFld:='日期';
  
  GetFormEdtViewMans(Self,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象

  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  CondList.Add(Format(' and (所属公司=''%s'' or 所属公司 is NULL) ',[PGSDM]));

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
    if TblExistFld(MainTblName,'完成')=True then begin
      case FShowType of
        1: CondList.Add(' and isnull(完成,0)=0');
        2: CondList.Add(' and isnull(完成,0)=1');
      end;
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

procedure TFrmDDHMng.SpeedButton1Click(Sender: TObject);
var
  Pt:TPoint;
begin
  Pt.X := Self.Left + AutoPanel3.Left + SpeedButton1.Left;
  Pt.Y := SpeedButton1.Top + SpeedButton1.Height ;
  Pt := ClientToScreen(Pt);
  DataPopupMenu1.Popup(Pt.X,Pt.Y);
end;

Procedure TFrmDDHMng.FormCreate(Sender: TObject);
Begin
  BackMons := -6;  //默认显示6个月的数据
//  FBackMons := -6;

  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  cxDateEdit1.Update;

  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  
  View1.CustRestoreFromIni();
  Self.Caption := '订单号管理';
End;

Procedure TFrmDDHMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  If GetIniDef('配置', '订单号表列表状态', '', '打开') = '打开' Then
    cxSplitter1.OpenSplitter
  Else
    cxSplitter1.CloseSplitter;
  //  View1.CustRestoreFromIni();
  SaveTag := StrtoIntDef(GetIniDef('配置', '订单号表管理列表', '', '1'), 1);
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
  EdtBtn.Caption := '编辑';
  DelBtn.Caption := '删除';
  
End;

Procedure TFrmDDHMng.InitTree; //刷新树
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

Procedure TFrmDDHMng.InitTreeByBm; //按部门分组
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
    Qry.SQL.Text := 'Select DISTINCT ISNULL(部门名称,'''') as 部门名称,ISNULL(业务员名称,'''') as 业务员名称 From 订单号表';
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 部门名称,业务员名称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有号码';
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

Procedure TFrmDDHMng.InitTreeByGb; //按国别分组
Var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Exit;
  Cond := GetViewCond(True);
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  MsgPnl2.ShowPnlCenter;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '国别';
    Qry.SQL.Text := 'Select DISTINCT 贸易国别 From 订单号表';
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 贸易国别');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有号码';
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

Procedure TFrmDDHMng.InitTreeByGys; //按客户分组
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
    Qry.SQL.Text := 'Select DISTINCT 客户简称 From 订单号表';
    Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 客户简称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有号码';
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

Procedure TFrmDDHMng.InitTreeByYea; //按年月分组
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
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),日期,112) As 年,SUBSTRING(Convert(VarChar(6),日期,112),5,2) As 月 From 订单号表';
    If Cond <> '' Then begin
      Qry.SQL.Add('Where 订单号 in (Select 订单号 From 订单号表 '+Cond+')');
    end;
    Qry.SQL.Add('Order By 年 DESC,月 DESC');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有号码';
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

procedure TFrmDDHMng.mnuBBTjbClick(Sender: TObject);
begin
  inherited;
  OpenBBksTjb;  //打开包包款式统计表
end;

procedure TFrmDDHMng.mnudigitDDHClick(Sender: TObject);
var
  sDDH,digDDH,sSQL:string;
begin
  inherited;
  if MessageYesCancel('确认要维护所有的数字订单号吗？',mbYes)<>MrYes then Exit;
  if ListTbl.RecordCount=0 then Exit;
  ListTbl.First;
  View1.BeginUpdate;
  try
    DSQL.Clear;
    while not ListTbl.Eof do begin
      sDDH:=GetSS(ListTbl,'订单号');
      MsgPnl2.ShowPnlCenter(Format('正在处理订单号:%s',[sDDH]));
      digDDH:=GetDigitDDH(sDDH);
      sSQL:=Format('UPDATE 订单号表 SET 数字订单号=''%s'' WHERE 订单号=''%s'';',[digDDH,sDDH]);
      DSQL.Add(sSQL);
      ListTbl.Next;
    end;
    ListTbl.First;
    MsgPnl2.ShowPnlCenter('正在提交数据中，请等待。。。');
    CopyTo(DSQL.Text);
    RunSQL(DSQL);
    MsgPnl2.ShowPnlCenter('恭喜,恭喜：维护成功。。。');
    MsgPnl2.HidePnl(2000);
  finally
    View1.EndUpdate;
    MsgPnl2.HidePnl();
  end;
end;

procedure TFrmDDHMng.MnuExportXLSClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;   

end;

procedure TFrmDDHMng.MnuFactNoOKClick(Sender: TObject);
var
  DDH:string;
  Qry:TADOQuery;
begin
  if ListTbl.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  DDH := ListTbl.FieldByName(KeyFLD).AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update 订单号表 ';
    Qry.SQL.Add('  Set 工厂已完成=0 ');
    Qry.SQL.Add('  Where '+KeyFld+'='+addYH(DDH));
    Qry.ExecSQL;
    SampleData(ListTbl,'工厂已完成',False);
    ListTbl.CheckBrowseMode;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmDDHMng.MnuFactOkClick(Sender: TObject);
var
  DDH:string;
  Qry:TADOQuery;
begin
  if ListTbl.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  DDH := ListTbl.FieldByName(KeyFLD).AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update 订单号表 ';
    Qry.SQL.Add('  Set 工厂已完成=1 ');
    Qry.SQL.Add('  Where '+KeyFld+'='+addYH(DDH));
    Qry.ExecSQL;
    SampleData(ListTbl,'工厂已完成',True);
    ListTbl.CheckBrowseMode;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmDDHMng.MnuOnly1Click(Sender: TObject);
var
  vTag:Integer;
begin
  vTag := (Sender as TMenuItem).Tag;
  FShowType := vTag;
  OpenAllData;
end;

procedure TFrmDDHMng.MnuSetNOClick(Sender: TObject);
var
  DDH:string;
  Qry:TADOQuery;
begin
  if ListTbl.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  DDH := ListTbl.FieldByName(KeyFLD).AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update 订单号表 ';
    Qry.SQL.Add('  Set 完成=0 ');
    Qry.SQL.Add('  Where '+KeyFld+'='+addYH(DDH));
    Qry.ExecSQL;
    SampleData(ListTbl,'完成',False);
    ListTbl.CheckBrowseMode;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmDDHMng.MnuSetOKClick(Sender: TObject);
var
  DDH:string;
  Qry:TADOQuery;
begin
  if ListTbl.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  DDH := ListTbl.FieldByName(KeyFLD).AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update 订单号表 ';
    Qry.SQL.Add('  Set 完成=1 ');
    Qry.SQL.Add('  Where '+KeyFld+'='+addYH(DDH));
    Qry.ExecSQL;
    SampleData(ListTbl,'完成',True);
    ListTbl.CheckBrowseMode;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;   
end;

procedure TFrmDDHMng.mnuSQHzbClick(Sender: TObject);
begin
  inherited;
  SelDDHHzCond('订单号申请表');   //选择汇总条件
end;

Procedure TFrmDDHMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmDDHMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', '订单号表管理列表', IntToStr(FTyp), '');
  InitTree;
End;

procedure TFrmDDHMng.BtnCHPlanClick(Sender: TObject);
begin
  inherited;
  OpenPMCCHJH;  //打开PMC出货计划
end;

procedure TFrmDDHMng.btnHZClick(Sender: TObject);
var
  Pt:TPoint;
begin
  inherited;
  Pt.X:=Self.Left+AutoPanel3.Left+TopPnl.Left+BtnHz.Left;
  Pt.Y:=Self.Top+AutoPanel3.Top+TopPnl.Top+btnHz.Top+btnHZ.Height;
  Pt:=ClientToScreen(Pt);
  HZMenu1.Popup(Pt.X,Pt.Y);
end;

procedure TFrmDDHMng.BtnPlanClick(Sender: TObject);
begin
  inherited;
  OpenDDHPlanMng;  //打开生产计划管理
end;

procedure TFrmDDHMng.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenAllData;
end;

procedure TFrmDDHMng.cxDateEdit2PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  OpenAllData;
end;

Procedure TFrmDDHMng.VstGetText(Sender: TBaseVirtualTree;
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

Procedure TFrmDDHMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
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

Procedure TFrmDDHMng.VstHeaderClick(Sender: TVTHeader;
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

Procedure TFrmDDHMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := GetViewCond(True);
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
//    ShowMessage('FSelSQL:'+FSelSQL);
    Add(FSelSQL);
    If Cond<>'' then begin
      Add(Cond);
    end;
    Add(DDHOrderSQL());
  end;
  MsgPnl2.ShowPnlCenter;
  try
    Try
//      Copyto(ListTbl.SQl.Text);
//      ShowMessage('打开：'+ListTbl.SQl.Text);
      DisGridSort;  //删除表格的排序
      ListTbl.Open;
    Except
      MsgPnl2.HidePnl;
      Copyto(ListTbl.SQl.Text);
      ShowMessage('不能打开数据!'+ListTbl.SQl.Text);
    End;
  finally
    MsgPnl2.HidePnl;
  end;
End;

Procedure TFrmDDHMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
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
    Add(DDHOrderSQL());
  end;
  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    ShowMessage('不能打开数据!'+ListTbl.SQl.Text);
  End;
End;

Procedure TFrmDDHMng.OpenGbData(Gb: String); //打开国别数据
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
    Add(DDHOrderSQL());
  end;

  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    ShowMessage('不能打开数据!'+ListTbl.SQl.Text);
  End;
End;

Procedure TFrmDDHMng.OpenGysData(Gys: String); //打开供应商数据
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
    Add(DDHOrderSQL());
  end;

  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    ShowMessage('不能打开数据!'+ListTbl.SQl.Text);
  End;
End;

Procedure TFrmDDHMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := GetViewCond(True);
  If (Yea <> '-1') and (Yea<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(订单号 in (Select 订单号 From 订单号表 Where Convert(VarChar(4),日期,112)='+AddYH(Yea)+'))';
  End else begin
    if Yea='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '(订单号 in (Select 订单号 From 订单号表 Where (日期 IS NULL) Or  (Convert(VarChar(4),日期,112)='+AddYH(Yea)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),日期,112)=''1900''))';
    end;
  end;
  If (Mon <> '-1') and (Mon<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(订单号 in (Select 订单号 From 订单号表 Where SUBSTRING(Convert(VarChar(6),日期,112),5,2)='+AddYH(Mon)+'))';
  End Else begin
    If Mon='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '(订单号 in (Select 订单号 From 订单号表 Where (日期 IS NULL) Or (SUBSTRING(Convert(VarChar(6),日期,112),5,2)='+AddYH(Mon)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),发票日期,112)=''1900''))';
    end;
  end;

  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    Add(Cond);
    Add(DDHOrderSQL());
  end;

  Try
    DisGridSort;  //删除表格的排序
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    ShowMessage('不能打开数据!'+ListTbl.SQl.Text);
  End;
End;

procedure TFrmDDHMng.PrnBtnClick(Sender: TObject);
begin
  inherited;
  PrintGridView(View1,nil,'订单号申请表');
end;

Procedure TFrmDDHMng.VstChange(Sender: TBaseVirtualTree;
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
    MsgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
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
    MsgPnl.Hide;
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmDDHMng.FormDestroy(Sender: TObject);
Begin
  If cxSplitter1.State = ssOpened Then
    SetIni('配置', '订单号表列表状态', '打开', '')
  Else
    SetIni('配置', '订单号表列表状态', '关闭', '');
  View1.CustSaveToIni();
End;

procedure TFrmDDHMng.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    CopyTo(ListTbl.SQL.Text);
    ShowMessage(ListTbl.SQL.Text);
  end;
end;

procedure TFrmDDHMng.EdtBtnClick(Sender: TObject);
var
  Kdx:Integer;
  vv:Variant;
  Fph:String;
begin
  If View1.DataController.Controller.SelectedRecordCount=0 then Exit;
  Kdx:=View1.GetItemIndex(KeyFLD);
  if Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then exit;
  Fph:=VarAsType(vv,varString);
  OpenDDHSQ(Fph,ListTbl);
  SetIni('最后打开订单号', PuserName,Fph,'');
end;

procedure TFrmDDHMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmDDHMng.AddBtnClick(Sender: TObject);
var
  NewNo:string;
begin
  NewNo := DDHSQEdit.CreateNewDDHno;  //创建一个新的订单号
  OpenDDHSQ(NewNo,ListTbl);
end;

procedure TFrmDDHMng.DataPopupMenu1Popup(Sender: TObject);
var
  isCP:Boolean;
begin
  if ListTbl.Active=False then Exit;
  isCP := ListTbl.FieldByName('完成').AsBoolean;
  MnuSetOK.Enabled := (View1.Controller.SelectedRowCount>0) and (isCP=False);
  MnuSetNO.Enabled := (View1.Controller.SelectedRowCount>0) and (isCP=True);
  MnuOnly0.Checked := FShowType=0;
  MnuOnly1.Checked := FShowType=1;
  MnuOnly2.Checked := FShowType=2;

  mnudigitDDH.Visible:=IsAdmin;
end;

procedure TFrmDDHMng.DelBtnClick(Sender: TObject);
Var
  Kdx:Integer;
  vv:Variant;
  w: word;
  Qry: TAdoQuery;
  DelNo: String;
  Lock:Boolean;
Begin
  if IsAdmin = False then begin
    ShowMessage('要删除订单号表,您必须具备系统管理员权限!');
    Exit;
  end;
  If View1.DataController.Controller.SelectedRecordCount=0 then Exit;
  if View1.DataController.Controller.SelectedRecordCount>1 then Begin
    ShowMessage('删除订单号表时,只允许一张一张地删除!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('锁定');
  if Kdx<>-1 then begin
    vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
    if vartype(vv) in [varNull,varEmpty] then vv:=False;
    Lock:=VarasType(vv,varBoolean);
    if Lock then Begin
      ShowMessage('当前订单号表已经锁定,不允许删除!');
      Exit;
    end;
  end;

  Kdx:=View1.GetItemIndex(KeyFLD);
  if Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then exit;
  DelNo:=VarAsType(vv,varString);

  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('订单号表', KeyFLD, DELNO)) Then Begin
    ShowMessage('该订单号已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  w := Application.MessageBox(PansiChar('是否删除当前订单号?[' + DelNo + ']'), pchar(Caption), MB_YESNO + MB_ICONQUESTION);
  If w = idYes Then Begin
    ListTbl.AfterScroll:=nil;
    Qry := TAdoQuery.Create(Self);
    Try
      Try
        Qry.Connection := SvData.ADOC;
        Qry.SQL.Text := 'Delete From 订单号表 ';
        Qry.SQL.Add('Where '+KeyFld+'='+AddYH(DelNo) );
        Qry.ExecSQL;
        ListTbl.Delete;
        ShowMessage('订单号[' + DelNo + ']已经删除!');
      Except
        Raise;
      End;
    Finally
      Qry.Free;
    End;
  End;
end;

procedure TFrmDDHMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxWC,KdxJQ,KdxFact,KdxGx:Integer;
  ss:string;
  isWC:Boolean;
  JQ,GxRQ:TDateTime;
begin
  KdxFact := View1.GetItemIndex('工厂已完成');
  if KdxFact<>-1 then begin
    ss:= VarToStrDef(AViewInfo.GridRecord.Values[KdxFact],'0');
    if (ss='1') or SameText(ss,'True') then begin
      ACanvas.Brush.Color := clGreen;
      ACanvas.Font.Color := clWhite;
    end;
  end;

  KdxWC := View1.GetItemIndex('完成');
  KdxJQ := View1.GetItemIndex('工厂交期');
  if KdxWC<>-1 then begin
    isWC:=toB(AViewInfo.GridRecord.Values[KdxWC]);
    if isWC=True then begin
      ACanvas.Brush.Color := clLtGray;
      ACanvas.Font.Color := clWhite;
    end else begin     //如果未完成
      if (KdxJQ<>-1) and (MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'订单号,工厂交期,完成',',')>0) then begin
        JQ:=toD(AViewInfo.GridRecord.Values[KdxJQ]);
        if JQ<Date then begin
          ACanvas.Brush.Color := clRed;
          ACanvas.Font.Color := clBlack;
        end;
      end;
    end;
  end;
  KdxGx:=View1.GetItemIndex('更新日期');
  if (KdxGx<>-1) and (MyPos(AViewInfo.Item.DataBinding.FilterFieldName,'订单号,日期,下单日期,更新日期',',')>0) then begin
    GxRQ:=toD(AViewInfo.GridRecord.Values[KdxGx]);
    if FormatDateTime('yyyymmdd',GxRQ)=FormatDateTime('yyyymmdd',Date) then begin
      ACanvas.Brush.Color := clLime;
      ACanvas.Font.Color := clBlack;
    end;
  end;
end;

procedure TFrmDDHMng.View1CustomDrawIndicatorCell(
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

procedure TFrmDDHMng.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  RegisterFormClass;  //在数据库中注册窗体类和窗口标题
  InitTree; //刷新树
  tmrOpenTimer.Enabled:=True;
//  OpenAllData; //打开所有的数据
end;

procedure TFrmDDHMng.tmrOpenTimerTimer(Sender: TObject);
begin
  tmrOpenTimer.Enabled:=False;
//  OrderByField := '订单号 DESC';

  MsgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  try
    if TblExistFld('订单号表','子订单号')=True then
      KeyFLD:='子订单号'
    else
      KeyFLD:='订单号';

    if SameText('ZTEX',DefaDataBase) then begin
      FSelSQL := 'Select * From 订单号表 ';
    end else begin
      FSelSQL := 'Select * From 订单号表VIEW ';
    end;
    OpenAllData;
    View1ZDDH.Visible := (KeyFLD='子订单号');
    if View1ZDDH.Visible then begin
      View1ZDDH.Index := 0;
    end;
  finally
    MsgPnl.Hide;
  end;
end;

procedure TFrmDDHMng.DisGridSort;  //删除表格的排序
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

