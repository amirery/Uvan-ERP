unit GjPlanEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, cxControls, cxContainer,
  cxListBox, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Buttons,
  ADODB, cxDropDownEdit, cxCheckListBox, cxCheckBox, cxLookAndFeelPainters;

type
  TFrmGjPlan = class(TFrmBase)
    pnlLeft: TAutoPanel;
    spl1: TSplitter;
    pnlMain: TAutoPanel;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    AutoPanel3: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    btnNewPlan: TSpeedButton;
    btnDelPlan: TSpeedButton;
    btnAddRow: TSpeedButton;
    btnDelRow: TSpeedButton;
    btnSave: TSpeedButton;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    btn1: TSpeedButton;
    cdsPlan: TADOQuery;
    dsPlan: TDataSource;
    tmrOpenTimer: TTimer;
    btnReName: TSpeedButton;
    View1CPGG: TcxGridDBColumn;
    View1GXMC: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1GJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    grp1: TGroupBox;
    CheckList1: TcxCheckListBox;
    grp2: TGroupBox;
    cxListBox1: TcxListBox;
    spl2: TSplitter;
    btnCopy: TSpeedButton;
    PnlSel: TAutoPanel;
    ChkAll: TcxCheckBox;
    ChkNone: TcxCheckBox;
    procedure tmrOpenTimerTimer(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnNewPlanClick(Sender: TObject);
    procedure cdsPlanAfterOpen(DataSet: TDataSet);
    procedure cdsPlanAfterClose(DataSet: TDataSet);
    procedure cdsPlanAfterEdit(DataSet: TDataSet);
    procedure cdsPlanAfterInsert(DataSet: TDataSet);
    procedure cdsPlanAfterPost(DataSet: TDataSet);
    procedure btnAddRowClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cdsPlanNewRecord(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnDelPlanClick(Sender: TObject);
    procedure btnReNameClick(Sender: TObject);
    procedure cxListBox1Click(Sender: TObject);
    procedure btnDelRowClick(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure ChkAllClick(Sender: TObject);
    procedure CheckList1ClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
  private
    { Private declarations }
    FinChking:Boolean;
    procedure FreshPlanList;   //刷新方案列表
    procedure FreshCheckList1;   //刷新花型名称列表
    function GetNextXHNo(XhLen: Integer=4;XHFld:string='序号'): string;
    procedure FreshPnlLeftWidth;  //刷新左侧列表的宽度
  public
    { Public declarations }
    LastGX,LastGG:string;
    CurDDH:string;  //当前号订单
    SelHXMCs:string;  //选择的花型名称
    CurPlan:string;  //当前方案名称 
    procedure OpenData;    //打开 数据
    procedure ChangeMode(canEdit:Boolean=True);  //是否是编辑模式，默认是为编辑模式
  end;

var
  FrmGjPlan: TFrmGjPlan;

procedure EditGJPlan(aCurDDH:string;initPlan:string='');  //编辑工价方案
function SeleGJPlan(aCurDDH:string;var aSelHXMCs:String;initPlan:string=''):string;  //选择工价方案

implementation

uses
  MyPublic, Sv_Data, Values;

{$R *.dfm}

{ TFrmGjPlan }

procedure EditGJPlan(aCurDDH:string;initPlan:string='');  //编辑工价方案
begin
  FrmGjPlan := TFrmGjPlan.Create(Application.MainForm);
  FrmGjPlan.CurDDH := aCurDDH;
  FrmGjPlan.CurPlan := initPlan;
  FrmGjPlan.ChangeMode(True); //编辑模式
  FrmGjPlan.ShowModal;
  FrmGjPlan.Free;
end;

function SeleGJPlan(aCurDDH:string;var aSelHXMCs:String;initPlan:string=''):string;  //选择工价方案
begin
  Result := '';
  FrmGjPlan := TFrmGjPlan.Create(Application.MainForm);
  FrmGjPlan.CurDDH := aCurDDH;
  FrmGjPlan.CurPlan := initPlan;
  FrmGjPlan.ChangeMode(False); //非编辑模式
  if FrmGjPlan.ShowModal=mrOk then begin
    aSelHXMCs := FrmGjPlan.SelHXMCs;
    Result := FrmGjPlan.CurPlan;
  end;
  FrmGjPlan.Free;
end;

procedure TFrmGjPlan.btn1Click(Sender: TObject);
begin
  inherited;
  FreshPlanList;  //刷新方案列表
  FreshCheckList1;   //刷新花型名称列表
end;

procedure TFrmGjPlan.btnAddRowClick(Sender: TObject);
begin
  inherited;
  cdsPlan.Append;
  if cdsPlan.State in [dsInsert,dsEdit] then cdsPlan.Post;
end;

procedure TFrmGjPlan.btnCancelClick(Sender: TObject);
begin
  inherited;
  SelHXMCs :='';
  ModalResult := mrCancel;
end;

procedure TFrmGjPlan.btnCopyClick(Sender: TObject);
var
  oldPlan,NewPlan:string;
  Kdx:Integer;
  cdsCopy:TADOQuery;
begin
  inherited;
  Kdx := cxListBox1.ItemIndex;
  if Kdx=-1 then Exit;
  oldPlan := cxListBox1.Items.Strings[Kdx];
  NewPlan := oldPlan+'-(副本)';
  if InputQuery('复制方案','新方案名称',NewPlan)=True then Begin
    if Trim(NewPlan)='' then Exit;
    if cxListBox1.Items.IndexOf(NewPlan)<>-1 then begin
      MessageError(Format('复制方案失败，名称重复!!![%s]',[NewPlan]));
      Exit;
    end;
    cdsCopy:=CreateAdoQ();
    cdsCopy.SQL.Text := 'Select * from 生产传递单_工价方案 Where ID<0';
    try
      cdsCopy.Open;
      cdsPlan.first;
      while not cdsPlan.Eof do begin
        cdsCopy.Append;
        CopyRecord(cdsPlan,cdsCopy,'ID,工价方案名称');
        SampleData(cdsCopy,'工价方案名称',NewPlan);
        if cdsCopy.State in [dsInsert,dsEdit] then cdsCopy.Post;
        cdsPlan.Next;
      end;
      cdsPlan.First;
      SaveDataSet(cdsCopy);  //保存数据
      Kdx := cxListBox1.Items.Add(NewPlan);
      cxListBox1.ItemIndex := Kdx;
      CurPlan :=NewPlan;
      cxListBox1.OnClick(cxListBox1);
      cdsCopy.Close;
    finally
      cdsCopy.Free;
    end;

  End;
end;

procedure TFrmGjPlan.btnDelPlanClick(Sender: TObject);
var
  sPlan:string;
  Kdx:Integer;
begin
  inherited;
  Kdx := cxListBox1.ItemIndex;
  if Kdx=-1 then Exit;

  sPlan := cxListBox1.Items.Strings[Kdx];

  if MessageYesCancel(Format('确认要删除方案【%s】吗？',[sPlan]))<>mrYes then Exit;

  if cdsPlan.RecordCount>1 then begin
    if MessageYesCancel(Format('方案【%s】包含工价数据,确认要删除吗？',[sPlan]))<>mrYes then Exit;
  end;
  RunSQL('Delete From 生产传递单_工价方案 Where 工价方案名称='+addYH(sPlan));
  cxListBox1.Items.Delete(Kdx);
  if Kdx > (cxListBox1.Items.Count-1) then
    Kdx := cxListBox1.Items.Count-1;
  cxListBox1.ItemIndex := Kdx;
  OpenData;
end;

procedure TFrmGjPlan.btnDelRowClick(Sender: TObject);
begin
  inherited;
  cdsPlan.Delete;
end;

procedure TFrmGjPlan.btnNewPlanClick(Sender: TObject);
var
  sPlan:string;
  Kdx:Integer;
begin
  inherited;
  sPlan := '新工价方案名称';
  if InputQuery('新方案','方案名称',sPlan)=True then Begin
    if Trim(sPlan)='' then Exit;
    if cxListBox1.Items.IndexOf(sPlan)<>-1 then begin
      raise Exception.Create(Format('"%s"已经存在！',[sPlan]));
      Exit;
    end;
    Kdx := cxListBox1.Items.Add(sPlan);
    cxListBox1.ItemIndex := Kdx;
    OpenData;
  End;
end;

procedure TFrmGjPlan.btnOKClick(Sender: TObject);
var
  Idx:integer;
  HXMC:string;
begin
  inherited;
  SelHXMCs:='';
  for Idx := 0 to CheckList1.Items.Count - 1 do begin
    if CheckList1.Items[Idx].Checked then begin
      HXMC := CheckList1.Items[Idx].Text;
      if SelHXMCs='' then SelHXMCs:=';';
      SelHXMCs := SelHXMCs + HXMC+';';
    end;
  end;
  if SelHXMCs='' then begin
    MessageError('请至少选择一个花型');
    Exit;
  end;
  if cxListBox1.ItemIndex=-1 then begin
    MessageError('请至少选择一个工价方案名称');
    Exit;
  end;
  ModalResult := mrOk;
end;

procedure TFrmGjPlan.btnReNameClick(Sender: TObject);
var
  oldPlan,NewPlan:string;
  Kdx:Integer;
begin
  inherited;
  Kdx := cxListBox1.ItemIndex;
  if Kdx=-1 then Exit;
  oldPlan := cxListBox1.Items.Strings[Kdx];
  NewPlan := oldPlan;
  if InputQuery('方案重命名','方案名称',NewPlan)=True then Begin
    if Trim(NewPlan)='' then Exit;
    if cxListBox1.Items.IndexOf(NewPlan)<>-1 then begin
      MessageError(Format('失败，名称重复!!![%s]',[NewPlan]));
      Exit;
    end;
//    RunSQL('Update 生产传递单_工价方案 Set 工价方案名称='+addYH(NewPlan)+' Where 工价方案名称='+ADDYH(oldPlan) );
    cxListBox1.Items.Strings[Kdx] := NewPlan;
    CurPlan :=NewPlan;
    cdsPlan.First;
    while not cdsPlan.Eof do begin
      SampleData(cdsPlan,'工价方案名称',NewPlan);
      cdsPlan.Next;
    end;
    cdsPlan.First;
    if cdsPlan.State in [dsInsert,dsEdit] then cdsPlan.Post;
    
  End;
end;

procedure TFrmGjPlan.btnSaveClick(Sender: TObject);
begin
  inherited;
  try
    if cdsPlan.State in [dsInsert,dsEdit] then cdsPlan.Post;
  except
    ShowADOCError('保存失败！');
  end;
end;

procedure TFrmGjPlan.cdsPlanAfterClose(DataSet: TDataSet);
begin
  inherited;
  btnAddRow.Enabled := cdsPlan.Active;
  btnDelRow.Enabled := cdsPlan.Active;
  btnSave.Enabled := cdsPlan.Active;
end;

procedure TFrmGjPlan.cdsPlanAfterEdit(DataSet: TDataSet);
begin
  inherited;
  btnSave.Enabled := True;
end;

procedure TFrmGjPlan.cdsPlanAfterInsert(DataSet: TDataSet);
begin
  inherited;
  btnSave.Enabled := True; 
end;

procedure TFrmGjPlan.cdsPlanAfterOpen(DataSet: TDataSet);
begin
  inherited;
  btnAddRow.Enabled := cdsPlan.Active;
  btnDelRow.Enabled := cdsPlan.Active;
end;

procedure TFrmGjPlan.cdsPlanAfterPost(DataSet: TDataSet);
begin
  inherited;
  LastGX := GetSS(cdsPlan,'工序名称');
  LastGG := GetSS(cdsPlan,'产品规格');
  btnSave.Enabled := False;
end;

function TFrmGjPlan.GetNextXHNo(XhLen: Integer=4;XHFld:string='序号'): string;
var
  Qry:TADOQuery;
  sMaxXH,sXH:string;
  vXh:Integer;
begin
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := cdsPlan.Connection;
    Qry.Clone(cdsPlan);
    sMaxXH:='';
    Qry.First;
    while not Qry.Eof do begin
      sXH:= Trim(Qry.FieldByName(XHFld).AsString);
      if sXH>sMaxXH then sMaxXH := sXH;
      Qry.Next;
    end;
    Qry.Close;
    vXh := StrToIntDef(sMaxXH,0);
    sMaxXH := LeftWith0(vXh+1,XhLen);
    Result := sMaxXH;
  finally
    Qry.Free;
  end;
end;

procedure TFrmGjPlan.cdsPlanNewRecord(DataSet: TDataSet);
var
  sXH:String;
begin
  inherited;
  sXH := GetNextXHNo();
  SampleData(cdsPlan,'序号',sXH);
  SampleData(cdsPlan,'工价方案名称',CurPlan);
  SampleData(cdsPlan,'工序名称',LastGX);
  SampleData(cdsPlan,'产品规格',LastGG+'(2)');
end;

procedure TFrmGjPlan.ChangeMode(canEdit: Boolean);   //是否是编辑模式，默认是为编辑模式
begin
  grp1.Visible := not canEdit;
  spl2.Visible := not canEdit;
  btnNewPlan.Enabled := canEdit;
  btnDelPlan.Enabled := canEdit;
  BtnReName.Enabled := canEdit;
  btnCopy.Enabled := canEdit;
  btnAddRow.Visible := canEdit;
  btnDelRow.Visible := canEdit;
  btnSave.Visible := canEdit;
  btnOK.Visible := not canEdit;
  btnCancel.Visible := not canEdit;
end;

procedure TFrmGjPlan.CheckList1ClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
begin
  if FinChking then Exit;
  try
    FinChking := True;
    ChkAll.Checked := False;
    ChkNone.Checked := False;
  finally
    FinChking := False;
  end;
end;

procedure TFrmGjPlan.ChkAllClick(Sender: TObject);
var
  isChk,isAll:Boolean;
  aTag,Idx:Integer;
begin
  if FinChking then Exit;
  try
    FinChking := True;
    ChkAll.Enabled := False;
    ChkNone.Enabled := False;
    aTag :=  (Sender as TcxCheckBox).Tag;
    isChk := (Sender as TcxCheckBox).Checked;
    if aTag=1 then begin
      isAll := isChk;
    end else begin
      isAll := not isChk;
    end;
    ChkAll.Checked := isAll;
    ChkNone.Checked := not isAll;
    for Idx := 0 to CheckList1.Items.Count - 1 do begin
      CheckList1.Items[Idx].Checked := isAll;
    end;
  finally
    FinChking := False;
    ChkAll.Enabled := True;
    ChkNone.Enabled := True;
  end;
end;

procedure TFrmGjPlan.cxListBox1Click(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmGjPlan.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  try
    if cdsPlan.State in [dsInsert,dsEdit] then cdsPlan.Post;
  except
    ShowADOCError('保存失败！');
  end;
end;

procedure TFrmGjPlan.FreshCheckList1;   //刷新花型名称列表
var
  ss:TStrings;
  Idx:Integer;
  itm:TcxCheckListBoxItem;
begin
  ss:=TStringList.Create;
  try
    CheckList1.Items.BeginUpdate;
    CheckList1.Items.Clear;
    FreshComboBox(ss,'生产传递单明细VIEW','花型中文名称','订单号='+addYH(CurDDH));
    for Idx:=0 to ss.Count - 1 do begin
      itm := CheckList1.Items.Add;
      itm.Text := ss.Strings[Idx];
    end;
  finally
    CheckList1.Items.EndUpdate;
    ss.Free;
  end;

end;


procedure TFrmGjPlan.FreshPlanList;    //刷新方案列表
var
  Qry:TadoQuery;
  sPlan:string;
begin
  Qry := CreateAdoQ();
  Qry.SQL.Text := 'Select Distinct 工价方案名称 FROM 生产传递单_工价方案';
  Qry.SQL.Add(' Where ISNULL(工价方案名称,SPACE(0))>SPACE(0) ');
  Qry.SQL.Add(' Order By 工价方案名称 ');
  try
    cxListBox1.Items.BeginUpdate;
    cxListBox1.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sPlan := GetSS(Qry,'工价方案名称');
      cxListBox1.Items.Add(sPlan);
      Qry.Next;
    end;
    Qry.Close;
    if cxListBox1.Items.Count=0 then begin
      cxListBox1.Items.Add('新工价方案名称');
    end;
    cxListBox1.ItemIndex := 0;
  finally
    cxListBox1.Items.EndUpdate;
    Qry.Free;
  end;

end;

procedure TFrmGjPlan.FreshPnlLeftWidth;   //刷新左侧列表的宽度
var
  Idx,sWid:Integer;
  sTxt,MaxTxt:string;
begin
  MaxTxt:='';
  for Idx := 0 to CheckList1.Items.Count - 1 do begin
    sTxt := Trim(CheckList1.Items[Idx].Text);
    if Length(sTxt)>Length(MaxTxt) then begin
      MaxTxt := sTxt;
    end;
  end;
  sWid := CheckList1.Canvas.TextWidth(MaxTxt+'123456')+30;
  if pnlLeft.Width<sWid then begin
    pnlLeft.Width := sWid;
  end;
end;

procedure TFrmGjPlan.OpenData;
var
  Kdx:Integer;
  sPlan,TranSQL:string;
begin
  Kdx := cxListBox1.ItemIndex;
  if Kdx<>-1 then begin
    sPlan := cxListBox1.Items.Strings[Kdx];
  end else begin
    sPlan := '!@#$';
  end;
  CurPlan := sPlan;
  if cdsPlan.Active and (cdsPlan.State in [dsInsert,dsEdit]) then btnSave.Click;
  TranSQL := '工价方案名称='+addYH(sPlan);
  ReplaceSQLSet(cdsPlan,TranSQL);
  try
    cdsPlan.Open;
  except
    CopyTo(cdsPlan.SQL.Text);
    ShowADOCError();
  end;

end;

procedure TFrmGjPlan.tmrOpenTimerTimer(Sender: TObject);
begin
  inherited;
  tmrOpenTimer.Enabled := False;
  FreshComboBox(TcxComboBoxProperties(View1GXMC.Properties).Items,'F_车间工序','工序名称');
  FreshComboBox(TcxComboBoxProperties(View1CPGG.Properties).Items,'生产传递单明细VIEW','产品规格',
          '订单号='+addYH(CurDDH));

  FreshPlanList;  //刷新方案列表
  FreshCheckList1;   //刷新花型名称列表
  cxListBox1.OnClick(cxListBox1);
  FreshPnlLeftWidth;   //刷新左侧列表的宽度
end;

end.
