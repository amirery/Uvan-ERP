unit CTD_ScglViewMx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxButtonEdit,
  Buttons, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView, DateUtils,
  cxGridDBBandedTableView, cxClasses, cxGridCustomView, cxGrid, cxGroupBox,
  cxRadioGroup;

type
  TFrmScglViewMX = class(TFrmBase)
    PnlTitle: TAutoPanel;
    PnlCond: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    lbl1: TLabel;
    DDHBox: TcxButtonEdit;
    btnSeeBtn: TSpeedButton;
    btnExportBtn: TSpeedButton;
    btnExitBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    View1DDH: TcxGridDBBandedColumn;
    View1CPBH: TcxGridDBBandedColumn;
    View1HXZWMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    Level1: TcxGridLevel;
    cdsMX: TADOQuery;
    dsMX: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1LDuuid: TcxGridDBBandedColumn;
    View1KS: TcxGridDBBandedColumn;
    View1LLYS: TcxGridDBBandedColumn;
    View1LLCC: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1XPDH: TcxGridDBBandedColumn;
    View1XPJHS: TcxGridDBBandedColumn;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    cxRGrp: TcxRadioGroup;
    procedure ClassTimerTimer(Sender: TObject);
    procedure btnSeeBtnClick(Sender: TObject);
    procedure cxRGrpClick(Sender: TObject);
    procedure btnExitBtnClick(Sender: TObject);
    procedure btnExportBtnClick(Sender: TObject);
    procedure cxSLGrpClick(Sender: TObject);
  private
    { Private declarations }
    FEditType:string;
    procedure InitcxRGrp;  //初始化
    function GetTechFld():string;

    procedure SetEditType(Value:string);

    procedure reFreshColums; //重新刷新列

    procedure OpenData;  //打开数据
  public
    { Public declarations }
    EditCellField:string;
    property EditType:string read FEditType write SetEditType;
  end;

var
  FrmScglViewMX: TFrmScglViewMX;

const
  TechFlds: Array[0..14] Of String = (
      '绣片排单数',
      '绣片完成数',
      '绣片入库数',
      '绣片出库数',
      '裁剪排单数',
      '裁剪完成数',
      '缝纫排单数',
      '缝纫完成数',
      '防尘袋排单数',
      '防尘袋完成数',
      '检验完成数',
      '首检完成数',
      '包装排单数',
      '包装完成数',
      '扫码入库数量');

procedure ViewScglMxData(sEditType,CellField,sDDHs:string;vPBRQ:TDateTime);  //查询编辑类型的日报明细

implementation

uses
  Sv_Data, MyPublic, Values, CTDmx_XPRK, Sel_PdtRptType;

{$R *.dfm}

procedure ViewScglMxData(sEditType,CellField,sDDHs:string;vPBRQ:TDateTime);  //查询编辑类型的日报明细
begin
  FrmScglViewMX:=TFrmScglViewMX.Create(Application.MainForm);
  FrmScglViewMX.DDHBox.Text:=sDDHs;
  FrmScglViewMX.EditCellField:=CellField;
  FrmScglViewMX.EditType:=sEditType;
  FrmScglViewMX.cxDateEdit1.Date:=MonFirstDay(vPBRQ);
  FrmScglViewMX.cxDateEdit2.Date:=vPBRQ;
  ShowMdiForm(FrmScglViewMX,Application.MainForm);
end;

{ TFrmScglViewMX }

procedure TFrmScglViewMX.btnExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmScglViewMX.btnExportBtnClick(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsMX,'',PnlTitle.Caption,msgPnl,View1);
end;

procedure TFrmScglViewMX.btnSeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmScglViewMX.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  InitcxRGrp;  //初始化
  OpenData;
end;

procedure TFrmScglViewMX.cxRGrpClick(Sender: TObject);
var
  sFld,sCap:string;
  Kdx,Pat:Integer;
begin
  inherited;
  if cxRGrp.ItemIndex=-1 then cxRGrp.ItemIndex:=0;
  Kdx:=cxRGrp.ItemIndex;
  if (Kdx=-1) or (Kdx>=cxRGrp.Properties.Items.Count) then Exit;

  sFld:=cxRGrp.Properties.Items[Kdx].Caption;
  sCap:=sFld;
  Pat:=Pos('数',sFld);
  if Pat>0 then begin
    sCap:=Copy(sFld,1,Pat-1);
  end;
  PnlTitle.Caption:=Format('%s明细查询',[sCap]);
  if ClassTimer.Enabled=False then begin
    OpenData;
  end;
end;

procedure TFrmScglViewMX.cxSLGrpClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmScglViewMX.InitcxRGrp;  //初始化
var
  Idx,Kdx:Integer;
  sFld:string;
  Itm:TcxRadioGroupItem;
begin
  Kdx:=-1;
  cxRGrp.Properties.Items.BeginUpdate;
  try
    cxRGrp.Properties.Items.Clear;
    for Idx:=Low(TechFlds) to High(TechFlds) do begin
      sFld:=TechFlds[Idx];
      Itm:=cxRGrp.Properties.Items.Add;
      Itm.Caption:=sFld;
      if EditCellField=sFld then begin
        Kdx:=Idx-Low(TechFlds);
      end;
    end;
    if Kdx=-1 then Kdx:=0;
    If cxRGrp.Properties.Items.Count>Kdx then begin
      cxRGrp.ItemIndex:=Kdx;
    end;
  finally
    cxRGrp.Properties.Items.EndUpdate;
  end;
end;


procedure TFrmScglViewMX.SetEditType(Value: string);
begin
  if FEditType<>Value then FEditType:=Value;
end;

function TFrmScglViewMX.GetTechFld():string;
var
  Kdx:Integer;
  sCap:string;
begin
  if cxRGrp.ItemIndex=-1 then cxRGrp.ItemIndex:=0;
  Kdx:=cxRGrp.ItemIndex;
  if (Kdx>-1) and (Kdx<cxRGrp.Properties.Items.Count) then begin
    sCap:=cxRGrp.Properties.Items[Kdx].Caption;
  end else begin
    sCap:='';
  end;
  Result:=sCap;
end;


procedure TFrmScglViewMX.OpenData;   //打开数据
var
  TechFld,FromTbl,BFlds,AFlds,RQFld,SLFld,CPFld:string;
  DDH,DDHs:string;
  sDate1,sDate2:string;
begin
  TechFld:=GetTechFld();
  if TechFld='' then Exit;
  BFlds:='订单号,客户产品编号,花型中文名称,产品规格,产品款式,拉链颜色,拉链尺寸,追踪码,订单数量,绣片单耗,绣片计划数';
  if TechFld='绣片排单数' then begin
    FromTbl:='生产_绣片数View';
    AFlds:='排单日期,小组,排单数';
    RQFld:='排单日期';
    SLFld:='排单数';
    CPFld:='';
  end else
  if TechFld='绣片完成数' then begin
    FromTbl:='生产_绣片数View';
    AFlds:='完成日期,完成片数,完成次品数';
    RQFld:='完成日期';
    SLFld:='完成片数';
    CPFld:='完成次品数';
  end else
  if TechFld='绣片入库数' then begin
    FromTbl:='生产_绣片数View';
    AFlds:='入库日期,入库片数,绣花单价,入库绣花金额';
    RQFld:='入库日期';
    SLFld:='入库片数';
    CPFld:='';
  end else
  if TechFld='绣片出库数' then begin
    FromTbl:='生产_绣片数View';
    AFlds:='出库日期,出库片数,绣花单价,出库绣花金额';
    RQFld:='出库日期';
    SLFld:='出库片数';
    CPFld:='';
  end else
  if TechFld='裁剪排单数' then begin
    FromTbl:='生产_裁剪数View';
    AFlds:='排单日期,小组,排单数';
    RQFld:='排单日期';
    SLFld:='排单数';
    CPFld:='';
  end else
  if TechFld='裁剪完成数' then begin
    FromTbl:='生产_裁剪数View';
    AFlds:='完成日期,完成数,完成次品数';
    RQFld:='完成日期';
    SLFld:='完成数';
    CPFld:='完成次品数';
  end else
  if TechFld='缝纫排单数' then begin
    FromTbl:='生产_缝纫数View';
    AFlds:='排单日期,小组,排单数';
    RQFld:='排单日期';
    SLFld:='排单数';
    CPFld:='';
  end else
  if TechFld='缝纫完成数' then begin
    FromTbl:='生产_缝纫数View';
    AFlds:='完成日期,完成数,完成次品数';
    RQFld:='完成日期';
    SLFld:='完成数';
    CPFld:='完成次品数';
  end else
  if TechFld='防尘袋排单数' then begin
    FromTbl:='生产_防尘袋数View';
    AFlds:='排单日期,小组,排单数';
    RQFld:='排单日期';
    SLFld:='排单数';
    CPFld:='';
  end else
  if TechFld='防尘袋完成数' then begin
    FromTbl:='生产_防尘袋数View';
    AFlds:='完成日期,完成数';
    RQFld:='完成日期';
    SLFld:='完成数';
    CPFld:='';
  end else
  if TechFld='检验完成数' then begin
    FromTbl:='生产_检验数View';
    AFlds:='完成日期,小组,完成数,完成次品数';
    RQFld:='完成日期';
    SLFld:='完成数';
    CPFld:='完成次品数';
  end else
  if TechFld='首检完成数' then begin
    FromTbl:='生产_检验数View';
    AFlds:='完成日期,首检数,首检次品数';
    RQFld:='完成日期';
    SLFld:='首检数';
    CPFld:='首检次品数';
  end else
  if TechFld='包装排单数' then begin
    FromTbl:='生产_包装数View';
    AFlds:='排单日期,小组,排单数';
    RQFld:='排单日期';
    SLFld:='排单数';
    CPFld:='';
  end else
  if TechFld='包装完成数' then begin
    FromTbl:='生产_包装数View';
    AFlds:='完成日期,完成数,完成次品数';
    RQFld:='完成日期';
  end else
  if TechFld='包装完成数' then begin
    FromTbl:='生产_包装数View';
    AFlds:='完成日期,完成数,完成次品数,扫码入库数量';
    RQFld:='完成日期';
    SLFld:='完成数';
    CPFld:='完成次品数';
  end else
  if TechFld='扫码入库数量' then begin
    FromTbl:='生产_包装数View';
    AFlds:='完成日期,完成数,完成次品数,扫码入库数量';
    RQFld:='完成日期';
    SLFld:='扫码入库数量';
    CPFld:='';
  end else begin
    MessageError('未知的工艺字段:'+TechFld);
    Exit;
  end;

  sDate1:=FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2:=FormatDateTime('yyyymmdd',cxDateEdit2.Date);

  DSQL.Clear;
  DSQL.Add(Format('SELECT %s,%s FROM %s ',[BFlds,AFlds,FromTbl]));
  DSQL.Add('WHERE (1=1) ');
  if (RQFld>'') and (sDate1>'') then begin
    DSQL.Add(Format('  AND CONVERT(VARCHAR(8),%s,112)>=''%s''',[RQFld,sDate1]));
  end;
  if (RQFld>'') and (sDate2>'') then begin
    DSQL.Add(Format('  AND CONVERT(VARCHAR(8),%s,112)<=''%s''',[RQFld,sDate2]));
  end;
  if (SLFld>'') AND (CPFld>'') then begin
    DSQL.Add(Format('  AND (ISNULL(%s,0)<>0 OR ISNULL(%s,0)<>0) ',[SLFld,CPFld]));
  end else
  if (SLFld>'') then begin
    DSQL.Add(Format('  AND ISNULL(%s,0)<>0 ',[SLFld]));
  end;

  DDH := Trim(DDHBox.Text);
  DDH:=StringReplace(DDH,';',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'"',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'''',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'，',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'；',',',[rfReplaceAll]);
  SetStrToList(DDH,DList,',');
  DDHs:=ListToArrayString(DList);
  if DDH>'' then begin
    DSQL.Add(Format(' AND 订单号 IN %s',[DDHs]));
  end;
  if RQFld>'' then begin
    DSQL.Add('ORDER BY 订单号,'+RQFld);
  end else begin
    DSQL.Add('ORDER BY 订单号');
  end;

  if cdsMX.Active then cdsMX.Close;
  cdsMX.SQL.Assign(DSQL);

  msgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  Try
    try
      cdsMX.Open;
      reFreshColums;    //重新刷新列
      msgPnl.ShowPnlCenter('恭喜,数据已打开...',1500);
    except on E: Exception do
      ShowADOCError(cdsMX,E);
    end;
  Finally
    msgPnl.Hide;
  End;

end;

procedure TFrmScglViewMX.reFreshColums;    //重新刷新列
var
  Idx:Integer;
  sFld:string;
  Clm:TcxGridDBBandedColumn;
begin
  if cdsMX.Active=False then Exit;
  View1.BeginUpdate;
  try
    for Idx:=View1.ColumnCount-1 downto 0 do begin
      if View1.Columns[Idx].Tag<>99 then View1.Columns[Idx].Free;
    end;
    for Idx:=0 to cdsMX.FieldCount-1 do begin
      sFld:=cdsMX.Fields[Idx].FieldName;
      if MyPos(sFld,'LDuuid,LDid,ID',',')>0 then Continue;
      Clm:=View1.GetColumnByFieldName(sFld);
      if Assigned(Clm)=True then Continue;
      Clm:=View1.CreateColumnForFieldName(sFld);
      Clm.Position.BandIndex:=1;
      Clm.Width:=100;
      if Pos('金额',sFld)>0 then begin
        Clm.PropertiesClass:=TcxTextEditProperties;
        Clm.Width:=120;
      end;
      if Pos('单价',sFld)>0 then begin
        Clm.PropertiesClass:=TcxTextEditProperties;
      end;
      Clm.Visible:=True;
    end;
    View1.CreateDefaultFooter();
  finally
    View1.EndUpdate;
  end;
end;

end.
