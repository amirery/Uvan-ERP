unit KcKw_Adj;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxTextEdit, cxControls, cxContainer, cxEdit, cxMaskEdit, cxButtonEdit, StdCtrls, AutoPnl, AutoGrpBox, DB, ADODB, cxDBEdit, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxDropDownEdit,
  Buttons, cxPC, Grids, DBGrids, cxGridBandedTableView, cxGridDBBandedTableView;

type
  TFrmKckwAdj = class(TFrmBase)
    AutoGrpBox1: TAutoGrpBox;
    AutoPanel1: TAutoPanel;
    LblLX: TLabel;
    BoxMTxt: TcxButtonEdit;
    Label2: TLabel;
    cxTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    cxTextEdit2: TcxDBTextEdit;
    Label4: TLabel;
    cxTextEdit3: TcxDBTextEdit;
    cxTextEdit4: TcxDBTextEdit;
    Label5: TLabel;
    cdsMX: TADOQuery;
    dsMX: TDataSource;
    Label6: TLabel;
    RB1: TRadioButton;
    RB2: TRadioButton;
    SeeBtn: TSpeedButton;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1LZM: TcxGridDBColumn;
    View1DXS: TcxGridDBColumn;
    View1KW: TcxGridDBColumn;
    View1KCXS: TcxGridDBColumn;
    View1KCSL: TcxGridDBColumn;
    View1INKW: TcxGridDBColumn;
    View1INXS: TcxGridDBColumn;
    View1INSL: TcxGridDBColumn;
    Lv1: TcxGridLevel;
    cdsHis: TADOQuery;
    dsHis: TDataSource;
    PnlBottom: TAutoPanel;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    MsgPnl: TAutoPanel;
    AutoPanel2: TAutoPanel;
    SaveBtn2: TBitBtn;
    BitBtn2: TBitBtn;
    cxGrid2: TcxGrid;
    Lv2: TcxGridLevel;
    View2: TcxGridDBBandedTableView;
    View2LZM: TcxGridDBBandedColumn;
    View2RQ: TcxGridDBBandedColumn;
    View2OUTKW: TcxGridDBBandedColumn;
    View2OUTXS: TcxGridDBBandedColumn;
    View2OUTSL: TcxGridDBBandedColumn;
    View2INKW: TcxGridDBBandedColumn;
    View2INXS: TcxGridDBBandedColumn;
    View2INSL: TcxGridDBBandedColumn;
    View2BZ: TcxGridDBBandedColumn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    procedure ClassTimerTimer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure View1INKWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMXAfterEdit(DataSet: TDataSet);
    procedure cxPage1Change(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure MsgPnlDblClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cdsHisNewRecord(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure SaveBtn2Click(Sender: TObject);
    procedure cdsHisAfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    FAdjLX:string;
    FModi:Boolean;
    procedure SetAdjLX(Value:string);
    procedure SetModi(Value:Boolean);
    procedure OpenData;     //打开数据
    procedure OpenHistory;  //打开历史记录
  public
    { Public declarations }
    property Modi:Boolean read FModi write SetModi;
    property AdjLX:string read FAdjLX write SetAdjLX;
  end;

var
  FrmKckwAdj: TFrmKckwAdj;

procedure OpenKckwAdj(Lzm:string);   //打开库存库位调整


implementation

uses
  Sv_Data,MyPublic,Values;

{$R *.dfm}

procedure OpenKckwAdj(Lzm:string);   //打开库存库位调整
begin
  FrmKckwAdj:=TFrmKckwAdj.Create(Application);
  FrmKckwAdj.BoxMTxt.Text:=Lzm;
  FrmKckwAdj.ShowModal;
  FrmKckwAdj.Free;
end;

procedure TFrmKckwAdj.BitBtn1Click(Sender: TObject);
begin
  inherited;
  cdsHis.Append;
end;

procedure TFrmKckwAdj.BitBtn3Click(Sender: TObject);
begin
  inherited;
  if cdsHis.RecordCount>0 then cdsHis.Delete;
end;

procedure TFrmKckwAdj.cdsHisAfterEdit(DataSet: TDataSet);
begin
  inherited;
  SaveBtn.Enabled:=True;
end;

procedure TFrmKckwAdj.cdsHisNewRecord(DataSet: TDataSet);
begin
  inherited;
  if GetSS(cdsHis,'YKuuid')='' then SampleData(cdsHis,'YKuuid',GetUUID);
  SampleData(cdsHis,'日期',Now,True);
  SampleData(cdsHis,'移库人',PuserName);
end;

procedure TFrmKckwAdj.cdsMXAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi:=True;
end;

procedure TFrmKckwAdj.ClassTimerTimer(Sender: TObject);
begin  //DBO.获取流转码库存明细 '7824101269738',''
  ClassTimer.Enabled:=False;
  FreshComboBox(View1INKW,'F_库位条形码','库位名称');
  AdjLX:='流转码';
  cxPage1.ActivePageIndex:=0;
  OpenData;   //打开数据
  View1.CreateDefaultFooter();
end;

procedure TFrmKckwAdj.cxPage1Change(Sender: TObject);
begin
  inherited;
  if cxPage1.ActivePageIndex=1 then begin
    if cdsHis.Active=False then OpenHistory;    //打开历史记录
  end;
end;

procedure TFrmKckwAdj.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmKckwAdj.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if Modi=True then begin
    case MessageYesNo('数据已有修改,需要保存吗?') of
      mrYes:SaveBtn.Click;
      mrCancel:CanClose:=False;
    end;
  end;
end;

procedure TFrmKckwAdj.MsgPnlDblClick(Sender: TObject);
begin
  inherited;
  MsgPnl.Hide;
end;

procedure TFrmKckwAdj.SaveBtn2Click(Sender: TObject);
begin
  inherited;
  if cdsHis.Active=False then Exit;
  if cdsHis.LockType<>ltBatchOptimistic then begin
    if cdsHis.State in [dsInsert,dsEdit] then cdsHis.Post;
    SaveBtn.Enabled:=False;
  end else begin
    SaveDataSet(cdsHis);
    SaveBtn.Enabled:=False;
  end;
end;

procedure TFrmKckwAdj.SaveBtnClick(Sender: TObject);
var
  uuid,sMsg,sKw:string;
  inXS,inSL:Double;
  Cnt:Integer;
begin
  Cnt:=0;
  cdsMX.First;
  while not cdsMX.Eof do begin
    uuid:=GetSS(cdsMX,'YKuuid');
    inXS:=GetFF(cdsMX,'IN箱数');
    inSL:=GetFF(cdsMX,'IN数量');
    sKw :=GetSS(cdsMX,'库位');
    if StrToIntDef(sKw,0)=0 then sKw:='';
    
    if (inXS>0) OR (inSL>0) then begin
      inc(Cnt);
      if uuid='' then begin
        uuid:=GetUUID;
        SampleData(cdsMX,'YKuuid',uuid);
        if cdsMX.State in [dsInsert,dsEdit] then cdsMX.Post;
      end;
      cdsHis.Close;
      cdsHis.LockType:=ltOptimistic;
      cdsHis.SQL.Text:='SELECT * FROM 仓库_成品移库明细 WHERE YKuuid='+addYH(uuid);
      cdsHis.Open;
      if cdsHis.RecordCount=0 then begin
        cdsHis.Append;
        SampleData(cdsHis,'YKuuid',uuid);
        SampleData(cdsHis,'日期',Date,True);
        SampleData(cdsHis,'移库人',PuserName);
      end;
      SampleData(cdsHis,'流转码',cdsMX,'流转码');     
      SampleData(cdsHis,'OUT库位',sKw);
      SampleData(cdsHis,'OUT箱数',inXS);
      SampleData(cdsHis,'OUT数量',inSL);
      SampleData(cdsHis,'IN库位',cdsMX,'IN库位');
      SampleData(cdsHis,'IN箱数',inXS);
      SampleData(cdsHis,'IN数量',inSL);
      if cdsHis.State in [dsInsert,dsEdit] then cdsHis.Post;
      cdsHis.Close;
    end;
    cdsMX.Next;
  end;
  Modi:=False;
  sMsg:=Format('本次共保存了 %d 条移库记录.',[Cnt]);
  MsgPnl.ShowPnlCenter(sMsg,3500);
end;

procedure TFrmKckwAdj.SeeBtnClick(Sender: TObject);
begin
  inherited;
  if cxPage1.ActivePageIndex=0 then begin
    OpenData;    //打开数据
  end else begin
    OpenHistory;    //打开历史记录
  end;
end;

procedure TFrmKckwAdj.SetAdjLX(Value: string);
begin
  if Value='' then Value:='流转码';
  if FAdjLX<>Value then FAdjLX:=Value;
  RB1.Checked:=(Value='流转码');
  RB2.Checked:=(Value<>'流转码');
  if RB1.Checked then begin
    LblLX.Caption:='流 转 码:';
  end else begin
    LblLX.Caption:='库    位:';
  end;
end;

procedure TFrmKckwAdj.SetModi(Value: Boolean);
begin
  if FModi<>Value then FModi:=Value;
  if Value=False then begin
    if cdsMX.State in [dsInsert,dsEdit] then cdsMX.Post;
  end;
  SaveBtn.Enabled:=Value;
end;

procedure TFrmKckwAdj.View1INKWPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  oldKW,toKW:string;
begin
  inherited;
  oldKW:=GetSS(cdsMX,'库位');
  toKW:=toS(DisplayValue);
  if toKW=oldKW then begin
    ErrorText:='新库位与原有库位相同,请调整!';
    Error:=True;
    Exit;
  end;
  SampleData(cdsMX,'IN库位',toKW);
end;

procedure TFrmKckwAdj.OpenData;    //打开数据
var
  MTxt,sSQL:string;
begin
  MTxt:=Trim(BoxMTxt.Text);
  if MTxt='' then MTxt:='!@#$';
  if RB1.Checked then begin   //按流转码
    sSQL:=Format('DBO.获取流转码库存明细 ''%s'',''''',[MTxt]);
  end else begin
    sSQL:=Format('DBO.获取流转码库存明细 '''',''%s''',[MTxt]);
  end;
  if cdsMX.SQL.Text<>sSQL then begin
    cdsMX.Close;
    cdsMX.SQL.Text:=sSQL;
  end;
  try
    cdsMX.Open;
  except on E: Exception do
    CopyTo(cdsMX.SQL.Text,E);
  end;
end;

procedure TFrmKckwAdj.OpenHistory;    //打开历史记录
var
  MTxt:string;
begin
  MTxt:=Trim(BoxMTxt.Text);

  cdsHis.Close;
  cdsHis.LockType:=ltBatchOptimistic;
  cdsHis.SQL.Clear;
  cdsHis.SQL.Add('SELECT * FROM 仓库_成品移库明细 ');
  cdsHis.SQL.Add('WHERE (1=1) ');
  if RB1.Checked then begin   //按流转码
    cdsHis.SQL.Add('  AND 流转码='+addYH(MTxt));
  end else begin
    cdsHis.SQL.Add(Format('  AND (OUT库位=''%s'' OR IN库位=''%s'') ',[MTxt,MTxt]));
  end;
  cdsHis.SQL.Add('ORDER BY ID ');

  try
    cdsHis.Open;
  except on E: Exception do
    CopyTo(cdsHis.SQL.Text,E);
  end;

end;

end.
