unit Sel_DateDlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, AutoGrpBox;

type
  TFrmSelDate = class(TForm)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    cxDateEdit1: TcxDateEdit;
    btnOK: TBitBtn;
    BitBtn1: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSelDate: TFrmSelDate;

Function SelDateDlg(out defDate:TDateTime):Boolean;    //Ñ¡ÔñÈÕÆÚ

implementation

{$R *.dfm}

Function SelDateDlg(out defDate:TDateTime):Boolean;
begin
  Result:=False;
  FrmSelDate:=TFrmSelDate.Create(Application.MainForm);
  FrmSelDate.cxDateEdit1.Date:=defDate;
  if FrmSelDate.ShowModal=mrOk then begin
    defDate:=FrmSelDate.cxDateEdit1.Date;
    Result:=True;
  end;
  FrmSelDate.Free;
end;

end.
