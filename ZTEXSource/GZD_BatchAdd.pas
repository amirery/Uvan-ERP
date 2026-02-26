unit GZD_BatchAdd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, AutoPnl, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, ADODB, Buttons, cxButtonEdit;

type
  TFrmGZBatchAdd = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    BoxEdtFld: TcxComboBox;
    Label2: TLabel;
    BoxMode: TcxComboBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XM: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AutoPanel2: TAutoPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cdsAdd: TADOQuery;
    dsAdd: TDataSource;
    OpenTimer: TTimer;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxEdtFldPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxEdtFldPropertiesCloseUp(Sender: TObject);
    procedure View1XMPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
    haveSaveData:Boolean;
    FedtFld:string;
    procedure FreshEdtFldList;
    procedure SetEdtFld(Value:string);
    procedure SaveAddData;  //保存添加的数据
  public
    { Public declarations }
    cdsM:TADOQuery;
    property EdtFld:string read FedtFld write SetEdtFld;  //默认编辑的字段
  end;

Procedure OpenGZDBatchAdd(vcdsM:TADOQuery;vEdtFld:string='');

var
  FrmGZBatchAdd: TFrmGZBatchAdd;

implementation

uses
  Sv_Data, MyPublic, Sel_SCEmp;

{$R *.dfm}

Procedure OpenGZDBatchAdd(vcdsM:TADOQuery;vEdtFld:string='');
begin
  FrmGZBatchAdd:=TFrmGZBatchAdd.Create(Application.MainForm);
  FrmGZBatchAdd.cdsM := vcdsM;
  FrmGZBatchAdd.EdtFld := vEdtFld;
  if FrmGZBatchAdd.ShowModal=mrOk then begin

  end;
  FrmGZBatchAdd.Free;
end;


{ TFrmGZBatchAdd }

procedure TFrmGZBatchAdd.BitBtn1Click(Sender: TObject);
begin
  if cdsAdd.State in [dsInsert,dsEdit] then cdsAdd.Post;
  SaveAddData;  //保存添加的数据
  ModalResult := mrOK;
end;

procedure TFrmGZBatchAdd.BoxEdtFldPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  View1JE.Caption := BoxEdtFld.Text;
end;

procedure TFrmGZBatchAdd.BoxEdtFldPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  View1JE.Caption := VariantAsString(DisplayValue);
end;

procedure TFrmGZBatchAdd.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if haveSaveData=False then begin
    Case MessageYesNo('数据还没有提交,需要提交数据吗') of
      mrYes : SaveAddData;
      mrNo:;
      mrCancel: CanClose := False;
    End;
  end;
end;

procedure TFrmGZBatchAdd.FreshEdtFldList;
var
  Jdx:Integer;
  sFld:string;
begin
  if cdsM.Active=False then Exit;
  for Jdx := 0 to cdsM.FieldCount-1 do begin
    if cdsM.Fields[Jdx].DataType in [ftInteger, ftWord, ftFloat, ftCurrency, ftBCD] then begin
      BoxEdtFld.Properties.Items.Add(cdsM.Fields[Jdx].FieldName);
    end;
  end;
  BoxEdtFld.Text := '基本工资';
end;

procedure TFrmGZBatchAdd.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshEdtFldList;
  if BoxEdtFld.Properties.Items.IndexOf(EdtFld)=-1 then
    EdtFld := '基本工资';

  BoxMode.Text := '覆盖原有数值';
  cdsAdd.Open;
end;

procedure TFrmGZBatchAdd.SaveAddData;  //保存添加的数据
var
  EdtFld,AddMode,sXM:string;
  JE:Double;
begin
  EdtFld:= BoxEdtFld.Text;
  AddMode := BoxMode.Text;     //覆盖原有数值 \在原值上增加
  if cdsM.FindField(EdtFld)=nil then raise Exception.Create(Format('主表字段[%s]不存在!',[edtFld]));

  cdsAdd.First;
  while not cdsAdd.Eof do begin
    sXM := GetSS(cdsAdd,'姓名');
    JE  := GetFF(cdsAdd,'基本工资');
    if (sXM<>'') and (JE<>0) then begin
      if cdsM.Locate('姓名',sXM,[])=False then Begin
        cdsM.Append;
        SampleData(cdsM,'姓名',sXM);
      End;
      if SameText(AddMode,'覆盖原有数值')=True then Begin
        SampleData(cdsM,EdtFld,JE);
      End else begin
        SampleData(cdsM,EdtFld,JE+GetFF(cdsM,EdtFld));
      end;
    end;
    cdsAdd.Next;
  end;
  haveSaveData := True;
end;

procedure TFrmGZBatchAdd.SetEdtFld(Value: string);
begin
  if Value='' then Value := '基本工资';
  if FedtFld<>Value then begin
    FedtFld := Value;
  end;
  BoxEdtFld.Text := Value;
  View1JE.Caption := Value;
end;

procedure TFrmGZBatchAdd.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  cdsAdd.Append;
end;

procedure TFrmGZBatchAdd.SpeedButton2Click(Sender: TObject);
begin
  inherited;
  cdsAdd.Delete;
end;

procedure TFrmGZBatchAdd.View1XMPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  rs:TStrings;
  Jdx:Integer;
  sXM:string;
begin
  inherited;
  rs := SelSCEmps(cdsM);
  if Assigned(rs)=False then Exit;
  if rs.Count=0 then Exit;
  for Jdx := 0 to rs.Count - 1 do begin
    sXM := rs.Strings[Jdx];
    if Jdx>0 then cdsAdd.Append;
    SampleData(cdsAdd,'姓名',sXM);
  end;
end;

end.
