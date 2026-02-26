Unit Kptz_Edit;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  RXCtrls, ExtCtrls, RXDBCtrl, Buttons, StdCtrls, Mask, DBCtrlsEh,
  DBCtrls, Grids, DBGridEh, Db, ADODB, DBActns, ActnList, Variants,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxTextEdit, cxButtonEdit, cxCurrencyEdit, cxBlobEdit,
  cxDropDownEdit, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxDBEdit, cxCalendar, cxContainer,
  cxMaskEdit, AutoPnl, cxCheckBox, cxGridBandedTableView,
  cxGridDBBandedTableView, cxMemo, Menus, StdActns, DateUtils, cxSpinEdit,
  Base_Frm;

Type
  TFrmKptzEdit = Class(TFrmBase)
    Rkds: TDataSource;
    RkdMxs: TDataSource;
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    RxLabel1: TRxLabel;
    Label1: TLabel;
    NoBox: TcxButtonEdit;
    Pnl2: TAutoPanel;
    RKD: TADOQuery;
    RkdMx: TADOQuery;
    Label2: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    AutoPanel3: TAutoPanel;
    btmPnl1: TAutoPanel;
    NewBtn: TBitBtn;
    DelBtn: TBitBtn;
    SaveBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    ExpBtn: TSpeedButton;
    ExPImg: TImage;
    UnExpImg: TImage;
    View1: TcxGridDBBandedTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    GridMenu: TcxGridPopupMenu;
    AutoPanel5: TAutoPanel;
    DelRecBtn: TSpeedButton;
    ActionList1: TActionList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    PopupMenu1: TPopupMenu;
    X1: TMenuItem;
    C1: TMenuItem;
    P1: TMenuItem;
    D1: TMenuItem;
    U1: TMenuItem;
    A1: TMenuItem;
    N1: TMenuItem;
    StopBatchMnu: TMenuItem;
    GSMCBox: TcxDBComboBox;
    BBBox: TcxDBComboBox;
    View1XH: TcxGridDBBandedColumn;
    SaveasBtn: TBitBtn;
    View1KPTZH: TcxGridDBBandedColumn;
    View1FPH: TcxGridDBBandedColumn;
    View1BGFPH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1ZWMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1SLDW: TcxGridDBBandedColumn;
    View1SGDJ: TcxGridDBBandedColumn;
    View1SGJE: TcxGridDBBandedColumn;
    View1KPDJ: TcxGridDBBandedColumn;
    View1KPJE: TcxGridDBBandedColumn;
    View1HHCB: TcxGridDBBandedColumn;
    View1TSL: TcxGridDBBandedColumn;
    View1TSJE: TcxGridDBBandedColumn;
    View1BGJE: TcxGridDBBandedColumn;
    View1HXDH: TcxGridDBBandedColumn;
    View1GCBH: TcxGridDBBandedColumn;
    View1GCJC: TcxGridDBBandedColumn;
    View1GCMC: TcxGridDBBandedColumn;
    View1WXID: TcxGridDBBandedColumn;
    View1CGID: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    GCJCBox: TcxDBButtonEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    FPHBox: TcxDBButtonEdit;
    KPTTBox: TcxDBComboBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    Label13: TLabel;
    YWYBox: TcxDBComboBox;
    Label14: TLabel;
    ZDYBox: TcxDBComboBox;
    cxDBCheckBox3: TcxDBCheckBox;
    Label15: TLabel;
    btmPnl2: TAutoPanel;
    JLOKBtn: TBitBtn;
    JLNoBtn: TBitBtn;
    ZjlOkBtn: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    ZjlNoBtn: TBitBtn;
    InportRecBtn: TSpeedButton;
    MemoPnl: TAutoPanel;
    Label16: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label17: TLabel;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    Label18: TLabel;
    FSBox: TcxDBSpinEdit;
    Label19: TLabel;
    Label20: TLabel;
    cxDBMemo2: TcxDBMemo;
    View1HTBH: TcxGridDBBandedColumn;
    View1CLYJ: TcxGridDBBandedColumn;
    AddBox: TcxDBComboBox;
    KPCEBox: TcxDBCurrencyEdit;
    Label21: TLabel;
    SHCEBox: TcxDBCurrencyEdit;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    View1CLWC: TcxGridDBBandedColumn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure RkdNewRecord(DataSet: TDataSet);
    Procedure RkdMxNewRecord(DataSet: TDataSet);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure ExpBtnClick(Sender: TObject);
    Procedure RkdMxAfterOpen(DataSet: TDataSet);
    Procedure RkdMxAfterClose(DataSet: TDataSet);
    Procedure NewBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RKDAfterEdit(DataSet: TDataSet);
    procedure RkdMxAfterEdit(DataSet: TDataSet);
    procedure DelBtnClick(Sender: TObject);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure DelRecBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure NoBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure KhBhBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure KhBhBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure View1SLDWHeaderClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SaveasBtnClick(Sender: TObject);
    procedure RkdMxBeforeClose(DataSet: TDataSet);
    procedure GCJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GCJCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure JLOKBtnClick(Sender: TObject);
    procedure JLNoBtnClick(Sender: TObject);
    procedure ZjlOkBtnClick(Sender: TObject);
    procedure ZjlNoBtnClick(Sender: TObject);
    procedure InportRecBtnClick(Sender: TObject);
    procedure cxDBMemo1DblClick(Sender: TObject);
    procedure KPTTBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SortRecBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure View1DataControllerSummaryAfterSummary(ASender: TcxDataSummary);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1KPDJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1SGDJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBMemo1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure GSMCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure RKDAfterOpen(DataSet: TDataSet);
    procedure FPHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FPHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  Private
    { Private declarations }
    FOpenNo: String;
    FModi: Boolean;
    IsNew: Boolean;
    FStopBatch:Boolean; //禁止批量复制
    FEditType:Integer;
    FDisFocusedItemChanged:Boolean;

    Procedure SetOpenNo(Value: String);
    Procedure SetModi(Value: Boolean);
    procedure SetEditType(Value:Integer);
    Procedure OpenData(aOpenNo: String);
    Function CreateNewNo: String; //获取一个新的号码
    procedure ValidKhBH(aNo:String);     //检查客户编号的有效性
    procedure ValidGcJc(aJc:String);     //检查工厂的有效性
    function GetFPGCCGJE(aFPH,aGCMC:string):Double;  //返回发票的工厂采购金额
    procedure ValisKPTT(akptt:string);  //检查开票抬头的有效性
    procedure ColorCEBox;  //改变差额框的颜色
    procedure EnableQSBtn;  //激活签审按钮状态
  Public
    { Public declarations }
    OnlyView: Boolean; //打开数据时是否只读
    LinkTbl:TDataSet;
    Property OpenNo: String Read FOpenNo Write SetOpenNo;
    Property Modi: Boolean Read FModi Write SetModi;
    property EditType:Integer read FEditType write SetEditType;
  End;

Procedure OpenKptz(aOpenNo: String; aEditType:Integer=0; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Var
  FrmKptzEdit: TFrmKptzEdit;

Implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClient,
  PreviewForm, Sel_CommTbl, DBMemo, Move_Rec , SelBG_KPMx;

{$R *.DFM}

Procedure OpenKptz(aOpenNo: String; aEditType:Integer=0; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmKptzEdit := TFrmKptzEdit.Create(Application);
  With FrmKptzEdit Do Begin
    OpenNo := aOpenNO; //初始打开的入库单号
    OnlyView := aOnlyView; //打开数据时是否只读
    EditType := aEditType;
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmKptzEdit);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmKptzEdit.SetOpenNo(Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then exit;
  FOpenNo := Value;
End;

procedure TFrmKptzEdit.SortRecBtnClick(Sender: TObject);
Var
  Xh: String;
  Idx,XhWid: Integer;
  Dt: TDataSet;
  GRID:TcxGridDBBandedTableView;
Begin
  Dt:=RkdMx;
  GRID:=View1;
  XhWid:=4;
  if (Assigned(Dt)=False) or (Dt.Active=False) then Exit;

  If MessageDlg('确实想排序吗?', mtWarning, [MbYes, MbCancel], 0) <> MrYes Then Exit;
  Dt := GRID.DataController.DataSource.DataSet;
  Grid.BeginUpdate;
  Dt.DisableControls;
  Try
    SortRecBtn.Enabled := False;
    Idx := 0;
    Dt.First;
    While Not Dt.Eof Do Begin
      Inc(Idx);
      Xh := LeftWith0(Idx, xhWid);
      Dt.Edit;
      Dt.FieldByName('序号').AsString := Xh;
      Dt.Post;
      Dt.Next;
    End;
    TCustomADODataSet(Dt).Sort := '序号';
    Dt.First;
  Finally
    SortRecBtn.Enabled := True;
    Dt.EnableControls;
    Grid.EndUpdate;
  End;
end;

Procedure TFrmKptzEdit.SetModi(Value: Boolean);
Begin
  SaveBtn.Enabled := Value;
  If Value = False Then Begin
    If RKD.State In [dsInsert, dsEdit] Then RKD.Post;
    If RkdMx.State In [dsInsert, dsEdit] Then RkdMx.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

procedure TFrmKptzEdit.SetEditType(Value:Integer);
begin
  INportRecBtn.Enabled:= not (Value in [1,2]);
  DelRecBtn.Enabled:= not (Value in [1,2]);
  case Value of
    1:begin   //经理审批
      MemoPnl.Visible:=False;
      btmPnl1.Visible:=False;
      btmPnl2.Visible:=True;
      MemoPnl.Visible:=True;
      caption:='开票通知单  <经理审批>模式';
      if OnlyView then Caption:=Caption+' (只读)';
      JLOKBtn.Enabled:=True;
      jlNoBtn.Enabled:=True;
      ZJLOKBtn.Enabled:=False;
      ZjlNoBtn.Enabled:=False;
    end;
    2: begin   //总经理审批
      MemoPnl.Visible:=False;
      btmPnl1.Visible:=False;
      btmPnl2.Visible:=True;
      MemoPnl.Visible:=True;
      caption:='开票通知单  <总经理审批>模式';
      if OnlyView then caption:=Caption+' (只读)';
      ZJLOKBtn.Enabled:=True;
      ZjlNoBtn.Enabled:=True;
      JLOKBtn.Enabled:=False;
      jlNoBtn.Enabled:=False;
    end;
    else begin  //编辑模式
      btmPnl2.Visible:=False;
      btmPnl1.Visible:=True;
      caption:='开票通知单  <编辑>模式';
      if OnlyView then caption:=Caption+' (只读)';
      ZJLOKBtn.Enabled:=False;
      ZjlNoBtn.Enabled:=False;
      JLOKBtn.Enabled:=False;
      jlNoBtn.Enabled:=False;
    end;
  end;
  if FEditType<>Value then
    FEditType:=Value;
end;

procedure TFrmKptzEdit.InportRecBtnClick(Sender: TObject);
var
  GCMC,recGCMC,WXFPH, sSHCE:string;
  IDs,ID:string;
  IDList,CJList:TStrings;
  Qry:TADOQuery;
  Idx:Integer;
  SHCE:Double;
begin
  WXFPH:=Trim(RKD.FieldByName('发票号').AsString);
  GCMC:=Trim(RKD.FieldByName('工厂简称').AsString);

  IDs:=SelBGKPMX(WXFPH,GCMC);

  if GCMC<>'' then begin
    SampleData(RKD,'工厂简称',GCMC);
    ValidGcJc(GCMC);
  end;

  if WXFPH='' then Exit;

  SampleData(RKD,'发票号',WXFPH);
  sSHCE:=GetFldValue('统计资料','收汇差额','发票号='+addYH(WXFPH));
  SHCE:=StrToFloatDef(sSHCE,0.00);
  SampleData(RKD,'收汇差额',SHCE);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  CJList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 明细数据二 ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      recGCMC:='';  //明细记录中的工厂名称
      Qry.Open;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          RkdMx.Append;
          if RkdMx.State=dsInsert then SampleData(RkdMx,'序号',LeftWith0(RkdMx.RecordCount+1,4));
          CopyRecord(Qry,RkdMx);
          recGCMC:=Trim(Qry.FieldByName('厂家名称').AsString);
          if (recGCMC<>'') and (CJList.IndexOf(recGCMC)=-1) then CJList.Add(recGCMC);
          SampleData(RkdMx,'产品规格',Qry,'产品规格');
          SampleData(RkdMx,'合同编号',Qry,'合同编号');
          SampleData(RkdMx,'采购ID',Qry,'采购ID');
          SampleData(RkdMx,'开票单价',Qry,'收购单价');
          SampleData(RkdMx,'开票金额',Qry,'收购金额');
          if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post;
        end;
      end;
      Qry.Close;
      if CJList.Count>1 then begin
        MessageDlg('一个开票通知单中只能有一个工厂,而您选择了 '+Inttostr(CJList.Count)+' 个工厂的数据,请检查!',mtError,[mbOK],0);
      end;
      if (GCMC='') and (CJList.Count>0) then begin
        GCMC:=CJList.Strings[0];
        ValidGcJc(GCMC);
      end;
    except
      ShowADOCError;
    end;
  finally
    CjList.Free;
    IDList.Free;
    Qry.Free;
  end;

end;

//procedure TFrmKptzEdit.AppRecBtnClick(Sender: TObject);
//var
//  GCMC,recGCMC,WXFPH, sSHCE:string;
//  GCCond,Cond,SpcCond:string;
//  IDs,ID:string;
//  IDList,CJList:TStrings;
//  Qry:TADOQuery;
//  Idx:Integer;
//  SHCE:Double;
//begin
//  GCMC:=Trim(RKD.FieldByName('工厂名称').AsString);
//  WXFPH:=Trim(RKD.FieldByName('发票号').AsString);
//  GCCond:='';
//  if GCMC<>'' then begin
//    GCCond:='厂家名称='+addYH(GCMC);
//  end;
//  if WXFPH='' then begin
//    SpcCond:='where ( ';
//    SpcCond:= SpcCond+'(发票号+厂家名称 not in (Select 发票号+工厂名称 From 开票通知))';
//    SpcCond:= SpcCond+' Or (发票号='+addYH(WXFPH)+' and 厂家名称='+addyh(WXFPH)+'))';
//    WXFPH:= SelTbl('明细数据二','发票号',SpCCond,'','distinct 发票号,厂家名称');
//    if WXFPH<>'' then SampleData(RKD,'发票号',WXFPH);
//  end;
//  if WXFPH='' then Exit;
//  sSHCE:=GetFldValue('统计资料','收汇差额','发票号='+addYH(WXFPH));
//  SHCE:=StrToFloatDef(sSHCE,0.00);
//  SampleData(RKD,'收汇差额',SHCE);
//  Cond:='发票号='+addYH(WXFPH);
//  if GCCond<>'' then Cond:=Cond+' and '+GCCond;
//  IDs:=SelCommTbl('明细数据二',Cond);
//  if IDs='' then Exit;
//  IDList:=TStringList.Create;
//  CJList:=TStringList.Create;
//  SetStrToList(IDs,IDList);
//  Qry:=TADOQuery.Create(Self);
//  Qry.Connection:=SvData.ADOC;
//  Qry.SQL.Text:='Select * From 明细数据二 ';
//  Qry.SQL.Add('Where ID in ('+IDs+')');
//  try
//    try
//      recGCMC:='';  //明细记录中的工厂名称
//      Qry.Open;
//      for Idx:=0 to IDList.Count-1 do begin
//        ID:=IDList.Strings[Idx];
//        if Qry.Locate('ID',ID,[])=True then begin
//          RkdMx.Append;
//          if RkdMx.State=dsInsert then SampleData(RkdMx,'序号',LeftWith0(RkdMx.RecordCount+1,4));
//          CopyRecord(Qry,RkdMx);
//          recGCMC:=Trim(Qry.FieldByName('厂家名称').AsString);
//          if (recGCMC<>'') and (CJList.IndexOf(recGCMC)=-1) then CJList.Add(recGCMC);
//          SampleData(RkdMx,'产品规格',Qry,'产品规格');
//          SampleData(RkdMx,'合同编号',Qry,'合同编号');
//          SampleData(RkdMx,'采购ID',Qry,'采购ID');
//          SampleData(RkdMx,'开票单价',Qry,'收购单价');
//          SampleData(RkdMx,'开票金额',Qry,'收购金额');
//          if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post;
//        end;
//      end;
//      Qry.Close;
//      if CJList.Count>1 then begin
//        MessageDlg('一个开票通知单中只能有一个工厂,而您选择了 '+Inttostr(CJList.Count)+' 个工厂的数据,请检查!',mtError,[mbOK],0);
//      end;
//      if (GCMC='') and (CJList.Count>0) then begin
//        GCMC:=CJList.Strings[0];
//        ValidGcJc(GCMC);
//      end;
//    except
//      ShowADOCError;
//    end;
//  finally
//    CjList.Free;
//    IDList.Free;
//    Qry.Free;
//  end;
//
//end;


Function TFrmKptzEdit.CreateNewNo: String; //获取一个新的号码
Var
  DefaLeft, ssNo: String;
Begin         //OC28JC0001
  DefaLeft:= GetDefaLeft(False)+'KP';
  ssNo := GetNextMaxNo('开票通知', '开票通知号', DefaLeft, XhLen);
  Result := ssNo;
End;

procedure TFrmKptzEdit.cxDBMemo1DblClick(Sender: TObject);
begin
  ModiDBMemo(Sender);
end;

procedure TFrmKptzEdit.cxDBMemo1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss2:string;
begin
  ss2:=VariantAsString(DisplayValue);
  if ss2<>'' then begin
    Set_Prop(PuserName+'特别备注',ss2);
  end;
end;

procedure TFrmKptzEdit.FormShow(Sender: TObject);
begin
  FreshComboBox(GSMCBox.Properties.Items,'公司名称','简称');
  FreshComboBox(AddBox.Properties.Items,'开票通知','邮寄地址');
  KPTTBox.Properties.Items.Assign(GSMCBox.Properties.Items);
  FreshComboBox(BBBox.Properties.Items,'F_外币汇率表','简写');
  FreshComboBox(YWYBox.Properties.Items,'用户表','姓名');
  ZDYBox.Properties.Items.Assign(YWYBox.Properties.Items);

  If Trim(OpenNo)='' then OpenNo:=CreateNewNo ;
  OpenData(OpenNo);
  View1.CustRestoreFromIni();
end;

procedure TFrmKptzEdit.FPHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  INportRecBtn.Click;
end;

procedure TFrmKptzEdit.FPHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sFPH:string;
begin
  sFPH:=VariantAsString(DisplayValue);
  if sFPH='' then Exit;
  if FldValueExist('信用证条款','发票号',sFPH)=False then begin
    ErrorText:='发票号['+SFPH+']不存在！';
    Error:=True;
    Exit;
  end;
  if FldValueExist('信用证条款','发票号',sFPH,'isnull(锁定,0)=1')=False then begin
    ErrorText:='发票号['+SFPH+']没有锁定,不能导入';
    Error:=True;
    Exit;
  end;
end;

procedure TFrmKptzEdit.GCJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhJc:string;
begin
  KhJc:=MySelClient(True,'客户简称');
  if KhJc='' then Exit;
  SampleData(RKD,'工厂简称',KhJc);
  ValidGcJc(KhJc);
end;

procedure TFrmKptzEdit.GCJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhJc:string;
begin
  KhJc:=VariantAsString(DisplayValue);
  if KhJc='' then Exit;
  SampleData(RKD,'工厂简称',KhJc);
  ValidGcJc(KhJc);
end;

procedure TFrmKptzEdit.JLNoBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='UpDate 开票通知 ';
  Qry.SQL.Add(' Set 经理审批=0,');
  Qry.SQL.Add('     经理签名='+addYH('')+',');
  Qry.SQL.Add('     经理日期=GetDate()');
  Qry.SQL.Add('Where 开票通知号='+addYH(OpenNo));
  try
    try
      Qry.ExecSQL;
      SampleData(RKD,'经理审批',False);
      SampleData(RKD,'经理签名','');
      SampleData(RKD,'经理日期',Now,True);
      if RKD.State in [dsInsert,dsEdit] then RKD.Post;
      Modi:=False;
//      SetColor(Self,RKD.FieldByName('经理审批').AsBoolean and
//         RKD.FieldByName('总经理审批').AsBoolean and (OnlyView=False));
      EnableQSBtn;  //激活签审按钮状态
      ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmKptzEdit.JLOKBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='UpDate 开票通知 ';
  Qry.SQL.Add(' Set 经理审批=1,');
  Qry.SQL.Add('     经理签名='+addYH(PuserName)+',');
  Qry.SQL.Add('     经理日期=GetDate()');
  Qry.SQL.Add('Where 开票通知号='+addYH(OpenNo));
  try
    try
      Qry.ExecSQL;
      SampleData(RKD,'经理审批',True);
      SampleData(RKD,'经理签名',PuserName);
      SampleData(RKD,'经理日期',Now,True);
      if RKD.State in [dsInsert,dsEdit] then RKD.Post;
      Modi:=False;
//      SetColor(Self,RKD.FieldByName('经理审批').AsBoolean and
//         RKD.FieldByName('总经理审批').AsBoolean and (OnlyView=False));
      EnableQSBtn;  //激活签审按钮状态
      ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

Procedure TFrmKptzEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := caFree;
End;

Procedure TFrmKptzEdit.OpenData(aOpenNo: String);
Var
  TranSQL,YwyMan: String;
  Lock:Boolean;
Begin
  aOpenNo := Trim(aOpenNo);
  If aOpenNo = '' Then aOpenNo := CreateNewNo; //获取一个新的号码
  TranSQL := '开票通知号=''' + aOpenNO + '''';
  ReplaceSQLSet(RKD, TranSQL);
  ReplaceSQLSet(RKDMx, TranSQL);
  Try
    OpenNo:=aOpenNo ;
    Rkd.Open;
    RkdMx.Open;
    IsNew := Rkd.RecordCount = 0;
    If Rkd.IsEmpty Then Rkd.Append;
    Lock:=RKD.FieldByName('锁定').AsBoolean ;
    Lock:=Lock or RKD.FieldByName('经理审批').AsBoolean ;
    Lock:=Lock or RKD.FieldByName('总经理审批').AsBoolean ;
    if OnlyView or Lock or (EditType=1) or (EditType=2) then begin
      SetColor(Self,False);
      ColorCEBox;  //改变差额框的颜色
    end else begin
      YwyMan:=RKD.FieldByName('业务员名称').AsString;
      if DataCanEdit(Self,YwyMan)=False then begin
        SetColor(Self,False);
        View1.OptionsData.Editing := False;
      end else begin
        SetColor(Self,True);
        View1.OptionsData.Editing := True;
      end;
    end;
    EnableQSBtn;  //激活签审按钮状态
    ColorCEBox;  //改变差额框的颜色
    Modi := False;
  Except
    Raise;
  End;
End;

procedure TFrmKptzEdit.EnableQSBtn;  //激活签审按钮状态
var
  JLOK,ZJLOK:Boolean;
begin
  if RKD.Active=False then Exit;
  JLOK:=RKD.FieldByName('经理审批').AsBoolean;
  ZJLOK:=RKD.FieldByName('总经理审批').AsBoolean;
  case EditType of
    1:begin   //经理审批
      JLOKBtn.Enabled:=not JLOK;
      jlNoBtn.Enabled:=JLOK;
      ZJLOKBtn.Enabled:=False;
      ZjlNoBtn.Enabled:=False;
    end;
    2: begin   //总经理审批
      ZJLOKBtn.Enabled:=not ZJLOK;
      ZjlNoBtn.Enabled:=ZJLOK;
      JLOKBtn.Enabled:=False;
      jlNoBtn.Enabled:=False;
    end;
  end;
end;

Procedure TFrmKptzEdit.RkdNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    FieldByName('开票通知号').AsString := OpenNo;
    FieldByName('日期').AsDateTime := Date;
    FieldByName('币别').AsString := 'RMB';
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('业务员').AsString := PUserName;
    FieldByName('制单员').AsString := PUserName;
    FieldByName('公司抬头').AsString := GetDefaGsmc(True,'简称'); //获取默认的公司名称
    FieldByName('开票抬头').AsString := FieldByName('公司抬头').AsString; //获取默认的公司名称
    ValisKPTT(FieldByName('开票抬头').AsString);
  End;
End;

Procedure TFrmKptzEdit.RkdMxNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('开票通知号').AsString := OpenNo;
    FieldByName('序号').AsString := LeftWith0(RecordCount+1,4);
    SampleData(RkdMx,'币别',RKD,'币别');
  End;
End;

Procedure TFrmKptzEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Var
  w: Word;
Begin
  If SaveBtn.Enabled Then Begin
    w := MessageDlg('开票通知数据已经修改,您想保存数据吗?', mtWarning, MbYesNoCancel, 0);
    Case w Of
      MrYes: SaveBtn.Click;
      MrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmKptzEdit.FormCreate(Sender: TObject);
begin
  EditType:=-1;
end;

Procedure TFrmKptzEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

procedure TFrmKptzEdit.SaveasBtnClick(Sender: TObject);
var
  asNo:string;
begin
  asNo:=CreateNewNo;
  if MessageDlg('将另存为开票通知号'+asNo+#13+'您确认另存吗?',mtWarning,[mbYes,mbCancel],0)<>mrYes then Exit;
  FDisFocusedItemChanged:=True;
  if SaveAsData(RKD,'开票通知','开票通知号',asNo,'') and
    SaveAsData(RkdMx,'开票通知明细','开票通知号',asNo,'') then begin
    OpenData(asNo);
    ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
  end;
end;

function TFrmKptzEdit.GetFPGCCGJE(aFPH,aGCMC:string):Double;  //返回发票的工厂采购金额
var
  Qry:TADOQuery;
begin
  Result:=0;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select 发票号,厂家名称,sum(收购金额) as 工厂金额 From dbo.明细数据一';
  Qry.SQL.Add('Where 发票号='+addYH(aFPH));
  Qry.SQL.Add(' and 厂家名称='+addYH(aGCMC));
  Qry.SQL.Add('Group By 发票号,厂家名称');
  try
    try
      Qry.Open;
      if Qry.RecordCount>0 then begin
        Result:=Qry.FieldByName('工厂金额').AsFloat;
      end;
      Qry.Close;
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmKptzEdit.GSMCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sJc, sadd:string;
begin
  sJc:=VariantAsString(DisplayValue);
  sadd:=GetFldValue('公司名称','中文地址','简称='+AddYH(sJc));
  if sadd<>'' then
    SampleData(RKD,'邮寄地址',sadd); 
end;

procedure TFrmKptzEdit.ColorCEBox;  //改变差额框的颜色
var
  CE:Double;
begin
  if RKD.Active=False then Exit;
  CE:=RKD.FieldByName('开票差额').AsFloat;
  If CE=0 then
    KPCEBox.Style.Color:=clBtnFace
  else if CE>0 then
    KPCEBox.Style.Color:=clYellow
  else
    KPCEBox.Style.Color:=clRed;
end;

Procedure TFrmKptzEdit.SaveBtnClick(Sender: TObject);
Var
  NewBh, NowBh, WxFPH, GCMC: String;
  Mark:TBookmark ;
  KPJe,FPJe,CE:Double;
  isCLWC:Boolean;  //处理完成
  oldSc:TDataSetNotifyEvent;
Begin
  Screen.Cursor:= crSQLWait;
  try
  NowBh := Trim(Rkd.FieldByName('开票通知号').AsString);
  If IsNew Then Begin
    NewBh := CreateNewNo; //获取一个新的号码
    If NowBh <> NewBh Then Begin
      OpenNo := NewBh;
      Rkd.Edit;
      Rkd.FieldByName('开票通知号').AsString := NewBh;
    End;
  End;
  OpenNo := Trim(NoBox.Text);
  with Rkd do begin
    First;
    SampleData(RKD,'开票通知号',OpenNo);
    Next;
    while not Eof do Delete;
    First;
  end;
  KPJe:=0;
  isCLWC:=True;  //初始处理完成为真
  with RkdMx do begin
    Mark:=GetBookmark;
    DisableControls ;
    First;
    While Not Eof Do Begin
      KPJe:=KPJe+RkdMx.FieldByName('收购金额').AsFloat;
      SampleData(RkdMx,'开票通知号',OpenNo);
      SampleData(RkdMx,'工厂编号',RKD);
      SampleData(RkdMx,'工厂简称',RKD);
      SampleData(RkdMx,'工厂名称',RKD);
      if FieldByName('处理完成').AsBoolean=False then begin
        isCLWC:=False;   //处理完成
      end;
      Next;
    end;
    If BookmarkValid(Mark) then GotoBookmark(Mark)
    else First ;
    EnableControls;
  End;
  SampleData(RKD,'处理完成',isCLWC);
  WxFPH:=Trim(RKD.FieldByName('发票号').AsString);
  GCMC:=Trim(RKD.FieldByName('工厂名称').AsString);
  FPJe:=GetFPGCCGJE(WxFPH,GCMC);  //返回发票的工厂采购金额
  CE:= StrToFloatDef(FormatFloat('0.00',FPJE-KPJE),0);
  SampleData(RKD,'开票差额',CE,2);
  ColorCEBox;  //改变差额框的颜色
  if (CE<>0) then
    SampleData(RKD,'需审批',True)
  else
    SampleData(RKD,'需审批',False);
  if RKD.State in [dsInsert,dsEdit] then RKD.Post;  //将数据表转换至POST状态
  if RKDMx.State in [dsInsert,dsEdit] then RKDMx.Post;  //将数据表转换至POST状态
  Try
    SvData.AdoC.BeginTrans;
    Rkd.UpdateBatch;
    RkdMx.UpdateBatch;
    SvData.AdoC.CommitTrans;
    if Assigned(LinkTbl) and LinkTbl.Active then begin
      oldSc:=Linktbl.AfterScroll;
      LinkTbl.AfterScroll:=nil;
      if IsNew then begin
        LinkTbl.Append;
      end else begin
        LinkTbl.Locate('开票通知号',OpenNo,[]);
      end;
      CopyRecord(RKD,LinkTbl);
      LinkTbl.AfterScroll:=oldSc;
    end;
    IsNew := False;
    Modi:=False;
  Except
    SvData.AdoC.RollbackTrans;
    Raise;
  End;
  finally
    Screen.Cursor := crDefault;
  end;
//  ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
End;

Procedure TFrmKptzEdit.ExpBtnClick(Sender: TObject);
Begin
  If ExpBtn.Down Then Begin
    ExpBtn.Glyph.Assign(ExPImg.Picture.Graphic);
    Pnl2.Visible := True;
  End
  Else Begin
    ExpBtn.Glyph.Assign(UnExPImg.Picture.Graphic);
    Pnl2.Visible := False;
  End;
End;

Procedure TFrmKptzEdit.RkdMxAfterOpen(DataSet: TDataSet);
Begin
  FDisFocusedItemChanged:=False;
  INportRecBtn.Enabled := True and (not OnlyView);
  DelRecBtn.Enabled := InportRecBtn.Enabled;
  UpRecBtn.Enabled := InportRecBtn.Enabled;
  DnRecBtn.Enabled := InportRecBtn.Enabled;
  SortRecBtn.Enabled := InportRecBtn.Enabled;
End;

procedure TFrmKptzEdit.RkdMxBeforeClose(DataSet: TDataSet);
begin
  FDisFocusedItemChanged:=True;
end;

Procedure TFrmKptzEdit.RkdMxAfterClose(DataSet: TDataSet);
Begin
  INportRecBtn.Enabled := False;
  DelRecBtn.Enabled := InportRecBtn.Enabled;
  UpRecBtn.Enabled := InportRecBtn.Enabled;
  DnRecBtn.Enabled := InportRecBtn.Enabled;
  SortRecBtn.Enabled := InportRecBtn.Enabled;
End;

Procedure TFrmKptzEdit.NewBtnClick(Sender: TObject);
Var
  NewNo: String;
Begin
  If Modi Then Begin
    Case MessageDlg('开票通知数据已经修改,您想保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveBtn.Click;
      MrCancel: Exit;
    End;
  End;
  NewNo := '';
  OpenData(NewNO);
End;

procedure TFrmKptzEdit.RKDAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmKptzEdit.RKDAfterOpen(DataSet: TDataSet);
begin
  ColorCEBox;  //改变差额框的颜色
end;

procedure TFrmKptzEdit.RkdMxAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmKptzEdit.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  if IsAdmin = False then begin
    MessageDlg('您不是系统管理员,无权删除数据!', mtWarning,
      [mbOK], 0);
    Abort;
    Exit;
  end;
  If MessageDlg('您确实想删除该开票通知号['+OpenNo+']吗?'+#13+
    '注意:删除后不能恢复!',mtWarning,[mbYes,mbCancel],0)<>MrYes Then
    Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From 开票通知';
  Qry.SQL.Add('Where ((开票通知号='+AddYH(OpenNo)+') Or (开票通知号=''''));');
  Qry.SQL.Add('');
  Qry.SQL.Add('Delete From 开票通知明细');
  Qry.SQL.Add('Where ((开票通知号='+AddYH(OpenNo)+') Or (开票通知号=''''))');
  try
    Modi:=False;
    try
      Qry.ExecSQL;
      ShowMessage('系统通知:开票通知['+OpenNo+']已经删除!');
      ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
    except
      ShowADOCError;
    end;
    NewBtn.Click ;
    Modi:=False;
  finally
    Qry.Free;
  end;
  ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
end;

procedure TFrmKptzEdit.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  aNo:string;
  Back:Boolean;
begin
  If VarType(DisplayValue) = VarNULL then Exit;
  aNo:=Trim(VarAsType(DisplayValue,varString));
  if aNo='' then begin
    DisplayValue:=OpenNo;
    NoBox.Text:=OpenNO;
    Exit;
  end;
  Back:=False;
  if FldValueExist('开票通知','开票通知号',aNo)=True then begin
    if AllowAccessBill('开票通知','开票通知号',aNo,'工厂简称')=False then begin
      Exit;
    end;
    If MessageDlg('您输入的号码['+aNo+']是一个存在的号码,您是想打开吗?',MtWarning,[MbYes,MbCancel],0)=MrYes then begin
      If Modi then begin
        case MessageDlg('当前数据已经修改,您需要保存吗?',mtWarning,[MbYes,MbNo,MbCancel],0) of
          mrYes: SaveBtn.Click;
          mrNo: Modi:=False;
          mrCancel: Back:=True;
        end;
      end;
      If Back=False Then begin
        OpenData(aNo);
        Exit;
      end;
    end Else Begin
      Back:=True;
    end;
  end;
  if Back then begin  //撤消输入
    DisplayValue:=OpenNo;
    NoBox.Text:=OpenNO;
    Exit;
  end;
  OpenNo:=aNo;     //否则接受输入的号码
end;

procedure TFrmKptzEdit.DelRecBtnClick(Sender: TObject);
begin
  If View1.DataController.Controller.SelectedRecordCount = 0 then begin
    BleepSound(2);
    ShowMessage('要删除数据,请先选择行!');
    Exit;
  end;
  View1.DataController.Controller.DeleteSelection ;
end;

procedure TFrmKptzEdit.DnRecBtnClick(Sender: TObject);
Var
  CurLine, Cnt, ToRow, XhIdx, IDx,XhWid: Integer;
  Dt: TDataSet;
  sXh, GoToXh: String;
  GRID:TcxGridDBBandedTableView;
Begin
  Dt:=RkdMx;
  GRID:=View1;
  XhWid:=4;
  if (Assigned(Dt)=False) or (Dt.Active=False) then Exit;

  XhIdx := Grid.GetItemIndex('序号');
  If XhIdx = -1 Then Begin
    ShowMessage('不能定位序号列!');
    Exit;
  End;
  CurLine := Grid.DataController.RecNo;
  Cnt := Grid.DataController.RecordCount;
  If Cnt = 0 Then Begin
    ShowMessage('没有记录!');
    Exit;
  End;
  If CurLine = -1 Then Begin
    ShowMessage('请先选择一条记录!');
    Exit;
  End;
  ToRow := GetMoveTOLine(CurLine, Cnt, 1); //获取要移动至的行号
  If ToRow = -9999 Then Exit;
  If ToRow > Cnt Then ToRow := Cnt;
  If ToRow <= 0 Then ToRow := 1;

  Grid.BeginUpdate;
  Dt.DisableControls;
  Try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    While Not Dt.Eof Do Begin
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      If Idx < CurLine Then Begin
        sXh := LeftWith0(Idx, XhWid);
      End
      Else
        If IDx = CurLine Then Begin
        sXh := LeftWith0(ToRow, XhWid);
      End
      Else
        If (IDx > CurLine) And (IDx <= ToRow) Then Begin
        sXh := LeftWith0(Idx - 1, XhWid);
      End
      Else
        sXh := LeftWith0(Idx, XhWid);
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    End;
    Grid.DataController.ClearSelection;
    TCustomADODataSet(Dt).Sort := '序号';
    GoToXh := LeftWith0(ToRow, XhWid);
    If Dt.Locate('序号', GoToXh, []) = False Then
      Dt.First;
  Finally
    Dt.EnableControls;
    Grid.EndUpdate;
  End;
end;

procedure TFrmKptzEdit.PrintBtnClick(Sender: TObject);
var
  aNo:String;
  Cs,GsMC:String;
begin
  If Modi Then SaveBtn.Click ;
  aNo:=Trim(NoBox.Text);
  GsMC:=Trim(RKD.FieldByName('公司抬头').AsString);
  LocateGsMc(GsMC);
  AddPrnTask('开票通知',aNo);
  Cs:=GetRptList('开票通知','开票通知单');
  ViewReport(Self,cs,Cs,'','开票通知','开票通知号',aNo);
end;

procedure TFrmKptzEdit.NoBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);        
var
  ss:String;
begin
  Exit;
  If Modi then begin
    case MessageDlg('数据已经修改了,您需要保存数据吗?',mtWarning,[mbYes,mbNo,mbCancel],0) of
      mrYes : SaveBtn.Click ;
      mrCancel: exit;
    end;
  end;
  ss:=SelTbl('开票通知','开票通知号',AddKhJcLimitCond(ViewDataCond,'工厂简称'),'日期','开票通知号,日期,工厂简称,工厂名称,发票号,是否已付过货款,是否已收汇,业务员,制单员,需审批,经理审批,经理签名,总经理审批,总经理签名,锁定');
  if ss='' then Exit;
  OpenData(ss);
end;

procedure TFrmKptzEdit.ValidGcJc(aJc:String);     //检查工厂的有效性
var
  Qry:TADOQuery;
begin
  if Trim(aJc)='' then Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  try
    Qry.SQL.Text:='Select * From 客户表';
    Qry.SQL.Add('Where 客户编号='+ADDYH(aJc)+' or 客户简称='''+aJc+'''');
    Qry.SQL.Add(' or 客户名称='+addYH(aJc));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(Rkd,'工厂编号',Qry,'客户编号');
      SampleData(RKD,'工厂简称',Qry,'客户简称');
      SampleData(Rkd,'工厂名称',Qry,'客户名称');
      SampleData(Rkd,'工厂电话',Qry,'客户电话');
      SampleData(Rkd,'工厂传真',Qry,'客户传真');
      SampleData(Rkd,'工厂联系人',Qry,'客户联系人');
    end else begin
      CopyTo(Qry.SQL.Text);
      ShowMessage('警告:未发现客户编号或简称['+aJC+'],请检查!');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;  // try    
end;

procedure TFrmKptzEdit.ValidKhBH(aNo:String);     //检查客户编号的有效性
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  try
    Qry.SQL.Text:='Select 客户编号,客户简称,客户名称 From 客户表';
    Qry.SQL.Add('Where 客户编号='+ADDYH(aNo)+' or 客户简称 like ''%'+aNO+'%''');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,RKD);
    end else begin
      ShowMessage('警告:未发现客户编号或简称['+aNo+'],请检查!');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;  // try    
end;

procedure TFrmKptzEdit.KhBhBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  aNo:string;
begin
  aNo:=MySelClient(True,'客户简称');
  if aNo<>'' then ValidKhBh(aNo);
end;

procedure TFrmKptzEdit.KhBhBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  aNo:string;
begin
  aNo:=VariantAsString(DisplayValue);
  if Trim(aNo)='' then Exit;
  if FldValueExist('客户表','客户简称',aNo)=False then begin
    ErrorText:='客户简称不存在!';
    Error:=True;
    Exit;
  end;
  ValidKhBH(aNo);     //检查客户编号的有效性
end;

procedure TFrmKptzEdit.ValisKPTT(akptt:string);  //检查开票抬头的有效性
var
  Qry:TADOQuery;
  ss,ss2:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 公司名称';
  Qry.SQL.Add('Where 中文名称='+addYH(akptt));
  Qry.SQL.Add('OR 英文名称='+addYH(akptt));
  Qry.SQL.Add('OR 简称='+addYH(akptt));
  try
    try
      Qry.Open;
      ss:='请于  月  日前寄至我司，请寄至我司新地址。票开我司新的帐户，'+#13;
      ss:=ss+' 开户行：'+Trim(Qry.FieldByName('开户银行').AsString);
      ss:=ss+' 帐号：'+Trim(Qry.FieldByName('国内帐号').AsString)+#13;
      ss:=ss+' 如有任何问题，请速与我司联系。';
      ss2:=Get_Prop(PuserName+'特别备注','');
      if ss2<>'' then ss:=ss2;
      SampleData(RKD,'特别备注',ss);
      SampleData(RKD,'邮寄地址',Qry,'中文地址');
      Qry.Close;
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmKptzEdit.KPTTBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  ss:=VariantAsString(DisplayValue);
  SampleData(RKD,'开票抬头',ss);
  if ss='' then Exit;
  ValisKPTT(ss);
end;

procedure TFrmKptzEdit.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

Procedure TFrmKptzEdit.StopBatchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmKptzEdit.UpRecBtnClick(Sender: TObject);
Var
  CurLine, Cnt, ToRow, XhIdx, IDx,XhWid: Integer;
  Dt: TDataSet;
  sXh, GoToXh: String;
  GRID:TcxGridDBBandedTableView;
Begin
  Dt:=RkdMx;
  GRID:=View1;
  XhWid:=4;
  if (Assigned(Dt)=False) or (Dt.Active=False) then Exit;

  XhIdx := GRID.GetItemIndex('序号');
  If XhIdx = -1 Then Begin
    ShowMessage('不能定位序号列!');
    Exit;
  End;
  CurLine := GRID.DataController.RecNo;
  Cnt := Grid.DataController.RecordCount;
  If Cnt = 0 Then Begin
    ShowMessage('没有记录!');
    Exit;
  End;
  If CurLine = -1 Then Begin
    ShowMessage('请先选择一条记录!');
    Exit;
  End;
  ToRow := GetMoveTOLine(CurLine, Cnt, -1); //获取要移动至的行号
  If ToRow = -9999 Then Exit;
  If ToRow > Cnt Then ToRow := Cnt;
  If ToRow <= 0 Then ToRow := 1;

  Grid.BeginUpdate;
  Dt.DisableControls;
  Try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    IDx := 0;
    While Not Dt.Eof Do Begin
      Inc(Idx);
      sXh := LeftWith0(Idx, XhWid);
      If IDx < ToRow Then Begin
        sXh := LeftWith0(Idx, XhWid);
      End
      Else Begin
        If (IDx < CurLine) Then Begin
          sXh := LeftWith0(Idx + 1, XhWid);
        End
        Else Begin
          If IDx = CurLine Then Begin
            sXh := LeftWith0(ToRow, XhWid);
          End
          Else Begin
            sXh := LeftWith0(Idx, XhWid);
          End;
        End
      End;
      SampleData(Dt, '序号', sXh);
      Dt.Next;
    End;
    TCustomADODataSet(Dt).Sort := '序号';
    Grid.DataController.ClearSelection;
    GoToXh := LeftWith0(ToRow, XhWid);
    If Dt.Locate('序号', GoToXh, []) = False Then
      Dt.First;
  Finally
    Dt.EnableControls;
    Grid.EndUpdate;
  End;
end;

procedure TFrmKptzEdit.PopupMenu1Popup(Sender: TObject);
begin
  StopBatchMnu.Checked := FStopBatch;
end;

procedure TFrmKptzEdit.View1DataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  Value:Double;
begin
  View1.GetFooterSumItemValue(Value,'开票金额');
  SampleData(RKD,'开票总金额',Value,2);
end;

procedure TFrmKptzEdit.View1KPDJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  vv:=VariantAsNumber(DisplayValue);
  Fld:='开票单价';
  SampleData(RkdMx,Fld,vv,2);
  SampleData(RkdMx,'开票金额','数量','开票单价',2,'*');
end;

procedure TFrmKptzEdit.View1SGDJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  vv:=VariantAsNumber(DisplayValue);
  Fld:='收购单价';
  SampleData(RkdMx,Fld,vv,2);
  SampleData(RkdMx,'收购金额','数量','收购单价',2,'*');
end;

procedure TFrmKptzEdit.View1SLDWHeaderClick(Sender: TObject);
var
  Fld:string;
  ss,Oldss:string;
  Dt: TDataSet;
  Mark: TBookMark;
Begin
  if CtrlisDown=False then Exit;
  if FStopBatch then Exit;  //禁止批量复制
  if (Sender is TcxGridDBBandedColumn) then begin
    Fld:=(Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
  end else if (Sender is TcxGridDBColumn) then begin
    Fld:=(Sender as TcxGridDBColumn).DataBinding.FieldName;
  end else begin
    Exit;
  end;
  Dt := View1.DataController.DataSet;
  If Not (Assigned(Dt) And Dt.Active) Then Exit;
  if Dt.FindField(Fld)=nil then Exit;
  If MessageDlg('此操作将批量填写['+Fld+'],您确实想批量填写吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes Then Exit;
  Mark := Dt.GetBookmark;
  View1.BeginUpdate;
  Try
    Dt.First;
    Oldss := '';
    While Not Dt.Eof Do Begin
      ss := Trim(Dt.FieldByName(Fld).AsString);
      If ss <> '' Then begin
        Oldss := ss;
      end;
      If ss = '' Then Begin
        SampleData(Dt, Fld, OLDss);
      End;
      Dt.Next;
    End;
    If Dt.BookmarkValid(Mark) And (Dt.RecordCount > 0) Then
      Dt.GotoBookmark(Mark)
    Else
      Dt.First;
  Finally
    View1.EndUpdate;
  End;
end;

procedure TFrmKptzEdit.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld:string;
begin
  vv:=VariantAsNumber(DisplayValue);
  Fld:='数量';
  SampleData(RkdMx,Fld,vv,2);
  SampleData(RkdMx,'收购金额','数量','收购单价',2,'*');
  SampleData(RkdMx,'开票金额','数量','开票单价',2,'*');
end;

procedure TFrmKptzEdit.ZjlNoBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='UpDate 开票通知 ';
  Qry.SQL.Add(' Set 总经理审批=0,');
  Qry.SQL.Add('     总经理签名='+addYH('')+',');
  Qry.SQL.Add('     总经理日期=GetDate()');
  Qry.SQL.Add('Where 开票通知号='+addYH(OpenNo));
  try
    try
      Qry.ExecSQL;
      SampleData(RKD,'总经理审批',False);
      SampleData(RKD,'总经理签名','');
      SampleData(RKD,'总经理日期',Now,True);
      if RKD.State in [dsInsert,dsEdit] then RKD.Post;
      Modi:=False;
//      SetColor(Self,RKD.FieldByName('经理审批').AsBoolean and
//         RKD.FieldByName('总经理审批').AsBoolean and (OnlyView=False));
      EnableQSBtn;  //激活签审按钮状态
      ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmKptzEdit.ZjlOkBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='UpDate 开票通知 ';
  Qry.SQL.Add(' Set 总经理审批=1,');
  Qry.SQL.Add('     总经理签名='+addYH(PuserName)+',');
  Qry.SQL.Add('     总经理日期=GetDate()');
  Qry.SQL.Add('Where 开票通知号='+addYH(OpenNo));
  try
    try
      Qry.ExecSQL;
      SampleData(RKD,'总经理审批',True);
      SampleData(RKD,'总经理签名',PuserName);
      SampleData(RKD,'总经理日期',Now,True);
      if RKD.State in [dsInsert,dsEdit] then RKD.Post;
      Modi:=False;
//      SetColor(Self,RKD.FieldByName('经理审批').AsBoolean and
//         RKD.FieldByName('总经理审批').AsBoolean and (OnlyView=False));
      EnableQSBtn;  //激活签审按钮状态
      ReOpenLinkTbl(LinkTbl,'开票通知号',OpenNo);  //打开连接数据库并且重新定位
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

End.

