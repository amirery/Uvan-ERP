Unit uSelectCategory;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, fcTreeView, DB, ADODB, VirtualTrees;

Type
  TFrmSelectCategory = Class(TForm)
    EditCategoryName: TEdit;
    Panel1: TPanel;
    Bevel1: TBevel;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    Vst: TVirtualStringTree;
    Procedure FormCreate(Sender: TObject);
    procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      var CellText: WideString);
    procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    FCategoryMode: integer;
    FCurCategory: String;
  End;

Function SelectCategoryDlg(CategoryMode: integer = 0; AOwner: TComponent = Nil; CurCategory: String = ''): String;

Var
  FrmSelectCategory: TFrmSelectCategory;

Implementation

Uses Sv_Data, CateCreateUnit;

{$R *.dfm}

Function SelectCategoryDlg(CategoryMode: integer = 0; AOwner: TComponent = Nil; CurCategory: String = ''): String;
Var
  FrmSelectCategory: TFrmSelectCategory;
  R: String;
Begin
  R := '';
  FrmSelectCategory := TFrmSelectCategory.Create(AOwner);
  Try
    With FrmSelectCategory Do Begin
      FCategoryMode := CategoryMode;
      FCurCategory := CurCategory;
      If Copy(FCurCategory, length(FCurCategory), 1) <> '\' Then
        FCurCategory := FCurCategory + '\';
      EditCategoryName.Text := FCurCategory ;
      
      If ShowModal = mrOk Then Begin
        R := trim(EditCategoryName.Text);
        //如果是新的类别,则追加到类别表

        //去掉最后的反斜扛
        If Copy(R, length(R), 1) = '\' Then
          R := Copy(R, 1, length(R) - 1);

        If Not FldValueExist('产品类别','Upper(类别名称)',UpperCase(R)) Then
          SaveNewCate(R,''); //保存新类
      End
      Else
        R := '';
    End;
  Finally
    FrmSelectCategory.Free;
  End;
  Result := R;
End;

Procedure TFrmSelectCategory.FormCreate(Sender: TObject);
Begin
  FCategoryMode := 0;
End;

procedure TFrmSelectCategory.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
begin
  If Not Assigned(Node) Then Exit;
  EditCategoryName.Text := Vst.GetNodePath(Node);
end;

procedure TFrmSelectCategory.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: WideString);
Var
  LbData: PLbData;
Begin
  If Not Assigned(Node) Then Exit;
  LbData := Sender.GetNodeData(Node);
  CellText := LbData.Mc;
end;

procedure TFrmSelectCategory.FormShow(Sender: TObject);
Var
  Node,CurN:PVirtualNode;
  Lv:Integer;
begin
  ReFreshTreeAdv(Vst); //高级刷新树
  FCurCategory:=Trim(FCurCategory);
  If Copy(FCurCategory,Length(FCurCategory),1)='\' Then
    FCurCategory:=Copy(FCurCategory,1,Length(FCurCategory)-1);
  If FCurCategory='' Then Exit;
  CurN:=Nil;
  Node:=Vst.GetFirst ;
  While Assigned(Node) Do Begin
    If Vst.GetNodePath(Node)=FCurCategory Then Begin
      CurN:=Node;
      Break;
    End;
    Node:=Vst.GetNext(Node);
  End;
  If Assigned(CurN) Then Begin
    Node:=CurN.Parent ;
    While Assigned(Node) Do Begin
      Lv:=Vst.GetNodeLevel(Node);
      If Lv=0 Then Break ;
      Vst.Expanded[Node]:=True;
      Node:=Node.Parent ;
    End;
    Vst.Selected[CurN]:=True;
    Vst.FocusedNode := CurN ;
  End;
end;

End.

