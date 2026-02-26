unit Set_Base_GZ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, StdCtrls, ExtCtrls, Buttons;

type
  TFrmSetBaseGZ = class(TFrmBase)
    lblMsg: TLabel;
    Label2: TLabel;
    BoxWage: TcxCalcEdit;
    Label3: TLabel;
    btn1: TBitBtn;
    btn2: TBitBtn;
    Label1: TLabel;
    BoxCQTS: TcxCalcEdit;
    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CurMon:string;
    BWage:Double;  //基本工资
  end;

var
  FrmSetBaseGZ: TFrmSetBaseGZ;

function GetBasicWage(sMon:string=''):Double;    //获取员工的基本工资,默认2280

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function GetBasicWage(sMon:string=''):Double;    //获取员工的基本工资,默认2280
begin
  FrmSetBaseGZ := TFrmSetBaseGZ.Create(Application.MainForm);
  FrmSetBaseGZ.CurMon := sMon;
  FrmSetBaseGZ.ShowModal;
  Result := FrmSetBaseGZ.BWage;
  FrmSetBaseGZ.Free;
end;

procedure TFrmSetBaseGZ.btn1Click(Sender: TObject);
var
  vWage,vCQTS:Double;
begin
  inherited;
  vCQTS := BoxCQTS.Value;
  if vCQTS<=0 then begin
    MessageError('请设置应出勤天数，并且大于零。');
    Exit;
  end;
  vWage := BoxWage.Value;
  if vWage<=0 then begin
    MessageError('请设置基本工资，并且大于零。');
    Exit;
  end;
  BWage := BoxWage.Value;

  DSQL.Clear;
  if FldValueExist('F_出勤天数','年月',CurMon,'岗位级别=''组长'' ')=False then Begin
    DSQL.Add('INSERT INTO F_出勤天数 (年月,岗位级别,应出勤天数,基本工资,备注)' ) ;
    DSQL.Add(Format('VALUES (''%s'',''%s'',%.2f,%.2f,SPACE(0))',[CurMon,'组长',vCQTS,vWage]));
  End else begin
    DSQL.Add(Format('UPDATE F_出勤天数 SET 应出勤天数=%.2f,基本工资=%.2f ',[vCQTS,vWage]));
    DSQL.Add(Format('WHERE 年月=''%s'' AND 岗位级别=''%s''',[CurMon,'组长']));
  end;
  if FldValueExist('F_出勤天数','年月',CurMon,'岗位级别=''员工'' ')=False then Begin
    DSQL.Add('INSERT INTO F_出勤天数 (年月,岗位级别,应出勤天数,基本工资,备注)' ) ;
    DSQL.Add(Format('VALUES (''%s'',''%s'',%.2f,%.2f,SPACE(0))',[CurMon,'员工',vCQTS,vWage]));
  End else begin
    DSQL.Add(Format('UPDATE F_出勤天数 SET 应出勤天数=%.2f,基本工资=%.2f ',[vCQTS,vWage]));
    DSQL.Add(Format('WHERE 年月=''%s'' AND 岗位级别=''%s''',[CurMon,'员工']));
  end;
  RunSQL(DSQL);
  
  ModalResult := mrOk;

end;

procedure TFrmSetBaseGZ.FormShow(Sender: TObject);
var
  sCurMon,sYea,sMon:string;
begin
  inherited;
  sCurMon:=CurMon+'000000';
  sYea := Copy(sCurMon,1,4);
  sMon := Copy(sCurMon,5,2);
  lblMsg.Caption := Format('请确认 %s年%s月 的基本工资金额！',[sYea,sMon]);
  BoxCQTS.Value := GetHisBasicWage(CurMon,'应出勤天数');  //获取默认的应出勤天数
  BWage:=GetHisBasicWage(CurMon,'基本工资');  //获取默认的基本工资
  BoxWage.Value := BWage;
end;

end.
