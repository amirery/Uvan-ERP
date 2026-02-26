unit KHTrackEdt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxGraphics, cxMemo,
  cxDBEdit, cxDropDownEdit, TypePublic, cxCalendar, Sign_RSFrame;

type
  TFrmKHTrackEdt = class(TFrmBaseEdt)
    lbl1: TLabel;
    PnlMain: TAutoPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    boxKHJC: TcxDBTextEdit;
    BoxKHMC: TcxDBTextEdit;
    BoxKhdj: TcxDBComboBox;
    BoxKhly: TcxDBComboBox;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    BoxCJZT: TcxDBComboBox;
    cxDBMemo1: TcxDBMemo;
    cxDBMemo2: TcxDBMemo;
    cxDBMemo3: TcxDBMemo;
    cxDBMemo4: TcxDBMemo;
    cxDBMemo5: TcxDBMemo;
    lbl18: TLabel;
    BoxKFR: TcxDBComboBox;
    cxDBDateEdit1: TcxDBDateEdit;
    Label2: TLabel;
    Label3: TLabel;
    BoxKHGB: TcxDBComboBox;
    BoxKFR2: TcxDBComboBox;
    Label4: TLabel;
    Label5: TLabel;
    BoxKFR3: TcxDBComboBox;
    BoxKFR4: TcxDBComboBox;
    Label6: TLabel;
    BoxXDZQ: TcxDBComboBox;
    Label7: TLabel;
    BoxGJQK: TcxDBTextEdit;
    Label8: TLabel;
    BoxDept: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmKHTrackEdt: TFrmKHTrackEdt;

Procedure OpenKHTrack(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);


implementation

uses MyPublic, Sv_Data;

{$R *.dfm}

Procedure OpenKHTrack(aOpenNo: String; aLinkTbl:TDataSet=nil; aBllState:TBllState = btEdit; MdiChild: Boolean = True);
begin
  FrmKHTrackEdt := TFrmKHTrackEdt.Create(Application);
  with FrmKHTrackEdt do begin
    OpenNo := aOpenNO;
    BllState := aBllState;
    LinkTbl := aLinkTbl;
    if MdiChild then begin
      ShowMdiForm(FrmKHTrackEdt);
    end
    else begin
      ShowModal;
      Free;
    end;
  end;
end;


procedure TFrmKHTrackEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='客户跟踪表';  //主表名
  DtlTbl:='';  //明细表名
  KeyFld:='uuid';  //主表主键字段名
end;

procedure TFrmKHTrackEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxKhdj.Properties.Items, 'F_客户等级', '客户等级','','编码');
  FreshComboBox(BoxKhly.Properties.Items, 'F_客户来源', '客户来源','','编码');
  FreshComboBox(BoxKFR.Properties.Items, '用户表', '姓名');
  BoxKFR2.Properties.Items.Assign(BoxKFR.Properties.Items);
  BoxKFR3.Properties.Items.Assign(BoxKFR.Properties.Items);
  BoxKFR4.Properties.Items.Assign(BoxKFR.Properties.Items);
  FreshComboBox(BoxKHGB.Properties.Items, 'F_地区国别', '其他');
  FreshComboBox(BoxDept.Properties.Items, '部门表', '部门名称');
end;

end.
