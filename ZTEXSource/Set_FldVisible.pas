unit Set_FldVisible;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, AutoGrpBox,DB, ADODB, Buttons,
  cxControls, cxContainer, cxEdit, cxTextEdit;

type
  TFrmSetFldVis = class(TFrmBase)
    PnlTop: TAutoPanel;
    Label1: TLabel;
    LblObj: TLabel;
    AutoGrpBox1: TAutoGrpBox;
    AutoGrpBox2: TAutoGrpBox;
    PnlTool: TAutoPanel;
    ListBox1: TListBox;
    ListBox2: TListBox;
    PnlButtom: TAutoPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    BtnToR1: TSpeedButton;
    BtnToR2: TSpeedButton;
    BtnToL1: TSpeedButton;
    BtnToL2: TSpeedButton;
    BtnUp1: TSpeedButton;
    BtnDn1: TSpeedButton;
    Label2: TLabel;
    BoxTxt1: TcxTextEdit;
    BtnGo1: TSpeedButton;
    Label3: TLabel;
    BoxTxt2: TcxTextEdit;
    BtnGo2: TSpeedButton;
    procedure ClassTimerTimer(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnToR1Click(Sender: TObject);
    procedure BtnToL1Click(Sender: TObject);
    procedure BtnToR2Click(Sender: TObject);
    procedure BtnToL2Click(Sender: TObject);
    procedure BtnUp1Click(Sender: TObject);
    procedure BtnDn1Click(Sender: TObject);
    procedure ListBox1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure ListBox1DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure ListBox1DblClick(Sender: TObject);
    procedure ListBox2DblClick(Sender: TObject);
    procedure BtnGo1Click(Sender: TObject);
    procedure BtnGo2Click(Sender: TObject);
  private
    { Private declarations }
    procedure FreshListBoxItem;  //刷新列表项目
  public
    { Public declarations }
    TblName:string;
    TblCap:string;
    VisFlds:string;
  end;

var
  FrmSetFldVis: TFrmSetFldVis;

function SetFldVis(vTblName,vTblCap:string;var vVisFlds:string):Boolean;  //设置列表可见字段

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function SetFldVis(vTblName,vTblCap:string;var vVisFlds:string):Boolean;  //设置列表可见字段
begin
  Result:=False;
  FrmSetFldVis:=TFrmSetFldVis.Create(Application.MainForm);
  FrmSetFldVis.TblName:=vTblName;
  FrmSetFldVis.TblCap:=vTblCap;
  FrmSetFldVis.VisFlds:=vVisFlds;
  if FrmSetFldVis.ShowModal=mrOK then begin
    vVisFlds:=FrmSetFldVis.VisFlds;
    Result:=True;
  end;
  FrmSetFldVis.Free;
end;

{ TFrmSetFldVis }

procedure TFrmSetFldVis.BtnGo1Click(Sender: TObject);
var
  sTxt,PYM,sItm:string;
  Kdx,Idx,toKdx:Integer;
begin
  inherited;
  sTxt:=UpperCase(Trim(BoxTxt1.Text));
  if sTxt='' then Exit;
  Kdx:=ListBox1.ItemIndex;
  if Kdx=-1 then Kdx:=0;
  toKdx:=-1;
  for Idx:=Kdx to ListBox1.Items.Count-1 do begin
    sItm:=UpperCase(ListBox1.Items[Idx]);
    if Pos(sTxt,sItm)>0 then begin
      toKdx:=Idx;
      Break;
    end else begin
      PYM:=SearchPY(sItm);
      if Pos(sTxt,PYM)>0 then begin
        toKdx:=Idx;
        Break;
      end;
    end;
  end;
  if toKdx=-1 then begin
    MessageError(Format('未找到"%s"!',[sTxt]));
    Exit;
  end else begin
    ListBox1.ClearSelection;
    ListBox1.Selected[toKdx]:=True;
    ListBox1.ItemIndex:=toKdx;
    if ListBox1.CanFocus then ListBox1.SetFocus;
  end;
end;

procedure TFrmSetFldVis.BtnGo2Click(Sender: TObject);
var
  sTxt,PYM,sItm:string;
  Kdx,Idx,toKdx:Integer;
begin
  inherited;
  sTxt:=UpperCase(Trim(BoxTxt2.Text));
  if sTxt='' then Exit;
  Kdx:=ListBox2.ItemIndex;
  if Kdx=-1 then Kdx:=0;
  toKdx:=-1;
  for Idx:=Kdx to ListBox2.Items.Count-1 do begin
    sItm:=UpperCase(ListBox2.Items[Idx]);
    if Pos(sTxt,sItm)>0 then begin
      toKdx:=Idx;
      Break;
    end else begin
      PYM:=SearchPY(sItm);
      if Pos(sTxt,PYM)>0 then begin
        toKdx:=Idx;
        Break;
      end;
    end;
  end;
  if toKdx=-1 then begin
    MessageError(Format('未找到"%s"!',[sTxt]));
    Exit;
  end else begin
    ListBox2.ClearSelection;
    ListBox2.Selected[toKdx]:=True;
    ListBox2.ItemIndex:=toKdx;
    if ListBox2.CanFocus then ListBox2.SetFocus;
  end;
end;

procedure TFrmSetFldVis.BtnOKClick(Sender: TObject);
var
  Flds:string;
begin
  inherited;
  Flds:='';
  SetListToStr(Flds,ListBox1.Items,',');
  if Flds='' then begin
    MessageError('您还没有选择可见字段,请选择!');
    Exit;
  end;
  VisFlds:=Flds;
  ModalResult:=mrOk;
end;

procedure TFrmSetFldVis.ClassTimerTimer(Sender: TObject);
begin
  ClassTimer.Enabled:=False;
  if TblCap='' then TblCap:=TblName;
  LblObj.Caption:=TblCap;
  FreshListBoxItem;    //刷新列表项目
end;

procedure TFrmSetFldVis.FreshListBoxItem;    //刷新列表项目
var
  Qry:TAdoQuery;
  Idx,Kdx:Integer;
  Fld:string;
begin
  try
    ListBox1.Items.BeginUpdate;
    SetStrToList(VisFlds,ListBox1.Items);
  finally
    ListBox1.Items.EndUpdate;
  end;
  if TblExist(TblName)=False then begin
    MessageError(Format('表[%s]在数据库中不存在,请检查!',[TblName]));
    Exit;
  end;
  Qry:=CreateAdoQ();
  try
    ListBox2.Items.BeginUpdate;
    Qry.SQL.Text:='SELECT TOP 0 * FROM '+TblName;
    Qry.Open;
    DList.Clear;
    for Idx:=0 to Qry.Fields.Count-1 do begin
      Fld:=Qry.Fields[Idx].FieldName;
      Kdx:=ListBox1.Items.IndexOf(Fld);
      if Kdx=-1 then begin
        DList.Add(Fld);
      end;
    end;
    DList.Sort;
    ListBox2.Items.Assign(DList);
    Qry.Close;
  finally
    ListBox2.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmSetFldVis.ListBox1DblClick(Sender: TObject);
begin
  inherited;
  BtnToR1.Click;
end;

procedure TFrmSetFldVis.ListBox1DragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  sItm:string;
  Kdx,toKdx:Integer;
begin
  inherited;
  if (Source=ListBox1) then begin
    Kdx:=ListBox1.ItemIndex;
    if Kdx=-1 then Exit;
    sItm:=ListBox1.Items[Kdx];
    toKdx:=ListBox1.ItemAtPos(Point(X, Y),True);
    if toKdx=-1 then Exit;
    ListBox1.Items.Move(Kdx,toKdx);
    ListBox1.ItemIndex:=ListBox1.Items.IndexOf(sItm);
    if ListBox1.CanFocus then ListBox1.SetFocus;
  end else
  if (Source=ListBox2) then begin
    Kdx:=ListBox2.ItemIndex;
    if Kdx=-1 then Exit;
    sItm:=ListBox2.Items[Kdx];
    toKdx:=ListBox1.ItemAtPos(Point(X, Y),True);
    if toKdx=-1 then Exit;
    ListBox2.Items.Delete(Kdx);
    ListBox1.Items.Insert(toKdx,sItm);
    ListBox1.ItemIndex:=toKdx;
    if ListBox1.CanFocus then ListBox1.SetFocus;
  end
end;

procedure TFrmSetFldVis.ListBox1DragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  inherited;
  if (Source=ListBox1) and (ListBox1.ItemIndex<>-1) then Accept:=True;
  if (Source=ListBox2) and (ListBox2.ItemIndex<>-1) then Accept:=True;
end;

procedure TFrmSetFldVis.ListBox2DblClick(Sender: TObject);
begin
  inherited;
  BtnToL1.Click;
end;

procedure TFrmSetFldVis.BtnToR1Click(Sender: TObject);
var
  Kdx,Idx:Integer;
  sItm:string;
begin
  Kdx:=ListBox1.ItemIndex;
  DList.Clear;
  for Idx:=0 to ListBox1.Items.Count-1 do begin
    if ListBox1.Selected[Idx]=True then begin
      DList.Add(ListBox1.Items[Idx]);
    end;
  end;
  if DList.Count=0 then Exit;
  ListBox1.DeleteSelected;
  DList.AddStrings(ListBox2.Items);
  ListBox2.Items.Assign(DList);

  if ListBox1.Items.Count>Kdx then begin
    ListBox1.ItemIndex:=Kdx;
  end else begin
    while Kdx>(ListBox1.Items.Count-1) do Dec(Kdx);
    ListBox1.ItemIndex:=Kdx;
  end;
  ListBox2.ItemIndex:=0;
  if ListBox1.CanFocus then ListBox1.SetFocus;
end;

procedure TFrmSetFldVis.BtnToL1Click(Sender: TObject);
var
  Kdx,Idx:Integer;
  sItm:string;
begin
  DList.Clear;
  for Idx:=0 to ListBox2.Items.Count-1 do begin
    if ListBox2.Selected[Idx]=True then begin
      DList.Add(ListBox2.Items[Idx]);
    end;
  end;
  if DList.Count=0 then Exit;
  ListBox2.DeleteSelected;

  Kdx:=ListBox1.ItemIndex;
  if Kdx=-1 then Kdx:=0;
  for Idx:=DList.Count-1 downto 0 do begin
    sItm:=DList[Idx];
    ListBox1.Items.Insert(Kdx,sItm);
  end;
  ListBox1.ItemIndex:=Kdx;
  ListBox2.ItemIndex:=0;
  if ListBox1.CanFocus then ListBox1.SetFocus;
end;

procedure TFrmSetFldVis.BtnToR2Click(Sender: TObject);
var
  Idx:Integer;
  sItm:string;
begin
  inherited;
  for Idx:=0 to ListBox1.Items.Count-1 do begin
    sItm:=ListBox1.Items[Idx];
    ListBox2.Items.Add(sItm);
  end;
  ListBox1.Items.Clear;
  DList.Assign(ListBox2.Items);
  DList.Sort;
  ListBox2.Items.Assign(DList);
  ListBox2.ItemIndex:=0;

end;

procedure TFrmSetFldVis.BtnToL2Click(Sender: TObject);
var
  Idx:Integer;
  sItm:string;
begin
  inherited;
  for Idx:=0 to ListBox2.Items.Count-1 do begin
    sItm:=ListBox2.Items[Idx];
    ListBox1.Items.Add(sItm);
  end;
  ListBox2.Items.Clear;
  ListBox1.ItemIndex:=0;
end;

procedure TFrmSetFldVis.BtnUp1Click(Sender: TObject);
var
  Kdx1,Kdx0:Integer;
  sItm1,sItm0:string;
begin
  Kdx1:=ListBox1.ItemIndex;
  if Kdx1<=0 then Exit;
  Kdx0:=Kdx1-1;
  sItm1:=ListBox1.Items[Kdx1];
  sItm0:=ListBox1.Items[Kdx0];
  try
    ListBox1.Items.BeginUpdate;
    ListBox1.Items[Kdx1]:=sItm0;
    ListBox1.Items[Kdx0]:=sItm1;
    ListBox1.ClearSelection;
    ListBox1.ItemIndex:=Kdx0;
    ListBox1.Selected[Kdx0]:=True;
  finally
    ListBox1.Items.EndUpdate;
  end;
end;

procedure TFrmSetFldVis.BtnDn1Click(Sender: TObject);
var
  Kdx1,Kdx0:Integer;
  sItm1,sItm0:string;
begin
  Kdx0:=ListBox1.ItemIndex;
  if Kdx0=-1 then Exit;
  if Kdx0=(ListBox1.Items.Count-1) then Exit;  //如果是最后一个
  
  Kdx1:=Kdx0+1;
  sItm0:=ListBox1.Items[Kdx0];
  sItm1:=ListBox1.Items[Kdx1];
  try
    ListBox1.Items.BeginUpdate;
    ListBox1.Items[Kdx1]:=sItm0;
    ListBox1.Items[Kdx0]:=sItm1;
    ListBox1.ClearSelection;
    ListBox1.ItemIndex:=Kdx1;
    ListBox1.Selected[Kdx1]:=True;
  finally
    ListBox1.Items.EndUpdate;
  end;
end;

end.
