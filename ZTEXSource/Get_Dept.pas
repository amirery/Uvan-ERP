unit Get_Dept;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, CheckLst, Buttons, DB, ADODB;

type
  TFrmGetDept = class(TForm)
    AutoPanel1: TAutoPanel;
    ListMc: TCheckListBox;
    ListBh: TCheckListBox;
    AutoPanel2: TAutoPanel;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure ListMcClickCheck(Sender: TObject);
    procedure ListMcClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    FChanging:Boolean;   //正在改变状态
    Procedure InitBm; //刷新部门列表
  public
    { Public declarations }
    aL:String;     //字段左边附加值 如: a.  B. 等
    aRes:String;    //返回的条件
  end;

Function GetDept(Owner:TForm=Nil;aL:String=''):String; {返回定义部门条件}

var
  FrmGetDept: TFrmGetDept;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function GetDept(Owner:TForm=Nil;aL:String=''):String; {返回定义部门条件}
Begin
  Result:='';
  FrmGetDept:=TFrmGetDept.Create(Owner);
  FrmGetDept.aL := al ;
  If FrmGetDept.ShowModal = MrOk Then Begin
    Result:=Trim(FrmGetDept.aRes);
  End;
  FrmGetDept.Free ;
  FrmGetDept:=Nil;
End;

Procedure TFrmGetDept.InitBm; //刷新部门列表
Var
  Idx:Integer;
  Qry:TAdoQuery;
  BmBh,BmMc:String;
Begin
  Qry:=TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC ;
  Qry.SQL.Text := 'Select DISTINCT 部门编号,部门名称 From 部门表';
  Qry.SQL.Add('Order By 部门编号,部门名称');
  Try
    Qry.Open ;
    ListBh.Clear ;
    ListMc.Clear ;
    While Not Qry.Eof Do Begin
      BmBh:=Trim(Qry.FieldByName('部门编号').AsString);
      BmMc:=Trim(Qry.FieldByName('部门名称').AsString);
      If BmMc<>'' Then Begin
        Idx:=ListMc.Items.Add(BmMc);
        ListBh.Items.Add(BmBh);
        ListMc.Checked[Idx]:=False;
        ListBh.Checked[Idx]:=False;
      End;
      Qry.Next;
    End;
    Qry.Close ;
  Finally
    Qry.Free;
  End;
End;

procedure TFrmGetDept.FormShow(Sender: TObject);
begin
  InitBm; //刷新部门列表
end;

procedure TFrmGetDept.ListMcClickCheck(Sender: TObject);
Var
  Idx:Integer;
begin
  If FChanging{正在改变状态} Then Exit;
  FChanging{正在改变状态}:=True;
  Idx:=ListMc.ItemIndex ;
  ListBh.Checked[Idx]:=ListMc.Checked[Idx];
end;

procedure TFrmGetDept.ListMcClick(Sender: TObject);
Var
  Idx:Integer;
begin
  If FChanging{正在改变状态} Then Begin
    FChanging{正在改变状态}:=False;
    Exit;
  End;
  FChanging{正在改变状态}:=True;
  Idx:=ListMc.ItemIndex ;
  ListMc.Checked[Idx]:= Not ListMc.Checked[Idx];
  ListBh.Checked[Idx]:=ListMc.Checked[Idx];
  FChanging{正在改变状态}:=False;
end;

procedure TFrmGetDept.BitBtn1Click(Sender: TObject);
Var
  Idx,Cnt:Integer;
  BmFld,S,SS:String;
begin
  Cnt:=0;
  al:=Trim(aL);
  If Rb1.Checked Then BmFld:='部门编号'
  Else BmFld:='部门名称';
  BmFld:=aL+BmFld;
  s:='';  ss:='';
  For Idx:=0 To ListMc.Count-1 Do Begin
    If ListMc.Checked[Idx] Then Begin
      Inc(Cnt);
      If Rb1.Checked Then Begin
         s:=ListBh.Items[Idx];
         If ss<>'' Then ss:=ss+',';
         ss:=ss+''''+s+'''';
      End Else Begin
         s:=ListMc.Items[Idx];
         If ss<>'' Then ss:=ss+',';
         ss:=ss+''''+s+'''';
      End;
    End;
  End;
  If Cnt=0 Then Begin
    ShowMessage('请至少选择一个部门!');
    Exit;
  End;
  If Cnt=1 Then Begin
    aRes:='('+BmFld+'='''+s+''')';
  End Else Begin
    If Trim(ss)='' Then ss:='''''';
    ss:='('+ss+')';
    aRes:='('+BmFld+' In '+ss+')';
  End;
  ModalResult:=MrOk;
end;

end.
