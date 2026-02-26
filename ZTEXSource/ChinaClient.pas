unit ChinaClient;

interface    

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, fcButton, fcImgBtn, ADODB, DBCtrls, Buttons, Db,
  fcTreeView, ImgList, Grids, DBGridEh;

type
  TzypNeoBorderIcons=Array [1..4] of Boolean;

  TFrmChinaClient = class(TForm)
    ImageActiveLeftTop: TImage;
    ImageDeactiveLeftTop: TImage;
    ImageActiveTop: TImage;
    ImageDeactiveTop: TImage;
    ImageActiveRightTop: TImage;
    ImageDeactiveRightTop: TImage;
    ImageLeft: TImage;
    ImageRight: TImage;
    ImageLeftBottom: TImage;
    ImageRightBottom: TImage;
    ImageBottom: TImage;
    MainPanel: TPanel;
    ImageIcon: TImage;
    ImageMin: TImage;
    ImageMax: TImage;
    ImageNormal: TImage;
    ImageClose: TImage;
    LabelCaption: TLabel;
    ImgHelp: TImage;
    ClientTree: TfcTreeView;
    ClientQuery2: TADOQuery;
    ClientQuery: TADOQuery;
    DataSource1: TDataSource;
    QuerySet: TADOQuery;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label10: TLabel;
    ImageList1: TImageList;
    Bevel1: TBevel;
    Edit1: TEdit;
    DBGridEh1: TDBGridEh;
    SeeTbl: TADODataSet;
    SeeTblS: TDataSource;
    procedure FormCreate(Sender: TObject);

    procedure SetCanResize(value:Boolean);
    function  GetcanResize:Boolean;
    procedure SetBorderIcons;
    procedure ImageCloseClick(Sender: TObject);
    procedure ImageMinClick(Sender: TObject);
    procedure ImageIconDblClick(Sender: TObject);
    procedure ImageMaxClick(Sender: TObject);
    procedure ImageNormalClick(Sender: TObject);
    procedure ImageActiveTopMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ImageActiveTopMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure ImageActiveTopMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ClientTreeChange(TreeView: TfcCustomTreeView;
      Node: TfcTreeNode);
    procedure ClientTreeDblClick(TreeView: TfcCustomTreeView;
      Node: TfcTreeNode; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);
    procedure SeeTblAfterScroll(DataSet: TDataSet);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEh1DblClick(Sender: TObject);

  private
    { Private declarations }
    NoRun:Boolean;
    FP,FOldP:TPoint;
    FDetax,FDetaY:Integer;
    FCanResize,FisDown:Boolean;
    FzypNeoBorderIcons:TZypNeoBorderIcons;
    IsSearch:Boolean;

    procedure CreateClientNode(PNode:TfcTreeNode);
    Procedure CreateNode;   //建立树结点


  public
    { Public declarations }
    procedure WndProc(var Msg:TMessage);override;
    procedure WMNCHitTest(var Msg:TWMNCHitTest);message WM_NCHITTEST;

  end;

var
  FrmChinaClient: TFrmChinaClient;

implementation

uses Sv_Data, MyPublic;

{$R *.DFM}
const
  cIconTop=6;

/////---------------------
////----------------------
procedure TFrmChinaClient.CreateClientNode(PNode:TfcTreeNode);
var CurNode:TfcTreeNode;
begin
  with ClientQuery2 do begin
     close;
     sql.clear;
     if Pnode.text='无城市' then
	Sql.add('Select * from Client Where ((城市 is Null) or (城市=''''))')
     else
	Sql.add('select * from Client where (城市='''+trim(Pnode.Text)+''')');
     Sql.add(' and (国别=''中国'')');
     open;

     while not eof do begin
	if trim(fieldbyname('名称').asstring)<>'' then begin
	   CurNode:=ClientTree.Items.AddChild(PNode,trim(fieldbyname('名称').asstring));
	   CurNode.StringData:=fieldbyname('编号').asstring;
	   CurNode.ImageIndex:=0;
	   CurNode.SelectedIndex:=1;
	end;
	next;
     end;
  end;
end;

Procedure TFrmChinaClient.CreateNode;   //建立树结点
Var CNode:TfcTreeNode;
    CNodeText:String;
Begin
  NoRun:=True ;
  With ClientQuery do Begin
     Close;
     Sql.clear;
     Sql.Add('Select DISTINCT 城市 from Client Where 国别=''中国''');
     Open;

     While Not Eof do Begin
	CNodeText:=trim(fieldbyname('城市').asstring);
	if CNodeText<>'' then begin
	   CNode:=ClientTree.Items.Add(Nil,CNodeText);
	   CNode.StringData:='*&^%$#$^#$^#$^#^#^@#!~@!';
	   CNode.ImageIndex:=2;
	   CNode.SelectedIndex:=3;
	   CreateClientNode(CNode);  //建立该组的客户结点
	end;
	Next;
     End;

     CNodeText:='无城市';
     CNode:=ClientTree.Items.AddChild(Nil,'无城市');
     CNode.StringData:='*&^%$#$^#$^#$^#^#^@#!~@!';
     CNode.ImageIndex:=2;
     CNode.SelectedIndex:=3;
     CreateClientNode(CNode);  //建立该组的客户结点

  End;
  NoRun:=False;
End;
////----------------------
////----------------------

procedure TFrmChinaClient.WndProc(var Msg:TMessage);
begin
inherited WndProc(Msg);

if Msg.Msg=WM_ACTIVATE then
  begin
  MainPanel.Visible := True ;
  case Msg.WParamLo of
    WA_ACTIVE,WA_CLICKACTIVE:
      begin
        ImageActiveLeftTop.Visible := True ;
        ImageActiveTop.Visible := True ;
        ImageActiveRightTop.Visible := True ;
        ImageDeactiveLeftTop.Visible := False ;
        ImageDeactiveTop.Visible := False ;
        ImageDeactiveRightTop.Visible := False ;
      end;
    WA_INACTIVE:
      begin
        ImageActiveLeftTop.Visible := False ;
        ImageActiveTop.Visible := False ;
        ImageActiveRightTop.Visible := False ;
        ImageDeactiveLeftTop.Visible := True ;
        ImageDeactiveTop.Visible := True ;
        ImageDeactiveRightTop.Visible := True ;
      end;
    end;
  end;
end;

procedure TFrmChinaClient.WMNCHitTest(var Msg:TWMNCHitTest);
var
  pt:TPoint;
begin
  if (GetCanReSize=False) or (WindowState<>wsNormal) then begin
    inherited;
    exit;
  end;
  pt:=Point(Msg.xPos,Msg.yPos);
  pt:=ScreenToClient(pt);
  if (pt.x<5) and (pt.y<5) then Msg.Result:=htTopLeft
  else if (pt.x>width-5) and (pt.y<5) then Msg.Result:=htTopRight
  else if (pt.x>width-5) and (pt.y>height-5) then Msg.Result:=htBottomRight
  else if (pt.x<5) and (pt.y>height-5) then Msg.Result:=htBottomLeft
  else if (pt.x<5) then Msg.Result:=htLeft
  else if (pt.y<5) then Msg.Result:=htTop
  else if (pt.x>width-5) then Msg.Result:=htRight
  else if (pt.y>height-5) then Msg.Result:=htBottom
  else inherited;
end;

procedure TFrmChinaClient.SetCanResize(value:Boolean);
begin
  if FCanResize<>value then FCanResize:=value;
end;

function TFrmChinaClient.GetcanResize;
begin
  Result:=FCanResize;
end;

procedure TFrmChinaClient.SetBorderIcons;
Var
  SetRight:Integer;
begin
  FzypNeoBorderIcons[1] := biSystemMenu in BorderIcons ;
  ImageIcon.Visible:= FzypNeoBorderIcons[1];
  ImageIcon.Enabled:= FzypNeoBorderIcons[1];
  ImageIcon.Top := cIconTop ;
  ImageIcon.Left := 6 ;
  FzypNeoBorderIcons[2]:= biMaximize in BorderIcons ;
  FzypNeoBorderIcons[3]:= biMinimize in BorderIcons ;
  FzypNeoBorderIcons[4]:= biHelp in BorderIcons ;

  ImageClose.Visible:=FzypNeoBorderIcons[1];
  ImageClose.Enabled:=FzypNeoBorderIcons[1];
  ImageMax.Visible:=FzypNeoBorderIcons[2];
  ImageMax.Enabled:=FzypNeoBorderIcons[2];
  ImageMin.Visible:=FzypNeoBorderIcons[3];
  ImageMin.Enabled:=FzypNeoBorderIcons[3];
  ImgHelp.Visible :=FzypNeoBorderIcons[4];
  ImgHelp.Enabled :=FzypNeoBorderIcons[4];

  SetRight:=Width ;
  With ImageClose Do Begin
    If Visible Then Begin
      Left := SetRight - Width -6 ;
      Top := cIconTop ;
      SetRight := SetRight - Width-2 ;
    End;
  End;
  With ImageMax Do Begin
    If Visible Then Begin
      Left := SetRight - Width -2 ;
      Top := cIconTop ;
      SetRight := SetRight - Width-2 ;
    End;
  End;
  With ImageMin Do Begin
    If Visible Then Begin
      Left := SetRight - Width -2 ;
      Top := cIconTop ;
    End;
  End;
  With ImgHelp Do Begin
    If Visible Then Begin
      Left := SetRight - Width -2 ;
      Top := cIconTop ;
    End;
  End;
End;

procedure TFrmChinaClient.FormCreate(Sender: TObject);
begin
  Color:=TColor($00CFCFCF);
  MainPanel.Color:=TColor($00CFCFCF);

  LabelCaption.Visible := Trim(Caption)<>'';
  LabelCaption.Caption := Self.Caption ;
  LabelCaption.Left := ImageActiveLeftTop.Width - 20 ;
  LabelCaption.Top := 10 ;
  Width := ImageLeft.Width + MainPanel.Width + ImageRight.Width ;
  Height := ImageActiveLeftTop.Height+MainPanel.Height+ ImageBottom.Height ;

  ImageActiveLeftTop.Visible := True ;
  ImageActiveLeftTop.Left :=0 ;
  ImageActiveLeftTop.Top :=0 ;
  ImageDeactiveLeftTop.Visible := False ;
  ImageDeactiveLeftTop.Left := 0 ;
  ImageDeactiveLeftTop.Top := 0 ;

  ImageActiveRightTop.Visible := True ;
  ImageActiveRightTop.Top := 0 ;
  ImageActiveRightTop.Left := Width - ImageActiveRightTop.Width ;
  ImageDeactiveRightTop.Visible := False ;
  ImageDeactiveRightTop.Top := 0 ;
  ImageDeactiveRightTop.Left := ImageActiveRightTop.Left ;

  ImageActiveTop.Visible := True ;
  ImageActiveTop.Left := ImageActiveLeftTop.Left + ImageActiveLeftTop.Width ;
  ImageActiveTop.Top := 0 ;
  ImageActiveTop.Width := Width - ImageActiveLeftTop.Width -ImageActiveRightTop.Width ;
  ImageDeactiveTop.Visible := False ;
  ImageDeactiveTop.Left := ImageDeactiveLeftTop.Left +ImageDeactiveLeftTop.Width  ;
  ImageDeactiveTop.Top := 0 ;
  ImageDeactiveTop.Width := Width - ImageDeactiveLeftTop.Width - ImageDeactiveRightTop.Width ;

  ImageLeft.Left := 0 ;
  ImageLeft.Height := MainPanel.Height ;
  ImageLeft.Top := ImageActiveLeftTop.Height ;

  ImageRight.Height := MainPanel.Height ;
  ImageRight.Left := Width - ImageRight.Width ;
  ImageRight.Top := ImageActiveRightTop.Height ;

  ImageLeftBottom.Left := 0;
  ImageLeftBottom.Top := Height -ImageLeftBottom.Height ;
  ImageRightBottom.Left := Width - ImageRightBottom.Width ;
  ImageRightBottom.Top := Height -ImageLeftBottom.Height ;
  ImageBottom.Left := ImageLeftBottom.Left+ImageLeftBottom.Width ;
  ImageBottom.Top := ImageLeftBottom.Top ;
  ImageBottom.Width := MainPanel.Width+2 ;
  MainPanel.Left := ImageLeft.Left + ImageLeft.Width ;
  MainPanel.Top := ImageActiveTop.Height ;
  SetBorderIcons;
  MainPanel.Visible := True ;
  MainPanel.BringToFront ;
  Top := (Screen.Height - Height) Div 2 ;
  Left := (Screen.Width - Width) Div 2 ;

  CreateNode;   //建立树结点

  With QuerySet Do Begin
     Close;
     Sql.Text:='Select * from Client where 国别=''中国''';
     Open;
  End;

end;

procedure TFrmChinaClient.ImageCloseClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmChinaClient.ImageMinClick(Sender: TObject);
begin
  if Application.MainForm=Self then
    Application.Minimize   //Change here!!!
  else
    WindowState:=wsMinimized;
end;

procedure TFrmChinaClient.ImageIconDblClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmChinaClient.ImageMaxClick(Sender: TObject);
begin
  WindowState:=wsMaximized;
end;

procedure TFrmChinaClient.ImageNormalClick(Sender: TObject);
begin
  WindowState:=wsNormal;
end;

procedure TFrmChinaClient.ImageActiveTopMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crHandPoint ;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crHandPoint ;
  End;
  FisDown:=True;
  GetCursorPos(FOldP);
end;

procedure TFrmChinaClient.ImageActiveTopMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if not FisDown then exit;
  GetCursorPos(Fp);
  FDetaX:=Fp.x-Foldp.x;
  FDetaY:=FP.y-FOldP.y;
  SetBounds(Left+FDetaX,Top+FDetaY,Width,Height);
  GetCursorPos(FOldP);
end;

procedure TFrmChinaClient.ImageActiveTopMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FisDown:=false;
  If Sender Is TImage Then Begin
    (Sender As TImage).Cursor := crDefault ;
  End;
  If Sender Is TLabel Then Begin
    (Sender As TLabel).Cursor := crDefault ;
  End;
end;

procedure TFrmChinaClient.ClientTreeChange(
  TreeView: TfcCustomTreeView; Node: TfcTreeNode);
Var
  SQLStr,TranSQL:String;
begin
  If NoRun Then Exit;
  if Node.Level=1 then begin
     if not QuerySet.Locate('名称',trim(Node.Text),[loCaseInsensitive]) then
        showmessage('没有这个客户的信息！'); 
  end;
  If Node.ImageIndex =2 Then Begin
    If SeeTbl.Active Then SeeTbl.Close ;
    SQLStr:=SeeTbl.CommandText ;
    TranSQL:='城市='''+Trim(Node.Text)+'''';
    SQLStr:=ReplaceSQL(SQLStr,TranSQL,'Where');
    SeeTbl.CommandText := SQLStr;
    SeeTbl.Open ;
  End Else Begin
    If Not SeeTbl.Active Then Exit;
    IsSearch:=True;
    SeeTbl.Locate('名称',Trim(Node.Text),[loCaseInsensitive]);
    IsSearch:=False;
  End;
end;

procedure TFrmChinaClient.ClientTreeDblClick(
  TreeView: TfcCustomTreeView; Node: TfcTreeNode; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if (Node<>nil) and (node.Level=1) then
      BtnOk.Click;
end;

procedure TFrmChinaClient.SeeTblAfterScroll(DataSet: TDataSet);
Var
  Name:String;
  Pd,Node:TfcTreeNode;
begin
  If IsSearch Or NoRun Then Exit;
  Name:=Trim(DataSet.FieldByName('名称').AsString);
  Node:=ClientTree.Items.FindNode(Name,False);
  If Node<>Nil Then Begin
    ClientTree.FullCollapse ;
    Pd:=Node;
    While Pd<>Nil Do Begin
      Pd:=Pd.Parent ;
      If Pd<>Nil Then Pd.Expand(False);
    End;
    NoRun:=True ;
    ClientTree.Selected := Node ;
    NoRun:=False ;
  End;

end;

procedure TFrmChinaClient.Edit1KeyPress(Sender: TObject; var Key: Char);
Var
  SQLStr,TranSQL,Txt,OldSQL:String;
begin
  If Key=#13 Then Begin
    Txt:=Trim(Edit1.Text);
    If Txt='' Then Exit;
    If SeeTbl.Active Then SeeTbl.Close ;
    SQLStr:=SeeTbl.CommandText ;
    OldSQL:=SQLStr;
    TranSQL := '名称 Like ''%'+Txt+'%''';
    SQLStr := ReplaceSQL(SQLStr,TranSQL,'Where');
    Try
      NoRun:=True;
      SeeTbl.CommandText := SQLStr ;
      SeeTbl.Open ;
      SeeTbl.First ;
      NoRun:=False;
      SeeTbl.AfterScroll(SeeTbl);
    Except
      If SeeTbl.Active Then SeeTbl.Close ;
      SeeTbl.CommandText := OldSQL;
      SeeTbl.Open ;
    End;
  End;
end;

procedure TFrmChinaClient.DBGridEh1DblClick(Sender: TObject);
begin
  If SeeTbl.Active And (SeeTbl.RecordCount >0) Then
    ModalResult := MrOk ;
end;

end.
