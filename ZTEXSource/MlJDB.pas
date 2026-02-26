unit MlJDB;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ADODB, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ExtCtrls, AutoPnl, Buttons, cxGridBandedTableView,
  cxGridDBBandedTableView, cxButtonEdit, cxCalendar, cxDropDownEdit;

type
  TFrmMLJDB = class(TFrmBase)
    pnl1: TAutoPanel;
    Lv1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    btnAddRow: TSpeedButton;
    btnDelRow: TSpeedButton;
    btnSave: TSpeedButton;
    tmrOpen: TTimer;
    BView1: TcxGridDBBandedTableView;
    clmnRQ: TcxGridDBBandedColumn;
    clmnDDH: TcxGridDBBandedColumn;
    clmnGX: TcxGridDBBandedColumn;
    clmnCPMC: TcxGridDBBandedColumn;
    clmnColor: TcxGridDBBandedColumn;
    clmnCPGG: TcxGridDBBandedColumn;
    clmnMF: TcxGridDBBandedColumn;
    clmnKZ: TcxGridDBBandedColumn;
    clmnJHYL: TcxGridDBBandedColumn;
    clmnJXZSL: TcxGridDBBandedColumn;
    clmnYWCRQ: TcxGridDBBandedColumn;
    clmnJCS: TcxGridDBBandedColumn;
    clmnMEMO: TcxGridDBBandedColumn;
    clmnYWY: TcxGridDBBandedColumn;
    clmnGDY: TcxGridDBBandedColumn;
    clmnGXR: TcxGridDBBandedColumn;
    clmnGXSJ: TcxGridDBBandedColumn;
    clmnWC: TcxGridDBBandedColumn;
    clmnCM: TcxGridDBBandedColumn;
    clmnSOULIU: TcxGridDBBandedColumn;
    procedure tmrOpenTimer(Sender: TObject);
    procedure btnAddRowClick(Sender: TObject);
    procedure btnDelRowClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure clmnDDHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure clmnGYSPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cdsMainAfterPost(DataSet: TDataSet);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure BView1LeftPosChanged(Sender: TObject);
    procedure clmnCPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
    procedure OpenData;
  public
    { Public declarations }
  end;

var
  FrmMLJDB: TFrmMLJDB;

implementation

uses
  Sv_Data, MyPublic, Values, Sel_Tbl, SelClient, Sel_CommTbl, Sel_DDH;

{$R *.dfm}

procedure TFrmMLJDB.btnAddRowClick(Sender: TObject);
begin
  inherited;
  if cdsMain.Active then cdsMain.Append;
end;

procedure TFrmMLJDB.btnDelRowClick(Sender: TObject);
begin
  inherited;
  if cdsMain.Active and (cdsMain.RecordCount>0) then cdsMain.Delete;
end;

procedure TFrmMLJDB.btnSaveClick(Sender: TObject);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  
end;

procedure TFrmMLJDB.BView1LeftPosChanged(Sender: TObject);
begin
  inherited;
  BView1.SaveGridSet(Self.ClassName);
end;

procedure TFrmMLJDB.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  btnSave.Enabled := True;
end;

procedure TFrmMLJDB.cdsMainAfterPost(DataSet: TDataSet);
begin
  inherited;
  btnSave.Enabled := False;
end;

procedure TFrmMLJDB.cdsMainBeforePost(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'更新人',PuserName);
  SampleData(cdsMain,'更新时间',Now);
end;

procedure TFrmMLJDB.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'日期',Date);
  SampleData(cdsMain,'更新人',PuserName);
  SampleData(cdsMain,'更新时间',Now);
end;

procedure TFrmMLJDB.clmnCPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sDDH,Ids,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  inherited;
  sDDH:=GetSS(cdsMain,'订单号');
  if sDDH='' then begin
    MessageConfirmation('请先输入订单号！');
    Exit;
  end;
  Cond := '订单号 like '+addYH('%'+sDDH+'%');
  Ids := SelCommTbl('面料计划明细View',Cond,'');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 面料计划明细View ');
    Qry.SQL.Add('Where ID in '+IDs);
    Qry.SQL.Add('Order By 序号');
    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsMain.RecordCount=0 then cdsMain.Append;
      end else begin
        cdsMain.Append;
      end;
      CopyRecord(Qry,cdsMain,'序号;ID,工厂简称');
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;


end;

procedure TFrmMLJDB.clmnDDHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
end;

procedure TFrmMLJDB.clmnGYSPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KHJC:string;
begin
  inherited;
  KHJC := MySelClient('客户简称');
  if KHJC<>'' then begin
    SampleData(cdsMain,'供应商',KHJC);
  end;

end;

procedure TFrmMLJDB.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;

procedure TFrmMLJDB.OpenData;
begin
  cdsMain.Open;
end;

procedure TFrmMLJDB.tmrOpenTimer(Sender: TObject);
begin
  inherited;
  tmrOpen.Enabled := False;
  FreshComboBox(TcxComboBoxProperties(clmnGX.Properties).Items,'F_生产部门','生产部门');
//  FreshComboBox(TcxComboBoxProperties(clmnCPMC.Properties).Items,'产品表','花型名称');
  FreshComboBox(TcxComboBoxProperties(clmnCPGG.Properties).Items,'产品表','产品规格');
  FreshComboBox(TcxComboBoxProperties(clmnColor.Properties).Items,'产品表','颜色');
  FreshComboBox(TcxComboBoxProperties(clmnMF.Properties).Items,'产品表','门幅');
  FreshComboBox(TcxComboBoxProperties(clmnYWY.Properties).Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(clmnGDY.Properties).Items,'用户表','姓名');
  
  BView1.LoadGridSet(Self.ClassName);

  OpenData;
end;

end.
