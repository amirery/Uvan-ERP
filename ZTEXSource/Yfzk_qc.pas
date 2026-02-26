Unit Yfzk_qc;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, ADODB, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxDropDownEdit, cxCalendar,
  cxCurrencyEdit, StdCtrls, Buttons, cxContainer, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxGridCustomPopupMenu, cxGridPopupMenu, cxDBEdit;

Type
  TFrmYFZKQCYE = Class(TForm)
    AutoPanel1: TAutoPanel;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    AutoPanel2: TAutoPanel;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1YeaMon: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1QCYE: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1QCWKPJE: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    Label2: TLabel;
    BoxYea: TcxComboBox;
    Label1: TLabel;
    BoxMon: TcxComboBox;
    SeeBtn: TSpeedButton;
    OpenTimer: TTimer;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    View1Column1: TcxGridDBColumn;
    Procedure ExitBtnClick(Sender: TObject);
    Procedure SaveBtnClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure cdsMainAfterEdit(DataSet: TDataSet);
    Procedure View1GCMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1GCMCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1GCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1GCJCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure BoxMonPropertiesCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  Private
    { Private declarations }
    FModi: Boolean;
    FThisYeaMon:string;
    Procedure SetModi(Const Value: Boolean);
    procedure SetThisYeaMon(const Value:string);
    procedure FreshMonBox;    //刷新年度条目
    procedure OpenData;  //打开数据 
  Public
    { Public declarations }
    Property Modi: Boolean Read FModi Write SetModi;
    property ThisYeaMon:string read FThisYeaMon write SetThisYeaMon;
  End;

Var
  FrmYFZKQCYE: TFrmYFZKQCYE;

Implementation

Uses MyPublic, Sv_Data, Values, SelClient;

{$R *.dfm}

procedure TFrmYFZKQCYE.SeeBtnClick(Sender: TObject);
begin
  OpenData;
end;

Procedure TFrmYFZKQCYE.SetModi(Const Value: Boolean);
Begin
  If value = False Then Begin
    If cdsMain.State In [dsInsert, dsEdit] Then cdsMain.Post;
  End;
  SaveBtn.Enabled := Value;
  If FModi <> Value Then FModi := Value;
End;

procedure TFrmYFZKQCYE.SetThisYeaMon(const Value: string);
var
  prevMon, NextMon:string;

  procedure SetViewCanEdit(toEdit:Boolean);   //设置表格是否可编辑
  begin
    View1.OptionsData.Editing := toEdit;
    View1.OptionsData.Deleting := toEdit;
    View1.OptionsData.Inserting := toEdit;
    View1.OptionsData.Appending := toEdit;
    Self.Caption := '应付帐款期初余额  '+ IIF(toEdit,'-编辑','<只读>');
  end;
begin
  if FThisYeaMon=Value then Exit;
  FThisYeaMon := Value;
  prevMon := GetPrevMon(Value);
  NextMon := GetNextMon(Value);
//  if FldValueExist('应付帐款期初余额表','年月',NextMon,'Or 年月<>'+addYH(Value) )=True then begin
//    SetViewCanEdit(False);   //设置表格是否可编辑
//  end else begin
//    if FldValueExist('应付帐款期初余额表','年月',prevMon)=True then begin
//      SetViewCanEdit(False);   //设置表格是否可编辑
//    end else begin
//      SetViewCanEdit(True);   //设置表格可编辑
//    end;
//  end;
end;

procedure TFrmYFZKQCYE.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  OpenData;
end;

Procedure TFrmYFZKQCYE.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmYFZKQCYE.SaveBtnClick(Sender: TObject);
Var
  List: TStrings;
  gcmc: String;
  HasErr: Boolean;
Begin
  If cdsMain.State In [dsInsert, dsEdit] Then cdsMain.Post;
  List := TStringList.Create;
  HasErr := False;
  With cdsMain Do Begin
    DisableControls;
    First;
    While Not eof Do Begin
      gcmc := Trim(FieldByName('工厂简称').AsString);
      If List.IndexOf(gcmc) = -1 Then
        List.Add(gcmc)
      Else Begin
        HasErr := True;
        ShowMessage('工厂简称[' + gcmc + ']重复,不能保存数据,请检查!');
        Break;
      End;
      Next;
    End;
    EnableControls;
  End;
  List.Free;
  If HasErr Then Begin
    Abort;
    Exit;
  End;

  Try
    SvData.AdoC.BeginTrans;
    cdsMain.UpdateBatch();
    SvData.AdoC.CommitTrans;
    Modi := False;
  Except
    SvData.AdoC.RollbackTrans;
    If SaveAgain(cdsMain) Then Begin
      Modi := False;
    End
    Else Begin
      ShowADOCError;
      Abort;
    End;
  End;
End;

Procedure TFrmYFZKQCYE.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  If Modi Then Begin
    Case MessageDlg('数据已经修改,需要保存吗?', mtWarning, mbYesNoCancel, 0) Of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    End;
  End;
End;

procedure TFrmYFZKQCYE.FormCreate(Sender: TObject);
begin
  FreshMonBox;    //刷新年度条目
end;

Procedure TFrmYFZKQCYE.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

procedure TFrmYFZKQCYE.BoxMonPropertiesCloseUp(Sender: TObject);
begin
  OpenData;
end;

Procedure TFrmYFZKQCYE.cdsMainAfterEdit(DataSet: TDataSet);
Begin
  Modi := True;
End;

procedure TFrmYFZKQCYE.cdsMainNewRecord(DataSet: TDataSet);
begin
  SampleData(cdsMain,'年月',ThisYeaMon);
  SampleData(cdsMain,'所属公司',PGSJC);
end;

procedure TFrmYFZKQCYE.View1GCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Khmc,WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  KhMc := MySelClient('客户简称',2,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  Khmc := Trim(Khmc);
  If Khmc <> '' Then Begin
    SampleData(cdsMain, '工厂简称', Khmc);
    WriteClientInfo(cdsMain,Khmc);
  End;
end;

procedure TFrmYFZKQCYE.View1GCJCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhJc:string;
begin
  KhJc:=VariantAsString(DisplayValue);
  WriteClientInfo(cdsMain,KhJc);
end;

Procedure TFrmYFZKQCYE.View1GCMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  Khmc: String;
Begin
  KhMc := MySelClient(True,'客户简称');
  Khmc := Trim(Khmc);
  If Khmc <> '' Then Begin
    SampleData(cdsMain, '工厂简称', Khmc);
    WriteClientInfo(cdsMain,Khmc);
  End;
End;

procedure TFrmYFZKQCYE.View1GCMCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhJc:string;
begin
  KhJc:=VariantAsString(DisplayValue);
  WriteClientInfo(cdsMain,KhJc);
end;

procedure TFrmYFZKQCYE.FreshMonBox;
var
  Yea,Idx:Integer;
  sYea:string;
begin
  BoxYea.Properties.Items.Clear;
  Yea := Year(Date);
  For Idx := Yea-5 to Yea+5 do begin
    sYea := LeftWith0(Idx,4)+'年';
    BoxYea.Properties.Items.Add(sYea);
  end;
  sYea := FormatDateTime('yyyy',Date)+'年';
  Idx := BoxYea.Properties.Items.IndexOf(sYea);
  BoxYea.ItemIndex := Idx;
  BoxYea.Text := sYea;
  BoxMon.Text := FormatDateTime('mm',Date)+'月';
end;

procedure TFrmYFZKQCYE.OpenData;
var
  Yea,Mon,YeaMon:string;
begin
  if Modi then begin
    case MessageYesNo('数据已经修改,需要保存数据吗?') of
      mrYes: SaveBtn.Click;
      mrCancel: Exit;
    end;
  end;
  Yea := Trim(Copy(BoxYea.Text,1,4));
  Mon := Trim(Copy(BoxMon.Text,1,2));
  YeaMon := Yea+Mon;

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From 应付帐款期初余额表 ');
  cdsMain.SQL.Add('Where 年月='+addYH(YeaMon));
  cdsMain.SQL.Add('  And 所属公司='+addYH(PGSJC));
  try
    cdsMain.Open;
    ThisYeaMon:=YeaMon;
    Modi := False;
  except
    ShowADOCError();
  end;
end;


End.

