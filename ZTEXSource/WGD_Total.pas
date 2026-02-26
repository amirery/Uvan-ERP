unit WGD_Total;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, Menus, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, StdCtrls, cxButtons, cxContainer,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, AutoPnl, cxButtonEdit,
  Pgt_Controls, PgtPanel, cxCurrencyEdit, Buttons, RM_dset, RM_dbset, Grids,
  DBGrids, ComCtrls;

type
  TViewType=(vtSLTJ,vtGZTJ,vtOther);  //(生产日报表,工资汇总表,其他汇总表)

type
  TFrmWGDTotal = class(TFrmBase)
    PnlTTl: TAutoPanel;
    PnlHdr: TAutoPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1CPMC: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1WGBM: TcxGridDBColumn;
    View1WGRY: TcxGridDBColumn;
    View1WGSL: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer1: TTimer;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1HXZWMC: TcxGridDBColumn;
    ExportBtn: TcxButton;
    BoxChkDate1: TCheckBox;
    cxDateEdit1: TcxDateEdit;
    BoxChkDate2: TCheckBox;
    cxDateEdit2: TcxDateEdit;
    BoxChkDDH: TCheckBox;
    BoxChkWGBM: TCheckBox;
    BoxChkWGRY: TCheckBox;
    BoxDDH: TcxButtonEdit;
    BoxWGBM: TcxComboBox;
    BoxWGRY: TcxComboBox;
    BoxChkCP: TCheckBox;
    BoxCPMC: TcxComboBox;
    BoxCPGG: TcxComboBox;
    BoxChkGX: TCheckBox;
    BoxGX: TcxComboBox;
    BoxChkHX: TCheckBox;
    BoxHxMC: TcxComboBox;
    Bevel1: TBevel;
    BoxChkYea: TCheckBox;
    BoxChkDay: TCheckBox;
    View1YeaMon: TcxGridDBColumn;
    View1Day: TcxGridDBColumn;
    BoxChkKHCPBH: TCheckBox;
    BoxKHCPBH: TcxComboBox;
    View1KHCPBH: TcxGridDBColumn;
    BtnToGZ: TcxButton;
    BoxChkGJ: TCheckBox;
    BoxGJ: TcxComboBox;
    BoxChkCPGG: TCheckBox;
    View1GJ: TcxGridDBColumn;
    BoxChkTJPM: TCheckBox;
    BoxTJPM: TcxComboBox;
    View1TJPM: TcxGridDBColumn;
    RB1: TRadioButton;
    RB2: TRadioButton;
    RB3: TRadioButton;
    rmGZHZBMain: TRMDBDataSet;
    BoxShowTTL: TCheckBox;
    View1XH: TcxGridDBColumn;
    MsgPnl: TAutoPanel;
    Label1: TLabel;
    PBar: TProgressBar;
    procedure OpenTimer1Timer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure BoxChkDDHClick(Sender: TObject);
    procedure BoxChkDate1Click(Sender: TObject);
    procedure BoxChkDate2Click(Sender: TObject);
    procedure BoxChkWGBMClick(Sender: TObject);
    procedure BoxChkWGRYClick(Sender: TObject);
    procedure BoxChkCPClick(Sender: TObject);
    procedure BoxChkGXClick(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure BoxChkHXClick(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure BoxChkYeaClick(Sender: TObject);
    procedure BoxChkDayClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BoxChkKHCPBHClick(Sender: TObject);
    procedure BtnToGZClick(Sender: TObject);
    procedure BoxChkGJClick(Sender: TObject);
    procedure BoxWGBMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxChkTJPMClick(Sender: TObject);
    procedure BoxChkCPGGClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure BoxWGRYPropertiesInitPopup(Sender: TObject);
    procedure RB1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
    FViewType:TViewType;
    FShowCond:string;
    procedure SetViewType(Value:TViewType);
    procedure OpenData;
    procedure FreeMoneyColumn;  //删除单价金额列
    function GetGrpFld(Cate:Integer=0):String;
    procedure SetVisColumn;  //设置可见列
    procedure FreshWgMan(WgBm:String='');  //刷新完工人员
    procedure SaveDefaultCond;  //保存默认查询条件
    procedure LoadDefaultCond;  //导入默认查询条件
    procedure reCalcTTL;  //重新计算小计
    procedure ExportToTmpTable;  //输出至临时表
  public
    { Public declarations }
    property ViewType: TViewType read FViewType Write SetViewType;
  end;

var
  FrmWGDTotal: TFrmWGDTotal;

procedure OpenWGDTotalForm(aViewType:TViewType);

implementation

uses Sv_Data, MyPublic, Values, DateUtils, PrintGrid, Grid_Style, Total, cxGridExportLink, Show_Error, GZD_Edt,
     WGD_Qry_Edt, PreviewForm, DsetOpr;

{$R *.dfm}

procedure OpenWGDTotalForm(aViewType:TViewType);
begin
  FrmWGDTotal := TFrmWGDTotal.Create(Application.MainForm);
  FrmWGDTotal.ViewType := aViewType;
  ShowMdiForm(FrmWGDTotal);
end;

procedure TFrmWGDTotal.BoxChkCPClick(Sender: TObject);
begin
  inherited;
  BoxCPMC.Enabled := BoxChkCP.Checked;
  if BoxCPMC.Properties.Items.Count=0 then
    FreshComboBox(BoxCPMC.Properties.Items,'完工单明细','产品名称');
  BoxCPGG.ItemIndex := 0 ;
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkCPGGClick(Sender: TObject);
var
  Cpmc,Cond:string;
begin
  inherited;
  BoxCPGG.Enabled := BoxChkCP.Checked;
  Cpmc := BoxCPMC.Text;
  Cond := '';
  if Cpmc<>'' then begin
    Cond := '产品名称='+addYH(Cpmc);
  end;
  FreshComboBox(BoxCPGG.Properties.Items,'完工单明细','产品规格',Cond);
  BoxCPGG.ItemIndex := 0 ;
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkDate1Click(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Enabled := BoxChkDate1.Checked;
end;

procedure TFrmWGDTotal.BoxChkDate2Click(Sender: TObject);
begin
  inherited;
  cxDateEdit2.Enabled := BoxChkDate2.Checked;
end;

procedure TFrmWGDTotal.BoxChkDayClick(Sender: TObject);
begin
  inherited;
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkDDHClick(Sender: TObject);
begin
  inherited;
//  if BoxChkDDH.Checked=False then begin
//    BoxChkDate1.Checked := False;
//    BoxChkDate2.Checked := False;
//  end;
  BoxDDH.Enabled := BoxChkDDH.Checked ;
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkGJClick(Sender: TObject);
begin
  inherited;
  BoxGJ.Enabled := BoxChkGJ.Checked ;
  if BoxGJ.Properties.Items.Count=0 then
    FreshComboBox(BoxGJ.Properties.Items,'工价明细表','工价');
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkGXClick(Sender: TObject);
begin
  inherited;
  BoxGX.Enabled := BoxChkGX.Checked;
  if BoxChkGX.Checked and (BoxGX.Properties.Items.Count=0) then
    FreshComboBox(BoxGX.Properties.Items,'F_车间工序','工序名称');
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkHXClick(Sender: TObject);
begin
  inherited;
  BoxHxMC.Enabled := BoxChkHX.Checked;
  if BoxHxMC.Properties.Items.Count=0 then
    FreshComboBox(BoxHxMC.Properties.Items,'完工单明细','花型中文名称');
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkKHCPBHClick(Sender: TObject);
begin
  inherited;
  BoxKHCPBH.Enabled := BoxChkKHCPBH.Checked ;
  if BoxKHCPBH.Properties.Items.Count=0 then
    FreshComboBox(BoxKHCPBH.Properties.Items,'完工单明细','客户产品编号');
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkTJPMClick(Sender: TObject);
begin
  inherited;
  BoxTJPM.Enabled := BoxChkTJPM.Checked;
  if BoxTJPM.Properties.Items.Count=0 then
    FreshComboBox(BoxTJPM.Properties.Items,'完工单明细','统计品名');
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkWGBMClick(Sender: TObject);
begin
  inherited;
  BoxWGBM.Enabled := BoxChkWGBM.Checked ;
  if BoxWGBM.Properties.Items.Count=0 then
    FreshComboBox(BoxWGBM.Properties.Items,'完工单明细','完工部门');
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkWGRYClick(Sender: TObject);
begin
  inherited;
  BoxWGRY.Enabled := BoxChkWGRY.Checked ;
  FreshWgMan(''); //刷新完工人员
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxChkYeaClick(Sender: TObject);
begin
  inherited;
  SetVisColumn; //设置可见列
end;

procedure TFrmWGDTotal.BoxWGBMPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  FreshWgMan(VarToStrDef(DisplayValue,''));  //刷新完工人员
end;

procedure TFrmWGDTotal.BoxWGRYPropertiesInitPopup(Sender: TObject);
var
  sBM:string;
begin
  inherited;
  sBM := '';
  if BoxWGBM.Enabled then
    sBM := BoxWGBM.Text;
  FreshWgMan(sBM);  //刷新完工人员
end;

procedure TFrmWGDTotal.BtnToGZClick(Sender: TObject);
var
  GzDh,XM,nXH:string;
  Qry,QryMX:TADOQuery;
  JJGZ,GZTtl:Double;
begin
  inherited;
  ShowError(cdsMain.Active=False,'请先查询数据');
  GzDh := FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDateEdit1.Date)+'-'+FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',cxDateEdit2.Date);
  if FldValueExist('工资表主表','工资单号',GzDh)=True then begin
    if MessageYesCancel(GZdh+'的工资数据已经存在,重新生成将覆盖原有数据,您确认需要继续吗?')<>mrYes then Exit;
  end;
  if MessageYesCancel('确认需要导出到工资表吗?')<>mrYes then Exit;
  Qry:=TAdoQuery.Create(nil);
  QryMX:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    QryMX.Connection:=SvData.Adoc;
    Qry.LockType := ltBatchOptimistic;
    QryMX.LockType := ltBatchOptimistic;
    Qry.SQL.add('Select * From 工资表主表 ');
    Qry.SQL.add('Where 工资单号=' + AddYH(GzDh));

    QryMX.SQL.add('Select * From 工资表明细 ');
    QryMX.SQL.add('Where 工资单号=' + AddYH(GzDh));
    QryMX.SQL.add('Order By 姓名 ');

    Qry.Open;
    QryMX.Open;
    IF Qry.RecordCount=0 then Qry.Append;
    DsetOpr.SampleData(Qry,'工资单号',GzDh);
    DsetOpr.SampleData(Qry,'开始日期',cxDateEdit1.Date);
    DsetOpr.SampleData(Qry,'终止日期',cxDateEdit2.Date);
    DsetOpr.SampleData(Qry,'生成日期',Now);
    DsetOpr.SampleData(Qry,'部门名称',Pbmmc);
    DsetOpr.SampleData(Qry,'业务员名称',PuserName);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    GZTtl := 0 ;  //计件工资总计
    cdsMain.First;
    while not cdsMain.Eof do begin
      XM := GetSS(cdsMain,'完工人员');
      JJGZ := GetFF(cdsMain,'计件工资');
      if QryMX.Locate('姓名',XM,[])=False then begin
        nXH := GetNext_XHNO(QryMX);
        QryMX.Append;
        DsetOpr.SampleData(QryMX,'工资单号',GzDh);
        DsetOpr.SampleData(QryMX,'序号',nXH);
        DsetOpr.SampleData(QryMX,'姓名',XM);
      end;
      GZTtl := GZTtl + JJGZ ;
      DsetOpr.SampleData(QryMX,'计件工资',JJGZ);
      if QryMX.State in [dsInsert,dsEdit] then QryMX.Post;
      cdsMain.Next;
    end;
    cdsMain.First;
    DsetOpr.SampleData(Qry,'计件工资总额',GZTtl);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;

    SvData.ADOC.BeginTrans;
    try
      Qry.UpdateBatch();
      QryMX.UpdateBatch();
      SvData.ADOC.CommitTrans;
      MessageInformation('工资生成成功,单据号为:'+ GzDh);
    except
      SvData.ADOC.RollbackTrans;
      if SaveAgain(Qry) and SaveAgain(QryMX) then begin
        MessageInformation('工资生成成功,单据号为:'+ GzDh);
      end else begin
        ShowADOCError();
      end;
    end;
    Qry.Close;
    QryMX.Close;
  Finally
    Qry.Free;
    QryMX.Free;
  End;
  OpenGZDEdt(GzDh);
end;

procedure TFrmWGDTotal.cxButton1Click(Sender: TObject);
begin
  inherited;
  SaveDefaultCond;  //保存默认查询条件
  OpenData;

end;

procedure TFrmWGDTotal.cxButton2Click(Sender: TObject);
begin
  inherited;
  OpenTotalData(cdsMain,nil,'工资汇总表');
end;

procedure TFrmWGDTotal.cxButton3Click(Sender: TObject);
var
  MainTitle,SubTitle,rptFile:string;
begin
  if BoxShowTTL.Checked then begin
    BoxShowTTL.Checked := False;
    OpenData;   //重新查询数据
  end;
  rmGZHZBMain.DataSet := cdsMain;
  inherited;
  case ViewType of
    vtSLTJ: begin
              BoxShowTTL.Enabled := True;
              rptFile := GetRptList('生产日报表','生产日报表');
              ViewReport(Self, rptFile, rptFile,'','生产日报表');
            end;
    vtGZTJ: begin
              BoxShowTTL.Enabled := True;
              rptFile := GetRptList('工资汇总表','工资汇总表;产量工资明细表');
              ViewReport(Self, rptFile, rptFile,'','工资汇总表');
            end;
    vtOther: begin
         BoxShowTTL.Enabled := False;
         MainTitle := PnlTTl.Caption;
         SubTitle := FShowCond+'  打印日期:'+ FormatDateTime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',Date);
         PrintGridView(View1,nil,MainTitle,SubTitle);
       end;
  end;
  
end;

procedure TFrmWGDTotal.cxButton4Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmWGDTotal.ExportBtnClick(Sender: TObject);
var
  sFile:string;
  Dlg:TOpenDialog;
begin
  inherited;
  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Filter := 'Excel文件(*.Xls)|*.Xls';
    if Dlg.Execute then begin
      sFile := Dlg.FileName;
      sFile := ChangeFileExt(sFile,'.Xls');
      ExportGridToExcel(sFile,cxGrid1,False);
      MessageInformation('导出文件成功! '+#13+'文件名:'+sFile);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmWGDTotal.FormCreate(Sender: TObject);
begin
  inherited;
  ViewType := vtGZTJ;  //默认为工资统计
end;

procedure TFrmWGDTotal.FormDestroy(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1,IntToStr(Ord(ViewType)));
end;

procedure TFrmWGDTotal.FormShow(Sender: TObject);
begin
  inherited;
  RB1.Visible := ViewType in [vtGZTJ];
end;

procedure TFrmWGDTotal.FreeMoneyColumn;
begin
  Exit;
  if not (IsManager or IsCwMan) then begin
    if View1.GetColumnByFieldName('工价')<>nil then begin
      View1.GetColumnByFieldName('工价').Free;
    end;
    if View1.GetColumnByFieldName('金额')<>nil then begin
      View1.GetColumnByFieldName('金额').Free;
    end;
  end;
end;

procedure TFrmWGDTotal.FreshWgMan(WgBm: String); //刷新完工人员
var
  Cond:string;
begin
  Cond := '';
  if WgBm<>'' then begin
    Cond := '所属部门='+addYH(WgBm);
  end;
  FreshComboBox(BoxWGRY.Properties.Items,'Sys员工信息表','姓名',Cond);
end;

procedure TFrmWGDTotal.OpenTimer1Timer(Sender: TObject);
begin
  inherited;
  OpenTimer1.Enabled := False;
  Grid_Style.LoadGridStyle(View1,IntToStr(Ord(ViewType)));
  SetVisColumn;  //设置可见列
  FreeMoneyColumn;  //删除单价金额列
  BoxCPGG.Properties.Items.Insert(0,'<所有规格>');
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
  OpenData;
end;

procedure TFrmWGDTotal.RB1Click(Sender: TObject);
var
  aTag:Integer;
begin
  inherited;
  aTag := (Sender as TRadioButton).Tag;
  case aTag of
    1: ViewType := vtGZTJ;
    2: ViewType := vtSLTJ;
    3: ViewType := vtOther;
  end;
end;

procedure TFrmWGDTotal.reCalcTTL;   //重新计算小计
var
  vXH,Idx:Integer;
  wgBM,wgMan,oldBM,oldMan,sFile,sXH,TMPTbl:string;
  SL,JE, manSlXJ,ManJeXJ,BmSLXJ,BmJeXJ,AllSlXj,AllJeXJ:Double;
  cdsTmp:TADOQuery;

  procedure writeManXJ;  //插入人员小计
  begin
    cdsMain.Append;
    DsetOpr.SampleData(cdsMain,'开始日期',cdsTmp,'开始日期');
    DsetOpr.SampleData(cdsMain,'结束日期',cdsTmp,'结束日期');
    DsetOpr.SampleData(cdsMain,'月',cdsTmp,'月');
    DsetOpr.SampleData(cdsMain,'序号',sXH+'-01');
    DsetOpr.SampleData(cdsMain,'完工部门',oldBM);
    DsetOpr.SampleData(cdsMain,'完工人员',oldMan+'-小计');
    DsetOpr.SampleData(cdsMain,'完工数量',manSlXJ);
    DsetOpr.SampleData(cdsMain,'计件工资',manJEXJ);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    manSlXJ := 0;  //重置
    ManJeXJ := 0;  //重置
  end;
  procedure writeBmXJ;  //插入部门小计
  begin
    cdsMain.Append;
    DsetOpr.SampleData(cdsMain,'开始日期',cdsTmp,'开始日期');
    DsetOpr.SampleData(cdsMain,'结束日期',cdsTmp,'结束日期');
    DsetOpr.SampleData(cdsMain,'月',cdsTmp,'月');
    DsetOpr.SampleData(cdsMain,'序号',sXH+'-02');
    DsetOpr.SampleData(cdsMain,'完工部门',oldBM+'-小计');
    DsetOpr.SampleData(cdsMain,'完工人员','');
    DsetOpr.SampleData(cdsMain,'完工数量',BmSLXJ);
    DsetOpr.SampleData(cdsMain,'计件工资',BmJeXJ);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    BmSLXJ := 0;  //重置
    BmJeXJ := 0;  //重置
  end;

  procedure WriteALLXJ;  //追加总结汇总
  begin
    cdsMain.Append;
    DsetOpr.SampleData(cdsMain,'开始日期',cdsTmp,'开始日期');
    DsetOpr.SampleData(cdsMain,'结束日期',cdsTmp,'结束日期');
    DsetOpr.SampleData(cdsMain,'月',cdsTmp,'月');
    DsetOpr.SampleData(cdsMain,'序号','9999'+'-03');
    DsetOpr.SampleData(cdsMain,'完工部门','合计');
    DsetOpr.SampleData(cdsMain,'完工人员','');
    DsetOpr.SampleData(cdsMain,'完工数量',AllSLXJ);
    DsetOpr.SampleData(cdsMain,'计件工资',allJeXJ);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;

  procedure CreateTmpTable;  //创建临时表
  begin
    TMPTbl := 'tmpGZHZB'+PuserId;
    DSQL.Clear;
    DSQL.Assign(cdsMain.SQL);
    DSQL.Delete(DSQL.Count-1); //删除最后的orderBy行

    DSQL.Insert(0,'Select * into '+TMPTbl+' from (');
    DSQL.Add(') a');

    DSQL.Insert(0,'IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N''[dbo].['+TMPTbl+']'') AND type in (N''U''))');
    DSQL.Insert(1,'  DROP TABLE '+TMPTbl+' ;');

    RunSQL(DSQL);
  end;
begin
  if cdsMain.Active=False then Exit;
  if (cdsMain.FindField('完工部门')=nil) or (cdsMain.FindField('完工人员')=nil) then Exit;
  CreateTmpTable;  //创建临时表

  cdsTmp := CreateAdoQ();
  View1.BeginUpdate;
  try
    MsgPnl.ShowPnlCenter;
    PBar.Position := 0 ;
    
    cdsMain.Close;
    cdsMain.SQL.Clear;
    cdsMain.SQL.Text := 'Select * from '+TMPTbl;
    cdsTmp.SQL.Text := 'Select * from '+TMPTbl;

    cdsMain.Open;
    cdsTmp.Open;

    PBar.Max := cdsMain.RecordCount * 3+10;
    PBar.Update;
    
    vXH := 0;
    cdsMain.First;
    while not cdsMain.Eof do begin
      PBar.Position := PBar.Position + 1;
      PBar.Update;

      inc(vXH);
      DsetOpr.SampleData(cdsMain,'序号',LeftWith0(vXH,4));
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
    cdsMain.First;

    vXH := -1;
    cdsTmp.First;
    while not cdsTmp.Eof do begin
      PBar.Position := PBar.Position + 1;
      PBar.Update;

      inc(vXH);
      DsetOpr.SampleData(cdsTmp,'序号',LeftWith0(vXH,4));
      if cdsTmp.State in [dsInsert,dsEdit] then cdsTmp.Post;
      cdsTmp.Next;
    end;
    cdsTmp.First;

    manSlXJ:=0;ManJeXJ:=0;BmSLXJ:=0;BmJeXJ:=0;AllSlXj:=0;AllJeXJ:=0;

    oldBM:='';
    oldMan:='';
    cdsTmp.First;
    while not cdsTmp.Eof do begin
      PBar.Position := PBar.Position + 1;
      PBar.Update;

      sXH   := GetSS(cdsTmp,'序号');
      wgBM  := GetSS(cdsTmp,'完工部门');
      wgMan := GetSS(cdsTmp,'完工人员');
      SL := GetFF(cdsTmp,'完工数量',0,False);
      JE := GetFF(cdsTmp,'计件工资',0,False);
    
      if oldMan='' then oldMan := wgMan;
      if oldBM ='' then oldBM  := wgBM;


      if (wgBM+wgMan)<>(oldBM+oldMan) then begin  //员工已变化
        writeManXJ;  //插入人员小计
        oldMan := wgMan;
        manSlXJ := 0;
        ManJeXJ := 0;
      end;
      if wgBM<>oldBM then begin
        writeBmXJ;  //插入部门小计
        oldBM := wgBM;
        BmSLXJ := 0;
        BmJeXJ := 0;
      end;
      manSlXJ := manSlXJ + SL ;
      ManJeXJ := ManJeXJ + JE;

      BmSLXJ := BmSLXJ + SL;
      BmJeXJ := BmJeXJ + JE;

      AllSlXj := AllSlXj + SL;
      AllJeXJ := AllJeXJ + JE;
      cdsTmp.Next;
    end;
    sXH := LeftWith0(StrToInt(sXH)+1,4);
    if ManJeXJ<>0 then begin
       writeManXJ;  //插入人员小计
    end;
    if BmJeXJ<>0 then begin
      writeBmXJ;  //插入部门小计
    end;

    WriteALLXJ;  //追加总结汇总

    TCustomADODataSet(cdsMain).Sort := '序号 ASC ';
    cdsMain.First;

  finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
    FreeAndNil(cdsTmp);
  end;

end;

function TFrmWGDTotal.GetGrpFld(Cate:Integer): String;
var
  GrpFld:String;
begin
  GrpFld:='';
  if BoxChkYea.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    case Cate of
      0: GrpFld := GrpFld+'CONVERT(varchar(6),Hdr.日期,112) as 月';     //Select 语句部分使用
      1: GrpFld := GrpFld+'CONVERT(varchar(6),Hdr.日期,112)';          //Group By 语句部分使用
      2: GrpFld := GrpFld+'CONVERT(varchar(6),Hdr.日期,112)';          //Order By 语句部分使用
    end;
  end;
  if BoxChkDay.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    case Cate of
      0: GrpFld := GrpFld+'DAY(Hdr.日期) as 日';     //Select 语句部分使用
      1: GrpFld := GrpFld+'DAY(Hdr.日期)';          //Group By 语句部分使用
      2: GrpFld := GrpFld+'DAY(Hdr.日期)';          //Order By 语句部分使用
    end;
  end;
  if BoxChkWGBM.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.完工部门';
  end;
  if BoxChkWGRY.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.完工人员';
  end;
  if BoxChkDDH.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.订单号';
  end;
  if BoxChkGX.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.工序';
  end;
  if BoxChkCP.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.产品名称';
    if (BoxCPGG.ItemIndex>0) and (BoxCPGG.Text<>'') then begin
      if GrpFld<>'' then GrpFld := GrpFld+',';
      GrpFld := GrpFld+'Dtl.产品规格';
    end;
  end;
  if BoxChkHX.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.花型中文名称';
  end;
  if BoxChkKHCPBH.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.客户产品编号';
  end;
  if BoxChkCPGG.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.产品规格';
  end;
  if BoxChkGJ.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.工价';
  end;
  if BoxChkTJPM.Checked then begin
    if GrpFld<>'' then GrpFld := GrpFld+',';
    GrpFld := GrpFld+'Dtl.统计品名';
  end;
  Result := GrpFld;
end;

procedure TFrmWGDTotal.OpenData;
var
  GrpFld,rqFld:string;
begin
  if Assigned(cdsMain) then begin
    if cdsMain.Active then cdsMain.Close;
    cdsMain.Free;
    cdsMain := CreateAdoQ();
    cdsMain.Name := 'cdsMain';
    dsMain.DataSet := cdsMain;
  end;
  rqFld:='';
  if BoxChkDate1.Checked and (YearOf(cxDateEdit1.Date)>1910) then begin
    rqFld := addYH(cxDateEdit1.Date)+' as 开始日期';
  end;
  if BoxChkDate2.Checked and (YearOf(cxDateEdit2.Date)>1910) then begin
    if rqFld<>'' then rqFld := rqFld +',';
    rqFld := rqFld + addYH(cxDateEdit2.Date)+' as 结束日期';
  end;
  GrpFld:=GetGrpFld; //获取汇总字段列表
  if cdsMain.Active then cdsMain.Close;
  cdsMain.LockType := ltBatchOptimistic;
  FShowCond:='';
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select host_name() as 计算机,Space(10) as 序号,'+IIF(rqFld<>'',rqFld+',','')+GrpFld+ IIF(GrpFld<>'',',',' ') );
  cdsMain.SQL.Add('  SUM(Dtl.完工数量) as 完工数量 ');
  if ViewType=vtGZTJ then begin
    cdsMain.SQL.Add('  ,SUM(Dtl.金额) as 计件工资 ');
  end;
  cdsMain.SQL.Add('  -- 输出 ');
  cdsMain.SQL.Add('  From 完工单明细 Dtl ');
  cdsMain.SQL.Add('  Left Join 完工单 Hdr On Hdr.完工单号=Dtl.完工单号 ');
  cdsMain.SQL.Add('  Where (1=1) ');
  if ViewType = vtSLTJ then begin   //如果是数量统计,则统计品名为空的不统计
    cdsMain.SQL.Add('  and Dtl.统计品名>'''' ');
  end;
  if BoxChkDate1.Checked and (YearOf(cxDateEdit1.Date)>1910) then begin
    cdsMain.SQL.Add(' and CONVERT(varchar(8),Hdr.日期,112)>=' + addYH(cxDateEdit1.Date) );
    FShowCond := FShowCond+' 日期>='+addYH(cxDateEdit1.Date);
  end;
  if BoxChkDate2.Checked and (YearOf(cxDateEdit2.Date)>1910) then begin
    cdsMain.SQL.Add(' and CONVERT(varchar(8),Hdr.日期,112)<=' + addYH(cxDateEdit2.Date) );
    FShowCond := FShowCond+' 日期<='+addYH(cxDateEdit2.Date);
  end;
  if BoxChkDDH.Checked and (BoxDDH.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.订单号='+addYH(BoxDDH.Text));
    FShowCond := FShowCond+' 订单号='+BoxDDH.Text;
  end;
  if BoxChkGX.Checked and (BoxGX.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.工序='+addYH(BoxGX.Text));
    FShowCond := FShowCond+' 工序='+BoxGX.Text;
  end;
  if BoxChkWGBM.Checked and (BoxWGBM.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.完工部门='+addYH(BoxWGBM.Text));
    FShowCond := FShowCond+' 完工部门='+BoxWGBM.Text;
  end;
  if BoxChkWGRY.Checked and (BoxWGRY.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.完工人员='+addYH(BoxWGRY.Text));
    FShowCond := FShowCond+' 完工人员='+BoxWGRY.Text;
  end;
  if BoxChkCP.Checked and (BoxCPMC.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.产品名称='+addYH(BoxCPMC.Text));
    FShowCond := FShowCond+' 产品名称='+BoxCPMC.Text;
  end;
  if BoxChkCP.Checked and (BoxCPGG.Text<>'')
    and (BoxCPGG.ItemIndex<>0) then begin
    cdsMain.SQL.Add(' and Dtl.产品规格='+addYH(BoxCPGG.Text));
    FShowCond := FShowCond+' 产品规格='+BoxCPGG.Text;
  end;
  if BoxChkHX.Checked and (BoxHxMC.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.花型中文名称='+addYH(BoxHxMC.Text));
    FShowCond := FShowCond+' 花型中文名称='+BoxHxMC.Text;
  end;
  if BoxChkCPGG.Checked and (BoxCPGG.Text<>'') and (BoxCPGG.Text<>'<所有规格>') then begin
    cdsMain.SQL.Add(' and Dtl.产品规格='+addYH(BoxCPGG.Text));
    FShowCond := FShowCond+' 产品规格='+BoxCPGG.Text;
  end;
  if BoxChkGJ.Checked and (BoxGJ.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.工价='+BoxGJ.Text);
    FShowCond := FShowCond+' 工价='+BoxGJ.Text;
  end;
  if BoxChkTJPM.Checked and (BoxTJPM.Text<>'') then begin
    cdsMain.SQL.Add(' and Dtl.统计品名='+addYH(BoxTJPM.text));
    FShowCond := FShowCond+' 统计品名='+BoxTJPM.Text;
  end;
  if GrpFld<>'' then begin
    cdsMain.SQL.Add('  Group By '+GetGrpFld(1) );
    cdsMain.SQL.Add('  Order By '+GetGrpFld(2) );
  end;
  try
    View1.OptionsView.Footer := not BoxShowTTL.Checked ;
    cdsMain.Open;
    ExportToTmpTable;  //输出至临时表
    SetVisColumn;
    if BoxShowTTL.Checked then reCalcTTL;  //重新计算小计
  except
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmWGDTotal.SetViewType(Value: TViewType);
begin
  case Value of
    vtSLTJ: begin
              BoxShowTTL.Enabled := True;
              RB2.Checked := True;
              Caption := '生产日报表';
              PnlTTl.Caption := Caption;

              View1.DropColumnByFieldName('计件工资');

              BoxChkYea.Checked := False;
              BoxChkDay.Checked := True;
              BoxChkDate1.Checked := True;
              BoxChkDate2.Checked := True;
              cxDateEdit1.Date := MonFirstDay(Date);
              cxDateEdit2.Date := MonEndDay(Date);
              BoxChkDDH.Checked := True;
              BoxDDH.Text := '';
              BoxChkGX.Checked := true;
              BoxGX.Text := '';
              BoxChkWGBM.Checked := True;
              BoxWGBM.Text := '';
              BoxChkWGRY.Checked := False;
              BoxWGRY.Text := '';
              BoxChkHX.Checked := False;
              BoxHxMC.Text := '';
              BoxChkCP.Checked := True;
              BoxCPMC.Text := '';
              BoxChkCPGG.Checked := False;
              BoxCPGG.Text := '';
              BoxChkKHCPBH.Checked := False;
              BoxKHCPBH.Text := '';
              BoxChkGJ.Checked := False;
              BoxChkGJ.Enabled := False;
              BoxGJ.Text := '';
              BoxChkTJPM.Enabled := False;
              BoxTJPM.Text := '';
            end;
    vtGZTJ: begin
              BoxShowTTL.Enabled := True;
              RB1.Checked := True;
              Caption := '工资汇总表';
              PnlTTl.Caption := Caption;

              View1.CreateColumnForFieldName('计件工资');

              BoxChkYea.Checked := True;
              BoxChkDay.Checked := False;
              BoxChkDate1.Checked := True;
              BoxChkDate2.Checked := True;
              cxDateEdit1.Date := MonFirstDay(Date);
              cxDateEdit2.Date := MonEndDay(Date);
              BoxChkDDH.Checked := False;
              BoxDDH.Text := '';
              BoxChkGX.Checked := true;
              BoxGX.Text := '';
              BoxChkWGBM.Checked := True;
              BoxWGBM.Text := '';
              BoxChkWGRY.Checked := True;
              BoxWGRY.Text := '';
              BoxChkHX.Checked := False;
              BoxHxMC.Text := '';
              BoxChkCP.Checked := True;
              BoxCPMC.Text := '';
              BoxChkCPGG.Checked := False;
              BoxCPGG.Text := '';
              BoxChkKHCPBH.Checked := False;
              BoxKHCPBH.Text := '';
              BoxChkGJ.Checked := True;
              BoxChkGJ.Enabled := True;
              BoxGJ.Text := '';
              BoxChkTJPM.Enabled := False;
              BoxTJPM.Text := '';
            end;
    vtOther: begin
              BoxShowTTL.Enabled := False;
              RB3.Checked := True;
              Caption := '汇总表';
              PnlTTl.Caption := Caption;
              View1.DropColumnByFieldName('计件工资');

              LoadDefaultCond;  //导入默认查询条件

            end;
  end;
  if FViewType=Value then Exit;
  FViewType := Value;
  if cdsMain.Active then cdsMain.Close;
  
end;

procedure TFrmWGDTotal.SetVisColumn; //设置可见列
begin
  View1YeaMon.Visible := BoxChkYea.Checked;
  View1Day.Visible := BoxChkDay.Checked;
  View1DDH.Visible := BoxChkDDH.Checked;
  View1GX.Visible := BoxChkGX.Checked;
  View1WGBM.Visible := BoxChkWGBM.Checked;
  View1WGRY.Visible := BoxChkWGRY.Checked;
  View1CPMC.Visible := BoxChkCP.Checked;
  View1CPGG.Visible := BoxChkCPGG.Checked ;
  View1HXZWMC.Visible := BoxChkHX.Checked;
  View1KHCPBH.Visible := BoxChkKHCPBH.Checked;
  View1GJ.Visible := BoxChkGJ.Checked;
  View1TJPM.Visible := BoxChkTJPM.Checked;
  View1YeaMon.Index := 0 ;
  View1Day.Index := 1;
end;

procedure TFrmWGDTotal.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx1,Kdx2:Integer;
  v1,v2:string;
begin
  inherited;
  Kdx1 := View1.GetItemIndex('完工部门');
  Kdx2 := View1.GetItemIndex('完工人员');
  if Kdx2<>-1 then begin
    v2 := VarToStrDef(AViewInfo.GridRecord.Values[Kdx2],'');  //完工人员
    if Pos('-小计',v2)>0 then begin
      ACanvas.Brush.Color := clSkyBlue;
    end;
  end;
  if Kdx1<>-1 then begin
    v1 := VarToStrDef(AViewInfo.GridRecord.Values[Kdx1],'');  //完工部门
    if Pos('-小计',v1)>0 then begin
      ACanvas.Brush.Color := clCream;
    end else
    if Pos('合计',v2)>0 then begin
      ACanvas.Brush.Color := clSkyBlue;
    end;
  end;
end;

procedure TFrmWGDTotal.View1DblClick(Sender: TObject);
begin
  inherited;
  FrmWGDQryEdt := TFrmWGDQryEdt.Create(Application);
  FrmWGDQryEdt.cxDateEdit1.Date := Self.cxDateEdit1.Date;
  FrmWGDQryEdt.cxDateEdit2.Date := Self.cxDateEdit2.Date;
  FrmWGDQryEdt.DDHBox.EditValue := GetSS(Self.cdsMain,'订单号','',False);
  FrmWGDQryEdt.CPMCBox.EditValue := GetSS(Self.cdsMain,'产品名称','',False);
  FrmWGDQryEdt.TJMCBox.EditValue := GetSS(Self.cdsMain,'统计品名','',False);
  FrmWGDQryEdt.WGGXBox.EditValue := GetSS(Self.cdsMain,'工序','',False);
  FrmWGDQryEdt.WGRYBox.EditValue := GetSS(Self.cdsMain,'完工人员','',False);
  FrmWGDQryEdt.AutoOpenData := True;
  ShowMdiForm(FrmWGDQryEdt,nil);

end;

procedure TFrmWGDTotal.SaveDefaultCond;  //保存默认查询条件
var
  Idx:Integer;
  Ctl:TControl;
  sOrd:string;
begin
  sOrd := IntToStr(ord(ViewType));
  for Idx := 0 to PnlHdr.ControlCount -1 do begin
    Ctl := PnlHdr.Controls[Idx];
    if Ctl is TCheckBox then begin
      SetINI(Self.ClassName+'_'+sOrd,TCheckBox(Ctl).Name,IIF(TCheckBox(Ctl).Checked,'1','0'),'');
    end;
    if Ctl is TcxComboBox then begin
      SetINI(Self.ClassName+'_'+sOrd,TCheckBox(Ctl).Name,TcxComboBox(Ctl).Text,'');
    end;
    if Ctl is TcxButtonEdit then begin
      SetINI(Self.ClassName+'_'+sOrd,TCheckBox(Ctl).Name,TcxButtonEdit(Ctl).Text,'');
    end;
  end;
end;

procedure TFrmWGDTotal.LoadDefaultCond;  //导入默认查询条件
var
  Idx:Integer;
  Ctl:TControl;
  sValue:string;
  sOrd:string;
begin
  sOrd := IntToStr(ord(ViewType));

  for Idx := 0 to PnlHdr.ControlCount -1 do begin
    Ctl := PnlHdr.Controls[Idx];
    if Ctl is TCheckBox then begin
      sValue := GetINIDef(Self.ClassName+'_'+sOrd,TCheckBox(Ctl).Name,'','');
      if sValue<>'' then begin
        TCheckBox(Ctl).Checked := (sValue='1');
      end;
    end;
    if Ctl is TcxComboBox then begin
      GetINI(Self.ClassName+'_'+sOrd,TCheckBox(Ctl).Name,'');
    end;
    if Ctl is TcxButtonEdit then begin
      GetINI(Self.ClassName+'_'+sOrd,TCheckBox(Ctl).Name,'');
    end;
  end;

end;

procedure TFrmWGDTotal.ExportToTmpTable;  //输出至临时表
var
  outTbl:string;
  TSQL:TStrings;
begin
  case ViewType of
    vtSLTJ: outTbl:='tmp_生产日报表';
    vtGZTJ: outTbl:='tmp_工资汇总表';
    vtOther: outTbl:='tmp_其他汇总表';
    else
      outTbl:='tmp_其他汇总表';
  end;
  TSQL := TStringList.Create;

  TSQL.Add('IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N''[dbo].['+ outTbl+']'') AND type in (N''U'')) ');
  TSQL.Add('DROP TABLE [dbo].['+OutTbl+'] ');
  RunSQL(TSQL);
  TSQL.Clear;
  TSQL.Assign(cdsMain.SQL);
  TSQL.Text := StringReplace(TSQL.Text,'-- 输出','INTO '+outTbl,[rfReplaceAll]);
  RunSQL(TSQL);
end;

end.
