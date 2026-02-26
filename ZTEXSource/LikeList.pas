unit LikeList;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TFrmLikeList = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Bevel1: TBevel;
    ListBox1: TListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure ListBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmLikeList: TFrmLikeList;

implementation

uses MyPublic;

{$R *.DFM}

procedure TFrmLikeList.ListBox1Click(Sender: TObject);
Var
  Str1,Str2:String;
begin
  If ListBox1.Items.Count =0 then Exit ;
  Str1:=Trim(Edit1.Text);
  If ListBox1.ItemIndex =-1 Then ListBox1.ItemIndex := 0 ;
  Str2:=Trim(ListBox1.Items[ListBox1.ItemIndex]);
  Label3.Caption := FloattoStr(Str1LikeStr2(Str1,str2))+'%';
end;

procedure TFrmLikeList.FormShow(Sender: TObject);
begin
  ListBox1.OnClick(ListBox1) ;
end;

end.
