unit XLS_Import;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxButtonEdit, StdCtrls, AutoGrpBox,DB, ADODB, cxSpinEdit,
  XLSReadWriteII5, XLSSheetData5;

type
  TFrmXLSImport = class(TFrmBase)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    BoxFile: TcxButtonEdit;
    BtnOK: TButton;
    BtnExit: TButton;
    OpenDialog1: TOpenDialog;
    Label2: TLabel;
    BoxSpin: TcxSpinEdit;
    Label3: TLabel;
    XlsRW1: TXLSReadWriteII5;
    procedure FormCreate(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure BoxFilePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure BoxFileDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    DataKey:string;
    LinkSet:TDataSet;
  end;

var
  FrmXLSImport: TFrmXLSImport;
  XlsRW: TXLSReadWriteII5;

function XLSImportFrom(vDataKey:string;vLinkSet:TDataSet=nil):Boolean; //从Excel导入数据

function IMPortXLStoKPJL(sFile:string;CapRowIndex:Integer):Boolean;  //从XLS导入数据至开票记录
function IMPortXLStoFPJL(sFile:string;CapRowIndex:Integer):Boolean;  //从XLS导入数据至发票记录


implementation

{$R *.dfm}

uses Sv_Data, MyPublic, Values;

function XLSImportFrom(vDataKey:string;vLinkSet:TDataSet=nil):Boolean; //从Excel导入数据
Begin
  FrmXLSImport:=TFrmXLSImport.Create(Application.MainForm);
  FrmXLSImport.DataKey := vDataKey;
  FrmXLSImport.LinkSet := vLinkSet;
  Result := FrmXLSImport.ShowModal=mrOk;
  FreeAndNil(FrmXLSImport);
End;

procedure TFrmXLSImport.FormCreate(Sender: TObject);
begin
  inherited;
  OpenDialog1.InitialDir := ExtractFilePath(ParamStr(0));
  OpenDialog1.FilterIndex := 0;
  XlsRW := Self.XlsRW1;
end;

procedure TFrmXLSImport.BoxFileDblClick(Sender: TObject);
begin
  inherited;
  BoxFilePropertiesButtonClick(BoxFile,0);
end;

procedure TFrmXLSImport.BoxFilePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sFile:string;
begin
  inherited;
  if OpenDialog1.Execute(Self.Handle)=True then begin
    sFile := OpenDialog1.FileName;
    BoxFile.Text := sFile;
    BoxFile.Style.Font.Color := clBlack;
  end;
end;

procedure TFrmXLSImport.BtnOKClick(Sender: TObject);
var
  sFile:string;
  CapRowIndex:Integer;
begin
  inherited;
  sFile := OpenDialog1.FileName;
  if FileExists(sFile)=False then begin
    MessageError('错误：文件不存在！'+#13+sFile);
    Exit;
  end;
  CapRowIndex := VarAsType(BoxSpin.Value,varInteger);
  if DataKey='开票记录' then begin
    IMPortXLStoKPJL(sFile,CapRowIndex);  //从XLS导入数据至开票记录
  end else
  if DataKey='发票记录' then begin
    IMPortXLStoFPJL(sFile,CapRowIndex);  //从XLS导入数据至发票记录
  end else begin
    MessageError(Format('程序代码未定义【%s】的导入类型，请联系开发人员！',[DataKey]));
    Exit;
  end;
  ModalResult := mrOk;
end;

//XLSRW[0].Cell[Col,Row].CellType
//isDateTime
//TCellType = (ctNone,ctBlank,ctNotUsed,ctInteger,ctFloat,ctString,ctBoolean,ctError,ctNumberFormula,ctStringFormula,ctBooleanFormula,ctErrorFormula,ctNumberArrayFormula,ctStringArrayFormula)

function IMPortXLStoKPJL(sFile:string;CapRowIndex:Integer):Boolean;  //从XLS导入数据至开票记录
var
  Row,Col,OkCnt:Integer;
  FldList:TStrings;
  sFld:WideString;
  sValue:WideString;
  sDate:TDateTime;
  Qry:TADOQuery;
  NextNO,DefaLeft:string;
begin
  Result := False;
  CapRowIndex := CapRowIndex -1 ;
  FldList:=TStringList.Create;
  Qry:=CreateAdoQ();
  try
    DefaLeft := FormatDateTime('PHyy',Date);
    NextNO := GetNextMaxNo('开票记录','单据编号',DefaLeft,5);
    Qry.SQL.Text := 'Select * From 开票记录 Where ID=0';
    Qry.Open;
    XlsRW.Filename := sFile;
    XlsRW.Read;
    //先刷新标题行的标题列表
    for Col := 0 to XlsRW[0].LastCol do begin
      sFld := XlsRW[0].AsString[Col,CapRowIndex];
      FldList.Add(sFld);
    end;
    OkCnt:=0;
    //读取数据
    for Row := CapRowIndex+1 to XLSRW[0].LastRow do begin
      Qry.Append;
      For Col:=0 to XLSRW[0].LastCol do begin
        if FldList.Count>Col then begin
          sFld := Trim(FldList.Strings[Col]);
        end else begin
          sFld := '';
        end;
        if XLSRW[0].IsDateTime[Col,Row]=False then begin
          sValue := XLSRW[0].AsString[Col,Row];
          if Qry.FindField(sFld)<>Nil then begin
            SampleData(Qry,sFld,sValue);
          end;
        end else begin
          sDate := XLSRW[0].AsDateTime[Col,Row];
          if Qry.FindField(sFld)<>Nil then begin
            SampleData(Qry,sFld,sDate,True);
          end;
        end;
      end;
      SampleData(Qry,'单据编号',NextNo);
      SampleData(Qry,'部门名称',Pbmmc);
      SampleData(Qry,'业务员名称',PuserName);
      if GetSS(Qry,'结算单位')='' then SampleData(Qry,'结算单位',Qry,'开票单位');
      
      NextNo := DefaLeft + LeftWith0(StrToIntDef(Copy(NextNo,Length(DefaLeft)+1,5),0)+1,5);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      inc(OkCnt);  //计数+1
    end;

    //保存
    SaveDataSet(Qry);

    MessageInformation(Format('导入成功，共 %d 条记录。',[OkCnt]));
  except on E: Exception do
    MessageError(e.Message);
  end;

  FldList.Free;
  Qry.Free;
end;

function IMPortXLStoFPJL(sFile:string;CapRowIndex:Integer):Boolean;  //从XLS导入数据至发票记录
var
  Row,Col,OkCnt:Integer;
  FldList:TStrings;
  sFld:WideString;
  sValue:WideString;
  sDate:TDateTime;
  Qry:TADOQuery;
  NextNO,DefaLeft:string;
begin
  Result := False;
  CapRowIndex := CapRowIndex -1 ;
  FldList:=TStringList.Create;
  Qry:=CreateAdoQ();
  try
    DefaLeft := FormatDateTime('PHyy',Date);
    NextNO := GetNextMaxNo('发票记录','流水号',DefaLeft,5);
    Qry.SQL.Text := 'Select * From 发票记录 Where ID=0';
    Qry.Open;
    XlsRW.Filename := sFile;
    XlsRW.Read;
    //先刷新标题行的标题列表
    for Col := 0 to XlsRW[0].LastCol do begin
      sFld := XlsRW[0].AsString[Col,CapRowIndex];
      FldList.Add(sFld);
    end;
    OkCnt:=0;
    //读取数据
    for Row := CapRowIndex+1 to XLSRW[0].LastRow do begin
      Qry.Append;
      For Col:=0 to XLSRW[0].LastCol do begin
        if FldList.Count>Col then begin
          sFld := Trim(FldList.Strings[Col]);
        end else begin
          sFld := '';
        end;
        if XLSRW[0].IsDateTime[Col,Row]=False then begin
          sValue := XLSRW[0].AsString[Col,Row];
          if Qry.FindField(sFld)<>Nil then begin
            SampleData(Qry,sFld,sValue);
          end;
        end else begin
          sDate := XLSRW[0].AsDateTime[Col,Row];
          if Qry.FindField(sFld)<>Nil then begin
            SampleData(Qry,sFld,sDate,True);
          end;
        end;
      end;
      SampleData(Qry,'流水号',NextNo);
      SampleData(Qry,'部门名称',Pbmmc);
      SampleData(Qry,'业务员名称',PuserName);
      
      NextNo := DefaLeft + LeftWith0(StrToIntDef(Copy(NextNo,Length(DefaLeft)+1,5),0)+1,5);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      inc(OkCnt);  //计数+1
    end;

    //保存
    SaveDataSet(Qry);

    MessageInformation(Format('导入成功，共 %d 条记录。',[OkCnt]));
  except on E: Exception do
    MessageError(e.Message);
  end;

  FldList.Free;
  Qry.Free;
end;


end.
