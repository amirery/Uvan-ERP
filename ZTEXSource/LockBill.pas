unit LockBill;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ImgList, ComCtrls, Grids, DBGridEh, Db, ADODB, StdCtrls,
  Buttons, Easysize, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, cxDBData, cxCheckBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxButtonEdit, cxCurrencyEdit, cxDropDownEdit,
  cxTextEdit, siComp, siLngLnk;

type
  TFrmLockBill = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    ImageList1: TImageList;
    Panel2: TPanel;
    Splitter1: TSplitter;
    Panel3: TPanel;
    UnLockBill: TADODataSet;
    UnLockBillMx: TADODataSet;
    unLockBillS: TDataSource;
    UnLockBillMxS: TDataSource;
    Splitter2: TSplitter;
    Panel4: TPanel;
    LockBill: TADODataSet;
    LockBillMx: TADODataSet;
    LockBills: TDataSource;
    LockBillMxs: TDataSource;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    Panel1: TPanel;
    SaveBtn2: TBitBtn;
    ExitBtn2: TBitBtn;
    FormResizer1: TFormResizer;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1SD: TcxGridDBColumn;
    View1SDR: TcxGridDBColumn;
    View1FPH: TcxGridDBColumn;
    View1FPRQ: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    View1HXDH: TcxGridDBColumn;
    View1MYGB: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    View1JDRQ: TcxGridDBColumn;
    View1DY: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1ZDYMC: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2SD: TcxGridDBColumn;
    Level2: TcxGridLevel;
    View2SDR: TcxGridDBColumn;
    View2FPH: TcxGridDBColumn;
    View2FPRQ: TcxGridDBColumn;
    View2HTH: TcxGridDBColumn;
    View2HXDH: TcxGridDBColumn;
    View2MYGB: TcxGridDBColumn;
    View2KHJC: TcxGridDBColumn;
    View2KHMC: TcxGridDBColumn;
    View2BZ: TcxGridDBColumn;
    View2JDRQ: TcxGridDBColumn;
    View2DY: TcxGridDBColumn;
    View2BMMC: TcxGridDBColumn;
    View2YWYMC: TcxGridDBColumn;
    View2ZDYMC: TcxGridDBColumn;
    cxGrid3: TcxGrid;
    ViewMx1: TcxGridDBTableView;
    ViewMx1DBColumn2: TcxGridDBColumn;
    ViewMx1DBColumn1: TcxGridDBColumn;
    ViewMx1DBColumn9: TcxGridDBColumn;
    ViewMx1DBColumn4: TcxGridDBColumn;
    ViewMx1DBColumn7: TcxGridDBColumn;
    ViewMx1DBColumn10: TcxGridDBColumn;
    ViewMx1DBColumn8: TcxGridDBColumn;
    ViewMx1DBColumn6: TcxGridDBColumn;
    ViewMx1DBColumn15: TcxGridDBColumn;
    ViewMx1DBColumn16: TcxGridDBColumn;
    ViewMx1DBColumn21: TcxGridDBColumn;
    ViewMx1DBColumn3: TcxGridDBColumn;
    ViewMx1DBColumn22: TcxGridDBColumn;
    ViewMx1DBColumn23: TcxGridDBColumn;
    ViewMx1DBColumn11: TcxGridDBColumn;
    ViewMx1DBColumn17: TcxGridDBColumn;
    ViewMx1DBColumn20: TcxGridDBColumn;
    ViewMx1DBColumn25: TcxGridDBColumn;
    ViewMx1DBColumn26: TcxGridDBColumn;
    ViewMx1DBColumn27: TcxGridDBColumn;
    ViewMx1DBColumn28: TcxGridDBColumn;
    ViewMx1DBColumn29: TcxGridDBColumn;
    ViewMx1DBColumn30: TcxGridDBColumn;
    ViewMx1DBColumn31: TcxGridDBColumn;
    ViewMx1DBColumn32: TcxGridDBColumn;
    ViewMx1DBColumn33: TcxGridDBColumn;
    ViewMx1DBColumn5: TcxGridDBColumn;
    ViewMx1DBColumn12: TcxGridDBColumn;
    ViewMx1DBColumn13: TcxGridDBColumn;
    Level3: TcxGridLevel;
    cxGrid4: TcxGrid;
    ViewMx2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridDBColumn26: TcxGridDBColumn;
    cxGridDBColumn27: TcxGridDBColumn;
    cxGridDBColumn28: TcxGridDBColumn;
    cxGridDBColumn29: TcxGridDBColumn;
    Level4: TcxGridLevel;
    ViewMx1DBColumn14: TcxGridDBColumn;
    ViewMx2DBColumn1: TcxGridDBColumn;
    siLangLinked1: TsiLangLinked;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure UnLockBillAfterScroll(DataSet: TDataSet);
    procedure LockBillAfterScroll(DataSet: TDataSet);
    procedure UnLockBillAfterEdit(DataSet: TDataSet);
    procedure ExitBtnClick(Sender: TObject);
    procedure LockBillAfterEdit(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure PageControl1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure UnLockBillBeforePost(DataSet: TDataSet);
    procedure UnLockBillAfterOpen(DataSet: TDataSet);
    procedure LockBillAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    ModiData:Boolean ;
  public
    { Public declarations }
  end;

var
  FrmLockBill: TFrmLockBill;

implementation

uses MyPublic, Sv_Data, Values, Get_Pswd;

{$R *.DFM}

procedure TFrmLockBill.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  If FormStyle = FsMdiChild Then Action := CaFree ;
end;

procedure TFrmLockBill.UnLockBillAfterScroll(DataSet: TDataSet);
begin
  If UnLockBillMx.Active =False Then
  Try UnLockBillMx.Open ; Except End;
end;

procedure TFrmLockBill.LockBillAfterScroll(DataSet: TDataSet);
begin
  If LockBillMx.Active =False Then
  Try LockBillMx.Open ; Except End;
end;

procedure TFrmLockBill.UnLockBillAfterEdit(DataSet: TDataSet);
begin
  ModiData := True ;
  SaveBtn.Enabled := True ;
  SaveBtn2.Enabled := True ;
end;

procedure TFrmLockBill.ExitBtnClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmLockBill.LockBillAfterEdit(DataSet: TDataSet);
begin
  ModiData := True ;
  SaveBtn.Enabled := True ;
  SaveBtn2.Enabled := True ;
end;

procedure TFrmLockBill.SaveBtnClick(Sender: TObject);
begin
  If (Not UnLockBill.Active) And (Not LockBill.Active) Then Exit ;
  IF SvData.AdoC.InTransaction Then Begin
    ShowMessage('系统正忙,请稍候再试!');
    Exit;
  End;
  If ChkPswd(PUserName)=False Then Begin
    ShowMessage('未能通过有效的身份验证,不能保存所做的修改!');
    Exit;
  End;
  Try
    SvData.AdoC.BeginTrans ;
    If UnLockBill.Active Then Begin
      If UnLockBill.State in [dsInsert,dsEdit] Then UnLockBill.Post ;
      UnLockBill.UpdateBatch ;
    End;
    If LockBill.Active Then Begin
      If LockBill.State in [dsInsert,dsEdit] Then LockBill.Post ;
      LockBill.UpdateBatch ;
    End;
    SvData.AdoC.CommitTrans ;
    ModiData:=False ;
    SaveBtn.Enabled := False ;
    SaveBtn2.Enabled := False ;
  Except
    SvData.AdoC.RollbackTrans ;
  End;
end;

procedure TFrmLockBill.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
Var
  w:Word;
begin
  If ModiData Then Begin
    w:=MessageDlg('数据已经变更,您想保存数据吗?',mtWarning,MbYesNoCancel,0);
    Case w of
      MrYes : SaveBtn.Click ;
      MrCancel : CanClose := False ;
    End;
  End;
end;

procedure TFrmLockBill.PageControl1Change(Sender: TObject);
begin
  If Pagecontrol1.ActivePageIndex =0 Then UnLockBill.Open ;
  If Pagecontrol1.ActivePageIndex =1 Then LockBill.Open ;
end;

procedure TFrmLockBill.FormShow(Sender: TObject);
begin
  PageControl1.ActivePageIndex := 0 ;
  UnLockBill.Open ;
  UnLockBillMx.Open ;
end;

procedure TFrmLockBill.FormCreate(Sender: TObject);
begin
  FormResizer1.InitializeForm ;
end;

procedure TFrmLockBill.FormResize(Sender: TObject);
begin
  FormResizer1.RePositonAll ;
end;

procedure TFrmLockBill.UnLockBillBeforePost(DataSet: TDataSet);
begin
  DataSet.Edit ;
  If DataSet.FieldByName('锁定').AsBoolean Then
    DataSet.FieldByName('锁定人').AsString := PUserName
  Else
    DataSet.FieldByName('锁定人').AsString := '';
end;

procedure TFrmLockBill.UnLockBillAfterOpen(DataSet: TDataSet);
begin
  UnLockBillMx.Open ;
end;

procedure TFrmLockBill.LockBillAfterOpen(DataSet: TDataSet);
begin
  LockBillMx.Open ;
end;

end.
