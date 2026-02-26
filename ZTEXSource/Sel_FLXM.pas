unit Sel_FLXM;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ADODB, StdCtrls, Buttons;

type
  TFrmSelFLXM = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsFLXM: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure prepareFLXM;  //准备辅料项目数据集 
  public
    { Public declarations }
    cdsFLXM:TADOQuery;
    cdsCtdMx:TADOQuery;
  end;

var
  FrmSelFLXM: TFrmSelFLXM;

function SelFLXM(vcdsFLXM:TADOQuery;CtdMX:TADOQuery):Boolean;

implementation

uses Sv_Data;

{$R *.dfm}

function SelFLXM(vcdsFLXM:TADOQuery;CtdMX:TADOQuery):Boolean;
begin
  With TFrmSelFLXM.Create(Application) do begin
    cdsFLXM := vcdsFLXM;
    cdsCtdMx := CtdMX;
    Result := ShowModal=mrOK ;
    Free;
  end;
end;

procedure TFrmSelFLXM.BitBtn1Click(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmSelFLXM.FormShow(Sender: TObject);
begin
  inherited;
  dsFLXM.DataSet := cdsFLXM;



  
end;

procedure TFrmSelFLXM.prepareFLXM;   //准备辅料项目数据集
var
  sFld:string;
  ZSL:Double;
begin
  if Assigned(cdsFLXM)=False then raise Exception.Create('cdsFLXM数据集无法访问');
  if cdsFLXM.Active then cdsFLXM.Close;
  cdsFLXM.Connection := SvData.ADOC;
  cdsFLXM.LockType := ltBatchOptimistic;
  cdsFLXM.SQL.Text := 'Select * From F_辅料项目 ';
  cdsFLXM.SQL.Add('Where ISNULL(禁用,0)=0 ');
  cdsFLXM.SQL.Add('Order By ID ');
  cdsFLXM.Open;
  if not (Assigned(cdsCtdMx) and cdsCtdMx.Active) then Exit;
  cdsFLXM.First;
  while not cdsFLXM.Eof do begin
    sFld := GetSS(cdsFLXM,'辅料字段');
    if cdsCtdMx.FindField(sFld)<>nil then begin
      cdsCtdMx.First;
      ZSL := 0;
      while not cdsCtdMx.eof do begin
        if GetSS(cdsFLXM,SFld)<>'' then begin
          ZSL := ZSL + GetFF(cdsCtdMx,'数量');
        end;
        cdsCtdMx.Next;
      end;
    end;
    cdsFLXM.Next;
  end;

end;

end.
