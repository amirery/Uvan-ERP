Unit WxHt;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, Sign_RSFrame, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, Buttons, StdCtrls, cxMaskEdit,
  cxButtonEdit, cxContainer, cxLabel, AutoPnl, cxDropDownEdit, cxMRUEdit,
  cxDBEdit, cxCalendar, cxCurrencyEdit, cxMemo, Mask, DBCtrls, TypePublic, cxBlobEdit,
  ComCtrls, cxListView, AutoGrpBox, ActnList, StdActns;

Type
  TFrmWXHT = Class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    LblYwy: TLabel;
    KHJCBox: TcxDBButtonEdit;
    LXCZBox: TcxDBTextEdit;
    LXDHBox: TcxDBTextEdit;
    KHDZBox: TcxDBTextEdit;
    KHMCBox: TcxDBTextEdit;
    QYRQBox: TcxDBDateEdit;
    WbbbBox: TcxDBMRUEdit;
    JgTkBox: TcxDBMRUEdit;
    BgsMcBox: TcxDBMRUEdit;
    KhDDHBox: TcxDBTextEdit;
    YWYMCBOX: TcxDBMRUEdit;
    lbl1: TLabel;
    DDHBox: TcxDBButtonEdit;
    Label15: TLabel;
    Label27: TLabel;
    Label33: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    Label19: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label35: TLabel;
    Label31: TLabel;
    Label18: TLabel;
    Label11: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    FkFsBox: TcxDBMRUEdit;
    CkDlBox: TcxDBMRUEdit;
    QYGKBox: TcxDBMRUEdit;
    MdGkBox: TcxDBMRUEdit;
    MyFsBox: TcxDBMRUEdit;
    MygbBox: TcxDBMRUEdit;
    FKSMBox: TcxDBMRUEdit;
    YSFSBox: TcxDBMRUEdit;
    cxDBMemo1: TcxDBMemo;
    DJJEBox: TcxDBCurrencyEdit;
    TsBox: TcxDBTextEdit;
    View1CPBH: TcxGridDBColumn;
    View1KHCPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1DJMZ: TcxGridDBColumn;
    View1DJJZ: TcxGridDBColumn;
    View1CPSL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1CPDJ: TcxGridDBColumn;
    View1ZJE: TcxGridDBColumn;
    View1DJTJ: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1JHSJ: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1COLOR: TcxGridDBColumn;
    View1KZ: TcxGridDBColumn;
    View1MF: TcxGridDBColumn;
    View1HXMC: TcxGridDBColumn;
    View1DESP: TcxGridDBColumn;
    LblPMJXZPM: TLabel;
    PMJXBox: TcxDBTextEdit;
    Procedure FormCreate(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    Procedure DDHBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
    procedure View1DataControllerSummaryAfterSummary(ASender: TcxDataSummary);
    procedure KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure View1CPBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPMCPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CPDJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1ZJEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DJMZPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DJTJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1DJJZPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cdsMainBeforePost(DataSet: TDataSet);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure cdsDtlBeforePost(DataSet: TDataSet);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure InportRecBtnClick(Sender: TObject);
    procedure YWYMCBOXPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure WbbbBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure MygbBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure SaveBtnClick(Sender: TObject);
    procedure SubmitBtnClick(Sender: TObject);
  Private
    { Private declarations }
    Procedure ValidDDH(sDDH: String);
    Procedure UpDateClient(KhBh: String); //从客户表中更新客户数据
    procedure GetCPInfo(CPBH:string);  //根据产品编号获取产品信息
    procedure FreshMDGByGb(GB:string='');   //根据国别刷新港口
    procedure FreshWBSymbol(wbbb:string='');  //刷新外币符号
  Public
    { Public declarations }
  End;

Var
  FrmWXHT: TFrmWXHT;

procedure OpenWxht(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');


Implementation

Uses
  Sv_Data, MyPublic, Values, Sel_DDH, CateCreateUnit, Product_New, SelKhXjdMxToHT, SelClient,
  Set_Color, QsTxt, XSHTinportXls;

{$R *.dfm}

procedure OpenWxht(sOpenNo:string;ALinkTbl: TDataSet = nil; aBllState:TBllState = btEdit;sExTaskID:string='');
begin
  FrmWXHT := TFrmWXHT.Create(Application.MainForm);
  FrmWXHT.OpenNo := sOpenNO;
  FrmWXHT.BllState := aBllState;
  FrmWXHT.LinkTbl := ALinkTbl;
  FrmWXHT.ExTaskID:=sExTaskID;
  ShowMdiForm(FrmWXHT, Application.MainForm);
end;


procedure TFrmWXHT.cdsDtlBeforePost(DataSet: TDataSet);
begin
  inherited;
  WtDetailLB(DataSet);
end;

procedure TFrmWXHT.cdsDtlNewRecord(DataSet: TDataSet);
begin
  inherited;
  With DataSet Do Begin
    SetNull(DataSet);
    SampleData(DataSet,'序号',LeftWith0(RecordCount + 1, 3));
    SampleData(DataSet,'合同号',OpenNo);
    SampleData(DataSet,'退税率',13);
    If State In [dsInsert, dsEdit] Then Post;
    Edit;
  End;
  View1.FocuceToIndex(1);
end;

procedure TFrmWXHT.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FreshWBSymbol('');  //刷新币别格式
  FreshMDGByGb('');   //根据国别刷新港口
end;

procedure TFrmWXHT.cdsMainBeforePost(DataSet: TDataSet);
Var
  Htje, MjJe, RmbJe: Double; //合同金额(外币); 美金金额; 人民币金额
  ZMjHl, ZRmbHl, MjFl: Double; //折美金汇率; 折人民币汇率; 美金费率(非汇率0
  Wbbb, WBZMjHl, MJZRmbHl: String; //外币币别; 外币折美金汇率; 美金折人民币汇率
  Ml: Double; //毛利
  s: String;
Begin
  With DataSet Do Begin
    Wbbb := Trim(FieldByName('外币币别').AsString);
    WbZMJHL := Get_Prop(Wbbb + '折美金汇率', '1.00');
    MJZRmbHl := FloatToStr(GetUSDHL('USD'));  //获取外币的汇率

    HtJe := FieldByName('合计金额').AsFloat;
    if Htje <0 then Htje:=0;

    ZMjHl := FieldByName('折美元汇率').AsFloat;
    ZRmbHl := FieldByName('折人民币汇率').AsFloat;
    If ZMjHl = 0 Then ZMjHl := StrtoFloat(WbZMjHl);
    If ZRmbHl = 0 Then ZRmbHl := StrtoFloat(MjZRmbHl);

    MJJE := HtJe * ZMjHl; //外币金额 转换为 美金 金额
    RmbJe := Mjje * ZRmbHl; //将美金 转换为 人民币

    if MjJe<0 then MjJe:=0;
    Edit;
    FieldByName('折美元汇率').AsFloat := ZMjHl;
    FieldByName('折人民币汇率').AsFloat := ZRmbHl;
    FieldByName('折美元金额').AsString := MyFormatFloat('0.00', MjJe);
    FieldByName('折人民币金额').AsString := MyFormatFloat('0.00', RmbJe);
    S := Trim(FieldByName('保险比例').AsString);
    If Not IsNumBer(s) Then s := '110';
    If StrtoFloat(S) = 0 Then S := '110';
//    BxBl := StrtoFloat(S); //保险比例
//    If Pos('BUYER', UpperCase(FieldByName('保险方').AsString)) = 0 Then
//      FieldByName('保险费额').AsString := MyFormatFloat('0.00', Htje * Bxbl / 100 * 0.1 / 100)
//    Else
//      FieldByName('保险费额').AsString := '0.00';

//    FieldByName('公司费用').AsString := MyFormatFloat('0.00', Htje * GsFyBl / 100);

    MjFl := FieldByName('美金费率').AsFloat;
    If MjFl = 0 Then
      FieldByName('美金费率').AsFloat := GetUSDHL('MJFL');

    Ml := MjJe * ZRmbHl + FieldByName('退税金额').AsFloat -
         FieldByName('收购金额').AsFloat - FieldByName('客户佣金').AsFloat
         -FieldByName('公司费用').AsFloat - FieldByName('海运运费').AsFloat
         -FieldByName('保险费额').AsFloat - FieldByName('其他费用').AsFloat;

    {毛利计算公式
     毛利 :=美金金额*美金折人民币汇率+退税金额-
       收购金额-客户佣金-公司费用-海运运费-保险费额-其他费用
         }

    FieldByName('销售毛利').AsString := MyFormatFloat('0.00', Ml);

  End;
end;

procedure TFrmWXHT.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  With DataSet Do Begin
    if RecordCount>0 then begin
      Cancel;
      First;
      Edit;
      Exit;
    end;
    SetNull(DataSet);
    Edit;
    FieldByName('合同号').AsString := OpenNo;
    FieldByName('日期').AsDateTime := Date;
    FieldByName('外币币别').AsString := 'USD';
    FieldByName('折人民币汇率').AsFloat := GetUSDHL('USD');
    FieldByName('本公司名称').AsString := GetFldValue('公司名称', '英文名称', '默认=1');
    FieldByName('贸易方式').AsString := '一般贸易';
    FieldByName('折美元汇率').AsFloat := 1.00;
    FieldByName('美金费率').AsFloat := GetUSDHL('MJFL');

    FieldByName('部门编号').AsString := PBmBh;
    FieldByName('部门名称').AsString := PBmmc;
    FieldByName('业务员编号').AsString := PUserId;
    FieldByName('业务员名称').AsString := PUserName;
    FieldByName('使用人员').AsString := PUseMans ;
    FieldByName('制单员部门').AsString := PBmmc;
    FieldByName('制单员名称').AsString := PUserName;
  End;
end;

Procedure TFrmWXHT.DDHBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  DDH: String;
Begin
  DDH := SelDDH('');
  If DDH = '' Then
    Exit;
  SampleData(cdsMain, '订单号', DDH);
  ValidDDH(DDH);
End;

Procedure TFrmWXHT.DDHBoxPropertiesValidate(Sender: TObject; Var DisplayValue: Variant; Var ErrorText: TCaption; Var Error: Boolean);
Var
  DDH: String;
Begin
  DDH := VariantAsString(DisplayValue);
  if DDH='' then Exit;
  DDH := GetRealDDH(DDH);
  ValidDDH(DDH);
End;

Procedure TFrmWXHT.FormCreate(Sender: TObject);
Begin
  Inherited;
  MainTbl := '外销合同';  //主表名
  DtlTbl := '外销合同明细';  //明细表名
  KeyFld := '合同号';  //主表主键字段名
End;

Procedure TFrmWXHT.FormShow(Sender: TObject);
Begin
  Inherited;
  FreshComboBox(WbbbBox.Properties.LookupItems, 'F_外币汇率表', '简写');
  FreshComboBox(JgtkBox.Properties.LookupItems, 'F_价格条款表', '价格条款');
  FreshComboBox(BgsMcBox.Properties.LookupItems, '公司名称', '简称');
  FreshComboBox(MyFsBox.Properties.LookupItems, 'F_贸易方式表', '贸易方式');
  FreshComboBox(CkDlBox.Properties.LookupItems, '公司名称', '英文名称');
  FreshComboBox(MyGbBox.Properties.LookupItems, 'F_地区国别', '英文名', 'ISNULL(ISChina,0)=0 and ISNULL(类型,0)=0');
  FreshComboBox(FkFsBox.Properties.LookupItems, 'F_收汇方式表', '英文');
  FreshComboBox(QyGkBox.Properties.LookupItems, 'F_起运港口', '港口');
  FreshComboBox(YSFSBox.Properties.LookupItems, 'F_运输方式表', '英文名称');
  FreshComboBox(YWYMCBOX.Properties.LookupItems, '用户表', '姓名');

End;

procedure TFrmWXHT.FreshMDGByGb(GB: string);
var
  YWGB,ZWGB:string;
  Qry:TADOQuery;
begin
  if GB='' then begin
    if cdsMain.Active then begin
      GB := Trim(cdsMain.FieldByName('国别').AsString);
    end;
  end;
  Qry := TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  try
    Qry.SQL.Add('Select * From F_地区国别 ');
    Qry.SQL.Add('Where 英文名='+addYH(GB));
    Qry.SQL.Add('OR 其他='+AddYH(GB));
    Qry.Open;
    YWGB := Trim(Qry.FieldByName('英文名').AsString);
    ZWGB := Trim(Qry.FieldByName('其他').AsString);
    if (YWGB<>'') Or (ZWGB<>'') then begin
      FreshComboBox(MdGkBox.Properties.LookupItems, 'F_目的港口', '港口','国别='+addYH(YWGB)+' OR 国别='+addYH(ZWGB));
    end else begin
      FreshComboBox(MdGkBox.Properties.LookupItems, 'F_目的港口', '港口');
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmWXHT.FreshWBSymbol(wbbb: string);
var
  Symbol:String;
begin
  if (wbbb='') and cdsMain.Active then begin
    wbbb := GetSS(cdsMain,'外币币别');
  end;
  if wbbb='' then wbbb := 'USD';
  Symbol := GetFldValue('F_外币汇率表','符号','简写='+ADDYH(wbbb));
  if Symbol='' then  Symbol := wbbb;
  TcxCurrencyEditProperties(View1CPDJ.Properties).DisplayFormat := Symbol+'0.0000';  //单价格式
  TcxCurrencyEditProperties(View1ZJE.Properties).DisplayFormat := Symbol+'0.0000';  //总金额显示格式
  DJJEBox.Properties.DisplayFormat := Symbol+'0.000';  //定金金额显示格式

end;

procedure TFrmWXHT.GetCPInfo(CPBH: string);
var
  Qry:TADOQuery;
  initWhere:string;
begin
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From 产品表';
    Qry.SQL.Add('Where 产品编号='+addYH(CPBH));
    Qry.SQL.Add('   OR 客户产品编号='+addYH(CPBH));
    Qry.SQL.Add('   OR 产品名称='+addYH(CPBH));
    Qry.SQL.Add('   OR 中文名称='+addYH(CPBH));
    Qry.SQL.Add('   OR 辅记码='+addYH(CPBH));


    Qry.Open;
    if Qry.RecordCount=1 then begin
      CopyRecord(Qry,cdsDtl,'序号,ID');
      if SameText(DefaDataBase,'ZTEX')=True then begin
        SampleData(cdsDtl,'产品名称',Qry,'花型英文名称');
      end;
    end else begin
      DSQL.Clear;
      DSQL.Add(' AND (产品编号 like '+addYH('%'+CPBH+'%'));
      DSQL.Add(' OR 客户产品编号 like '+addYH('%'+CPBH+'%')+')');
      initWhere := DSQL.Text;
      if SameText('ZTEX',DefaDataBase)=True then begin
        SelProduct(cdsDtl,False,True,initWhere);
      end else begin
        SelProduct(cdsDtl,False,False,initWhere);
      end;
    end;
  finally
    Qry.Free;
  end;

end;

//procedure TFrmWXHT.InportRecBtnClick(Sender: TObject);
//var
//  Xjdh:string;
//  Qry:TADOQuery;
//begin
//  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
//  SelXjdMxToHTProduct(Xjdh,cdsDtl);
//  if Trim(Xjdh)='' then Exit;
//  Qry:=TADOQuery.Create(Self);
//  try
//    Qry.Connection:=SvData.ADOC;
//    Qry.SQL.Text:='Select * From 客户询价单';
//    Qry.SQL.Add('Where 询价单号='+ADDYH(Xjdh));
//    Qry.Open;
//    If Qry.RecordCount>0 then begin
//      CopyRecordNoOver(Qry,cdsMain);
//    end;
//    Qry.Close;
//    UpDateClient(cdsMain.FieldByName('客户简称').AsString); //从客户表中更新客户数据
//  finally
//    Qry.Free;
//  end;
//end;

procedure TFrmWXHT.InportRecBtnClick(Sender: TObject);
begin
  LoadExcelFile(cdsDtl,MsgPnl);
end;


procedure TFrmWXHT.KHJCBoxPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var
  KhBH: String;
Begin
  KhBh := MySelClient(False);
  If KhBh <> '' Then Begin
    UpDateClient(KhBh); //从客户表中更新客户数据
  End;
end;

procedure TFrmWXHT.KHJCBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  KhBH: String;
Begin
  KhBH := VarToStr(DisplayValue);
  If KhBh <> '' Then Begin
    UpDateClient(KhBh); //从客户表中更新客户数据
  End;
end;

procedure TFrmWXHT.MygbBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  FreshMDGByGb(VarToStr(DisplayValue));   //根据国别刷新港口
end;

procedure TFrmWXHT.SaveBtnClick(Sender: TObject);
begin
  SaveChangeRecord;  //如果单据状态为“变更”,则存储数据变更记录
  inherited;
end;

procedure TFrmWXHT.SubmitBtnClick(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmWXHT.UpDateClient(KhBh: String);
Var
  Qry: TAdoQuery;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From 客户表 ';
  Qry.SQL.Add('Where 客户编号=''' + KhBh + ''' Or 客户简称=''' + Khbh + '''');
  Try
    Qry.Open;
    If Qry.RecordCount > 0 Then Begin
      CopyRecord(Qry, cdsMain,'使用人员');
    End;
    Qry.Close;
  Finally
    Qry.Free;
  End;
end;

Procedure TFrmWXHT.ValidDDH(sDDH: String);
Var
  Qry: TADOQuery;
Begin
  If Trim(sDDH) = '' Then
    Exit;
  OpenNo := sDDH;
  Qry := CreateAdoQ();
  Qry.SQL.Text := 'Select a.订单号,a.客户订单号,a.客户简称,a.产品名称,a.目的港,a.船期,a.操作人, ';
  Qry.SQL.Add('  b.客户编号,b.客户名称,b.客户地址,b.客户电话,b.客户传真 ');
  Qry.SQL.Add('FROM 订单号表 a ');
  Qry.SQL.Add('LEFT JOIN 客户表 b on a.客户简称=b.客户简称 ');
  Qry.SQL.Add('Where a.订单号=' + addYH(sDDH));
  Try
    Qry.Open;
    CopyRecord(Qry, cdsMain, '订单号');
    Qry.Close;
  Finally
    Qry.Free;
  End;

End;

procedure TFrmWXHT.View1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  if MyPos(GetSS(cdsMain,'签审状态'),'已通过,审批中')>0 then begin
    if MessageYesCancel('您确认想重新修改当前数据并重新提交吗？')<>mrYes then Exit;
    if DataCanEdit(TForm(Self),GetSS(cdsMain,'制单员名称'),PUserName)=False then begin
      MessageError(Format('您无权修改”%s"制单的数据！',[GetSS(cdsMain,'制单员名称')]));
      Exit;
    end;
    SetColor(Self,True);
    SampleData(cdsMain,'提交',False);
    SubmitBtn.Enabled := True;
    SubmitBtn.Caption := '提交(&M)';
    SampleData(cdsMain,'签审状态','变更');
    SetQsImgGraphicAndVisible('变更',QsImg);  //设置QsImag的图形和是否可见
    Self.Caption := StringReplace(Self.Caption,'只读','变更',[]);
  end;
end;

procedure TFrmWXHT.View1CPBHPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if SameText('ZTEX',DefaDataBase)=True then begin
    SelProduct(cdsDtl,False,True);
  end else begin
    SelProduct(cdsDtl,False,False);
  end;
end;

procedure TFrmWXHT.View1CPBHPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sCode:string;    //客户产品编号
begin
  sCode:=Trim(VariantAsString(DisplayValue));
  if sCode='' then Exit;
  SampleData(cdsDtl,'客户产品编号',sCode);
  GetCPInfo(sCode);
end;

procedure TFrmWXHT.View1CPDJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FLd,JGTK:String;
  VV,Zkmbv:Double;
  ZKMB:string;
begin
  Fld:='产品单价';
  JGTK:=Trim(cdsMain.FieldByName('价格条款').AsString);
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsDtl,FLd,VV);

  SampleData(cdsDtl,'FOB单价',VV);
  SampleData(cdsDtl,'总金额','产品数量','产品单价',2,'*');
  SampleData(cdsDtl,'FOB金额','产品数量','FOB单价',2,'*');
  SampleData(cdsDtl,'换汇成本','收购单价','产品单价',3,'/');
  ZKMB:=Get_Prop('目的采购价以单价*汇率的折扣率','90');
  Zkmbv:=StrToFloatDef(ZKMB,90);
  with cdsDtl do begin
    vv:= FieldByName('产品单价').AsCurrency * GetUSDHL('USD') * Zkmbv /100 ;
    SampleData(cdsDtl,'目标采购价',VV,4);
  end;
end;

procedure TFrmWXHT.View1CPMCPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sCode:string;    //产品名称
begin
  sCode:=Trim(VariantAsString(DisplayValue));
  if sCode='' then Exit;
  SampleData(cdsDtl,'产品名称',sCode);
  GetCPInfo(sCode);
end;

procedure TFrmWXHT.View1CPSLPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FLd:String;
  VV:Double;
begin
  Fld:='产品数量';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsDtl,FLd,VV);
  SampleData(cdsDtl,'总金额','产品数量','产品单价',2,'*');
  SampleData(cdsDtl,'收购金额','产品数量','收购单价',2,'*');
  SampleData(cdsDtl,'包装件数','产品数量','装箱数量',0,'/');
  SampleData(cdsDtl,'毛重','包装件数','单件毛重',3,'*');
  SampleData(cdsDtl,'体积','包装件数','单件体积',3,'*');
  SampleData(cdsDtl,'FOB金额','产品数量','FOB单价',2,'*');
  With cdsDtl do begin
    vv:=FieldByName('收购金额').AsCurrency /1.17 * FieldByName('退税率').AsCurrency/100;
    SampleData(cdsDtl,'退税金额',vv,2);
  end;
end;

procedure TFrmWXHT.View1DataControllerSummaryAfterSummary(ASender: TcxDataSummary);
Var
  OldModi: Boolean;
  Hjjs, Hjsl, HjJe, Sgje, Zxs, Ztj, Zmz,ZTsje,ZFobJe: Double;
Begin
  If Not (cdsMain.Active And cdsDtl.Active) Then Exit;
  OldModi := Modi;
  View1.GetFooterSumItemValue(Hjjs, '包装件数');
  View1.GetFooterSumItemValue(Hjsl, '产品数量');
  View1.GetFooterSumItemValue(HjJe, '总金额');
  View1.GetFooterSumItemValue(Sgje, '收购金额');
  View1.GetFooterSumItemValue(Zxs, '箱数');
  View1.GetFooterSumItemValue(Ztj, '体积');
  View1.GetFooterSumItemValue(Zmz, '毛重');
  View1.GetFooterSumItemValue(ZTsje, '退税金额');
  View1.GetFooterSumItemValue(ZFobJe, 'FOB金额');
  With cdsMain Do Begin
    Edit;
    FieldByName('合计件数').AsFloat := HjJs;
    FieldByName('合计数量').AsFloat := Hjsl;
    FieldByName('合计金额').AsFloat := HjJe;
    FieldByName('收购金额').AsFloat := Sgje;
    FieldByName('总箱数').AsFloat := Zxs;
    FieldByName('总体积').AsFloat := Ztj;
    FieldByName('合计重量').AsFloat := Zmz;
    FieldByName('退税金额').AsFloat := ZTsje;
    FieldByName('FOB合计金额').AsFloat := ZFobJe;
    If State In [dsInsert, dsEdit] Then Post;
  End;
  Modi := OldModi;
end;

procedure TFrmWXHT.View1DJJZPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FLd:String;
  VV:Double;
begin
  Fld:='单件净重';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsDtl,FLd,VV);
  SampleData(cdsDtl,'净重','包装件数','单件净重',3,'*');
end;

procedure TFrmWXHT.View1DJMZPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FLd:String;
  VV:Double;
begin
  Fld:='单件毛重';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsDtl,FLd,VV);
  SampleData(cdsDtl,'毛重','包装件数','单件毛重',3,'*');
end;

procedure TFrmWXHT.View1DJTJPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  FLd:String;
  VV:Double;
begin
  Fld:='单件体积';
  if VarType(DisplayValue) in [varNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  SampleData(cdsDtl,FLd,VV);
  SampleData(cdsDtl,'体积','包装件数','单件体积',3,'*');
end;

procedure TFrmWXHT.View1FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
end;

procedure TFrmWXHT.View1ZJEPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  vv:Double;
  Fld,JGTK:string;
begin
  if VarType(DisplayValue) in [VarNULL,varEmpty] then Exit;
  vv:=VarAsType(DisplayValue,varDouble);
  Fld:='总金额';
  SampleData(cdsDtl,Fld,vv);
  SampleData(cdsDtl,'产品单价','总金额','产品数量',2,'/');
  JGTK:=UpperCase(Trim(cdsMain.FieldByName('价格条款').AsString));
  if JGTK='FOB' then begin
    SampleData(cdsDtl,'FOB单价',cdsDtl,'产品单价');
    SampleData(cdsDtl,'FOB金额','产品数量','产品单价',2,'*');
  end;
end;

procedure TFrmWXHT.WbbbBoxPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  FreshWBSymbol(VarToStrDef(DisplayValue,'USD'));  //刷新币别格式
end;

procedure TFrmWXHT.YWYMCBOXPropertiesValidate(Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sYWY,sDept:string;
begin
  inherited;
  sYWY:= VarToStrDef(DisplayValue,'');
  if sYWY='' then Exit;
  sDept := GetFldValue('用户表','部门名称','姓名='+addYH(sYWY));
  SampleData(cdsMain,'业务员名称',sYWY);
  SampleData(cdsMain,'部门名称',sDept);
end;

End.

