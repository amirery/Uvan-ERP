unit Cost_Frame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ComCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ADODB, ExtCtrls, AutoPnl, StdCtrls, Buttons, cxTextEdit,
  cxCurrencyEdit, PgtPanel, Menus;

type
  TCostFrame = class(TFrame)
    sBar1: TStatusBar;
    ViewCb1: TcxGridDBTableView;
    Lvcb: TcxGridLevel;
    cxGridCB1: TcxGrid;
    cdsMF: TADOQuery;
    dsMF: TDataSource;
    PnlHead: TAutoPanel;
    BtnreGet: TBitBtn;
    BtnSave: TBitBtn;
    ViewCb1RQ: TcxGridDBColumn;
    ViewCb1LX: TcxGridDBColumn;
    ViewCb1CRK: TcxGridDBColumn;
    ViewCb1DW: TcxGridDBColumn;
    ViewCb1BDDH: TcxGridDBColumn;
    ViewCb1DDH: TcxGridDBColumn;
    ViewCb1RDDH: TcxGridDBColumn;
    ViewCb1PM: TcxGridDBColumn;
    ViewCb1MF: TcxGridDBColumn;
    ViewCb1HX: TcxGridDBColumn;
    ViewCb1PS: TcxGridDBColumn;
    ViewCb1MS: TcxGridDBColumn;
    ViewCb1DJ: TcxGridDBColumn;
    ViewCb1JE: TcxGridDBColumn;
    ViewCb1BZ: TcxGridDBColumn;
    ViewCb1YBD: TcxGridDBColumn;
    ViewCb1ID: TcxGridDBColumn;
    FramPopupMenu1: TPopupMenu;
    MnuC1: TMenuItem;
    N1: TMenuItem;
    MnuS1: TMenuItem;
    procedure BtnreGetClick(Sender: TObject);
    procedure cdsMFNewRecord(DataSet: TDataSet);
    procedure BtnSaveClick(Sender: TObject);
    procedure cdsMFAfterEdit(DataSet: TDataSet);
    procedure cdsMFAfterClose(DataSet: TDataSet);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1JEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ViewCb1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure MnuC1Click(Sender: TObject);
    procedure MnuS1Click(Sender: TObject);
    procedure cdsMFAfterPost(DataSet: TDataSet);
    procedure ViewCb1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FBindLX:string;
    FBindDDH:string;
    procedure SetBindLX(Value:string);
    procedure SetBindDDH(Value:string);
    procedure FreshBindLxColumn;  //刷新类型绑定的列


  public
    { Public declarations }
    prCBB:TADOQuery;
    procedure OpenMFCostData(pCBB:TADOQuery;bLx,bDDH:string);  //打开面/辅料的成本数据
    function GetAmountFooterSum():Double;
    function ReCalcTotalJE(WriteBackCBB:Boolean=False):Double;  //重新计算合计金额
    property BindLX:string read FBindLX write SetBindLX;
    property BindDDH:string read FBindDDH write SetBindDDH;
  end;

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

procedure TCostFrame.BtnreGetClick(Sender: TObject);
begin
  if MessageYesCancel('确认要重新刷新数据吗?')<>mrYes then Exit;

  OpenMFCostData(prCBB,BindLX,BindDDH);  //打开面辅料的出入库报表

end;

procedure TCostFrame.BtnSaveClick(Sender: TObject);
begin
  if cdsMF.State in [dsInsert,dsEdit] then cdsMF.Post;
  BtnSave.Enabled:=False;
end;

procedure TCostFrame.cdsMFAfterClose(DataSet: TDataSet);
begin
  BtnSave.Enabled:=False;
end;

procedure TCostFrame.cdsMFAfterEdit(DataSet: TDataSet);
begin
  BtnSave.Enabled:=True;
end;

procedure TCostFrame.cdsMFAfterPost(DataSet: TDataSet);
var
  HjJE:Double;
begin
 HjJE:=GetFldSumValue('面料出入库报表','金额','绑定订单号='+addYH(BindDDH)+' AND 类型='+addYH(BindLX));
  if BindLX='面料' then begin
    SampleData(prCBB,'面料成本',HjJE,2);
  end else begin
    SampleData(prCBB,'辅料成本',HjJE,2);
  end;
end;

procedure TCostFrame.cdsMFNewRecord(DataSet: TDataSet);
var
  vXH:Integer;
begin
  vXH:=GetNext_XH(cdsMF);
  SampleData(cdsMF,'序号',vXH);
  SampleData(cdsMF,'类型',BindLX);
  SampleData(cdsMF,'订单号',BindDDH);
  SampleData(cdsMF,'绑定订单号',BindDDH);
  SampleData(cdsMF,'完整订单号',BindDDH);
  SampleData(cdsMF,'新建人',PuserName);
end;

procedure TCostFrame.FreshBindLxColumn;    //刷新类型绑定的列
begin
  ViewCb1.ShowColumnAfterFieldName('门幅','品名');
  ViewCb1.ShowColumnAfterFieldName('颜色或花型','门幅');
  ViewCb1.ShowColumnAfterFieldName('出库匹数','颜色或花型');
  ViewCb1.ShowColumnAfterFieldName('出库米数','出库匹数');
  ViewCb1.ShowColumnAfterFieldName('单价','出库米数');
  ViewCb1.ShowColumnAfterFieldName('金额','单价');
  if BindLX='面料' then begin
    ViewCb1.ChangeColumnCaption('门幅','门幅');
    ViewCb1.ChangeColumnCaption('颜色或花型','颜色或花型');
    ViewCb1.ChangeColumnCaption('出库米数','出库米数');
  end else begin
    ViewCb1.ChangeColumnCaption('门幅','规格');
    ViewCb1.ChangeColumnCaption('颜色或花型','颜色');
    ViewCb1.ChangeColumnCaption('出库米数','数量');
    ViewCb1.HideColumnForFieldName('出库匹数');
  end;
end;

procedure TCostFrame.MnuC1Click(Sender: TObject);
begin
  if MessageYesCancel('确认要删除保存的表格格式吗?')<>mrYes then Exit;
  ViewCb1.ClearViewFromDB(SvData.ADOC,PUserName+'-'+BindLX);
  ViewCb1.ClearItems;
  ViewCb1.CreateDefaultColumn();
  ViewCb1.Tag:=0;
end;

procedure TCostFrame.MnuS1Click(Sender: TObject);
begin
  ViewCb1.SaveViewToDB(SvData.ADOC,PUserName+'-'+BindLX);
end;

procedure TCostFrame.OpenMFCostData(pCBB:TADOQuery;bLx, bDDH: string);    //打开面/辅料的成本数据
begin
  prCBB:=pCBB;
  if bLx='' then bLx:='面料';
  RunSQL(Format('DBO.抢占面辅料绑定订单号 ''%s'' ',[bDDH]));  //维护绑定订单号
  BindLX:=bLx;
  BindDDH:=bDDH;
  if cdsMF.Active and (cdsMF.State in [dsInsert,dsEdit]) then cdsMF.Post;
  if cdsMF.Active then cdsMF.Close;
  cdsMF.SQL.Text:='SELECT * FROM 面料出入库报表 ';
  cdsMF.SQL.Add('WHERE 类型='+addYH(BindLX) );
  cdsMF.SQL.Add('  AND 绑定订单号='+addYH(bDDH));
  cdsMF.SQL.Add('ORDER BY ID ');
  try
    cdsMF.Open;
    if ViewCb1.Tag=0 then begin
      ViewCb1.LoadViewFromDB(svData.ADOC,PUserName+'-'+BindLX);
      ViewCb1.DeleteInvalidColumn;  //删除无效的列
      ViewCb1.CreateDefaultFooter(); //创建合计
      FreshBindLxColumn;    //刷新类型绑定的列
      ViewCb1.Tag:=1;
    end;
  except on E: Exception do
    ShowADOCError(cdsMF,E);
  end;
end;

procedure TCostFrame.SetBindDDH(Value: string);
begin
  if FBindDDH<>Value then FBindDDH:=Value;
end;

procedure TCostFrame.SetBindLX(Value: string);
begin
  if FBindLX<>Value then FBindLX:=Value;
  FreshBindLxColumn;  //刷新类型绑定的列
end;

procedure TCostFrame.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  Fld:='数量';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMF,Fld,vv,2);
  SampleData(cdsMF,'金额','数量','单价',2,'*');
  if cdsMF.State in [dsInsert,dsEdit] then cdsMF.Post;
  ReCalcTotalJE(True);   //重新计算合计金额
end;

procedure TCostFrame.ViewCb1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  ViewCb1.SaveViewToDB(svData.ADOC,PUserName+'-'+BindLX);
end;

procedure TCostFrame.ViewCb1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin

end;

// 在单元的任何地方调用此函数获取"金额"列合计值
function TCostFrame.GetAmountFooterSum():Double;
var
  Idx: Integer;
  ADataController: TcxDBDataController;
  Itm:TcxGridDBTableSummaryItem;
begin
  Result := 0;
  // 获取数据控制器
  ADataController := ViewCb1.DataController as TcxDBDataController;

  for Idx:=0 to ADataController.Summary.FooterSummaryItems.Count-1 do begin
    Itm:=TcxGridDBTableSummaryItem(ADataController.Summary.FooterSummaryItems[Idx]);
    if Itm.FieldName='金额' then begin
      Result:=toF(ADataController.Summary.FooterSummaryValues[Idx]);
      Break;
    end;
  end;
end;

procedure TCostFrame.View1JEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  Fld:='金额';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(cdsMF,Fld,vv,2);
  SampleData(cdsMF,'单价','金额','数量',2,'/');
  if cdsMF.State in [dsInsert,dsEdit] then cdsMF.Post;
  ReCalcTotalJE(True);   //重新计算合计金额
end;

function TCostFrame.ReCalcTotalJE(WriteBackCBB:Boolean=False): Double;   //重新计算合计金额
var
  TtlJE:Double;
  Qtmp:TADOQuery;
  sDDH,prFld:string;
  Mark:TBookmark;
begin
  TtlJE:=0;
  if cdsMF.State in [dsInsert,dsEdit] then cdsMF.Post;
  Qtmp:=CreateAdoQ();
  try
    Qtmp.Clone(cdsMF);
    Qtmp.First;
    while not Qtmp.Eof do begin
      TtlJE:=TtlJE+GetFF(Qtmp,'金额');
      Qtmp.Next;
    end;
    Qtmp.Close;
    if (WriteBackCBB=True) and Assigned(prCBB) and prCBB.Active then begin
      if BindLX='面料' then prFld:='面料成本'
      else prFld:='辅料成本'; 
      sDDH:=GetSS(prCBB,'订单号');
      if sDDH=BindDDH then begin
        SampleData(prCBB,prFld,TtlJE,2);
        if prCBB.State in [dsInsert,dsEdit] then prCBB.Post;
      end else begin
        Mark:=prCBB.GetBookmark;
        if prCBB.Locate('订单号',BindDDH,[])=True then begin
          SampleData(prCBB,prFld,TtlJE,2);
          if prCBB.State in [dsInsert,dsEdit] then prCBB.Post;
        end;
        if prCBB.BookmarkValid(Mark) then prCBB.GotoBookmark(Mark);
      end;
    end;
    Result:=TtlJE;
  finally
    Qtmp.Free;
  end;
end;


end.
