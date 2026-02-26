unit QCYE_Init;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, StdCtrls, cxCurrencyEdit, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, Buttons, DB, ADODB;

type
  TFrmQCYEInit = class(TFrmBase)
    Label1: TLabel;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    BoxYe: TcxCurrencyEdit;
    BoxGS: TcxTextEdit;
    BoxMon: TcxTextEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmQCYEInit: TFrmQCYEInit;


function GetInitQC(var GS,Mon,sYe:string):Boolean;
procedure InitQcYE(MTbl,GS,Mon,sYe:string);  //登记期初余额
procedure DeleteQcYE(MTbl,GS,Mon:string); //删除表的余额记录
function CanUnJzBQ(MTbl,GS,Mon:string;RaiseErr:Boolean=False):Boolean;  //判断本期是否能取消结账

implementation

uses Sv_Data, MyPublic, Values, Show_Error;

{$R *.dfm}

function GetInitQC(var GS,Mon,sYe:string):Boolean;
begin
  Result := False;
  FrmQCYEInit := TFrmQCYEInit.Create(Application);
  FrmQCYEInit.BoxGS.Text := GS;
  FrmQCYEInit.BoxMon.Text := Mon;
  FrmQCYEInit.BoxYe.Value := StrToFloatDef(sYe,0.00);
  if FrmQCYEInit.ShowModal=MrOk then begin
    GS := FrmQCYEInit.BoxGS.Text;
    Mon := FrmQCYEInit.BoxMon.Text;
    sYe := FormatFloat('0.00',FrmQCYEInit.BoxYe.Value);
    Result := True;
  end;
  FrmQCYEInit.Free;
end;

procedure InitQcYE(MTbl,GS,Mon,sYe:string);  //登记期初余额
var
  vYe,vQmYE:Double;
  Qry:TADOQuery;
begin
  vYe := StrToFloatDef(sYe,0.00);
  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select * From '+ MTbl );
    Qry.SQL.add('Where 公司='+addYH(GS));
    Qry.SQL.add('  and 年月='+addYH(Mon));
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'公司',GS);
      SampleData(Qry,'年月',Mon);
    end;
    SampleData(Qry,'期初余额',vYe,2);
    vQmYE := GetFF(Qry,'期初余额')+GetFF(Qry,'本期收入')- GetFF(Qry,'本期支出');
    SampleData(Qry,'期末余额',vQmYE,2);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;   //直接保存到数据库中了
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure DeleteQcYE(MTbl,GS,Mon:string); //删除表的余额记录
var
  Qry:TADOQuery;
begin
  ShowError(GS='','请先选择所属公司!');
  ShowError(Mon='','请先选择会计年月!');

  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Delete From '+ MTbl );
    Qry.SQL.add('Where 公司='+addYH(GS));
    Qry.SQL.add('  and 年月='+addYH(Mon));
    Qry.ExecSQL;
  Finally
    Qry.Free;
  End;
end;

function CanUnJzBQ(MTbl,GS,Mon:string;RaiseErr:Boolean):Boolean;  //判断本期是否能取消结账
var
  Qry:TADOQuery;
  SS:String;
begin
  ShowError(GS='','请先选择所属公司!');
  ShowError(Mon='','请先选择会计年月!');

  Qry:=TAdoQuery.Create(nil);
  Try
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 年月,结账 From '+ MTbl );
    Qry.SQL.add('Where 公司='+addYH(GS));
    Qry.SQL.add('  and 年月>'+addYH(Mon));
    Qry.SQL.Add('  and IsNULL(结账,0)=1 ');
    Qry.Open;
    Result := (Qry.RecordCount =0) ;
    if RaiseErr and (Qry.RecordCount>0) then begin
      SS:='发现';
      Qry.First;
      while not Qry.Eof do begin
        if SS<>'' then SS := SS +#13;
        SS := SS + GetSS(Qry,'年月');
        Qry.Next;
      end;
      SS := SS+ #13+'已结账.,'+#13+'当期月度不能取消结转!';
      MessageError(SS);
    end;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;



procedure TFrmQCYEInit.BitBtn1Click(Sender: TObject);
begin
  inherited;
  if Trim(BoxGS.Text)='' then begin
    raise Exception.Create('请输入公司名称!');
  end;
  if Trim(BoxMon.Text)='' then begin
    raise Exception.Create('请输入公司年月!');
  end;
  ModalResult := mrOk;
end;

end.
