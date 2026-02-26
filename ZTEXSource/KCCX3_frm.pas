unit KCCX3_frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxTextEdit, cxButtonEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxControls, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, DB, ADODB, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu,
  Printers, cxLookAndFeelPainters, ComCtrls, cxCurrencyEdit, cxCalendar,
  cxCheckBox, cxGridExportLink, Menus;

type  TFrmKccx3 = class(TFrmBase)
    pnlTop: TAutoPanel;
    pnlTop2: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    BoxCPBH: TcxButtonEdit;
    Label4: TLabel;
    BoxCPMC: TcxTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    DDHBox: TcxTextEdit;
    Label3: TLabel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    exitBtn: TBitBtn;
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1CPBH: TcxGridDBColumn;
    View1ZWMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1QCPS: TcxGridDBColumn;
    View1QCSL: TcxGridDBColumn;
    View1BQRKPS: TcxGridDBColumn;
    View1BQRKSL: TcxGridDBColumn;
    View1BQCKPS: TcxGridDBColumn;
    View1BQCKSL: TcxGridDBColumn;
    View1QMPS: TcxGridDBColumn;
    View1QMSL: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    BoxCPLX: TcxComboBox;
    View1COLOR: TcxGridDBColumn;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    PBAR: TProgressBar;
    ExportBtn: TBitBtn;
    cxDateEdit1: TcxDateEdit;
    Label5: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label8: TLabel;
    Label9: TLabel;
    BoxGCJC: TcxButtonEdit;
    chkDisPS: TcxCheckBox;
    CPGGBox: TcxTextEdit;
    BoxMF: TcxTextEdit;
    Label10: TLabel;
    boxMemo: TcxTextEdit;
    Label11: TLabel;
    BoxColor: TcxTextEdit;
    chkdy0: TcxCheckBox;
    lbl1: TLabel;
    SCDDHBox: TcxTextEdit;
    btnClearbtn1: TSpeedButton;
    Label12: TLabel;
    CKMCBox: TcxComboBox;
    pm1: TPopupMenu;
    MnuE1: TMenuItem;
    N1: TMenuItem;
    MnuInitSet: TMenuItem;
    View1MD5: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1CKMC: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure SeeBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure View1DblClick(Sender: TObject);
    procedure BoxCPLXPropertiesCloseUp(Sender: TObject);
    procedure BoxGCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure chkDisPSClick(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormCreate(Sender: TObject);
    procedure chkdy0Click(Sender: TObject);
    procedure btnClearbtn1Click(Sender: TObject);
    procedure MnuInitSetClick(Sender: TObject);
    procedure pm1Popup(Sender: TObject);
  private
    { Private declarations }
    LastWarnInfo:string;
    FCPLX:string;
    FSelMode:Boolean;  //选择模式
    procedure setCPLX(const Value:string);
    procedure SetSelMode(const Value:Boolean);
    procedure FreshPSColumn(opr:string);  //显示或隐藏匹数列
    procedure ImportToMxDtl;  //复制数据至明细表
  public
    { Public declarations }
    WrtSet:TDataSet;   //需要写入的数据集对象，如出库单明细数据集
    property CPLX:string read FCPLX write setCPLX;
    property SelMode:Boolean read FSelMode write SetSelMode;
  end;

var
  FrmKccx3: TFrmKccx3;

procedure SelCommMxFromKCCX3(vCKMC:string;vWrtSet:TDataSet);  //从库存查询3中引入商品明细数据

implementation

uses
  Sv_Data, MyPublic, Values, Product_New, PrintGrid, Kcsl_Mxz3, SelClient;

{$R *.dfm}

{ TFrmKccx2 }

procedure SelCommMxFromKCCX3(vCKMC:string;vWrtSet:TDataSet);  //从库存查询3中引入商品明细数据
begin
  FrmKccx3:=TFrmKccx3.Create(Application.MainForm);
  FrmKccx3.SelMode := True;   //强制为选择模式
  FrmKccx3.WrtSet := vWrtSet;
  FrmKccx3.CKMCBox.Text := vCKMC;

  FrmKccx3.ShowModal;
  FrmKccx3.Free;
end;

procedure TFrmKccx3.BoxCPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  BoxCPBH.Text := SelProduct();
  SeeBtn.Click;
end;

procedure TFrmKccx3.BoxCPLXPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  CPLX := BoxCPLX.Text;
  SeeBtn.Click;
end;

procedure TFrmKccx3.BoxGCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  CID := MySelClient('客户简称',2,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  if CID='' then Exit;
  BoxGCJC.Text := CID;
  SeeBtn.Click;
end;

procedure TFrmKccx3.btnClearbtn1Click(Sender: TObject);
begin
  inherited;
  BoxCPLX.Text := '';
  DDHBox.Text := '';
  BoxCPBH.Text := '';
  BoxCPMC.Text := '';
  CPGGBox.Text := '';
  BoxMF.Text := '';
  BoxGCJC.Text := '';
  BoxColor.Text := '';
  boxMemo.Text := '';
  SCDDHBox.Text := '';
  SeeBtn.Click;
end;

procedure TFrmKccx3.chkDisPSClick(Sender: TObject);
var
  opr:String;
begin
  inherited;
  if chkDisPS.Checked then opr := '显示'
  else opr := '不显示';
  FreshPSColumn(opr);  //显示或隐藏匹数列
end;

procedure TFrmKccx3.chkdy0Click(Sender: TObject);
var
  opr:String;
begin
  inherited;
  if chkdy0.Checked then opr := '是'
  else opr := '否';
  SetINI('库存配置','仅余额大于0',opr,'');
  SeeBtn.Click;
end;

procedure TFrmKccx3.cxDateEdit1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  SeeBtn.Click;
end;

procedure TFrmKccx3.exitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmKccx3.FormCreate(Sender: TObject);
begin
  inherited;
  chkdy0.Checked := GetINI('库存配置','仅余额大于0','')='是';
end;

procedure TFrmKccx3.FreshPSColumn(opr: string);    //显示或隐藏匹数列
var
  Jdx:Integer;
begin
  if opr='' then opr:=GetINI('配置','库存查询显示匹数列','');
  if opr='' then opr := '不显示';
  for Jdx := View1.ColumnCount-1 downto 0 do begin
    if Pos('匹数',View1.Columns[Jdx].DataBinding.FieldName)>0 then Begin
      View1.Columns[Jdx].Visible := SameText(opr,'显示');
    End;
  end;
  SetINI('配置','库存查询显示匹数列',opr,'');
end;


procedure TFrmKccx3.MnuInitSetClick(Sender: TObject);
var
  ZERODay:string;
begin
  inherited;
  ZERODay := Get_Prop('库存初始清零日期','20000101');
  if HasRight('AllowSetZERODay')=False then begin
    MessageInformation('库存初始清零日期:'+ZERODay);
    Exit;
  end;

  ZERODay := Copy(ZERODay,1,4)+'-'+Copy(ZERODay,5,2)+'-'+Copy(ZERODay,7,2);

  if InputQuery('库存初始清零日期','清零日期',ZERODay)=False then Exit;
  ZERODay:=StringReplace(ZERODay,'-','',[rfReplaceAll]);
  ZERODay:=StringReplace(ZERODay,'/','',[rfReplaceAll]);
  if (StrToIntDef(Copy(ZERODay,1,4),0)<1910) or
     (StrToIntDef(Copy(ZERODay,5,2),0)<1) or (StrToIntDef(Copy(ZERODay,5,2),0)>12) or
     (StrToIntDef(Copy(ZERODay,7,2),0)<1) or (StrToIntDef(Copy(ZERODay,7,2),0)>31) then begin
     MessageError('清零日期必须是8位数字，4位年份+2位月度+2位日期，如：'+formatDatetime('yyyy'+DateSeparator+'mm'+DateSeparator+'dd',Date));
     MnuInitSetClick(Sender);
     Exit;
  end;
  Set_Prop('库存初始清零日期',ZERODay);

end;

procedure TFrmKccx3.OpenTimerTimer(Sender: TObject);
var
  opr:string;
begin
  inherited;
  CPLX := '';  // '面料';
  OpenTimer.Enabled := False;
  cxDateEdit1.Date := YearFirstDay(Date);
  cxDateEdit2.Date := Date;
  
  FreshComboBox(BoxCPLX.Properties.Items,'产品表','产品类别');
  FreshComboBox(CPGGBox.Properties.LookupItems,'产品表','产品规格');
  FreshComboBox(BoxMF.Properties.LookupItems,'产品表','门幅');
  FreshComboBox(boxMemo.Properties.LookupItems,'出库单明细','备注');
  FreshComboBox(CKMCBox.Properties.Items, 'F_仓库列表', '仓库名称');

  SeeBtn.Click;

  View1.LoadGridSet();
  
  opr:=GetINI('配置','库存查询显示匹数列','');
  chkDisPS.Checked := SameText(opr,'显示');
  FreshPSColumn(opr);  //显示或隐藏匹数列

end;

procedure TFrmKccx3.pm1Popup(Sender: TObject);
begin
  inherited;
  if HasRight('AllowSetZERODay')=True then begin
    MnuInitSet.Caption := '设置"库存初始清零日期"(&I)';
  end else begin
    MnuInitSet.Caption := '查看"库存初始清零日期"';
  end;
end;

procedure TFrmKccx3.PrintBtnClick(Sender: TObject);
begin
  inherited;
  if SelMode=False then begin
    PrintGridView(View1,nil,'库存汇总表','',poLandscape);
  end else begin
    if not (Assigned(WrtSet) and WrtSet.Active) then Exit;   //WrtSet,需要写入的数据集对象，如出库单明细数据集 then
    if View1.Controller.SelectedRowCount=0 then begin
      MessageError('请至少选择一行以上库存数据！');
      Exit;
    end;
    ImportToMxDtl;  //复制数据至明细表
    Close;
  end;
end;

procedure TFrmKccx3.SeeBtnClick(Sender: TObject);
var
  Day1,Day2,sCPLX,sDDH,sCPBH,sCPMC,sCPGG,sMF,sGCJC,sColor,sMemo,sYedy0,sSCDDH,sCKMC:string;
  sInfo:string;
begin
  Day1  := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  Day2  := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sCPLX := Trim(BoxCPLX.Text);
  sDDH  :=  Trim(DDHBox.Text);
  sCPBH :=  Trim(BoxCPBH.Text);
  sCPMC :=  Trim(BoxCPMC.Text);
  sCPGG :=  Trim(CPGGBox.Text);
  sMF   :=  Trim(BoxMF.Text);
  sGCJC :=  Trim(BoxGCJC.Text);
  sMemo :=  Trim(BoxMemo.Text);
  sColor:=  Trim(BoxColor.Text);
  sSCDDH:=  Trim(SCDDHBox.Text);
  sCKMC :=  Trim(CKMCBox.Text);
  if chkdy0.Checked then sYedy0:='是'
  else sYedy0:='否';

  if sDDH+sMF+sGCJC+sMemo<>'' then begin
    sInfo := '温馨提示：根据“订单号、门幅、工厂简称、备注”等条件查询时，库存为非完全数据。'+#13+
             '请注意，“期初数、期末数”合计数不一定是正确的，有效的数据应该是本期数'+#13#13+
             '库存正确的查询方式：日期范围，产品编号。';
    If SameText(sInfo,LastWarnInfo)=False then begin
      LastWarnInfo := sInfo;
//      MessageWarning(sInfo);
    end;
  end;

  AddPrnTask('库存开始日期',Day1);
  AddPrnTask('库存终止日期',Day2);
  AddPrnTask('库存产品类型',sCPLX);
  AddPrnTask('库存订单号',sDDH);
  AddPrnTask('库存产品编号',sCPBH);
  AddPrnTask('库存产品名称',sCPMC);
  AddPrnTask('库存产品规格',sCPGG);
  AddPrnTask('库存门幅',sMF);
  AddPrnTask('库存工厂简称',sGCJC);
  AddPrnTask('库存产品颜色',sColor);
  AddPrnTask('库存备注内容',sMemo);
  AddPrnTask('库存余额非零',sYedy0);
  AddPrnTask('库存生产订单号',sSCDDH);
  AddPrnTask('库存仓库名称',sCKMC);

  try
    msgPnl.ShowPnlCenter;
    if cdsMain.Active then cdsMain.Close;
    cdsMain.Open;
    msgPnl.HidePnl;
 except
    msgPnl.HidePnl;
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError('');
  end;
end;


//procedure TFrmKccx2.SeeBtnClick(Sender: TObject);
//var
//  sYea:string;
//  hsJZ:Boolean;
//begin
////  inherited;
//  sYea := BoxMon.Text;
//  if sYea='' then begin
//    MessageError('警告：要查询库存，必须选择年月！');
//    Exit;
//  end;
//  if hasThisMonKcData(sYea)=False then begin  //检查是否存在本月的库存数据(是否有期初数据) then
//    MessageError('警告：'+sYea+'还没有期初数，请从上月结转数据！！！');
//    Exit;
//  end;
//  hsJZ := hasNextMonKcData(sYea);
//  JZBtn.Caption := IIF(hsJZ=False,'期末结转','取消结转');
//  if cdsMain.Active then cdsMain.Close;
//  cdsMain.SQL.Clear;
//  with cdsMain.SQL do begin
//
//    Add('Select TB.产品编号,CP.中文名称,CP.产品规格,CP.外型尺寸,CP.门幅,CP.数量单位,CP.颜色,CP.产品类别, ');
//    Add('       CP.花型名称 as 花型中文名称,CP.花型英文名称,CP.客户产品编号,');
//    Add('       SUM(ISNULL(TB.期初匹数,0)) as 期初匹数, ');
//    Add('       SUM(ISNULL(TB.期初数量,0)) as 期初数量, ');
//    Add('       SUM(ISNULL(TB.本期入库匹数,0)) as 本期入库匹数,');
//    Add('       SUM(ISNULL(TB.本期入库数量,0)) as 本期入库数量,');
//    Add('       SUM(ISNULL(TB.本期出库匹数,0)) as 本期出库匹数,');
//    Add('       SUM(ISNULL(TB.本期出库数量,0)) as 本期出库数量,');
//    Add('       SUM(ISNULL(TB.期初匹数,0)+ISNULL(TB.本期入库匹数,0)-ISNULL(TB.本期出库匹数,0)) as 期末匹数,');
//    Add('       SUM(ISNULL(TB.期初数量,0)+ISNULL(TB.本期入库数量,0)-ISNULL(TB.本期出库数量,0)) as 期末数量 ');
//    Add('FROM  ');
//    Add('  ( Select ye.产品编号,ye.期初匹数,ye.期初数量, ');
//    Add('		   0 as 本期入库匹数,0 as 本期入库数量, ');
//    Add('		   0 as 本期出库匹数,0 as 本期出库数量 ');
//    Add('		FROM 库存余额表 ye ');
//    Add('		WHERE YE.年月=' + addYH(sYea) );
//    Add('	UNION ALL ');
//    Add('	Select 产品编号,0 as 期初匹数,0 as 期初数量, ');
//    Add('		   SUM(ISNULL(匹数,0)) as 本期入库匹数,SUM(ISNULL(结算数量,0)) as 本期入库数量, ');
//    Add('		   0 as 本期出库匹数,0 as 本期出库数量 ');
//    Add(' 		From 入库单明细 Dtl ');
//    Add('		left join 入库单 Hdr on Hdr.入库单号=Dtl.入库单号 ');
//    Add('		where CONVERT(varchar(6),Hdr.日期,112)=' + addYH(sYea) );
//    if Trim(DDHBox.Text)<>'' then begin
//      Add(' AND Dtl.订单号 LIKE ' + ADDYH('%'+Trim(DDHBox.Text)+'%') );
//    end;
//
//    Add('		Group by 产品编号 ');
//    Add('	UNION ALL  ');
//    Add('	Select 产品编号,0 as 期初匹数,0 as 期初数量, ');
//    Add('		   0 as 本期入库匹数,0 as 本期入库数量, ');
//    Add('		   SUM(ISNULL(匹数,0)) as 本期出库匹数,SUM(ISNULL(结算数量,0)) as 本期出库数量 ');
//    Add('		From 出库单明细 Dtl ');
//    Add('		left join 出库单 Hdr on Hdr.出库单号=Dtl.出库单号 ');
//    Add('		where CONVERT(varchar(6),Hdr.日期,112)=' + addYH(sYea) );
//    if Trim(DDHBox.Text)<>'' then begin
//      Add(' AND Dtl.订单号 LIKE ' + ADDYH('%'+Trim(DDHBox.Text)+'%') );
//    end;
//
//    Add('		Group by 产品编号 ');
//    Add('   ) TB ');
//    Add('LEFT JOIN 产品表 CP ON TB.产品编号=CP.产品编号 ');
//    Add('WHERE ISNULL(TB.产品编号,'''')>'''' ');
//
//    if Trim(BoxCPBH.Text)<>'' then begin
//      Add(' AND TB.产品编号 LIKE ' + ADDYH(Trim(BoxCPBH.Text)+'%') );
//    end;
//    if Trim(BoxCPLX.Text)<>'' then begin
//      Add(' AND CP.产品类别 LIKE ' + ADDYH('%'+Trim(BoxCPLX.Text)+'%') );
//    end;
//
//    if Trim(BoxCPMC.Text)<>'' then begin
//      Add(' AND CP.中文名称 LIKE ' + ADDYH('%'+Trim(BoxCPMC.Text)+'%') );
//    end;
//    if Trim(CPGGBox.Text)<>'' then begin
//      Add(' AND CP.产品规格 LIKE ' + ADDYH('%'+Trim(CPGGBox.Text)+'%') );
//    end;
//
//    Add('GROUP BY TB.产品编号,CP.中文名称,CP.产品规格,CP.外型尺寸,CP.门幅,CP.数量单位,CP.颜色,CP.产品类别,');
//    Add('       CP.花型名称,CP.花型英文名称,CP.客户产品编号  ');
//
//  end;
//
//  try
//    cdsMain.Open;
//  except
//    CopyTo(cdsMain.SQL.Text);
//    ShowADOCError('');
//  end;
//end;
//


procedure TFrmKccx3.setCPLX(const Value: string);
begin
  //1．	在新库存查询辅料中，将中文名称改成产品名称，包括上面的查询选项，取消花型中文名称/花型英文名称/客户产品编号/门幅（不显示）
  //2．	在新库存查询成品中，中文名称也改成产品名称，取消门幅/外型尺寸（不显示）
  //3．	在新库存查询面料中，中文名称也改成产品名称，取消外型尺寸（不显示）
  BoxCPLX.Text := Value;
  if FCPLX<>Value then begin
    FCPLX := Value;
  end;

  if Value='辅料' then begin
  end else
  if Value='成品' then begin
  end else
  if Value='面料' then begin
  end else begin
  end;
end;

procedure TFrmKccx3.SetSelMode(const Value: Boolean);
begin
  if FSelMode<>Value then FSelMode:=Value;
  if FSelMode=True then begin
    PrintBtn.Caption := '确认(&O)';
  end else begin
    PrintBtn.Caption := '打印表格';
  end;
end;

procedure TFrmKccx3.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmKccx3.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
//CustomDrawIndictor    代码   单元 cxLookAndFeelPainters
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

procedure TFrmKccx3.View1DblClick(Sender: TObject);
var
  CPBH:string;
begin
  inherited;
  CPBH := GetSS(cdsMain,'产品编号');
  OpenKcslMxz3(CPBH,Self as TFrmKccx3);
end;

procedure TFrmKccx3.ExportBtnClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  if msgPnl.Visible then msgPnl.Visible := False;
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmKccx3.ImportToMxDtl;    //复制数据至明细表
var
  IDList:TStrings;
  Idx,Kdx:Integer;
  sID:string;
begin
  Kdx := View1.GetItemIndex('ID');
  if (Kdx=-1) and (View1.Controller.SelectedRowCount>1) then begin
    MessageError('View1表格中没有ID列，数据无法支持定位,所以现仅支持单行选择！');
  end;
  IDList:=TStringList.Create;
  View1.BeginUpdate;
  try
    if Kdx<>-1 then Begin
      for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
        sID := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
        IDList.Add(sID);
      end;
    End else begin
      sID := GetSS(cdsMain,'ID');
      IDList.Add(sID);
    end;
    for Idx := 0 to IDList.Count - 1 do begin
      sID := IDList.Strings[Idx];
      if GetSS(cdsMain,'ID')<>sID then begin
        if cdsMain.Locate('ID',sID,[])=False then begin
          MessageError(Format('cdsMain无法定位ID:%s,ID不存在！',[sID]));
          Continue;
        end;
      end;
      if Idx>0 then WrtSet.Append;   //第一个不增加行

      SampleData(WrtSet,'产品编号',cdsMain,'产品编号');
      SampleData(WrtSet,'产品名称',cdsMain,'产品中文名称');
      SampleData(WrtSet,'产品规格',cdsMain,'产品规格');
      SampleData(WrtSet,'颜色',cdsMain,'颜色');
      SampleData(WrtSet,'门幅',cdsMain,'门幅');
      SampleData(WrtSet,'数量单位',cdsMain,'数量单位');
      SampleData(WrtSet,'匹数',cdsMain,'期末匹数');
      SampleData(WrtSet,'数量',cdsMain,'期末数量');
      SampleData(WrtSet,'结算数量',cdsMain,'期末数量');
      SampleData(WrtSet,'码尺',1);
      SampleData(WrtSet,'计价方式','按数量');
      SampleData(WrtSet,'来源单号','库存引入');
    end;
    if IDList.Count>0 then begin
      sID := IDList.Strings[0];
      if GetSS(cdsMain,'ID')<>sID then begin
        if cdsMain.Locate('ID',sID,[])=False then begin
          cdsMain.First;
        end;
      end;
    end;
  finally
    View1.EndUpdate;
    IDList.Free;
  end;

end;



end.
