unit YFzk_Mxz;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxGraphics, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxButtonEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxContainer, cxMaskEdit, cxDropDownEdit, Buttons, StdCtrls, AutoPnl,
  cxGridCustomPopupMenu, cxGridPopupMenu, ADODB, Menus, ImgList, cxDBEdit,
  TypePublic, Printers, cxGridExportLink;

type
  TFrmYfzkMxz = class(TFrmBase)
    OpenTimer: TTimer;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    cxMenu1: TcxGridPopupMenu;
    PnlTop: TAutoPanel;
    PnlHdr: TAutoPanel;
    Bevel1: TBevel;
    LblGsYH: TLabel;
    Label2: TLabel;
    SeeBtn: TSpeedButton;
    BtnPrint: TSpeedButton;
    ExitBtn: TSpeedButton;
    Label1: TLabel;
    BoxYea: TcxComboBox;
    BoxMon: TcxComboBox;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    BoxGCJC: TcxButtonEdit;
    View1GCJC: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1DDH: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1PS: TcxGridDBColumn;
    View1RKSL: TcxGridDBColumn;
    View1MC: TcxGridDBColumn;
    View1HSDJ: TcxGridDBColumn;
    View1YFJE: TcxGridDBColumn;
    View1YIFJE: TcxGridDBColumn;
    View1YE: TcxGridDBColumn;
    View1MEMO: TcxGridDBColumn;
    View1YKFP: TcxGridDBColumn;
    View1WKPYE: TcxGridDBColumn;
    View1LX: TcxGridDBColumn;
    View1LY: TcxGridDBColumn;
    View1DJH: TcxGridDBColumn;
    View1MXH: TcxGridDBColumn;
    View1DZBZ: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    autodzmnu: TMenuItem;
    custdzmnu: TMenuItem;
    N3: TMenuItem;
    noDzMnu: TMenuItem;
    N5: TMenuItem;
    othdzMnu: TMenuItem;
    Mnu01: TMenuItem;
    ImageList1: TImageList;
    BtmPnl: TAutoPanel;
    LblCount: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    BoxRKSL: TcxCurrencyEdit;
    BoxYFJE: TcxCurrencyEdit;
    BoxYFJE2: TcxCurrencyEdit;
    BoxYKFP: TcxCurrencyEdit;
    N1: TMenuItem;
    E1: TMenuItem;
    View1MF: TcxGridDBColumn;
    procedure ExitBtnClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure Mnu01Click(Sender: TObject);
    procedure autodzmnuClick(Sender: TObject);
    procedure custdzmnuClick(Sender: TObject);
    procedure noDzMnuClick(Sender: TObject);
    procedure View1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure View1SelectionChanged(Sender: TcxCustomGridTableView);
    procedure BtnPrintClick(Sender: TObject);
    procedure E1Click(Sender: TObject);
  private
    { Private declarations }
    FLastBzh:string;
    DzBzList:TStringList;
    procedure OpenData;
    procedure FreshGSItems;   //刷新公司条目
    procedure FreshMonBox;    //刷新年度条目
    procedure FreshDzBZList;  //刷新对账标识列表
    procedure CreateImgList;  //创建图标
    procedure CreateSubMenu;  //创建对账标识子菜单
    procedure CalcSelSumValue;  //计算选择行的合计数
  public
    { Public declarations }
    DefaYeaMon,DefaJC:string;
  end;

var
  FrmYfzkMxz: TFrmYfzkMxz;

procedure OpenYfzkMXZ(YeaMon,Gcjc:string); //打开工厂的应付账款明细账

implementation

uses Sv_Data, MyPublic, Values, Show_Error, RKD_Edit, FKRec_Edit, DsetOpr, FPKPEdt, QtYFRecEdt, PrintGrid;

{$R *.dfm}

const
  DzBzColor: Array[0..9] Of TColor = (clOlive, clTeal,clSilver,clLime,clYellow,clRed,clFuchsia,clAqua,clSkyBlue,clBlue); //数据按钮权限

procedure OpenYfzkMXZ(YeaMon,Gcjc:string); //打开工厂的应付账款明细账
begin
  FrmYfzkMxz:=TFrmYfzkMxz.Create(Application);
  FrmYfzkMxz.DefaYeaMon := YeaMon;
  FrmYfzkMxz.DefaJC := Gcjc ;
  ShowMdiForm(FrmYfzkMxz);
end;

procedure TFrmYfzkMxz.autodzmnuClick(Sender: TObject);
var
  Idx:Integer;
  Bzh,tmp:string;
  Ly,Djh,Mxh:String;
begin
  inherited;
  for Idx := 0 to 999 do begin
    tmp := LeftWith0(Idx,4);
    if DzBzList.IndexOf(tmp)=-1 then begin
      Bzh := tmp;
      Break;
    end;
  end;
  if Bzh='' then Exit;
  DSQL.Clear;
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    View1.Controller.FocusedRow:=View1.Controller.SelectedRows[Idx];
    DSetOpr.SampleData(cdsMain,'对账标识',Bzh);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Ly := GetSS(cdsMain,'来源');
    Djh := GetSS(cdsMain,'单据号');
    Mxh := GetSS(cdsMain,'明细号');
    If (SameText('入库',Ly))=True then begin
      DSQL.Add('Update 入库单明细 ');
      DSQL.Add('  Set 对账标识='+addYH(Bzh) );
      DSQL.Add('Where 入库单号='+addYH(Djh) );
      DSQL.Add('  and 序号='+addYH(Mxh) );
      DSQL.Add(';');
    end;

  end;
  if DzBzList.IndexOf(Bzh)=-1 then DzBzList.Add(Bzh);
  RunSQL(DSQL);
end;

//procedure TFrmYfzkMxz.autodzmnuClick(Sender: TObject);
//var
//  Idx:Integer;
//  Bzh,tmp:string;
//  Ly,Djh,Mxh,Tbl:String;
//begin
//  inherited;
//  for Idx := 0 to 999 do begin
//    tmp := LeftWith0(Idx,4);
//    if DzBzList.IndexOf(tmp)=-1 then begin
//      Bzh := tmp;
//      Break;
//    end;
//  end;
//  if Bzh='' then Exit;
//  DSQL.Clear;
//  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
//    if View1.DataController.FocusSelectedRow(Idx)=True then begin
//      DSetOpr.SampleData(cdsMain,'对账标识',Bzh);
//      if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
//      Ly := GetSS(cdsMain,'来源');
//      Djh := GetSS(cdsMain,'单据号');
//      Mxh := GetSS(cdsMain,'明细号');
//      If (SameText('入库',Ly))=True then begin
//        DSQL.Add('Update 入库单明细 ');
//        DSQL.Add('  Set 对账标识='+addYH(Bzh) );
//        DSQL.Add('Where 入库单号='+addYH(Djh) );
//        DSQL.Add('  and 序号='+addYH(Mxh) );
//        DSQL.Add(';');
//      end;
//    end;
//  end;
//  if DzBzList.IndexOf(Bzh)=-1 then DzBzList.Add(Bzh);
//  RunSQL(DSQL);
//end;

procedure TFrmYfzkMxz.CreateImgList;  //创建图标
var
  Bmp1,Bmp2:TBitmap;
  Idx:Integer;
begin
  ImageList1.Clear;
  for Idx := Low(DzBzColor) to High(DzBzColor) do begin
    Bmp1 := TBitmap.Create;
    Bmp2 := TBitmap.Create;
    try
      Bmp1.Canvas.Brush.Color := DzBzColor[Idx];
      Bmp2.Canvas.Brush.Color := clBlack;
      Bmp1.Width := 16;
      Bmp1.Height := 16 ;
      Bmp2.Width := 16;
      Bmp2.Height := 16 ;
      ImageList1.Add(Bmp1,Bmp2);
    finally
      Bmp1.Free;
      Bmp2.Free;
    end;
  end;
end;

procedure TFrmYfzkMxz.CreateSubMenu;   //创建对账标识子菜单
var
  Idx:Integer;
  Bzh:string;
  Mnu:TMenuItem;
  BzList:TStringList;
begin
  othdzMnu.Clear;
  BzList := TStringList.Create;
  try
    BzList.Assign(DzBzList);
    for Idx := BzList.Count - 1 to High(DzBzColor) do begin
      BzList.Add(LeftWith0(Idx,4));
    end;
    for Idx := 0 to BzList.Count - 1 do begin
      Bzh := BzList.Strings[Idx];
      Mnu := TMenuItem.Create(othdzMnu);
      try
        with Mnu do begin
          Caption := Format('[%s]',[Bzh]);
          Hint := Bzh;
          Visible := True;
          ImageIndex := Idx;
          OnClick := Mnu01Click;
        end;
        othdzMnu.SubMenuImages := ImageList1;
        othdzMnu.Add(Mnu);
      finally
//        Mnu.Free;
      end;
    end;
  finally
    BzList.Free;
  end;
end;

procedure TFrmYfzkMxz.custdzmnuClick(Sender: TObject);
var
  Idx:Integer;
  Bzh,tmp:string;
  Ly,Djh,Mxh:String;
begin
  inherited;
  Bzh := FLastBzh;
  if Bzh='' then begin
    for Idx := 0 to 999 do begin
      tmp := LeftWith0(Idx,4);
      if DzBzList.IndexOf(tmp)=-1 then begin
        Bzh := tmp;
        Break;
      end;
    end;
  end;
  if InputQuery('对账标识','请输入对账标识',Bzh)=False then Exit;
  if Bzh='' then Exit;
  FLastBzh := Bzh;
  DSQL.Clear;
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    View1.Controller.FocusedRow:=View1.Controller.SelectedRows[Idx];
    DSetOpr.SampleData(cdsMain,'对账标识',Bzh);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Ly := GetSS(cdsMain,'来源');
    Djh := GetSS(cdsMain,'单据号');
    Mxh := GetSS(cdsMain,'明细号');
    If (SameText('入库',Ly))=True then begin
      DSQL.Add('Update 入库单明细 ');
      DSQL.Add('  Set 对账标识='+addYH(Bzh) );
      DSQL.Add('Where 入库单号='+addYH(Djh) );
      DSQL.Add('  and 序号='+addYH(Mxh) );
      DSQL.Add(';');
    end;
  end;
  if DzBzList.IndexOf(Bzh)=-1 then DzBzList.Add(Bzh);
  RunSQL(DSQL);
end;

procedure TFrmYfzkMxz.E1Click(Sender: TObject);
var
  Dlg:TSaveDialog;
begin
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter:='Excel文件(*.XLS)|*.xls';
    Dlg.FilterIndex := 0;
    if Dlg.Execute then begin
      ExportGridToExcel(Dlg.FileName,cxGrid1,True,True);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TFrmYfzkMxz.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmYfzkMxz.FormCreate(Sender: TObject);
begin
  DzBzList := TStringList.Create;
  inherited;
end;

procedure TFrmYfzkMxz.FormDestroy(Sender: TObject);
begin
  DzBzList.Free;
  inherited;
end;

procedure TFrmYfzkMxz.FreshDzBZList;  //刷新对账标识列表
var
  Bzh:string;
begin
  if cdsMain.Active=False then Exit;
  try
    cdsMain.DisableControls;
    DzBzList.Clear;
    cdsMain.First;
    while not cdsMain.Eof do begin
      Bzh := GetSS(cdsMain,'对账标识');
      if Bzh<>'' then begin
        if DzBzList.IndexOf(Bzh)=-1 then begin
          DzBzList.Add(Bzh);
          DzBzList.Sort;
        end;
      end;
      cdsMain.Next;
    end;
    cdsMain.First;
  finally
    cdsMain.EnableControls;
  end;
  CreateSubMenu;   //创建对账标识子菜单
end;

procedure TFrmYfzkMxz.FreshGSItems;
begin
  BoxGCJC.Text := '';
end;

procedure TFrmYfzkMxz.FreshMonBox;
var
  Yea,Idx:Integer;
  sYea:string;
begin
  BoxYea.Properties.Items.Clear;
  Yea := Year(Date);
  For Idx := Yea-5 to Yea+5 do begin
    sYea := LeftWith0(Idx,4)+'年';
    BoxYea.Properties.Items.Add(sYea);
  end;
  sYea := FormatDateTime('yyyy',Date)+'年';
  Idx := BoxYea.Properties.Items.IndexOf(sYea);
  BoxYea.ItemIndex := Idx;
  BoxYea.Text := sYea;
  BoxMon.Text := FormatDateTime('mm',Date)+'月';
end;

procedure TFrmYfzkMxz.Mnu01Click(Sender: TObject);
var
  Idx:Integer;
  Bzh:string;
  Ly,Djh,Mxh:String;
begin
  inherited;
  Bzh := (Sender as TMenuItem).Hint;
  if Bzh='' then Exit;
  DSQL.Clear;
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    View1.Controller.FocusedRow:=View1.Controller.SelectedRows[Idx];
    DSetOpr.SampleData(cdsMain,'对账标识',Bzh);
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Ly := GetSS(cdsMain,'来源');
    Djh := GetSS(cdsMain,'单据号');
    Mxh := GetSS(cdsMain,'明细号');
    If (SameText('入库',Ly))=True then begin
      DSQL.Add('Update 入库单明细 ');
      DSQL.Add('  Set 对账标识='+addYH(Bzh) );
      DSQL.Add('Where 入库单号='+addYH(Djh) );
      DSQL.Add('  and 序号='+addYH(Mxh) );
      DSQL.Add(';');
    end;
  end;
  RunSQL(DSQL);
end;

procedure TFrmYfzkMxz.noDzMnuClick(Sender: TObject);
var
  Idx:Integer;
  Ly,Djh,Mxh:String;
begin
  inherited;
  if MessageYesCancel('确定要取消对账标识吗?')<>mrYes then Exit;
  DSQL.Clear;
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    View1.Controller.FocusedRow:=View1.Controller.SelectedRows[Idx];
    DSetOpr.SampleData(cdsMain,'对账标识','');
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
    Ly := GetSS(cdsMain,'来源');
    Djh := GetSS(cdsMain,'单据号');
    Mxh := GetSS(cdsMain,'明细号');
    If (SameText('入库',Ly))=True then begin
      DSQL.Add('Update 入库单明细 ');
      DSQL.Add('  Set 对账标识='+addYH('') );
      DSQL.Add('Where 入库单号='+addYH(Djh) );
      DSQL.Add('  and 序号='+addYH(Mxh) );
      DSQL.Add(';');
    end;
  end;
  RunSQL(DSQL);
end;

procedure TFrmYfzkMxz.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled := False;
  CreateImgList;  //创建图标
  FreshGSItems;
  FreshMonBox;
  if DefaYeaMon<>'' then begin
    BoxYea.Text := Copy(DefaYeaMon,1,4)+'年';
    if Copy(DefaYeaMon,5,2)<>'' then
      BoxMon.Text := Copy(DefaYeaMon,5,2)+'月';
  end;
  if DefaJC<>'' then BoxGCJC.Text := DefaJC;
  OpenData;
  CalcSelSumValue;  //计算选择行的合计数
end;

procedure TFrmYfzkMxz.SeeBtnClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmYfzkMxz.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  KdxDzBZ,Idx:Integer;
  Bzh:string;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  KdxDzBZ := View1.GetItemIndex('对账标识');
  if KdxDzBZ=-1 then Exit;
  Bzh := VarToStrDef(AViewInfo.GridRecord.Values[KdxDzBZ],'');
  Idx := DzBzList.IndexOf(Bzh);
  if Idx in [Low(DzBzColor)..High(DzBzColor)] then begin
    ACanvas.Brush.Color := DzBzColor[Idx];
  end;
end;

procedure TFrmYfzkMxz.View1DblClick(Sender: TObject);
var
  LY,DJH:string;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  LY := GetSS(cdsMain,'来源');
  DJH := GetSS(cdsMain,'单据号');
  if SameText('入库',LY)=True then begin
    OpenRkd(DJH,nil,btReadOnly);
  end else
  if SameText('付款',LY)=True then begin
    OpenFKRecEdit(DJH,nil,btReadOnly);
  end else
  if SameText('开票',LY)=True then begin
    OpenFPKPEdt(DJH,nil,btReadOnly);
  end  else
  if SameText('其他',LY)=True then begin
    OpenFrmQtyfRecEdt(DJH,nil,btReadOnly);
  end;
end;

procedure TFrmYfzkMxz.View1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Assigned(View1.PopupMenu) then begin
    View1.PopupMenu := nil;
    cxGrid1.PopupMenu := nil;
    cxMenu1.Grid := cxGrid1;
  end else begin
    View1.PopupMenu := PopupMenu1;
    cxGrid1.PopupMenu := PopupMenu1;
  end;
end;

procedure TFrmYfzkMxz.View1SelectionChanged(Sender: TcxCustomGridTableView);
begin
  inherited;
  CalcSelSumValue;  //计算选择行的合计数
end;

procedure TFrmYfzkMxz.OpenData;
var
  GcJC,YeaMon:String;
begin
  GcJC := BoxGCJC.Text;
  YeaMon := Copy(BoxYea.Text,1,4)+ Copy(BoxMon.Text,1,2);

  ShowError(GcJC='','请输入工厂简称');
  ShowError(YeaMon='','请输入会计年月');

   AddPrnTask('应付帐款明细查询公司名称',PGSJC);

  if cdsMain.Active then cdsMain.Close;
  if SameText('益泰翔',PGSJC)=True then Begin
    cdsMain.SQL.Clear;
    cdsMain.SQL.Add('dbo.应付帐款明细查询 '+ AddYH(GCJC)+','+addYH(YeaMon) );
  End else begin
    cdsMain.SQL.Clear;
    cdsMain.SQL.Add('dbo.应付帐款明细查询 '+ AddYH(GCJC)+','+addYH(YeaMon) );
  end;
  try
    View1.BeginUpdate;
    try
      cdsMain.Open;
      FreshDzBZList;  //刷新对账标识列表
    except
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError();
    end;
  finally
    View1.EndUpdate;
  end;
end;

procedure TFrmYfzkMxz.BtnPrintClick(Sender: TObject);
var
  subttl:string;
begin
  inherited;
  subttl := Format('供应商：%s，%s%s',[BoxGCJC.Text,BoxYea.Text,BoxMon.Text]);
  PrintGridView(View1,nil,'应付账款明细账',subttl,poLandscape);
end;

procedure TFrmYfzkMxz.CalcSelSumValue;  //计算选择行的合计数
var
  Idx:Integer;
  Kdx1,Kdx2,Kdx3,Kdx4:Integer;
  Sum1,Sum2,Sum3,Sum4:Double;
begin
  LblCount.Caption := FormatFloat('当前选择共 0 行,合计:',View1.Controller.SelectedRowCount);
  Kdx1 := View1.GetItemIndex('入库数量');
  Kdx2 := View1.GetItemIndex('应付金额');
  Kdx3 := View1.GetItemIndex('已付金额');
  Kdx4 := View1.GetItemIndex('已开发票');
  Sum1 := 0;
  Sum2 := 0;
  Sum3 := 0;
  Sum4 := 0;
  for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
    Sum1 := Sum1 + ToF(View1.Controller.SelectedRows[Idx].Values[Kdx1]);
    Sum2 := Sum2 + ToF(View1.Controller.SelectedRows[Idx].Values[Kdx2]);
    Sum3 := Sum3 + ToF(View1.Controller.SelectedRows[Idx].Values[Kdx3]);
    Sum4 := Sum4 + ToF(View1.Controller.SelectedRows[Idx].Values[Kdx4]);
  end;
  BoxRKSL.Value := Sum1;
  BoxYFJE.Value := Sum2;
  BoxYFJE2.Value := Sum3;
  BoxYKFP.Value := Sum4;
end;

end.
