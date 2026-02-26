unit SelectView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Db, ADODB, ImgList, ComCtrls, StdCtrls, Buttons, ExtCtrls;

type
  TFrmSelectView = class(TForm)
    lv: TListView;
    ImageList1: TImageList;
    SELECTTBL: TADOQuery;
    PopupMenu1: TPopupMenu;
    SetMnu: TMenuItem;
    Panel1: TPanel;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    SetBtn: TSpeedButton;
    procedure SetMnuClick(Sender: TObject);
    procedure lvColumnClick(Sender: TObject; Column: TListColumn);
    procedure lvCompare(Sender: TObject; Item1, Item2: TListItem;
      Data: Integer; var Compare: Integer);
    procedure lvDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    Procedure SaveWidth;    //保存表格的宽度设置
  public
    { Public declarations }
    KeyTable:String;
    KeyField:String;
    Procedure FreshView ;
  end;

Function GetValue(Const tblName,SelectFNames,ReturnFieldName:String;Condition:String=''):string;
     //给出表名，字段列表,返回字段名，条件，得到字段值


var
  FrmSelectView: TFrmSelectView;
  ColumnToSort: Integer;
  Cur:Integer=-1;

implementation

uses SetListView, Sv_Data, MyPublic;

{$R *.DFM}

Function GetValue(Const tblName,SelectFNames,ReturnFieldName:String;Condition:String=''):string;
     //给出表名，字段列表,返回字段名，条件，得到字段值
var
  lvSelect:TFrmSelectView;
  i,Idx:Integer;
begin
  lvSelect:=TFrmSelectView.Create(Nil);
  With lvSelect do Begin
    KeyTable := TblName ;
    KeyField := ReturnFieldName ;
    with SelectTbl do begin
      SelectTbl.Connection:=SvData.ADOC ;
      Close;
      Sql.clear;
      if SelectFNames='*' then
        Sql.add('select * from '+tblname+'')
      else
        Sql.add('Select '+SelectFNames+' From '+tblname+'');
      if Condition<>'' then
        Sql.Add(' Where '+Condition);
      Try
        Open;
        FreshView ;
      Except
        CopyTo(SQL.Text);
      End;
    end;
    If ShowModal=mrOk then begin
      if lv.Selected<>nil then
	    if lv.Columns[0].Caption = ReturnFieldName then
	    	Result:=trim(lv.Selected.Caption)
      Else Begin
        Idx:=-1;
        For i:=0 to Lv.Columns.Count -1 Do Begin
          If Lv.Column[i].Caption = ReturnFieldName Then Begin
            Idx:=i ;
            Break;
          End;
        End;
        Idx:=Idx-1;
        If Idx>-1 Then
          Result := Trim(Lv.Selected.SubItems.Strings[Idx])
        Else
          Result :='';
      End 
    else
	    Result:='';
    end;
    Free;
  end;
end;

Procedure TFrmSelectView.SaveWidth;    //保存表格的宽度设置
Var
  i,wid:Integer;
  Fld,SortFld,SortType:String;
Begin
  SortFld:='';
  SortType:='';
  For i:=0 to Lv.Columns.Count-1 Do Begin
    Fld:=Lv.Column[i].Caption;
    wid:=Lv.Column[i].Width ;
    SetIni(KeyTable,Fld+'[宽度]',InttoStr(Wid),'Select.Ini');
    Case Lv.Column[i].ImageIndex Of
      3: Begin
           SortFld:=Fld;
           SortType:='升序';
         End;
      4: Begin
           SortFld:=Fld;
           SortType:='降序';
         End;
    End;
  End;
  Setini(KeyTable,'上次排序字段',SortFld,'Select.Ini');
  Setini(KeyTable,'上次排序类型',SortType,'Select.Ini');
End;


Procedure TFrmSelectView.FreshView ;
Var
  i,j:integer;
  NewColumn:TListColumn;
  NewItem:TListItem;
  ListFld,Fld,KeyStr,Aflds:String;
  KeyList,OrdList:TStringList;
  SWid,SortFld,SortType:String;        //每列的宽度
Begin
  KeyList:=TStringList.Create ;
  OrdList:=TStringList.Create ;  //显示字段的顺序
  aFlds:=Trim(GetIniDef(KeyTable,'字段显示顺序','Select.Ini',''));
  ListFld:=GetIniDef(KeyTable,'查询不显示的字段','Select.Ini');
  SetStrtoList(aFlds,OrdList);   //初始化OrdLIst
  with SelectTbl do begin
    If Not Active Then Open ;
    If OrdList.Count=0 Then Begin    //初始化OrdLIst
      If SelectTbl.FindField(KeyField)=Nil Then
        KeyField := Fields[0].FullName ;
      OrdList.Add(KeyField);
      For i:=0 to Fields.Count-1 do Begin
        If UpperCase(fields[i].FullName)<>'ID' then begin
          Fld:= Fields[i].FullName;
          If Pos(';'+Fld+';',ListFld)=0 Then Begin
            If OrdList.IndexOf(Fld)=-1 Then
              OrdList.Add(Fld);
          End;
        End;
      End;
    End;
    Lv.Items.BeginUpdate ;
    lv.Columns.Clear;
    For i:=0 to OrdList.Count-1 do Begin
      Fld:= Trim(OrdList.Strings[i]);
      If SelectTbl.FindField(Fld)<>Nil Then Begin
        NewColumn:=lv.Columns.Add;
        NewColumn.Caption:=Fld;
        Swid:=GetIniDef(KeyTable,Fld+'[宽度]','Select.Ini','100');
        NewColumn.Width:=StrtoIntDef(Swid,100);
      End;
    End;
    lv.Items.Clear;
    while not Eof do begin
      KeyStr := Trim(FieldByName(KeyField).AsString);
      If KeyList.IndexOf(KeyStr)<>-1 Then Begin
        Next;
        Continue;
      End;
      KeyList.Add(KeyStr);
      NewItem:=lv.Items.Add;
      NewItem.Caption:=Trim(FieldByName(KeyField).AsString);
      For j:=1 to  OrdList.Count-1 do Begin
        Fld:= OrdList.Strings[j];
        If SelectTbl.FindField(Fld)<>Nil Then
          NewItem.SubItems.Add(Trim(SelectTbl.FieldByName(Fld).AsString));
      End;
      Next;
    end;
    Lv.Items.EndUpdate ;
    KeyList.Free ;
    OrdList.Free ;
    Close;
  End;
  SortFld:=Trim(GetIni(KeyTable,'上次排序字段','Select.Ini'));
  SortType:=GetiniDef(KeyTable,'上次排序类型','Select.Ini','升序');
  If SortFld='' Then Begin
    SortFld:='日期';
    SortType:='降序';
  End;
  If SortFld<>'' Then Begin
    NewColumn:=Nil;
    For i:=0 to Lv.Columns.Count-1 Do Begin
      If Lv.Column[i].Caption = SortFld Then Begin
        NewColumn:=Lv.Column[i];
        Break ;
      End;
    End;
    If NewColumn<>Nil Then Begin
      Cur:=1;
      If SortType='升序' Then
        NewColumn.ImageIndex := 4
      Else
        NewColumn.ImageIndex := 3 ;
      If Assigned(Lv.OnColumnClick) Then
        Lv.OnColumnClick(Lv,NewColumn);
    End;
  End;
End ;

procedure TFrmSelectView.SetMnuClick(Sender: TObject);
Var
  ListFld,Fld,OrdFld:String;
  i,Idx:Integer;
begin
  ListFld:=GetIni(KeyTable,'查询不显示的字段','Select.Ini');
  If Not SelectTbl.Active Then SelectTbl.Open ;
  FrmSetView := TFrmSetView.Create(Self);
  For i:=0 to Lv.Columns.Count -1 Do Begin
    Idx:=FrmSetView.Box1.Items.Add(Lv.Column[i].Caption);
    FrmSetView.Box1.Checked[Idx]:=True;
  End;
  For i:=0 to SelectTbl.FieldCount -1 Do Begin
    If SelectTbl.Fields[i].DataType <> ftAutoInc Then Begin
      Fld:=SelectTbl.Fields[i].FullName ;
      If FrmSetView.Box1.Items.IndexOf(Fld)=-1 Then begin
        Idx := FrmSetView.Box1.Items.Add(Fld);
        FrmSetView.Box1.Checked[Idx] := (Pos(';'+Fld+';',ListFld)=0);
      End;
    End;
  End;
  If FrmSetView.ShowModal=MrOk Then Begin
    ListFld := ';' ;
    OrdFLd:=';' ;
    For i:=0 to FrmSetView.Box1.Items.Count -1 Do Begin
      If Not FrmSetView.Box1.Checked[i] Then
        ListFld := ListFld + FrmSetView.Box1.Items[i]+';';
      If FrmSetView.Box1.Checked[i] Then
        OrdFld:=OrdFld+FrmSetView.Box1.Items[i]+';';
    End;
    SetIni(KeyTable,'查询不显示的字段',ListFld,'Select.Ini');
    SetIni(KeyTable,'字段显示顺序',OrdFld,'Select.Ini');
    SaveWidth;    //保存表格的宽度设置
    FreshView ;
  End;
  FrmSetView.Free ;
end;

procedure TFrmSelectView.lvColumnClick(Sender: TObject;
  Column: TListColumn);
var i:integer;
begin
  ColumnToSort := Column.Index;
  if  Column.ImageIndex=-1 then
      Cur:=1
  else
      Cur:=-Cur;

  Case Column.ImageIndex of
      -1:Column.ImageIndex:=3;
      3:Column.ImageIndex:=4;
      4:Column.ImageIndex:=3;
  end;

  for i:=0 to Lv.Columns.Count-1 do
      if i<>ColumnToSort then
         Lv.Columns[i].ImageIndex:=-1;
  Lv.Items.BeginUpdate ;
  (Sender as TCustomListView).AlphaSort;
  Lv.Items.EndUpdate ;
end;

procedure TFrmSelectView.lvCompare(Sender: TObject; Item1,
  Item2: TListItem; Data: Integer; var Compare: Integer);
var
  ix: Integer;
begin
  if ColumnToSort = 0 then
     if Cur>0 then
        Compare := CompareText(Item1.Caption,Item2.Caption)
     else
        Compare := CompareText(Item2.Caption,Item1.Caption)
  else begin
     ix := ColumnToSort - 1;
     if Cur>0 then
        Compare := CompareText(Item1.SubItems[ix],Item2.SubItems[ix])
     else
        Compare := CompareText(Item2.SubItems[ix],Item1.SubItems[ix])
  end;
end;

procedure TFrmSelectView.lvDblClick(Sender: TObject);
begin
  If Lv.Selected <> Nil Then
    ModalResult := MrOk ;
end;

procedure TFrmSelectView.FormShow(Sender: TObject);
Var
  i:Integer;
  Column:TListColumn;
begin
  Exit;
  Column := Nil ;
  For i:=0 to Lv.Columns.Count -1 Do Begin
    If (Pos('日期',Lv.Columns[i].Caption)>0) Or (Pos('时间',Lv.Columns[i].Caption)>0) Then Begin
      Column := Lv.Columns[i] ;
      Break;
    End;
  End;
  If Column<>NIl Then Begin
    Cur:=1;
    ColumnToSort := Column.Index ;
    Column.ImageIndex := 3 ;
    Lv.OnColumnClick(Lv,Column);
  End;

end;

procedure TFrmSelectView.FormDestroy(Sender: TObject);
begin
  SaveWidth;    //保存表格的宽度设置
end;

procedure TFrmSelectView.FormResize(Sender: TObject);
begin
  If Width<400 Then Width:=400;
  If Height<250 Then Height:=250;
  ExitBtn.left := Width -(400-292);
  OkBtn.Left := Width - (400-192);
end;

end.
