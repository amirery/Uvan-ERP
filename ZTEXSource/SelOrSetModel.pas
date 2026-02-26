unit SelOrSetModel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, ComCtrls, DBCtrls, DB, ADODB, Buttons;

type
  TFrmSelSetModel = class(TForm)
    btmPnl: TAutoPanel;
    Mpnl: TAutoPanel;
    GroupBox1: TGroupBox;
    ListBox1: TListBox;
    Splitter1: TSplitter;
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lxBox: TcxDBTextEdit;
    BmBox: TcxDBTextEdit;
    BTBox: TcxDBTextEdit;
    Editor: TDBRichEdit;
    FQTHT: TADOQuery;
    FQTHTs: TDataSource;
    EditBtn: TSpeedButton;
    addBtn: TSpeedButton;
    DelBtn: TSpeedButton;
    SaveBtn: TSpeedButton;
    Btn1: TBitBtn;
    Btn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure EditBtnClick(Sender: TObject);
    procedure addBtnClick(Sender: TObject);
    procedure FQTHTNewRecord(DataSet: TDataSet);
    procedure FQTHTAfterEdit(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DelBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure Btn1Click(Sender: TObject);
    procedure lxBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    FModi:Boolean;
    procedure setModi(const Value:Boolean);
    procedure SetCanEdit(setValue:Boolean);  //设置可否编辑
    procedure OpenLxData(htLx:string);  //打开合同类型数据
  public
    { Public declarations }
    initType:string;
    reValue:string;  //返回值
    property Modi:Boolean read FModi write setModi stored False;
  end;

function SelQTHTtype(ainitType:string=''):string;

var
  FrmSelSetModel: TFrmSelSetModel;

implementation

uses Sv_Data, MyPublic, Values, Set_MustInput;

{$R *.dfm}

function SelQTHTtype(ainitType:string=''):string;
begin
  Result:='';
  With TFrmSelSetModel.Create(Application) do begin
    InitType:=ainitType;
    if ShowModal=mrOK then begin
      Result:=reValue;
    end;
    Free;
  end;
end;

procedure TFrmSelSetModel.setModi(const Value:Boolean);
begin
  if Value=False then begin
   if FQTHT.State in [dsInsert,dsEdit] then FQTHT.Post;
  end;
  SaveBtn.Enabled:=Value;
  if FModi<>Value then begin
    FModi:=Value;
  end;
end;

procedure TFrmSelSetModel.SetCanEdit(setValue:Boolean);  //设置可否编辑
begin
  if setValue then begin
    lxBox.Properties.ReadOnly:=False;
    lxBox.Style.Color:=clWhite;
    BmBox.Properties.ReadOnly:=False;
    BmBox.Style.Color:=clWhite;
    BTBox.Properties.ReadOnly:=False;
    BTBox.Style.Color:=clWhite;
    Editor.ReadOnly:=False;
    Editor.Color:=clWhite;
    addBtn.Visible:=True;
    DelBtn.Visible:=True;
    SaveBtn.Visible:=True;
    Btn1.Caption:='确认(&O)';
  end else begin
    lxBox.Properties.ReadOnly:=True;
    lxBox.Style.Color:=clBtnFace;
    BmBox.Properties.ReadOnly:=True;
    BmBox.Style.Color:=clBtnFace;
    BTBox.Properties.ReadOnly:=True;
    BTBox.Style.Color:=clBtnFace;
    Editor.ReadOnly:=True;
    Editor.Color:=clBtnFace;
    addBtn.Visible:=False;
    DelBtn.Visible:=False;
    SaveBtn.Visible:=False;
    Btn1.Caption:='选择(&O)';
  end;
end;

procedure TFrmSelSetModel.FormShow(Sender: TObject);
begin
  EditBtn.Enabled:=isManager;
  SetCanEdit(False);
  FreshComboBox(ListBox1.Items,'F_其他合同','合同类型');
  if ListBox1.Items.Count>0 then begin
    ListBox1.ItemIndex:=0;
  end;
end;

procedure TFrmSelSetModel.EditBtnClick(Sender: TObject);
begin
  if Modi and (EditBtn.Down=False) then begin
    case MessageDlg('数据已经修改,需要保存吗?',mtWarning,mbYesNoCancel,0) of
      mrYes:SaveBtn.Click;
      mrCancel:begin
        EditBtn.Down:=True;
      end;
    end;
  end;
  SetCanEdit(EditBtn.Down);
end;

procedure TFrmSelSetModel.addBtnClick(Sender: TObject);
var
  newBt:string;
  Idx,Kdx:Integer;
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存吗?',mtWarning,mbYesNoCancel,0) of
      mrYes:SaveBtn.Click;
      mrCancel:begin
        Exit;
      end;
    end;
  end;
  newBt:='新合同类型';
  for Idx:=0 to 9999 do begin
    newBt:='新合同类型'+inttostr(Idx);
    if ListBox1.Items.IndexOf(newBt)=-1 then begin
      if Idx=0 then newBt:='新合同类型';
      Break;
    end;
  end;
  Kdx:=ListBox1.Items.Add(newBt);
  ListBox1.ItemIndex:=Kdx;
  OpenLxData(newBt);
  Modi:=False;
end;

procedure TFrmSelSetModel.OpenLxData(htLx:string);  //打开合同类型数据
var
  TranSQL:string;
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存吗?',mtWarning,mbYesNoCancel,0) of
      mrYes:SaveBtn.Click;
      mrCancel:begin
        Exit;
      end;
    end;
  end;
  TranSQL:='合同类型='+addYH(htLx);
  ReplaceSQLSet(FQTHT,TranSQL);
  try
    FQTHT.Open;
    if FQTHT.RecordCount=0 then begin
      FQTHT.Append;
      SampleData(FQTHT,'合同类型',htLx);
    end;
    Modi:=False;
  except
    ShowADOCError;
  end;
end;

procedure TFrmSelSetModel.FQTHTNewRecord(DataSet: TDataSet);
begin
  SampleData(DataSet,'创建人',PuserName+' '+ DateTimeToStr(Now));
end;

procedure TFrmSelSetModel.FQTHTAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmSelSetModel.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if Modi then begin
    case MessageDlg('数据已经修改,需要保存吗?',mtWarning,mbYesNoCancel,0) of
      mrYes:SaveBtn.Click;
      mrCancel:begin
        CanClose:=False;
      end;
    end;
  end;
end;

procedure TFrmSelSetModel.DelBtnClick(Sender: TObject);
var
  Kdx,Cnt:Integer;
  sBt:string;
  Qry:TADOQuery;
begin
  Kdx:=ListBox1.ItemIndex;
  if Kdx=-1 then Exit;
  sBt:=ListBox1.Items.Strings[Kdx];
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Delete From F_其他合同 ';
  Qry.SQL.Add('Where 合同类型='+addYH(sBt));
  Qry.SQL.Add(' Or ISNULL(合同类型,'''')=''''');
  try
    try
      Cnt:=Qry.ExecSQL;
      ShowMessage('删除了 '+inttostr(Cnt)+' 条记录!');
    except
      ShowADOCError;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSelSetModel.SaveBtnClick(Sender: TObject);
begin
  if CheckMustInput(Self,'F_其他合同',FQTHT,'编码,合同类型,合同标题')=True then begin
    Abort;
    Exit;
  end;
  if FQTHT.State in [dsInsert,dsEdit] then FQTHT.Post;
  SvData.ADOC.BeginTrans;
  try
    FQTHT.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi:=False;
  except
    SvData.ADOC.RollbackTrans;
    if SaveAgain(FQTHT)=True then begin
      Modi:=False;
    end else begin
      ShowADOCError;
      Abort;
    end;
  end;
end;

procedure TFrmSelSetModel.Btn1Click(Sender: TObject);
begin
  if ListBox1.ItemIndex=-1 then begin
    ShowMessage('请先选择一条数据!');
    Exit;
  end;
  reValue:= Trim(ListBox1.Items.Strings[ListBox1.ItemIndex]);
  ModalResult:=mrOk;
end;

procedure TFrmSelSetModel.lxBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
  Kdx,Jdx:Integer;
begin
  Kdx:=ListBox1.ItemIndex;
  if Kdx=-1 then begin
    MessageDlg('错误:在编辑数据前请先选择一行数据!',mtError,[mbOK],0);
    Abort;
  end;
  ss:=VariantAsString(DisplayValue);
  Jdx:=ListBox1.Items.IndexOf(ss);
  if (Jdx<>-1) and (Jdx<>Kdx) then begin
    ErrorText:='['+ss+']数据重复,请重输!';
    Error:=True;
    Exit;
  end;
  ListBox1.Items.Strings[Kdx]:=ss;
  SampleData(FQTHT,'合同类型',ss);
  SampleData(FQTHT,'合同标题',ss);
end;

end.
