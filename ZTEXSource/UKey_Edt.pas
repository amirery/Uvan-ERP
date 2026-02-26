unit UKey_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, DB, ADODB, AutoPnl, jpeg, cxControls,
  cxContainer, cxEdit, cxImage, cxGraphics, cxDropDownEdit, cxDBEdit,
  cxMaskEdit, cxCalendar, cxTextEdit, StdCtrls, cxCheckBox, cxMemo, Buttons,
  cxLabel, cxDBLabel, UKey_Check;

type
  TFrmUKeyEdt = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlBtm: TAutoPanel;
    PnlMain: TAutoPanel;
    ImgIKey1032: TcxImage;
    ImgSuperDog: TcxImage;
    ImgUKey: TcxImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    LYRRBox: TcxDBComboBox;
    cxDBCheckBox1: TcxDBCheckBox;
    Label6: TLabel;
    cxDBMemo1: TcxDBMemo;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    OpenTimer: TTimer;
    BoxLockUser: TcxDBCheckBox;
    LockManBox: TcxDBComboBox;
    BoxLockJSJ: TcxDBCheckBox;
    LockJSJBox: TcxDBComboBox;
    Label8: TLabel;
    LblZHSRY: TcxDBLabel;
    Label9: TLabel;
    LblJQM: TcxDBLabel;
    Label10: TLabel;
    LblLastTime: TcxDBLabel;
    Bevel1: TBevel;
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainAfterClose(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure BoxLockUserClick(Sender: TObject);
    procedure BoxLockJSJClick(Sender: TObject);
  private
    { Private declarations }
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);
    procedure OpenData;
    procedure SetUType(Value:TUkeyType);
  public
    { Public declarations }
    OpenNo:string;
    LinkSet:TDataSet;
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmUKeyEdt: TFrmUKeyEdt;

procedure OpenIKeyEdt(SNum:string;aLinkSet:TDataSet=nil);

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure OpenIKeyEdt(SNum:string;aLinkSet:TDataSet=nil);
begin
  With TFrmUKeyEdt.Create(Application) do begin
    OpenNo := SNum;
    LinkSet := aLinkSet;
    ShowModal;
    Free;
  end;
end;

{ TFrmUKeyEdt }

procedure TFrmUKeyEdt.BoxLockJSJClick(Sender: TObject);
var
  isChk:Boolean;
  ss:string;
begin
  inherited;
  isChk := BoxLockJSJ.Checked;
  if isChk then begin
    ss:= GetSS(cdsMain,'锁定电脑名称');
    if ss='' then begin
      ss:= GetSS(cdsMain,'机器名');
      SampleData(cdsMain,'锁定电脑名称',ss);
    end;
  end;
end;

procedure TFrmUKeyEdt.BoxLockUserClick(Sender: TObject);
var
  isChk:Boolean;
  ss:string;
begin
  inherited;
  isChk := BoxLockUser.Checked;
  if isChk then begin
    ss:= GetSS(cdsMain,'锁定用户名');
    if ss='' then begin
      ss:= GetSS(cdsMain,'最后使用人');
      SampleData(cdsMain,'锁定用户名',ss);
    end;
  end;
end;

procedure TFrmUKeyEdt.cdsMainAfterClose(DataSet: TDataSet);
begin
  inherited;
  Modi := False;
end;

procedure TFrmUKeyEdt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmUKeyEdt.cdsMainNewRecord(DataSet: TDataSet);
var
  NewXH:string;
begin
  inherited;
  NewXH := GetNextMaxNo('S_Key','编号','',4);
  SampleData(cdsMain,'编号',NewXH);
  SampleData(cdsMain,'序列号',OpenNo);
  SampleData(cdsMain,'领用日期',Date);
  SampleData(cdsMain,'有效日期',Date+1000);
  SampleData(cdsMain,'禁用',False);
end;

procedure TFrmUKeyEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmUKeyEdt.FormShow(Sender: TObject);
begin
  inherited;
  SetUType(UKeyType);
  FreshComboBox(LYRRBox.Properties.Items,'用户表','姓名');
  LockManBox.Properties.Items.Assign(LYRRBox.Properties.Items);
  FreshComboBox(LockJSJBox.Properties.Items,'S_Key','机器名');
end;

procedure TFrmUKeyEdt.OpenData;
begin
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * from S_Key ');
  cdsMain.SQL.Add('Where 序列号=' + addYH(OpenNo) );
  try
    cdsMain.Open;
    Modi := False;
    if cdsMain.RecordCount=0 then begin
      cdsMain.Append;
    end;
  except
    ShowADOCError();
  end;
end;

procedure TFrmUKeyEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  OpenData;
end;

procedure TFrmUKeyEdt.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  SvData.ADOC.BeginTrans;
  try
    cdsMain.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi := False;
  except
    SvData.ADOC.RollbackTrans;
    if SaveAgain(cdsMain) then begin
      Modi := False;
    end else begin
      ShowADOCError();
    end;
  end;
//  if Assigned(LinkSet) and (LinkSet.Active) then begin
//    LinkSet.Close;
//    LinkSet.Open;
//  end;
end;

procedure TFrmUKeyEdt.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmUKeyEdt.SetUType(Value: TUkeyType);
begin
  if Value=utIKey then begin
    ImgUKey.Picture.Assign(ImgIKey1032.Picture);
  end else begin
    ImgUKey.Picture.Assign(ImgSuperDog.Picture);
  end;
end;

end.
