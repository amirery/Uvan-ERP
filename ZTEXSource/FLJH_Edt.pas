unit FLJH_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, DB, ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxDBEdit, cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, TypePublic, cxCheckBox, Sign_RSFrame,
  ActnList, StdActns, Math;

type
  TFrmFLJHEdt = class(TFrmBaseEdt)
    PnlTop: TAutoPanel;
    Label2: TLabel;
    Label3: TLabel;
    RQBox: TcxDBDateEdit;
    PnlTool: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    View1JHH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1GG: TcxGridDBColumn;
    View1JS: TcxGridDBColumn;
    View1XDZSL: TcxGridDBColumn;
    View1SJJCSL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1LYR: TcxGridDBColumn;
    View1LCRQ: TcxGridDBColumn;
    View1SJCCSL: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    DDHBox: TcxDBButtonEdit;
    View1wxcc: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1GYS: TcxGridDBColumn;
    CopyRecBtn: TSpeedButton;
    PasteRecBtn: TSpeedButton;
    View1YJWCSJ: TcxGridDBColumn;
    View1YS: TcxGridDBColumn;
    View1HSDJ: TcxGridDBColumn;
    View1SJWCSJ: TcxGridDBColumn;
    View1CATE: TcxGridDBColumn;
    btnPushHT: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure View1CPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1GYSPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1XHHeaderClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure CopyRecBtnClick(Sender: TObject);
    procedure PasteRecBtnClick(Sender: TObject);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure PrintBtnClick(Sender: TObject);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure btnPushHTClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FStopBatch:Boolean;
    procedure SetColumnHeaderClick;    //设置列标题点击事件
  public
    { Public declarations }
    procedure FreshExamineInfo(Lv:Integer=1); override; //刷新审批信息
    procedure MyAfterLoadGridStyle; override;   //装载表格格式后
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
  end;

var
  FrmFLJHEdt: TFrmFLJHEdt;

procedure OpenFLJHEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

procedure PushToFLCGHT(sOpenNo:string);  //下推至辅料采购合同

implementation

uses
  MyPublic, Sv_Data, Values, PreviewForm, Grid_Style, SelClient, Sel_Tbl, RCKD_Qry_Edt,
  Sel_DDH, SaveAsDlg, Material_Library;

{$R *.dfm}

procedure OpenFLJHEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmFLJHEdt := TFrmFLJHEdt.Create(Application.MainForm);
  FrmFLJHEdt.OpenNo := sOpenNO;
  FrmFLJHEdt.BllState := aBllState;
  FrmFLJHEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmFLJHEdt, Application.MainForm);
end;

procedure TFrmFLJHEdt.AppRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.Active then cdsDtl.Append;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmFLJHEdt.btnPushHTClick(Sender: TObject);
begin
  inherited;
  if Modi then SaveBtn.Click;
  if FldValueExist(DtlTbl,'计划号',OpenNo,'采购合同号>SPACE(0)')=True then begin
    if MessageYesCancel('当前计划已经下推过采购合同,确认需要重新下推合同吗?',mbYes)<>mrYes then Exit;
  end;
  if MessageYesCancel('确认要将计划数据下推为采购合同吗?',mbYes)<>mrYes then Exit;
  if FldValueExist(DtlTbl,'计划号',OpenNo,'ISNULL(供应商,SPACE(0))=SPACE(0)')=True then begin
    if MessageYesCancel('警告:当前计划有部分数据还没有输入供应商,需要继续吗?')<>mrYes then Exit;
  end;
  MsgPnl.ShowPnlCenter('正在生成合同数据,请稍候...');
  PushToFLCGHT(OpenNo);  //下推至辅料采购合同
  MsgPnl.HidePnl();
end;

procedure TFrmFLJHEdt.CopyRecBtnClick(Sender: TObject);
begin
  inherited;
  CopyDtlRecord(View1);
end;

procedure TFrmFLJHEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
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
  Cnt:=GetDDHMTCount(DDH,'辅料');
  if Cnt=0 then begin
    sMsg:=Format('订单号"%s"目前没有匹配的BOM物料,请知晓.',[DDH]);
    MsgPnl.ShowPnlCenter(sMsg,3000);
  end else begin
    if MessageYesCancel(Format('匹配有%d个辅料物料,是否需要导入?',[Cnt]),mbYes)<>mrYes then Exit;
    ImportMaterial(cdsDtl,DDH,'辅料',MsgPnl);   //引入物料
  end;

end;

procedure TFrmFLJHEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH,sMsg:string;
  Cnt:Integer;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then exit;
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    ErrorText := '订单号不存在!';
    Error := True;
    Exit;
  end;
  SampleData(cdsMain,'订单号',DDH);

  Cnt:=GetDDHMTCount(DDH,'辅料');
  if Cnt=0 then begin
    sMsg:=Format('订单号"%s"目前没有匹配的BOM物料,请知晓.',[DDH]);
    MsgPnl.ShowPnlCenter(sMsg,3000);
  end else begin
    if MessageYesCancel(Format('匹配有%d个辅料物料,是否需要导入?',[Cnt]),mbYes)<>mrYes then Exit;
    ImportMaterial(cdsDtl,DDH,'辅料',MsgPnl);   //引入物料
  end;
end;

procedure TFrmFLJHEdt.DelRecBtnClick(Sender: TObject);
begin
  inherited;
  if cdsDtl.FindField('已审')<>nil then begin
    if cdsDtl.FieldByName('已审').AsBoolean=True then begin
      MessageError('该记录已审,不能删除!');
      Exit;
    end;
  end;
  View1.Controller.DeleteSelection;
end;

procedure TFrmFLJHEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '辅料计划主表'; //主表名
  DtlTbl := '辅料计划明细';  //明细表名
  KeyFld := '计划号';  //主表主键字段名
end;

procedure TFrmFLJHEdt.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  DDH,sSQL:string;
begin
  if Key=VK_F4 then begin
    sSQL:=Format('DBO.PMC订单号BOM汇总表 ''%s'',''%s''',[DDH,'辅料']);
    CopyTo(sSQL);
    MessageInformation(sSQL);
  end;
  inherited;
end;

procedure TFrmFLJHEdt.FreshExamineInfo(Lv:Integer);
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

procedure TFrmFLJHEdt.MyAfterLoadGridStyle;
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
  if BllState in [btExamine] then CanViewDJ := True;  //如果是审批状态

  if CanViewDJ=False then begin
    Clm := View1.GetColumnByFieldName('含税单价');
    if Assigned(Clm) then Clm.Free;
  end else begin
    View1.CreateColumnForFieldName('含税单价');
  end;
  View1.CreateColumnForFieldName('预计完成时间');
  View1.CreateColumnForFieldName('已审');
end;

procedure TFrmFLJHEdt.OnReWriteDtlKey;
var
  DDH:String;
begin
  DDH := GetSS(cdsMain,'订单号');
  if cdsDtl.FindField('订单号')<>nil then Begin
    SampleData(cdsDtl,'订单号',DDH);
  End;
  inherited;
end;

procedure TFrmFLJHEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  SetColumnHeaderClick;    //设置列标题点击事件
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
end;

procedure TFrmFLJHEdt.PasteRecBtnClick(Sender: TObject);
begin
  inherited;
  PasteDtlRecord(View1);
end;

procedure TFrmFLJHEdt.PrintBtnClick(Sender: TObject);
begin
  AddPrnTask('定额采购汇总表',GetSS(cdsMain,'订单号'));
  inherited;

end;

procedure TFrmFLJHEdt.SaveAsBtnClick(Sender: TObject);
var
  DDH,NewDDH,sDDH,sNo,NewOpenNo:string;
begin  //  inherited;
  if cdsMain.Active=False then begin
    MessageError('要另存为，请先打开数据！');
    Exit;
  end;
  DDH := GetSS(cdsMain,'订单号');
  NewDDH:= GetSaveAsNo(MainTbl,'订单号',DDH,sDDH,sNo);  //显示另存为对话框,并返回新号码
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

procedure TFrmFLJHEdt.SetColumnHeaderClick;
var
  Idx:Integer;
begin
  for Idx := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[Idx].OnHeaderClick := View1XHHeaderClick;
  end;
end;

procedure TFrmFLJHEdt.SortRecBtnClick(Sender: TObject);
var
  Idx,Cnt:Integer;
begin
  inherited;
  if cdsDtl.Active=False then Exit;
  cdsDtl.CheckBrowseMode;
  View1.ApplyDataSetFilterandOrder;
  cdsDtl.First;
  Cnt := cdsDtl.RecordCount;
  for Idx := 1 to Cnt do begin
    SampleData(cdsDtl,'序号',LeftWith0(Idx,4));
    cdsDtl.CheckBrowseMode;
    cdsDtl.Next;
  end;
  cdsDtl.First;
end;

procedure TFrmFLJHEdt.View1CellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,WXCC:string;
begin                 //实际进仓数量,实际出仓数量
  inherited;
  //工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
  GX   := '';  //GetSS(cdsDtl,'工序');
  DDH  := GetSS(cdsMain,'订单号');
  GCJC := GetSS(cdsDtl,'供应商');
  CPMC := GetSS(cdsDtl,'产品名称');
  CPGG := GetSS(cdsDtl,'产品规格');
  MF   := '';//GetSS(cdsDtl,'门幅');
  YS   := GetSS(cdsDtl,'颜色');
  BZ   := ''; //GetSS(cdsDtl,'备注');
  WXCC := GetSS(cdsDtl,'外型尺寸');
  if SameText('实际进仓数量',ACellViewInfo.Item.DataBinding.FilterFieldName)=True then begin
    OpenJCSMx('辅料',GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,WXCC);  //打开进仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
  end;
  if SameText('实际出仓数量',ACellViewInfo.Item.DataBinding.FilterFieldName)=True then begin
    OpenCCSMx('辅料',GX,DDH,GCJC,CPMC,CPGG,MF,YS,BZ,WXCC);  //打开进仓数明细  //产品类型,工序,订单号,工厂简称,产品名称,产品规格,门幅,颜色,外型尺寸
  end;
end;

procedure TFrmFLJHEdt.View1CPMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
//  inherited;
  SelectMaterial(cdsDtl);
//  SelProduct(cdsDtl,True);
end;

procedure TFrmFLJHEdt.View1GYSPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  khJC:string;
begin
  inherited;
  khJC := MySelClient('客户简称',2);
  SampleData(cdsDtl,'供应商',khJC);
end;

procedure TFrmFLJHEdt.View1XHHeaderClick(Sender: TObject);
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

procedure PushToFLCGHT(sOpenNo:string);  //下推至辅料采购合同
var
  jhM,jhMx,htM,htMx:TADOQuery;
  GCList,HthList:TStrings;
  sGC,DDH,NewHth:string;
  Idx,Jdx,vSL:Integer;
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
    jhM.SQL.Text := 'Select * From 辅料计划主表 Where 计划号='+addYH(sOpenNo);
    jhMx.SQL.Text := 'Select * From 辅料计划明细 Where 计划号='+addYH(sOpenNo)+' Order By 序号 ';

    jhM.Open;
    jhMx.Open;
    jhMx.First;
    while not jhMx.Eof do begin
      sGC := GetSS(jhMx,'供应商');
      if GCList.IndexOf(sGC)=-1 then GCList.Add(sGC);
      jhMx.Next;
    end;
    jhMx.First;

    DDH := GetSS(jhM,'订单号');
    for Idx:=0 to GCList.Count - 1 do begin
      sGC := GCList.Strings[Idx];
      jhMx.Filtered := False;
      jhMx.Filter := '供应商='+addYH(sGC);
      jhMx.Filtered := True;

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
      SampleData(htM,'合同号',NewHth);
      SampleData(htM,'日期',Now,True);
      SampleData(htM,'合同类型','辅料');
      SampleData(htM,'订单号',DDH);
      SampleData(htM,'签订地点','绍兴');
      SampleData(htM,'供方简称',sGC);
      //.........
      SampleData(htM,'需方简称',GetDefaGsInfo('简称'));
      SampleData(htM,'需方名称',GetDefaGsInfo('中文名称'));
      SampleData(htM,'部门编号',PbmBh);
      SampleData(htM,'部门名称',Pbmmc);
      SampleData(htM,'业务员编号',PuserId);
      SampleData(htM,'业务员名称',PuserName);
      if htM.State in [dsInsert,dsEdit] then htM.Post;

      Jdx := 0 ;
      jhMx.First;
      while not jhMx.Eof do begin
        inc(Jdx);
        SampleData(jhMx,'采购合同号',NewHth);
        htMx.Append;
        CopyRecord(jhMx,htMx);
        SampleData(htMx,'合同号',NewHth);
        SampleData(htMx,'序号',LeftWith0(Jdx,4));
        SampleData(htMx,'计价方式','按数量');
        SampleData(htMx,'数量单位','米');
        vSL:=Ceil(GetFF(jhMx,'下单总数量'));   //向上取整
        SampleData(htMx,'数量',vSL,0);
        SampleData(htMx,'含税单价',jhMx,'含税单价');
        SampleData(htMx,'含税金额','数量','含税单价',2,'*');
        if htMx.State in [dsInsert,dsEdit] then htMx.Post;
        if jhMx.State in [dsInsert,dsEdit] then jhMx.Post;
        jhMx.Next;
      end;
    end;
    MessageWarning('温馨提示:已经生成如下辅料采购合同:'+#13+ ListToString(HthList,';'));
  finally
    HthList.Free;
    GCList.Free;
    jhM.Free;
    jhMx.Free;
    htM.Free;
    htMx.Free;
  end;   
end;

end.
