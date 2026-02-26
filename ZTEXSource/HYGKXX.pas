Unit HYGKXX;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DateUtils,
  Db, ADODB, RXDBCtrl, StdCtrls, DBCtrls, Mask, ExtCtrls,
  ComCtrls, Buttons, ImgList, DBActns, ActnList, AutoPnl, cxControls,
  cxSplitter, VirtualTrees, dxPageControl, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxMRUEdit, cxPC, cxDBEdit, cxCalendar, cxCurrencyEdit, siComp, siLngLnk;

Type
  TFrmHYGKXX = Class(TForm)
    qryXYZTK: TADOQuery;
    dsXYZTK: TDataSource;
    ImageList1: TImageList;
    cxSplitter1: TcxSplitter;
    HYGKXXS: TDataSource;
    HYGKXX: TADODataSet;
    ActionList1: TActionList;
    DataSetCancel1: TDataSetCancel;
    DataSetPost1: TDataSetPost;
    LeftPnl: TAutoPanel;
    AutoPanel4: TAutoPanel;
    Timer1: TTimer;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    dxTabSheet2: TdxTabSheet;
    AutoPanel1: TAutoPanel;
    BitBtn2: TBitBtn;
    SaveBtn: TBitBtn;
    BtnClose: TBitBtn;
    Panel1: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit4: TDBEdit;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1FPH: TcxGridDBColumn;
    View1QYG: TcxGridDBColumn;
    View1QYG1: TcxGridDBColumn;
    View1MDG: TcxGridDBColumn;
    View1YDG: TcxGridDBColumn;
    View1ZYQ: TcxGridDBColumn;
    View1TDH: TcxGridDBColumn;
    View1YFFS: TcxGridDBColumn;
    View1RQETA: TcxGridDBColumn;
    View1YFRQ: TcxGridDBColumn;
    View1FP: TcxGridDBColumn;
    View1ZY: TcxGridDBColumn;
    View1YSFS: TcxGridDBColumn;
    View1YSGJ: TcxGridDBColumn;
    View1TDRQ: TcxGridDBColumn;
    View1JDRQ: TcxGridDBColumn;
    View1YJHKRQ: TcxGridDBColumn;
    View1SHDD: TcxGridDBColumn;
    View1HBH: TcxGridDBColumn;
    View1TDFS: TcxGridDBColumn;
    View1TDFBS: TcxGridDBColumn;
    View1FKFS: TcxGridDBColumn;
    View1YFM: TcxGridDBColumn;
    View1YCCM: TcxGridDBColumn;
    View1XHG: TcxGridDBColumn;
    View1ECCM: TcxGridDBColumn;
    View1ZYG: TcxGridDBColumn;
    View1DL: TcxGridDBColumn;
    View1YFZFD: TcxGridDBColumn;
    View1TSTK: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    GridMenu1: TcxGridPopupMenu;
    MruBox: TcxMRUEdit;
    GoBtn: TSpeedButton;
    cxTab1: TcxTabControl;
    Bevel1: TBevel;
    Vst: TVirtualStringTree;
    ScrollBox1: TScrollBox;
    Label54: TLabel;
    Label55: TLabel;
    Label57: TLabel;
    Label61: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label28: TLabel;
    Label5: TLabel;
    CalcBtn: TSpeedButton;
    Label58: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    DBEdit37: TDBEdit;
    DBEdit43: TDBEdit;
    DBEdit46: TDBEdit;
    DBEdit47: TDBEdit;
    DBEdit49: TDBEdit;
    DBEdit50: TDBEdit;
    DBEdit51: TDBEdit;
    DBEdit52: TDBEdit;
    DBMemo9: TDBMemo;
    DBMemo10: TDBMemo;
    DBEdit42: TDBEdit;
    DBEdit5: TDBEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBDateEdit5: TcxDBDateEdit;
    cxDBComboBox1: TcxDBComboBox;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBMemo1: TDBMemo;
    cxDBDateEdit6: TcxDBDateEdit;
    JBRBox: TcxDBComboBox;
    TJZL: TADOQuery;
    TJZLS: TDataSource;
    Label23: TLabel;
    Label24: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label25: TLabel;
    DBEdit12: TDBEdit;
    Label26: TLabel;
    DBEdit13: TDBEdit;
    Label3: TLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    AutoPanel2: TAutoPanel;
    Label27: TLabel;
    SpeedButton1: TSpeedButton;
    Label29: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxEdit1: TcxDBComboBox;
    siLangLinked1: TsiLangLinked;
    Procedure BtnCloseClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure CalcBtnClick(Sender: TObject);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure Timer1Timer(Sender: TObject);
    Procedure VstGetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      Var Ghosted: Boolean; Var ImageIndex: Integer);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure HYGKXXAfterScroll(DataSet: TDataSet);
    Procedure FormShow(Sender: TObject);
    Procedure View1DblClick(Sender: TObject);
    Procedure MruBoxKeyPress(Sender: TObject; Var Key: Char);
    Procedure GoBtnClick(Sender: TObject);
    Procedure HYGKXXNewRecord(DataSet: TDataSet);
    Procedure cxTab1Change(Sender: TObject);
    procedure cxDBDateEdit6PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure VstCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
    procedure VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure HYGKXXAfterEdit(DataSet: TDataSet);
    procedure SpeedButton1Click(Sender: TObject);
    procedure TJZLAfterEdit(DataSet: TDataSet);
  Private
    { Private declarations }
    FModi:Boolean;
    FSortColumn:Integer;   //上次默认排序的列
    FDisRun:Boolean;
    Procedure InitTree;
    procedure SetModi(const value:Boolean);
  Public
    { Public declarations }
    function GetFpLock(OpenFph:string):Boolean;   //获取发票号的锁定状态
    property Modi:Boolean read FModi write SetModi;
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Fph, //发票号
    Mc, //名称
    Ywy, //业务员
    Rq, {日期}
    TdRq, {提单日期}
    Hth {合同号}: String;
    Lock: Boolean;
  End;

Procedure EditHyggxxNoTree(OpenFph:string);

Var
  FrmHYGKXX: TFrmHYGKXX;

Implementation

Uses Sv_Data, MyPublic, Values, Show_Progress, Set_Color;

{$R *.DFM}

Procedure EditHyggxxNoTree(OpenFph:string);
begin
  with TFrmHYGKXX.Create(Application) Do begin
    Timer1.Enabled := False;
    If HyGkxx.Active Then HyGkxx.Close;
    HyGkxx.CommandText := 'Select * From 货运港口信息 Where 发票号=''' + OpenFph + '''';
    ReplaceSQLSet(QryXYZTK, '发票号=''' + OpenFph + '''');
    ReplaceSQLSet(TJZL,'发票号=''' + OpenFph + '''');
    QryXYZTK.Open;
    HyGkxx.Open;
    TJZL.Open;
    If HyGkXx.RecordCount = 0 Then Begin
      HyGkXx.Append;
      HyGkXx.FieldByName('发票号').AsString := OpenFph;
      HyGkXx.Post;
    End;
    dxPage.Pages[1].TabVisible:=False;
    DxPage.ActivePageIndex := 0;
    SetColor(Panel1, Not GetFpLock(OpenFph));
    LeftPnl.Visible:=False;
    ShowModal;
    Free;
  end;
end;

procedure TFrmHYGKXX.SetModi(const value:Boolean);
begin
  SaveBtn.Enabled := value;
  if value=False then begin
    if HYGKXX.State in [dsInsert,dsEdit] then HYGKXX.Post;
  end;
  if FModi=value then Exit;
  FModi:=value;
end;

function TFrmHYGKXX.GetFpLock(OpenFph:string):Boolean;   //获取发票号的锁定状态
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:= SvData.ADOC;
  Qry.SQL.Text:='Select 锁定 From 信用证条款';
  Qry.SQL.Add('Where 发票号='+AddYH(OpenFPh)) ;
  try
    Qry.Open;
    Result:=Qry.FieldByName('锁定').AsBoolean;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

Procedure TFrmHYGKXX.InitTree;
Var
  Qry: TAdoQuery;
  Cond: String;
  OldBm, OldYwy: String;
  Bm, Ywy, Fph, Rq, TdRq, Hth: String;
  aLock: Boolean;
  aDate: TDateTime;
  Data: PData;
  Pd0, Node: PVirtualNode;
Begin
  Cond := '(1=1)'; //制单员名称
  Case ViewBillType Of
    0:;  //全部数据
    1: Cond:='(部门名称='+ ADDYH(Pbmmc)+')';   //部门数据
    2: begin
         Cond := '((业务员名称=' + ADDYH(PuserName) + ' Or ';
         Cond := Cond+' (制单员名称='+ADDYH(PuserName)+'))';
       end;
  end;
  Case CxTab1.TabIndex Of
    0: Begin
        if YearOf(cxDateEdit1.Date)>1910 then begin
          Cond := Cond + ' And (Convert(varchar(8),发票日期,112)>=' + AddYH(cxDateEdit1.Date) + ')';
        end;
        if YearOf(cxDateEdit2.Date)>1910 then begin
          Cond := Cond + ' And (Convert(varchar(8),发票日期,112)<=' + AddYH(cxDateEdit2.Date) + ')';
        end;
        Cond := Cond + ' And (发票日期>=''' + StopDate + ''')';
        Cond := Cond + ' and (发票号 not in  (Select 发票号 From 货运港口信息 Where Convert(Varchar(4),提单日期,112)>1910))';
      End;
    1: Begin
       if YearOf(cxDateEdit1.Date)>1910 then begin
          Cond := Cond + ' And (Convert(varchar(8),b.提单日期,112)>=' + AddYH(cxDateEdit1.Date) + ')';
        end;
        if YearOf(cxDateEdit2.Date)>1910 then begin
          Cond := Cond + ' And (Convert(varchar(8),b.提单日期,112)<=' + AddYH(cxDateEdit2.Date) + ')';
        end;
        Cond := Cond + ' and (发票号 in  (Select 发票号 From 货运港口信息 Where Convert(Varchar(4),提单日期,112)>1910))';
      End;
    2: Begin
       if YearOf(cxDateEdit1.Date)>1910 then begin
          Cond := Cond + ' And (Convert(varchar(8),b.提单日期,112)>=' + AddYH(cxDateEdit1.Date) + ')';
        end;
        if YearOf(cxDateEdit2.Date)>1910 then begin
          Cond := Cond + ' And (Convert(varchar(8),b.提单日期,112)<=' + AddYH(cxDateEdit2.Date) + ')';
        end;
        Cond := Cond + ' and (发票号 in  (Select 发票号 From 货运港口信息 Where (Convert(Varchar(4),提单日期,112)>1910) And (IsNULL(提单号,'''')='''')))';
      End;
  End;
  MruBox.Properties.LookupItems.Clear;
  Vst.NodeDataSize := SizeOf(TData);
  Vst.BeginUpdate;
  Vst.Clear;
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Try
    Qry.SQL.Text := 'Select 部门名称,业务员名称,a.发票号,锁定,发票日期,a.合同号,b.提单日期 From 信用证条款 a,货运港口信息 b ';
    Qry.SQL.Add('Where (a.发票号=b.发票号)');
    Qry.SQL.Add(' and (a.发票号 In (Select 发票号 From 信用证条款 Where ' + Cond + '))');
    Qry.SQL.Add('Order By 部门名称,发票日期 DESC ,a.发票号 DESC,业务员名称');
    try
      Qry.Open;
    except
      Copyto(Qry.SQL.Text);
      raise;
    end;
    Qry.First;
    OldBm := '@#$%^';
    OldYwy := '@#$%^&';
    Pd0 := Nil;
    While Not Qry.Eof Do Begin
      Bm := Trim(Qry.FieldByName('部门名称').AsString);
      If Bm <> OldBm Then Begin
        Pd0 := Vst.AddChild(Nil);
        Data := Vst.GetNodeData(Pd0);
        Data.Mc := Bm;
        OldBm := Bm;
      End;
      While (Not Qry.Eof) And (Trim(Qry.FieldByName('部门名称').AsString) = Bm) Do Begin
        Ywy := Trim(Qry.FieldByName('业务员名称').AsString);
        Fph := Trim(Qry.FieldByName('发票号').AsString);
        aLock := Qry.FieldByName('锁定').AsBoolean;
        aDate := Qry.FieldByName('发票日期').AsDateTime;
        If Year(aDate) < 1980 Then
          Rq := ''
        Else
          Rq := FormatDateTime('yyyy"-"mm"-"dd', aDate);
        aDate := Qry.FieldByName('提单日期').AsDateTime;
        If Year(aDate) < 1980 Then
          TdRq := ''
        Else
          TdRq := FormatDateTime('yyyy"-"mm"-"dd', aDate);
        Hth := Trim(Qry.FieldByName('合同号').AsString);
        Node := Vst.AddChild(Pd0);
        Data := Vst.GetNodeData(Node);
        Data.Fph := Fph;
        Data.Mc := Fph;
        Data.Ywy := Ywy;
        Data.Rq := Rq;
        Data.TdRq := TdRq;
        Data.Hth := Hth;
        Data.Lock := aLock;
        MruBox.Properties.LookupItems.Add(Fph);
        Qry.Next;
      End;
    End;
    Qry.Close;
  Finally
    Vst.EndUpdate;
    Qry.Free;
  End;
  If FSortColumn in [0..3] then Begin
    Vst.Header.SortColumn := FSortColumn;
    Vst.Header.SortDirection := sdAscending;
//    Vst.OnHeaderClick(Vst.Header,FSortColumn,MbLeft,[],0,0);
  end;
End;

Procedure TFrmHYGKXX.BtnCloseClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmHYGKXX.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := Cafree;
End;

Procedure TFrmHYGKXX.CalcBtnClick(Sender: TObject);
Var
  Fph, KhBh, Sp: String;
  KhDays: Double;
  Data: PData;
Begin
  If Not Assigned(Vst.FocusedNode) Then Exit;
  Data := Vst.GetNodeData(Vst.FocusedNode);
  Fph := Trim(Data.Fph);
  If Fph = '' Then Exit;
  Khbh := Trim(GetFldValue('信用证条款', '客户编号', '发票号=''' + Fph + ''''));
  KhDays := StrtoIntDef(GetFldValue('客户表', '回款天数', '客户编号=''' + Khbh + ''''), 0);
  sp:=Get_Prop('默认国外客户回款天数','30');
  If KhDays=0 Then KhDays:=StrtoIntDef(Sp,30);
  Hygkxx.Edit;
  HYGKXX.FieldByName('预计回款日期').AsDateTime := HYGKXX.FieldByName('提单日期').AsDateTime + KhDays;
End;

Procedure TFrmHYGKXX.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Lv: Integer;
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  Case Column Of
    0: Begin
        CellText := Data.Mc;
        If Trim(CellText) = '' Then Begin
          CellText := '----';
        End;
      End;
    1: Begin
        CellText := Data.Rq;
      End;
    2: Begin
        CellText := Data.Ywy;
        If Trim(CellText) = '' Then Begin
          If Lv<>0 Then
            CellText := '<无>';
        End;
      End;
    3: Begin
        CellText := Data.Tdrq;
      End;
  End;
End;

Procedure TFrmHYGKXX.Timer1Timer(Sender: TObject);
Begin
  Timer1.Enabled := False;
  InitTree;
End;

Procedure TFrmHYGKXX.VstGetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  Var Ghosted: Boolean; Var ImageIndex: Integer);
Var
  Lv: Integer;
  Data: PData;
Begin
  If Not Assigned(Node) Then Exit;
  If Column = 0 Then Begin
    Lv := Vst.GetNodeLevel(Node);
    Data := Vst.GetNodeData(Node);
    Case Lv Of
      0: ImageIndex := 0;
      1: Begin
          If Data.Lock Then
            ImageIndex := 2
          Else
            ImageIndex := 3;
        End;
      Else
        ImageIndex := 5;
    End;
  End;
End;

Procedure TFrmHYGKXX.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
  Mc, Cond: String;
Begin
  If Not Assigned(Node) Then Exit;
  Lv := Vst.GetNodeLevel(Node);
  Data := Vst.GetNodeData(Node);
  Mc := Trim(Data.Mc);
  FDisRun:=True;
  Try
    Screen.Cursor := crSQLWait;
    If (HyGkxx.Active) and Modi Then begin
      SaveBtn.Click;
    end;
    Case Lv Of
      0: Begin
          If HyGkxx.Active Then HyGkxx.Close;
          Cond := '部门名称=''' + Mc + '''';
          If Trim(Mc) = '' Then
            Cond := Cond + ' Or 部门名称 Is NULL';
          HyGkxx.CommandText := 'Select * From 货运港口信息 Where 发票号 In (Select 发票号 From 信用证条款 Where ' + Cond + ')';
          ReplaceSQLSet(QryXYZTK, Cond);
          Cond:='(发票号 in (Select 发票号 From 信用证条款 Where '+Cond+'))';
          ReplaceSQLSet(TJZL, Cond);
          QryXYZTK.Open;
          HyGkxx.Open;
          TJZL.Open;
          DxPage.ActivePageIndex := 1;
        End;
      1: Begin
          QryXYZTK.Close;
          HyGkxx.Close;
          TJZL.Open;
          HyGkxx.CommandText := 'Select * From 货运港口信息 Where 发票号=''' + Mc + '''';
          ReplaceSQLSet(QryXYZTK, '发票号=''' + Mc + '''');
          ReplaceSQLSet(TJZL, '发票号=''' + Mc + '''');
          HyGkxx.Open;
          QryXYZTK.Open;
          TJZL.Open;
          If HyGkXx.RecordCount = 0 Then Begin
            HyGkXx.Append;
            SampleData(HyGkxx,'发票号',Mc);
            If HyGkXx.State in [dsInsert,dsEdit] then HyGkXx.Post;
          End;
          FDisRun:=False;
          HyGkxx.AfterScroll(HyGkxx);
          DxPage.ActivePageIndex := 0;
          SetColor(Panel1, Not Data.Lock);
          Modi:=False;
        End;
    End;
  Finally
    Screen.Cursor := crDefault;
    FDisRun:=False;
  End;
End;

Procedure TFrmHYGKXX.HYGKXXAfterScroll(DataSet: TDataSet);
Var
  Fph: String;
Begin
  If FDisRun then Exit;
  if not (DataSet.Active and QryXYZTK.Active) then Exit;
  Fph := Trim(DataSet.FieldByName('发票号').AsString);
  If Not QryXYZTK.Active Then QryXYZTK.Open;
  QryXYZTK.Locate('发票号', Fph, [loCaseInsensitive]);
  ReplaceSQLSet(TJZL,'发票号='+AddYH(Fph));
  TJZL.Open;
End;

Procedure TFrmHYGKXX.FormShow(Sender: TObject);
Begin
  DxPage.ActivePageIndex := 0;
  Cxtab1.TabIndex := 0;
  FreshComboBox(JBRBox.Properties.Items,'用户表','姓名');
End;

Procedure TFrmHYGKXX.View1DblClick(Sender: TObject);
Var
  Fph: String;
  Data: PData;
  Node: PVirtualNode;
Begin
  If Not HyGkxx.Active Then Exit;
  Fph := Trim(HyGkxx.FieldByName('发票号').AsString);
  If Fph = '' Then Exit;
  Node := Vst.GetFirst;
  While Assigned(Node) Do Begin
    Data := Vst.GetNodeData(Node);
    If Trim(Data.Fph) = Fph Then Begin
      Vst.Selected[Node] := True;
      Vst.FocusedNode := Node;
      If Vst.CanFocus Then Vst.SetFocus;
      Break;
    End;
    Node := Vst.GetNext(Node);
  End;
End;

Procedure TFrmHYGKXX.MruBoxKeyPress(Sender: TObject; Var Key: Char);
Begin
  If Key = #13 Then Begin
    Key := #0;
    GoBtn.Click;
  End;
End;

Procedure TFrmHYGKXX.GoBtnClick(Sender: TObject);
Var
  Fph: String;
  Data: PData;
  Node: PVirtualNode;
Begin
  Fph := Trim(MruBox.Text);
  If Fph = '' Then Exit;
  Node := Vst.GetFirst;
  While Assigned(Node) Do Begin
    Data := Vst.GetNodeData(Node);
    If Trim(Data.Fph) = Fph Then Begin
      Vst.Selected[Node] := True;
      Vst.FocusedNode := Node;
      If Vst.CanFocus Then Vst.SetFocus;
      Break;
    End;
    Node := Vst.GetNext(Node);
  End;
End;

Procedure TFrmHYGKXX.HYGKXXNewRecord(DataSet: TDataSet);
Begin
  SetNull(DataSet);
End;

Procedure TFrmHYGKXX.cxTab1Change(Sender: TObject);
Begin
  InitTree;
End;

procedure TFrmHYGKXX.cxDBDateEdit6PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  If HYGKXX.active = False then exit;
  If Trim(HYGKXX.FieldByName('寄单经办人').asString)='' then
    SampleData(HYGKXX,'寄单经办人',PuserName);
end;

procedure TFrmHYGKXX.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
Var
  Data1, Data2: PData;
Begin
  Data1 := Sender.GetNodeData(Node1);
  Data2 := Sender.GetNodeData(Node2);
  Case Column Of
    0: Result := CompareText(Data1.Mc, Data2.Mc);
    1: Result := CompareText(Data1.Rq,Data2.Rq);
    2: Result := CompareText(Data1.Ywy,Data2.Ywy);
    3: Result := CompareText(Data1.TdRq,Data2.TdRq);
  End;
end;

procedure TFrmHYGKXX.VstHeaderClick(Sender: TVTHeader;
  Column: TColumnIndex; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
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
      
      FSortColumn:=SortColumn;
      SetIni('Save',Self.Name+'.Vst',InttoStr(FSortColumn),'');
    End;
  End;
end;

procedure TFrmHYGKXX.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  FSortColumn:=StrtoIntDef(GetIniDef('Save',Self.Name+'.Vst','','1'),1);   //上次默认排序的列
end;

procedure TFrmHYGKXX.SaveBtnClick(Sender: TObject);
begin
  if HYGKXX.State in [dsInsert,dsEdit] then HYGKXX.Post;
  if TJZL.State in [dsInsert,dsEdit] then TJZL.Post;
  try
    SvData.ADOC.BeginTrans;
    HYGKXX.UpdateBatch(arCurrent);
    TJZL.UpdateBatch(arCurrent);
    SvData.ADOC.CommitTrans;
    Modi:=False;
  except
    SvData.ADOC.RollbackTrans;
    if SaveAgain(HYGKXX) then begin
      Modi:=False;
    end else begin
      ShowADOCError;
      Abort;
    end;
  end;
end;

procedure TFrmHYGKXX.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存数据吗?',mtWarning,mbYesNoCancel,0) of
      mryes:SaveBtn.Click;
      mrCancel:canClose:=False;
    end;
  end;
end;

procedure TFrmHYGKXX.HYGKXXAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmHYGKXX.SpeedButton1Click(Sender: TObject);
begin
  InitTree;
end;

procedure TFrmHYGKXX.TJZLAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

End.

