Unit GcXJQR;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxLookAndFeelPainters,
  cxGridDBTableView, cxGrid, ADODB, cxCurrencyEdit, cxCheckBox, Buttons,
  cxBlobEdit, Menus, cxSplitter, siComp, siLngLnk;

Type
  TFrmGcXJQR = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    NoBox: TcxButtonEdit;
    BtmPnl: TAutoPanel;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    KhXJMX: TADOQuery;
    KhXJMXs: TDataSource;
    GcXjMx: TADOQuery;
    GcXjMxs: TDataSource;
    View1ZJDH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1MXBB: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1GCJSFQR: TcxGridDBColumn;
    View1GCZJ: TcxGridDBColumn;
    View1KHZJID: TcxGridDBColumn;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    View1CPGG: TcxGridDBColumn;
    View1JHRQ: TcxGridDBColumn;
    View1CJJC: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    Noproductmnu: TMenuItem;
    N2: TMenuItem;
    historyMnu: TMenuItem;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    View2KHZJDH: TcxGridDBColumn;
    View2GCZJDH: TcxGridDBColumn;
    View2ZJRQ: TcxGridDBColumn;
    View2CPBH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2MXBB: TcxGridDBColumn;
    View2GCZJ: TcxGridDBColumn;
    View2KHZJID: TcxGridDBColumn;
    View2QR: TcxGridDBColumn;
    View2GCZJID: TcxGridDBColumn;
    View2JHSJ: TcxGridDBColumn;
    View2BZ: TcxGridDBColumn;
    View2CPBZ: TcxGridDBColumn;
    View2SFZC: TcxGridDBColumn;
    View2ID: TcxGridDBColumn;
    capPnl: TAutoPanel;
    msgPnl: TAutoPanel;
    View2CJBH: TcxGridDBColumn;
    View2CJJC: TcxGridDBColumn;
    View2CJMC: TcxGridDBColumn;
    siLangLinked1: TsiLangLinked;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormShow(Sender: TObject);
    Procedure View2DblClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure SaveBtnClick(Sender: TObject);
    procedure GcXjMxAfterEdit(DataSet: TDataSet);
    procedure ExitBtnClick(Sender: TObject);
    procedure KhXJMXAfterOpen(DataSet: TDataSet);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View2FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure NoproductmnuClick(Sender: TObject);
    procedure View1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure historyMnuClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure capPnlMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure capPnlMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  Private
    { Private declarations }
    FOpenNo: String;
    FModi: Boolean;
    DisRuning:Boolean;
    FoldX,FoldY:Integer;
    
    Procedure SetOpenNo(Const Value: String);
    Procedure SetModi(Const Value: Boolean);
    Procedure OpenData(aOpenNo: String);
    procedure FreshStatus;  //刷新确认状态
    procedure FreshKhxjMxByID(KhxjID:string);
    procedure MyKhXJMXAfterScroll(DataSet: TDataSet);
  Public
    { Public declarations }
    OnlyView: Boolean;
    LinkTbl: TDataSet;
    KHXJID:Integer;
    Property OpenNo: String Read FOpenNo Write SetOpenNo;
    Property Modi: Boolean Read FModi Write SetModi;
  End;

Procedure OpenGcXjQR(aOpenNo: String; aLinkTbl: TDataSet = Nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);

Var
  FrmGcXJQR: TFrmGcXJQR;

Implementation

Uses Sv_Data, MyPublic, Values, GcxjQrSel;

{$R *.dfm}

Procedure OpenGcXjQR(aOpenNo: String; aLinkTbl: TDataSet = Nil; aOnlyView: Boolean = False; MdiChild: Boolean = True);
Begin
  FrmGcXJQR := TFrmGcXJQR.Create(Application);
  With FrmGcXJQR Do Begin
    OpenNo := aOpenNo;
    LinkTbl := aLinkTbl;
    OnlyView := aOnlyView;
    If MdiChild Then Begin
      ShowMdiForm(FrmGcXJQR);
    End
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmGcXJQR.SetOpenNo(Const Value: String);
Begin
  NoBox.Text := Value;
  If FOpenNo = Value Then Exit;
  FOpenNo := Value;
End;

Procedure TFrmGcXJQR.SetModi(Const Value: Boolean);
Begin
//  SaveBtn.Enabled := Value;
  If FModi = Value Then Exit;
  FModi := Value;
End;

Procedure TFrmGcXJQR.OpenData(aOpenNo: String);
Var
  TranSQL: String;
Begin
  TranSQL := '询价单号=' + Addyh(aOpenNo);
  ReplaceSQLSet(KhXJMX, TranSQL);

  DisRuning:=True;
  try
    KhXJMX.AfterScroll:=nil;
    Try
      OpenNo := aOpenNo;
      KhXJMX.Open;
    Except
      CopyTo(KhXJMX.SQL.Text + #13 + GcxjMx.SQL.Text);
      ShowADOCError;
    End;
    KhXJMX.AfterScroll:=MyKhXJMXAfterScroll;
    DisRuning:=False;
    MyKhXJMXAfterScroll(KhXJMX);
  finally
    DisRuning:=False;
  end;
End;

Procedure TFrmGcXJQR.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmGcXJQR.FormShow(Sender: TObject);
Begin
  OpenData(OpenNo);
  View1.CustRestoreFromIni();
  View2.CustRestoreFromIni();
End;

procedure TFrmGcXJQR.FreshKhxjMxByID(KhxjID:string);
//var
//  Qry:TADOQuery;
begin
//  if KhXJMX.Locate('客户询价ID',KhxjID,[])=True then begin
//    Qry:=TADOQuery.Create(Self);
//    Qry.Connection:=SvData.ADOC;
//    Qry.SQl.Text:='Select * From 客户询价单明细';
//    Qry.SQL.Add('Where 客户询价ID='+KhxjID);
//    try
//      Qry.Open;
//      if Qry.RecordCount>0 then begin
//        CopyRecord(Qry,KhXJMX,'ID,客户询价ID');
//      end;
//      Qry.Close;
//    finally
//      Qry.Free;
//    end;
//  end else begin
//    KhXJMX.First;
//  end;

end;

Procedure TFrmGcXJQR.View2DblClick(Sender: TObject);
Var
  Mark:TBookmark;
  Aid,aKhxjID:string;
  Chk: Boolean;
  Qry:TADOQuery;
  s_QR,s_GCJQR,s_GcXJ,s_GcXjdh,s_JHSJ,s_BZ,s_CJBH,s_CJJC,s_CJMC:string;
Begin
  if View2.FocucedItem<>'确认' then Exit;

  Chk := GcXjMx.FieldByName('确认').AsBoolean;
  aId:= IntToStr(GcXjMx.FieldByName('ID').asInteger);
  aKhxjID:=IntToStr(GcXjMx.FieldByName('客户询价ID').asInteger);
  Chk := Not Chk;
  s_QR:=IIF(Chk,'1','0');
  s_GCJQR:=IIF(Chk,'1','0');
  s_GcXJ:=IIF(Chk,FloatToStr(GcXjMx.FieldByName('工厂询价').AsFloat),'0.00');
  s_GcXjdh:=IIF(Chk,GcXjMx.FieldByName('工厂询价单号').AsString,'0');
  s_JHSJ:=IIF(Chk,GcXjMx.FieldByName('交货时间').AsString,'');
  s_BZ:=IIF(Chk,GcXjMx.FieldByName('备注').AsString,'');
  s_CJBH:=IIF(Chk,GcXjMx.FieldByName('厂家编号').AsString,'');
  s_CJJC:=IIF(Chk,GcXjMx.FieldByName('厂家简称').AsString,'');
  s_CJMC:=IIF(Chk,GcXjMx.FieldByName('厂家名称').AsString,'');

  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;

  Qry.SQL.Text:='Update 工厂询价单明细';
  Qry.SQL.Add(' Set 确认=0');
  Qry.SQL.Add('Where ID<>'+AID);
  Qry.SQL.Add(' and 客户询价ID='+aKhxjID);
  Qry.SQL.Add(' and 客户询价单号='+addYH(OpenNo));
  Qry.SQL.Add(';');
  Qry.SQL.Text:='Update 工厂询价单明细';
  Qry.SQL.Add(' Set 确认='+s_QR);
  Qry.SQL.Add('Where ID='+AID );
  Qry.SQL.Add(';');

  Qry.SQL.Add('Update 客户询价单明细');
  Qry.SQL.Add('Set 工厂询价='+s_GcXJ+',');
  Qry.SQL.Add(' 工厂价是否确认='+s_GCJQR+',');
  Qry.SQL.Add(' 交货时间='+addYH(s_JHSJ)+',');
  Qry.SQL.Add(' 备注='+addYH(s_BZ)+',');
  Qry.SQL.Add(' 厂家编号='+addYH(s_CJBH)+',');
  Qry.SQL.Add(' 厂家简称='+addYH(s_CJJC)+',');
  Qry.SQL.Add(' 厂家名称='+addyh(s_CJMC));
  Qry.SQL.Add(' Where 询价单号='+addYH(OpenNo));
  Qry.SQL.Add(' and 客户询价ID='+aKhxjID);

  msgPnl.ShowPnlCenter;
  try
    try
      Qry.ExecSQL;
      SampleData(GcXjMx, '确认', Chk);
      if Chk then begin
        Mark:=GcXjMx.GetBookmark;
        GcXjMx.First;
        while not GcXjMx.Eof do begin
          if GcXjMx.FieldByName('ID').AsString<>AID then begin
            SampleData(GcXjMx, '确认', False);
            if GcXjMx.State in [dsInsert,dsEdit] then GcXjMx.Post;
          end;
          GcXjMx.Next;
        end;
        GcXjMx.GotoBookmark(Mark);
      end;
      SampleData(KhXJMX,'工厂询价',s_GcXJ);
      SampleData(KhXJMX,'工厂价是否确认',Chk);
      SampleData(KhXJMX,'交货时间',s_JHSJ);
      SampleData(KhXJMX,'备注',s_BZ);
      SampleData(KhXJMX,'厂家编号',s_CJBH);
      SampleData(KhXJMX,'厂家简称',s_CJJC);
      SampleData(KhXJMX,'厂家名称',s_CJMC);
      if KhXJMX.State in [dsInsert,dsEdit] then KhXJMX.Post;
      
      FreshStatus;  //刷新确认状态
    except
      CopyTo(Qry.SQL.Text);
    end;
  finally
    Qry.Free;
    msgPnl.HidePnl;
  end;
End;

Procedure TFrmGcXJQR.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
//  If Modi Then Begin
//    Case MessageDlg('数据已经修改,您需要保存数据吗?', mtWarning, mbYesNoCancel, 0) Of
//      MrYes: SaveBtn.Click;
//      mrCancel: CanClose := False;
//    End;
//  End;
End;

Procedure TFrmGcXJQR.SaveBtnClick(Sender: TObject);
Var
  rOpen: Boolean;
Begin
  If GcXjMx.State In [dsInsert, dsEdit] Then GcXjMx.Post;
  GcXjMx.First;
  while GcXjMx.Eof do begin
    if Trim(GcXjMx.FieldByName('询价单号').AsString)='' then begin
      GcXjMx.Delete;
      Continue;
    end;
    GcXjMx.Next;
  end;
  GcXjMx.First;
  Try
    SvData.ADOC.BeginTrans;
    GcXjMx.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
    rOpen := True;
  Except
    SvData.ADOC.RollbackTrans;
    If SaveAgain(GcXjMx) Then Begin
      Modi := False;
      rOpen := True;
    End
    Else Begin
      rOpen := False;
      ShowADOCError;
    End;
  End;
  If rOpen Then Begin
    KhXJMX.Close;
    GcXjMx.Close;
    KhXJMX.Open;
    GcXjMx.Open;
    If Assigned(LinkTbl) And LinkTbl.Active Then Begin
      LinkTbl.Close;
      LinkTbl.Open;
    End;
  End;
End;

procedure TFrmGcXJQR.GcXjMxAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmGcXJQR.capPnlMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  FoldX:=x;
  FoldY:=y;
  capPnl.Color:=clGray;
end;

procedure TFrmGcXJQR.capPnlMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  movY:Integer;
begin
  movY:=Y-FoldY;
  Foldx:=X;
  FoldY:=y;
  capPnl.Color:=clBtnFace;
  cxGrid2.Height:=cxGrid2.Height - Y ;
  if cxGrid2.Height<30 then cxGrid2.Height:=30;
  capPnl.Visible:=False;
  cxGrid2.Visible:=False;
  BtmPnl.Visible:=False;

  BtmPnl.Visible:=True;
  cxGrid2.Visible:=True;
  capPnl.Visible:=True;
end;

procedure TFrmGcXJQR.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmGcXJQR.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxXJID,aXJID:Integer;
begin
  KdxXJID:=View1.GetItemIndex('客户询价ID');
  if KdxXJID=-1 then Exit;
  aXJID:=Round(VariantAsNumber(AViewInfo.GridRecord.Values[KdxXJID]));
  if aXJID=KHXJID then begin
    ACanvas.Brush.Color:=clLime;
  end;
end;

procedure TFrmGcXJQR.FreshStatus;  //刷新确认状态
var
  MySQL,WhereSQL:string;
  Qry:TADOQuery;
  allCnt,Cnt:Integer;
begin
  if KhXJMX.Active=false then exit;
  MySQL:=KhXJMX.SQL.Text;
  WhereSQL:=GetSQLKey(MySQL,'Where');
  if WhereSQL='' then WhereSQL:='(1=1)';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select Count(*) as 确认数 From 客户询价单明细';
  Qry.SQL.Add('Where '+WhereSQL);
  Qry.SQL.add(' and ISNULL(工厂价是否确认,0)=1');
  try
    Qry.Open;
    Cnt:=Qry.FieldByName('确认数').asInteger;
    allCnt:=KhXjMx.RecordCount;
    BtmPnl.Caption:='共 '+Inttostr(allCnt)+' 条记录,已确认 '+inttostr(Cnt)+' 条.';
    Qry.Close;
  finally
    Qry.Free;
  end;
  Application.ProcessMessages;
end;

procedure TFrmGcXJQR.KhXJMXAfterOpen(DataSet: TDataSet);
begin
  FreshStatus;  //刷新确认状态
end;

procedure TFrmGcXJQR.View1FocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  View1.PopupMenu:=PopupMenu1;
end;

procedure TFrmGcXJQR.View1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  View1.PopupMenu:=PopupMenu1;
end;

procedure TFrmGcXJQR.View2FocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  View1.PopupMenu:=nil;
end;

procedure TFrmGcXJQR.NoproductmnuClick(Sender: TObject);
var
  KhxjId:string;
  Qry:TADOQuery;
begin
  if MessageDlg('您确实想确认该询价无工厂生产吗?',mtConfirmation,[mbYes,mbCancel],0)<>mrYes  then Exit;
  KhxjId:=KhXJMX.FieldByName('客户询价ID').AsString;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Update 客户询价单明细';
  Qry.SQL.Add('Set 厂家名称='+addYH('<无工厂>')+',');
  Qry.SQL.Add(' 厂家简称='+addYH('<无工厂>')+',');
  Qry.SQL.Add(' 工厂价是否确认=1,');
  Qry.SQL.Add(' 工厂询价ID=0');
  Qry.SQL.Add('Where 客户询价ID='+khxjID);
  try
    try
      Qry.ExecSQL;
      SampleData(KhXJMX,'厂家简称','<无工厂>');
      SampleData(KhXJMX,'厂家名称','<无工厂>');
      SampleData(KhXJMX,'工厂价是否确认',True);
      if KhXJMX.State in [dsinsert,dsedit] then KhXJMX.Post;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmGcXJQR.historyMnuClick(Sender: TObject);
var
  KhxjId,CPGG:string;
  Qry:TADOQuery;
  Aid,vkhxjID,GcXJ,GcXjdh,JhSJ,Memo,Gcbh,GcJc,GcMc:string;
begin
  KhxjId:=KhXJMX.FieldByName('客户询价ID').AsString;
  CPGG:=Trim(KhXJMX.FieldByName('产品规格').AsString);
  if GetGcxjQrSel(CPGG,Aid,vkhxjID,GcXJ,GcXjdh,JhSJ,Memo,Gcbh,GcJc,GcMc)=True then begin
    Qry:=TADOQuery.Create(Self);
    Qry.Connection:=SvData.ADOC;
    Qry.SQL.Text:='Update 工厂询价单明细';
    Qry.SQL.Add(' Set 确认=1');
    Qry.SQL.Add('Where ID='+AID );
    Qry.SQL.Add(';');

    Qry.SQL.Add('Update 客户询价单明细');
    Qry.SQL.Add('Set 工厂询价='+Gcxj+',');
    Qry.SQL.Add(' 工厂价是否确认=1,');
    Qry.SQL.Add(' 工厂询价ID='+aId+',');
    Qry.SQL.Add(' 厂家编号='+addYH(Gcbh)+',');
    Qry.SQL.Add(' 厂家简称='+addYH(GcJc)+',');
    Qry.SQL.Add(' 厂家名称='+addYH(GcMc)+',');
    Qry.SQL.Add(' 交货时间='+addYH(JhSJ));     // +','
//    Qry.SQL.Add(' 备注='+addYH(Memo));
    Qry.SQL.Add('Where 客户询价ID='+khxjID);

    try
      try
        Qry.ExecSQL;
        SampleData(KhXJMX,'厂家简称',GcJc);
        SampleData(KhXJMX,'厂家名称',GcMc);
        SampleData(KhXJMX,'工厂价是否确认',True);
        SampleData(KhXJMX,'工厂询价',GcXJ);
        SampleData(KhXJMX,'工厂询价ID',aID);
        SampleData(KhXJMX,'厂家编号',Gcbh);
        SampleData(KhXJMX,'交货时间',JhSJ);
//        SampleData(KhXJMX,'备注',Memo);
        if KhXJMX.State in [dsinsert,dsedit] then KhXJMX.Post;
      except
        CopyTo(Qry.SQL.Text);
        ShowADOCError;
      end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmGcXJQR.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
  View2.CustSaveToIni();
end;

procedure TFrmGcXJQR.MyKhXJMXAfterScroll(DataSet: TDataSet);
begin
  if DisRuning then Exit;
  if DataSet.Active=False then Exit;
  KhXJID:=DataSet.FieldByName('客户询价ID').asInteger;
  capPnl.Caption:='客户询价ID:('+Inttostr(KhXJID)+') '+
     Trim(DataSet.FieldByName('产品名称').AsString)+ '  ['+
     Trim(DataSet.FieldByName('产品规格').AsString)+ ']';

  if GcXjMx.Active then GcXjMx.Close;
  GcXjMx.SQL.Clear;
  GcXjMx.SQL.Text:='Select b.客户询价单号,ISNULL(b.询价单号,a.询价单号) as 工厂询价单号,';
  GcXjMx.SQL.Add('  a.客户编号 as 厂家编号,a.客户简称 as 厂家简称,a.客户名称 as 厂家名称,');
  GcXjMx.SQL.Add('  a.询价日期,b.产品编号,b.产品名称,b.产品规格,b.明细币别,');
  GcXjMx.SQL.Add('  b.工厂询价,b.客户询价ID,b.确认,b.工厂询价ID,b.交货时间,b.备注,b.产品包装,b.是否询厂,b.ID');
  GcXjMx.SQL.Add('  From 工厂询价单 a, 工厂询价单明细 b ');
  GcXjMx.SQL.Add('  Where a.询价单号=b.询价单号 ');
  GcXjMx.SQL.Add('   and b.客户询价单号='+addYH(OpenNo));
  GcXjMx.SQL.Add('   and b.客户询价ID='+ IntToStr(KhXJID));

  Screen.Cursor:=crSQLWait;
  try
    GcXjMx.Open;
  finally
    Screen.Cursor:=crDefault;
  end;

end;

End.

