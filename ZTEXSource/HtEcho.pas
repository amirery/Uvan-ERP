Unit HtEcho;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxMRUEdit, StdCtrls, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, AutoGrpBox, cxSplitter, ADODB,
  cxCurrencyEdit, cxButtonEdit, cxBlobEdit, cxCalendar, cxPC, cxLookAndFeelPainters,
  TypePublic;

Type
  TFrmHtEcho = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    CxEdit1: TcxMRUEdit;
    Label2: TLabel;
    cxEdit2: TcxMRUEdit;
    SeeBtn: TBitBtn;
    WxList: TADOQuery;
    WxLists: TDataSource;
    NxList: TADOQuery;
    NxLists: TDataSource;
    DzList: TADOQuery;
    DzLists: TDataSource;
    RKDList: TADOQuery;
    RkdLists: TDataSource;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1KHMC: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1JGTK: TcxGridDBColumn;
    View1SKRQ: TcxGridDBColumn;
    View1SKJE: TcxGridDBColumn;
    Level1: TcxGridLevel;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    View2HTBH: TcxGridDBColumn;
    View2QDSJ: TcxGridDBColumn;
    View2WXHTH: TcxGridDBColumn;
    View2KHJC: TcxGridDBColumn;
    View2BMMC: TcxGridDBColumn;
    View2YWYMC: TcxGridDBColumn;
    View2HJSL: TcxGridDBColumn;
    View2BB: TcxGridDBColumn;
    View2HJJE: TcxGridDBColumn;
    View2RMBJE: TcxGridDBColumn;
    View2FKRQ: TcxGridDBColumn;
    View2FKBB: TcxGridDBColumn;
    View2FKJE: TcxGridDBColumn;
    Level2: TcxGridLevel;
    cxGrid3: TcxGrid;
    View3: TcxGridDBTableView;
    View3FPH: TcxGridDBColumn;
    View3FPRQ: TcxGridDBColumn;
    View3HTH: TcxGridDBColumn;
    View3KHMC: TcxGridDBColumn;
    View3BMMC: TcxGridDBColumn;
    View3YWYMC: TcxGridDBColumn;
    View3ZDYMC: TcxGridDBColumn;
    View3MYGB: TcxGridDBColumn;
    View3BB: TcxGridDBColumn;
    View3HJJE: TcxGridDBColumn;
    Level3: TcxGridLevel;
    cxGrid4: TcxGrid;
    View4: TcxGridDBTableView;
    View4RKDH: TcxGridDBColumn;
    View4FPH: TcxGridDBColumn;
    View4WXHTH: TcxGridDBColumn;
    View4NXHTH: TcxGridDBColumn;
    View4JCBH: TcxGridDBColumn;
    View4RKRQ: TcxGridDBColumn;
    View4CKMC: TcxGridDBColumn;
    View4GCMC: TcxGridDBColumn;
    View4KPDW: TcxGridDBColumn;
    View4HJSL: TcxGridDBColumn;
    View4HJJE: TcxGridDBColumn;
    View4BMMC: TcxGridDBColumn;
    View4CZYMC: TcxGridDBColumn;
    Level4: TcxGridLevel;
    View2RKSL: TcxGridDBColumn;
    View2RKJE: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure CxEdit1PropertiesChange(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure cxEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure View1DblClick(Sender: TObject);
    procedure View2DblClick(Sender: TObject);
    procedure View3DblClick(Sender: TObject);
    procedure View4DblClick(Sender: TObject);
    procedure WxListAfterOpen(DataSet: TDataSet);
    procedure NxListAfterOpen(DataSet: TDataSet);
    procedure DzListAfterOpen(DataSet: TDataSet);
    procedure RKDListAfterOpen(DataSet: TDataSet);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
  Private
    { Private declarations }
    Procedure SearchByWxCond(WxCond:String{检查外销的条件});   //根据外销合同
    Procedure SearchByNxCond(NxCond:String{检查内销的条件});   //根据内销合同
    Procedure SearchByDzCond(DzCond:String{检查单证的条件});   //根据单证
    Procedure SearchByRKCond(RkCond:String{检查入库单的条件});   //根据入库单
  Public
    { Public declarations }
  End;

Var
  FrmHtEcho: TFrmHtEcho;

Const
  NoXm: Array[0..4] Of String = (
    '外销合同号,合同号'{外销合同},     {显示名称,字段名称}
    '采购合同号,合同编号'{购销合同},
    '外销发票号,发票号'{单证数据},
    '客户订单号,客户订单号'{外销合同},
    '入库单号,入库单号');

Implementation

uses bjd, MyPublic, Sv_Data, Values, WxHt, Trade_GN, uBillInput, NxHt,
  uJCDGL;

{$R *.dfm}

Function GetIdx(Item:String):Integer;   //返回项目的位置
Var
  Idx,i,at:Integer;
  sItem:String;
Begin
  Idx:=-1;
  For i:=0 To High(NoXm) Do Begin
    sItem:=Trim(NoXm[i]);
    at:=Pos(',',sItem);
    If at=0 Then at:=Length(sItem);
    sItem:=Trim(Copy(sItem,1,at-1));
    If Trim(Item)=sItem Then Begin
      Idx:=i;
      Break;
    End;
  End;
  Result:=Idx;
End;

Function GetItemFld(Idx:Integer):String;       //检索对应项目所对应的字段
Var
  sItem:String;
  at:Integer;
Begin
  sItem:=NoXm[Idx];
  at:=Pos(',',sItem);
  sItem:=Trim(Copy(sItem,at+1,Length(sItem)));
  Result:=sItem;
End;

Function GetItemTbl(Idx:Integer):Integer;    //检索要查询的数据对应的表序号
begin
  Case Idx Of
    0,3: Result:=0;   //从外销合同开始查询
    1: Result:=1;   //从购销合同开始查询
    2: Result:=2;  //从信用证条款开始查询
    4: Result:=4;
    Else
      Result:=-1;   //未知
  End;
End;

procedure TFrmHtEcho.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=fsMdiChild Then Action:=CaFree;
end;

procedure TFrmHtEcho.FormCreate(Sender: TObject);
Var
  i,at:Integer;
  sItem:String;
begin
  cxPageControl1.ActivePageIndex:=0;
  With CxEdit1.Properties.LookupItems Do Begin
    Clear ;
    For i:=0 To High(NoXm) Do Begin
      sItem:=Trim(NoXm[i]);
      at:=Pos(',',sItem);
      If at=0 Then at:=Length(sItem);
      sItem:=Trim(Copy(sItem,1,at-1));
      Add(sItem);
    End;
  End;
  CxEdit1.ItemIndex := 0 ;
End;

procedure TFrmHtEcho.CxEdit1PropertiesChange(Sender: TObject);
Var
  Item:String;
  Idx:Integer;
begin
  cxEdit2.Text :='';
  Item:=Trim(CxEdit1.Text);
  Idx:= GetIdx(Item);
  Case Idx Of    //返回项目的位置
    0,3: FreshComboBox(CxEdit2.Properties.LookupItems,'外销合同',GetItemFld(Idx),'','ORDER By 合同号 DESC');
    1: FreshComboBox(CxEdit2.Properties.LookupItems,'购销合同',GetItemFld(Idx),'','ORDER By 合同编号 DESC');
    2: FreshComboBox(CxEdit2.Properties.LookupItems,'信用证条款',GetItemFld(Idx),'','ORDER By 发票号 DESC');
    4: FreshComboBox(CxEdit2.Properties.LookupItems,'入库单',GetItemFld(Idx),'','ORDER By 入库单号 DESC');
  End;
end;

Procedure TFrmHtEcho.SearchByWxCond(WxCond:String{检查外销的条件});   //根据外销合同查询列表
Var
  NxCond,DzCond,RkCond:String;
Begin
  ReplaceSQLSet(WxList,WxCond);
  NxCond:='外销合同号 In (Select Distinct 合同号 From 外销合同 Where '+WxCond+')';
  ReplaceSQLSet(NxList,NxCond);

  DzCond:='合同号 In (Select Distinct 合同号 From 外销合同 Where '+WxCond+')';
  DzCond:='Select Distinct 发票号 From 明细数据一 Where '+DzCond;
  DzCond:='发票号 In ('+DzCond+')';
  ReplaceSQLSet(DzList,DzCond);

  RkCond:='外销合同号 In (Select Distinct 合同号 From 外销合同 Where '+WxCond+')';
  ReplaceSQLSet(RKDList,RkCond);

  Try
    WxList.Open ;
    NxList.Open ;
    DzList.Open ;
    RKDList.Open;
  Except
    Raise;
  End;
End;

Procedure TFrmHtEcho.SearchByNxCond(NxCond:String{检查内销的条件});   //根据内销合同
Var
  WxCond,DzCond,RkCond:String;
Begin
  ReplaceSQLSet(NxList,NxCond);   //更新内销的条件
  WxCond:='合同号 In (Select Distinct 外销合同号 From 购销合同 Where '+NxCond+')';
  ReplaceSQLSet(WxList,WxCond);
  DzCond:='合同号 In (Select Distinct 合同号 From 外销合同 Where '+WxCond+')';
  DzCond:='Select Distinct 发票号 From 明细数据一 Where '+DzCond;
  DzCond:='发票号 In ('+DzCond+')';
  ReplaceSQLSet(DzList,DzCond);

  RkCond:='内销合同号 in (Select Distinct 合同编号 From 购销合同 Where '+NxCond+')';
  ReplaceSQLSet(RKDList,RkCond);

  Try
    WxList.Open ;
    NxList.Open ;
    DzList.Open ;
    RKDList.Open;
  Except
    Raise;
  End;
End;

Procedure TFrmHtEcho.SearchByDzCond(DzCond:String{检查单证的条件});   //根据单证
Var
  WxCond,NxCond,RdCond:String;
Begin
  ReplaceSQLSet(DzList,DzCond);
  WxCond:='合同号 In (Select Distinct 合同号 From 明细数据一 Where '+DzCond+')';
  ReplaceSQLSet(WxList,WxCond);
  NxCond:='外销合同号 In (Select Distinct 合同号 From 外销合同 Where '+WxCond+')';
  ReplaceSQLSet(NxList,NxCond);

  RdCond:='外销合同号 In (Select Distinct 合同号 From 外销合同 Where '+WxCond+')';
  ReplaceSQLSet(RkdList,RdCond);

  Try
    WxList.Open ;
    NxList.Open ;
    DzList.Open ;
    RKDList.Open;
  Except
    Raise;
  End;
End;

Procedure TFrmHtEcho.SearchByRKCond(RkCond:String{检查入库单的条件});   //根据入库单
Var
  WxCond,NxCond,DzCond:String;
Begin
  ReplaceSQLSet(RkdList,RkCond);
  WxCond:='合同号 In (Select Distinct 外销合同号 From 入库单 Where '+RkCond+')';
  ReplaceSQLSet(WxList,WxCond);
  NxCond:='合同编号 In (Select Distinct 内销合同号 From 入库单 Where '+RKCond+')';
  ReplaceSQLSet(NxList,NxCond);
  DzCond:='发票号 In (Select Distinct 发票号 From 入库单 Where '+RKCond+')';
  ReplaceSQLSet(DzList,DzCond);
  Try
    WxList.Open ;
    NxList.Open ;
    DzList.Open ;
    RKDList.Open;
  Except
    Raise;
  End;
End;

procedure TFrmHtEcho.SeeBtnClick(Sender: TObject);
Var
  MFld,Fld,MTxt:String;
  Cond1:String;
begin
  MFld:=Trim(cxEdit1.Text);
  MTxt:=Trim(cxEdit2.Text);
  Fld:=GetItemFld(GetIdx(MFld));       //检索对应项目所对应的字段
  Case GetItemTbl(GetIdx(MFld)) Of    //检索要查询的数据对应的表序号
    0,3: Begin  {外销合同}
         Cond1:='('+Fld+' Like ''%'+MTxt+'%'')';
         SearchByWxCond(Cond1{检查外销的条件});   //根据外销合同查询列表
       End;
    1: Begin  {购销合同}
         Cond1:='('+Fld+' Like ''%'+MTxt+'%'')';
         SearchByNXCond(Cond1{检查内销的条件});   //根据内销合同查询列表
       End;
    2: Begin  {查找单证}
         Cond1:='('+Fld+' Like ''%'+MTxt+'%'')';
         SearchByDZCond(Cond1{检查单证的条件});   //根据单证查询列表
       End;
    4: Begin  {查找入库单}
         Cond1:='('+Fld+' Like ''%'+MTxt+'%'')';
         SearchByRKCond(Cond1{检查单证的条件});   //根据单证查询列表
       End;
  End;
end;

procedure TFrmHtEcho.cxEdit2KeyPress(Sender: TObject; var Key: Char);
begin
  If Key=#13 Then SeeBtn.Click ;
end;

procedure TFrmHtEcho.View1DblClick(Sender: TObject);
Var
  Hth,Ywy:String;
begin
  If not WxList.Active Then Exit;
  Hth:=Trim(WxList.FieldByName('合同号').AsString) ;
  Ywy:=Trim(WxList.FieldByName('业务员名称').AsString) ;
  If Hth='' Then Exit;
  OpenWxht(Hth,nil,btReadOnly);
end;

procedure TFrmHtEcho.View2DblClick(Sender: TObject);
Var
  Hth,Ywy:String;
begin
  If not NxList.Active Then Exit;
  Hth:=Trim(NxList.FieldByName('合同编号').AsString) ;
  Ywy:=Trim(NxList.FieldByName('业务员名称').AsString) ;
  If Hth='' Then Exit;
  OpenNxHt(Hth,nil,Ywy<>PuserName);
end;

procedure TFrmHtEcho.View3DblClick(Sender: TObject);
Var
  Fph,Bm,Ywy:String;
begin
  If not DzList.Active Then Exit;
  Fph:=Trim(DzList.FieldByName('发票号').AsString) ;
  Ywy:=Trim(NxList.FieldByName('业务员名称').AsString) ;
  Bm :=Trim(NxList.FieldByName('部门名称').AsString) ;
  If Fph='' Then Exit;
  Case InnerManType Of
    1:Begin
        If Bm<>PBMMC Then Begin
          ShowMessage('该单证不是您部门的单证,您无权查询!');
          Exit;
        End;
      End;
    2:Begin
        If Ywy<>PUserName Then Begin
          ShowMessage('该单证不是您的单证,您无权查询!');
          Exit;
        End;
      End;
  End;
  OpenAsMDIForm(TFrmBillInput, FrmBillInput, Application.MainForm);
  FrmBillInput.OpenBillData(Fph);
end;

procedure TFrmHtEcho.View4DblClick(Sender: TObject);
Var
  Rkdh,Ywy:String;
begin
  If not RkdList.Active Then Exit;
  Rkdh:=Trim(RKDList.FieldByName('入库单号').AsString) ;
  Ywy:=Trim(RKDList.FieldByName('操作员名称').AsString) ;
  If Rkdh='' Then Exit;
  OpenJcd(Rkdh,btReadOnly);
end;

procedure TFrmHtEcho.WxListAfterOpen(DataSet: TDataSet);
begin
  cxTabSheet1.Caption:= '外销合同列表 ['+Inttostr(DataSet.RecordCount)+']';
end;

procedure TFrmHtEcho.NxListAfterOpen(DataSet: TDataSet);
begin
  cxTabSheet2.Caption:= '采购合同列表 ['+Inttostr(DataSet.RecordCount)+']';
end;

procedure TFrmHtEcho.DzListAfterOpen(DataSet: TDataSet);
begin
  cxTabSheet3.Caption:= '单证列表 ['+Inttostr(DataSet.RecordCount)+']';
end;

procedure TFrmHtEcho.RKDListAfterOpen(DataSet: TDataSet);
begin
  cxTabSheet4.Caption:= '入库单列表 ['+Inttostr(DataSet.RecordCount)+']';
end;

procedure TFrmHtEcho.View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
  var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

End.

