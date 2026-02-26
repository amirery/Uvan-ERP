unit ScclPrintSel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, StdCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, AutoPnl, Buttons,
  cxGraphics;

type
  TFrmScclPrintSel = class(TFrmBase)
    GroupBox1: TGroupBox;
    RB1: TRadioButton;
    RB2: TRadioButton;
    AutoPanel1: TAutoPanel;
    RptBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    RB3: TRadioButton;
    pnlCond: TAutoPanel;
    Label1: TLabel;
    LblDate: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    BoxDept: TcxComboBox;
    BoxMan: TcxComboBox;
    BoxDDH: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure RB1Click(Sender: TObject);
    procedure RptBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BoxDeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxDeptPropertiesCloseUp(Sender: TObject);
    procedure cxDateEdit1PropertiesCloseUp(Sender: TObject);
    procedure btnWHClick(Sender: TObject);
  private
    { Private declarations }
    FTag:Integer;
    CurRpt:string;
    procedure CreateRptList(AllowGZ:Boolean);  //创建报表列表(是否允许查看工资报表)
  public
    { Public declarations }
  end;


var
  FrmScclPrintSel: TFrmScclPrintSel;

procedure SelScclPrint;  //选择生产报表类型

implementation

uses
  Sv_Data, MyPublic, Values, PreviewForm, DateUtils;

{$R *.dfm}

procedure SelScclPrint;
begin
  OpenAsMDIForm(TFrmScclPrintSel,FrmScclPrintSel,Application.MainForm,False);
end;

procedure TFrmScclPrintSel.CreateRptList(AllowGZ:Boolean);  //创建报表列表
var
  RptList:TStringList;
  Idx,toTop,toLeft:Integer;
  sRpt:string;
  RB:TRadioButton;
begin
  RptList:=TStringList.Create;
  try
    for Idx := GroupBox1.ControlCount-1 downto 0 do begin
      GroupBox1.Controls[Idx].Free;
    end;
    FreshComboBox(RptList,'F_生产报表列表','报表名称','','编码');
    toTop := 29;   //初始位置
    toLeft := 40;  //初始位置
    for Idx := 0 to RptList.Count - 1 do begin
      sRpt := RptList.Strings[Idx];
      RB := TRadioButton.Create(GroupBox1);
      RB.Parent := GroupBox1;
      RB.Font.Size := 16;
      RB.Font.Style := [fsBold,fsUnderline];
      RB.Font.Color := clMaroon;
      if Idx=0 then RB.Font.Color := clBlue;
      RB.Caption := sRpt;
      RB.Name := 'RB'+Inttostr(Idx+1);
      RB.Tag := Idx+1;
      RB.Width := 200;
      RB.Top := toTop;
      RB.Left := toLeft;
      RB.Visible := True;
      RB.OnClick := RB1Click;
      if (Idx mod 2)=0 then begin
        toLeft := RB.Left + RB.Width + 40;
      end else begin
        toTop := toTop + 29;
        toLeft := 40;
      end;
      if AllowGZ=False then begin
        if (Pos('工资',sRpt)>0) Or (Pos('工价',sRpt)>0) then Begin
          RB.Enabled := False;   //不允许查看工资有关的报表
        End;
      end;
      if Idx=0 then begin
        RB.Checked := True;
        RB.OnClick(RB);
      end;
    end;
    Self.Height := toTop + 30 + 195;
    GroupBox1.Update;
  finally
    RptList.Free;
  end;
end;

procedure TFrmScclPrintSel.BoxDeptPropertiesCloseUp(Sender: TObject);
var
  sDept,sMan:string;
begin
  sDept := Trim(BoxDept.Text) ;
  if (sDept<>'') and (sDept<>'<所有部门>') then begin
    FreshComboBox(BoxMan.Properties.Items,'F_车间员工表','员工姓名','所属部门='+addYH(sDept));
  end else begin
    FreshComboBox(BoxMan.Properties.Items,'F_车间员工表','员工姓名');
  end;
  BoxMan.Properties.Items.Insert(0,'<所有员工>');

  sMan := Trim(BoxMan.Text);
  BoxMan.ItemIndex := BoxMan.Properties.Items.IndexOf(sMan);
end;

procedure TFrmScclPrintSel.BoxDeptPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
//var
//  sDept:string;
begin
  inherited;
//  sDept := VarToStr(DisplayValue);
//    if (sDept<>'') and (sDept<>'<所有部门>') then begin
//    FreshComboBox(BoxMan.Properties.Items,'F_车间员工表','员工姓名','所属部门='+addYH(sDept));
//  end else begin
//    FreshComboBox(BoxMan.Properties.Items,'F_车间员工表','员工姓名');
//  end;
//  BoxMan.Properties.Items.Insert(0,'<所有员工>');
end;

procedure TFrmScclPrintSel.btnWHClick(Sender: TObject);
begin
  inherited;
//  if MessageYesCancel('确认要维护无工价的报工数据吗？',mbYes)<>mrYes then Exit;
//  DSQL.Clear;
//  DSQL.Add('Update 生产传递单明细_生产  ');
//  DSQL.Add('  SET FROM_ID=MX.ID ');
//  DSQL.Add('From 生产传递单明细_生产 SC,生产传递单明细 MX ');
//  DSQL.Add('Where SC.生产传递单号=MX.生产传递单号 ');
//  DSQL.Add('  AND SC.产品编号=MX.产品编号 ');
//  DSQL.Add('  AND SC.花型中文名称=MX.花型中文名称 ');
//  DSQL.Add('  AND SC.产品规格=MX.产品规格 ');
//  DSQL.Add('  AND NOT FROM_ID in (Select ID From 生产传递单明细) ');
//  try
//    RunSQL(DSQL);
//    MessageInformation('恭喜，维护无工价的报工数据完成。');
//  except
//    ShowADOCError();
//  end;
end;

procedure TFrmScclPrintSel.cxDateEdit1PropertiesCloseUp(Sender: TObject);
var
  thisDate,EndDate:TDateTime;
begin
  inherited;
  thisDate := cxDateEdit1.Date;
  EndDate := MonEndDay(thisDate);
  cxDateEdit2.Date := EndDate;
end;

procedure TFrmScclPrintSel.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmScclPrintSel.FormCreate(Sender: TObject);
begin
  inherited;
  if DayOf(Date)<=10 then begin
    cxDateEdit1.Date := MonFirstDay(GoMonth(Date,-1));
    cxDateEdit2.Date := MonEndDay(GoMonth(Date,-1));
  end else begin
    cxDateEdit1.Date := MonFirstDay(Now);
    cxDateEdit2.Date := MonEndDay(Now);
  end;
end;

procedure TFrmScclPrintSel.FormShow(Sender: TObject);
var
  Vis:Boolean;
  jdx:Integer;
begin
//  btnWH.Enabled := IsAdmin Or IsManager;


  Vis := (Pos(UpperCase('AllowSeePrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;  //是否允许查看工价

  CreateRptList(Vis);  //创建报表列表

//  RB1.Checked := True;
//  RB1.OnClick(RB1);
//  RB2.Enabled := Vis;
//  RB3.Enabled := Vis;

  FreshComboBox(BoxDept.Properties.Items,'F_生产部门','生产部门','','生产部门');
  FreshComboBox(BoxMan.Properties.Items,'F_车间员工表','员工姓名');
  BoxDept.Properties.Items.Insert(0,'<所有部门>');
  BoxMan.Properties.Items.Insert(0,'<所有员工>');
end;

procedure TFrmScclPrintSel.RB1Click(Sender: TObject);
begin
  inherited;
  CurRpt := (Sender as TRadioButton).Caption;
  CurRpt := GetRptList(CurRpt,CurRpt);
  FTag := (Sender as TRadioButton).Tag;
end;

procedure TFrmScclPrintSel.RptBtnClick(Sender: TObject);
var
  sDate1, sDate2, sDept, sMan, sDDH,sRpts:string;
begin
  inherited;
  sDate1 := FormatDateTime('yyyymmdd',cxDateEdit1.Date);
  sDate2 := FormatDateTime('yyyymmdd',cxDateEdit2.Date);
  sDept  := Trim(BoxDept.Text);
  sMan   := Trim(BoxMan.Text);
  sDDH   := Trim(BoxDDH.Text);
  if SameText(sDept,'<所有部门>') then sDept:='';
  if SameText(sMan,'<所有员工>') then sMan:='';

  AddPrnTask('生产开始日期',sDate1);
  AddPrnTask('生产终止日期',sDate2);
  AddPrnTask('生产部门名称',sDept);
  AddPrnTask('生产完工人员',sMan);
  AddPrnTask('生产订单号',sDDH);

  sRpts := GetRptList(CurRpt,CurRpt);

  ViewReport(Self,sRpts,sRpts,'',CurRpt);
  ModalResult := mrOk;
end;

end.
