unit AmzOrder_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, ActnList, StdActns, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, DB, ADODB, ExtCtrls, Sign_RSFrame, StdCtrls, Buttons,
  cxTextEdit, cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit,
  cxLabel, AutoPnl, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, TypePublic;

type
  TFrmAmzOrder = class(TFrmBaseEdt)
    PnlGrid: TAutoPanel;
    PnlTool: TAutoPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    FxBtn: TSpeedButton;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    InportBtn: TBitBtn;
    CopyAndNewBtn: TBitBtn;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1TXM: TcxGridDBColumn;
    View1HX: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1DW: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    View1XS: TcxGridDBColumn;
    View1SKU: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    dlgOpen1: TOpenDialog;
    PMenuFX: TPopupMenu;
    mnuOpenFx: TMenuItem;
    N10: TMenuItem;
    mnuNewFx: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure CopyAndNewBtnClick(Sender: TObject);
    procedure InportBtnClick(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure SaveBtnClick(Sender: TObject);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure FxBtnMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure mnuOpenFxClick(Sender: TObject);
    procedure mnuNewFxClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
    procedure ReMakeXHOrd;  //重新生成序号
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
  end;

var
  FrmAmzOrder: TFrmAmzOrder;
  
procedure OpenAmzOrder(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit);

implementation

uses
  Sv_Data, MyPublic, Values, Import_AmzOrder, uAttach, FX_Auto;

{$R *.dfm}

{ TFrmAmzOrder }

procedure OpenAmzOrder(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit);
begin
  FrmAmzOrder := TFrmAmzOrder.Create(Application.MainForm);
  FrmAmzOrder.OpenNo := sOpenNO;
  FrmAmzOrder.BllState := aBllState;
  FrmAmzOrder.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmAmzOrder, Application.MainForm);
end;

procedure TFrmAmzOrder.BitBtn4Click(Sender: TObject);
begin
  if cdsMain.Active=False then Exit;
  cdsMain.Append;
end;

procedure TFrmAmzOrder.BitBtn5Click(Sender: TObject);
begin
  inherited;
  if View1.Controller.SelectedRowCount>1 then begin
    View1.Controller.DeleteSelection;
    View1.Controller.ClearSelection;
  end else begin
    if not (cdsMain.Eof or cdsMain.Bof) then begin
      cdsMain.Delete;
      View1.Controller.ClearSelection;
    end;
  end;
  ReMakeXHOrd;  //重新生成序号
end;

procedure TFrmAmzOrder.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmAmzOrder.cdsMainNewRecord(DataSet: TDataSet);
var
  sNewXH:string;
begin
  inherited;
  sNewXH:=GetNext_XHNO(cdsMain,'序号',4);
  SampleData(cdsMain,'序号',sNewXH);
end;

procedure TFrmAmzOrder.CopyAndNewBtnClick(Sender: TObject);
begin
  inherited;
  CopyRecordAndAppend(cdsMain,'ID'); //复制一条记录，并追加至最后
end;

procedure TFrmAmzOrder.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='AMZ订单';
  DtlTbl:='';
  KeyFld:='订单号';
end;


procedure TFrmAmzOrder.FxBtnMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  CurDDH,toFile,Cond:string;
  Pt:TPoint;
begin
  inherited;
  CurDDH:='A'+OpenNo;
  toFile:=CurDDH+'自动分箱Flist.Xlsx';
  Cond:=Format('单据名称=''%s'' AND 单据号码=''%s''',[MainTbl,CurDDH]);
  if FldValueExist('S_Attach','文件名称',toFile,Cond)=False then begin
    mnuNewFx.Click;
  end else begin
    Pt.X:=PnlTool.Left+FxBtn.Left-FxBtn.Width;
    Pt.Y:=PnlGrid.Top+PnlTool.Top+FxBtn.Top+FxBtn.Height;
    Pt:=ClientToScreen(Pt);
    PMenuFX.Popup(Pt.X,Pt.Y);
  end;
end;

procedure TFrmAmzOrder.InportBtnClick(Sender: TObject);
var
  sFile,Mans:string;
begin
  Mans:=GetSS(cdsMain,'业务员名称');
  if MyPos(PuserName,Mans,';')=0 then begin
    MessageWarning('非本人单据,不允许此操作!');
    Exit;
  end;
  if dlgOpen1.Execute=False then Exit;
  sFile:=dlgOpen1.FileName;
  ImportAmzOrder(cdsMain,sFile,MsgPnl);  //引入亚马逊订单
  if Modi=True then begin
    SaveBtn.Click;
  end;
end;

procedure TFrmAmzOrder.mnuNewFxClick(Sender: TObject);
var
  canMan:string;
begin
  inherited;
  if cdsMain.FindField('装箱明细')=nil then begin
    MessageError('缺少"装箱明细"字段,请检查!');
    Exit;
  end;
  canMan:=GetSS(cdsMain,'业务员名称');
  if (MyPos(PuserName,canMan)=0) and (IsAdmin=False) and (HasRight('AllowOprCtdFx')=False) then begin
    MessageError('非本人的单据,不允许执行自动分箱操作!');
    Exit;
  end;
  AutoFxDlg(cdsMain,'A'+OpenNo,View1,MainTbl); //自动分箱对话框

end;

procedure TFrmAmzOrder.mnuOpenFxClick(Sender: TObject);
var
  CurDDH,toDir,toFile,Cond:string;
begin
  CurDDH:='A'+OpenNo;
  toDir:=ExtractFilePath(ParamStr(0))+'Temp\';
  if DirectoryExists(toDir)=False then MkDir(toDir);
  toFile:=CurDDH+'自动分箱Flist.Xlsx';
  Cond:=Format('单据名称=''%s'' AND 单据号码=''%s''',[MainTbl,CurDDH]);
  if FldValueExist('S_Attach','文件名称',toFile,Cond)=False then begin
    mnuNewFx.Click;
  end else begin
    OpenAttachFile(MainTbl,CurDDH,toFile);
  end;
end;

procedure TFrmAmzOrder.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sNo,sMsg:string;
begin
  sNo:=VarToStr(DisplayValue);
  if (sNo>'') and (sNo<>OpenNo) and (OpenNo>'') then begin
    if FldValueExist(MainTbl,KeyFld,sNo)=True then begin
      ErrorText:=Format('订单号"%s"已存在,请检查!',[sNo]);
      Error:=True;
      Exit;
    end;
  end;

  if (sNo<>OpenNo) and (OpenNo>'') and (sNo>'') then begin
    sMsg:=Format('确认要将订单号从"%s"修改为"%s"吗?',[OpenNo,sNo]);
    if MessageYesCancel(sMsg)<>mrYes then begin
      DisplayValue:=OpenNo;
      Exit;
    end;
  end;
  inherited;
end;

procedure TFrmAmzOrder.OpenData(sOpenNo: string);
begin
  inherited;

end;

procedure TFrmAmzOrder.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
end;

procedure TFrmAmzOrder.ReMakeXHOrd;  //重新生成序号
var
  vXH:Integer;
  Mark:TBookmark;
begin
  if cdsMain.Active=False then Exit;
  View1.BeginUpdate;
  try
    vXH:=0;
    Mark:=cdsMain.GetBookmark;
    cdsMain.First;
    while not cdsMain.Eof do begin
      Inc(vXH);
      SampleData(cdsMain,KeyFld,OpenNo);
      SampleData(cdsMain,'序号',LeftWith0(vXH,4));
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      cdsMain.Next;
    end;
    if cdsMain.BookmarkValid(Mark) then cdsMain.GotoBookmark(Mark);
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmAmzOrder.SaveBtnClick(Sender: TObject);
begin
  ReMakeXHOrd;  //重新生成序号
  inherited;
end;

procedure TFrmAmzOrder.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmAmzOrder.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

end.
