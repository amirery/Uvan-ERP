unit CK_QCYE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, Buttons, StdCtrls, cxListBox, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, ADODB, cxSplitter, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxButtonEdit;

type
  TFrmCkQcYE = class(TFrmBase)
    pnlTop: TAutoPanel;
    Label1: TLabel;
    Btn1: TSpeedButton;
    BoxMon: TcxComboBox;
    Btn2: TSpeedButton;
    pnlMain: TAutoPanel;
    cxListBox1: TcxListBox;
    Bevel1: TBevel;
    lblTitle: TLabel;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxSplitter1: TcxSplitter;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1CPLX: TcxGridDBColumn;
    View1YEA: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1ZWMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1QCJS: TcxGridDBColumn;
    View1QCSL: TcxGridDBColumn;
    BtnSave: TSpeedButton;
    BtnAdd: TSpeedButton;
    BtnDel: TSpeedButton;
    BtnClose: TSpeedButton;
    OpenTimer: TTimer;
    BtnInit: TSpeedButton;
    procedure BtnCloseClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BtnSaveClick(Sender: TObject);
    procedure BtnAddClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure BtnDelClick(Sender: TObject);
    procedure Btn1Click(Sender: TObject);
    procedure Btn2Click(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cxListBox1Click(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BtnInitClick(Sender: TObject);
    procedure View1CPBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FYeaMon:string;
    FCPLX:string;
    FMODI:Boolean;
    procedure SetYeaMon(const Value:string);
    procedure SetCPLX(const Value:string);
    procedure SetMODI(const Value:Boolean);
    procedure InitYeaMonBox;  //初始化YeaMonBox
    procedure OpenData(sYeaMon:string);   //打开年月的数据
  public
    { Public declarations }
    property YeaMon:string read FYeaMon write SetYeaMon;
    property CPLX:string read FCPLX write SetCPLX;
    property MODI:Boolean read FMODI write SetMODI;
  end;

var
  FrmCkQcYE: TFrmCkQcYE;

Function getPrevMon(thisMon: String): String;  //获取上一个月份
Function getNextMon(thisMon: String): String;  //获取下一个月份
Function hasNextMonKcData(thisMon: String): Boolean;   //本月的下一个月份是否有库存数据
Function hasThisMonKcData(thisMon: String): Boolean;  //检查是否存在本月的库存数据(是否有期初数据)

implementation

uses
  Sv_Data, MyPublic, Values, Product_New;

{$R *.dfm}

Function getPrevMon(thisMon: String): String;  //获取上一个月份
Var
  sYea, sMon, PrevMon: String;
  Kdx: Integer;
Begin
  sYea := Copy(thisMon, 1, 4);
  sMon := Copy(thisMon, 5, 2);
  Kdx := StrToIntDef(sMon, 0) - 1;
  If Kdx < 1 Then Begin
    Kdx := 12;
    sYea := IntToStr(StrToIntDef(sYea,2021)-1);
    sYea := LeftWith0(StrtoIntDef(sYea, 2021) + 1, 4);
  End;
  sMon := LeftWith0(Kdx, 2);
  PrevMon := sYea + sMon;
  Result := PrevMon;
End;

Function getNextMon(thisMon: String): String;  //获取下一个月份
Var
  sYea, sMon, nextMon: String;
  Kdx: Integer;
Begin
  sYea := Copy(thisMon, 1, 4);
  sMon := Copy(thisMon, 5, 2);
  Kdx := StrToIntDef(sMon, 0) + 1;
  If Kdx > 12 Then Begin
    Kdx := 1;
    sYea := IntToStr(StrToIntDef(sYea,2021)+1);
    sYea := LeftWith0(StrtoIntDef(sYea, 2021) + 1, 4);
  End;
  sMon := LeftWith0(Kdx, 2);
  nextMon := sYea + sMon;
  Result := nextMon;
End;

Function hasNextMonKcData(thisMon: String): Boolean;   //本月的下一个月份是否有库存数据
Var
  Qry: TADOQuery;
Begin
  Qry := CreateAdoQ();
  Try
    Qry.SQL.Text := 'Select 1 from 仓库_期初余额表 where 年月>' + addYH(thisMon);
    Qry.Open;
    Result := Not Qry.IsEmpty;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Function hasThisMonKcData(thisMon: String): Boolean;  //检查是否存在本月的库存数据(是否有期初数据)
Var
  Qry: TADOQuery;
Begin
  Qry := CreateAdoQ();
  Try
    Qry.SQL.Text := 'Select 1 From 仓库_期初余额表 where 年月=' + addYH(thisMon);
    Qry.Open;
    Result := Not Qry.IsEmpty;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

procedure TFrmCkQcYE.BtnSaveClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  MODI := False;
end;

procedure TFrmCkQcYE.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmCkQcYE.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  MODI := False;
end;

procedure TFrmCkQcYE.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  MODI := False;
  if GetSS(cdsMain,'产品类型')='' then Begin
    MessageError('错误提示：必须输入产品类型！');
  End;
  if GetSS(cdsMain,'产品编号')='' then Begin
    MessageError('错误提示：必须输入产品编号！');
  End;
end;

procedure TFrmCkQcYE.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'年月',YeaMon);
  if (CPLX<>'') and (CPLX<>'所有类型') then Begin
    SampleData(cdsMain,'产品类型',CPLX);
  End;
end;

procedure TFrmCkQcYE.cxListBox1Click(Sender: TObject);
begin
  inherited;
  OpenData('');
end;

procedure TFrmCkQcYE.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if MODI then BtnSave.Click;
end;

procedure TFrmCkQcYE.InitYeaMonBox;  //初始化YeaMonBox
var
  sMon:string;
  Idx:Integer;
  toDate:TDateTime;
begin
  FreshComboBox(BoxMon,'仓库_期初余额表','年月');
  if BoxMon.Properties.Items.Count=0 then begin
    for Idx := -12 to -1 do begin
      toDate := GoMonth(Date,Idx);
      sMon := FormatDateTime('yyyymm',toDate);
      if BoxMon.Properties.Items.IndexOf(sMon)=-1 then begin
        BoxMon.Properties.Items.Add(sMon);
      end;
    end;
  end;
  for Idx := 0 to 6 do begin
    toDate := GoMonth(Date,Idx);
    sMon := FormatDateTime('yyyymm',toDate);
    if BoxMon.Properties.Items.IndexOf(sMon)=-1 then begin
      BoxMon.Properties.Items.Add(sMon);
    end;
  end;
end;

procedure TFrmCkQcYE.OpenData(sYeaMon: string);  //打开年月的数据
var
  TranSQL,sCPLX:string;
begin
  if sYeaMon='' then sYeaMon:= YeaMon;
  if sYeaMon='' then sYeaMon:= FormatDateTime('yyyymm',Date);
  if MODI then BtnSave.Click;
  TranSQL := '年月=' + addYH(sYeaMon);
  if cxListBox1.ItemIndex<>-1 then begin
    sCPLX := cxListBox1.Items[cxListBox1.ItemIndex];
    sCPLX := StringReplace(sCPLX,'>','',[rfReplaceAll]);
    if sCPLX='' then sCPLX := '所有类型';
    CPLX := sCPLX;

    if (sCPLX<>'') and (sCPLX<>'所有类型') then Begin
      TranSQL := TranSQL + ' AND 产品类型='+addYH(CPLX);
    End;
  end;
  
  ReplaceSQLSet(cdsMain,TranSQL);
  try
    cdsMain.Open;
    YeaMon := sYeaMon;
    Modi:=False;
  except on E: Exception do
    ShowADOCError(cdsMain,E);
  end;
end;

procedure TFrmCkQcYE.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  View1.LoadGridSet();   //恢复表格存储格式
  cxListBox1.ItemIndex := 0;
  InitYeaMonBox;  //初始化YeaMonBox
  OpenData('');  //打开年月的数据
end;

procedure TFrmCkQcYE.SetCPLX(const Value: string);
begin
  if FCPLX<>Value then begin
    FCPLX := Value;
  end;
  lblTitle.Caption := Format('期初余额-%s',[FCPLX]);
end;

procedure TFrmCkQcYE.SetMODI(const Value: Boolean);
begin
  if FMODI<>Value then begin
    FMODI:=Value;
  end;
  BtnSave.Enabled := FMODI;
  if FMODI=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;

end;

procedure TFrmCkQcYE.SetYeaMon(const Value: string);
begin
  if FYeaMon<>Value then begin
    FYeaMon := Value;
  end;
  BoxMon.Text := FYeaMon;
end;

procedure TFrmCkQcYE.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveGridSet();
end;

procedure TFrmCkQcYE.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sLX:string;
begin
  inherited;
  sLX := GetSS(cdsMain,'产品类型');
  if sLX='' then begin
    MessageError('请先选择产品类型！');
    Exit;
  end;
  SelProduct(cdsMain);
end;

procedure TFrmCkQcYE.View1CPBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sCPBH:string;
begin
  inherited;
  sCPBH:= VarToStr(DisplayValue);
  if sCPBH='' then Exit;
  SampleData(cdsMain,'产品编号',sCPBH);
  WrtProductInfo(sCPBH,cdsMain);
end;

procedure TFrmCkQcYE.Btn1Click(Sender: TObject);
var
  sMon:string;
begin
  inherited;
  sMon := BoxMon.Text;
  if sMon='' then sMon := FormatDateTime('yyyymm',GoMonth(Date,1));
  sMon := GetPrevMon(sMon);
  YeaMon := sMon;
  OpenData(YeaMon);
end;

procedure TFrmCkQcYE.Btn2Click(Sender: TObject);
var
  sMon:string;
begin
  inherited;
  sMon := BoxMon.Text;
  if sMon='' then sMon := FormatDateTime('yyyymm',GoMonth(Date,-1));
  sMon := GetNextMon(sMon);
  YeaMon := sMon;
  OpenData(YeaMon);
end;

procedure TFrmCkQcYE.BtnAddClick(Sender: TObject);
begin
  inherited;
  if YeaMon='' then begin
    MessageError('温馨提示：要增加行，必须先确定存年月！');
    Exit;
  end;
  cdsMain.Append;
end;

procedure TFrmCkQcYE.BtnCloseClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCkQcYE.BtnDelClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要删除选择的记录吗？')<>mrYes then Exit;
  View1.DataController.DeleteSelection;
end;

procedure TFrmCkQcYE.BtnInitClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  inherited;
  if YeaMon='' then begin
    MessageError('请先选择库存年月!');
    Exit;
  end;
  if MessageYesCancel(Format('确认要一键初始%s月的库存商品吗?',[YeaMon]))<>mrYes then Exit;

  Qry := CreateAdoQ();
  try
    Qry.SQL.Add('INSERT INTO 仓库_期初余额表 ');
    Qry.SQL.Add('(年月,产品类型,产品编号,中文名称,产品规格) ');
    Qry.SQL.Add('Select DISTINCT 年月,产品类型,产品编号,中文名称,产品规格 FROM 仓库_入出流水VIEW ');
    Qry.SQL.Add('WHERE 年月=' + addYH(YeaMon) );
    Qry.SQL.Add('  AND NOT 年月+产品类型+产品编号 IN ');
    Qry.SQL.Add('    (Select 年月+产品类型+产品编号 FROM 仓库_期初余额表 WHERE 年月=' + addYH(YeaMon)+ ') ');

    try
      Qry.ExecSQL;
      OpenData('');  //重新打开数据
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    Qry.Free;
  end;
end;

end.
