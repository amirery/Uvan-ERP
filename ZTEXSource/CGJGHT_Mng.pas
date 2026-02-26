unit CGJGHT_Mng;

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
  TFrmCGJGHTMng = class(TFrmBaseMng)
    LblRed: TLabel;
    View1HTH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1HTLX: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1JHRQ: TcxGridDBColumn;
    View1GFJC: TcxGridDBColumn;
    View1PMJX: TcxGridDBColumn;
    View1HJSL: TcxGridDBColumn;
    View1HJJE: TcxGridDBColumn;
    View1PO: TcxGridDBColumn;
    View1TJ: TcxGridDBColumn;
    View1QSZT: TcxGridDBColumn;
    View1ZDY: TcxGridDBColumn;
    View1DY: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    DefHTCate:string;  //默认的合同大类
    Function GetViewCond(addWhere: Boolean = True): String; override; //获取查询条件
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmCGJGHTMng: TFrmCGJGHTMng;

procedure OpenCGJGHTMng(aDefHTCate:string);     //打开采购加工合同列表

procedure UpdateRkdMxPriceByCGHT(HtNo:string);  //根据合同号更新原材料入库明细的采购价格

implementation

uses
  CGJGHT_Edt, CGJGHTWt_Edt, MyPublic, Values, Sv_Data, DateUtils;

{$R *.dfm}

procedure UpdateRkdMxPriceByCGHT(HtNo:string);  //根据合同号更新原材料入库明细的采购价格
begin
  DSQL.Clear;
  DSQL.Add('UPDATE 入库单明细 ');
  DSQL.Add('  SET 含税单价=B.含税单价, ');
  DSQL.Add('      含税金额=CAST(ISNULL(A.结算数量,0)*ISNULL(B.含税单价,0) as decimal(18,2)) ');
  DSQL.Add('FROM 入库单明细 A,采购加工合同明细 B ');
  DSQL.Add('WHERE A.FromID=B.ID ');
  DSQL.Add('  AND A.FromID>0 ');
  DSQL.Add('  AND B.合同号='+addYH(HtNo) );
  try
    RunSQL(DSQL);
  except
    CopyTo(DSQL.Text);
    ShowADOCError('签审通过后更新入库单明细的价格时错误！');
  end;
end;

procedure OpenCGJGHTMng(aDefHTCate:string);    //打开采购加工合同列表
begin
  FrmCGJGHTMng:=TFrmCGJGHTMng.Create(Application.MainForm);
  FrmCGJGHTMng.DefHTCate := aDefHTCate;
  FrmCGJGHTMng.BllName := GetBllNameByHtCate(aDefHTCate);  //根据合同类型返回单据名称  --采购加工合同
  ShowMdiForm(FrmCGJGHTMng);
end;

procedure TFrmCGJGHTMng.FormCreate(Sender: TObject);
begin
  inherited;
  BllSet := BllLst;
  BllKeyFld := '合同号';

  RealMainTbl:='采购加工合同';
  MainTblName:='采购加工合同';   //主表名称
  KeyField:='合同号';   //主键关键字段
  RQFldName:='日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='供方简称';   //客户的字段名;默认"客户简称"
  LstFields:='合同号,日期,合同类型,订单号,交货日期,供方简称,品名简述,合计数量,合计金额,工厂PO号,打印,提交,签审状态,业务员名称';  //列表的字段
end;

procedure TFrmCGJGHTMng.FormShow(Sender: TObject);
begin
  inherited;
  Self.Caption := format('采购加工合同管理  --- [%s]',[DefHTCate]);
end;

function TFrmCGJGHTMng.GetViewCond(addWhere: Boolean): String;
var
  KeyRqFld:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin
  KeyRqFld:=RQFldName;
  
  GetFormEdtViewMans(Self,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象

  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  try
    //加入查看权限
    if (IsManager=False) and (MyPos('所有人员',ReadMans,';')=0) then begin
      CondList.Add(' and ((CHARINDEX('';''+业务员名称+'';'','+ AddYH(ReadMans)+')>0 )');
      if TblExistFld(MainTblName,'录入员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+录入员+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      if TblExistFld(MainTblName,'制单员名称')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+制单员名称+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      if TblExistFld(MainTblName,'操作员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+操作员+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      CondList.Add(')');
    end;
    if MyPos(DefHTCate,ReadMans,';')>0 then Begin   //如果允许查看该合同类型,则权限无限制
      CondList.Text := '(1=1)';
    End;

    if DefHTCate<>'' then begin
      CondList.Add(' and (合同类型 in (Select 合同类型 From F_采购加工合同类型 Where 合同大类=' + addYH(DefHTCate)+' ) ');
      CondList.Add('       or ISNULL(合同类型,'''')='''' )');
    end;
    //加入是否完成
    if TblExistFld(BllName,'完成')=True then begin
      case FShowType of
        0: CondList.Add(' and isnull(完成,0)=0');
        1: CondList.Add(' and isnull(完成,0)=1');
      end;
    end;
    if YearOf(cxDateEdit1.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+' OR '+KeyRqFld+' IS NULL)');
    end;
    if YearOf(cxDateEdit2.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    If addWhere Then CondList.Insert(0,'Where ');
    Result := CondList.Text;
  finally
    CondList.Free;
  end;
end;

procedure TFrmCGJGHTMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  if SameText('成品',DefHTCate)=True then Begin
    OpenCGJGHTWtEdt(DefHTCate,sOpenNo,BllLst,aBllState);
  End else begin
    OpenCGJGHTEdt(DefHTCate,sOpenNo,BllLst,aBllState);
  end;
end;

procedure TFrmCGJGHTMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  if (SameText(DefaDataBase,'ZTEX')=False)
      and (View1.GetItemIndex('损耗率')=-1) then begin   //如果列不存在
    View1.CreateColumnForFieldName('损耗率');
  end;
  if (View1.GetItemIndex('打印')=-1) then begin   //如果列不存在
    View1.CreateColumnForFieldName('打印');
  end;
  LblRed.Visible := (SameText(DefaDataBase,'ZTEX')=False);
end;

procedure TFrmCGJGHTMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx,Kdx2:Integer;
  vv:Double;
  isPrn:Boolean;
begin
  inherited;
  if BllLst.Active=False then Exit;
  Kdx2 := View1.GetItemIndex('打印');
  if Kdx2>-1 then begin
    isPrn := VariantAsBoolean(AViewInfo.GridRecord.Values[Kdx2]);
    if isPrn=true then begin
      ACanvas.Brush.Color := clLime;
//      ACanvas.Font.Color := clWhite;
    end;
  end;

  Kdx := View1.GetItemIndex('损耗率');
  if Kdx>-1 then begin
    if Pos(AViewInfo.Item.DataBinding.FilterFieldName,'合同号,损耗率')>0 then begin
      vv := VariantAsNumber(AViewInfo.GridRecord.Values[Kdx]);
      if vv>5 then begin
        ACanvas.Brush.Color := clRed;
        ACanvas.Font.Color := clWhite;
      end;
    end;
  end;

end;

end.
