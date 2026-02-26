Unit JCD_Edit;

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
  cxGridDBBandedTableView, cxMemo, Menus, StdActns, siComp, siLngLnk,
  Base_Frm;

Type
  TFrmJcdEdit = Class(TFrmBase)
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
    GcJcBox: TcxDBButtonEdit;
    cxDBTextEdit2: TcxDBTextEdit;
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
    Label19: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label18: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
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
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBComboBox1: TcxDBComboBox;
    Label4: TLabel;
    cxDBDateEdit4: TcxDBDateEdit;
    Label5: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    View1TZDH: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1HTSL: TcxGridDBBandedColumn;
    View1SFSL: TcxGridDBBandedColumn;
    View1TS: TcxGridDBBandedColumn;
    View1XS: TcxGridDBBandedColumn;
    View1MJZ: TcxGridDBBandedColumn;
    View1ZXCM: TcxGridDBBandedColumn;
    View1HTBH: TcxGridDBBandedColumn;
    View1BZ: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1CTNno: TcxGridDBBandedColumn;
    View1GCJQ: TcxGridDBBandedColumn;
    View1JHSJ: TcxGridDBBandedColumn;
    View1JQGG: TcxGridDBBandedColumn;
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
    procedure AppRecBtnClick(Sender: TObject);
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
    procedure ValidKhBH(aNo:String);     //检查客户编号的有效性
    procedure ValidGcJc(aJc:String);     //检查工厂的有效性
  Public
    { Public declarations }
    OnlyView: Boolean; //打开数据时是否只读
    LinkTbl:TDataSet;
    Property OpenNo: String Read FOpenNo Write SetOpenNo;
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Procedure OpenJcd(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Var
  FrmJcdEdit: TFrmJcdEdit;

Implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClient,
  PreviewForm, Sel_CommTbl ;

{$R *.DFM}

Procedure OpenJcd(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmJcdEdit := TFrmJcdEdit.Create(Application);
  With FrmJcdEdit Do Begin
    OpenNo := aOpenNO; //初始打开的入库单号
    OnlyView := aOnlyView; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmJcdEdit);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmJcdEdit.SetOpenNo(Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then exit;
  FOpenNo := Value;
End;

Procedure TFrmJcdEdit.SetModi(Value: Boolean);
Begin
  SaveBtn.Enabled := Value;
  If Value = False Then Begin
    If RKD.State In [dsInsert, dsEdit] Then RKD.Post;
    If RkdMx.State In [dsInsert, dsEdit] Then RkdMx.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Function TFrmJcdEdit.CreateNewNo: String; //获取一个新的号码
Var
  DefaLeft, ssNo: String;
Begin         //OC28JC0001
  DefaLeft:= GetDefaLeft(False)+'JC';
  ssNo := GetNextMaxNo('进仓通知', '通知单号', DefaLeft, XhLen);
  Result := ssNo;
End;

procedure TFrmJcdEdit.FormShow(Sender: TObject);
begin
  If Trim(OpenNo)='' then OpenNo:=CreateNewNo ;
  OpenRkd(OpenNo);
  View1.CustRestoreFromIni(); 
end;

Procedure TFrmJcdEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := caFree;
End;

Procedure TFrmJcdEdit.OpenRkd(aOpenNo: String);
Var
  TranSQL,YwyMan: String;
  Lock:Boolean;
Begin
  aOpenNo := Trim(aOpenNo);
  If aOpenNo = '' Then aOpenNo := CreateNewNo; //获取一个新的号码
  TranSQL := '通知单号=''' + aOpenNO + '''';
  ReplaceSQLSet(RKD, TranSQL);
  ReplaceSQLSet(RKDMx, TranSQL);
  Try
    OpenNo:=aOpenNo ;
    Rkd.Open;
    RkdMx.Open;
    IsNew := Rkd.RecordCount = 0;
    If Rkd.IsEmpty Then Rkd.Append;
    Lock:=RKD.FieldByName('锁定').AsBoolean ;
    if OnlyView or Lock then begin
      SetColor(Self,False);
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
    Modi := False;
  Except
    Raise;
  End;
End;

Procedure TFrmJcdEdit.RkdNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    FieldByName('通知单号').AsString := OpenNo;
    FieldByName('日期').AsDateTime := Date;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('公司抬头').AsString := GetDefaGsmc(True); //获取默认的公司名称
  End;
End;

Procedure TFrmJcdEdit.RkdMxNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('通知单号').AsString := OpenNo;
    FieldByName('序号').AsString := LeftWith0(RecordCount+1,4);
  End;
End;

Procedure TFrmJcdEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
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

Procedure TFrmJcdEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmJcdEdit.SaveBtnClick(Sender: TObject);
Var
  NewBh, NowBh: String;
  Mark:TBookmark ;
Begin
  NowBh := Trim(Rkd.FieldByName('通知单号').AsString);
  If IsNew Then Begin
    NewBh := CreateNewNo; //获取一个新的号码
    If NowBh <> NewBh Then Begin
      OpenNo := NewBh;
      Rkd.Edit;
      Rkd.FieldByName('通知单号').AsString := NewBh;
    End;
  End;
  OpenNo := Trim(NoBox.Text);
  with Rkd do begin
    First;
    SampleData(RKD,'通知单号',OpenNo);
    Next;
    while not Eof do Delete;
    First;
  end;
  with RkdMx do begin
    Mark:=GetBookmark;
    DisableControls ;
    First;
    While Not Eof Do Begin
      SampleData(RkdMx,'通知单号',OpenNo);
      Next;
    end;
    If BookmarkValid(Mark) then GotoBookmark(Mark)
    else First ;
    EnableControls;
  End;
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
  ReOpenLinkTbl(LinkTbl,'通知单号',OpenNo);  //打开连接数据库并且重新定位
End;

Procedure TFrmJcdEdit.ExpBtnClick(Sender: TObject);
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

Procedure TFrmJcdEdit.RkdMxAfterOpen(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := True and (not OnlyView);
  DelRecBtn.Enabled := True and (not OnlyView);
End;

Procedure TFrmJcdEdit.RkdMxAfterClose(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := False;
  DelRecBtn.Enabled := False;
End;

Procedure TFrmJcdEdit.NewBtnClick(Sender: TObject);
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

procedure TFrmJcdEdit.RKDAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmJcdEdit.RkdMxAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmJcdEdit.cxDBButtonEdit4PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  aNo:String;
begin
  aNo:=MySelClient(True,'客户简称');
  if aNo='' then Exit;
  ValidGcJc(aNo);     //检查工厂的有效性
end;

procedure TFrmJcdEdit.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
   If MessageDlg('您确实想删除该通知单号['+OpenNo+']吗?'+#13+
    '注意:删除后不能恢复!',mtWarning,[mbYes,mbCancel],0)<>MrYes Then
    Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From 进仓通知';
  Qry.SQL.Add('Where ((通知单号='+AddYH(OpenNo)+') Or (通知单号=''''));');
  Qry.SQL.Add('');
  Qry.SQL.Add('Delete From 进仓通知明细');
  Qry.SQL.Add('Where ((通知单号='+AddYH(OpenNo)+') Or (通知单号=''''))');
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
  ReOpenLinkTbl(LinkTbl,'通知单号',OpenNo);  //打开连接数据库并且重新定位
end;

procedure TFrmJcdEdit.NoBoxPropertiesValidate(Sender: TObject;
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
  if FldValueExist('进仓通知','通知单号',aNo)=True then begin
    if AllowAccessBill('进仓通知','通知单号',aNo,'工厂简称')=False then begin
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

procedure TFrmJcdEdit.DelRecBtnClick(Sender: TObject);
begin
  If View1.DataController.Controller.SelectedRecordCount = 0 then begin
    BleepSound(2);
    ShowMessage('要删除数据,请先选择行!');
    Exit;
  end;
  View1.DataController.Controller.DeleteSelection ;
end;

procedure TFrmJcdEdit.PrintBtnClick(Sender: TObject);
var
  aNo:String;
  Cs:String;
begin
  If Modi Then SaveBtn.Click ;
  aNo:=Trim(NoBox.Text);
  LocateGsMc(RKD);
  AddPrnTask('进仓通知',aNo);
  Cs:=GetRptList('进仓通知','进仓通知书');
  ViewReport(Self,cs,Cs,'','进仓通知','通知单号',aNo);
end;

procedure TFrmJcdEdit.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post ;
end;

procedure TFrmJcdEdit.cxDBButtonEdit4PropertiesValidate(Sender: TObject;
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

procedure TFrmJcdEdit.NoBoxPropertiesButtonClick(Sender: TObject;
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
  ss:=SelTbl('进仓通知','通知单号',ViewDataCond,'日期','通知单号,日期,工厂简称,工厂名称,送货日期,送货时刻,业务员名称,部门名称');
  if ss='' then Exit;
  OpenRkd(ss);
end;

procedure TFrmJcdEdit.ValidGcJc(aJc:String);     //检查工厂的有效性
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
      SampleData(Rkd,'工厂编号',Qry,'客户编号');
      SampleData(RKD,'工厂简称',Qry,'客户简称');
      SampleData(Rkd,'工厂名称',Qry,'客户名称');
      SampleData(Rkd,'工厂电话',Qry,'客户电话');
      SampleData(Rkd,'工厂传真',Qry,'客户传真');
      SampleData(Rkd,'仓库联系人',Qry,'客户联系人');
    end else begin
      ShowMessage('警告:未发现客户编号或简称['+aJC+'],请检查!');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;  // try    
end;

procedure TFrmJcdEdit.ValidKhBH(aNo:String);     //检查客户编号的有效性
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

procedure TFrmJcdEdit.KhBhBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  aNo:string;
begin
  aNo:=MySelClient(True,'客户简称');
  if aNo<>'' then ValidKhBh(aNo);
end;

procedure TFrmJcdEdit.KhBhBoxPropertiesValidate(Sender: TObject;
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

procedure TFrmJcdEdit.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

Procedure TFrmJcdEdit.StopBatchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmJcdEdit.PopupMenu1Popup(Sender: TObject);
begin
  StopBatchMnu.Checked := FStopBatch;
end;

procedure TFrmJcdEdit.View1SLDWHeaderClick(Sender: TObject);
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

procedure TFrmJcdEdit.AppRecBtnClick(Sender: TObject);
var
  IDs,ID, Gcmc,Cond:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx:Integer;
begin
  Cond:='isnull(执行完毕,0)=0 and isnull(差额,0)>0';
  Gcmc:=Trim(RKD.FieldByName('工厂名称').AsString);
  if Gcmc<>'' then begin
    Cond:=Cond+' and 厂家名称='+addYH(Gcmc);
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
          CopyRecord(Qry,RkdMx,'序号');
          SampleData(RkdMx,'通知单号',OpenNo);
          SampleData(RkdMx,'产品规格',Qry,'产品规格');
          SampleData(RkdMx,'合同数量',Qry,'数量');
          SampleData(RkdMx,'合同编号',Qry,'合同编号');
          SampleData(RkdMx,'备注',Qry,'其他备注');
          SampleData(RkdMx,'采购ID',Qry,'采购ID');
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

End.

