unit RplListMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ExtCtrls, AutoPnl, cxContainer, cxTextEdit,
  cxDBEdit, StdCtrls, Buttons;

type
  TFrmRptList = class(TForm)
    RptList: TADOQuery;
    RptLists: TDataSource;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1ZJM: TcxGridDBColumn;
    View1BBLB: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    NameBox: TcxDBTextEdit;
    ListBox1: TListBox;
    AutoPanel3: TAutoPanel;
    AutoPanel4: TAutoPanel;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    OpenDialog1: TOpenDialog;
    DelBtn: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure RptListAfterEdit(DataSet: TDataSet);
    procedure RptListAfterScroll(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure NameBoxDblClick(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
  private
    { Private declarations }
    FModi:Boolean;
    Procedure SetModi(const Value:Boolean);
    procedure ReSetListValue;  //根据列表重新设置值
  public
    { Public declarations }
    InitXM:string;
    property Modi:Boolean read FModi write SetModi;
  end;

function SetRptList(aInitXM:string=''):Boolean;

var
  FrmRptList: TFrmRptList;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

function SetRptList(aInitXM:string=''):Boolean;
begin
  with TFrmRptList.Create(Application) do begin
    InitXM:=aInitXM;
    Result:= ShowModal=mrOk;
    Free;
  end;
end;

Procedure TFrmRptList.SetModi(const Value:Boolean);
begin
  SaveBtn.Enabled:=Value;
  if Value=False then begin
    if RptList.State in [dsInsert,dsEdit] then RptList.Post;
  end;
  if FModi=Value then Exit;
  FModi:=Value;
end;

procedure TFrmRptList.FormCreate(Sender: TObject);
begin
  Modi:=False;
end;

procedure TFrmRptList.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmRptList.SaveBtnClick(Sender: TObject);
begin
  if RptList.State in [dsInsert,dsEdit] then RptList.Post;
  try
    SvData.ADOC.BeginTrans;
    RptList.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi:=False;
  except
    SvData.ADOC.RollbackTrans;
    if SaveAgain(RptList) then begin
      Modi:=False;
    end else begin
      ShowADOCError();
      Abort;
    end;
  end;
  ModalResult:=mrOk;
end;

procedure TFrmRptList.RptListAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmRptList.RptListAfterScroll(DataSet: TDataSet);
var
  Rpts:string;
  aList:TStrings;
begin
  Rpts:=Trim(DataSet.FieldByName('报表列表').AsString);
  aList:=TStringList.Create;
  try
    ListBox1.Items.BeginUpdate;
    SetStrToList(Rpts,aList);
    ListBox1.Items.Assign(aList);
  finally
    ListBox1.Items.EndUpdate;
    aList.Free;
  end;
  NameBox.Properties.ReadOnly:=True;
  NameBox.Style.Color:=clBtnFace;
end;

procedure TFrmRptList.FormShow(Sender: TObject);
begin
  RptList.Open;
  if Trim(InitXM)<>'' then begin
    if RptList.Locate('主键名',InitXM,[])=False then
      RptList.First;
  end;
  View1.CustRestoreFromIni();
end;

procedure TFrmRptList.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if Modi then begin
    Case MessageDlg('数据已经修改,你需要保存吗?',mtWarning,mbYesNoCancel,0) of
      mrYes:SaveBtn.Click;
      mrCancel:CanClose:=False;
    end;
  end;
end;

procedure TFrmRptList.FormDestroy(Sender: TObject);
begin
  View1.CustSaveToIni();
end;

procedure TFrmRptList.NameBoxDblClick(Sender: TObject);
begin
  if NameBox.Properties.ReadOnly then begin
    NameBox.Properties.ReadOnly:=False;
    NameBox.Style.Color:=clWhite;
  end else begin
    NameBox.Properties.ReadOnly:=True;
    NameBox.Style.Color:=clBtnFace;
  end;
end;

procedure TFrmRptList.SpeedButton3Click(Sender: TObject);
var
  rFile,rExt:string;
begin
  OpenDialog1.InitialDir:=ExtractFilePath(Application.ExeName)+'Report';
  if OpenDialog1.Execute then begin
    rFile:=OpenDialog1.FileName;
    rFile:=ExtractFileName(rFile);
    rExt:=ExtractFileExt(rFile);
    rFile:=Copy(rFile,1,Pos(rExt,rFile)-1);
    ListBox1.Items.Add(rFile);
    ReSetListValue;  //根据列表重新设置值
  end;
end;

procedure TFrmRptList.SpeedButton4Click(Sender: TObject);
var
  rFile:string;
begin
  rFile:='新报表';
  if InputQuery('新报表','新报表名称',rFile)=True then begin
    ListBox1.Items.Add(rFile);
    ReSetListValue;  //根据列表重新设置值
  end;
end;

procedure TFrmRptList.ReSetListValue;  //根据列表重新设置值
var
  rs:string;
  Idx:Integer;
begin
  if RptList.Active=False then Exit;
  rs:='';
  for Idx:=0 to ListBox1.Items.Count-1 do begin
    if rs<>'' then rs:=rs+';';
    rs:=rs+ListBox1.Items[Idx];
  end;
  SampleData(RptList,'报表列表',rs);
end;

procedure TFrmRptList.SpeedButton1Click(Sender: TObject);
var
  Kdx:Integer;
  ss:string;
begin
  Kdx:=ListBox1.ItemIndex;
  if Kdx=-1 then Exit;
  if Kdx=0 then Exit;
  ListBox1.Items.BeginUpdate;
  ss:=ListBox1.Items[Kdx];
  ListBox1.Items.Delete(Kdx);
  Dec(Kdx);
  ListBox1.Items.Insert(Kdx,ss);
  ListBox1.Items.EndUpdate;
  ListBox1.ItemIndex:=Kdx;
  ReSetListValue;  //根据列表重新设置值
end;

procedure TFrmRptList.SpeedButton2Click(Sender: TObject);
var
  Kdx:Integer;
  ss:string;
begin
  Kdx:=ListBox1.ItemIndex;
  if Kdx=-1 then Exit;
  if Kdx>(ListBox1.Items.Count-1) then Exit;
  ListBox1.Items.BeginUpdate;
  ss:=ListBox1.Items[Kdx];
  ListBox1.Items.Delete(Kdx);
  Inc(Kdx);
  ListBox1.Items.Insert(Kdx,ss);
  ListBox1.Items.EndUpdate;
  ListBox1.ItemIndex:=Kdx;
  ReSetListValue;  //根据列表重新设置值
end;

procedure TFrmRptList.DelBtnClick(Sender: TObject);
var
  Idx:integer;
begin
  Idx:=ListBox1.ItemIndex;
  ListBox1.Items.Delete(Idx);
  ReSetListValue;  //根据列表重新设置值
end;

end.
