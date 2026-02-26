unit Modi_Expfrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMemo, Buttons, ADODB,DB, cxListBox, CalcUnit, cxGraphics, cxMaskEdit,
  cxDropDownEdit, AutoPnl;

type
  TFrmModiExp = class(TForm)
    Panel1: TPanel;
    OKBtn: TSpeedButton;
    CancelBtn: TSpeedButton;
    Panel2: TPanel;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    cxMemo1: TcxMemo;
    GroupBox3: TGroupBox;
    cxListBox1: TcxListBox;
    SpeedButton1: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    CalcUnit1: TCalcUnit;
    Label1: TLabel;
    calcObjBox: TcxComboBox;
    DropBtn: TSpeedButton;
    AutoPanel1: TAutoPanel;
    Label2: TLabel;
    seeBox: TcxTextEdit;
    BtnSort: TSpeedButton;
    CopyBtn: TSpeedButton;
    procedure cxMemo1Enter(Sender: TObject);
    procedure cxListBox1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure calcObjBoxPropertiesCloseUp(Sender: TObject);
    procedure calcObjBoxKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DropBtnClick(Sender: TObject);
    procedure seeBoxKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Label2Click(Sender: TObject);
    procedure BtnSortClick(Sender: TObject);
    procedure CopyBtnClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    MTbl:String;  //核价单明细
    FFldDataSet:TDataSet;
    CurMemo:TcxMemo;
    procedure FreshFldLst(SeeStr:string='');  //刷新字段列表
    procedure setFldDataSet(Value:TDataSet);
    procedure InitValue;  //初始化变量表达
    procedure FreshCalcObjBox;  //刷新计算公式列表
  public
    { Public declarations }
    property FldDataSet:TDataSet read FFldDataSet write SetFldDataSet;
  end;

var
  FrmModiExp: TFrmModiExp;

const
  HJD_MlcbCalcExp:string='[坯布]*(1+[缩率]/100)+[印花]+[涂层]+[防水防火防霉]+[压光]';  //面料成本计算公式
  HJD_BJCalcExp:string='([面料成本]+[用料]+[衬布单价]+[衬布用料]+[做工]+[袋子]+[衬板]+[彩卡]+[铅条]+[棉绳]+[四合扣]+[挂钩]+[拷扣]+[腰衬或带]+[纸箱]+[运费]+[其他工艺])/[汇率]/(1-[利润率]/100-[佣金])';     //报价计算公式
  HJD2_BJPrice:string='(([白坯*(1+[缩率])+[防水]+[漂白]+[印花])*[用料]+[做工]+[衬板]+[彩卡]+[衣架]+[纸箱]+[运费]+[洗标]+[无纺衬])/汇率/(1-利润率)';


function setModiExp(vMTbl:string;vFldDataSet:TDataSet):Boolean;
procedure FreshCalcObjtoList(MTbl:string;List:TStrings);  //刷新计算公式列表
function GetCalcExpression(MTbl,MFld:string):string;  //获取表字段的配置的计算公式
procedure SaveCalcExpression(MTbl,MFld,sValue:string);  //保存表字段的配置的计算公式
function GetCalcValue(MainSet:TDataSet;CalcExp:string;DtlSet:TDataSet=nil):Double;  //根据计算公式获取计算后的值

implementation

uses Sv_Data, MyPublic, Values, Modi_ExpSortfrm;

{$R *.dfm}

function setModiExp(vMTbl:string;vFldDataSet:TDataSet):Boolean;
begin
  FrmModiExp:=TFrmModiExp.Create(nil);
  FrmModiExp.MTbl := vMTbl;
  FrmModiExp.FldDataSet := vFldDataSet;
  Result := FrmModiExp.ShowModal = mrOk;
  FrmModiExp.Free;
end;

procedure TFrmModiExp.cxListBox1DblClick(Sender: TObject);
var
  sFld:string;
begin
  if cxListBox1.ItemIndex=-1 then Exit;
  sFld := cxListBox1.Items[cxListBox1.ItemIndex];
  if Assigned(CurMemo)=False then CurMemo := cxMemo1;
  CurMemo.SelText := '['+sFld+']';
end;

procedure TFrmModiExp.cxMemo1Enter(Sender: TObject);
begin
  CurMemo := cxMemo1;
end;

procedure TFrmModiExp.DropBtnClick(Sender: TObject);
var
  sObj,sKey:string;
begin
  sObj := calcObjBox.Text;
  if MessageYesCancel(Format('确实想删除[%s]的计算公式吗？',[sObj]))=mrYes then begin
    sKey := Format('%s-%s公式',[MTbl,sObj]);
    RunSQL('DELETE FROM 属性表 WHERE 属性名='+ADDYH(sKey));
  end;
  FreshCalcObjBox;
end;

procedure TFrmModiExp.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key in [word('c'),word('C')]  then begin
    if (ssCtrl in Shift) then begin
      CopyBtn.Click;
    end;
  end;
end;

procedure TFrmModiExp.FormResize(Sender: TObject);
begin
  OKBtn.Left := Self.Width - (564-318);
  CancelBtn.Left := Self.Width - (564-449);
end;

procedure TFrmModiExp.FormShow(Sender: TObject);
begin
  Caption := Format('修改计算公式 <%s>',[MTbl]);
  InitValue;  //初始化变量表达
  FreshCalcObjBox;  //刷新计算公式列表
  calcObjBoxPropertiesCloseUp(calcObjBox);
end;


procedure TFrmModiExp.FreshFldLst(SeeStr:string='');
var
  Idx:Integer;
  Fld:String;
  ss:TStringList;
begin
  if Assigned(FldDataSet)=False then Exit;
  if FldDataSet.Active=False then  Exit;
  ss:=TStringList.Create;
  try
    for Idx := 0 to FldDataSet.FieldCount - 1 do begin
      Fld := FldDataSet.Fields[Idx].FieldName;
      if Trim(SeeStr)<>'' then begin
        if Pos(SeeStr,Fld)>0 then ss.Add(Fld);  //包含搜索内容
      end else begin
        ss.Add(Fld);
      end;
    end;
    ss.Sort;
    cxListBox1.Clear;
    cxListBox1.Items.Assign(ss);
  finally
    ss.Free;
  end;
end;

procedure TFrmModiExp.InitValue;
var
  CalcExp1:String;
begin
  Exit;
  CalcExp1 := Get_Prop(MTbl+'-面料成本公式','');
  if CalcExp1='' then CalcExp1 := HJD_MlcbCalcExp;
  cxMemo1.Text := CalcExp1;
end;

procedure TFrmModiExp.Label2Click(Sender: TObject);
begin
  FreshFldLst(Trim(seeBox.Text));
end;

procedure TFrmModiExp.seeBoxKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  seeStr:string;
begin
  seeStr := Trim(seeBox.Text);
  FreshFldLst(seeStr);
end;

procedure TFrmModiExp.setFldDataSet(Value: TDataSet);
begin
  if Assigned(FFldDataSet) and (FFldDataSet=Value) then Exit;
  FFldDataSet := Value;
  FreshFldLst;
end;

procedure TFrmModiExp.SpeedButton1Click(Sender: TObject);
begin
  if Assigned(CurMemo)=False then CurMemo := cxMemo1;
  CurMemo.SelText := (Sender as TSpeedButton).Caption ;
end;

procedure TFrmModiExp.OKBtnClick(Sender: TObject);
var
  sObj,sKey,CalcExp:String;
begin
  sObj := calcObjBox.Text;
  sKey := Format('%s-%s公式',[MTbl,sObj]);
  
  CalcExp := Trim(cxMemo1.Text);

  //开始测试公式是否设置正确-->
  CalcUnit1.MainData := FldDataSet;
  CalcUnit1.DetailData := nil;
  CalcUnit1.CalcStr := CalcExp;
  try
    if CalcUnit1.DoCalcValue=True then begin      //<--测试公式是否设置正确
      Set_Prop(sKey,CalcExp);
      ShowMessage('公式保存成功！');
    end else begin
      raise Exception.Create('计算公式有误，请检查！');
    end;
  Except
    raise Exception.Create('计算公式有误，请检查！');
  end;
end;

procedure TFrmModiExp.BtnSortClick(Sender: TObject);
begin
  If Modi_ExpSort(MTbl)=True then begin   //计算公式排序
    FreshCalcObjBox;  //刷新计算公式列表
  end;
end;

procedure TFrmModiExp.calcObjBoxKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_DELETE then begin
    DropBtn.Click;
  end;
end;

procedure TFrmModiExp.calcObjBoxPropertiesCloseUp(Sender: TObject);
var
  sObj,sNew,sMsg,sKey,CalcExp:string;
begin
  sObj := calcObjBox.EditText;
  if Pos('+',sObj)>0 then begin
    if InputQuery('+新公式','新公式名称:',sNew)=True then begin
      sNew := Trim(sNew);
      if sNew='' then begin
        sMsg := '请输入新公式名称!';
        raise Exception.Create(sMsg);
        Exit;
      end;
      if TblExistFld(MTbl,sNew)=False then begin
        sMsg := Format('【%s】不是%s中的字段，必须是存在的字段！',[sNew,MTbl]);
        raise Exception.Create(sMsg);
        Exit;
      end;
      sKey := Format('%s-%s公式',[MTbl,sNew]);
      Set_Prop(sKey,'');
      FreshCalcObjBox;
      calcObjBox.ItemIndex := calcObjBox.Properties.Items.IndexOf(sNew);
      calcObjBoxPropertiesCloseUp(calcObjBox);
    end else begin
      calcObjBox.ItemIndex:=0;
    end;
  end else begin
    sKey := Format('%s-%s公式',[MTbl,sObj]);
    CalcExp := Get_Prop(sKey,'');
    cxMemo1.Text := CalcExp;
  end;

  GroupBox1.Caption := Format('%s - 计算公式 ',[sObj]);
end;

procedure TFrmModiExp.CancelBtnClick(Sender: TObject);
begin
  ModalResult := mrOK;
end;


procedure TFrmModiExp.CopyBtnClick(Sender: TObject);
var
  ss:string;
begin
  ss := calcObjBox.Text;
  ss:='['+ss+']='+ cxMemo1.Text;
  CopyTo(ss);
end;

procedure FreshCalcObjtoList(MTbl:string;List:TStrings);  //刷新计算公式列表
var
  Qry:TAdoQuery;
  sMc:string;
begin
  if (List.Count>0) then Exit;   //已有计算公式,不再获取

  Qry:=CreateAdoQ();
  Qry.SQL.Text := 'Select 属性名,属性值 from 属性表 ';
  Qry.SQL.Add('where 属性名 like '+addYH(MTbl+'-%'));
  Qry.SQL.Add('Order By ID ');
  try
    List.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sMc:=GetSS(Qry,'属性名');
      sMc := StringReplace(sMc,MTbl+'-','',[rfReplaceAll,rfIgnoreCase]);         //核价单-面料成本公式
      sMc := StringReplace(sMc,'公式','',[rfReplaceAll,rfIgnoreCase]);
      List.Add(sMc);
      Qry.Next;
    end;
    if List.Count=0 then begin  //初始化
      if SameText(MTbl,'核价单明细') then Begin
        List.Add('面料成本');
        List.Add('报价');
        Set_Prop(MTbl+'-面料成本公式',HJD_MlcbCalcExp);
        Set_Prop(MTbl+'-报价公式',HJD_BJCalcExp);
      End Else
      if SameText(MTbl,'产品核价表') then Begin
        List.Add('面料成本');
        List.Add('报价');
        Set_Prop(MTbl+'-面料成本公式','');
        Set_Prop('产品核价表'+'-报价公式',HJD2_BJPrice);
      End;
    end;
  finally
    Qry.Free;
  end;
end;


procedure TFrmModiExp.FreshCalcObjBox;
var
  Kdx:Integer;
begin
  try
    calcObjBox.Properties.Items.BeginUpdate;
    Kdx := calcObjBox.ItemIndex;
    if Kdx=-1 then Kdx:=0;
    calcObjBox.Properties.Items.Clear;
    FreshCalcObjtoList(MTbl,calcObjBox.Properties.Items);  //刷新计算公式列表
    if calcObjBox.Properties.Items.IndexOf('+新公式')=-1 then begin
      calcObjBox.Properties.Items.Add('+新公式');
    end;
    calcObjBox.ItemIndex := Kdx;
  finally
    calcObjBox.Properties.Items.EndUpdate;
  end;
end;

function GetCalcExpression(MTbl,MFld:string):string;  //获取表字段的配置的计算公式
var
  sName,sValue:String;
begin
  if MTbl='' then MessageError('获取表字段的配置的计算公式时,MTbl表为空!');
  if MFld='' then MessageError('获取表字段的配置的计算公式时,MFld字段为空!');
  sName := Format('%s-%s公式',[MTbl,MFld]); //例:产品核价表-布的成本公式
  sValue := GetFldValue('属性表','属性值','属性名='+addYH(sName));
  Result := sValue;
end;

procedure SaveCalcExpression(MTbl,MFld,sValue:string);  //保存表字段的配置的计算公式
var
  sName:String;
  Qry:TADOQuery;
begin
  if MTbl='' then MessageError('获取表字段的配置的计算公式时,MTbl表为空!');
  if MFld='' then MessageError('获取表字段的配置的计算公式时,MFld字段为空!');
  sName := Format('%s-%s公式',[MTbl,MFld]); //例:产品核价表-布的成本公式
  Qry:=CreateAdoQ(ltOptimistic);
  Qry.SQL.Text := 'Select 属性名,属性值 from 属性表 ';
  Qry.SQL.Add('where 属性名='+ADDYH(sName));
  try
    Qry.Open;
    if Qry.RecordCount=0 then begin
      Qry.Append;
      SampleData(Qry,'属性名',sName);
    end;
    SampleData(Qry,'属性值',sValue);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function GetCalcValue(MainSet:TDataSet;CalcExp:string;DtlSet:TDataSet=nil):Double;  //根据计算公式获取计算后的值
var
  CalcUnit1: TCalcUnit;
  sValue:Double;
begin
  CalcUnit1:=TCalcUnit.Create(Application);
  try
    CalcUnit1.MainData := MainSet;
    CalcUnit1.DetailData := DtlSet;
    CalcUnit1.CalcStr := CalcExp; 
    sValue := StrToFloatDef(CalcUnit1.CalcValue,0);
    Result := sValue;
  finally
    CalcUnit1.Free;
  end;
end;

end.
