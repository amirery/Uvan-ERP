unit GysBjb_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, ComCtrls,
  cxGridCustomPopupMenu, cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxListView,
  StdCtrls, AutoGrpBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, Buttons,
  cxMaskEdit, cxButtonEdit, cxContainer, cxLabel, AutoPnl, Sign_RSFrame, TypePublic,
  cxDBEdit, cxDropDownEdit, cxCalendar, cxImage, cxCheckBox, ActnList, StdActns,
  cxGridBandedTableView, cxGridDBBandedTableView, cxMemo, Pgt_Controls, PgtPanel;

type
  TFrmGysBjbEdt = class(TFrmBaseDtlEdt)
    lbl1: TLabel;
    BoxRQ: TcxDBDateEdit;
    lbl2: TLabel;
    BoxPMDesp: TcxDBTextEdit;
    View1YWY: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1PIC: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1GY: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    BoxisWC: TcxDBCheckBox;
    View1XJRQ: TcxGridDBColumn;
    View1BJRQ: TcxGridDBColumn;
    View1KEZ: TcxGridDBColumn;
    View1Price: TcxGridDBColumn;
    PicPnl: TPgtPanel;
    ImgBox: TcxDBImage;
    procedure FormCreate(Sender: TObject);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1GCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsDtlBeforeInsert(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure ImgBoxDblClick(Sender: TObject);
  private
    { Private declarations }
    cdsTemp:TADOQuery;
    procedure ShowPicPnl;  //显示图片面板
  public
    { Public declarations }
    procedure OnAfterSetColor(CanEdit:Boolean); override;      //当SetColor后执行的事件
  end;

var
  FrmGysBjbEdt: TFrmGysBjbEdt;

procedure OpenGysBjb(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);

implementation

uses
  Sv_Data, MyPublic, Values, SelClient, Set_Color, View_Pic;

{$R *.dfm}

procedure OpenGysBjb(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='';vSignLv:Integer=0);
begin
  FrmGysBjbEdt := TFrmGysBjbEdt.Create(Application.MainForm);
  FrmGysBjbEdt.OpenNo := sOpenNO;
  FrmGysBjbEdt.BllState := aBllState;
  FrmGysBjbEdt.LinkTbl := ALinkTbl;
  FrmGysBjbEdt.SignLv := vSignLv;
  FrmGysBjbEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmGysBjbEdt, Application.MainForm);
end;

procedure TFrmGysBjbEdt.cdsDtlBeforeInsert(DataSet: TDataSet);
var
  LXH:string;
begin
  inherited;
  if assigned(cdsTemp)=False then cdsTemp:=CreateAdoQ();
  cdsTemp.Clone(cdsDtl);
  LXH := GetSS(cdsDtl,'序号');
  if LXH='' then Exit;
  if cdsTemp.Locate('序号',LXH,[])=False then cdsTemp.First;
end;

procedure TFrmGysBjbEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  if assigned(cdsTemp)=False then Exit;
  CopyRecord(cdsTemp,cdsDtl,'序号,产品规格,价格,工厂简称');
end;

procedure TFrmGysBjbEdt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then SaveBtn.Click;
  inherited;
end;

procedure TFrmGysBjbEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '供应商报价表'; //主表名
  DtlTbl := '供应商报价表明细';  //明细表名
  KeyFld := '报价表号';  //主表主键字段名
end;

procedure TFrmGysBjbEdt.FormDestroy(Sender: TObject);
begin
  if assigned(cdsTemp) then FreeAndNil(cdstemp);
  inherited;
end;

procedure TFrmGysBjbEdt.ImgBoxDblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cdsDtl,'产品图片');
end;

procedure TFrmGysBjbEdt.OnAfterSetColor(CanEdit: Boolean);
begin
  inherited;
  if (SignLv>0) and (GetSS(cdsMain,'签审状态')<>'已通过') then begin
    BllState := btForceEdit;
    FreshExamineInfo(0);   //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
    ReadOnly := False;
    BoxisWC.Enabled := True;
    BoxisWC.Style.Font.Color := clBlue;
    BoxisWC.Properties.ReadOnly := False;
    BoxisWC.Cursor := crHandPoint;
    PnlQs.Visible := True;
  end;
end;

procedure TFrmGysBjbEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(View1YWY,'用户表','姓名');
  ShowPicPnl;  //显示图片面板
end;

procedure TFrmGysBjbEdt.ShowPicPnl;  //显示图片面板
begin
  PicPnl.Visible := True;
  PicPnl.BringToFront;
  PicPnl.Left := Self.Width - PicPnl.Width - PnlTool.Width - 40 ;
  PicPnl.Top := PnlDtl.Top + PnlDtl.Height - PicPnl.Height - 40;
end;

procedure TFrmGysBjbEdt.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if SameText('产品图片',GridFocusField)=True then begin
    ShowPicPnl;  //显示图片面板
  end;
end;

procedure TFrmGysBjbEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmGysBjbEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  InportRecBtn.Click;
end;

procedure TFrmGysBjbEdt.View1GCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  Jc:string;
begin
  inherited;
  Jc := MySelClient('客户简称',2);
  if Jc='' then Exit;
  SampleData(cdsDtl,'工厂简称',JC);
end;

end.
