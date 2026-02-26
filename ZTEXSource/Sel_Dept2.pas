unit Sel_Dept2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxCheckListBox,
  DB, ADODB, StdCtrls;

type
  TFrmSelDept2 = class(TFrmBase)
    ListBox1: TcxCheckListBox;
    AutoPanel1: TAutoPanel;
    OpenTimer: TTimer;
    CheckBox1: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    procedure OpenTimerTimer(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
    procedure FreshDeptList;
  public
    { Public declarations }
    Depts:String;
    DeptSET:TDataset;
  end;

function MySelDept2(dSet:TDataSet):string;

var
  FrmSelDept2: TFrmSelDept2;

implementation

uses
  Sv_Data, MyPublic;

{$R *.dfm}

function MySelDept2(dSet:TDataSet):string;
begin
  Result:=',';
  FrmSelDept2:=TFrmSelDept2.Create(Application.MainForm);
  FrmSelDept2.DeptSET := dSet;
  if FrmSelDept2.ShowModal=mrOk then begin
    Result := FrmSelDept2.Depts;
  end;
  FrmSelDept2.Free;
end;

procedure TFrmSelDept2.Button1Click(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  Depts:=',';
  for Idx := 0 to ListBox1.Items.Count - 1 do begin
    if ListBox1.Items[Idx].Checked then begin
      Depts := Depts+ListBox1.Items[Idx].Text+',';
    end;
  end;
  if Depts=',' then begin
    MessageError('请选择部门或组别！');
    Exit;
  end;
  ModalResult := mrOk;
end;

procedure TFrmSelDept2.Button2Click(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmSelDept2.CheckBox1Click(Sender: TObject);
var
  toChk:Boolean;
  Idx:Integer;
begin
  inherited;
  toChk := CheckBox1.Checked;
  for Idx := 0 to ListBox1.Items.Count - 1 do begin
    ListBox1.Items[Idx].Checked := toChk;
  end;
end;

procedure TFrmSelDept2.FreshDeptList;
var
  Mark:TBookmark;
  sDept,DeptFld:string;
begin
  DeptFld:='所属部门';
  if Assigned(DeptSET)=False then Exit;
  if DeptSET.Active=False then Exit;
  Mark := DeptSET.GetBookmark;
  try
    DeptSET.DisableControls;
    DeptSET.First;
    while not DeptSET.Eof do begin
      sDept := Trim(DeptSET.FieldByName(DeptFld).AsString);
      if (ListBox1.Items.IndexOf(sDept)=-1) and (sDept<>'') then begin
        ListBox1.Items.Add.Text := sDept;
      end;
      DeptSET.Next;
    end;
    DeptSET.GotoBookmark(Mark);
    if ListBox1.Items.Count>0 then begin
      ListBox1.ItemIndex := 0;
      ListBox1.Items[0].Checked := True;
    end;
  finally
    DeptSET.EnableControls;
  end;
end;

procedure TFrmSelDept2.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshDeptList;

end;

end.
