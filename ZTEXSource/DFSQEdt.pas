unit DFSQEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics, cxMemo,
  cxDBEdit, cxDropDownEdit, TypePublic, cxCalendar, cxCheckBox, Sign_RSFrame;

type
  TFrmDFSQ = class(TFrmBaseEdt)
    lbl1: TLabel;
    PnlMain: TAutoPanel;
    lbl2: TLabel;
    BoxSQRQ: TcxDBDateEdit;
    BoxFPH: TcxDBButtonEdit;
    Label6: TLabel;
    BoxYWY: TcxDBComboBox;
    Label7: TLabel;
    BoxKHJC: TcxDBTextEdit;
    Label2: TLabel;
    BoxCQ: TcxDBDateEdit;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    Label8: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label9: TLabel;
    cxDBMemo2: TcxDBMemo;
    Label10: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label11: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxFPHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsMainNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    procedure ValidFPH(FPH: string);
  public
    { Public declarations }
  end;

var
  FrmDFSQ: TFrmDFSQ;

Procedure OpenDFSQ(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);


implementation

uses MyPublic, Sv_Data, uOpenBill, Values;

{$R *.dfm}

Procedure OpenDFSQ(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);
begin
  FrmDFSQ := TFrmDFSQ.Create(Application);
  with FrmDFSQ do begin
    OpenNo := aOpenNO;
    BllState := aBllState;
    LinkTbl := aLinkTbl;
    if MdiChild then begin
      ShowMdiForm(FrmDFSQ);
    end
    else begin
      ShowModal;
      Free;
    end;
  end;
end;


procedure TFrmDFSQ.BoxFPHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  OpenIvc: String;
Begin
  OpenIvc := Trim(SelBillDlg); //打开的单证号
  If OpenIVC = '' Then Exit;
  SampleData(cdsMain,'发票号',OpenIvc);
  ValidFPH(OpenIvc);
end;

procedure TFrmDFSQ.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'申请日期',Now,True);
end;

procedure TFrmDFSQ.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='电放申请表';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='uuid';  //主表主键字段名
end;

procedure TFrmDFSQ.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxYWY.Properties.Items, '用户表', '姓名');
end;

procedure TFrmDFSQ.ValidFPH(FPH: string);
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select 客户编号,客户简称,客户名称,业务员名称 as 业务员,币制,b.总金额,a.品名简述,b.总数量,a.复合数量单位 ');
    Qry.SQL.Add(' From 信用证条款 a ');
    Qry.SQL.Add(' Left join 统计资料 b on a.发票号=b.发票号 ');
    Qry.SQL.Add(' Where a.发票号='+AddYH(FPH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(cdsMain,'客户编号',Qry,'客户编号');
      SampleData(cdsMain,'客户简称',Qry,'客户简称');
      SampleData(cdsMain,'客户名称',Qry,'客户名称');
      SampleData(cdsMain,'业务员',Qry,'业务员');
      SampleData(cdsMain,'发票金额',GetSS(Qry,'币制')+ FormatFloat(',0.00',GetFF(Qry,'总金额')));
      SampleData(cdsMain,'产品名称',Qry,'品名简述');
      SampleData(cdsMain,'订单数量',Qry,GetSS(Qry,'总数量')+GetSS(Qry,'复合数量单位'));
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.
