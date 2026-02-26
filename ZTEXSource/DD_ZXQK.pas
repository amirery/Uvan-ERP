unit DD_ZXQK;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxLookAndFeelPainters, ADODB, DateUtils, Printers,
  cxBlobEdit, cxCheckBox, Menus, ComCtrls, cxMemo, cxDBEdit, cxGridExportLink,
  cxCurrencyEdit, siComp, siLngLnk, Base_Frm;

type
  TFrmDDZXQK = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    SeeBtn: TSpeedButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxMenu1: TcxGridPopupMenu;
    PrnBtn: TSpeedButton;
    exitBtn: TSpeedButton;
    DDZXQry: TADOQuery;
    OpenTimer1: TTimer;
    DDZXQrys: TDataSource;
    View1FPH: TcxGridDBColumn;
    View1KHBH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1HTBH: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    View1CJMC: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1FYFS: TcxGridDBColumn;
    View1CPYQ: TcxGridDBColumn;
    View1QTBZ: TcxGridDBColumn;
    View1DKSJ: TcxGridDBColumn;
    View1DKSL: TcxGridDBColumn;
    View1SLQF: TcxGridDBColumn;
    View1KW: TcxGridDBColumn;
    View1FYSL: TcxGridDBColumn;
    View1KCSL: TcxGridDBColumn;
    View1WXID: TcxGridDBColumn;
    View1CGID: TcxGridDBColumn;
    View1CHRZH: TcxGridDBColumn;
    CHRZBtn: TSpeedButton;
    MsgPnl: TAutoPanel;
    Label3: TLabel;
    gcmcBox: TcxComboBox;
    View1CJJC: TcxGridDBColumn;
    View1CE: TcxGridDBColumn;
    FPMx: TADOQuery;
    FPMxs: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    View1BZFS: TcxGridDBColumn;
    View1JQGG: TcxGridDBColumn;
    AutoPanel3: TAutoPanel;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2FPH: TcxGridDBColumn;
    View2SFSL: TcxGridDBColumn;
    View2ZZSFPH: TcxGridDBColumn;
    View2KPRQ: TcxGridDBColumn;
    Level2: TcxGridLevel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    Lvl3: TcxGridLevel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    CEMx: TADOQuery;
    CEMxs: TDataSource;
    View1SFYH: TcxGridDBColumn;
    View1YHDH: TcxGridDBColumn;
    View3XM: TcxGridDBColumn;
    View3RQ: TcxGridDBColumn;
    View3SL: TcxGridDBColumn;
    View3ZY: TcxGridDBColumn;
    View3CGID: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    SetitOKmnu: TMenuItem;
    View1ID: TcxGridDBColumn;
    View1KPSJ: TcxGridDBColumn;
    View1ZXWB: TcxGridDBColumn;
    Setitnomnu: TMenuItem;
    N1: TMenuItem;
    HideOkMnu: TMenuItem;
    pBar: TProgressBar;
    View1TZDH: TcxGridDBColumn;
    View1YFKHSL: TcxGridDBColumn;
    View1FYFSGG: TcxGridDBColumn;
    View1GGSL: TcxGridDBColumn;
    View1GGR: TcxGridDBColumn;
    CpYQgrpBox: TGroupBox;
    cxGrid4: TcxGrid;
    View4: TcxGridDBTableView;
    Lvl4: TcxGridLevel;
    YHMx: TADOQuery;
    YHMXs: TDataSource;
    View4YHDH: TcxGridDBColumn;
    View4DZ: TcxGridDBColumn;
    View4QXMS: TcxGridDBColumn;
    N2: TMenuItem;
    ExportDataMnu: TMenuItem;
    View1SFSL: TcxGridDBColumn;
    View1CGRQ: TcxGridDBColumn;
    View1XFPJ: TcxGridDBColumn;
    View1YFPJ: TcxGridDBColumn;
    View1SFPJ: TcxGridDBColumn;
    View1GCQRJQ1: TcxGridDBColumn;
    View1GCQRJQ2: TcxGridDBColumn;
    View1GCQRJQ3: TcxGridDBColumn;
    View1GCFHRQ: TcxGridDBColumn;
    View1HWZT: TcxGridDBColumn;
    View1HWXZ: TcxGridDBColumn;
    View1YCH: TcxGridDBColumn;
    View1CHR: TcxGridDBColumn;
    View1CHRQ: TcxGridDBColumn;
    View1CHWB: TcxGridDBColumn;
    View1BZR: TcxGridDBColumn;
    View1BZRQ: TcxGridDBColumn;
    CPYQMemo: TcxMemo;
    View1CGDJ: TcxGridDBColumn;
    View1CGJE: TcxGridDBColumn;
    View1WXDJ: TcxGridDBColumn;
    View1WXJE: TcxGridDBColumn;
    N3: TMenuItem;
    sumItem: TMenuItem;
    siLangLinked1: TsiLangLinked;
    View2CHSJ: TcxGridDBColumn;
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure OpenTimer1Timer(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure CHRZBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure SetitOKmnuClick(Sender: TObject);
    procedure SetitnomnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure HideOkMnuClick(Sender: TObject);
    procedure DDZXQryAfterOpen(DataSet: TDataSet);
    procedure DDZXQryFetchProgress(DataSet: TCustomADODataSet; Progress,
      MaxProgress: Integer; var EventStatus: TEventStatus);
    procedure DDZXQryAfterClose(DataSet: TDataSet);
    procedure ExportDataMnuClick(Sender: TObject);
    procedure CPYQMemoDblClick(Sender: TObject);
    procedure View4MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure View3MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure View2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FCurCGID:Integer;
    ShowisOK:Boolean;  //显示已经执行完毕的数据
    procedure FreshGcmc;   //刷新工厂名称
    procedure OpenData;   //打开数据
    procedure MakeCHRZ;  //创建催货日志
    procedure MyView1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure LinkCGIDInfo(NxID:Integer);
  public
    { Public declarations }
  end;

var
  FrmDDZXQK: TFrmDDZXQK;

implementation

uses MyPublic, Sv_Data, Values, PrintGrid, DbMemo;

{$R *.dfm}

procedure TFrmDDZXQK.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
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

procedure TFrmDDZXQK.View2MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    if cxGrid2.Height>20 then begin
      cxGrid2.Tag:=cxGrid2.Height;
      cxGrid2.Height:=20;
    end else begin
      cxGrid2.Height:=cxGrid2.Tag;
    end;
  end;
end;

procedure TFrmDDZXQK.View3MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    if cxGrid3.Height>20 then begin
      cxGrid3.Tag:=cxGrid3.Height;
      cxGrid3.Height:=20;
    end else begin
      cxGrid3.Height:=cxGrid3.Tag;
    end;
  end;
end;

procedure TFrmDDZXQK.View4MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if (Button=mbLeft) and (ssDouble in Shift) then begin
    if cxGrid4.Height>20 then begin
      cxGrid4.Tag:=cxGrid4.Height;
      cxGrid4.Height:=20;
    end else begin
      cxGrid4.Height:=cxGrid4.Tag;
    end;
  end;
end;

procedure TFrmDDZXQK.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=Date;
  View1.CustRestoreFromIni('',True);
  cxGrid2.Visible := ManType in [0,1,2,4,6];
  cxGrid3.Visible := ManType in [0,1,2,4,6];
  cxGrid4.Visible := ManType in [0,1,2,4,6];
  CpYQgrpBox.Visible := ManType in [0,1,2,4,6];
  case ManType of
    3: cxGrid2.Align := alClient;
  end;
  
  if IsManager=False then begin
    if Assigned(View1CGDJ) then (View1CGDJ.Properties as TcxCurrencyEditProperties).EchoMode := eemPassword;
    if Assigned(View1CGJE) then (View1CGJE.Properties as TcxCurrencyEditProperties).EchoMode := eemPassword;
    if Assigned(View1WXDJ) then (View1WXDJ.Properties as TcxCurrencyEditProperties).EchoMode := eemPassword;
    if Assigned(View1WXJE) then (View1WXJE.Properties as TcxCurrencyEditProperties).EchoMode := eemPassword;
  end else begin
    if Assigned(View1CGDJ) then (View1CGDJ.Properties as TcxCurrencyEditProperties).EchoMode := eemNormal;
    if Assigned(View1CGJE) then (View1CGJE.Properties as TcxCurrencyEditProperties).EchoMode := eemNormal;
    if Assigned(View1WXDJ) then (View1WXDJ.Properties as TcxCurrencyEditProperties).EchoMode := eemNormal;
    if Assigned(View1WXJE) then (View1WXJE.Properties as TcxCurrencyEditProperties).EchoMode := eemNormal;
  end;
end;

procedure TFrmDDZXQK.OpenData;
const
  Flds='发票号,客户编号,客户简称,合同号,产品编号,产品名称,产品规格,数量,催货日志号,合同编号,工厂交期,'+
   '交货时间,厂家名称,客户订单号,发运方式,产品要求,其他备注,到库时间,到库数量,数量齐否,差额,库位,'+
   '发运数量,库存数量,外销ID,采购ID,厂家简称,通知单号,包装方式,交期更改,是否验货,验货单号,开票时间,'+
   '执行完毕,ID,应发客户数量,发运方式更改,更改数量,更改人,实发数量,采购日期,需发配件,实发配件,应发配件,'+
   '工厂确认交期1,工厂确认交期2,工厂确认交期3,工厂发货日期,货物状态,货物性质,已催货,催货人,催货日期,'+
   '催货完毕,标志人,标志日期,单价,金额,外销单价,外销金额';
var
  TranSQL,Gcmc:string;
  recCnt,CGID,KdxCGID:Integer;
begin
  if ShowisOK=False then begin
    TranSQL:='(isnull(执行完毕,0)=0)';
  end else begin
    TranSQL:='(1=1)';
  end;
  if YearOf(cxDateEdit1.Date)>1910 then begin
    TranSQL:=TranSQL+' and (convert(varchar(8),工厂交期,112)>='+addYH(cxDateEdit1.Date)+')';
  end;
  if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
    TranSQL:=TranSQL+' and (convert(varchar(8),工厂交期,112)<='+addYH(cxDateEdit2.Date)+')';
  end;
  Gcmc:=Trim(gcmcBox.Text);
  if Gcmc<>'' then begin
    TranSQL:=TranSQL+' and ((厂家名称 Like ''%'+Gcmc+'%'') Or (厂家简称='+addYH(Gcmc)+'))';
  end;
  case ManType of
    0:;
    1,2: begin
      TranSQL := AddKhJcLimitCond(TranSQL,'厂家简称');   //加入限制客户简称的限制条件
    end;
    else begin
      TranSQL := AddKhJcLimitCond(TranSQL,'客户简称');   //加入限制客户简称的限制条件
    end;
  end;

  View1.OnFocusedRecordChanged:=nil;
  with DDZXQry do begin
    Active:=False;
    SQL.Clear;
    SQL.Text := 'Select '+ Flds +' From 订单执行情况 ';
    SQL.Add('Where '+ TranSQL );
    if ShowisOK then begin
      SQL.Add('union all');
      SQL.Add( 'Select '+ Flds +' From 订单执行情况已完毕 ' );
      SQL.Add('Where '+ TranSQL );
    end;
  end;

  FCurCGID:=0;
  try
    View1.BeginUpdate;
    MsgPnl.ShowPnlCenter;
    View1.DataController.DataSource:=nil;
    SeeBtn.Enabled:=False;
    recCnt:=GetDDZXRecCount('订单执行情况','ID',TranSQL);
    try
      pBar.Max:=recCnt;
      pBar.Position:=0;
      pBar.Update;
      if recCnt=0 then begin
        DDZXQry.ExecuteOptions:=[];
        DDZXQry.Open;
      end else begin
        DDZXQry.ExecuteOptions:=[eoAsyncFetchNonBlocking];
        DDZXQry.Open;
        while DDZXQry.RecordCount<recCnt do begin
          Application.ProcessMessages;
        end;
        pBar.Position:=pBar.Max;
      end;
    except
      CopyTo(DDZXQry.SQL.Text);
      ShowADOCError;
    end;
  finally
    SeeBtn.Enabled:=True;
    View1.DataController.DataSource:=DDZXQrys;
    View1.EndUpdate;
    View1.OnFocusedRecordChanged:= MyView1FocusedRecordChanged;
    KdxCGID:=View1.GetItemIndex('采购ID');
    if KdxCGID<>-1 then begin
      CGID:= round(variantasNumber(View1.DataController.Values[0,KdxCGID]));
      LinkCGIDInfo(CGID);
    end else begin
      With View1.CreateColumn do begin
        DataBinding.FieldName := '采购ID';
        Width := 70 ;
        Visible := False;
      end;
      CGID := DDZXQry.FieldByName('采购ID').AsInteger;
      LinkCGIDInfo(CGID);
    end;
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmDDZXQK.SeeBtnClick(Sender: TObject);
begin
  OpenData;
end;

procedure TFrmDDZXQK.FreshGcmc;   //刷新工厂名称
var
  Qry:TADOQuery;
  sMc:string;
begin
  if not (ManType in [0,1,2]) then Exit;
  
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select distinct 厂家名称 from 订单执行情况 ';
  case ManType of
    0:;
    1,2: begin
        Qry.SQL.Add('Where 厂家简称 in '+ PKhjcList );
      end;
    3,4,5,6:begin
        Qry.SQL.Add('Where 客户简称 in '+ PKhjcList );
      end;
  end;
  Qry.SQL.Add('order By 厂家名称');
  try
    try
      Qry.Open;
      Qry.First;
      gcmcBox.Properties.Items.Clear;
      while not Qry.Eof do begin
        sMc:=Trim(Qry.Fields[0].AsString);
        if gcmcBox.Properties.Items.IndexOf(sMc)=-1 then
          gcmcBox.Properties.Items.Add(sMc);
        Qry.Next;
        Application.ProcessMessages;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDZXQK.OpenTimer1Timer(Sender: TObject);
begin
  OpenTimer1.Enabled:=False;
  FreshGcmc;   //刷新工厂名称
  OpenData;
end;

procedure TFrmDDZXQK.PrnBtnClick(Sender: TObject);
begin
  PrintGridView(View1,nil,Caption,'',poLandscape);
end;

procedure TFrmDDZXQK.exitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmDDZXQK.ExportDataMnuClick(Sender: TObject);
Var
  FName: String;
  SDlg: TSaveDialog;
  isCutFld:Boolean;
Begin
  SDlg := TSaveDialog.Create(Application);
  SDlg.Filter := 'Excel 文件(*.XLS)|*.XLS|HTML文件(*.HTM)|*.HTM|XML文件(*.XML)|*.XML|文本文件(*.TXT)|*.TXT';
  SDlg.FilterIndex := 1;
  If SDlg.Execute Then Begin
    isCutFld:=not IsManager;
    if isCutFld=False then begin
      case MessageDlg('此次导出您需要导出"外销单价"等关键字段的数据吗?',mtConfirmation,[mbYes,mbNo,mbCancel],0) of
        mrYes: isCutFld:=False;
        mrNo: isCutFld:=True;
        else Exit;
      end;
    end;
    try
      if isCutFld then begin
        View1CGDJ.DataBinding.FieldName:='';
        View1CGJE.DataBinding.FieldName:='';
        View1WXDJ.DataBinding.FieldName:='';
        View1WXJE.DataBinding.FieldName:='';
      end;
      FName := SDlg.FileName;
      Case SDlg.FilterIndex Of
        1: Begin
            FName := ChangeFileExt(FName, '.XLS');
            ExportGridToExcel(FName, CxGrid1, False);
            ShowMessage('数据已经成功导出至:' + FName + #13+
            IIF(isCutFld=False,'警告:导出数据中包括外销,采购单价,请注意',''));
          End;
        2: Begin
            FName := ChangeFileExt(FName, '.HTM');
            ExportGridToHTML(FName, CxGrid1, False);
            ShowMessage('数据已经成功导出至:' + FName + #13+
            IIF(isCutFld=False,'警告:导出数据中包括外销,采购单价,请注意',''));
          End;
        3: Begin
            FName := ChangeFileExt(FName, '.XML');
            ExportGridToXML(FName, CxGrid1, False);
            ShowMessage('数据已经成功导出至:' + FName + #13+
            IIF(isCutFld=False,'警告:导出数据中包括外销,采购单价,请注意',''));
          End;
        4: Begin
            FName := ChangeFileExt(FName, '.TXT');
            ExportGridToText(FName, CxGrid1, False);
            ShowMessage('数据已经成功导出至:' + FName + #13+
            IIF(isCutFld=False,'警告:导出数据中包括外销,采购单价,请注意',''));
          End;
      End;
    finally
      if isCutFld then begin
        View1CGDJ.DataBinding.FieldName:='采购单价';
        View1CGJE.DataBinding.FieldName:='采购金额';
        View1WXDJ.DataBinding.FieldName:='外销单价';
        View1WXJE.DataBinding.FieldName:='外销金额';
      end;
    end;
  End;
  SDlg.Free;
end;

procedure TFrmDDZXQK.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle=fsMdiChild then action:=caFree;
end;

procedure TFrmDDZXQK.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

procedure TFrmDDZXQK.FormShow(Sender: TObject);
begin
  CHRZBtn.Enabled := ManType = 0 ;
end;

procedure TFrmDDZXQK.CHRZBtnClick(Sender: TObject);
var
  Mark:TBookmark;
  hasRZ:Boolean;
begin
  Mark:=DDZXQry.GetBookmark;
//  View1.BeginUpdate;
  DDZXQry.DisableControls;
  MsgPnl.ShowPnlCenter;
  try
    View1.ApplyDataSetFilterandOrder;
    with DDZXQry do begin
      First;
      hasRZ:=False;
      while not Eof do begin
        if Trim(FieldByName('催货日志号').AsString)<>'' then begin
          hasRZ:=True;
        end;
        Next;
      end;
    end;
    if DDZXQry.BookmarkValid(Mark) and (DDZXQry.RecordCount>0) then begin
      DDZXQry.GotoBookmark(Mark);
    end;
    if hasRZ=True then begin
      if MessageDlg('您选择的记录中已经有部分制作过催货日志,您需要继续吗?',mtWarning,[mbYes,mbCancel],0)=mrYes then begin
        hasRZ:=False;
      end;
    end;
    if hasRZ=False then begin
      MakeCHRZ;  //创建催货日志
    end;
  finally
    View1.ClearDataSetFilterandOrder;
    MsgPnl.HidePnl;
    DDZXQry.EnableControls;
//    View1.EndUpdate;
  end;
end;

procedure TFrmDDZXQK.MakeCHRZ;  //创建催货日志
var
  Mark:TBookmark;
  Qry:TADOQuery;
  NewRZH,DefaLeft,IDs,Gcmc:string;
  isOK:Boolean;
  GcmcList,BhList:TStrings;
  Kdx,Vdx:Integer;
begin
  if DDZXQry.Active=False then Exit;
  if MessageDlg('您确认需要新建催货日志吗?',mtWarning,[mbyes,mbCancel],0)<>Mryes then Exit;
  DefaLeft:='RZ'+FormatDatetime('yymmdd',Date);
  NewRZH:=GetNextMaxNo('催货日志','催货日志号',DefaLeft,3);
  Vdx:=StrToIntDef(Copy(NewRZH,Length(NewRZH)-2,3),1);
  Dec(Vdx);
  GcmcList:=TStringList.Create;
  BhList:=TStringList.Create;
  Qry:=TADOQuery.Create(Self);
  
  Qry.Connection:=SvData.ADOC;
  Qry.LockType:=ltBatchOptimistic;
  Qry.SQL.Text:='Select * From 催货日志';
  Qry.SQL.Add('Where 催货日志号='+addYH(NewRZH));
  Mark:=DDZXQry.GetBookmark;
  View1.BeginUpdate;
  MsgPnl.ShowPnlCenter;
  isOK:=False;
  try
    try
      Qry.Open;
      with DDZXQry do begin
        First;
        while not Eof do begin
          if FieldByName('差额').AsFloat=0 then begin
            Next;
            Continue;
          end;
          Gcmc:=Trim(FieldByName('厂家名称').AsString);
          if GcmcList.IndexOf(Gcmc)=-1 then begin
            Inc(Vdx);
            GcmcList.Add(Gcmc);
            BhList.Add(DefaLeft+leftWith0(Vdx,3));
          end;
          Next;
        end;

        First;
        IDs:='';
        while not Eof do begin
          Qry.Append;
          CopyRecord(DDZXQry,Qry,'ID');
          Gcmc:=Trim(FieldByName('厂家名称').AsString);
          Kdx:=GcmcList.IndexOf(Gcmc);
          if Kdx=-1 then Kdx:=0;  //防止出错
          NewRZH:=BhList.Strings[Kdx];
          SampleData(Qry,'催货日志号',NewRZH);
          SampleData(Qry,'日期',Date,True);
          SampleData(Qry,'业务员编号',PuserId);
          SampleData(Qry,'业务员名称',PuserName);
          SampleData(Qry,'部门编号',PbmBh);
          SampleData(Qry,'部门名称',Pbmmc);

          if Qry.State in [dsInsert,dsEdit] then Qry.Post;
          if IDs<>'' then IDs:=IDs+',';
          IDs:=IDs+Trim(FieldByName('采购ID').AsString);
          Next;
        end;
      end;
      if DDZXQry.BookmarkValid(Mark) and (DDZXQry.RecordCount>0) then begin
        DDZXQry.GotoBookmark(Mark);
      end;
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      if Qry.RecordCount>0 then begin
        isOK:=False;
        try
          SvData.ADOC.BeginTrans;
          Qry.UpdateBatch();
          SvData.ADOC.CommitTrans;
          isOK:=True;
        except
          if SaveAgain(Qry)=False then begin
            ShowADOCError;
          end else begin
            isOK:=True;
          end;
        end;
        if isOK and (IDs<>'') then begin
          with DDZXQry do begin
            First;
            while not Eof do begin
              Gcmc:=Trim(FieldByName('厂家名称').AsString);
              Kdx:=GcmcList.IndexOf(Gcmc);
              if Kdx=-1 then Kdx:=0;  //防止出错
              NewRZH:=BhList.Strings[Kdx];
              SampleData(DDZXQry,'催货日志号',NewRZH);
              if State in [dsInsert,dsEdit] then Post;
              Next;
            end;
          end;
          if DDZXQry.BookmarkValid(Mark) and (DDZXQry.RecordCount>0) then begin
            DDZXQry.GotoBookmark(Mark);
          end;
        end;
      end;
      if Qry.Active then Qry.Close;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    end;
  finally
    MsgPnl.HidePnl;
    View1.EndUpdate;
    Qry.Free;
    GcmcList.Free;
    if isOK then begin
      ShowMessage('恭喜,生成的催货日志号为['+SpcStrings(bhList)+']');
    end;
    BhList.Free;
    if DDZXQry.BookmarkValid(Mark) then DDZXQry.FreeBookmark(Mark);
  end;
end;

procedure TFrmDDZXQK.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx, KdxWB:Integer;
  isWB:Boolean;
begin
  Kdx:=View1.GetItemIndex('已催货');
  KdxWB:=View1.GetItemIndex('执行完毕');
  if Kdx>=0 then begin
    isWB:=VariantAsBoolean(AViewInfo.GridRecord.Values[Kdx]);
    if isWB then begin
      ACanvas.Brush.Color:=clLime;
    end;
  end;
  if KdxWB>=0 then begin
    isWB:=VariantAsBoolean(AViewInfo.GridRecord.Values[KdxWB]);
    if isWB=True then begin
      ACanvas.Font.Style:=ACanvas.Font.Style+[fsStrikeOut];
    end;
  end;
end;

procedure TFrmDDZXQK.SetitOKmnuClick(Sender: TObject);
var
  ID,IDs:string;
  Idx,Kdx,KdxWb:Integer;
  Qry:TADOQuery;
begin
  Idx:=View1.Controller.SelectedRowCount;
  if View1.Controller.SelectedRowCount=0 then begin
    ShowMessage('请先选择至少一条记录!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    ShowMessage('无法定位ID列,请联系程序开发人员!');
    Exit;
  end;
  KdxWb:=View1.GetItemIndex('执行完毕');
  if KdxWB=-1 then begin
    ShowMessage('无法定位"执行完毕"列,请联系程序开发人员!');
    Exit;
  end;
  if MessageDlg('您确实想将你选择的 '+Inttostr(Idx)+' 条记录设置为 <已执行完毕> 状态吗?',mtWarning,[mbYes,mbCancel],0)<>mrYes then Exit;

  IDs:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    ID:=VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if ID<>'' then begin
      if IDs<>'' then IDs:=IDs+',';
      IDs:=IDs+ID;
    end;
  end;
  if IDs='' then Exit;
  IDs:='('+IDs+')';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Update 订单执行情况';
  Qry.SQL.Add('  Set 执行完毕=1');
  Qry.SQL.Add(' Where ID in '+IDs);
  Qry.SQL.Add(';');
  Qry.SQL.Add('exec('+addYH('dbo.transferDDzxQK')+')');
  try
    try
      Qry.ExecSQL;
      for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
        View1.Controller.SelectedRows[Idx].Values[KdxWb]:=True;
      end;
      SaveDaily('设置订单<已执行完毕>状态','订单执行情况','发票号',IDS);
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDZXQK.SetitnomnuClick(Sender: TObject);
var
  ID,IDs:string;
  Idx,Kdx,KdxWb:Integer;
  Qry:TADOQuery;
begin
  Idx:=View1.Controller.SelectedRowCount;
  if View1.Controller.SelectedRowCount=0 then begin
    ShowMessage('请先选择至少一条记录!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    ShowMessage('无法定位ID列,请联系程序开发人员!');
    Exit;
  end;
  KdxWb:=View1.GetItemIndex('执行完毕');
  if KdxWB=-1 then begin
    ShowMessage('无法定位"执行完毕"列,请联系程序开发人员!');
    Exit;
  end;
  if MessageDlg('您确实想将你选择的 '+Inttostr(Idx)+' 条记录设置为 <未执行完毕> 状态吗?',mtWarning,[mbYes,mbCancel],0)<>mrYes then Exit;

  IDs:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    ID:=VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if ID<>'' then begin
      if IDs<>'' then IDs:=IDs+',';
      IDs:=IDs+ID;
    end;
  end;
  if IDs='' then Exit;
  IDs:='('+IDs+')';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Update 订单执行情况已完毕';
  Qry.SQL.Add('  Set 执行完毕=0');
  Qry.SQL.Add(' Where ID in '+IDs);
  Qry.SQL.Add(';');
  Qry.SQL.Add('exec('+addYH('dbo.transferDDzxQKBack')+')');
  try
    try
      Qry.ExecSQL;
      for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
        View1.Controller.SelectedRows[Idx].Values[KdxWb]:=False;
      end;
      SaveDaily('设置订单<未执行完毕>状态','订单执行情况','发票号',IDS);
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDZXQK.PopupMenu1Popup(Sender: TObject);
begin
  SetitOKmnu.Enabled := (Pos(UpperCase('AllowDDZXEND'),UpperCase(PMenu))>0) or (Pos(UpperCase('ALLMENU'),UpperCase(PMenu))>0);
  Setitnomnu.Enabled := SetitOKmnu.Enabled;
  HideOkMnu.Checked:=not ShowisOK;
  sumItem.Checked := View1.OptionsView.Footer;
end;

procedure TFrmDDZXQK.HideOkMnuClick(Sender: TObject);
begin
  ShowisOK:=not ShowisOK;
  OpenData;
end;

procedure TFrmDDZXQK.DDZXQryAfterOpen(DataSet: TDataSet);
begin
  DataSet.RecNo:=1;       //此句很重要
end;

procedure TFrmDDZXQK.DDZXQryFetchProgress(DataSet: TCustomADODataSet;
  Progress, MaxProgress: Integer; var EventStatus: TEventStatus);
begin
  PBar.Position := Progress;
  PBar.Update;
end;

procedure TFrmDDZXQK.CPYQMemoDblClick(Sender: TObject);
begin
  ModiDBMemo(Sender);
end;

procedure TFrmDDZXQK.DDZXQryAfterClose(DataSet: TDataSet);
begin
  FPMx.Close;
  CEMx.Close;
end;

procedure TFrmDDZXQK.MyView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  KdxCGID,CGID:Integer;
begin
  KdxCGID:=View1.GetItemIndex('采购ID');
  if KdxCGID=-1 then begin
     With View1.CreateColumn do begin
       DataBinding.FieldName := '采购ID';
       Width := 70 ;
       Visible := False;
       Exit;
     end;
  end;
  if Assigned(AFocusedRecord) then begin
    CGID := Round(VariantAsNumber(AFocusedRecord.Values[KdxCGID]));
    if FCurCGID<>CGID then begin
      LinkCGIDInfo(CGID);
    end;
  end;
end;

procedure TFrmDDZXQK.LinkCGIDInfo(NxID:Integer);
var
  TranSQL:string;
  Qry:TADOQuery;
begin
  Caption:='订单执行情况   (相关采购ID号:'+Inttostr(NxID)+')';
  FCurCGID:=NXID;
  TranSQL:='采购ID='+inttostr(NxID);
  View2.BeginUpdate;
  View3.BeginUpdate;
  try
    ReplaceSQLSet(FPMx,TranSQL);
    ReplaceSQLSet(YHMx,TranSQL);
    if CEMx.Active then CEMx.Close;
    CEMx.SQL.Text:='执行差额分析 '+AddYH(IntToStr(NxID));
    try
      FPMx.Open;
      YHMx.Open;
    except
      CopyTo(FPMx.SQL.Text+#13+YHMx.SQL.Text);
      ShowADOCError('差额计算:'+FPMx.SQL.Text+#13+YHMx.SQL.Text);
    end;
    try
      if NxID>0 then begin
        CEMx.Open;
      end;
    except
      CopyTo(CEMx.SQL.Text);
      ShowADOCError;
    end;
    Qry:=TADOQuery.Create(Self);
    try
      Qry.Connection:=SvData.ADOC;
      Qry.SQL.Text:='Select 产品要求 From 订单执行情况';
      Qry.SQL.Add('Where 采购ID='+inttostr(NxID));
      Qry.Open;
      CPYQMemo.Lines.Text:=Qry.Fields[0].AsString;
      Qry.Close;
    finally
      Qry.Free;
    end;
  finally
    View2.EndUpdate;
    View3.EndUpdate;
  end;
end;


end.
