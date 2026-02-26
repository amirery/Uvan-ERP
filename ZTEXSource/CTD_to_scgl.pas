unit CTD_to_scgl;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,Dialogs, Base_Frm, ExtCtrls, cxDBEdit,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit, Buttons, StdCtrls, AutoPnl, cxStyles,
  cxCustomData, cxGraphics,cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, ADODB,
  cxCurrencyEdit, cxGridExportLink, Menus, TypePublic, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxCalendar, DateUtils, cxGroupBox, cxCheckGroup, Math,
  cxDropDownEdit, cxCheckBox, cxImage, cxBlobEdit, Clipbrd;

type
  TFrmCTDtoscgl = class(TFrmBase)
    pnlTop: TAutoPanel;
    lbl1: TLabel;
    btnSeeBtn: TBitBtn;
    btnExportBtn: TBitBtn;
    btnExitBtn: TBitBtn;
    btnBtn: TBitBtn;
    DDHBox: TcxButtonEdit;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBBandedTableView;
    cdsSCGL: TADOQuery;
    dsSCGL: TDataSource;
    msgPnl: TAutoPanel;
    lblMsg: TLabel;
    View1DDH: TcxGridDBBandedColumn;
    View1CPMC: TcxGridDBBandedColumn;
    View1Color: TcxGridDBBandedColumn;
    View1MF: TcxGridDBBandedColumn;
    View1KZ: TcxGridDBBandedColumn;
    View1HXZWMC: TcxGridDBBandedColumn;
    View1CPGG: TcxGridDBBandedColumn;
    View1CPBH: TcxGridDBBandedColumn;
    View1KHCPBH: TcxGridDBBandedColumn;
    View1SL: TcxGridDBBandedColumn;
    View1ID: TcxGridDBBandedColumn;
    LoadTimer: TTimer;
    pm1: TPopupMenu;
    mnuBatch: TMenuItem;
    N1: TMenuItem;
    mnuWhHzs: TMenuItem;
    View1MBYS: TcxGridDBBandedColumn;
    View1PJYS: TcxGridDBBandedColumn;
    View1DKYS: TcxGridDBBandedColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1XPQS: TcxGridDBBandedColumn;
    View1KS: TcxGridDBBandedColumn;
    View1QR: TcxGridDBBandedColumn;
    View1XH: TcxGridDBBandedColumn;
    View1ZWMC: TcxGridDBBandedColumn;
    View1XPDH: TcxGridDBBandedColumn;
    View1XPJHS: TcxGridDBBandedColumn;
    View1XPSXRQ: TcxGridDBBandedColumn;
    View1XPWCS: TcxGridDBBandedColumn;
    View1XPCPS: TcxGridDBBandedColumn;
    View1XPRKS: TcxGridDBBandedColumn;
    View1XPCKS: TcxGridDBBandedColumn;
    View1FCPDS: TcxGridDBBandedColumn;
    View1FCWCS: TcxGridDBBandedColumn;
    View1XPKC: TcxGridDBBandedColumn;
    cxStyleCK1: TcxStyleRepository;
    cxStyleCP: TcxStyle;
    cxStyleSC: TcxStyle;
    cxStyleXP: TcxStyle;
    cxStyleCK: TcxStyle;
    cxStyleFC: TcxStyle;
    View1FCWWC: TcxGridDBBandedColumn;
    BtnAutoPD: TBitBtn;
    Label1: TLabel;
    PBRQBox: TcxDateEdit;
    FreshBKTimer: TTimer;
    View1FRpds: TcxGridDBBandedColumn;
    View1FRwcs: TcxGridDBBandedColumn;
    View1FRcps: TcxGridDBBandedColumn;
    View1FRwwcs: TcxGridDBBandedColumn;
    View1JYwcs: TcxGridDBBandedColumn;
    View1JYcps: TcxGridDBBandedColumn;
    View1PKpds: TcxGridDBBandedColumn;
    View1PKwcs: TcxGridDBBandedColumn;
    View1PKcps: TcxGridDBBandedColumn;
    View1PKwwcs: TcxGridDBBandedColumn;
    View1XPjrxz: TcxGridDBBandedColumn;
    View1XPjrPD: TcxGridDBBandedColumn;
    View1FRjrxz: TcxGridDBBandedColumn;
    View1FRjrpd: TcxGridDBBandedColumn;
    View1FCjrxz: TcxGridDBBandedColumn;
    View1FCjrpd: TcxGridDBBandedColumn;
    View1PKjrxz: TcxGridDBBandedColumn;
    View1PKjrpd: TcxGridDBBandedColumn;
    View1XPPDS: TcxGridDBBandedColumn;
    cxChk1: TcxCheckBox;
    cxChk2: TcxCheckBox;
    cxChk3: TcxCheckBox;
    cxChk4: TcxCheckBox;
    cxChk5: TcxCheckBox;
    cxChk6: TcxCheckBox;
    BtnWeekJH: TBitBtn;
    BtnViewMX: TBitBtn;
    View1CJPDS: TcxGridDBBandedColumn;
    View1CJWCS: TcxGridDBBandedColumn;
    View1CJCPS: TcxGridDBBandedColumn;
    View1CJWWC: TcxGridDBBandedColumn;
    View1CJJRXZ: TcxGridDBBandedColumn;
    View1CJJRPDS: TcxGridDBBandedColumn;
    cxChk7: TcxCheckBox;
    LblFld: TLabel;
    N2: TMenuItem;
    MnuCLear: TMenuItem;
    View1PKCHS: TcxGridDBBandedColumn;
    View1PKWCHS: TcxGridDBBandedColumn;
    View1ZZM: TcxGridDBBandedColumn;
    View1XPJHWCRQ: TcxGridDBBandedColumn;
    View1SJS: TcxGridDBBandedColumn;
    View1SJCPS: TcxGridDBBandedColumn;
    View1PKsmrk: TcxGridDBBandedColumn;
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure View1InitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure View1CJGJHeaderClick(Sender: TObject);
    procedure DDHBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure btnSeeBtnClick(Sender: TObject);
    procedure btnExportBtnClick(Sender: TObject);
    procedure btnBtnClick(Sender: TObject);
    procedure btnExitBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1CPZSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure LoadTimerTimer(Sender: TObject);
    procedure cdsSCGLAfterEdit(DataSet: TDataSet);
    procedure mnuBatchClick(Sender: TObject);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure pm1Popup(Sender: TObject);
    procedure lblMsgDblClick(Sender: TObject);
    procedure View1CustomDrawFooterCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure View1XPSXRQPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XPSXRQPropertiesCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnAutoPDClick(Sender: TObject);
    procedure PBRQBoxPropertiesCloseUp(Sender: TObject);
    procedure cxBKGrpMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FreshBKTimerTimer(Sender: TObject);
    procedure View1XPjrPDPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1XPjrxzPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxChk1Click(Sender: TObject);
    procedure BtnWeekJHClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure BtnViewMXClick(Sender: TObject);
    procedure View1FRjrpdHeaderClick(Sender: TObject);
    procedure MnuCLearClick(Sender: TObject);
    procedure View1ZZMPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FDisWH:Boolean;    //中止维护
    FCurCellField:string;
    ssCtrlisDown:Boolean;
    ssShiftisDown:Boolean;
    FCurDate:TDateTime;

    procedure SetCurCellField(Value:string);
    procedure ShowLblMsg(initNum:Integer=-1);   //显示等待标签
    procedure BatchFillData(WrtFld:string);  //批量填写数据
    function GetMultiSumValue(ColKdx:Integer;Fld:string):string;    //获取多选行的求和值
    procedure ShowHideColorFld(GsLX:string);  //显示隐藏颜色字段

    procedure UpdateXPJHSXRQ(CellFld:string;vID:Integer;toDate:TDateTime);  //更新绣花片计划上线日期

    procedure LoadLastGridBand(toBands:string='');  //加装上次表格的板块

    procedure SetDayColumn;  //设置今日的列的下拉项和事件

    procedure UPDateDayData(LDuuid,LDid,CurField,sValue:string);  //更新今天排单的数据
    procedure reFreshLDuuidPDS(sTbl,CurPDFld,LDuuid:string;PDDate:TDateTime);  //重新刷新总排单数

    procedure reOpenMainDt;  //重新打开主表来刷新数据

    function GetcxChkedVaule():string;  //获取检查项
    procedure ApplyGridByChkState(Chk:TcxCheckBox);  //隐藏或显示表格列
  public
    { Public declarations }
    procedure OpenData;    //打开数据
    procedure LoadLastDDHData;   //打开最后一次打开的订单号数据

    property CurCellField:string read FCurCellField write SetCurCellField;
  end;

var
  FrmCTDtoscgl: TFrmCTDtoscgl;

procedure OpenCTDtoscgl(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit);  //打开单据
function GetScglEditType(edtFld:string;defType:string=''):string;   //根据生产管理编辑字段返回编辑类型

implementation

uses Sv_Data, Values, MyPublic, CTDmx_Prt, Sel_PdtRptType, GjPlanEdt, CTD_ScglViewMx,
     Sel_Tbl, SelGxDept, Sel_DDH, SC_RK_CX,CTDmx_XPRK, CTD_to_FRWeekPlan;

{$R *.dfm}

procedure OpenCTDtoscgl(sOpenNo: String; ALinkTbl: TDataSet = Nil; aBllState: TBllState = btEdit);  //打开单据
begin
  FrmCTDtoscgl:=TFrmCTDtoscgl.Create(Application.MainForm);
  FrmCTDtoscgl.DDHBox.Text:=sOpenNo;
  ShowMdiForm(FrmCTDtoscgl);
end;

{ TFrmCTDtoExcel }

function CanEditGJPrice: Boolean;  //是否允许编辑工价
var
  alEdt:Boolean;
begin
  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;   //是否允许编辑工价
  Result := alEdt;
end;

function AllowVisPrice:Boolean;       //是否允许查看工价
var
  vis:Boolean;
begin
  Vis := (Pos(UpperCase('AllowSeePrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;  //是否允许查看工价
  Result := vis;
end;

function AllowEdtPrice:Boolean;       //是否允许编辑工价
var
  alEdt:Boolean;
begin
  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
          or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
          or isAdmin or isManager;   //是否允许编辑工价
  Result := alEdt;
end;

procedure TFrmCTDtoscgl.BatchFillData(WrtFld: string);  //批量填写数据
var
  Svv,sTbl,TblFld,sLx,LDuuid:string;
  Mark:TBookmark;
  Clm:TcxGridDBBandedColumn;
  TFld:TField;
  Kdx,Idx,KdxID,vID,Cnt:Integer;
begin
  sTbl:=GetPDTable(WrtFld,sLX);
  if Pos('小组',WrtFld)>0 then TblFld:='小组'
  Else if Pos('排单数',WrtFld)>0 then TblFld:='排单数'
  else begin
    MessageError('错误!批量填写的对象仅限"小组/排单数",其他不支持');
    Exit;
  end;
  Clm:= View1.GetColumnByFieldName(WrtFld);
  if Clm=nil then begin
    MessageError(Format('错误:View1未发现字段列"%s"',[WrtFld]));
    Exit;
  end;
  if Clm.Options.Editing=False then begin
    MessageWarning(Format('温馨提示:列"%s"目前是只读的,不允许批量填写数据!',[WrtFld]));
    Exit;
  end;
  TFld:=cdsSCGL.FindField(WrtFld);
  if TFld=nil then begin
    MessageError(Format('错误:cdsSCGL未发现字段列"%s"',[WrtFld]));
    Exit;
  end;
  Kdx:=Clm.Index;
  Svv:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    Svv:=VarToStr(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if Svv>'' then Break;
  end;
  if InputQuery('请输入要批量填写的值',WrtFld+':',Svv)=False then Exit;
  Mark:=cdsSCGL.GetBookmark;
  View1.BeginUpdate;
  try
    msgPnl.ShowPnlCenter();
    if View1.Controller.SelectedRowCount<=1 then begin    //未多选记录时,批量填写全部记录
      Cnt:=cdsSCGL.RecordCount+1;
      lblMsg.Caption:=IntToStr(Cnt);
      cdsSCGL.First;
      while not cdsSCGL.Eof do begin
        LDuuid:=GetSS(cdsSCGL,'LDuuid');
        case TFld.DataType of
          ftFloat,ftCurrency,ftBCD:
            begin
              Svv:=FloatToStr(StrToFloatDef(Svv,0));
              Sv_Data.SampleData(cdsSCGL,WrtFld,StrToFloatDef(Svv,0),4);
            end;
          ftSmallint, ftInteger:
            begin
              Svv:=IntToStr(StrToIntDef(Svv,0));
              Sv_Data.SampleData(cdsSCGL,WrtFld,StrToIntDef(Svv,0));
            end
          else begin
            Sv_Data.SampleData(cdsSCGL,WrtFld,Svv);
          end;
        end;
        DSQL.Text:=Format('UPDATE %s SET %s=''%s'' WHERE LDuuid=''%s''',[sTbl,TblFld,Svv,LDuuid]);
        RunSQL(DSQL);
        if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
        Dec(Cnt);
        lblMsg.Caption:=IntToStr(Cnt);
        lblMsg.Update;
        cdsSCGL.Next;
      end;
    end else begin
      KdxID:=View1.GetItemIndex('ID');
      if KdxID<>-1 then begin
        Cnt:=View1.Controller.SelectedRowCount+1;
        lblMsg.Caption:=IntToStr(Cnt);
        for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
          vID:=toI(View1.Controller.SelectedRows[Idx].Values[KdxID]);
          if cdsSCGL.Locate('ID',vID,[])=True then begin
            case TFld.DataType of
              ftFloat,ftCurrency,ftBCD:Sv_Data.SampleData(cdsSCGL,WrtFld,StrToFloatDef(Svv,0),4);
              ftSmallint, ftInteger:Sv_Data.SampleData(cdsSCGL,WrtFld,StrToIntDef(Svv,0));
              else Sv_Data.SampleData(cdsSCGL,WrtFld,Svv);
            end;
            LDuuid:=GetSS(cdsSCGL,'LDuuid');
            DSQL.Text:=Format('UPDATE %s SET %s=''%s'' WHERE LDuuid=''%s''',[sTbl,TblFld,Svv,LDuuid]);
            RunSQL(DSQL);
            if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
          end else begin
            MessageError(Format('未发现可修改记录ID:%d.',[vID]));
          end;
          Dec(Cnt);
          lblMsg.Caption:=IntToStr(Cnt);
          lblMsg.Update;
        end;
      end;
    end;
    if cdsSCGL.BookmarkValid(Mark) and (cdsSCGL.RecordCount>0) then begin
      cdsSCGL.GotoBookmark(Mark);
    end else begin
      cdsSCGL.First;
    end;
    lblMsg.Caption:='OK';
  finally
    View1.EndUpdate;
    msgPnl.HidePnl();
  end;
end;

procedure TFrmCTDtoscgl.btnBtnClick(Sender: TObject);
begin
  inherited;
  SelPdtRptType;  //选择生产报表类型
end;

procedure TFrmCTDtoscgl.btnExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmCTDtoscgl.btnExportBtnClick(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmCTDtoscgl.btnSeeBtnClick(Sender: TObject);
begin
  inherited;
  try
    msgPnl.ShowPnlCenter();
    OpenData;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoscgl.BtnViewMXClick(Sender: TObject);
var
  sEditType:string;
begin
  sEditType:=GetScglEditType(CurCellField,'绣片排单');   //根据生产管理编辑字段返回编辑类型
  if sEditType='' then begin
    sEditType:='绣片排单';
  end;
  ViewScglMxData(sEditType,CurCellField,DDHBox.Text,PBRQBox.Date);  //查询编辑类型的日报明细
end;

procedure TFrmCTDtoscgl.BtnWeekJHClick(Sender: TObject);
begin
  inherited;
  OpenAsMDIForm(TFrmCtdFrWKPlan,FrmCtdFrWKPlan,Self);
end;

procedure TFrmCTDtoscgl.cdsSCGLAfterEdit(DataSet: TDataSet);
begin
  inherited;
  if Pos(' (*)',Caption)=0 then Caption := Caption + ' (*)';
end;

procedure TFrmCTDtoscgl.cxBKGrpMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Button=mbLeft then begin
    
  end;
end;

procedure TFrmCTDtoscgl.cxChk1Click(Sender: TObject);
var
  sValue:string;
  Chk:TcxCheckBox;
begin
  inherited;
  Chk:=Sender As TcxCheckBox;
  ApplyGridByChkState(Chk);  //隐藏或显示表格列

  sValue:=GetcxChkedVaule();  //获取检查项
  Set_Prop(Format('排单显示板块-%s',[PuserName]),sValue);
end;

procedure TFrmCTDtoscgl.DDHBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then begin
    try
      msgPnl.ShowPnlCenter();
      ShowLblMsg(0);  //显示等待标签并初始
      OpenData;
    finally
      msgPnl.HidePnl;
    end;
  end;
end;

procedure TFrmCTDtoscgl.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  if AButtonIndex=0 then begin
    DDH := SelDDH(True,'订单号',True);      //允许多选
    if DDH='' then Exit;
    DDHBox.Text := DDH;
  end else begin
    DDHBox.Text:='';
  end;
  try
    msgPnl.ShowPnlCenter();
    ShowLblMsg(0);  //显示等待标签并初始
    OpenData;
  finally
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoscgl.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
end;

procedure TFrmCTDtoscgl.FormCreate(Sender: TObject);
begin
  inherited;
  FCurDate:=Trunc(GetSrvDate);
  PBRQBox.Date:=FCurDate;
  BtnWeekJH.Enabled:=HasRight('AllowEditFRwkJH'); 
end;

procedure TFrmCTDtoscgl.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  ssCtrlisDown := ssCtrl in Shift;
  ssShiftisDown := ssShift in Shift;
  if ssCtrlisDown and ((Key=Word('s')) or (Key=Word('S'))) then begin  //如果按下了 Ctrl+S 保存键
    if cdsSCGL.Active and (cdsSCGL.State in [dsInsert,dsEdit]) then cdsSCGL.Post;
  end;
end;

procedure TFrmCTDtoscgl.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  oldValue,thisValue:string;
  alEdt:Boolean;
begin
  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
        or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
        or isAdmin or isManager;   //是否允许编辑工价
        
  if (Key=VK_RETURN) and (alEdt=True) and (CurCellField<>'') then Begin    //Ctrl+Enter或Shift+Enter批量填写数据
    if ssCtrlisDown Or ssShiftisDown then begin
      View1.BeginUpdate;
      try
        msgPnl.ShowPnlCenter;
        if ssCtrlisDown then begin     //仅更新0值
          if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
          oldValue := GetSS(cdsSCGL,CurCellField);
          while not cdsSCGL.Eof do begin
            thisValue := GetSS(cdsSCGL,CurCellField);
            if (thisValue='') or (StrToFloatDef(thisValue,0)=0) then begin
              if (thisValue<>oldValue) and (oldValue<>'') then begin
                sv_Data.SampleData(cdsSCGL,CurCellField,oldValue);
                if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
              end;
            end else begin
              oldValue := thisValue;
            end;
            cdsSCGL.Next;
          end;
        end;

        if ssShiftisDown then  begin   //强制全部更新
          if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
          oldValue := GetSS(cdsSCGL,CurCellField);
          while not cdsSCGL.Eof do begin
            sv_Data.SampleData(cdsSCGL,CurCellField,oldValue);
            if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
            cdsSCGL.Next;
          end;
        end;
      finally
        View1.EndUpdate;
        msgPnl.HidePnl;
      end;
    end;
  End;

  if (Key=VK_UP) or (Key=VK_DOWN) then begin  //如果按下的是向上或向下箭头
    Keybd_event(VK_F2, 0, 0, 0);    //模拟按下 F2 键，立即进入编辑状态
  end;

  ssCtrlisDown := False;
  ssShiftisDown := False;
end;

procedure TFrmCTDtoscgl.FreshBKTimerTimer(Sender: TObject);
var
  sValue:string;
begin
  inherited;
  FreshBKTimer.Enabled:=False;
  sValue:=GetcxChkedVaule();  //获取检查项
  Set_Prop(Format('排单显示板块-%s',[PuserName]),sValue);
  LoadLastGridBand(sValue);  //加装上次表格的板块
end;

function TFrmCTDtoscgl.GetcxChkedVaule: string; //获取检查项
var
  Idx:Integer;
  sValue,sChk:string;
  Cmp:TComponent;
  Chk:TcxCheckBox;
begin
  sValue:='';
  for Idx:=1 to 99 do begin
    sChk:=Format('cxChk%d',[Idx]);
    Cmp:=Self.FindComponent(sChk);
    if Cmp=nil then Break;
    if not (Cmp is TcxCheckBox) then Continue;
    Chk:=Cmp as TcxCheckBox;
    if Chk.Checked then begin
      if sValue>'' then sValue:=sValue+',';
      sValue:=sValue+Chk.Caption;
    end;
  end;
  Result:=sValue;
end;

procedure TFrmCTDtoscgl.LoadLastGridBand(toBands:string='');    //加装上次表格的板块
var
  Idx:Integer;
  sChk,sCap:string;
  Cmp:TComponent;
  Chk:TcxCheckBox;
begin
  if toBands='' then begin
    toBands:=Get_Prop(Format('排单显示板块-%s',[PuserName]));
  end;
  if toBands='' then toBands:='绣片,入库,缝纫,防尘,检验,包装';
  SetStrToList(toBands,DList,',');
  for Idx:=1 to 99 do begin
    sChk:=Format('cxChk%d',[Idx]);
    Cmp:=Self.FindComponent(sChk);
    if Cmp=nil then Break;
    if not (Cmp is TcxCheckBox) then Continue;
    Chk:=Cmp as TcxCheckBox;
    sCap:=Chk.Caption;
    Chk.Checked:=DList.IndexOf(sCap)<>-1;
    ApplyGridByChkState(Chk);  //隐藏或显示表格列
  end;
end;


procedure TFrmCTDtoscgl.ApplyGridByChkState(Chk:TcxCheckBox);  //隐藏或显示表格列
var
  Idx,aTag:Integer;
begin
  aTag:=Chk.Tag;
  for Idx:=0 to View1.Bands.Count-1 do begin
    if View1.Bands[Idx].Tag=aTag then begin
      View1.Bands[Idx].Visible:=Chk.Checked;
    end;
  end;
end;

function TFrmCTDtoscgl.GetMultiSumValue(ColKdx: Integer; Fld: string): string;  //获取多选行的求和值
var
  Idx,Cnt:Integer;
  vSum:Double;
  rsSum:string;
begin
  Cnt:=View1.Controller.SelectedRowCount;
  if Fld='订单号' then begin
    rsSum:=Format('共选 %d 行',[Cnt]);
    result:=rsSum;
    Exit;
  end;
  vSum:=0;
  for Idx := 0 to View1.Controller.SelectedRowCount-1 do begin
    vSum:=vSum+VartoFloat(View1.Controller.SelectedRows[Idx].Values[ColKdx]);
  end;
  vSum:=RoundFloat(vSum,2);
  rsSum:=FloatToStr(vSum);
  Result:=rsSum;
end;

function GetColumnWidth(sCaption:string):Integer;  //计算列的宽度
var
  vWid,addWid:Integer;
  BaseStr:string;
begin
  BaseStr := '四个汉字';
  vWid:=60;
  if Length(sCaption)>Length(BaseStr) then Begin
    addWid := (Length(sCaption)-Length(BaseStr))*5;   //超出的汉字，每字占位5
    vWid := vWid + addWid;
  End;
  Result := vWid;
end;

procedure TFrmCTDtoscgl.lblMsgDblClick(Sender: TObject);
begin
  inherited;
  FDisWH:=True;
end;

procedure TFrmCTDtoscgl.LoadLastDDHData;   //打开最后一次打开的订单号数据
var
  DDH:string;
begin
  if DDHBox.Text>'' then DDH:=DDHBox.Text
  else DDH := GetINI('传递单排单','最后订单号','');
  if DDH='' then DDH := GetINI('传递单输出','最后订单号','');
  if DDH='' then Exit;
  DDHBox.Text := DDH;
  OpenData;  //打开数据
end;

procedure TFrmCTDtoscgl.LoadTimerTimer(Sender: TObject);
begin
  inherited;
  LoadTimer.Enabled := False;   //打开最后一次打开的订单号数据
  LoadLastDDHData;   //打开最后一次打开的订单号数据
  LoadLastGridBand;  //加装上次表格的板块
  SetDayColumn;  //设置今日的列的下拉项和事件
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  View1.CreateDefaultFooter();
end;

procedure TFrmCTDtoscgl.mnuBatchClick(Sender: TObject);
begin
  inherited;
  if CurCellField='' then begin
    MessageError('CurCellField为空,不可编辑!');
    Exit;
  end;
  BatchFillData(CurCellField);  //批量填写数据
end;

procedure TFrmCTDtoscgl.MnuCLearClick(Sender: TObject);
begin
  inherited;
  if MessageYesCancel('确认要清除存储的表格格式吗?')<>MrYes then Exit;
  View1.ClearViewFromDB(SvData.ADOC,PuserName);
  MessageConfirmation('温馨提示:请关闭当前窗口再重新打开.');
end;

procedure TFrmCTDtoscgl.OpenData;  //打开数据
var
  DDH,TranSQL,TranSQLB,GsLX:string;
  Idx:Integer;
begin
  DDH := Trim(DDHBox.Text);   //如果订单号为空,默认显示所的工厂未完成的订单
  if DDH='' then DDH:='所有订单';

  FCurDate:=PBRQBox.Date;
  if YearOf(FCurDate)<1901 then FCurDate:=GetSrvDate;

  DDH:=StringReplace(DDH,';',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'"',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'''',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'，',',',[rfReplaceAll]);
  DDH:=StringReplace(DDH,'；',',',[rfReplaceAll]);

  GList.Clear;
  SetStrToList(DDH,GList,',');
  if GList.Count=0 then Exit;

  msgPnl.ShowPnlCenter('正在打开数据中,请稍候......');
  try
    if cdsSCGL.Active and (cdsSCGL.State in [dsInsert,dsEdit]) then cdsSCGL.Post;
    if DDH='所有订单' then SetINI('传递单排单','最后订单号','','')
    eLse SetINI('传递单排单','最后订单号',DDH,'');

    if FldValueExist('生产传递单','订单号',DDH)=True then Begin
      TranSQL := 'A.订单号='+AddYH(DDH);
    End else begin
      TranSQL:='';
      for Idx:=0 to GList.Count-1 do begin
        DDH:=GList[Idx];
        DDH:=StringReplace(DDH,'?','',[rfReplaceAll]);
        if FldValueExist('生产传递单','订单号',DDH)=True then Begin
          if TranSQL>'' then TranSQL:=TranSQL+' OR ';
          TranSQL:=TranSQL+'A.订单号='+AddYH(DDH);
        End else begin
          if TranSQL>'' then TranSQL:=TranSQL+' OR ';
          TranSQL:=TranSQL+'A.订单号 like '+AddYH('%'+DDH+'%');
        end;
      end;
      if TranSQL>'' then TranSQL:=Format('(%s)',[TranSQL]);
    end;
    TranSQLB:=StringReplace(TranSQL,'A.','',[rfReplaceAll, rfIgnoreCase]);
    FreshComboBox(GList,'生产传递单','订单号',TranSQLB);
    AddPrnTask('生产排单订单号',ListToString(GList));
    AddPrnTask('生产排单日期',FormatDatetime('yyyymmdd',FCurDate));
    GsLX:=GetFldValue('生产传递单','格式类型',TranSQLB);
    ShowHideColorFld(GsLX);  //显示隐藏颜色字段

    if cdsSCGL.Active Then cdsSCGL.Close;
    cdsSCGL.SQL.Text:='DBO.生产_排单数据 ';
    try
      msgPnl.ShowPnlCenter;
      try
        cdsSCGL.Open;
      except
        CopyTo(cdsSCGL.SQL.Text);
        ShowADOCError();
      end;
    finally
      msgPnl.HidePnl;
    end;
  finally
    msgPnl.HidePnl();
  end;
end;

procedure TFrmCTDtoscgl.PBRQBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  FCurDate:=PBRQBox.Date;
  OpenData;
end;

procedure TFrmCTDtoscgl.pm1Popup(Sender: TObject);
begin
  inherited;
  mnuWhHzs.Enabled:=IsAdmin;
end;


procedure TFrmCTDtoscgl.reOpenMainDt;
var
  mID:Integer;
begin
  mID:=GetII(cdsSCGL,'ID');
  cdsSCGL.DisableControls;
  try
    try
      if cdsSCGL.Active then cdsSCGL.Close;
      cdsSCGL.Open;
      if mID>0 then begin
        if cdsSCGL.Locate('ID',mID,[])=False then cdsSCGL.First;
      end;
    except on E: Exception do
      ShowADOCError(E.Message);
    end;
  finally
    cdsSCGL.EnableControls;
  end;
end;

procedure TFrmCTDtoscgl.ShowHideColorFld(GsLX: string);    //显示隐藏颜色字段
Const
  YsFlds: Array[0..3] Of String = ('颜色', '面布颜色', '拼接颜色', '大扣颜色');
var
  ShowFlds,ysFld:string;
  Idx:Integer;
  clVis:Boolean;
  Colm:TcxGridDBBandedColumn;
begin
  ShowFlds:=GetFldValue('F_传递单格式类型','显示字段','序号='+addYH(GsLX));
  if ShowFlds='' then ShowFlds:='颜色';
  ShowFlds:=','+ShowFlds+',';
  for Idx:=Low(ysFlds) to High(YsFlds) do begin
    ysFld:=YsFlds[Idx];
    clVis:=MyPos(ysFld,ShowFlds,',')>0;
    Colm:=View1.GetColumnByFieldName(ysFld);
    if Assigned(Colm) then Colm.Visible:=clVis;
  end;
end;

procedure TFrmCTDtoscgl.ShowLblMsg(initNum: Integer);
var
  vSec:Integer;
begin
  if initNum=0 then begin
    lblMsg.Tag := GetTickCount;
  end;
  vSec := Trunc((Integer(GetTickCount) - lblMsg.Tag)/100);
  lblMsg.Caption := IntToStr(vSec);
  lblMsg.Update;
end;

function GetScglEditType(edtFld:string;defType:string=''):string;   //根据生产管理编辑字段返回编辑类型
var
  sEditType:string;
begin
  if edtFld='' then edtFld:='绣片排单数';
  sEditType:='';
  if edtFld='' then raise Exception.Create('被编辑的字段为空');
  if MyPos(edtFld,'绣片完成数,绣片次品数,绣片缺数')>0 then begin
    sEditType:='绣片完成';
  end else
  if SameText('绣片排单数',edtFld)=True then begin
    sEditType:='绣片排单';
  end else
  if SameText('绣片生产入库片数',edtFld)=True then begin
    sEditType:='绣片生产入库';
  end else
  if SameText('绣片生产出库片数',edtFld)=True then begin
    sEditType:='绣片生产出库';
  end else
  if SameText('绣片入库数',edtFld)=True then begin
    sEditType:='绣片入库';
  end else
  if SameText('绣片出库数',edtFld)=True then begin
    sEditType:='绣片出库';
  end else
  if SameText('防尘袋排单数',edtFld)=True then begin
    sEditType:='防尘排单';
  end else
  if SameText('防尘袋完成数',edtFld)=True then begin
    sEditType:='防尘完成';
  end else
  if SameText('裁剪排单数',edtFld)=True then begin
    sEditType:='裁剪排单';
  end else
  if MyPos(edtFld,'裁剪完成数,裁剪次品数')>0 then begin
    sEditType:='裁剪完成';
  end else
  if SameText('缝纫排单数',edtFld)=True then begin
    sEditType:='缝纫排单';
  end else
  if SameText('缝纫完成数',edtFld)=True then begin
    sEditType:='缝纫完成';
  end else
  if SameText('首检完成数',edtFld)=True then begin
    sEditType:='首检完成';
  end else
  if SameText('检验完成数',edtFld)=True then begin
    sEditType:='检验完成';
  end else
  if SameText('包装排单数',edtFld)=True then begin
    sEditType:='包装排单';
  end else
  if SameText('包装完成数',edtFld)=True then begin
    sEditType:='包装完成';
  end else
  if SameText('包装出货数',edtFld)=True then begin
    sEditType:='包装出货';
  end;
  if sEditType='' then sEditType:=defType;
  Result:=sEditType;
end;


procedure TFrmCTDtoscgl.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  edtFld,sEditType,sDDH,sLZM:string;
begin
  if cdsSCGL.Active=False then Exit;
  inherited;
  if Assigned(ACellViewInfo)=False then Exit;
  edtFld := ACellViewInfo.Item.DataBinding.FilterFieldName ;
  if edtFld='' then raise Exception.Create('被编辑的字段为空');

  if SameText('扫码入库数量',edtFld)=True then begin
    sDDH:=GetSS(cdsSCGL,'订单号');
    sLZM:=GetSS(cdsSCGL,'流转码');
    OpenSCRKCX(sDDH,sLZM,'',CurSrvArea='柬埔寨');  //打开生产扫码入库查询
  end else begin
    sEditType:=GetScglEditType(edtFld);   //根据生产管理编辑字段返回编辑类型
    if sEditType='' then Exit;
    EdtCtdmxXPRk(cdsSCGL,sEditType);   //根据编辑类型编辑数据
  end;
end;

procedure TFrmCTDtoscgl.View1CJGJHeaderClick(Sender: TObject);
var
  thisFld,oldValue,thisValue:string;
  alEdt:Boolean;
begin
  inherited;
  thisFld := (Sender as TcxGridDBBandedColumn).DataBinding.FieldName;
  if Pos('工价',thisFld)=0 then Exit;

  alEdt := (Pos(UpperCase('AllowEditPrtPrice'),UpperCase(PMenu) )>0)
        or (Pos(UpperCase('allmenu'),UpperCase(PMenu))>0)
        or isAdmin or isManager;   //是否允许编辑工价
  if alEdt=False then Exit;
  
  if MessageYesCancel('确实要批量修改工价吗？')<>mrYes then Exit;

  View1.BeginUpdate;
  try
    msgPnl.ShowPnlCenter;
    ShowLblMsg(0);  //显示等待标签并初始
    cdsSCGL.First;
    oldValue := GetSS(cdsSCGL,CurCellField);
    while not cdsSCGL.Eof do begin
      ShowLblMsg();  //显示等待标签
      thisValue := GetSS(cdsSCGL,CurCellField);
      if (thisValue='') or (StrToFloatDef(thisValue,0)=0) then begin
        if (thisValue<>oldValue) and (oldValue<>'') then begin
          sv_Data.SampleData(cdsSCGL,CurCellField,oldValue);
          if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
        end;
      end else begin
        oldValue := thisValue;
      end;
      cdsSCGL.Next;
    end;
    cdsSCGL.First;
  finally
    View1.EndUpdate;
    msgPnl.HidePnl;
  end;
end;

procedure TFrmCTDtoscgl.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCTDtoscgl.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmCTDtoscgl.View1CPZSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  zsl,sl,cpsl:Double;
begin
  inherited;
  zsl := VariantAsNumber(DisplayValue);
  if zsl=0 then zsl := 1;    //默认折算率 100%

  sv_Data.SampleData(cdsSCGL,'成品折算率',zsl);
  sl := GetFF(cdsSCGL,'数量');
  cpsl := Round(sl * zsl);     //成品数量
  sv_Data.SampleData(cdsSCGL,'成品数量',cpsl);
end;

function GetRecordValue(View:TcxGridDBBandedTableView;sRec:TcxCustomGridRecord;sFld:string):Variant;
var
  Kdx:Integer;
begin
  Kdx:=View.GetItemIndex(sFld);
  if Kdx<>-1 then begin
    Result:=sRec.Values[Kdx];
  end else begin
    Result:=Null;
  end;
end;

procedure TFrmCTDtoscgl.View1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  CellFld:string;
  v1,v2:Double;
begin
  if cdsSCGL.Active=False then Exit;
  if cdsSCGL.RecordCount=0 then Exit;

  CellFld := AViewInfo.Item.DataBinding.FilterFieldName;

  if CellFld='绣片完成数' then begin
    v1:=VariantAsNumber(GetRecordValue(View1,AViewInfo.GridRecord,'绣片计划数'));
    v2:=VariantAsNumber(GetRecordValue(View1,AViewInfo.GridRecord,'绣片完成数'));
    if v2>v1 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end else
    if (v1=v2) and (v1>0) then begin
      ACanvas.Brush.Color := clLime;
      ACanvas.Font.Color := clBlack;
    end else
    if (v1>v2) and (v2>0) then begin
      ACanvas.Brush.Color := clWebOrange;
      ACanvas.Font.Color := clBlack;
    end;
  end else
  if CellFld='绣片缺数' then begin
    v1:=VariantAsNumber(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if v1>0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end else
    if v1=0 then begin
      ACanvas.Brush.Color := clLime;
      ACanvas.Font.Color := clBlack;
    end else begin
      ACanvas.Brush.Color := clGreen;
      ACanvas.Font.Color := clWhite;
    end;
  end;
  if CellFld='绣片库存' then begin
    v1:=VariantAsNumber(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if v1>0 then begin
      ACanvas.Brush.Color := clLime;    //有库存
      ACanvas.Font.Color := clBlack;
    end else
    if v1<0 then begin
      ACanvas.Brush.Color := clRed;     //出多了
      ACanvas.Font.Color := clWhite;
    end;
  end;
  if Pos('未完成数',CellFld)>0 then begin
    v1:=VariantAsNumber(AViewInfo.GridRecord.Values[AViewInfo.Item.Index]);
    if v1>0 then begin
      ACanvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end else
    if v1<0 then begin
      ACanvas.Brush.Color := clLime;
      ACanvas.Font.Color := clBlack;
    end;
  end;
end;

procedure TFrmCTDtoscgl.View1CustomDrawFooterCell(Sender: TcxGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
var
  Fld:string;
  Kdx:Integer;
begin
  inherited;
  if View1.Controller.SelectedRowCount>1 then begin
    if Assigned(AViewInfo.Column) then begin
      Kdx:=TcxGridDBBandedColumn(AViewInfo.Column).Index;
      Fld:=TcxGridDBBandedColumn(AViewInfo.Column).DataBinding.FieldName;
      AViewInfo.Text:=GetMultiSumValue(Kdx,Fld);    //获取多选行的求和值
    end;
  end;
end;

procedure TFrmCTDtoscgl.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  if cdsSCGL.RecordCount=0 then Exit;
  CurCellField:=AFocusedItem.DataBinding.FilterFieldName;
end;

procedure TFrmCTDtoscgl.View1FRjrpdHeaderClick(Sender: TObject);
begin
  inherited;
  CopyTo(Sender.ClassName);
  ShowMessage(Sender.ClassName);
end;

procedure TFrmCTDtoscgl.View1InitEdit(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
begin
  inherited;
  CurCellField := AItem.DataBinding.FilterFieldName;
end;

procedure TFrmCTDtoscgl.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  GridView: TcxGridDBBandedTableView;
  ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem;
  DisplayText: string;
  Picture: TPicture;
  cxImage: TcxImage;
  BlobField: TField;
  BlobStream: TStream;
begin
  if (Key = Ord('C')) and (ssCtrl in Shift) then
  begin
    Key := 0; // 阻止默认行为

    GridView := View1;
    ARecord := GridView.Controller.FocusedRecord;
    AItem := GridView.Controller.FocusedItem;

    if (ARecord is TcxGridDataRow) and (AItem <> nil) then
    begin
      // 检查是否是图片列
      if (AItem.Properties is TcxImageProperties) or
         (AItem.Properties is TcxBlobEditProperties) then
      begin
        // 方法1：使用临时TcxImage组件（推荐）
        try
          cxImage := TcxImage.Create(nil);
          try
            cxImage.Properties := TcxImageProperties(AItem.Properties);
            cxImage.EditValue := ARecord.Values[AItem.Index];
            
            if cxImage.Picture.Graphic <> nil then
            begin
              Clipboard.Assign(cxImage.Picture.Graphic);
            end
            else
            begin
              Clipboard.AsText := '';
            end;
          finally
            cxImage.Free;
          end;
        except
          // 如果方法1失败，使用方法2：直接访问BLOB字段
          try
            BlobField := GridView.DataController.GetItemField(AItem.Index);
            if (BlobField <> nil) and (BlobField is TBlobField) then
            begin
              BlobStream := GridView.DataController.DataSource.DataSet.CreateBlobStream(BlobField, bmRead);
              try
                if BlobStream.Size > 0 then
                begin
                  Picture := TPicture.Create;
                  try
                    Picture.Graphic.LoadFromStream(BlobStream);
                    Clipboard.Assign(Picture.Graphic);
                  finally
                    Picture.Free;
                  end;
                end
                else
                  Clipboard.AsText := '';
              finally
                BlobStream.Free;
              end;
            end;
          except
            Clipboard.AsText := '[复制失败]';
          end;
        end;
      end
      else
      begin
        // 非图片列，复制文本
        DisplayText := AItem.GetProperties.GetDisplayText(ARecord.Values[AItem.Index]);
        Clipboard.AsText := DisplayText;
      end;
    end;
  end;
end;

procedure TFrmCTDtoscgl.UpdateXPJHSXRQ(CellFld:string;vID:Integer;toDate:TDateTime);  //更新绣花片计划上线日期
var
  sDate,sSQL:string;
begin
  if YearOf(toDate)>1900 then begin
    SampleData(cdsSCGL,CellFld,toDate,True);
    sDate:=''''+FormatDateTime('yyyy-mm-dd',toDate)+'''';
  end else begin
    cdsSCGL.Edit;
    cdsSCGL.FieldByName(CellFld).Clear;
    sDate:='NULL';
  end;
  sSQL:=Format('UPDATE 生产传递单明细 SET %s=%s WHERE ID=%d',[CellFld,sDate,vID]);
  RunSQL(sSQL);
end;

procedure TFrmCTDtoscgl.View1XPjrxzPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTeam,LDuuid,LDid:string;
begin
  inherited;
  //此处代码不能删除,否则会报错
  LDuuid:=GetSS(cdsSCGL,'LDuuid');
  LDid:=IntToStr(GetII(cdsSCGL,'ID'));
  sTeam:=VarToStrDef(DisplayValue,'');
  SampleData(cdsSCGL,CurCellField,sTeam);  //写入小组数据
  UPDateDayData(LDuuid,LDid,CurCellField,sTeam);  //更新今天排单的数据
end;

procedure TFrmCTDtoscgl.View1XPjrPDPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  LDuuid,LDid:string;
  PDs:Integer;
begin
  inherited;
  //此处代码不能删除,否则会报错
  LDuuid:=GetSS(cdsSCGL,'LDuuid');
  LDid:=IntToStr(GetII(cdsSCGL,'ID'));
  PDs:=Ceil(VariantAsNumber(DisplayValue));
  SampleData(cdsSCGL,CurCellField,PDs,0);  //写入排单数据
  UPDateDayData(LDuuid,LDid,CurCellField,IntToStr(PDs));  //更新今天排单的数据
end;

procedure TFrmCTDtoscgl.View1XPSXRQPropertiesCloseUp(Sender: TObject);
var
  vID:Integer;
  toDate:TDateTime;
  aBox:TcxDateEdit;
begin
  inherited;
  if not (Sender is TcxDateEdit) then Exit;
  aBox:=Sender as TcxDateEdit;
  toDate:=aBox.Date;
  vID:=GetII(cdsSCGL,'ID');
  UpdateXPJHSXRQ(CurCellField,vID,toDate);  //更新绣花片计划上线日期
end;

procedure TFrmCTDtoscgl.View1XPSXRQPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vID:Integer;
  toDate:TDateTime;
begin
  inherited;
  vID:=GetII(cdsSCGL,'ID');
  toDate:=VarToDateTime(DisplayValue);
  UpdateXPJHSXRQ(CurCellField,vID,toDate);  //更新绣花片计划上线日期
end;

procedure TFrmCTDtoscgl.View1ZZMPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ZZM,CTDH,OptStr:string;
  Mark:TBookmark;
begin
  inherited;
  ZZM:=VarToStr(DisplayValue);
  SampleData(cdsSCGL,'追踪码',ZZM);
  
  CTDH:=GetSS(cdsSCGL,'生产传递单号');
  DSQL.Clear;
  DSQL.Text:='UPDATE 生产传递单 SET 追踪码='+addYH(ZZM)+' WHERE 生产传递单号='+addYH(CTDH);
  RunSQL(DSQL);

  OptStr:=Format('修改追踪码为:"%s","单号:%s","%s"',[ZZM,CTDH,PUserName]);
  SaveDaily(OptStr,'生产传递单','生产传递单号',CTDH);  //写入修改日志

  Mark:=cdsSCGL.GetBookmark;
  View1.BeginUpdate;
  try
    cdsSCGL.First;
    while not cdsSCGL.Eof do begin
      if GetSS(cdsSCGL,'生产传递单号')=CTDH then begin
        SampleData(cdsSCGL,'追踪码',ZZM);
      end;
      cdsSCGL.Next;
    end;
    if cdsSCGL.BookmarkValid(Mark) then cdsSCGL.GotoBookmark(Mark)
    else cdsSCGL.First;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCTDtoscgl.SetCurCellField(Value: string);
var
  sLX:string;
begin
  if FCurCellField<>Value then FCurCellField:=Value;
  BtnAutoPD.Enabled:=Pos('今日',FCurCellField)>0;
  GetPDTable(FCurCellField,sLX);
  BtnAutoPD.Caption:=sLX;
  LblFld.Caption:=Format('当前列:%s',[FCurCellField]);
end;

procedure TFrmCTDtoscgl.SetDayColumn;    //设置今日的列的下拉项和事件
var
  Idx:Integer;
  Fld:string;
  Clm:TcxGridDBBandedColumn;

  procedure SetClmEditing;   //设置列的编辑状态
  begin
    if (Pos('绣片',Fld)>0) then begin
      Clm.Options.Editing:=HasRight('AllowEditXPPD');
    end else
    if (Pos('防尘',Fld)>0) then begin
      Clm.Options.Editing:=HasRight('AllowEditFCPD');
    end else
    if (Pos('缝纫',Fld)>0) then begin
      Clm.Options.Editing:=HasRight('AllowEditFRPD');
    end else
    if (Pos('包装',Fld)>0) then begin
      Clm.Options.Editing:=HasRight('AllowEditPKPD');
    end;
  end;
begin
  FreshComboBox(DList,'F_小组','小组');
  for Idx:=0 to View1.ColumnCount-1 do begin
    Fld:=View1.Columns[Idx].DataBinding.FieldName;
    if Pos('今日',Fld)=0 then Continue;
    Clm:=View1.Columns[Idx];
    if Pos('今日小组',Fld)>0 then begin
      if Clm.PropertiesClass<>TcxComboBoxProperties then begin
        Clm.PropertiesClass:=TcxComboBoxProperties;
      end;
      TcxComboBoxProperties(Clm.Properties).Items.Assign(DList);
      Clm.Properties.OnValidate:=View1XPjrxzPropertiesValidate;
      SetClmEditing;   //设置列的编辑状态
    end;
    if Pos('今日排单数',Fld)>0 then begin
      if Clm.PropertiesClass<>TcxTextEditProperties then begin
        Clm.PropertiesClass:=TcxTextEditProperties;
      end;
      Clm.Properties.OnValidate:=View1XPjrxzPropertiesValidate;
      SetClmEditing;   //设置列的编辑状态
    end;
  end;
end;

procedure TFrmCTDtoscgl.reFreshLDuuidPDS(sTbl, CurPDFld, LDuuid: string;
  PDDate: TDateTime);    //重新刷新总排单数
var
  Qry:TADOQuery;
  allPDs:Integer;
  ZPDFld:string;    //总排单字段
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add(Format('SELECT SUM(ISNULL(排单数,0)) AS 排单数 FROM %s',[sTbl]));
    Qry.SQL.Add('WHERE LDuuid='+addYH(LDuuid));
    try
      Qry.Open;
      allPDs:=GetII(Qry,'排单数');
      ZPDFld:=StringReplace(CurPDFld,'今日','',[rfReplaceAll]);
      SampleData(cdsSCGL,ZPDFld,allPDs,0);
      if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
    except on E: Exception do
      ShowADOCError(Qry,E);
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmCTDtoscgl.UPDateDayData(LDuuid,LDid, CurField, sValue: string);   //更新今天排单的数据
var
  sTbl,sTeam,sPds,sLX:string;
  Qry:TADOQuery;
begin
  sTbl:=GetPDTable(CurField,sLX);
  if Pos('小组',CurField)>0 then begin
    sTeam:=sValue;
    sPds:=GetSS(cdsSCGL,sLX+'今日排单数');
  end else begin
    sTeam:=GetSS(cdsSCGL,sLX+'今日小组');
    sPds:=sValue;
  end;
  Qry:=CreateAdoQ(ltOptimistic);
  try
    Qry.SQL.Text:='SELECT * FROM '+sTbl;
    Qry.SQL.Add('WHERE CONVERT(VARCHAR(8),排单日期,112)='+addYH(FCurDate));
    Qry.SQL.Add('  AND LDuuid='+addYH(LDuuid));
    Qry.Open;
    while Qry.RecordCount>1 do begin
      Qry.Last;
      Qry.Delete;
    end;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'排单日期',FCurDate,True);
      SampleData(Qry,'LDuuid',LDuuid);
      SampleData(Qry,'LDid',LDid);
    end;
    SampleData(Qry,'小组',sTeam);
    SampleData(Qry,'排单数',strtointdef(sPds,0));
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
    if Pos('今日排单数',CurField)>0 then begin
      reFreshLDuuidPDS(sTbl,CurField,LDuuid,FCurDate);  //重新刷新总排单数
    end;

//    reOpenMainDt;   //重新打开主表来刷新数据
  finally
    Qry.Free;
  end;
end;

procedure TFrmCTDtoscgl.BtnAutoPDClick(Sender: TObject);
var
  gotoLDid,Jhs,hasPDs,DayPds,upCnt,PdTTL:Integer;
  sTeam,sTbl,sLX,pdFld,DayxzFld,DaypdFld:string;
  LDuuid,LDid:string;
begin
  inherited;
  if Pos('今日',CurCellField)=0 then begin
    MessageError('要排单,请先选择"今日小组"或"今日排单数"列.');
    Exit;
  end;

  upCnt:=0;
  PdTTL:=0;
  sTbl:=GetPDTable(CurCellField,sLX);

  if (sLX='绣片') and (HasRight('AllowEditXPPD')=False) then begin
    MessageError(Format('温馨提示:您没有"%s"的排单权限!,请联系管理员.',[sLX]));
    Exit;
  end else
  if (sLX='缝纫') and (HasRight('AllowEditFRPD')=False) then begin
    MessageError(Format('温馨提示:您没有"%s"的排单权限!,请联系管理员.',[sLX]));
    Exit;
  end else
  if (sLX='防尘') and (HasRight('AllowEditFCPD')=False) then begin
    MessageError(Format('温馨提示:您没有"%s"的排单权限!,请联系管理员.',[sLX]));
    Exit;
  end else
  if (sLX='包装') and (HasRight('AllowEditPKPD')=False) then begin
    MessageError(Format('温馨提示:您没有"%s"的排单权限!,请联系管理员.',[sLX]));
    Exit;
  end;

  pdFld:=Format('%s排单数',[sLX]);
  DayxzFld:=Format('%s今日小组',[sLX]);
  DaypdFld:=Format('%s今日排单数',[sLX]);
  gotoLDid:=GetII(cdsSCGL,'ID');
  cdsSCGL.First;
  while not cdsSCGL.Eof do begin
    sTeam:=GetSS(cdsSCGL,DayxzFld);
    if sTeam='' then begin
      cdsSCGL.Next;
      Continue;
    end;
    LDuuid:=GetSS(cdsSCGL,'LDuuid');
    LDid:=GetSS(cdsSCGL,'ID');
    Jhs:=GetII(cdsSCGL,'绣片计划数');
    hasPDs:=GetII(cdsSCGL,pdFld)-GetII(cdsSCGL,DaypdFld);
    DayPds:=Jhs-hasPds;
    if DayPds<0 then DayPds:=0;
    SampleData(cdsSCGL,DaypdFld,DayPds);
    if cdsSCGL.State in [dsInsert,dsEdit] then cdsSCGL.Post;
    PdTTL:=PdTTL+DayPds;
    UPDateDayData(LDuuid,LDid,DaypdFld,IntToStr(DayPds));  //更新今天排单的数据
    Inc(upCnt);
    cdsSCGL.Next;
  end;
  if gotoLDid>0 then begin
    if cdsSCGL.Locate('ID',gotoLDid,[])=False then cdsSCGL.First;
  end else begin
    cdsSCGL.First;
  end;
  if upCnt=0 then begin
    MessageError('没有排单任何记录,注意,自动排单需要先指定小组名称.F8可以批量指定已选记录的小组');
  end else begin
    msgPnl.ShowPnlCenter(Format('恭喜:已自动排单数:%d.',[PdTTL]),5000);
  end;
end;


end.
