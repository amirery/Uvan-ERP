unit Get_RQ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, Buttons;

type
  TFrmGetRq = class(TForm)
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    cxDateEdit1: TcxDateEdit;
    CheckBox2: TCheckBox;
    cxDateEdit2: TcxDateEdit;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    aL:String;     //字段左边附加值 如: a.  B. 等
    aType:Integer;  //数据类型
    aRes:String;    //返回的日期条件
  end;

Function GetRqCond(aType:Integer;Owner:TForm=Nil;aL:String=''):String;  {返回定义日期条件}
function GetOnlyRq:TDateTime;

var
  FrmGetRq: TFrmGetRq;

implementation

uses bjd, MyPublic, Values;

{$R *.dfm}

Function GetRqCond(aType:Integer;Owner:TForm=Nil;aL:String=''):String;  {返回定义日期条件}
Begin
  Result:='';
  If Not Assigned(FrmGetRq) Then
    FrmGetRq:=TFrmGetRq.Create(Owner);
  FrmGetRq.aType := aType ;
  FrmGetRq.aL := aL ;
  If FrmGetRq.ShowModal = MrOk Then Begin
    Result := Trim(FrmGetRq.aRes);
  End;
  FrmGetRq.Free ;
  FrmGetRq:=Nil;
End;

function GetOnlyRq:TDateTime;
begin
  Result:=0;
  with TFrmGetRq.Create(Application) do begin
    aType:=0;
    CheckBox1.Enabled:=False;
    cxDateEdit1.Enabled:=False;
    CheckBox2.Enabled:=False;
    cxDateEdit2.Enabled:=True;
    if ShowModal=mrOk then begin
      Result:=cxDateEdit2.Date;
    end;
    Free;
  end;
end;

procedure TFrmGetRq.CheckBox1Click(Sender: TObject);
begin
  CxDateEdit1.Enabled := CheckBox1.Checked ;
end;

procedure TFrmGetRq.CheckBox2Click(Sender: TObject);
begin
  CxDateEdit2.Enabled :=  CheckBox2.Checked ;
end;

procedure TFrmGetRq.OkBtnClick(Sender: TObject);
Var
  RqFld,Rs:String;
begin
  aL:=Trim(aL);  //日期字段左边值 如: a.  B. 等
  Case aType{数据类型} Of
    0: RqFld:='日期';   //外销合同
    1: RqFld:='签订时间';   //购销合同
    2: RqFld:='提单日期';   //单证数据
    3: RqFld:='日期';   //报价单
    4: RqFld:='询价日期';  //工厂询价单
    Else Begin
      ShowMessage('超出设计范围!,请联系程序提供者!');
      Exit;
    End;
  End;
  RQFld:=aL+RQFld;
  RQFld:='CONVERT(VarChar(8),'+RqFld+',112)';
  Rs:='';
  If CheckBox1.Checked Then Begin
    If Rs<>'' Then Rs:=Rs+' And ';
    Rs:=Rs+RqFld+'>='''+FormatDateTime('yyyymmdd',CxDateEdit1.Date)+'''';
  End;
  If CheckBox2.Checked Then Begin
    If Rs<>'' Then Rs:=Rs+' And ';
    Rs:=Rs+RqFld+'<='''+FormatDateTime('yyyymmdd',CxDateEdit2.Date)+'''';
  End;
  aRes := Rs;
  ModalResult:=MrOk ;
end;

procedure TFrmGetRq.FormShow(Sender: TObject);
begin
  If Year(CxDateEdit1.Date)<1980 Then
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  If Year(CxDateEdit2.Date)<1980 Then
    CxDateEdit2.Date := MonEndDay(Date);
end;

end.
