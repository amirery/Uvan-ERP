unit CTDtoExcel_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxCheckBox, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, StdCtrls, Buttons, cxSplitter, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, AutoPnl, TypePublic, DateUtils;

type
  TFrmCTDtoExcelMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    View1DBColumn10: TcxGridDBColumn;
    View1DBColumn11: TcxGridDBColumn;
    View1DBColumn12: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
  private
    { Private declarations }
    Function LstAddGxFields(initFlds:string):string;
    Procedure FreshGXColumn;  //刷新工序列
  public
    { Public declarations }
    Function GetViewCond(addWhere: Boolean = True):String; override; //获取查询条件
    Procedure OpenBll(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit); Override;  //打开单据
  end;

var
  FrmCTDtoExcelMng: TFrmCTDtoExcelMng;

implementation

uses Sv_Data, MyPublic, Values, Sel_PdtRptType, CTD_to_Excel_Frm;

{$R *.dfm}

procedure TFrmCTDtoExcelMng.DelBtnClick(Sender: TObject);
begin
//  inherited;  //改为报表功能
  SelPdtRptType;  //选择生产报表类型
end;

Function TFrmCTDtoExcelMng.LstAddGxFields(initFlds:string):string;
var
  Idx:Integer;
  sGX:string;
begin
  FreshComboBox(DList,'F_车间工序','工序名称','ISNULL(禁用,0)<>1 and 计件<>0','工序编号');
  if initFlds='' then initFlds:='订单号';
  for Idx:=0 to DList.Count - 1 do begin
    sGX:=Format('%s数',[DList[Idx]]);
    if Pos(sGX,initFlds)=0 then begin
      initFlds:=initFlds+','+sGX;
    end;
  end;
  Result:=initFlds;
end;

procedure TFrmCTDtoExcelMng.FormCreate(Sender: TObject);
begin
  inherited;
  FTyp:=4;  //以日期分类
  
  KeyField := '订单号';   //主键关键字段
  RQFldName := '生产日期';     //日期字段
  LBFldName := '';     //类别字段名称;默认为"类别"
  KHJCFldName := '';   //客户的字段名;默认"客户简称"
  GCJCFldName := '生产工厂';   //工厂简称字段名
  DeptFldName := '生产部门';
  YWYFldName := '报工人员';
  DelTblList := '';  //删除时所渗及的表,用;分隔
  RealMainTbl := '生产传递单明细_生产';  //真正的对应主表
  MainTblName := '生产传递单明细_生产';
  BackMons := -2;       //半年的数据
  LstFields := '订单号,生产日期,生产工厂,生产部门,工序名称,生产人员,花型中文名称 as 中文名称,产品规格,颜色,门幅,克重,检验人员,报工人员,ID ';
  LstFields := LstAddGxFields(LstFields);  //列表字段加上工序字段

end;


procedure TFrmCTDtoExcelMng.FreshGXColumn;  //刷新工序列
var
  Idx:Integer;
  sFld:string;
begin
  View1.BeginUpdate;
  try
    for Idx:=0 to BllLst.FieldCount - 1 do begin
      sFld:=BllLst.Fields[Idx].FieldName;
      if SameText('ID',sFld) then begin
        if View1.GetColumnByFieldName(sFld)<>nil then
          View1.GetColumnByFieldName(sFld).Visible:=False;
        Continue;
      end;

      if View1.GetItemIndex(sFld)=-1 then begin
        View1.CreateColumnForFieldName(sFld);
      end;
    end;
  finally
    View1.EndUpdate;
  end;
end;

function TFrmCTDtoExcelMng.GetViewCond(addWhere: Boolean): String;
var
  KeyRqFld,Rs:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin
  KeyRqFld:=RQFldName;
  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  try
    if YearOf(cxDateEdit1.Date)>1910 then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)>='+AddYH(cxDateEdit1.Date)+')');
    end;
    if (YearOf(cxDateEdit2.Date)>1910) and (cxDateEdit2.Date<>Date) then begin
      CondList.Add(' and (Convert(varchar(8),'+KeyRqFld+',112)<='+AddYH(cxDateEdit2.Date)+')');
    end;
    If addWhere Then CondList.Insert(0,'Where ');
    Result := CondList.Text;
  finally
    CondList.Free;
  end;
end;

procedure TFrmCTDtoExcelMng.OpenBll(sOpenNo: String; ALinkTbl: TDataSet;
  aBllState: TBllState);
begin
  inherited;
  OpenCTDtoExcel(sOpenNo);
end;

procedure TFrmCTDtoExcelMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshGXColumn;  //刷新工序列
//  FTyp:=4;
//  YeaBtn.Down:=True;
//  InitTreeByYea;
  Vst.FullExpand();
end;

end.
