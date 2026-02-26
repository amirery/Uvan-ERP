unit Get_Comm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, Buttons;

type
  TFrmGetComm = class(TForm)
    AutoPanel1: TAutoPanel;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    AutoPanel2: TAutoPanel;
    MLbl: TLabel;
    CpBox: TcxMRUEdit;
    Memo1: TMemo;
    AutoPanel3: TAutoPanel;
    OkBtn: TBitBtn;
    BitBtn2: TBitBtn;
    Rb3: TRadioButton;
    procedure CjListBoxPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Rb1Click(Sender: TObject);
    procedure CpBoxPropertiesButtonClick(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
  private
    { Private declarations }
    Lv:Integer;  {0:编号;1:名称;2:英文}
  public
    { Public declarations }
    aL:String;     //字段左边附加值 如: a.  B. 等
    aType:Integer;  //数据类型
    aRes:String;    //返回的日期条件
  end;

Function GetComm(aType:Integer;Owner:TForm=Nil;aL:String=''):String;  {返回定义产品条件}


var
  FrmGetComm: TFrmGetComm;

implementation

uses uSelectProduct, bjd, MyPublic, Sv_Data, Values;

{$R *.dfm}

Function GetComm(aType:Integer;Owner:TForm=Nil;aL:String=''):String;  {返回定义产品条件}
Begin
  Result:='';
  FrmGetComm:=TFrmGetComm.Create(Owner);
  FrmGetComm.aType := aType ;
  FrmGetComm.aL := aL ;
  If FrmGetComm.ShowModal = MrOk Then Begin
    Result:=Trim(FrmGetComm.aRes);
  End;
  FrmGetComm.Free ;
  FrmGetComm:=Nil;
End;

procedure TFrmGetComm.CjListBoxPropertiesChange(Sender: TObject);
begin
  Memo1.Lines.Clear ;
end;

procedure TFrmGetComm.FormShow(Sender: TObject);
begin
  Case aType Of
    0: Begin
         Rb3.Enabled := False ;
         Rb2.Checked := True ;
         Lv:=1;  {按产品英文名称}
         FreshCOmboBox(CpBox.Properties.LookupItems,'产品表','产品名称');
       End;
    1: Begin
         Rb2.Enabled := False ;
         Rb3.Checked := True ;
         Lv:=2;  {按产品中文名称}
         FreshCOmboBox(CpBox.Properties.LookupItems,'产品表','中文名称');
       End;
    2: Begin
         Rb2.Checked := True ;
         Lv:=1;  {按产品英文名称}
         FreshCOmboBox(CpBox.Properties.LookupItems,'产品表','产品名称');
       End;
    3: Begin
         Rb3.Enabled := False ;
         Rb2.Checked := True ;
         Lv:=1;  {按产品英文名称}
         FreshCOmboBox(CpBox.Properties.LookupItems,'产品表','产品名称');
       End;
  End;
end;

procedure TFrmGetComm.Rb1Click(Sender: TObject);
begin
  Lv:=(Sender As TRadioButton).Tag ;
  Case Lv Of
    0: Begin
         MLbl.Caption :='产品编号:';
         FreshComboBox(CpBox.Properties.LookupItems,'产品表','产品编号');
       End;
    1: Begin
         MLbl.Caption :='产品名称:';
         FreshComboBox(CpBox.Properties.LookupItems,'产品表','产品名称');
       End;
    2: Begin
         MLbl.Caption :='中文名称:';
         FreshComboBox(CpBox.Properties.LookupItems,'产品表','中文名称');
       End;
    Else
      ShowMessage('Tag 超出设置范围');
  End;
end;

procedure TFrmGetComm.CpBoxPropertiesButtonClick(Sender: TObject);
Var
  List:TStrings;
begin
  List := ShowSelProduct(Self);
  If Not Assigned(List) Then
    Exit;
  CpBox.Text := List.Strings[0];
  Memo1.Lines.Assign(List);
end;

procedure TFrmGetComm.OkBtnClick(Sender: TObject);
Var
  Idx:Integer;
  Ss,S,Txt,Fld:String;
begin
  If Memo1.Lines.Count>0 Then Begin
    ss:='';
    For Idx:=0 To Memo1.Lines.Count-1 Do Begin
      s:=Trim(Memo1.Lines[Idx]);
      If ss<>'' Then ss:=ss+',';
      ss:=ss+''''+s+'''';
    End;
    If ss='' Then ss:='''''';
    ss:='('+ss+')';
    ss:='(产品编号 In '+SS+')';
    aRes:=SS;
    ModalResult:=MrOk ;
    Exit;
  End;
  Txt:=Trim(CpBox.Text);
  If Txt='' Then Begin
    ShowMessage('您必须输入文字,否则请按取消按钮!');
    Exit;
  End;
  Case Lv Of
    0: Begin
         Fld:=aL+'产品编号';
         aRes:='('+Fld+'='''+Txt+''')';
       End;
    1: Begin
         Fld:=aL+'产品名称';
         aRes:='('+Fld+' Like ''%'+Txt+'%'')';
       End;
    2: Begin
         Fld:=aL+'中文名称';
         aRes:='('+Fld+' Like ''%'+Txt+'%'')';
       End;
    Else
      Exit;
  End;
  ModalResult:=MrOk ;
end;

end.
