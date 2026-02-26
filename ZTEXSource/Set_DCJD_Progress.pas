unit Set_DCJD_Progress;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, AutoGrpBox,
  cxGroupBox, cxRadioGroup, Buttons, cxMaskEdit, cxDropDownEdit, cxCalendar,
  DateUtils;

type
  TFrmSetDCJDProgress = class(TForm)
    lbl1: TLabel;
    BoxDDHS: TcxTextEdit;
    Grp1: TcxRadioGroup;
    Btn1: TBitBtn;
    Btn2: TBitBtn;
    lblWCRQ: TLabel;
    cxDateEdit1: TcxDateEdit;
    procedure FormShow(Sender: TObject);
    procedure Btn1Click(Sender: TObject);
    procedure Grp1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    DDHs:string;
    JDGX:string;
    JD:string;
  end;

function SetDCJDProgress(vDDhs:string;var vJD:string;var vRQ:TDateTime):Boolean;   //设置生产传递单"订仓状态"进度

procedure UpdateCtdDCJD(DDHs,JD:string;vRQ:TDateTime);  //更新生产传递单对应"订仓状态"进度

var
  FrmSetDCJDProgress: TFrmSetDCJDProgress;

implementation

uses
  Sv_Data,MyPublic,Values, Set_Color;

{$R *.dfm}

function SetDCJDProgress(vDDhs:string;var vJD:string;var vRQ:TDateTime):Boolean;   //设置生产传递单"订仓状态"进度
begin
  Result:=False;
  FrmSetDCJDProgress:=TFrmSetDCJDProgress.Create(Application.MainForm);
  FrmSetDCJDProgress.DDHs:=vDDhs;
  FrmSetDCJDProgress.JDGX:='订仓状态';
  FrmSetDCJDProgress.JD:=vJD;
  FrmSetDCJDProgress.cxDateEdit1.Date:=vRQ;
  if FrmSetDCJDProgress.ShowModal=mrOk then begin
    vJD:=FrmSetDCJDProgress.JD;
    vRQ:=FrmSetDCJDProgress.cxDateEdit1.Date;
    Result:=True;
  end;
  FrmSetDCJDProgress.Free;
end;

procedure UpdateCtdDCJD(DDHs,JD:string;vRQ:TDateTime);  //更新生产传递单对应"订仓状态"进度
var
  ADDHs:string;
begin
  SetStrToList(DDHs,DList,',');
  ADDHs:=ListToArrayString(DList);   //将字符串转换为数组成字符串
  DSQL.Clear;
  DSQL.Add('UPDATE 生产传递单 SET 订仓状态='+addYH(JD));
  DSQL.Add('      ,预计发货日期='+AddYH(vRQ,120));
  DSQL.Add('WHERE 订单号 IN '+ADDHs);
  RunSQL(DSQL);
end;

procedure TFrmSetDCJDProgress.Btn1Click(Sender: TObject);
begin
  if Grp1.ItemIndex=-1 then begin
    MessageError('您至少要选择某一个进度！');
    Exit;
  end;
  case Grp1.ItemIndex of
    0:JD:='已订仓 '+FormatDatetime('mm-dd',Date);
    1:JD:='进行中';
    2:JD:='进度异常';
    else Exit;
  end;
  UpdateCtdDCJD(DDHs,JD,cxDateEdit1.Date);  //更新生产传递单对应工序进度
  ModalResult:=mrOk;
end;

procedure TFrmSetDCJDProgress.FormShow(Sender: TObject);
var
  toDate:TDateTime;
begin
  BoxDDHS.Text:=DDHs;
  Grp1.Caption:=Format('设置订单“%s”的进度为',[JDGX]);
  if Pos('已订仓',JD)>0 then begin
    Grp1.ItemIndex:=0;
  end else
  if Pos('进行中',JD)>0 then begin
    Grp1.ItemIndex:=1;
  end;
  if Yearof(cxDateEdit1.Date)<2000 then
    cxDateEdit1.Date:=Date;
  SetColor(cxDateEdit1,Grp1.ItemIndex=0);
end;

procedure TFrmSetDCJDProgress.Grp1Click(Sender: TObject);
begin
  SetColor(cxDateEdit1,Grp1.ItemIndex=0);
end;

end.
