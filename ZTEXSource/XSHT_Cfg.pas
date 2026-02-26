unit XSHT_Cfg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, AutoPnl, AutoGrpBox,
  DB, ADODB, Buttons;

type
  TFrmXSHTCfg = class(TFrmBase)
    AutoGrpBox1: TAutoGrpBox;
    AutoGrpBox2: TAutoGrpBox;
    PnlCnt: TAutoPanel;
    Label1: TLabel;
    PTBox: TcxComboBox;
    Label2: TLabel;
    YWYBox: TcxComboBox;
    BtnOK: TBitBtn;
    BtnExit: TBitBtn;
    procedure ClassTimerTimer(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
  private
    { Private declarations }
    procedure FreshPTCombobox;  //刷新销售平台的相关列表
  public
    { Public declarations }
  end;

var
  FrmXSHTCfg: TFrmXSHTCfg;

function GetXSPTYWY(recCnt:Integer;out PtMc,PtYwy:string):Boolean;  //获取销售平台名称和业务员

implementation

uses Sv_Data,MyPublic,Values;

{$R *.dfm}

function GetXSPTYWY(recCnt:Integer;out PtMc,PtYwy:string):Boolean;  //获取销售平台名称和业务员
begin
  Result:=False;
  FrmXSHTCfg:=TFrmXSHTCfg.Create(Application);
  FrmXSHTCfg.PnlCnt.Caption:=Format('设置 %d 条记录的销售平台与业务员',[recCnt]);
  FrmXSHTCfg.PTBox.Text:=PtMc;
  FrmXSHTCfg.YWYBox.Text:=PtYwy;
  if FrmXSHTCfg.ShowModal=mrOk then begin
    PtMc:=Trim(FrmXSHTCfg.PTBox.Text);
    PtYwy:= Trim(FrmXSHTCfg.YWYBox.Text);
    Result:=True;
  end;
  FreeAndNil(FrmXSHTCfg);
end;

{ TFrmXSHTCfg }

procedure TFrmXSHTCfg.BtnOKClick(Sender: TObject);
begin
  inherited;
//  if (PTBox.Text='') and (YWYBox.Text='') then begin
//    MessageError('请选择平台和业务员');
//    Exit;
//  end;
  ModalResult:=mrOk;
end;

procedure TFrmXSHTCfg.ClassTimerTimer(Sender: TObject);
begin
  ClassTimer.Enabled:=False;
  FreshPTCombobox;   //刷新销售平台的相关列表
end;

procedure TFrmXSHTCfg.FreshPTCombobox;   //刷新销售平台的相关列表
var
  Qry:TADOQuery;
  pt,ywys,Man:string;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text:='SELECT 编码,销售平台,平台业务员 FROM F_销售平台 ORDER BY 编码,ID';
    Qry.Open;
    Qry.First;
    ywys:='';
    PTBox.Properties.Items.Clear;
    YWYBox.Properties.Items.Clear;
    while not Qry.Eof do begin
      pt:=GetSS(Qry,'销售平台');
      Man:=GetSS(Qry,'平台业务员');
      if (pt>'') and (PTBox.Properties.Items.IndexOf(pt)=-1) then begin
        PTBox.Properties.Items.Add(pt);
      end;
      if Man>'' then begin
        if ywys>'' then ywys:=ywys+',';
        ywys:=ywys+Man;
      end;
      Qry.Next;
    end;
    SetStrToList(ywys,DList,',');
    YWYBox.Properties.Items.Assign(DList);
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.
