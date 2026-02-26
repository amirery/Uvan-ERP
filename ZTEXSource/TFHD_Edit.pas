Unit TFHD_Edit;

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
  cxGridDBBandedTableView, cxMemo, Menus, StdActns, siComp, siLngLnk,
  Base_Frm ;

Type
  TFrmTFHDEdit = Class(TFrmBase)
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
    AppRecBtn: TSpeedButton;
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
    View1THDH: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1HTBH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1HTSL: TcxGridDBBandedColumn;
    View1DHSL: TcxGridDBBandedColumn;
    View1THSL: TcxGridDBBandedColumn;
    View1YHDH: TcxGridDBBandedColumn;
    View1THHYY: TcxGridDBBandedColumn;
    View1BZ: TcxGridDBBandedColumn;
    View1CGID: TcxGridDBBandedColumn;
    Label10: TLabel;
    GCJCBox: TcxDBButtonEdit;
    Label11: TLabel;
    GCMCBox: TcxDBTextEdit;
    Label3: TLabel;
    JBRBox: TcxDBButtonEdit;
    Label4: TLabel;
    GSTTBox: TcxDBButtonEdit;
    N2: TMenuItem;
    MustSetMnu: TMenuItem;
    View1YBQ: TcxGridDBBandedColumn;
    siLangLinked1: TsiLangLinked;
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
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure FormDestroy(Sender: TObject);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure View1SLDWHeaderClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure GCJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GCJCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure JBRBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GSTTBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure MustSetMnuClick(Sender: TObject);
    procedure View1YHDHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1YHDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  Private
    { Private declarations }
    FOpenNo: String;
    FModi: Boolean;
    IsNew: Boolean;
    FStopBatch:Boolean; //禁止批量复制

    Procedure SetOpenNo(Value: String);
    Procedure SetModi(Value: Boolean);
    Procedure OpenRkd(aOpenNo: String);
    Function CreateNewNo: String; //获取一个新的号码
    procedure ValidYHDH;  //
    procedure GetYHBGQXMX(RkdMx:TDataSet;CGID:Integer);  //获取验货报告中的缺陷描述
  Public
    { Public declarations }
    OnlyView: Boolean; //打开数据时是否只读
    LinkTbl:TDataSet;
    Property OpenNo: String Read FOpenNo Write SetOpenNo;
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Procedure OpenTFHD(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Var
  FrmTFHDEdit: TFrmTFHDEdit;

Implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClientNew,
  PreviewForm, Sel_CommTbl, SelClient, Set_MustInput ;

{$R *.DFM}

Procedure OpenTFHD(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmTFHDEdit := TFrmTFHDEdit.Create(Application);
  With FrmTFHDEdit Do Begin
    OpenNo := aOpenNO; //初始打开的入库单号
    OnlyView := aOnlyView; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmTFHDEdit);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmTFHDEdit.SetOpenNo(Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then exit;
  FOpenNo := Value;
End;

Procedure TFrmTFHDEdit.SetModi(Value: Boolean);
Begin
  SaveBtn.Enabled := Value;
  If Value = False Then Begin
    If RKD.State In [dsInsert, dsEdit] Then RKD.Post;
    If RkdMx.State In [dsInsert, dsEdit] Then RkdMx.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Function TFrmTFHDEdit.CreateNewNo: String; //获取一个新的号码
Var
  DefaLeft, ssNo: String;
Begin
  DefaLeft:= GetDefaLeft(False)+'TH';
  ssNo := GetNextMaxNo('退换货单', '退货单号', DefaLeft, XhLen);
  Result := ssNo;
End;

procedure TFrmTFHDEdit.FormShow(Sender: TObject);
begin
  If Trim(OpenNo)='' then OpenNo:=CreateNewNo ;
  OpenRkd(OpenNo);
  View1.CustRestoreFromIni();
  FreshComboBox(JBRBox.Properties.LookupItems,'用户表','姓名');
  FreshComboBox(GSTTBox.Properties.LookupItems,'公司名称','中文名称'); 
end;

Procedure TFrmTFHDEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := caFree;
End;

Procedure TFrmTFHDEdit.OpenRkd(aOpenNo: String);
Var
  TranSQL: String;
  Lock:Boolean;
  YwyMan:string;
Begin
  aOpenNo := Trim(aOpenNo);
  If aOpenNo = '' Then aOpenNo := CreateNewNo; //获取一个新的号码
  TranSQL := '退货单号=''' + aOpenNO + '''';
  ReplaceSQLSet(RKD, TranSQL);
  ReplaceSQLSet(RKDMx, TranSQL);
  Try
    OpenNo:=aOpenNo ;
    Rkd.Open;
    RkdMx.Open;
    IsNew := Rkd.RecordCount = 0;
    If Rkd.IsEmpty Then Rkd.Append;
    Lock:=RKD.FieldByName('锁定').AsBoolean ;
    YwyMan:=RKD.FieldByName('业务员名称').AsString;
    if Lock or (DataCanEdit(Self,YwyMan)=False) then begin
      SetColor(Self,False);
      View1.OptionsData.Editing := False;
    end else begin
      SetColor(Self,True);
      View1.OptionsData.Editing := True;
    end;
    Modi := False;
  Except
    Raise;
  End;
End;

Procedure TFrmTFHDEdit.RkdNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    if RecordCount>1 then begin
      Cancel;
      First;
      Edit;
      Exit;
    end;
    SampleData(DataSet,'退货单号',OpenNo);
    SampleData(DataSet,'退货日期',Date,True);
    SampleData(DataSet,'部门编号',PbmBh);
    SampleData(DataSet,'部门名称',PBmmc);
    SampleData(DataSet,'业务员编号',PuserId);
    SampleData(DataSet,'业务员名称',PUserName);
    SampleData(DataSet,'公司抬头',GetDefaGsmc(True)); //获取默认的公司名称
  End;
End;

Procedure TFrmTFHDEdit.RkdMxNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('退货单号').AsString := OpenNo;
    FieldByName('序号').AsString := LeftWith0(RecordCount+1,4);
  End;
End;

Procedure TFrmTFHDEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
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

Procedure TFrmTFHDEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmTFHDEdit.SaveBtnClick(Sender: TObject);
Var
  NewBh, NowBh: String;
  Mark:TBookmark ;
  hasErr,isBQ:Boolean;
Begin
  isBQ:=True;
  NowBh := Trim(Rkd.FieldByName('退货单号').AsString);
  If IsNew Then Begin
    NewBh := CreateNewNo; //获取一个新的号码
    If NowBh <> NewBh Then Begin
      OpenNo := NewBh;
      Rkd.Edit;
      Rkd.FieldByName('退货单号').AsString := NewBh;
    End;
  End;
  OpenNo := Trim(NoBox.Text);
  with Rkd do begin
    First;
    SampleData(RKD,'退货单号',OpenNo);
    Next;
    while not Eof do Delete;
    First;
  end;
  if CheckMustInput(Self,'退换货单',RKD,'工厂简称,公司抬头')=True then begin
    Abort;
    Exit;
  end;
  hasErr:=False;
  with RkdMx do begin
    Mark:=GetBookmark;
    DisableControls ;
    First;
    While Not Eof Do Begin
      SampleData(RkdMx,'退货单号',OpenNo);
      if FieldByName('已补齐').asBoolean=False then begin
        isBQ:=False;
      end;
      if CheckMustInput(Self,'退换货单明细',RkdMx,'合同编号,退货数量,验货单号,采购ID')=True then begin
        hasErr:=True;
        Break;
      end;
      Next;
    end;
    If BookmarkValid(Mark) then GotoBookmark(Mark)
    else First ;
    EnableControls;
  End;
  sampleData(Rkd,'已补齐',isBQ);
  if hasErr then begin
    Abort;
    Exit;
  end;
  if RKD.State in [dsInsert,dsEdit] then RKD.Post;  //将数据表转换至POST状态
  if RKDMx.State in [dsInsert,dsEdit] then RKDMx.Post;  //将数据表转换至POST状态
  Try
    SvData.AdoC.BeginTrans;
    Rkd.UpdateBatch;
    RkdMx.UpdateBatch;
    SvData.AdoC.CommitTrans;
    IsNew := False;
    Modi:=False;
  Except
    SvData.AdoC.RollbackTrans;
    Raise;
  End;
  ReOpenLinkTbl(LinkTbl,'退货单号',OpenNo);  //打开连接数据库并且重新定位
End;

Procedure TFrmTFHDEdit.ExpBtnClick(Sender: TObject);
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

Procedure TFrmTFHDEdit.RkdMxAfterOpen(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := True and (not OnlyView);
  DelRecBtn.Enabled := True and (not OnlyView);
End;

Procedure TFrmTFHDEdit.RkdMxAfterClose(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := False;
  DelRecBtn.Enabled := False;
End;

Procedure TFrmTFHDEdit.NewBtnClick(Sender: TObject);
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
  OpenRkd(NewNO);
End;

procedure TFrmTFHDEdit.RKDAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmTFHDEdit.RkdMxAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmTFHDEdit.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
   If MessageDlg('您确实想删除该退货单号['+OpenNo+']吗?'+#13+
    '注意:删除后不能恢复!',mtWarning,[mbYes,mbCancel],0)<>MrYes Then
    Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From 退换货单';
  Qry.SQL.Add('Where ((退货单号='+AddYH(OpenNo)+') Or (退货单号=''''));');
  Qry.SQL.Add('');
  Qry.SQL.Add('Delete From 退换货单明细');
  Qry.SQL.Add('Where ((退货单号='+AddYH(OpenNo)+') Or (退货单号=''''))');
  try
    Modi:=False;
    try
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
  ReOpenLinkTbl(LinkTbl,'退货单号',OpenNo);  //打开连接数据库并且重新定位
end;

procedure TFrmTFHDEdit.NoBoxPropertiesValidate(Sender: TObject;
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
  if FldValueExist('退换货单','退货单号',aNo)=True then begin
    if AllowAccessBill('退换货单','退货单号',aNo,'厂家简称')=False then begin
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
        OpenRkd(aNo);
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

procedure TFrmTFHDEdit.DelRecBtnClick(Sender: TObject);
begin
  If View1.DataController.Controller.SelectedRecordCount = 0 then begin
    BleepSound(2);
    ShowMessage('要删除数据,请先选择行!');
    Exit;
  end;
  View1.DataController.Controller.DeleteSelection ;
end;

procedure TFrmTFHDEdit.PrintBtnClick(Sender: TObject);
var
  aNo:String;
  Cs,gsTT:String;
begin
  If Modi Then SaveBtn.Click ;
  aNo:=Trim(NoBox.Text);
  AddPrnTask('退换货单',aNo);
  gsTT:=Trim(RKD.FieldByName('公司抬头').AsString);
  LocateGsMc(gsTT);
  Cs:=GetRptList('退换货单','退换货单');
  ViewReport(Self,cs,Cs,'','退换货单','退货单号',aNo);
end;

procedure TFrmTFHDEdit.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post ;
end;

procedure TFrmTFHDEdit.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

Procedure TFrmTFHDEdit.StopBatchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmTFHDEdit.PopupMenu1Popup(Sender: TObject);
begin
  StopBatchMnu.Checked := FStopBatch;
end;

procedure TFrmTFHDEdit.View1SLDWHeaderClick(Sender: TObject);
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

procedure TFrmTFHDEdit.AppRecBtnClick(Sender: TObject);
var
  IDs,ID, Cond,CjJc:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,CGID:Integer;
begin
  CjJc:=Trim(RKD.FieldByName('厂家简称').AsString);
  Cond:='isNULL(采购ID,0)>0';       //  isnull(执行完毕,0)=0 and
  if CjJc<>'' then begin                                     
    Cond:='厂家简称='+addYH(CjJc);   // isnull(执行完毕,0)=0 and
  end;
  IDs:=SelCommTbl('订单执行情况',Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 订单执行情况 ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          RkdMx.Append;
          if RkdMx.State=dsInsert then SampleData(RkdMx,'序号',LeftWith0(RkdMx.RecordCount+1,4));
          CopyRecord(Qry,RkdMx);
          SampleData(RkdMx,'退货单号',OpenNo);
          SampleData(RkdMx,'产品规格',Qry,'产品规格');
          SampleData(RkdMx,'合同数量',Qry,'数量');
          SampleData(RkdMx,'合同编号',Qry,'合同编号');
          SampleData(RkdMx,'采购ID',Qry,'采购ID');
          CGID:=RkdMx.FieldByName('采购ID').AsInteger;
          GetYHBGQXMX(RkdMx,CGID);  //获取验货报告中的缺陷描述
          if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post;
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

procedure TFrmTFHDEdit.GCJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (国别=''中国'') ';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    0: ;
    1: WhereStr := WhereStr + ' And (使用部门 Like ''%;' + PBmmc + ';%'')';
    2: WhereStr := WhereStr + ' And (使用人员 Like ''%;' + PUserName + ';%'')';
  End;
  CID := MySelClient(True);
  SampleData(RKD,'厂家编号',CID);
  UpdateFactoryInfo(CID,RKD);
end;

procedure TFrmTFHDEdit.GCJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  BhorJc: String;
Begin
  If VarType(DisplayValue) In [varNull, varEmpty] Then Exit;
  BhorJc := Trim(VarAsType(DisplayValue, varString));
  If BhorJc = '' Then exit;
  UpdateFactoryInfo(BhorJc,RKD);
end;

procedure TFrmTFHDEdit.JBRBoxPropertiesButtonClick(Sender: TObject;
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

procedure TFrmTFHDEdit.GSTTBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  GsTT:string;
begin
  GsTT:=SelTbl('公司名称','中文名称','','','简称,中文名称,英文名称');
  if GsTT<>'' then begin
    SampleData(RKD,'公司抬头',GsTT);
  end;
end;

procedure TFrmTFHDEdit.MustSetMnuClick(Sender: TObject);
begin
  SetMustFld('退换货单;退换货单明细');
end;

procedure TFrmTFHDEdit.ValidYHDH;  //
var
  CGID:Integer;
  HHYY:string;
begin
  CGID:=RkdMx.FieldByName('采购ID').AsInteger;
  HHYY:=GetFldValue('验货明细','缺陷描述','采购ID='+inttostr(CGID));
  if HHYY<>'' then begin
    SampleData(RkdMx,'退换货原因',HHYY);
  end;
end;

procedure TFrmTFHDEdit.View1YHDHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  ValidYHDH;
end;

procedure TFrmTFHDEdit.View1YHDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  YHDH:string;
begin
  YHDH:=SelTbl('验货报告','验货单号','','日期');
  if YHDH<>'' then begin
    SampleData(RkdMx,'验货单号',YHDH);
    ValidYHDH;
  end;
end;

procedure TFrmTFHDEdit.GetYHBGQXMX(RkdMx:TDataSet;CGID:Integer);  //获取验货报告中的缺陷描述
var
  Qry:TADOQuery;
  QXMS:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select 缺陷描述 From 验货明细';
  Qry.SQL.Add('Where 采购ID='+Inttostr(CGID));
  try
    Qry.Open;
    if Qry.Active and (Qry.RecordCount>0) then begin
      QXMS:=Trim(Qry.FieldByName('缺陷描述').AsString);
      if (QXMS<>'') and (RkdMx.Active) then begin
        SampleData(RkdMx,'退换货原因',QXMS);
      end;
    end;
  finally
    Qry.Free;
  end;
end;

End.

