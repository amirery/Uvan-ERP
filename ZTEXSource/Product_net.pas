unit Product_net;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, ComCtrls, ToolWin, ImgList, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxImage,
  Menus, cxContainer, cxDBEdit, StdCtrls, Buttons, AutoPnl, cxPC, cxDropDownEdit,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxTextEdit, cxMaskEdit;

type
  TFrmProductNet = class(TFrmBase)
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
    Splitter1: TSplitter;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    View1NetBH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1CPDESP: TcxGridDBColumn;
    View1Spec: TcxGridDBColumn;
    View1Color: TcxGridDBColumn;
    View1Pic: TcxGridDBColumn;
    View1Pic1: TcxGridDBColumn;
    View1Pic2: TcxGridDBColumn;
    View1Pic3: TcxGridDBColumn;
    View1Pic4: TcxGridDBColumn;
    View1KCSL: TcxGridDBColumn;
    CPLBBox: TcxComboBox;
    Label1: TLabel;
    SeeBtn: TToolButton;
    cxImage1: TcxImage;
    View1HXZWMC: TcxGridDBColumn;
    View1CPSXFL: TcxGridDBColumn;
    View1XBMF: TcxGridDBColumn;
    View1HXCX: TcxGridDBColumn;
    View1XBMS: TcxGridDBColumn;
    View1JYSJ: TcxGridDBColumn;
    View1DJZL: TcxGridDBColumn;
    View1TMALL: TcxGridDBColumn;
    View1JD: TcxGridDBColumn;
    View1A1688: TcxGridDBColumn;
    View1FXJ: TcxGridDBColumn;
    View1TAOBAO: TcxGridDBColumn;
    View1CBJ: TcxGridDBColumn;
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
    procedure SeeBtnClick(Sender: TObject);
    procedure cxImage1DblClick(Sender: TObject);
  private
    { Private declarations }
    FisSelMode:Boolean;

    FoldPicNo:string;
    FDisRun:Boolean;
    procedure OpenData;  //打开数据
    procedure SetisSelMode(const Value:Boolean);
    procedure OpenPicData();
    procedure UpdateHxDataFromSrv(HxBH:string);  //从服务器更新花型数据至主表
    procedure ReFreshCurData;  //重新刷新数据
  public
    { Public declarations }
    ForceCate:string;  //强制筛选的大类
    MultiSel:Boolean;   //是否允许多选
    rsValue:string;   //返回值
    property isSelMode:Boolean read FisSelMode write SetisSelMode;
  end;

var
  FrmProductNet: TFrmProductNet;

function SelNetProduct(aForceCate:string='';aMultiSel:Boolean=False):string;  //选择网购产品编号

implementation

uses Sv_Data, Grid_Style, Values, Product_Net_Edt, MyPublic, View_Pic, cxLookAndFeelPainters;

{$R *.dfm}

function SelNetProduct(aForceCate:string='';aMultiSel:Boolean=False):string;  //选择网购产品编号
begin
  Result := '';
  with TFrmProductNet.Create(Application) do begin
    ForceCate := aForceCate;
    MultiSel := aMultiSel;
    isSelMode := True;
    if ShowModal=mrOk then begin
      Result := rsValue;
    end;
    Free;
  end;
end;

{ TFrmProductHXPIC }

procedure TFrmProductNet.CancelBtnClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmProductNet.cdsMainAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if FDisRun then Exit;
  OpenPicData();
end;

procedure TFrmProductNet.ClearGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.ClearGridStyle(View1);
end;

procedure TFrmProductNet.cxDBImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic((Sender as TcxDBImage).Picture);
end;

procedure TFrmProductNet.cxImage1DblClick(Sender: TObject);
begin
  inherited;
  ViewPic(cxImage1.Picture);
end;

procedure TFrmProductNet.DelBtnClick(Sender: TObject);
var
  HxBH:string;
  Qry:TADOQuery;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  if MessageYesCancel('您确实想删除当前记录吗?')<>mrYes then Exit;
  HxBH := GetSS(cdsMain,'网购产品编号');
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Delete From 产品表网购表 ');
    Qry.SQL.Add('Where 网购产品编号=' + AddYH(HxBH));
    Qry.ExecSQL;
    View1.Controller.DeleteSelection;
    MessageInformation('删除成功!');
  finally
    Qry.Free;
  end;   
end;

procedure TFrmProductNet.UpdateHxDataFromSrv(HxBH: string); //从服务器更新花型数据至主表
begin
  
end;

procedure TFrmProductNet.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmProductNet.FormDestroy(Sender: TObject);
begin
  SetINI(Self.ClassName,'cxGrid1Width',IntToStr(cxGrid1.Width),'');
  if not isSelMode then
    Grid_Style.SaveGridStyle(View1);
  inherited;
end;

procedure TFrmProductNet.FormShow(Sender: TObject);
var
  sWid:string;
begin
  inherited;
  sWid := GetINI(Self.ClassName,'cxGrid1Width','');
  if StrToIntDef(sWid,0)>0 then begin
    cxGrid1.Width := StrToIntDef(sWid,100);
  end;
end;

procedure TFrmProductNet.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmProductNet.NewBtnClick(Sender: TObject);
var
  HxBh:string;
begin
  inherited;
  HxBh := '';
  if OpenProductNetEdt(HxBh)=True then begin
    ReFreshCurData;  //重新刷新数据
  end;
end;

procedure TFrmProductNet.EdtBtnClick(Sender: TObject);
var
  HxBh:string;
begin
  inherited;
  HxBh := GetSS(cdsMain,'网购产品编号');
  if OpenProductNetEdt(HxBh)=True then begin
    ReFreshCurData;  //重新刷新数据
  end;
end;

procedure TFrmProductNet.OkBtnClick(Sender: TObject);
var
  Kdx,Idx:Integer;
  Cpbhs,Cpbh:string;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageWarning('请先选择需要选择的记录');
    Exit;
  end;
  if MultiSel=False then begin
    rsValue := GetSS(cdsMain,'网购产品编号');
  end else begin
    Kdx := View1.GetItemIndex('网购产品编号');
    Cpbhs := '';
    if Kdx<>-1 then begin
      with View1 do begin
        For Idx:=0 To Controller.SelectedRowCount-1 Do begin
          Cpbh := VarToStrDef(Controller.SelectedRows[Idx].Values[Kdx],'');
          if Cpbh='' then Continue;
          if Cpbhs<>'' then Cpbhs := Cpbhs +',';
          Cpbhs := Cpbhs + AddYH(Cpbh);
        end;
      end;
      if Cpbhs='' then Cpbhs := ' '''' ' ;
    end;
    Cpbhs := '('+ Cpbhs +')';
    rsValue := Cpbhs ;
  end;
  ModalResult := mrOk;
end;

procedure TFrmProductNet.OpenData;  //打开数据
begin
  FDisRun := True;
  Grid_Style.LoadGridStyle(View1);
  View1.OptionsSelection.MultiSelect := MultiSel;
  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Clear;
  cdsMain.SQL.Add('Select * From 产品表网购表');
  if SameText('全部',CPLBBox.Text)=False then begin
    cdsMain.SQL.Add('Where 产品类别='+ AddYH(CPLBBox.Text));
  end;
  cdsMain.SQL.Add('Order By 网购产品编号 Desc ');
  cdsMain.Open;
  OpenPicData();
  FDisRun := False;
end;

procedure TFrmProductNet.OpenPicData();
var
  picFile:string;
begin
  if cdsMain.Active=False then Exit;
  picFile :=Trim(GetSS(cdsMain,'产品图片'));
  if picFile='' then begin
    picFile :=Trim(GetSS(cdsMain,'产品细节图片1'));
  end;
  if picFile='' then begin
    picFile :=Trim(GetSS(cdsMain,'产品细节图片2'));
  end;
  if picFile='' then begin
    picFile :=Trim(GetSS(cdsMain,'产品细节图片3'));
  end;
  if picFile='' then begin
    picFile :=Trim(GetSS(cdsMain,'产品细节图片4'));
  end;
  ShowHttpPic(picFile,cxImage1);   //从HTTP网站上获取并下载图片并显示
end;

procedure TFrmProductNet.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  OpenData;  //打开数据
end;

procedure TFrmProductNet.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmProductNet.ReFreshCurData;
var
  curBh,tranSQL:string;
  Qry:TADOQuery;
begin
  if cdsMain.Active=False then Exit;
  curBh := GetSS(cdsMain,'网购产品编号');
  tranSQL := '网购产品编号='+addYH(curBh);
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := cdsMain.SQL.Text;
    ReplaceSQLSet(Qry,tranSQL);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,cdsMain);
    end;
    OpenPicData();
  finally
    Qry.Free;
  end;   
end;

procedure TFrmProductNet.SaveGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmProductNet.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmProductNet.SetisSelMode(const Value: Boolean);
begin
  NewBtn.Visible := not Value;
  EdtBtn.Visible := not Value;
  DelBtn.Visible := not Value;
  ToolButton1.Visible := not Value;
  ToolButton2.Visible := not Value;
  ToolButton3.Visible := not Value;
  ToolButton4.Visible := not Value;

  OkBtn.Visible := Value;
  CancelBtn.Visible := Value;
  ToolButton5.Visible := Value;
  ToolButton6.Visible := Value;

  if FisSelMode=Value then Exit;
  FisSelMode := Value;

end;

procedure TFrmProductNet.View1DblClick(Sender: TObject);
begin
  inherited;
  if not isSelMode then begin
    EdtBtn.Click;
  end else begin
    OkBtn.Click;
  end;
end;

procedure TFrmProductNet.View1CustomDrawIndicatorCell(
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
