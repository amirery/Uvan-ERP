unit BaseEdt_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxTextEdit, cxMaskEdit, cxButtonEdit, cxControls,
  cxContainer, cxEdit, cxLabel, StdCtrls, AutoPnl, DB, ADODB, Buttons, Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGrid, cxGridDBTableView, TypePublic, Sign_RSFrame,
  ActnList, StdActns, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxGridBandedTableView, cxGridDBBandedTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxDBEdit, cxDropDownEdit, cxCalendar, cxMemo, Clipbrd,
  cxCurrencyEdit, cxInplaceContainer, cxVGrid, cxDBVGrid, DateUtils;

type
  TEditType=(etEdit,etRead,etSign);       //编辑，只读，签审
//  TEditType=(etEdit,etYwy,etCwMan,etJLSP,etZJLSP);

type
  TFrmBaseEdt = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    Image1: TImage;
    TtlLbl: TcxLabel;
    NoBox: TcxButtonEdit;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cdsDtl: TADOQuery;
    dsDtl: TDataSource;
    OpenTimer: TTimer;
    AutoPanel2: TAutoPanel;
    NewBtn: TBitBtn;
    SaveBtn: TBitBtn;
    SaveAsBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    POPMustInPut: TPopupMenu;
    MnuSetMustInput: TMenuItem;
    cxMenu1: TcxGridPopupMenu;
    SubmitBtn: TBitBtn;
    MsgPnl: TAutoPanel;
    QSImg: TImage;
    BaseClearGridMnu: TMenuItem;
    BaseSaveGridMnu: TMenuItem;
    PnlQs: TAutoPanel;
    QSBtn: TBitBtn;
    unQSBtn: TBitBtn;
    BitBtn1: TBitBtn;
    cxLblState: TcxLabel;
    cxLblState2: TcxLabel;
    BitBtn2: TBitBtn;
    FrameSignRS1: TFrameSignRS;
    actlstPub1: TActionList;
    PubEditPaste1: TEditPaste;
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure cdsMainAfterEdit(DataSet: TDataSet);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure DelBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure NewBtnClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure SaveAsBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure MnuSetMustInputClick(Sender: TObject);
    procedure POPMustInPutPopup(Sender: TObject);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure FormResize(Sender: TObject);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SubmitBtnClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure QSBtnClick(Sender: TObject);
    procedure unQSBtnClick(Sender: TObject);
    procedure BaseSaveGridMnuClick(Sender: TObject);
    procedure BaseClearGridMnuClick(Sender: TObject);
    procedure cxLblStateClick(Sender: TObject);
    procedure MsgPnlClick(Sender: TObject);
    procedure PubEditPaste1Execute(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ClassTimerTimer(Sender: TObject);
  private
    { Private declarations }
    FDtlView:TcxGridDBTableView;
    FMainTbl:string;  //主表名
    FDtlTbl:string;  //明细表名
    FKeyFld:string;  //主表主键字段名
    FBllName:string;  //单据名称，默认与MainTbl相同 ,用于显示标题和控制审批

    FModi:Boolean;
    FOpenNo:string;
    FisNew:Boolean;
    FisReadOnly:Boolean;
    FBllState:TBllState;

    ViewList:TList;  //要保存的表格列表
    FHasTJ:Boolean;
    procedure SetMainTbl(const Value:string);
    procedure SetDtlTbl(const Value:string);
    procedure SetKeyFld(const Value:string);
    procedure SetBllName(const Value:string);
    function GetBllName():string;
    function GetDtlView():TcxGridDBTableView;
    procedure SetDtlView(aView:TcxGridDBTableView);

    procedure SetModi(Value:Boolean);
    procedure SetOpenNo(const Value:string);
    procedure SetisNew(const Value:Boolean);
    procedure SetHasTJ(const Value:Boolean);
    procedure EmergencyBackData(ShowMsg:Boolean=False);  //紧急备份数据
    procedure RestoreLostBackData(ShowMsg:Boolean=False);
  public
    { Public declarations }
    ExTaskID:string;  //签审进的任务ID 
    GridFocusField:string;  //表格当前焦点字段
    FDisPrn:Boolean;   //提交时禁止打印功能
    FMCList:TStrings;   //商品明细的产品名称列表，去重
    FDDHList:TStrings;   //订单号列表，去重
    FFacList:TStrings;   //工厂列表，去重
    FHJSL:Double;       //合计数量
    FHJJE:Double;       //合计金额
    DocType:string;     //单据类型，如：入库单，出库单，委外加工入库，委外加工出库，退货单

    SignLv:Integer;     //签审级别

    AdvDataSet:array of TCustomADODataSet;    //除主从表以外的其他需保存的数据集对象
    ReadOnly:Boolean;
    LinkTbl:TDataSet;    //关联的主表数据集
    SubmitMessage:string;  //提交公用信息
    ExamTblKeyName:string;   //审批时的主表名关键字

    procedure SetBllState(const Value:TBllState);  virtual;
    function GetNewKeyNo(OthTbl:string=''):string; virtual;     //获取最新的单据编号
    function AllowPrint():Boolean; virtual;   //是否允许打印
    procedure OnMxChangeFldValue(Fld:string);  virtual;  //当明细改变字段的值时,执行的事件
    procedure OnAfterSetColor(CanEdit:Boolean); virtual;      //当SetColor后执行的事件
    procedure SetisReadOnly(const Value:Boolean); virtual;
    procedure OpenData(sOpenNo:string); virtual;   //打开数据
    procedure OnAfterSaveData;  virtual;  //保存后执行的代码
    procedure SetBllLockState; virtual;  //设置单据锁定状态
    function GetNextXHNo(cdsDT:TDataSet;XhLen: Integer=4;XHFld:string='序号'):string; virtual;   //返回下一个序号
    function GetYWYMC():string;     //获取主表业务名称和制单员名称的值
    procedure DisablecdsDtlData; virtual;  //禁止修改明细数据
    procedure BeforeReWriteDtlKey; virtual;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; virtual;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; virtual;  //在重写明细主键后执行的事务
    procedure BeforeReWriteKeyNo; virtual; //保存里重新写主表关键值
    procedure AfterReWriteKeyNo; virtual; //保存里重新写主表关键值
    procedure ReWriteKeyNo; virtual; //保存里重新写主表关键值
    procedure CheckBrowsAllDataset; virtual;  //将所有数据集的状态变为浏览状态
    procedure SetCxGridMenu; virtual;       //设置表格的菜单
    procedure rePosToolBtn; virtual;        //重新排版底部工具按钮的位置
    procedure OnSetModi(var Value:Boolean); virtual;
    procedure CopyDtlRecord(View:TcxGridDBTableView=nil); virtual; //复制明细记录至自有剪切板
    procedure CutDtlRecord(View:TcxGridDBTableView=nil); virtual; //剪切明细记录至自有剪切板
    procedure PasteDtlRecord(View:TcxGridDBTableView=nil;Silens:Boolean=False); virtual; //从自有剪切板中粘贴明细记录
    procedure InsertDtlRecord(View:TcxGridDBTableView=nil); virtual; //从自有剪切板中粘贴插入明细记录
    procedure ReSortMxDataForXH(Dt:TCustomADODataSet; SortFld:string); virtual; //对数据集进行排序(重新整理序号列)
    procedure MoveUpRecord(Dt:TCustomADODataSet); virtual; //向上移记录
    procedure MoveDnRecord(Dt:TCustomADODataSet); virtual; //向下移记录
    procedure SetDtlEdtBtn; virtual;  //设计明细编辑按钮的状态
    procedure SetPnlToolBtnState(vPnl:TAutoPanel;aEnable:Boolean); virtual;  //设置工具按钮面板的按钮状态
    procedure FreshExamineInfo(Lv:Integer=1); virtual; //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
    procedure FreshTJBtnInfo;  virtual; //刷新提交按钮的信息
    procedure SaveChangeRecord;  virtual; //如果单据状态为“变更”,则存储数据变更记录
    procedure GetChangeRecord(var sInfo:string);  virtual; //获取当前单据的最新的数据变更记录
    procedure ShowChangeRecord;   virtual; //获取当前单据的最新的数据变更记录,如果有，则显示
    procedure reFreshLinkTbl(sNo:string);  //重新刷新LinkTbl

    procedure ShowSignRSFrame(Sender: TObject);   //显示签审结果Frame

    procedure DoSubmitOperation;  //执行提交操作
    procedure DoUndoSubmitOperation;  //执行撤消提交操作
    procedure SendSubmitMessage(ToUsers,Mess,MessMemo:string);  //发送提交消息

    procedure MyLoadGridStyle;    //装载表格格式
    procedure MySaveGridStyle;    //保存表格格式
    procedure MyClearGridStyle;    //清除表格格式

    procedure MyBeforeLoadGridStyle; virtual;   //装载表格格式前
    procedure MyAfterLoadGridStyle; virtual;   //装载表格格式后

    property Modi:Boolean read FModi write SetModi;
    property OpenNo:string read FOpenNo write SetOpenNo;
    property isNew:Boolean read FisNew write SetisNew;
    property isReadOnly:Boolean read FisReadOnly write SetisReadOnly;
    property HasTJ:Boolean read FHasTJ write SetHasTJ;


    property MainTbl:string read FMainTbl write SetMainTbl;  //主表名
    property BllName:string read GetBllName write SetBllName;  //单据名称
    property DtlTbl:string read FDtlTbl write SetDtlTbl;  //明细表名
    property KeyFld:string read FKeyFld write SetKeyFld;  //主表主键字段名
    property BllState:TBllState read FBllState write SetBllState;
    property YWYMC:string read GetYWYMC;     //获取主表业务名称和制单员名称的值
    property DtlView:TcxGridDBTableView read GetDtlView write SetDtlView;
  end;

var
  FrmBaseEdt: TFrmBaseEdt;

procedure OpenBillEdt(sBllName,sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;sExTaskID:string='');    //基础打开方式

implementation

uses Sv_Data, MyPublic, Values, PrintGrid, PreviewForm, Grid_Style, SaveAsDlg,
  Set_MustInput, Set_Color, Get_TJ_Users, QsTxt, uPushTOExamTask, Sign_unit;

{$R *.dfm}

procedure OpenBillEdt(sBllName,sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;sExTaskID:string='');
var
  BllClass:string;
  FmClass:TFormClass;
  Child,Fm:TForm;
begin
  BllClass := GetFldValue('签审规则表','窗体类名','单据名称='+addYH(sBllName));
  if Trim(BllClass)='' then begin
    MessageError(Format('错误：单据[%s]注册的窗体类名在“签审规则表”中为空值,请联系管理员设置！',[sBllName]));
    Exit;
  end;
 
  FmClass:=TFormClass(GetClass(BllClass)) ;
  if FmClass=nil then begin
    MessageError(Format('错误：单据[%s]注册的窗体类名[%s]不存在！',[sBllName,BllClass]));
    Exit;
  end;

  Child := TForm(FmClass.NewInstance);
  TForm(Fm) := Child;
  Child.Create(Application.MainForm);
  TFrmBaseEdt(Child).BllName  := sBllName;
  TFrmBaseEdt(Child).OpenNo   := sOpenNo;
  TFrmBaseEdt(Child).LinkTbl  := ALinkTbl;
  TFrmBaseEdt(Child).ExTaskID:=sExTaskID;
  TFrmBaseEdt(Child).BllState := aBllState;
  ShowMdiForm(Fm,Application.MainForm);

end;

procedure TFrmBaseEdt.BeforeReWriteDtlKey;
begin
  if Assigned(FMCList)=False then FMCList:=TStringList.Create;
  if Assigned(FDDHList)=False then FDDHList:=TStringList.Create;
  if Assigned(FFacList)=False then FFacList:=TStringList.Create;
  FMCList.Clear;
  FDDHList.Clear;
  FFacList.Clear;
  FHJSL := 0;
  FHJJE := 0;
end;

procedure TFrmBaseEdt.OnReWriteDtlKey;
var
  FMC:string;
begin
  if cdsDtl.Active=False then Exit;
  if cdsDtl.FindField('产品名称')<>nil then Begin
    FMC := GetSS(cdsDtl,'产品名称');
    if (FMC>'') and (FMCList.IndexOf(FMC)=-1) then begin
      FMCList.Add(FMC);
    end;
  End else
  if cdsDtl.FindField('花型中文名称')<>nil then Begin
    FMC := GetSS(cdsDtl,'花型中文名称');
    if (FMC>'') and (FMCList.IndexOf(FMC)=-1) then begin
      FMCList.Add(FMC);
    end;
  End else
    if cdsDtl.FindField('中文名称')<>nil then Begin
    FMC := GetSS(cdsDtl,'中文名称');
    if (FMC>'') and (FMCList.IndexOf(FMC)=-1) then begin
      FMCList.Add(FMC);
    end;
  End else
    if cdsDtl.FindField('面料名称')<>nil then Begin
    FMC := GetSS(cdsDtl,'面料名称');
    if (FMC>'') and (FMCList.IndexOf(FMC)=-1) then begin
      FMCList.Add(FMC);
    end;
  End;

  if cdsDtl.FindField('订单号')<>nil then Begin
    FMC := GetSS(cdsDtl,'订单号');
    if (FMC>'') and (FDDHList.IndexOf(FMC)=-1) then begin
      FDDHList.Add(FMC);
    end;
  End;
  if cdsDtl.FindField('工厂简称')<>nil then Begin
    FMC := GetSS(cdsDtl,'工厂简称');
    if (FMC>'') and (FFacList.IndexOf(FMC)=-1) then begin
      FFacList.Add(FMC);
    end;
  End;

  if (cdsDtl.FindField('数量')<>nil) and (cdsDtl.FindField('数量').DataType in [ftFloat, ftCurrency, ftBCD, ftInteger]) then Begin
    FHJSL := FHJSL + GetFF(cdsDtl,'数量');
  End else
  if (cdsDtl.FindField('结算数量')<>nil) and (cdsDtl.FindField('结算数量').DataType in [ftFloat, ftCurrency, ftBCD, ftInteger]) then Begin
    FHJSL := FHJSL + GetFF(cdsDtl,'结算数量');
  End else
  if (cdsDtl.FindField('出货数量')<>nil) and (cdsDtl.FindField('出货数量').DataType in [ftFloat, ftCurrency, ftBCD, ftInteger]) then Begin
    FHJSL := FHJSL + GetFF(cdsDtl,'出货数量');
  End;
  if (cdsDtl.FindField('金额')<>nil) and (cdsDtl.FindField('金额').DataType in [ftFloat, ftCurrency, ftBCD, ftInteger]) then Begin
    FHJJE := FHJJE + GetFF(cdsDtl,'金额');
  End else
  if (cdsDtl.FindField('含税金额')<>nil) and (cdsDtl.FindField('含税金额').DataType in [ftFloat, ftCurrency, ftBCD, ftInteger]) then Begin
    FHJJE := FHJJE + GetFF(cdsDtl,'含税金额');
  End;
end;

procedure TFrmBaseEdt.AfterReWriteDtlKey;
begin
  if cdsMain.FindField('合计数量')<>nil then Begin
    SampleData(cdsMain,'合计数量',FHJSL);
  End;
  if cdsMain.FindField('合计金额')<>nil then Begin
    SampleData(cdsMain,'合计金额',FHJJE,2);
  End;
  if (cdsMain.FindField('品名简述')<>nil) and (sameText(MainTbl,'外销合同')=False) then Begin
    SampleData(cdsMain,'品名简述',ListToString(FMCList,';'));
  End;
  if (cdsMain.FindField('商品描述')<>nil) and (sameText(MainTbl,'外销合同')=False) then Begin
    SampleData(cdsMain,'商品描述',ListToString(FMCList,';'));
  End;
  if (cdsMain.FindField('订单号')<>nil) and (cdsDtl.FindField('订单号')<>nil) and (FDDHList.Count>0) then Begin
    SampleData(cdsMain,'订单号',ListToString(FDDHList,';'));
  End;
  if (cdsMain.FindField('工厂列表')<>nil) and (cdsDtl.FindField('工厂简称')<>nil) and (FFacList.Count>0) then Begin
    SampleData(cdsMain,'工厂列表',ListToString(FFacList,';'));
  End;
end;

procedure TFrmBaseEdt.AfterReWriteKeyNo;
begin

end;

function TFrmBaseEdt.AllowPrint: Boolean;  //是否允许打印   
begin
  Result := True;
end;

procedure TFrmBaseEdt.BeforeReWriteKeyNo;
begin

end;

procedure TFrmBaseEdt.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FindField('UUID')<>nil then Begin
    SampleData(DataSet,'UUID',GetUUID);
  End;

  SampleData(DataSet,KeyFld,OpenNo);
  SampleData(DataSet,'序号',GetNextXHNo(DataSet));
end;

procedure TFrmBaseEdt.cdsMainAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmBaseEdt.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshTJBtnInfo;  //刷新提交按钮的信息
  if cdsMain.RecordCount>0 then Begin
    FreshExamineInfo();   //刷新审批信息
  end;
  
end;

procedure TFrmBaseEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FindField('UUID')<>nil then Begin
    SampleData(DataSet,'UUID',GetUUID);
  End;
  SampleData(DataSet,KeyFld,OpenNo);
  SampleData(DataSet,'日期',Date);
  SampleData(DataSet,'部门编号',PBmBh);
  SampleData(DataSet,'部门名称',PBmmc);
  SampleData(DataSet,'业务员编号',PUserId);
  SampleData(DataSet,'业务员名称',PUserName);
  SampleData(DataSet,'使用人员',PUseMans);
  if DataSet.FindField('制单员名称')<>nil then
    SampleData(DataSet,'制单员名称',PUserName);
  if DataSet.FindField('所属公司')<>nil then
    SampleData(DataSet,'所属公司',PGSDM);

  if DataSet.FindField('签审状态')<>nil then Begin
    SampleData(DataSet,'签审状态','未提交');   //签审状态:未提交，待审，审批中，已退回，已通过，已中止
  End;

end;

procedure TFrmBaseEdt.CheckBrowsAllDataset;
begin
  if cdsMain.Active and (cdsMain.State in [dsInsert,dsEdit]) then cdsMain.Post;
  if cdsDtl.Active and (cdsDtl.State in [dsInsert,dsEdit]) then cdsDtl.Post;
end;

procedure TFrmBaseEdt.ClassTimerTimer(Sender: TObject);
begin
  inherited;
  if SameText('ZTEX',Copy(DefaDataBase,1,4))=True then begin
    actlstPub1.State := asNormal;
  end else begin
    actlstPub1.State := asSuspended;
  end;
end;

procedure TFrmBaseEdt.BaseClearGridMnuClick(Sender: TObject);
begin
  inherited;
  MyClearGridStyle;    //清除表格格式
end;

procedure TFrmBaseEdt.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  inherited;
  if SameText('入库单',MainTbl) and (Sametext('管理员',PuserName)=False) then begin
    MessageError('入库单已取消删除功能，要删除，请登录管理员!');
    Exit;
  end;
  if MessageYesCancel('您确实想删除单据号['+OpenNo+']吗?')=MrYes then begin
    SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
    Qry := TADOQuery.Create(nil);
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Delete From '+ MainTbl );
    Qry.SQL.Add('Where '+KeyFld+'='+addYH(OpenNo));
    if DtlTbl<>'' then begin 
      Qry.SQL.Add(';');
      Qry.SQL.Add('Delete From '+ DtlTbl );
      Qry.SQL.Add('Where '+KeyFld+'='+addYH(OpenNo));
    end;
    try
      try
        Qry.ExecSQL;
        OpenData('');   //打开一个新的单号数据
        if Assigned(LinkTbl) and LinkTbl.Active then begin
          LinkTbl.Close;
          LinkTbl.Open;
          if LinkTbl.Locate(KeyFld,OpenNo,[])=False then begin
            LinkTbl.First;
          end;
        end;
      except
        ShowADOCError('删除失败:');
      end;
    finally
      Qry.Free;
    end;
  end;
end;

procedure TFrmBaseEdt.DisablecdsDtlData;  //禁止修改明细数据
var
  Cmp:TComponent;
  View:TcxGridDBTableView;
begin
  Cmp := Self.FindComponent('View1');
  if Cmp<>nil then begin
    if Cmp is TcxGridDBTableView then begin
      View := Cmp as TcxGridDBTableView ;
      View.OptionsData.Editing := False;
    end else
    if Cmp is TcxGridDBBandedTableView then begin
      TcxGridDBBandedTableView(Cmp).OptionsData.Editing := False;
    end;
  end else begin
    cdsDtl.DisableControls;
  end;
end;

procedure TFrmBaseEdt.PubEditPaste1Execute(Sender: TObject);
var
  Ctl:TControl;
  Cmp,pCmp:TComponent;
  isGrid:Boolean;
  DT:TDataSet;
  toFld,sTxt:string;
  Idx:Integer;
begin
  inherited;
  Ctl := Self.ActiveControl;
  if Ctl=nil then Exit;

  DList.Text := Clipboard.AsText;
  if DList.Text='' then Exit;

  isGrid := False;
  DT:=nil;
  Cmp := Ctl.GetParentComponent;
  while Assigned(Cmp) do begin
    if Cmp is TcxGrid then begin
      if TcxGrid(Cmp).Views[0] is TcxGridDBTableView then begin
        DT := (TcxGrid(Cmp).Views[0] as TcxGridDBTableView).DataController.DataSource.DataSet;
      end else
      if TcxGrid(Cmp).Views[0] is TcxGridDBBandedTableView then begin
        DT := (TcxGrid(Cmp).Views[0] as TcxGridDBBandedTableView).DataController.DataSource.DataSet;
      end;
      if DT=nil then begin
        Break;
      end;
      isGrid := True;
      toFld:= GridFocusField;
      Break;
    end;

    if Cmp is TcxDBTextEdit then begin
      DT := TcxDBTextEdit(Cmp).DataBinding.DataSource.DataSet;
      toFld := TcxDBTextEdit(Cmp).DataBinding.DataField;
      if DT.CanModify then begin
        if not (DT.State in [dsInsert,dsEdit]) then DT.Edit;
        TcxDBTextEdit(Cmp).SelText:=DList.Text;
      end;
      Break;
    end else
    if Cmp is TcxDBButtonEdit then begin
      DT := TcxDBButtonEdit(Cmp).DataBinding.DataSource.DataSet;
      toFld := TcxDBButtonEdit(Cmp).DataBinding.DataField;
      if DT.CanModify then begin
        if not (DT.State in [dsInsert,dsEdit]) then DT.Edit;
        TcxDBButtonEdit(Cmp).SelText:=DList.Text;
      end;
      Break;
    end else
    if Cmp is TcxDBComboBox then begin
      DT := TcxDBComboBox(Cmp).DataBinding.DataSource.DataSet;
      toFld := TcxDBComboBox(Cmp).DataBinding.DataField;
      if DT.CanModify then begin
        if not (DT.State in [dsInsert,dsEdit]) then DT.Edit;
        TcxDBComboBox(Cmp).SelText:=DList.Text;
      end;
      Break;
    end else
    if Cmp is TcxDBMemo then begin
      DT := TcxDBMemo(Cmp).DataBinding.DataSource.DataSet;
      toFld := TcxDBMemo(Cmp).DataBinding.DataField;
      if DT.CanModify then begin
        if not (DT.State in [dsInsert,dsEdit]) then DT.Edit;
        TcxDBMemo(Cmp).SelText:=DList.Text;
      end;
      Break;
    end else
    if Cmp is TcxDBCurrencyEdit then begin
      DT := TcxDBCurrencyEdit(Cmp).DataBinding.DataSource.DataSet;
      toFld := TcxDBCurrencyEdit(Cmp).DataBinding.DataField;
      if DT.CanModify then begin
        if not (DT.State in [dsInsert,dsEdit]) then DT.Edit;
        TcxDBCurrencyEdit(Cmp).SelText:=DList.Text;
      end;
      Break;
    end else
    if Cmp is TcxTextEdit then begin
      pCmp := Cmp.GetParentComponent;
      if Assigned(pCmp) and (pCmp is TcxVirtualVerticalGrid) then begin
        TcxTextEdit(Cmp).SelText := DList.Text;
        Break;
      end;
    end else
    if Cmp is TcxMaskEdit then begin
      pCmp := Cmp.GetParentComponent;
      if Assigned(pCmp) and (pCmp is TcxVirtualVerticalGrid) then begin
        TcxMaskEdit(Cmp).SelText := DList.Text;
        Break;
      end;
    end else
    if Cmp is TcxButtonEdit then begin
      pCmp := Cmp.GetParentComponent;
      if Assigned(pCmp) and (pCmp is TcxVirtualVerticalGrid) then begin
        TcxButtonEdit(Cmp).SelText := DList.Text;
        Break;
      end;
    end else
    if Cmp is TcxCombobox then begin
      pCmp := Cmp.GetParentComponent;
      if Assigned(pCmp) and (pCmp is TcxVirtualVerticalGrid) then begin
        TcxCombobox(Cmp).SelText := DList.Text;
        Break;
      end;
    end else
    if Cmp is TcxCurrencyEdit then begin
      pCmp := Cmp.GetParentComponent;
      if Assigned(pCmp) and (pCmp is TcxVirtualVerticalGrid) then begin
        TcxCurrencyEdit(Cmp).SelText := DList.Text;
        Break;
      end;
    end else begin
//      ShowMessage(Cmp.ClassName);
    end;
    Cmp := Cmp.GetParentComponent;
  end;
  if isGrid and Assigned(DT) and (toFld<>'') then begin
    for Idx := 0 to DList.Count - 1 do begin
      sTxt := DList.Strings[Idx];
      if Idx>0 then begin
        if not DT.Eof then begin
          DT.Next;
          if DT.Eof then DT.Append;
        end else begin
          DT.Append;
        end;
      end;
      SampleData(DT,toFld,sTxt);
    end;
  end;
end;

procedure TFrmBaseEdt.EmergencyBackData(ShowMsg:Boolean);  //紧急备份数据
var
  sDir,sMainFile,sDtlFile:string;
begin
  sDir := ExtractFilePath(ParamStr(0))+'紧急备份\';
  if DirectoryExists(sDir)=False then MkDir(sDir);
  if DirectoryExists(sDir)=False then sDir := ExtractFilePath(ParamStr(0));
  sMainFile := sDir + MainTbl +'_'+OpenNo +'.Dat';
  sDtlFile  := sDir + DtlTbl  +'_'+OpenNo +'.Dat';

  if FileExists(sDtlFile) then
    DeleteFileAllowUNDO(sDtlFile);  //将文件删除至回收站中
  if FileExists(sMainFile) then
    DeleteFileAllowUNDO(sMainFile);  //将文件删除至回收站中
  if cdsMain.Active then cdsMain.SaveToFile(sMainFile);
  if cdsDtl.Active then cdsDtl.SaveToFile(sDtlFile);
  if ShowMsg then MessageInformation('紧急备份数据成功!');
end;

procedure TFrmBaseEdt.RestoreLostBackData(ShowMsg:Boolean); //恢复紧急备份的数据
var
  sDir,sMainFile,sDtlFile:string;
  HasErr:Boolean;
  QMn,QMx:TADOQuery;
begin
  sDir := ExtractFilePath(ParamStr(0))+'紧急备份\';
  if DirectoryExists(sDir)=False then MkDir(sDir);
  if DirectoryExists(sDir)=False then sDir := ExtractFilePath(ParamStr(0));
  sMainFile := sDir + MainTbl +'_'+OpenNo +'.Dat';
  sDtlFile  := sDir + DtlTbl  +'_'+OpenNo +'.Dat';

  HasErr := False;
  QMn:=CreateAdoQ();
  QMx:=CreateAdoQ();
  try
    if Assigned(DtlView) then DtlView.BeginUpdate;
    MsgPnl.ShowPnlCenter('正在恢复数据,请稍候...');
    if FileExists(sMainFile) then begin
      MsgPnl.ShowPnlCenter('正在恢复数据,请稍候...'+sMainFile);
      QMn.LoadFromFile(sMainFile);
      cdsMain.Close;
      cdsMain.Open;
      if cdsMain.RecordCount=0 then cdsMain.Append;
      CopyRecord(QMn,cdsMain,'ID');
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end else begin
      HasErr := True;
      MessageError('主表的紧急备份数据文件不存在!');
    end;
    if FileExists(sDtlFile) then begin
      MsgPnl.ShowPnlCenter('正在恢复数据,请稍候...'+sDtlFile);
      QMx.LoadFromFile(sDtlFile);
      cdsDtl.Close;
      cdsDtl.Open;
      cdsDtl.First;
      while not cdsDtl.Eof do cdsDtl.Delete;
      QMx.First;
      while not QMx.Eof do begin
        cdsDtl.Append;
        CopyRecord(QMx,cdsDtl,'ID');
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
        QMx.Next;
      end;
      cdsDtl.First;
    end  else begin
      HasErr := True;
      MessageError('从表的紧急备份数据文件不存在!');
    end;
    MsgPnl.ShowPnlCenter('数据恢复结束,OK.');
    if ShowMsg and (HasErr=False) then MessageInformation('恢复紧急备份的数据成功!');
  finally
    if Assigned(DtlView) then DtlView.EndUpdate;
    MsgPnl.HidePnl(1500);
    QMn.Free;
    QMx.Free;
  end;
end;

procedure TFrmBaseEdt.ExitBtnClick(Sender: TObject);
begin
  inherited;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  Close;
end;

procedure TFrmBaseEdt.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  inherited;
  if Self.FormStyle=fsMDIChild then Action := caFree;
end;

procedure TFrmBaseEdt.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if Modi then begin
    case MessageDlg('数据已经修改,您需要保存数据吗?',mtWarning,[mbYes,mbNo,mbCancel],0) of
      MrYes: if Assigned(SaveBtn.OnClick) then SaveBtn.Click;
      mrCancel: CanClose := False;
    end;
  end;
end;

procedure TFrmBaseEdt.FormCreate(Sender: TObject);
begin
  inherited;
  ViewList := TList.Create;
  MyLoadGridStyle;   //装载表格格式
end;

procedure TFrmBaseEdt.FormDestroy(Sender: TObject);
begin
  inherited;
//  MySaveGridStyle;    //保存表格格式
  ViewList.Free;
end;

procedure TFrmBaseEdt.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  case Key of
    VK_F6 : CopyDtlRecord();
    VK_F7 : PasteDtlRecord();
    VK_F11: EmergencyBackData(True);  //紧急备份数据
    VK_F12: RestoreLostBackData(True); //恢复紧急备份的数据
  end;
end;

procedure TFrmBaseEdt.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=VK_F6 then begin
    if actlstPub1.State = asNormal then begin
      actlstPub1.State := asSuspended;
      MessageInformation('系统扩展的粘贴功能已关闭!');
    end else begin
      actlstPub1.State := asNormal;
      MessageInformation('系统扩展的粘贴功能已打开!');
    end;
  end;
end;

procedure TFrmBaseEdt.FormResize(Sender: TObject);
begin
  inherited;
  rePosToolBtn;  //重新排版底部工具按钮的位置
end;

function TFrmBaseEdt.GetBllName: string;
var
  sBllName:string;
begin
  sBllName:=FBllName;
  if sBllName='' then sBllName:= MainTbl;
  Result := sBllName;
end;


function TFrmBaseEdt.GetNewKeyNo(OthTbl:string): string;
var
  sPY,sNo,oldNO,sLeft:string;
begin
  if OthTbl='' then OthTbl := MainTbl;
  if Pos('ZTEX',DefaDataBase)>0 then Begin
    sPY := Copy(SearchPY(OthTbl),1,1);
    if OthTbl='付款申请单' then begin
      if CurSrvArea='柬埔寨' then sPY:=sPY+'KM'
      else sPY:=sPY+'CN';
    end;
    sPY := sPY + FormatDateTime('yymm',Date);
    sNo := GetNextMaxNo(OthTbl,KeyFld,sPY,4);
    Result := sNo;
  End else begin
    sPY := PGSDMBM;  //当前用户所在公司的编码标识
    sPY := sPY + FormatDateTime('yy',Date);
    sNo := GetNextMaxNo(OthTbl,KeyFld,sPY,4);

    if cdsMain.Active then begin
      oldNO := GetSS(cdsMain,KeyFld);
      if Length(oldNO)<5 then oldNO := sNo;
      if Pos('-',oldNO)=0 then oldNO := oldNO+'-';
      sLeft := Copy(oldNO,1,Pos('-',oldNO));
      sNo := GetNextMaxNo(MainTbl,KeyFld,sLeft,1);
    end;
    Result := sNo;
  end;
end;

function TFrmBaseEdt.GetNextXHNo(cdsDT:TDataSet;XhLen: Integer=4;XHFld:string='序号'): string;
var
  Qry:TADOQuery;
  sMaxXH,sXH:Variant;
  vXh:Integer;
  isNum:Boolean;                          //  TCustomADODataSet
begin
  Result := LeftWith0(1,XhLen);
  if not (cdsDT is TCustomADODataSet) then Exit;
  
  Qry:=TADOQuery.Create(nil);
  try
    Qry.Connection := TCustomADODataSet(cdsDT).Connection;
    Qry.Clone(TCustomADODataSet(cdsDT));
    Qry.First;
    isNum:=Qry.FieldByName(XHFld).DataType in [ftSmallint,ftInteger,ftWord,ftFloat,ftCurrency,ftBCD];
    if isNum then sMaxXH:=0
    else sMaxXH:='';
    while not Qry.Eof do begin
      if isNum then begin   //如果是数字型
        sXH:=GetFF(Qry,XHFld);
        if sXH>sMaxXH then sMaxXH := sXH;
      end else begin
        sXH:= Trim(Qry.FieldByName(XHFld).AsString);
        if sXH>sMaxXH then sMaxXH := sXH;
      end;
      Qry.Next;
    end;
    Qry.Close;
    if isNum then begin
      sMaxXH:=sMaxXH+1;
      Result:=VarToStr(sMaxXH);
    end else begin
      vXh := StrToIntDef(sMaxXH,0);
      sMaxXH := LeftWith0(vXh+1,XhLen);
      Result := VarToStr(sMaxXH);
    end;
  finally
    Qry.Free;
  end;
end;

function TFrmBaseEdt.GetYWYMC: string; //获取主表业务名称和制单员名称的值
var
  sMC:String;
begin
  sMc:='';
  if cdsMain.Active then begin
    if cdsMain.FindField('业务员名称')<>nil then Begin
      sMC := GetSS(cdsMain,'业务员名称');
    End else
    if cdsMain.FindField('制单员名称')<>nil then Begin
      sMC := GetSS(cdsMain,'制单员名称');
    End else
    if cdsMain.FindField('制单员')<>nil then Begin
      sMC := GetSS(cdsMain,'制单员');
    End;
  end;
  Result := sMC;
end;

procedure TFrmBaseEdt.MnuSetMustInputClick(Sender: TObject);
begin
  inherited;
  SetMustFld(MainTbl+';'+DtlTbl);
  ShowMustFld(MainTbl,DtlTbl);   //用蓝色字体显示主从表必填字段
end;

procedure TFrmBaseEdt.MyBeforeLoadGridStyle; //装载表格格式前
begin

end;

procedure TFrmBaseEdt.MyAfterLoadGridStyle;  //装载表格格式后
begin

end;

procedure TFrmBaseEdt.MyLoadGridStyle;
var
  Idx:Integer;
begin
  if Assigned(ViewList)=False then Exit;
  MyBeforeLoadGridStyle; //装载表格格式前
  ViewList.Clear;
  For Idx := 0 to Self.ComponentCount-1 do begin
    if Self.Components[Idx] is TcxGridDBTableView then begin
      ViewList.Add(TcxGridDBTableView(Components[Idx]));
      TcxGridDBTableView(Components[Idx]).LoadViewFromDB(SvData.ADOC,PuserName);
    end else
    if Self.Components[Idx] is TcxGridDBBandedTableView then begin
      ViewList.Add(TcxGridDBBandedTableView(Components[Idx]));
      TcxGridDBBandedTableView(Components[Idx]).LoadViewFromDB(SvData.ADOC,PuserName);
    end;
  end;
  MyAfterLoadGridStyle;  //装载表格格式后
end;

procedure TFrmBaseEdt.MySaveGridStyle;
var
  Idx:Integer;
  Cmp:TComponent;
begin
  if Assigned(ViewList)=False then Exit;
  for Idx:=0 to ViewList.Count -1 do begin
    Cmp:=ViewList.Items[Idx];
    if Cmp is TcxGridDBTableView then begin
      TcxGridDBTableView(Cmp).LoadViewFromDB(SvData.ADOC,PuserName);
    end else
    if Cmp is TcxGridDBBandedTableView then begin
      TcxGridDBBandedTableView(Cmp).LoadViewFromDB(SvData.ADOC,PuserName);
    end;
  end;
end;

procedure TFrmBaseEdt.MyClearGridStyle;    //清除表格格式
var
  Idx:Integer;
  Cmp:TComponent;
begin
  if Assigned(ViewList)=False then Exit;
  for Idx:=0 to ViewList.Count -1 do begin
    Cmp:=ViewList.Items[Idx];
    if Cmp is TcxGridDBTableView then begin
      TcxGridDBTableView(Cmp).ClearViewFromDB(SvData.ADOC,PuserName);
    end else
    if Cmp is TcxGridDBBandedTableView then begin
      TcxGridDBBandedTableView(Cmp).ClearViewFromDB(SvData.ADOC,PuserName);
    end;
  end;
end;

procedure TFrmBaseEdt.NewBtnClick(Sender: TObject);
begin
  inherited;
  if Modi then begin
    Case MessageYesCancel('数据已经修改,您需要保存数据吗?') of
      mrYes: SaveBtn.Click;
      mrCancel: Exit;
    End;
  end;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  OpenData('');
end;

procedure TFrmBaseEdt.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  OpenNo := VarToStr(DisplayValue);
end;

procedure TFrmBaseEdt.OnAfterSaveData;  //保存后执行的代码
begin
  if (FDisPrn=False) and (SameText('入库单',MainTbl) OR SameText('出库单',MainTbl)) then Begin
    PrintBtn.Click;
    NewBtn.Click;
  End;
end;

procedure TFrmBaseEdt.OnAfterSetColor(CanEdit: Boolean);    //当SetColor后执行的事件
begin

end;

procedure TFrmBaseEdt.OnMxChangeFldValue(Fld: string);
begin

end;

procedure TFrmBaseEdt.OnSetModi(var Value: Boolean);
begin

end;

procedure TFrmBaseEdt.OpenData(sOpenNo: string);
var
  OtherTbl:TCustomADODataSet;
  Idx:Integer;
  DelSQL:string;
begin
  if Trim(MainTbl)='' then raise Exception.Create('未定义单据主表名称,请定义!');
  if Trim(KeyFld)='' then raise Exception.Create('未定义单据主表关键字段,请定义!');

  MsgPnl.ShowPnlCenter;
  try
    if Trim(sOpenNo)='' then begin
      sOpenNo := GetNewKeyNo;     //获取最新的单据编号
    end;
    isNew := not FldValueExist(MainTbl,KeyFld,sOpenNo);
    OpenNo := sOpenNo;
    cdsMain.EnableControls;
    if cdsMain.Active then cdsMain.Close;
    cdsMain.SQL.Clear;
    cdsMain.SQL.Text := 'Select * From '+ MainTbl ;
    cdsMain.SQL.Add('Where 1=1 ');
    if isNew then begin
      cdsMain.SQL.Add('  and ID=0');
    end else begin
      cdsMain.SQL.Add('  and '+KeyFld+'='+addYH(sOpenNo));
    end;
    if (DtlTbl='') and (TblExistFld(MainTbl,'序号')=True) then begin
      cdsMain.SQL.Add(Format('Order By %s,序号 ASC',[KeyFld]));
    end;
    if DtlTbl<>'' then begin
      if cdsDtl.Active then cdsDtl.Close;
      cdsDtl.SQL.Clear;
      cdsDtl.SQL.Text := 'Select * From '+ DtlTbl ;
      cdsDtl.SQL.Add('Where 1=1 ');
      if isNew then begin
        cdsDtl.SQL.Add('  and ID=0');
      end else begin
        cdsDtl.SQL.Add('  and '+KeyFld+'='+addYH(sOpenNo));
      end;
      if SameText(DtlTbl,'工资表明细')=False then Begin
        cdsDtl.SQL.Add('Order By 序号');
      End else begin
        cdsDtl.SQL.Add('Order by 部门编码,所属部门,员工编码,姓名');
      end;
    end;
    for Idx := 0 to High(AdvDataSet) do begin
      OtherTbl := AdvDataSet[Idx];
      if Assigned(OtherTbl) then begin
        if isNew then begin
          ReplaceSQLSet(OtherTbl,'ID=0');
        end else begin
          ReplaceSQLSet(OtherTbl,KeyFld+'='+addYH(sOpenNo));
        end;
      end;
    end;
    try
      cdsMain.Open;
      if isNew then begin
        if BllState in [btExamine] then begin
          isReadOnly := True;
          DSQL.Text:=Format('UPDATE 签审任务列表 SET 已删除=1,更新时间=GETDATE(),签审意见=''单据号不存在'' WHERE 单据名称=''%s'' AND 单据号码=''%s'' ',[BllName,OpenNo]);
          RunSQL(DSQL.Text);
          MessageError(Format('"%s"的[%s]的数据已不存在了！',[BllName,OpenNo]));
          DelSQL:=Format('UPDATE 签审任务列表 SET 已删除=1 WHERE 单据名称=''%s'' AND 单据号码=''%s'' ',[MainTbl,sOpenNo]);
          RunSQL(DelSQL);
          Close;
          Exit;
        end else begin
          cdsMain.Append;
        end;
      end;

      if DtlTbl<>'' then begin
         cdsDtl.Open;
         if cdsDtl.IsEmpty then cdsDtl.Append;
      end;
      for Idx := 0 to High(AdvDataSet) do begin
        OtherTbl := AdvDataSet[Idx];
        if Assigned(OtherTbl) then begin
          OtherTbl.Open;
        end;
      end;
      FreshExamineInfo();   //刷新审批信息
      SetBllLockState;  //设置单据锁定状态
      Modi := False;
    except
      CopyTO(cdsMain.SQL.Text+#13+cdsDtl.SQL.Text);
      MessageError('错误:'+GetADOCError);
    end;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmBaseEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  SetCxGridMenu;    //设置表格的菜单
  OpenData(OpenNo);
  SetDtlEdtBtn;  //设计明细编辑按钮的状态
  ShowMustFld(MainTbl,DtlTbl);   //用蓝色字体显示主从表必填字段
  
  ShowChangeRecord;   //获取当前单据的最新的数据变更记录,如果有，则显示
  SaveOprDaily('打开数据',MainTbl,OpenNo);   //保存操作记录
  Modi:=False;
end;

procedure TFrmBaseEdt.POPMustInPutPopup(Sender: TObject);
begin
  inherited;
  MnuSetMustInput.Enabled := IsManager and IsAdmin;
end;

procedure TFrmBaseEdt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, VMail: String;
Begin
  If Modi Then SaveBtn.Click;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  AddPrnTask(MainTbl,OpenNo);
  If cdsMain.Active=False Then Exit;
  SetIni('中文名', cdsMain.Name, MainTbl, '');
  SetIni('中文名', cdsDtl.Name, DtlTbl, '');
  vGsMc := '';
  if cdsMain.FindField('本公司名称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('本公司名称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  vCap := GetRptList(MainTbl,MainTbl);
  vMail := '';
  ViewReport(Self, vCap, vCap, vMail, MainTbl, KeyFld, OpenNo,AllowPrint);
end;


procedure TFrmBaseEdt.ReWriteKeyNo;
var
  oldNO,newNO:string;
  OtherTbl:TCustomADODataSet;
  Idx:Integer;
begin
  if OpenNo='' then OpenNo := Trim(NoBox.Text);
  if OpenNo='' then raise Exception.Create('请输入单据编号!');
  oldNO := OpenNo;
  newNO := OpenNO;
  if isNew then begin  //如果是新的单据号
    if FldValueExist(MainTbl,KeyFld,OpenNo)=True then begin   //如果号码重复
      newNO := GetNewKeyNo();
      OpenNo := newNO;
      Log_Add(Format('主键重复:【%s】,原号:%s -> 新号:%s。',[Self.Caption,oldNo,newNo]));   //增加日志
    end;
  end;
  SampleData(cdsMain,KeyFld,OpenNo);
  if (cdsMain.FindField('日期')<>nil) and (YearOf(GetDD(cdsMain,'日期'))<2000) then begin
    SampleData(cdsMain,'日期',Date,True);
  end;
  if (cdsMain.FindField('制单日期')<>nil) and (YearOf(GetDD(cdsMain,'制单日期'))<2000) then begin
    SampleData(cdsMain,'制单日期',Date,True);
  end;
  if GetSS(cdsMain,'部门名称')='' then SampleData(cdsMain,'部门名称',PBmmc);
  if GetSS(cdsMain,'业务员名称')='' then SampleData(cdsMain,'业务员名称',PUserName);
  
  if CheckMustInput(Self,MainTbl,cdsMain,KeyFld)=True then begin
    Abort;
  end;
  BeforeReWriteKeyNo;
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  if cdsDtl.Active then begin
    cdsDtl.DisableControls;
    try
      BeforeReWriteDtlKey;
      cdsDtl.First;
      while not cdsDtl.Eof do begin
        SampleData(cdsDtl,KeyFld,OpenNo);
        if (cdsMain.FindField('日期')<>nil) and (cdsDtl.FindField('日期')<>nil) then begin
          SampleData(cdsDtl,'日期',cdsMain,'日期');
        end;
        if CheckMustInput(Self,DtlTbl,cdsDtl,KeyFld)=True then begin
          Abort;
        end;
        OnReWriteDtlKey;
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
        cdsDtl.Next;
      end;
      AfterReWriteDtlKey;
    finally
      cdsDtl.EnableControls;
    end;
  end;
  for Idx := 0 to High(AdvDataSet) do begin
    OtherTbl := AdvDataSet[Idx];
    if Assigned(OtherTbl) and OtherTbl.Active then begin
      OtherTbl.First;
      while not OtherTbl.Eof do begin
        SampleData(OtherTbl,KeyFld,OpenNo);
        if OtherTbl.State in [dsInsert,dsEdit] then OtherTbl.Post;
        OtherTbl.Next;
      end;
      OtherTbl.First;
    end;
  end;
  AfterReWriteKeyNo;
end;

procedure TFrmBaseEdt.SaveAsBtnClick(Sender: TObject);
var
  SaveAsNO,toNo,NewDDH,ToTbl:String;
  OtherTbl:TCustomADODataSet;
  Idx:Integer;
begin
  inherited;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  toNo := GetNewKeyNo(MainTbl); //先获取一个新号码
  SaveAsNO:= GetSaveAsNo(MainTbl,KeyFld,OpenNo,toNo,NewDDH);  //显示另存为对话框,并返回新号码
  if Trim(SaveAsNO)='' then Exit;
  if FldValueExist(MainTbl,KeyFld,SaveAsNO)=True then begin
    MessageError(Format('提示：%s-[%s]数据已存在！',[MainTbl,SaveAsNO]));
    Exit;
  end;
  if SaveAsData(cdsMain,MainTbl,KeyFld,SaveAsNO,NewDDH)=True then begin
     SaveAsData(cdsDtl,DtlTbl,KeyFld,SaveAsNO,NewDDH);   //保存子表,子表不一定存在
     for Idx := 0 to High(AdvDataSet) do begin
       OtherTbl := AdvDataSet[Idx];
       if Assigned(OtherTbl) and OtherTbl.Active then Begin
         ToTbl := GetDataSetTblName(OtherTbl);   //TCustomADODataSet;  //获取数据集的表名
         SaveAsData(OtherTbl,ToTbl,KeyFld,SaveAsNO,NewDDH);
       End;
     end;
     MessageConfirmation('恭喜,另存为成功：'+#13+'新的单据编号为:'+ SaveAsNO);
     OpenData(SaveAsNO); //打开新数据
     if Assigned(LinkTbl) and LinkTbl.Active then begin
      LinkTbl.Close;
      LinkTbl.Open;
      if LinkTbl.Locate(KeyFld,OpenNo,[])=False then begin
        LinkTbl.First;
      end;
    end;
  end else begin
    MessageError('另存失败!');
  end;
end;

procedure TFrmBaseEdt.SaveBtnClick(Sender: TObject);
var
  OtherTbl:TCustomADODataSet;
  Idx:Integer;
  QsState:string;
begin
  inherited;
  QsState:=GetSS(cdsMain,'签审状态');
  if MyPos(QsState,'已退回,已撤消',',')>0 then begin
    SampleData(cdsMain,'提交',False);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    HasTJ:=False;
    SubmitBtn.Enabled:=True;
  end;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  ReWriteKeyNo;  //保存里重新写主表关键值
  EmergencyBackData;  //紧急备份数据
  try
   SvData.ADOC.BeginTrans;
    if cdsMain.Active then cdsMain.UpdateBatch();
    if cdsDtl.Active then cdsDtl.UpdateBatch();
    for Idx := 0 to High(AdvDataSet) do begin
      OtherTbl := AdvDataSet[Idx];
      if Assigned(OtherTbl) and OtherTbl.Active then OtherTbl.UpdateBatch();
    end;
    SvData.ADOC.CommitTrans;
    Modi := False;
    isNew := False;
    OnAfterSaveData;  //保存后执行的代码
  except
    SvData.ADOC.RollbackTrans;
    EmergencyBackData;  //紧急备份数据
    if SaveAgain(cdsMain) and SaveAgain(cdsDtl) then begin
      for Idx := 0 to High(AdvDataSet) do begin
        OtherTbl := AdvDataSet[Idx];
        if Assigned(OtherTbl) and OtherTbl.Active then SaveAgain(OtherTbl);
      end;
      Modi := False;
      isNew := False;
      OnAfterSaveData;  //保存后执行的代码
    end else begin
      ShowADOCError();
    end;
  end;
  if GetSS(cdsMain,'签审状态')='变更' then begin
    DoSubmitOperation;  //执行提交操作
    ShowChangeRecord;   //获取当前单据的最新的数据变更记录,如果有，则显示
  end;

  reFreshLinkTbl(OpenNo);   //重新刷新LinkTbl
end;

procedure TFrmBaseEdt.SaveChangeRecord;  //如果单据状态为“变更”,则存储数据变更记录
var
  cdsOrgMx,cdsRec:TADOQuery;
  Idx:Integer;
  sFld,sOrgValue,sNewValue,sInfo:string;
begin
  if cdsMain.Active=False then Exit;
  if cdsDtl.Active=False then Exit;
  if MyPos(GetSS(cdsMain,'签审状态'),'变更')=0 then Exit;

  cdsOrgMx := CreateAdoQ();
  cdsRec   := CreateAdoQ(ltOptimistic);
  try
    cdsRec.SQL.Text := 'SELECT * FROM 变更记录 WHERE ID<0 ';
    cdsOrgMx.SQL.Assign(cdsDtl.SQL);
    try
      cdsRec.Open;
      cdsOrgMx.Open;
      DList.Clear;
      if cdsOrgMx.RecordCount>0 then begin  //老数据有记录才写变更记录
        cdsDtl.First;
        cdsOrgMx.First;
        while not cdsDtl.Eof do begin
          for Idx := 0 to cdsDtl.FieldCount-1 do begin
            sFld:=cdsDtl.Fields[Idx].FieldName;
            if MyPos(sFld,'ID;',';')>0 then Continue;
            sOrgValue := GetSS(cdsOrgMx,sFld);
            sNewValue := GetSS(cdsDtl,sFld);
            if SameText(sOrgValue,sNewValue)=False then begin
              sInfo := Format('%s:%s -> %s;',[sFld,sOrgValue,sNewValue]);
              if Pos('单价',sFld)>0 then begin
                DList.Insert(0,sInfo);      //单价插在第一行
              end else begin
                DList.Add(sInfo);
              end;
            end;
          end;
          cdsDtl.Next;
          if not cdsOrgMx.Eof then cdsOrgMx.Next
          else Break;
        end;
      end;
      cdsOrgMx.Close;
      if DList.Count>0 then begin
        cdsRec.Append;
        SampleData(cdsRec,'单据名称',MainTbl);
        SampleData(cdsRec,'单据编号',OpenNo);
        SampleData(cdsRec,'变更日期',Now);
        SampleData(cdsRec,'变更摘要',DList[0]);
        SampleData(cdsRec,'变更内容',DList.Text);
        SampleData(cdsRec,'变更人',PuserName);
        SampleData(cdsRec,'已删除',False);
        if cdsRec.State in [dsInsert,dsEdit] then cdsRec.Post;
      end;
      cdsRec.Close;
    except
      ShowADOCError('数据变更记录失败:');
    end;
  finally
    cdsOrgMx.Free;
    cdsRec.Free;
  end;
end;

procedure TFrmBaseEdt.GetChangeRecord(var sInfo: string);   //获取当前单据的最新的数据变更记录
var
  cdsRec:TADOQuery;
  sRec:string;
begin
  cdsRec   := CreateAdoQ();
  try
    cdsRec.SQL.Text := 'SELECT Top 1 * FROM 变更记录';
    cdsRec.SQL.Add('WHERE 单据名称='+addYH(MainTbl));
    cdsRec.SQL.Add('  AND 单据编号='+addYH(OpenNo));
    cdsRec.SQL.Add('ORDER BY 变更日期 DESC ');
    try
      cdsRec.Open;
      sRec := GetSS(cdsRec,'变更内容');
      if sRec<>'' then begin
        sInfo := '变更:'+sRec;
      end;
      cdsRec.Close;
    except
      ShowADOCError('获取数据变更记录失败:');
    end;
  finally
    cdsRec.Free;
  end;
end;

function TFrmBaseEdt.GetDtlView: TcxGridDBTableView;
var
  Cmp:TComponent;
begin
  if Assigned(FDtlView) then begin
    Result:=FDtlView;
    Exit;
  end;
  Cmp:=FindComponent('View1');
  if Assigned(Cmp) and (Cmp is TcxGridDBTableView) then begin
    FDtlView:=Cmp as TcxGridDBTableView;
  end;
  Result:=FDtlView;
end;

procedure TFrmBaseEdt.ShowChangeRecord;   //获取当前单据的最新的数据变更记录,如果有，则显示
var
  cdsRec:TADOQuery;
  sRec:string;
begin
  Exit;  //不显示变更日志
  cdsRec   := CreateAdoQ();
  try
    cdsRec.SQL.Text := 'SELECT Top 1 * FROM 变更记录';
    cdsRec.SQL.Add('WHERE 单据名称='+addYH(MainTbl));
    cdsRec.SQL.Add('  AND 单据编号='+addYH(OpenNo));
    cdsRec.SQL.Add('ORDER BY 变更日期 DESC ');
    try
      cdsRec.Open;
      sRec := GetSS(cdsRec,'变更内容');
      if sRec<>'' then begin
        sRec := FormatDateTime('m"月"d"日"h:n 变更：',GetDD(cdsRec,'变更日期'))+sRec;
        MsgPnl.Width := (Self.Width div 5)*2;
        MsgPnl.Height := (Self.Height div 10)*2;
        MsgPnl.Color := clYellow;
        MsgPnl.Font.Size := 14;
        MsgPnl.ShowPnlCenter(sRec);
      end;
      cdsRec.Close;
    except
      ShowADOCError('获取数据变更记录失败:');
    end;
  finally
    cdsRec.Free;
  end;

end;

procedure TFrmBaseEdt.BaseSaveGridMnuClick(Sender: TObject);
begin
  inherited;
  MySaveGridStyle;    //保存表格格式
end;

procedure TFrmBaseEdt.SetBllLockState;  //设置单据锁定状态
begin

end;

procedure TFrmBaseEdt.SetBllName(const Value: string);
begin
  if FBllName<>Value then begin
    FBllName := Value;
  end;
  Caption := Format('%s编辑',[FBllName]);
end;

procedure TFrmBaseEdt.SetBllState(const Value: TBllState);
begin
  isReadOnly := Value in [btReadOnly];
  AutoPanel2.Visible := Value in [btEdit,btReadOnly];
  PnlQs.Visible := Value in [btExamine];

  if FBllState=Value then Exit;
  FBllState := Value;
end;

procedure TFrmBaseEdt.SetCxGridMenu;    //设置表格的菜单
var
  Idx:Integer;
  Cmp:TComponent;
begin
  if Self.FindComponent('cxGrid1')<>nil then begin
    cxMenu1.Grid :=TcxGrid(Self.FindComponent('cxGrid1'));
  end else begin
    for Idx := 0 to Self.ComponentCount - 1 do begin
      Cmp := Self.Components[Idx];
      if Cmp is TcxGrid then begin
        cxMenu1.Grid :=TcxGrid(Cmp);
        Break;
      end;
    end;
  end;
end;

procedure TFrmBaseEdt.SetDtlEdtBtn;
var
  pnl:TComponent;
  vPnl:TAutoPanel;
begin
  pnl := Self.FindComponent('PnlTool');
  if pnl = nil then begin
    pnl := Self.FindComponent('PnlRec');
  end;
  if pnl = nil then Exit;
  if not (pnl is TAutoPanel) then Exit;
  vPnl := pnl as TAutoPanel;
  case BllState of
    btEdit: ;
    btReadOnly: begin
                  SetPnlToolBtnState(vPnl,False);  //设置工具按钮面板的按钮状态
                  cdsMain.DisableControls;
                  DisablecdsDtlData;  //禁止修改明细数据
                end;
    btExamine:  begin
                  SetPnlToolBtnState(vPnl,False);  //设置工具按钮面板的按钮状态
                  cdsMain.DisableControls;
                  DisablecdsDtlData;  //禁止修改明细数据
                end;
  end;
end;

procedure TFrmBaseEdt.SetDtlTbl(const Value: string);
begin
  if FDtlTbl=Value then Exit;
  FDtlTbl := Value;
end;

procedure TFrmBaseEdt.SetDtlView(aView: TcxGridDBTableView);
begin
  if FDtlView<>aView then FDtlView:=aView;
end;

procedure TFrmBaseEdt.SetHasTJ(const Value: Boolean);
begin
  if Value then begin
    SubmitBtn.Caption := '撤消提交';
  end else begin
    SubmitBtn.Caption := '提交';
  end;
  if FHasTJ=Value then Exit;
  FHasTJ := Value;
end;

procedure TFrmBaseEdt.SetisNew(const Value: Boolean);
begin
  SaveAsBtn.Enabled := not Value;
  if FisNew=Value then Exit;
  FisNew := Value;
end;

procedure TFrmBaseEdt.SetisReadOnly(const Value: Boolean);
begin
  if FisReadOnly=Value then Exit;
  FisReadOnly := Value;
end;

procedure TFrmBaseEdt.SetKeyFld(const Value: string);
begin
  if FKeyFld=Value then Exit;
  FKeyFld := Value;
end;

procedure TFrmBaseEdt.SetMainTbl(const Value: string);
begin
  if Value<>'' then begin
    SubmitBtn.Visible := TblExistFld(Value,'提交');
  end else begin
    SubmitBtn.Visible := False;
  end;
  rePosToolBtn;  //重新排版底部工具按钮的位置
  if FMainTbl=Value then Exit;
  FMainTbl := Value;
  RegisterFormClass(FMainTbl);
end;

procedure TFrmBaseEdt.SetModi(Value: Boolean);
var
  NewValue:Boolean;
begin
  NewValue := Value;
  OnSetModi(NewValue);
  if isReadOnly then NewValue := False;
  SaveBtn.Enabled := NewValue;
  if Value=False then begin
    CheckBrowsAllDataset;  //将所有数据集的状态变为浏览状态
  end else begin
    if ReadOnly then begin
      SaveBtn.Enabled := False;
      Exit;
    end;
  end;
  
  Value := NewValue;
  if FModi=Value then Exit;
  FModi := Value;
end;

procedure TFrmBaseEdt.SetOpenNo(const Value: string);
begin
  NoBox.Text := Value;
  if FOpenNo=Value then Exit;
  FOpenNo := Value;
end;

procedure TFrmBaseEdt.SetPnlToolBtnState(vPnl:TAutoPanel;aEnable: Boolean);
var
  Idx:Integer;
  Cmp:TComponent;
begin
  if vPnl=nil then begin
    Cmp := Self.FindComponent('PnlTool');
    if Cmp = nil then begin
      Cmp := Self.FindComponent('PnlRec');
    end;
    if Cmp = nil then Exit;
    vPnl := Cmp as TAutoPanel;
  end;
  for Idx := 0 to vPnl.ControlCount-1 do begin
    if vPnl.Controls[Idx] is TSpeedButton then begin
      (vPnl.Controls[Idx] as TSpeedButton).Enabled := aEnable;
    end;
  end;
end;

procedure TFrmBaseEdt.ShowSignRSFrame(Sender: TObject);    //显示签审结果Frame
var
  PT:TPoint;
  Lbl:TcxLabel;
  Pnl:TAutoPanel;
begin
  PT.X := 10;
  PT.Y := Self.Height - FrameSignRS1.Height - PnlQs.Height;

  if Sender is TcxLabel then begin
    Lbl := Sender as TcxLabel;
    if Lbl.Parent is TAutoPanel then begin
      Pnl := Lbl.Parent as TAutoPanel;
      PT.X := Pnl.Left+10;
      PT.Y := Pnl.Top - FrameSignRS1.Height;
    end;
  end;

  if FrameSignRS1.Visible then begin
    FrameSignRS1.Visible := False;
    FrameSignRS1.SendToBack;
    Exit;
  end;
  FrameSignRS1.LoadSignHistory(BllName,OpenNo);
  FrameSignRS1.Left := PT.X;
  FrameSignRS1.Top := Pt.Y;
  FrameSignRS1.Visible := True;
  FrameSignRS1.BringToFront;
end;

procedure TFrmBaseEdt.SendSubmitMessage(ToUsers,Mess,MessMemo:string);  //发送提交消息
var
  Qry:TADOQuery;
  sList:TStrings;
  Idx:Integer;
  sMan:string;
begin
  Mess:=LeftStr(Mess,198);
  MessMemo:=LeftStr(MessMemo,98);
  sList:=TStringList.Create;
  Qry:=CreateAdoQ();
  try
    SetStrToList(ToUsers,sList);
    for Idx := 0 to sList.Count - 1 do begin
      sMan := sList.Strings[Idx];
      Qry.SQL.Add('Insert into S_消息中心 ');
      Qry.SQL.Add('  (收信人,消息内容,消息备注,消息类型,发信人,发送时间,单据名称,单据号码) ');
      Qry.SQL.Add('  Values ('+addYH(sMan)+','+addYH(Mess)+','+addYH(MessMemo)+','+addYH('通知')+','+
                        addYH(PuserName)+',GETDATE(),'+addYH(MainTbl)+','+ AddYH(OpenNo)+')' );
    end;
    Qry.ExecSQL;
  finally
    sList.Free;
    Qry.Free;
  end;
end;

procedure TFrmBaseEdt.DoUndoSubmitOperation;  //执行撤消提交操作
var
  QSstate:string;
begin
  QSstate := '未提交';
  if cdsMain.FindField('更新时间')=nil then begin
    DSQL.Text := Format('UPDATE %s SET 提交=0,签审状态=''%s'' WHERE %s=''%s'' ',[MainTbl,QSstate,KeyFld,OpenNo]);
  end else begin
    DSQL.Text := Format('UPDATE %s SET 提交=0,更新时间=GETDATE(),签审状态=''%s'' WHERE %s=''%s'' ',[MainTbl,QSstate,KeyFld,OpenNo]);
  end;
  RunSQL(DSQL);
  undoSignTask(BllName,KeyFld,OpenNo);  //撤消已提交的签审任务
  cdsMain.Close;
  cdsMain.Open;
  FreshTJBtnInfo;  //刷新提交按钮的信息
//  Modi := False;
end;

procedure TFrmBaseEdt.DoSubmitOperation;  //执行提交操作
var
  Mess,MessMemo,ToUsers,DDHNo,ExamMan,QSstate,sBB:string;
  canSign:Boolean;  //单据是否需要签审
  TaskJE,ManQpJE,RmbJE:Double;    //需要签审的金额
  QsLv:Integer;
  label redo;
begin
  if Modi then begin
    SaveBtn.Click;  //保存提交
  end;

  if cdsMain.FindField('订单号')<>nil then Begin
    DDHNo := GetSS(cdsMain,'订单号','',True);
  end else
  if cdsMain.FindField('客户订单号')<>nil then Begin
    DDHNo := GetSS(cdsMain,'客户订单号','',True);
  End else begin
    DDHNo := GetSS(cdsMain,KeyFld);
  end;

  if cdsMain.FindField('收款单位')<>nil then Begin
    DDHNo := DDHNo +' '+ GetSS(cdsMain,'收款单位');
  End;

  if DDHNo<>'' then begin
    Mess := Format('%s@%s:%s,订单号:%s.',[PuserName,BllName,OpenNo,DDHNo]);
  end else begin
    Mess := Format('%s@%s:%s.',[PuserName,BllName,OpenNo]);
  end;
  if cdsMain.FindField('申请事由')<>nil then Begin
    Mess := Format('%s◆%s',[Mess,GetSS(cdsMain,'申请事由')]);
  End;
  if cdsMain.FindField('品名简述')<>nil then Begin
    Mess := GetSS(cdsMain,'品名简述');
  End else
  if cdsMain.FindField('商品描述')<>nil then Begin
    Mess := GetSS(cdsMain,'商品描述');
  End;
  Mess:=LeftStr(Mess,198);
  QSstate := GetSS(cdsMain,'签审状态');
  if MyPos(QSstate,'变更;')>0 then begin
    GetChangeRecord(Mess);   //获取当前单据的最新的数据变更记录
  end;

  if SubmitMessage<>'' then Mess := SubmitMessage;
  canSign := BillIsOpenSign(BllName,Self.ClassName);  //单据是否开启了签审功能

  QsLv := 1;
  TaskJE := GetBllTaskJE(cdsMain,BllName,sBB,RmbJE);  //获取当前单据的签审金额,并将需要签审的金额转换为人民币金额
  ExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,OpenNo,YWYMC,DDHNo,RmbJE,QsLv); //获取单据某制单人员的审批人员
  ManQpJE := GetManRuleQPJE(BllName,ExamMan);    //查询签审规则查询签审主管的起评金额
  if (ManQpJE>0) and (ManQpJE>RmbJE) then begin    //如果当前审批人员的起评金额超过当前金额,转换至下一个评审人
    redo:
    QsLv:=QsLv+1;
    ExamMan := GetBillSignMan(BllName,MainTbl,KeyFld,OpenNo,YWYMC,DDHNo,RmbJE,QsLv); //获取单据某制单人员的审批人员
    ManQpJE := GetManRuleQPJE(BllName,ExamMan);    //查询签审规则查询签审主管的起评金额
    if (ManQpJE>0) and (ManQpJE>RmbJE) then begin    //如果当前审批人员的起评金额超过当前金额,转换至下一个评审人
      goto redo;
    end;
  end;

  if Pos('错误',ExamMan)>0 then begin
    MessageError(ExamMan);
    Exit;
  end;

  ToUsers := GetTJUser(Mess,MessMemo,ExamMan); //获取需要提交的用户列表
  if ToUsers<>'' then Begin
    Mess:=LeftStr(Mess,198);
    SendSubmitMessage(ToUsers,Mess,MessMemo);  //发送提交消息
  End;
  if canSign and (ExamMan<>'') then begin  //如果开启了签审
    AddSignTask(BllName,MainTbl,KeyFld,OpenNo,DDHNo,Mess,ExamMan,QsLv,sBB,TaskJE);  //添加签审任务

    if MyPos(QSstate,'变更;')=0 then begin
      QSstate := '待审';
    end;
  end else begin
    QSstate := '已提交';
  end;
  if canSign=False then QSstate:='';

  if cdsMain.FindField('更新时间')=nil then begin
    DSQL.Text := Format('UPDATE %s SET 提交=1,签审状态=''%s'' WHERE %s=''%s'' ',[MainTbl,QSstate,KeyFld,OpenNo]);
  end else begin
    DSQL.Text := Format('UPDATE %s SET 提交=1,更新时间=GETDATE(),签审状态=''%s'' WHERE %s=''%s'' ',[MainTbl,QSstate,KeyFld,OpenNo]);
  end;
  RunSQL(DSQL);
  if cdsMain.Active then cdsMain.Close;
  if cdsDtl.Active then cdsDtl.Close;
  OpenData(OpenNo);
  FreshTJBtnInfo;  //刷新提交按钮的信息
  Modi:=False;
end;

procedure TFrmBaseEdt.SubmitBtnClick(Sender: TObject);
var
  TJ:Boolean;
begin
  inherited;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  if cdsMain.FindField('提交')=nil then begin
    MessageError('数据主表未发现“提交”字段');
    Exit;
  end;
  if DataCanEdit(TForm(Self),cdsMain,'')=False then begin
    MessageConfirmation('当前单据您无权限执行提交相关操作！');
    Exit;
  end;
  FDisPrn:=True;   //提交时禁止打印功能
  if Modi then begin  //如果是当前单据正在修改状态
    try
      SaveBtn.Click;
      Modi := False;
    except
      FDisPrn:=False;   //提交时禁止打印功能
      ShowADOCError('保存失败!');
    end;
  end;
  
  TJ := not cdsMain.FieldByName('提交').AsBoolean;
  if TJ then begin
    DoSubmitOperation;  //执行提交操作
  end else begin
    DoUndoSubmitOperation;  //执行撤消提交操作
  end;
  FreshExamineInfo(1);   //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
  Modi := False;
  FDisPrn:=False;   //提交时禁止打印功能
  if Assigned(LinkTbl) and (LinkTbl.Active) then begin
    reFreshLinkTbl(OpenNo);  //重新刷新LinkTbl
  end;
end;

procedure TFrmBaseEdt.rePosToolBtn;  //重新排版底部工具按钮的位置
begin
  rePosPanelToolBtn(AutoPanel2);  //重置面板上的按钮列表
  rePosPanelToolBtn(PnlQs);  //重置面板上的按钮列表
end;

procedure TFrmBaseEdt.ReSortMxDataForXH(Dt: TCustomADODataSet; SortFld: string);  //对数据集进行排序(重新整理序号列)
var
  Row:Integer;
  Mark:TBookmark;
begin
  if Assigned(Dt)=False then Exit;
  if Dt.Active=False then Exit;
  Mark := Dt.GetBookmark;
  Dt.DisableControls;
  try
    Dt.Sort := SortFld;
    Dt.First;
    Row:=0;
    while not Dt.Eof do begin
      Inc(Row);
      SampleData(Dt,'序号',LeftWith0(Row,4));
      if Dt.State in [dsInsert,dsEdit] then DT.Post;
      Dt.Next;
    end;
    Dt.Sort := '序号';
    if Dt.BookmarkValid(Mark) and (Dt.RecordCount>0) then begin
      Dt.GotoBookmark(Mark);
    end else begin
      Dt.First;
    end;
  finally
    Dt.EnableControls;
  end;   
end;

procedure TFrmBaseEdt.CopyDtlRecord(View:TcxGridDBTableView);  //复制明细记录至自有剪切板
var
  Cmp:TComponent;
  Row,Col:Integer;
  Dt:TDataSet;
  Fld:string;
begin
  if Assigned(View)=False then begin
    Cmp := Self.FindComponent('View1');
    if Assigned(Cmp)=False then raise Exception.Create('内存中无法定位表格.');
    if not (Cmp is TcxGridDBTableView) then raise Exception.Create('对象类型不匹配,无法进行后续操作.');
    View := Cmp as TcxGridDBTableView;
  end;
  if View.Controller.SelectedRowCount=0 then
    raise Exception.Create('要复制数据,请先选择要复制的行.');
  Dt := View.DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('无法访问表格的数据集.');
  If Dt.Active=False then Exit;

  if Assigned(ClipQry)=False then begin
    ClipQry := TADOQuery.Create(Self);
    ClipQry.Connection := SvData.ADOC;
    ClipQry.LockType := ltBatchOptimistic;
    ClipQry.SQL.Text := 'Select Top 0 * From '+ DtlTbl;
  end;
  if ClipQry.Active then ClipQry.Close;
  ClipQry.Open;
  For Row:=0 to View.Controller.SelectedRowCount -1 do begin
    ClipQry.Append;
    for Col := 0 to View.ColumnCount - 1 do begin
      Fld := View.Columns[Col].DataBinding.FieldName;
      if SameText(Fld,'ID')=True then Continue;  //ID不复制
      if ClipQry.FindField(Fld)<>nil then begin
        if not (ClipQry.State in [dsInsert,dsEdit]) then ClipQry.Edit;
        ClipQry.FieldByName(Fld).Value := View.Controller.SelectedRows[Row].Values[Col];
      end;
    end;
  end;
  if ClipQry.State in [dsInsert,dsEdit] then ClipQry.Post;
  Cmp := Self.FindComponent('PasteRecBtn');
  if Cmp <>nil then begin
    if (Cmp is TSpeedButton) then (Cmp as TSpeedButton).Enabled := True and (ReadOnly=False);
  end;
  Cmp := Self.FindComponent('InsertRecBtn');
  if Cmp <>nil then begin
    if (Cmp is TSpeedButton) then (Cmp as TSpeedButton).Enabled := True and (ReadOnly=False);
  end;
end;

procedure TFrmBaseEdt.CutDtlRecord(View: TcxGridDBTableView);
var
  Cmp:TComponent;
  Row,Col:Integer;
  Dt:TDataSet;
  Fld:string;
begin
  if ReadOnly then Exit;
  if Assigned(View)=False then begin
    Cmp := Self.FindComponent('View1');
    if Assigned(Cmp)=False then raise Exception.Create('内存中无法定位表格.');
    if not (Cmp is TcxGridDBTableView) then raise Exception.Create('对象类型不匹配,无法进行后续操作.');
    View := Cmp as TcxGridDBTableView;
  end;
  if View.Controller.SelectedRowCount=0 then
    raise Exception.Create('要复制数据,请先选择要复制的行.');
  Dt := View.DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('无法访问表格的数据集.');
  If Dt.Active=False then Exit;

  if Assigned(ClipQry)=False then begin
    ClipQry := TADOQuery.Create(Self);
    ClipQry.Connection := SvData.ADOC;
    ClipQry.LockType := ltBatchOptimistic;
  end;
  if ClipQry.Active then ClipQry.Close;
  ClipQry.SQL.Clear;
  ClipQry.SQL.Text := 'Select Top 0 * From '+ DtlTbl;
  ClipQry.Open;
  For Row:=0 to View.Controller.SelectedRowCount -1 do begin
    ClipQry.Append;
    for Col := 0 to View.ColumnCount - 1 do begin
      Fld := View.Columns[Col].DataBinding.FieldName;
      if SameText('ID',Fld) then Continue;   //ID字段不复制
      if ClipQry.FindField(Fld)<>nil then begin
        if not (ClipQry.State in [dsInsert,dsEdit]) then ClipQry.Edit;
        ClipQry.FieldByName(Fld).Value := View.Controller.SelectedRows[Row].Values[Col];
      end;
    end;
  end;
  if ClipQry.State in [dsInsert,dsEdit] then ClipQry.Post;
  View.Controller.DeleteSelection;
  ReSortMxDataForXH(TCustomADODataSet(Dt),'序号');  //对数据集进行排序(重新整理序号列)
  Cmp := Self.FindComponent('PasteRecBtn');
  if Cmp <>nil then begin
    if (Cmp is TSpeedButton) then (Cmp as TSpeedButton).Enabled := True and (ReadOnly=False);
  end;
  Cmp := Self.FindComponent('InsertRecBtn');
  if Cmp <>nil then begin
    if (Cmp is TSpeedButton) then (Cmp as TSpeedButton).Enabled := True and (ReadOnly=False);
  end;
end;

procedure TFrmBaseEdt.cxLblStateClick(Sender: TObject);
begin
  inherited;
  ShowSignRSFrame(Sender);   //显示签审结果Frame
end;

procedure TFrmBaseEdt.PasteDtlRecord(View:TcxGridDBTableView;Silens:Boolean); //从自有剪切板中粘贴明细记录
var
  Cmp:TComponent;
  Cnt:Integer;
  Dt:TDataSet;
begin
  if ReadOnly then Exit;
  if Assigned(View)=False then begin
    Cmp := Self.FindComponent('View1');
    if Assigned(Cmp)=False then raise Exception.Create('内存中无法定位表格.');
    if not (Cmp is TcxGridDBTableView) then raise Exception.Create('对象类型不匹配,无法进行后续操作.');
    View := Cmp as TcxGridDBTableView;
  end;
  Dt := View.DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('无法访问表格的数据集.');
  If Dt.Active=False then Exit;

  if Assigned(ClipQry)=False then raise Exception.Create('请先F6复制数据,然后按F7粘贴数据.');
  if ClipQry.Active=False then raise Exception.Create('用于存储临时复制数据的对象未打开');
  View.Controller.ClearSelection;
  Cnt :=0 ;
  ClipQry.First;
  while not ClipQry.Eof do begin
    inc(Cnt);
    Dt.Append;
    CopyRecord(ClipQry,Dt,'序号;ID');
    if Dt.State in [dsInsert,dsEdit] then Dt.Post;
    ClipQry.Next;
  end;
  if Silens=False then begin
    MessageInformation('总共粘贴了('+IntToStr(Cnt)+')条记录');
  end;
end;

procedure TFrmBaseEdt.InsertDtlRecord(View: TcxGridDBTableView);
var
  Cmp:TComponent;
  Cnt,Idx:Integer;
  Dt:TDataSet;
  ThisXH,XH,toXH:string;
begin
  if ReadOnly then Exit;
  if Assigned(View)=False then begin
    Cmp := Self.FindComponent('View1');
    if Assigned(Cmp)=False then raise Exception.Create('内存中无法定位表格.');
    if not (Cmp is TcxGridDBTableView) then raise Exception.Create('对象类型不匹配,无法进行后续操作.');
    View := Cmp as TcxGridDBTableView;
  end;
  if View.Controller.SelectedRowCount<>1 then begin
    raise Exception.Create('请确定要插入期前面的记录行,不要多选.');
  end;
  Dt := View.DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('无法访问表格的数据集.');
  If Dt.Active=False then Exit;
  if Assigned(ClipQry)=False then raise Exception.Create('请先F6复制数据,然后按F7粘贴数据.');
  if ClipQry.Active=False then raise Exception.Create('用于存储临时复制数据的对象未打开');

  ThisXH := GetSS(Dt,'序号');
  Cnt := ClipQry.RecordCount;
  TCustomADODataSet(Dt).Sort := '';
  Dt.First;
  while not Dt.Eof do begin
    XH := GetSS(Dt,'序号');
    if XH>=ThisXH then begin
      toXH := LeftWith0(StrToIntDef(XH,0)+Cnt,4);
      SampleData(Dt,'序号',toXH);
      if Dt.State in [dsInsert,dsEdit] then Dt.Post;
    end;
    Dt.Next;
  end;
  ClipQry.First;
  for Idx := StrToIntDef(ThisXH,0) to StrToIntDef(ThisXH,0)+Cnt -1 do begin
    Dt.Append;
    CopyRecord(ClipQry,Dt,'序号;ID');
    SampleData(Dt,'序号',LeftWith0(Idx,4));
    if Dt.State in [dsInsert,dsEdit] then Dt.Post;
    ClipQry.Next;
  end;
  TCustomADODataSet(Dt).Sort := '序号';
  MessageInformation('总共插入了('+IntToStr(Cnt)+')条记录');
end;

procedure TFrmBaseEdt.MoveUpRecord(Dt:TCustomADODataSet);  //向上移记录
var
  ThisXH,toXH,XH:String;
begin        //上移
  inherited;
  if Dt.Active=False then Exit;
  if Dt.RecordCount<=1 then Exit;
  if Dt.FindField('序号')=nil then raise Exception.Create('未发现"序号"字段,无法操作!');
  ThisXH := Trim(Dt.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)<=1 then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)-1,4);
  Dt.DisableControls;
  try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    while not Dt.Eof do begin
      XH := Trim(Dt.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(Dt,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(Dt,'序号',toXH);
      end;
      if Dt.State in [dsInsert,dsEdit] then Dt.Post;
      Dt.Next;
    end;
    TCustomADODataSet(Dt).Sort := '序号';
    Dt.Locate('序号',toXH,[]);
  finally
    Dt.EnableControls;
  end;
end;

procedure TFrmBaseEdt.MsgPnlClick(Sender: TObject);
begin
  inherited;
  MsgPnl.HidePnl;
end;

procedure TFrmBaseEdt.MoveDnRecord(Dt:TCustomADODataSet);  //向下移记录
var
  ThisXH,toXH,XH:String;
begin      //下移
  inherited;
  if Dt.Active=False then Exit;
  if Dt.RecordCount<=1 then Exit;
  if Dt.FindField('序号')=nil then raise Exception.Create('未发现"序号"字段,无法操作!');
  ThisXH := Trim(Dt.FieldByName('序号').AsString);
  if StrToIntDef(ThisXH,0)>=Dt.RecordCount then Exit;
  toXH := LeftWith0(StrToIntDef(ThisXH,0)+1,4);
  Dt.DisableControls;
  try
    TCustomADODataSet(Dt).Sort := '';
    Dt.First;
    while not Dt.Eof do begin
      XH := Trim(Dt.FieldByName('序号').AsString);
      if SameText(XH,toXH) then begin
        SampleData(Dt,'序号',ThisXH);
      end else
      if SameText(XH,ThisXH) then begin
        SampleData(Dt,'序号',toXH);
      end;
      if Dt.State in [dsInsert,dsEdit] then Dt.Post;
      Dt.Next;
    end;
    TCustomADODataSet(Dt).Sort := '序号';
    Dt.Locate('序号',toXH,[]);
  finally
    Dt.EnableControls;
  end;
end;

procedure TFrmBaseEdt.FreshExamineInfo(Lv:Integer);   //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
var
  QsState,CurSignMain:string;
  CanEdit:Boolean;
begin
  if cdsMain.FindField('签审状态')=nil then Begin
    if GetFldValue('sysobjects','xtype','name='+addYH(MainTbl))<>'U' then Exit;  //如果主表不是数据表
    RunSQL(Format('ALTER TABLE %s ADD 签审状态 varchar(50) NULL ',[MainTbl]));
    Exit;
  End;
  QsState := GetSS(cdsMain,'签审状态');   //签审状态:未提交，待审，审批中，已退回，已通过，已中止
  if QsState='' then QsState:='未提交';
  CurSignMain := GetDataCurSignMan(BllName,MainTbl,KeyFld,OpenNo);      //获取数据当前正在请求谁主审,主审人
  cxLblState.Caption := Format('状态:%s --> %s ',[QsState,CurSignMain]);
  cxLblState2.Caption := cxLblState.Caption;
  SubmitBtn.Enabled := DataCanEdit(Self,cdsMain,'') and (isReadOnly=False);  //是否有编辑本数据的权限
  if (isReadOnly=False) then begin
    if SameText(YWYMC,PuserName) then begin //如果是本人的单据
      if MyPos(QsState,'未提交,已提交,待审,撤消,已撤消,已退回,变更',',')>0 then Begin
        SubmitBtn.Enabled := True;       //本人的数据，并且不在审批中，开启提交按钮
      end else begin
        SubmitBtn.Enabled := False;      //已处理审批中状态
      end;
    end;
  end;

  if Pos(PuserName,CurSignMain)=0 then begin  //如果不是当前主签审人
    QSBtn.Enabled := False;
  end;
  if ManisLastSigner(PuserName,BllName,MainTbl,KeyFld,OpenNo)=True then begin   //如果当前用户已签审过，并且是最后一个签审人,可以撤消签审
    unQSBtn.Enabled := True;
  end else begin
    unQSBtn.Enabled := False;
  end;

  if SameText('已通过',QsState) then Begin
    QSBtn.Enabled := False;
  End;
  if SameText('撤消',QsState) or SameText('已撤消',QsState) then Begin
    QSBtn.Enabled := False;
    unQSBtn.Enabled := False;
  End;
  
  CanEdit := GetCanEditByQsState(BllName,ClassName,QsState,QSImg);    //根据签审状态返回单据是否可编辑,同时设置QsImg的图片
  if BllState in [btReadOnly,btExamine] then begin
    CanEdit := False;  //只读或审批模式时，不允许编辑
  end;
  if isReadOnly then  CanEdit := False;

  if CanEdit and (DataCanEdit(Self,cdsMain,BllName)=False) then begin
    CanEdit := False;
  end;

  if isNew then begin
    CanEdit := True;
    if BllState in [btExamine] then
      CanEdit := False;
  end;

  if BllState = btForceEdit then begin  //如果是强制编辑状态
    CanEdit := True;
  end;

  if canEdit=False then begin
    if Pos('【只读】',Self.Caption)=0 then Self.Caption := Self.Caption+'【只读】';
  end;

  if Lv>0 then begin
    SetColor(Self,CanEdit);  //设置是否只读
    if CanEdit=False then begin
      DisablecdsDtlData;  //禁止修改明细数据
    end;
    OnAfterSetColor(CanEdit);    //当SetColor后执行的事件
  end;
end;

procedure TFrmBaseEdt.FreshTJBtnInfo;  //刷新提交按钮的信息
var
  KQTJ,HasTJ:Boolean;
begin
  KQTJ := BillIsOpenSubmit(BllName,ClassName);  //单据是否开启了提交功能
  SubmitBtn.Visible := KQTJ;
  if KQTJ=False then Exit;

  HasTJ := False;
  if cdsMain.Active then begin
    if cdsMain.FindField('提交')=nil then Begin
      if GetFldValue('sysobjects','xtype','name='+addYH(MainTbl))='U' then Begin  //如果主表不是数据表
        RunSQL(format('ALTER TABLE %s ADD 提交 bit null',[MainTbl]));
      End else begin
        SubmitBtn.Enabled := False;   //不能添加提交字段，禁用该按钮
        AutoPanel2.RePostionPnlButton();  //重新排版按钮
      end;
    End else begin
      HasTJ := GetBB(cdsMain,'提交');
    end;
  end;
  if HasTJ=False then begin
    SubmitBtn.Caption := '提交(&M)';
  end else begin
    SubmitBtn.Caption := '撤消提交(&M)';
  end;
end;

Procedure TFrmBaseEdt.QSBtnClick(Sender: TObject);
var
  qsState:string;
begin
  if Modi then begin
    SaveBtn.Click;
  end;
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  qsState := ExaminBill(ExTaskID,BllName,MainTbl,KeyFld,OpenNo,QrPass);
  if qsState='' then Exit;
  SampleData(cdsMain,'签审状态',qsState);
  FreshExamineInfo(0);   //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
  QSBtn.Enabled := False;
  unQSBtn.Enabled := True;
  Modi := False;
end;

procedure TFrmBaseEdt.unQSBtnClick(Sender: TObject);
var
  qsState:string;
  AllowUnQS:Boolean;  //是否允许撤消签审
begin
  SaveOprDaily(Sender,MainTbl,OpenNo);   //保存操作记录
  AllowUnQS := False;
  qsState := GetSS(cdsMain,'签审状态');
  if SameText('审批中',QsState) OR SameText('已通过',QsState) OR SameText('已中止',QsState)  then begin
    AllowUnQS:=True;
  end;
  if AllowUnQS=False then begin
    MessageConfirmation(Format('当前单据的签审状态为【%s】,无需撤消签审！',[qsState]));
    Abort;
    Exit;
  end;
  if MessageYesCancel('确认要将当前单据撤消至未签审状态吗？')<>mrYes then Begin
    Abort;
    Exit;
  End;

  DSQL.Clear;
  DSQL.Add('UPDATE 签审任务列表 ');
  DSQL.Add('  SET 是否已审=1, ');
  DSQL.Add('      更新时间=GETDATE(), ');
  DSQL.Add('      签审签名=签审签名+' +addYH('-已撤消')+ ', ');
  DSQL.Add('      签审结论='+addYH(PuserName+'->撤消'));
  DSQL.Add('WHERE ISNULL(是否已审,0)=1' );
  DSQL.Add('  AND 单据名称='+ADDYH(BllName) );
  DSQL.Add('  AND 单据号码='+ADDYH(OpenNo) );
  DSQL.Add('  ');

  DSQL.Add('UPDATE 签审任务列表 ');
  DSQL.Add('  SET 是否已审=1, ');
  DSQL.Add('      签审日期=GETDATE(), ');
  DSQL.Add('      更新时间=GETDATE(), ');
  DSQL.Add('      签审签名=' +addYH(PUserName+'-已撤消')+ ', ');
  DSQL.Add('      签审结论='+addYH(PuserName+'->撤消')+ ', ');
  DSQL.Add('      签审意见='+addYH('撤消签审') );
  DSQL.Add('WHERE ISNULL(是否已审,0)=0' );
  DSQL.Add('  AND 单据名称='+ADDYH(BllName) );
  DSQL.Add('  AND 单据号码='+ADDYH(OpenNo) );
  DSQL.Add('  ');

  DSQL.Add(Format('UPDATE %s SET 签审状态=''%s'',提交=0 WHERE %s=''%s'' ',[MainTbl,'已撤消',KeyFld,OpenNo]));   //更新单据的签审状态
  RunSQL(DSQL);
  SampleData(cdsMain,'签审状态','已撤消');
  SampleData(cdsMain,'提交',False);
  FreshExamineInfo(0);   //刷新审批信息  0:仅刷新状态；1:刷新状态并且刷新控件
  QSBtn.Enabled := False;
  unQSBtn.Enabled := False;
  Modi := False;
end;

procedure TFrmBaseEdt.reFreshLinkTbl(sNo: string);   //重新刷新LinkTbl
var
  QTmp:TADOQuery;
  TranSQL:string;
begin
  if not (Assigned(LinkTbl) and LinkTbl.Active) then Exit;
  if LinkTbl.FindField(KeyFld)=nil then Exit;
  if not (LinkTbl is TADOQuery) then Exit;
  
  QTmp:=CreateAdoQ();
  try
    TranSQL:=Format('%s=''%s''',[KeyFld,sNo]);
    QTmp.SQL.Assign(TADOQuery(LinkTbl).SQL);
    ReplaceSQLSet(QTmp,TranSQL);
    try
      QTmp.Open;
      if QTmp.RecordCount>0 then begin
        if LinkTbl.Locate(KeyFld,sNo,[])=True then begin
          CopyRecord(QTmp,LinkTbl);
          if LinkTbl.State in [dsInsert,dsEdit] then LinkTbl.Post;
        end else begin
          if TADOQuery(LinkTbl).LockType=ltBatchOptimistic then begin
            LinkTbl.Append;
            CopyRecord(QTmp,LinkTbl);
            if LinkTbl.State in [dsInsert,dsEdit] then LinkTbl.Post;
          end else begin
            LinkTbl.First;
          end;
        end;
      end;
    except
    end;
  finally
    QTmp.Free;
  end;

end;

end.
