unit YHZ_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDropDownEdit, cxDBEdit, cxCalendar, cxCurrencyEdit, TypePublic, Sign_RSFrame;

type
  TFrmYHZEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BoxZDRQ: TcxDBDateEdit;
    BoxYeaMon: TcxDBTextEdit;
    BoxGSMC: TcxDBComboBox;
    View1RQ: TcxGridDBColumn;
    View1PZBH: TcxGridDBColumn;
    View1SXZY: TcxGridDBColumn;
    View1SR: TcxGridDBColumn;
    View1ZC: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    LblQCYE: TLabel;
    BoxQCYE: TcxCurrencyEdit;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure LblQCYEClick(Sender: TObject);
    procedure BoxQCYEDblClick(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure BoxYeaMonPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxGSMCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxZDRQPropertiesCloseUp(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cdsDtlAfterPost(DataSet: TDataSet);
    procedure CutRecBtnClick(Sender: TObject);
    procedure PasteRecBtnClick(Sender: TObject);
    procedure InsertRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
    SumSR,SumZC:Double;
    isReCalcYeing:Boolean;
    TblYEB:string;    //余额表
    function CanEditQCYE(GS,Mon:string):Boolean;  //是否可以修改当前月份的期初余额
    procedure FreshQCYE(GS,Mon:string);  //刷新期初余额
    procedure ReCalcYE;  //重新刷新余额数据
  public
    { Public declarations }
    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务
  end;

var
  FrmYHZEdt: TFrmYHZEdt;

procedure OpenYHZEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses MyPublic, Sv_Data, Values, QCYE_Init;

{$R *.dfm}

procedure OpenYHZEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmYHZEdt := TFrmYHZEdt.Create(Application.MainForm);
  FrmYHZEdt.OpenNo := sOpenNO;
  FrmYHZEdt.BllState := aBllState;
  FrmYHZEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmYHZEdt, Application.MainForm);
end;

procedure TFrmYHZEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='银行账主表';  //主表名
  DtlTbl:='银行账明细';  //明细表名
  KeyFld:='对账单号';  //主表主键字段名
  TblYEB := '银行账余额表';  //余额表
end;

procedure TFrmYHZEdt.FreshQCYE(GS, Mon: string);  //刷新期初余额
var
  Qry:TADOQuery;
  QCYE:Double;
begin
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 期初余额 From '+ TblYEB);
    Qry.SQL.add('Where 公司='+addYH(GS));
    Qry.SQL.add('  and 年月='+addYH(Mon));
    Qry.Open;
    QCYE := GetFF(Qry,'期初余额');
    BoxQCYE.Value := QCYE;
    Qry.Close;                              
  Finally
    Qry.Free;
  End;

end;

procedure TFrmYHZEdt.InsertRecBtnClick(Sender: TObject);
begin
  isReCalcYeing:=True;
  try
    inherited;
  finally
    isReCalcYeing := False;
    ReCalcYE;  //重新刷新余额数据
  end;
end;

procedure TFrmYHZEdt.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  ReCalcYE;  //重新刷新余额数据
end;

procedure TFrmYHZEdt.cdsMainAfterOpen(DataSet: TDataSet);
var
  GS, Mon: string;
begin
  inherited;
  Mon := GetSS(cdsMain,'年月');
  Gs := GetSS(cdsMain,'公司');
  FreshQCYE(GS, Mon);  //刷新期初余额
end;

procedure TFrmYHZEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'制单日期',Date);
  SampleData(cdsMain,'年月',FormatDateTime('yyyymm',Date));
//  SampleData(cdsMain,'公司',GetDefaGsmc(True,'简称'));
end;

procedure TFrmYHZEdt.CutRecBtnClick(Sender: TObject);
begin
  isReCalcYeing:=True;
  try
    inherited;
  finally
    isReCalcYeing := False;
    ReCalcYE;  //重新刷新余额数据
  end;
end;

procedure TFrmYHZEdt.DelRecBtnClick(Sender: TObject);
begin
  isReCalcYeing:=True;
  try
    inherited;
  finally
    isReCalcYeing := False;
    ReCalcYE;  //重新刷新余额数据
  end;
end;

procedure TFrmYHZEdt.DnRecBtnClick(Sender: TObject);
begin
  isReCalcYeing:=True;
  try
    inherited;
  finally
    isReCalcYeing := False;
    ReCalcYE;  //重新刷新余额数据
  end;
end;

procedure TFrmYHZEdt.BeforeReWriteDtlKey;
begin
  inherited;
  isReCalcYeing := True;  //正在刷新余额中,避免死循环
  SumSR:=0;
  SumZC:=0;
end;

procedure TFrmYHZEdt.OnReWriteDtlKey;
var
  Mon,GS:string;
begin
  inherited;
  GS := GetSS(cdsMain,'公司');
  Mon := GetSS(cdsMain,'年月');
  SampleData(cdsDtl,'公司',GS);
  SampleData(cdsDtl,'年月',Mon);
  SumSR:=SumSR + GetFF(cdsDtl,'收入');
  SumZC:=SumZC + GetFF(cdsDtl,'支出');
end;

procedure TFrmYHZEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxGSMC.Properties.Items,'F_开户银行','银行简称');
end;

procedure TFrmYHZEdt.PasteRecBtnClick(Sender: TObject);
begin
  isReCalcYeing:=True;
  try
    inherited;
  finally
    isReCalcYeing := False;
    ReCalcYE;  //重新刷新余额数据
  end;
end;

procedure TFrmYHZEdt.AfterReWriteDtlKey;
begin
  inherited;
  SampleData(cdsMain,'收入总金额',SumSR);
  SampleData(cdsMain,'支出总金额',SumZC);
  isReCalcYeing := False;  //正在刷新余额中,避免死循环
end;

procedure TFrmYHZEdt.BoxGSMCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  GS, Mon: string;
begin
  inherited;
  Mon := GetSS(cdsMain,'年月');
  Gs := VarToStrDef(DisplayValue,'');
  FreshQCYE(GS, Mon);  //刷新期初余额
end;

procedure TFrmYHZEdt.BoxQCYEDblClick(Sender: TObject);
begin
  inherited;
  LblQCYE.OnClick(LblQCYE);
end;

procedure TFrmYHZEdt.BoxYeaMonPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  GS, Mon: string;
begin
  inherited;
  Mon := VarToStrDef(DisplayValue,'');
  Gs := GetSS(cdsMain,'公司');
  FreshQCYE(GS, Mon);  //刷新期初余额
end;

procedure TFrmYHZEdt.BoxZDRQPropertiesCloseUp(Sender: TObject);
var
  GS, Mon: string;
begin
  inherited;
  Mon := FormatDateTime('yyyymm',BoxZDRQ.Date);
  SampleData(cdsMain,'年月',Mon);
  Gs := GetSS(cdsMain,'公司');
  FreshQCYE(GS, Mon);  //刷新期初余额
end;

function TFrmYHZEdt.CanEditQCYE(GS,Mon: string): Boolean;//是否可以修改当前月份的期初余额
var
  Qry:TADOQuery;
  CanEdt:Boolean;
  sMon:string;
  isJZ:Boolean;
begin
  CanEdt := True;
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select MAX(年月) as 年月 From '+ TblYEB);
    Qry.SQL.add('Where 公司='+addYH(GS));
    Qry.SQL.add('  and 年月<'+addYH(Mon));
    Qry.Open;
    sMon := GetSS(Qry,'年月');
    If sMon<>'' then begin
      CanEdt := False;
      MessageError('已经存在"'+sMon+'"的期初数据,不能再修改期初余额');
    end;
    if CanEdt then begin
      if Qry.Active then Qry.Close;
      Qry.SQL.Clear;
      Qry.SQL.add('Select 公司,年月,结账 From '+ TblYEB);
      Qry.SQL.add('Where 公司='+addYH(GS));
      Qry.SQL.add('  and 年月='+addYH(Mon));
      Qry.Open;
      isJZ := GetBB(Qry,'结账');
      if isJz=True then begin
        CanEdt := False;
        MessageError('"'+sMon+'"已经结账,不能再修改期初余额');
      end;
      Qry.Close;
    end;
    Result := CanEdt;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmYHZEdt.LblQCYEClick(Sender: TObject);
var
  Mon,Gs,sYe:string;
begin
  inherited;
  Mon := GetSS(cdsMain,'年月');
  Gs := GetSS(cdsMain,'公司');

  if Mon='' then begin
    MessageError('请先输入会计年月');
    Exit;
  end;
  if (Copy(Mon,1,2)<>'20') or (Length(Mon)<>6) then begin
    MessageError('会计年月输入格式错误,正确格式应该如"'+FormatDateTime('yyyymm',Date)+'",长度为6个数字.');
    Exit;
  end;
  if Gs='' then begin
    MessageError('请先输入所属公司');
    Exit;
  end;
  if CanEditQCYE(Gs,Mon)=False then Exit;

  sYe := FormatFloat('0.00',BoxQCYE.Value);

  if GetInitQC(Gs,Mon,sYe)=False then Exit;
  InitQcYE(TblYEB,Gs,Mon,sYe);

  BoxQCYE.Value := StrToFloatDef(sYe,0.00);
  ReCalcYE;  //重新刷新余额数据
end;

procedure TFrmYHZEdt.ReCalcYE;  //重新刷新余额数据
var
  Ye,Sr,Zc:Double;
  Mark:TBookmark;
begin
  if isReCalcYeing=True then Exit;
  if cdsDtl.RecordCount=0 then Exit;
  isReCalcYeing := True;  //正在刷新余额中,避免死循环
  try
    Ye := BoxQCYE.Value;
    Mark := cdsDtl.GetBookmark;
    View1.BeginUpdate;
    try
      cdsDtl.First;
      while not cdsDtl.Eof do begin
        Sr := GetFF(cdsDtl,'收入');
        Zc := GetFF(cdsDtl,'支出');
        Ye := Ye + Sr - Zc ;
        SampleData(cdsDtl,'余额',Ye);
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
        cdsDtl.Next;
      end;
      cdsDtl.GotoBookmark(Mark);
    finally
      View1.EndUpdate;
      cdsDtl.FreeBookmark(Mark);
    end;
  finally
    isReCalcYeing := False;
  end;
end;

procedure TFrmYHZEdt.UpRecBtnClick(Sender: TObject);
begin
  isReCalcYeing:=True;
  try
    inherited;
  finally
    isReCalcYeing := False;
    ReCalcYE;  //重新刷新余额数据
  end;
end;

procedure TFrmYHZEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsDtl.Active=False then Exit;
  if Assigned(AFocusedItem)=False then Exit;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

end.
