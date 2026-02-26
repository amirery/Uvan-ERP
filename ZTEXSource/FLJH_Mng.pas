unit FLJH_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, cxPC, TypePublic;

type
  TFrmFLJHMng = class(TFrmBaseMng)
    View1JHH: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1CGHTHS: TcxGridDBColumn;
    cxTab1: TcxTabControl;
    PopupHthsMnu: TPopupMenu;
    FLCGHthMnu: TMenuItem;
    View1Status: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1CZR: TcxGridDBColumn;
    View1XDRQ: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1JGDW: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxTab1DblClick(Sender: TObject);
    procedure FLCGHthMnuClick(Sender: TObject);
    procedure PopupHthsMnuPopup(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    thisDDH:string;
    Procedure FreshCxTab1(sDDH,Hths:string);
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmFLJHMng: TFrmFLJHMng;

implementation

uses
  FLJH_Edt, MyPublic, FLCGEdt_Frm;

{$R *.dfm}

procedure TFrmFLJHMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenFLJHEdt(sOpenNo,BllLst,aBllState);
end;

procedure TFrmFLJHMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshCxTab1('','');
end;

procedure TFrmFLJHMng.PopupHthsMnuPopup(Sender: TObject);
var
  Hths,sHth:string;
  HthList:TStrings;
  Mnu:TMenuItem;
  Idx:Integer;
begin
  inherited;
  if BllLst.Active=False then Exit;
  While PopupHthsMnu.Items.Count>1 do begin    //删除已建菜单
    PopupHthsMnu.Items.Delete(PopupHthsMnu.Items.Count-1);
  end;
  Hths := Trim(BllLst.FieldByName('采购合同').AsString);
  if Hths='' then Exit;
  HthList := TStringList.Create;
  try
    SetStrToList(Hths,HthList);
    for Idx := 0 to HthList.Count - 1 do begin
      sHth := HthList.Strings[Idx];
      Mnu := TMenuItem.Create(Self);
      Mnu.AutoHotkeys := maParent;
      Mnu.Caption := '&'+inttostr(Idx+1)+ '.辅料采购 - [ '+ sHth+' ]';
      Mnu.Hint := sHth;
      Mnu.OnClick := FLCGHthMnuClick;
      PopupHthsMnu.Items.Add(Mnu);
    end;
  finally
    HthList.Free;
  end;

end;

procedure TFrmFLJHMng.View1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  sDDH,Hths:string;
begin
  inherited;
  sDDH := BllLst.FieldByName('订单号').AsString;
  Hths := BllLst.FieldByName('采购合同').AsString;
  FreshCxTab1(sDDH,Hths);
end;

procedure TFrmFLJHMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  ss:string;
begin
  inherited;
  Kdx := View1.GetItemIndex('状态');
  if Kdx=-1 then Exit;
  if AViewInfo.Item.Index<>Kdx then Exit;
  ss := VarToStr(AViewInfo.GridRecord.Values[Kdx]);
  if SameText(ss,'未完成')=True then begin
    ACanvas.Brush.Color := clRed;
  end else
  if SameText(ss,'超出')=True then begin
    ACanvas.Brush.Color := clYellow;
  end;
end;

procedure TFrmFLJHMng.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if BllLst.Active=False then Exit;
  if Assigned(AFocusedRecord)=False then Exit;
  FreshCxTab1('','');
end;

procedure TFrmFLJHMng.View1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  pt:TPoint;
begin
  inherited;
  if Button<>mbRight then Exit;
  if (Y>20) and (Y<cxGrid1.Height-20) then begin
    pt.X := X ;
    pt.Y := Y ;
    pt.X := Self.Left + AutoPanel3.Left + cxGrid1.Left + pt.X;
    pt.Y := Self.Top + AutoPanel3.Top + cxGrid1.Top + pt.Y;
    pt := ClientToScreen(Pt);
    PopupHthsMnu.Popup(pt.X,pt.Y);
  end;
end;

procedure TFrmFLJHMng.cxTab1DblClick(Sender: TObject);
var
  sHth:string;
begin
  inherited;
  if cxTab1.TabIndex<=0 then Exit;
  sHth := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  OpenFLCGEdt(sHth,nil,btReadOnly);
end;

procedure TFrmFLJHMng.FLCGHthMnuClick(Sender: TObject);
var
  sHth:string;
begin
  inherited;
  if TMenuItem(Sender).Enabled = False then Exit;
  sHth := TMenuItem(Sender).Hint;
  if sHth='' then Exit;
  OpenFLCGEdt(sHth,nil,btReadOnly);
end;

procedure TFrmFLJHMng.FormCreate(Sender: TObject);
begin
  inherited;
  MainTblName := '辅料计划主表View';   //主表名称
  KeyField := '计划号';   //主键关键字段
  RQFldName := '日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';
  KHBtn.Caption := '厂家';
  LstFields := '计划号,订单号,日期,客户订单号,客户简称,下单日期,数量,加工单位,产品名称,工厂交期,操作人,加工单位,备注,'+
      '提交,签审状态,部门名称,业务员名称,dbo.GETDDHFLCGHTHisOK(订单号) as 状态,dbo.GETDDHFLCGHTH(订单号) as 采购合同';  //列表的字段

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmFLJHMng.FreshCxTab1(sDDH,Hths: string);
var
  HthList:TStrings;
  Idx:Integer;
begin
  if sDDH='' then begin
    if BllLst.Active=False then Exit;
    sDDH := BllLst.FieldByName('订单号').AsString;
    Hths := BllLst.FieldByName('采购合同').AsString;
  end;
  if sDDH=thisDDH then Exit;
  HthList := TStringList.Create;
  try
    thisDDH := sDDH;
    SetStrToList(Hths,HthList);
    cxTab1.Tabs.Clear;
    cxTab1.Tabs.Add('采购清单');
    for Idx := 0 to HthList.Count - 1 do begin
      cxTab1.Tabs.Add(HthList[Idx]);
    end;
    cxTab1.Enabled := HthList.Count >0 ;
  finally
    HthList.Free;
  end;
end;

end.
