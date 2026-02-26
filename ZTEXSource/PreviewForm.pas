{$A8,B-,C+,D+,E-,F-,G+,H+,I+,J-,K-,L+,M-,N+,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$APPTYPE GUI}
{$WARN SYMBOL_DEPRECATED ON}
{$WARN SYMBOL_LIBRARY ON}
{$WARN SYMBOL_PLATFORM ON}
{$WARN UNIT_LIBRARY ON}
{$WARN UNIT_PLATFORM ON}
{$WARN UNIT_DEPRECATED ON}
{$WARN HRESULT_COMPAT ON}
{$WARN HIDING_MEMBER ON}
{$WARN HIDDEN_VIRTUAL ON}
{$WARN GARBAGE ON}
{$WARN BOUNDS_ERROR ON}
{$WARN ZERO_NIL_COMPAT ON}
{$WARN STRING_CONST_TRUNCED ON}
{$WARN FOR_LOOP_VAR_VARPAR ON}
{$WARN TYPED_CONST_VARPAR ON}
{$WARN ASG_TO_TYPED_CONST ON}
{$WARN CASE_LABEL_RANGE ON}
{$WARN FOR_VARIABLE ON}
{$WARN CONSTRUCTING_ABSTRACT ON}
{$WARN COMPARISON_FALSE ON}
{$WARN COMPARISON_TRUE ON}
{$WARN COMPARING_SIGNED_UNSIGNED ON}
{$WARN COMBINING_SIGNED_UNSIGNED ON}
{$WARN UNSUPPORTED_CONSTRUCT ON}
{$WARN FILE_OPEN ON}
{$WARN FILE_OPEN_UNITSRC ON}
{$WARN BAD_GLOBAL_SYMBOL ON}
{$WARN DUPLICATE_CTOR_DTOR ON}
{$WARN INVALID_DIRECTIVE ON}
{$WARN PACKAGE_NO_LINK ON}
{$WARN PACKAGED_THREADVAR ON}
{$WARN IMPLICIT_IMPORT ON}
{$WARN HPPEMIT_IGNORED ON}
{$WARN NO_RETVAL ON}
{$WARN USE_BEFORE_DEF ON}
{$WARN FOR_LOOP_VAR_UNDEF ON}
{$WARN UNIT_NAME_MISMATCH ON}
{$WARN NO_CFG_FILE_FOUND ON}
{$WARN MESSAGE_DIRECTIVE ON}
{$WARN IMPLICIT_VARIANTS ON}
{$WARN UNICODE_TO_LOCALE ON}
{$WARN LOCALE_TO_UNICODE ON}
{$WARN IMAGEBASE_MULTIPLE ON}
{$WARN SUSPICIOUS_TYPECAST ON}
{$WARN PRIVATE_PROPACCESSOR ON}
{$WARN UNSAFE_TYPE OFF}
{$WARN UNSAFE_CODE OFF}
{$WARN UNSAFE_CAST OFF}
Unit PreviewForm;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, ExtCtrls, ImgList, Buttons, RM_view, ComCtrls, RM_class,
  RM_e_Jpeg, RM_e_bmp, RM_e_emf, RM_e_Graphic, RM_Cross, RM_DCtrl,
  RM_AngLbl, RM_e_htm, RM_e_csv, RM_e_main, RM_e_rtf, RM_e_txt, RM_chart,
  RM_rrect, RM_BarC, RM_shape, RM_chbox, RM_rich, RM_ole, FileCtrl, Db,
  RM_dset, RM_dbset, ADODB, RM_e_pdf, RM_DBChart, RM_GridView, Rm_RegIniUnit,
  RM_CmpReg, RM_utils, RM_Const, XPMenu, RMD_ADO, RMD_BDE, RM_e_xls, siComp,
  siLngLnk ;

Type
  TFrmPreview = Class(TForm)
    Panel1: TPanel;
    ProcMenu: TPopupMenu;
    itmScale200: TMenuItem;
    itmScale150: TMenuItem;
    itmScale100: TMenuItem;
    itmScaale75: TMenuItem;
    itmScale50: TMenuItem;
    itmScale25: TMenuItem;
    itmScale10: TMenuItem;
    itmPageWidth: TMenuItem;
    itmOnePage: TMenuItem;
    itmDoublePage: TMenuItem;
    N4: TMenuItem;
    itmNewPage: TMenuItem;
    itmDeletePage: TMenuItem;
    itmEditPage: TMenuItem;
    View100Btn: TSpeedButton;
    WholePageBtn: TSpeedButton;
    PageWidthBtn: TSpeedButton;
    BtnPrev: TSpeedButton;
    BtnNext: TSpeedButton;
    BtnFind: TSpeedButton;
    BtnOpen: TSpeedButton;
    BtnSave: TSpeedButton;
    PageSetupBtn: TSpeedButton;
    ModiReportBtn: TSpeedButton;
    BtnPrint: TSpeedButton;
    BtnExit: TSpeedButton;
    PageView: TPageControl;
    TabSheet1: TTabSheet;
    RMPreview1: TRMPreview;
    OpenDialog: TOpenDialog;
    ImageList1: TImageList;
    RMOLEObject1: TRMOLEObject;
    RMRichObject1: TRMRichObject;
    RMCheckBoxObject1: TRMCheckBoxObject;
    RMShapeObject1: TRMShapeObject;
    RMBarCodeObject1: TRMBarCodeObject;
    RMRoundRectObject1: TRMRoundRectObject;
    RMChartObject1: TRMChartObject;
    RMTextExport1: TRMTextExport;
    RMRTFExport1: TRMRTFExport;
    RMCSVExport1: TRMCSVExport;
    RMHTMExport1: TRMHTMExport;
    RMAngledLabelObject1: TRMAngledLabelObject;
    RMDialogControls1: TRMDialogControls;
    RMCrossObject1: TRMCrossObject;
    RMEMFExport1: TRMEMFExport;
    RMWMFExport1: TRMWMFExport;
    RMBMPExport1: TRMBMPExport;
    RMJPEGExport1: TRMJPEGExport;
    RMPDFExport1: TRMPDFExport;
    RMGridObject1: TRMGridObject;
    RMDBChartObject1: TRMDBChartObject;
    SaveDialog1: TSaveDialog;
    MailBtn: TSpeedButton;
    XPMenu1: TXPMenu;
    RMDADOComponents1: TRMDADOComponents;
    ExPortPnl: TPanel;
    RMDBDEComponents1: TRMDBDEComponents;
    RM_GSMC: TRMDBDataSet;
    GSMCs: TDataSource;
    GsMc: TADOQuery;
    PopupMenu1: TPopupMenu;
    RSetMnu: TMenuItem;
    RMXLSExport1: TRMXLSExport;
    OpenTimer: TTimer;
    rptsSetBtn: TSpeedButton;
    siLangLinked1: TsiLangLinked;
    Procedure BtnExitClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure View100BtnClick(Sender: TObject);
    Procedure WholePageBtnClick(Sender: TObject);
    Procedure BtnPrevClick(Sender: TObject);
    Procedure BtnNextClick(Sender: TObject);
    Procedure BtnFindClick(Sender: TObject);
    Procedure BtnOpenClick(Sender: TObject);
    Procedure BtnSaveClick(Sender: TObject);
    Procedure PageSetupBtnClick(Sender: TObject);
    Procedure BtnPrintClick(Sender: TObject);
    Procedure ModiReportBtnClick(Sender: TObject);
    Procedure PageViewChange(Sender: TObject);
    Procedure FormKeyDown(Sender: TObject; Var Key: Word;
      Shift: TShiftState);
    Procedure PageWidthBtnClick(Sender: TObject);
    Procedure itmScale10Click(Sender: TObject);
    Procedure itmNewPageClick(Sender: TObject);
    Procedure itmDeletePageClick(Sender: TObject);
    Procedure itmEditPageClick(Sender: TObject);
    Procedure RMPreview1DblClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure RMReport1GetValue(Const ParName: String;
      Var ParValue: Variant);
    Procedure MailBtnClick(Sender: TObject);
    procedure RSetMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
  Private
    { Private declarations }
    FViewer: TRMPreview;
    SavePath: String;
    Function FindDataSet(DataSetName: String): TDataSet;
    Procedure CreateBillDataSet; //自动建立单证数据集
    Procedure CreateDataSet; //自动模仿建立数据集
    Procedure CreateRelationDataSet; //自动创建与单证有关的表
    Procedure DelDataSet(DataSetName: String); //删除数据表
    Procedure DelRmDataSet(DataSetName: String); //删除RM数据表
    Procedure CreateTotal; //建立单证数据汇总表
  Public
    { Public declarations }
    LinkTbl: String; //打印关联的表 ; 此表主要记录该表记录的打印次数
    LinkFld:String; //打印关联的字段
    LinkValue:String; //打印关键字的值
    Owner: TForm;
    RMReport1: TRmReport;
    AutoSave: Boolean; //自动保存预览的报表

    // *********与单证有关的参数 -> ********************
    OpenBillNo: String;
    CurMxLx: Integer; //单证明细数据格式 1 格式一 ;2 格式二 ; 3 格式三 ;
    NowIsViewBill: Boolean; //是否是在预览单证数据 ；如果是,将根据单证号建立单证数据集

    // *********其他必须的参数 -> ********************
    RptList, RptFile: TStrings; //报表标题 与 报表文件
    AutoCreateLocalTable: Boolean; //是否自动模仿建立数据集
  End;

Procedure ViewReport(aOwner: TForm; aCaption, aFileName:string; MailAddRess: String=''; aLinkTbl: String='';aLinkFld:String='';aLinkValue:String='';CanPrint:Boolean=True); //预览报表
Procedure ViewOneReport(AOwner: TForm; ACaption, AFileName, MailAddRess: String; aLinkTbl: String='';aLinkFld:String='';aLinkValue:String='';CanPrint:Boolean=True); //预览一个报表
Procedure ViewMoreReport(AOwner: TForm; AcaptionList, AfileNameList: TStrings; MailAddRess: String; aLinkTbl: String='';aLinkFld:String='';aLinkValue:String='';CanPrint:Boolean=True); //预览多个报表
Procedure TranLateName(AOwner: TForm; aRmRpt: TRmReport); //将数据集的名称转换为中文名称

Var
  FrmPreview: TFrmPreview;

Implementation

Uses MyPublic,
  Sv_Data, Values, Export_Set, RplListMng;

{$R *.DFM}

Procedure TranLateName(AOwner: TForm; aRmRpt: TRmReport); //将数据集的名称转换为中文名称
Var
  i: Integer;
  d: TDataSet;
  R: TRMDBDataSet;
  sName, TranName: String;
Begin
  If Not Assigned(aRmRpt) Then Exit;
  aRmRpt.Dictionary.FieldAliases['SvData.Gsmc'] := '公司抬头';
  If Not Assigned(aOwner) Then Exit;
  With AOwner Do Begin
    For i := 0 To ComponentCount - 1 Do Begin
      If Components[i] Is TdataSet Then Begin
        d := Components[i] As TdataSet;
        sName := D.Name;
        sName := Trim(sName);
        If SName = '' Then
          Continue;
        TranName := Trim(GetIni('中文名', sName, ''));
        If TranName <> '' Then Begin
          aRmRpt.Dictionary.FieldAliases[sName] := TranName;
        End;
      End
      Else
        If Components[i] Is TRMDBDataSet Then Begin
        R := Components[i] As TRMDBDataSet;
        If Assigned(R.DataSet) Then
          sName := R.DataSet.Name
        Else
          If Assigned(R.DataSource) And Assigned(R.DataSource.DataSet) Then
          sName := R.DataSource.DataSet.Name
        Else
          sName := '';
        sName := Trim(sName);
        If SName = '' Then
          Continue;
        TranName := Trim(GetIni('中文名', sName, ''));
        If TranName <> '' Then Begin
          aRmRpt.Dictionary.BandDatasources[R.Name] := TranName;
        End;
      End;
    End;
  End;
End;

Procedure ViewReport(aOwner: TForm; aCaption, aFileName:string; MailAddRess: String=''; aLinkTbl: String='';aLinkFld:String='';aLinkValue:String='';CanPrint:Boolean=True); //预览报表
Var
  CapList, FilList: TStringList;

  Procedure StrToList(FromStr: String; SetList: TStrings); //把字符串转换为列表
  Var
    i: Integer;
    Spc: Char;
    s: String;
  Begin
    If Not Assigned(SetList) Then
      SetList.Create;
    FromStr := Trim(FromStr);
    If FromStr = '' Then
      Exit;
    SetList.Clear;
    If Pos(';', FromStr) <> 0 Then
      Spc := ';'
    Else
      If Pos(',', FromStr) <> 0 Then
      Spc := ','
    Else Begin
      SetList.Add(FromStr);
      Exit;
    End;
    If Copy(FromStr, Length(FromStr), 1) <> Spc Then
      FromStr := FromStr + Spc;
    S := '';
    For i := 1 To Length(FromStr) Do Begin
      If (FromStr[i] = Spc) or (FromStr[i]=';') or (FromStr[i]=',') Then Begin
        s := Trim(s);
        If S <> '' Then
          SetList.Add(S);
        S := '';
        Continue;
      End;
      s := S + FromStr[i];
    End;
  End;
Begin
  CapList := TStringList.Create;
  FilList := TStringList.Create;
  Try
    StrToList(aCaption, CapList);
    StrToList(aFileName, FilList);
    ViewMoreReport(aOwner, CapList, FilList, MailAddress,aLinkTbl,aLinkFld,aLinkValue,CanPrint);
  Finally
    CapLIst.Free;
    FilList.Free;
  End;
End;

Procedure ViewOneReport(AOwner: TForm; ACaption, AFileName, MailAddRess: String; aLinkTbl: String='';aLinkFld:String='';aLinkValue:String='';CanPrint:Boolean=True); //预览一个报表
Var
  RmRpt: TRmReport;
Begin
  RmRpt := TRmReport.Create(AOwner);

  FrmPreview := TFrmPreview.Create(Application);
  Try
    FrmPreview.Owner := aOwner;
    RmRpt.OnGetValue := FrmPreview.RMReport1GetValue;
    FrmPreview.RMReport1 := RmRpt;
    FrmPreview.LinkTbl := aLinkTbl;
    FrmPreview.LinkFld := aLinkFld;
    FrmPreview.LinkValue := aLinkValue;
    FrmPreview.BtnPrint.Enabled := CanPrint ;
    FrmPreview.RMReport1.Preview := FrmPreview.RMPreview1;
    FrmPreview.RptList.Add(Acaption);
    FrmPreview.RptFile.Add(AfileName);
    FrmPreview.RMReport1.MailAddress := MailAddRess;
//    ShowMdiForm(FrmPreview);
//    FrmPreview.BringToFront;
    FrmPreview.ShowModal;
  Finally
    FrmPreview.Free;
//    RmRpt.Free;
  End;
End;

Procedure ViewMoreReport(AOwner: TForm; AcaptionList, AfileNameList: TStrings; MailAddRess: String; aLinkTbl: String='';aLinkFld:String='';aLinkValue:String='';CanPrint:Boolean=True); //预览多个报表
Var
  RmRpt: TRmReport;
Begin
  RmRpt := TRmReport.Create(AOwner);
  FrmPreview := TFrmPreview.Create(Application);
  Try
    FrmPreview.Owner := aOwner;
    FrmPreview.RMReport1 := RmRpt;
    RmRpt.OnGetValue := FrmPreview.RMReport1GetValue;
    FrmPreview.LinkTbl := aLinkTbl;
    FrmPreview.LinkFld := aLinkFld;
    FrmPreview.LinkValue := aLinkValue;
    FrmPreview.BtnPrint.Enabled := CanPrint ;
    FrmPreview.RMReport1.Preview := FrmPreview.RMPreview1;
    FrmPreview.RptList.Assign(AcaptionList);
    FrmPreview.RptFile.Assign(AfileNameList);
    FrmPreview.RMReport1.MailAddress := MailAddRess;
//    ShowMdiForm(FrmPreview);
//    FrmPreview.BringToFront;
    FrmPreview.ShowModal;
  Finally
//    if Assigned(RmRpt) then FreeAndNil(RmRpt);
    FrmPreview.Free;
   End;
End;

Var
  LastScale: Double = 1;
  LastScaleMode: TRMScaleMode = mdNone;
  LastAutoScale: Boolean = False;

Const
  BillTbl: Array[1..11] Of String = ('信用证条款', '货运港口信息', '统计资料',
    '自定义数据', '明细数据一', '明细数据二', '明细数据三', '明细数据四',
    '明细数据五', '明细数据二','明细数据二');
  RmBillTbl: Array[1..11] Of String = ('XYZTK', 'HYGKXX', 'TJZL',
    'CUST', 'DATAMX1', 'DATAMX2', 'DATAMX3', 'DATAMX4', 'DATAMX5','DATAMXBGHZ','DATAQGMX');
  RelaFld: Array[1..10] Of String = (
    'XYZTK,单证抬头,公司名称,英文名称,Dztt,单证抬头', {数据所在表,字段名,源表,相关字段,控件名,控件中文名}
    'XYZTK,经营单位,公司名称,英文名称,Jydw,经营单位', {数据所在表,字段名,源表,相关字段,控件名,控件中文名}
    'XYZTK,客户编号,客户表,客户编号,Client,客户资料',
    'XYZTK,贸易性质,F_贸易方式表,贸易方式,Myfs,贸易方式',
    'XYZTK,结汇方式,F_收汇方式表,收汇方式,JHFS,结汇方式',
    'XYZTK,币制,F_外币汇率表,英文名,Wbbb,外币币别',
    'XYZTK,中文包装单位,F_包装方式表,包装种类,CnPackMode,中文包装方式',
    'XYZTK,英文包装单位,F_包装方式表,英文名,EnPackMode,英文包装方式',
    'HYGKXX,运输方式,F_运输方式表,英文名称,Ysfsb,运输方式',
    'HYGKXX,付款方式,F_付款方式表,付款方式,Fkfsb,付款方式');

Procedure TFrmPreview.CreateRelationDataSet; //自动创建与单证有关的表
Var
  SouTbl, FldName, FromTbl, FindFld, ObjName, ObjCnName: String;
  t: TAdoQuery;
  SQLStr: String;
  SouDataSet: TDataSet;
  SearchValue, KeyStr: String;
  i: Integer;

  Function GetItemNo(SouStr: String; Index: Integer): String;
  Var
    v, NAt: Integer;
    Cs: String;
  Begin
    Cs := '';
    Nat := 0;
    For v := 1 To Length(SouStr) Do Begin
      If SouStr[v] = ',' Then Begin
        nat := Nat + 1;
        If Nat > Index Then
          Break;
        Continue;
      End;
      If Nat = Index Then
        Cs := Cs + SouStr[v];
    End;
    Result := Trim(Cs);
  End;
Begin
  For i := 1 To High(RelaFld) Do Begin {数据所在表,字段名,源表,相关字段,控件名}
    KeyStr := RelaFld[i];
    SouTbl := GetItemNo(KeyStr, 0);
    FldName := GetItemNo(Keystr, 1);
    FromTbl := GetItemNo(KeyStr, 2);
    FindFld := GetItemNo(KeyStr, 3);
    ObjName := GetItemNo(KeyStr, 4);
    ObjCnName := GetItemNo(KeyStr, 5);
    If ObjCnName = '' Then ObjCnName := ObjName;
    SetIni('中文名', ObjName, ObjCnName, '');

    SouDataSet := FindDataSet(SouTbl);
    If SouDataSet = Nil Then
      Continue;
    If SouDataSet.FindField(FldName) = Nil Then
      Continue;
    SearchValue := Trim(SouDataSet.FieldByName(FldName).AsString);

    SQLStr := 'Select * From ' + FromTbl;
    t := TAdoQuery.Create(Self);
    t.Name := ObjName;
    t.LockType := ltBatchOptimistic;
    t.Connection := SvData.AdoC;
    t.SQL.Text := SQLStr;
    t.SQL.Add('Where ' + FindFld + '=''' + SearchValue + '''');
    Try
      t.Open;
      If t.RecordCount = 0 Then Begin
        t.Append;
        t.FieldByName(FindFld).AsString := SearchValue;
        t.Post;
      End;
    Except
      Continue;
    End;
  End;
End;

Procedure TFrmPreview.CreateTotal; //建立单证数据汇总表
Var
  Qry: TAdoQuery;
Begin
  If FindComponent('MxTotal') <> Nil Then
    Qry := FindComponent('MxTotal') As TAdoQuery
  Else Begin
    Qry := TAdoQuery.Create(Self);
    Qry.Name := 'MxTotal';
    Qry.Connection := SvData.AdoC;
  End;
  SetIni('中文名', Qry.Name, '明细数据汇总', '');
  Qry.Close;
  Qry.SQL.Text := 'Select 发票号, Sum(数量) As 数量,Sum(收购金额) As 收购金额,' +
    'Sum(金额) As 金额,Sum(件数) As 件数,Sum(体积) As 体积,' +
    'Sum(合计毛重) As 合计毛重,Sum(合计净重) As 合计净重';
  Case CurMxLx Of
    2: Qry.SQL.Add('From 明细数据二');
    3: Qry.SQL.Add('From 明细数据三');
    4: Qry.SQL.Add('From 明细数据四');
    5: Qry.SQL.Add('From 明细数据五');
    Else
      Qry.SQL.Add('From 明细数据一');
  End;
  Qry.SQL.Add('Where 发票号=''' + OpenBillNo + '''');
  Qry.SQL.Add('Group By 发票号');
  Qry.Open;
End;

Procedure TFrmPreview.CreateBillDataSet; //自动建立单证数据集
Var
  i: Integer;
  t: TadoQuery;
  r: TrmDbDataSet;
  SQLStr, TblName, RmTblName: String;
Begin
  OpenBillNo := Trim(OpenBillNo);
  For i := 1 To High(BillTbl) Do Begin
    TblName := Trim(BillTbl[i]);
    RMTblName := Trim(RmBillTbl[i]);
    T := FindDataSet(RmTblName) As TadoQuery;
    If T <> Nil Then Begin
      If t.Active Then
        T.Close;
      T.Free;
    End;
    SQLStr := 'Select * From ' + TblName + ' Where 发票号=''' + OpenBillNo + '''';
    case i of
      11: SQLStr := SQLStr + ' and isnull(核章,0)=1';
    end;
    case i of
      5: SQLStr := SQLStr + ' Order By 序号 ';   //议付明细
      6: SQLStr := SQLStr + ' Order By 报关发票号,产品名称,序号 ';    //报关明细数据
      7: SQLStr := SQLStr + ' Order By 序号 ';   //其他明细
      8: SQLStr := SQLStr + ' Order By 托盘号,序号 ';    //议付装箱明细
      9: SQLStr := SQLStr + ' Order By 报关发票号,托盘号,序号 ';    //报关装箱明细
      10: SQLStr := SQLStr + ' Order By 报关发票号,产品名称,序号 ';    //报关核章明细数据
      11: SQLStr := SQLStr + ' Order By 报关发票号,序号 ';    //报关明细数据
    end;
    SetIni('中文名', RmTblName, TblName, '');
    if i=10{报关明细汇总} then begin
      SQLStr :='Select 发票号,报关发票号,产品名称,中文名称,海关编码,数量单位,核销单号,sum(数量) as 数量,'+
               'sum(金额) as 金额,sum(收购金额) as 收购金额,sum(件数) as 件数,'+
               'sum(体积) as 体积,sum(合计毛重) as 合计毛重,sum(合计净重) as 合计净重,'+
               'sum(退税金额) as 退税金额,sum(报关金额) as 报关金额,'+
               'sum(运费) as 运费,sum(保费) as 保费'+
               ' From '+ TblName +
               ' Where 发票号='+addYH(OpenBillNo)+
               ' group by 发票号,报关发票号,产品名称,中文名称,海关编码,数量单位,核销单号 '+
               ' Order By 发票号,报关发票号,产品名称,中文名称,核销单号 ';
      //'Select * From ' + TblName + ' Where 发票号=''' + OpenBillNo + '''';
      SetIni('中文名', RmTblName, '报关明细汇总', '');
    end;
    if i=11 then begin  //报关核章明细
      SetIni('中文名', RmTblName, '报关核章明细', '');
    end;

    DelDataSet(RmTblName); //删除数据表
    t := TadoQuery.Create(Self);
    If RmTblName <> '' Then
      t.Name := RmTblName;
    t.Connection := SvData.AdoC;
    t.LockType := ltBatchOptimistic;
    t.SQL.Text := SQLStr;
    Try
      ExPortPnl.Caption:='正在打开['+TblName+']的数据,请稍候...';
      Application.ProcessMessages;
      t.Open;
    Except
      CopyTo(t.SQL.Text);
      ShowMessage('不能打开数据['+TblName+'|'+RmTblName+']');
      Continue;
    End;
    DelRmDataSet(t.Name + '_RM'); //删除RM数据表
    r := TRmDbDataSet.Create(Self);
    If RmTblName <> '' Then
      r.Name := t.Name + '_RM';
    r.DataSet := t;
  End;
  //*****以下建立当前单证当前明细数据表**********
  If Not (CurMxLx In [1..5]) Then
    CurMxLx := 1;
  TblName := Trim(BillTbl[CurMxLx + 4]);
  RMTblName := Trim(RmBillTbl[CurMxLx + 4]);
  SQLStr := 'Select * From ' + TblName + ' Where 发票号=''' + OpenBillNo + ''' Order By 序号';
  DelDataSet('DataMx0'); //删除数据表
  t := TadoQuery.Create(Self);
  t.Name := 'DataMx0';
  t.Connection := SvData.AdoC;
  t.SQL.Text := SQLStr;
  t.LockType := ltBatchOptimistic;
  SetIni('中文名', T.Name, '当前单证商品明细', '');
  Try
    t.Open;
  Except Exit;
  End;
  DelRMDataSet(T.Name + '_RM'); //删除RM数据表
  r := TRmDbDataSet.Create(Self);
  r.Name := T.Name + '_RM';
  r.DataSet := t;
  //如果数据为空，则以明细一为内容
  If t.IsEmpty Then Begin
    t.Close;
    SQLStr := 'Select * From ' + BillTbl[5] + ' Where 发票号=''' + OpenBillNo + ''' Order By 序号';
    t.SQL.Text := SQLStr;
    Try
      t.Open;
    Except Exit;
    End;
  End;
  //*****以上建立当前单证当前明细数据表**********
  CreateRelationDataSet; //自动创建与单证有关的表
  CreateTotal; //建立单证数据汇总表
End;

Procedure TFrmPreview.BtnExitClick(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmPreview.FormCreate(Sender: TObject);
Begin
  theThirdConnection := SvData.ADOC;
  AutoCreateLocalTable := True;
  FViewer := RMPreview1;
  FViewer.Align := AlClient;
  RptList := TStringList.Create;
  RptFile := TStringList.Create;
  FViewer.Zoom := 100;
End;

Procedure TFrmPreview.FormDestroy(Sender: TObject);
Begin
  RptList.Free;
  RptFile.Free;
End;

Procedure TFrmPreview.View100BtnClick(Sender: TObject);
Begin
  FViewer.Zoom := 100;
  LastScale := FViewer.LastScale;
  LastScaleMode := FViewer.ZoomMode;
End;

Procedure TFrmPreview.WholePageBtnClick(Sender: TObject);
Begin
  FViewer.OnePage;
  LastScale := FViewer.LastScale;
  LastScaleMode := FViewer.ZoomMode;
End;

Procedure TFrmPreview.BtnPrevClick(Sender: TObject);
Begin
  FViewer.Prev;
End;

Procedure TFrmPreview.BtnNextClick(Sender: TObject);
Begin
  FViewer.Next;
End;

Procedure TFrmPreview.BtnFindClick(Sender: TObject);
Begin
  FViewer.Find;
End;

Procedure TFrmPreview.BtnOpenClick(Sender: TObject);
Begin
  If FViewer.Doc = Nil Then
    Exit;

  With OpenDialog Do Begin
    If Execute Then
      FViewer.LoadFromFile(FileName);
  End;
End;

Procedure TFrmPreview.PageSetupBtnClick(Sender: TObject);
Begin
  FViewer.DlgPageSetup;
End;

Procedure TFrmPreview.BtnPrintClick(Sender: TObject);
  Function SetOptStr:String;   //设置打印操作日志
  Begin
    If NowIsViewBill Then Begin
      Result:='打印[单证数据] 发票号码为['+LinkValue+']';
    End Else Begin
      Result:='打印['+LinkTbl+'] '+LinkFld+'为['+LinkValue+']';
    End;
  End;
Begin
  if SameText(LinkTbl,'外销合同')=True then begin
    if GetFldValue(LinkTbl,'签审状态','合同号='+AddYH(LinkValue))<>'已通过' then begin
      MessageError('当前合同号【'+LinkValue+'】未经过总经理审批，请联系总经理审批通过后再打印！');
      Exit;
    end;
  end;
  if SameText(LinkTbl,'入库单')=True then begin
    if GetFldValue(LinkTbl,'打印','入库单号='+AddYH(LinkValue),varBoolean)=True then begin
      if IsCwMan=False then begin
        MessageError('注意：当前入库单号【'+LinkValue+'】已打印，请确认是否继续打印！');
//        Exit;
      end;
    end;
  end;

  If FViewer.Print Then Begin
    SaveDaily(SetOptStr,LinkTbl,LinkFld,LinkValue);  //记录打印操作日志
    If (Trim(LinkTbl)<>'') And (Trim(LinkFld)<>'') And (Trim(LinkValue)<>'') Then Begin
      SavePrnDaily(LinkTbl,LinkFld,LinkValue);  //保存打印操作标志
    End;
  End;
End;

Procedure TFrmPreview.ModiReportBtnClick(Sender: TObject);
Begin
  RmReport1.DesignReport;
  PageView.Pages[PageView.ActivePageIndex].Tag := 0;
  PageView.OnChange(PageView);
End;

procedure TFrmPreview.OpenTimerTimer(Sender: TObject);
Var
  Rept: TRmReport;
Begin
  OpenTimer.Enabled:=False;
  if Assigned(SvData) and Assigned(SvData.GsMc) then begin
    if GsMc.Active then GsMc.Close;
    if Assigned(SvData.ADOC) then GsMc.Connection:=SvData.ADOC;
    GsMc.SQL.Text:=SvData.GsMc.SQL.Text;
    try
      GsMc.Open;
    except
      ShowADOCError;
    end;
  end else begin
    MessageDlg('无法访问 SvData.GSMC',mtError,[mbOK],0);
  end;
  If Not Assigned(RmReport1) Then Begin
    Rept := TRMReport.Create(Self);
    Rmreport1 := Rept;
  End;
  ExPortPnl.Caption:='正在打开数据,请稍候...';
  ExPortPnl.Visible:=True;
  ExPortPnl.BringToFront;
  ExPortPnl.Left:=(Self.Width-exportPnl.Width) div 2;
  ExPortPnl.Top:=(Self.Height-exportPnl.Height) div 2;
  Application.ProcessMessages;
  RmReport1.OnGetValue := RMReport1GetValue;

  If AutoCreateLocalTable Then Begin
    If (Assigned(Rmreport1.Owner)) And (Rmreport1.Owner.Name = Self.Name) Then
      CreateDataSet; //自动模仿建立数据集
  End;
  N4.Visible := RMDesignerClass <> Nil;
  itmNewPage.Visible := N4.Visible;
  itmDeletePage.Visible := N4.Visible;
  itmEditPage.Visible := N4.Visible;

  If NowIsViewBill Then
    CreateBillDataSet; //自动建立单证数据集
  PageView.OnChange(PageView);
  ExPortPnl.Visible:=False;
  ExPortPnl.SendToBack;

end;

Procedure TFrmPreview.PageViewChange(Sender: TObject);
Var
  i: Integer;
  AFile, SaveFile: String;
  LastZoom: Double;
Begin
  For i := 0 To PageView.PageCount - 1 Do
    PageView.Pages[i].ImageIndex := 0;
  if PageView.ActivePageIndex=-1 then begin
    if PageView.PageCount>0 then PageView.ActivePageIndex := 0 ;
  end;
  if PageView.ActivePageIndex=-1 then Exit;
  
  RmReport1.Preview := FViewer;
  LastZoom := Fviewer.Zoom;
  PageView.Pages[PageView.ActivePageIndex].ImageIndex := 1;
  Afile := Trim(PageView.Pages[PageView.ActivePageIndex].Hint);
  If ReportExist(Afile) Then Begin
    RmReport1.LoadFromFile(Afile);
  End
  Else
    ShowMessage('报表文件[' + Afile + ']不存在!');
  TranLateName(Owner, RmReport1); //将数据集的名称转换为中文名称
  TranLateName(Self, RmReport1); //将数据集的名称转换为中文名称
  RmReport1.ShowReport;
  Fviewer.Zoom := LastZoom;
  If (FViewer.Doc <> Nil) And
    AutoSave And
    (Trim(OpenBillNo) <> '') And
    (PageView.Pages[PageView.ActivePageIndex].Tag = 0) Then Begin
    SaveFile := SavePath + '[' + Trim(OpenBillNo) + ']' + PageView.Pages[PageView.ActivePageIndex].Caption + '.Rmp';
    If Not DirectoryExists(SavePath) Then
      If Not CreateDir(SavePath) Then
        Exit;
    Fviewer.SaveToFile(SaveFile, 0);
    PageView.Pages[PageView.ActivePageIndex].Tag := 1;
  End;
  Caption := '正在预览:[' + PageView.Pages[PageView.ActivePageIndex].Caption + ']';
End;

Procedure TFrmPreview.FormKeyDown(Sender: TObject; Var Key: Word;
  Shift: TShiftState);
Begin
  if (ssAlt in Shift) and (Key=vk_F4) then begin
    Key := 0;  
    Close;
  end;
//  if (ssAlt in Shift) and ((Key=Word('x')) or (Key=Word('X'))) then begin
//    Key := 0;
//    Close;
//  end;
  If FViewer.Doc = Nil Then
    Exit;
  If Key In [vk_Up, vk_Down, vk_Prior, vk_Next] Then
    If FViewer.VScrollBar.Enabled Then
      FViewer.VScrollBar.SetFocus;
  If Key In [vk_Left, vk_Right] Then
    If FViewer.HScrollBar.Enabled Then
      FViewer.HScrollBar.SetFocus;
  If Key = vk_Up Then
    FViewer.VScrollBar.Position := FViewer.VScrollBar.Position - FViewer.VScrollBar.SmallChange
  Else
    If Key = vk_Down Then
    FViewer.VScrollBar.Position := FViewer.VScrollBar.Position + FViewer.VScrollBar.SmallChange
  Else
    If Key = vk_Left Then
    FViewer.HScrollBar.Position := FViewer.HScrollBar.Position - FViewer.HScrollBar.SmallChange
  Else
    If Key = vk_Right Then
    FViewer.HScrollBar.Position := FViewer.HScrollBar.Position + FViewer.HScrollBar.SmallChange
  Else
    If Key = vk_Prior Then Begin
    If ssCtrl In Shift Then
      btnPrev.Click
    Else
      FViewer.VScrollBar.Position := FViewer.VScrollBar.Position - FViewer.VScrollBar.LargeChange;
  End
  Else
    If Key = vk_Next Then Begin
    If ssCtrl In Shift Then
      btnNext.Click
    Else
      FViewer.VScrollBar.Position := FViewer.VScrollBar.Position + FViewer.VScrollBar.LargeChange;
  End
  Else
    If Key = vk_Escape Then
    btnExit.Click
  Else
    If Key = vk_Home Then Begin
    If ssCtrl In Shift Then
      FViewer.VScrollBar.Position := 0
    Else
      Exit;
  End
  Else
    If Key = vk_End Then Begin
    If ssCtrl In Shift Then
      FViewer.Last
    Else
      Exit;
  End
  Else
    If ssCtrl In Shift Then Begin
    If (ssAlt In Shift) And (Chr(Key) = 'P') And btnPrint.Enabled Then
      FViewer.PrintCurrentPage
    Else
      If Chr(Key) = 'O' Then
      btnOpen.Click
    Else
      If Chr(Key) = 'S' Then
      btnSave.Click
    Else
      If (Chr(Key) = 'P') And btnPrint.Enabled Then
      btnPrint.Click
    Else
      If Chr(Key) = 'F' Then
      btnFind.Click
    Else
      If (Chr(Key) = 'E') And itmEditPage.Visible Then
      itmEditPage.Click;
  End
  Else
    If Key = vk_F3 Then Begin
    If FViewer.FindStr <> '' Then Begin
      If FViewer.LastFoundPage <> FViewer.CurPage - 1 Then Begin
        FViewer.LastFoundPage := FViewer.CurPage - 1;
        FViewer.LastFoundObject := 0;
      End;
      FViewer.FindNext;
    End;
  End
  Else
    Exit;

  Key := 0;
End;

procedure TFrmPreview.FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
var
  y:Integer;
begin
  y := RMPreview1.VScrollBar.Position + 10;
  RMPreview1.VScrollBar.Position := y;
  Self.Caption := Format('打印预览：(%d)',[y]);
//  RMPreview1.ScrollBy(0,1);
end;

procedure TFrmPreview.FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
var
  y:Integer;
begin
  y := RMPreview1.VScrollBar.Position - 10;
  if y<0 then y:=0;
  RMPreview1.VScrollBar.Position := y;
  Self.Caption := Format('打印预览：(%d)',[y]);
end;

procedure TFrmPreview.FormShow(Sender: TObject);
var
  i:Integer;
begin
  While PageView.PageCount > 0 Do
    PageView.Pages[0].Free;
  For i := 0 To RptList.Count - 1 Do Begin
    With TtabSheet.Create(Self) Do Begin
      PageControl := PageView;
      Caption := RptList.Strings[i];
      Hint := RptFile.Strings[i];
      Visible := True;
      TabVisible := True;
      ImageIndex := 0;
      Tag := 0;
    End;
  End;
  PageView.Visible := PageView.PageCount > 1;
  If PageView.PageCount > 0 Then Begin
    PageView.ActivePageIndex := 0;
    PageView.Pages[0].ImageIndex := 1;
  End;
end;

Procedure TFrmPreview.PageWidthBtnClick(Sender: TObject);
Begin
  FViewer.PageWidth;
  LastScale := FViewer.LastScale;
  LastScaleMode := FViewer.ZoomMode;
End;

Procedure TFrmPreview.itmScale10Click(Sender: TObject);
Begin
  View100Btn.Down := False;
  WholePageBtn.Down := False;
  PageWidthBtn.Down := False;
  With Sender As TMenuItem Do Begin
    Case Tag Of
      1: Begin
          FViewer.PageWidth;
          PageWidthBtn.Down := True;
        End;
      2: Begin
          FViewer.OnePage;
          WholePageBtn.Down := True;
        End;
      3: FViewer.TwoPages;
      Else
        FViewer.Zoom := Tag;
    End;
    Checked := True;
  End;
  If FViewer.Zoom = 100 Then
    View100Btn.Down := True;
  LastScale := FViewer.LastScale;
  LastScaleMode := FViewer.ZoomMode;
End;

Procedure TFrmPreview.itmNewPageClick(Sender: TObject);
Begin
  FViewer.AddPage;
End;

Procedure TFrmPreview.itmDeletePageClick(Sender: TObject);
Begin
  FViewer.DeletePage(FViewer.CurPage - 1);
End;

Procedure TFrmPreview.itmEditPageClick(Sender: TObject);
Var
  OldModi: Boolean;
Begin
  OldModi := RmReport1.ModifyPrepared;
  RmReport1.ModifyPrepared := True;
  FViewer.EditPage(FViewer.CurPage - 1);
  RmReport1.ModifyPrepared := OldModi;
End;

Procedure TFrmPreview.RMPreview1DblClick(Sender: TObject);
Begin
  View100Btn.Down := False;
  WholePageBtn.Down := False;
  PageWidthBtn.Down := False;
  If FViewer.Zoom = 100 Then
    View100Btn.Down := True
  Else
    WholePageBtn.Down := True;
End;

Const
  FileExt: Array[0..8] Of String =
  ('RMP', 'BMP', 'JPG', 'DOC', 'XLS', 'TXT', 'HTM', 'WMF', 'EMF');

Procedure TFrmPreview.BtnSaveClick(Sender: TObject);
Var
  Dir, fName,rFile: String;
  i, Idx,FIdx: Integer;

  function ValidFileName(sName:string):string;  //检查文件名的是否含有非法字符
  var ii:Integer; sstr:string;
  begin
    sstr:='';
    for ii := 1 to Length(sName) do begin
      if sName[ii] in ['/','\',':','*','?','<','>','|'] then begin
        sstr := sstr+'_';
      end else begin
        sstr := sstr + sName[ii];
      end;
    end;
    Result := sstr;
  end;
Begin
  With FViewer Do Begin
    If EMFPages = Nil Then
      Exit;
    If Doc = Nil Then
      Exit;

    With TFrmExportSet.Create(Self) do begin
      ChkBox1.Items.Clear;
      for Idx:=0 to PageView.PageCount-1 do begin
        i:=ChkBox1.Items.Add(PageView.Pages[Idx].Caption);
        ChkBox1.Checked[i]:=PageView.ActivePageIndex=i;
      end;
      try
        if ShowModal=mrOk then begin
          Screen.Cursor:=crHourGlass;
          ExPortPnl.Visible:=True;
          ExPortPnl.BringToFront;
          ExPortPnl.Left:=(Self.Width-exportPnl.Width) div 2;
          ExPortPnl.Top:=(Self.Height-exportPnl.Height) div 2;
          Application.ProcessMessages;
          FIdx:=FilterBox.ItemIndex+2;
          Dir:=Trim(DirBox.Text);
          if Dir<>'' then begin
            if Copy(Dir,Length(Dir),1)<>'\' then Dir:=Dir+'\';
          end;
          for Idx:=0 to ChkBox1.Items.Count-1 do begin
            Application.ProcessMessages;
            Screen.Cursor:=crHourGlass;
            if ChkBox1.Checked[Idx] then begin
              rFile:=PageView.Pages[Idx].Hint;
              fName:=PageView.Pages[Idx].Caption;
              ExPortPnl.Caption:='正在导出['+fName+']的数据...';
              Application.ProcessMessages;
              if Trim(OpenBillNo)<>'' then begin
                fName:=fName+'-'+OpenBillNo;
              end;
              if Trim(LinkValue)<>'' then begin
                fName:=fName+'-'+LinkValue;
              end;
              fName := ValidFileName(fName);  //检查文件名的是否含有非法字符
              fName:=Dir+fName;
              if ReportExist(rfile)=False then begin
                Continue;
              end;
              RmReport1.LoadFromFile(rfile);
              TranLateName(Owner as tform, RmReport1); //将数据集的名称转换为中文名称
              TranLateName(Self, RmReport1); //将数据集的名称转换为中文名称
              RMReport1.ShowReport;
              RMPreview1.SaveToFile(fName,FIdx);
            end;
          end;
        end;
        PageView.OnChange(PageView);
      finally
        Screen.Cursor:=crDefault;
        ExPortPnl.Visible:=False;
        ExPortPnl.SendToBack;
        Free;
      end;
    end;
      
//此次由小蔡添加
//  s := RMLoadStr(SRepFile) + ' (*.rmp)|*.rmp';
//  for i := 0 to RMFiltersCount - 1 do
//    s := s + '|' + RMFilters(i).FilterDesc + '|' + RMFilters(i).FilterExt;
//
//
//  SaveDialog1.Filter := s;
//小蔡添加结束
{注释彭工的程序
    s:='系统自带格式(*.rmp)|*.rmp';
    SaveDialog1.Filter :='';
    For i:=0 to RMFiltersCount-1 Do Begin
      If s<>'' Then s:=s+'|';
      s:=s+RMFilters(i).FilterDesc+'|'+'*.'+RMFilters(i).FilterExt ;
    End;
    SaveDialog1.Filter := s ;

    If Not SaveDialog1.Execute Then Exit;

    Idx:=SaveDialog1.FilterIndex-2 ;
    SaveDoc := SaveDialog1.FileName;
    If Idx<0 Then
      SaveDoc:=ChangeFileExt(SaveDoc,'.rmp')
    Else
      SaveDoc:=ChangeFileExt(SaveDoc, Copy(RMFilters(Idx).FilterExt, 2, 255));

    Ext:=Copy(RMFilters(Idx).FilterExt, 3, 255);

    ConnectBack;

    aFilter := TRMExportFilter(RMFilters(Idx).Filter);
    aFilter.ShowDialog := False;
    If Idx<0 Then
      TRMReport(Doc).SaveToFile(SaveDoc)
    Else
      TRMReport(Doc).ExportTo(aFilter, SaveDoc);

    Connect_1(Doc);
    RedrawAll(False);}
//小蔡添加
//  if savedialog1.Execute then
//  begin
//    rmpreview1.SaveToFile(savedialog1.FileName,Savedialog1.FilterIndex);
//    ShowMessage('保存至文件'+#13+savedialog1.FileName+#13+'成功!');
//  end;
//小蔡添加结束
  End;
End;

Procedure TFrmPreview.CreateDataSet; //自动模仿建立数据集
Var
  DataSet, D: TAdoDataSet;
  aset, Bset: Tdataset;
  RmDataSet, R: TRmDbDataSet;
  i, j, v: Integer;
  t: TForm;
  FirstNo: Integer;
  FindObj: Boolean;
  Sname, DelName: String;
  DName: TStrings;
  Comp: TComponent;
Begin
  FirstNo := 0;
  While True Do Begin
    FindObj := False;
    For i := FirstNo To ComponentCount - 1 Do Begin
      If Components[i] Is TAdoDataSet Then Begin
        DataSet := Components[i] As TadoDataSet;
        DataSet.Free;
        FirstNo := i - 1;
        FindObj := True;
        Break;
      End;
      If Components[i] Is TRmDbDataSet Then Begin
        RmDataSet := Components[i] As TRmDbDataSet;
        RmDataSet.Free;
        FirstNo := i - 1;
        FindObj := True;
        Break;
      End;
    End;
    If Not FindObj Then
      Break;
  End;
  DName := TStringList.Create;
  RmReport1.Dictionary.DisabledDatasets.Clear;
  For j := 0 To Screen.FormCount - 1 Do Begin
    t := Screen.Forms[j];
    If t.ClassType = Self.ClassType Then
      Continue;
    For i := 0 To t.ComponentCount - 1 Do Begin
      If t.Components[i] Is TAdoDataSet Then Begin
        d := t.Components[i] As TadoDataSet;
        If d.Tag >= 99 Then
          Continue;
        DelName := T.Name + '.' + D.Name;
        RmReport1.Dictionary.DisabledDatasets.Add(DelName);
        DataSet := TAdoDataSet.Create(Self);
        SName := D.Name;
        If Dname.IndexOf(Sname) <> -1 Then
          Sname := t.Name + Sname;
        If Self.FindComponent(SName) <> Nil Then Begin
          Comp := FindComponent(SName);
          Comp.Free;
        End;
        DataSet.Name := Sname;
        Dname.Add(Sname);
        DataSet.Connection := D.Connection;
        DataSet.CommandText := D.CommandText;
        DataSet.LockType := D.LockType;
        DataSet.Filtered := D.Filtered;
        DataSet.Filter := D.Filter;
        Try
          ExPortPnl.Caption:='正在打开数据,请稍候...';
          Application.ProcessMessages;
          DataSet.Open;
        Except
          Continue;
        End;
      End;
    End;
  End;
  DName.Clear;
  For j := 0 To Screen.FormCount - 1 Do Begin
    t := Screen.Forms[j];
    If t.ClassType = Self.ClassType Then
      Continue;
    For i := 0 To t.ComponentCount - 1 Do Begin
      If t.Components[i] Is TRmDbDataSet Then Begin
        r := t.Components[i] As TRmDbDataSet;
        If r.Tag >= 99 Then
          Continue;
        RmDataSet := TRmDbDataSet.Create(Self);
        SName := R.Name;
        If Dname.IndexOf(Sname) <> -1 Then
          Sname := t.Name + Sname;
        DName.Add(Sname);
        RmDataSet.Name := Sname;
        aSet := r.DataSet;
        If (Not Assigned(aSet)) And
          Assigned(R.DataSource) Then
          aSet := R.DataSource.DataSet;
        If Not Assigned(aSet) Then
          Continue;
        BSet := FindDataSet(Aset.Name);
        If BSet = Nil Then
          BSet := FindDataSet(T.Name + Aset.Name);
        RmDataSet.DataSet := BSet;
        DelName := T.Name + '.' + Aset.Name;
        v := RmReport1.Dictionary.BandDatasources.IndexOf(DelName);
        If V <> -1 Then
          RmReport1.Dictionary.BandDatasources.Delete(v);
      End;
    End;
  End;
  Dname.Free;
End;

Procedure TFrmPreview.DelDataSet(DataSetName: String); //删除数据表
Var
  i: Integer;
  d: TDataSet;
Begin
  If Trim(DataSetName) = '' Then
    Exit;
  For i := 0 To ComponentCount - 1 Do Begin
    If Components[i] Is TDataSet Then Begin
      d := Components[i] As TdataSet;
      If UpperCase(D.Name) = UpperCase(DataSetName) Then Begin
        If d.Active Then
          d.Close;
        D.Free;
        Break;
      End;
    End;
  End;
End;

Procedure TFrmPreview.DelRmDataSet(DataSetName: String); //删除RM数据表
Var
  i: Integer;
  d: TRMDataSet;
Begin
  If Trim(DataSetName) = '' Then
    Exit;
  For i := 0 To ComponentCount - 1 Do Begin
    If Components[i] Is TRMDataSet Then Begin
      d := Components[i] As TRMdataSet;
      If UpperCase(D.Name) = UpperCase(DataSetName) Then Begin
        D.Free;
        Break;
      End;
    End;
  End;
End;

Function TFrmPreview.FindDataSet(DataSetName: String): TDataSet;
Var
  i: Integer;
  d: TDataSet;
Begin
  Result := Nil;
  For i := 0 To ComponentCount - 1 Do Begin
    If Components[i] Is TdataSet Then Begin
      d := Components[i] As TdataSet;
      If D.Name = DataSetName Then Begin
        Result := d;
        Break;
      End;
    End;
  End;
End;

Procedure TFrmPreview.FormClose(Sender: TObject; Var Action: TCloseAction);
Var
  DataSet: TAdoDataSet;
  RmDataSet: TRmDbDataSet;
  i: Integer;
  FirstNo: Integer;
  FindObj: Boolean;
Begin

  FirstNo := 0;
  While True Do Begin
    FindObj := False;
    For i := FirstNo To ComponentCount - 1 Do Begin
      If Components[i] Is TAdoDataSet Then Begin
        DataSet := Components[i] As TadoDataSet;
        DataSet.Free;
        FirstNo := i - 1;
        FindObj := True;
        Break;
      End;
      If Components[i] Is TRmDbDataSet Then Begin
        RmDataSet := Components[i] As TRmDbDataSet;
        RmDataSet.Free;
        FirstNo := i - 1;
        FindObj := True;
        Break;
      End;
    End;
    If Not FindObj Then
      Break;
  End;
  
  if Assigned(RMReport1) then FreeAndNil(RMReport1);

{ TODO -o蔡永良 : 关闭时释放窗体 }
  If FormStyle = FsMDIChild Then
    Action := CaFree;  

End;

Procedure TFrmPreview.RMReport1GetValue(Const ParName: String;
  Var ParValue: Variant);
Begin
  If ParName = '业务员电话' Then
    ParValue := YwyTel;
  If ParName = '业务员传真' Then
    ParValue := YwyFax;
  If ParName = '业务员邮件' Then
    ParValue := YwyMail;
  If ParName = '部门编号' Then
    ParValue := PBmbh;
  If ParName = '部门名称' Then
    ParValue := PBmMc;
  If ParName = '操作员编号' Then
    ParValue := PUserId;
  If ParName = '操作员名称' Then
    ParValue := PUserName;
  if ParName = '英文抬头地址' then begin
    if Assigned(SvData) then begin
      ParValue := SvData.GsMc.FieldByName('英文地址').AsString;
    end;
  end;

End;

Procedure TFrmPreview.MailBtnClick(Sender: TObject);
Begin
  RMPreview1.MailTo(RmReport1.MailAddress);
End;

procedure TFrmPreview.RSetMnuClick(Sender: TObject);
begin
  if LinkTbl='' then Exit;
  SetRptList(LinkTbl);
end;

procedure TFrmPreview.PopupMenu1Popup(Sender: TObject);
begin
  RSetMnu.Enabled:=Trim(LinkTbl)<>'';
end;

End.

