unit SaveAsDlg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, ExtCtrls, Buttons,
  cxMaskEdit, cxButtonEdit;

type
  TFrmSaveAs = class(TForm)
    Image1: TImage;
    GroupBox1: TGroupBox;
    lblNoOld: TLabel;
    lblNoNew: TLabel;
    Box1: TcxTextEdit;
    Box2: TcxTextEdit;
    BtnOk: TSpeedButton;
    BtnCancel: TSpeedButton;
    Bevel1: TBevel;
    LblDDH: TLabel;
    Box3: TcxButtonEdit;
    procedure FormShow(Sender: TObject);
    procedure Box2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BtnOkClick(Sender: TObject);
    procedure Box2Enter(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Box3PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure Box3PropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    MainTbl:string;
    KeyFld:string;
    KeyNo:string;
    toNO:string;  //默认的新号码
    NewNo:string;
    NewDDH:string; //新绑定的订单号
  end;

var
  FrmSaveAs: TFrmSaveAs;

function GetSaveAsNo(vMainTbl,vKeyFld,vKeyNo,vtoNo:string;out vNewDDH:string):string;  //显示另存为对话框

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH;

{$R *.dfm}

function GetSaveAsNo(vMainTbl,vKeyFld,vKeyNo,vtoNo:string;out vNewDDH:string):string;  //另存为对话框
begin
  Result:='';
  FrmSaveAs:=TFrmSaveAs.Create(Application.MainForm);
  FrmSaveAs.MainTbl := vMainTbl;
  FrmSaveAs.KeyFld := vKeyFld;
  FrmSaveAs.KeyNo := vKeyNo;
  FrmSaveAs.toNO := vtoNo;
  if FrmSaveAs.ShowModal=mrOk then begin
    vNewDDH:= FrmSaveAs.NewDDH;
    Result := FrmSaveAs.NewNo;
  end;
  FrmSaveAs.Free;
end;

procedure TFrmSaveAs.Box2Enter(Sender: TObject);
begin
  Box2.Style.Color := clWindow;
end;

procedure TFrmSaveAs.Box2PropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  toNo:string;
begin
  toNo := VarToStrDef(DisplayValue,'');
  if toNo='' then Exit;
  if FldValueExist(MainTbl,KeyFld,toNo)=True then begin
    ErrorText := Format('%s:%s，号码已存在，请检查！',[MainTbl,toNo]);
    Error := True;
    Exit;
  end;
end;

procedure TFrmSaveAs.Box3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  DDH:=SelDDH('');
  if DDH>'' then begin
    Box3.Text:=DDH;
  end;
end;

procedure TFrmSaveAs.Box3PropertiesChange(Sender: TObject);
begin
  if MainTbl='生产传递单' then begin
    Box2.Text:=Box3.Text;
  end;
end;

procedure TFrmSaveAs.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key=VK_RETURN then begin
    BtnOk.Click;
  end else
  if Key=VK_ESCAPE then begin
    BtnCancel.Click;
  end;
end;

procedure TFrmSaveAs.FormShow(Sender: TObject);
var
  oldDDH:string;
begin
  if toNo='' then toNo:=KeyNo+'-2';
  Caption:= Format('[%s]数据另存为',[MainTbl]);
  GroupBox1.Caption := Format('[%s]另存为',[MainTbl]);
  lblNoOld.Caption  := Format('原%s:',[KeyFld]);
  lblNoNew.Caption  := Format('新%s:',[KeyFld]);
  Box1.Text := KeyNo;
  Box2.Text := toNo;
  if (KeyFld<>'订单号') and TblExistFld(MainTbl,'订单号') then begin
    LblDDH.Enabled:=True;
    Box3.Enabled:=True;
    oldDDH:=GetFldValue(MainTbl,'订单号',KeyFld+'='+addYH(KeyNo));
    Box3.Text:=oldDDH;
    Box3.Hint:=oldDDH;
  end;
end;

procedure TFrmSaveAs.BtnOkClick(Sender: TObject);
var
  toNo,ErrorText,sDDH,Cond:string;
begin
  toNo:=Trim(Box2.Text);
  if toNo='' then begin
    Box2.Style.Color := clRed;
    Exit;
  end;
  if FldValueExist(MainTbl,KeyFld,toNo)=True then begin
    Box2.Style.Color := clRed;
    ErrorText := Format('%s:%s，号码已存在，请检查！',[mainTbl,toNo]);
    MessageError(ErrorText);
    Exit;
  end;

  if MainTbl='生产传递单' then begin
    sDDH:=Trim(Box3.Text);
    if sDDH='' then begin
      MessageError('订单号不能为空,必须输入订单号!');
      Exit;
    end;
    if sDDH=Box3.Hint then begin
      MessageError('请修改订单号至新的订单号,订单号不能重复使用!');
      Exit;
    end;
    Cond:=KeyFld+'<>'+addYH(KeyNo);
    if FldValueExist(MainTbl,'订单号',sDDH,Cond)=True then begin
      MessageError(Format('订单号"%s"已被占用,请选择其他的订单号!',[sDDH]));
      Exit;
    end;
  end;
  if Box3.Enabled then begin
    NewDDH:=Trim(Box3.Text);
  end;

  NewNo := toNo;
  ModalResult := mrOk;
end;

procedure TFrmSaveAs.BtnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
