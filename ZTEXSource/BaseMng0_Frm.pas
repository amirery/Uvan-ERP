unit BaseMng0_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Base_Frm, Dialogs, ExtCtrls, AutoPnl, Buttons, StdCtrls, DB, ADODB, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxCheckBox, cxGridBandedTableView, cxGridDBBandedTableView, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid;

type
  TFrmBaseMng0 = class(TFrmBase)
    ClassTimer1: TTimer;
    ImgYesNo: TImage;
    procedure ClassTimer1Timer(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FModi: Boolean;
    FAllowJLSP, FAllowZJLSP: Boolean;
    FHasJLSPRgt, FHasZJLSPRgt: Boolean; //是否有经理审批权限
    function GetToolPnl(): TAutoPanel;
    procedure SetSaveBtnStatus(vEnable: Boolean); //设置保存按钮的状态
    function GetMainCxGrid: TcxGrid;
    procedure CreateExMinColumn; //创建审批相关列
  public
    { Public declarations }
    ButtonList: TList;
    BllKeyFld: string; //当前主键字段
    BllSet: TDataSet; //当前列表数据集
    DisCreateExMinColumn: Boolean; //是否禁止自动创建审批相关列

    procedure SetModi(const Value: Boolean); virtual;
    procedure ShowCxGridDataSetSqlText; //显示cxGrid表格的数据集的SQL脚本

    procedure RegisterMngForm; virtual; //注册窗体并且设置允许审批状态
    procedure RePostionPnlToolButton(FromLeft: Integer = 0; ForceReFill: Boolean
      = False); virtual; //设置工具面板上的按钮状态和位置
    procedure FillButtonList; //填充按钮列表

    procedure CheckBrowsAllDataset; virtual; //将所有数据集的状态变为浏览状态

    property Modi: Boolean read FModi write SetModi;
    property ToolPnl: TAutoPanel read GetToolPnl;
  end;

var
  FrmBaseMng0: TFrmBaseMng0;

implementation

uses
  Sv_Data, Values, MyPublic, Sign_unit;

{$R *.dfm}

{ TFrmBaseMng0 }

procedure TFrmBaseMng0.CheckBrowsAllDataset;
var
  Idx: Integer;
  Cmp: TComponent;
  dSet: TDataSet;
begin
  for Idx := 0 to Self.ComponentCount - 1 do begin
    Cmp := self.Components[Idx];
    if Cmp is TDataSet then begin
      dSet := Cmp as TDataSet;
      if dSet.State in [dsInsert, dsEdit] then dSet.Post;
    end;
  end;
end;

procedure TFrmBaseMng0.ClassTimer1Timer(Sender: TObject);
begin
  ClassTimer1.Enabled := False;
  RegisterMngForm; //注册窗体并且设置允许审批状态
  RePostionPnlToolButton();
  CreateExMinColumn; //创建审批相关列
end;

function TFrmBaseMng0.GetToolPnl: TAutoPanel;
var
  Cmp: TComponent;
begin
  Result := nil;
  Cmp := FindComponent('PnlTool');
  if Assigned(Cmp) and (Cmp is TAutoPanel) then begin
    Result := Cmp as TAutoPanel;
  end;
  if Assigned(Result) = False then begin
    Cmp := FindComponent('AddBtn');
    if Assigned(Cmp) and (Cmp is TBitBtn) then begin
      Cmp := (Cmp as TBitBtn).Parent;
      if Assigned(Cmp) and (Cmp is TAutoPanel) then begin
        Result := Cmp as TAutoPanel;
      end;
    end;
  end;
  if Assigned(Result) = False then begin
    Cmp := FindComponent('ExtBtn');
    if Assigned(Cmp) and (Cmp is TBitBtn) then begin
      Cmp := (Cmp as TBitBtn).Parent;
      if Assigned(Cmp) and (Cmp is TAutoPanel) then begin
        Result := Cmp as TAutoPanel;
      end;
    end;
  end;
end;

procedure TFrmBaseMng0.CreateExMinColumn; //创建审批相关列
var
  cxGrid: TcxGrid;
  Vw1: TcxGridDBTableView;
  Vw2: TcxGridDBBandedTableView;
  procedure CreateVw1Column(sFldName, sCap: string; CanVis: Boolean); //Vw1创建列
  var Clm1: TcxGridDBColumn;
  begin
    Clm1 := Vw1.GetColumnByFieldName(sFldName);
    if Clm1 = nil then begin
      Clm1 := Vw1.CreateColumn;
    end;
    with Clm1 do begin
      DataBinding.FieldName := sFldName;
      Caption := sCap;
      PropertiesClass := TcxCheckBoxProperties;
      TcxCheckBoxProperties(Properties).Glyph.Assign(ImgYesNo.Picture.Graphic);
      TcxCheckBoxProperties(Properties).GlyphCount := 3;
      HeaderAlignmentHorz := taCenter;
      HeaderAlignmentVert := vaCenter;
      Width := 60;
      Visible := CanVis;
    end;
  end;

  procedure CreateVw2Column(sFldName, sCap: string; CanVis: Boolean); //Vw2创建列
  var Clm2: TcxGridDBBandedColumn;
  begin
    Clm2 := Vw2.GetColumnByFieldName(sFldName);
    if Clm2 = nil then begin
      Clm2 := Vw2.CreateColumn;
    end;
    with Clm2 do begin
      DataBinding.FieldName := sFldName;
      Caption := sCap;
      PropertiesClass := TcxCheckBoxProperties;
      TcxCheckBoxProperties(Properties).Glyph.Assign(ImgYesNo.Picture.Graphic);
      TcxCheckBoxProperties(Properties).GlyphCount := 3;
      HeaderAlignmentHorz := taCenter;
      HeaderAlignmentVert := vaCenter;
      Position.BandIndex := Vw2.Bands.Count - 1;
      Width := 60;
      Visible := CanVis;
    end;
  end;
begin
  if DisCreateExMinColumn = True then Exit; //是否禁止自动创建审批相关列

  cxGrid := GetMainCxGrid;
  if cxGrid = nil then Exit;
  if cxGrid.ActiveView is TcxGridDBTableView then begin
    Vw1 := cxGrid.ActiveView as TcxGridDBTableView;
    CreateVw1Column('提交', '提交', True);
  end;
  if cxGrid.ActiveView is TcxGridDBBandedTableView then begin
    Vw2 := cxGrid.ActiveView as TcxGridDBBandedTableView;
    CreateVw2Column('提交', '提交', True);
  end;

end;


procedure TFrmBaseMng0.RegisterMngForm; //注册窗体并且设置允许审批状态
var
  BllName: string;
begin
  BllName := Trim(Self.Caption);
  if Pos('_',BllName)>0 then begin
    BllName:= Copy(BllName, 1, Pos('_',BllName)-1);
  end;
  if Pos('-',BllName)>0 then begin
    BllName:= Copy(BllName, 1, Pos('-',BllName)-1);
  end;
  if Pos('[',BllName)>0 then begin
    BllName:= Copy(BllName, 1, Pos('[',BllName)-1);
  end;
  if Pos(']',BllName)>0 then begin
    BllName:= Copy(BllName, 1, Pos(']',BllName)-1);
  end;
  if Pos(' ',BllName)>0 then begin
    BllName:= Copy(BllName, 1, Pos(' ',BllName)-1);
  end;
  if Copy(BllName, Length(BllName) - 3, 4) = '管理' then begin
    BllName := Copy(BllName, 1, Length(BllName) - 4);
  end;

  if TblExist(BllName) then Begin
    BillIsOpenSubmit(BllName,'');  //单据是否开启了提交功能
  end;
end;


procedure TFrmBaseMng0.SetModi(const Value: Boolean);
begin
  if FModi <> Value then FModi := Value;
  SetSaveBtnStatus(Value); //设置保存按钮的状态
  if Value = False then begin
    CheckBrowsAllDataset; //将所有数据集的状态变为浏览状态
  end;
end;

procedure TFrmBaseMng0.SetSaveBtnStatus(vEnable: Boolean);
var
  Cmp: TComponent;
begin
  Cmp := Self.FindComponent('BtnSave');
  if Cmp = nil then Cmp := Self.FindComponent('SaveBtn');
  if Cmp = nil then Exit;
  if Cmp is TButton then (Cmp as TButton).Enabled := vEnable;
  if Cmp is TSpeedButton then (Cmp as TSpeedButton).Enabled := vEnable;
  if Cmp is TBitBtn then (Cmp as TBitBtn).Enabled := vEnable;
end;

procedure TFrmBaseMng0.FillButtonList; //填充按钮列表
var
  tPnl: TAutoPanel;
  Idx: Integer;
  Cmp: TComponent;
  ssList: TStringList;
  ss, sName: string;
begin
  if Assigned(ButtonList) = False then ButtonList := TList.Create;

  if Assigned(ToolPnl) = False then Exit;
  tPnl := ToolPnl;

  ssList := TStringList.Create;
  try
    for Idx := 0 to Self.ComponentCount - 1 do begin
      Cmp := Components[Idx];
      if not (Cmp is TControl) then Continue;
      if (Cmp as TControl).Parent <> tPnl then Continue;
      if (Cmp as TControl).Visible = False then Continue;

      if Pos(LowerCase('Btn'), LowerCase((Cmp as TControl).Name)) = 0 then
        Continue;

      ss := LeftWith0((Cmp as TControl).Left, 6) + '_' + (Cmp as TControl).Name;
      ssList.Add(ss);
    end;
    ssList.Sort;

    ButtonList.Clear;
    for Idx := 0 to ssList.Count - 1 do begin
      sName := ssList.Strings[Idx];
      System.Delete(sName, 1, 7);
      Cmp := FindComponent(sName);
      if Assigned(Cmp) and (Cmp is TControl) then begin
        ButtonList.Add((Cmp as TControl));
      end;
    end;

  finally
    ssList.Free;
  end;
end;

procedure TFrmBaseMng0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormStyle = fsMdiChild then Action := caFree;
end;

procedure TFrmBaseMng0.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F4 then begin
    ShowCxGridDataSetSqlText; //显示cxGrid表格的数据集的SQL脚本
  end;
end;

procedure TFrmBaseMng0.FormResize(Sender: TObject);
begin
  RePostionPnlToolButton();
end;

procedure TFrmBaseMng0.RePostionPnlToolButton(FromLeft: Integer = 0;
  ForceReFill: Boolean = False); //设置工具面板上的按钮状态和位置
var
  tPnl: TAutoPanel;
  Spc, Cnt, Idx, MaxWid, MaxHigh, toX, toY: Integer;
  Btn: TControl;
begin
  if Assigned(ToolPnl) = False then Exit;
  tPnl := ToolPnl;
  if ForceReFill then FillButtonList; //填充按钮列表
  if Assigned(ButtonList) = False then FillButtonList; //填充按钮列表
  if ButtonList.Count = 0 then FillButtonList; //填充按钮列表
  if ButtonList.Count = 0 then Exit;

  MaxWid := 0; MaxHigh := 0;
  for Idx := 0 to ButtonList.Count - 1 do begin
    Btn := ButtonList.Items[Idx];
    if Btn.Width > MaxWid then MaxWid := Btn.Width;
    if Btn.Height > MaxHigh then MaxHigh := Btn.Height;
  end;

  Cnt := ButtonList.Count;

  if (MaxWid * Cnt) > (tPnl.Width - FromLeft) then begin
    MaxWid := (tPnl.Width - FromLeft) div Cnt;
  end;

  Spc := (tPnl.Width - FromLeft - (MaxWid * Cnt)) div (Cnt + 1);

  for Idx := 0 to ButtonList.Count - 1 do begin
    Btn := ButtonList.Items[Idx];
    toX := FromLeft + Idx * (MaxWid + Spc) + Spc;
    toY := (tPnl.Height - MaxHigh) div 2;
    Btn.Left := toX;
    Btn.Top := toY;
    Btn.Width := MaxWid;
    Btn.Height := MaxHigh;
  end;
end;

function TFrmBaseMng0.GetMainCxGrid: TcxGrid;
var
  Cmp: TComponent;
  Idx: Integer;
  cxGrid: TcxGrid;
  Dt: TDataSet;
begin
  Result := nil;
  for Idx := 0 to Self.ComponentCount - 1 do begin
    Cmp := Self.Components[Idx];
    if not (Cmp is TcxGrid) then Continue;
    cxGrid := Cmp as TcxGrid;
    Result := cxGrid;
    Break;
  end;
end;

procedure TFrmBaseMng0.ShowCxGridDataSetSqlText;
  //显示cxGrid表格的数据集的SQL脚本
var
  Cmp: TComponent;
  Idx: Integer;
  cxGrid: TcxGrid;
  Dt: TDataSet;
begin
  for Idx := 0 to Self.ComponentCount - 1 do begin
    Cmp := Self.Components[Idx];
    if not (Cmp is TcxGrid) then Continue;
    cxGrid := Cmp as TcxGrid;
    if Assigned(cxGrid.ActiveView) = False then Continue;
    Dt := nil;
    if cxGrid.ActiveView is TcxGridDBTableView then begin
      Dt := (cxGrid.ActiveView as TcxGridDBTableView).DataController.DataSet;
    end;
    if cxGrid.ActiveView is TcxGridDBBandedTableView then begin
      Dt := (cxGrid.ActiveView as
        TcxGridDBBandedTableView).DataController.DataSet;
    end;
    if Assigned(Dt) = False then Exit;
    if Dt is TADOQuery then begin
      CopyTo(TADOQuery(Dt).SQL.Text);
      MessageInformation(TADOQuery(Dt).SQL.Text);
    end;
    if Dt is TADODataSet then begin
      CopyTo(TADODataSet(Dt).CommandText);
      MessageInformation(TADODataSet(Dt).CommandText);
    end;
  end;
end;

end.

