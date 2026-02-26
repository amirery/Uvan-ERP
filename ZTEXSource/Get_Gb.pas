Unit Get_GB;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, CheckLst, Buttons, DB, ADODB;

Type
  TFrmGetGb = Class(TForm)
    AutoPanel1: TAutoPanel;
    ListMc: TCheckListBox;
    AutoPanel2: TAutoPanel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    Procedure FormShow(Sender: TObject);
    Procedure ListMcClickCheck(Sender: TObject);
    Procedure ListMcClick(Sender: TObject);
    Procedure OkBtnClick(Sender: TObject);
  Private
    { Private declarations }
    FChanging: Boolean; //正在改变状态
    Procedure InitGb; //刷新国别或城市列表
  Public
    { Public declarations }
    aType:Integer;  //数据类型
    aL: String; //字段左边附加值 如: a.  B. 等
    aRes: String; //返回的条件
  End;

Function GetGb(aType:Integer;Owner: TForm = Nil; aL: String = ''): String; {返回定义国别或城市条件}

Var
  FrmGetGb: TFrmGetGb;

Implementation

Uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function GetGb(aType:Integer;Owner: TForm = Nil; aL: String = ''): String; {返回定义国别或城市条件}
Begin
  Result := '';
  FrmGetGb := TFrmGetGb.Create(Owner);
  FrmGetGb.aType:= aType;
  FrmGetGb.aL := al;
  If FrmGetGb.ShowModal = MrOk Then Begin
    Result := Trim(FrmGetGb.aRes);
  End;
  FrmGetGb.Free;
  FrmGetGb := Nil;
End;

Procedure TFrmGetGb.InitGb; //刷新国别或城市列表
Var
  Idx: Integer;
  Qry: TAdoQuery;
  GbMc: String;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select DISTINCT 英文名 From F_地区国别';
  Case aType Of
    0,2,3: Qry.SQL.Add('Where IsChina<>1');
    1:   Qry.SQL.Add('Where IsChina=1');
  End;
  Qry.SQL.Add('Order By 英文名');
  Try
    Qry.Open;
    ListMc.Clear;
    While Not Qry.Eof Do Begin
      GbMc := Trim(Qry.FieldByName('英文名').AsString);
      If GbMc <> '' Then Begin
        Idx := ListMc.Items.Add(GbMc);
        ListMc.Checked[Idx] := False;
      End;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
End;

Procedure TFrmGetGb.FormShow(Sender: TObject);
Begin
  Case aType Of
    0,2,3: AutoPanel2.Caption := '国别列表';
    1:   AutoPanel2.Caption := '城市列表';
  End;
  InitGb; //刷新国别或城市列表
End;

Procedure TFrmGetGb.ListMcClickCheck(Sender: TObject);
Begin
  If FChanging {正在改变状态} Then Exit;
  FChanging {正在改变状态} := True;
End;

Procedure TFrmGetGb.ListMcClick(Sender: TObject);
Var
  Idx: Integer;
Begin
  If FChanging {正在改变状态} Then Begin
    FChanging {正在改变状态} := False;
    Exit;
  End;
  FChanging {正在改变状态} := True;
  Idx := ListMc.ItemIndex;
  ListMc.Checked[Idx] := Not ListMc.Checked[Idx];
  FChanging {正在改变状态} := False;
End;

Procedure TFrmGetGb.OkBtnClick(Sender: TObject);
Var
  Idx, Cnt: Integer;
  GbFld, S, SS: String;
Begin
  Cnt := 0;
  al := Trim(aL);
  Case aType Of
    0,3: GbFld := '国别';
    1: GbFld := '城市';
    2: GbFld := '贸易国别';
    Else Exit;
  End;
  GbFld := aL + GbFld;
  s := '';
  ss := '';
  For Idx := 0 To ListMc.Count - 1 Do Begin
    If ListMc.Checked[Idx] Then Begin
      Inc(Cnt);
      s := ListMc.Items[Idx];
      If ss <> '' Then ss := ss + ',';
      ss := ss + '''' + s + '''';
    End;
  End;
  If Cnt = 0 Then Begin
    ShowMessage('请至少选择一个国别或城市!');
    Exit;
  End;
  If Cnt = 1 Then Begin
    aRes := '(Upper(' + GbFld + ')=''' + UpperCase(s) + ''')';
  End
  Else Begin
    If Trim(ss) = '' Then ss := '''''';
    ss := '(' + ss + ')';
    aRes := '(' + GbFld + ' In ' + ss + ')';
  End;
  ModalResult := MrOk;
End;

End.

