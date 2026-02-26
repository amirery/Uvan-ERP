unit YPKfd_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, ComCtrls,
  cxGridCustomPopupMenu, cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxListView,
  StdCtrls, AutoGrpBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, Buttons,
  cxMaskEdit, cxButtonEdit, cxContainer, cxLabel, AutoPnl, Sign_RSFrame, TypePublic,
  cxDBEdit, cxDropDownEdit, cxCalendar, cxImage, cxCheckBox, ActnList, StdActns,
  cxGridBandedTableView, cxGridDBBandedTableView, cxMemo;

type
  TFrmYPKfdEdt = class(TFrmBaseDtlEdt)
    lbl1: TLabel;
    BoxRQ: TcxDBDateEdit;
    lbl2: TLabel;
    BoxPMDesp: TcxDBTextEdit;
    View1YWY: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1PIC: TcxGridDBColumn;
    View1CZ: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1GY: TcxGridDBColumn;
    View1PBJG: TcxGridDBColumn;
    View1QDL: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1WCSJ: TcxGridDBColumn;
    View1XYMS: TcxGridDBColumn;
    View1ZBF: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    BoxisWC: TcxDBCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1GCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsDtlBeforeInsert(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    cdsTemp:TADOQuery;
  public
    { Public declarations }
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
  end;

var
  FrmYPKfdEdt: TFrmYPKfdEdt;

procedure OpenYPKFD(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);

implementation

uses
  Sv_Data, MyPublic, Values, SelClient, Set_Color;

{$R *.dfm}

procedure OpenYPKFD(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);
begin
  FrmYPKfdEdt := TFrmYPKfdEdt.Create(Application.MainForm);
  FrmYPKfdEdt.OpenNo := sOpenNO;
  FrmYPKfdEdt.BllState := aBllState;
  FrmYPKfdEdt.LinkTbl := ALinkTbl;
  FrmYPKfdEdt.ExTaskID:=sExTaskID;
  FrmYPKfdEdt.SignLv := vSignLv;
  ShowMdiForm(FrmYPKfdEdt, Application.MainForm);
end;

procedure TFrmYPKfdEdt.cdsDtlBeforeInsert(DataSet: TDataSet);
var
  LXH:string;
begin
  inherited;
  if assigned(cdsTemp)=False then cdsTemp:=CreateAdoQ();
  cdsTemp.Clone(cdsDtl);
  LXH := GetSS(cdsDtl,'序号');
  if LXH='' then Exit;
  if cdsTemp.Locate('序号',LXH,[])=False then cdsTemp.First;
end;

procedure TFrmYPKfdEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  if assigned(cdsTemp)=False then Exit;
  CopyRecord(cdsTemp,cdsDtl,'序号,产品规格,坯布价格,起订量,工厂简称,打样制版费');
end;

procedure TFrmYPKfdEdt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then SaveBtn.Click;
  inherited;
end;

procedure TFrmYPKfdEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '样品开发单'; //主表名
  DtlTbl := '样品开发单明细';  //明细表名
  KeyFld := '开发单号';  //主表主键字段名
end;

procedure TFrmYPKfdEdt.FormDestroy(Sender: TObject);
begin
  if assigned(cdsTemp) then FreeAndNil(cdstemp);
  inherited;
end;

procedure TFrmYPKfdEdt.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  if (SignLv>0) and (GetSS(cdsMain,'签审状态')<>'已通过') then begin
    BllState := btForceEdit;
    FreshExamineInfo(0);   //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
    ReadOnly := False;
    BoxisWC.Enabled := True;
    BoxisWC.Style.Font.Color := clBlue;
    BoxisWC.Properties.ReadOnly := False;
    BoxisWC.Cursor := crHandPoint;
    PnlQs.Visible := True;
  end;
end;

procedure TFrmYPKfdEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(View1YWY,'用户表','姓名');
end;

procedure TFrmYPKfdEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmYPKfdEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmYPKfdEdt.View1GCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Jc:string;
begin
  inherited;
  Jc := MySelClient('客户简称',2);
  if Jc='' then Exit;
  SampleData(cdsDtl,'工厂简称',JC);
end;

end.
