unit CTD_AdjustSCSL;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, DB, ADODB, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, StdCtrls, AutoPnl, Buttons, cxCheckBox, Math;

type
  TFrmCTDAdjustSCSL = class(TFrmBase)
    dsSCSL: TDataSource;
    PnlTop: TAutoPanel;
    PnlMain: TAutoPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    Label11: TLabel;
    BoxSCSL: TcxTextEdit;
    PnlBottom: TAutoPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label12: TLabel;
    BoxYY: TcxTextEdit;
    cxChk1: TcxCheckBox;
    cxChk2: TcxCheckBox;
    cxChk3: TcxCheckBox;
    procedure FormShow(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure cxChk1Click(Sender: TObject);
    procedure BoxYYPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    cdsTask,cdsSCM:TDataSet;
  end;

var
  FrmCTDAdjustSCSL: TFrmCTDAdjustSCSL;

function AdjustSCSL(vcdsTask,vcdsSCM:TDataSet):Boolean;   //调整传递单生产数量

implementation

uses
  Sv_Data,MyPublic,Values,CTD_AdjustEdt,DDCtd_Task;

{$R *.dfm}

function AdjustSCSL(vcdsTask,vcdsSCM:TDataSet):Boolean;   //调整传递单生产数量
begin
  FrmCTDAdjustSCSL:=TFrmCTDAdjustSCSL.Create(Application.MainForm);
  FrmCTDAdjustSCSL.cdsTask:=vcdsTask;
  FrmCTDAdjustSCSL.cdsSCM:=vcdsSCM;
  Result:=FrmCTDAdjustSCSL.ShowModal=mrOk;
  FrmCTDAdjustSCSL.Free;
end;

procedure TFrmCTDAdjustSCSL.cxChk1Click(Sender: TObject);
var
  sCap,sTxt:string;
  Chk:TcxCheckBox;
begin
  inherited;
  Chk:=Sender as TcxCheckBox;
  sCap:=Chk.Caption;
  if Chk.Checked then begin
    sTxt:=BoxYY.Text;
    if Pos(sCap,sTxt)=0 then begin
      sTxt:=sTxt+sCap;
      BoxYY.Text:=sTxt;
    end;
  end else begin
    BoxYY.Text:=StringReplace(BoxYY.Text,sCap,'',[]);
  end;
end;

procedure TFrmCTDAdjustSCSL.FormShow(Sender: TObject);
var
  uuid,sMsg:string;
begin
  dsSCSL.DataSet:=cdsTask;
  BoxSCSL.Text:=GetSS(cdsTask,'生产数量');
  uuid:=GetSS(cdsTask,'uuid');
  sMsg:=GetFldValue('生产_生产数量变更通知单','调整原因','UUID='+addYH(uuid));
  BoxYY.Text:=sMsg;
  cxChk1.Checked:=Pos(cxChk1.Caption,sMsg)>0;
  cxChk2.Checked:=Pos(cxChk2.Caption,sMsg)>0;
  cxChk3.Checked:=Pos(cxChk3.Caption,sMsg)>0;
end;

procedure TFrmCTDAdjustSCSL.BoxYYPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt:string;
begin
  inherited;
  sTxt:=VarToStr(DisplayValue);
  cxChk1.Checked:=Pos(cxChk1.Caption,sTxt)>0;
  cxChk2.Checked:=Pos(cxChk2.Caption,sTxt)>0;
  cxChk3.Checked:=Pos(cxChk3.Caption,sTxt)>0;
end;

procedure TFrmCTDAdjustSCSL.BtnOKClick(Sender: TObject);
var
  nSL,oSL,dSL:Double;
  uuid,sMsg,cMsg,DDH,sXH,sID,sSQL:string;
  TMs:Integer;
begin
  inherited;
  uuid:=GetSS(cdsTask,'uuid');
  dSL:=GetFF(cdsTask,'数量');  //先获取订单数量
  oSL:=GetFF(cdsTask,'生产数量');
  nSL:=StrToFloatDef(BoxSCSL.Text,0);
  DDH:=GetSS(cdsTask,'订单号');
  sXH:=GetSS(cdsTask,'序号');
  sID:=GetSS(cdsTask,'ID');
  if nSL<dSL then begin
//    MessageError('生产数量必须大于订单数量:'+Floattostr(dSL));
//    Exit;
  end;
//  if oSL=nSL then begin
//    MessageError('新生产数量与原生产数量相同,无需修改!');
//    Exit;
//  end;
  cMsg:=Format('订单号:%s,序号:%s,订单数量:%0f,原生产数量:%0f,新生产数量:%0f,[ID]:%s',[DDH,sXH,dSL,oSL,nSL,sID]);
  
  sMsg:=BoxYY.Text;

  sSQL:=Format('UPDATE 生产传递单明细 SET 生产数量=%d WHERE ID=%s ',[Ceil(nSL),sID]);
  RunSQL(sSQL);  //先更新数据库
  SampleData(cdsTask,'生产数量',nSL,0);
  if cdsTask.State in [dsInsert,dsEdit] then cdsTask.Post;

  if GetFF(cdsTask,'每包数量')=0 then begin
    MessageError('每包数量为0,请先设置每包数量');
    Exit;
  end;

  TMs:=AutoMakeSCM(cdsTask,PnlTop,cdsSCM,1{调整生产数量});  //自动重新生成生产码
//  SampleData(cdsTask,'条码数',TMs);

  MakeAdjustScclBill(uuid,sMsg,cMsg,oSL,nSL,cdsTask);  //自动填制一张生产数量变更通知单

  ModalResult:=mrOk;
end;

end.
