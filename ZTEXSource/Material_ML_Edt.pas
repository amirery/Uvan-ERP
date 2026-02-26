unit Material_ML_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, StdCtrls, DB, ADODB, cxPC, cxGraphics, cxMaskEdit,
  cxDropDownEdit, cxButtonEdit, cxMemo, AutoGrpBox, cxImage, Buttons, TypePublic;

type
  TFrmMTEdtML = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlBottom: TAutoPanel;
    cdsWL: TADOQuery;
    dsWL: TDataSource;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    PnlML: TAutoPanel;
    Label1: TLabel;
    BoxBM: TcxDBTextEdit;
    Label2: TLabel;
    BoxMC: TcxDBTextEdit;
    LblMLMC: TLabel;
    BoxMLMC: TcxDBComboBox;
    Label4: TLabel;
    BoxKZ: TcxDBComboBox;
    Label5: TLabel;
    BoxMF: TcxDBComboBox;
    Label6: TLabel;
    BoxYS: TcxDBComboBox;
    Label7: TLabel;
    BoxHXBH: TcxDBButtonEdit;
    Label8: TLabel;
    BoxCL: TcxDBComboBox;
    Label9: TLabel;
    BoxMBZ: TcxDBMemo;
    GrpPic: TAutoGrpBox;
    cxDBImage1: TcxDBImage;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    ExitBtn: TBitBtn;
    OpenTimer: TTimer;
    BoxGX: TcxDBComboBox;
    Label3: TLabel;
    PnlFL: TAutoPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    BoxFBM: TcxDBTextEdit;
    BoxFMC: TcxDBTextEdit;
    BoxFDL: TcxDBComboBox;
    BoxFBZ: TcxDBMemo;
    AutoGrpBox1: TAutoGrpBox;
    cxDBImage2: TcxDBImage;
    Label13: TLabel;
    BoxDH: TcxDBTextEdit;
    Label14: TLabel;
    BoxDW: TcxDBComboBox;
    Label15: TLabel;
    BoxFDH: TcxDBTextEdit;
    Label16: TLabel;
    BoxFDW: TcxDBComboBox;
    Label17: TLabel;
    BoxGG: TcxDBTextEdit;
    Label19: TLabel;
    BoxCC: TcxDBTextEdit;
    Label20: TLabel;
    BoxFYS: TcxDBComboBox;
    Label21: TLabel;
    BoxCZ: TcxDBTextEdit;
    Label22: TLabel;
    BoxFLGYS: TcxDBButtonEdit;
    Label23: TLabel;
    BoxMLGYS: TcxDBButtonEdit;
    procedure ExitBtnClick(Sender: TObject);
    procedure cdsWLNewRecord(DataSet: TDataSet);
    procedure cdsWLBeforePost(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure cdsWLAfterOpen(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxMLMCPropertiesCloseUp(Sender: TObject);
    procedure LblMLMCClick(Sender: TObject);
    procedure Label7Click(Sender: TObject);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure cxDBImage2DblClick(Sender: TObject);
    procedure NewBtnClick(Sender: TObject);
    procedure cdsWLAfterEdit(DataSet: TDataSet);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure BoxHXBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure BoxFLGYSPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
    FModi:Boolean;
    FCurLB:string;
    procedure SetCurLB(Value:string);
    procedure SetModi(const Value:Boolean);
    function CheckWLMustInput():Boolean;  //检查物料信息必填项
    function NeedReMakeMatCode():Boolean;  //比较历史数据判断是否需要重新生成物料编码
    procedure ReMakeMaterialCode;  //重新生成物料编码
  public
    { Public declarations }
    EditType:TBllState;
    LinkSet:TDataSet;
    OpenMTuuid:string;
    procedure OpenData(sOpenuuid:string='');
    property Modi:Boolean read FModi write SetModi;
    property CurLB:string read FCurLB write SetCurLB;
  end;

var
  FrmMTEdtML: TFrmMTEdtML;

procedure OpenMTEdit(MTuuid:string;WlLB:string='';aLinkSet:TDataSet=nil;aEditType:TBllState=btEdit);

implementation

uses
  Sv_Data, MyPublic, Values, Material_Code, Dict_assistant,Product_HXPIC,View_Pic, SelClient;

{$R *.dfm}

procedure OpenMTEdit(MTuuid:string;WlLB:string='';aLinkSet:TDataSet=nil;aEditType:TBllState=btEdit);
begin
  FrmMTEdtML:=TFrmMTEdtML.Create(Application.MainForm);
  FrmMTEdtML.OpenMTuuid:=MTuuid;
  FrmMTEdtML.CurLB:=WlLB;
  FrmMTEdtML.EditType:=aEditType;
  FrmMTEdtML.LinkSet:=aLinkSet;
  FrmMTEdtML.ShowModal;
  FrmMTEdtML.Free;
end;

{ TFrmMTEdtML }

function TFrmMTEdtML.NeedReMakeMatCode: Boolean;   //比较历史数据判断是否需要重新生成物料编码
var
  OldQry:TADOQuery;
  MTuuid,sFld,Nowvv,Oldvv,WlBM:string;
  reMakeIt:Boolean;
  Idx:Integer;
begin
  Result:=True;
  MTuuid:=GetSS(cdsWL,'MTuuid');
  if MTuuid='' then begin
    MessageError('异常!,MTuuid的值为空!');
    Exit;
  end;
  WlBM:=GetSS(cdsWL,'物料编码');
  reMakeIt:=(WlBM='');  //是否需要重新生成
  if reMakeIt=False then begin
    OldQry:=CreateAdoQ();
    try
      if CurLB='面料' then begin
        OldQry.SQL.Add('SELECT 面料名称,克重,门幅,工序,颜色,花型编号,处理 FROM 物料编码库 ');
      end else begin
        OldQry.SQL.Add('SELECT 辅料大类 FROM 物料编码库 ');
      end;
      OldQry.SQL.Add('WHERE MTuuid='+addYH(MTuuid));
      OldQry.Open;
      if OldQry.RecordCount>0 then begin
        for Idx:=0 to OldQry.FieldCount-1 do begin
          sFld:=OldQry.Fields[Idx].FieldName;
          Oldvv:=GetSS(OldQry,sFld);
          Nowvv:=GetSS(cdsWL,sFld);
          if Oldvv<>Nowvv then begin
            reMakeIt:=True;  //需要重新生成
            Break;
          end;
        end;
      end else begin
        reMakeIt:=True;  //需要重新生成
      end;
    finally
      OldQry.Free;
    end;
  end;
  Result:=reMakeIt;
end;


procedure TFrmMTEdtML.NewBtnClick(Sender: TObject);
begin
  inherited;
  if Modi then begin
    SaveBtn.Click;
  end;
  OpenData('');
end;

procedure TFrmMTEdtML.OpenData(sOpenuuid: string);
var
  TranSQL:string;
begin
  OpenMTuuid:=sOpenuuid;
  TranSQL:='MTuuid='+AddYH(sOpenuuid);
  ReplaceSQLSet(cdsWL,TranSQL);
  try
    cdsWL.Open;
    if cdsWL.RecordCount=0 then begin
      cdsWL.Append;
      OpenMTuuid:=GetSS(cdsWL,'MTuuid');
    end;
  except on E: Exception do
    MessageError(e.Message+#13+cdsWL.SQL.Text);
  end;
end;

procedure TFrmMTEdtML.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled:=False;
  FreshComboBox(BoxMLMC,'F_面料名称','面料名称');
  FreshComboBox(BoxKZ,'F_克重','克重');
  FreshComboBox(BoxMF,'F_门幅','门幅');
  FreshComboBox(BoxYS,'F_颜色','颜色');
  FreshComboBox(BoxCL,'F_处理','处理');
  FreshComboBox(BoxGX,'F_面料工序','工序名称');
  FreshComboBox(BoxDW,'F_数量单位','数量单位');
  BoxFYS.Properties.Items.Assign(BoxYS.Properties.Items);

  BoxMLMC.Properties.Items.Add('--新建--');
  BoxKZ.Properties.Items.Add('--新建--');
  BoxMF.Properties.Items.Add('--新建--');
  BoxYS.Properties.Items.Add('--新建--');
  BoxCL.Properties.Items.Add('--新建--');
  BoxGX.Properties.Items.Add('--新建--');

  FreshComboBox(BoxFDL,'F_辅料大类','辅料大类');
  BoxFDL.Properties.Items.Add('--新建--');
  BoxFDW.Properties.Items.Assign(BoxDW.Properties.Items);
  BoxFYS.Properties.Items.Assign(BoxYS.Properties.Items);

  OpenData(OpenMTuuid);  //打开数据
end;

procedure TFrmMTEdtML.BoxFLGYSPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  khJC, WhereStr: String;
Begin
  if TcxDBButtonEdit(Sender).Properties.ReadOnly then Exit;   //如果只读
  WhereStr := ' (ISNULL(删除,0)=0) and (国别=''中国'') ';
  khJC := MySelClient('客户简称', 2, WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  If khJC = '' Then
    Exit;
  SampleData(cdsWL, '供应商', khJC);
end;

procedure TFrmMTEdtML.BoxHXBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  HxBH:string;
begin
  inherited;
  HxBH:=SelHxPic();
  if HxBH='' then Exit;
  SampleData(cdsWL,'花型编号',HxBH);
  GetHXPicToDataSet(cdsWL,'图片1',hxBH);    //写入花型图片
end;

procedure TFrmMTEdtML.BoxMLMCPropertiesCloseUp(Sender: TObject);
var
  thisMC,NewMC,sFld:string;
  label redo;
begin
  inherited;
  sFld:=TcxDBComboBox(Sender).DataBinding.DataField;
  thisMC:=TcxDBComboBox(Sender).Text;
  if thisMC<>'--新建--' then Exit;
  redo:
  if InputQuery('新建-'+sFld,sFld,NewMC)=False then Exit;
  if NewMC='' then Exit;
  if TcxDBComboBox(Sender).Properties.Items.IndexOf(NewMC)<>-1 then begin
    MessageError(Format('"%s"已存在,请重新输入!',[NewMC]));
    goto Redo;
    Exit;
  end;
  TcxDBComboBox(Sender).Properties.Items.Insert(0,newMC);
  SampleData(cdsWL,sFld,NewMC);
end;

procedure TFrmMTEdtML.cdsWLAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmMTEdtML.cdsWLAfterOpen(DataSet: TDataSet);
begin
  inherited;
  SaveAsBtn.Enabled:=cdsWL.RecordCount>0;
  if cdsWL.RecordCount=0 then begin
    cdsWL.Append;
    Modi:=False;
  end;
end;

procedure TFrmMTEdtML.cdsWLBeforePost(DataSet: TDataSet);
begin
  inherited;
  if GetII(cdsWL,'ID')>0 then begin
    SampleData(cdsWL,'更新日期',Now,True);
    SampleData(cdsWL,'更新人',PuserName);
  end;
end;

procedure TFrmMTEdtML.cdsWLNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsWL,'MTuuid',GetUUID);
  SampleData(cdsWL,'物料类别',CurLB);
  SampleData(cdsWL,'新建日期',Now,True);
  SampleData(cdsWL,'新建人',PuserName);
  SampleData(cdsWL,'单耗',1);
  SampleData(cdsWL,'物料单位','个');
end;

function TFrmMTEdtML.CheckWLMustInput: Boolean;    //检查物料信息必填项
begin
  if CurLB='面料' then begin
    if GetSS(cdsWL,'面料名称')='' then begin
      raise Exception.Create('"面料名称"为必填项,请录入!');
    end;
  end else
  if CurLB='辅料' then begin
    if GetSS(cdsWL,'辅料大类')='' then begin
      raise Exception.Create('"辅料大类"为必填项,请录入!');
    end;
  end;
  Result:=True;
end;

procedure TFrmMTEdtML.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cdsWL,'图片1');
end;

procedure TFrmMTEdtML.cxDBImage2DblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cdsWL,'图片1');
end;

procedure TFrmMTEdtML.ExitBtnClick(Sender: TObject);   
begin
  inherited;
  Close;
end;

procedure TFrmMTEdtML.Label1Click(Sender: TObject);
var
  Lbl:TLabel;
  Ctl:TControl;
begin
  Lbl:=TLabel(Sender);
  Ctl:=FindLabelMatchedEdit(Lbl);
  if Assigned(Ctl) then begin
    Ctl.Left:=Lbl.Left+Lbl.Width+8;
  end;
  PnlML.Update;
end;

procedure TFrmMTEdtML.Label7Click(Sender: TObject);
begin
  inherited;
  OpenAsMdiForm(TFrmProductHXPIC, FrmProductHXPIC, Self);
end;

procedure TFrmMTEdtML.LblMLMCClick(Sender: TObject);
var
  sMC:string;
begin
  inherited;
  sMC:=(Sender as TLabel).Hint;
  if sMC='' then sMC:=(Sender as TLabel).Caption;
  sMC:=StringReplace(sMC,':','',[rfReplaceAll]);
  sMC:=StringReplace(sMC,' ','',[rfReplaceAll]);
  OpenDict(sMC,True);
end;

procedure TFrmMTEdtML.SaveAsBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
  MTuuid:string;
begin
  inherited;
  if Modi then SaveBtn.Click;
  MTuuid:=OpenMTuuid;
  OpenData('');  //打开一个新的数据
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT * FROM 物料编码库 WHERE MTuuid='+addYH(MTuuid));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,cdsWL,'MTuuid,物料编码,签审状态,新建人,新建日期,更新日期,更新人,ID');
    end;
    Modi:=False;
  finally
    Qry.Free;
  end;
end;

procedure TFrmMTEdtML.SaveBtnClick(Sender: TObject);
begin
  inherited;
  if cdsWL.State in [dsInsert,dsEdit] then cdsWL.Post;
  if CheckWLMustInput=False then Exit;  //检查必填项
  ReMakeMaterialCode;  //重新生成物料编码
  if SaveDataSet(cdsWL)=True then begin
    SaveAsBtn.Enabled:=True;
    Modi:=False;
    if Assigned(LinkSet) and LinkSet.Active then begin
      if LinkSet.Locate('MTuuid',OpenMTuuid,[]) then begin
        CopyRecord(cdsWL,LinkSet,'ID');
      end else begin
        LinkSet.Append;
        CopyRecord(cdsWL,LinkSet,'');
      end;
      if LinkSet.State in [dsInsert,dsEdit] then LinkSet.Post;
    end;
  end;
end;

procedure TFrmMTEdtML.SetCurLB(Value: string);
begin
  if Value='' then Value:='面料';
  if FCurLB<>Value then FCurLB:=Value;
  Caption:=Format('物料信息编辑 (%s)',[FCurLB]);
  PnlTop.Caption:=Caption;

  cxPage1.HideTabs:=True;
  if FCurLB='面料' then begin
    cxPage1.ActivePageIndex:=0;
  end else begin
    cxPage1.ActivePageIndex:=1;
  end;
end;

procedure TFrmMTEdtML.SetModi(const Value: Boolean);
begin
  if FModi<>Value then FModi:=Value;
  if FModi=False then begin
    if cdsWL.State in [dsInsert,dsEdit] then cdsWL.Post;
  end;
  SaveBtn.Enabled:=FModi;
end;

procedure TFrmMTEdtML.ReMakeMaterialCode;  //重新生成物料编码
var
  MTuuid,WlBM:string;
  reMakeIt:Boolean;
begin
  MTuuid:=GetSS(cdsWL,'MTuuid');
  if MTuuid='' then begin
    MessageError('异常!,MTuuid的值为空!');
    Exit;
  end;
  WlBM:=GetSS(cdsWL,'物料编码');
  reMakeIt:=(WlBM='');  //是否需要重新生成
  if reMakeIt=False then begin
    reMakeIt:=NeedReMakeMatCode;   //比较历史数据判断是否需要重新生成物料编码
  end;

  if reMakeIt=True then begin
    GetWLMD5Code(cdsWL,'');   //根据类型生产该类的MD5码
    if CurLB='面料' then begin
      WlBM:=MakeWlBMforML(cdsWL);  //生成面料编码
    end else begin
      WlBM:=MakeWlBMforFL(cdsWL);  //生成辅料编码
    end;
    SampleData(cdsWL,'物料编码',WlBM);
  end;

end;

end.
