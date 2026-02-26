Unit uPostSearch;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, StdCtrls, Buttons, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, Pgt_controls, PgtPanel,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxDataStorage, AutoPnl;

Type
  TFrmPostSearch = Class(TForm)
    PostInfos: TDataSource;
    PostInfo: TADOQuery;
    PgtPanel1: TPgtPanel;
    cxGrid: TcxGrid;
    View1: TcxGridDBTableView;
    View1YJDH: TcxGridDBColumn;
    View1YJGS: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1SJRMC: TcxGridDBColumn;
    View1SJRGS: TcxGridDBColumn;
    View1JJRMC: TcxGridDBColumn;
    View1LRY: TcxGridDBColumn;
    GridLevel: TcxGridLevel;
    Panel2: TAutoPanel;
    BtnFind: TBitBtn;
    BtnClose: TBitBtn;
    PgtPanel2: TPgtPanel;
    Splitter1: TSplitter;
    PostMX: TADOQuery;
    PostMXs: TDataSource;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    View2YJDH: TcxGridDBColumn;
    View2CPBH: TcxGridDBColumn;
    View2CPMC: TcxGridDBColumn;
    View2CPGG: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2SLDW: TcxGridDBColumn;
    View2ZL: TcxGridDBColumn;
    View2BZ: TcxGridDBColumn;
    MainBtn: TSpeedButton;
    SubBtn: TSpeedButton;
    ClearBtn: TSpeedButton;
    Timer1: TTimer;
    GridMenu: TcxGridPopupMenu;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure BtnCloseClick(Sender: TObject);
    Procedure ClearBtnClick(Sender: TObject);
    Procedure BtnFindClick(Sender: TObject);
    Procedure MainBtnMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure SubBtnMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    Procedure Timer1Timer(Sender: TObject);
    Procedure View1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; Var AHandled: Boolean);
    Procedure View2CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; Var AHandled: Boolean);
    Procedure View1DblClick(Sender: TObject);
    procedure View2DblClick(Sender: TObject);
    procedure PgtPanel2CaptionClick(Sender: TObject);
  Private
    { Private declarations }
    MainCond: String;
    SubCond: String;
  Public
    { Public declarations }
  End;

Var
  FrmPostSearch: TFrmPostSearch;

Implementation

Uses Sv_Data, MyPublic, Values, Wait, ConditionDEF, Get_Cond, Post;

{$R *.dfm}

Procedure TFrmPostSearch.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  Action := CaFree;
End;

Procedure TFrmPostSearch.BtnCloseClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmPostSearch.ClearBtnClick(Sender: TObject);
Begin
  MainCond := '';
  SubCond := '';
  MainBtn.Down := False;
  SubBtn.Down := False;
  ClearBtn.Enabled := False;
  PgtPanel1.Caption := '寄样单列表 ()';
  PgtPanel2.Caption := '样品寄送清单 ()';
  BtnFind.Click;
End;

Procedure TFrmPostSearch.BtnFindClick(Sender: TObject);
Var
  AddWhere: Boolean;
  sM, sS: String;
Begin
  sM := Trim(MainCond);
  sS := Trim(SubCond);
  If PostInfo.Active Then PostInfo.Close;
  PostInfo.SQL.Clear;
  PostInfo.SQL.Text := 'Select * From 样品表';
  AddWhere := False;
  If sM <> '' Then Begin
    If Not AddWhere Then Begin
      AddWhere := True;
      PostInfo.SQL.Add('Where ');
    End;
    PostInfo.SQL.Add(sM);
  End;
  If Trim(StopDate) <> '' Then Begin
    If Not AddWhere Then Begin
      AddWhere := True;
      PostInfo.SQL.Add('Where ');
    End
    Else
      PostInfo.SQL.Add(' and ');
    PostInfo.SQL.Add('日期>=''' + StopDate + '''');
  End;
  If Not AllowChangeDept Then Begin
    If Not AddWhere Then Begin
      AddWhere := True;
      PostInfo.SQL.Add('Where ');
    End
    Else
      PostInfo.SQL.Add(' and ');
    PostInfo.SQL.Add('部门编号=''' + PBmbh + '''');
  End;
  If sS <> '' Then Begin
    If Not AddWhere Then Begin
      PostInfo.SQL.Add('Where ');
    End
    Else
      PostInfo.SQL.Add(' and ');
    PostInfo.SQL.Add('邮寄单号 In (Select 邮寄单号 From 样品明细 Where ' + sS + ')');
  End;
  If PostMx.Active Then PostMx.Close;
  PostMx.SQL.Clear;
  PostMx.SQL.Text := 'Select * From 样品明细';
  AddWhere := False;
  If sS <> '' Then Begin
    If Not AddWhere Then Begin
      AddWhere := True;
      PostMx.SQL.Add('Where ');
    End;
    PostMx.SQL.Add(sS);
  End;
  If sM <> '' Then Begin
    If Not AddWhere Then Begin
      PostMx.SQL.Add('Where ');
    End
    Else
      PostMx.SQL.Add(' and ');
    PostMx.SQL.Add('邮寄单号 In (Select 邮寄单号 From 样品表 Where ' + sM);
    If Not AllowChangeDept Then Begin
      PostMx.SQL.Add(' And 部门编号=''' + PBmbh + '''');
    End;
    PostMx.SQL.Add(')');
  End
  Else Begin
    If Not AllowChangeDept Then Begin
      If Not AddWhere Then
        PostMx.SQL.Add('Where ')
      Else
        PostMx.SQL.Add(' and ');
      PostMx.SQL.Add('邮寄单号 In (Select 邮寄单号 From 样品表 Where 部门编号=''' + PBmbh + ''')');
    End;
  End;
  Try
    ShowWait('');
    Try
      PostInfo.Open;
    Except
      FreeWait;
      Copyto(PostInfo.SQL.Text);
      ShowMessage('不能执行查询!' + #13 + PostInfo.SQL.Text);
    End;
    Try
      PostMx.Open;
    Except
      FreeWait;
      Copyto(PostMx.SQL.Text);
      ShowMessage('不能执行查询!' + #13 + PostMx.SQL.Text);
    End;
  Finally
    FreeWait;
  End;

End;

Procedure TFrmPostSearch.MainBtnMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Var
  Idx: Integer;
  CStr, OldMain, Flds: String;
Begin
  OldMain := MainCond;
  If Button = MbLeft Then Begin
    Flds := '';
    For Idx := 0 To View1.ColumnCount - 1 Do Begin
      If Flds <> '' Then Flds := Flds + ';';
      Flds := Flds + View1.Columns[Idx].DataBinding.FieldName;
    End;
    CStr := GetCond('样品表', Self, '', Flds);
    If CStr <> '' Then
      MainCond := Trim(CStr);
  End
  Else
    MainCond := '';
  If OldMain = MainCond Then Exit;
  MainBtn.Hint := MainCond;
  ClearBtn.Enabled := (MainCond <> '') Or (SubCond <> '');
  MainBtn.Down := Trim(MainCond) <> '';
  PgtPanel1.Caption := '寄样单列表 (' + MainCond + ')';
  BtnFind.Click;
End;

Procedure TFrmPostSearch.SubBtnMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
Var
  Idx: Integer;
  CStr, OldSub, Flds: String;
Begin
  OldSub := SubCond;
  If Button = MbLeft Then Begin
    Flds := '';
    For Idx := 0 To View2.ColumnCount - 1 Do Begin
      If Flds <> '' Then Flds := Flds + ';';
      Flds := Flds + View2.Columns[Idx].DataBinding.FieldName;
    End;
    CStr := GetCond('样品明细', Self, '', Flds);
    If CStr <> '' Then
      SubCond := Trim(CStr);
  End
  Else
    SubCond := '';
  If OldSub = SubCond Then Exit;
  SubBtn.Hint := SubCond;
  ClearBtn.Enabled := (MainCond <> '') Or (SubCond <> '');
  SubBtn.Down := Trim(SubCond) <> '';
  PgtPanel2.Caption := '样品寄送清单 (' + SubCond + ')';
  BtnFind.Click;
End;

Procedure TFrmPostSearch.Timer1Timer(Sender: TObject);
{Var
  CStr:String;  }
Begin
  Timer1.Enabled := False;
  {  CStr:=Z_GetFindCondition(PostInfo,'样品表');
    If CStr='' Then Exit;
    MainCond := Trim(CStr);
    MainBtn.Hint := MainCond ;
    ClearBtn.Enabled := (MainCond<>'') Or (SubCond<>'');
    MainBtn.Down:=Trim(MainCond)<>'';
    PgtPanel1.Caption := '寄样单列表 ('+MainCond+')';  }
  BtnFind.Click;
End;

Procedure TFrmPostSearch.View1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; Var AHandled: Boolean);
Begin
  GridMenu.Grid := CxGrid;
End;

Procedure TFrmPostSearch.View2CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; Var AHandled: Boolean);
Begin
  GridMenu.Grid := CxGrid2;
End;

Procedure TFrmPostSearch.View1DblClick(Sender: TObject);
Var
  Yjdh: String;
Begin
  With PostInfo Do Begin
    If Not active Then Exit;
    YjDh := Trim(FieldByName('邮寄单号').AsString);
    If Yjdh = '' Then Exit;
    Open_Post(YjDh, True);
  End;
End;

procedure TFrmPostSearch.View2DblClick(Sender: TObject);
Var
  Yjdh: String;
Begin
  With PostMx Do Begin
    If Not active Then Exit;
    YjDh := Trim(FieldByName('邮寄单号').AsString);
    If Yjdh = '' Then Exit;
    Open_Post(YjDh, True);
  End;
end;

procedure TFrmPostSearch.PgtPanel2CaptionClick(Sender: TObject);
begin
  PgtPanel2.Rolled := Not PgtPanel2.Rolled ;
end;

End.

