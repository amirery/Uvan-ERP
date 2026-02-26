unit Sel_SCEmp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, StdCtrls, CheckLst, AutoPnl, DB, ADODB;

type
  TFrmSelSCEmp = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    chkListBox1: TCheckListBox;
    Button1: TButton;
    Button2: TButton;
    OpenTimer: TTimer;
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    cdmEmp:TDataSet;
    PubList:TStrings;
  end;

var
  FrmSelSCEmp: TFrmSelSCEmp;

function SelSCEmps(vcdsEmp:TDataSet):TStrings;

implementation

{$R *.dfm}

uses Sv_Data, MyPublic, Values;

function SelSCEmps(vcdsEmp:TDataSet):TStrings;
var
  vList:TStrings;
begin
  Result := nil;
  vList:=TStringList.Create;
  FrmSelSCEmp := TFrmSelSCEmp.Create(Application);
  FrmSelSCEmp.cdmEmp := vcdsEmp;
  if FrmSelSCEmp.ShowModal=mrOk then begin
    vList.Assign(FrmSelSCEmp.PubList);
    Result := vList;
  end;
  FrmSelSCEmp.Free;
end;

procedure TFrmSelSCEmp.Button1Click(Sender: TObject);
var
  Jdx:Integer;
begin
  inherited;
  PubList.Clear;
  for Jdx := 0 to chkListBox1.Items.Count-1 do begin
    if chkListBox1.Checked[Jdx] then
      PubList.Add(chkListBox1.Items[Jdx]);
  end;
  ModalResult := mrOk;
end;

procedure TFrmSelSCEmp.FormCreate(Sender: TObject);
begin
  inherited;
  PubList := TStringList.Create;
end;

procedure TFrmSelSCEmp.OpenTimerTimer(Sender: TObject);
var
  sXM:string;
begin
  inherited;
  OpenTimer.Enabled := False;
  if Assigned(cdmEmp)=False then Exit;
  if cdmEmp.Active=False then Exit;
  cdmEmp.DisableControls;
  try
    chkListBox1.Items.Clear;
    cdmEmp.First;
    while not cdmEmp.Eof do begin
      sXM := GetSS(cdmEmp,'ÐÕÃû');
      if sXM<>'' then begin
        if chkListBox1.Items.IndexOf(sXM)=-1 then chkListBox1.Items.Add(sXM);
      end;
      cdmEmp.Next;
    end;
    cdmEmp.First;
  finally
    cdmEmp.EnableControls;
  end;
end;

end.
