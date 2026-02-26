unit ShowMemou;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Easysize, fcButton, fcImgBtn, ExtCtrls, StdCtrls, DBCtrls, Buttons, DB,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo, cxDBEdit ;

type
  TShowMemoFrm = class(TForm)
    DBMemo1: TDBMemo;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

{说明:编辑备注 SHOWMEMO(源备注控件;窗体标题；是否允许修改):返回字段符串}
Function ShowDBMemo(SouDbMemo: TDbMemo; CaptionMsg: String; AllowModiFy: Boolean): String; overload;
Function ShowDBMemo(SouDbMemo: TcxDbMemo; CaptionMsg: String; AllowModiFy: Boolean): String; overload;
Function ShowDBMemo(dSource:TDataSource; Fld,CaptionMsg: String; AllowModiFy: Boolean): String; overload;

var
  ShowMemoFrm: TShowMemoFrm;

implementation

{$R *.DFM}

{说明:编辑备注 SHOWMEMO(源备注控件;窗体标题;是否允许修改):返回字段符串}
Function ShowDBMemo(SouDbMemo: TcxDbMemo; CaptionMsg: String; AllowModiFy: Boolean): String;
begin
  Result := ShowDBMemo(SouDbMemo.DataBinding.DataSource,
         SouDbMemo.DataBinding.DataField,CaptionMsg,AllowModiFy);
end;

Function ShowDbMemo(SouDbMemo: TDbMemo; CaptionMsg: String; AllowModiFy: Boolean): String;
begin
  Result := ShowDBMemo(SouDbMemo.DataSource,
             SouDbMemo.DataField,CaptionMsg,AllowModiFy);
end;


Function ShowDBMemo(dSource:TDataSource; Fld,CaptionMsg: String; AllowModiFy: Boolean): String;
Var
  DataSet: TDataSet;
Begin
  DataSet := dSource.DataSet;
  If DataSet = Nil Then
    Exit;
  If Fld = '' Then
    Exit;
  If Not DataSet.CanModify Then
    AllowModify := False;
  If Not (Dataset.FieldByName(Fld).DataType In [FtString, FtMemo]) Then
    Exit;
  ShowMemoFrm := TShowMemoFrm.Create(Application);
  ShowMemoFrm.DBMemo1.DataField := Fld;
  ShowMemoFrm.DBMemo1.DataSource := dSource;
  If Trim(CaptionMsg) = '' Then
    CaptionMsg := '正在编辑[' + FLD + ']';
  ShowMemofrm.Caption := CaptionMsg;
  ShowMemoFrm.DBMemo1.ReadOnly := Not AllowModiFy;
  If AllowModiFy Then
    ShowMemoFrm.DBMemo1.Color := ClWhite
  Else
    ShowMemoFrm.DBMemo1.Color := ClBtnFace;
  If ShowMemoFrm.ShowModal = Mrok Then
  Begin
    If DataSet.CanModify Then
    Begin
      DataSet.Edit;
      DataSet.FieldByName(Fld).AsString := ShowMemoFrm.DBMemo1.Text;
    End;
    Result := ShowMemoFrm.DBMemo1.Text;
  End
  Else
    Result := '';
  ShowMemoFrm.Free;
End;


procedure TShowMemoFrm.FormShow(Sender: TObject);
Var
  S:String;
begin
  s:=TrimRight(DbMemo1.Text);
  Sendmessage(DbMemo1.Handle, EM_SETSEL, Length(S), Length(s)+1);
end;

procedure TShowMemoFrm.BitBtn1Click(Sender: TObject);
begin
  ModalResult := MrOk ;

end;

procedure TShowMemoFrm.BitBtn2Click(Sender: TObject);
begin
  If DbMemo1.Modified Then DbMemo1.Undo ;
  ModalResult := MrCanCel ;

end;

end.
