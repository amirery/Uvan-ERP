unit Sel_PdtRptType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, StdCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, AutoPnl, Buttons,
  cxGraphics, XLSSheetData5, XLSReadWriteII5, DB, ADODB, Xc12Utils5,
  Xc12DataStyleSheet5, XLSCmdFormat5, ShellAPI,cxGridTableView,
  cxGridDBBandedTableView,cxGridDBTableView, cxPC, ImgList;

type
  TFrmSelPdtRptType = class(TFrmBase)
    GroupBox1: TGroupBox;
    RB1: TRadioButton;
    RB2: TRadioButton;
    AutoPanel1: TAutoPanel;
    RptBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    RB3: TRadioButton;
    btnWH: TSpeedButton;
    pnlCond: TAutoPanel;
    Label1: TLabel;
    LblDate: TLabel;
    LblDept: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    BoxDept: TcxComboBox;
    BoxMan: TcxComboBox;
    BoxDDH: TcxTextEdit;
    btnExport: TSpeedButton;
    dlgSave1: TSaveDialog;
    XLSRW: TXLSReadWriteII5;
    MsgPnl: TAutoPanel;
    lbl2: TLabel;
    BoxGX: TcxComboBox;
    ImageList1: TImageList;
    cxTab1: TcxTabControl;
    procedure FormShow(Sender: TObject);
    procedure RB1Click(Sender: TObject);
    procedure RptBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BoxDeptPropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure btnWHClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure MsgPnlClick(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
  private
    { Private declarations }
    FTag:Integer;
    CurRpt:string;
    procedure CreateRptList(AllowGZ:Boolean);  //创建报表列表(是否允许查看工资报表)
    procedure InitCxTab1;  //刷新CxTab1
    procedure InitComboBox;  //初始化下拉框列表
  public
    { Public declarations }
  end;


var
  FrmSelPdtRptType: TFrmSelPdtRptType;

procedure SelPdtRptType;  //选择生产报表类型
procedure ExprotDataToFile(XLSRW:TXLSReadWriteII5;CurRpt,sProc,sFile:string;MsgPnl:TAutoPanel;View:TcxGridTableView=nil);  //导出数据
procedure ExportDataSetToExcel(dSet:TDataSet;toFile,sTitle:string;MsgPnl:TAutoPanel=nil;View:TcxGridTableView=nil);   //将数据集导出至EXCEL

implementation

uses
  Sv_Data, MyPublic, Values, PreviewForm, DateUtils;

{$R *.dfm}

function GetViewFldCaption(View:TcxGridTableView;Fld:string):string;
var
  sCap:string;
  ColA:TcxGridDBColumn;
  ColB:TcxGridDBBandedColumn;
begin
  sCap:=Fld;
  if Assigned(View) then begin
    if View is TcxGridDBTableView then begin
      ColA:=TcxGridDBTableView(View).GetColumnByFieldName(Fld);
      if Assigned(ColA) then begin
        sCap:=ColA.Caption;
      end;
    end else
    if View is TcxGridDBBandedTableView then begin
      ColB:=TcxGridDBBandedTableView(View).GetColumnByFieldName(Fld);
      if Assigned(ColB) then begin
        sCap:=ColB.Caption;
      end;
    end;
  end;
  Result:=sCap;
end;

function GetViewBandCaption(View:TcxGridDBBandedTableView;Fld:string):string;  //获取Band标题
var
  sCap:string;
  ColB:TcxGridDBBandedColumn;
begin
  sCap:=Fld;
  ColB:=TcxGridDBBandedTableView(View).GetColumnByFieldName(Fld);
  if Assigned(ColB) and Assigned(ColB.Position.Band) then begin
    sCap:=ColB.Position.Band.Caption;
  end;
  Result:=sCap;
end;

procedure SelPdtRptType;
begin
  OpenAsMDIForm(TFrmSelPdtRptType,FrmSelPdtRptType,Application.MainForm,False);
end;

procedure TFrmSelPdtRptType.CreateRptList(AllowGZ:Boolean);  //创建报表列表
var
  RptList:TStringList;
  Idx,toTop,toLeft:Integer;
  sRpt:string;
  RB:TRadioButton;
begin
  RptList:=TStringList.Create;
  try
    for Idx := GroupBox1.ControlCount-1 downto 0 do begin
      GroupBox1.Controls[Idx].Free;
    end;
    FreshComboBox(RptList,'F_生产报表列表','报表名称','','编码');
    toTop := 29;   //初始位置
    toLeft := 40;  //初始位置
    for Idx := 0 to RptList.Count - 1 do begin
      sRpt := RptList.Strings[Idx];
      RB := TRadioButton.Create(GroupBox1);
      RB.Parent := GroupBox1;
      RB.Font.Size := 16;
      RB.Font.Style := [fsBold,fsUnderline];
      RB.Font.Color := clMaroon;
      if Idx=0 then RB.Font.Color := clBlue;
      RB.Caption := sRpt;
      RB.Name := 'RB'+Inttostr(Idx+1);
      RB.Tag := Idx+1;
      RB.Width := 250;
      RB.Top := toTop;
      RB.Left := toLeft;
      RB.Visible := True;
      RB.OnClick := RB1Click;
      if (Idx mod 2)=0 then begin
        toLeft := RB.Left + RB.Width + 40;
      end else begin
        toTop := toTop + 29;
        toLeft := 40;
      end;
      if AllowGZ=False then begin
        if (Pos('工资',sRpt)>0) Or (Pos('工价',sRpt)>0) then Begin
          RB.Enabled := False;   //不允许查看工资有关的报表
        End;
      end;
      if Idx=0 then begin
        RB.Checked := True;
        RB.OnClick(RB);
      end;
    end;
    Self.Height := toTop + 30 + 195;
    GroupBox1.Update;
  finally
    RptList.Free;
  end;
end;

procedure TFrmSelPdtRptType.BoxDeptPropertiesCloseUp(Sender: TObject);
var
  sFac,Dept,Cond:string;
begin
  sFac:='';
  if cxTab1.TabIndex=-1 then cxTab1.TabIndex:=0;
  if cxTab1.TabIndex<>-1 then begin
    sFac:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  end;
  Dept:=Trim(BoxDept.Text);
  Cond:=Format('工厂=''%s'' And 员工姓名>SPACE(0)',[sFac]);
  if Dept>'' then Cond:=Cond+' AND 所属部门='+addYH(Dept);
  FreshComboBox(BoxMan,'F_车间员工表','员工姓名',Cond);
end;

procedure TFrmSelPdtRptType.btnExportClick(Sender: TObject);
var
  sFile,sDir,sProc:string;
  sDate1, sDate2, sFac, sDept, sMan, sGX, sDDH:string;
begin
  inherited;
  sProc := GetFldValue('F_生产报表列表','存储过程','报表名称='+AddYH(CurRpt));
  if sProc='' then begin
    MessageError('F_生产报表列表中没有定义报表“'+CurRpt+'”的存储过程！');
    Exit;
  end;
  if cxTab1.TabIndex=-1 then cxTab1.TabIndex:=0;
  sFac:=cxTab1.Tabs[cxTab1.TabIndex].Caption;   //所属工厂

  MsgPnl.Width := Self.Width;
  MsgPnl.Height := Self.Height;
  MsgPnl.ShowPnlCenter();
  sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDept  := Trim(BoxDept.Text);
  sMan   := Trim(BoxMan.Text);
  sDDH   := Trim(BoxDDH.Text);
  sGX    := Trim(BoxGX.Text);

  sDept  := StringReplace(sDept,',','_',[rfReplaceAll]);
  sMan   := StringReplace(sMan,',','_',[rfReplaceAll]);
  sDDH   := StringReplace(sDDH,',','_',[rfReplaceAll]);
  
  if SameText(sDept,'<所有部门>') then sDept:='';
  if SameText(sMan,'<所有员工>') then sMan:='';
  if SameText(sGX,'<所有工序>') then sGX:='';

  AddPrnTask('生产工厂',sFac);
  AddPrnTask('生产开始日期',sDate1);
  AddPrnTask('生产终止日期',sDate2);
  AddPrnTask('生产部门名称',sDept);
  AddPrnTask('生产完工人员',sMan);
  AddPrnTask('生产订单号',sDDH);
  AddPrnTask('生产工序',sGX);

  sFile := CurRpt;
  sFile := sFile+IIF(sDept>'','_','')+sDept;
  sFile := sFile+IIF(sMan>'','_','')+sMan;
  sFile := sFile+IIF(sDDH>'','_','')+sDDH;
  sFile := sFile+IIF(sDate1>'','_','')+sDate1;
  sFile := sFile+IIF(sDate2>'','_','')+Copy(sDate2,5,4);
  sFile := sFile+'.xlsx';

  if dlgSave1.InitialDir='' then begin
    sDir:=GetINI('生产报表','导出目录','');
    if sDir='' then sDir := ExtractFileDir(ParamStr(0));
    dlgSave1.InitialDir := sDir;
  end;
  dlgSave1.FileName := sFile;
  if dlgSave1.Execute=False then begin
     MsgPnl.HidePnl;
     Exit;
  end;
  sFile:=dlgSave1.FileName;
  sDir := ExtractFileDir(sFile);
  SetINI('生产报表','导出目录',sDir,'');
  
  ExprotDataToFile(XLSRW,CurRpt,sProc,sFile,MsgPnl);  //导出数据
  
  MsgPnl.HidePnl;
end;

procedure TFrmSelPdtRptType.btnWHClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要维护无工价的报工数据吗？',mbYes)<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Add('Update 生产传递单明细_生产  ');
  DSQL.Add('  SET FROM_ID=MX.ID ');
  DSQL.Add('From 生产传递单明细_生产 SC,生产传递单明细 MX ');
  DSQL.Add('Where SC.生产传递单号=MX.生产传递单号 ');
  DSQL.Add('  AND SC.序号=MX.序号 ');
  DSQL.Add('  AND SC.产品编号=MX.产品编号 ');
  DSQL.Add('  AND SC.花型中文名称=MX.花型中文名称 ');
  DSQL.Add('  AND SC.产品规格=MX.产品规格 ');
  DSQL.Add('  AND SC.颜色=MX.颜色 ');
  DSQL.Add('  AND NOT FROM_ID in (Select ID From 生产传递单明细) ');

  try
    RunSQL(DSQL);
  except
    ShowADOCError();
  end;

  DSQL.Clear;
  DSQL.Add('Update 生产传递单明细_生产  ');
  DSQL.Add('  SET FROM_ID=MX.ID ');
  DSQL.Add('From 生产传递单明细_生产 SC,生产传递单明细 MX ');
  DSQL.Add('Where SC.生产传递单号=MX.生产传递单号 ');
  DSQL.Add('  AND SC.产品编号=MX.产品编号 ');
  DSQL.Add('  AND SC.花型中文名称=MX.花型中文名称 ');
  DSQL.Add('  AND SC.产品规格=MX.产品规格 ');
  DSQL.Add('  AND SC.颜色=MX.颜色 ');
  DSQL.Add('  AND NOT FROM_ID in (Select ID From 生产传递单明细) ');

  try
    RunSQL(DSQL);
  except
    ShowADOCError();
  end;

  DSQL.Clear;
  DSQL.Add('Update 生产传递单明细_生产  ');
  DSQL.Add('  SET FROM_ID=MX.ID ');
  DSQL.Add('From 生产传递单明细_生产 SC,生产传递单明细 MX ');
  DSQL.Add('Where SC.生产传递单号=MX.生产传递单号 ');
  DSQL.Add('  AND SC.产品编号=MX.产品编号 ');
  DSQL.Add('  AND SC.花型中文名称=MX.花型中文名称 ');
  DSQL.Add('  AND SC.产品规格=MX.产品规格 ');
  DSQL.Add('  AND NOT FROM_ID in (Select ID From 生产传递单明细) ');

  try
    RunSQL(DSQL);
  except
    ShowADOCError();
  end;
  MessageInformation('恭喜，维护无工价的报工数据完成。');
end;

procedure TFrmSelPdtRptType.cxDateEdit1PropertiesCloseUp(Sender: TObject);
var
  thisDate,EndDate:TDateTime;
begin
  inherited;
  thisDate := cxDateEdit1.Date;
  EndDate := MonEndDay(thisDate);
  cxDateEdit2.Date := EndDate;
end;

procedure TFrmSelPdtRptType.cxTab1Change(Sender: TObject);
begin
  inherited;
  InitComboBox;  //初始化下拉框列表
end;

procedure TFrmSelPdtRptType.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmSelPdtRptType.FormCreate(Sender: TObject);
begin
  inherited;
  if DayOf(Date)<15 then begin
    cxDateEdit1.Date := MonFirstDay(GoMonth(Date,-1));
    cxDateEdit2.Date := MonEndDay(GoMonth(Date,-1));
  end else begin
    cxDateEdit1.Date := MonFirstDay(Now);
    cxDateEdit2.Date := MonEndDay(Now);
  end;
end;

procedure TFrmSelPdtRptType.FormShow(Sender: TObject);
var
  Vis:Boolean;
begin
  btnWH.Enabled := IsAdmin Or IsManager;
  Vis := (Pos(UpperCase('AllowSeePrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;  //是否允许查看工价

  CreateRptList(Vis);  //创建报表列表

  InitCxTab1;  //刷新CxTab1

  InitComboBox;  //初始化下拉框列表

//  RB1.Checked := True;
//  RB1.OnClick(RB1);
//  RB2.Enabled := Vis;
//  RB3.Enabled := Vis;

end;

procedure TFrmSelPdtRptType.InitComboBox;   //初始化下拉框列表
var
  sFac,Cond:string;
begin
  sFac:='';
  if cxTab1.TabIndex=-1 then cxTab1.TabIndex:=0;
  if cxTab1.TabIndex<>-1 then begin
    sFac:=cxTab1.Tabs[cxTab1.TabIndex].Caption;
  end;
  Cond:=Format('工厂=''%s'' And 所属部门>SPACE(0)',[sFac]);
  FreshComboBox(BoxDept,'F_车间员工表','所属部门',Cond);
  Cond:=Format('工厂=''%s'' And 员工姓名>SPACE(0)',[sFac]);
  FreshComboBox(BoxMan,'F_车间员工表','员工姓名',Cond);

  FreshComboBox(BoxGX,'F_车间工序','工序名称','','编码');
  BoxDept.Properties.Items.Insert(0,'<所有部门>');
  BoxMan.Properties.Items.Insert(0,'<所有员工>');
  BoxGX.Properties.Items.Insert(0,'<所有工序>');

end;

procedure TFrmSelPdtRptType.InitCxTab1;  //刷新CxTab1
begin
  FreshComboBox(FList,'F_车间员工表','工厂','工厂>SPACE(0)');
  if PBindFac>'' then begin
    if FList.IndexOf(PBindFac)<>-1 then begin
      FList.Delete(FList.IndexOf(PBindFac));
      FList.Insert(0,PBindFac);  //将PBindFac置顶
    end;
  end;
  cxTab1.Tabs.Clear;
  cxTab1.Tabs.AddStrings(FList);
  cxTab1.TabIndex:=0;
end;

procedure TFrmSelPdtRptType.MsgPnlClick(Sender: TObject);
begin
  inherited;
  MsgPnl.HidePnl;
end;

procedure TFrmSelPdtRptType.RB1Click(Sender: TObject);
begin
  inherited;
  CurRpt := (Sender as TRadioButton).Caption;
  FTag := (Sender as TRadioButton).Tag;
end;

procedure TFrmSelPdtRptType.RptBtnClick(Sender: TObject);
var
  sDate1,sDate2,sFac,sDept,sMan,sDDH,sGx,sRpts:string;
begin
  inherited;

  MsgPnl.Width := Self.Width;
  MsgPnl.Height := Self.Height;
  MsgPnl.ShowPnlCenter('正在处理打印数据，请稍候。。。');

  if cxTab1.TabIndex=-1 then cxTab1.TabIndex:=0;
  sFac:=cxTab1.Tabs[cxTab1.TabIndex].Caption;   //所属工厂

  sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDept  := Trim(BoxDept.Text);
  sMan   := Trim(BoxMan.Text);
  sDDH   := Trim(BoxDDH.Text);
  sGx    := Trim(BoxGX.Text);

  sDept  := StringReplace(sDept,',','_',[rfReplaceAll]);
  sMan   := StringReplace(sMan,',','_',[rfReplaceAll]);
  sDDH   := StringReplace(sDDH,',','_',[rfReplaceAll]);

  if SameText(sDept,'<所有部门>') then sDept:='';
  if SameText(sMan,'<所有员工>') then sMan:='';
  if SameText(sGX,'<所有工序>') then sGX:='';

  AddPrnTask('生产工厂',sFac);
  AddPrnTask('生产开始日期',sDate1);
  AddPrnTask('生产终止日期',sDate2);
  AddPrnTask('生产部门名称',sDept);
  AddPrnTask('生产完工人员',sMan);
  AddPrnTask('生产订单号',sDDH);
  AddPrnTask('生产工序',sGX);

  sRpts := GetRptList(CurRpt,CurRpt);

  ViewReport(Self,sRpts,sRpts,'',CurRpt);
  MsgPnl.HidePnl;
end;

procedure ExprotDataToFile(XLSRW:TXLSReadWriteII5;CurRpt,sProc,sFile:string;MsgPnl:TAutoPanel;View:TcxGridTableView=nil);  //导出数据
var
  Qry:TADOQuery;
  Row,Col,MaxCol,Cnt,AllCnt:Integer;
  Fld:string;
  sValue:Variant;
  Sheet:TXLSWorksheet;
  XlsWW:TXLSReadWriteII5;
begin
  XlsWW:=TXLSReadWriteII5.Create(Application);
  Qry := CreateAdoQ();
  try
    XlsWW.Filename := sFile;
    MsgPnl.ShowPnlCenter();
    Qry.SQL.Text := sProc;
    Qry.Open;

    Cnt :=0 ;
    AllCnt := Qry.FieldCount * (Qry.RecordCount+1);
    
    //写入标题
    MaxCol := Qry.FieldCount-1;
    Sheet := XlsWW.Sheets[0];
    Sheet.AsString[0,0] := CurRpt;   //报表标题行
    Sheet.SelectedAreas[0].Col1 := 0;
    Sheet.SelectedAreas[0].Row1 := 0;
    Sheet.SelectedAreas[0].Col2 := MaxCol;
    Sheet.SelectedAreas[0].Row2 := 0;
    Sheet.MergeCells;
    Sheet.Cell[0,0].FontSize:=22;
    Sheet.Rows[0].PixelHeight:=80;  //高度
    Sheet.Cell[0,0].HorizAlignment:=chaCenter;

     XlsWW.CmdFormat.BeginEdit(Sheet);
    // Border color and style must be set first.
    XlsWW.CmdFormat.Border.Color.IndexColor := xcRed;
    XlsWW.CmdFormat.Border.Style := cbsThick;
    // Apply the color and style on selected sides.
    XlsWW.CmdFormat.Border.Side[cbsTop] := True;
    XlsWW.CmdFormat.Border.Side[cbsBottom] := True;

    XlsWW.CmdFormat.Apply(0,1,MaxCol,1);

    for Col := 0 to Qry.FieldCount-1 do begin
      Fld := Qry.Fields[Col].FieldName;
      Sheet.AsString[Col,1] := GetViewFldCaption(View,Fld);
      inc(Cnt);
      MsgPnl.Caption := Format('正在导出数据,请稍候... (%d / %d)',[Cnt,allCnt]);
      MsgPnl.Update;
    end;
    Qry.First;
    Row:=2;  //第2行开始写数据
    while not Qry.Eof do begin
      for Col := 0 to Qry.FieldCount-1 do begin
        if Qry.Fields[Col].DataType in [ftFloat, ftCurrency, ftBCD] then begin
          sValue := Qry.Fields[Col].AsFloat;
          Sheet.AsFloat[Col,Row] := sValue;
        end else begin
          sValue := Qry.Fields[Col].AsString;
          Sheet.AsString[Col,Row] := sValue;
        end;
        inc(Cnt);
      end;
      MsgPnl.Caption := Format('正在导出数据,请稍候... (%d / %d)',[Cnt,allCnt]);
      MsgPnl.Update;
      
      inc(Row);
      Qry.Next;
    end;
    Qry.Close;
    try
      Sheet.AutoWidthCols(0,MaxCol,80);
      XlsWW.SaveToFile(sFile);
    Except
      MessageError('导出数据失败!');
    end;
  finally
    Qry.Free;
    XlsWW.Free;
    MsgPnl.HidePnl;
  end;
  if FileExists(sFile)=True then begin
    if MessageYesCancel('数据已导出,要打开吗？'+#13+'文件路径:'+#13+sFile)=mrYes then begin
      shellexecute(Application.handle,'open',pchar(sFile),nil,nil,sw_show);
    end;
  end;

end;

procedure ExportDataSetToExcel(dSet:TDataSet;toFile,sTitle:string;MsgPnl:TAutoPanel=nil;View:TcxGridTableView=nil);   //将数据集导出至EXCEL
var
  XLSRW:TXLSReadWriteII5;
  Row,Col,MaxCol,Cnt,AllCnt,BCol,ECol:Integer;
  Fld,sExt,oldCap,ThisCap:string;
  sValue:Variant;
  Sheet:TXLSWorksheet;
  Dlg:TSaveDialog;
begin
  if toFile='' then begin
    Dlg:=TSaveDialog.Create(Application);
    Dlg.Filter:='EXCEL文件(*.xlsx)|*.xls';
    Dlg.FilterIndex:=0;
    if Dlg.Execute=True then begin
      toFile:=Dlg.FileName;
    end;
    Dlg.Free;
    if toFile='' then Exit;
  end;
  sExt:=ExtractFileExt(toFile);
  if sExt='' then toFile:=ChangeFileExt(toFile,'.xlsx');
  
  XLSRW:=TXLSReadWriteII5.Create(Application);
  try
    if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('正在导出数据,请稍候...');
    if sTitle='' then begin
      sTitle:=ExtractFileName(toFile);
      sExt:=ExtractFileExt(toFile);
      if sExt>'' then sTitle:=Copy(sTitle,1,Length(sTitle)-Length(sExt));
    end;
    
    Cnt :=0 ;
    AllCnt := dSet.FieldCount * (dSet.RecordCount+1);
    
    //写入标题  第0行
    MaxCol := dSet.FieldCount-1;
    Sheet := XLSRW.Sheets[0];
    Sheet.AsString[0,0] := sTitle;   //报表标题行
    Sheet.SelectedAreas[0].Col1 := 0;
    Sheet.SelectedAreas[0].Row1 := 0;
    Sheet.SelectedAreas[0].Col2 := MaxCol;
    Sheet.SelectedAreas[0].Row2 := 0;
    Sheet.MergeCells;
    Sheet.Cell[0,0].FontSize:=22;
    Sheet.Rows[0].PixelHeight:=80;  //高度
    Sheet.Cell[0,0].HorizAlignment:=chaCenter;

    XLSRW.CmdFormat.BeginEdit(Sheet);
    XLSRW.CmdFormat.Border.Color.IndexColor := xcOrange;
    XLSRW.CmdFormat.Border.Style := cbsThin;
    XLSRW.CmdFormat.Border.Side[cbsTop] := True;
    XLSRW.CmdFormat.Border.Side[cbsBottom] := True;
    XLSRW.CmdFormat.Border.Side[cbsLeft] := True;
    XLSRW.CmdFormat.Border.Side[cbsRight] := True;

    //第1行
    if View is TcxGridDBBandedTableView then begin
      for Col := 0 to dSet.FieldCount-1 do begin
        Fld := dSet.Fields[Col].FieldName;
        Sheet.AsString[Col,1] := GetViewBandCaption(TcxGridDBBandedTableView(View),Fld);  //获取Band标题
        XLSRW.CmdFormat.Apply(Col,1,Col,1);   //单元格式画线
      end;
      BCol:=0;
      oldCap:='';
      for Col := 0 to dSet.FieldCount-1 do begin
        ThisCap:=Sheet.AsString[Col,1];
        if oldCap='' then oldCap:=ThisCap;
        if (ThisCap<>oldCap) and (oldCap>'') then begin
          ECol:=Col-1;
          if ECol>BCol then begin
            Sheet.SelectedAreas[0].Col1 := BCol;
            Sheet.SelectedAreas[0].Row1 := 1;
            Sheet.SelectedAreas[0].Col2 := ECol;
            Sheet.SelectedAreas[0].Row2 := 1;
            Sheet.MergeCells;
            Sheet.Cell[BCol,1].HorizAlignment:=chaCenter;
          end;
          oldCap:=ThisCap;
          BCol:=Col;
        end;
      end;
    end;

    //第2行
    for Col := 0 to dSet.FieldCount-1 do begin       //标题行
      Fld := dSet.Fields[Col].FieldName;
      Sheet.AsString[Col,2] := GetViewFldCaption(View,Fld);  //获取标题
      XLSRW.CmdFormat.Apply(Col,2,Col,2);   //单元格式画线
      inc(Cnt);
      if Assigned(MsgPnl) then MsgPnl.Caption := Format('正在导出数据,请稍候... (%d / %d)',[Cnt,allCnt]);
      if Assigned(MsgPnl) then MsgPnl.Update;
    end;

    XLSRW.CmdFormat.Border.Color.IndexColor := xcGray50;

    dSet.First;
    Row:=3;  //第3行开始写数据
    while not dSet.Eof do begin
      for Col := 0 to dSet.FieldCount-1 do begin      //数据行
        if dSet.Fields[Col].DataType in [ftFloat, ftCurrency, ftBCD] then begin
          sValue := dSet.Fields[Col].AsFloat;
          Sheet.AsFloat[Col,Row] := sValue;
        end else begin
          sValue := dSet.Fields[Col].AsString;
          Sheet.AsString[Col,Row] := sValue;
        end;
        XLSRW.CmdFormat.Apply(Col,Row,Col,Row);   //单元格式画线
        inc(Cnt);
      end;
      if Assigned(MsgPnl) then MsgPnl.Caption := Format('正在导出数据,请稍候... (%d / %d)',[Cnt,allCnt]);
      if Assigned(MsgPnl) then MsgPnl.Update;
      
      inc(Row);
      dSet.Next;
    end;

    //画大边框
    XLSRW.CmdFormat.Border.Color.IndexColor := xcBlack;
    XLSRW.CmdFormat.Border.Style := cbsMedium;

    XLSRW.CmdFormat.Apply(0,2,MaxCol,Row-1);

    try
      Sheet.AutoWidthCols(0,MaxCol,80);
      XLSRW.SaveToFile(toFile);
      if Assigned(MsgPnl) then MsgPnl.ShowPnlCenter('OK,恭喜恭喜,导出成功!');
    Except
      MessageError('导出数据失败!');
    end;

  finally
    XLSRW.Free;
    if Assigned(MsgPnl) then MsgPnl.HidePnl(200);
  end;
end;


end.
