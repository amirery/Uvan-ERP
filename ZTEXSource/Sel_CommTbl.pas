unit Sel_CommTbl;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ADODB,
  ExtCtrls, AutoPnl, StdCtrls, Buttons, Menus, cxPC, cxContainer, cxCheckBox,
  VirtualTrees, ImgList, cxTextEdit, cxMaskEdit, cxButtonEdit;

type
  TFrmSelCommTbl = class(TForm)
    GridMenu1: TcxGridPopupMenu;
    cdsComm: TADOQuery;
    dsComm: TDataSource;
    AutoPanel1: TAutoPanel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    AutoPanel4: TAutoPanel;
    ListBox1: TListBox;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    AutoPanel5: TAutoPanel;
    OneToR: TSpeedButton;
    BatchToR: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    cxTab1: TcxTabControl;
    saveGridBtn: TSpeedButton;
    SetGridBtn: TSpeedButton;
    ChkKC: TcxCheckBox;
    PnlLeft: TAutoPanel;
    AutoPanel6: TAutoPanel;
    Vst: TVirtualStringTree;
    Imgs: TImageList;
    pnlInfo: TAutoPanel;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    LblDDH: TLabel;
    BoxDDH: TcxButtonEdit;
    reInitBtn: TSpeedButton;
    procedure FormDestroy(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure View1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure OneToRClick(Sender: TObject);
    procedure BatchToRClick(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure View1DataControllerFilterChanged(Sender: TObject);
    procedure saveGridBtnClick(Sender: TObject);
    procedure SetGridBtnClick(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
    procedure View1KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ChkKCClick(Sender: TObject);
    procedure VstGetHint(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; var LineBreakStyle: TVTTooltipLineBreakStyle;
      var HintText: WideString);
    procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType; var CellText: WideString);
    procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    procedure VstGetCursor(Sender: TBaseVirtualTree; var Cursor: TCursor);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure FormShow(Sender: TObject);
    procedure reInitBtnClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure View1ColumnSizeChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure BoxDDHKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FTblLst:string;
    FJYFLd:string;  //结余字段对应的字段名，默认为“库存结余”，也有可能是“结余数量”
    SelList:TStrings;
    Procedure OpenData(RealPath:string='');   //打开数据
    Procedure FreshGrid;   //刷新表格
    procedure SetTblLst(const Value:string);
    function GetThisTable:string;  //获取当前表名
    function GetListFields:string;  //获取当前表需显示的字段
    procedure FreshVstTree;  //刷新左侧目录树
    function GetJYFld():string;  //获取结余字段的字段名称，默认为“库存结余”，也有可能是“结余数量”
    procedure FreshInitDDH;  //刷新初始的订单号
  public
    { Public declarations }
    aCond:String;    //需要限制的条件
    aReValue:String; //存储函数的返回值
    aSpcFirstFld:string;   //置前的特殊字段
    property TblLst:string read FTblLst write SetTblLst;
    property ThisTable:string read GetThisTable;
    property JYFld:string read GetJYFld;       //结余字段对应的字段名，默认为“库存结余”，也有可能是“结余数量”
  end;

Function SelCommTbl(aTblLst:String;Cond:String='';SpcFirstFld:string=''):String;
       //注:SelTbl(表名;限制条件
procedure ImportDataFromCTDMXView(cdsDtl:TDataSet;chkFld:string='');  //从 生产传递单明细 引入数据
procedure ImportDataFromCPRKDMXJY(cdsDtl:TDataSet);  //从 成品入库单明细结余VIEW 引入数据
procedure ImportDataFromBillMX(cdsDtl:TDataSet;MxSource:string;BindDDH:string='');  //从生 指定数据源 引入数据
procedure ImportDataFromJGHTMX(cdsDtl:TDataSet;MxSource:string);  //从生 采购加工合同明细VIEW 引入数据
procedure InportFromSCCTD(cdsDtl:TDataSet;AddFirstRec:Boolean=False;BindDDH:string='');  //从生产传递单导入数据
procedure ImportDataFromCJKLD(cdsDtl:TDataSet);  //从 裁剪开料单明细 引入数据
procedure ImportDataFromXSHTMX(cdsDtl:TDataSet;MxSource,KHJC:string);  //从 销售合同明细VIEW 引入数据
procedure ImportDataFromDED(cdsDtl:TDataSet;BindDDH:string='';FacJC:string='');  //从 生产传递单_定额单 引入数据

var
  FrmSelCommTbl: TFrmSelCommTbl;

implementation

uses MyPublic, Sv_Data, Values, MxEditGrid_Set, CateCreateUnit, Sel_Tbl, Sel_DDH;

{$R *.dfm}


Function SelCommTbl(aTblLst:String;Cond:String='';SpcFirstFld:string=''):String;
       //注:SelTbl(表名;返回的字段值;限制条件;包含日期的字段
Begin
  Result:='';
  aTblLst:=Trim(aTblLst);
  If (aTblLst='') Then Exit;
  FrmSelCommTbl:=TFrmSelCommTbl.Create(Application);
  FrmSelCommTbl.TblLst := aTblLst ;
  FrmSelCommTbl.aCond := Cond ;
  FrmSelCommTbl.aSpcFirstFld := SpcFirstFld;
  If FrmSelCommTbl.ShowModal=MrOK Then Begin
    Result:=Trim(FrmSelCommTbl.aReValue);
  End;
  FrmSelCommTbl.Free ;
End;

function GetCondDDH(aCond:String):String;   //返回aCond条件中的订单号
var
  DDHat,YHat1,YHat2,Idx:Integer;
  InYH:Boolean;   //是否在引号中
  sDDH:string;
begin
  Result:='';

  DDHat := Pos('订单号=',aCond);
  if (DDHat=0) then Exit;

  //先找到订单查询条件的起止位置
  YHat1:=0;YHat2:=0;
  InYH:=False;
  for Idx := DDHat+7 to Length(aCond) do begin
    if aCond[Idx]='''' then begin
      if InYH=False then begin
        YHat1:=Idx;
        InYH:=True;
        Continue;
      end else begin
        YHat2:=Idx;
        Break;
      end;
    end;
  end;
  if YHat2<=YHat1 then Exit;
  sDDH := Copy(aCond,YHat1+1,YHat2-YHat1-1);
  Result := sDDH;
end;

function ReplaceDDHByNewDDH(aCond,DDtj:string):string;  //订单新旧条件替换
var
  DDHat1,DDHat2,YHat1,YHat2,Idx:Integer;
  InYH:Boolean;   //是否在引号中
  sL,sR,sFld:string;
begin
  sFld:='订单号';

  DDHat1 := Pos('订单号=',aCond);
  while DDHat1>0 do begin
    YHat1:=0;YHat2:=0;
    InYH:=False;
    for Idx := DDHat1+7 to Length(aCond) do begin
      if aCond[Idx]='''' then begin
        if InYH=False then begin
          YHat1:=Idx;
          InYH:=True;
          Continue;
        end else begin
          YHat2:=Idx;
          Break;
        end;
      end;
    end;
    if YHat2<=YHat1 then Break;  //异常,没有匹配到一对引号
    sL:=Copy(aCond,1,DDHat1-1);
    sR:=Copy(aCond,YHAt2+1,Length(aCond));
    aCond:=sL+'####'+sR;

    DDHat1 := Pos('订单号=',aCond);
  end;

  DDHat2 := Pos('订单号 LIKE',aCond);
  while DDHat2>0 do begin
    YHat1:=0;YHat2:=0;
    InYH:=False;
    for Idx := DDHat2+11 to Length(aCond) do begin
      if aCond[Idx]='''' then begin
        if InYH=False then begin
          YHat1:=Idx;
          InYH:=True;
          Continue;
        end else begin
          YHat2:=Idx;
          Break;
        end;
      end;
    end;
    if YHat2<=YHat1 then Break;  //异常,没有匹配到一对引号
    sL:=Copy(aCond,1,DDHat2-1);
    sR:=Copy(aCond,YHAt2+1,Length(aCond));
    aCond:=sL+'####'+sR;

    DDHat2 := Pos('订单号 LIKE',aCond);
  end;

  aCond:=StringReplace(aCond,'####',DDtj,[rfReplaceAll, rfIgnoreCase]);

  result:=aCond;
end;

function ReplaceDDHCond(aCond,DDH,ThisTable:String):String;   //处理aCond条件中的订单号子条件
var
  DDHat1,DDHat2:Integer;
  DDtj:string;
begin
  Result := aCond;
  if TblExistFld(ThisTable,'订单号')=False then Exit;

  DDHat1 := Pos('订单号=',aCond);
  DDHat2 := Pos('订单号 LIKE',aCond);

  if DDH>'' then begin
    if ((DDHat1>0) or (DDHat2>0)) then begin  //替换'订单号='
      DDtj:='订单号 LIKE '+addYH('%'+DDH+'%');
      aCond:=ReplaceDDHByNewDDH(aCond,DDtj);  //订单新旧条件替换
    end else
    if (Pos('订单号',aCond)>0) then begin
      DDtj:='订单号 LIKE '+addYH('%'+DDH+'%');
      if aCond>'' then aCond:=aCond+' AND ';
      aCond:=aCond+DDtj;
    end else begin
      if aCond='' then aCond:='(1=1)'
      else if Pos('(1=1)',aCond)=0 then begin
        aCond:='(1=1) and '+aCond;
      end;

      DDtj:='订单号 LIKE '+addYH('%'+DDH+'%');
      aCond:=StringReplace(aCond,'1=1',DDTJ,[]);
    end;
  end;
  Result := aCond;
end;


Procedure TFrmSelCommTbl.FreshGrid;   //刷新表格
Begin
  View1.LoadViewFromDB(SvData.ADOC,PuserName+'-'+ThisTable);
  if View1.ColumnCount<=1 then begin
    View1.CreateDefaultColumn(True);
  end;
  if Pos('生产传递单明细',ThisTable)>0 then begin
    View1.ShowColumnAfterFieldName('产品条码','客户产品编号');
  end;
End;

procedure TFrmSelCommTbl.FreshInitDDH;  //刷新初始的订单号
var
  Idx,BgYH:Integer;
  sDDH:string;
begin
  if (Pos('订单号=',aCond)=0) and (Pos('订单号 LIKE ',aCond)=0) then Exit;
  sDDH:='';
  BgYH:=0;
  for Idx:=1 to Length(aCond) do begin
    if aCond[Idx]='''' then begin
      if BgYH>0 then Break;
      BgYH:=Idx;
      Continue;
    end else begin
      if BgYH=0 then Continue;
      sDDH:=sDDH+aCond[Idx];
    end;
  end;
  sDDH:=StringReplace(sDDH,'%','',[rfReplaceAll]);
  if sDDH>'' then begin
    BoxDDH.Text:=sDDH;
  end;
end;

procedure TFrmSelCommTbl.FreshVstTree;
Var
  UseTime: String;
Begin
  Try
    Screen.Cursor := crSQLWait;
    pnlInfo.Caption := '正在刷新目录树...';
    UseTime := ReFreshTreeAdv(Vst,True); //高级刷新树
    pnlInfo.Caption := '本次刷新共用了' + UseTime + '毫秒';
    if Vst.GetFirst<>nil then begin
      Vst.FocusedNode := Vst.GetFirst;
      Vst.Selected[Vst.FocusedNode]:=True;
    end;
  Finally
    Screen.Cursor := crDefault;
  End;
end;

function TFrmSelCommTbl.GetJYFld: string; //获取结余字段的字段名称，默认为“库存结余”，也有可能是“结余数量”
var
  Fld:string;
begin
  if FJYFLd>'' then begin  //已经获取取过FJYFLd
    Result := FJYFLd;
    Exit;
  end;
  if TblLst='' then begin   //表为空
    Result:='!';
    Exit;
  end;
  if TblExistFld(TblLst,'库存结余') then Fld := '库存结余'
  else if TblExistFld(TblLst,'结余数量') then Fld := '结余数量'
  else Fld := '!';     //不存在结余字段
  ChkKC.Caption := Format('%s>0',[Fld]);
  FJYFLd := Fld;
  Result:=FJYFLd;
end;

function TFrmSelCommTbl.GetListFields: string;
var
  Qry:TADOQuery;
  Flds,Fld:string;
  BindUser,ViewName:string;
begin
  if TblViewFormatExist(SvData.ADOC)=False then Exit;
  
  BindUser:=Format('%s-%s',[PuserName,ThisTable]);
  ViewName:=Format('%s.%s',[Self.ClassName,View1.Name]);

  Qry:=TADOQuery.Create(Self);
  try
    Flds:='';
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('SELECT FldName,BandIndex,ColIndex FROM VIEWFORMAT ');
    Qry.SQL.Add('WHERE BindUser='+addYH(BindUser));
    Qry.SQL.Add('  and ViewName='+addYH(ViewName));
    Qry.SQL.Add('ORDER BY BandIndex,ColIndex ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Fld := Trim(Qry.Fields[0].AsString);
      if Flds<>'' then Flds := Flds +',';
      Flds := Flds + Fld;
      Qry.Next;
    end;
    if Flds='' then Flds:='*';

    if Flds='*' then begin
      if GetThisTable='生产传递单明细' then begin
        Flds := '生产传递单号,序号,产品编号,产品名称,产品规格,产品类别,花型中文名称,客户产品编号,数量,数量单位,颜色,发货国别,ID ';
      end;
    end;
    if Flds<>'*' then begin     //add 20201103
      if Pos('产品名称,',Flds)=0 then Begin
        Flds := '产品名称,'+Flds;
      End;
      if Pos(',ID',Flds)=0 then begin
        if TblExistFld(ThisTable,'ID') then begin
          Flds := Flds+',ID';
        end;
      end;
    end;
    if GetThisTable='生产传递单明细View' then begin
      Flds := '订单号,客户产品编号,花型中文名称,产品规格,颜色,产品款式,数量单位,数量,绣片数,入库绣片数,绣片缺数,装箱数量,下单人,入库数量,流转码,ID ';
    end;

    Result := Flds;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function TFrmSelCommTbl.GetThisTable: string;
begin
  if cxTab1.TabIndex=-1 then cxTab1.TabIndex := 0 ;
  Result := '';
  if cxTab1.TabIndex<>-1 then begin
    Result := cxTab1.Tabs[cxTab1.TabIndex].Caption;
  end else begin
    raise Exception.Create('无法定位表');
  end;
end;

Procedure TFrmSelCommTbl.OpenData(RealPath:string='');   //打开数据
Var
  LstFlds,DDH,sCond:string;
Begin
  MsgPnl.ShowPnlCenter;
  View1.BeginUpdate;
  Try
    LstFlds := GetListFields;  //获取当前表需显示的字段
    If LstFlds<>'*' Then Begin
      If Pos('ID',UpperCase(LstFlds))=0 Then Begin
        LstFlds:=LstFlds+',ID';
      End;
    End;

    sCond:=Trim(aCond);

    DDH:=Trim(BoxDDH.Text);


    sCond := ReplaceDDHCond(sCond,DDH,ThisTable);   //处理aCond条件中的订单号子条件

    Caption:='选择数据  条件('+sCond+')';

    If sCond<>'' Then Begin
      If Pos('WHERE ',UpperCase(sCond))=0 Then
        sCond:='WHERE '+sCond ;
    End;

    try
      If cdsComm.Active Then cdsComm.Close ;
      cdsComm.SQL.Text := 'Select Top 0 '+LstFlds+' From '+ ThisTable ;
      cdsComm.Open;
      FreshGrid;   //刷新表格
    except
    end;

    If cdsComm.Active Then cdsComm.Close ;
    cdsComm.SQL.Text := 'Select '+LstFlds+' From '+ ThisTable ;
    If Trim(sCond)<>'' Then Begin
      cdsComm.SQL.Add(sCond);
    End Else begin
      cdsComm.SQL.Add('WHERE (1=1) ');
    end;
    if (RealPath<>'') and (TblExistFld(ThisTable,'产品编号')) then begin
      cdsComm.SQL.Add('  And 产品编号 IN ');
      cdsComm.SQL.Add('    (Select 产品编号 From 产品表 Where 类别 Like '+AddYH(RealPath+'%')+' )');
    end;
    Try
      cdsComm.Open ;
    Except
      ShowMessage('不能打开指定表['+ ThisTable +']');
    End;
  Finally
    View1.EndUpdate;
    MsgPnl.HidePnl;
  End;
End;

procedure TFrmSelCommTbl.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  MsgPnl.ShowPnlCenter;
  try
    BoxDDH.Visible := TblExistFld(TblLst,'订单号');
    LblDDH.Visible := BoxDDH.Visible;

    if aCond>'' then FreshInitDDH;  //刷新初始的订单号
                         
    ChkKC.Visible := JYFld<>'!';
    ChkKC.Checked := Pos(' and '+JYFld+'>0',aCond)>0;
    Caption:='选择数据  条件('+aCond+')';
    FreshVstTree;     //刷新目录并打开数据
    if View1.GetItemIndex('ID')=-1 then begin
      with View1.CreateColumn do begin
        DataBinding.FieldName := 'ID';
        Caption := 'ID';
        Width := 80;
        Visible := False;
      end;
    end;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmSelCommTbl.reInitBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  if MessageYesCancel('确实要清除您当前表格的格式吗?')<>MrYes then Exit;
  MsgPnl.ShowPnlCenter('正在清除表格格式....');
  View1.ClearViewFromDB(SvData.ADOC,PuserName+'-'+ThisTable); //先清除格式
  View1.ClearItems;
  MsgPnl.ShowPnlCenter('表格格式重建中....');

  Qry:=CreateAdoQ();
  View1.BeginUpdate;
  try
    Qry.SQL.Text:='SELECT TOP 0 '+GetListFields+' FROM '+ThisTable;
    Qry.Open;
    dsComm.DataSet:=Qry;
    View1.CreateDefaultColumn(True);
    MsgPnl.ShowPnlCenter('表格格式重建已完成!');
  finally
    dsComm.DataSet:=cdsComm;
    View1.EndUpdate;
    Qry.Free;
    MsgPnl.HidePnl(300);
  end;
end;

procedure TFrmSelCommTbl.saveGridBtnClick(Sender: TObject);
begin
  View1.SaveViewToDB(SvData.ADOC,PuserName+'-'+ThisTable);   //保存格式
  MessageConfirmation(Format('表格[%s-%s]格式已保存!',[ThisTable,PuserName]));
end;

procedure TFrmSelCommTbl.FormDestroy(Sender: TObject);
begin
  If Assigned(SelList) Then SelList.Free ;
end;

procedure TFrmSelCommTbl.FormShow(Sender: TObject);
begin
   BoxDDH.Text := GetCondDDH(aCond);   //返回aCond条件中的订单号
end;

procedure TFrmSelCommTbl.OkBtnClick(Sender: TObject);
Var
  i:Integer;
  s:String;
begin
  If Not cdsComm.Active Then Exit;
  If SelList.Count =0 Then Begin
    ShowMessage('请双击表格选择商品!');
    Exit;
  End;
  s:='';
  For i:=0 to SelList.Count-1 Do Begin
    If s<>'' Then s:=s+',';
    s:=S+SelList.Strings[i];
  End;
  aReValue:=S;            //返回ID列表
  ModalResult:=MrOK;
end;

procedure TFrmSelCommTbl.View1KeyPress(Sender: TObject; var Key: Char);
begin
  If Key=#13 Then Begin
    If cdsComm.RecordCount = 0 Then Exit;
    OkBtn.Click ;
  End;
end;

procedure TFrmSelCommTbl.View1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F4 then begin
    CopyTo(cdsComm.SQL.Text);
    MessageConfirmation(cdsComm.SQL.Text);
  end;
end;

procedure TFrmSelCommTbl.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Path,RealPath: String;
Begin
  If Not Assigned(Node) Then Exit;
  Path := Vst.GetNodePath(Node);
  RealPath := StringReplace(Path,'所有商品\','',[]);
  PnlInfo.Caption := Format('%s',[RealPath]);
  if RealPath='所有商品' then RealPath:='';
  OpenData(RealPath);  //重新条形数据
end;

procedure TFrmSelCommTbl.VstGetCursor(Sender: TBaseVirtualTree;
  var Cursor: TCursor);
begin
  Cursor := crHandPoint;
end;

procedure TFrmSelCommTbl.VstGetHint(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex;
  var LineBreakStyle: TVTTooltipLineBreakStyle; var HintText: WideString);
Var
  LbData: PLbData;
Begin
  If Not Assigned(Node) Then Exit;
  LbData := Sender.GetNodeData(Node);
  HintText := Format('%s [%s]',[LbData.Mc,LbData.Code]);
end;

procedure TFrmSelCommTbl.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: WideString);
Var
  LbData: PLbData;
Begin
  If Not Assigned(Node) Then Exit;
  LbData := Sender.GetNodeData(Node);
  CellText := LbData.Mc;
end;

procedure TFrmSelCommTbl.BoxDDHKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key=VK_RETURN) then begin
    BoxDDHPropertiesButtonClick(BoxDDH,1);
  end;
end;

procedure TFrmSelCommTbl.BoxDDHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  if AButtonIndex=0 then begin
    BoxDDH.Text := SelDDH('');
    OpenData();
  end else begin
    OpenData();
  end;
end;

procedure TFrmSelCommTbl.ChkKCClick(Sender: TObject);
var
  sSQL:String;
begin
  if TblExistFld(TblLst,JYFld)=False then Exit;
  if ChkKC.Visible=False then Exit;

  sSQL:= cdsComm.SQL.Text;
  if Pos(TblLst,sSQL)=0 then Exit;

  if ChkKC.Checked then begin
    sSQL := StringReplace(sSQL,' and '+JYFld+'>0','',[]);
    aCond := StringReplace(aCond,' and '+JYFld+'>0','',[]);
    if Pos('WHERE ',UpperCase(sSQL))=0 then begin
      sSQL := sSQL + 'Where (1=1) ';
    end;
    sSQL := sSQL + ' and '+JYFld+'>0';
    Caption:='选择数据  条件('+aCond+')';
  end else begin
    sSQL := StringReplace(sSQL,' and '+JYFld+'>0','',[]);
    aCond := StringReplace(aCond,' and '+JYFld+'>0','',[]);
    Caption:='选择数据  条件('+aCond+')';
  end;
  try
    if cdsComm.Active then cdsComm.Close;
    cdsComm.SQL.Text := sSQL;
    cdsComm.Open;
  Except
    CopyTo(sSQL);
    ShowADOCError(' Click Check:'+sSQL);
  end;
end;

procedure TFrmSelCommTbl.cxTab1Change(Sender: TObject);
begin
  OpenData;
end;

procedure TFrmSelCommTbl.FormCreate(Sender: TObject);
begin
  SelList:=TStringList.Create ;
end;

procedure TFrmSelCommTbl.N1Click(Sender: TObject);
begin
  View1.ClearItems;
  View1.CreateDefaultColumn(True);
end;

procedure TFrmSelCommTbl.OneToRClick(Sender: TObject);
Var
  Id,lstMc:String;
  Idx,Kdx:Integer;
begin
  If cdsComm.RecordCount = 0 Then Exit;
  if View1.Controller.SelectedRowCount=1 then begin
    Id:=InttoStr(cdsComm.FieldByName('ID').asInteger);
    lstMc:='';
    if cdsComm.FindField('产品名称')<>nil then lstMc := lstMc + Trim(cdsComm.FieldByName('产品名称').AsString);
    if cdsComm.FindField('花型中文名称')<>nil then lstMc := lstMc+';' + Trim(cdsComm.FieldByName('花型中文名称').AsString);
    if cdsComm.FindField('花型名称')<>nil then lstMc := lstMc+';' + Trim(cdsComm.FieldByName('花型名称').AsString);
    if cdsComm.FindField('产品规格')<>nil then lstMc := lstMc+';' + Trim(cdsComm.FieldByName('产品规格').AsString);
    if cdsComm.FindField('产品编号')<>nil then lstMc := lstMc+';' + Trim(cdsComm.FieldByName('产品编号').AsString);
    lstMc := lstMc+'('+ID+')';

    If SelList.IndexOf(Id)=-1 Then Begin
      SelList.Add(ID);
      ListBox1.Items.Add(lstMc);
    End;
  end else begin
    Kdx := View1.GetItemIndex('ID');
    if Kdx=-1 then Exit;
    For Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
      Id := VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
      lstMc:='';
      if View1.GetItemIndex('产品编号')<>-1 then begin
        lstMc := lstMc + VariantAsString(View1.Controller.SelectedRows[Idx].Values[View1.GetItemIndex('产品编号')]);
      end;
      if View1.GetItemIndex('产品名称')<>-1 then begin
        lstMc := lstMc + VariantAsString(View1.Controller.SelectedRows[Idx].Values[View1.GetItemIndex('产品名称')]);
      end;
      if View1.GetItemIndex('花型中文名称')<>-1 then begin
        lstMc := lstMc + VariantAsString(View1.Controller.SelectedRows[Idx].Values[View1.GetItemIndex('花型中文名称')]);
      end;
      if View1.GetItemIndex('花型名称')<>-1 then begin
        lstMc := lstMc + VariantAsString(View1.Controller.SelectedRows[Idx].Values[View1.GetItemIndex('花型名称')]);
      end;
      if View1.GetItemIndex('产品规格')<>-1 then begin
        lstMc := lstMc + VariantAsString(View1.Controller.SelectedRows[Idx].Values[View1.GetItemIndex('产品规格')]);
      end;
      If SelList.IndexOf(Id)=-1 Then Begin
        SelList.Add(ID);
        ListBox1.Items.Add(lstMc);
      End;
    end;
  end;
end;

procedure TFrmSelCommTbl.BatchToRClick(Sender: TObject);
Var
  Id,sItem:String;
  Mark:TBookmark;
begin
  View1.ApplyDataSetFilterandOrder;
  If cdsComm.RecordCount = 0 Then Exit;
  SelList.Clear;
  ListBox1.Clear;
  Mark:=cdsComm.GetBookmark;
  cdsComm.DisableControls;
  cdsComm.First;
  while not cdsComm.Eof do begin
    Id:=InttoStr(cdsComm.FieldByName('ID').asInteger);
    sItem := '';
    if cdsComm.FindField('产品名称')<>nil then sItem := Trim(cdsComm.FindField('产品名称').AsString);
    if cdsComm.FindField('花型中文名称')<>nil then sItem := sItem+';'+ Trim(cdsComm.FindField('花型中文名称').AsString);
    if cdsComm.FindField('花型名称')<>nil then sItem := sItem+';'+ Trim(cdsComm.FindField('花型名称').AsString);
    if cdsComm.FindField('产品规格')<>nil then sItem := sItem+';'+ Trim(cdsComm.FindField('产品规格').AsString);
    if cdsComm.FindField('产品编号')<>nil then sItem := sItem+';'+ Trim(cdsComm.FindField('产品编号').AsString);
    sItem := sItem+'('+ID+')';
    If SelList.IndexOf(Id)=-1 Then Begin
      SelList.Add(ID);
      ListBox1.Items.Add(sItem);
    End;
    cdsComm.Next;
  end;
  cdsComm.First;
  if cdsComm.BookmarkValid(Mark) then cdsComm.GotoBookmark(Mark);
  cdsComm.EnableControls;
end;

procedure TFrmSelCommTbl.SetGridBtnClick(Sender: TObject);
begin
//  SetBillMxGrid(stCOMM,ThisTable,View1);
end;

procedure TFrmSelCommTbl.SetTblLst(const Value: string);
var
  sList:TStrings;
  Idx:Integer;
begin
  if FTblLst=Value then Exit;
  FTblLst := Value;
  sList := TStringList.Create;
  try
    SetStrToList(FTblLst,sList);
    cxTab1.Tabs.Clear;
    for Idx := 0 to sList.Count - 1 do begin
      cxTab1.Tabs.Add(sList.Strings[Idx]);
    end;
    cxTab1.TabIndex := 0 ;
  finally
    sList.Free;
  end;   
end;

procedure TFrmSelCommTbl.SpeedButton3Click(Sender: TObject);
var
  Idx:Integer;
begin
  Idx:=ListBox1.ItemIndex;
  if Idx=-1 then Exit;
  ListBox1.Items.Delete(Idx);
  SelList.Delete(Idx);
  If ListBox1.Items.Count>Idx then
    ListBox1.ItemIndex:=Idx
  else begin
    Dec(Idx);
    ListBox1.ItemIndex:=Idx ;
  end;
end;

procedure TFrmSelCommTbl.SpeedButton4Click(Sender: TObject);
begin
  SelList.Clear;
  ListBox1.Clear;
  ListBox1.ItemIndex:=-1;
end;

procedure TFrmSelCommTbl.View1ColumnPosChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  View1.SaveViewToDB(SvData.ADOC,PuserName+'-'+ThisTable);   //保存格式
end;

procedure TFrmSelCommTbl.View1ColumnSizeChanged(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  View1.SaveViewToDB(SvData.ADOC,PuserName+'-'+ThisTable);   //保存格式
end;

procedure TFrmSelCommTbl.View1DataControllerFilterChanged(Sender: TObject);
Var
  Dt: TDataSet;
Begin
  Dt := View1.DataController.DataSet;
  If Assigned(Dt) Then Begin
    Dt.Filter := '';
    Dt.Filtered := False;
  End;
end;


//========================================================================================

procedure ImportDataFromCTDMXView(cdsDtl:TDataSet;chkFld:string='');  //从 生产传递单明细 引入数据
var
  IDs,ID,Cond,sDDH:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  Cond:='(1=1)';
  if cdsDtl.FindField('订单号')<>nil then Begin
    sDDH := GetSS(cdsDtl,'订单号');
    if sDDH<>'' then Begin
      Cond:= '订单号='+AddYH(sDDH);
    End;
  End;

  IDs:=SelCommTbl('生产传递单明细View',Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Application.MainForm);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 生产传递单明细View ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end else
          if (Kdx=0) and (chkFld>'') and (cdsDtl.FindField(chkFld)<>nil) then begin
            if GetSS(cdsDtl,chkFld)>'' then begin
              cdsDtl.Append;
            end;
          end;
          CopyRecord(Qry,cdsDtl,'序号,UUID,ID');
          if GetSS(cdsDtl,'产品名称','',False)='' then Begin
            SampleData(cdsDtl,'产品名称',Qry,'花型中文名称');
          End;
          SampleData(cdsDtl,'FROMID',Qry,'ID');
          SampleData(cdsDtl,'CTDID',Qry,'ID');
          SampleData(cdsDtl,'CTDMXID',Qry,'ID');
          SampleData(cdsDtl,'订单数量',Qry,'数量');
          SampleData(cdsDtl,'结算数量',Qry,'未完成数');
          SampleData(cdsDtl,'产品分类',Qry,'产品类别');
          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

procedure ImportDataFromCPRKDMXJY(cdsDtl:TDataSet);  //从 成品入库单明细结余VIEW 引入数据
var
  IDs,ID,Cond,sDDH:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  Cond:='(1=1)';
  if cdsDtl.FindField('订单号')<>nil then Begin
    sDDH := GetSS(cdsDtl,'订单号');
    if sDDH<>'' then Begin
      Cond:= '订单号='+AddYH(sDDH);
    End;
  End;
  Cond := Cond +' and 库存结余>0';

  IDs:=SelCommTbl('成品入库单明细结余VIEW',Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Application.MainForm);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 成品入库单明细结余VIEW ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end;
          CopyRecord(Qry,cdsDtl,'序号,ID');
          if GetFF(cdsDtl,'装箱数量')=0 then begin
            SampleData(cdsDtl,'装箱数量',cdsDtl,'每箱数量');
          end;
          if GetSS(cdsDtl,'产品名称')='' then Begin
            SampleData(cdsDtl,'产品名称',cdsDtl,'花型中文名称');
          End;
          SampleData(cdsDtl,'结算数量',Qry,'库存结余');
          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

procedure ImportDataFromBillMX(cdsDtl:TDataSet;MxSource:string;BindDDH:string='');  //从生 指定数据源 引入数据
var
  IDs,ID,Cond,sDDH,JYFld:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  if TblExist(MxSource)=False then begin
    MessageError(Format('指定的数据源[%s],表不存在,请检查审批配置!',[MxSource]));
    Exit;
  end;
  Cond:='(1=1)';
  if cdsDtl.FindField('订单号')<>nil then Begin
    sDDH := GetSS(cdsDtl,'订单号');
    if sDDH<>'' then Begin
      Cond:= '订单号='+AddYH(sDDH);
    End;
  End;

  if TblExistFld(MxSource,'库存结余') then JYFld:='库存结余'
  else if TblExistFld(MxSource,'结余数量') then JYFld:='结余数量'
  else JYFld:='!';

  if JYFld<>'!' then begin
    Cond := Cond +' and '+JYFld+'>0';
  end;

  IDs:=SelCommTbl(MxSource,Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Application.MainForm);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From '+MxSource;
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end;
          CopyRecord(Qry,cdsDtl,'序号,ID');
          if GetSS(cdsDtl,'产品名称')='' then Begin
            SampleData(cdsDtl,'产品名称',cdsDtl,'花型中文名称');
          End;
          SampleData(cdsDtl,'结算数量',Qry,'数量');
          SampleData(cdsDtl,'结算数量',Qry,JYFld);
          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

procedure ImportDataFromJGHTMX(cdsDtl:TDataSet;MxSource:string);  //从生 采购加工合同明细VIEW 引入数据
var
  IDs,ID,Cond,sDDH,JYFld:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  if TblExist(MxSource)=False then begin
    MessageError(Format('指定的数据源[%s],表不存在,请检查审批配置!',[MxSource]));
    Exit;
  end;
  Cond:='(1=1)' ;
  if cdsDtl.FindField('订单号')<>nil then Begin
    sDDH := GetSS(cdsDtl,'订单号');
    if sDDH<>'' then Begin
      Cond:= '订单号='+AddYH(sDDH);
    End;
  End;
  
  Cond := Cond + ' and 合同类型 like ''%加工%'' ';

  if TblExistFld(MxSource,'库存结余') then JYFld:='库存结余'
  else if TblExistFld(MxSource,'结余数量') then JYFld:='结余数量'
  else JYFld:='!';

  if JYFld<>'!' then begin
    Cond := Cond +' and '+JYFld+'>0';
  end;

  IDs:=SelCommTbl(MxSource,Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Application.MainForm);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From '+MxSource;
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end;
          CopyRecord(Qry,cdsDtl,'序号,ID');
          if GetSS(cdsDtl,'产品名称')='' then Begin
            SampleData(cdsDtl,'产品名称',cdsDtl,'花型中文名称');
          End;
          SampleData(cdsDtl,'外发工厂',Qry,'供方简称');
          SampleData(cdsDtl,'结算数量',Qry,'数量');
          SampleData(cdsDtl,'HTMXUUID',Qry,'HTMXUUID');
          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

procedure InportFromSCCTD(cdsDtl:TDataSet;AddFirstRec:Boolean=False;BindDDH:string='');  //从生产传递单导入数据
var
  CTDH,Ids,DDH,Cond,Gcjc:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  if BindDDH='' then begin
    DDH := GetSS(cdsDtl,'订单号','',False);
  end else begin
    DDH := BindDDH;
  end;
  Gcjc := GetSS(cdsDtl,'工厂简称','',False);
  CTDH:='';
  Cond := '';
  if DDH<>'' then begin
    Cnt:= GetRecCount('生产传递单','订单号','订单号='+addYH(DDH));
    case Cnt of
      0: begin
           MessageError(Format('订单号 %s 还没有录入生产传递单，请选择其他订单号!',[DDH]));
           CTDH:='';
         end;
      1: begin
          CTDH := GetFldValue('生产传递单','生产传递单号','订单号='+addYH(DDH));
         end;
    end;
  end;
  if CTDH='' then begin
    if DDH>'' then Cond := '订单号 LIKE '+addYH('%'+DDH+'%');
    CTDH := SelTbl('生产传递单','生产传递单号',Cond,'日期',
        '生产传递单号,日期,订单号,客户订单号,下单人,产品名称,总数量,下单日期,交货日期,面料要求,部门名称,业务员名称');
  end;
  if CTDH='' then Exit;
  Ids := SelCommTbl('生产传递单明细','生产传递单号='+AddYH(CTDH),'生产传递单号');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select 订单号, MX.生产传递单号,MX.序号,MX.产品编号, ISNULL(CP.中文名称,ISNULL(MX.产品名称,MX.花型中文名称)) AS 产品名称, ');
    Qry.SQL.Add('MX.产品规格,MX.产品类别,MX.花型中文名称,MX.客户产品编号,MX.数量 as 合同数量,MX.数量, ');
    Qry.SQL.Add('    ISNULL(MX.数量,0)-ISNULL(MX.入库数量,0) as 未完成数,MX.数量单位,MX.颜色,MX.发货国别, MX.ID ');
    Qry.SQL.Add('FROM 生产传递单明细 MX ');
    Qry.SQL.Add('left join 生产传递单 HD ON HD.生产传递单号=MX.生产传递单号 ');
    Qry.SQL.Add('Left Join 产品表 CP On CP.产品编号=Mx.产品编号 ');
    Qry.SQL.Add('Where MX.ID in '+IDs);
    Qry.SQL.Add('Order By MX.生产传递单号,MX.序号');

    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then begin
          cdsDtl.Append;
          if Gcjc<>'' then SampleData(cdsDtl,'工厂简称',Gcjc);
        end;
      end else begin
        cdsDtl.Append;
        if Gcjc<>'' then SampleData(cdsDtl,'工厂简称',Gcjc);
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');
      if GetSS(cdsDtl,'产品名称','<>',False)='' then Begin
        SampleData(cdsDtl,'产品名称',Qry,'花型中文名称');
      End;
      SampleData(cdsDtl,'订单数',Qry,'数量');
      SampleData(cdsDtl,'结算数量',Qry,'未完成数');
      SampleData(cdsDtl,'来源类型','生产传递单');
      SampleData(cdsDtl,'FromID',Qry,'ID');
      SampleData(cdsDtl,'CTDID',Qry,'ID');
      SampleData(cdsDtl,'CTDMXID',Qry,'ID');
      SampleData(cdsDtl,'来源合同号',Qry,'生产传递单号');
      SampleData(cdsDtl,'来源序号',Qry,'序号');
      SampleData(cdsDtl,'计价方式','按数量');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure ImportDataFromDED(cdsDtl:TDataSet;BindDDH:string='';FacJC:string='');  //从 生产传递单_定额单 引入数据
var
  Ids,DDH,Cond:string;
  Qry:TADOQuery;
  Cnt:Integer;
begin
  DDH := BindDDH;
  Cond := '1=1';
  if DDH>'' then Cond := '订单号 LIKE '+addYH('%'+DDH+'%');

  Ids := SelCommTbl('生产传递单_定额单View',Cond,'生产传递单号');
  if Ids='' then Exit;
  IDs := '('+Ids+')';
  Qry := TADOQuery.Create(Application);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From 生产传递单_定额单View MX ');
    Qry.SQL.Add('Where MX.ID in '+IDs);
    Qry.SQL.Add('Order By MX.生产传递单号,MX.序号');

    Qry.Open;
    Qry.First;
    Cnt := 0 ;
    while not Qry.Eof do begin
      Inc(Cnt);
      if Cnt=1 then begin
        if cdsDtl.RecordCount=0 then begin
          cdsDtl.Append;
        end;
      end else begin
        cdsDtl.Append;
      end;
      CopyRecord(Qry,cdsDtl,'序号;ID');

      SampleData(cdsDtl,'数量',Qry,'定额数');
      SampleData(cdsDtl,'备注',Qry,'定额备注');
      SampleData(cdsDtl,'含税单价',Qry,'单价');
      SampleData(cdsDtl,'含税金额','数量','含税单价',2);

      SampleData(cdsDtl,'来源类型','生产传递单_定额单');
      SampleData(cdsDtl,'FromID',Qry,'ID');
      SampleData(cdsDtl,'CTDMXID',Qry,'ID');
      SampleData(cdsDtl,'计价方式','按数量');
      if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;


procedure ImportDataFromCJKLD(cdsDtl:TDataSet);  //从 裁剪开料单明细 引入数据
var
  IDs,ID,Cond,sDDH:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  Cond:='(1=1)';
  if cdsDtl.FindField('订单号')<>nil then Begin
    sDDH := GetSS(cdsDtl,'订单号');
    if sDDH<>'' then Begin
      Cond:= '订单号='+AddYH(sDDH);
    End;
  End;

  IDs:=SelCommTbl('裁剪开料单明细VIEW',Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Application.MainForm);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 裁剪开料单明细VIEW ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end;
          CopyRecord(Qry,cdsDtl,'序号,ID');
          if GetSS(cdsDtl,'产品名称','',False)='' then Begin
            SampleData(cdsDtl,'产品名称',cdsDtl,'花型中文名称');
          End;
          SampleData(cdsDtl,'KLDMXID',Qry,'ID');   //开料单明细ID
          SampleData(cdsDtl,'裁剪数量',Qry,'实际裁剪数');  // 产量统计表中的裁剪数量即为开料单中的实际裁剪料
          SampleData(cdsDtl,'数量',Qry,'订单数');

          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

procedure ImportDataFromXSHTMX(cdsDtl:TDataSet;MxSource,KHJC:string);  //从 销售合同明细VIEW 引入数据
var
  IDs,ID,Cond,sDDH,JYFld:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx,Kdx:Integer;
begin
  if TblExist(MxSource)=False then begin
    MessageError(Format('指定的数据源[%s],表不存在,请检查审批配置!',[MxSource]));
    Exit;
  end;
  Cond:='(1=1)' ;
  if KHJC>'' then begin
    Cond := '买方简称='+addYH(KhJC);
  end;

  if cdsDtl.FindField('订单号')<>nil then Begin
    sDDH := GetSS(cdsDtl,'订单号');
    if sDDH<>'' then Begin
      Cond:= Cond+ ' And 订单号='+AddYH(sDDH);
    End;
  End;

  JYFld:='结余数量';

  if JYFld<>'!' then begin
    Cond := Cond +' and '+JYFld+'>0';
  end;

  IDs:=SelCommTbl(MxSource,Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Application.MainForm);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From '+MxSource;
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      Kdx:=0;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          if (Kdx>0) or (cdsDtl.RecordCount=0) then begin
            cdsDtl.Append;
          end;
          CopyRecord(Qry,cdsDtl,'序号,ID');
          SampleData(cdsDtl,'出货数量',Qry,'结余数量');
          SampleData(cdsDtl,'htmxuuid',Qry,'htmxuuid');
          SampleData(cdsDtl,'金额','出货数量','单价',2,'*');
          if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
          Inc(Kdx);
        end;
      end;
      Qry.Close;
    except
      ShowADOCError;
    end;
  finally
    IDList.Free;
    Qry.Free;
  end;
end;

end.
