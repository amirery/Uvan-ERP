unit Sel_DDH;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, DB, ADODB, AutoPnl, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, StdCtrls, cxContainer,
  cxTextEdit, Math, Buttons;

type
  TFrmSelDDH = class(TFrmBase)
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    pnlTop: TAutoPanel;
    PnlBottom: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1DDH: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KHDDH: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1GCJQ: TcxGridDBColumn;
    View1CQ: TcxGridDBColumn;
    View1CZR: TcxGridDBColumn;
    View1FacOK: TcxGridDBColumn;
    View1isEnd: TcxGridDBColumn;
    Label1: TLabel;
    lblTxt: TLabel;
    Label2: TLabel;
    boxPg: TcxTextEdit;
    Label3: TLabel;
    BtnOK: TButton;
    BtnExit: TButton;
    BtnSee: TButton;
    Label4: TLabel;
    BoxAllPG: TcxTextEdit;
    OpenTimer: TTimer;
    View1ID: TcxGridDBColumn;
    SeeBox: TcxTextEdit;
    SeeBtn: TSpeedButton;
    chkMultisel: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure BtnSeeClick(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure Label2Click(Sender: TObject);
    procedure Label3Click(Sender: TObject);
    procedure boxPgPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnExitClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure boxPgEnter(Sender: TObject);
    procedure boxPgExit(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure SeeBoxEnter(Sender: TObject);
    procedure SeeBoxExit(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure SeeBoxKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure chkMultiselClick(Sender: TObject);
  private
    { Private declarations }
    FDisKey:Boolean;
    FLikeDDH:string;
    FLastCond:string;  //上次的搜索条件
    procedure SetLikeDDH(const Value:string);
    procedure OpenDataToPage(PageNo:string); //打开数据至指定页
    procedure FreshTotalPageNum(PerPgLines:Integer;sCond:string);   //刷新总页数显示
  public
    { Public declarations }
    MultiSel:Boolean;   //是否允许多选
    reDDHs:string;    //返回的已选择的订单号
    RetuFLD:string;    //返回的字段
    OnlyCPKS:Boolean;  //是否仅显示只包含"产品款式"
    property LikeDDH:string read FLikeDDH write SetLikeDDH;    //当前正在搜索的订单号部分文字
  end;

var
  FrmSelDDH: TFrmSelDDH;

function SelDDH(vMultiSel:Boolean;vretuFld:string='订单号';vOnlyCPKS:Boolean=False):string; overload;
function SelDDH(vLikeDDH:string;vretuFld:string='订单号'):string; overload;
function SelDDH(WrtSet:TDataSet;vretuFld:string='订单号'):string; overload;
function GetRealDDH(DDH:string):string;  //获取真正的订单号

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function SelDDH(vMultiSel:Boolean;vretuFld:string='订单号';vOnlyCPKS:Boolean=False):string; overload;
begin
  FrmSelDDH := TFrmSelDDH.Create(Application.MainForm);
  FrmSelDDH.MultiSel := vMultiSel;
  FrmSelDDH.RetuFLD := vretuFld;
  FrmSelDDH.OnlyCPKS := vOnlyCPKS;
  FrmSelDDH.chkMultisel.Checked:=vMultiSel;
  if FrmSelDDH.ShowModal=mrOK then begin
    Result := FrmSelDDH.reDDHs;
  end;
  FreeAndNil(FrmSelDDH);
end;

function SelDDH(vLikeDDH:string;vretuFld:string='订单号'):string;
begin
  FrmSelDDH := TFrmSelDDH.Create(Application.MainForm);
  FrmSelDDH.LikeDDH := vLikeDDH;
  if FrmSelDDH.ShowModal=mrOK then begin
    Result := FrmSelDDH.reDDHs;
  end;
  FreeAndNil(FrmSelDDH);
end;

function SelDDH(WrtSet:TDataSet;vretuFld:string='订单号'):string;
var
  DDH:string;
  Qry:TADOQuery;
begin
  DDH := SelDDH(False,vretuFld);
  Result := DDH;
  if DDH='' then Exit;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * From 订单号表 Where 订单号='+AddYH(DDH);
    Qry.Open;
    if Qry.RecordCount>0 then begin
      CopyRecord(Qry,WrtSet,'ID,UUID');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSelDDH.boxPgEnter(Sender: TObject);
begin
  inherited;
  FDisKey := True;
end;

procedure TFrmSelDDH.boxPgExit(Sender: TObject);
begin
  inherited;
  FDisKey := False;
end;

procedure TFrmSelDDH.boxPgPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  toPage:string;
  vtoPage,allPage:Integer;
begin
  inherited;
  toPage := VariantAsString(DisplayValue);
  vtoPage := StrToIntDef(toPage,0);
  allPage := StrToIntDef(BoxAllPG.Text,0);
  if vtoPage<=0 then begin
    Abort;
    Exit;
  end;
  if vtoPage>allPage then begin
    Abort;
    Exit;
  end;

  toPage := IntToStr(vtoPage);
  boxPg.Text := toPage;
  OpenDataToPage(toPage);    //打开数据至指定页

end;

procedure TFrmSelDDH.BtnExitClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmSelDDH.BtnOKClick(Sender: TObject);
var
  Idx,Kdx:Integer;
  sStr:string;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  if RetuFLD='' then RetuFLD:='订单号';

  if MultiSel=False then begin
    reDDHs := GetSS(cdsMain,RetuFLD);
  end else begin
    Kdx := View1.GetItemIndex(RetuFLD);
    if Kdx=-1 then begin
      MessageError(Format('错误：未发现数据列"%s"',[RetuFLD]));
      Exit;
    end;
    reDDHs:='';
    for Idx := 0 to View1.Controller.SelectedRowCount - 1 do begin
      sStr := VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
      if reDDHs<>'' then reDDHs := reDDHs+',';
      reDDHs := reDDHs + sStr;
    end;
  end;
  ModalResult := mrOk;
end;

procedure TFrmSelDDH.BtnSeeClick(Sender: TObject);
begin
  inherited;
  OpenDataToPage('');
end;

procedure TFrmSelDDH.chkMultiselClick(Sender: TObject);
begin
  inherited;
  MultiSel:=chkMultisel.Checked;
  View1.OptionsSelection.MultiSelect:=MultiSel;
end;

procedure TFrmSelDDH.FormCreate(Sender: TObject);
begin
  inherited;
  Width := Round(Screen.Width*3/4);
  Height := Round(Screen.Height*3/4);
end;

procedure TFrmSelDDH.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  ss:Char;
begin
  inherited;
  if FDisKey=True then begin
    if Key=VK_RETURN then begin
      Keybd_event(VK_TAB, 0, 0, 0);
    end;
  end else begin
    case Key of
      VK_ESCAPE: begin
          LikeDDH := '';
          OpenDataToPage('1');
        end;
      VK_BACK: begin
          if Length(LikeDDH)>0 then begin
            LikeDDH := Copy(LikeDDH,1,Length(LikeDDH)-1);
          end;
          OpenDataToPage('1');
        end;
      VK_F4: begin
        CopyTo(cdsMain.SQL.Text);
        MessageInformation(cdsMain.SQL.Text);
      end;
      else begin
        if (Key in [Word('0')..Word('9')]) or
           (Key in [Word('a')..Word('z')]) or
           (Key in [Word('A')..Word('Z')]) or
           (Key=Word('-')) then begin
           ss:= Chr(Key) ;
           LikeDDH := LikeDDH + ss;
           OpenDataToPage('1');
        end;
      end;
    end;
  end;
end;

procedure TFrmSelDDH.FreshTotalPageNum(PerPgLines: Integer; sCond: string);  //刷新总页数显示
var
  sSQL:string;
  Qry:TADOQuery;
  recCnt,Pages:Integer;
begin
  if FLastCond=sCond then Exit;
  if PerPgLines<=0 then PerPgLines:=30;
  
  FLastCond:=sCond;  //上次的搜索条件
  sSQL := 'Select Count(ID) as rowCnt FROM 订单号表 Where %s ';
  sSQL := format(sSQL,[sCond]);
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := sSQL;
    Qry.Open;
    recCnt := Qry.FieldByName('rowCnt').AsInteger;
    Pages := Ceil(recCnt/PerPgLines);   //根据总记录数计算总页数
    BoxAllPG.Text := IntToStr(Pages);
  finally
    Qry.Free;
  end;
end;

procedure TFrmSelDDH.Label2Click(Sender: TObject);
var
  toPage:string;
  vtoPage:Integer;
begin
  inherited;
  toPage := boxPg.Text;
  vtoPage := StrToIntDef(toPage,1);
  if vtoPage<=1 then Exit;
  vtoPage := vtoPage - 1;
  toPage := IntToStr(vtoPage);
  boxPg.Text := toPage;
  OpenDataToPage(toPage);    //打开数据至指定页
end;

procedure TFrmSelDDH.Label3Click(Sender: TObject);
var
  toPage:string;
  vtoPage:Integer;
begin
  inherited;
  toPage := boxPg.Text;
  vtoPage := StrToIntDef(toPage,1);
  if vtoPage>=StrToIntDef(BoxAllPG.Text,0) then Exit;
  vtoPage := vtoPage + 1;
  toPage := IntToStr(vtoPage);
  boxPg.Text := toPage;
  OpenDataToPage(toPage);    //打开数据至指定页
end;

procedure TFrmSelDDH.OpenDataToPage(PageNo: string);  //打开数据至指定页
var
  sSQL,sCond,OrdFld,DDH:string;
  ttlCnt,bgnPos,pgLines,vPageNo:Integer;
  Idx:Integer;
begin
  pgLines := 30;     //定位每页显示的行数
  if PageNo='' then PageNo := boxPg.Text;
  vPageNo := StrToIntDef(PageNo,0);
  if vPageNo<=0 then vPageNo := 1 ;
  boxPg.Text := IntToStr(vPageNo);

  ttlCnt := vPageNo * pgLines;
  bgnPos := (vPageNo-1) * pgLines;

  OrdFld := 'CONVERT(varchar(4),日期,112) DESC,订单号 DESC';  //排序字段

  sCond := '(1=1)';
  if LikeDDH<>'' then begin
    SetStrToList(LikeDDH,EList,',');
    sCond:='';
    for Idx:= 0 to EList.Count-1 do begin
      DDH:=EList.Strings[Idx];
      if sCond>'' then sCond:=sCond+' OR ';
      sCond:=sCond+'订单号 Like '+AddYH('%'+DDH+'%');
    end;
    if sCond>'' then begin
      sCond := '('+sCond + ')';
    end;
  end;
  if OnlyCPKS=True then begin
    sCond:=sCond+' AND 产品款式>SPACE(0)';
  end;
  sSQL := 'Select ID,订单号,日期,客户订单号,客户简称,产品名称,工厂交期,船期,操作人,工厂已完成,完成 '+ #13 +
          'FROM 订单号表  '+#13+
          'WHERE Id In '+#13+
          ' (Select ID FROM '+#13+
          '	  (Select Top %d ID FROM 订单号表 Where %s Order By %s) Tbl '+#13+
          '	Where NOT ID IN '+#13+
          '	  (Select Top %d ID FROM 订单号表 Where %s Order By %s)) '+#13+
          ' AND %s '+#13+
          ' Order By %s ';

  sSQL := Format(sSQL,[ttlCnt,sCond,OrdFld,bgnPos,sCond,OrdFld,sCond,OrdFld]);
  if (cdsMain.SQL.Text=sSQL) and cdsMain.Active then Exit;

  FreshTotalPageNum(pgLines,sCond);  //刷新总页数显示

  if cdsMain.Active then cdsMain.Close;
  cdsMain.SQL.Text := sSQL;
  try
//    CopyTo(sSQL);
    cdsMain.Open;
  except on E: Exception do
    begin
      CopyTo(cdsMain.SQL.Text);
      ShowADOCError(e.Message);
    end;
  end;

end;

procedure TFrmSelDDH.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  Self.ActiveControl := cxGrid1;
  OpenTimer.Enabled := False;
  View1.OptionsSelection.MultiSelect := MultiSel;
  BtnSee.Click;
end;

procedure TFrmSelDDH.SeeBoxEnter(Sender: TObject);
begin
  inherited;
  FDisKey := True;
  if SameText('请输入订单号',SeeBox.Text) then  SeeBox.Text := '';
  SeeBox.Style.Font.Color := clWindowText;
end;

procedure TFrmSelDDH.SeeBoxExit(Sender: TObject);
begin
  inherited;
  FDisKey := False;
  if SeeBox.Text='' then SeeBox.Text := '请输入订单号';
  SeeBox.Style.Font.Color := clMedGray;
end;

procedure TFrmSelDDH.SeeBoxKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key=VK_RETURN then SeeBtn.Click;
end;

procedure TFrmSelDDH.SetLikeDDH(const Value: string);
begin
  if Value='' then begin
    lblTxt.Caption := '屏幕直接输入即可搜索，ESC取消，可退格';
  end else begin
    lblTxt.Caption := Value;
  end;
  if FLikeDDH=Value then Exit;
  FLikeDDH := Value ;
end;

procedure TFrmSelDDH.SeeBtnClick(Sender: TObject);
var
  sTxt:string;
begin
  inherited;
  sTxt := Trim(SeeBox.Text);
  if SameText('请输入订单号',sTxt) then sTxt:='';
  LikeDDH := sTxt;
  OpenDataToPage('');
end;

procedure TFrmSelDDH.View1DblClick(Sender: TObject);
begin
  inherited;
  BtnOK.Click;
end;

function GetRealDDH(DDH:string):string;  //获取真正的订单号
var
  Qry:TADOQuery;
  RsDDH,sCond:string;
begin
  Result:='';
  if Trim(DDH)='' then Exit;
  Qry:=CreateAdoQ();
  try
    sCond := '订单号 like '+ADDYH('%'+DDH+'%');
    Qry.SQL.Add('Select 订单号 FROM 订单号表 ');
    Qry.SQL.Add('Where '+ sCond);
    Qry.Open;
    if Qry.RecordCount=0 then begin
      RsDDH:=DDH;
    end else
    if Qry.RecordCount=1 then begin
      RsDDH := GetSS(Qry,'订单号');
    end else begin   //多个订单号，让用户选择
      RsDDH := SelDDH(DDH);
    end;

    Result := RsDDH;
    Qry.Close;
  finally
    Qry.Free;
  end;

end;

end.
