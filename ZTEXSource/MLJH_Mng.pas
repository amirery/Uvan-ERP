unit MLJH_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, TypePublic, cxCheckBox;

type
  TFrmMLJHMng = class(TFrmBaseMng)
    SetBtn: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure MnuExportXLSClick(Sender: TObject);
    procedure MnuSetOKClick(Sender: TObject);
    procedure MnuSetNOClick(Sender: TObject);
    procedure SetBtnClick(Sender: TObject);
  private
    { Private declarations }
    procedure ExportMljhToExcel(sFile:string);   //导出面料计划至EXCEL文件
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmMLJHMng: TFrmMLJHMng;

implementation

uses
  MLJH_Edt, MyPublic, PreviewForm, Sv_Data, cxGridExportLink, Values, ExportExcel, Sel_PdtRptType;

{$R *.dfm}

procedure TFrmMLJHMng.FormCreate(Sender: TObject);
begin
  inherited;
  BackMons := -6;  //默认显示6个月的数据
  FBackMons := -6;

  MainTblName:='面料计划View';   //主表名称
  KeyField:='计划号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  DelTblList := '面料计划;面料计划明细';
  OrderByField := '订单号 DESC';
  LstFields:='计划号,订单号,日期 as 计划日期,部门名称,业务员名称,客户订单号,'+
             '客户简称,产品名称,工厂交期,操作人,提交,签审状态,下单日期,数量,加工单位,'+
             'dbo.GETDDHMLCGHTHisOK(订单号) as 状态,'+
             'dbo.GETDDHMLCGHTH(订单号) as 采购合同,完成 ';  //列表的字段

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;

  FShowType := 1;  //默认显示订单号工厂未完成的数据 
end;

procedure TFrmMLJHMng.MnuExportXLSClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      if chkDtlMx.Checked=False then begin
        if View1.DataController.Filter.FilterText='' then begin
          ExportDataSetToExcel(BllLst,Dlg.FileName,Caption,MsgPnl,View1);
        end else begin
          ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
        end;
      end else begin
        if ViewMx.DataController.Filter.FilterText='' then begin
          ExportDataSetToExcel(BllLst,Dlg.FileName,Caption,MsgPnl,ViewMx);
        end else begin
          ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
        end;
      end;
//      ExportMljhToExcel(Dlg.FileName);   //导出面料计划至EXCEL文件
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmMLJHMng.MnuSetNOClick(Sender: TObject);
var
  DDH:string;
  Qry:TADOQuery;
begin
  if BllLst.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  DDH := BllLst.FieldByName('订单号').AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update 订单号表' ;
    Qry.SQL.Add('  Set 工厂已完成=0 ');
    Qry.SQL.Add('  Where 订单号=' +addYH(DDH));
    Qry.ExecSQL;
    if BllLst.FindField('完成')<>nil then begin
      SampleData(BllLst,'完成',False);
      BllLst.CheckBrowseMode;
    end;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmMLJHMng.MnuSetOKClick(Sender: TObject);
var
  DDH:string;
  Qry:TADOQuery;
begin
  if BllLst.Active=False then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  DDH := BllLst.FieldByName('订单号').AsString;
  Qry := TADOQuery.Create(Self);
  View1.BeginUpdate;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Update 订单号表' ;
    Qry.SQL.Add('  Set 工厂已完成=1 ');
    Qry.SQL.Add('  Where 订单号=' +addYH(DDH));
    Qry.ExecSQL;
    if BllLst.FindField('完成')<>nil then begin
      SampleData(BllLst,'完成',True);
      BllLst.CheckBrowseMode;
    end;
  finally
    View1.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmMLJHMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenMLJHEdt(sOpenNo,BllLst,aBllState);
end;

procedure TFrmMLJHMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  rePosToolBtn;
end;

procedure TFrmMLJHMng.SetBtnClick(Sender: TObject);
var
  DDHs,DDH:string;
  Mark:TBookmark;
begin
 // inherited;
  Mark := BllLst.GetBookmark;
  try
    BllLst.DisableControls;
    DDHs := ',';
    BllLst.First;
    while not BllLst.Eof do begin
      DDH := GetSS(BllLst,'订单号');
      if Pos(','+DDH+',',DDHs)<=0 then begin
        DDHs := DDHs + DDH +',';
      end;
      BllLst.Next;
    end;
    if BllLst.BookmarkValid(Mark) then BllLst.GotoBookmark(Mark)
    else BllLst.First;
  finally
    BllLst.EnableControls;
  end;

  AddPrnTask('所有面料计划',DDHs);
  ViewReport(Self,'所有面料计划','所有面料计划','');
end;

procedure TFrmMLJHMng.ExportMljhToExcel(sFile: string);   //导出面料计划至EXCEL文件
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT B1.订单号,A1.工序,A1.工厂简称,A1.产品名称,A1.产品规格,A1.克重,A1.门幅,A1.颜色,');
    Qry.SQL.Add('       A1.预计完成时间,A1.计划用量,A1.坯布实发,A1.进仓数,A1.出仓数,A1.余下库存,A1.备注,');
    Qry.SQL.Add('       C1.业务员名称,A1.计划号,A1.序号,A1.实际完成时间');
    Qry.SQL.Add('FROM 面料计划明细 A1');
    Qry.SQL.Add('LEFT JOIN 面料计划 B1 ON A1.计划号=B1.计划号');
    Qry.SQL.Add('LEFT JOIN 订单号表 C1 ON C1.订单号=B1.订单号');
    Qry.SQL.Add('WHERE 1=1');
    case FShowType of
      0: Qry.SQL.Add('  AND ISNULL(C1.工厂已完成,0)=0');
      1: Qry.SQL.Add('  AND ISNULL(C1.工厂已完成,0)=1');
    end;
    Qry.SQL.Add('ORDER BY B1.订单号,A1.计划号,A1.序号');

    Qry.Open;

    ExportToXLS(Qry,sFile);   //将数据集导出至EXCEL

    Qry.Close;

  finally
    Qry.Free;
  end;

end;


end.
