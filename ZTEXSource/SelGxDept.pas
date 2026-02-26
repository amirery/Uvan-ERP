unit SelGxDept;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, cxControls, cxContainer, cxCheckListBox,
  DB, ADODB;

type
  TFrmSelGXDept = class(TForm)
    pnl1: TPanel;
    chk1: TCheckBox;
    btn1: TButton;
    btn2: TButton;
    ListBox1: TcxCheckListBox;
    tmrOpen: TTimer;
    procedure tmrOpenTimer(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure ListBox1DblClick(Sender: TObject);
    procedure chk1Click(Sender: TObject);
  private
    { Private declarations }
    procedure FreshListBox;  //刷新部门列表 
    procedure FreshDefaItems;  //刷新默认的部门
    function GetCheckedItems:string;   //获取已选择列表 
  public
    { Public declarations }
    SelDepts:string;
  end;

function SelGXDepts:string;

var
  FrmSelGXDept: TFrmSelGXDept;

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function SelGXDepts:string;
begin
  Result :='';
  With TFrmSelGXDept.Create(Application) do begin
    if ShowModal=mrOk then begin
      Result := SelDepts;    // ';包装;';
    end;
    Free;
  end;
end;


{ TFrmSelGXDept }

procedure TFrmSelGXDept.btn1Click(Sender: TObject);
begin
  SelDepts := GetCheckedItems;   //获取已选择列表
  ModalResult := mrOk;
end;

procedure TFrmSelGXDept.btn2Click(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmSelGXDept.chk1Click(Sender: TObject);
var
  Idx:Integer;
  Itm:TcxCheckListBoxItem;
begin
  if chk1.Checked=True then Begin
    for Idx := 0 to ListBox1.Items.Count - 1 do begin
      Itm := ListBox1.Items[Idx];
      Itm.Checked := True;
    end;
  End else begin
    for Idx := 0 to ListBox1.Items.Count - 1 do begin
      Itm := ListBox1.Items[Idx];
      Itm.Checked := False;
    end;
  end;   
end;

procedure TFrmSelGXDept.FreshDefaItems;
var
  sDefa,sDept:string;
  Idx:Integer;
  Itm:TcxCheckListBoxItem;
begin
  sDefa := GetINI('配置','默认工序部门','');
  try
    ListBox1.Items.BeginUpdate;
    for Idx := 0 to ListBox1.Items.Count - 1 do begin
      Itm := ListBox1.Items[Idx];
      sDept := Trim(Itm.Text)+';';
      Itm.Checked := (Pos(sDept,sDefa)>0);
    end;
  finally
    ListBox1.Items.EndUpdate;
  end;
end;

procedure TFrmSelGXDept.FreshListBox;
var
  Qry:TadoQuery;
  sGX,sDept,sText:string;
  Itm:TcxCheckListBoxItem;
begin
  Qry := CreateAdoQ();
  try
    ListBox1.Items.BeginUpdate;
    ListBox1.Items.Clear;
    Qry.SQL.Add('SELECT 所属部门,工序名称,部门编号,工序编号 FROM F_车间工序 ');
    Qry.SQL.Add('WHERE ISNULL(工序名称,SPACE(0))>SPACE(0) ');
    Qry.SQL.Add('ORDER BY 部门编号,所属部门,工序编号,工序名称,ID ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sGX := GetSS(Qry,'工序名称');
      sDept := GetSS(Qry,'所属部门');
      if SameText(sGX,sDept)=False then begin
        sText := '  '+sGx;
      end else begin
        sText := sGX;
      end;
      Itm := ListBox1.Items.Add;
      Itm.Text := sText;
      Itm.Checked := False;
      Qry.Next;
    end;
    Qry.Close;
  finally
    ListBox1.Items.EndUpdate;
    Qry.Free;
  end;
  FreshDefaItems;  //刷新默认的部门

end;

function TFrmSelGXDept.GetCheckedItems: string;
var
  sDefa,sDept:string;
  Idx:Integer;
  Itm:TcxCheckListBoxItem;
begin
  sDefa :=';';
  for Idx := 0 to ListBox1.Items.Count - 1 do begin
    Itm := ListBox1.Items[Idx];
    if Itm.Checked then begin
      sDept := TRIM(Itm.Text);
      sDefa := sDefa + sDept +';';
    end;
  end;
  if sDefa<>';' then begin
    SetINI('配置','默认工序部门',sDefa,'');
  end;
  Result := sDefa;
end;

procedure TFrmSelGXDept.ListBox1DblClick(Sender: TObject);
var
  Kdx,Jdx:Integer;
  sTxt:string;
  vChk,toChk:Boolean;
begin
  Kdx := ListBox1.ItemIndex;
  if Kdx=-1 then Exit;

  sTxt := ListBox1.Items[Kdx].Text;
  if Copy(sTxt,1,1)=' ' then Exit;

  vChk := ListBox1.Items[Kdx].Checked;
  toChk := not vChk;

  for Jdx := Kdx+1 to ListBox1.Items.Count do begin
    if Jdx>=ListBox1.Items.Count then Break;
    sTxt := ListBox1.Items[Jdx].Text;
    if Copy(sTxt,1,1)<>' ' then Break;
    ListBox1.Items[Jdx].Checked := toChk;
  end;
end;

procedure TFrmSelGXDept.tmrOpenTimer(Sender: TObject);
begin
  tmrOpen.Enabled := False;
  FreshListBox;
end;

end.
