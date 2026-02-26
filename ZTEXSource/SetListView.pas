unit SetListView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, RXCtrls, Menus;

type
  TFrmSetView = class(TForm)
    Box1: TRxCheckListBox;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    procedure N1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSetView: TFrmSetView;

implementation

{$R *.DFM}

procedure TFrmSetView.N1Click(Sender: TObject);
Var
  i:Integer;
begin
  For i:=0 To Box1.Items.Count -1 Do
    Box1.Checked[i] := False ;
end;

procedure TFrmSetView.N3Click(Sender: TObject);
Var
  i:Integer;
begin
  For i:=0 To Box1.Items.Count -1 Do
    Box1.Checked[i] := True ;
end;

procedure TFrmSetView.SpeedButton1Click(Sender: TObject);
Var
  Idx:Integer;
  Txt:String;
  Chk:Boolean;
begin
  If Box1.ItemIndex <=0 Then Exit;
  Idx:=Box1.ItemIndex ;
  Chk:=Box1.Checked[Idx];
  Txt:=Box1.Items[Idx];
  Box1.Items.Delete(Idx);
  Idx:=Idx-1;
  Box1.Items.Insert(Idx,Txt);
  Box1.Checked[Idx]:=Chk;
  Box1.ItemIndex := Idx ;
end;

procedure TFrmSetView.SpeedButton2Click(Sender: TObject);
Var
  Idx:Integer;
  Txt:String;
  Chk:Boolean;
begin
  If Box1.ItemIndex >=Box1.Items.Count-1 Then Exit;
  Idx:=Box1.ItemIndex ;
  Chk:=Box1.Checked[Idx];
  Txt:=Box1.Items[Idx];
  Box1.Items.Delete(Idx);
  Idx:=Idx+1;
  Box1.Items.Insert(Idx,Txt);
  Box1.Checked[Idx]:=Chk;
  Box1.ItemIndex := Idx ;
end;

end.
