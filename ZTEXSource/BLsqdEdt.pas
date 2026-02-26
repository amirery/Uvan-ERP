unit BLsqdEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel, AutoPnl, Sign_RSFrame, TypePublic, cxDropDownEdit, cxCalendar, cxDBEdit, ComCtrls,
  cxListView, AutoGrpBox, ActnList, StdActns;

type
  TFrmBLsqbEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    BoxRQ: TcxDBDateEdit;
    Label4: TLabel;
    BoxPMJX: TcxDBTextEdit;
    View1SJ: TcxGridDBColumn;
    View1MLMC: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1ZJ: TcxGridDBColumn;
    View1TSGY: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1JQ: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    Label3: TLabel;
    BoxYWY: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure btnAttClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cxListView1DblClick(Sender: TObject);
    procedure QSBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBLsqbEdt: TFrmBLsqbEdt;

Procedure OpenBLsqbEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=1);

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

Procedure OpenBLsqbEdt(sOpenNo: String; ALinkTbl: TDataSet = nil; aBllState: TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=1);
Begin
  FrmBLsqbEdt := TFrmBLsqbEdt.Create(Application.MainForm);
  FrmBLsqbEdt.OpenNo   := sOpenNo;
  FrmBLsqbEdt.BllState := aBllState;
  FrmBLsqbEdt.LinkTbl  := ALinkTbl;
  FrmBLsqbEdt.ExTaskID:=sExTaskID;
  FrmBLsqbEdt.SignLv   := vSignLv;
  ShowMdiForm(FrmBLsqbEdt, Application.MainForm);
End;

procedure TFrmBLsqbEdt.btn1Click(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmBLsqbEdt.btn2Click(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmBLsqbEdt.btn3Click(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmBLsqbEdt.btnAttClick(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmBLsqbEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'日期',Now,True);
  SampleData(cdsMain,'业务员',PuserName);
end;

procedure TFrmBLsqbEdt.cxListView1DblClick(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmBLsqbEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '备料申请表';  //主表名
  DtlTbl := '备料申请表明细';  //明细表名
  KeyFld := '备料申请号';  //主表主键字段名
end;

procedure TFrmBLsqbEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxYWY,'用户表','姓名');
end;

procedure TFrmBLsqbEdt.PrintBtnClick(Sender: TObject);
begin
  if cdsDtl.RecordCount=0 then begin
    cdsDtl.Append;
    SampleData(cdsDtl,'面料名称',cdsMain,'品名简述');
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    if Modi then SaveBtn.Click;
  end else
  if (cdsDtl.RecordCount=1) and (GetSS(cdsDtl,'面料名称')='') then begin
    SampleData(cdsDtl,'面料名称',cdsMain,'品名简述');
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    if Modi then SaveBtn.Click;
  end;
  inherited;

end;

procedure TFrmBLsqbEdt.QSBtnClick(Sender: TObject);
var
  QSZT,QMFld:String;
begin
  inherited;
  QSZT := GetSS(cdsMain,'签审状态');
  if SameText('审批中',QSZT) OR SameText('已通过',QSZT) then BEGIN
    if SignLv<=1 then QMFld := '业务主管签名'
    else if SignLv=2 then QMFld := '供应部签名'
    else QMFld := '总经理签名';

    DSQL.Text := Format('UPDATE 备料申请表 SET %s=''%s'' WHERE 备料申请号=''%s'' ',[QMFld,PUserName,OpenNo]);

    RunSQL(DSQL);

    SampleData(cdsMain,QMFld,PuserName);
    Modi := False;
  End;
end;

end.
