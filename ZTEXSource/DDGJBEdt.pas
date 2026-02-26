unit DDGJBEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDBEdit, cxDropDownEdit, cxCalendar, TypePublic, cxCurrencyEdit, Sign_RSFrame, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmDDGJBEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1GJ: TcxGridDBColumn;
    Label4: TLabel;
    DDHBox: TcxDBButtonEdit;
    View1TJPM: TcxGridDBColumn;
    View1SGXH: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPMCPropertiesCloseUp(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    FSgxhList:TStrings;   //手工序号列表
    procedure ValidCPMC(CPMC:String);
  public
    { Public declarations }
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务
  end;

var
  FrmDDGJBEdt: TFrmDDGJBEdt;

procedure OpenDDGJBEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses Sv_Data, MyPublic, Values, DsetOpr, Product_New, Set_MustInput, Sel_Tbl, Sel_DDH;

{$R *.dfm}

procedure OpenDDGJBEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmDDGJBEdt := TFrmDDGJBEdt.Create(Application.MainForm);
  FrmDDGJBEdt.OpenNo := sOpenNO;
  FrmDDGJBEdt.BllState := aBllState;
  FrmDDGJBEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmDDGJBEdt, Application.MainForm);
end;

procedure TFrmDDGJBEdt.AfterReWriteDtlKey;
begin
  inherited;

end;

procedure TFrmDDGJBEdt.AppRecBtnClick(Sender: TObject);
var
  CanPaste:Boolean;
begin
//  inherited;
  CanPaste := False;
  if View1.Controller.SelectedRowCount>0 then begin
    CanPaste := True;
    CopyDtlRecord(View1);
  end;
  if cdsDtl.Active then cdsDtl.Append;
  if CanPaste then PasteDtlRecord(View1,True);
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmDDGJBEdt.BeforeReWriteDtlKey;
begin
  if Assigned(FSgxhList)=False then FSgxhList := TStringList.Create;
  FSgxhList.Clear;
  inherited;
end;

procedure TFrmDDGJBEdt.cdsDtlNewRecord(DataSet: TDataSet);
var
  sXH:string;
begin
  inherited;
  sXH := GetNextXHNo(DataSet,4,'手工序号');
  DsetOpr.SampleData(cdsDtl,'手工序号',sXH);
end;

procedure TFrmDDGJBEdt.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'最新修改日期',Date)
end;

procedure TFrmDDGJBEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  DsetOpr.SampleData(cdsMain,'制单日期',Date);
end;

procedure TFrmDDGJBEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  DsetOpr.SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmDDGJBEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH:=VarToStrDef(DisplayValue,'');
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在!';
    Error := True;
    Exit;
  end;
end;

procedure TFrmDDGJBEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='工价主表';  //主表名
  DtlTbl:='工价明细表';  //明细表名
  KeyFld:='工价单号';  //主表主键字段名
end;

procedure TFrmDDGJBEdt.OnReWriteDtlKey;
var
  sgxh:string;
begin
  inherited;
  sgxh := GetSS(cdsDtl,'手工序号');
  if sgxh='' then begin
    raise Exception.Create('手工序号不能为空!');
    Exit;
  end;
  if FSgxhList.IndexOf(sgxh)<>-1 then begin
    raise Exception.Create('手工序号['+Sgxh+']重复,请调整!');
    Exit;
  end;
  FSgxhList.Add(sgxh);
end;

procedure TFrmDDGJBEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_车间工序','工序名称','','工序编号');
  FreshComboBox(TcxComboBoxProperties(View1CPGG.Properties).Items,'F_产品规格','产品规格','规格大类='+addYH('成品规格') );
  FreshComboBox(DDHBox.Properties.LookupItems,'订单号表','订单号');
  FreshComboBox(TcxComboBoxProperties(View1CPMC.Properties).Items,'F_产品名称','产品名称','产品名称>''''','序号');
end;

procedure TFrmDDGJBEdt.ValidCPMC(CPMC: String);
var
  TJPM:string;
begin
  inherited;
  TJPM := GetFldValue('F_产品名称','统计品名','产品名称='+addYH(CPMC));
  DsetOpr.SampleData(cdsDtl,'产品名称',CPMC);
  DsetOpr.SampleData(cdsDtl,'统计品名',TJPM);
end;

procedure TFrmDDGJBEdt.View1CPMCPropertiesCloseUp(Sender: TObject);
var
  CPMC,vCPMC:string;
begin
  inherited;
  CPMC := (Sender as TcxCustomTextEdit).Text;
  vCPMC := GetSS(cdsDtl,'产品名称');
  if SameText(CPMC,vCPMC)=False then begin
    ValidCPMC(CPMC);
  end;
end;

procedure TFrmDDGJBEdt.View1CPMCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  CPMC,TJPM:string;
begin
  inherited;
  CPMC := VarToStrDef(DisplayValue,'');
  if Pos('外发',CPMC)>0 then begin
    MessageConfirmation('警告:产品名称中不能出现"外发"字样!');
    CPMC := StringReplace(CPMC,'外发','',[rfReplaceAll]);
    DisplayValue := CPMC;
  end;
  ValidCPMC(CPMC);
end;

end.
