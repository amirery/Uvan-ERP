unit Chd_WjhMx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCalendar,
  cxBlobEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ADODB,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, DateUtils, Printers,
  Buttons, cxMemo, cxGridCustomPopupMenu, cxGridPopupMenu, siComp, siLngLnk;

type
  TFrmChd_Wjh = class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    ChdWjh: TADOQuery;
    ChdWjhs: TDataSource;
    View1CJBH: TcxGridDBColumn;
    View1CJJC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CGHTH: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1GCQRRQ: TcxGridDBColumn;
    View1QTBZ: TcxGridDBColumn;
    Label2: TLabel;
    gcmcBox: TcxComboBox;
    Timer1: TTimer;
    Bevel1: TBevel;
    Label3: TLabel;
    cxDateEdit1: TcxDateEdit;
    Bevel2: TBevel;
    MakeCHD: TBitBtn;
    PrnBtn: TBitBtn;
    exitBtn: TBitBtn;
    View1CJMC: TcxGridDBColumn;
    cxMenu1: TcxGridPopupMenu;
    siLangLinked1: TsiLangLinked;
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MakeCHDClick(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure FreshGcmc;   //刷新工厂名称
    procedure OpenData;   //打开数据
  public
    { Public declarations }
  end;

var
  FrmChd_Wjh: TFrmChd_Wjh;

implementation

uses MyPublic, Sv_Data, Values, PrintGrid;

{$R *.dfm}

procedure TFrmChd_Wjh.FreshGcmc;   //刷新工厂名称
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select distinct 厂家名称 from 订单执行情况 ';
  Qry.SQL.Add('union ');
  Qry.SQL.Add('select distinct 客户名称 as 厂家名称 From 客户表 ');
  Qry.SQL.Add('where 国别=''中国''');
  Qry.SQL.Add('order By 厂家名称');
  try
    try
      Qry.Open;
      Qry.First;
      gcmcBox.Properties.Items.Clear;
      while not Qry.Eof do begin
        gcmcBox.Properties.Items.Add(Trim(Qry.FieldByName('厂家名称').AsString));
        Qry.Next;
        Application.ProcessMessages;
      end;
      gcmcBox.Properties.Items.Insert(0,'<无>');
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmChd_Wjh.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  FreshGcmc;   //刷新工厂名称
  OpenData;
end;

procedure TFrmChd_Wjh.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:=Date;
end;

procedure TFrmChd_Wjh.OpenData;   //打开数据
var
  TranSQL,Gcmc:string;
begin
  TranSQL:='isnull(数量齐否,0)=0';
  if (YearOf(cxDateEdit1.Date)>1910) then begin
    TranSQL:=TranSQL+' and convert(varchar(8),工厂交期,112)>'+addYH('19100101');
    TranSQL:=TranSQL+' and convert(varchar(8),工厂交期,112)<='+addYH(cxDateEdit1.Date);
  end;
  Gcmc:=Trim(gcmcBox.Text);
  if (Gcmc<>'')  then begin
    if (Gcmc<>'<无>') then begin
      TranSQL:=TranSQL+' and ((厂家名称 like ''%'+Gcmc+'%'') or (厂家简称='+addYH(Gcmc)+'))';
    end;
  end else begin
    TranSQL:=TranSQL+' and (厂家名称='''') or (厂家简称='''')';
  end;
  ReplaceSQLSet(ChdWjh,TranSQL);
  try
    ChdWjh.Open;
  except
    ShowADOCError;
  end;
end;

procedure TFrmChd_Wjh.MakeCHDClick(Sender: TObject);
begin
  OpenData;
end;

procedure TFrmChd_Wjh.PrnBtnClick(Sender: TObject);
begin
  View1.ApplyDataSetFilterandOrder;
  PrintGridView(View1,nil,'催货单');
end;

procedure TFrmChd_Wjh.exitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmChd_Wjh.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle=fsMdiChild then Action:=caFree;
end;

end.
