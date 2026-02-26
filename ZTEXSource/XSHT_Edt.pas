unit XSHT_Edt;

interface        

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, DB, ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxGraphics, cxDropDownEdit, cxDBEdit, cxCalendar, cxMemo, cxStyles, Math,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxCurrencyEdit, Menus, StdActns, ActnList,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxImage, RM_dset, RM_dbset, TypePublic,
  cxBlobEdit, Grids, DBGrids, Sign_RSFrame, cxGridBandedTableView,
  cxGridDBBandedTableView;

type
  TFrmXSHTEdt = class(TFrmBaseEdt)
    PnlTop: TAutoPanel;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label3: TLabel;
    KHJCBox: TcxDBButtonEdit;
    Label4: TLabel;
    KHMCBox: TcxDBTextEdit;
    Label5: TLabel;
    KHDBBox: TcxDBTextEdit;
    Label6: TLabel;
    KHFaxBox: TcxDBTextEdit;
    Label7: TLabel;
    GSJCBox: TcxDBComboBox;
    Label8: TLabel;
    GSDBBox: TcxDBComboBox;
    PnlMx: TAutoPanel;
    AutoPanel3: TAutoPanel;
    GroupBox1: TGroupBox;
    TKMemo: TcxDBMemo;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1XH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    LoadTKMainMnu: TMenuItem;
    SaveTKMnu: TMenuItem;
    Label9: TLabel;
    JHRQBox: TcxDBDateEdit;
    Label10: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label11: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label12: TLabel;
    KHTexBox: TcxDBTextEdit;
    View1MEMO: TcxGridDBColumn;
    Splitter1: TSplitter;
    LoadTkMnu: TMenuItem;
    N3: TMenuItem;
    StopBatchMnu: TMenuItem;
    InportRecBtn: TSpeedButton;
    View1CPTM: TcxGridDBColumn;
    Label13: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    View1Color: TcxGridDBColumn;
    View1ZXSL: TcxGridDBColumn;
    btnFromExcel: TSpeedButton;
    dlgOpen1: TOpenDialog;
    View1XS: TcxGridDBColumn;
    View1LZM: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    Label14: TLabel;
    PTBox: TcxDBComboBox;
    YWYBox: TcxDBComboBox;
    Label15: TLabel;
    BoxHTLX: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1HSDJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure FormShow(Sender: TObject);
    procedure GFJCBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure GFJCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure XFJCBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure SaveTKMnuClick(Sender: TObject);
    procedure DDHBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1PMPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure LoadTkMnuClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure GroupBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure StopBatchMnuClick(Sender: TObject);
    procedure POPMustInPutPopup(Sender: TObject);
    procedure View1XHHeaderClick(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure View1JEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure View1KHBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure btnFromExcelClick(Sender: TObject);
    procedure View1ZXSLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure SubmitBtnClick(Sender: TObject);
  private
    { Private declarations }
    FCpmcLst:TStrings;       //明细产品名称列表
    FttlSL,FttlJE:Double;    //合计数量，合计金额
    FStopBatch:Boolean;
    Procedure UpdateKHInfo(DwBH: String); //根据厂家编号更新资料
    Procedure GetGSInfo(sTxt: String = ''); //根据中文名称获取本公司的资料
    Procedure LoadDefaultData(Cate:string);  //装载默认内容
    procedure SaveAsDefaultData; //保存为默认内容
    procedure CreateTKMenu;  //创建条款菜单
    procedure SetColumnHeaderClick; virtual;   //设置列标题点击事件

    procedure SetOpenNoByDDH(DDH:String); //根据订单号生成合同号

    procedure CalccdsDtlXS;  //计算箱数

    procedure FreshPTCombobox;  //刷新销售平台的相关列表
  public
    { Public declarations }

    procedure BeforeReWriteDtlKey; override;   //在重写明细主键前执行的事务
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
    procedure AfterReWriteDtlKey; override;  //在重写明细主键后执行的事务

    procedure OnMxChangeFldValue(Fld:string);  override;  //当明细改变字段的值时,执行的事件
    procedure OpenData(sOpenNo:string); override;   //打开数据
  end;

var
  FrmXSHTEdt: TFrmXSHTEdt;

procedure OpenXSHTEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');

implementation

uses
  Sv_Data, Values, MyPublic, SelClient, Sel_Tbl, Sel_CommTbl, Set_Color, MxEditGrid_Set,
  PreviewForm, Pic_Stretch, View_Pic, Ean13unit,
  Show_Error, Product_New, ShowMemou, Sel_DDH, Grid_Style, XSHTinportXls;

{$R *.dfm}

procedure OpenXSHTEdt(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmXSHTEdt := TFrmXSHTEdt.Create(Application.MainForm);
  FrmXSHTEdt.OpenNo := sOpenNO;
  FrmXSHTEdt.BllState := aBllState;
  FrmXSHTEdt.LinkTbl := ALinkTbl;
  FrmXSHTEdt.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmXSHTEdt, Application.MainForm);
end;

procedure TFrmXSHTEdt.AppRecBtnClick(Sender: TObject);
var
  Dt:TDataSet;
begin
//  inherited;
  if cxGrid1.ActiveView=nil then raise Exception.Create('cxGrid1.ActiveView is NULL');
  if not (cxGrid1.ActiveView is TcxGridDBTableView) then raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  if Dt.Active=False then Exit;

  if Dt.Active then Dt.Append;
  if Dt.State in [dsInsert,dsEdit] then Dt.Post;
end;

procedure TFrmXSHTEdt.CreateTKMenu;  //创建条款菜单
var
  Qry:TADOQuery;
  Mnu:TMenuItem;
  Lx:String;
begin
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select 合同类型 From F_采购加工合同类型 ');
    Qry.SQL.Add('Where 合同大类=' + addYH('销售合同') );
    Qry.SQL.Add('Order By 编号 ');
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'编号','99');
      SampleData(Qry,'合同大类','销售合同');
      SampleData(Qry,'合同类型','销售合同');
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    end;
    LoadTKMainMnu.Clear;
    Qry.First;
    while not Qry.Eof do begin
      Lx := GetSS(Qry,'合同类型');
      Mnu := TMenuItem.Create(LoadTKMainMnu);
      Mnu.Caption := Lx +'-合同条款';
      Mnu.Hint := Lx ;
      Mnu.OnClick := LoadTkMnuClick;
      Mnu.Visible := True;
      LoadTKMainMnu.Add(Mnu);
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmXSHTEdt.DDHBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  DDH:string;
begin
  inherited;
  DDH := SelDDH('');
  if DDH='' then Exit;
  SampleData(cdsMain,'订单号',DDH);
  SetOpenNoByDDH(DDH); //根据订单号生成合同号
end;

procedure TFrmXSHTEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  if DDH='' then exit;
  DDH := GetRealDDH(DDH);
  if FldValueExist('订单号表','订单号',DDH)=False then begin
    MessageError(Format('订单号 %s 不存在!',[DDH]));
  end;
  SampleData(cdsMain,'订单号',DDH);
  SetOpenNoByDDH(DDH); //根据订单号生成合同号
end;

procedure TFrmXSHTEdt.DelRecBtnClick(Sender: TObject);
var
  Dt:TDataSet;
begin
//  inherited;
  if cxGrid1.ActiveView=nil then raise Exception.Create('cxGrid1.ActiveView is NULL');
  if not (cxGrid1.ActiveView is TcxGridDBTableView) then raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  if Dt.Active=False then Exit;
  if Dt.Active and not(Dt.IsEmpty) then View1.Controller.DeleteSelection;
end;

procedure TFrmXSHTEdt.DnRecBtnClick(Sender: TObject);
var
  Dt:TDataSet;
begin
//  inherited;
  if cxGrid1.ActiveView=nil then raise Exception.Create('cxGrid1.ActiveView is NULL');
  if not (cxGrid1.ActiveView is TcxGridDBTableView) then raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  if Dt.Active=False then Exit;
  MoveDnRecord(Dt as TCustomADODataSet);
end;

procedure TFrmXSHTEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='销售合同';  //主表名
  DtlTbl:='销售合同明细';  //明细表名
  KeyFld:='合同号';  //主表主键字段名
end;

procedure TFrmXSHTEdt.FormShow(Sender: TObject);
begin
  inherited;
  FreshComboBox(GSJCBox.Properties.Items,'公司名称','简称');
  FreshComboBox(GSDBBox.Properties.Items,'用户表','姓名');
  FreshComboBox(TcxComboBoxProperties(View1SLDW.Properties).Items,'F_数量单位','数量单位');
  FreshPTCombobox;  //刷新销售平台的相关列表
  FreshComboBox(BoxHTLX,'F_销售合同类型','合同类型','','编码');

end;

procedure TFrmXSHTEdt.FreshPTCombobox;    //刷新销售平台的相关列表
var
  Qry:TADOQuery;
  pt,ywys,Man:string;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text:='SELECT 编码,销售平台,平台业务员 FROM F_销售平台 ORDER BY 编码,ID';
    Qry.Open;
    Qry.First;
    ywys:='';
    PTBox.Properties.Items.Clear;
    YWYBox.Properties.Items.Clear;
    while not Qry.Eof do begin
      pt:=GetSS(Qry,'销售平台');
      Man:=GetSS(Qry,'平台业务员');
      if (pt>'') and (PTBox.Properties.Items.IndexOf(pt)=-1) then begin
        PTBox.Properties.Items.Add(pt);
      end;
      if Man>'' then begin
        if ywys>'' then ywys:=ywys+',';
        ywys:=ywys+Man;
      end;
      Qry.Next;
    end;
    SetStrToList(ywys,DList,',');
    YWYBox.Properties.Items.Assign(DList);
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmXSHTEdt.GFJCBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  CID, WhereStr: String;
Begin
  WhereStr := ' (ISNULL(删除,0)=0)';   //  and (国别=''中国'')
  CID := MySelClient('客户简称',2,WhereStr);   {0:全部客户;1:国外客户;2:国内工厂;3:货代公司}
  if CID='' then Exit;
  SampleData(cdsMain,'买方简称',CID);
  UpdateKHInfo(Cid); //根据厂家编号更新资料
end;

procedure TFrmXSHTEdt.GFJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss:=VarToStrDef(DisplayValue,'');
  SampleData(cdsMain,'买方简称',ss);
  UpdateKHInfo(SS); //根据厂家编号更新资料
end;

procedure TFrmXSHTEdt.GroupBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Pt:TPoint;
begin
  inherited;
  if TKMemo.Properties.ReadOnly or (TKMemo.Enabled = False) then Exit;
  if Y>15 then Exit;
  
  Pt.X := X + GroupBox1.Left + Self.Left;
  Pt.Y := Y + GroupBox1.Top + Self.Top;
  Pt := ClientToScreen(Pt);
  PopupMenu1.Popup(Pt.X,Pt.Y);
end;


procedure TFrmXSHTEdt.SortRecBtnClick(Sender: TObject);
var
  Dt:TDataSet;
  Idx,Cnt:Integer;
begin
//  inherited;
  if cxGrid1.ActiveView=nil then raise Exception.Create('cxGrid1.ActiveView is NULL');
  if not (cxGrid1.ActiveView is TcxGridDBTableView) then raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  if Dt.Active=False then Exit;
  Dt.CheckBrowseMode;
  TcxGridDBTableView(cxGrid1.ActiveView).ApplyDataSetFilterandOrder;
  Dt.First;
  Cnt := Dt.RecordCount;
  for Idx := 1 to Cnt do begin
    SampleData(Dt,'序号',LeftWith0(Idx,4));
    Dt.CheckBrowseMode;
    Dt.Next;
  end;
  Dt.First;
end;

procedure TFrmXSHTEdt.StopBatchMnuClick(Sender: TObject);
begin
  inherited;
  FStopBatch := not FStopBatch;
end;

procedure TFrmXSHTEdt.SubmitBtnClick(Sender: TObject);
begin
  if GetBB(cdsMain,'提交')=False then begin
    if Pos('电商',GetFldValue('订单号表','订单来源','订单号='+addYH(GetSS(cdsMain,'订单号'))))>0 then begin  //如果是电商订单
      if GetSS(cdsMain,'销售平台')='' then Begin
        MessageError('从2025年12月开始,电商订单需要输入销售平台和业务员以区分订单!'+#13+'请录入"销售平台",否则禁止提交!');
        Exit;
      End;
      if GetSS(cdsMain,'业务员')='' then Begin
        MessageError('从2025年12月开始,电商订单需要输入销售平台和业务员以区分订单!'+#13+'请录入"业务员",否则禁止提交!');
        Exit;
      End;
    end;
  end;
  inherited;
end;

procedure TFrmXSHTEdt.UpdateKHInfo(DwBH: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 客户表';
  Qry.SQL.Add('Where (1=1) ');
  Qry.SQL.Add('  and (ISNULL(删除,0)=0) ');
  Qry.SQL.Add('  and (客户编号=''' + DWBH + ''' Or 客户简称=''' + DwBH + ''')');
  Try
    Qry.Open;
    If Not Qry.IsEmpty Then Begin
      SampleData(cdsMain,'买方简称',Qry,'客户简称');
      SampleData(cdsMain,'买方名称',Qry,'客户名称');
      SampleData(cdsMain,'买方代表',Qry,'客户联系人');
      SampleData(cdsMain,'买方地址',Qry,'客户地址');
      SampleData(cdsMain,'买方电话',Qry,'客户电话');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;


procedure TFrmXSHTEdt.UpRecBtnClick(Sender: TObject);
var
  Dt:TDataSet;
begin
//  inherited;
  if cxGrid1.ActiveView=nil then raise Exception.Create('cxGrid1.ActiveView is NULL');
  if not (cxGrid1.ActiveView is TcxGridDBTableView) then raise Exception.Create('cxGrid1.ActiveView not is TcxGridDBTableView');
  Dt := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet;
  if Assigned(Dt)=False then raise Exception.Create('cxGrid1.ActiveView.DataSet is NULL');
  if Dt.Active=False then Exit;

  MoveUpRecord(Dt as TCustomADODataSet);
end;

procedure TFrmXSHTEdt.GetGSInfo(sTxt: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.SQL.Text := 'Select * From 公司名称';
  Qry.SQL.Add('Where 中文名称='+AddYH(sTxt));
  Qry.SQL.Add(' or 简称='+AddYH(sTxt));
  Qry.SQL.Add(' or 英文名称='+AddYH(sTxt));
  Try
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Close;
      Qry.SQL.Text := 'Select top 1 * from 公司名称';
      Qry.Open;
    end;
    SampleData(cdsMain,'卖方简称',Qry,'简称');
    SampleData(cdsMain,'卖方代表',Qry,'法人代表');
    SampleData(cdsMain,'卖方电话',Qry,'电话');
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

procedure TFrmXSHTEdt.View1ColumnPosChanged(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  View1.SaveViewToDB(SvData.ADOC,PuserName);
end;

procedure TFrmXSHTEdt.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True,False);
end;

procedure TFrmXSHTEdt.View1FocusedItemChanged(Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if Assigned(AFocusedItem)=False then Exit;
  GridFocusField:=AFocusedItem.DataBinding.FilterFieldName;   //表格当前焦点字段
end;

procedure TFrmXSHTEdt.View1HSDJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '单价';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'金额','数量','单价',2,'*');
end;

procedure TFrmXSHTEdt.View1JEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '金额';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'单价','金额','数量',2,'/');
end;

procedure TFrmXSHTEdt.View1KHBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True,False);
end;

procedure TFrmXSHTEdt.View1PMPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  SelProduct(cdsDtl,True,False);
end;

procedure TFrmXSHTEdt.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '数量';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'金额','数量','单价',2,'*');
  CalccdsDtlXS;  //计算箱数
end;

procedure TFrmXSHTEdt.View1XHHeaderClick(Sender: TObject);
var
  Fld: string;
  ss, Oldss: string;
  Dt: TDataSet;
  dType: TDataType;
  Mark: TBookMark;
  Grid: TcxGridDBTableView;
begin
  if CtrlisDown=False then Exit;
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
      if SameText('数量',Fld)=True then begin
        SampleData(cdsDtl,'金额','数量','单价',2,'*');
      end else
      if SameText('单价',Fld)=True then begin
        SampleData(cdsDtl,'金额','数量','单价',2,'*');
      end;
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

procedure TFrmXSHTEdt.View1ZXSLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  inherited;
  Fld := '装箱数量';
  vv := VariantAsNumber(DisplayValue);
  SampleData(cdsDtl,Fld,vv);
  CalccdsDtlXS;  //计算箱数
end;

procedure TFrmXSHTEdt.XFJCBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss := VarToStrDef(DisplayValue,'');
  SampleData(cdsMain,'卖方简称',ss);
  GetGSInfo(ss);  //获取其他信息
end;

procedure TFrmXSHTEdt.LoadDefaultData(Cate:string);
var
  Qry:TADOQuery;
begin
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * from F_采购加工合同类型 ');
    Qry.SQL.Add('Where 合同类型=' + AddYH(Cate) );
    Qry.Open;
    if Qry.IsEmpty=False then begin
      SampleData(cdsMain,'合同条款',Qry,'合同条款');
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmXSHTEdt.LoadTkMnuClick(Sender: TObject);
var
  Cate:String;
begin
  inherited;
  Cate := (Sender as TMenuItem).Hint;
  if Cate='' then Exit;
  if MessageYesCancel('确实要装载"'+Cate+'"的合同条款吗?')<>mrYes then Exit;
  LoadDefaultData(Cate);
end;

procedure TFrmXSHTEdt.OnMxChangeFldValue(Fld: string);
begin
  inherited;
  if SameText('数量',Fld) then begin
    SampleData(cdsDtl,'金额','数量','单价',2,'*');
  end else
  if SameText('单价',Fld) then begin
    SampleData(cdsDtl,'金额','数量','单价',2,'*');
  end;
end;

procedure TFrmXSHTEdt.OpenData(sOpenNo: string);
begin
  inherited;
end;

procedure TFrmXSHTEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  View1.LoadViewFromDB(SvData.ADOC,PuserName);
  View1.DeleteInvalidColumn;  //删除无效的列
  View1.ChangeColumnCaption('产品条码','条形码');
  View1.ChangeColumnCaption('数量单位','单位');
  View1.ChangeColumnCaption('产品名称','花型中文名称');
  CreateTKMenu;  //创建条款菜单
  SetColumnHeaderClick;
end;

procedure TFrmXSHTEdt.POPMustInPutPopup(Sender: TObject);
begin
  inherited;
  StopBatchMnu.Checked := FStopBatch;
end;


procedure TFrmXSHTEdt.PrintBtnClick(Sender: TObject);
Var
  vGsMc, vCap, VMail: String;
Begin
  If cdsMain.Active=False Then Exit;
  If Modi Then SaveBtn.Click;
  AddPrnTask(MainTbl,OpenNo);

  vGsMc := '';
  if cdsMain.FindField('卖方简称')<>nil then
    vGsMc := Trim(cdsMain.FieldByName('卖方简称').AsString);
  LocateGsMc(vGsMc); //定位公司抬头
  vMail := '';

  vCap := GetRptList(MainTbl,MainTbl);
  ViewReport(Self, vCap, vCap, vMail, MainTbl, KeyFld, OpenNo,True);
end;

procedure TFrmXSHTEdt.SaveAsDefaultData;
var
  Qry:TADOQuery;
  Cate:String;
begin
  Cate := '销售合同';
  if MessageYesCancel('确认要将当前的合同条款设置为"'+Cate+'"的默认合同条款吗?')<>mrYes then Exit;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * from F_采购加工合同类型 ');
    Qry.SQL.Add('Where 合同类型=' + AddYH(Cate) );
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'合同大类',Cate);
      SampleData(Qry,'合同类型',Cate);
      Qry.Post;
    end;
    if Not (Qry.State in [dsInsert,dsEdit]) then Qry.Edit;
    SampleData(Qry,'合同条款',cdsMain,'合同条款');
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmXSHTEdt.SaveBtnClick(Sender: TObject);
begin
  if Getss(cdsMain,'商品描述')='' then Begin
    cdsDtl.First;
    SampleData(cdsMain,'商品描述',GetSS(cdsDtl,'产品名称'));
  End;
  inherited;

end;

procedure TFrmXSHTEdt.SaveTKMnuClick(Sender: TObject);
begin
  inherited;
  SaveAsDefaultData; //保存为默认内容
end;

procedure TFrmXSHTEdt.SetColumnHeaderClick;
var
  Idx:Integer;
begin
  for Idx := 0 to View1.ColumnCount - 1 do begin
    View1.Columns[Idx].OnHeaderClick := View1XHHeaderClick;
  end;
end;

procedure TFrmXSHTEdt.SetOpenNoByDDH(DDH: String);  //根据订单号生成合同号
var
  Qry:TADOQuery;
  Idx:Integer;
  sHth,ThisID:String;
  HthList:TStrings;
begin
  if isNew=False then Exit;   //如果不是新单,不更改合同号
  HthList := TStringList.Create;
  Qry:=TAdoQuery.Create(nil);
  Try
    if cdsMain.Active then begin
      ThisID := GetSS(cdsMain,'ID');
    end else begin
      ThisID:='0';
    end;
    Qry.Connection:=SvData.Adoc;
    Qry.SQL.add('Select 订单号,合同号 From 销售合同 ');
    Qry.SQL.add('Where 订单号='+addYH(DDH));
    Qry.SQL.Add('  and ID<>'+addYH(ThisID));  //排除当前的记录
    Qry.SQL.Add('Order By 合同号 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      HthList.Add(GetSS(Qry,'合同号'));
      Qry.Next;
    end;
    For Idx:=0 to 9999 do begin
      if Idx=0 then sHth := DDH
      else begin
        sHth := DDH+'-'+Inttostr(Idx);
      end;
      if HthList.IndexOf(sHth)=-1 then begin
        OpenNo := sHth;
        Break;
      end;
    end;
    Qry.Close;
  Finally
    HthList.Free;
    Qry.Free;
  End;

end;

procedure TFrmXSHTEdt.cdsMainNewRecord(DataSet: TDataSet);
var
  DefaJC,sDab,sTel,sCity,sLX:string;
begin
  inherited;
  DefaJC := GetDefaGsmc(True,'简称');
  sDab := GetFldValue('公司名称','法人代表','简称='+addYH(defaJC));
  sTel := GetFldValue('公司名称','电话','简称='+addYH(defaJC));
  sCity := GetFldValue('公司名称','城市标识码','简称='+addYH(defaJC));
  if BoxHTLX.Properties.Items.Count>0 then begin
    sLX:=BoxHTLX.Properties.Items.Strings[0];
  end else begin
    sLX:='成品';
  end;
  SampleData(cdsMain,'合同类型',sLX);
  SampleData(cdsMain,'卖方简称',DefaJC);
  SampleData(cdsMain,'卖方代表',sDab);
  SampleData(cdsMain,'卖方电话',sTel);
  SampleData(cdsMain,'签订地址',sCity);
  
  LoadDefaultData('销售合同');  //装载对应的合同条款
end;

procedure TFrmXSHTEdt.BeforeReWriteDtlKey;
begin
  inherited;
  FttlSL := 0;    //合计数量
  FttlJE := 0;    //合计金额
  if Assigned(FCpmcLst)=False then FCpmcLst := TStringList.Create;
  FCpmcLst.Clear;
end;

procedure TFrmXSHTEdt.btnFromExcelClick(Sender: TObject);
begin
  inherited;
  LoadExcelFile(cdsDtl,MsgPnl);  //引入Excel文件数据
end;

procedure TFrmXSHTEdt.OnReWriteDtlKey;
var
  ss:string;
begin
  inherited;
  FttlSL := FttlSL + GetFF(cdsDtl,'数量');    //合计数量
  FttlJE := FttlJE + GetFF(cdsDtl,'金额');    //合计金额
  ss:= GetSS(cdsDtl,'产品名称');
  if (ss<>'') and (FCpmcLst.IndexOf(ss)=-1) then begin
    FCpmcLst.Add(ss);
  end;
end;

procedure TFrmXSHTEdt.AfterReWriteDtlKey;
var
  allCPMC:string;
begin
  inherited;
  SampleData(cdsMain,'合计数量',FttlSL);  //合计数量
  SampleData(cdsMain,'合计金额',FttlJE);  //合计金额

  if FCpmcLst.Count=0 then Exit;
  SetListToStr(allCPMC,FCpmcLst);
  SampleData(cdsMain,'商品描述',allCPMC);
  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
end;


procedure TFrmXSHTEdt.CalccdsDtlXS;  //计算箱数
var
  CPbh:string;
  SL,zxSL,XS:Double;
begin
  SL:=GetFF(cdsDtl,'数量');
  zxSL:=GetFF(cdsDtl,'装箱数量');
  if (zxSL=0) then begin
    CPBH:=GetSS(cdsDtl,'产品编号');
    if (CPBH>'') then begin
      zxSL:=GetFldValue('产品表','装箱数量','产品编号='+addYH(CPBH),varDouble);
      SampleData(cdsDtl,'装箱数量',zxSL);
    end;
  end;
  if zxSL<>0 then begin
    XS:=Ceil(Sl/zxSL);
    SampleData(cdsDtl,'箱数',XS,0);
  end;
end;

end.
