unit CTDmx_XPRK;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, Buttons, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ADODB,
  cxDropDownEdit, cxCalendar, cxCurrencyEdit, Math, AutoGrpBox, cxSplitter;

type
  TFrmCtdmxXPRK = class(TFrmBase)
    PnlTitle: TAutoPanel;
    AutoPanel2: TAutoPanel;
    Label1: TLabel;
    DDHBox: TcxTextEdit;
    Label2: TLabel;
    HXZWMCBOX: TcxTextEdit;
    Label3: TLabel;
    CPGGBox: TcxTextEdit;
    BtnAddRow: TSpeedButton;
    BtnDelRow: TSpeedButton;
    PnlTool: TAutoPanel;
    cdsDtl: TADOQuery;
    dsDtl: TDataSource;
    OpenTimer: TTimer;
    SaveBtn: TBitBtn;
    ExitBtn: TBitBtn;
    btn1: TSpeedButton;
    btnToPrev: TBitBtn;
    btnToNext: TBitBtn;
    Label4: TLabel;
    ColorBox: TcxTextEdit;
    btnRQ: TSpeedButton;
    Label5: TLabel;
    XPSBox: TcxTextEdit;
    Label6: TLabel;
    ddsBox: TcxTextEdit;
    GrpCust: TAutoGrpBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1Date: TcxGridDBColumn;
    View1TEAM: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1CPS: TcxGridDBColumn;
    View1MAN: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    GrpSMdata: TAutoGrpBox;
    cxSplitter1: TcxSplitter;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Lv2: TcxGridLevel;
    cdsSM: TADOQuery;
    dsSM: TDataSource;
    View2GX: TcxGridDBColumn;
    View2RQ: TcxGridDBColumn;
    View2SL: TcxGridDBColumn;
    View2RY: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure ExitBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BtnAddRowClick(Sender: TObject);
    procedure BtnDelRowClick(Sender: TObject);
    procedure cdsDtlAfterEdit(DataSet: TDataSet);
    procedure btn1Click(Sender: TObject);
    procedure btnToPrevClick(Sender: TObject);
    procedure btnToNextClick(Sender: TObject);
    procedure btnRQClick(Sender: TObject);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    FModi:Boolean;
    FEdtType:string;
    procedure SetEdtType(const Value:string);
    procedure SetModi(const Value:Boolean);
    procedure SaveCurData;  //保存当前数据
    procedure reOpenMainDt;  //重新打开主表来刷新数据
    function GetEdtTypeCaption():string;   //返回编辑标题
    procedure ApplyEdtType;  //应用编辑类型
    function ChkecSLFldisZero():Boolean;  //如果检查数据类型的字段数值皆为零,返回True
    procedure OpenCdsSM;  //打开扫码数据
  public
    { Public declarations }
    MainDt:TDataSet;
    procedure OpenData;  //打开数据
    property EdtType:string read FEdtType write SetEdtType;
    property Modi:Boolean read FModi write SetModi;
  end;

function EdtCtdmxXPRk(aMainDT:TDataSet;aEdtType:string):Boolean;
function GetPDTable(sEType:string;out sLX:string):string;

function GetScglRealTBL(EdtType:string):string;  //返回要编辑的表名
function GetScglSLFld(EdtType:string): string;   // 返回要编辑的数量字段
function GetScglCPFld(EdtType:string):string;   //返回要编辑的次品字段
function GetScglRQFld(EdtType:string):string;   //返回要编辑的日期字段
function GetScglGxMc(EdtType:string):string;   //返回对应的工序名称


var
  FrmCtdmxXPRK: TFrmCtdmxXPRK;

implementation

uses Sv_Data, MyPublic, Values, Sel_CTDMx, Sel_DateDlg, Set_Color;

{$R *.dfm}


function GetPDTable(sEType:string;out sLX:string):string;
var
  sTBL:string;
begin
  if Pos('绣片',sEType)>0 then begin
    sTBL:='生产_绣片数';
    sLX:='绣片';
  end else
  if Pos('防尘',sEType)>0 then begin
    sTBL:='生产_防尘袋数';
    sLX:='防尘袋';
  end else
  if Pos('裁剪',sEType)>0 then begin
    sTBL:='生产_裁剪数';
    sLX:='裁剪';
  end else
  if Pos('缝纫',sEType)>0 then begin
    sTBL:='生产_缝纫数';
    sLX:='缝纫';
  end else
  if Pos('首检',sEType)>0 then begin
    sTBL:='生产_检验数';
    sLX:='首检';
  end else
  if Pos('检验',sEType)>0 then begin
    sTBL:='生产_检验数';
    sLX:='检验';
  end else
  if Pos('包装',sEType)>0 then begin
    sTBL:='生产_包装数';
    sLX:='包装';
  end else begin
//    MessageError(Format('未知的类型[%s]',[sEType]));
  end;
  Result:=sTBL;
end;

{ TFrmCTDmxPrt }

function EdtCtdmxXPRk(aMainDT:TDataSet;aEdtType:string):Boolean;
begin
  FrmCtdmxXPRK := TFrmCtdmxXPRK.Create(Application);
  FrmCtdmxXPRK.MainDt:=aMainDT;
  FrmCtdmxXPRK.EdtType:=aEdtType;
  Result:=FrmCtdmxXPRK.ShowModal=mrOk;
  FrmCtdmxXPRK.Free;
end;


procedure TFrmCtdmxXPRK.btn1Click(Sender: TObject);
var
  oldFromID,NewFromID:string;
  Mark:TBookmark;
begin
  inherited;
  oldFromID := GetSS(MainDt,'ID');
  NewFromID := SelCtDMx(oldFromID,TADOQuery(MainDT));   //返回选择的ID
  if NewFromID<>'' then begin
    Mark := MainDt.GetBookmark;
    if Modi then SaveCurData;  //保存当前已修改的数据
    if MainDt.Locate('ID',NewFromID,[])=True then Begin
      OpenData;
    End else begin
      MainDt.GotoBookmark(Mark);
    end;
  end;
end;

procedure TFrmCtdmxXPRK.BtnAddRowClick(Sender: TObject);
begin
  inherited;
  cdsDtl.Append;
end;

procedure TFrmCtdmxXPRK.BtnDelRowClick(Sender: TObject);
begin
  inherited;
  View1.Controller.DeleteSelection;
end;

procedure TFrmCtdmxXPRK.btnRQClick(Sender: TObject);
var
  toDate:TDateTime;
  Idx,Kdx:Integer;
  sID:string;
  Mark:TBookmark;
begin
  inherited;
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then Exit;
  if View1.Controller.SelectedRowCount<=1 then View1.Controller.SelectAll;
  toDate:=GetDD(cdsDtl,GetScglRQFld(EdtType));
  if SelDateDlg(toDate)=False then Exit;    //选择日期
  Mark:=cdsDtl.GetBookmark;
  View1.BeginUpdate;
  try
    for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
      sID:=toS(toI(View1.Controller.SelectedRows[Idx].Values[Kdx]));
      if cdsDtl.Locate('ID',sID,[])=True then begin
        SampleData(cdsDtl,GetScglRQFld(EdtType),toDate,True);
        if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      end;
    end;
    if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark);
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmCtdmxXPRK.btnToNextClick(Sender: TObject);
begin
  inherited;
  try
    if Modi then SaveCurData;  //保存当前数据
  except
  end;
  if not MainDt.Eof then begin
    MainDt.Next;
    OpenData;
  end;
  if MainDt.Eof then begin
    btnToPrev.Enabled := True;
    btnToNext.Enabled := False;
  end;
end;

procedure TFrmCtdmxXPRK.btnToPrevClick(Sender: TObject);
begin
  inherited;
  try
    if Modi then SaveCurData;  //保存当前数据
  except
  end;
  if not MainDt.Bof then begin
    MainDt.Prior;
    OpenData;
  end;
  if MainDt.Bof then begin
    btnToPrev.Enabled := False;
    btnToNext.Enabled := True;
  end;
end;

procedure TFrmCtdmxXPRK.cdsDtlAfterEdit(DataSet: TDataSet);
begin
  inherited;
  Modi := True;
end;

procedure TFrmCtdmxXPRK.cdsDtlNewRecord(DataSet: TDataSet);
begin
  if Assigned(MainDt)=False then raise Exception.Create('数据对象不能访问！');
  if MainDt.Active=False then raise Exception.Create('数据对象没有打开。');

  SampleData(cdsDtl,'LDUUID',MainDt,'UUID');
  SampleData(cdsDtl,'LDid',MainDt,'ID');
  SampleData(cdsDtl,GetScglRQFld(EdtType),Date,True);
  SampleData(cdsDtl,'经办人',PuserName);
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  cdsDtl.Edit;
end;

function TFrmCtdmxXPRK.ChkecSLFldisZero: Boolean;    //如果检查数据类型的字段数值皆为零,返回True
var
  isAllZero:Boolean;
  Idx:Integer;
begin
  Result:=False;
  if cdsDtl.Active=False then Exit;
  isAllZero:=True;
  for Idx:=0 to cdsDtl.FieldCount-1 do begin
    if SameText('ID',cdsDtl.Fields[Idx].FieldName)=True then Continue;
    if cdsDtl.Fields[Idx].DataType in [ftInteger,ftFloat] then begin
      if cdsDtl.Fields[Idx].AsFloat<>0 then begin
        isAllZero:=False;
        Break;
      end;
    end;
  end;
  Result:=isAllZero;
end;

procedure TFrmCtdmxXPRK.ExitBtnClick(Sender: TObject);
begin
//  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmCtdmxXPRK.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modi then begin
    case MessageYesNo('数据已经修改，需要保存数据吗？') of
      mrYes: SaveBtn.Click;
      mrCancel: CanClose := False;
    end;
  end;
  inherited;
end;

function TFrmCtdmxXPRK.GetEdtTypeCaption():string;   //返回编辑标题
var
  sCap:string;
begin //绣片排单,绣片完成,绣片入库,绣片出库,防尘排单,防尘完成,缝纫排单,缝纫完成,检验完成,包装排单,包装完成
  if EdtType='绣片排单' then begin
    sCap:='绣片排单';
    if HasRight('AllowEditXPPD')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='绣片完成' then begin
    sCap:='绣片完成';
    if HasRight('AllowEditXPWC')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='绣片生产入库' then begin
    sCap:='绣片生产入库';
    if HasRight('AllowEditXPSCRK')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='绣片生产出库' then begin
    sCap:='绣片生产出库';
    if HasRight('AllowEditXPSCCK')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='绣片入库' then begin
    sCap:='绣片入库';
    if HasRight('AllowEditXPRK')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='绣片出库' then begin
    sCap:='绣片出库';
    if HasRight('AllowEditXPCK')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='防尘排单' then begin
    sCap:='防尘袋排单';
    if HasRight('AllowEditFCPD')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='防尘完成' then begin
    sCap:='防尘袋完成';
    if HasRight('AllowEditFCWC')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='裁剪排单' then begin
    sCap:='裁剪排单';
    if HasRight('AllowEditCJPD')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='裁剪完成' then begin
    sCap:='裁剪完成';
    if HasRight('AllowEditCJWC')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else

  if EdtType='缝纫排单' then begin
    sCap:='缝纫排单';
    if HasRight('AllowEditFRPD')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='缝纫完成' then begin
    sCap:='缝纫完成';
    if HasRight('AllowEditFRWC')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='检验完成' then begin
    sCap:='检验完成';
    if HasRight('AllowEditJYWC')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='包装排单' then begin
    sCap:='包装排单';
    if HasRight('AllowEditPKPD')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='包装完成' then begin
    sCap:='包装完成';
    if HasRight('AllowEditPKWC')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else
  if EdtType='包装出货' then begin
    sCap:='包装出货';
    if HasRight('AllowEditPKCH')=False then begin
      SetColor(Self,False);
      sCap:=sCap+'【只读】';
      BtnAddRow.Enabled:=False;
      BtnDelRow.Enabled:=False;
      btnRQ.Enabled:=False;
    end;
  end else begin
    CopyTo(EdtType);
    MessageError(Format('编辑类型【%s】不在设计范围,请联系系统管理员增加.',[EdtType]));
  end;
  Result:=sCap;
end;

function GetScglRealTBL(EdtType:string):string;  //返回要编辑的表名
var
  sTBL:string;
begin
  if Pos('绣片',EdtType)>0 then begin
    sTBL:='生产_绣片数';
  end else
  if Pos('防尘',EdtType)>0 then begin
     sTBL:='生产_防尘袋数';
  end else
  if Pos('裁剪',EdtType)>0 then begin
     sTBL:='生产_裁剪数';
  end else
  if Pos('缝纫',EdtType)>0 then begin
     sTBL:='生产_缝纫数';
  end else
  if Pos('首检',EdtType)>0 then begin
     sTBL:='生产_检验数';
  end else
  if Pos('检验',EdtType)>0 then begin
     sTBL:='生产_检验数';
  end else
  if Pos('包装',EdtType)>0 then begin
     sTBL:='生产_包装数';
  end;
  Result:=sTBL;
end;


function GetScglSLFld(EdtType:string): string;       // 返回要编辑的数量字段
var
  sFld:string;
begin //绣片排单,绣片完成,绣片入库,绣片出库,防尘排单,防尘完成,缝纫排单,缝纫完成,检验完成,包装排单,包装完成
  if (EdtType='绣片排单')then begin
    sFld:='排单数';
  end else
  if (EdtType='绣片完成') OR (EdtType='绣片')   then begin
    sFld:='完成片数';
  end else
  if EdtType='绣片生产入库' then begin
    sFld:='生产入库片数';
  end else
  if EdtType='绣片生产出库' then begin
    sFld:='生产出库片数';
  end else
  if EdtType='绣片入库' then begin
    sFld:='入库片数';
  end else
  if EdtType='绣片出库' then begin
    sFld:='出库片数';
  end else
  if (EdtType='防尘排单') then begin
    sFld:='排单数';
  end else
  if (EdtType='防尘完成') OR (EdtType='防尘袋') then begin
    sFld:='完成数';
  end else
  if (EdtType='裁剪排单') then begin
    sFld:='排单数';
  end else
  if (EdtType='裁剪完成') OR (EdtType='裁剪') then begin
    sFld:='完成数';
  end else
  if (EdtType='缝纫排单') then begin
    sFld:='排单数';
  end else
  if (EdtType='缝纫完成') OR (EdtType='缝纫') then begin
    sFld:='完成数';
  end else
  if (EdtType='首检完成') OR (EdtType='首检') then begin
    sFld:='首检数';
  end else
  if (EdtType='检验完成') OR (EdtType='检验') then begin
    sFld:='完成数';
  end else
  if (EdtType='包装排单') then begin
    sFld:='排单数';
  end else
  if (EdtType='包装完成') OR (EdtType='包装')  then begin
    sFld:='完成数';
  end else
  if EdtType='包装出货' then begin
    sFld:='出货数';
  end else begin
    sFld:='';
  end;
  Result:=sFld;
end;

function GetScglCPFld(EdtType:string):string;   //返回要编辑的次品字段
var
  sFld:string;
begin //绣片排单,绣片完成,绣片入库,绣片出库,防尘排单,防尘完成,缝纫排单,缝纫完成,检验完成,包装排单,包装完成
  if MyPos(EdtType,'绣片完成,裁剪完成,缝纫完成,检验完成,包装完成,绣片,裁剪,缝纫,检验,包装',',')>0 then Begin
    sFld:='完成次品数';
  end else
  if MyPos(EdtType,'首检完成')>0 then begin
    sFld:='首检次品数';
  end else begin
    sFld:='';
  end;
  Result:=sFld;
end;

function GetScglRQFld(EdtType:string):string;   //返回要编辑的日期字段
var
  sFld:string;
begin //绣片排单,绣片完成,绣片入库,绣片出库,防尘排单,防尘完成,缝纫排单,缝纫完成,检验完成,包装排单,包装完成
  if (EdtType='绣片排单') OR (EdtType='绣片') then begin
    sFld:='排单日期';
  end else
  if EdtType='绣片完成' then begin
    sFld:='完成日期';
  end else
  if EdtType='绣片生产出库' then begin
    sFld:='生产出库日期';
  end else
  if EdtType='绣片入库' then begin
    sFld:='入库日期';
  end else
  if EdtType='绣片出库' then begin
    sFld:='出库日期';
  end else
  if (EdtType='防尘排单') then begin
    sFld:='排单日期';
  end else
  if (EdtType='防尘完成') OR (EdtType='防尘袋') then begin
    sFld:='完成日期';
  end else
  if (EdtType='裁剪排单') then begin
    sFld:='排单日期';
  end else
  if (EdtType='裁剪完成') OR (EdtType='裁剪') then begin
    sFld:='完成日期';
  end else
  if (EdtType='缝纫排单') then begin
    sFld:='排单日期';
  end else
  if (EdtType='缝纫完成') OR (EdtType='缝纫') then begin
    sFld:='完成日期';
  end else
  if (EdtType='首检完成') OR (EdtType='首检') then begin
    sFld:='完成日期';
  end else
  if (EdtType='检验完成') OR (EdtType='检验') then begin
    sFld:='完成日期';
  end else
  if (EdtType='包装排单') then begin
    sFld:='排单日期';
  end else
  if (EdtType='包装完成') OR (EdtType='包装') then begin
    sFld:='完成日期';
  end else
  if EdtType='包装出货' then begin
    sFld:='出货日期';
  end;
  Result:=sFld;
end;

function GetScglGxMc(EdtType:string):string;   //返回对应的工序名称
var
  sGx:string;
  Qry:TADOQuery;
begin //绣片排单,绣片完成,绣片入库,绣片出库,防尘排单,防尘完成,缝纫排单,缝纫完成,检验完成,包装排单,包装完成
  Result:='';
  Qry:=CreateAdoQ(ltBatchOptimistic);
  try
    Qry.SQL.Text:='SELECT 工序名称,排单阶段 FROM F_车间工序 ';
    Qry.SQL.Add('WHERE 排单阶段 LIKE '+AddYH('%'+EdtType+'%'));
    Qry.SQL.Add('ORDER BY 编码');
    Qry.Open;
    if Qry.RecordCount>0 then begin
      Qry.First;
      sGx:=GetSS(Qry,'工序名称');
    end else begin
      sGx:='';
    end;
    Result:=sGx;
  finally
    Qry.Free;
  end;

//  if EdtType='绣片完成' then begin
//    sGx:='绣花';
//  end else
//  if EdtType='绣片入库' then begin
//    sGx:='仓库';
//  end else
//  if EdtType='绣片出库' then begin
//    sGx:='仓库2';
//  end else
//  if EdtType='缝纫完成' then begin
//    sGx:='缝制';
//  end else
//  if (EdtType='首检完成') OR (EdtType='首检') then begin
//    sGx:='首检';
//  end else
//  if (EdtType='检验完成') OR (EdtType='检验') then begin
//    sGx:='尾检';
//  end else
//  if EdtType='包装完成' then begin
//    sGx:='包装';
//  end else
//  if EdtType='绣花生产出库' then begin
//    sGx:='绣花出库';
//  end else begin
//    sGx:='!@#$';
//  end;
//  Result:=sGx;
end;

procedure TFrmCtdmxXPRK.ApplyEdtType;  //应用编辑类型
var
  RqFld,slFld,cpFld:string;
begin
  RqFld:=GetScglRQFld(EdtType);
  slFld:=GetScglSLFld(EdtType);
  cpFld:=GetScglCPFld(EdtType);
  View1Date.Visible:=(RqFld>'');
  View1SL.Visible:=(slFld>'');
  View1CPS.Visible:=(cpFld>'');
  if RqFld>'' then begin
    View1Date.DataBinding.FieldName:=RqFld;
    View1Date.Caption:=RqFld;
  end;
  if slFld>'' then begin
    View1SL.DataBinding.FieldName:=slFld;
    View1SL.Caption:=slFld;
  end;
  if cpFld>'' then begin
    View1CPS.DataBinding.FieldName:=cpFld;
    View1CPS.Caption:=cpFld;
  end;
end;


procedure TFrmCtdmxXPRK.OpenCdsSM;  //打开扫码数据
var
  LDuuid,sGX,TranSQL:string;
begin
  LDuuid := GetSS(MainDt,'uuid');
  sGx:=GetScglGxMc(EdtType);
  if sGX='' then Exit;
  TranSQL:=Format('LDUUID=''%s'' AND 工序名称=''%s'' ',[LDuuid,sGX]);
  try
    ReplaceSQLSet(cdsSM,TranSQL);
    cdsSM.Open;
  except on E: Exception do
    ShowADOCError(cdsSM,E);
  end;
end;

procedure TFrmCtdmxXPRK.OpenData;  //打开数据
var
  LDuuid,TranSQL,SLFld,CPFld,RQFld:string;
begin
  try
    View1.BeginUpdate;
    ApplyEdtType;  //应用编辑类型
    cdsDtl.DisableControls;
    BtnAddRow.Enabled := False;
    BtnDelRow.Enabled := False;
    btnRQ.Enabled := False;

    if Assigned(MainDt) and MainDt.Active then begin
      DDHBox.Text := GetSS(MainDt,'订单号');
      HXZWMCBOX.Text := GetSS(MainDt,'花型中文名称');
      CPGGBox.Text := GetSS(MainDt,'产品规格');
      ColorBox.Text := GetSS(MainDt,'颜色');
      ddsBox.Text:= GetSS(MainDt,'数量')+GetSS(MainDt,'数量单位');
      XPSBox.Text:= GetSS(MainDt,'绣片计划数');

      SLFld:=GetScglSLFld(EdtType);     // 返回要编辑的数量字段
      CPFld:=GetScglCPFld(EdtType);     //返回要编辑的次品字段
      RQFld:=GetScglRQFld(EdtType);
      if RQFld='' then RQFld:='1';
      
      LDuuid := GetSS(MainDt,'uuid');
      if CPFld='' then begin
        TranSQL:=Format('LDuuid=''%s'' and ISNULL(%s,0)<>0',[LDuuid,SLFld]);
      end else begin
        TranSQL:=Format('LDuuid=''%s'' and (ISNULL(%s,0)<>0 or ISNULL(%s,0)<>0)',[LDuuid,SLFld,CPFld]);
      end;

      if cdsDtl.Active then cdsDtl.Close;
      cdsDtl.SQL.Clear;
      cdsDtl.SQL.Add('SELECT * FROM '+GetScglRealTBL(EdtType));
      cdsDtl.SQL.Add('WHERE '+TranSQL);
      cdsDtl.SQL.Add(Format('ORDER BY %s,ID ',[RQFld]));
      try
        cdsDtl.Open;
        cdsDtl.Append;

        OpenCdsSM;  //打开扫码数据
      except
        CopyTo(cdsDtl.SQL.Text);
        ShowADOCError();
      end;
      BtnAddRow.Enabled := cdsDtl.Active;
      BtnDelRow.Enabled := cdsDtl.Active;
      btnRQ.Enabled := cdsDtl.Active;
    end;
    cdsDtl.First;
    Modi := False;
  finally
    View1.EndUpdate;
    cdsDtl.EnableControls;
  end;
end;

procedure TFrmCtdmxXPRK.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  FreshComboBox(View1TEAM,'F_小组','小组');
  OpenData;  //打开数据
  View1TEAM.Visible:=(cdsDtl.FindField('小组')<>nil);
  View1.CreateDefaultFooter();
  View2.CreateDefaultFooter();
end;

procedure TFrmCtdmxXPRK.reOpenMainDt;  //重新打开主表来刷新数据
var
  mID:Integer;
begin
  mID:=GetII(MainDt,'ID');
  MainDt.DisableControls;
  try
    try
      if MainDt.Active then MainDt.Close;
      MainDt.Open;
      if mID>0 then begin
        if MainDt.Locate('ID',mID,[])=False then MainDt.First;
      end;
    except on E: Exception do
      ShowADOCError(E.Message);
    end;
  finally
    MainDt.EnableControls;
  end;
end;

procedure TFrmCtdmxXPRK.SaveCurData;  //保存当前数据
var
  Mark:TBookmark;
begin
  Mark:=cdsDtl.GetBookmark;
  cdsDtl.First;
  while not cdsDtl.Eof do begin      //删除数量为0的记录
    if ChkecSLFldisZero=True then begin  //如果检查数据类型的字段数值皆为零
      cdsDtl.Delete;
      Continue;
    end;
    cdsDtl.Next;
  end;
  if cdsDtl.BookmarkValid(Mark) then cdsDtl.GotoBookmark(Mark)
  else cdsDtl.First;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  if cdsDtl.LockType=ltBatchOptimistic then begin
    try
      SvData.ADOC.BeginTrans;
      cdsDtl.UpdateBatch();
      SvData.ADOC.CommitTrans;
      Modi := False;
      reOpenMainDt;  //重新打开主表来刷新数据
    except on E: Exception do
      begin
        SvData.ADOC.RollbackTrans;
        if SaveAgain(cdsDtl) then begin
          Modi := False;
          reOpenMainDt;  //重新打开主表来刷新数据
        end;
      end;
    end;
  end else begin
    Modi := False;
  end;
end;

procedure TFrmCtdmxXPRK.SaveBtnClick(Sender: TObject);
begin
  try
    SaveCurData;  //保存当前数据
  except
  end;
  ModalResult := mrOk;
end;

procedure TFrmCtdmxXPRK.SetEdtType(const Value: string);
begin
  if FEdtType<>Value then FEdtType := Value;
  PnlTitle.Caption:=GetEdtTypeCaption;
  View1TEAM.Visible:=Pos('排单',Value)>0;
end;

procedure TFrmCtdmxXPRK.SetModi(const Value: Boolean);
begin
  SaveBtn.Enabled := Value;
  if Value=False then begin
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
  end;
  if FModi<>Value then FModi:= Value;
end;

procedure TFrmCtdmxXPRK.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SLFld,CPFld,sTbl:string;
  vSL,vCP:Integer;
begin
  inherited;
  sTbl:=GetScglRealTBL(EdtType);     //返回要编辑的表名
  SLFld:=GetScglSLFld(EdtType);     // 返回要编辑的数量字段
  CPFld:=GetScglCPFld(EdtType);     //返回要编辑的次品字段
  vSL:=Ceil(VariantAsNumber(DisplayValue));
  SampleData(cdsDtl,SLFld,vSL);
  if (vSL<=0) and (CPFld>'') then begin
    SampleData(cdsDtl,CPFld,0);
  end;
  if (sTbl='生产_绣片数') and (MyPos(SLFld,'完成片数,完成次品数',',')>0) then begin
    SampleData(cdsDtl,'生产入库片数','完成片数','完成次品数',0,'-');
    if (CurSrvArea='中国') and (Get_Prop(CurSrvArea+'完成片数自动入库','是')='是') then begin
      SampleData(cdsDtl,'入库片数','完成片数','完成次品数',0,'-');
      SampleData(cdsDtl,'入库日期',Date,True);
    end;
  end;

  vCP:=GetII(cdsDtl,CPFld);
  if (CPFld>'') and (vCP>vSL) then begin
    MessageError(Format('校验数据发现异常:"%s>%s"!请检查!',[CPFld,SLFld]));
  end;
end;

procedure TFrmCtdmxXPRK.View1CPSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SLFld,CPFld,sTbl:string;
  vSL,vCP:Integer;
begin
  inherited;
  sTbl:=GetScglRealTBL(EdtType);     //返回要编辑的表名
  CPFld:=GetScglCPFld(EdtType);     //返回要编辑的次品字段
  SLFld:=GetScglSLFld(EdtType);     // 返回要编辑的数量字段
  vSL:=GetII(cdsDtl,SLFld);
  vCP:=Ceil(VariantAsNumber(DisplayValue));
  if vCP>vSL then begin
    ErrorText:='数量输入错误,不允许次品数大于正品数!';
    Error:=True;
    Exit;
  end;
  SampleData(cdsDtl,CPFld,vCP);
  if (sTbl='生产_绣片数') and (MyPos(SLFld,'完成片数,完成次品数',',')>0) then begin
    SampleData(cdsDtl,'生产入库片数','完成片数','完成次品数',0,'-');
    if (CurSrvArea='中国') and (Get_Prop(CurSrvArea+'完成片数自动入库','是')='是') then begin
      SampleData(cdsDtl,'入库片数','完成片数','完成次品数',0,'-');
      SampleData(cdsDtl,'入库日期',Date,True);
    end;
  end;
end;

end.
