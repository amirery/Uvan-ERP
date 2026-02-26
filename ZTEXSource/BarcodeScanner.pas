unit BarcodeScanner;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, StdCtrls, Buttons, cxControls, cxContainer, cxEdit, cxTextEdit, AutoPnl, DB, ADODB, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid, cxMemo;

type
  TBSType = (bsRK,bsCK);       //入库扫码，出库扫码
  TFrmBcScanner = class(TFrmBase)
    PnlTop: TAutoPanel;
    lbl1: TLabel;
    imgTMBar: TImage;
    btnSee: TBitBtn;
    PnlOpr: TAutoPanel;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    cdsHis: TADOQuery;
    dsHis: TDataSource;
    cxGrid1: TcxGrid;
    Lv1: TcxGridLevel;
    View1: TcxGridDBTableView;
    View1PCH: TcxGridDBColumn;
    View1TM: TcxGridDBColumn;
    View1JS: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    tmrOpen: TTimer;
    View1XG: TcxGridDBColumn;
    lblinfo: TLabel;
    BoxTM: TcxMemo;
    tmrSee: TTimer;
    tmrOK: TTimer;
    procedure btnSeeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure tmrOpenTimer(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tmrSeeTimer(Sender: TObject);
    procedure tmrOKTimer(Sender: TObject);
  private
    { Private declarations }
    LastKW:string;
    BatchNo:string;         //批次号
    AllTMList:TStrings;     //所有条码列表
    NokwTMList:TStrings;   //无库位条码列表
    procedure ShowTMBar(TM:string);  //显示条码图片


    procedure AddOneTMTocdsHis(TM:string);  //向条码记录库增加一条新的条码，注：该条码有可以是一个产品码或库位码
    procedure AddRkdMxData;   //根据条码清单加入生产入库明细
    procedure AddCkdMxData;   //根据条码清单加入出库细
  public
    { Public declarations }
    MxDtl:TDataSet;
    BSType:TBSType;
    InitTM:string;  //初始条码
  end;

Type
  PTMData = ^TTMData;
  TTMData = Packed Record
    TM:string[50];   //条码
    KW:string[50];   //库位名称
    JS:string[20];   //件数/箱数
    SL:string[20];   //数量
    XG:string[20];   //箱规
  End;


var
  FrmBcScanner: TFrmBcScanner;
  PTMList:TList;   //包含TTMData的列表

Procedure RCKBarScanner(vMxDtl:TDataSet;vBSType:TBSType=bsRK;AOwner: TComponent=nil;vInitTM:string='');     //入出库条码扫描
function GetKwCodeMC(TM:string):string;    //根据条码查询是否是库位条码，如果是，返回库位名称，否则返回空
function GetTMXG(TM:string):Integer;  //获取流转码的最新箱规
procedure OpenCdsWRK(var cdsWRK:TADOQuery;TM:string);  //打开条码的生产未入库的数据
procedure OpenCdsWCK(var cdsWCK:TADOQuery;TM,KW:string);  //打开条码的入库后未出库的的数据
procedure OpencdsTMInfo(var cdsTMInfo:TADOQuery;TM:string);  //打开条码的的数据
procedure ClearPTMList(FreeIt:Boolean=False);  //清空PTMList(是否释放PTMList)
procedure AddCkdMxDataByTMList(MxDtl:TDataSet);  //根据条码清单加入出库细

implementation

uses
  Sv_Data, MyPublic, Values, STRBarcodeFun;

{$R *.dfm}

Procedure RCKBarScanner(vMxDtl:TDataSet;vBSType:TBSType=bsRK;AOwner: TComponent=nil;vInitTM:string='');     //入出库条码扫描
begin
  if Assigned(AOwner)=False then AOwner:=Application.MainForm;
  FrmBcScanner:=TFrmBcScanner.Create(AOwner);
  FrmBcScanner.MxDtl := vMxDtl;
  FrmBcScanner.BSType := vBSType;
  FrmBcScanner.InitTM := vInitTM;
  ShowMdiForm(FrmBcScanner,nil,False);
  FrmBcScanner.BringToFront;
end;

function GetKwCodeMC(TM:string):string;    //根据条码查询是否是库位条码，如果是，返回库位名称，否则返回空
var
  KwMC:string;
begin
  KwMc:=GetFldValue('F_库位条形码','库位名称','库位条码='+addYH(TM));
  Result:=KwMC;
end;

function GetTMXG(TM:string):Integer;  //获取流转码的最新箱规
var
  Qry:TADOQuery;
  sXG:string;
  XG:Integer;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT TOP 1 流转码,装箱数量 FROM 产品表 ');
    Qry.SQL.Add('WHERE (1=1) ');
    Qry.SQL.Add('  AND 流转码='+addYH(TM));
    Qry.Open;
    sXG := FloatToStr(GetFF(Qry,'装箱数量'));
    if Qry.Active then Qry.Close;
    IsNumber(sXG);  //处理字符串，仅保留数字部分
    XG:=StrToIntDef(sXG,0);
    if XG=0 then XG:=1;
    
    Result := XG;  //返回装箱数量
  finally
    Qry.Free;
  end;
end;

procedure TFrmBcScanner.FormCreate(Sender: TObject);
begin
  inherited;
  AllTMList:=TStringList.Create;
  NokwTMList:=TStringList.Create;
end;

procedure TFrmBcScanner.FormDestroy(Sender: TObject);
begin
  inherited;
  FreeAndNil(AllTMList);
  FreeAndNil(NokwTMList);
end;

procedure TFrmBcScanner.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then begin
    tmrSee.Enabled := False;
    tmrSee.Tag := 0;
    tmrSee.Enabled := True;
    lblinfo.Caption := '信息:按键计时已开始。';
  end;
end;

procedure TFrmBcScanner.ShowTMBar(TM:string);
begin
  DrawCodeBar(imgTMBar,TM,ctEAN13,1,True,PnlTop.Height-4,250);
end;


procedure TFrmBcScanner.tmrSeeTimer(Sender: TObject);
begin
  inherited;
  tmrSee.Enabled := False;
  tmrSee.Tag := tmrSee.Tag + 1;
  btnSee.Click;
end;

procedure TFrmBcScanner.tmrOKTimer(Sender: TObject);
begin
  inherited;
  tmrOK.Enabled := False;
  tmrOK.Tag := tmrOK.Tag + 1;
  btnOK.Click;
end;

procedure TFrmBcScanner.tmrOpenTimer(Sender: TObject);
begin
  inherited;
  tmrOpen.Enabled := False;
  BoxTM.Text := InitTM;
  BatchNo:=FormatDateTime('yyyymmddhhnnss',Now);      //创建批次号
  cdsHis.Open;
  if InitTM<>'' then btnSee.Click;
end;

procedure TFrmBcScanner.BoxTMPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  if VarToStr(DisplayValue)<>'' then begin
    btnSee.Click;
  end;
end;

procedure TFrmBcScanner.btnCancelClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmBcScanner.btnOKClick(Sender: TObject);
begin
  inherited;
  if cdsHis.RecordCount>0 then begin
    if BSType=bsRK then begin   //如果是入库扫码
      AddRkdMxData;   //根据条码清单加入生产入库明细
    end else begin      //否则如果是出库扫码
      AddCkdMxData;   //根据条码清单加入出库细
    end;
  end else
  if btnOK.Tag>0 then begin
    Close;
  end;
end;

procedure TFrmBcScanner.btnSeeClick(Sender: TObject);
var
  TM:string;
  Jdx:Integer;
begin
  inherited;
  if Trim(BoxTM.Text)='' then Exit;
  for Jdx := 0 to BoxTM.Lines.Count - 1 do begin
    TM:=Trim(BoxTM.Lines[Jdx]);
    if TM='' then Continue;
    ShowTMBar(TM);  //显示条码图片
    AddOneTMTocdsHis(TM);  //向条码记录库增加一条新的条码，注：该条码有可以是一个产品码或库位码
  end;

  if BoxTM.CanFocus then begin
    BoxTM.SetFocus;
    BoxTM.SelectAll;
    BoxTM.Text := '';
  end else begin
    MessageError('条码录入框无法定位！');
  end;
end;


procedure TFrmBcScanner.AddOneTMTocdsHis(TM: string);  //向条码记录库增加一条新的条码，注：该条码有可以是一个产品码或库位码
var
  pxTM,KwMC:string;
  Idx,XG:Integer;
  label addnew;
begin
  inherited;
  if Trim(TM)='' then Exit;
  if LastKW='' then LastKW:='?';

  KwMC:=GetKwCodeMC(TM);    //根据条码查询是否是库位条码，如果是，返回库位名称，否则返回空
  if KwMC='' then begin  //如果不是库位条码
    if AllTMList.IndexOf(TM)=-1 then begin
      AllTMList.Add(TM);
    end;
    pxTM:=LeftWith0(AllTMList.IndexOf(TM)+1,2)+TM;     //组成排序条码
    if NokwTMList.IndexOf(TM)=-1 then begin  //如果是新的流转码
      addNew:
      XG := GetTMXG(TM);  //获取流转码的最新箱规
      NokwTMList.Add(TM);
      cdsHis.Append;
      SampleData(cdsHis,'批次号',BatchNo);
      SampleData(cdsHis,'流转码',TM);
      SampleData(cdsHis,'排序条码',pxTM);
      SampleData(cdsHis,'件数',1);
      SampleData(cdsHis,'库位名称',LastKW);        //   '?'
      if XG>0 then begin
        SampleData(cdsHis,'箱规',inttostr(XG));
      end else begin
        SampleData(cdsHis,'箱规','?');
      end;
      SampleData(cdsHis,'日期',Now,True);
      SampleData(cdsHis,'扫码员',PUserName);
      SampleData(cdsHis,'扫码类型',IIF(BSType=bsRK,'入库扫码','出库扫码'));
      if cdsHis.State in [dsInsert,dsEdit] then cdsHis.Post;
    end else begin
      if cdsHis.Locate('流转码;库位名称',VarArrayOf([TM,'?']),[loCaseInsensitive])=False then begin
        if cdsHis.Locate('流转码;库位名称',VarArrayOf([TM,LastKW]),[loCaseInsensitive])=False then begin
          goto addnew;
        end;
      end;
      SampleData(cdsHis,'件数',GETFF(cdsHis,'件数')+1);   //件数加1
      if cdsHis.State in [dsInsert,dsEdit] then cdsHis.Post;
    end;
    tmrOK.Enabled := False;
  end else begin    //如果是库位条码 KwMC非空
    LastKW:=KwMC;
    for Idx := 0 to NokwTMList.Count - 1 do begin
      TM:=NokwTMList.Strings[Idx];
      if cdsHis.Locate('流转码;库位名称',VarArrayOf([TM,'?']),[loCaseInsensitive])=True then begin
        SampleData(cdsHis,'库位名称',KwMC);
        if cdsHis.State in [dsInsert,dsEdit] then cdsHis.Post;
      end;
    end;
    NokwTMList.Clear;

    tmrOK.Enabled := True;
  end;
end;

procedure TFrmBcScanner.AddRkdMxData;   //根据条码清单加入生产入库明细
var
  OldTM,TM,KW,XG:string;
  AllCtns,CtnS,AllInSL,ThisInSL,HasInSL,thisWrk:Integer;
  cdsWRK,cdsTMInfo:TADOQuery;
  HasErr:Boolean;
begin
  if cdsHis.RecordCount=0 then Exit;
  //先按流转码和库位排序
  hasErr:=False;
  cdsWRK:=CreateAdoQ();
  cdsTMInfo:=CreateAdoQ();
  cdsHis.Sort :='流转码,库位名称';
  OldTM:='!@#$';
  AllCtns:=0;
  HasInSL:=0;   //已入库数理
  if cdsHis.State in [dsInsert,dsEdit] then cdsHis.Post;
  cdsHis.First;
  while not cdsHis.Eof do begin        //注意：同一个条码可能存在多行记录
    TM:=GetSS(cdsHis,'流转码');
    KW:=GetSS(cdsHis,'库位名称');
    XG:=GetSS(cdsHis,'箱规');
    CtnS:=TRUNC(GetFF(cdsHis,'件数'));
    AllCtns:=AllCtns+Ctns;
    if StrToIntDef(XG,0)=0 then begin
      MessageError(Format('条码%s没有箱规数据,不能计算数量，无法入库！',[TM]));
      HasErr:=True;
      Break;
    end;
    if TM<>OldTM then begin  //如果是新的条码，打开该条码的生产未入库的数据
      OpenCdsWRK(cdsWRK,TM);  //打开条码的生产未入库的数据
      oldTM:=TM;
    end;
    if cdsWRK.Active=False then begin
      MessageError(Format('打开条码%s的生产未完成数据失败！',[TM]));
      HasErr:=True;
      Break;
    end;
    AllInSL:=CtnS*StrToIntDef(XG,0);  //计算箱数数量
    cdsWRK.First;
    while not cdsWRK.Eof do begin
      thisWrk := GetII(cdsWRK,'临时未完成');
      if thisWrk<=0 then begin
        cdsWRK.Next;
        Continue;
      end;
      if thisWrk>=AllInSL then begin
        ThisInSL:=AllInSL;      //本次入库数
        HasInSL:=HasInSL+ThisInSL;
        AllInSL:=0;  //全部入完
        if (MxDtl.RecordCount=0) or (GetFF(MxDtl,'结算数量')<>0) then MxDtl.Append;
        CopyRecord(cdsWRK,MxDtl,'序号,ID');
        if GetSS(MxDtl,'产品名称','',False)='' then Begin
          SampleData(MxDtl,'产品名称',cdsWRK,'花型中文名称');
        End;
        SampleData(MxDtl,'FROMID',cdsWRK,'ID');
        SampleData(MxDtl,'CTDID',cdsWRK,'ID');
        SampleData(MxDtl,'CTDMXID',cdsWRK,'ID');
        SampleData(MxDtl,'存放区',KW);  //库位
        SampleData(MxDtl,'订单数量',cdsWRK,'数量');
        SampleData(MxDtl,'结算数量',ThisInSL);   //剩余的全部入完
        SampleData(MxDtl,'每箱数量',StrToIntDef(XG,0));
        SampleData(MxDtl,'箱数','结算数量','每箱数量',0,'/');
        SampleData(MxDtl,'产品分类',cdsWRK,'产品类别');
        if MxDtl.State in [dsInsert,dsEdit] then MxDtl.Post;
        SampleData(cdsWRK,'临时未完成',thisWrk-ThisInSL);
        if cdsWRK.State in [dsInsert,dsEdit] then cdsWRK.Post;
        Break;
      end else begin
        ThisInSL:=thisWrk; //本次入库数
        HasInSL:=HasInSL+ThisInSL;
        AllInSL:=AllInSL-ThisInSL;  //未入完，还有
        if (MxDtl.RecordCount=0) or (GetFF(MxDtl,'结算数量')<>0) then MxDtl.Append;
        CopyRecord(cdsWRK,MxDtl,'序号,ID');
        if GetSS(MxDtl,'产品名称','',False)='' then Begin
          SampleData(MxDtl,'产品名称',cdsWRK,'花型中文名称');
        End;
        SampleData(MxDtl,'FROMID',cdsWRK,'ID');
        SampleData(MxDtl,'CTDID',cdsWRK,'ID');
        SampleData(MxDtl,'CTDMXID',cdsWRK,'ID');
        SampleData(MxDtl,'存放区',KW);  //库位
        SampleData(MxDtl,'订单数量',cdsWRK,'数量');
        SampleData(MxDtl,'结算数量',ThisInSL);   //剩余的全部入完
        SampleData(MxDtl,'每箱数量',StrToIntDef(XG,0));
        SampleData(MxDtl,'箱数','结算数量','每箱数量',0,'/');
        SampleData(MxDtl,'产品分类',cdsWRK,'产品类别');
        if MxDtl.State in [dsInsert,dsEdit] then MxDtl.Post;
        SampleData(cdsWRK,'临时未完成',thisWrk-ThisInSL);
        if cdsWRK.State in [dsInsert,dsEdit] then cdsWRK.Post;
      end;
      cdsWRK.Next;
    end;
    if AllInSL>0 then begin  //如果AllInSL>0,说明传递单中已找不到未入库的记录，则强制使用空白订单入库
      ThisInSL:=AllInSL;
      HasInSL:=HasInSL+ThisInSL;
      OpencdsTMInfo(cdsTMInfo,TM);   //打开条码的数据
      if (MxDtl.RecordCount=0) or (GetFF(MxDtl,'结算数量')<>0) then MxDtl.Append;
      CopyRecord(cdsTMInfo,MxDtl,'序号,ID');
      SampleData(MxDtl,'客户产品编号',cdsTMInfo,'货品编码');
      SampleData(MxDtl,'产品名称',cdsTMInfo,'货品名称');
      SampleData(MxDtl,'产品规格',cdsTMInfo,'尺寸');

      SampleData(MxDtl,'流转码',TM);
      SampleData(MxDtl,'存放区',KW);  //库位 
      SampleData(MxDtl,'结算数量',ThisInSL);   //剩余的全部入完
      SampleData(MxDtl,'每箱数量',StrToIntDef(XG,0));
      SampleData(MxDtl,'箱数','结算数量','每箱数量',0,'/');
    end;

    lblinfo.Caption:=Format('库位<%s>共入库 %d 件,入库数量:%d.',[KW,AllCtns,HasInSL]);

    cdsHis.Next;
  end;
  if HasErr=True then Exit;
   
  cdsHis.Sort := '';
  cdsHis.Close;
  cdsHis.Open;  //清空后重新打开
  cdsWRK.Free;
  cdsTMInfo.Free;

  btnOK.Tag := btnOK.Tag + 1;
end;

procedure TFrmBcScanner.AddCkdMxData;  //根据条码清单加入出库细
var
  TMData:PTMData;
  TM,KW,JS,SL,XG:string;  //条码,库位,件数,数量,箱规
begin
  if cdsHis.RecordCount=0 then Exit;
  ClearPTMList(False);  //清空PTMList(是否释放PTMList)
  //先按流转码和库位排序
  cdsHis.Sort :='流转码,库位名称';
  cdsHis.First;
  while not cdsHis.Eof do begin        //注意：同一个条码可能存在多行记录
    TM:=GetSS(cdsHis,'流转码');
    KW:=GetSS(cdsHis,'库位名称');
    XG:=GetSS(cdsHis,'箱规');
    JS:=GetSS(cdsHis,'件数');
    if StrToIntDef(XG,0)=0 then begin
      raise Exception.Create(Format('条码%s没有箱规数据,不能计算数量，无法入库！',[TM]));
      Break;
    end;
    SL:=FormatFloat('0',StrToFloatDef(JS,0)*StrToFloatDef(XG,0));  //数量=件数*箱规
    TMData:=GetMemory(SizeOf(TTMData));
    TMData.TM := TM;
    TMData.KW := KW;
    TMData.JS := JS;
    TMData.XG := XG;
    TMData.SL := SL;
    PTMList.Add(TMData);
    
    cdsHis.Next;
  end;
  cdsHis.Sort := '';

  AddCkdMxDataByTMList(MxDtl);  //根据条码清单加入出库细
  
  cdsHis.Close;
  cdsHis.Open;  //清空后重新打开 
  btnOK.Tag := btnOK.Tag + 1;
end;

//==========================================================================
procedure OpencdsTMInfo(var cdsTMInfo: TADOQuery; TM: string);   //打开条码的的数据
begin
  if Assigned(cdsTMInfo)=False then cdsTMInfo:=CreateAdoQ();
  if cdsTMInfo.Active then cdsTMInfo.Close;
  cdsTMInfo.SQL.Clear;
  cdsTMInfo.SQL.Add('SELECT * FROM 产品表 ');
  cdsTMInfo.SQL.Add('WHERE 流转码='+ADDYH(TM) );
  try
    cdsTMInfo.Open;
  except
    CopyTo(cdsTMInfo.SQL.Text);
    ShowADOCError('打开条码的数据失败！');
  end;
end;

procedure OpenCdsWCK(var cdsWCK: TADOQuery; TM,KW: string);   //打开条码的入库后未出库的的数据
begin
  if Assigned(cdsWCK)=False then cdsWCK:=CreateAdoQ();
  if cdsWCK.Active then cdsWCK.Close;
  cdsWCK.SQL.Clear;
  cdsWCK.SQL.Add('SELECT * FROM 成品入库单明细结余VIEW ');
  cdsWCK.SQL.Add('WHERE 流转码='+ADDYH(TM) );
  cdsWCK.SQL.Add('  AND (存放区='+ADDYH(KW)+' OR ISNULL(存放区,SPACE(0))=SPACE(0)) ');
  cdsWCK.SQL.Add('  AND 库存结余<>0 ');
  cdsWCK.SQL.Add('ORDER BY 日期,订单号 ');
  try
    cdsWCK.Open;
    cdsWCK.First;
    while not cdsWCK.Eof do begin
      SampleData(cdsWCK,'临时结余',cdsWCK,'库存结余');
      if cdsWCK.State in [dsInsert,dsEdit] then cdsWCK.Post;
      cdsWCK.Next;
    end;
    cdsWCK.First;
  except
    CopyTo(cdsWCK.SQL.Text);
    ShowADOCError('打开条码的入库后未出库的的数据失败！');
  end;
end;

procedure OpenCdsWRK(var cdsWRK: TADOQuery; TM: string); //打开条码的生产未入库的数据
begin
  if Assigned(cdsWRK)=False then cdsWRK:=CreateAdoQ();
  if cdsWRK.Active then cdsWRK.Close;
  cdsWRK.SQL.Clear;
  cdsWRK.SQL.Add('SELECT * FROM 生产传递单明细View ');
  cdsWRK.SQL.Add('WHERE 流转码='+ADDYH(TM) );
  cdsWRK.SQL.Add('  AND 未完成数<>0 ');
  cdsWRK.SQL.Add('ORDER BY 下单日期,订单号 ');
  try
    cdsWRK.Open;
    cdsWRK.First;
    while not cdsWRK.Eof do begin
      SampleData(cdsWRK,'临时未完成',cdsWRK,'未完成数');
      if cdsWRK.State in [dsInsert,dsEdit] then cdsWRK.Post;
      cdsWRK.Next;
    end;
    cdsWRK.First;
  except
    CopyTo(cdsWRK.SQL.Text);
    ShowADOCError('打开生产未入库失败！');
  end;
end;


procedure AddCkdMxDataByTMList(MxDtl:TDataSet);  //根据条码清单加入出库细
var
  OldTM,TM,KW,XG:string;
  Idx:Integer;
  AllOutSL,ThisOutSL,HasOutSL,thisWck:Double;
  cdsWCK,cdsTMInfo:TADOQuery;
  TD:PTMData;
begin
  if PTMList.Count=0 then begin
    MessageError('错误:PTMList.Count=0,没有条码数据！');
    Exit;
  end;

  cdsWCK:=CreateAdoQ();
  cdsTMInfo:=CreateAdoQ();

  OldTM:='!@#$';
  HasOutSL:=0;   //已入库数理

  for Idx := 0 to PTMList.Count - 1 do begin
    TD:=PTMList.Items[Idx];
    TM:=TD.TM;   //条码
    KW:=TD.KW;   //库位
    XG:=TD.XG;   //箱规
    if TM<>OldTM then begin  //如果是新的条码，打开该条码的生产未入库的数据
      OpenCdsWCK(cdsWCK,TM,KW);   //打开条码的入库后未出库的的数据
      oldTM:=TM;
    end;
    if cdsWCK.Active=False then begin
      raise Exception.Create(Format('打开条码%s的生产未出库数据失败！',[TM]));
      Break;
    end;

    AllOutSL:=StrToFloatDef(TD.SL,0);  //需要出库的数量
    cdsWCK.First;
    while not cdsWCK.Eof do begin
      thisWck := GetII(cdsWCK,'临时结余');
      if thisWck<=0 then begin
        cdsWCK.Next;
        Continue;
      end;
      if thisWck>=AllOutSL then begin
        ThisOutSL:=AllOutSL;      //本次入库数
        HasOutSL:=HasOutSL+ThisOutSL;
        AllOutSL:=0;  //全部入完
        if (MxDtl.RecordCount=0) or (GetFF(MxDtl,'结算数量')<>0) then MxDtl.Append;
        CopyRecord(cdsWCK,MxDtl,'序号,ID');

        SampleData(MxDtl,'存放区',KW);  //库位
        SampleData(MxDtl,'结算数量',ThisOutSL);   //剩余的全部入完
        SampleData(MxDtl,'每箱数量',StrToIntDef(XG,0));
        SampleData(MxDtl,'箱数','结算数量','每箱数量',0,'/');
        if MxDtl.State in [dsInsert,dsEdit] then MxDtl.Post;
        SampleData(cdsWCK,'临时结余',thisWck-ThisOutSL);
        if cdsWCK.State in [dsInsert,dsEdit] then cdsWCK.Post;
        Break;
      end else begin
        ThisOutSL:=thisWck; //本次入库数
        HasOutSL:=HasOutSL+ThisOutSL;
        AllOutSL:=AllOutSL-ThisOutSL;  //未入完，还有
        if (MxDtl.RecordCount=0) or (GetFF(MxDtl,'结算数量')<>0) then MxDtl.Append;
        CopyRecord(cdsWCK,MxDtl,'序号,ID');
        SampleData(MxDtl,'存放区',KW);  //库位
        SampleData(MxDtl,'结算数量',ThisOutSL);   //剩余的全部入完
        SampleData(MxDtl,'每箱数量',StrToIntDef(XG,0));
        SampleData(MxDtl,'箱数','结算数量','每箱数量',0,'/');
        if MxDtl.State in [dsInsert,dsEdit] then MxDtl.Post;
        SampleData(cdsWCK,'临时结余',thisWck-ThisOutSL);
        if cdsWCK.State in [dsInsert,dsEdit] then cdsWCK.Post;
      end;
      cdsWCK.Next;
    end;
    if AllOutSL<>0 then begin  //如果AllInSL>0,说明传递单中已找不到未入库的记录，则强制使用空白订单入库
      ThisOutSL:=AllOutSL;
      HasOutSL:=HasOutSL+ThisOutSL;
      OpencdsTMInfo(cdsTMInfo,TM);   //打开条码的数据
      if (MxDtl.RecordCount=0) or (GetFF(MxDtl,'结算数量')<>0) then MxDtl.Append;
      CopyRecord(cdsTMInfo,MxDtl,'序号,ID');
      SampleData(MxDtl,'客户产品编号',cdsTMInfo,'货品编码');
      SampleData(MxDtl,'产品名称',cdsTMInfo,'货品名称');
      SampleData(MxDtl,'产品规格',cdsTMInfo,'尺寸');

      SampleData(MxDtl,'流转码',TM);
      SampleData(MxDtl,'存放区',KW);  //库位
      SampleData(MxDtl,'结算数量',ThisOutSL);   //剩余的全部入完
      SampleData(MxDtl,'每箱数量',StrToIntDef(XG,0));
      SampleData(MxDtl,'箱数','结算数量','每箱数量',0,'/');
    end;
  end;

  cdsWCK.Free;
  cdsTMInfo.Free;

end;


procedure ClearPTMList(FreeIt:Boolean=False);  //清空PTMList(是否释放PTMList)
var
  Idx:Integer;
begin
  for Idx := PTMList.Count -1 downto 0 do begin
    PTMList.Delete(Idx);
  end;
  if FreeIt=True then FreeAndNil(PTMList);
end;

initialization
  PTMList:=TList.Create;

finalization
  ClearPTMList(True);  //清空PTMList(是否释放PTMList)

end.
