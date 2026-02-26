unit PrtCateFldSet;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxPC, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, ADODB, Menus,
  StdCtrls, Buttons, cxDropDownEdit, cxSpinEdit;

type
  TFrmPrtCateFld = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    MainMenu1: TMainMenu;
    cxTab1: TcxTabControl;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    View1CPDL: TcxGridDBColumn;
    View1Fld: TcxGridDBColumn;
    View1Visble: TcxGridDBColumn;
    Level1: TcxGridLevel;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    FreshBtn: TSpeedButton;
    OpenTimer: TTimer;
    View1ListCap: TcxGridDBColumn;
    View1DefWid: TcxGridDBColumn;
    procedure ExitBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure FreshBtnClick(Sender: TObject);
  private
    { Private declarations }
    FModi:Boolean;
    procedure SetModi(const Value:Boolean);
    procedure OpenData;
    procedure InitCateTab;  //刷新分类列表
    procedure InitFldList(Cate:string); //初始化大类显示字段列表
  public
    { Public declarations }
    BigCate:string;
    property Modi:Boolean read FModi write SetModi;
  end;

var
  FrmPrtCateFld: TFrmPrtCateFld;

procedure SetPrtCateFld(vCate:string);  //设置产品大类字段显示

implementation

uses Sv_Data, MyPublic, DsetOpr, Grid_Style, Values, Set_FldVisible;

{$R *.dfm}

procedure SetPrtCateFld(vCate:string);  //设置产品大类字段显示
begin
  with TFrmPrtCateFld.Create(Application) do begin
    BigCate:=vCate;
    ShowModal;
    Free;
  end;
end;

procedure TFrmPrtCateFld.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmPrtCateFld.cxTab1Change(Sender: TObject);
var
  sCate,nCate:string;
begin
  inherited;
  if cxTab1.TabIndex=-1 then Exit;
  sCate := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  if SameText('+',sCate)=True then begin
    if InputQuery('请输入新类名称','新类名称',nCate)=False then Exit;
    if cxTab1.Tabs.IndexOf(nCate)<>-1 then begin
      MessageError('类别名称重复,请重试!');
      Exit;
    end;
    cxTab1.Tabs[cxTab1.TabIndex].Caption := nCate;
    cxTab1.Tabs.Add('+');
  end;
  OpenData;
end;

procedure TFrmPrtCateFld.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmPrtCateFld.FormCreate(Sender: TObject);
begin
  inherited;
  cxTab1.TabIndex := 0 ;
end;

procedure TFrmPrtCateFld.FormDestroy(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmPrtCateFld.FormShow(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmPrtCateFld.FreshBtnClick(Sender: TObject);
var
  Tbl,Cate,VisFlds,Fld:string;
  Idx:Integer;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  if cxTab1.TabIndex=-1 then Exit;
  Cate := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  if SameText('+',Cate)=True then Exit;
  Tbl:='产品表';
  VisFlds:='';

  View1.BeginUpdate;
  try
    cdsMain.First;
    while not cdsMain.eof do begin
      Fld:=GetSS(cdsMain,'字段名称');
      if (VisFlds>'') and (Fld>'') then VisFlds:=VisFlds+',';
      VisFlds:=VisFlds+Fld;
      cdsMain.Next;
    end;
    cdsMain.First;
  finally
    View1.EndUpdate;
  end;
  if  SetFldVis(Tbl,Tbl+'-'+Cate,VisFlds)=False then Exit;  //设置列表可见字段
  if VisFlds='' then Exit;

  View1.BeginUpdate;
  try
    SetStrToList(VisFlds,DList);
    cdsMain.First;
    while not cdsMain.Eof do begin
      Fld:=GetSS(cdsMain,'字段名称');
      if DList.IndexOf(Fld)=-1 then begin
        cdsMain.Delete;
        Continue;
      end;
      cdsMain.Next;
    end;
    cdsMain.First;
    for Idx:=0 to DList.Count-1 do begin
      Fld:=DList.Strings[Idx];
      if cdsMain.Locate('字段名称',Fld,[])=False then begin
        cdsMain.Append;
        Sv_Data.SampleData(cdsMain,'产品大类',Cate);
        Sv_Data.SampleData(cdsMain,'字段名称',Fld);
        Sv_Data.SampleData(cdsMain,'默认宽度',80);
        Sv_Data.SampleData(cdsMain,'显示','显示');
      end;
      Sv_Data.SampleData(cdsMain,'序号',LeftWith0(Idx+1,4));
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end;
    cdsMain.Sort:='序号';
    cdsMain.First;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmPrtCateFld.InitCateTab;  //刷新分类列表
var
  Qry:TADOQuery;
  sTab:string;
begin
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('SELECT 一级,类别编号 FROM 产品类别 ');
    Qry.SQL.Add('WHERE isnull(二级,SPACE(0))=SPACE(0) ');
    Qry.SQL.Add('ORDER BY 类别编号 ');
    Qry.Open;
    Qry.First;
    cxTab1.Tabs.Clear;
    while not Qry.Eof do begin
      sTab := Trim(Qry.Fields[0].AsString);
      cxTab1.Tabs.Add(sTab);
      Qry.Next;
    end;
    cxTab1.Tabs.Add('+');
    cxTab1.TabIndex := 0 ;
    Qry.Close;
  finally
    Qry.Free;
  end;   
end;

procedure TFrmPrtCateFld.InitFldList(Cate: string);
var
  QCP:TADOQuery;
  Idx:Integer;
  Fld:string;
begin
  if cdsMain.RecordCount>0 then Exit;
  QCP:=CreateAdoQ();
  try
    QCP.SQL.Text:='SELECT TOP 0 * FROM 产品表';
    QCP.Open;
    for Idx:=0 to QCP.Fields.Count-1 do begin
      Fld:=QCP.Fields[Idx].FieldName;
      cdsMain.Append;
      Sv_Data.SampleData(cdsMain,'产品大类',Cate);
      Sv_Data.SampleData(cdsMain,'字段名称',Fld);
      Sv_Data.SampleData(cdsMain,'默认宽度',80);
      Sv_Data.SampleData(cdsMain,'显示','显示');
      Sv_Data.SampleData(cdsMain,'序号',LeftWith0(Idx+1,4));
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      if Idx>=12 then Break;
    end;
    cdsMain.First;

    QCP.Close;
  finally
    QCP.Free
  end;

end;

procedure TFrmPrtCateFld.OpenData;
var
  Cate,TranSQL:string;
begin
  if cxTab1.TabIndex<0 then Exit;
  Cate := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  if Cate='+' then Exit;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  if cdsMain.Active=False then cdsMain.Close;
  TranSQL:='产品大类='+addYH(Cate);
  ReplaceSQLSet(cdsMain,TranSQL);
  cdsMain.Open;
  if cdsMain.RecordCount=0 then begin
    InitFldList(Cate); //初始化大类显示字段列表
  end;
end;

procedure TFrmPrtCateFld.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  InitCateTab;  //刷新分类列表
  if BigCate='' then BigCate:='面料';
  cxTab1.TabIndex:=cxTab1.Tabs.IndexOf(BigCate);
  if cxTab1.TabIndex=-1 then begin
    cxTab1.TabIndex:=0;
  end;
  OpenData;
end;

procedure TFrmPrtCateFld.SaveBtnClick(Sender: TObject);
begin
  inherited;
  try
    SaveDataSet(cdsMain);
    RunSQL('DELETE FROM 产品表分类字段 WHERE 显示=''隐藏'' ');
    RunSQL('DELETE FROM 产品表分类字段 WHERE 显示=''删除'' ');
    cdsMain.Close;
    cdsMain.Open;
    Modi := False;
  except
    ShowADOCError();
  end;
end;

procedure TFrmPrtCateFld.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  end;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmPrtCateFld.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  Olds:string;
  Kdx:Integer;
begin
  inherited;
  Olds := DsetOpr.GetS(cdsMain,'显示');
  Kdx := TcxComboBoxProperties(View1Visble.Properties).Items.IndexOf(Olds);
  Inc(Kdx);
  if Kdx > TcxComboBoxProperties(View1Visble.Properties).Items.Count -1 then Kdx := 0;
  Olds := TcxComboBoxProperties(View1Visble.Properties).Items.Strings[Kdx];
  DsetOpr.SampleData(cdsMain,'显示',Olds);
end;

procedure TFrmPrtCateFld.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx :Integer;
  Sta :string;
begin
  inherited;
  Kdx := View1.GetItemIndex('显示');
  if Kdx =-1 then Exit;
  Sta := VarToStrDef(AViewInfo.GridRecord.Values[Kdx],'显示');
  if Sta='显示' then begin

  end else
  if Sta='隐藏' then begin
     ACanvas.Brush.Color := clGrayText;
  end else
  if Sta='删除' then begin
     ACanvas.Brush.Color := clGrayText;
     ACanvas.Font.Style := [fsStrikeOut];
  end;
end;

end.
