unit GZD_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDBEdit, cxCurrencyEdit, TypePublic, cxDropDownEdit, cxCalendar, DateUtils,
  CalcUnit, Grids, DBGrids, cxGridBandedTableView, cxGridDBBandedTableView,
  cxLookAndFeelPainters, cxButtons, cxGridExportLink, Sign_RSFrame, ComCtrls,
  ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmGZDEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    SpeedButton1: TSpeedButton;
    BtnFreshEmp: TSpeedButton;
    BtnBatch: TSpeedButton;
    BtnCalcGS: TSpeedButton;
    CalcUnit1: TCalcUnit;
    Level2: TcxGridLevel;
    View2: TcxGridDBBandedTableView;
    View2XH: TcxGridDBBandedColumn;
    View2XM: TcxGridDBBandedColumn;
    View2DEPT: TcxGridDBBandedColumn;
    View2CQTS: TcxGridDBBandedColumn;
    View2JJGZ: TcxGridDBBandedColumn;
    LblRol: TLabel;
    View2FDGZ: TcxGridDBBandedColumn;
    View2HJ: TcxGridDBBandedColumn;
    View2JSGZ: TcxGridDBBandedColumn;
    View2ZGS: TcxGridDBBandedColumn;
    cxButton1: TcxButton;
    View2TZJJGZ: TcxGridDBBandedColumn;
    View2TZJSGZ: TcxGridDBBandedColumn;
    N1: TMenuItem;
    recalcMnu: TMenuItem;
    resortBtn: TSpeedButton;
    View2ZCJJGZ: TcxGridDBBandedColumn;
    PBar1: TProgressBar;
    procedure FormCreate(Sender: TObject);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure View1JJGZPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure SpeedButton1Click(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure View1CQTSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BtnFreshEmpClick(Sender: TObject);
    procedure View1CQTSHeaderClick(Sender: TObject);
    procedure BtnBatchClick(Sender: TObject);
    procedure BtnCalcGSClick(Sender: TObject);
    procedure View2CQTSHeaderClick(Sender: TObject);
    procedure View2FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure SaveBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure View2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure View2KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxButton1Click(Sender: TObject);
    procedure cxDBDateEdit2PropertiesCloseUp(Sender: TObject);
    procedure recalcMnuClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure resortBtnClick(Sender: TObject);
  private
    { Private declarations }
    CalcObjList:TStrings;    //计算公式列表
    JjgzZJ,YfgzZJ:Double;
    procedure CreateAllFloatFldColumn;  //创建所有工资项的列
    procedure FreshEmpList;  //刷新在职员工列表
    procedure CalcGZ;  //根据配置的计算公式计算各项工资
    procedure CalaGZTax;   //计算应付工资的所得税
    procedure ReCalcGZ;  //重新计算工资
    procedure MsgLblRolToNext;  //循环滚动标签
    function GetNextStartDay:TDateTime;   //获取下一个月起始日期
    procedure ReplaceZeroToNull(DSet:TDataSet);  //将数据集的0值全处理务NULL值
  public
    { Public declarations }
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
  end;

var
  FrmGZDEdt: TFrmGZDEdt;

procedure OpenGZDEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses MyPublic, Sv_Data, Values, GZD_BatchAdd, Modi_Expfrm, Sel_Dept2, Set_Color, Sign_unit, Set_Base_GZ;

{$R *.dfm}

procedure OpenGZDEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmGZDEdt := TFrmGZDEdt.Create(Application.MainForm);
  FrmGZDEdt.OpenNo := sOpenNO;
  FrmGZDEdt.BllState := aBllState;
  FrmGZDEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmGZDEdt, Application.MainForm);
end;

procedure TFrmGZDEdt.FormCreate(Sender: TObject);
begin
  inherited;
  CalcObjList:=TStringList.Create;    //计算公式列表
  MainTbl:='工资表主表';  //主表名
  DtlTbl:='工资表明细';  //明细表名
  KeyFld:='工资单号';  //主表主键字段名
  RegisterFormClass(MainTbl);
end;

procedure TFrmGZDEdt.FormDestroy(Sender: TObject);
begin
  FreeAndNil(CalcObjList);
  inherited;

end;

procedure TFrmGZDEdt.FreshEmpList;    //刷新在职员工列表
var
  Qry:TADOQuery;
  sDept,sName,sYeaMon,sWage:string;
begin
  if cdsDtl.Active=False then Exit;
  sYeaMon := FormatDateTime('yyyymm',cdsMain.FieldByName('开始日期').AsDateTime);
  if sYeaMon='' then begin
    MessageError('请先选择开始日期!');
    Exit;
  end;
  sWage := FormatFloat('0.00',GetBasicWage(sYeaMon));    //获取员工的基本工资,默认...
  Qry:=CreateAdoQ();
  try
    MsgPnl.ShowPnlCenter('正在刷新在职员工列表,请稍候...');
    cdsDtl.DisableControls;
    Qry.SQL.Add('Select B.部门编码,A.生产部门 as 所属部门, ');
    Qry.SQL.Add('     A.编码 as 员工编码,A.员工姓名 as 姓名,ISNULL(C.基本工资,'+sWage+') as 基本工资 ');
    Qry.SQL.Add('	FROM F_生产部门_员工 A ');
    Qry.SQL.Add('	LEFT JOIN F_生产部门 B ON A.生产部门=B.生产部门 ');
    Qry.SQL.Add('	LEFT JOIN Sys员工信息表 C ON A.员工姓名=C.姓名 ');
    Qry.SQL.Add('  Where (1=1) ');
    Qry.SQL.Add('    and 年月='+AddYH(sYeaMon));
    Qry.SQL.Add('    and ISNULL(A.员工姓名,'''')>'''' ');
    Qry.SQL.Add('  Order By B.部门编码,A.编码 ');
    Qry.Open;
    if Qry.RecordCount=0 then begin
      MessageError(Format('[生产部门_员工]表没%s目前没有配置员工！请去基础代码库中配置！',[sYeaMon]));
    end;
    Qry.First;
    while not Qry.Eof do begin
      sDept := GetSS(Qry,'所属部门');
      sName := GetSS(Qry,'姓名');
      if cdsDtl.Locate('所属部门;姓名',vararrayof([sDept,sName]),[])=False then begin
        if GetSS(cdsDtl,'姓名')<>'' then cdsDtl.Append;
        CopyRecord(Qry,cdsDtl,'ID');
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      end;
      MsgLblRolToNext;   //循环滚动标签
      Qry.Next;
    end;
    cdsDtl.First;
  finally
    cdsDtl.EnableControls;
    MsgPnl.HidePnl;
    Qry.Free;
  end;
end;

function TFrmGZDEdt.GetNextStartDay: TDateTime;  //获取下一个月起始日期
var
  Qry:TADOQuery;
  rs:TDateTime;
begin
  Qry:=CreateAdoQ();
  Qry.SQL.Text := 'Select MAX(终止日期)+1 as 开始日期 from 工资表主表 ';
  try
    Qry.Open;
    if Qry.Fields[0].IsNull=False then begin
      rs := Qry.Fields[0].AsDateTime;
    end else begin
      rs := MonFirstDay(Date);
    end;
    Result := rs;
  finally
    Qry.Free;
  end;

end;

procedure TFrmGZDEdt.MsgLblRolToNext;   //循环滚动标签
begin
  if LblRol.Caption='\' then LblRol.Caption:='|'
  else if LblRol.Caption='|' then LblRol.Caption:='/'
  else if LblRol.Caption='/' then LblRol.Caption:='-'
  else if LblRol.Caption='-' then LblRol.Caption:='\'
  else LblRol.Caption := '@';
  LblRol.Update;
//  Application.ProcessMessages;
end;

procedure TFrmGZDEdt.BeforeReWriteDtlKey;
begin
  inherited;
  JjgzZJ := 0;
  YfgzZJ := 0;
end;

procedure TFrmGZDEdt.BtnBatchClick(Sender: TObject);
var
  curFld:string;
begin
  inherited;
  curFld := View1.FocucedItem;
  if cdsDtl.FindField(curFld)=nil then curFld:='';
  if (cdsDtl.FindField(curFld)<>nil) and
     (cdsDtl.FindField(curFld).DataType = ftString) then curFld:='';
  
  OpenGZDBatchAdd(cdsDtl,curFld);
end;

procedure TFrmGZDEdt.BtnCalcGSClick(Sender: TObject);
var
  cdsQry2:TADOQuery;
begin
  cdsQry2:=CreateAdoQ();
  try
    cdsQry2.SQL.Add('Select * From 工资表明细 Where ID=0');
    cdsQry2.Open;
    setModiExp('工资表明细',cdsQry2);
  finally
    cdsQry2.Free;
  end;
end;

procedure TFrmGZDEdt.BtnFreshEmpClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要重新刷新在职员工列表吗?')<>MrYes then Exit;
  FreshEmpList;  //刷新在职员工列表

end;

procedure TFrmGZDEdt.cdsDtlBeforePost(DataSet: TDataSet);
begin
  inherited;
  CalcGZ;  //根据配置的计算公式计算各项工资
  SetZeroToNull(cdsDtl); //设置当前记录为0值设为空值
end;

procedure TFrmGZDEdt.cdsMainNewRecord(DataSet: TDataSet);
var
  NextDay:TDateTime;
begin
  inherited;
  NextDay := GetNextStartDay;   //获取下一个月起始日期
  SampleData(cdsMain,'生成日期',Date,True);
  SampleData(cdsMain,'开始日期',MonFirstDay(NextDay),True);
  SampleData(cdsMain,'终止日期',MonEndDay(NextDay),True);
end;

procedure TFrmGZDEdt.CreateAllFloatFldColumn;
var
  Idx:integer;
  Fld:string;
  Column:TcxGridDBBandedColumn;
begin
  if cdsDtl.Active=False then Exit;
  for Idx := 0 to cdsDtl.FieldCount - 1 do begin
    Fld := cdsDtl.Fields[Idx].FieldName;
    if not (cdsDtl.Fields[Idx].DataType in [ftFloat, ftCurrency, ftBCD]) then Continue;
    Column := View2.GetColumnByFieldName(Fld);
    if Column<>nil then Continue;
    Column := View2.CreateColumnForFieldName(Fld);
    Column.Position.BandIndex := 1;
    Column.PropertiesClass := TcxCurrencyEditProperties;
    Column.OnHeaderClick := View1CQTSHeaderClick;
    if Pos('天数',Fld)>0 then begin
      TcxCurrencyEditProperties(Column.Properties).DisplayFormat := '0.0';
    end else if Pos('数',Fld)>0 then begin
      TcxCurrencyEditProperties(Column.Properties).DisplayFormat := '0';
    end else begin
      TcxCurrencyEditProperties(Column.Properties).DisplayFormat := '0.00';
    end;
    TcxCurrencyEditProperties(Column.Properties).OnValidate := View1CQTSPropertiesValidate;
//    Column.Properties.OnValidate := View1CQTSPropertiesValidate;
    if SameText('计件工资',Fld)=True then begin
      Column.Visible := False;
    end;
  end;
  View2.CreateDefaultFooter();
end;

procedure TFrmGZDEdt.cxButton1Click(Sender: TObject);
var
  Dlg:TSaveDialog;
  sFile:String;
begin
  sFile := Format('工资单-%s.xlsx',[OpenNo]);
  if msgPnl.Visible then msgPnl.Visible := False;
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.FileName := sFile;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmGZDEdt.cxDBDateEdit2PropertiesCloseUp(Sender: TObject);
var
  toDate:TDateTime;
begin
  inherited;
  toDate := (Sender as TcxDBDateEdit).Date;
  toDate := MonEndDay(toDate);
  SampleData(cdsMain,'终止日期',toDate);
end;

procedure TFrmGZDEdt.DelRecBtnClick(Sender: TObject);
begin
  if ReadOnly then Exit;
  if (cdsDtl.RecordCount>0) and (View2.Controller.SelectedRowCount>0) then
    View2.Controller.DeleteSelection;

end;

//procedure TFrmGZDEdt.CreateAllFloatFldColumn;
//var
//  Idx:integer;
//  Fld:string;
//  Column:TcxGridDBColumn;
//begin
//  if cdsDtl.Active=False then Exit;
//  for Idx := 0 to cdsDtl.FieldCount - 1 do begin
//    Fld := cdsDtl.Fields[Idx].FieldName;
//    if not (cdsDtl.Fields[Idx].DataType in [ftFloat, ftCurrency, ftBCD]) then Continue;
//    Column := View1.GetColumnByFieldName(Fld);
//    if Column<>nil then Continue;
//    Column := View1.CreateColumnForFieldName(Fld);
//    Column.PropertiesClass := TcxCurrencyEditProperties;
//    Column.OnHeaderClick := View1CQTSHeaderClick;
//    if Pos('数',Fld)>0 then begin
//      TcxCurrencyEditProperties(Column.Properties).DisplayFormat := '0';
//    end else begin
//      TcxCurrencyEditProperties(Column.Properties).DisplayFormat := '0.00';
//    end;
//    TcxCurrencyEditProperties(Column.Properties).OnValidate := View1CQTSPropertiesValidate;
////    Column.Properties.OnValidate := View1CQTSPropertiesValidate;
//    if SameText('计件工资',Fld)=True then begin
//      Column.Visible := False;
//    end;
//
//  end;
//end;

procedure TFrmGZDEdt.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  View2.OptionsData.Editing := CanEdit;
end;

procedure TFrmGZDEdt.OnReWriteDtlKey;
begin
  inherited;
  if GetFF(cdsDtl,'应付工资')=0 then Begin
    CalcGZ;
  End;
//  JjgzZJ := JjgzZJ + GetFF(cdsDtl,'计件工资');
//  YfgzZJ := YfgzZJ + GetFF(cdsDtl,'应付工资');
end;

procedure TFrmGZDEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  CreateAllFloatFldColumn;  //创建所有工资项的列
  FreshComboBox(TcxComboBoxProperties(View2DEPT.Properties).Items,'Sys员工信息表','所属部门');
  if isNew then begin
    FreshEmpList;    //刷新在职员工列表
  end;
  View1.CreateDefaultFooter();

  if GetBB(cdsMain,'财务锁定') or DataHasSigned(cdsMain) then begin
    Self.Caption := '工资单编辑  <只读> ';
    SetColor(Self,False);
    View1.OptionsData.Editing := False;
    View2.OptionsData.Editing := False;
    CutRecBtn.Enabled := False;
    SubmitBtn.Enabled := False;
    BtnBatch.Enabled := False;
    BtnCalcGS.Enabled := False;
  end;

end;

procedure TFrmGZDEdt.PrintBtnClick(Sender: TObject);
var
  Depts:string;
begin
  Depts := MySelDept2(cdsDtl);
  AddPrnTask('工资单打印组别',Depts);
  inherited;

end;

procedure TFrmGZDEdt.ReCalcGZ;  //重新计算工资
var
  Jdx:Integer;
  sEmp:string;
begin
  MsgPnl.ShowPnlCenter('正在计算工资数据,请稍候...');
  cdsDtl.DisableControls;
  try
    Jdx:=0;
    MsgPnl.ShowProgressBar(PBar1,0,cdsDtl.RecordCount+10);
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      MsgLblRolToNext;   //循环滚动标签
      inc(Jdx);
      MsgPnl.ShowProgressBar(PBar1,Jdx);
      SampleData(cdsDtl,'序号',LeftWith0(Jdx,4));
      sEmp := GetSS(cdsDtl,'姓名');
      CalcGZ;   ////计算单行工资
      ReplaceZeroToNull(cdsDtl);   //将数据集的0值全处理务NULL值
      cdsDtl.Next;
    end;
    cdsDtl.First;
    MsgPnl.ShowPnlCenter('OK,计算工资数据,已完成.');
  finally
    cdsDtl.EnableControls;
    MsgPnl.HidePnl(200);
  end;

end;

procedure TFrmGZDEdt.recalcMnuClick(Sender: TObject);
begin
  inherited;
  ReCalcGZ;  //重新计算工资
end;

procedure TFrmGZDEdt.ReplaceZeroToNull(DSet: TDataSet);   //将数据集的0值全处理务NULL值
var
  Idx:Integer;
begin
  for Idx := 0 to DSet.FieldCount - 1 do begin
    if DSet.Fields[Idx].DataType in [ftFloat, ftCurrency] then begin
      if (DSet.Fields[Idx].AsFloat=0) and (DSet.Fields[Idx].IsNull=False) then begin
        DSet.Edit;
        DSet.Fields[Idx].Clear;
      end;
    end;
    MsgLblRolToNext;   //循环滚动标签
  end;
end;

procedure TFrmGZDEdt.resortBtnClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要重新生成序号吗？')<>mrYes then exit;
  msgpnl.ShowPnlCenter();
  try
    ReSortMxDataForXH(cdsDtl,'序号');
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmGZDEdt.SaveBtnClick(Sender: TObject);
begin
  if MessageYesCancel('保存前需要重新应用工资计算公式吗？',mbYes)=mrYes then Begin
    ReCalcGZ;  //重新计算工资
  End;
  try
    MsgPnl.ShowPnlCenter('正在保存数据,请稍候...');
    inherited;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmGZDEdt.SpeedButton1Click(Sender: TObject);
var
  sMon,Day1,Day2,sSQL:string;
begin
  inherited;
  Assert(OpenNo<>'','请先输入工资单号');
  if Day(cxDBDateEdit2.Date)=0 then begin
     MessageWarning('请输入开始日期');
     Exit;
  end;
  if Day(cxDBDateEdit3.Date)=0 then begin
     MessageWarning('请输入结束日期');
     Exit;
  end;
  if MessageYesCancel('确实要生成工资数据吗？')<>mrYes then Exit;
  sMon := FormatDateTime('yyyymm',cxDBDateEdit2.Date);
//  Day1 := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDBDateEdit2.Date);
//  Day2 := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDBDateEdit3.Date);
  Day1 := FormatDateTime('yyyy-mm-dd',cxDBDateEdit2.Date);
  Day2 := FormatDateTime('yyyy-mm-dd',cxDBDateEdit3.Date);
  if SameText('ZTEX',DefaDataBase)=True then begin
    sSQL := Format('dbo.生成工资汇总表 ''%s'',''%s'',''%s'' ',[OpenNo,Day1,Day2]);
  end else begin
    sSQL := Format('dbo.生成工资汇总表按月度产量 ''%s'',''%s'',''%s'',''%s'' ',[OpenNo,sMon,Day1,Day2]);
  end;
  CopyTo(sSQL);
  RunSQL(sSQL);
  OpenData(OpenNo);
  ReCalcGZ;  //重新计算工资
end;

procedure TFrmGZDEdt.View1CQTSHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
  if not (Sender is TcxGridDBColumn) then Exit;
  Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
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

procedure TFrmGZDEdt.View1CQTSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
//  CopyTo(Sender.ClassName);
//  ShowMessage(Sender.ClassName);
//  ShowMessage(TcxCurrencyEdit(Sender).Parent.ClassName);   //TcxGridSite


end;

procedure TFrmGZDEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmGZDEdt.View1JJGZPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
//var
//  Fld:string;
//  vv,Yfgz:Double;
begin
  inherited;
//  ShowMessage((Sender as TcxTextEdit).Owner.Name);
//  Fld := (Sender as TcxDBTextEdit).DataBinding.DataField;
//  vv := VariantAsNumber(DisplayValue);
//  SampleData(cdsDtl,Fld,vv,2);
//  Yfgz := GetFF(cdsDtl,'计件工资')+GetFF(cdsDtl,'全勤奖')+GetFF(cdsDtl,'夜班费')+GetFF(cdsDtl,'计时工资')-
//          GetFF(cdsDtl,'扣款')-GetFF(cdsDtl,'代扣养老费')-GetFF(cdsDtl,'水电费');
//  SampleData(cdsDtl,'应付工资',Yfgz);

end;

procedure TFrmGZDEdt.View2CQTSHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBBandedTableView;
begin
  if not (Sender is TcxGridDBBandedColumn) then Exit;
  Fld := (Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
  Grid := (Sender as TcxGridDBBandedColumn).GridView as TcxGridDBBandedTableView;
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

procedure TFrmGZDEdt.View2CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxSB,KdxXM:Integer;
begin
  inherited;
  KdxXM := View2.GetItemIndex('姓名');
  KdxSB := View2.GetItemIndex('社保');
  if (KdxXM<>-1) and (kdxSB<>-1) then Begin
    if VariantAsNumber(AViewInfo.GridRecord.Values[KdxSB])>0 then begin
      if AViewInfo.Item.Index=KdxXM then begin
        ACanvas.Font.Color := clBlue;      //参与社保的人员蓝色显示
      end;
    end;
  End;
end;

procedure TFrmGZDEdt.View2FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmGZDEdt.View2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if View1.Controller.IsEditing then begin
    if Key=VK_LEFT then begin
      keybd_event(VK_SHIFT,0,0,0); //模拟先按下Shift键
      keybd_event(VK_TAB,0,0,0);  // 在没有弹出来的情况下按左键盘的数字“2”按键
      keybd_event(VK_TAB,0,KEYEVENTF_KEYUP,0);  //然后松开键盘
      keybd_event(VK_SHIFT,0,KEYEVENTF_KEYUP,0);//然后松开键盘
    end else
    if Key=VK_RIGHT then begin
      Keybd_event(VK_TAB, 0, 0, 0);
    end;
  end;
end;

procedure TFrmGZDEdt.AfterReWriteDtlKey;
begin
  inherited;
  SampleData(cdsMain,'计件工资总额',JjgzZJ);
  SampleData(cdsMain,'应付工资总额',YfgzZJ);
end;

procedure TFrmGZDEdt.CalaGZTax;    //计算应付工资的所得税
var
  YFGZ,BaseJE,OutJE,SBJe:Double;    //应付工资,基础工资,超出金额,社保扣费金额
  TaxRate,CutJE,Tax:Double;    //速算适用税率,速算扣除数,应交个人所得税额
begin
  Exit;
  SBJe := GetFF(cdsDtl,'社保');
  if SBJe<=0.01 then Begin
    Tax := 0;   //未交社保的人不交个人所得税
    SampleData(cdsDtl,'个税',Tax,2);
    Exit;
  End;

  BaseJE:=5000;
  YFGZ := GetFF(cdsDtl,'应付工资');
  OutJE := YFGZ - BaseJE;
  if OutJE<0 then OutJE:=0;
  if OutJE<3000 then begin
    TaxRate := 0.03;    //速算适用税率
    CutJE := 0;         //速算扣除数
  end else
  if OutJE<=3000 then begin
    TaxRate := 0.03;    //速算适用税率
    CutJE := 0;         //速算扣除数
  end else
  if (OutJE>3000) and (OutJE<=12000) then begin
    TaxRate := 0.10;    //速算适用税率
    CutJE := 210;         //速算扣除数
  end else
  if (OutJE>3000) and (OutJE<=12000) then begin
    TaxRate := 0.10;    //速算适用税率
    CutJE := 210;         //速算扣除数
  end else
  if (OutJE>3000) and (OutJE<=12000) then begin
    TaxRate := 0.10;    //速算适用税率
    CutJE := 210;         //速算扣除数
  end else
  if (OutJE>12000) and (OutJE<=25000) then begin
    TaxRate := 0.20;    //速算适用税率
    CutJE := 1410;         //速算扣除数
  end else
  if (OutJE>25000) and (OutJE<=35000) then begin
    TaxRate := 0.25;    //速算适用税率
    CutJE := 2660;         //速算扣除数
  end else
  if (OutJE>35000) and (OutJE<=55000) then begin
    TaxRate := 0.30;    //速算适用税率
    CutJE := 4410;         //速算扣除数
  end else
  if (OutJE>55000) and (OutJE<=80000) then begin
    TaxRate := 0.35;    //速算适用税率
    CutJE := 7160;         //速算扣除数
  end else
  if (OutJE>80000) then begin
    TaxRate := 0.45;    //速算适用税率
    CutJE := 15160;         //速算扣除数
  end;
  Tax := OutJE * TaxRate - CutJE;   //超出金额*速算适用税率 - 速算扣除数

  SampleData(cdsDtl,'个税',Tax,2);
end;

procedure TFrmGZDEdt.CalcGZ;  //根据配置的计算公式计算各项工资
var
  sObj,sKey, CalcExp:String;
  Idx:Integer;
  sValue:Double;
  allCB,Lrl,BJPrice:Double;
begin
  try
    FreshCalcObjtoList(DtlTbl,CalcObjList);  //刷新计算公式列表
    for Idx := 0 to CalcObjList.Count - 1 do begin
      sObj:=CalcObjList.Strings[Idx];
      sKey := Format('%s-%s公式',[DtlTbl,sObj]);
      CalcExp := Get_Prop(sKey,'');
      if Trim(CalcExp)='' then Continue;
      CalcUnit1.MainData := cdsDtl;
      CalcUnit1.DetailData := nil;
      CalcUnit1.CalcStr := CalcExp; 
      sValue := StrToFloatDef(CalcUnit1.CalcValue,0);
      if SameText(sObj,'加班工资')=True then begin
//        if sValue<0 then sValue := 0;
      end;
      SampleData(cdsDtl,sObj,sValue,2);
      if SameText(sObj,'应付工资')=True then begin
        CalaGZTax;   //计算应付工资的所得税
      end;
    end;
  finally
  
  end;
end;

end.
