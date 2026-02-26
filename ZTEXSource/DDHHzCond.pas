unit DDHHzCond;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxButtonEdit, Buttons,
  ButtonEdit, Mask, rxToolEdit,DB, ADODB, AutoPnl;

type
  TFrmDDHHzCond = class(TFrmBase)
    PnlMain: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    btn1: TBitBtn;
    btn2: TBitBtn;
    cxDateEdit1: TDateEdit;
    cxDateEdit2: TDateEdit;
    boxKHJC: TButtonEdit;
    boxDDH: TButtonEdit;
    Btn0: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure boxKHJCButtonClick(Sender: TObject);
    procedure boxDDHButtonClick(Sender: TObject);
    procedure Btn0Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    RptName:string;
  end;

procedure SelDDHHzCond(vRptName:string);  //选择汇总条件

var
  FrmDDHHzCond: TFrmDDHHzCond;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_Tbl, SelClient, PreviewForm, Sel_DDH,Sel_PdtRptType;

{$R *.dfm}

procedure SelDDHHzCond(vRptName:string);  //选择汇总条件
begin
  FrmDDHHzCond := TFrmDDHHzCond.Create(application);
  FrmDDHHzCond.RptName:=vRptName;
  ShowMdiForm(FrmDDHHzCond,Application.MainForm,False);
end;

procedure TFrmDDHHzCond.boxDDHButtonClick(Sender: TObject);
var
  DDH:string;
begin
  DDH := SelDDH('');
  if DDH='' then Exit;
  boxDDH.Text := DDH;
end;

procedure TFrmDDHHzCond.boxKHJCButtonClick(Sender: TObject);
var
  KHJC:string;
begin
  KHJC := MySelClient('客户简称');
  if KHJC<>'' then begin
    boxKHJC.Text := KHJC;
  end;

end;

procedure TFrmDDHHzCond.Btn0Click(Sender: TObject);
Var
  vMain,sDate1,sDate2,toFile: String;
  Qry:TAdoQuery;
  dlg:TSaveDialog;
Begin
  sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  vMain := RptName; //'订单统计汇总表';

  AddPrnTask(vMain+'开始日期',sDate1);
  AddPrnTask(vMain+'终止日期',sDate2);
  AddPrnTask(vMain+'客户简称',Trim(boxKHJC.Text));
  AddPrnTask(vMain+'订单号',Trim(boxDDH.Text));

  Qry:=CreateAdoQ();
  dlg:=TSaveDialog.Create(self);
  try
    Qry.SQL.Text:=Format('DBO.%s',[vMain]);
    Qry.Open;

    toFile:=Format('%s.xlsx',[RptName]);
    dlg.FileName:=toFile;
    dlg.InitialDir:=GetCurrentDir;
    dlg.Filter:='Excel文件(*.xlsx|*.xlsx';
    if dlg.Execute then begin
      toFile:=dlg.FileName;
      ExportDataSetToExcel(Qry,toFile,vMain,nil);
    end;
  finally
    dlg.Free;
    Qry.Free;
  end;
end;

procedure TFrmDDHHzCond.FormShow(Sender: TObject);
begin
  inherited;
  cxDateEdit1.Date := MonFirstDay(Date);
  cxDateEdit2.Date := MonEndDay(Date);
end;

procedure TFrmDDHHzCond.btn1Click(Sender: TObject);
Var
  vMain,sDate1,sDate2,vFile: String;
Begin
  sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  vMain := RptName; //'订单统计汇总表';

  AddPrnTask(vMain+'开始日期',sDate1);
  AddPrnTask(vMain+'终止日期',sDate2);
  AddPrnTask(vMain+'客户简称',Trim(boxKHJC.Text));
  AddPrnTask(vMain+'订单号',Trim(boxDDH.Text));

  vFile := GetRptList(vMain,vMain);
  ViewReport(Self, vFile, vFile, '');

  Close;
end;

procedure TFrmDDHHzCond.btn2Click(Sender: TObject);
begin
  inherited;
  Close;
end;

end.
