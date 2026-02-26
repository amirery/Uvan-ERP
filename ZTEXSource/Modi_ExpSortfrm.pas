unit Modi_ExpSortfrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ADODB, DB, ExtCtrls, AutoPnl, cxEdit, cxTextEdit, cxMemo, cxControls,
  cxContainer, cxListBox, Buttons, StdCtrls;

type
  TFrmModiExpSort = class(TForm)
    PnlLeft: TAutoPanel;
    PnlTool: TAutoPanel;
    PnlRight: TAutoPanel;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxListBox1: TcxListBox;
    cxMemo1: TcxMemo;
    AutoPanel4: TAutoPanel;
    BtnUp: TSpeedButton;
    BtnDn: TSpeedButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cxListBox1Click(Sender: TObject);
    procedure BtnUpClick(Sender: TObject);
    procedure BtnDnClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    ExpNameList,ExpStrList:TStrings;
    procedure FreshExpList;  //刷新表达式列表
  public
    { Public declarations }
    MTbl:String;  //核价单明细
  end;

function Modi_ExpSort(MTbl:String):Boolean;   //计算公式排序

var
  FrmModiExpSort: TFrmModiExpSort;

implementation

uses
  Sv_Data, MyPublic, Values;

{$R *.dfm}

function Modi_ExpSort(MTbl:String):Boolean;   //计算公式排序
begin
  FrmModiExpSort:=TFrmModiExpSort.Create(Application);
  FrmModiExpSort.MTbl := MTbl;
  Result := FrmModiExpSort.ShowModal=mrOK;
  FrmModiExpSort.Free;
end;

procedure TFrmModiExpSort.cxListBox1Click(Sender: TObject);
var
  sName,sExp:string;
  PIdx:Integer;
begin
  if cxListBox1.ItemIndex=-1 then Exit;
  sName := cxListBox1.Items.Strings[cxListBox1.ItemIndex];
  PIdx := ExpNameList.IndexOf(sName);
  if PIdx=-1 then Exit;
  sExp := ExpStrList.Strings[Pidx];
  cxMemo1.Lines.Text := sExp;
end;

procedure TFrmModiExpSort.FormCreate(Sender: TObject);
begin
  ExpNameList:=TStringList.Create;
  ExpStrList:=TStringList.Create;
end;

procedure TFrmModiExpSort.FormDestroy(Sender: TObject);
begin
  FreeAndNil(ExpNameList);
  FreeAndNil(ExpStrList);
end;

procedure TFrmModiExpSort.FormShow(Sender: TObject);
begin
  Caption := Format('计算公式排序-【%s】',[MTbl]);
  FreshExpList;  //刷新表达式列表
end;

procedure TFrmModiExpSort.FreshExpList;   //刷新表达式列表
var
  Qry:TAdoQuery;
  sMc,sExp:string;
begin
  Qry:=CreateAdoQ();
  Qry.SQL.Text := 'Select 属性名,属性值 from 属性表 ';
  Qry.SQL.Add('where 属性名 like '+addYH(MTbl+'-%'));
  Qry.SQL.Add('Order By ID ');
  try
    cxListBox1.Items.BeginUpdate;
    cxListBox1.Items.Clear;
    ExpNameList.Clear;
    ExpStrList.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sExp := GetSS(Qry,'属性值');
      sMc  := GetSS(Qry,'属性名');
      sMc := StringReplace(sMc,MTbl+'-','',[rfReplaceAll,rfIgnoreCase]);
      sMc := StringReplace(sMc,'公式','',[rfReplaceAll,rfIgnoreCase]);
      cxListBox1.Items.Add(sMc);
      ExpNameList.Add(sMC);
      ExpStrList.Add(sExp);
      Qry.Next;
    end;
    cxListBox1.ItemIndex := 0;
    cxListBox1.OnClick(cxListBox1);
  finally
    cxListBox1.Items.EndUpdate  ;
    Qry.Free;
  end;

end;

procedure TFrmModiExpSort.BitBtn1Click(Sender: TObject);
var
  Jdx,Kdx:Integer;
  sName,sExp,sExpStr,DelSQL:string;
begin
  if MessageYesCancel('确认要保存公式的计算顺序吗?')<>mrYes then Exit;
  for Jdx := 0 to cxListBox1.Items.Count - 1 do begin
    sName := cxListBox1.Items.Strings[Jdx];
    Kdx := ExpNameList.IndexOf(sName);
    if Kdx=-1 then Continue;
    sExp := Format('%s-%s公式',[MTbl,sName]);
    sExpStr := ExpStrList.Strings[Kdx];

    DelSQL := 'Delete From 属性表 Where 属性名='+addYH(sExp);
    RunSQL(DelSQL);
    Set_Prop(sExp,sExpStr);  //重新写入属性值
  end;
  ModalResult := mrOk;
end;

procedure TFrmModiExpSort.BtnDnClick(Sender: TObject);
var
  toIdx:Integer;
  sName:string;
begin
  toIdx := cxListBox1.ItemIndex;
  if toIdx>=cxListBox1.Items.Count-1 then Exit;
  sName := cxListBox1.Items.Strings[toIdx];
  cxListBox1.Items.Insert(toIdx+2,sName);
  cxListBox1.Items.Delete(toIdx);
  cxListBox1.ItemIndex := cxListBox1.Items.IndexOf(sName);
end;

procedure TFrmModiExpSort.BtnUpClick(Sender: TObject);
var
  toIdx:Integer;
  sName:string;
begin
  toIdx := cxListBox1.ItemIndex;
  if toIdx<=0 then Exit;
  sName := cxListBox1.Items.Strings[toIdx];
  cxListBox1.Items.Insert(toIdx-1,sName);
  cxListBox1.Items.Delete(toIdx+1);
  cxListBox1.ItemIndex := cxListBox1.Items.IndexOf(sName);
end;

end.
