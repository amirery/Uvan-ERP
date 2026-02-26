unit Product_HXPIC;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, ComCtrls, ToolWin, ImgList, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxImage,
  Menus, cxContainer, cxDBEdit, StdCtrls, Buttons, AutoPnl, cxPC, cxDropDownEdit,
  cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TFrmProductHXPIC = class(TFrmBase)
    Imgs: TImageList;
    ToolBar1: TToolBar;
    NewBtn: TToolButton;
    EdtBtn: TToolButton;
    DelBtn: TToolButton;
    ToolButton2: TToolButton;
    ExitBtn: TToolButton;
    ToolButton1: TToolButton;
    OkBtn: TToolButton;
    CancelBtn: TToolButton;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    View1HXBH: TcxGridDBColumn;
    View1HXZWMC: TcxGridDBColumn;
    View1HXYWMC: TcxGridDBColumn;
    OpenTimer: TTimer;
    GridSaveMenu: TPopupMenu;
    SaveGridStyleMnu: TMenuItem;
    LoadGridStyleMnu: TMenuItem;
    GridSplitN1: TMenuItem;
    ReCreateStyleMnu: TMenuItem;
    ClearGridStyleMnu: TMenuItem;
    cxPage2: TcxPageControl;
    cxTabPic: TcxTabSheet;
    ScrollBox1: TScrollBox;
    cdsPic: TADOQuery;
    dsPic: TDataSource;
    cxDBImage1: TcxDBImage;
    Splitter1: TSplitter;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    View1LX: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1HXLX: TcxGridDBColumn;
    View1YHFS: TcxGridDBColumn;
    View1YFGC: TcxGridDBColumn;
    View1JWX: TcxGridDBColumn;
    View1KBCC: TcxGridDBColumn;
    View1KPYS: TcxGridDBColumn;
    View1SFKB: TcxGridDBColumn;
    View1KPSJ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    PrnBtn: TToolButton;
    ToolButton9: TToolButton;
    View1ID: TcxGridDBColumn;
    MsgPnl: TAutoPanel;
    procedure ExitBtnClick(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SaveGridStyleMnuClick(Sender: TObject);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure ClearGridStyleMnuClick(Sender: TObject);
    procedure cdsMainAfterScroll(DataSet: TDataSet);
    procedure NewBtnClick(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure View1CustomDrawIndicatorCell(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxCustomGridIndicatorItemViewInfo;
      var ADone: Boolean);
    procedure PrnBtnClick(Sender: TObject);
  private
    { Private declarations }
    FisSelMode:Boolean;

    FoldPicNo:string;
    FDisRun:Boolean;
    procedure SetisSelMode(const Value:Boolean);
    procedure OpenPicData(OpenNo:string='';ForceOpen:Boolean=False);
    procedure UpdateHxDataFromSrv(HxBH:string);  //从服务器更新花型数据至主表
  public
    { Public declarations }
    ForceCate:string;  //强制筛选的大类
    property isSelMode:Boolean read FisSelMode write SetisSelMode;
  end;

var
  FrmProductHXPIC: TFrmProductHXPIC;

function SelHxPic(aForceCate:string=''):string;  //选择花型图片编号
procedure GetHXPicToDataSet(WrtSet:TDataSet;WrtFld,HxBH:string);    //写入花型图片

implementation

uses Sv_Data, Grid_Style, Values, Product_HXPIC_Edt, MyPublic, View_Pic, cxLookAndFeelPainters, PreviewForm;

{$R *.dfm}

function SelHxPic(aForceCate:string=''):string;  //选择花型图片编号
begin
  Result := '';
  with TFrmProductHXPIC.Create(Application) do begin
    ForceCate := aForceCate;
    isSelMode := True;
    if ShowModal=mrOk then begin
      Result := GetSS(cdsMain,'花型编号');
    end;
    Free;
  end;
end;

procedure GetHXPicToDataSet(WrtSet:TDataSet;WrtFld,HxBH:string);    //写入花型图片
var
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT 花型编号,花型图片 FROM 产品表花型图片库 ');
    Qry.SQL.Add('WHERE 花型编号='+addYH(HxBH));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      SampleData(WrtSet,WrtFld,Qry,'花型图片');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

{ TFrmProductHXPIC }

procedure TFrmProductHXPIC.CancelBtnClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmProductHXPIC.cdsMainAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if FDisRun then Exit;
  OpenPicData(GetSS(cdsMain,'花型编号'));
end;

procedure TFrmProductHXPIC.ClearGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.ClearGridStyle(View1);
end;

procedure TFrmProductHXPIC.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmProductHXPIC.DelBtnClick(Sender: TObject);
var
  HxBH:string;
  Qry:TADOQuery;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  if MessageYesCancel('您确实想删除当前记录吗?')<>mrYes then Exit;
  HxBH := GetSS(cdsMain,'花型编号');
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Delete From 产品表花型图片库 ');
    Qry.SQL.Add('Where 花型编号=' + AddYH(HxBH));
    Qry.ExecSQL;
    View1.Controller.DeleteSelection;
    MessageInformation('删除成功!');
  finally
    Qry.Free;
  end;   
end;

procedure TFrmProductHXPIC.UpdateHxDataFromSrv(HxBH: string); //从服务器更新花型数据至主表
var
  Qry:TADOQuery;
begin
  //更新主表数据
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Add('Select 类型,花型编号,花型中文名称,花型英文名称,花型类型,印花方式,印花工厂,经纬向,开版尺寸,开版颜色,是否开版,开版时间,ID From 产品表花型图片库 ');
  Qry.SQL.Add('Where 花型编号='+addYH(HxBh));
  try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if SameText(HxBh,GetSS(cdsMain,'花型编号'))=False then begin
        if cdsMain.Locate('花型编号',HxBh,[])=False then begin
          cdsMain.Append;
        end;
      end;
      CopyRecord(Qry,cdsMain);
      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    end;
    Qry.Close;
    OpenPicData(HxBH,True);  //同时打开图片数据
  finally
    Qry.Free;
  end;
end;

procedure TFrmProductHXPIC.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmProductHXPIC.FormDestroy(Sender: TObject);
begin
  SetINI(Self.ClassName,'cxGrid1Width',IntToStr(cxGrid1.Width),'');
  if not isSelMode then
    Grid_Style.SaveGridStyle(View1);
  inherited;
end;

procedure TFrmProductHXPIC.FormShow(Sender: TObject);
var
  sWid:string;
begin
  inherited;
  sWid := GetINI(Self.ClassName,'cxGrid1Width','');
  if StrToIntDef(sWid,0)>0 then begin
    cxGrid1.Width := StrToIntDef(sWid,100);
  end;
end;

procedure TFrmProductHXPIC.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmProductHXPIC.NewBtnClick(Sender: TObject);
var
  HxBh:string;
begin
  inherited;
  HxBh := '';
  if OpenHxPicEdt(HxBh)=True then begin
    FDisRun := True;
    UpdateHxDataFromSrv(HxBH); //从服务器更新花型数据至主表
    FDisRun := False;
  end;
end;

procedure TFrmProductHXPIC.EdtBtnClick(Sender: TObject);
var
  HxBh:string;
begin
  inherited;
  HxBh := GetSS(cdsMain,'花型编号');
  if OpenHxPicEdt(HxBh)=True then begin
    FDisRun := True;
    UpdateHxDataFromSrv(HxBH); //从服务器更新花型数据至主表
    FDisRun := False;
  end;
end;

procedure TFrmProductHXPIC.OkBtnClick(Sender: TObject);
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageWarning('请先选择需要选择的记录');
    Exit;
  end;
  ModalResult := mrOk;
end;

procedure TFrmProductHXPIC.OpenPicData(OpenNo: string;ForceOpen:Boolean);
var
  Fld:string;
begin
  if ForceOpen=False then begin
    if FDisRun then Exit;
  end;
  if OpenNo='' then begin
    if cdsMain.Active then begin
      OpenNo := GetSS(cdsMain,'花型编号');
    end;
  end;
  if (ForceOpen=False) and (FoldPicNo=OpenNo) and cdsPic.Active then Exit;
  try
    if cdsPic.Active then cdsPic.Close;
    cdsPic.SQL.Clear;
    cdsPic.SQL.Add('Select 花型图片,产品图1,产品图2,彩卡图 From 产品表花型图片库 ');
    cdsPic.SQL.Add('Where 花型编号 = '+ addYH(OpenNo));
    cdsPic.Open;
    FoldPicNo := OpenNo;

    if cdsPic.FieldByName('花型图片').IsNull=False then begin
      Fld := '花型图片';
    end else
    if cdsPic.FieldByName('产品图1').IsNull=False then begin
      Fld := '产品图1';
    end else
    if cdsPic.FieldByName('产品图2').IsNull=False then begin
      Fld := '产品图2';
    end else
    if cdsPic.FieldByName('彩卡图').IsNull=False then begin
      Fld := '彩卡图';
    end else begin
      Fld :='花型图片';
    end;
    cxDBImage1.DataBinding.DataField := Fld;
    cxPage2.Pages[0].Caption := cxDBImage1.DataBinding.DataField;

    if Assigned(cxDBImage1.Picture) then begin
      cxDBImage1.Properties.Stretch :=
        (cxDBImage1.Picture.Width > cxDBImage1.Width) or
        (cxDBImage1.Picture.Height > cxDBImage1.Height);
    end;
  except
    ShowADOCError();
  end;
end;

procedure TFrmProductHXPIC.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  try
    OpenTimer.Enabled := False;
    MsgPnl.ShowPnlCenter;
    FDisRun := True;
    Grid_Style.LoadGridStyle(View1);
    if cdsMain.Active then cdsMain.Close;
    cdsMain.SQL.Clear;
    cdsMain.SQL.Add('Select 类型,花型编号,花型中文名称,花型英文名称,花型类型,印花方式,印花工厂,经纬向,开版尺寸,开版颜色,是否开版,开版时间,ID From 产品表花型图片库');
    cdsMain.SQL.Add('Order By 花型编号 ');
    cdsMain.Open;
    FDisRun := False;
    OpenPicData(GetSS(cdsMain,'花型编号'));
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmProductHXPIC.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmProductHXPIC.SaveGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmProductHXPIC.SetisSelMode(const Value: Boolean);
begin
//  NewBtn.Visible := not Value;
  EdtBtn.Visible := not Value;
  DelBtn.Visible := not Value;
  PrnBtn.Visible := not Value;
  OkBtn.Visible := Value;
  CancelBtn.Visible := Value;

  if FisSelMode=Value then Exit;
  FisSelMode := Value;

end;

procedure TFrmProductHXPIC.PrnBtnClick(Sender: TObject);
Var
  MainTbl, KeyFld,vGsMc, vCap, VMail, DDH,sID: String;
  Idx,Kdx:Integer;
Begin
  if View1.DataController.RowCount>30 then begin
    if MessageYesCancel(Format('当前表格有 %d 个花型,图片太多了,'+#13+'下载图片打印可能会花很多时间',[View1.DataController.RowCount]))<>MrYes then exit;
  end;

  MsgPnl.ShowPnlCenter;
  try
    MainTbl:='产品表花型图片库';
    if TblExistFld(MainTbl,'打印')=False then begin
      RunSQL('ALTER TABLE '+MainTbl+' ADD 打印 Bit null ');
    end;

    RunSQL('UPDATE '+MainTbl+' SET 打印=0 ');

    Kdx := View1.GetItemIndex('ID');
    if Kdx=-1 then raise Exception.Create('错误:未发现ID列!');
    DSQL.Clear;
    for Idx := 0 to View1.DataController.RowCount-1 do begin
      sID := VariantAsString(View1.DataController.GridView.ViewData.Records[Idx].Values[Kdx]);
      DSQL.Add('UPDATE '+MainTbl+' SET 打印=1 Where ID='+sID);
    end;
    if DSQL.Count=0 then raise Exception.Create('错误:无可打印数据!');
    RunSQL(DSQL);

    AddPrnTask(MainTbl,MainTbl);
    vMail := '';
    vCap := GetRptList(MainTbl,MainTbl);
    ViewReport(Self, vCap, vCap, vMail, MainTbl, KeyFld, DDH,True);
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmProductHXPIC.View1DblClick(Sender: TObject);
begin
  inherited;
  if not isSelMode then begin
    EdtBtn.Click;
  end else begin
    OkBtn.Click;
  end;
end;

procedure TFrmProductHXPIC.View1CustomDrawIndicatorCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxCustomGridIndicatorItemViewInfo; var ADone: Boolean);
var
  AIndicatorViewInfo: TcxGridIndicatorRowItemViewInfo;
  ATextRect: TRect;
  AStyle: TcxStyle;
begin
  if not (AViewInfo is TcxGridIndicatorRowItemViewInfo) then
    Exit;
  ATextRect := AViewInfo.ContentBounds;
  AIndicatorViewInfo := AViewInfo as TcxGridIndicatorRowItemViewInfo;
  InflateRect(ATextRect, -2, -1);
  if AIndicatorViewInfo.GridRecord.Selected then
    AStyle := SvData.styleSelected
  else
    AStyle := SvData.styleNormal;
  Sender.LookAndFeelPainter.DrawHeader(ACanvas, AViewInfo.ContentBounds,
    ATextRect, [], cxBordersAll, cxbsNormal, taCenter, vaCenter,
    False, False, IntToStr(AIndicatorViewInfo.GridRecord.Index + 1),
    AStyle.Font, AStyle.TextColor, AStyle.Color);
  ADone := True;
end;

end.
