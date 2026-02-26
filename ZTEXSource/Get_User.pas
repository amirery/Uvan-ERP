unit Get_User;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, CheckLst, Buttons, DB, ADODB, Menus;

type
  TFrmGetUser = class(TForm)
    AutoPanel1: TAutoPanel;
    ListMc: TCheckListBox;
    ListBh: TCheckListBox;
    AutoPanel2: TAutoPanel;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    PopupMenu1: TPopupMenu;
    SelAllMnu: TMenuItem;
    C1: TMenuItem;
    F1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure ListMcClickCheck(Sender: TObject);
    procedure ListMcClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SelAllMnuClick(Sender: TObject);
    procedure C1Click(Sender: TObject);
    procedure F1Click(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FChanging:Boolean;   //正在改变状态
    Procedure InitYwy; //刷新业务员列表
  public
    { Public declarations }
    aTyp:Integer;
    aL:String;     //字段左边附加值 如: a.  B. 等
    aRes:String;    //返回的条件
    DefaSel:String;   //默认的选择
    AdvUsers:string;  //扩展的用户列表
  end;

Function GetUser(Owner:TForm=Nil;aL:String=''):String; {返回定义业务员条件}
Function GetMultiUser(ADefaSel:String;vAdvUsers:string=''):string;   //返回多个业务员组合

var
  FrmGetUser: TFrmGetUser;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function GetUser(Owner:TForm=Nil;aL:String=''):String; {返回定义业务员条件}
Begin
  Result:='';
  FrmGetUser:=TFrmGetUser.Create(Owner);
  FrmGetUser.aL := al ;
  FrmGetUser.aTyp:=0;   //返回加上'()'
  If FrmGetUser.ShowModal = MrOk Then Begin
    Result:=Trim(FrmGetUser.aRes);
  End;
  FrmGetUser.Free ;
  FrmGetUser:=Nil;
End;

Function GetMultiUser(ADefaSel:String;vAdvUsers:string=''):string;   //返回多个业务员组合
Begin
  Result:='';
  with TFrmGetUser.Create(Application) do begin
    aTyp:=1;   //返回业务组合
    DefaSel:= ADefaSel ;
    AdvUsers := vAdvUsers;         //扩展的用户列表
    AutoPanel2.Visible := False;
    Rb2.Checked := True ;
    ListBh.Visible := False ;
    ListMc.Visible:=True;
    If ShowModal = MrOk Then Begin
      Result:=Trim(aRes);
    End;
    Free ;
  end;
  FrmGetUser:=Nil;
End;

Procedure TFrmGetUser.InitYwy; //刷新业务员列表
Var
  Idx,Jdx:Integer;
  Qry:TAdoQuery;
  YwyBh,YwyMc:String;
Begin
  Qry:=TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC ;
  Qry.SQL.Add('SELECT ''000'' as 编号,''所有人员'' as 姓名 ');
  Qry.SQL.Add('UNION ');
  Qry.SQL.Add('Select DISTINCT 编号,姓名 From 用户表 ');
  Qry.SQL.Add('Order By 编号,姓名 ');
  Try
    Qry.Open ;
    ListBh.Clear ;
    ListMc.Clear ;
    While Not Qry.Eof Do Begin
      YwyBh:=Trim(Qry.FieldByName('编号').AsString);
      YwyMc:=Trim(Qry.FieldByName('姓名').AsString);
      If YwyMc<>'' Then Begin
        Idx:=ListMc.Items.Add(YwyMc);
        ListBh.Items.Add(YwyBh);
        ListMc.Checked[Idx]:=False;
        ListBh.Checked[Idx]:=False;
        If Trim(DefaSel)<>'' then begin
          ListMc.Checked[Idx]:= (Pos(';'+YwyMc+';',DefaSel)>0) or (Pos(':'+YwyMc+';',DefaSel)>0);
          ListBh.Checked[Idx]:= (Pos(';'+YwyMc+';',DefaSel)>0) or (Pos(':'+YwyMc+';',DefaSel)>0);
        end;
      End;
      Qry.Next;
    End;
    if Trim(AdvUsers)<>'' then begin
      SetStrToList(AdvUsers,DSQL);
      for Jdx := 0 to DSQL.Count - 1 do begin
        YwyMc := DSQL.Strings[Jdx];
        YwyBh := DSQL.Strings[Jdx];
        Idx:=ListMc.Items.Add(YwyMc);
        ListBh.Items.Add(YwyBh);
        ListMc.Checked[Idx]:=False;
        ListBh.Checked[Idx]:=False;
        If Trim(DefaSel)<>'' then begin
          ListMc.Checked[Idx]:= (Pos(';'+YwyMc+';',DefaSel)>0) or (Pos(':'+YwyMc+';',DefaSel)>0);
          ListBh.Checked[Idx]:= (Pos(';'+YwyMc+';',DefaSel)>0) or (Pos(':'+YwyMc+';',DefaSel)>0);
        end;
      end;
    end;
    Qry.Close ;
  Finally
    Qry.Free;
  End;
End;

procedure TFrmGetUser.F1Click(Sender: TObject);
Var
  Idx:Integer;
begin
  If FChanging{正在改变状态} Then Exit;
  FChanging{正在改变状态}:=True;
  for Idx := 0 to ListMc.Items.Count - 1 do begin
    ListMc.Checked[Idx]:= not ListMc.Checked[Idx];
    ListBh.Checked[Idx]:=ListMc.Checked[Idx];
  end;
  FChanging{正在改变状态}:=False;
end;

procedure TFrmGetUser.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ssCtrl in Shift then begin
    if Key in [Word('a'),Word('A')] then begin
      SelAllMnu.Click;
    end;
  end;
end;

procedure TFrmGetUser.FormShow(Sender: TObject);
begin
  InitYwy; //刷新业务员列表
end;

procedure TFrmGetUser.ListMcClickCheck(Sender: TObject);
//Var
//  Idx:Integer;
begin
//  If FChanging{正在改变状态} Then Exit;
//  FChanging{正在改变状态}:=True;
//  Idx:=ListMc.ItemIndex ;
//  ListBh.Checked[Idx]:=ListMc.Checked[Idx];
//  FChanging{正在改变状态}:=False;
end;

procedure TFrmGetUser.ListMcClick(Sender: TObject);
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

procedure TFrmGetUser.SelAllMnuClick(Sender: TObject);
Var
  Idx:Integer;
begin
  If FChanging{正在改变状态} Then Exit;
  FChanging{正在改变状态}:=True;
  for Idx := 0 to ListMc.Items.Count - 1 do begin
    ListMc.Checked[Idx]:= True;
    ListBh.Checked[Idx]:=ListMc.Checked[Idx];
  end;
  FChanging{正在改变状态}:=False;
end;

procedure TFrmGetUser.BitBtn1Click(Sender: TObject);
Var
  Idx,Cnt:Integer;
  YwyFld,S,SS:String;
begin
  Cnt:=0;
  al:=Trim(aL);
  If Rb1.Checked Then YwyFld:='业务员编号'
  Else YwyFld:='业务员名称';
  YwyFld:=aL+YwyFld;
  s:='';  ss:='';
  if aTyp=0 then begin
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
    ShowMessage('请至少选择一个业务员!');
    Exit;
  End;
  If Cnt=1 Then Begin
    aRes:='('+YwyFld+'='''+s+''')';
  End Else Begin
    If Trim(ss)='' Then ss:='''''';
    ss:='('+ss+')';
    aRes:='('+YwyFld+' In '+ss+')';
  End;
  end;
  if aTyp=1 then begin
    s:='';  ss:=';';
    For Idx:=0 To ListMc.Count-1 Do Begin
      If ListMc.Checked[Idx] Then Begin
         s:=ListMc.Items[Idx];
         ss:=ss+S+';';
      End;
    End;
    if SS=';' then SS:='';
    aRes:=Trim(SS);
  end;
  ModalResult:=MrOk;
end;

procedure TFrmGetUser.C1Click(Sender: TObject);
Var
  Idx:Integer;
begin
  If FChanging{正在改变状态} Then Exit;
  FChanging{正在改变状态}:=True;
  for Idx := 0 to ListMc.Items.Count - 1 do begin
    ListMc.Checked[Idx]:= False;
    ListBh.Checked[Idx]:=ListMc.Checked[Idx];
  end;
  FChanging{正在改变状态}:=False;


end;

end.
