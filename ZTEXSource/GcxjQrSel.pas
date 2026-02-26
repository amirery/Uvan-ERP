unit GcxjQrSel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, Buttons, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, cxDropDownEdit, cxCalendar, DateUtils,
  cxBlobEdit, cxCheckBox, cxCurrencyEdit;

type
  TfrmXjQRSel = class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    CPGGbox: TcxButtonEdit;
    seeBtn: TBitBtn;
    OkBtn: TBitBtn;
    exitBtn: TBitBtn;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    GcDjHis: TADOQuery;
    GcDjHiss: TDataSource;
    MsgPnl: TAutoPanel;
    View1XJDH: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1KHXJDH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1GCXJ: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    View1SFXC: TcxGridDBColumn;
    View1KHXJID: TcxGridDBColumn;
    View1QR: TcxGridDBColumn;
    View1GCXJID: TcxGridDBColumn;
    View1XJRQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1ZXQDL: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1GCMC: TcxGridDBColumn;
    Label2: TLabel;
    Label3: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label4: TLabel;
    cxDateEdit2: TcxDateEdit;
    Timer1: TTimer;
    View1CGDJ: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure CPGGboxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure seeBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure ShowMsgPnl;
    procedure HideMsgPnl;
    procedure OpenSeeData;   //打开待查询的数据
  public
    { Public declarations }
    sDefCPGG:string;   //默认的产品规格
    sAid,skhxjID,sGcXJ,sGcXjdh,sJhSJ,sMemo,sGcbh,sGcJc,sGcMc:string;
  end;

function GetGcxjQrSel(DefCPGG:string;var Aid,khxjID,GcXJ,GcXjdh,JhSJ,Memo,Gcbh,GcJc,GcMc:string):Boolean;

var
  frmXjQRSel: TfrmXjQRSel;

implementation

uses MyPublic, Sv_Data, Values, SelectView;

{$R *.dfm}

function GetGcxjQrSel(DefCPGG:string;var Aid,khxjID,GcXJ,GcXjdh,JhSJ,Memo,Gcbh,GcJc,GcMc:string):Boolean;
begin
  with TfrmXjQRSel.Create(Application) do begin
    sDefCPGG:=DefCPGG;
    Result:=ShowModal=mrOk;
    if Result then begin
      Aid:=sAid;
      khxjID:=skhxjID;
      GcXJ:=sGcXJ;
      GcXjdh:=sGcXjdh;
      JhSJ:=sJhSJ;
      Memo:=sMemo;
      Gcbh:=sGcbh;
      GcJc:=sGcJc;
      GcMc:=sGcMc;
    end;
    Free;
  end;

end;

procedure TfrmXjQRSel.ShowMsgPnl;
begin
  MsgPnl.Left:=(Width-MsgPnl.Width) div 2;
  MsgPnl.Top:=(Height-MsgPnl.Height) div 2;
  MsgPnl.Visible:=True;
  MsgPnl.BringToFront;
end;

procedure TfrmXjQRSel.HideMsgPnl;
begin
  MsgPnl.Visible:=False;
  MsgPnl.SendToBack;
end;

procedure TfrmXjQRSel.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date := Date ;
end;

procedure TfrmXjQRSel.OpenSeeData;   //打开待查询的数据
var
  Txt:string;
begin
  Txt:=Trim(CPGGbox.Text);
  if GcDjHis.Active then GcDjHis.Close;
  GcDjHis.SQL.Clear;
  with GcDjHis.SQL do begin
    Text:=' Select a.询价单号,b.询价日期,b.客户简称 as 工厂简称,b.客户名称 as 工厂名称,序号,';
    Add('a.客户询价单号,产品名称,产品规格,产品单价,工厂询价,0 as 采购单价,');
    Add('产品数量,金额,a.备注,是否询厂,客户询价ID,确认,工厂询价ID,最小起订量,交货时间,a.ID');
    Add(' From 工厂询价单明细 a,工厂询价单 b ');
    Add(' where a.询价单号=b.询价单号 ');
    if YearOf(cxDateEdit1.Date)>1920 then begin
      Add(' and (convert(varchar(8),b.询价日期,112)>='+addYH(cxDateEdit1.Date)+')');
    end;
    if (YearOf(cxDateEdit2.Date)>1920) and (cxDateEdit2.Date<>Date) then begin
      Add(' and (convert(varchar(8),b.询价日期,112)<='+addYH(cxDateEdit2.Date)+')');
    end;
    if Txt<>'' then begin
      Add(' and 产品规格 like ''%'+Txt+'%''');
    end;

    Add('');
    Add('UNION ALL');
    Add('');

    Add(' Select ''采-''+ a.合同编号 as 询价单号,b.签订时间 as 询价日期,b.客户简称 as 工厂简称,b.客户名称 as 工厂名称,序号,');
    Add(' '''' as 客户询价单号,产品名称,产品规格,外销单价 as 产品单价,0 as 工厂询价,');
    Add('单价 as 采购单价,数量 as 产品数量,金额,a.备注,1 as 是否询厂,');
    Add(' 0 as 客户询价ID,1 as 确认,0 as 工厂询价ID,0 as 最小起订量,a.交货时间,a.ID');
    Add(' From 购销合同明细 a,购销合同 b ');
    Add(' where a.合同编号=b.合同编号 ');
    if YearOf(cxDateEdit1.Date)>1920 then begin
      Add(' and (convert(varchar(8),b.签订时间,112)>='+addYH(cxDateEdit1.Date)+')');
    end;
    if (YearOf(cxDateEdit2.Date)>1920) and (cxDateEdit2.Date<>Date) then begin
      Add(' and (convert(varchar(8),b.签订时间,112)<='+addYH(cxDateEdit2.Date)+')');
    end;
    if Txt<>'' then begin
      Add(' and 产品规格 like ''%'+Txt+'%''');
    end;
  end;

  try
    ShowMsgPnl;
    try
      GcDjHis.Open;
    except
      CopyTo(GcDjHis.SQL.Text);
      ShowADOCError;
    end;
  finally
    HideMsgPnl;
  end;
end;

procedure TfrmXjQRSel.FormShow(Sender: TObject);
begin
  CPGGbox.Text:=sDefCPGG;
  View1.CustRestoreFromIni();
end;

procedure TfrmXjQRSel.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  OpenSeeData;
end;

procedure TfrmXjQRSel.exitBtnClick(Sender: TObject);
begin
  ModalResult:=mrCancel;
end;

procedure TfrmXjQRSel.OkBtnClick(Sender: TObject);
begin
  if GcDjHis.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then begin
    ShowMessage('请先选择一条记录!');
    Exit;
  end;
  saId:= IntToStr(GcDjHis.FieldByName('ID').asInteger);
  skhxjID:=IntToStr(GcDjHis.FieldByName('客户询价ID').asInteger);
  sGcXJ:=FloatToStr(GcDjHis.FieldByName('工厂询价').AsFloat);
  if strtofloatDef(sGcXj,0)=0 then begin
    sGcXJ:=FloatToStr(GcDjHis.FieldByName('采购单价').AsFloat);
  end;
  sGcXjdh:=Trim(GcDjHis.FieldByName('询价单号').AsString);
  sJhSJ:=Trim(GcDjHis.FieldByName('交货时间').AsString);
  sMemo:=Trim(GcDjHis.FieldByName('备注').AsString);
  sGcJc:=Trim(GcDjHis.FieldByName('工厂简称').AsString);
  sGcMc:=Trim(GcDjHis.FieldByName('工厂名称').AsString);
  sGcbh:=GetFldValue('客户表','客户编号','客户简称='+addYH(sGcJc));
  ModalResult:=mrOk;
end;


procedure TfrmXjQRSel.CPGGboxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Txt:string;
begin
  Txt:=GetValue('工厂询价单明细','distinct cast(产品规格 as varchar(300)) as 产品规格','产品规格');
  if Txt<>'' then begin
    CPGGbox.Text:=Txt;
    OpenSeeData;
  end;
end;

procedure TfrmXjQRSel.seeBtnClick(Sender: TObject);
begin
  OpenSeeData;
end;

procedure TfrmXjQRSel.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

end.
