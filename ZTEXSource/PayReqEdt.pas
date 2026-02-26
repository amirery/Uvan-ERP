unit PayReqEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB, ADODB,
  ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit, cxControls,
  cxContainer, cxEdit, cxLabel, AutoPnl, TypePublic, cxGraphics, cxCurrencyEdit, cxDBEdit, cxDropDownEdit, cxCalendar, cxCheckBox, cxMemo, AutoGrpBox, cxListBox, ComCtrls,
  cxListView, Sign_RSFrame, ActnList, StdActns, Grids, DBGrids;

type
  TFrmPayReqEdt = class(TFrmBaseEdt)
    PnlMain: TAutoPanel;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label18: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label4: TLabel;
    ZyBox: TcxDBTextEdit;
    Label9: TLabel;
    BBBox: TcxDBComboBox;
    ZFJEBox: TcxDBCurrencyEdit;
    Label3: TLabel;
    SYBox: TcxDBTextEdit;
    Label5: TLabel;
    BoxFKFS: TcxDBComboBox;
    Label6: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label7: TLabel;
    ZFFSBox: TcxDBComboBox;
    Label8: TLabel;
    BoxSSGS: TcxDBComboBox;
    Label10: TLabel;
    BoxSKDW: TcxDBButtonEdit;
    Label11: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label13: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    ChkHasPay: TcxDBCheckBox;
    MemoGrpBox: TAutoGrpBox;
    cxDBMemo1: TcxDBMemo;
    Bevel1: TBevel;
    attGrpBox: TAutoGrpBox;
    PnlAttach: TAutoPanel;
    btnAddAttach1: TSpeedButton;
    btn2: TSpeedButton;
    btn3: TSpeedButton;
    cxListView1: TcxListView;
    Label14: TLabel;
    BoxJBR: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddAttach1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cxListView1DblClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure ChkHasPayClick(Sender: TObject);
    procedure BoxSKDWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    procedure ValidSKDW(DW:string);
  public
    { Public declarations }
    procedure OpenData(sOpenNo: string); override;   //打开数据
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
  end;

var
  FrmPayReqEdt: TFrmPayReqEdt;

procedure OpenPayReqEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;sExTaskID:string='');

implementation

uses
  MyPublic, Values, Sv_Data, uAttach, Sel_DDH, SelClient, Sel_Tbl;

{$R *.dfm}

procedure OpenPayReqEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmPayReqEdt := TFrmPayReqEdt.Create(Application.MainForm);
  FrmPayReqEdt.OpenNo := sOpenNO;
  FrmPayReqEdt.BllState := aBllState;
  FrmPayReqEdt.LinkTbl := ALinkTbl;
  FrmPayReqEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmPayReqEdt, Application.MainForm);
end;

procedure TFrmPayReqEdt.BoxSKDWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DW:string;
  Cnt:Integer;
begin
  inherited;
  DW := VarToStr(DisplayValue);
  if DW<>'' then begin
    if FldValueExist('客户表','客户名称',DW)=False then begin
      Cnt := GetRecCount('客户表','客户名称','客户名称 Like '+addYH('%'+DW+'%'));
      if Cnt=1 then begin
        DW := GetFldValue('客户表','客户名称','客户名称 Like '+addYH('%'+DW+'%'));
        DisplayValue := DW;
      end else
      if Cnt>1 then begin
        DW := SelTbl('客户表','客户名称','客户名称 Like '+addYH('%'+DW+'%'),'','客户简称,客户名称,国别,省份');
        DisplayValue := DW;
      end else begin
        ErrorText := Format('错误：收款单位"%s"不存在！请检查.',[DW]);
        Error := True;
        Exit;
      end;
    end;
  end;
  SampleData(cdsMain,'收款单位',DW);
  ValidSKDW(DW);
end;

procedure TFrmPayReqEdt.btnAddAttach1Click(Sender: TObject);
begin
  inherited;
  AddAttachFile(cxListView1,MainTbl,OpenNo); //新增附件
end;

procedure TFrmPayReqEdt.btn2Click(Sender: TObject);
begin
  inherited;
  DelAttachFile(cxListView1,MainTbl,OpenNo);   //删除附件
end;

procedure TFrmPayReqEdt.btn3Click(Sender: TObject);
begin
  inherited;
  DownAttachFile(cxListView1,MainTbl,OpenNo,False);   //下载附件
end;

procedure TFrmPayReqEdt.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  DSQL.Text := cxDBMemo1.Lines.Text;
  if (DSQL.Count>0) and (DSQL.Strings[DSQL.Count-1]<>'.') then begin
    DSQL.Add('');
    DSQL.Add('.');
    SampleData(cdsMain,'备注',DSQL.Text);
  end;
  SampleData(cdsMain,'更新时间',Now,True);
end;

procedure TFrmPayReqEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'币别','RMB');
  SampleData(cdsMain,'付款方式','转账');
  SampleData(cdsMain,'申请人',PuserName);
  SampleData(cdsMain,'经办人',PuserName);
end;

procedure TFrmPayReqEdt.ChkHasPayClick(Sender: TObject);
begin
  inherited;
  if IsCwMan then begin //如果是财务人员点击了“是否已付”，则自动保存。
    if Modi then SaveBtn.Click;
  end;
end;

procedure TFrmPayReqEdt.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DW:string;
begin
  inherited;
  DW:=MySelClient('客户名称',2);
  if DW='' then Exit;
  SampleData(cdsMain,'收款单位',DW);
  ValidSKDW(DW);
end;

procedure TFrmPayReqEdt.cxListView1DblClick(Sender: TObject);
begin
  inherited;
  OpenAttachFile(Self,cxListView1,MainTbl,OpenNo); //打开附件
end;

procedure TFrmPayReqEdt.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmPayReqEdt.DDHBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then Exit;
  DDH := GetRealDDH(DDH);
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmPayReqEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '付款申请单';  //主表名
  DtlTbl := '';  //明细表名
  KeyFld := '申请单号';  //主表主键字段名
end;

procedure TFrmPayReqEdt.FormResize(Sender: TObject);
begin
  inherited;
  MemoGrpBox.Height := PnlMain.Height - MemoGrpBox.Top - 20 ;
  attGrpBox.Height := MemoGrpBox.Height;
  cxListView1.Column[0].Width := cxListView1.Width;
end;

procedure TFrmPayReqEdt.FormShow(Sender: TObject);
begin
  inherited;
  Self.OnResize(Sender);
end;

procedure TFrmPayReqEdt.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  if IsCwMan then Begin //如果是财务人员
    ChkHasPay.Enabled := True;   
    ChkHasPay.Properties.ReadOnly := False;  
  end;
end;

procedure TFrmPayReqEdt.OpenData(sOpenNo: string);
begin
  inherited;
  attGrpBox.Caption := Format('随付单据 ( %d 附件)',[GetAttachCount(MainTbl,OpenNo)]);
  FreshAttachList(cxListView1,MainTbl,OpenNo);  //刷新附件列表
end;

procedure TFrmPayReqEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxSSGS.Properties.Items,'F_开户银行','账户抬头');
  FreshComboBox(BoxJBR.Properties.Items,'用户表','姓名');
  FreshComboBox(BBBox.Properties.Items,'F_外币汇率表','简写');
  FreshComboBox(BoxFKFS.Properties.Items,'F_付款方式表','中文名');
  ChkHasPay.Enabled := IsCwMan;
  if IsCwMan then Begin
    BoxSSGS.Enabled := IsCwMan;
    BoxSSGS.Properties.ReadOnly := False;
  End;
  if Getss(cdsMain,'业务员名称')=PuserName then begin
    btnAddAttach1.Enabled:=True;
  end;

end;

procedure TFrmPayReqEdt.ValidSKDW(DW: string);
var
  Qkh:TADOQuery;
begin
  if DW='' then Exit;
  Qkh:=CreateAdoQ();
  try
    Qkh.SQL.Add('SELECT 客户简称,客户名称,开户银行,银行帐号 FROM 客户表 ');
    Qkh.SQL.Add(Format('WHERE 客户简称=''%s'' OR 客户名称=''%s'' ',[DW,DW]));
    try
      Qkh.Open;
      if Qkh.RecordCount>0 then begin
        SampleData(cdsMain,'收款银行',Qkh,'开户银行');
        SampleData(cdsMain,'收款账号',Qkh,'银行帐号');
      end;
      Qkh.Close;
    except on E: Exception do
      MessageError(E.Message);
    end;
  finally
    Qkh.Free;
  end;
end;

end.

