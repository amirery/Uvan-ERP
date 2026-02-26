unit ScRkHxHZB;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxGroupBox, cxRadioGroup, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls,
  cxButtonEdit, Buttons, DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxGrid, ComCtrls, cxGridExportLink, ShellAPI;

type
  TFrmScRkHxHZB = class(TFrmBase)
    TopPnl: TAutoPanel;
    RBGrp1: TcxRadioGroup;
    lbl1: TLabel;
    cxDateEdit1: TcxDateEdit;
    lbl2: TLabel;
    cxDateEdit2: TcxDateEdit;
    lbl3: TLabel;
    BoxDDH: TcxButtonEdit;
    lbl4: TLabel;
    BoxTM: TcxTextEdit;
    lbl5: TLabel;
    BoxBM: TcxTextEdit;
    lbl6: TLabel;
    BoxMC: TcxTextEdit;
    lbl7: TLabel;
    BoxYS: TcxTextEdit;
    lbl8: TLabel;
    BoxCC: TcxTextEdit;
    btnSee: TBitBtn;
    btnExport: TBitBtn;
    btnExit: TBitBtn;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    Lv1: TcxGridLevel;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    pbPBAR: TProgressBar;
    View1XDRQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1BM: TcxGridDBBandedColumn;
    View1MC: TcxGridDBBandedColumn;
    View1CC: TcxGridDBBandedColumn;
    View1YS: TcxGridDBBandedColumn;
    View1DW: TcxGridDBBandedColumn;
    View1JHS: TcxGridDBBandedColumn;
    View1TM: TcxGridDBBandedColumn;
    View1RKSL: TcxGridDBBandedColumn;
    View1WCCS: TcxGridDBBandedColumn;
    View1CJS: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    lbl9: TLabel;
    procedure btnSeeClick(Sender: TObject);
    procedure RBGrp1Click(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btnExitClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure lbl9Click(Sender: TObject);
  private
    { Private declarations }
    procedure OpenData;  //打开数据
    procedure SetCdsMainSQL;  //设置cdsMain的SQL代码 
  public
    { Public declarations }
  end;

var
  FrmScRkHxHZB: TFrmScRkHxHZB;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH;

{$R *.dfm}

{ TFrmScRkHxHZB }

procedure TFrmScRkHxHZB.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sSel:string;
begin
  inherited;
  sSel := SelDDH(False);
  if Trim(BoxDDH.Text)='' then begin
    BoxDDH.Text := sSel;
  end else begin
    if Pos(sSel,BoxDDH.Text)=0 then begin
      BoxDDH.Text:=BoxDDH.Text+','+sSel;
    end;
  end;
end;

procedure TFrmScRkHxHZB.btnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmScRkHxHZB.btnExportClick(Sender: TObject);
var
  Dlg:TSaveDialog;
  LastDir,sFile:string;
begin
  sFile := Format('订单生产入库汇总表 %s-%s.xls',[FormatDateTime('yyyy.mm.dd',cxDateEdit1.Date),FormatDateTime('yyyy.mm.dd',cxDateEdit2.Date)]);
  Dlg := TSaveDialog.Create(Self);
  try
    LastDir := GetINI('入库汇总表','入库汇总表输出路径','');
    if LastDir='' then LastDir := ExtractFilePath(ParamStr(0));

    Dlg.InitialDir := LastDir;
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    Dlg.FileName := sFile;
    if Dlg.Execute then begin
      sFile:= Dlg.FileName;
      LastDir := ExtractFilePath(sFile);
      SetINI('入库汇总表','入库汇总表输出路径',LastDir,'');

      ExportGridToExcel(sFile, cxGrid1, True, True);

      if FileExists(sFile) then begin
        if MessageYesCancel('已导出至文件:'+sFile+#13+sFile+#13+'需要打开文件吗?')=mrYes then begin
           shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
        end;
      end;
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmScRkHxHZB.btnSeeClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmScRkHxHZB.ClassTimerTimer(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Date := GoMonth(Date,-3);
  cxDateEdit2.Date := Date;
  View1.LoadGridSet();
end;

procedure TFrmScRkHxHZB.lbl9Click(Sender: TObject);
begin
  inherited;
  BoxDDH.Text:='';
  BoxBM.Text:='';
  BoxTM.Text:='';
  BoxMc.Text:='';
  BoxYS.Text:='';
  BoxCC.Text:='';
end;

procedure TFrmScRkHxHZB.OpenData;
begin
 try
    msgPnl.ShowPnlCenter;
    SetCdsMainSQL;  //设置cdsMain的SQL代码
    cdsMain.Open;
    msgPnl.HidePnl;
 except
    msgPnl.HidePnl;
    CopyTo(cdsMain.SQL.Text);
    ShowADOCError('');
  end;
end;

procedure TFrmScRkHxHZB.RBGrp1Click(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmScRkHxHZB.SetCdsMainSQL;     //设置cdsMain的SQL代码
var
  Day1,Day2,sDDH,sTM,sBM,sMC,sCC,sYS,vDDH:string;
  Idx:Integer;
begin
  Day1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  Day2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDDH := Trim(BoxDDH.Text);
  sTM  := Trim(BoxTM.Text);
  sBM :=  Trim(BoxBM.Text);
  sMC :=  Trim(BoxMC.Text);
  sCC :=  Trim(BoxCC.Text);
  sYS :=  Trim(BoxYS.Text);

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  if RBGrp1.ItemIndex=0 then begin
    cdsMain.SQL.Add('SELECT A.下单日期,A.订单号,A.客户产品编号 as 货品编码,A.产品名称 as 货品名称,A.产品规格 as 尺寸,A.颜色,A.数量单位 as 单位,A.数量 as 计划数,A.产品条码,');
    cdsMain.SQL.Add('       A.入库数量 as 成品入库数量,ISNULL(A.数量,0)-ISNULL(A.入库数量,0) as 未完成数,A.裁剪数,A.ID');
    cdsMain.SQL.Add('FROM 生产传递单明细View A');
  end else begin
    cdsMain.SQL.Add('SELECT A.下单日期,A.订单号,A.客户产品编号 as 货品编码,A.产品名称 as 货品名称,A.产品规格 as 尺寸,A.颜色,A.数量单位 as 单位,A.数量 as 计划数,A.产品条码,');
    cdsMain.SQL.Add('   B.入库数量 as 成品入库数量,ISNULL(A.数量,0)-ISNULL(B.入库数量,0) as 未完成数,A.裁剪数,A.ID');
    cdsMain.SQL.Add('FROM 生产传递单明细View A');
    cdsMain.SQL.Add('LEFT JOIN (SELECT CTDMXID,SUM(ISNULL(结算数量,0)) AS 入库数量 FROM 仓库_成品入库单明细 GROUP BY CTDMXID) B ON A.ID=B.CTDMXID');
  end;
  cdsMain.SQL.Add('WHERE (1=1)');
  if Day1>'' then begin
     cdsMain.SQL.Add('  AND CONVERT(VARCHAR(8),A.下单日期,112)>='+AddYH(Day1));
  end;
  if Day2>'' then begin
     cdsMain.SQL.Add('  AND CONVERT(VARCHAR(8),A.下单日期,112)<='+AddYH(Day2));
  end;
  if sTM>'' then begin
     cdsMain.SQL.Add('  AND A.产品条码 LIKE '+ADDYH('%'+sTM+'%'));
  end;
  if sBM>'' then begin
     cdsMain.SQL.Add('  AND A.客户产品编号 LIKE '+ADDYH('%'+sBM+'%'));
  end;
  if sMC>'' then begin
     cdsMain.SQL.Add('  AND A.产品名称 LIKE '+ADDYH('%'+sMC+'%'));
  end;
  if sCC>'' then begin
     cdsMain.SQL.Add('  AND A.产品规格 LIKE '+ADDYH('%'+sCC+'%'));
  end;
  if sYS>'' then begin
     cdsMain.SQL.Add('  AND A.颜色 LIKE '+ADDYH('%'+sYS+'%'));
  end;
  if sDDH>'' then begin
    SetStrToList(sDDH,DSQL);
    if DSQL.Count=1 then begin
      cdsMain.SQL.Add('  AND A.订单号 LIKE '+ADDYH('%'+sDDH+'%'));
    end else begin
      for Idx := 0 to DSQL.Count - 1 do begin
        vDDH := DSQL.Strings[Idx];
        if Idx=0 then begin
          cdsMain.SQL.Add('  AND (A.订单号 LIKE '+ADDYH('%'+vDDH+'%'));
        end else
        if Idx=(DSQL.Count-1) then begin
          cdsMain.SQL.Add('    OR A.订单号 LIKE '+ADDYH('%'+vDDH+'%')+')');
        end else begin
          cdsMain.SQL.Add('    OR A.订单号 LIKE '+ADDYH('%'+vDDH+'%'));
        end;
      end;
    end;
  end;

  if RBGrp1.ItemIndex=0 then begin
    cdsMain.SQL.Add('  AND A.产品条码>SPACE(0) ');
    cdsMain.SQL.Add('ORDER BY A.下单日期,A.订单号,A.产品条码');
  end else begin
    cdsMain.SQL.Add('ORDER BY A.下单日期,A.订单号,A.产品名称,A.产品规格');
  end;
end;

procedure TFrmScRkHxHZB.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmScRkHxHZB.View1ColumnSizeChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

end.
