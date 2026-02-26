unit Export_Set;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, Buttons, RM_CmpReg, FileCtrl;

type
  TFrmExportSet = class(TForm)
    GroupBox1: TGroupBox;
    ChkBox1: TCheckListBox;
    Label1: TLabel;
    DirBox: TEdit;
    SpeedButton1: TSpeedButton;
    Label2: TLabel;
    FilterBox: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label3: TLabel;
    SpeedButton2: TSpeedButton;
    TPListBox: TCheckListBox;
    ChkAll: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure ChkAllClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmExportSet: TFrmExportSet;

implementation

uses MyPublic;

{$R *.dfm}

procedure TFrmExportSet.ChkAllClick(Sender: TObject);
var
  Idx:Integer;
begin
  for Idx:=0 to ChkBox1.Items.Count-1 do begin
    ChkBox1.Checked[Idx]:=ChkAll.Checked;
  end;
end;

procedure TFrmExportSet.FormShow(Sender: TObject);
var
  Idx,Kdx:Integer;
  ss:string;
begin
  FilterBox.Items.Clear;
  For Idx:=0 to RMFiltersCount - 1 do begin
    FilterBox.Items.Add(RMFilters(Idx).FilterDesc + '|' + RMFilters(Idx).FilterExt);
  end;
  ss:= GetINI('报表导出','导出格式','');
  Kdx:=FilterBox.Items.IndexOf(ss);
  if Kdx=-1 then Kdx:=0;
  FilterBox.ItemIndex:=Kdx;
end;

procedure TFrmExportSet.BitBtn1Click(Sender: TObject);
var
  Cnt,Idx:Integer;
  Dir,ss:string;
begin
  Cnt:=0;
  for Idx:=0 to ChkBox1.Items.Count-1 do begin
    if ChkBox1.Checked[Idx]=True then begin
      Inc(Cnt);
      Break;
    end;
  end;
  if Cnt=0 then begin
    ShowMessage('请先选择要导出的单据!');
    Exit;
  end;
  Dir:=Trim(DirBox.Text);
  if DirectoryExists(Dir)=False then begin
    if MessageDlg('目录:'+Dir+'不存在,需要建立吗?',mtWarning,[mbYes,mbCancel],0)<>MrYes then Exit;
    try
      MkDir(Dir);
    except
      Exit;
    end;
  end;
  ss:=FilterBox.Text;
  SetINI('报表导出','导出格式',ss,'');
  ModalResult:=mrOk;
end;

procedure TFrmExportSet.SpeedButton1Click(Sender: TObject);
var
  Dir:string;
begin
  Dir:='';
  if SelectDirectory('选择目录','',Dir) then begin
    DirBox.Text:=Dir;
  end;
end;

end.
