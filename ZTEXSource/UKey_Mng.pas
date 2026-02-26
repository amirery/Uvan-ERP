unit UKey_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, DB, ADODB, AutoPnl, jpeg, cxControls,
  cxContainer, cxEdit, cxImage, ComCtrls, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, StdCtrls, Buttons, cxCheckBox, cxCalendar, UKey_Check;

type
  TFrmUKeyMng = class(TFrmBase)
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    PnlTop: TAutoPanel;
    PnlMain: TAutoPanel;
    sBar: TStatusBar;
    ImgUKey: TcxImage;
    ImgIKey1032: TcxImage;
    ImgSuperDog: TcxImage;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1SER: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    View1LRRQ: TcxGridDBColumn;
    View1YXRQ: TcxGridDBColumn;
    View1DIS: TcxGridDBColumn;
    View1LRRR: TcxGridDBColumn;
    BtnNew: TBitBtn;
    BtnLocate: TBitBtn;
    BtnDel: TBitBtn;
    BtnExit: TBitBtn;
    BtnEdt: TBitBtn;
    View1LockUser: TcxGridDBColumn;
    View1LastMan: TcxGridDBColumn;
    View1JQM: TcxGridDBColumn;
    View1LastTime: TcxGridDBColumn;
    View1LockMan: TcxGridDBColumn;
    FreshKeyTimer: TTimer;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BtnNewClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnLocateClick(Sender: TObject);
    procedure BtnEdtClick(Sender: TObject);
    procedure BtnDelClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure PnlTopDblClick(Sender: TObject);
    procedure FreshKeyTimerTimer(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure ImgUKeyClick(Sender: TObject);
  private
    { Private declarations }
    FCurKeyNo:WideString;
    FUType:TUkeyType;
    procedure SetCurKeyNo(const value:WideString);
    procedure SetUType(Value:TUkeyType);
    procedure OpenData;
    
    procedure OnmyUSBArrival(Sender:TObject);
    procedure OnmyUSBRemove(Sender:TObject);
  public
    { Public declarations }
    property CurKeyNo:WideString read FCurKeyNo write SetCurKeyNo;
    property UType:TUkeyType read FUType write SetUType;
  end;

var
  FrmUKeyMng: TFrmUKeyMng;

procedure OpenUKeyMng;  //打开U盾管理器

implementation

uses Sv_Data, MyPublic, IKey_Dll_Func, UKey_Edt, Values, USBUnit;

{$R *.dfm}

procedure OpenUKeyMng;
begin
  With TFrmUKeyMng.Create(Application) do begin
    ShowModal;
    Free;
  end;
end;

procedure TFrmUKeyMng.OpenData;
begin
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * from S_Key ');
  cdsMain.SQL.Add('Order By 编号 ');
  try
    cdsMain.Open;
  except
    CopyTO(cdsMain.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmUKeyMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  OpenData;
  if CurKeyNo>'' then begin
    if cdsMain.Locate('序列号',CurKeyNo,[loCaseInsensitive])=False then begin
     cdsMain.First;
    end;
  end;
end;

procedure TFrmUKeyMng.PnlTopDblClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmUKeyMng.SetCurKeyNo(const value: WideString);
begin
   if FCurKeyNo=Value then Exit;
   FCurKeyNo := value;
   FreshKeyTimer.Enabled := True;
end;

procedure TFrmUKeyMng.SetUType(Value: TUkeyType);
begin
  if FUType<>Value then FUType:=Value;
  if FUType=utIKey then begin
    ImgUKey.Picture.Assign(ImgIKey1032.Picture);
  end else begin
    ImgUKey.Picture.Assign(ImgSuperDog.Picture);
  end;
end;

procedure TFrmUKeyMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  sNum:string;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  if cdsMain.RecordCount=0 then Exit;

  Kdx:=View1.GetItemIndex('序列号');
  if Kdx<>-1 then begin
    sNum:=VarToStr(AViewInfo.GridRecord.Values[Kdx]);
    if SameText(sNum,WideStringToString(CurKeySerNUM))=True then begin
      ACanvas.Brush.Color:=clLime;
      ACanvas.Font.Color:=clBlack;
    end;
  end;
end;

procedure TFrmUKeyMng.View1DblClick(Sender: TObject);
begin
  inherited;
  BtnEdt.Click;
end;

procedure TFrmUKeyMng.BtnDelClick(Sender: TObject);
var
  sNum:string;
  Qry:TADOQuery;
begin
  sNum := GetSS(cdsMain,'序列号');
  if sNum='' then Exit;
  if MessageYesCancel('确实想删除当前记录吗?')<>MrYes then Exit;
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Delete From S_Key ');
    Qry.SQL.Add('Where 序列号='+addYH(sNum));
    Qry.ExecSQL;
    View1.Controller.DeleteSelection;
    MessageConfirmation('数据已经删除!');
  finally
    Qry.Free;
  end;
end;

procedure TFrmUKeyMng.BtnEdtClick(Sender: TObject);
var
  sNum:string;
begin
  sNum := GetSS(cdsMain,'序列号');
  if sNum='' then begin
    Exit;
  end;
  OpenIKeyEdt(sNum,cdsMain);
  OpenTimer.Enabled := True;
end;

procedure TFrmUKeyMng.BtnExitClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmUKeyMng.BtnLocateClick(Sender: TObject);
var
  SerNum:string;
begin
  ClassTimer.Enabled:=True;
  GetUKeySerNUM();     //获取U盾的序列号
  if CurKeySerNUM='' then Exit;
  SerNum:=WideStringToString(CurKeySerNUM);  //转换为普通字符串
  CopyTo(SerNum);   //复制至剪切板
  MessageInformation('当前U盾的序列号为:'+SerNum);
end;

procedure TFrmUKeyMng.BtnNewClick(Sender: TObject);
var
  SerNum:string;
begin
  GetUKeySerNUM();     //获取U盾的序列号
  SerNum:=WideStringToString(CurKeySerNUM);  //转换为普通字符串
  MessageInformation('当前U盾的序列号为:'+SerNum);
  SerNum := Copy(SerNum,Length(SerNum)-3,4);
  if (SerNum='0000') OR (SerNum='') then begin
    MessageConfirmation('请插入新的U盾至计算机的USB端口,然后点"确认"按钮');
    GetUKeySerNUM();     //获取U盾的序列号
    SerNum:=WideStringToString(CurKeySerNUM);  //转换为普通字符串
    SerNum := Copy(SerNum,Length(SerNum)-3,4);
    if (SerNum='0000') OR (SerNum='') then begin
      MessageError('没有发现U盾,请检查是否插好!');
      Exit;
    end;
  end;
  SerNum:=WideStringToString(CurKeySerNUM);  //转换为普通字符串
  if FldValueExist('S_Key','序列号',SerNum)=True then begin
    MessageInformation(Format('当前U盾已经注册了,序列号为[%s].',[SerNum]));
  end;

  OpenIKeyEdt(SerNum,cdsMain);
//  OpenTimer.Enabled := True;
end;

procedure TFrmUKeyMng.cdsMainAfterOpen(DataSet: TDataSet);
var
  SerNum:string;
  Mark:TBookmark;
begin
  inherited;
  SerNum:=WideStringToString(CurKeySerNUM);  //转换为普通字符串
  if SerNum='' then Exit;
  
  Mark:=cdsMain.GetBookmark;
  if cdsMain.Locate('序列号',SerNum,[loCaseInsensitive])=False then begin
    if cdsMain.BookmarkValid(Mark) Then cdsMain.GotoBookmark(Mark);
  end;
end;

procedure TFrmUKeyMng.ClassTimerTimer(Sender: TObject);
var
  SerNum:string;
  Mark:TBookmark;
begin
  ClassTimer.Enabled:=False;
  if cdsMain.Active=False then Exit;
  SerNum:=WideStringToString(CurKeySerNUM);  //转换为普通字符串
  if SerNum='' then Exit;
  Mark:=cdsMain.GetBookmark;
  if cdsMain.Locate('序列号',SerNum,[loCaseInsensitive])=False then begin
    if cdsMain.BookmarkValid(Mark) Then cdsMain.GotoBookmark(Mark);
  end;
end;

procedure TFrmUKeyMng.FormCreate(Sender: TObject);
var
  MYUSB:TUSB;
begin
  MYUSB:=TUSB.Create;
  MYUSB.OnUSBRemove:=OnmyUSBRemove;
  MYUSB.OnUSBArrival:=OnmyUSBArrival;
end;

procedure TFrmUKeyMng.FormShow(Sender: TObject);
begin
  inherited;
  UType:=UKeyType;
  if CurKeySerNUM>'' then begin
    sBar.Panels[1].Text := '就绪';
    sBar.Panels[3].Text := WideStringToString(CurKeySerNUM);
  end;
end;

procedure TFrmUKeyMng.FreshKeyTimerTimer(Sender: TObject);
begin
  FreshKeyTimer.Enabled := False;
  sBar.Panels[3].Text := CurKeyNo ;
end;

procedure TFrmUKeyMng.ImgUKeyClick(Sender: TObject);
begin
  inherited;
  if UType=utIKey then begin
    UType:=utSuperDog;
    SetUKeyType(UType);   //设置UKeyType
  end else begin
    UType:=utIkey;
    SetUKeyType(UType);   //设置UKeyType
  end;
  GetUKeySerNUM();     //获取U盾的序列号
  sBar.Panels[3].Text:=CurKeySerNUM;
end;

procedure TFrmUKeyMng.OnmyUSBArrival(Sender: TObject);
begin
  sBar.Panels[1].Text := '就绪';
//  FreshKeyTimer.Enabled := True;
end;

procedure TFrmUKeyMng.OnmyUSBRemove(Sender: TObject);
begin
  sBar.Panels[1].Text := '已拔出';
  sBar.Panels[3].Text := '    -    -    ' ;
end;


end.
