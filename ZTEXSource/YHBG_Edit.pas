Unit YHBG_Edit;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  RXCtrls, ExtCtrls, rxToolEdit, RXDBCtrl, Buttons, StdCtrls, Mask, DBCtrlsEh,
  DBCtrls, Grids, DBGridEh, Db, ADODB, DBActns, ActnList, Variants,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxTextEdit, cxButtonEdit, cxCurrencyEdit, cxBlobEdit,
  cxDropDownEdit, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxDBEdit, cxCalendar, cxContainer,
  cxMaskEdit, AutoPnl, cxCheckBox, cxGridBandedTableView,
  cxGridDBBandedTableView, cxMemo, Menus, StdActns, AutoGrpBox, ComCtrls,
  ImgList, ShellAPI, CommCtrl, siComp, siLngLnk, Base_Frm;

Type
  TFrmYHBGEdit = Class(TFrmBase)
    dsMain: TDataSource;
    dsDtl: TDataSource;
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    RxLabel1: TRxLabel;
    Label1: TLabel;
    NoBox: TcxButtonEdit;
    Pnl2: TAutoPanel;
    cdsMain: TADOQuery;
    cdsDtl: TADOQuery;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    AutoPanel3: TAutoPanel;
    AutoPanel4: TAutoPanel;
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
    View1XH: TcxGridDBBandedColumn;
    cdsAtt: TADOQuery;
    Label3: TLabel;
    JBRBox: TcxDBButtonEdit;
    Label4: TLabel;
    GSTTBox: TcxDBButtonEdit;
    AutoPanel2: TAutoPanel;
    AutoGrpBox1: TAutoGrpBox;
    AutoGrpBox2: TAutoGrpBox;
    cxDBMemo1: TcxDBMemo;
    attImageList: TImageList;
    attImageList2: TImageList;
    attListView: TListView;
    attPopMenu: TPopupMenu;
    OpenAttMnu: TMenuItem;
    N2: TMenuItem;
    addAttMnu: TMenuItem;
    delAttmnu: TMenuItem;
    N3: TMenuItem;
    OpenDialog1: TOpenDialog;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    N4: TMenuItem;
    N5: TMenuItem;
    LisMnu: TMenuItem;
    rptMnu: TMenuItem;
    siLangLinked1: TsiLangLinked;
    YHRYBox: TcxDBButtonEdit;
    Label7: TLabel;
    OpenTimer: TTimer;
    AppRecBtn: TSpeedButton;
    AddRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    View1DDH: TcxGridDBBandedColumn;
    View1YHRQ: TcxGridDBBandedColumn;
    View1YHZL: TcxGridDBBandedColumn;
    View1SCBM: TcxGridDBBandedColumn;
    View1CPFL: TcxGridDBBandedColumn;
    View1CPBH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1DDSL: TcxGridDBBandedColumn;
    View1OKSL: TcxGridDBBandedColumn;
    View1CJSL: TcxGridDBBandedColumn;
    View1BHGWT: TcxGridDBBandedColumn;
    View1JYJG: TcxGridDBBandedColumn;
    View1MEMO: TcxGridDBBandedColumn;
    View1CLYJ: TcxGridDBBandedColumn;
    View1BHGSL: TcxGridDBBandedColumn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure cdsMainNewRecord(DataSet: TDataSet);
    Procedure cdsDtlNewRecord(DataSet: TDataSet);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ExitBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure ExpBtnClick(Sender: TObject);
    Procedure cdsDtlAfterOpen(DataSet: TDataSet);
    Procedure cdsDtlAfterClose(DataSet: TDataSet);
    Procedure NewBtnClick(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsDtlAfterEdit(DataSet: TDataSet);
    procedure cxDBButtonEdit4PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DelBtnClick(Sender: TObject);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure DelRecBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cxDBButtonEdit4PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure KhBhBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure KhBhBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure View1SLDWHeaderClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure cdsAttAfterOpen(DataSet: TDataSet);
    procedure addAttMnuClick(Sender: TObject);
    procedure delAttmnuClick(Sender: TObject);
    procedure JBRBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GSTTBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure attPopMenuPopup(Sender: TObject);
    procedure OpenAttMnuClick(Sender: TObject);
    procedure rptMnuClick(Sender: TObject);
    procedure LisMnuClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1HTBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure AddRecBtnClick(Sender: TObject);
    procedure View1DDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1DDHHeaderClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure View1DDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  Private
    { Private declarations }
    FOpenNo: String;
    FModi: Boolean;
    IsNew: Boolean;
    FStopBatch:Boolean; //禁止批量复制
    CtrlisDown:Boolean;
    ShiftisDown:Boolean;

    Procedure SetOpenNo(Value: String);
    Procedure SetModi(Value: Boolean);
    Procedure OpenData(aOpenNo: String);
    Function CreateNewNo: String; //获取一个新的号码
    procedure ValidKhBH(aNo:String);     //检查客户编号的有效性
    procedure ValidGcJc(aJc:String);     //检查工厂的有效性
    procedure AddAttView(aFile:string);  //加入附件至
    function GetCdsMD5Code(cdsSet:TDataSet):string;  //获取当前数据集记录的 MD5 码
  Public
    { Public declarations }
    OnlyView: Boolean; //打开数据时是否只读
    LinkTbl:TDataSet;
    Property OpenNo: String Read FOpenNo Write SetOpenNo;
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Procedure OpenYHBG(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Var
  FrmYHBGEdit: TFrmYHBGEdit;

Implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClientNew,
  PreviewForm, Sel_CommTbl,Sel_DDH, Grid_Style,Product_New ;

{$R *.DFM}

Procedure OpenYHBG(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmYHBGEdit := TFrmYHBGEdit.Create(Application);
  With FrmYHBGEdit Do Begin
    OpenNo := aOpenNO; //初始打开的入库单号
    OnlyView := aOnlyView; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmYHBGEdit);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmYHBGEdit.SetOpenNo(Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then exit;
  FOpenNo := Value;
End;

Procedure TFrmYHBGEdit.SetModi(Value: Boolean);
Begin
  SaveBtn.Enabled := Value;
  If Value = False Then Begin
    If cdsMain.State In [dsInsert, dsEdit] Then cdsMain.Post;
    If cdsDtl.State In [dsInsert, dsEdit] Then cdsDtl.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Function TFrmYHBGEdit.CreateNewNo: String; //获取一个新的号码
Var
  DefaLeft, ssNo, Yea: String;
Begin
  Yea:=FormatDateTime('yyyy',Date);
  case StrToIntDef(Yea,0) of
    0..2015: Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
    2016..9999: Yea:= '1'+Copy(Yea,4,1);
    else Yea:=Copy(Yea,1,1)+Copy(Yea,4,1);
  end;
  DefaLeft:= 'QC'+Yea;
  ssNo := GetNextMaxNo('验货报告', '验货单号', DefaLeft, XhLen);
  Result := ssNo;
End;

Procedure TFrmYHBGEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := caFree;
End;

Procedure TFrmYHBGEdit.OpenData(aOpenNo: String);
Var
  TranSQL,YwyMan: String;
  Lock:Boolean;
Begin
  aOpenNo := Trim(aOpenNo);
  If aOpenNo = '' Then aOpenNo := CreateNewNo; //获取一个新的号码
  TranSQL := '验货单号=''' + aOpenNO + '''';
  ReplaceSQLSet(cdsMain, TranSQL);
  ReplaceSQLSet(cdsDtl, TranSQL);
  ReplaceSQLSet(cdsAtt, TranSQL);
  Try
    OpenNo:=aOpenNo ;
    cdsMain.Open;
    cdsDtl.Open;
    cdsAtt.Open;
    IsNew := cdsMain.RecordCount = 0;
    If cdsMain.IsEmpty Then cdsMain.Append;
    If cdsDtl.IsEmpty Then cdsDtl.Append;
    Lock:=cdsMain.FieldByName('锁定').AsBoolean ;
    if OnlyView or Lock then begin
      SetColor(Self,False);
      View1.OptionsData.Editing := False;
    end else begin
      YwyMan:=cdsMain.FieldByName('业务员名称').AsString;
      if DataCanEdit(Self,YwyMan)=False then begin
        SetColor(Self,False);
        View1.OptionsData.Editing := False;
      end else begin
        SetColor(Self,True);
        View1.OptionsData.Editing := True;
      end;
    end;
    Modi := False;
  Except
    Raise;
  End;
End;

procedure TFrmYHBGEdit.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  If Trim(OpenNo)='' then OpenNo:=CreateNewNo ;
  OpenData(OpenNo);
  View1.CustRestoreFromIni();
  FreshComboBox(TcxComboBoxProperties(View1SCBM.Properties).Items,'F_生产部门','生产部门');
  FreshComboBox(TcxComboBoxProperties(View1BHGWT.Properties).Items,'F_生产部门不合格问题表','不合格问题');


end;

Procedure TFrmYHBGEdit.cdsMainNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    FieldByName('验货单号').AsString := OpenNo;
    FieldByName('日期').AsDateTime := Date;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('验货人员').AsString := PUserName;
    FieldByName('业务员').AsString := PUserName;
    FieldByName('公司抬头').AsString := GetDefaGsmc(True); //获取默认的公司名称
  End;
End;

Procedure TFrmYHBGEdit.cdsDtlNewRecord(DataSet: TDataSet);
var
  sXH:string;
Begin
  sXH := GetNext_XHNO(cdsDtl);
  With DataSet Do Begin
    Edit;
    FieldByName('验货单号').AsString := OpenNo;
    SampleData(cdsDtl,'验货日期',Date);
    FieldByName('序号').AsString := sXH;
  End;
End;

Procedure TFrmYHBGEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
Var
  w: Word;
Begin
  If SaveBtn.Enabled Then Begin
    w := MessageDlg('通知单数据已经修改,您想保存数据吗?', mtWarning, MbYesNoCancel, 0);
    Case w Of
      MrYes: SaveBtn.Click;
      MrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmYHBGEdit.FormCreate(Sender: TObject);
begin
   RegisterFormClass('验货报告');
end;

procedure TFrmYHBGEdit.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  CtrlisDown := ssCtrl in Shift;
  ShiftisDown:= ssShift in Shift;
end;

procedure TFrmYHBGEdit.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  CtrlisDown := False;
  ShiftisDown:= False;
end;

Procedure TFrmYHBGEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmYHBGEdit.SaveBtnClick(Sender: TObject);
Var
  NewBh, NowBh, DDH, AllDDHs, JYJG, ZJYJG: String;
  Mark:TBookmark ;
Begin
  NowBh := Trim(cdsMain.FieldByName('验货单号').AsString);
  If IsNew Then Begin
    NewBh := CreateNewNo; //获取一个新的号码
    If NowBh <> NewBh Then Begin
      OpenNo := NewBh;
      cdsMain.Edit;
      cdsMain.FieldByName('验货单号').AsString := NewBh;
    End;
  End;
  OpenNo := Trim(NoBox.Text);
  with cdsMain do begin
    First;
    SampleData(cdsMain,'验货单号',OpenNo);
    Next;
    while not Eof do Delete;
    First;
  end;
  AllDDHs := ',';
  ZJYJG := '合格';  //总检验结果
  with cdsDtl do begin
    Mark:=GetBookmark;
    DisableControls ;
    First;
    While Not Eof Do Begin
      SampleData(cdsDtl,'验货单号',OpenNo);
      DDH := GetSS(cdsDtl,'订单号');
      JYJG := GetSS(cdsDtl,'检验结果');
      if (DDH<>'') and (Pos(','+DDH+',',AllDDHs)=0) then begin
        AllDDHs := AllDDHs + DDH +',';
      end;
      if (JYJG<>'合格') and (JYJG>'') then begin
        if ZJYJG='合格' then ZJYJG:=JYJG;      //修改总检验结果
      end;
      Next;
    end;
    If BookmarkValid(Mark) then GotoBookmark(Mark)
    else First ;
    EnableControls;
  End;
  Delete(AllDDHs,1,1);
  if Copy(AllDDHs,Length(AllDDHs),1)=',' then begin
    AllDDHs := Copy(AllDDHs,1,Length(AllDDHs)-1);
  end;
  SampleData(cdsMain,'订单号',AllDDHs);
  SampleData(cdsMain,'状态',ZJYJG);   //总检验结果

  with cdsAtt do begin
    Mark:=GetBookmark;
    DisableControls ;
    First;
    While Not Eof Do Begin
      SampleData(cdsAtt,'验货单号',OpenNo);
      Next;
    end;
    If BookmarkValid(Mark) then GotoBookmark(Mark)
    else First ;
    EnableControls;
  End;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;  //将数据表转换至POST状态
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;  //将数据表转换至POST状态
  if cdsAtt.State in [dsInsert,dsEdit] then cdsAtt.Post;
  Try
    SvData.AdoC.BeginTrans;
    cdsMain.UpdateBatch;
    cdsDtl.UpdateBatch;
    cdsAtt.UpdateBatch;
    SvData.AdoC.CommitTrans;
    IsNew := False;
    Modi:=False;
  Except
    SvData.AdoC.RollbackTrans;
    Raise;
  End;
  ReOpenLinkTbl(LinkTbl,'验货单号',OpenNo);  //打开连接数据库并且重新定位
End;

Procedure TFrmYHBGEdit.ExpBtnClick(Sender: TObject);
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

Procedure TFrmYHBGEdit.cdsDtlAfterOpen(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := True and (not OnlyView);
  DelRecBtn.Enabled := True and (not OnlyView);
End;

procedure TFrmYHBGEdit.cdsDtlBeforePost(DataSet: TDataSet);
var
  MD5:string;
begin     //订单号,产品名称，产品规格,生产部门，验货种类
  MD5 := GetCdsMD5Code(DataSet);  //获取当前数据集记录的 MD5 码
  SampleData(cdsDtl,'MD5',MD5);

end;

Procedure TFrmYHBGEdit.cdsDtlAfterClose(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := False;
  DelRecBtn.Enabled := False;
End;

Procedure TFrmYHBGEdit.NewBtnClick(Sender: TObject);
Var
  NewNo: String;
Begin
  If Modi Then Begin
    Case MessageDlg('通知单数据已经修改,您想保存数据吗?', mtWarning, MbYesNoCancel, 0) Of
      MrYes: SaveBtn.Click;
      MrCancel: Exit;
    End;
  End;
  NewNo := '';
  OpenData(NewNO);
End;

procedure TFrmYHBGEdit.cdsMainAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmYHBGEdit.cdsDtlAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmYHBGEdit.cxDBButtonEdit4PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  aNo:String;
begin
  aNo:=_GetClientInfo('客户简称',2);
  if aNo='' then Exit;
  ValidGcJc(aNo);     //检查工厂的有效性
end;

procedure TFrmYHBGEdit.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  if IsAdmin=False then begin
    ShowMessage('要删除单据,您必须有管理员权限!');
    Exit;
  end;
  If MessageDlg('您确实想删除该验货单号['+OpenNo+']吗?'+#13+
    '注意:删除后不能恢复!',mtWarning,[mbYes,mbCancel],0)<>MrYes Then
    Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From 验货报告';
  Qry.SQL.Add('Where ((验货单号='+AddYH(OpenNo)+') Or (验货单号=''''));');
  Qry.SQL.Add('');
  Qry.SQL.Add('Delete From 验货明细');
  Qry.SQL.Add('Where ((验货单号='+AddYH(OpenNo)+') Or (验货单号=''''));');
  Qry.SQL.Add('');
  Qry.SQL.Add('Delete From 验货附件');
  Qry.SQL.Add('Where ((验货单号='+AddYH(OpenNo)+') Or (验货单号=''''))');

  try
    Modi:=False;
    try
      CopyTo(Qry.SQL.Text);
      Qry.ExecSQL;
      ShowMessage('系统通知:通知单['+OpenNo+']已经删除!');
    except
      ShowADOCError;
    end;
    NewBtn.Click ;
    Modi:=False;
  finally
    Qry.Free;
  end;
  ReOpenLinkTbl(LinkTbl,'验货单号',OpenNo);  //打开连接数据库并且重新定位
end;

procedure TFrmYHBGEdit.NoBoxPropertiesValidate(Sender: TObject;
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
  if FldValueExist('验货报告','验货单号',aNo)=True then begin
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

procedure TFrmYHBGEdit.DelRecBtnClick(Sender: TObject);
begin
  If View1.DataController.Controller.SelectedRecordCount = 0 then begin
    BleepSound(2);
    ShowMessage('要删除数据,请先选择行!');
    Exit;
  end;
  View1.DataController.Controller.DeleteSelection ;
end;

procedure TFrmYHBGEdit.PrintBtnClick(Sender: TObject);
var
  aNo:String;
  Cs:String;
begin
  If Modi Then SaveBtn.Click ;
  aNo:=Trim(NoBox.Text);
  LocateGsMc(cdsMain);
  AddPrnTask('验货报告',aNo);
  Cs:=GetRptList('验货报告','验货报告');
  ViewReport(Self,cs,Cs,'','验货报告','验货单号',aNo);
end;

procedure TFrmYHBGEdit.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  View1.CustSaveToIni();
end;

procedure TFrmYHBGEdit.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  SelProduct(cdsDtl);
end;

procedure TFrmYHBGEdit.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
//  SelProduct(cdsDtl,True);
  AppRecBtn.Click;
end;

procedure TFrmYHBGEdit.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  jyjd:String;
  colA:Integer;
begin

  colA := View1.GetItemIndex('检验结果');
  if (colA=-1) then Exit;

  jyjd := VariantAsString(AViewInfo.GridRecord.Values[colA]);
  if (jyjd<>'合格') and (jyjd>'') then begin
    ACanvas.Brush.Color := clRed;
    ACanvas.Font.Color := clWhite;
  end;
end;

procedure TFrmYHBGEdit.View1DDHHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridTableView;
begin
  if (CtrlisDown=False) and (ShiftisDown=False) then Exit;   //注:只有按住CTRL键时单击鼠标左键才执行批量复制
  if (Sender is TcxGridDBColumn) then begin
    Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
    Grid := (Sender as TcxGridDBColumn).GridView as TcxGridDBTableView;
    Dt := TcxGridDBTableView(Grid).DataController.DataSet;
  end else if (Sender is TcxGridDBBandedColumn) then begin
    Fld := (Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
    Grid := (Sender as TcxGridDBBandedColumn).GridView as TcxGridDBBandedTableView;
    Dt := TcxGridDBBandedTableView(Grid).DataController.DataSet;
  end else begin
    Exit;
  end;
  if SameText('序号',Fld)=True then Exit;
  if not (Assigned(Dt) and Dt.Active) then Exit;
  if Dt.FindField(Fld) = nil then Exit;
  if MessageDlg('此操作将批量填写[' + Fld +
    '],您确实想批量填写吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes
    then Exit;
  Mark := Dt.GetBookmark;
  Grid.BeginUpdate;
  try
    Dt.First;
    Oldss := '';
    if ShiftisDown then Oldss := Trim(Dt.FieldByName(Fld).AsString);
    dType := Dt.FieldByName(Fld).DataType;
    while not Dt.Eof do begin
      case dType of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            if (StrToFloatDef(ss, 0) <> 0) and (ShiftisDown=False) then begin
              Oldss := ss;
            end;
            if (StrToFloatDef(ss, 0) = 0) or ShiftisDown then begin
              SampleData(Dt, Fld, OLDss);
            end;
          end
      else begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          if (ss <> '') and (ShiftisDown=False) then begin
            Oldss := ss;
          end;
          if (ss = '')  or ShiftisDown then begin
            SampleData(Dt, Fld, OLDss);
          end;
        end;
      end;
      Dt.Next;
    end;
    if Dt.BookmarkValid(Mark) and (Dt.RecordCount > 0) then
      Dt.GotoBookmark(Mark)
    else
      Dt.First;
  finally
    Grid.EndUpdate;
  end;

end;

procedure TFrmYHBGEdit.View1DDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  DDH := SelDDH('');
  if DDH<>'' then SampleData(cdsDtl,'订单号',DDH);
  
end;

procedure TFrmYHBGEdit.View1DDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH:= VariantAsString(DisplayValue);
  DDH := GetRealDDH(DDH);
  SampleData(cdsDtl,'订单号',DDH);

end;

procedure TFrmYHBGEdit.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post ;
end;

procedure TFrmYHBGEdit.View1HTBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  SelProduct(cdsDtl,True,False);
end;

procedure TFrmYHBGEdit.cxDBButtonEdit4PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:String;
begin
  vv:=VariantAsString(DisplayValue);
  if vv='' then exit;
  If FldValueExist('客户表','客户简称',vv)=False Then begin
    ErrorText:='错误:['+vv+']不存在,请选择或按ESC键取消!';
    Error:=True;
    Exit;
  end;
  ValidGcJc(vv);     //检查工厂的有效性

end;

procedure TFrmYHBGEdit.ValidGcJc(aJc:String);     //检查工厂的有效性
var
  Qry:TADOQuery;
begin
  if Trim(aJc)='' then Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  try
    Qry.SQL.Text:='Select * From 客户表';
    Qry.SQL.Add('Where 客户编号='+ADDYH(aJc)+' or 客户简称='''+aJc+'''');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsMain,'工厂编号',Qry,'客户编号');
      SampleData(cdsMain,'工厂简称',Qry,'客户简称');
      SampleData(cdsMain,'工厂名称',Qry,'客户名称');
      SampleData(cdsMain,'工厂电话',Qry,'客户电话');
      SampleData(cdsMain,'工厂传真',Qry,'客户传真');
      SampleData(cdsMain,'仓库联系人',Qry,'客户联系人');
    end else begin
      ShowMessage('警告:未发现客户编号或简称['+aJC+'],请检查!');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;  // try    
end;

procedure TFrmYHBGEdit.ValidKhBH(aNo:String);     //检查客户编号的有效性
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
      CopyRecord(Qry,cdsMain);
    end else begin
      ShowMessage('警告:未发现客户编号或简称['+aNo+'],请检查!');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;  // try    
end;

procedure TFrmYHBGEdit.KhBhBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  aNo:string;
begin
  aNo:=_GetClientInfo('客户简称',0);
  if aNo<>'' then ValidKhBh(aNo);
end;

procedure TFrmYHBGEdit.KhBhBoxPropertiesValidate(Sender: TObject;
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

Procedure TFrmYHBGEdit.StopBatchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmYHBGEdit.PopupMenu1Popup(Sender: TObject);
begin
  StopBatchMnu.Checked := FStopBatch;
end;

procedure TFrmYHBGEdit.View1SLDWHeaderClick(Sender: TObject);
var
  Fld:string;
  ss,Oldss:string;
  Dt: TDataSet;
  Mark: TBookMark;
Begin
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

procedure TFrmYHBGEdit.AppRecBtnClick(Sender: TObject);
var
  IDs,ID,Cond:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  Cond:='(1=1)';
  if GetSS(cdsDtl,'订单号')<>'' then begin
    Cond:= '订单号='+AddYH(GetSS(cdsDtl,'订单号'));
  end;

  IDs:=SelCommTbl('生产传递单明细View',Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 生产传递单明细View ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end;
          CopyRecord(Qry,cdsDtl,'序号,验货单号');
          SampleData(cdsDtl,'FROMID',Qry,'ID');
          SampleData(cdsDtl,'订单数量',Qry,'数量');
          SampleData(cdsDtl,'产品分类',Qry,'产品类别');
          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

procedure TFrmYHBGEdit.cdsAttAfterOpen(DataSet: TDataSet);
begin
  addAttMnu.Enabled:=True;
  delAttmnu.Enabled:=True;
  OpenAttMnu.Enabled:=True;
  attListView.Items.Clear;
  with cdsAtt do begin
    First;
    while not Eof do begin
      AddAttView(Trim(FieldByName('附件名称').AsString));
      Next;
    end;
    First;
  end;
end;

procedure TFrmYHBGEdit.AddAttView(aFile:string);  //加入附件至
var
  tFile: String;
  Kdx: integer;
  sExt: String;
  sfi: TSHFileInfo;
begin
  tFile := aFile;
  sExt := ExtractFileExt(tFile);
  {获得与sfLocal相关联的文件信息，返回值保存在sfi中，
    sfi中的hIcon是文件的关联图标局柄}
  SHGetFileInfo(PChar(sExt), FILE_ATTRIBUTE_NORMAL,
    sfi, Sizeof(sfi),
    (SHGFI_USEFILEATTRIBUTES Or SHGFI_ICON Or SHGFI_SMALLICON));
  {调用ImageList_AddIcon函数将sfi.hIcon添加到图标列表控件ImageList1中}
  ImageList_AddIcon(attImageList2.Handle, sfi.hIcon);
  Kdx := ImageList_AddIcon(attImageList.Handle, sfi.hIcon);
  //函数调用成功返回值i为图标在imagelist1中的索引，将slIcon中与索引相同的
  With attListView.Items.Add Do Begin
    Caption := ExtractFileName(tFile);
    SubItems.Clear;
    SubItems.Add(tFile);
    ImageIndex := Kdx;
  End;
end;

procedure TFrmYHBGEdit.AddRecBtnClick(Sender: TObject);
begin
  if cdsDtl.Active then cdsDtl.Append;
end;

procedure TFrmYHBGEdit.addAttMnuClick(Sender: TObject);
var
  Idx:Integer;
  sFile:string;
begin
  if OpenDialog1.Execute then begin
    for Idx:=0 to OpenDialog1.Files.Count-1 do begin
      sFile:=OpenDialog1.Files[Idx];
      cdsAtt.Append;
      SampleData(cdsAtt,'验货单号',OpenNo);
      SampleData(cdsAtt,'附件名称',sFile);
      if cdsAtt.State in [dsInsert,dsEdit] then cdsAtt.Post;
      AddAttView(sFile);
    end;
  end;
end;

procedure TFrmYHBGEdit.delAttmnuClick(Sender: TObject);
var
  sFile:string;
begin
  if attListView.Selected=nil then Exit;
  sFile:=attListView.Selected.SubItems[0];
  if cdsAtt.Locate('附件名称',sFile,[])=True then begin
    cdsAtt.Delete;
    attListView.DeleteSelected;
  end;
end;

procedure TFrmYHBGEdit.JBRBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Man,FLD:string;
  dSet:TDataSet;
begin
  if not (Assigned((Sender as TcxDBButtonEdit).DataBinding.DataSource) and
    Assigned((Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet)) then Exit;
  dSet:=(Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet;
  FLD:=(Sender as TcxDBButtonEdit).DataBinding.DataField;
  Man:=SelTbl('用户表','姓名','','','姓名,部门名称');
  if Man<>'' then begin
    SampleData(dSet,FLD,Man);
  end;
end;

function TFrmYHBGEdit.GetCdsMD5Code(cdsSet: TDataSet): string;
var
  allStr,MD5:string;
begin   //订单号,产品名称，产品规格,生产部门，验货种类
  allStr := GetSS(cdsSet,'订单号')+GetSS(cdsSet,'产品名称')+
            GetSS(cdsSet,'产品规格')+GetSS(cdsSet,'生产部门')+
            GetSS(cdsSet,'验货种类');
  MD5 := GetMD5Code(allStr);
  Result := MD5;

end;

procedure TFrmYHBGEdit.GSTTBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Man,FLD:string;
  dSet:TDataSet;
begin
  if not (Assigned((Sender as TcxDBButtonEdit).DataBinding.DataSource) and
    Assigned((Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet)) then Exit;
  dSet:=(Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet;
  FLD:=(Sender as TcxDBButtonEdit).DataBinding.DataField;
  Man:=SelTbl('公司名称','中文名称','','','简称,中文名称,英文名称');
  if Man<>'' then begin
    SampleData(dSet,FLD,Man);
  end;
end;

procedure TFrmYHBGEdit.attPopMenuPopup(Sender: TObject);
begin
  OpenAttMnu.Enabled:=attListView.Selected<>nil;
  rptMnu.Checked:=attListView.ViewStyle<>vsList;
  LisMnu.Checked:=attListView.ViewStyle=vsList;
end;

procedure TFrmYHBGEdit.OpenAttMnuClick(Sender: TObject);
var
  sFile:string;
begin
  if Assigned(attListView.Selected)=False then Exit;
  sFile:=attListView.Selected.SubItems[0];
  ShellExecute(handle, 'open', PAnsiChar(sFile), Nil, Nil, SW_ShowNormal);
end;

procedure TFrmYHBGEdit.rptMnuClick(Sender: TObject);
begin
  if rptMnu.Checked then
    attListView.ViewStyle:=vsReport
  else
    attListView.ViewStyle:=vsList;
end;

procedure TFrmYHBGEdit.LisMnuClick(Sender: TObject);
begin
  if LisMnu.Checked then
    attListView.ViewStyle:=vsList
  else
    attListView.ViewStyle:=vsReport;
end;

End.

