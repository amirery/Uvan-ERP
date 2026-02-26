unit Hjd2Edit_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdt_Frm, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, DB,
  ADODB, ExtCtrls, StdCtrls, Buttons, cxTextEdit, cxMaskEdit, cxButtonEdit,
  cxControls, cxContainer, cxEdit, cxLabel, AutoPnl, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxGraphics, cxCurrencyEdit, TypePublic, AutoGrpBox, Grids, DBGrids,
  CalcUnit, Sign_RSFrame;

type
  TFrmHJD2Edt = class(TFrmBaseEdt)
    Label2: TLabel;
    BoxRQ: TcxDBDateEdit;
    PopupMenu1: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    ScrollBox1: TScrollBox;
    LBLCCWid: TAutoPanel;
    LblCPMC: TLabel;
    LBLCCK: TLabel;
    Label5: TLabel;
    LBLML: TLabel;
    LBLYH: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    BoxCPMC: TcxDBComboBox;
    BoxWid: TcxDBTextEdit;
    boxGao: TcxDBTextEdit;
    BoxML: TcxDBComboBox;
    BoxYHFS: TcxDBComboBox;
    BoxMF: TcxDBComboBox;
    BoxMLPerPrice: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    BoxJWX: TcxDBComboBox;
    BoxPrice: TcxDBCurrencyEdit;
    BoxPeiceNoTax: TcxDBCurrencyEdit;
    BoxYongLiao: TcxDBCurrencyEdit;
    PnlGX: TAutoPanel;
    Label15: TLabel;
    BoxSouLiu: TcxDBCurrencyEdit;
    GroupBox1: TGroupBox;
    Label16: TLabel;
    MLCombox: TcxComboBox;
    Label17: TLabel;
    cxCurrencyEdit1: TcxCurrencyEdit;
    Label3: TLabel;
    boxMLPrice: TcxDBCurrencyEdit;
    CalcUnit1: TCalcUnit;
    BoxLRL: TcxDBCurrencyEdit;
    Label4: TLabel;
    N1: TMenuItem;
    Hj2SetMnu: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure MLComboxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure MLComboxPropertiesCloseUp(Sender: TObject);
    procedure BoxMLPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxMLPropertiesCloseUp(Sender: TObject);
    procedure BoxYHFSPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxYHFSPropertiesCloseUp(Sender: TObject);
    procedure BoxMFPropertiesCloseUp(Sender: TObject);
    procedure BoxMFPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxCPMCPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxCPMCPropertiesCloseUp(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure boxGaoPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxWidPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxJWXPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxYongLiaoPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BoxSouLiuPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBCurrencyEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxDBCurrencyEdit2PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cxCurrencyEdit1PropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure Hj2SetMnuClick(Sender: TObject);
    procedure POPMustInPutPopup(Sender: TObject);
  private
    { Private declarations }
    MxDataHasModi:Boolean;   //明细数据已被修改
    GxList:TStringList;
    curGrpIdx,initX,initY:Integer;
    procedure PnlGXDeleteControls;  //自动删除控件
    procedure AutoCreateControls;  //自动创建控件
    procedure CreateGrpCtrols(GxMC,DjNR,JgBT,sFmt:String;SfTJ:Boolean);   //创建一组控件
    procedure FreshComboxItems(ComBox:TcxComboBox;DjNR,GxMC:string);  //根据定价依赖内容/工序名称 刷新列表项
    procedure MyValidComBox(ComBox:TcxComboBox;sTxt:string);    //自动创建的下拉列表框有效发检查
    procedure ValidLinkMLBox(sTxt:string);     //关联面料下拉列表框
    procedure ValidLinkYHFSBox(sTxt:string);   //关联印花方式下拉列表框
    procedure ValidLinkMFBox(sTxt:string);     //关联门幅下拉列表框
    procedure ValidLinkCPMCBox(sTxt:string);     //关联产品名称下拉列表框

    procedure SaveGxMxData;  //保存工序明细的数据

    procedure CalcYongLiao;  //计算用料  //浴帘用料，经向：高度+20；纬向：宽度+20，可以手工输入  台布用料，经向：高度+15；纬向：宽度+15，可以手工输入
    procedure CalcMLPrice;   //获取标准坯布价格
    procedure CalcMMMLCB;    //计算每米的面料成本
    function GetLRL:Double;   //获取利润率
    function GetCurGXPrice(gxMC:string):double;  //获取工序名称当前的价格
    procedure CalcBJ;  //开始计算报价
  public
    { Public declarations }
  end;

procedure OpenHJD2Edit(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);

var
  FrmHJD2Edt: TFrmHJD2Edt;

implementation

uses
  MyPublic,Sv_Data,Values, Modi_Expfrm, Hjd2Config;

{$R *.dfm}

{ TFrmHJD2Edt }

procedure OpenHJD2Edit(sOpenNO:string; ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit;
       vAllowJLSP:Boolean=False;vAllowZJLSP:Boolean=False);
begin
  FrmHJD2Edt := TFrmHJD2Edt.Create(Application.MainForm);
  FrmHJD2Edt.OpenNo := sOpenNO;
  FrmHJD2Edt.BllState := aBllState;
  FrmHJD2Edt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmHJD2Edt, Application.MainForm);
end;

procedure TFrmHJD2Edt.FormCreate(Sender: TObject);
begin
  inherited;
  GxList:=TStringList.Create;
  MainTbl:='产品核价表';
  DtlTbl :='产品核价表_明细';
  KeyFld :='产品编号';
end;

procedure TFrmHJD2Edt.FormDestroy(Sender: TObject);
begin
  FreeAndNil(GxList);
  inherited;

end;

procedure TFrmHJD2Edt.FreshComboxItems(ComBox:TcxComboBox;DjNR, GxMC: string);  //根据定价依赖内容/工序名称 刷新列表项
begin
  if DjNR='产品名称' then begin
    FreshComboBox(ComBox.Properties.Items,'产品核价表_产品名称','产品名称');
  end else
  if DjNR='面料' then begin
    FreshComboBox(ComBox.Properties.Items,'产品核价表_标准面料价格','面料');
  end else
  if DjNR='印花方式' then begin
    FreshComboBox(ComBox.Properties.Items,'产品核价表_标准面料价格','印花方式');
  end else
  if DjNR='门幅' then begin
    FreshComboBox(ComBox.Properties.Items,'产品核价表_标准面料价格','门幅');
  end else begin
    FreshComboBox(ComBox.Properties.Items,'产品核价表_标准工序价','Key值','工序名称='+AddYH(GxMc));
//    if TblExistFld('产品核价表',DjNR) then begin
//      FreshComboBox(ComBox.Properties.Items,'产品核价表',DjNR);
//    end;
  end;
end;

procedure TFrmHJD2Edt.MLComboxPropertiesCloseUp(Sender: TObject);
var
  ss:string;
begin
  inherited;
  ss:=(Sender as TcxComboBox).Text;
  MyValidComBox(Sender as TcxComboBox,ss);
end;

procedure TFrmHJD2Edt.MLComboxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  ss:string;
begin
  inherited;
  ss:=VariantAsString(DisplayValue);
  MyValidComBox(Sender as TcxComboBox,ss);
  Modi := True;
  MxDataHasModi:=True;   //明细数据已被修改
  CalcBJ;   //开始计算报价 
end;

procedure TFrmHJD2Edt.MyValidComBox(ComBox: TcxComboBox; sTxt: string);
var
  DjNR,gxMC,sName:string;
  vv:Double;
  vTag:Integer;
  Ctl:TComponent;
begin
  sName:=ComBox.Name;
  Delete(sName,1,6);
  vTag:=StrToIntDef(sName,0);

  DjNR:=ComBox.Hint;
  if Assigned(ComBox.Parent)=False then raise Exception.Create(Format('找不到下拉框%s的父控件',[ComBox.Name]));
  if not (ComBox.Parent is TAutoGrpBox) then raise Exception.Create(Format('%s不是一个TAutoGrpBox控件',[ComBox.Parent.Name]));

  gxMC := TAutoGrpBox(ComBox.Parent).Hint;
  if sTxt='' then sTxt:=ComBox.Text;
  vv := GetFldValue('产品核价表_标准工序价','Value值',
            '工序名称='+AddYH(gxMC)+' and Key值='+addYH(sTxt),varDouble);
  sName :=Format('ValueBox%d',[vTag]);
  Ctl := Self.FindComponent(sName);
  if Assigned(Ctl) and (Ctl is TcxCurrencyEdit) then begin
    (Ctl as TcxCurrencyEdit).Value := vv;
    SaveGxMxData;  //保存工序明细的数据
  end;
end;

procedure TFrmHJD2Edt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxCPMC.Properties.Items,'产品核价表_产品名称','产品名称');
  FreshComboBox(BoxML.Properties.Items,'产品核价表_标准面料价格','面料');
  FreshComboBox(BoxYHFS.Properties.Items,'产品核价表_标准面料价格','印花方式');
  FreshComboBox(BoxMF.Properties.Items,'产品核价表_标准面料价格','门幅');

  AutoCreateControls;  //自动创建控件

end;

procedure TFrmHJD2Edt.PnlGXDeleteControls;  //自动删除控件
var
  Jdx:Integer;
begin
  for Jdx := PnlGX.ControlCount-1 downto 0 do begin
    PnlGX.Controls[Jdx].Free;
  end;
  initX:=0;
  initY:=0;
  curGrpIdx:=0;
end;

procedure TFrmHJD2Edt.POPMustInPutPopup(Sender: TObject);
begin
  inherited;
  Hj2SetMnu.Enabled := (Pos(UpperCase('AllowHjd2Config'),UpperCase(PMenu))>0) or IsManager or IsAdmin;
end;

procedure TFrmHJD2Edt.ValidLinkMLBox(sTxt: string);  //关联面料下拉列表框
var
  Jdx:Integer;
  sName:string;
  Cmp:TComponent;
  ComBox:TcxComboBox;
begin
  for Jdx := 0 to GxList.Count - 1 do begin
    sName := Format('ComBox%d',[Jdx+1]);
    Cmp := Self.FindComponent(sName);
    if Assigned(Cmp) and (Cmp is TcxComboBox) then begin
      ComBox := Cmp as TcxComboBox;
      if SameText('面料',ComBox.Hint)=True then begin
        ComBox.Text := sTxt;
        MyValidComBox(ComBox,sTxt);
      end;
    end;
  end;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.ValidLinkYHFSBox(sTxt: string);   //关联印花方式下拉列表框
var
  Jdx:Integer;
  sName:string;
  Cmp:TComponent;
  ComBox:TcxComboBox;
begin
  for Jdx := 0 to GxList.Count - 1 do begin
    sName := Format('ComBox%d',[Jdx+1]);
    Cmp := Self.FindComponent(sName);
    if Assigned(Cmp) and (Cmp is TcxComboBox) then begin
      ComBox := Cmp as TcxComboBox;
      if SameText('印花方式',ComBox.Hint)=True then begin
        ComBox.Text := sTxt;
        MyValidComBox(ComBox,sTxt);
      end;
    end;
  end;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.ValidLinkCPMCBox(sTxt: string);    //关联产品名称下拉列表框
var
  Jdx:Integer;
  sName:string;
  Cmp:TComponent;
  ComBox:TcxComboBox;
begin
  for Jdx := 0 to GxList.Count - 1 do begin
    sName := Format('ComBox%d',[Jdx+1]);
    Cmp := Self.FindComponent(sName);
    if Assigned(Cmp) and (Cmp is TcxComboBox) then begin
      ComBox := Cmp as TcxComboBox;
      if SameText('产品名称',ComBox.Hint) OR SameText('品名',ComBox.Hint) then begin
        ComBox.Text := sTxt;
        MyValidComBox(ComBox,sTxt);
      end;
    end;
  end;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.ValidLinkMFBox(sTxt: string);  //关联门幅下拉列表框
var
  Jdx:Integer;
  sName:string;
  Cmp:TComponent;
  ComBox:TcxComboBox;
begin
  for Jdx := 0 to GxList.Count - 1 do begin
    sName := Format('ComBox%d',[Jdx+1]);
    Cmp := Self.FindComponent(sName);
    if Assigned(Cmp) and (Cmp is TcxComboBox) then begin
      ComBox := Cmp as TcxComboBox;
      if SameText('门幅',ComBox.Hint)=True then begin
        ComBox.Text := sTxt;
        MyValidComBox(ComBox,sTxt);
      end;
    end;
  end;

end;

procedure TFrmHJD2Edt.BoxCPMCPropertiesCloseUp(Sender: TObject);
var
  sTxt:string;
begin
  inherited;
  sTxt := BoxCPMC.Text;
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格

  ValidLinkCPMCBox(sTxt);     //关联产品名称下拉列表框
end;

procedure TFrmHJD2Edt.BoxCPMCPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt:string;
begin
  inherited;
  sTxt := VariantAsString(DisplayValue);
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkCPMCBox(sTxt);     //关联产品名称下拉列表框

end;

procedure TFrmHJD2Edt.boxGaoPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SampleData(cdsMain,'尺寸高',StrtoFloatDef(variantasString(DisplayValue),0));
  CalcYongLiao;   //计算用料
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.BoxJWXPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SampleData(cdsMain,'经纬向',variantasString(DisplayValue));
  CalcYongLiao;   //计算用料
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.BoxMFPropertiesCloseUp(Sender: TObject);
var
  sTxt:string;
begin
  inherited;
  sTxt := BoxMF.Text;
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkMFBox(sTxt);     //关联门幅下拉列表框
end;

procedure TFrmHJD2Edt.BoxMFPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt:string;
begin
  inherited;
  sTxt := VariantAsString(DisplayValue);
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkMFBox(sTxt);     //关联门幅下拉列表框
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.BoxMLPropertiesCloseUp(Sender: TObject);
var
  sTxt:string;
begin
  inherited;
  sTxt := BoxML.Text;
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkMLBox(sTxt);     //关联面料下拉列表框
end;

procedure TFrmHJD2Edt.BoxMLPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt:string;
begin
  inherited;
  sTxt := VariantAsString(DisplayValue);
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkMLBox(sTxt);     //关联面料下拉列表框
end;

procedure TFrmHJD2Edt.BoxSouLiuPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.BoxWidPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SampleData(cdsMain,'尺寸宽',StrtoFloatDef(variantasString(DisplayValue),0));
  CalcYongLiao;   //计算用料
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.BoxYHFSPropertiesCloseUp(Sender: TObject);
var
  sTxt:string;
begin
  inherited;
  sTxt := BoxYHFS.Text;
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkYHFSBox(sTxt);     //关联印花方式下拉列表框
end;

procedure TFrmHJD2Edt.BoxYHFSPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  sTxt:string;
begin
  inherited;
  sTxt := VariantAsString(DisplayValue);
  SampleData(cdsMain,TcxDBComboBox(Sender).DataBinding.DataField,sTxt);
  CalcMLPrice;   //获取标准坯布价格
  ValidLinkYHFSBox(sTxt);     //关联印花方式下拉列表框
end;

procedure TFrmHJD2Edt.BoxYongLiaoPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.CreateGrpCtrols(GxMC, DjNR, JgBT, sFmt: String;SfTJ:Boolean);   //创建一组控件
var
  GrpBox:TAutoGrpBox;
  Lbl1,Lbl2:TLabel;
  ComBox:TcxComboBox;
  ValueBox:TcxCurrencyEdit;
  sKey:string;
  vValue:Double;
begin
  if curGrpIdx=0 then begin   //51
    initX:=4;
    initY:=4;
  end;
  Inc(curGrpIdx);
  //----------------------
  GrpBox:=TAutoGrpBox.Create(Self);
  GrpBox.Name := Format('GrpBox%d',[curGrpIdx]);
  GrpBox.Parent := PnlGx;
  GrpBox.Hint := GxMC;
  GrpBox.Caption := Format('%s (%s)',[JgBT,GxMC]);
  GrpBox.Visible := True;
  GrpBox.Left:=initX;
  GrpBox.Top :=initY;
  GrpBox.Height := 51;
  GrpBox.Width := BoxCPMC.Left + BoxCPMC.Width + 4;
  GrpBox.Tag := StrToInt(IIF(SfTJ,'1','-1'));
  if SfTJ=True then begin  //如果该数据是统计项
    GrpBox.Font.Color := clBlue;
  end;
  //---------------------
  Lbl1:=TLabel.Create(Self);
  Lbl1.Parent := GrpBox;
  Lbl1.Name := Format('LabelA%d',[curGrpIdx]);
  Lbl1.Caption := Format('%s:',[DjNR]);
  Lbl1.AutoSize := False;
  Lbl1.Alignment := taRightJustify;
  Lbl1.Left := LBLML.Left-4;
  Lbl1.Width := LBLML.Width;
  Lbl1.Top  := 23;
  Lbl1.Visible := True;
  Lbl1.Hint := GxMC;
  Lbl1.Tag := StrToInt(IIF(SfTJ,'1','-1'));
  if SfTJ=True then begin  //如果该数据是统计项
    Lbl1.Font.Color := clBlue;
  end;
  //----------------------
  ComBox := TcxComboBox.Create(Self);
  ComBox.Name := Format('ComBox%d',[curGrpIdx]);
  ComBox.Parent := GrpBox;
  ComBox.Left := BoxML.Left-4;
  ComBox.Width := BoxML.Width;
  ComBox.Top  := 20;
  ComBox.Text := '';
  ComBox.Visible := True;
  ComBox.Hint := DjNR;
  ComBox.Tag := StrToInt(IIF(SfTJ,'1','-1'));
  FreshComboxItems(ComBox,DjNR,GxMC);  //根据定价依赖内容/工序名称 刷新列表项
  ComBox.Properties.OnValidate := MLComboxPropertiesValidate;
  ComBox.Properties.OnCloseUp  := MLComboxPropertiesCloseUp;
  //刷新下拉项
  //---------------------
  Lbl2:=TLabel.Create(Self);
  Lbl2.Parent := GrpBox;
  Lbl2.Name := Format('LabelB%d',[curGrpIdx]);
  Lbl2.Caption := Format('%s:',[JgBT]);
  Lbl2.AutoSize := False;
  Lbl2.Top  := 23;
  Lbl2.Alignment := taRightJustify;
  Lbl2.Left := LBLYH.Left-4;
  Lbl2.Width := LBLYH.Width;
  Lbl2.Visible := True;
  Lbl2.Hint := GxMC;
  Lbl2.Tag := StrToInt(IIF(SfTJ,'1','-1'));
  if SfTJ=True then begin  //如果该数据是统计项
    Lbl2.Font.Color := clBlue;
  end;
  //----------------------
  ValueBox := TcxCurrencyEdit.Create(Self);
  ValueBox.Name := Format('ValueBox%d',[curGrpIdx]);
  ValueBox.Parent := GrpBox;
  ValueBox.Left := BoxYHFS.Left-4;
  ValueBox.Width := BoxYHFS.Width;
  ValueBox.Top  := 20;
  ValueBox.Value := 0;
  ValueBox.Properties.DisplayFormat := sFmt;
  ValueBox.Visible := True;
  ValueBox.Hint := GxMC;
  ValueBox.Tag := StrToInt(IIF(SfTJ,'1','-1'));

  if cdsDtl.Active then begin
    if cdsDtl.Locate('工序名称',GxMC,[])=True then Begin
      sKey := GetSS(cdsDtl,'Key值');
      vValue := GetFF(cdsDtl,'Value值');
      ComBox.Text := sKey;
      ValueBox.Value := vValue;
    End;
  end;

  //--以下处理下次的位置--------------------
  if (curGrpIdx mod 2)=1 then begin
    initX := LBLCCK.Left - 7 ;
  end else begin
    initY := initY + GrpBox.Height + 4;
    initX := 4;
  end;
  //-------------
//  PnlGX.Height := initY + 51 + 30;
end;

procedure TFrmHJD2Edt.cxCurrencyEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  MxDataHasModi := True;
  SaveGxMxData;  //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.cxDBCurrencyEdit1PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.cxDBCurrencyEdit2PropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
end;

procedure TFrmHJD2Edt.AutoCreateControls;  //自动创建控件
var
  QryGX,QryMxGX:TADOQuery;
  misGxMC:string;
  GxMC,DjNR,JgBT,sFmt:string;  //工序名称,定价内容,价格标题,值显示格式
  SfTJ:Boolean;  //是否统计
begin
  if PnlGX.ControlCount>0 then PnlGXDeleteControls;  //自动删除控件
  QryGX   :=CreateAdoQ();
  QryMxGX :=CreateAdoQ();
  try
    LockWindowUpdate(Self.Handle);
    QryGX.SQL.Add('Select * From 产品核价表_标准工序 ');
    QryGX.SQL.Add('Where ISNULL(禁用,0)=0 ');
//    QryGX.SQL.Add('  And ISNULL(是否统计,0)=1 ');
    QryGX.SQL.Add('Order By 工序序号 ');
    QryMxGX.SQL.ADD('Select DISTINCT 工序名称 from 产品核价表_明细 ');
    QryMxGX.SQL.ADD('Where 产品编号='+AddYH(OpenNo));
    QryMxGX.SQL.ADD('  and not 工序名称 in (Select 工序名称 From 产品核价表_标准工序 ');
    QryMxGX.SQL.ADD('      Where ISNULL(禁用,0)=0) ');    //  And ISNULL(是否统计,0)=1
    QryGX.Open;
    //----------以下代码用于处理产品历史数据中已经遗失的工序
    QryMxGX.Open;
    if QryMxGX.RecordCount>0 then begin
      QryMxGX.First;
      while not QryMxGX.Eof do begin
        misGxMC := GetSS(QryMxGX,'工序名称');  //遗失的工序名称
        QryGX.Append;
        SampleData(QryGX,'工序序号',leftWith0(QryGX.RecordCount+1,2));
        SampleData(QryGX,'工序名称',misGxMC);
        SampleData(QryGX,'定价依赖内容','面料');
        SampleData(QryGX,'价格显示标题',misGxMC+'价');
        SampleData(QryGX,'值类型','数字值');
        SampleData(QryGX,'值显示格式',',0.00');
        if QryGX.State in [dsInsert,dsEdit] then QryGX.Post;
        QryMxGX.Next;
      end;
    end;
    QryMxGX.Close;

    PnlGX.Height := ((QryGX.RecordCount div 2)+1) * (51+10);  //算面板的高度

    //------End----以上代码用于处理产品历史数据中已经遗失的工序
    QryGX.First;
    while not QryGX.Eof do begin
      GxMC:=GetSS(QryGX,'工序名称');
      DjNR:=GetSS(QryGX,'定价依赖内容');
      JgBT:=GetSS(QryGX,'价格显示标题');
      sFmt:=GetSS(QryGX,'值显示格式');
      SfTJ:=GetBB(QryGX,'是否统计');
      //-----开始创建控件
      GxList.Add(GxMC);
      CreateGrpCtrols(GxMC,DjNR,JgBT,sFmt,SfTJ);   //创建一组控件
      //-----end--------
      QryGX.Next;
    end;
    QryGX.Close;
  finally
    LockWindowUpdate(0);
    QryGX.Free;
    QryMxGX.Free;
  end;

end;

procedure TFrmHJD2Edt.SaveBtnClick(Sender: TObject);
begin
  SaveGxMxData;     //保存工序明细的数据
  CalcBJ;   //开始计算报价
  inherited;
end;

procedure TFrmHJD2Edt.SaveGxMxData;     //保存工序明细的数据
var     //产品编号,序号,工序序号,工序名称,Key值,Value值
  Jdx:Integer;
  gxMC,sKey,sValueKey:string;
  vVle,ttlValue,YL,QXmmJ:Double;
  sBoxName,sEdtName:string;
  Cmp1,Cmp2:TComponent;
  ComBox:TcxComboBox;
  LblA,LblB:TLabel;
  EdtBox:TcxCurrencyEdit;
begin
  if OpenNo='' then raise Exception.Create('OpenNo为空,禁用保存数据!');
  if cdsDtl.Active=False then raise Exception.Create('cdsDtl数据集没有打开!!');

  DSQL.Clear;
  DSQL.Add('Delete From 产品核价表_明细 ');
  DSQL.Add('Where not (ISNULL(工序名称,SPACE(0)) in (Select 工序名称 FROM 产品核价表_标准工序)) ');
  DSQL.Add('  And 产品编号=' + ADDYH(OpenNo) );
  RunSQL(DSQL.Text);

  ttlValue := 0;
  for Jdx := 0 to GxList.Count - 1 do begin
    sBoxName := Format('ComBox%d',[Jdx+1]);
    sEdtName := Format('ValueBox%d',[Jdx+1]);
    Cmp1 := Self.FindComponent(sBoxName);
    Cmp2 := Self.FindComponent(sEdtName);
    if not (Assigned(Cmp1) and Assigned(Cmp2)) then raise Exception.Create(Format('找不到控件[%s/%s]!',[sBoxName,sEdtName]));
    ComBox := Cmp1 as TcxComboBox;
    EdtBox := Cmp2 as TcxCurrencyEdit;
    LblA := Self.FindComponent(Format('LabelA%d',[Jdx+1])) as TLabel;
    LblB := Self.FindComponent(Format('LabelB%d',[Jdx+1])) as TLabel;
    gxMC := EdtBox.Hint;  //工序名称
    sKey := ComBox.Text;
    vVle := EdtBox.Value;
    if EdtBox.Tag>0 then begin   //Tag=-1代表不统计,1代表统计
      ttlValue:=ttlValue+vVle;  //计算工序合计
    end;
    if cdsDtl.Locate('工序名称',gxMc,[])=False then begin
      cdsDtl.Append;
    end else begin
      cdsDtl.Edit;
    end;
    SampleData(cdsDtl,'产品编号',OpenNo);
    SampleData(cdsDtl,'工序名称',gxMC);
    SampleData(cdsDtl,'序号',leftWith0(Jdx+1,2));
    SampleData(cdsDtl,'工序序号',leftWith0(Jdx+1,2));
    SampleData(cdsDtl,'Key值',sKey);
    SampleData(cdsDtl,'Value值',vVle);
    SampleData(cdsDtl,'Key标题',StringReplace(LblA.Caption,':','',[]));
    SampleData(cdsDtl,'Value标题',StringReplace(LblB.Caption,':','',[]));
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;

    sValueKey := StringReplace(LblB.Caption,':','',[]);
    if cdsMain.FindField(sValueKey)<>nil then begin
      SampleData(cdsMain,sValueKey,vVle);      //向主表写入诸如“利润率”等字段的值 
    end;
  end;
  //工序成本=各项工序成本之和+(用料*铅线每米价)
  YL := GetFF(cdsMain,'用料');
  QXmmJ := GetCurGXPrice('铅线每米价');
  ttlValue := ttlValue + (YL * QXmmJ);    //项工序成本之和+(用料*铅线每米价)

  SampleData(cdsMain,'工序成本',ttlValue);

  if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  MxDataHasModi := False;
end;

procedure TFrmHJD2Edt.CalcYongLiao;   //计算用料
//浴帘用料，经向：高度+20；纬向：宽度+20，可以手工输入  台布用料，经向：高度+15；纬向：宽度+15，可以手工输入
var
  sJWX:string;
  vYongLiao:Double;
begin
  sJWX := GetSS(cdsMain,'经纬向');
  if SameText('经向',sJWx)=True then begin
    vYongLiao := GetFF(cdsMain,'尺寸高')+20;    //高度+20
  end Else begin
    vYongLiao := GetFF(cdsMain,'尺寸宽')+20;   // 宽度+20，
  end;
  SampleData(cdsMain,'用料',vYongLiao/100,2);    //厘米换算成米
end;

procedure TFrmHJD2Edt.cdsMainNewRecord(DataSet: TDataSet);
begin
  inherited;
  SampleData(cdsMain,'缩率',12);      //默认缩率 12%
  SampleData(cdsMain,'经纬向','经向');      //默认经纬向:经向
end;

procedure TFrmHJD2Edt.CalcBJ;   //开始计算报价
var
  List:TStrings;
  sObj,sKey, CalcExp:String;
  Idx:Integer;
  sValue:Double;
begin
  If MxDataHasModi then SaveGxMxData ;   //明细数据已被修改

  if GetFF(cdsMain,'坯布价格')=0 then begin
    CalcMLPrice;   //获取标准坯布价格
  end;

  List:=TStringList.Create;
  try
    FreshCalcObjtoList(MainTbl,List);  //刷新计算公式列表
    for Idx := 0 to List.Count - 1 do begin
      sObj:=List.Strings[Idx];
      sKey := Format('%s-%s公式',[MainTbl,sObj]);
      CalcExp := Get_Prop(sKey,'');
      if Trim(CalcExp)='' then Continue;
      CalcUnit1.MainData := cdsMain;
      CalcUnit1.DetailData := nil;
      CalcUnit1.CalcStr := CalcExp; 

//      CalcUnit1.CalcStr := CalcUnit1.PrepareCalcStrFldValue(CalcExp,0);  //处理计算公式中的真实字段的值
      sValue := StrToFloatDef(CalcUnit1.CalcValue,0);
      SampleData(cdsMain,sObj,sValue,2);
    end;
    if (cdsMain.FindField('汇率')<>nil) then Begin
      if GetFF(cdsMain,'汇率')=1 then begin
        BoxPrice.Properties.DisplayFormat := 'RMB 0.00';
      end;
    End;
    if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
  finally
    List.Free;
  end;
end;

procedure TFrmHJD2Edt.CalcMLPrice;   //获取标准坯布价格   //产品名称,面料,印花方式,门幅,坯布价格
var
  CPMC,ML,YHFS,MF:string;
  MlPrice:Double;
  Qry:TADOQuery;
begin
  CPMC := GetSS(cdsMain,'产品名称');
  ML   := GetSS(cdsMain,'面料');
  YHFS := GetSS(cdsMain,'印花方式');
  MF   := GetSS(cdsMain,'门幅');
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('Select 产品名称,面料,印花方式,门幅,价格 From 产品核价表_标准面料价格 ');
    Qry.SQL.Add('Where 产品名称='+ADDYH(CPMC));
    Qry.SQL.Add('  And 面料='+ADDYH(ML));
    Qry.SQL.Add('  And 印花方式='+ADDYH(YHFS));
    Qry.SQL.Add('  And 门幅='+ADDYH(MF));
    Qry.Open;
    MlPrice := GetFF(Qry,'价格');
    if (Qry.RecordCount=0) and (CPMC<>'') and (ML<>'') and (YHFS<>'') and (MF<>'') then begin
      MessageWarning(Format('面料【%s/%s/%s/%s】在面料价格库中没有定义【面料每米价】！,报价会不准确！',
             [CPMC,ML,YHFS,MF]));
    end else
    if (MlPrice=0) and (CPMC<>'') and (ML<>'') and (YHFS<>'') and (MF<>'')  then begin
      MessageWarning(Format('面料【%s/%s/%s/%s】每米价格为零！,报价会不准确！',
             [CPMC,ML,YHFS,MF]));
    end;
    SampleData(cdsMain,'坯布价格',MlPrice);
    CalcMMMLCB;    //计算每米的面料成本
  finally
    Qry.Free;
  end;
end;

procedure TFrmHJD2Edt.CalcMMMLCB;    //计算每米的面料成本
//每米的面料成本=坯布价格*(1+缩率)
//布的成本=用料*每米成本
var
  MLCB,YLMLCB:Double;  //缩率
  mmCalcExp,BdCBCalcExp:string;
begin
  CalcYongLiao;   //计算用料

  mmCalcExp := GetCalcExpression(MainTbl,'每米的面料成本');
  BdCBCalcExp := GetCalcExpression(MainTbl,'布的成本');
  if mmCalcExp='' then begin
    mmCalcExp := '[坯布价格]*(100+[缩率])/100';
    SaveCalcExpression(MainTbl,'每米的面料成本',mmCalcExp);
  end;
  if BdCBCalcExp='' then begin
    BdCBCalcExp := '[每米的面料成本]*[用料]';
    SaveCalcExpression(MainTbl,'布的成本',BdCBCalcExp);
  end;
  if GetFF(cdsMain,'缩率')=0 then SampleData(cdsMain,'缩率',12);

  MLCB:= GetCalcValue(cdsMain,mmCalcExp);
  SampleData(cdsMain,'每米的面料成本',MLCB);

  YLMLCB := GetCalcValue(cdsMain,BdCBCalcExp);
  SampleData(cdsMain,'布的成本',YLMLCB,2);
end;

function TFrmHJD2Edt.GetCurGXPrice(gxMC: string): double;  //获取工序名称当前的价格
var
  LrlGxMC,sEdtName:string;
  Jdx:Integer;
  Cmp2:TComponent;
  EdtBox:TcxCurrencyEdit;
  vVle:Double;
begin
  Result := 0;
  LrlGxMC := GetFldValue('产品核价表_标准工序','工序名称','价格显示标题='+ADDYH(gxMC));
  if LrlGxMC='' then raise Exception.Create(Format('找不到工序[%s]的配置!',[gxMC]));
  
  for Jdx := 0 to GxList.Count - 1 do begin
    sEdtName := Format('ValueBox%d',[Jdx+1]);
    Cmp2 := Self.FindComponent(sEdtName);
    if Assigned(Cmp2)=False then raise Exception.Create(Format('找不到控件[%s]!',[sEdtName]));
    EdtBox := Cmp2 as TcxCurrencyEdit;
    if SameText(LrlGxMC,EdtBox.Hint)=True then begin
      vVle := EdtBox.Value;
      Result:=vVle;
      Break;
    end;
  end;
end;

function TFrmHJD2Edt.GetLRL:Double;   //获取利润率
var
  LrlGxMC,sEdtName:string;
  Jdx:Integer;
  Cmp2:TComponent;
  EdtBox:TcxCurrencyEdit;
  vVle:Double;
begin
  Result := 25;   //默认返回 25%
  LrlGxMC := GetFldValue('产品核价表_标准工序','工序名称','价格显示标题='+ADDYH('利润率'));
  for Jdx := 0 to GxList.Count - 1 do begin
    sEdtName := Format('ValueBox%d',[Jdx+1]);
    Cmp2 := Self.FindComponent(sEdtName);
    if Assigned(Cmp2)=False then raise Exception.Create(Format('找不到控件[%s]!',[sEdtName]));
    EdtBox := Cmp2 as TcxCurrencyEdit;
    if SameText(LrlGxMC,EdtBox.Hint)=True then begin
      vVle := EdtBox.Value;
      Result:=vVle;
      Break;
    end;
  end;
end;

procedure TFrmHJD2Edt.Hj2SetMnuClick(Sender: TObject);
begin
  inherited;
  OpenHjd2Config;
end;

end.
