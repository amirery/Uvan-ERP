unit HjdFldSet;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, ADODB, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, AutoPnl, cxDropDownEdit, cxTextEdit, Buttons,
  cxCheckBox, StdCtrls, cxVGrid, cxDBVGrid, cxContainer, cxMaskEdit, cxCalendar,
  cxDBEdit, cxButtonEdit, cxCurrencyEdit;

type
  TFrmHjdFldSet = class(TFrmBase)
    pnlMain: TAutoPanel;
    AutoPanel1: TAutoPanel;
    PnlLeft: TAutoPanel;
    AutoPanel2: TAutoPanel;
    View1: TcxGridDBTableView;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMain1: TADOQuery;
    cdsMain2: TADOQuery;
    dsMain1: TDataSource;
    dsMain2: TDataSource;
    View1FldName: TcxGridDBColumn;
    View1FldType: TcxGridDBColumn;
    View1BoxType: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1Color: TcxGridDBColumn;
    View1Dis: TcxGridDBColumn;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    PnlRight: TAutoPanel;
    AutoPanel4: TAutoPanel;
    btn3: TSpeedButton;
    btn4: TSpeedButton;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2XH: TcxGridDBColumn;
    View2FldName: TcxGridDBColumn;
    View2FldType: TcxGridDBColumn;
    View2BoxType: TcxGridDBColumn;
    View2Color: TcxGridDBColumn;
    View2Dis: TcxGridDBColumn;
    Lv2: TcxGridLevel;
    BtnApply: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    OpenTimer: TTimer;
    BitBtn1: TBitBtn;
    chkShowDel: TcxCheckBox;
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure View2Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn4Click(Sender: TObject);
    procedure BtnApplyClick(Sender: TObject);
    procedure cdsMain1AfterEdit(DataSet: TDataSet);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure chkShowDelClick(Sender: TObject);
  private
    { Private declarations }
    isModi:Boolean;
    NeedApply:Boolean;
    procedure reSizePanel;
    procedure addNewFld(GridIndex:Integer;fldName:string;fldType:string='数字';inputType:string='文本框';
                      fldColor:string='白色';isInner:Boolean=False);
    procedure OpenData;
  public
    { Public declarations }
    vGrid1: TcxDBVerticalGrid;
    vGrid2: TcxDBVerticalGrid;
    procedure FreshAllGridRowField; //刷新所有表枨的字段
  end;

var
  FrmHjdFldSet: TFrmHjdFldSet;

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure TFrmHjdFldSet.addNewFld(GridIndex:Integer;fldName:string;fldType:string='数字';inputType:string='文本框';
                      fldColor:string='白色';isInner:Boolean=False);
var
  dSet:TDataSet;
  View:TcxGridDBTableView;
begin
  case GridIndex of
    1:begin dSet:=cdsMain1; View := View1; end;
    else begin dSet:=cdsMain2; View := View2; end;
  end;
  if dSet.Locate('字段名称',fldName,[])=True then Exit;
  
  View.BeginUpdate;
  try
    dSet.Append;
    SampleData(dSet,'表格号',GridIndex);
    SampleData(dSet,'字段名称',fldName);
    SampleData(dSet,'字段类型',fldType);
    SampleData(dSet,'输入框类型',inputType);
    SampleData(dSet,'位置序号',dSet.RecordCount+1);
    SampleData(dSet,'提示颜色',fldColor);
    SampleData(dSet,'内置字段',isInner);
    if dSet.State in [dsInsert,dsEdit] then dSet.Post;
  finally
    View.EndUpdate;
  end;
end;

procedure TFrmHjdFldSet.BtnApplyClick(Sender: TObject);
var
  fldName,fldType:string;
begin
  inherited;
  if MessageYesCancel('确认要应用所有修改吗？')<>MrYes then Exit;
  cdsMain1.First;
  while not cdsMain1.Eof do begin
    fldName := GetSS(cdsMain1,'字段名称');
    fldType := GetSS(cdsMain1,'字段类型');
    if fldType='数字' then begin
      if TblExistFld('核价单明细',fldName)=False then begin
        RunSQL('Alter table 核价单明细 add ' +fldName+ ' Float null');
      end;
    end else begin
      if TblExistFld('核价单明细',fldName)=False then begin
        RunSQL('Alter table 核价单明细 add ' +fldName+ ' varchar(200) null');
      end;
    end;
    cdsMain1.Next;
  end;
  cdsMain2.First;
  while not cdsMain2.Eof do begin
    fldName := GetSS(cdsMain2,'字段名称');
    fldType := GetSS(cdsMain2,'字段类型');
    if fldType='数字' then begin
      if TblExistFld('核价单明细',fldName)=False then begin
        RunSQL('Alter table 核价单明细 add ' +fldName+ ' Float null');
      end;
    end else begin
      if TblExistFld('核价单明细',fldName)=False then begin
        RunSQL('Alter table 核价单明细 add ' +fldName+ ' varchar(200) null');
      end;
    end;
    cdsMain2.Next;
  end;
  cdsMain1.First;
  cdsMain2.First;
  NeedApply := False;
end;

procedure TFrmHjdFldSet.cdsMain1AfterEdit(DataSet: TDataSet);
begin
  inherited;
  isModi := True;
  NeedApply := True;
end;

procedure TFrmHjdFldSet.chkShowDelClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmHjdFldSet.BitBtn1Click(Sender: TObject);
begin
  inherited;
  if isAdmin=False then begin
    MessageError('仅有系统管理员才有权限进行此操作！');
    Exit;
  end;
  FreshAllGridRowField; //刷新所有表枨的字段
end;

procedure TFrmHjdFldSet.BitBtn2Click(Sender: TObject);
begin
  inherited;
  SaveDataSet(cdsMain1);
  SaveDataSet(cdsMain2);
  isModi := False;
  ModalResult := mrOk;
end;

procedure TFrmHjdFldSet.BitBtn3Click(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmHjdFldSet.btn1Click(Sender: TObject);
begin
  inherited;
  addNewFld(1,'新字段',        '数字','文本框','白色',False);
  NeedApply := True;
end;

procedure TFrmHjdFldSet.btn2Click(Sender: TObject);
begin
  inherited;
  SampleData(cdsMain1,'已删除',True);
  SampleData(cdsMain1,'禁用',True);
  NeedApply := True;
end;

procedure TFrmHjdFldSet.btn3Click(Sender: TObject);
begin
  inherited;
  addNewFld(2,'新字段',        '数字','文本框','白色',False);
  NeedApply := True;
end;

procedure TFrmHjdFldSet.btn4Click(Sender: TObject);
begin
  inherited;
  SampleData(cdsMain2,'已删除',True);
  SampleData(cdsMain2,'禁用',True);
  NeedApply := True;
end;

procedure TFrmHjdFldSet.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if isModi then begin
    case MessageYesNo('数据已修改，需要保存数据吗？') of
      mrYes:begin SaveDataSet(cdsMain1); SaveDataSet(cdsMain2); end;
      mrCancel: CanClose := False;
    end;
  end;
end;

procedure TFrmHjdFldSet.FormResize(Sender: TObject);
begin
  inherited;
  reSizePanel;
end;

procedure TFrmHjdFldSet.FormShow(Sender: TObject);
begin
  inherited;
  reSizePanel;
end;

procedure TFrmHjdFldSet.reSizePanel;
begin
   PnlLeft.Width := Self.Width div 2;
   PnlRight.Width := PnlLeft.Width;
end;

procedure TFrmHjdFldSet.OpenData;
begin
  cdsMain1.Close;
  cdsMain2.Close;
  cdsMain1.SQL.Text := 'Select * from 核价单字段 ';
  cdsMain1.SQL.Add(' Where 表格号=1 ');
  if chkShowDel.Checked=False then
    cdsMain1.SQL.Add('  and isnull(已删除,0)=0 ');
  cdsMain1.SQL.Add('Order By 位置序号 ');

  cdsMain2.SQL.Text := 'Select * from 核价单字段 ';
  cdsMain2.SQL.Add(' Where 表格号=2 ');
  if chkShowDel.Checked=False then
    cdsMain2.SQL.Add('  and isnull(已删除,0)=0 ');
  cdsMain2.SQL.Add('Order By 位置序号 ');

  try
    cdsMain1.Open;
    cdsMain2.Open;
  except
    CopyTo(cdsMain1.SQL.Text+'   '+cdsMain2.SQL.Text);
    ShowADOCError('打开失败：');
  end;
end;

procedure TFrmHjdFldSet.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  OpenData;

  Exit;

  if cdsMain1.RecordCount=0 then begin  //自动增加配置
    addNewFld(1,'坯布',        '数字','文本框','白色',False);
    addNewFld(1,'缩率',        '数字','百分比','白色',False);
    addNewFld(1,'染色',        '数字','文本框','白色',False);
    addNewFld(1,'印花',        '数字','文本框','白色',False);
    addNewFld(1,'涂层',        '数字','文本框','白色',False);
    addNewFld(1,'防水防火防霉','数字','文本框','白色',False);
    addNewFld(1,'压光',        '数字','文本框','白色',False);
    addNewFld(1,'面料成本',    '数字','文本框','黄色',True);
    addNewFld(1,'用料',        '数字','文本框','白色',False);
    addNewFld(1,'衬布单价',    '数字','文本框','白色',False);
    addNewFld(1,'衬布用料',    '数字','文本框','白色',False);
    addNewFld(1,'做工',        '数字','文本框','白色',False);
    addNewFld(1,'袋子',        '数字','文本框','白色',False);
    addNewFld(1,'衬板',        '数字','文本框','白色',False);
    addNewFld(1,'彩卡',        '数字','文本框','白色',False);
    addNewFld(1,'铅条',        '数字','文本框','白色',False);
  end;
  if cdsMain2.RecordCount=0 then begin  //自动增加配置
    addNewFld(2,'棉绳',        '数字','文本框','白色',False);
    addNewFld(2,'四合扣',      '数字','文本框','白色',False);
    addNewFld(2,'挂钩',        '数字','文本框','白色',False);
    addNewFld(2,'拷扣',        '数字','文本框','白色',False);
    addNewFld(2,'腰衬或带',    '数字','文本框','白色',False);
    addNewFld(2,'纸箱',        '数字','文本框','白色',False);
    addNewFld(2,'运费',        '数字','文本框','白色',False);
    addNewFld(2,'其他工艺',    '数字','文本框','白色',False);
    addNewFld(2,'汇率',        '数字','文本框','白色',False);
    addNewFld(2,'利润率',      '数字','百分比','白色',False);
    addNewFld(2,'佣金',        '数字','百分比','白色',False);
  end;
end;

procedure TFrmHjdFldSet.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if GetBB(cdsMain1,'内置字段')=True then begin
    AAllow := False;
  end;
end;

procedure TFrmHjdFldSet.View2Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if GetBB(cdsMain2,'内置字段')=True then begin
    AAllow := False;
  end;
end;

procedure TFrmHjdFldSet.FreshAllGridRowField; //刷新所有表枨的字段
var
  Qry:TADOQuery;
  Idx:Integer;
  Row:TcxCustomRow;
  DBRow:TcxDBEditorRow;
  Fld:string;
begin
  Qry:=CreateAdoQ();
  Qry.SQL.Text := 'Select * from 核价单字段 Order By 表格号,位置序号 ';
  try
    Qry.Open;
    Row := vGrid1.FirstRow;
    Idx:=0;
    while Assigned(Row) do begin
      if (Row is TcxDBEditorRow) then begin
        Inc(Idx);
        DBRow := TcxDBEditorRow(Row);
        Fld := DBRow.Properties.DataBinding.FieldName;
        if Qry.Locate('字段名称',Fld,[])=False then begin
          Qry.Append;
          SampleData(Qry,'禁用',not DBRow.Visible);
        end;
        SampleData(Qry,'表格号',1);
        SampleData(Qry,'字段名称',Fld);
        SampleData(Qry,'位置序号',Idx);
        SampleData(Qry,'提示颜色','白色');
        SampleData(Qry,'字段类型','文本');
        SampleData(Qry,'输入框类型','文本框');
        SampleData(Qry,'内置字段',False);

        //文本框/数字框/百分比/下拉框/按钮框/日期框
        if Assigned(DBRow.Properties) and Assigned(DBRow.Properties.EditPropertiesClass) then begin
          if DBRow.Properties.EditProperties is TcxDateEditProperties then begin  //日期框
            SampleData(Qry,'字段类型','日期');
            SampleData(Qry,'输入框类型','日期框');
          end else
          if DBRow.Properties.EditProperties is TcxCurrencyEditProperties then begin  //数字框
            SampleData(Qry,'字段类型','数字');
            SampleData(Qry,'输入框类型','数字框');
            SampleData(Qry,'显示格式',TcxCurrencyEditProperties(DBRow.Properties.EditProperties).DisplayFormat);
            if Pos('%',TcxCurrencyEditProperties(DBRow.Properties.EditProperties).DisplayFormat)>0 then begin
              SampleData(Qry,'字段类型','数字');
              SampleData(Qry,'输入框类型','百分比');
            end;
          end else
          if DBRow.Properties.EditProperties is TcxComboBoxProperties then begin  //下拉框
            SampleData(Qry,'字段类型','文本');
            SampleData(Qry,'输入框类型','下拉框');
           end else
          if DBRow.Properties.EditProperties is TcxButtonEditProperties then begin  //按钮框
            SampleData(Qry,'字段类型','文本');
            SampleData(Qry,'输入框类型','按钮框');
          end else begin  //其它为文本框
            SampleData(Qry,'字段类型','文本');
            SampleData(Qry,'输入框类型','文本框');
          end;
        end else begin    //其它为文本框
          SampleData(Qry,'字段类型','文本');
          SampleData(Qry,'输入框类型','文本框');
        end;
      end;
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Row := vGrid1.NextRow(Row);
    end;

    Row := vGrid2.FirstRow;
    Idx:=0;
    while Assigned(Row) do begin
      if (Row is TcxDBEditorRow) then begin
        Inc(Idx);
        DBRow := TcxDBEditorRow(Row);
        Fld := DBRow.Properties.DataBinding.FieldName;
        if Qry.Locate('字段名称',Fld,[])=False then begin
          Qry.Append;
          SampleData(Qry,'禁用',not DBRow.Visible);
        end;
        SampleData(Qry,'表格号',2);
        SampleData(Qry,'字段名称',Fld);
        SampleData(Qry,'位置序号',Idx);
        SampleData(Qry,'提示颜色','白色');
        SampleData(Qry,'字段类型','文本');
        SampleData(Qry,'输入框类型','文本框');
        SampleData(Qry,'内置字段',False);

        //文本框/数字框/百分比/下拉框/按钮框/日期框
        if Assigned(DBRow.Properties) and Assigned(DBRow.Properties.EditPropertiesClass) then begin
          if DBRow.Properties.EditProperties is TcxDateEditProperties then begin  //日期框
            SampleData(Qry,'字段类型','日期');
            SampleData(Qry,'输入框类型','日期框');
          end else
          if DBRow.Properties.EditProperties is TcxCurrencyEditProperties then begin  //数字框
            SampleData(Qry,'字段类型','数字');
            SampleData(Qry,'输入框类型','数字框');
            SampleData(Qry,'显示格式',TcxCurrencyEditProperties(DBRow.Properties.EditProperties).DisplayFormat);
            if Pos('%',TcxCurrencyEditProperties(DBRow.Properties.EditProperties).DisplayFormat)>0 then begin
              SampleData(Qry,'字段类型','数字');
              SampleData(Qry,'输入框类型','百分比');
            end;
          end else
          if DBRow.Properties.EditProperties is TcxComboBoxProperties then begin  //下拉框
            SampleData(Qry,'字段类型','文本');
            SampleData(Qry,'输入框类型','下拉框');
           end else
          if DBRow.Properties.EditProperties is TcxButtonEditProperties then begin  //按钮框
            SampleData(Qry,'字段类型','文本');
            SampleData(Qry,'输入框类型','按钮框');
          end else begin  //其它为文本框
            SampleData(Qry,'字段类型','文本');
            SampleData(Qry,'输入框类型','文本框');
          end;
        end else begin    //其它为文本框
          SampleData(Qry,'字段类型','文本');
          SampleData(Qry,'输入框类型','文本框');
        end;
      end;
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Row := vGrid2.NextRow(Row);
    end;

    SaveDataSet(Qry);

    OpenData;
    ShowMessage('数据已刷新！');
  finally
    Qry.Free;
  end;
  
end;

end.
