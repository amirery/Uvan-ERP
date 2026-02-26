unit YHBG_Cond;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, cxGraphics, Buttons, cxTextEdit, cxDropDownEdit,
  cxControls, cxContainer, cxEdit, cxMaskEdit, cxCalendar, StdCtrls, ExtCtrls,
  AutoPnl;

type
  TFrmYHBGCond = class(TFrmBase)
    pnlCond: TAutoPanel;
    Label1: TLabel;
    LblDate: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    BoxDept: TcxComboBox;
    BoxDDH: TcxTextEdit;
    RptBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    Label3: TLabel;
    BoxYHZL: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure RptBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmYHBGCond: TFrmYHBGCond;

procedure SelYHBGCond;   //选择验货统计报表的统计条件

implementation

{$R *.dfm}

uses Sv_Data, MyPublic, Values, DateUtils, PreviewForm;

procedure SelYHBGCond;   //选择验货统计报表的统计条件
begin
  FrmYHBGCond := TFrmYHBGCond.Create(Application.MainForm);
  FrmYHBGCond.ShowModal;
  FreeAndNil(FrmYHBGCond);
end;

procedure TFrmYHBGCond.ExitBtnClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmYHBGCond.FormCreate(Sender: TObject);
begin
  inherited;
  if DayOf(Date)<=10 then begin
    cxDateEdit1.Date := MonFirstDay(GoMonth(Date,-1));
    cxDateEdit2.Date := MonEndDay(GoMonth(Date,-1));
  end else begin
    cxDateEdit1.Date := MonFirstDay(Now);
    cxDateEdit2.Date := MonEndDay(Now);
  end;
  FreshComboBox(BoxDept.Properties.Items,'F_生产部门','生产部门','','生产部门');
  BoxDept.Properties.Items.Insert(0,'<所有部门>');
end;

procedure TFrmYHBGCond.RptBtnClick(Sender: TObject);
var
  sDate1, sDate2, sDept, sDDH, sYhzl, sRpts:string;
begin
  inherited;
  sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDept  := Trim(BoxDept.Text);
  sDDH   := Trim(BoxDDH.Text);
  sYhzl  := Trim(BoxYHZL.Text);
//  if SameText(sDept,'<所有部门>') then sDept:='';

  AddPrnTask('验货开始日期',sDate1);
  AddPrnTask('验货终止日期',sDate2);
  AddPrnTask('验货生产部门',sDept);
  AddPrnTask('验货订单号',sDDH);
  AddPrnTask('验货种类',sYhzl);

  sRpts := GetRptList('验货统计报表','每周检验统计表');

  ViewReport(Self,sRpts,sRpts,'');
  ModalResult := mrOk;
end;

end.
