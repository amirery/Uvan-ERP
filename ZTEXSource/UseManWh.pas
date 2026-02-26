unit UseManWh;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, DB, ADODB, Buttons;

type
  TFrmUseManWh = class(TForm)
    GroupBox1: TGroupBox;
    ChkBox1: TCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure FreshCanUseTbl; //刷亲朋可维护表的列表
  public
    { Public declarations }
    ReList:TStrings;
  end;

function GetCanUseWhTbl:TStrings;   //获复可维护的表列表

var
  FrmUseManWh: TFrmUseManWh;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

function GetCanUseWhTbl:TStrings;   //获复可维护的表列表
var
  RList:TStrings;
begin
  Result:=nil;
  With TFrmUseManWh.Create(Application) do begin
    If ShowModal=MrOk then begin
      RList:=TStringList.Create;
      if Assigned(ReList) then
        RList.Assign(ReList);
      Result:=RList;
    end;
    Free;
  end;
end;

procedure TFrmUseManWh.FreshCanUseTbl; //刷亲朋可维护表的列表
var
  Qry:TADOQuery;
  Kdx:Integer;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''使用人员'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    ChkBox1.Items.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Kdx:=ChkBox1.Items.Add(Trim(Qry.FIeldByName('name').AsString));
      ChkBox1.Checked[Kdx]:=True;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmUseManWh.FormShow(Sender: TObject);
begin
  FreshCanUseTbl; //刷亲朋可维护表的列表
end;

procedure TFrmUseManWh.BitBtn1Click(Sender: TObject);
var
  Idx:Integer;
begin
  if not Assigned(ReList) then ReList:=TStringList.Create;
  ReList.Clear;
  for Idx:=0 to ChkBox1.Items.Count-1 do begin
    if ChkBox1.Checked[Idx]=True then
      ReList.Add(ChkBox1.Items[Idx]);
  end;
  if ReList.Count<=0 then begin
    ShowMessage('要维护数据,请至少选择一个表!');
    Exit;
  end;
  ModalResult:=mrOk;
end;

procedure TFrmUseManWh.FormDestroy(Sender: TObject);
begin
  if Assigned(ReList) then ReList.Free;
end;

end.
