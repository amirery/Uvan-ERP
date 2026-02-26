unit Get_TJ_Users;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMemo, cxCheckListBox, Buttons, ImgList, cxGraphics,
  DB, ADODB, Menus, cxMaskEdit, cxDropDownEdit;

type
  TFrmGetTJUsers = class(TFrmBase)
    GroupBox1: TGroupBox;
    BtmPnl: TAutoPanel;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    BoxSub: TcxTextEdit;
    Label2: TLabel;
    BoxMemo: TcxMemo;
    BoxManChk: TcxCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cxImageList1: TcxImageList;
    OpenTimer: TTimer;
    PopupMenu1: TPopupMenu;
    SelAllMnu: TMenuItem;
    UnSelAllMnu: TMenuItem;
    UnSelMnu: TMenuItem;
    lbl1: TLabel;
    boxSPMAN: TcxComboBox;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SelAllMnuClick(Sender: TObject);
    procedure UnSelAllMnuClick(Sender: TObject);
    procedure UnSelMnuClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure FreshManBoxItems;  //刷新人员列表
  public
    { Public declarations }
    function GetSelUses:string; //返回所选择的用户名列表 
  end;

var
  FrmGetTJUsers: TFrmGetTJUsers;

function GetTJUser(var Mess:String;var MessMemo:string;var ExamMan:string):string;  //获取需要提交的用户列表

implementation

uses Sv_Data, MyPublic;

{$R *.dfm}

{ TFrmGetTJUsers }

function GetTJUser(var Mess:String;var MessMemo:string;var ExamMan:string):string;  //获取需要提交的用户列表
begin
  Result := '';
  with TFrmGetTJUsers.Create(Application) do begin
    BoxSub.Text := Mess;
    BoxMemo.Text := MessMemo;
    boxSPMAN.Text := ExamMan;
    if ShowModal=mrOk then begin
      Mess := BoxSub.Text;
      MessMemo := BoxMemo.Text;
      ExamMan := boxSPMAN.Text;
      Result := GetSelUses;
    end;
    Free;
  end;
end;

procedure TFrmGetTJUsers.BitBtn1Click(Sender: TObject);
var
  Idx,SelCnt:Integer;
begin
  inherited;
  SelCnt := 0;
  for Idx := 0 to BoxManChk.Items.Count - 1 do begin
    if BoxManChk.Items[Idx].Checked then begin
      inc(SelCnt);
      Break;
    end;
  end;
  if SelCnt=0 then begin
    MessageWarning('请选择权提交的用户名');
    Exit;
  end;
  if Trim(BoxMemo.Text)='' then begin
//    MessageWarning('请输入备注,如:此次修改何许内容.');
//    Exit;
  end;
  ModalResult := mrOk;
end;

procedure TFrmGetTJUsers.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  case Key of
    Word('A'),Word('a'): begin
          if ssCtrl in Shift then begin
            SelAllMnu.Click;
          end;
       end;
  end;
end;

procedure TFrmGetTJUsers.FreshManBoxItems;
var
  Qry:TADOQuery;
  XM:string;
  XB:Boolean;
begin
  BoxManChk.Items.BeginUpdate;
  boxSPMAN.Properties.Items.Clear;
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 姓名,性别 From 用户表 Order By 姓名';
    Qry.Open;
    Qry.First;
    BoxManChk.Items.Clear;
    while not Qry.Eof do begin
      XM := GetSS(Qry,'姓名');
      XB := GetBB(Qry,'性别');
      boxSPMAN.Properties.Items.Add(XM);
      With BoxManChk.Items.Add do begin
        Text := XM;
        if XB=True then ImageIndex := 0    //男
        else ImageIndex := 1 ;             //女
        if Pos(XM,boxSPMAN.Text)>0 then begin
          Checked := True;
        end;
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    BoxManChk.Items.EndUpdate;
    Qry.Free;
  end;
end;

function TFrmGetTJUsers.GetSelUses: string;
var
  Idx:Integer;
  Users:string;
begin
  Users := '';
  for Idx := 0 to BoxManChk.Items.Count - 1 do begin
    if BoxManChk.Items[Idx].Checked = True then begin
      if Users<>'' then Users := Users + ';';
      Users := Users + BoxManChk.Items[Idx].Text;
    end;
  end;
  Result := Users;
end;

procedure TFrmGetTJUsers.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshManBoxItems;  //刷新人员列表
end;

procedure TFrmGetTJUsers.SelAllMnuClick(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  for Idx := 0 to BoxManChk.Items.Count - 1 do begin
    BoxManChk.Items[Idx].Checked := True;
  end;
end;

procedure TFrmGetTJUsers.UnSelAllMnuClick(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  for Idx := 0 to BoxManChk.Items.Count - 1 do begin
    BoxManChk.Items[Idx].Checked := False;
  end;
end;

procedure TFrmGetTJUsers.UnSelMnuClick(Sender: TObject);
var
  Idx:Integer;
begin
  inherited;
  for Idx := 0 to BoxManChk.Items.Count - 1 do begin
    BoxManChk.Items[Idx].Checked := not BoxManChk.Items[Idx].Checked;
  end;
end;

end.
