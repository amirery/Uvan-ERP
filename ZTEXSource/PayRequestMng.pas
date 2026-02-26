unit PayRequestMng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxImage, cxDBEdit,
  VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, cxCurrencyEdit, TypePublic, cxCheckBox;

type
  TFrmPayRequestMng = class(TFrmBaseMng)
    View1SQDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1SQR: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1SQSY: TcxGridDBColumn;
    View1FKFS: TcxGridDBColumn;
    View1BXPZ: TcxGridDBColumn;
    View1YDFKQ: TcxGridDBColumn;
    View1SFYF: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSSTATE: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1BB: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    btnunPay: TSpeedButton;
    btnhasPay: TSpeedButton;
    btnAll: TSpeedButton;
    bvlLeft: TBevel;
    btnunBook: TSpeedButton;
    btnhasBook: TSpeedButton;
    View1FKR: TcxGridDBColumn;
    View1FKYH: TcxGridDBColumn;
    View1Book: TcxGridDBColumn;
    View1FKBH: TcxGridDBColumn;
    btnBookEdt: TBitBtn;
    btnBookOpr: TBitBtn;
    btn1: TBitBtn;
    N2: TMenuItem;
    undoMnu: TMenuItem;
    ViewMnu: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnAllClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure DataPopupMenu1Popup(Sender: TObject);
    procedure btnBookEdtClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnBookOprClick(Sender: TObject);
    procedure undoMnuClick(Sender: TObject);
    procedure ViewMnuClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo: string; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); override;  //打开单据
    procedure AfterRePosPanelToolBtn;  override;    //重新排版顶部工具按钮的位置后执行的事件
  end;

var
  FrmPayRequestMng: TFrmPayRequestMng;

implementation

uses
  MyPublic, PayReqEdt, Values, Sv_Data, PayReqAbstract, FKRec_Edit;

{$R *.dfm}

procedure TFrmPayRequestMng.AfterRePosPanelToolBtn;   //重新排版顶部工具按钮的位置后执行的事件
begin
  inherited;
  btnAll.Left := 6;
  btnAll.Width := 42;
  btnunPay.Left := btnAll.Left + btnAll.Width + 4;
  btnunPay.Width := 42;
  btnhasPay.Left := btnunPay.Left + btnunPay.Width + 4;
  btnhasPay.Width := 42;
  btnunBook.Left := btnhasPay.Left + btnhasPay.Width + 4;
  btnunBook.Width := 42;
  btnhasBook.Left := btnunBook.Left + btnunBook.Width + 4;
  btnhasBook.Width := 42;
  bvlLeft.Width := btnhasBook.Left + btnhasBook.Width + 4;

//  btnBookEdt.Enabled := HasRight('AllowPRBooking');
//  btnBookOpr.Enabled := btnBookEdt.Enabled;
end;

procedure TFrmPayRequestMng.btn1Click(Sender: TObject);
var
  sID,sIDs:string;
  Idx,Kdx:Integer;
begin
  inherited;
  if HasRight('AllowPRBooking')=False then begin
    MessageError('警告，您没有付款申请单进行记账相关操作的权限！');
    Exit;
  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('要修改付款抬头，需要选择至少1行数据！');
    Exit;
  end;
  Kdx := View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('错误，表格中没有ID列，无法定位数据！');
    Exit;
  end;
  sIDs:='';
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    sID := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then sID:='0';
    if sIDs<>'' then sIDs:=sIDs+',';
    sIDs := sIDs + sID;
  end;
  if PRabstract(sIDS,2)=True then begin  //修改抬头
    View1.BeginUpdate;
    try
      BllLst.Close;
      BllLst.Open;
    finally
      View1.EndUpdate;
    end;
  end;
end;

procedure TFrmPayRequestMng.btnAllClick(Sender: TObject);
var
  vTag: Integer;
begin
  vTag := (Sender as TSpeedButton).Tag -100;
  FShowType := vTag;
  case FShowType of
    0,1,2: begin FShowTypeField := '是否已付'; MnuOnly1.Tag := 1; MnuOnly2.Tag := 2;  end;
    3,4:   begin FShowTypeField := '记账';     MnuOnly1.Tag := 3; MnuOnly2.Tag := 4;  end;
    else begin FShowTypeField := '是否已付'; MnuOnly1.Tag := 1; MnuOnly2.Tag := 2;  end;
  end;
  OpenAllData;
end;

procedure TFrmPayRequestMng.btnBookEdtClick(Sender: TObject);
var
  sID:string;
begin
  inherited;
  if HasRight('AllowPRBooking')=False then begin
    MessageError('警告，您没有付款申请单进行记账相关操作的权限！');
    Exit;
  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('要修改摘要，需要选择至少1行数据！');
    Exit;
  end;
  if View1.Controller.SelectedRowCount>1 then begin
    MessageError('修改摘要时，仅对选择的第一行记录有效！');
  end;
  sID := Getss(BllLst,'ID');
  View1.BeginUpdate;
  try
    if PRabstract(sID,1)=True then begin  //修改摘要
      UpdateCurrentRecord(sID);  //更新当前记录，sID=''时，默认是当前记录
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmPayRequestMng.btnBookOprClick(Sender: TObject);
var
  sID,sIDs,sZT:string;
  Idx,Kdx,Jdx,Mdx:Integer;
begin
  inherited;
  if HasRight('AllowPRBooking')=False then begin
    MessageError('警告，您没有付款申请单进行记账相关操作的权限！');
    Exit;
  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageError('要记账，需要选择至少1行以上数据！');
    Exit;
  end;
  Kdx := View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    MessageError('错误，表格中没有“ID”列，无法定位数据！');
    Exit;
  end;
  Jdx := View1.GetItemIndex('签审状态');
  if Jdx=-1 then begin
    MessageError('错误，表格中没有“签审状态”列，无法定位数据！');
    Exit;
  end;
  Mdx := View1.GetItemIndex('记账');
  if Mdx=-1 then begin
    MessageError('错误，表格中没有“记账”列，无法定位数据！');
    Exit;
  end;

  sIDs:='';
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    sZT := VarToStr(View1.Controller.SelectedRows[Idx].Values[Jdx]);
    if sZT<>'已通过' then Begin
      MessageError('温馨提示：只有通过审核的数据才允许记账！'+#13+format('第 %d 行的数据签审状态为“%s",不允许记账！',[Idx+1,sZT]));
      Exit;
    End;

    if VartoBoolean(View1.Controller.SelectedRows[Idx].Values[Mdx])=True then begin
      MessageError('温馨提示：'+#13+format('第 %d 行的数据已记账,不允许重复记账！',[Idx+1]));
      Exit;
    end;
    
    sID := VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if sID='' then sID:='0';
    if sIDs<>'' then sIDs:=sIDs+',';
    sIDs := sIDs + sID;
  end;
  
  if MessageYesCancel(Format('确定要对选择的 %d 行数据进入记账操作吗？',[View1.Controller.SelectedRowCount]))<>mrYes then Exit;

  BacchPrAbstract(sIDs);  //对指定的ID清单进行记账操作

  //更新数据
  View1.BeginUpdate;
  try
    BllLst.Close;
    BllLst.Open;
  finally
    View1.EndUpdate;
  end;

end;

procedure TFrmPayRequestMng.DataPopupMenu1Popup(Sender: TObject);
var
  sFld:string;
begin
  inherited;
  sFld:=FShowTypeField;
  sFld := StringReplace(sFld,'是否','',[]);
  MnuOnly1.Caption := Format('仅显示未 %s 数据',[sFld]);
  MnuOnly2.Caption := Format('仅显示已 %s 数据',[sFld]);

  undoMnu.Enabled := GetBB(BllLst,'记账');
  ViewMnu.Enabled := GetSS(BllLst,'付款编号')<>'';
end;

procedure TFrmPayRequestMng.FormCreate(Sender: TObject);
begin
  inherited;
  FShowTypeField := '是否已付';
  RealMainTbl := '付款申请单';  //真正的对应主表
  MainTblName := '付款申请单';
  KeyField := '申请单号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '收款单位';   //客户的字段名;默认"客户简称"
  GCJCFldName := '';   //工厂简称字段名
  DeptFldName := '部门名称';
  YWYFldName := '业务员名称';
  DelTblList := '付款申请单';  //删除时所渗及的表,用;分隔
  BackMons := -6;       //半年的数据
  LstFields := '申请单号,订单号,日期,申请事由,付款方式,约定付款期,金额,是否已付,付款人,付款银行,记账,付款编号,申请人,报销凭证,提交,签审状态,部门名称,业务员名称,币别,ID';

end;

procedure TFrmPayRequestMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet; aBllState: TBllState);
begin
  inherited;
  OpenPayReqEdt(sOpenNo, BllSet, aBllState);
end;

procedure TFrmPayRequestMng.OpenTimerTimer(Sender: TObject);
begin
  FShowType := 0;
  inherited;

end;

procedure TFrmPayRequestMng.undoMnuClick(Sender: TObject);
var
  Fkbh,Zdy,sID:string;
begin
  inherited;
  if GetBB(BllLst,'记账')=False then begin
    MessageError('当前记录还没有记账，无法撤消！');
    Exit;
  end;
  if MessageYesCancel('确认要撤消当前记录的记账数据吗？')<>mrYes then Exit;
  sID  := GetSS(BllLst,'ID');
  Fkbh := GetSS(BllLst,'付款编号');
  Zdy := GetFldValue('付款记录','业务员名称','付款编号='+addYH(Fkbh));
  if (Zdy<>'') and (SameText(Zdy,PuserName)=False) then begin
    MessageError(Format('您无权取消 %s 名下的记账数据！',[Zdy]));
    Exit;
  end;

  DSQL.Clear;
  DSQL.Add('DELETE FROM 付款记录 WHERE 付款编号='+addYH(Fkbh));
  DSQL.Add('UPDATE 付款申请单 SET 记账=0,付款编号=SPACE(0) WHERE ID='+sID );
  try
    Runsql(DSQL);
    UpdateCurrentRecord(sID);
  except
    Copyto(DSQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmPayRequestMng.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Kdx:Integer;
  HasPay:Boolean;
begin
  inherited;
  Kdx:=View1.GetItemIndex('是否已付');
  HasPay := VartoBoolean(AViewInfo.GridRecord.Values[Kdx]);
  if (HasPay=True) and (AViewInfo.Item.Index=Kdx) then begin
    ACanvas.Brush.Color := clGreen;
  end;
end;

procedure TFrmPayRequestMng.ViewMnuClick(Sender: TObject);
var
  Fkbh:string;
begin
  inherited;
  Fkbh := GetSS(BllLst,'付款编号');
  OpenFKRecEdit(Fkbh,BllLst);
end;

end.

