unit DDScCTD_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomPopupMenu, cxGridPopupMenu,
  siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage, cxDBEdit, VirtualTrees,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, RXCtrls,
  AutoPnl, Menus, cxCheckBox, TypePublic;

type
  TFrmDDScCTDMng = class(TFrmBaseMng)
    View1SCCTDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1XDR: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1ZSL: TcxGridDBColumn;
    View1XDRQ: TcxGridDBColumn;
    View1JHRQ: TcxGridDBColumn;
    View1MLYQ: TcxGridDBColumn;
    View1SLYQ: TcxGridDBColumn;
    View1YwyMC: TcxGridDBColumn;
    View1WC: TcxGridDBColumn;
    ExportBtn: TBitBtn;
    View1KHDDH: TcxGridDBColumn;
    btnReport: TBitBtn;
    View1YHSTAT: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    N2: TMenuItem;
    initMnu: TMenuItem;
    View1TJSJ: TcxGridDBColumn;
    BtnPrnZXD: TBitBtn;
    Nspc3: TMenuItem;
    Mnuwhctdlzm: TMenuItem;
    BtnXT: TBitBtn;
    scglBtn: TBitBtn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure btnReportClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure initMnuClick(Sender: TObject);
    procedure DataPopupMenu1Popup(Sender: TObject);
    procedure BtnPrnZXDClick(Sender: TObject);
    procedure MnuwhctdlzmClick(Sender: TObject);
    procedure BtnXTClick(Sender: TObject);
    procedure scglBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function GetViewCondAdv(): String; override; //获取扩展查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmDDScCTDMng: TFrmDDScCTDMng;

implementation

uses
  Sv_Data, DDScCTDEdt,DDScCTDEdt_PH, DsetOpr, Values, CTD_to_Excel_Frm,Ean13unit,
  MyPublic, Sel_PdtRptType, Sign_unit, PreviewForm, XTgs_Mng, CTD_to_scgl;

{$R *.dfm}

procedure TFrmDDScCTDMng.BtnPrnZXDClick(Sender: TObject);
var
  Idx,Kdx,Xdx:Integer;
  CTDH,CTDHS,SRpt,Xdr,SubMans:string;
  View:TcxGridDBTableView;
  canView:Boolean;
begin
  inherited;
  if chkDtlMx.Checked=False then View:=View1
  else View:=ViewMx;
  Kdx:=View.GetItemIndex('生产传递单号');
  Xdx:=View.GetItemIndex('下单人');
  if Xdx=-1 then Xdx:=0;
  
  if Kdx=-1 then begin
    MessageError('错误:表格中未发现"生产传递单号"列!');
    Exit;
  end;
  canView:=True;
  DList.Clear;
//  ShowMessage(Format('%d:%d',[View1.Controller.SelectedRowCount,ViewMx.Controller.SelectedRowCount]));
  for Idx:=0 to View.Controller.SelectedRowCount-1 do begin
    CTDH:=VarToStr(View.Controller.SelectedRows[Idx].Values[Kdx]);
    if CTDH='' then Continue;
    if not (IsAdmin or IsManager or IsCwMan) then begin
      Xdr:=VarToStr(View.Controller.SelectedRows[Idx].Values[Xdx]);
      SubMans:=GetSubMans(PuserName,'');
      if (Pos(PuserName,Xdr)=0) and (Pos(Xdr,SubMans)=0) then begin
        canView:=False;
        MessageError(Format('您无权查看下单人"%s"的生产-装箱单',[Xdr]));
        Break;
      end;
    end;
    if DList.IndexOf(CTDH)=-1 then DList.Add(CTDH);
  end;
  if canView=False then Exit;
  
  if DList.Count=0 then begin
    MessageError('错误:"生产传递单号"列数据为空!');
    Exit;
  end;
  SetListToStr(CTDHS,DList,',');
  if InputQuery('打印装箱单','生产传递单号:',CTDHS)=False then Exit;
  
  AddPrnTask('生产传递单',CTDHS);

  sRpt:='生产-装箱单';
  
  ViewReport(Self, sRpt, sRpt, '', RealMainTbl, KeyField,'',True);

end;

procedure TFrmDDScCTDMng.btnReportClick(Sender: TObject);
begin
  inherited;
  SelPdtRptType;  //选择生产报表类型
end;

procedure TFrmDDScCTDMng.BtnXTClick(Sender: TObject);
begin
  inherited;
  OpenAsMDIForm(TFrmXTgsMng,FrmXTgsMng,Application.MainForm);
end;

procedure TFrmDDScCTDMng.DataPopupMenu1Popup(Sender: TObject);
begin
  inherited;
  initMnu.Enabled := HasRight('AllowInitCtdSatet');
  MnuSetOK.Caption:='设置为裁剪已完成';
  MnuSetNO.Caption:='设置为裁剪未完成';
  MnuSetOK.Enabled := HasRight('AllowSetCtdCJSatet');
  MnuSetNO.Enabled := HasRight('AllowSetCtdCJSatet');

  Mnuwhctdlzm.Visible:=IsAdmin;  //维护所有无效的流转码
end;

procedure TFrmDDScCTDMng.DelBtnClick(Sender: TObject);
var
  sCTD,YwyMC:string;
begin
//  inherited;
  if BllLst.Active=False then Exit;
  sCTD := GetSS(BllLst,'生产传递单号');
  YwyMC := GetSS(BllLst,'制单人');
  if (SameText(YwyMC,PuserName)=False) and (IsAdmin=False)  then begin
    MessageError(Format('[%s]的制单人是"%s"，您无权删除！',[sCTD,YwyMC]));
    Exit;
  end;
  if FldValueExist('生产传递单明细_生产','生产传递单号',sCTD)=True then begin
    MessageError(Format('单据[%s]已报产量，禁止删除 ！',[sCtd]));
    Exit;
  end;
  if FldValueExist('生产传递单明细_生产','生产传递单号',sCTD)=True then begin
  end;
  if MessageYesCancel(Format('确认要删除该单据吗[%s]？',[sCtd]))<>mrYes then Exit;
  DSQL.Clear;
  DSQL.Add('DELETE FROM 生产传递单 WHERE 生产传递单号='+ADDYH(sCTD) );
  DSQL.Add('DELETE FROM 生产传递单明细 WHERE 生产传递单号='+ADDYH(sCTD) );
  if TblExist('生产传递单明细_辅料') then
    DSQL.Add('DELETE FROM 生产传递单明细_辅料 WHERE 生产传递单号='+ADDYH(sCTD) );
  if TblExist('生产传递单_装箱单') then
    DSQL.Add('DELETE FROM 生产传递单_装箱单 WHERE 生产传递单号='+ADDYH(sCTD) );
  if TblExist('生产传递单_定额单') then
    DSQL.Add('DELETE FROM 生产传递单_定额单 WHERE 生产传递单号='+ADDYH(sCTD) );
  try
    RunSQL(DSQL);
    BllLst.Delete;
  except on E: Exception do
    ShowADOCError(DSQL.Text);
  end;
end;

procedure TFrmDDScCTDMng.ExportBtnClick(Sender: TObject);
var tt:TComponent;
begin
//  inherited;
  try
    OpenAsMdiForm(TFrmCTDtoExcel, FrmCTDtoExcel, Application.MainForm);
  except
    tt := Application.MainForm.FindComponent('FrmCTDtoExcel');
    if Assigned(tt) then begin
      tt.Free;
    end;
  end;
end;

procedure TFrmDDScCTDMng.FormCreate(Sender: TObject);
begin
  inherited;
  FShowTypeField:='裁剪已完成';
  BllSet := BllLst;
  BllName := '生产传递单';
  BllKeyFld := '生产传递单号';
  BackMons := -6;  //默认显示6个月的数据
  FBackMons := -6;
  FShowType:=0;
end;

procedure TFrmDDScCTDMng.FormShow(Sender: TObject);
begin
  inherited;
  ExportBtn.Visible := True;
  ExportBtn.BringToFront;
  PnlTool.RePostionPnlButton();
end;

function TFrmDDScCTDMng.GetViewCondAdv: String;
var
  CondAdv:string;
begin
  CondAdv := ''; 
  if BillIsOpenSign(MainTblName,'')=True then begin
    CondAdv := ' AND ((签审状态=''已通过'') OR (签审状态=''О'') OR (下单人='+addYH(PuserName)+') OR (业务员名称='+addYH(PUserName)+'))';
  end;
  Result := CondAdv;
end;

procedure TFrmDDScCTDMng.initMnuClick(Sender: TObject);
var
  CTH,DDH:String;
  Qry:TADOQuery;
begin
  inherited;       //'AllowInitCtdSatet';   //允许设置传递单至新建状态
  if HasRight('AllowInitCtdSatet')=False then begin
    MessageError('您没有权限“设置传递单至新建状态”！');
    Exit;
  end;
  CTH := GetSS(BllLst,'生产传递单号');
  DDH := GetSS(BllLst,'订单号');
  if MessageYesCancel('确认要将['+DDH+']还原至新建状态吗？')<>MrYes then Exit;
  
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('UPDATE 生产传递单 ');
    Qry.SQL.Add('  SET 提交=0,');
    Qry.SQL.Add('      签审状态=SPACE(0)');
    Qry.SQL.Add('WHERE 生产传递单号='+addYH(CTH)+' ;');
    Qry.SQL.Add('  ');
    Qry.SQL.Add('UPDATE 签审任务列表 ');
    Qry.SQL.Add('   SET 是否已审=1, ');
    Qry.SQL.Add('       签审结论=''还原'', ');
    Qry.SQL.Add('       签审签名='+addYH(PUserName)+',');
    Qry.SQL.Add('       更新时间=GETDATE(), ');
    Qry.SQL.Add('       签审日期=GETDATE() ');
    Qry.SQL.Add('WHERE 单据名称=''生产传递单'' ');
    Qry.SQL.Add('  AND 单据号码='+addYH(CTH) );
    Qry.SQL.Add('  AND 是否已审<>1 ');

    try
      Qry.ExecSQL;
      DsetOpr.SampleData(BllLst,'提交',False);
      DsetOpr.SampleData(BllLst,'签审状态','');
      if BllLst.State in [dsInsert,dsEdit] then BllLst.Post;
      MessageInformation('恭喜！设置已成功!');
    except on E: Exception do
      ShowADOCError(E.Message);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDScCTDMng.MnuwhctdlzmClick(Sender: TObject);
var
  QryMx,QryLZ:TADOQuery;
  Cnt,allCnt:Integer;
  Lzm12,Jym,Lzm13,sLeft,sNum:string;
begin
  inherited;
  if MessageYesCancel('确认要维护所有无效的流转码吗?')<>mrYes then Exit;
  QryMx:=CreateAdoQ(ltOptimistic);
  QryLZ:=CreateAdoQ(ltOptimistic);
  MsgPnl.ShowPnlCenter('正在维护所有无效的流转码中,请稍候...');
  try
    QryLZ.SQL.Text:='SELECT * FROM 生产_流转码 WHERE ID=0';
    QryMx.SQL.Add('SELECT 流转码,ID FROM 生产传递单明细 ');
    QryMx.SQL.Add('WHERE NOT ISNULL(流转码,SPACE(0)) LIKE ''78%'' ');
    QryMx.SQL.Add('ORDER BY ID ');

    Lzm12:=GetCTDMaxLZM12('');  //获取生产传递单明细的流转码的前12位的最大码
    sLeft:=Copy(Lzm12,1,6);
    sNum:=Copy(Lzm12,7,6);
    Cnt:=1;
    QryLZ.Open;
    QryMx.Open;
    allCnt:=QryMx.RecordCount;
    QryMx.First;
    while not QryMx.Eof do begin
      sNum:=LeftWith0(StrToInt(sNum)+1,6);
      MsgPnl.ShowPnlCenter(Format('正在维护无效的流转码中,请稍候... (%d/%d) %s',[Cnt,AllCnt,sNum]));
      Lzm12:=sLeft+sNum;
      Jym:=GetCode12Ean3JYM(LZM12);  //生成前12位数字的Ean13检验码
      LZM13:=LZM12+Jym;    //13位
      QryLZ.Append;
      Sv_Data.SampleData(QryLZ,'流转码',LZM13);
      Sv_Data.SampleData(QryLZ,'日期',Now);
      Sv_Data.SampleData(QryLZ,'创建人',PuserName);
      if QryLZ.State in [dsInsert,dsEdit] then QryLZ.Post;
      Sv_Data.SampleData(QryMx,'流转码',LZM13);
      if QryMx.State in [dsInsert,dsEdit] then QryMx.Post;
      Inc(Cnt);
      QryMx.Next;
    end;
    QryLZ.Close;
    QryMx.Close;
    MsgPnl.ShowPnlCenter('维护完成.......');
  finally
    QryLZ.Free;
    QryMx.Free;
    MsgPnl.HidePnl(2000);
  end;
end;

procedure TFrmDDScCTDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  if SameText('PHData',DefaDataBase) Or SameText('YINTEX',DefaDataBase) then begin
    OpenDDScCTDEdtPH(sOpenNo,nil,aBllState);
  end else begin
    OpenDDScCTDEdt(sOpenNo,nil,aBllState);
  end;
end;

procedure TFrmDDScCTDMng.OpenTimerTimer(Sender: TObject);
begin
  MainTblName := '生产传递单';
  RQFldName := '日期';
  KeyField  := '生产传递单号';
  LBFldName := '';
  if SameText('PHData',DefaDataBase)=False then Begin
    OrderByField := '更新日期 DESC,生产传递单号 DESC';
  End else begin
    OrderByField := '生产传递单号 DESC';
  end;
  LstFields := '生产传递单号,日期,提交时间,订单号,客户订单号,下单人,产品名称,总数量,下单日期,交货日期,面料要求,数量要求,业务员名称 as 制单人,提交,签审状态,格式类型,验货状态,签审状态';
  inherited;

  DelBtn.Visible := True;
  rePosToolBtn;
  View1.ShowColumnAfterFieldName('提交时间','日期',True);
  View1.ShowColumnForFieldName('裁剪已完成');
end;

procedure TFrmDDScCTDMng.scglBtnClick(Sender: TObject);
var tt:TComponent;
begin
  try
    OpenAsMdiForm(TFrmCTDtoscgl, FrmCTDtoscgl, Application.MainForm);
  except
    tt := Application.MainForm.FindComponent('FrmCTDtoscgl');
    if Assigned(tt) then begin
      tt.Free;
    end;
  end;
end;

procedure TFrmDDScCTDMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
begin
  inherited;
  Kdx := View1.GetItemIndex('提交');
  if Kdx=-1 then begin
    With View1.CreateColumn do begin
      DataBinding.FieldName :='提交';
      Caption :='提交';
      Visible := False;
      Width := 70 ;
    end;
  end;
  Kdx := View1.GetItemIndex('提交');
  if Kdx=1 then Exit;
  if toB(AViewInfo.GridRecord.Values[Kdx])=True then begin
    ACanvas.Brush.Color := clLime;
  end;
  
end;

end.
