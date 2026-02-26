unit GZL_TJ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxCheckBox, Buttons,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, cxCurrencyEdit, DateUtils;

type
  TFrmGZLTJ = class(TForm)
    AutoPanel1: TAutoPanel;
    MainLbl: TLabel;
    AutoPanel2: TAutoPanel;
    Label2: TLabel;
    cxDateEdit1: TcxDateEdit;
    Label3: TLabel;
    cxDateEdit2: TcxDateEdit;
    Label4: TLabel;
    BmChk: TcxCheckBox;
    UserChk: TcxCheckBox;
    ItemChk: TcxCheckBox;
    Bevel1: TBevel;
    SeeBtn: TSpeedButton;
    PrnBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxMenu1: TcxGridPopupMenu;
    GZLTJ: TADOQuery;
    GZLTJs: TDataSource;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1TJXM: TcxGridDBColumn;
    View1ZDS: TcxGridDBColumn;
    OpenTimer1: TTimer;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure OpenTimer1Timer(Sender: TObject);
    procedure PrnBtnClick(Sender: TObject);
    procedure BmChkClick(Sender: TObject);
    procedure UserChkClick(Sender: TObject);
    procedure ItemChkClick(Sender: TObject);
  private
    { Private declarations }
    procedure OpenData;
  public
    { Public declarations }
  end;

var
  FrmGZLTJ: TFrmGZLTJ;

implementation

uses MyPublic, Sv_Data, Values, PrintGrid;

{$R *.dfm}

procedure TFrmGZLTJ.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle=fsMdiChild then Action:=caFree;
  View1.CustSaveToIni();
  View1BMMC.Visible:=BmChk.Checked;
  View1YWYMC.Visible:=UserChk.Checked;
  View1TJXM.Visible:=ItemChk.Checked;
end;

procedure TFrmGZLTJ.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmGZLTJ.FormCreate(Sender: TObject);
begin
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  cxDateEdit2.Date:=YearEndDay(Date);
  View1.CustRestoreFromIni();
end;

procedure TFrmGZLTJ.OpenData;
var
  KeyFlds:string;
begin
  KeyFlds:='';
  if BmChk.Checked then begin
    if KeyFlds<>'' then KeyFlds:=KeyFlds+',';
    KeyFlds:=KeyFlds+'部门名称';
  end;
  if UserChk.Checked then begin
    if KeyFlds<>'' then KeyFlds:=KeyFlds+',';
    KeyFlds:=KeyFlds+'业务员名称';
  end;
  if ItemChk.Checked then begin
    if KeyFlds<>'' then KeyFlds:=KeyFlds+',';
    KeyFlds:=KeyFlds+'统计项目';
  end;
  if KeyFlds='' then begin
    UserChk.Checked:=True;
    if KeyFlds<>'' then KeyFlds:=KeyFlds+',';
    KeyFlds:=KeyFlds+'业务员名称';
  end;
  if GZLTJ.Active then GZLTJ.Close;
  GZLTJ.SQL.Clear;
  GZLTJ.SQL.Text:='Select '+KeyFlds+',Count(项目编号) as 制单数 from 工作量统计表';
  GZLTJ.SQL.Add('Where (1=1)');
  if YearOf(cxDateEdit1.Date)>1910 then begin
    GZLTJ.SQL.Add(' and convert(varchar(8),日期,112)>='+addYH(cxDateEdit1.Date));
  end;
  if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
    GZLTJ.SQL.Add(' and convert(varchar(8),日期,112)<='+addYH(cxDateEdit2.Date));
  end;
  GZLTJ.SQL.Add('Group by '+KeyFlds);
  GZLTJ.SQL.Add('Order by '+KeyFlds);
  try
    View1.ClearDataSetFilterandOrder;
    SeeBtn.Enabled:=False;
    try
      GZLTJ.Open;
    except
      ShowADOCError();
    end;
  finally
    SeeBtn.Enabled:=True;
  end;
end;

procedure TFrmGZLTJ.SeeBtnClick(Sender: TObject);
begin
  OpenData;
end;

procedure TFrmGZLTJ.OpenTimer1Timer(Sender: TObject);
begin
  OpenTimer1.Enabled:=False;
  OpenData;
end;

procedure TFrmGZLTJ.PrnBtnClick(Sender: TObject);
var
  aMainTitle,aSubTitle:string;
begin
  aMainTitle:=MainLbl.Caption;
  aSubTitle:='统计日期:'+DateToStr(cxDateEdit1.Date)+' -> '+DateToStr(cxDateEdit2.Date);
  aSubTitle:=aSubTitle+'      打印日期:'+DateToStr(Date);
  PrintGridView(View1,nil,aMainTitle,aSubTitle);
end;

procedure TFrmGZLTJ.BmChkClick(Sender: TObject);
begin
  View1BMMC.Visible:=BmChk.Checked;
  OpenData;
end;

procedure TFrmGZLTJ.UserChkClick(Sender: TObject);
begin
  View1YWYMC.Visible:=UserChk.Checked;
  OpenData;
end;

procedure TFrmGZLTJ.ItemChkClick(Sender: TObject);
begin
  View1TJXM.Visible:=ItemChk.Checked;
  OpenData;
end;

end.
