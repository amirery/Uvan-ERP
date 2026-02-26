unit FPOutEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, TypePublic, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxGraphics, cxMemo, cxCurrencyEdit, Sign_RSFrame;

type
  TFrmFPOutEdt = class(TFrmBaseEdt)
    PnlMain: TAutoPanel;
    lbl1: TLabel;
    BoxZDRQ: TcxDBDateEdit;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    boxFPHM: TcxDBTextEdit;
    BoxKPRQ: TcxDBDateEdit;
    BoxJBR: TcxDBComboBox;
    BoxKHJC: TcxDBButtonEdit;
    BoxKHMC: TcxDBTextEdit;
    BoxKPPM: TcxDBTextEdit;
    BoxTAX: TcxDBCurrencyEdit;
    BoxFPJE: TcxDBCurrencyEdit;
    BoxSPR: TcxDBComboBox;
    BoxMemo: TcxDBMemo;
    PnlAttach: TAutoPanel;
    pnlTool: TAutoPanel;
    btnaddattach: TSpeedButton;
    btndelattach: TSpeedButton;
    btndownattach: TSpeedButton;
    lstAttach: TListBox;
    lbl12: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label11: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure lstAttachDblClick(Sender: TObject);
    procedure btnaddattachClick(Sender: TObject);
    procedure btndelattachClick(Sender: TObject);
    procedure btndownattachClick(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure BoxKHJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxKHJCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFPOutEdt: TFrmFPOutEdt;

Procedure OpenFPOut(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);

implementation

uses
  Sv_Data, MyPublic, uAttach, ShellAPI, SelClientNew, Values, Sel_Tbl, Sel_DDH;

{$R *.dfm}

Procedure OpenFPOut(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);
begin
  FrmFPOutEdt := TFrmFPOutEdt.Create(Application);
  with FrmFPOutEdt do begin
    OpenNo := aOpenNO;
    BllState := aBllState;
    LinkTbl := aLinkTbl;
    if MdiChild then begin
      ShowMdiForm(FrmFPOutEdt);
    end
    else begin
      ShowModal;
      Free;
    end;
  end;
end;


procedure TFrmFPOutEdt.BoxKHJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CJc,CMc: String;
Begin
  CJc := _GetClientInfo('客户简称');
  if CJc='' then Exit;
  SampleData(cdsMain,'客户简称',CJc);
  CMc := GetFldValue('客户表','客户名称','客户简称='+addYH(CJc));
  SampleData(cdsMain,'客户名称',CMc);
end;

procedure TFrmFPOutEdt.BoxKHJCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  CJc,CMc: String;
Begin
  CJc := VariantAsString(DisplayValue);
  if CJc='' then Exit;
  SampleData(cdsMain,'客户简称',CJc);
  CMc := GetFldValue('客户表','客户名称','客户简称='+addYH(CJc));
  if CMc<>'' then SampleData(cdsMain,'客户名称',CMc);
end;

procedure TFrmFPOutEdt.btnaddattachClick(Sender: TObject);
begin
  inherited;
  uAttach.AddAttachFile(lstAttach,'发票记录',OpenNo);
end;

procedure TFrmFPOutEdt.btndelattachClick(Sender: TObject);
begin
  inherited;
  uAttach.DelAttachFile(lstAttach,'发票记录',OpenNo);
end;

procedure TFrmFPOutEdt.btndownattachClick(Sender: TObject);
begin
  inherited;
  uAttach.DownAttachFile(lstAttach,'发票记录',OpenNo,False);
end;

procedure TFrmFPOutEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  uAttach.FreshAttachList(lstAttach,'核价单明细',OpenNo);
end;

procedure TFrmFPOutEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'制单日期',Date,True);
  SampleData(cdsMain,'开票日期',Date,True);
  SampleData(cdsMain,'税率',16,0);
end;

procedure TFrmFPOutEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmFPOutEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='发票记录';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='流水号';  //主表主键字段名
end;

procedure TFrmFPOutEdt.lstAttachDblClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  sFile := uAttach.DownAttachFile(lstAttach,'发票记录',OpenNo,True);
  LockWindowUpdate(Self.Handle);
  try
    shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
  finally
    LockWindowUpdate(0);
  end;
  Self.Refresh;
end;

procedure TFrmFPOutEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxJBR.Properties.Items, '用户表', '姓名');
  FreshComboBox(BoxJBR.Properties.Items, '发票记录', '收票人');
end;

end.
