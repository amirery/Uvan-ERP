unit Change_Date;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, StdCtrls, CheckLst, DB, ADODB, Buttons;

type
  TFrmChangeDate = class(TFrmBase)
    GroupBox1: TGroupBox;
    ChkBox1: TCheckListBox;
    AutoPanel1: TAutoPanel;
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    GroupBox2: TGroupBox;
    SpeedButton1: TSpeedButton;
    btnYeaMon: TSpeedButton;
    SpeedButton3: TSpeedButton;
    Btn1: TSpeedButton;
    Btn2: TSpeedButton;
    Btn3: TSpeedButton;
    Btn4: TSpeedButton;
    Btn5: TSpeedButton;
    Btn6: TSpeedButton;
    Btn7: TSpeedButton;
    Btn8: TSpeedButton;
    Btn9: TSpeedButton;
    Btn10: TSpeedButton;
    Btn11: TSpeedButton;
    Btn12: TSpeedButton;
    Btn13: TSpeedButton;
    Btn14: TSpeedButton;
    Btn15: TSpeedButton;
    Btn16: TSpeedButton;
    Btn17: TSpeedButton;
    Btn18: TSpeedButton;
    Btn19: TSpeedButton;
    Btn20: TSpeedButton;
    Btn21: TSpeedButton;
    Btn22: TSpeedButton;
    Btn23: TSpeedButton;
    Btn24: TSpeedButton;
    Btn25: TSpeedButton;
    Btn26: TSpeedButton;
    Btn27: TSpeedButton;
    Btn28: TSpeedButton;
    Btn29: TSpeedButton;
    Btn30: TSpeedButton;
    Btn31: TSpeedButton;
    Btn32: TSpeedButton;
    Btn33: TSpeedButton;
    Btn34: TSpeedButton;
    Btn35: TSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    saveBtn: TSpeedButton;
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
    FthisYea:Integer;
    FthisMonth:Integer;
    procedure SetThisMonth(Value:Integer);
    procedure FreshCanWhTbl; //刷新可维护表的列表
    procedure SetAllDayBtnsVisible(canVis:Boolean);  //设置所有按钮是否可见
    procedure SetDayBtns;  //根据月份设置按钮
//    function FindDayBtn(KeyIdx:Integer):TSpeedButton;
  public
    { Public declarations }
    property thisYea:Integer read FthisYea write FthisYea;
    property thisMonth:Integer read FthisMonth write SetThisMonth;
  end;

var
  FrmChangeDate: TFrmChangeDate;

implementation

uses Sv_Data, DateUtils, MyPublic, Values;

{$R *.dfm}

{ TFrmChangeDate }

procedure TFrmChangeDate.FreshCanWhTbl; //刷新可维护表的列表
var
  Qry:TADOQuery;
  Kdx:Integer;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name Like ''%日期%'')');
  Qry.SQL.Add('Order By name');
  try
    ChkBox1.Items.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Kdx:=ChkBox1.Items.Add(Trim(Qry.FIeldByName('name').AsString));
      ChkBox1.Checked[Kdx]:=True;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmChangeDate.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshCanWhTbl; //刷新可维护表的列表
  thisYea := YearOf(Date);
  thisMonth := MonthOf(Date);
end;

procedure TFrmChangeDate.SetAllDayBtnsVisible(canVis: Boolean);
var
  Idx:Integer;
  sBtn:string;
  Cmp:TComponent;
  Btn:TSpeedButton;
begin
  for Idx := 1 to 35 do begin
    sBtn := 'Btn'+Inttostr(Idx);
    Cmp := Self.FindComponent(sBtn);
    if Cmp=nil then Continue;
    if Cmp is TSpeedButton then begin
      Btn := cmp as TSpeedButton;
      Btn.Visible := canVis;
    end;
  end;
end;

procedure TFrmChangeDate.SetDayBtns;
begin
  SetAllDayBtnsVisible(False); 
end;

procedure TFrmChangeDate.SetThisMonth(Value: Integer);
begin
  if thisYea=0 then thisYea := YearOf(Date);
  if Value<=0 then begin
    Value := 12;
    thisYea := thisYea -1 ;
  end else
  if Value>=13 then begin
    Value := 1;
    thisYea := thisYea + 1 ;
  end;
  if FthisMonth<>Value then FthisMonth := Value;
  btnYeaMon.Caption := Format('%s年%s月',[leftwith0(thisYea,4),LeftWith0(FthisMonth,2)]);
end;

end.
