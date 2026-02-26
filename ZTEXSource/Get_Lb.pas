unit Get_Lb;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, CheckLst, Buttons, DB, ADODB;

type
  TFrmGetLB = class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    ListLB: TListBox;
    procedure FormShow(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure ListLBDblClick(Sender: TObject);
  private
    { Private declarations }
    Procedure InitLb; //刷新类别列表
  public
    { Public declarations }
    aL:String;     //字段左边附加值 如: a.  B. 等
    aRes:String;    //返回的条件
  end;

Function GetLb(Owner:TForm=Nil;aL:String=''):String; {返回定义类别条件}

var
  FrmGetLB: TFrmGetLB;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

Function GetLb(Owner:TForm=Nil;aL:String=''):String; {返回定义类别条件}
Begin
  Result:='';
  FrmGetLB:=TFrmGetLB.Create(Owner);
  FrmGetLB.aL := al ;
  If FrmGetLB.ShowModal = MrOk Then Begin
    Result:=Trim(FrmGetLB.aRes);
  End;
  FrmGetLB.Free ;
  FrmGetLB:=Nil;
End;

Procedure TFrmGetLB.InitLB; //刷新类别列表
Var
  Idx:Integer;
  Qry:TAdoQuery;
  LBMc:String;
Begin
  Qry:=TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC ;
  Qry.SQL.Text := 'Select DISTINCT 类别 From 产品表';
  Qry.SQL.Add('Order By 类别');
  Try
    Qry.Open ;
    ListLB.Clear ;
    While Not Qry.Eof Do Begin
      LBMc:=Trim(Qry.FieldByName('类别').AsString);
      Idx:=Pos('\',LbMc);
      If Idx>0 Then Delete(LbMc,Idx-1,Length(LbMc));
      LbMc:=Trim(LbMc);
      If (LBMc<>'') And (ListLb.Items.IndexOf(LbMc)=-1) Then Begin
        ListLB.Items.Add(LBMc);
      End;
      Qry.Next;
    End;
    Qry.Close ;
  Finally
    Qry.Free;
  End;
End;

procedure TFrmGetLB.FormShow(Sender: TObject);
begin
  InitLB; //刷新类别列表
end;

procedure TFrmGetLB.OkBtnClick(Sender: TObject);
Var
  LBFld,S:String;
begin
  If ListLB.ItemIndex = -1 Then Begin
    ShowMessage('请必须选择一个大类!');
    Exit;
  End;
  al:=Trim(aL);
  LBFld:='类别';
  LBFld:=aL+LBFld;
  s:=ListLB.Items[ListLB.ItemIndex];
  aRes:='('+LBFld+' Like '''+s+'\%'')';
  ModalResult:=MrOk;
end;

procedure TFrmGetLB.ListLBDblClick(Sender: TObject);
begin
  If ListLb.ItemIndex = -1 Then Exit;
  If Assigned(OkBtn.OnClick) Then
    OkBtn.Click ;
end;

end.
