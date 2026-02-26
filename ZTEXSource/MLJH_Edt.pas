unit MLJH_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxDropDownEdit, cxDBEdit, cxCalendar,TypePublic,
  cxCheckBox, Sign_RSFrame, ActnList, StdActns, Math;

type
  TFrmMLJHEdt = class(TFrmBaseEdt)
    PnlHdr: TAutoPanel;
    PnlDtl: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1JHH: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1GX: TcxGridDBColumn;
    View1GCJC: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPLB: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1JCS: TcxGridDBColumn;
    View1CCS: TcxGridDBColumn;
    View1YXKC: TcxGridDBColumn;
    Level1: TcxGridLevel;
    PnlRec: TAutoPanel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    Label2: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label3: TLabel;
    RQBox: TcxDBDateEdit;
    View1LYR: TcxGridDBColumn;
    View1PBXYL: TcxGridDBColumn;
    View1PBSF: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    CopyRecBtn: TSpeedButton;
    PasteRecBtn: TSpeedButton;
    CutRecBtn: TSpeedButton;
    InsertRecBtn: TSpeedButton;
    View1YJWCSJ: TcxGridDBColumn;
    View1HSDJ: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1JHYL: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1SJWCSJ: TcxGridDBColumn;
    btnPushHT: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure View1GCJCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1GCJCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure cdsDtlAfterPost(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure View1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure View1XHHeaderClick(Sender: TObject);
    procedure CopyRecBtnClick(Sender: TObject);
    procedure PasteRecBtnClick(Sender: TObject);
    procedure InsertRecBtnClick(Sender: TObject);
    procedure CutRecBtnClick(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure PushToBtnClick(Sender: TObject);
    procedure View1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure PrintBtnClick(Sender: TObject);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure btnPushHTClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FGX,FGYS:string;
    FJHYL:Double;
    FStopBatch:Boolean;

    procedure SetColumnHeaderClick;   //设置列标题点击事件
  public
    { Public declarations }
    procedure SetBllState(const Value:TBllState);  override;
    procedure OpenData(sOpenNo:string); override;   //打开数据
    procedure DisablecdsDtlData; override;  //禁止修改明细数据
    procedure FreshExamineInfo(Lv:Integer=1); override; //刷新审批信息
    procedure MyAfterLoadGridStyle; override;   //装载表格格式后
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
  end;

var
  FrmMLJHEdt: TFrmMLJHEdt;

procedure OpenMLJHEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);

//procedure PushMLJHtoHT(JHH:string;linkDtl:TDataSet=nil);  //下推面料计划至合同

procedure PushToMLCGHT(sOpenNo:string);  //下推至面料采购合同

implementation

uses
  Sv_Data, Values, MyPublic, SelClient, Sel_Tbl,
  RCKD_Qry_Edt, CGJGHT_Edt, QsTxt, Sel_DDH, SaveAsDlg,Material_Library;

{$R *.dfm}

procedure OpenMLJHEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
begin
  FrmMLJHEdt := TFrmMLJHEdt.Create(Application.MainForm);
  FrmMLJHEdt.OpenNo := sOpenNO;
  FrmMLJHEdt.BllState := aBllState;
  FrmMLJHEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmMLJHEdt, Application.MainForm);
end;

procedure TFrmMLJHEdt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active and (cdsDtl.RecordCount>0) then begin
    FGX := cdsDtl.FieldByName('工序').AsString;
    FGYS:= cdsDtl.FieldByName('工厂简称').AsString;
    FJHYL:= cdsDtl.FieldByName('计划用量').AsFloat;
  end;
  if cdsDtl.Active then cdsDtl.Append;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmMLJHEdt.btnPushHTClick(Sender: TObject);
begin
  inherited;
  if Modi then SaveBtn.Click;
  if FldValueExist(DtlTbl,'计划号',OpenNo,'采购合同号>SPACE(0)')=True then begin
    if MessageYesCancel('当前计划已经下推过采购合同,确认需要重新下推合同吗?',mbYes)<>mrYes then Exit;
  end;
  if MessageYesCancel('确认要将计划数据下推为采购合同吗?',mbYes)<>mrYes then Exit;
  if FldValueExist(DtlTbl,'计划号',OpenNo,'ISNULL(工厂简称,SPACE(0))=SPACE(0)')=True then begin
    if MessageYesCancel('警告:当前计划有部分数据还没有输入工厂简称,需要继续吗?')<>mrYes then Exit;
  end;
  MsgPnl.ShowPnlCenter('正在生成合同数据,请稍候...');
  PushToMLCGHT(OpenNo);  //下推至面料采购合同
  MsgPnl.HidePnl();
end;

procedure TFrmMLJHEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FGX := DataSet.FieldByName('工序').AsString;
  FGYS:= DataSet.FieldByName('工厂简称').AsString;
  FJHYL:= DataSet.FieldByName('计划用量').AsFloat;
end;

procedure TFrmMLJHEdt.cdsDtlAfterPost(DataSet: TDataSet);
begin
  inherited;
  FGX := DataSet.FieldByName('工序').AsString;
  FGYS:= DataSet.FieldByName('工厂简称').AsString;
  FJHYL:= DataSet.FieldByName('计划用量').AsFloat;
end;

procedure TFrmMLJHEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(DataSet,'工序',FGX);
  SampleData(DataSet,'工厂简称',FGYS);
  SampleData(DataSet,'计划用量',FJHYL);
end;

procedure TFrmMLJHEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'日期',Date);
end;

procedure TFrmMLJHEdt.CopyRecBtnClick(Sender: TObject);
begin
  inherited;
  CopyDtlRecord(View1);
end;

procedure TFrmMLJHEdt.CutRecBtnClick(Sender: TObject);
begin
  inherited;
  CutDtlRecord(View1);
end;

procedure TFrmMLJHEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH,sID,sMsg:string;
  Cnt:Integer;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  sID:=IntToStr(GetII(cdsMain,'ID'));
  SampleData(cdsMain,'订单号',DDH);
  if FldValueExist(MainTbl,'订单号',DDH,'ID<>'+sID)=True then begin
    if MessageYesCancel(Format('温馨提示:订单号"%s"已经有一个%s,请注意是否是重复计划!',[DDH,MainTbl]))<>mrYes then Exit;
  end;
  Cnt:=GetDDHMTCount(DDH,'面料');
  if Cnt=0 then begin
    sMsg:=Format('订单号"%s"目前没有匹配的BOM物料,请知晓.',[DDH]);
    MsgPnl.ShowPnlCenter(sMsg,3000);
  end else begin
    if MessageYesCancel(Format('匹配有%d个面料物料,是否需要导入?',[Cnt]),mbYes)<>mrYes then Exit;
    ImportMaterial(cdsDtl,DDH,'面料',MsgPnl);   //引入物料
  end;
end;

procedure TFrmMLJHEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,sMsg:string;
  Cnt:Integer;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    Cnt := GetRecCount('订单号表','订单号','订单号 Like '+ AddYH('%'+DDH+'%'));
    if Cnt=0 then begin
      MessageError(Format('订单号"%s"不存在，请检查！',[DDH]));
      Exit;
    end else begin
      DDH := SelDDH(DDH);
      if DDH='' then Exit;
    end;
  end;
  SampleData(cdsMain,'订单号',DDH);
  Cnt:=GetDDHMTCount(DDH,'面料');
  if Cnt=0 then begin
    sMsg:=Format('订单号"%s"目前没有匹配的BOM物料,请知晓.',[DDH]);
    MsgPnl.ShowPnlCenter(sMsg,3000);
  end else begin
    if MessageYesCancel(Format('匹配有%d个面料物料,是否需要导入?',[Cnt]),mbYes)<>mrYes then Exit;
    ImportMaterial(cdsDtl,DDH,'面料',MsgPnl);   //引入物料
  end;
end;

procedure TFrmMLJHEdt.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.FindField('已审')<>nil then begin
    if cdsDtl.FieldByName('已审').AsBoolean=True then begin
      MessageError('该记录已审,不能删除!');
      Exit;
    end;
  end;
  View1.Controller.DeleteSelection;
  ReSortMxDataForXH(cdsDtl,'序号');  //对数据集进行排序(重新整理序号列)
end;

procedure TFrmMLJHEdt.DisablecdsDtlData;
begin
  //不执行任何限制
//  inherited;

end;

procedure TFrmMLJHEdt.DnRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=cdsDtl.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;   
end;

procedure TFrmMLJHEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '面料计划' ; //主表名
  DtlTbl := '面料计划明细' ;  //明细表名
  KeyFld := '计划号' ;  //主表主键字段名
end;

procedure TFrmMLJHEdt.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  DDH,sSQL:string;
begin
  if Key=VK_F4 then begin
    sSQL:=Format('DBO.PMC订单号BOM汇总表 ''%s'',''%s''',[DDH,'面料']);
    CopyTo(sSQL);
    MessageInformation(sSQL);
  end;
  inherited;
end;

procedure TFrmMLJHEdt.FreshExamineInfo(Lv:Integer);
var
  isSPOK:Boolean;
begin
  //inherited;
  if cdsMain.FindField('审批OK')=nil then Exit;
  isSPOK := GetBB(cdsMain,'审批OK',False,False);
  QSBtn.Enabled := not isSPOK;
  unQSBtn.Enabled := isSPOK;
  QSImg.Visible := isSPOK;

end;

procedure TFrmMLJHEdt.InsertRecBtnClick(Sender: TObject);
begin
  inherited;
  InsertDtlRecord(View1);
end;

procedure TFrmMLJHEdt.MyAfterLoadGridStyle;
var
  CanViewDJ:Boolean;
  Clm:TcxGridDBColumn;
begin
  inherited;
  CanViewDJ := False;
  if (MyPos('AllowMLJHDj',PMenu)>0) or (PMenu='ALLMENU') then begin
    CanViewDJ := True;
  end;
  if IsAdmin or IsManager or IsCwMan then CanViewDJ := True;
  if BllState in [btExamine] then CanViewDJ := True;    //如果是审批状态

  if CanViewDJ=False then begin
    Clm := View1.GetColumnByFieldName('含税单价');
    if Assigned(Clm) then Clm.Free;
  end else begin
    View1.CreateColumnForFieldName('含税单价');
  end;
  View1.CreateColumnForFieldName('预计完成时间');
  View1.CreateColumnForFieldName('已审');
end;

procedure TFrmMLJHEdt.OnReWriteDtlKey;
var
  DDH:String;
begin
  DDH := GetSS(cdsMain,'订单号');
  if cdsDtl.FindField('订单号')<>nil then Begin
    SampleData(cdsDtl,'订单号',DDH);
  End;
  inherited;
end;

procedure TFrmMLJHEdt.OpenData(sOpenNo: string);
begin
  inherited;

end;

procedure TFrmMLJHEdt.OpenTimerTimer(Sender: TObject);
begin
  SetColumnHeaderClick;    //设置列标题点击事件
  inherited;
  FreshComboBox(TcxComboBoxProperties(View1GX.Properties).Items,'F_面料工序','工序名称');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  View1CPSL.Visible := not SameText('ZTEX',DefaDataBase);
end;

procedure TFrmMLJHEdt.PasteRecBtnClick(Sender: TObject);
begin
  inherited;
  PasteDtlRecord(View1);
end;

procedure TFrmMLJHEdt.PrintBtnClick(Sender: TObject);
begin
  AddPrnTask('定额采购汇总表',GetSS(cdsMain,'订单号'));
  inherited;

end;

procedure TFrmMLJHEdt.PushToBtnClick(Sender: TObject);
var
  SpZt:string;
begin
  inherited;
  SpZt := GetSS(cdsMain,'审批状态');
  if SameText('已审',SpZt)=False then begin
    MessageError('要下推采购合同,请先提交单据等待经理审批!');
    Exit;
  end;
  if MessageYesCancel('提示:您确实要将计划下推到采购合同吗?')<>mrYes then Exit;
  PushToMLCGHT(OpenNo);  //下推
end;

procedure TFrmMLJHEdt.SaveAsBtnClick(Sender: TObject);
var
  DDH,NewDDH,NewOpenNo,sNo:string;
begin  //  inherited;
  if cdsMain.Active=False then begin
    MessageError('要另存为，请先打开数据！');
    Exit;
  end;
  DDH := GetSS(cdsMain,'订单号');
  NewDDH:= GetSaveAsNo(MainTbl,'订单号',DDH,'',sNo);  //显示另存为对话框,并返回新号码
  if NewDDH='' then Exit;
  NewOpenNo := GetNewKeyNo();

  SaveAsData(cdsMain,MainTbl,KeyFld,NewOpenNo,sNo);
  SaveAsData(cdsDtl,DtlTbl,KeyFld,NewOpenNo,sNo);
  DSQL.Clear;
  DSQL.Add(Format('UPDATE %s SET 订单号=''%s'' WHERE %s=''%s'' ',[MainTbl,NewDDH,KeyFld,NewOpenNo]));
  DSQL.Add(Format('UPDATE %s SET 订单号=''%s'' WHERE %s=''%s'' ',[DtlTbl,NewDDH,KeyFld,NewOpenNo]));
  RunSQL(DSQL);
  OpenData(NewOpenNo);
  MessageInformation(Format('温馨提示:%s已另存为%s',[DDH,NewDDH]));

end;

procedure TFrmMLJHEdt.SetBllState(const Value: TBllState);
var
  Clm:TcxGridDBColumn;
begin
  inherited;
  if Value in [btExamine] then begin
    Clm := View1.GetColumnByFieldName('已审');
    if Clm=nil then begin
      Clm := View1.CreateColumn;
      With Clm do begin
        DataBinding.FieldName := '已审';
        PropertiesClass := TcxCheckBoxProperties;
        Width := 40;
      end;
    end;
    Clm.Visible := True;
  end;
end;

procedure TFrmMLJHEdt.SetColumnHeaderClick;
var
  Idx:Integer;
begin
  for Idx := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[Idx].OnHeaderClick := View1XHHeaderClick;
  end;
end;

procedure TFrmMLJHEdt.SortRecBtnClick(Sender: TObject);
begin
  inherited;
  ReSortMxDataForXH(cdsDtl,'序号');  //对数据集进行排序(重新整理序号列)
end;

procedure TFrmMLJHEdt.UpRecBtnClick(Sender: TObject);
var
  ThisXH,toXH,XH:String;
begin
  inherited;
  if cdsDtl.RecordCount<=1 then Exit;
  ThisXH := Trim(cdsDtl.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  (Sender as TSpeedButton).Enabled := False;
  cdsDtl.DisableControls;
  try
    TCustomADODataSet(cdsDtl).Sort := '';
    cdsDtl.First;
    while not cdsDtl.Eof do begin
      XH := Trim(cdsDtl.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(cdsDtl,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(cdsDtl,'序号',toXH);
      end;
      cdsDtl.Next;
    end;
    TCustomADODataSet(cdsDtl).Sort := '序号';
    cdsDtl.First;
    cdsDtl.Locate('序号',toXH,[]);
  finally
    (Sender as TSpeedButton).Enabled := True;
    cdsDtl.EnableControls;
  end;  

end;

procedure TFrmMLJHEdt.View1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
//  if Assigned(ACellViewInfo)=False then Exit;
//  if ACellViewInfo.Item.DataBinding.FilterFieldName='坯布需用量' then begin
//    View1PBXYL.Options.CellMerging := False;
//  end else begin
//    View1PBXYL.Options.CellMerging := True;
//  end;
end;

procedure TFrmMLJHEdt.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,WXCC:string;
begin
  inherited;
  //工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
  GX   := GetSS(cdsDtl,'工序');
  DDH  := GetSS(cdsMain,'订单号');
  GCJC := GetSS(cdsDtl,'工厂简称');
  CPMC := GetSS(cdsDtl,'产品名称');
  CPGG := GetSS(cdsDtl,'产品规格');
  MF   := GetSS(cdsDtl,'门幅');
  YS   := GetSS(cdsDtl,'颜色');
  BZ   := '';//GetSS(cdsDtl,'备注');
  WXCC := '';
  if SameText('进仓数',ACellViewInfo.Item.DataBinding.FilterFieldName) OR
     SameText('实际完成时间',ACellViewInfo.Item.DataBinding.FilterFieldName) then begin
    OpenJCSMx('面料',GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,WXCC);  //打开进仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
  end;
  if SameText('出仓数',ACellViewInfo.Item.DataBinding.FilterFieldName)=True then begin
    OpenCCSMx('面料',GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,WXCC);  //打开进仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
  end;
end;

procedure TFrmMLJHEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelectMaterial(cdsDtl);
end;

procedure TFrmMLJHEdt.View1CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
//var
//  CPBH:string;
begin
//  inherited;
//  CPBH := VarToStr(DisplayValue);
//  if CPBH='' then Exit;
//  if FldValueExist('产品表','产品编号',CPBH,' Or 产品名称='+addYH(CPBH))=False then begin
//    ErrorText := '产品不存在,请选择';
//    Error := True;
//    Exit;
//  end;
//  WrtProductInfo(CPBH,cdsDtl,True,True);
end;

procedure TFrmMLJHEdt.View1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  Kdx:Integer;
begin
  inherited;
  Kdx := View1.GetItemIndex('已审');
  if Kdx=-1 then Exit;
  AAllow := not VariantAsBoolean(View1.Controller.FocusedRow.Values[Kdx]);  //只读控制, 已审不能修改
  if AItem.Index=Kdx then AAllow := False;
end;

procedure TFrmMLJHEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsDtl.Active=False then Exit;
  if cdsDtl.RecordCount=0 then Exit;
  if Assigned(AFocusedItem)=False then Exit;
  if AFocusedItem.DataBinding.FilterFieldName='坯布需用量' then begin
    View1PBXYL.Options.CellMerging := False;
  end else begin
    View1PBXYL.Options.CellMerging := True;
  end;
end;

procedure TFrmMLJHEdt.View1GCJCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhJc:string;
begin
  inherited;
  KhJc := MySelClient('客户简称',2);
  SampleData(cdsDtl,'工厂简称',KhJc);
end;

procedure TFrmMLJHEdt.View1GCJCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  KhJc:string;
begin
  inherited;
  KhJc := VarToStrDef(DisplayValue,'');
  if KhJc='' then Exit;
  if FldValueExist('客户表','客户简称',KhJc,' Or 客户编号='+addYH(KhJc))=False then begin
    ErrorText := '工厂简称不匹配,请重新输入!';
    Error := True;
    Exit;
  end;
 
end;

procedure TFrmMLJHEdt.View1XHHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
  if CtrlisDown=False then Exit;   //注:只有按住CTRL键时单击鼠标左键才执行批量复制
  if FStopBatch then Exit; //禁止批量复制
  if (Sender is TcxGridDBColumn) then begin
    Fld := (Sender as TcxGridDBColumn).DataBinding.FieldName;
  end else begin
    Exit;
  end;
  if SameText('序号',Fld)=True then Exit;
  Grid := (Sender as TcxGridDBColumn).GridView as TcxGridDBTableView;
  Dt := Grid.DataController.DataSet;
  if not (Assigned(Dt) and Dt.Active) then Exit;
  if Dt.FindField(Fld) = nil then Exit;
  if MessageDlg('此操作将批量填写[' + Fld +
    '],您确实想批量填写吗?', mtWarning, [mbYes, mbCancel], 0) <> mrYes
    then Exit;
  Mark := Dt.GetBookmark;
  Grid.BeginUpdate;
  try
    Dt.First;
    Oldss := '';
    dType := Dt.FieldByName(Fld).DataType;
    while not Dt.Eof do begin
      case dType of
        ftSmallint, ftInteger, ftWord, ftBoolean, ftFloat, ftCurrency, ftBCD:
          begin
            ss := Trim(Dt.FieldByName(Fld).AsString);
            if StrToFloatDef(ss, 0) <> 0 then begin
              Oldss := ss;
            end;
            if StrToFloatDef(ss, 0) = 0 then begin
              SampleData(Dt, Fld, OLDss);
            end;
          end
      else begin
          ss := Trim(Dt.FieldByName(Fld).AsString);
          if (ss <> '') then begin
            Oldss := ss;
          end;
          if (ss = '') then begin
            SampleData(Dt, Fld, OLDss);
          end;
        end;
      end;
      OnMxChangeFldValue(Fld); //当明细改变字段的值时,执行的事件

      Dt.Next;
    end;
    if Dt.BookmarkValid(Mark) and (Dt.RecordCount > 0) then
      Dt.GotoBookmark(Mark)
    else
      Dt.First;
  finally
    Grid.EndUpdate;
  end;

end;

procedure GetHtLxTKtxt(sGx:string;out HtLX,TKTxt:string);  //根据工序判断合同类型与合同条款
begin
  if POS('辅料',sGX)>0 then HtLX:='辅料'
  else if sGX='白坯' then HtLX:='坯布'
  else if sGX='成品面料' then HtLX:='成品面料'
  else if POS('印花',sGX)>0 then HtLX:='印花加工合同'
  else HtLX:='面料加工';

  TKTxt:=GetFldValue('F_采购加工合同类型','合同条款','合同类型='+addYH(HtLX));
  TKTxt:=StringReplace(TKTxt,'[当前日期]',FormatDateTime('yyyy/mm/dd',Date),[rfReplaceAll]);
end;

procedure PushToMLCGHT(sOpenNo:string);  //下推至面料采购合同
var
  jhM,jhMx,htM,htMx:TADOQuery;
  GCList,HthList:TStrings;
  sGC,DDH,NewHth,sGX,HtLX,TKtxt,sDateNull,CPmc,sKZ:string;
  Idx,Jdx,vSL:Integer;
  YJwcsj,vDate:TDateTime;    //预计完成时间
begin
  GCList := TStringList.Create;
  HthList := TStringList.Create;
  jhM := TADOQuery.Create(nil);
  jhMx := TADOQuery.Create(nil);
  htM := TADOQuery.Create(nil);
  htMx := TADOQuery.Create(nil);
  try
    jhM.Connection := SvData.ADOC;
    jhMx.Connection := SvData.ADOC;
    htM.Connection := SvData.ADOC;
    htMx.Connection := SvData.ADOC;
    jhM.SQL.Text := 'Select * From 面料计划 Where 计划号='+addYH(sOpenNo);
    jhMx.SQL.Text := 'Select * From 面料计划明细 Where 计划号='+addYH(sOpenNo)+' Order By 序号 ';

    jhM.Open;
    jhMx.Open;
    jhMx.First;
    while not jhMx.Eof do begin
      sGC := GetSS(jhMx,'工厂简称');
      if GCList.IndexOf(sGC)=-1 then GCList.Add(sGC);
      jhMx.Next;
    end;
    jhMx.First;

    DDH := GetSS(jhM,'订单号');
    for Idx:=0 to GCList.Count - 1 do begin
      sGC := GCList.Strings[Idx];
      jhMx.Filtered := False;
      jhMx.Filter := '工厂简称='+addYH(sGC);
      jhMx.Filtered := True;

      sGx:=GetSS(jhMx,'工序');
      GetHtLxTKtxt(sGx,HtLX,TKTxt);  //根据工序判断合同类型与合同条款

      if htM.Active then htM.Close;
      if htMX.Active then htMX.Close;
      htM.SQL.Clear;
      htMx.SQL.Clear;
      NewHth := GetNextMaxNo('采购加工合同','合同号',DDH+'-',1);
      HthList.Add(NewHth);
      htM.SQL.Text := 'Select * From 采购加工合同 Where 合同号='+addYH(NewHth);
      htMx.SQL.Text := 'Select * From 采购加工合同明细 Where 合同号='+addYH(NewHth);
      htM.Open;
      htMx.Open;

      htM.Append;
      SampleData(htM,'来源计划号',sOpenNo);   //记录是从哪个面料计划下推的  
      SampleData(htM,'合同号',NewHth);
      SampleData(htM,'日期',Now,True);
      SampleData(htM,'合同类型',HtLX);
      SampleData(htM,'订单号',DDH);
      SampleData(htM,'签订地点','绍兴');
      SampleData(htM,'供方简称',sGC);
      SampleData(htM,'合同条款',TKtxt);
      //.........
      SampleData(htM,'需方简称',GetDefaGsInfo('简称'));
      SampleData(htM,'需方名称',GetDefaGsInfo('中文名称'));
      SampleData(htM,'部门编号',PbmBh);
      SampleData(htM,'部门名称',Pbmmc);
      SampleData(htM,'业务员编号',PuserId);
      SampleData(htM,'业务员名称',PuserName);
      if htM.State in [dsInsert,dsEdit] then htM.Post;

      sDateNull:=Format('2099%s01%s01',[DateSeparator,DateSeparator]);  //1900-01-01
      YJwcsj:=StrToDateTimeDef(sDateNull,Date+3650);      //初始预计完成时间

      GList.Clear;
      Jdx := 0 ;
      jhMx.First;
      while not jhMx.Eof do begin
        inc(Jdx);
        vDate:=GetDD(jhMx,'预计完成时间');
        if Year(vDate)>1900 then begin
          if vDate<YJwcsj then begin
            YJwcsj:=vDate;              //默认取预计完成时间的最小值
          end;
        end;
        CPmc:=GetSS(jhMx,'产品名称');
        if GList.IndexOf(CPmc)=-1 then GList.Add(CPmc);

        SampleData(jhMx,'采购合同号',NewHth);
        htMx.Append;
        CopyRecord(jhMx,htMx);
        SampleData(htMx,'合同号',NewHth);
        SampleData(htMx,'序号',LeftWith0(Jdx,4));
        SampleData(htMx,'计价方式','按数量');
        SampleData(htMx,'数量单位','米');
        vSL:=Ceil(GetFF(jhMx,'计划用量'));   //向上取整
        SampleData(htMx,'数量',vSL,0);
        SampleData(htMx,'含税单价',jhMx,'含税单价');
        SampleData(htMx,'含税金额','数量','含税单价',2,'*');
        sKZ:=GetSS(jhMx,'克重');
        if (sKZ>'') and (Pos('g/㎡',sKZ)=0) then sKZ:=sKZ+'g/㎡';
        SampleData(htMx,'产品规格',sKZ);
        if htMx.State in [dsInsert,dsEdit] then htMx.Post;
        if jhMx.State in [dsInsert,dsEdit] then jhMx.Post;
        jhMx.Next;
      end;
      if (Year(YJwcsj)>1900) and (Year(YJwcsj)<(Year(Date)+10)) then begin
        SampleData(htM,'交货日期',YJwcsj,True);
      end;
      if GList.Count>0 then begin
        CPmc:=ListToString(GList,';');
        SampleData(htM,'品名简述',CPmc);
      end;
      if htM.State in [dsInsert,dsEdit] then htM.Post;
      //可以在此处打开采购合同的编辑界面
      //OpenCGJGHTEdt(NewHth);    //打开采购合同编辑
    end;
    MessageWarning('温馨提示:已经生成如下采购合同:'+#13+ ListToString(HthList,';'));
  finally
    HthList.Free;
    GCList.Free;
    jhM.Free;
    jhMx.Free;
    htM.Free;
    htMx.Free;
  end;   
end;

procedure GetFacInfo(HThd:TADOQuery;Fac:string);   //获取工厂信息
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Application.MainForm);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表 ';
  Qry.SQL.Add('Where (1=1) ');
  Qry.SQL.Add('  and (ISNULL(删除,0)=0) ');
  Qry.SQL.Add('  and (客户编号=''' + Fac + ''' Or 客户简称=''' + Fac + ''')');
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      Sv_Data.SampleData(HThd, '供方编号', Qry, '客户编号');
      Sv_Data.SampleData(HThd, '供方简称', Qry, '客户简称');
      Sv_Data.SampleData(HThd, '供方名称', Qry, '客户名称');
      Sv_Data.SampleData(HThd, '供方代表人', Qry, '客户联系人');
      Sv_Data.SampleData(HThd, '供方传真', Qry, '客户传真');
      Sv_Data.SampleData(HThd, '供方电话', Qry, '客户电话');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure MakeHThdData(HThd,JHmx:TADOQuery;Hth,Fac,sGx:string);   //制作合同主表数据
var
  sLX,TKTxt:string;
begin
  if POS('辅料',sGX)>0 then sLX:='辅料'
  else if sGx='白坯' then sLX:='坯布'
  else if sGx='成品面料' then sLX:='成品面料'
  else if POS('印花',sGX)>0 then sLX:='印花加工合同'
  else sLX:='面料加工';

  TKTxt:=GetFldValue('F_采购加工合同类型','合同条款','合同类型='+addYH(sLX));
  TKTxt:=StringReplace(TKTxt,'[当前日期]',FormatDateTime('yyyy/mm/dd',Date),[rfReplaceAll]);

  Sv_Data.SampleData(HThd,'合同号',Hth);
  Sv_Data.SampleData(HThd,'日期',Date,True);
  Sv_Data.SampleData(HThd,'合同类型',sLX);
  Sv_Data.SampleData(HThd,'订单号',GetSS(JHmx,'订单号'));
  Sv_Data.SampleData(HThd,'交货日期',JHmx,'预计完成时间');
  Sv_Data.SampleData(HThd,'签订地址','绍兴');
  Sv_Data.SampleData(HThd,'品名简述',JHmx,'产品名称');
  GetFacInfo(HThd,Fac);   //获取工厂信息
  Sv_Data.SampleData(HThd,'供方简称',Fac);
  Sv_Data.SampleData(HThd, '合同条款',TKTxt);
  Sv_Data.SampleData(HThd,'需方简称','绿岸');
  Sv_Data.SampleData(HThd,'需方名称','绍兴绿岸家纺有限公司');
  Sv_Data.SampleData(HThd,'需方代表人',PUserName);
  Sv_Data.SampleData(HThd,'需方传真','+86-575-88007671');
  Sv_Data.SampleData(HThd,'部门编号',PBmbh);
  Sv_Data.SampleData(HThd,'部门名称',PBmmc);
  Sv_Data.SampleData(HThd,'业务员编号',PuserId);
  Sv_Data.SampleData(HThd,'业务员名称',PuserName);
  Sv_Data.SampleData(HThd,'制单员名称',PuserName);
  if HThd.State in [dsInsert,dsEdit] then HThd.Post;

  //合计数量,合计金额
end;

//procedure PushMLJHtoHT(JHH:string;linkDtl:TDataSet=nil);  //下推面料计划至合同
//var
//  JHmx,HThd,HTmx:TADOQuery;
//  Fac,oFac,Hth,sGX,sLeft:string;
//  vXH:Integer;
//  hjSL,hjJE:Double;
//begin
//  JHmx:=CreateAdoQ(ltOptimistic);
//  HThd:=CreateAdoQ(ltOptimistic);
//  HTmx:=CreateAdoQ(ltOptimistic);
//  try
//    JHmx.SQL.Add('SELECT * FROM 面料计划明细 ');
//    JHmx.SQL.Add('WHERE 计划号='+addYH(JHH) );
//    JHmx.SQL.Add('ORDER BY 工厂简称,序号 ');
//    HThd.SQL.Text:='SELECT * FROM 采购加工合同 WHERE ID=0 ';
//    HTmx.SQL.Text:='SELECT * FROM 采购加工合同明细 WHERE ID=0 ';
//    JHmx.Open;
//    HThd.Open;
//    HTmx.Open;
//    oFac:='!@#$';
//    sLeft:='M'+FormatDatetime('yymm',Date);
//    Hth:=GetNextMaxNo('采购加工合同','合同号',sLeft,4);
//    vXH:=0; hjSL:=0; hjJe:=0;
//    HTmx.First;
//    while not HTmx.Eof do begin
//      Fac:=GetSS(HTmx,'工厂简称');
//      sGx:=GetSS(HTmx,'工序');
//      if Fac<>oFac then begin    //如果工厂切换了，生成新的合同号
//        sLeft:='M'+FormatDatetime('yymm',Date);
//        Hth:=GetNextMaxNo('采购加工合同','合同号',sLeft,4);
//        vXH:=0; hjSL:=0; hjJe:=0;
//        HThd.Append;
//        MakeHThdData(HThd,JHmx,Hth,Fac,sGx);   //制作合同主表数据
//      end;
//
//      Inc(vXH);
////      AddMLMxtoHTmx(JHmx,HTmx,Hth,vXH);  //添加面料明细至合同明细
//
//
//      HTmx.Next;
//    end;
//
//
//
//  finally
//    JHmx.Free;
//    HThd.Free;
//    HTmx.Free;
//  end;
//end;

end.
