unit BaseDtlEdt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxDBEdit, TypePublic, Sign_RSFrame, ComCtrls, cxListView, AutoGrpBox,
  ActnList, StdActns, cxGridBandedTableView, cxGridDBBandedTableView, cxMemo,
  cxDropDownEdit, cxCalendar, Clipbrd;

type
  TFrmBaseDtlEdt = class(TFrmBaseEdt)
    PnlHdr: TAutoPanel;
    PnlDtl: TAutoPanel;
    PnlTool: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    GridSaveMenu: TPopupMenu;
    SaveGridStyleMnu: TMenuItem;
    LoadGridStyleMnu: TMenuItem;
    GridSplitN1: TMenuItem;
    ReCreateStyleMnu: TMenuItem;
    ClearGridStyleMnu: TMenuItem;
    BatchMnu: TMenuItem;
    InportRecBtn: TSpeedButton;
    CopyRecBtn: TSpeedButton;
    CutRecBtn: TSpeedButton;
    PasteRecBtn: TSpeedButton;
    InsertRecBtn: TSpeedButton;
    btnAtt: TSpeedButton;
    attGrpBox: TAutoGrpBox;
    PnlAttach: TAutoPanel;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure SaveGridStyleMnuClick(Sender: TObject);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure ClearGridStyleMnuClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1XHHeaderClick(Sender: TObject);
    procedure BatchMnuClick(Sender: TObject);
    procedure POPMustInPutPopup(Sender: TObject);
    procedure CopyRecBtnClick(Sender: TObject);
    procedure CutRecBtnClick(Sender: TObject);
    procedure PasteRecBtnClick(Sender: TObject);
    procedure InsertRecBtnClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure InportRecBtnClick(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure btnAttClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cxListView1DblClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure attGrpBoxDblClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FStopBatch:Boolean;
  public
    { Public declarations }
    FocusField:string;
    procedure FreshAttchCount; virtual;  //刷新附件个数
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
    procedure SetColumnHeaderClick; virtual;   //设置列标题点击事件
    procedure DDHButtonClick(Sender: TObject; AButtonIndex: Integer);   //订单号点击事件
    procedure DDHValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean); //订单号检查事件
    procedure GCJCButtonClick2(Sender: TObject; AButtonIndex: Integer);   //工厂简称点击事件
    procedure GCJCValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean); //工厂简称检查事件
  end;

var
  FrmBaseDtlEdt: TFrmBaseDtlEdt;

implementation

uses MyPublic, Sv_Data, Grid_Style, Sel_Tbl,Values, SelClient, Sel_DDH,
     Product_New, Sel_CommTbl, Sign_unit, uAttach;

{$R *.dfm}

procedure TFrmBaseDtlEdt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  if ReadOnly then Exit;
  if cdsDtl.Active then cdsDtl.Append;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmBaseDtlEdt.attGrpBoxDblClick(Sender: TObject);
begin
  inherited;
  attGrpBox.Visible := False;
end;

procedure TFrmBaseDtlEdt.BatchMnuClick(Sender: TObject);
begin
  inherited;
  FStopBatch := not FStopBatch;
end;

procedure TFrmBaseDtlEdt.btn1Click(Sender: TObject);
begin
  inherited;
  AddAttachFile(cxListView1,MainTbl,OpenNo); //新增附件
  FreshAttchCount; //刷新附件个数
end;

procedure TFrmBaseDtlEdt.btn2Click(Sender: TObject);
begin
  inherited;
  DelAttachFile(cxListView1,MainTbl,OpenNo);   //删除附件
  FreshAttchCount; //刷新附件个数
end;

procedure TFrmBaseDtlEdt.btn3Click(Sender: TObject);
begin
  inherited;
  DownAttachFile(cxListView1,MainTbl,OpenNo,False);   //下载附件
end;

procedure TFrmBaseDtlEdt.btnAttClick(Sender: TObject);
begin
  attGrpBox.Visible := not attGrpBox.Visible;
  if attGrpBox.Visible then begin
    attGrpBox.Left := PnlTool.Left - attGrpBox.Width;
    attGrpBox.Top := PnlDtl.Top + PnlTool.Top + btnAtt.Top + btnAtt.Height; // - attGrpBox.Height;
    if (attGrpBox.Top + attGrpBox.Height)>(Self.Height - PnlQs.Height) then begin
      attGrpBox.Top := PnlDtl.Top + PnlTool.Top + btnAtt.Top + btnAtt.Height - attGrpBox.Height;
    end;

    attGrpBox.BringToFront;
    if attGrpBox.Tag=0 then begin
      FreshAttachList(cxListView1,MainTbl,OpenNo);  //刷新附件列表
      attGrpBox.Tag:=1;
    end;
  end;
end;

procedure TFrmBaseDtlEdt.ClassTimerTimer(Sender: TObject);
var
  MxSource:string;
begin
  inherited;
  MxSource := BillMxDataSource(MainTbl);   //单据的商品明细配置的数据源，默认为“产品表”
  InportRecBtn.Hint := Format('从【%s】导入明细产品数据.',[MxSource]);
  InportRecBtn.ShowHint := True;
end;

procedure TFrmBaseDtlEdt.ClearGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.ClearGridStyle(View1);
end;

procedure TFrmBaseDtlEdt.CopyRecBtnClick(Sender: TObject);
begin
  inherited;
  CopyDtlRecord(View1);
end;

procedure TFrmBaseDtlEdt.CutRecBtnClick(Sender: TObject);
begin
  inherited;
  if ReadOnly then Exit;
  CutDtlRecord(View1);
end;

procedure TFrmBaseDtlEdt.cxListView1DblClick(Sender: TObject);
begin
  inherited;
  OpenAttachFile(Self,cxListView1,MainTbl,OpenNo); //打开附件 
end;

procedure TFrmBaseDtlEdt.DDHButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DT:TDataSet;
  Fld,DDH:string;
begin
  Fld := '订单号';
  if Sender is TcxDBButtonEdit then begin
    DT := (Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet;
    Fld := (Sender as TcxDBButtonEdit).DataBinding.DataField;
  end else begin
    DT := cdsDtl;
  end;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(DT,Fld,DDH);
end;

procedure TFrmBaseDtlEdt.DDHValidate(Sender: TObject; var DisplayValue: Variant;
  var ErrorText: TCaption; var Error: Boolean);
var
  DT:TDataSet;
  Fld,DDH:string;
begin
  DDH := VarToStrDef(DisplayValue,'');
  if DDH='' then Exit;
  DDH := GetRealDDH(DDH);
  if DDH='' then Exit;

  Fld := '订单号';
  if Sender is TcxDBButtonEdit then begin
    DT := (Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet;
    Fld := (Sender as TcxDBButtonEdit).DataBinding.DataField;
  end else begin
    DT := cdsDtl;
  end;
  SampleData(DT,Fld,DDH);
end;

procedure TFrmBaseDtlEdt.DelBtnClick(Sender: TObject);
begin
  if ReadOnly then Exit;
  inherited;
end;

procedure TFrmBaseDtlEdt.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if ReadOnly then Exit;
  if (cdsDtl.RecordCount>0) and (View1.Controller.SelectedRowCount>0) then
    View1.Controller.DeleteSelection;
  ReSortMxDataForXH(cdsDtl,'序号');
end;

procedure TFrmBaseDtlEdt.DnRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if ReadOnly then Exit;
  if cdsDtl.Active=False then Exit;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=cdsDtl.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;

end;

procedure TFrmBaseDtlEdt.FormActivate(Sender: TObject);
begin
  inherited;
  PasteRecBtn.Enabled := Assigned(ClipQry) and ClipQry.Active and (ReadOnly=False);
end;

procedure TFrmBaseDtlEdt.FormDestroy(Sender: TObject);
begin
  inherited;
//  if FGridMustSave then Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmBaseDtlEdt.FormResize(Sender: TObject);
begin
  inherited;
  btnAtt.Top := PnlTool.Height - btnAtt.Height - 10 ;
end;

procedure TFrmBaseDtlEdt.FreshAttchCount; //刷新附件个数
var
  Cnt:Integer;
begin
  Cnt := GetAttachCount(MainTbl,OpenNo);
  btnAtt.Caption := format('%d 附件',[Cnt]);
  attGrpBox.Caption := format('随付单据 (%d 附件)',[Cnt]);
end;

procedure TFrmBaseDtlEdt.GCJCButtonClick2(Sender: TObject;
  AButtonIndex: Integer);
var
  DT:TDataSet;
  Fld,JC:string;
begin
  Fld := '工厂简称';
  if Sender is TcxDBButtonEdit then begin
    DT := (Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet;
    Fld := (Sender as TcxDBButtonEdit).DataBinding.DataField;
  end else begin
    DT := cdsDtl;
  end;
  JC := MySelClient('客户简称',2);
  if JC='' then Exit;
  SampleData(DT,Fld,JC);
end;


procedure TFrmBaseDtlEdt.GCJCValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DT:TDataSet;
  Fld,JC:string;
begin
  JC := VarToStrDef(DisplayValue,'');
  if JC='' then Exit;
  if FldValueExist('客户表','客户简称',JC)=False then begin
    ErrorText := '输入的简称不存在,请重输!';
    Error := True;
    Exit;
  end;

  Fld := '工厂简称';
  if Sender is TcxDBButtonEdit then begin
    DT := (Sender as TcxDBButtonEdit).DataBinding.DataSource.DataSet;
    Fld := (Sender as TcxDBButtonEdit).DataBinding.DataField;
  end else begin
    DT := cdsDtl;
  end;
  SampleData(DT,Fld,JC);
end;

procedure TFrmBaseDtlEdt.InportRecBtnClick(Sender: TObject);
var
  MxSource,BindDDH,KHJC:string;
begin
  inherited;
  if cdsDtl.FindField('订单号')<>nil then BindDDH := GetSS(cdsDtl,'订单号')
  else if cdsMain.FindField('订单号')<>nil then BindDDH := GetSS(cdsMain,'订单号')
  else BindDDH:='';
  MxSource := BillMxDataSource(MainTbl);   //单据的商品明细配置的数据源，默认为“产品表”
  if SameText('产品表',MxSource) then Begin
    SelProduct(cdsDtl,True);   //从产品表选择数据
  End else
  if SameText('生产传递单明细View',MxSource) then Begin
    ImportDataFromCTDMXView(cdsDtl);  //从 生产传递单明细 引入数据
  End else
  if SameText('成品入库单明细结余VIEW',MxSource) then Begin
    ImportDataFromCPRKDMXJY(cdsDtl);  //从 成品入库单明细结余VIEW 引入数据
  End else
  if SameText('采购加工合同明细VIEW',MxSource) then Begin
    ImportDataFromJGHTMX(cdsDtl,MxSource);  //从 采购加工合同明细VIEW 引入数据
  End else
  if SameText('销售合同明细VIEW',MxSource) then Begin
    KHJC := GetSS(cdsMain,'买方简称');
    ImportDataFromXSHTMX(cdsDtl,MxSource,KHJC);  //从 销售合同明细VIEW 引入数据
  End else
  if SameText('生产传递单明细',MxSource) then Begin
    InportFromSCCTD(cdsDtl,True,BindDDH);  //从生产传递单导入数据
  End else begin
    ImportDataFromBillMX(cdsDtl,MxSource,BindDDH);  //从 指定数据源 引入数据
  end;

end;

procedure TFrmBaseDtlEdt.InsertRecBtnClick(Sender: TObject);
begin
  inherited;
  InsertDtlRecord(View1);
end;

procedure TFrmBaseDtlEdt.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmBaseDtlEdt.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  PnlTool.SetColor(CanEdit);

end;

procedure TFrmBaseDtlEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  SetColumnHeaderClick;  //设置列标题点击事件
  FreshAttchCount; //刷新附件个数
end;

procedure TFrmBaseDtlEdt.PasteRecBtnClick(Sender: TObject);
begin
  inherited;
  if ReadOnly then Exit;
  PasteDtlRecord(View1);
end;

procedure TFrmBaseDtlEdt.POPMustInPutPopup(Sender: TObject);
begin
  inherited;
  BatchMnu.Checked := not FStopBatch ;
end;

procedure TFrmBaseDtlEdt.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmBaseDtlEdt.SaveGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmBaseDtlEdt.SetColumnHeaderClick;  //设置列标题点击事件
var
  Idx:Integer;
begin
  for Idx := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[Idx].OnHeaderClick := View1XHHeaderClick;
  end;
end;

procedure TFrmBaseDtlEdt.UpRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin        //上移
  inherited;
  if ReadOnly then Exit;
  if cdsDtl.Active=False then Exit;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;
end;

procedure TFrmBaseDtlEdt.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
//  Grid_Style.SaveGridStyle(Sender);   //保存表格格式
end;

procedure TFrmBaseDtlEdt.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
//  Grid_Style.SaveGridStyle(Sender);   //保存表格格式
end;

procedure TFrmBaseDtlEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  GridFocusField:=AFocusedItem.DataBinding.FilterFieldName;   //表格当前焦点字段
  FocusField:=AFocusedItem.DataBinding.FilterFieldName;   //表格当前焦点字段
end;

procedure TFrmBaseDtlEdt.View1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Idx:Integer;
  sTxt:string;
  Mark:TBookmark;
begin
  if ((Key = Ord('V')) OR (Key = Ord('v'))) and (ssCtrl in Shift) then begin     // 检查 Ctrl+V 组合键
    if ActiveControlIsTcxGrid(Self.ActiveControl)=False then Exit;
    if FocusField='' then Exit;
    Key := 0;
    Mark:=cdsDtl.GetBookmark;
    DList.Clear;
    DList.Text:=Clipboard.AsText;
    for Idx:=0 to DList.Count-1 do begin
      sTxt:=DList.Strings[Idx];
      if cdsDtl.Eof then cdsDtl.Append;
      SampleData(cdsDtl,FocusField,sTxt);
      cdsDtl.Next;
    end;
    if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark)
    else cdsDtl.First;
  end;
end;

procedure TFrmBaseDtlEdt.View1XHHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
  if CtrlisDown=False then Exit;   //注:只有按住CTRL键时单击鼠标左键才执行批量复制
  if FStopBatch then Exit; //禁止批量复制
  if (Sender is TcxGridDBColumn) then begin
    Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
  end else begin
    Exit;
  end;
  if SameText('序号',Fld)=True then Exit;
  Grid := (Sender as TcxGridDBColumn).GridView as TcxGridDBTableView;
  Dt := Grid.DataController.DataSet;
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
    dType := Dt.FieldByName(Fld).DataType;
    while not Dt.Eof do begin
      case dType of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            if StrToFloatDef(ss, 0) <> 0 then begin
              Oldss := ss;
            end;
            if StrToFloatDef(ss, 0) = 0 then begin
              SampleData(Dt, Fld, OLDss);
            end;
          end
      else begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          if (ss <> '') then begin
            Oldss := ss;
          end;
          if (ss = '') then begin
            SampleData(Dt, Fld, OLDss);
          end;
        end;
      end;
      OnMxChangeFldValue(Fld); //当明细改变字段的值时,执行的事件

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

end.
