unit ManRightSetFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, StdCtrls, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Buttons, cxCheckListBox, AutoGrpBox, cxButtonEdit, cxDBEdit,
  Base_Frm, DB, ADODB, cxDBCheckListBox, cxLookAndFeelPainters;

type
  TFrmManRightSet = class(TForm)
    Pnltop: TAutoPanel;
    Label1: TLabel;
    ManTypeBox: TcxComboBox;
    Bevel1: TBevel;
    saveBtn: TSpeedButton;
    Bevel2: TBevel;
    ExitBtn: TSpeedButton;
    pnlGrpBox: TGroupBox;
    pnlMain: TAutoPanel;
    Splitter1: TSplitter;
    TblMainGrpBox: TGroupBox;
    TblDtlGrpBox: TGroupBox;
    Splitter2: TSplitter;
    BillChkList: TcxCheckListBox;
    AutoGrpBox1: TAutoGrpBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    TblMainBox: TcxDBButtonEdit;
    TblDtlBox: TcxDBButtonEdit;
    OpenTimer1: TTimer;
    QryClass: TADOQuery;
    sQryClass: TDataSource;
    MainLimitBox: TcxDBCheckListBox;
    BillRight: TADOQuery;
    sBillRight: TDataSource;
    DtlLimitBox: TcxDBCheckListBox;
    procedure ExitBtnClick(Sender: TObject);
    procedure OpenTimer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ManTypeBoxPropertiesChange(Sender: TObject);
    procedure BillChkListClick(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BillRightAfterEdit(DataSet: TDataSet);
    procedure saveBtnClick(Sender: TObject);
    procedure QryClassAfterEdit(DataSet: TDataSet);
    procedure BillChkListClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    FModi:Boolean;
    FDisRun:Boolean;
    ClassList:TStrings;
    FCurClass:string;
    procedure SetModi(const Value:Boolean);
    procedure SetCurClass(const Value:string);
    procedure FreshManTypes;   //刷新人员类型列表
    procedure FreshFormClass;  //刷新单据列表
    procedure OpenClassData(sClass:string);  //打开窗口类的数据
    function GetCurManType:string;   //获取当前的人员类型
    procedure FreshFldList(sTbl:string;LimitBox:TcxDBCheckListBox); //根据表刷新可用字段
    procedure OpenBillRight(sManType:string);  //打开人员类型的单据权限表
    procedure FreshBillListChkState(sManType:string); //刷新单据列表的检查状态
  public
    { Public declarations }
    property Modi:Boolean read FModi write SetModi;
    property CurClass:string read FCurClass write SetCurClass;
  end;

procedure SetManTypeRights;  //设置人员类型的权限

var
  FrmManRightSet: TFrmManRightSet;

implementation

uses Sv_Data, MyPublic, Values, Sel_Tbl;

{$R *.dfm}

procedure SetManTypeRights;  //设置人员类型的权限
begin
  With TFrmManRightSet.Create(Application) do begin
    ShowModal;
    Free;
  end;
end;

procedure TFrmManRightSet.BillChkListClick(Sender: TObject);
var
  Kdx:Integer;
begin
  Kdx:=BillChkList.ItemIndex;
  if Kdx=-1 then Exit;
  if QryClass.State in [dsInsert,dsEdit] then QryClass.Post;
  CurClass := ClassList[Kdx];
end;

procedure TFrmManRightSet.BillChkListClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
begin
  CurClass:= ClassList.Strings[AIndex];
  if BillRight.Locate('窗体类别',CurClass,[]) then begin
    SampleData(BillRight,'启用',ANewState=cbsChecked);
  end;
end;

procedure TFrmManRightSet.BillRightAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmManRightSet.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTbl,Cond:string;
begin
  Cond:=' OBJECTPROPERTY(id, N''IsUserTable'') = 1 ';
  sTbl:=SelTbl('sysobjects','name',Cond,'','name,crdate');
  if sTbl='' then Exit;
  SampleData(QryClass,'主表表名',sTbl);
  FreshFldList(sTbl,MainLimitBox);
end;

procedure TFrmManRightSet.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTbl,Cond:string;
begin
  Cond:=' OBJECTPROPERTY(id, N''IsUserTable'') = 1 ';
  sTbl:=SelTbl('sysobjects','name',Cond,'','name,crdate');
  if sTbl='' then Exit;
  SampleData(QryClass,'从表表名',sTbl);
  FreshFldList(sTbl,DtlLimitBox);
end;

procedure TFrmManRightSet.ExitBtnClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmManRightSet.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then begin
    case MessageYesNo('数据已经修改,您需要保存数据吗?') of
      mrYes: saveBtn.Click;
      mrCancel: CanClose:=False;
    end;
  end;
end;

procedure TFrmManRightSet.FormCreate(Sender: TObject);
begin
  ClassList:=TStringList.Create;
end;

procedure TFrmManRightSet.FormDestroy(Sender: TObject);
begin
  if Assigned(ClassList) then ClassList.Free;
end;

procedure TFrmManRightSet.FreshBillListChkState(sManType: string);  //刷新单据列表的检查状态
var
  Idx:Integer;
  Qry:TADOQuery;
  sClass:string;
begin
  for Idx:= 0 to BillChkList.Items.Count - 1 do begin
    BillChkList.Items[Idx].Checked := False;
  end;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:= SvData.ADOC;
  Qry.SQL.Text:='Select Distinct 窗体类别 From 单据权限表' ;
  Qry.SQL.Add(' Where isNULL(启用,0)=1 ');
  Qry.SQL.Add(' and 人员类型='+addYH(sManType));
  try
    Try
      Qry.Open;
      Qry.First;
      While not Qry.Eof do begin
        sClass:=Trim(Qry.Fields[0].AsString);
        if ClassList.IndexOf(sClass)<>-1 then begin
          BillChkList.Items[ClassList.IndexOf(sClass)].Checked := True;
        end;
        Qry.Next;
      end;
      Qry.Close;
    except
      MessageError(GetException);
    End;
  finally
    Qry.Free;
  end;
end;

procedure TFrmManRightSet.FreshFldList(sTbl: string; LimitBox: TcxDBCheckListBox);  //根据表刷新可用字段
var
  Qry:TADOQuery;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text:='Select name From dbo.syscolumns ';
  Qry.SQL.Add(' Where ID=object_id(N'+addYH('['+sTbl+']')+')');
  Qry.SQL.Add(' and Name<>'+addYH('ID'));
  Qry.SQL.Add(' Order by colid ');
  LimitBox.Items.BeginUpdate;
  try
    try
      LimitBox.Items.Clear;
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        LimitBox.Items.Add.Text := Trim(Qry.Fields[0].AsString);
        Qry.Next;
      end;
      Qry.Close;
    except
      GetException;
    end;
  finally
    LimitBox.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmManRightSet.FreshFormClass;
var
  Qry:TADOQuery;
  sClass,sName:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select Distinct 窗体类别,单据名称 From 窗体类别表 ';
  Qry.SQL.Add(' Order By 单据名称,窗体类别');
  try
    try
      Qry.Open;
      Qry.First;
      ClassList.Clear;
      BillChkList.Items.Clear;
      while not Qry.Eof do begin
        sClass:=Trim(Qry.Fields[0].AsString);
        sName :=Trim(Qry.Fields[1].AsString);
        if sName='' then sName := sClass;
        ClassList.Add(sClass);
        BillChkList.Items.Add.Text := sName;
        Qry.Next;
      end;
      Qry.Close;
    Except
      MessageError(GetException);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmManRightSet.FreshManTypes;
var
  Idx:Integer;
begin
  ManTypeBox.Properties.Items.Clear;
  for Idx := Low(ManTypes)+1 to High(ManTypes) do begin
    ManTypeBox.Properties.Items.Add(ManTypes[Idx]);
  end;
end;

function TFrmManRightSet.GetCurManType: string;  //获取当前的人员类型
var
  Kdx:Integer;
begin
  Result:='!@#$%';
  Kdx:=ManTypeBox.ItemIndex;
  If Kdx=-1 then Exit;
  Result := ManTypeBox.Properties.Items[Kdx];
end;

procedure TFrmManRightSet.ManTypeBoxPropertiesChange(Sender: TObject);
var
  Kdx:Integer;
  sManType:string;
begin
  if FDisRun then Exit;
  if Modi then begin
    case MessageYesNo('数据已经修改,您需要保存数据吗?') of
      mrYes: saveBtn.Click;
      mrNo: Modi:=False;
      mrCancel: Exit;
    end;
  end;
  Kdx:=ManTypeBox.ItemIndex;
  if Kdx=-1 then Exit;
  sManType:=ManTypeBox.Properties.Items[Kdx];
  FreshBillListChkState(sManType); //刷新单据列表的检查状态
  OpenBillRight(sManType);   //打开该人员类型的单据权限表
  BillChkList.ItemIndex := 0 ;
  BillChkList.OnClick(BillChkList);
end;

procedure TFrmManRightSet.OpenBillRight(sManType: string);  //打开人员类型的单据权限表
var
  TranSQL:string;
begin
  TranSQL:='人员类型='+addYH(sManType);
  ReplaceSQLSet(BillRight,TranSQL);
  try
    BillRight.Open;
  except
    MessageError(GetException);
  end;
end;

procedure TFrmManRightSet.OpenClassData(sClass: string);
var
  TranSQL,sMainTbl,sDtlTbl,sManType,sBill:string;
begin
  TranSQL:='窗体类别='+addYH(sClass);
  ReplaceSQLSet(QryClass,TranSQL);
  try
    QryClass.Open;
    sMainTbl := Trim(QryClass.FieldByName('主表表名').AsString);
    sDtlTbl  := Trim(QryClass.FieldByName('从表表名').AsString);
    sBill    := Trim(QryClass.FieldByName('单据名称').AsString);
    TblMainGrpBox.Caption := '['+sMainTbl+']限制访问字段列表 (限制请打 "√")';
    TblDtlGrpBox.Caption := '['+sDtlTbl+']限制访问字段列表 (限制请打 "√")';
    FreshFldList(sMainTbl,MainLimitBox);
    FreshFldList(sDtlTbl,DtlLimitBox);
    if BillRight.Locate('窗体类别',sClass,[])=False then begin
      BillRight.Append;
      sManType:=GetCurManType;
      SampleData(BillRight,'人员类型',sManType);
      SampleData(BillRight,'单据名称',sBill);
      SampleData(BillRight,'窗体类别',sClass);
      BillRight.CheckBrowseMode;
    end;
  except
    MessageError(GetException);
  end;
end;

procedure TFrmManRightSet.OpenTimer1Timer(Sender: TObject);
var
  Cond:string;
begin
  OpenTimer1.Enabled:=False;
  FreshManTypes;
  FreshFormClass;
  ManTypeBox.ItemIndex:=0;
  Cond:=' OBJECTPROPERTY(id, N''IsUserTable'') = 1 ';
  FreshComboBox(TblMainBox.Properties.LookupItems,'sysobjects','name',Cond,'Name');
  TblDtlBox.Properties.LookupItems.Assign(TblMainBox.Properties.LookupItems);
end;

procedure TFrmManRightSet.QryClassAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmManRightSet.saveBtnClick(Sender: TObject);
begin
  if QryClass.State in [dsInsert,dsEdit] then QryClass.Post;
  BillRight.CheckBrowseMode;
  try
    SvData.ADOC.BeginTrans;
    BillRight.UpdateBatch();
    SvData.ADOC.CommitTrans;
    Modi:=False;
  except
    SvData.ADOC.RollbackTrans;
    MessageError(GetException);
  end;
end;

procedure TFrmManRightSet.SetCurClass(const Value: string);
begin
  if FCurClass=Value then Exit;
  FCurClass:=Value;
  OpenClassData(FCurClass);
end;

procedure TFrmManRightSet.SetModi(const Value: Boolean);
begin
  saveBtn.Enabled := Value;
  if Value=False then begin
    QryClass.CheckBrowseMode;
    BillRight.CheckBrowseMode;
  end;
  if FModi=Value then Exit;
  FModi:=Value;
end;

end.
