Unit SJFYQD_Edit;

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
  cxGridDBBandedTableView, cxMemo, Menus, StdActns, siComp, siLngLnk;

Type
  TFrmSJFYQDEdit = Class(TForm)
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
    Label10: TLabel;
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
    cxDBComboBox1: TcxDBComboBox;
    View1XH: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1FPH: TcxGridDBBandedColumn;
    View1KHJC: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1SFSL: TcxGridDBBandedColumn;
    View1HTBH: TcxGridDBBandedColumn;
    View1JHSJ: TcxGridDBBandedColumn;
    View1CJBH: TcxGridDBBandedColumn;
    View1CJJC: TcxGridDBBandedColumn;
    View1CJMC: TcxGridDBBandedColumn;
    View1FYFS: TcxGridDBBandedColumn;
    View1CPYQ: TcxGridDBBandedColumn;
    View1CGID: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    View1BZFS: TcxGridDBBandedColumn;
    View1ZZSFPH: TcxGridDBBandedColumn;
    View1KPSJ: TcxGridDBBandedColumn;
    View1KHDDH: TcxGridDBBandedColumn;
    addRecBtn: TSpeedButton;
    AppendFromDDzxqkBtn: TSpeedButton;
    View1FYFSGG: TcxGridDBBandedColumn;
    View1GGSL: TcxGridDBBandedColumn;
    View1GGMan: TcxGridDBBandedColumn;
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
    procedure NoBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormDestroy(Sender: TObject);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure View1SLDWHeaderClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure addRecBtnClick(Sender: TObject);
    procedure AppendFromDDzxqkBtnClick(Sender: TObject);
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
  Public
    { Public declarations }
    OnlyView: Boolean; //打开数据时是否只读
    LinkTbl:TDataSet;
    Property OpenNo: String Read FOpenNo Write SetOpenNo;
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Procedure OpenSJFYQD(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Var
  FrmSJFYQDEdit: TFrmSJFYQDEdit;

Implementation

Uses Sv_Data, Values,MyPublic, Set_Color, Sel_Tbl, SelClientNew,
  PreviewForm, Sel_CommTbl ;

{$R *.DFM}

Procedure OpenSJFYQD(aOpenNo: String; aLinkTbl:TDataSet=nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmSJFYQDEdit := TFrmSJFYQDEdit.Create(Application);
  With FrmSJFYQDEdit Do Begin
    OpenNo := aOpenNO; //初始打开的入库单号
    OnlyView := aOnlyView; //打开数据时是否只读
    LinkTbl := aLinkTbl;
    If MdiChild Then Begin
      ShowMdiForm(FrmSJFYQDEdit);
    End
    Else Begin
      WindowState := wsMaximized;
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmSJFYQDEdit.SetOpenNo(Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then exit;
  FOpenNo := Value;
End;

Procedure TFrmSJFYQDEdit.SetModi(Value: Boolean);
Begin
  SaveBtn.Enabled := Value;
  If Value = False Then Begin
    If RKD.State In [dsInsert, dsEdit] Then RKD.Post;
    If RkdMx.State In [dsInsert, dsEdit] Then RkdMx.Post;
  End;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Function TFrmSJFYQDEdit.CreateNewNo: String; //获取一个新的号码
Var
  DefaLeft, ssNo: String;
Begin
  Result:='';
  Exit;
  DefaLeft:= GetDefaLeft;
  ssNo := GetNextMaxNo('实际发运清单', '发票号', DefaLeft, XhLen);
  Result := ssNo;
End;

procedure TFrmSJFYQDEdit.FormShow(Sender: TObject);
begin
  If Trim(OpenNo)='' then OpenNo:=CreateNewNo ;
  OpenRkd(OpenNo);
  View1.CustRestoreFromIni(); 
end;

Procedure TFrmSJFYQDEdit.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := caFree;
End;

Procedure TFrmSJFYQDEdit.OpenRkd(aOpenNo: String);
Var
  TranSQL: String;
  Lock:Boolean;
  YwyMan:string;
Begin
  aOpenNo := Trim(aOpenNo);
  If aOpenNo = '' Then aOpenNo := CreateNewNo; //获取一个新的号码
  TranSQL := '发票号=''' + aOpenNO + '''';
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

Procedure TFrmSJFYQDEdit.RkdNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    FieldByName('发票号').AsString := OpenNo;
    FieldByName('发票日期').AsDateTime := Date;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('公司抬头').AsString := GetDefaGsmc(True); //获取默认的公司名称
  End;
End;

Procedure TFrmSJFYQDEdit.RkdMxNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('发票号').AsString := OpenNo;
    FieldByName('序号').AsString := LeftWith0(RecordCount+1,4);
  End;
End;

Procedure TFrmSJFYQDEdit.FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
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

Procedure TFrmSJFYQDEdit.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmSJFYQDEdit.SaveBtnClick(Sender: TObject);
Var
  NewBh, NowBh: String;
  Mark:TBookmark ;
Begin
  OpenNo := Trim(NoBox.Text);
  if Trim(OpenNo)='' then begin
    MessageDlg('请输入发票号!',mtError,[mbOK],0);
    Abort;
    Exit;
  end;
  with Rkd do begin
    First;
    SampleData(RKD,'发票号',OpenNo);
    Next;
    while not Eof do Delete;
    First;
  end;
  with RkdMx do begin
    Mark:=GetBookmark;
    DisableControls ;
    First;
    While Not Eof Do Begin
      SampleData(RkdMx,'发票号',OpenNo);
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
  ReOpenLinkTbl(LinkTbl,'发票号',OpenNo);  //打开连接数据库并且重新定位
End;

Procedure TFrmSJFYQDEdit.ExpBtnClick(Sender: TObject);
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

Procedure TFrmSJFYQDEdit.RkdMxAfterOpen(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := True and (not OnlyView);
  AppendFromDDzxqkBtn.Enabled := True and (not OnlyView);
  DelRecBtn.Enabled := True and (not OnlyView);
  addRecBtn.Enabled := True and (not OnlyView);
End;

Procedure TFrmSJFYQDEdit.RkdMxAfterClose(DataSet: TDataSet);
Begin
  AppRecBtn.Enabled := False;
  AppendFromDDzxqkBtn.Enabled := False;
  DelRecBtn.Enabled := False;
  addRecBtn.Enabled := False;
End;

Procedure TFrmSJFYQDEdit.NewBtnClick(Sender: TObject);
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

procedure TFrmSJFYQDEdit.RKDAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmSJFYQDEdit.RkdMxAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmSJFYQDEdit.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
   If MessageDlg('您确实想删除该发票号['+OpenNo+']吗?'+#13+
    '注意:删除后不能恢复!',mtWarning,[mbYes,mbCancel],0)<>MrYes Then
    Exit;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From 实际发运清单';
  Qry.SQL.Add('Where ((发票号='+AddYH(OpenNo)+') Or (发票号=''''));');
  Qry.SQL.Add('');
  Qry.SQL.Add('Delete From 实际发运清单明细');
  Qry.SQL.Add('Where ((发票号='+AddYH(OpenNo)+') Or (发票号=''''))');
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
  ReOpenLinkTbl(LinkTbl,'发票号',OpenNo);  //打开连接数据库并且重新定位
end;

procedure TFrmSJFYQDEdit.NoBoxPropertiesValidate(Sender: TObject;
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
  if FldValueExist('实际发运清单','发票号',aNo)=True then begin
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

procedure TFrmSJFYQDEdit.DelRecBtnClick(Sender: TObject);
begin
  If View1.DataController.Controller.SelectedRecordCount = 0 then begin
    BleepSound(2);
    ShowMessage('要删除数据,请先选择行!');
    Exit;
  end;
  View1.DataController.Controller.DeleteSelection ;
end;

procedure TFrmSJFYQDEdit.PrintBtnClick(Sender: TObject);
var
  aNo:String;
  Cs:String;
begin
  If Modi Then SaveBtn.Click ;
  aNo:=Trim(NoBox.Text);
  LocateGsMc(RKD);
  AddPrnTask('实际发运清单',aNo);
  Cs:=GetRptList('实际发运清单','实际发运清单');
  ViewReport(Self,cs,Cs,'','实际发运清单','发票号',aNo);
end;

procedure TFrmSJFYQDEdit.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post ;
end;

procedure TFrmSJFYQDEdit.NoBoxPropertiesButtonClick(Sender: TObject;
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
  ss:=SelTbl('实际发运清单','发票号',ViewDataCond,'发票日期','发票号,发票日期,公司抬头,业务员名称');
  if ss='' then Exit;
  OpenRkd(ss);
end;

procedure TFrmSJFYQDEdit.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

Procedure TFrmSJFYQDEdit.StopBatchMnuClick(Sender: TObject);
begin
  FStopBatch := not FStopBatch;
end;

procedure TFrmSJFYQDEdit.PopupMenu1Popup(Sender: TObject);
begin
  StopBatchMnu.Checked := FStopBatch;
end;

procedure TFrmSJFYQDEdit.View1SLDWHeaderClick(Sender: TObject);
var
  Fld:string;
  ss,Oldss:string;
  Dt: TDataSet;
  Mark: TBookMark;
Begin
//  if CtrlisDown=False then Exit;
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

procedure TFrmSJFYQDEdit.AppRecBtnClick(Sender: TObject);
var
  Fph, IDs,ID, Cond:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  Fph:=SelTbl('发运计划','发票号','','发票日期','发票号,发票日期,业务员名称');
  if Fph='' then Exit;
  Cond:='发票号='+addYH(Fph);
  IDs:=SelCommTbl('发运计划明细',Cond);
  if IDs='' then Exit;
  if OpenNo='' then begin
    if MessageDlg('当前没有确定发票号码,您需要指定当前单据的发票号为['+FPH+']吗?',mtWarning,[mbYes,mbNo],0)=mrYes then begin
      OpenNo:=Fph;
    end;
  end;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 发运计划明细 ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
//          if (Kdx<>0) or (RkdMx.RecordCount=0) then begin
            RkdMx.Append;
//          end;
          if RkdMx.State=dsInsert then SampleData(RkdMx,'序号',LeftWith0(RkdMx.RecordCount+1,4));
          CopyRecord(Qry,RkdMx,'序号,ID');
          SampleData(RkdMx,'发票号',OpenNo);
          SampleData(RkdMx,'产品规格',Qry,'产品规格');
          SampleData(RkdMx,'数量',Qry,'数量');
          SampleData(RkdMx,'合同编号',Qry,'合同编号');
          SampleData(RkdMx,'采购ID',Qry,'采购ID');
          if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post;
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

procedure TFrmSJFYQDEdit.addRecBtnClick(Sender: TObject);
begin
  RkdMx.Append;
  SampleData(RkdMx,'序号',LeftWith0(RkdMx.RecordCount+1,4));
  SampleData(RkdMx,'备注','手工增加');
  SampleData(RkdMx,'采购ID',-1);
end;

procedure TFrmSJFYQDEdit.AppendFromDDzxqkBtnClick(Sender: TObject);
var
  IDs,ID, Cond:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  Cond:='isnull(执行完毕,0)=0'; //  and isnull(库存数量,0)>0
  IDs:=SelCommTbl('订单执行情况',Cond,'dbo.CGIDinBTHMx(采购ID) as 已使用');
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
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          RkdMx.Append;
          SampleData(RkdMx,'序号',LeftWith0(RkdMx.RecordCount+1,4));
          CopyRecord(Qry,RkdMx,'序号');
          SampleData(RkdMx,'发票号',OpenNo);
          SampleData(RkdMx,'产品规格',Qry,'产品规格');
          SampleData(RkdMx,'合同数量',Qry,'数量');
          SampleData(RkdMx,'合同编号',Qry,'合同编号');
          SampleData(RkdMx,'备注',Qry,'其他备注');
          SampleData(RkdMx,'采购ID',Qry,'采购ID');
          if RkdMx.State in [dsInsert,dsEdit] then RkdMx.Post;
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

End.

