unit Sample;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, RXCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, cxButtonEdit, cxDBEdit, DB, cxDropDownEdit,
  cxMaskEdit, cxCalendar, ADODB, cxMemo, cxSplitter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxImage, cxBlobEdit, Buttons,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, DBCtrls, RM_dset,
  RM_dbset, Menus, BTOdeum, Values, cxCurrencyEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Sel_CommTbl, Base_Frm;

type
  TFrmSample = class(TFrmBase)
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    CapLbl: TRxLabel;
    Label1: TLabel;
    NoBox: TcxTextEdit;
    Pnl2: TAutoPanel;
    PostInfo: TADOQuery;
    PostInfos: TDataSource;
    PostMx: TADOQuery;
    PostMxs: TDataSource;
    Label4: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    KDGsBox: TcxDBComboBox;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    KhJcBox: TcxDBButtonEdit;
    Label7: TLabel;
    KhMcBox: TcxDBTextEdit;
    Label8: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label9: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Bevel1: TBevel;
    Label13: TLabel;
    Label14: TLabel;
    YwyBox: TcxDBComboBox;
    GsttBox: TcxDBComboBox;
    Label15: TLabel;
    LxDhBox: TcxDBTextEdit;
    Bevel2: TBevel;
    Label16: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label17: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label18: TLabel;
    cxDBMemo1: TcxDBMemo;
    cxSplitter1: TcxSplitter;
    AutoPanel3: TAutoPanel;
    AutoPanel4: TAutoPanel;
    Pnl5: TAutoPanel;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    View1CPBH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1TP: TcxGridDBColumn;
    View1BZ: TcxGridDBColumn;
    SaveBtn: TBitBtn;
    DelBtn: TBitBtn;
    PrintBtn: TBitBtn;
    ExitBtn: TBitBtn;
    View1XH: TcxGridDBColumn;
    InsRecBtn: TSpeedButton;
    AppRecBtn: TSpeedButton;
    DelRecBtn: TSpeedButton;
    SortRecBtn: TSpeedButton;
    UpRecBtn: TSpeedButton;
    DnRecBtn: TSpeedButton;
    Label19: TLabel;
    Timer1: TTimer;
    KhGbBox: TcxDBLookupComboBox;
    GbList: TADOQuery;
    GbLists: TDataSource;
    cxSplitter2: TcxSplitter;
    Pnl6: TAutoPanel;
    AutoPanel7: TAutoPanel;
    Label20: TLabel;
    DBText1: TDBText;
    cxDBImage1: TcxDBImage;
    BtnOpen: TBitBtn;
    BtnNew: TBitBtn;
    RMPostInfo: TRMDBDataSet;
    RMPostMx: TRMDBDataSet;
    PopupMenu1: TPopupMenu;
    SetMustFldMnu: TMenuItem;
    BT: TBTBeeper;
    Label21: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label22: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label23: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxMenu1: TcxGridPopupMenu;
    View1DDH: TcxGridDBColumn;
    AppendFromDDzxqkBtn: TSpeedButton;
    Bevel3: TBevel;
    Label24: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label25: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label26: TLabel;
    HWLXBOX: TcxDBComboBox;
    procedure PostInfoAfterEdit(DataSet: TDataSet);
    procedure PostMxAfterOpen(DataSet: TDataSet);
    procedure PostMxAfterClose(DataSet: TDataSet);
    procedure PostInfoNewRecord(DataSet: TDataSet);
    procedure PostMxNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PostMxBeforeInsert(DataSet: TDataSet);
    procedure PostMxAfterInsert(DataSet: TDataSet);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure InsRecBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DelRecBtnClick(Sender: TObject);
    procedure SortRecBtnClick(Sender: TObject);
    procedure BtnNewClick(Sender: TObject);
    procedure BtnOpenClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure NoBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1TPPropertiesAssignPicture(Sender: TObject;
      const Picture: TPicture);
    procedure cxSplitter2AfterOpen(Sender: TObject);
    procedure YwyBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure KhJcBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure KhJcBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1CPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure View1CPBHPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1SLDWPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1SLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1DJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure View1JEPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure PrintBtnClick(Sender: TObject);
    procedure KDGsBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure SetMustFldMnuClick(Sender: TObject);
    procedure UpRecBtnClick(Sender: TObject);
    procedure DnRecBtnClick(Sender: TObject);
    procedure KhMcBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure GsttBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure AppendFromDDzxqkBtnClick(Sender: TObject);
    procedure View1SFPJPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure YwyBoxPropertiesCloseUp(Sender: TObject);
  private
    { Private declarations }
    FOpenNO:String;
    FModi:Boolean;
    FIsOut:Boolean;
    FIsNew:Boolean;
    FLocateXh:String;
    procedure SetModi(Const Value:Boolean);
    procedure SetIsOut(const Value:Boolean);
    Procedure SetOpenNo(const Value:String);
    Procedure SortByXhColumn;   //根据序号列排序
    function GetCurRowXh:String;   //返回当前行的序号
    procedure ValidYwy(Ywy:string);
  public
    { Public declarations }
    OnlyView:Boolean;  //仅浏览数据

    Procedure CreateParams(var Params: TCreateParams); override;
    function GetNewNo:String;  //获取新的号码
    Function OpenData(aOpenNo:string):Boolean ;  //打开数据
    property Modi:Boolean Read FModi Write SetModi ;
    property OpenNO:String Read FOpenNO Write SetOpenNo ;
    property IsOut:Boolean Read FIsOut Write SetIsOut ;  //单据类型是寄出
  end;


Procedure OpenSimple(aOpenNo:String=''; aState:TPutState=psOut;aOnlyView:Boolean=False;MdiChild:Boolean=True);

var
  FrmSample: TFrmSample;

implementation

uses MyPublic, PreviewForm, Sel_Tbl, SelClient, Set_Color,
  Set_MustInput, Show_Memo, Sv_Data, uSelectProduct;

{$R *.dfm}

Procedure OpenSimple(aOpenNo:String=''; aState:TPutState=psOut;aOnlyView:Boolean=False;MdiChild:Boolean=True);
begin
  FrmSample:=TFrmSample.Create(Application);
  with FrmSample Do begin
    If aState=psAuto Then aState:=psOut;
    Case aState Of
      psOut:IsOut:=True;
      PsIn :IsOut:=False;
    End;
    OpenNO:=aOpenNo;
    OnlyView := aOnlyView ;
    OpenData(aOpenNo);
    If MdiChild Then begin
      ShowMdiForm(FrmSample);
    End else begin
      Show; 
    end;
  end;
End;

Procedure TFrmSample.CreateParams(var Params: TCreateParams);
begin
  inherited;
  Params.ExStyle := Params.ExStyle or WS_EX_APPWINDOW;
end;

procedure TFrmSample.SetModi(Const Value:Boolean);
begin
  If Value=False then begin
    If PostInfo.State in [dsInsert,DsEdit] Then PostInfo.Post ;
    If PostMx.State in [dsInsert,DsEdit] Then PostMx.Post ;
  End;
  SaveBtn.Enabled := Value ;
  If FModi=Value Then Exit;
  FModi:=Value ;
End;

procedure TFrmSample.SetIsOut(const Value:Boolean);
begin
  If Value Then begin
    CapLbl.Caption := '样品寄送资料';
    Caption := CapLbl.Caption ;
    CapLbl.Font.Color := clBlue ;
  End Else begin
    CapLbl.Caption := '样品接收资料';
    Caption := CapLbl.Caption ;
    CapLbl.Font.Color := clRed ;
  End;
  If FIsOut=Value Then Exit;
  FIsOut:=Value ;
End;

Procedure TFrmSample.SetOpenNo(const Value:String);
begin
  If FOpenNO=Value Then Exit;
  FOpenNO := Value ;
  NoBox.Text := Value ;
End;

function TFrmSample.GetNewNo:String;  //获取新的号码
var
  DefaLeft,NewNo:String;
begin
  If IsOut Then begin
    DefaLeft:='OUT'+FormatDateTime('yymm',Date);
  End Else begin
    DefaLeft:='IN'+FormatDateTime('yymm',Date);
  End;
  NewNo:=GetNextMaxNo('样品表','样品单号',DefaLeft);
  Result:=NewNo;
End;

function TFrmSample.OpenData(aOpenNo:string):Boolean;  //打开数据
var
  TranSQl,Lx, YwyMan:string;
  Lock:Boolean;
begin
  Result := False ;
  If Modi Then begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?',MtWarning,[MbYes,MbNo,MbCancel],0) of
      MrYes: SaveBtn.Click ;
      MrNo:Modi:=False;
      MrCancel:Exit;
    End;
  End;
  If aOpenNo='' Then aOpenNo:= GetNewNo;  //获取新的号码
  TranSQl:='样品单号='+ADDYH(aOpenNO);
  ReplaceSQLSet(PostInfo,TranSQL);
  ReplaceSQLSet(PostMx,TranSQL);
  try
    OpenNO:=aOpenNo;
    PostInfo.Open ;
    PostMx.Open ;
    FIsNew:=(PostInfo.RecordCount=0);
    Lx:=Trim(PostInfo.FieldByName('类型').AsString);
    If Lx<>'' Then begin
      IsOut := Lx='寄样';
    End;
    If FIsNew Then begin
      PostInfo.Append ;
    End;
    Lock:=PostInfo.FieldByName('锁定').AsBoolean;
    if Lock or OnlyView then begin
      Caption:='样品:只读'+IIF(Lock,'(被锁定)','(仅查看权限)');
      SetColor(Self,False);
      View1.OptionsData.Editing := False;
      InsRecBtn.Enabled := False ;
      AppRecBtn.Enabled := False ;
      DelRecBtn.Enabled := False ;
      SortRecBtn.Enabled := False ;
      UpRecBtn.Enabled := False ;
      DnRecBtn.Enabled := False ;
    end else begin
      YwyMan:=Trim(PostInfo.FieldByName('业务员名称').AsString);
      if (DataCanEdit(Self,YwyMan)=False) and
        (DataCanEdit(Self,Trim(PostInfo.FieldByName('录入员').AsString))=False) then begin
        Caption:='样品:只读(没有编辑权限)';
        SetColor(Self,False);
        InsRecBtn.Enabled := False ;
        AppRecBtn.Enabled := False ;
        DelRecBtn.Enabled := False ;
        SortRecBtn.Enabled := False ;
        UpRecBtn.Enabled := False ;
        DnRecBtn.Enabled := False ;
        View1.OptionsData.Editing := False;
      end ;
    end;
    Modi:=False ;
    Result:=True;
  except
    raise ;
  End;
End;

procedure TFrmSample.PostInfoAfterEdit(DataSet: TDataSet);
begin
  Modi:=True;
end;

procedure TFrmSample.PostMxAfterOpen(DataSet: TDataSet);
begin
  AppendFromDDzxqkBtn.Enabled := True ;
  InsRecBtn.Enabled := True ;
  AppRecBtn.Enabled := True ;
  DelRecBtn.Enabled := True ;
  SortRecBtn.Enabled := True ;
  UpRecBtn.Enabled := True ;
  DnRecBtn.Enabled := True ;
end;

procedure TFrmSample.PostMxAfterClose(DataSet: TDataSet);
begin
  AppendFromDDzxqkBtn.Enabled := False ;
  InsRecBtn.Enabled := False ;
  AppRecBtn.Enabled := False ;
  DelRecBtn.Enabled := False ;
  SortRecBtn.Enabled := False ;
  UpRecBtn.Enabled := False ;
  DnRecBtn.Enabled := False ;
end;

procedure TFrmSample.PostInfoNewRecord(DataSet: TDataSet);
begin
  with DataSet Do begin
    If RecordCount>0 Then begin
      Cancel ;
      First;
      Edit;
      Exit;
    End;
    FieldByName('样品单号').AsString := OpenNO ;
    FieldByName('日期').AsDateTime := Date ;
    If IsOut Then begin
      FieldByName('类型').AsString := '寄样';
    End Else begin
      FieldByName('类型').AsString := '收样';
    End;
    FieldByName('公司抬头').AsString := GetDefaGsInfo;
    FieldByName('录入员').AsString := PuserName ;
    FieldByName('联系电话').AsString := GetDefaGsInfo('电话');
  End;
end;

procedure TFrmSample.PostMxNewRecord(DataSet: TDataSet);
begin
  With DataSet Do begin
    FieldByName('序号').AsString := LeftWith0(RecordCount+1,3);
    FieldByName('样品单号').AsString := OpenNO ;
    If IsOut Then begin
      FieldByName('类型').AsString := '寄样';
    End Else begin
      FieldByName('类型').AsString := '收样';
    End;
  End;
end;

procedure TFrmSample.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle = FsMdiChild Then Action := caFree ;
end;

procedure TFrmSample.PostMxBeforeInsert(DataSet: TDataSet);
begin
  View1.BeginUpdate ;
end;

procedure TFrmSample.PostMxAfterInsert(DataSet: TDataSet);
begin
  View1.EndUpdate ;
end;

procedure TFrmSample.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := False ;
  FreshComboBox(NoBox.Properties.LookupItems,'样品表','样品单号');
  FreshComboBox(KhJcBox.Properties.LookupItems,'客户表','客户简称');
  FreshComboBox(KhMcBox.Properties.LookupItems,'客户表','客户名称');
  FreshComboBox(YwyBox.Properties.Items ,'用户表','姓名');
  FreshComboBox(GsttBox.Properties.Items ,'公司名称','简称');
  FreshComboBox(KDGsBox.Properties.Items ,'F_快递公司','快递公司');
  FreshComboBox(LxDhBox.Properties.LookupItems ,'用户表','电话');
  FreshComboBox(HWLXBOX.Properties.Items ,'F_样品货物类型','样品货物类型');
  FreshComboBox((View1CPBH.Properties as TcxButtonEditProperties).LookupItems,'产品表','产品编号');
  FreshComboBox((View1CPMc.Properties as TcxTextEditProperties).LookupItems,'样品明细','产品名称');
  FreshComboBox((View1CPGG.Properties as TcxTextEditProperties).LookupItems,'样品明细','产品规格');

  FreshComboBox((View1SLDW.Properties as TcxComboBoxProperties).Items,'样品明细','数量单位');
  If (View1SLDW.Properties as TcxComboBoxProperties).Items.IndexOf('PCS')=-1 Then
    (View1SLDW.Properties as TcxComboBoxProperties).Items.Insert(0,'PCS');

end;

procedure TFrmSample.FormShow(Sender: TObject);
begin
  NoBox.PopupMenu := nil ;
  GbList.Open ;
end;

procedure TFrmSample.SaveBtnClick(Sender: TObject);
var
  Mark:TBookmark;
begin
  If CheckMustInput(Self as TForm,'样品表',PostInfo,
    '客户名称,客户电话,客户联系人,国别,业务员名称') Then  //检查必须输入的值
      Exit;
  With PostInfo do begin
    First;
    SampleData(PostInfo,'样品单号',OpenNO);
    Next;
    while Not Eof do Delete ;
    First;
    If State in [dsInsert,dsEdit] Then Post ;
  end;
  with PostMx Do begin
    DisableControls ;
    Mark:=GetBookmark ;
    First;
    while not Eof Do begin
      SampleData(PostMx,'样品单号',OpenNO);
      Next;
    end;
    If (RecordCount>0) and BookmarkValid(Mark) Then
      GotoBookmark(Mark)
    Else
      First;
    EnableControls ;
    If State in [dsInsert,dsEdit] Then Post ;
  end;
  try
    SvData.ADOC.BeginTrans ;
    PostInfo.UpdateBatch(arCurrent);
    PostMx.UpdateBatch();
    SvData.ADOC.CommitTrans ;
    Modi:=False ;
  except
    SvData.ADOC.RollbackTrans ;
    If SaveAgain(PostInfo) and SaveAgain(PostMx) Then begin
      Modi:=False ;
    end Else begin
      ShowADOCError ;
      Abort ;
    End;
  End;
end;

Procedure TFrmSample.SortByXhColumn;   //根据序号列排序
var
  Kdx:Integer;
  Mark:TBookmark;
Begin
  TCustomADODataSet(PostMx).Sort := '序号 ASC ';
  Kdx:=View1.GetItemIndex('序号');
  If Kdx=-1 then Exit;
  View1.Columns[Kdx].SortIndex := 0 ;
  View1.Columns[Kdx].SortOrder := soAscending;
  If FLocateXh<>'' Then begin
    Mark := PostMx.GetBookmark ;
    If PostMx.Locate('序号',FLocateXh,[])=False Then Begin
      If PostMx.BookmarkValid(Mark) and (PostMx.RecordCount>0) Then
        PostMx.GotoBookmark(Mark)
      Else
        PostMx.First ;
    End;
  End;
End;

procedure TFrmSample.InsRecBtnClick(Sender: TObject);
var
  XhStr,OldXH:String;
  Idx,Kdx:Integer;
begin
  If View1.DataController.Controller.SelectedRecordCount=0 Then begin
    View1.BeginUpdate ;
    With PostMx Do Begin
      First;
      Idx:=2;
      while not Eof DO begin
        Edit;
        FieldByName('序号').AsString := LeftWith0(Idx,3);
        Inc(Idx);
        Next;
      End;
      First;
      Insert;
      FieldByName('序号').AsString := LeftWith0(1,3);
      FLocateXh:=LeftWith0(1,3);
      Post;
    End;
    View1.EndUpdate ;
    SortByXhColumn;   //根据序号列排序
    Exit;
  end;
  Kdx:=View1.GetItemIndex('序号');
  If Kdx=-1 Then Exit;
  If VarType(View1.DataController.Controller.SelectedRecords[0].Values[Kdx])=varNull Then Exit;
  View1.BeginUpdate ;
  XhStr:=VarAsType(View1.DataController.Controller.SelectedRecords[0].Values[Kdx],varString);
  With PostMx Do Begin
    First;
    while not Eof DO begin
      oldXh:=FieldByName('序号').AsString;
      If OldXh>=XhStr then Begin
        Edit;
        OldXh:=LeftWith0(StrToIntDef(OldXh,1)+1,3);
        FieldByName('序号').AsString := OldXh;
        Post;
      end;
      Next;
    End;
    Append;
    XhStr:=LeftWith0(StrToIntDef(XhStr,1),3);
    FieldByName('序号').AsString := XhStr ;
    FLocateXh:=XhStr;
    Post;
  End;
  View1.EndUpdate ;
  SortByXhColumn;   //根据序号列排序
end;

procedure TFrmSample.AppendFromDDzxqkBtnClick(Sender: TObject);
var
  IDs,ID, Cond:string;
  IDList:TStrings;
  Qry:TADOQuery;
  Idx:Integer;
begin
  Cond:=''; //  and isnull(库存数量,0)>0
  IDs:=SelCommTbl('订单执行情况',Cond);
  if IDs='' then Exit;
  IDList:=TStringList.Create;
  SetStrToList(IDs,IDList);
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select * From 订单执行情况 ';
  Qry.SQL.Add('Where ID in ('+IDs+')');
  try
    try
      Qry.Open;
      for Idx:=0 to IDList.Count-1 do begin
        ID:=IDList.Strings[Idx];
        if Qry.Locate('ID',ID,[])=True then begin
          PostMx.Append;
          SampleData(PostMx,'序号',LeftWith0(PostMx.RecordCount+1,4));
          CopyRecord(Qry,PostMx,'序号');
          SampleData(PostMx,'发票号',OpenNo);
          SampleData(PostMx,'产品规格',Qry,'产品规格');
          SampleData(PostMx,'合同数量',Qry,'数量');
          SampleData(PostMx,'合同编号',Qry,'合同编号');
          SampleData(PostMx,'供应商',Qry,'厂家名称');
          SampleData(PostMx,'备注',Qry,'产品要求');
          SampleData(PostMx,'采购ID',Qry,'采购ID');
          if PostMx.State in [dsInsert,dsEdit] then PostMx.Post;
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

procedure TFrmSample.AppRecBtnClick(Sender: TObject);
begin
  PostMx.Append ;
  If PostMx.state in [dsInsert,dsEdit] Then PostMx.Post ;
end;

procedure TFrmSample.DelRecBtnClick(Sender: TObject);
begin
  If View1.DataController.Controller.SelectedRecordCount=0 Then begin
    ShowMessage('要删除记录,请先选择记录!');
    Exit;
  End;
  If MessageDlg('您确实想删除该数据吗?',mtWarning,[mbYes,mbCancel],0)<>MrYes Then
    Exit;
  View1.DataController.DeleteSelection ;
end;

procedure TFrmSample.SortRecBtnClick(Sender: TObject);
var
  Idx:Integer ;
begin
  If MessageDlg('您确实想进行排序吗?',mtWarning,[mbYes,mbCancel],0)<>MrYes Then Exit;
  with PostMx Do begin
    First ;
    Idx:=1;
    While not Eof Do begin
      Edit;
      FieldByName('序号').AsString := LeftWith0(Idx,3);
      Post;
      Inc(Idx);
      Next;
    End;
    First;
  End;
end;

procedure TFrmSample.BtnNewClick(Sender: TObject);
var
  NewNo:String;
begin
  NewNo:=GetNewNo;
  OpenData(NewNo);
end;

procedure TFrmSample.BtnOpenClick(Sender: TObject);
var
  vNo,Cond:String;
begin
  case ViewDataType of
    1:Cond := '((部门名称='+AddYH(Pbmmc)+') Or (录入员='+AddYH(PuserName)+') Or (业务员名称='+AddYH(PuserName)+'))';
    2:Cond := '((录入员='+AddYH(PuserName)+') Or (业务员名称='+AddYH(PuserName)+'))';
  end;
  vNo:=SelTbl('样品表','样品单号',Cond,'日期','样品单号,日期,邮寄公司,邮寄单号,客户简称,客户名称,录入员,业务员名称');
  If vNo<>'' then begin
    OpenData(vNo);
  end;
end;

procedure TFrmSample.DelBtnClick(Sender: TObject);
var
  Qry:TADOQuery;
begin
  If MessageDlg('您确实想删除样品单['+OpenNO+']吗?',mtConfirmation,[mbYes,mbCancel],0)<>MrYes then
    Exit;
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection:=SvData.ADOC ;
    Qry.SQL.Text := 'Delete From 样品明细';
    Qry.SQL.Add('Where 样品单号='+AddYH(OpenNO)+';');
    Qry.SQL.Add(' ');
    Qry.SQL.Text := 'Delete From 样品表';
    Qry.SQL.Add('Where 样品单号='+AddYH(OpenNO));
    Qry.ExecSQL ;
    Modi:=False;
    OpenData('');
    Modi:=False;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSample.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmSample.NoBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  enNo:String;
  Exist:Boolean;
  Mark:TBookmark ;
begin
  If VarType(DisplayValue)=VarNULL then Exit;
  enNo := Trim(VarAsType(DisplayValue,varString));
  If enNo ='' then Exit;
  If enNo = OpenNO then Exit;
  Exist := FldValueExist('样品表','样品单号',enNo);
  If Exist then begin
    if AllowAccessBill('样品表','样品单号',enNo)=False then begin
      Exit;
    end;
    Case MessageDlg('号码['+enNo+']已存在,需要打开吗?',mtInformation,[mbYes,mbCancel],0) of
      mrYes:begin
              If OpenData(enNo)=False Then Begin  //打开已存在的数据
                NoBox.Text := OpenNO;   //还原原来的号码
              end;
            end;
      Else begin
        NoBox.Text := OpenNO;    //还原原来的号码
      end;
    end;
  end;
  If Exist=False Then begin
    OpenNO:= enNo ;
    With PostInfo Do begin
      Edit;
      FieldByName('样品单号').AsString := enNo;
      Post;
    end;
    With PostMx Do begin
      Mark := GetBookmark ;
      First;
      while not Eof do begin
        Edit;
        FieldByName('样品单号').AsString := enNo;
        Post;
        Next;
      End;
      If (Recordcount>0) and BookmarkValid(Mark) then
        GotoBookmark(Mark)
      else
        First;
    end;
  end;
end;

procedure TFrmSample.View1TPPropertiesAssignPicture(Sender: TObject;
  const Picture: TPicture);
begin
  cxDBImage1.Picture.Assign(Picture);
end;

procedure TFrmSample.cxSplitter2AfterOpen(Sender: TObject);
begin
  Pnl6.Visible := False ;
  Pnl6.Visible := True ;
  cxSplitter2.Visible := False ;
  cxSplitter2.Visible := True ;
end;

procedure TFrmSample.YwyBoxPropertiesCloseUp(Sender: TObject);
var
  Ywy:string;
begin
  if YwyBox.ItemIndex = -1 then Exit;
  Ywy := YwyBox.Properties.Items[YwyBox.ItemIndex];
  ValidYwy(Ywy);
end;

procedure TFrmSample.YwyBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Ywy:String;
begin
  If VarType(DisplayValue)=VarNull then Exit;
  Ywy := Trim(VarAsType(DisplayValue,varString));
  If FldValueExist('用户表','姓名',Ywy)=False Then begin
    ErrorText := '用户名['+Ywy+']不存在,请重输!';
    Error := True ;
    Exit;
  End;
  ValidYwy(Ywy);
end;

procedure TFrmSample.ValidYwy(Ywy: string);
var
  Bmmc,Tel:String;
begin
  Bmmc := GetFldValue('用户表','部门名称','姓名='+AddYH(Ywy));
  Tel  := GetFldValue('用户表','电话','姓名='+AddYH(Ywy));
  if Tel='' then Tel := GetDefaGsInfo('电话');
  
  SampleData(PostInfo,'业务员名称',Ywy);
  SampleData(PostInfo,'部门名称',BMmc);
  SampleData(PostInfo,'联系电话',Tel);
end;

procedure TFrmSample.KhJcBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  KhBh:String;
begin
  KhBh:=MySelClient(False,'客户编号');
  If KhBh<>'' Then begin
    WriteClientInfo(PostInfo,KhBh);
  end;
end;

procedure TFrmSample.KhJcBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  JcOrBH:String;
begin
  If VarType(DisplayValue)=VarNull then Exit;
  JcOrBH:=Trim(VarAsType(DisplayValue,varString));
  If JcOrBH='' Then Exit;
  if FldValueExist('客户表','客户简称',JcOrBH,' OR 客户编号='+AddYH(JcOrBH))=False Then begin
    ErrorText:= '客户简称或编号['+JcOrBh+']不存在!';
    Error:=True;
    Exit;
  End;
  WriteClientInfo(PostInfo,JcOrBH);
end;

function TFrmSample.GetCurRowXh:String;   //返回当前行的序号
var
  Kdx:Integer;
begin
  Result:='000';
  If View1.DataController.Controller.SelectedRecordCount=0 Then Exit;
  Kdx:=View1.GetItemIndex('序号');
  If Kdx=-1 Then Exit;
  If VarType(View1.DataController.Controller.SelectedRecords[0].Values[Kdx])=VarNULL then Exit;
  Result:=Trim(VarAsType(View1.DataController.Controller.SelectedRecords[0].Values[Kdx],varString));
end;

procedure TFrmSample.View1CPBHPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
Var
  List: TStrings;
  I: Integer;
  CpBh: String;
Begin
  List := ShowSelProduct(Self);
  If Not Assigned(List) Then
    Exit;
  With PostMx Do Begin
    For i := 0 To List.Count - 1 Do Begin
      If I <> 0 Then
        Append;
      If IsEmpty Then
        Append;
      Edit;
      CpBh := Trim(List.Strings[i]);
      GetProductInfo(PostMx, Cpbh);
    End;
  End;
  View1.FocuceToIndex(1);
//  SortByXhColumn;
  If Not Assigned(List) Then List.Free;
end;

procedure TFrmSample.View1CPBHPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  CpBh: String;
Begin
  If Not PostMx.Active Then Exit;
  If VarType(DisplayValue) = VarNull Then Exit;
  Cpbh := Trim(VarAsType(DisplayValue, VarString));
  PostMx.FieldByName('产品编号').AsString := CpBH;
  GetProductInfo(PostMx, Cpbh);
end;

procedure TFrmSample.View1SFPJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Fld:string;
  vv:Double;
begin
  Fld:='实发配件';
  vv:=VariantAsNumber(DisplayValue);
  SampleData(PostMx,Fld,vv);
  SampleData(PostMx,'需发配件','应发配件','实发配件',0,'-');
end;

procedure TFrmSample.View1SLDWPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  SlDw:string;
begin
  If VarType(DisplayValue)=VarNull Then Exit;
  SlDw := Trim(VarAsType(DisplayValue,varString));
  If SlDw='' Then Exit;
  If (View1SLDW.Properties as TcxComboBoxProperties).Items.IndexOf(SLDW)=-1 Then
    (View1SLDW.Properties as TcxComboBoxProperties).Items.Insert(0,SLDW);
end;

procedure TFrmSample.View1SLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sl:Double ;
begin
  If VarType(DisplayValue)=VarNull Then Exit;
  Sl := VarAsType(DisplayValue,varDouble);
  With PostMx Do begin
    Edit;
    FieldByName('数量').AsFloat := Sl ;
    FieldByName('金额').AsCurrency := FieldByName('数量').AsFloat * FieldByName('单价').AsFloat;
  end;
end;

procedure TFrmSample.View1DJPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Dj:Double ;
begin
  If VarType(DisplayValue)=VarNull Then Exit;
  Dj := VarAsType(DisplayValue,varDouble);
  With PostMx Do begin
    Edit;
    FieldByName('单价').AsFloat := DJ ;
    FieldByName('金额').AsCurrency := FieldByName('数量').AsFloat * FieldByName('单价').AsFloat;
  end;
end;

procedure TFrmSample.View1JEPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Je:Double ;
begin
  If VarType(DisplayValue)=VarNull Then Exit;
  Je := VarAsType(DisplayValue,varDouble);
  With PostMx Do begin
    Edit;
    FieldByName('金额').AsFloat := Je ;
    If FieldByName('数量').AsFloat<>0 Then
       FieldByName('单价').AsFloat := FieldByName('金额').AsCurrency / FieldByName('数量').AsFloat ;
  end;
end;

procedure TFrmSample.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  If Modi Then begin
    Case MessageDlg('数据已经修改,您需要保存数据吗?',MtWarning,[MbYes,MbNo,MbCancel],0) of
      MrYes: SaveBtn.Click ;
      MrNo:Modi:=False;
      MrCancel:CanClose := False ;
    End;
  end;
end;

procedure TFrmSample.PrintBtnClick(Sender: TObject);
Var
  Reports, MailAddress: String;
  sGSMc:string;
Begin
  If SaveBtn.Enabled Then SaveBtn.Click;
//  If IsOut then Begin
//    Reports := GetRptList('样品寄样', '寄样清单;SAMPLE_INVOICE;DHL;FEDEX;UPS;长发1;长发速递;申通快递;顺丰;特种;TNT;SPEEDY');
//  end Else begin
//    Reports := GetRptList('样品收样', '收样清单;DHL;FEDEX;UPS;长发1;长发速递;申通快递;顺丰;特种;TNT;SPEEDY');
//  end;
  Reports := GetSS(PostInfo,'邮寄公司');

  sGSMc:=Trim(PostInfo.FieldByName('公司抬头').AsString);
  LocateGsMc(sGSMc);
  AddPrnTask('样品表',OpenNO);
  MailAddress := GetFldValue('客户表', '电子邮件', '客户名称=' + AddYH(Postinfo.FieldByName('客户名称').AsString));
  ViewReport(Self, Reports, Reports, MailAddress, '样品表', '样品单号', OpenNO);
end;

procedure TFrmSample.KDGsBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  Kdgs:String;
begin
  If VarType(DisplayValue)=VarNull then Exit;
  Kdgs:=Trim(VarAsType(DisplayValue,varString));
  If KDGsBox.Properties.Items.IndexOf(Kdgs)=-1 Then begin
    KdgsBox.Properties.Items.Insert(0,Kdgs);
    KdgsBox.Properties.Items.SaveToFile('Express.Inc');
  end;
end;

procedure TFrmSample.PopupMenu1Popup(Sender: TObject);
begin
  SetMustFldMnu.Enabled := IsAdmin;
end;

procedure TFrmSample.SetMustFldMnuClick(Sender: TObject);
begin
  SetMustFld('样品表');
end;

procedure TFrmSample.UpRecBtnClick(Sender: TObject);
var
  vv:Variant;
  Xh,xh0,OLdXH:String;
  Kdx,recNo:Integer;
  Mark:TBookmark ;
Begin
  Kdx:=View1.GetItemIndex('序号');
  If Kdx=-1 Then Exit;
  recNo:=View1.DataController.RecNo;
  if recNo<=1 Then Exit;
  vv:=View1.DataController.Values[recNo-1,Kdx];
  if VarType(vv) in [varNULL,varEmpty] Then vv:='';
  Xh := Trim(VarAsType(vv,varString));
  if Xh='' then begin
    ShowMessage('没有序号,请先点击排序按钮进行排序!');
    Exit;
  End;
  With PostMx Do begin
    DisableControls ;
    Mark:=GetBookmark;
    xh0:= LeftWith0(StrToIntDef(Xh,recNo)-1,3);
    if Locate('序号',xh0,[])=False Then begin
      ShowMessage(Format('打不到序号[s%],请击排序按钮重新排列!',[xh0]));
      If BookmarkValid(Mark) then GotoBookmark(Mark)
      Else First;
      EnableControls;
      Exit;
    end;
  End;
  OLdXH:='!@#';
  View1.BeginUpdate ;
  try
    With PostMx Do begin
      If Locate('序号',xh,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=OLdXH;
        Post;
      End;
      If Locate('序号',xh0,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=XH;
        Post;
      end;
      If Locate('序号',OldXh,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=Xh0;
        Post;
      end;
      If State in [dsInsert,dsEdit] then Post ;
      SortByXhColumn;
      If Locate('序号',xh0,[])=False Then
        First;
    end;
  finally
    PostMx.EnableControls;
    View1.EndUpdate ;
  End;

end;

procedure TFrmSample.DnRecBtnClick(Sender: TObject);
var
  vv:Variant;
  Xh,xh0,OLdXH:String;
  Kdx,recNo:Integer;
  Mark:TBookmark ;
Begin
  Kdx:=View1.GetItemIndex('序号');
  If Kdx=-1 Then Exit;
  recNo:=View1.DataController.RecNo;
  If recNo>=View1.DataController.RecordCount Then Exit;
  vv:=View1.DataController.Values[recNo-1,Kdx];
  if VarType(vv) in [varNULL,varEmpty] Then vv:='';
  Xh := Trim(VarAsType(vv,varString));
  if Xh='' then begin
    ShowMessage('没有序号,请先点击排序按钮进行排序!');
    Exit;
  End;
  With PostMx Do begin
    DisableControls ;
    Mark:=GetBookmark;
    xh0:= LeftWith0(StrToIntDef(Xh,recNo)+1,3);
    if Locate('序号',xh0,[])=False Then begin
      ShowMessage(Format('打不到序号[s%],请击排序按钮重新排列!',[xh0]));
      If BookmarkValid(Mark) then GotoBookmark(Mark)
      Else First;
      EnableControls;
      Exit;
    end;
  End;
  OLdXH:='!@#';
  View1.BeginUpdate ;
  try
    With PostMx Do begin
      If Locate('序号',xh,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=OLdXH;
        Post;
      End;
      If Locate('序号',xh0,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=XH;
        Post;
      end;
      If Locate('序号',OldXh,[]) Then begin
        Edit ;
        FieldByName('序号').AsString:=Xh0;
        Post;
      end;
      If State in [dsInsert,dsEdit] then Post ;
      SortByXhColumn;
      If Locate('序号',xh0,[])=False Then
        First;
    end;
  finally
    PostMx.EnableControls;
    View1.EndUpdate ;
  End;
end;

procedure TFrmSample.KhMcBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
Var
  JcOrBH:String;
begin
  JcOrBH:=VariantAsString(DisplayValue);
  If JcOrBH='' Then Exit;
  if FldValueExist('客户表','客户名称',JcOrBH)=False Then begin
    ErrorText:= '客户名称['+JcOrBh+']不存在!';
    Error:=True;
    Exit;
  End;
  WriteClientInfo(PostInfo,JcOrBH);
end;

procedure TFrmSample.GsttBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sGSmc,sGSdh:string;
begin
  sGSmc:=VariantAsString(DisplayValue);
  if sGSmc='' then Exit;
  SampleData(PostInfo,'公司抬头',sGSmc);
  sGSdh:=GetFldValue('公司名称','电话','简称='+addYH(sGSmc)+' Or 英文名称='+addYH(sGSmc));
  SampleData(PostInfo,'联系电话',sGSdh);
end;

end.
