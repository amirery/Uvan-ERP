unit Sel_SmpType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Values ;

type
  TFrmSelSmpType = class(TForm)
    Label1: TLabel;
    RChk1: TRadioButton;
    RChk2: TRadioButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

Function SetSmpType:TPutState;   //选择新样品单的类型

var
  FrmSelSmpType: TFrmSelSmpType;

implementation

{$R *.dfm}

Function SetSmpType:TPutState;   //选择新样品单的类型
begin
  Result := psAuto;
  With TFrmSelSmpType.Create(Application) Do begin
    If ShowModal=MrOk Then begin
      if RChk1.Checked Then Result := PsOut
      else Result := psIn;
    end;
    Free;
  end;
End;

end.
