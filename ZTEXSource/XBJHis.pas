unit XBJHis;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, VirtualTrees, RXCtrls, Buttons, DB, ADODB;

type
  TFrmXBJHis = class(TForm)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Bevel1: TBevel;
    BmBtn: TSpeedButton;
    GbBtn: TSpeedButton;
    GysBtn: TSpeedButton;
    YeaBtn: TSpeedButton;
    RxLabel1: TRxLabel;
    RxLabel2: TRxLabel;
    Vst: TVirtualStringTree;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure InitTree;
    procedure InitTreeByKh;
  public
    FTag:Integer;
    { Public declarations }
  end;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

var
  FrmXBJHis: TFrmXBJHis;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

procedure TFrmXBJHis.FormCreate(Sender: TObject);
begin
  FTag:=1;
end;

procedure TFrmXBJHis.InitTree;
begin
  Case FTag of
    1: InitTreeByKh;
  end;

end;

procedure TFrmXBJHis.InitTreeByKh;
var
  Qry:TADOQuery;
  KhJc,GcJc:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Add('Select distinct 客户简称,工厂简称 from 客户工厂询报价列表');
  Qry.SQL.Add('  Order By 客户简称,工厂简称');
  Try
    Qry.Open;
    Qry.First;
    While not Qry.Eof do begin
      KhJc:=Trim(Qry.FieldByName('客户简称').AsString);



    end;
  finally
    Qry.Free;
  end;


end;

end.
