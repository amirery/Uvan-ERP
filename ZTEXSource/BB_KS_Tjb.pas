unit BB_KS_Tjb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxButtonEdit, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, Buttons,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxCheckBox, cxCurrencyEdit, ADODB, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxGridBandedTableView, cxGridDBBandedTableView;

type
  TFrmBBksTjb = class(TFrmBase)
    PnlTOP: TAutoPanel;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label2: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label3: TLabel;
    BoxDDH: TcxButtonEdit;
    Label4: TLabel;
    BoxJC: TcxButtonEdit;
    btn1: TBitBtn;
    btn2: TBitBtn;
    Btn0: TBitBtn;
    cxGrid1: TcxGrid;
    Lv1: TcxGridLevel;
    cdsList: TADOQuery;
    dsList: TDataSource;
    View1: TcxGridDBBandedTableView;
    View1CD: TcxGridDBBandedColumn;
    View1JQ: TcxGridDBBandedColumn;
    View1DDH: TcxGridDBBandedColumn;
    View1RCB: TcxGridDBBandedColumn;
    View1DDHJ: TcxGridDBBandedColumn;
    View1BB2: TcxGridDBBandedColumn;
    View1BB3: TcxGridDBBandedColumn;
    View1BB4: TcxGridDBBandedColumn;
    View1BB5: TcxGridDBBandedColumn;
    View1BB6: TcxGridDBBandedColumn;
    View1BB7: TcxGridDBBandedColumn;
    View1BB8: TcxGridDBBandedColumn;
    View1BB9: TcxGridDBBandedColumn;
    View1BB10: TcxGridDBBandedColumn;
    View1BB11: TcxGridDBBandedColumn;
    View1BB12: TcxGridDBBandedColumn;
    View1BB13: TcxGridDBBandedColumn;
    View1BB14: TcxGridDBBandedColumn;
    View1BB15: TcxGridDBBandedColumn;
    View1BB16: TcxGridDBBandedColumn;
    View1BB17: TcxGridDBBandedColumn;
    MsgPnl: TAutoPanel;
    procedure btn2Click(Sender: TObject);
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BoxJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btn1Click(Sender: TObject);
    procedure View1CDPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure Btn0Click(Sender: TObject);
  private
    { Private declarations }
    procedure OpenData;  //打开数据
    procedure reMakeColumns;  //重新创建表格列
  public
    { Public declarations }
  end;

var
  FrmBBksTjb: TFrmBBksTjb;

procedure OpenBBksTjb;  //打开包包款式统计表

implementation

uses
  Sv_Data, Sel_PdtRptType, MyPublic, Values, Sel_DDH, SelClient;

{$R *.dfm}

procedure OpenBBksTjb;  //打开包包款式统计表
begin
  FrmBBksTjb:=TFrmBBksTjb.Create(Application.MainForm);
  ShowMdiForm(FrmBBksTjb);
end;

procedure TFrmBBksTjb.BoxDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  DDH := SelDDH('');
  if DDH='' then Exit;
  boxDDH.Text := DDH;
end;

procedure TFrmBBksTjb.BoxJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KHJC:string;
begin
  KHJC := MySelClient('客户简称');
  if KHJC<>'' then begin
    BoxJC.Text := KHJC;
  end;
end;

procedure TFrmBBksTjb.Btn0Click(Sender: TObject);
begin
  inherited;
  ExportDataSetToExcel(cdsList,'','包包订单款式统计表',MsgPnl,View1);
end;

procedure TFrmBBksTjb.btn1Click(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmBBksTjb.btn2Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmBBksTjb.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  ClassTimer.Enabled:=False;
  OpenData;   //打开数据

end;

procedure TFrmBBksTjb.FormCreate(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Date:=MonFirstDay(GoMonth(Date,-3));
  cxDateEdit2.Date:=GetMaxDDFacJQ();  //返回订单最大的工厂交期
end;

procedure TFrmBBksTjb.OpenData;   //打开数据
Var
  sDate1,sDate2: String;
Begin
  MsgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  try
    sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
    sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);

    AddPrnTask('订单号申请表开始日期',sDate1);
    AddPrnTask('订单号申请表终止日期',sDate2);
    AddPrnTask('订单号申请表客户简称',Trim(boxJC.Text));
    AddPrnTask('订单号申请表订单号',Trim(boxDDH.Text));

    if cdsList.Active then cdsList.Close;
    try
      cdsList.Open;
      reMakeColumns;    //重新创建表格列
      View1.CreateDefaultFooter();
      MsgPnl.ShowPnlCenter('恭喜,数据已打开......',2000);
    except on E: Exception do
      ShowADOCError(cdsList,E);
    end;
  finally
    MsgPnl.HidePnl();
  end;
end;

procedure TFrmBBksTjb.reMakeColumns;    //重新创建表格列
var
  Idx:Integer;
  Fld:string;
  Clm:TcxGridDBBandedColumn;
begin
  if cdsList.Active=False then Exit;
  View1.BeginUpdate;
  try
    for Idx:=View1.ColumnCount-1 downto 0 do begin
      Clm:=View1.Columns[Idx];
      Fld:=Clm.DataBinding.FieldName;
      if cdsList.FindField(Fld)=nil then begin
        Clm.Free;              //先删除字段不存在的列
        Continue;
      end;
    end;
    FList.Clear;
    FList.Add('产地');
    FList.Add('工厂交期');
    FList.Add('订单号');
    for Idx:=0 to cdsList.FieldCount-1 do begin
      Fld:=cdsList.Fields[Idx].FieldName;
      if FList.IndexOf(Fld)=-1 then FList.Add(Fld);
      Clm:=View1.GetColumnByFieldName(Fld);
      if Clm=nil then begin
        Clm:=View1.CreateColumnForFieldName(Fld);
        Clm.Position.BandIndex:=1;
        Clm.Options.Editing:=False;
      end;
    end;
    for Idx:=3 to FList.Count-1 do begin
      Fld:=FList.Strings[Idx];
      Clm:=View1.GetColumnByFieldName(Fld);
      if Clm<>nil then begin
        Clm.Position.ColIndex:=Idx-3;
      end;
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmBBksTjb.View1CDPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sCD,DDH:string;
begin
  inherited;
  sCD:=VarToStr(DisplayValue);
  SampleData(cdsList,'产地',sCD);
  DDH:=GetSS(cdsList,'订单号');
  DSQL.Text:=Format('UPDATE 订单号表 SET 产地=''%s'' WHERE 订单号=''%s'' ',[sCD,DDH]);
  RunSQL(DSQL);
end;

end.
