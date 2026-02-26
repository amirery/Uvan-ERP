unit Ctd_CJ_Scan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, StdCtrls, AutoGrpBox, ExtCtrls, cxControls, cxContainer,
  cxEdit, cxLabel, cxTextEdit, cxMemo, DB, ADODB, RM_e_pdf, RM_e_rtf, RM_class,
  RM_e_main, RM_e_xls, RM_DCtrl, RMD_ADO, RM_BarC, cxCheckBox, Math;

type
  TFrmCJScan = class(TFrmBase)
    AutoGrpBox1: TAutoGrpBox;
    LblPrn: TcxLabel;
    BoxTM: TcxMemo;
    AutoGrpBox2: TAutoGrpBox;
    BoxTM2: TcxMemo;
    LblInfo: TcxLabel;
    Label1: TLabel;
    RMReport1: TRMReport;
    RMBarCodeObject1: TRMBarCodeObject;
    RMDADOComponents1: TRMDADOComponents;
    RMDialogControls1: TRMDialogControls;
    RMXLSExport1: TRMXLSExport;
    RMRTFExport1: TRMRTFExport;
    RMPDFExport1: TRMPDFExport;
    ChkPrn: TcxCheckBox;
    procedure ClassTimerTimer(Sender: TObject);
    procedure LblPrnClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure PrintSCMByTMID(sTM:string);  //根据条码ID打印生产码
  public
    { Public declarations }
    POwner:TComponent;
  end;

var
  FrmCJScan: TFrmCJScan;

procedure CtdCJPrnSCM(Owner:TComponent=nil);  //裁剪打印生产码

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure CtdCJPrnSCM(Owner:TComponent);  //裁剪打印生产码
begin
  FrmCJScan:=TFrmCJScan.Create(Owner);
  FrmCJScan.POwner:=Owner;
  FrmCJScan.ShowModal;
  FrmCJScan.Free;
end;

procedure TFrmCJScan.ClassTimerTimer(Sender: TObject);
begin
//  inherited;
  if Self.ActiveControl<>BoxTM then begin
    if BoxTM.CanFocus then BoxTM.SetFocus;
  end;
end;

procedure TFrmCJScan.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then begin
    LblPrn.OnClick(LblPrn);
  end;
end;

procedure TFrmCJScan.LblPrnClick(Sender: TObject);
var
  sTM:string;
begin
  inherited;
  while BoxTM.Lines.Count>0 do begin
    sTM:=BoxTM.Lines.Strings[0];
    BoxTM.Lines.Delete(0);
    if sTM>'' then begin
      PrintSCMByTMID(sTM);  //根据条码ID打印生产码
    end;
    Sleep(300);
  end;
end;

procedure TFrmCJScan.PrintSCMByTMID(sTM: string);   //根据条码ID打印生产码
var
  sID,Cond,lStr,rStr:string;
  sRpt,sDir:string;
  vID,Cnt,Pat:Integer;
begin
  LblInfo.Caption:=Format('正在打印:%s',[sTM]);
  Pat:=Pos(',',sTM);
  lStr:=sTM;
  rStr:='';
  if Pat>0 then begin
    lStr:=Copy(sTM,1,Pat-1);
    rStr:=Copy(sTM,Pat+1,Length(sTM));
  end;
  if Length(lStr)<>13 then begin
    LblInfo.Caption:=Format('无效的条码:%s,长度不是13位.',[sTM]);
    Exit;
  end;
  BoxTM2.Lines.Insert(0,sTM);
  sID:=Copy(lStr,3,10);
  vID:=StrToIntDef(sID,0);

  Cond:=Format('LDID=%d and ISNULL(打印,0)=0',[vID]);
  Cnt:=GetRecCount('生产_生产码表','ID',Cond);
  if Cnt=0 then begin
    LblInfo.Caption:=Format('ID:%d条码:%s可打印数为0.',[vID,sTM]);
    Exit;
  end;
  if StrToFloatDef(rStr,0)>0 then begin
    Cnt:=Ceil(StrToFloatDef(rStr,0));
  end;

  AddPrnTask('生产码打印人','');    // PUserName
  AddPrnTask('打印生产码ID',sID);
  AddPrnTask('打印生产码Min',inttostr(1));
  AddPrnTask('打印生产码Max',inttostr(cnt));

  sDir:=ExtractFilePath(ParamStr(0))+'Report\';
  sRpt:=sDir+'生产码单.rmf';
  if FileExists(sRpt)=False then begin
    LblInfo.Caption:=Format('报表文件不存在!%s',[sRpt]);
    Exit;
  end;

  try
    RMReport1.Clear;
    RMReport1.ShowPrintDialog:=ChkPrn.Checked and (RMReport1.Tag=0);
    RMReport1.Tag:=1;
    RMReport1.LoadFromFile(sRpt);
    RMReport1.PrepareReport;
    RMReport1.PrintReport();

    AddPrnTask('生产码打印人',PUserName);    // PUserName
    RunSQL('DBO.打印生产码');   //更新为已打印
  except on E: Exception do
    LblInfo.Caption:=Format('打印错误:%s',[E.Message]);
  end;
end;

end.
