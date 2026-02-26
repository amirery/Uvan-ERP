unit PayReqAbstract;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, DB, ADODB,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, cxMaskEdit, cxButtonEdit, Buttons;

type
  TFrmPRabstract = class(TFrmBase)
    Label1: TLabel;
    BoxZY1: TcxTextEdit;
    Label2: TLabel;
    BoxZy2: TcxTextEdit;
    Label3: TLabel;
    BoxFKR: TcxButtonEdit;
    Label4: TLabel;
    BoxFKYH: TcxButtonEdit;
    btn1: TBitBtn;
    btn2: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure BoxFKRPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
  private
    { Private declarations }
    CurID:string;
    IDList:TStrings;
    procedure FreshInfoByID(vID:string);   //刷新信息
  public
    { Public declarations }
    IDs:string;  //要编辑的ID号列表
    OprType:Integer;   //要操作的类型
  end;

var
  FrmPRabstract: TFrmPRabstract;

function PRabstract(sIDs:string;vOprType:Integer):Boolean;  //修改摘要或抬头或记账 oprType为1或2
function BacchPrAbstract(sIDs:string):Boolean;  //对指定的ID清单进行记账操作

implementation

uses
  Sv_Data, MyPublic, Values, Sel_Bank;

{$R *.dfm}

function PRabstract(sIDs:string;vOprType:Integer):Boolean;  //修改摘要或抬头或记账
begin
  FrmPRabstract:=TFrmPRabstract.Create(Application.MainForm);
  FrmPRabstract.IDs := sIDs;
  FrmPRabstract.OprType := vOprType;
  Result := (FrmPRabstract.ShowModal=mrOk);
  FrmPRabstract.Free;
end;

procedure TFrmPRabstract.BoxFKRPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
var
  sTT,sBK:string;
begin
  sTT := BoxFKR.Text;
  sBK := BoxFKYH.Text;
  if SelBank(sTT,sBK)=True then begin
    BoxFKR.Text := sTT;
    BoxFKYH.Text := sBK;
  end;
end;

procedure TFrmPRabstract.btn1Click(Sender: TObject);
var
  toZY,toDW,toBK:string;
begin
  inherited;
  toZY := Trim(BoxZy2.Text);
  toDW := Trim(BoxFKR.Text);
  toBK := Trim(BoxFKYH.Text);

  if (OprType=1) and (toZY='') then begin
    MessageError('摘要不能为空，请重新输入！');
    Exit;
  end;
  if OprType=1 then begin
    DSQL.Clear;
    DSQL.Add('UPDATE 付款申请单 ');
    DSQL.Add('  SET 申请事由='+addYH(toZY)+',');
    DSQL.Add('      付款人='+addYH(toDW)+',');
    DSQL.Add('      付款银行='+addYH(toBK));
    DSQL.Add('WHERE ID='+CurID);
  end else begin
    if toDW='' then begin
      MessageError('付款人不能为空，请重新选择！');
      Exit;
    end;
    DSQL.Clear;
    DSQL.Add('UPDATE 付款申请单 ');
    DSQL.Add('  SET 付款人='+addYH(toDW)+',');
    DSQL.Add('      付款银行='+addYH(toBK));
    DSQL.Add('WHERE ID IN ('+IDs+')');
  end;
  try
    RunSQL(DSQL);
    ModalResult := mrOk;
  except
    CopyTo(DSQL.Text);
    ShowADOCError('操作失败！');
  end;
end;

procedure TFrmPRabstract.FormCreate(Sender: TObject);
begin
  inherited;
  IDList:=TStringList.Create;
end;

procedure TFrmPRabstract.FormDestroy(Sender: TObject);
begin
  if Assigned(IDList) then IDList.Free;
  inherited;
end;

procedure TFrmPRabstract.FormShow(Sender: TObject);
begin
  inherited;
  SetStrToList(IDs,IDList,',');
  if IDList.Count=0 then IDList.Add('0');
  FreshInfoByID(IDList.Strings[0]);   //刷新信息
end;

procedure TFrmPRabstract.FreshInfoByID(vID: string);  //刷新信息
var
  Qry:TadoQuery;
begin
  CurID := vID;
  if OprType=1 then begin
    BoxZy2.Style.Color := clWhite;
    BoxZy2.Properties.ReadOnly := False;
  end else begin
    BoxZy2.Style.Color := clBtnFace;
    BoxZy2.Properties.ReadOnly := True;
  end;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT * FROM 付款申请单 ');
    Qry.SQL.Add('WHERE ID='+vID);
    Qry.Open;
    BoxZY1.Text := GetSS(Qry,'申请事由');
    BoxZY2.Text := BoxZY1.Text;
    BoxFKR.Text := GetSS(Qry,'付款人');
    BoxFKYH.Text := GetSS(Qry,'付款银行');
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

function BacchPrAbstract(sIDs:string):Boolean;  //对指定的ID清单进行记账操作
var
  QryA,QryB:TADOQuery;
  hasJZ:Boolean;
  newFKBH,Fkfs,FKR,FkYH,Cate:string;
  okCnt:Integer;
begin
  Result := False;
  if sIDs='' then Exit;
  QryA:=CreateAdoQ(ltOptimistic);
  QryB:=CreateAdoQ(ltOptimistic);
  try
    QryA.SQL.Text := Format('SELECT * FROM 付款申请单 WHERE ID IN (%s) ',[sIDs]);
    QryA.SQL.Add(Format('ORDER BY CHARINDEX(CAST(ID as varchar(8)),''%s'')',[sIDs]));
    QryB.SQL.Text := 'SELECT * FROM 付款记录 WHERE ID=0 ';
    try
      QryA.Open;
      QryB.Open;
      okCnt :=0;
      QryA.First;
      while not QryA.Eof do begin
        hasJZ := GetBB(QryA,'记账');
        if hasJZ then begin
          MessageError(format('警告，单据 %s 已记账，已略过！',[GetSS(QryA,'申请单号')]));
          QryA.Next;
          Continue;
        end;
        FKR  := GetSS(QryA,'付款人');
        FkYH := GetSS(QryA,'付款银行');
        if FKR='' then begin
          MessageError(format('警告，单据 %s 没有指定付款人抬头，不能记账，已略过！',[GetSS(QryA,'申请单号')]));
          QryA.Next;
          Continue;
        end;
        Cate := GetFldValue('F_开户银行','账户类型','账户抬头='+addYH(FKR)+' And 银行名称='+addYH(FKYH));
        if Cate='' then begin
          if Pos('现金',FkYH)>0 then Cate:='现金'
          else Cate:='银行';
        end;

        newFKBH := GetNextMaxNo('付款记录','付款编号',FormatDatetime('Fyymm',Date),4);
        QryB.Append;
        SampleData(QryB,'付款编号',newFKBH);
        SampleData(QryB,'日期',Now,True);
        Fkfs := GetSS(QryA,'付款方式');
        SampleData(QryB,'账目类别',Cate);
        SampleData(QryB,'订单号',QryA,'订单号');
        SampleData(QryB,'摘要',QryA,'申请事由');
        SampleData(QryB,'实际收款人',QryA,'收款单位');
        SampleData(QryB,'结算单位',QryA,'收款单位');
        SampleData(QryB,'币别',QryA,'币别');
        SampleData(QryB,'金额',QryA,'金额');
        SampleData(QryB,'有否单据',QryA,'报销凭证');
        SampleData(QryB,'款项类别',QryA,'款项内容');
        SampleData(QryB,'付款人',QryA,'付款人');
        SampleData(QryB,'付款银行',QryA,'付款银行');
        SampleData(QryB,'付款方式',QryA,'付款方式');

        SampleData(QryB,'签审状态','未提交');
        SampleData(QryB,'部门名称',pBmmc);
        SampleData(QryB,'业务员名称',pUserName);

        SampleData(QryA,'记账',True);
        SampleData(QryA,'付款编号',newFKBH);

        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        if QryA.State in [dsInsert,dsEdit] then QryA.Post;

        Inc(okCnt);
        QryA.Next;
      end;
      QryA.Close;
      QryB.Close;
      MessageConfirmation(Format('恭喜：共有 %d 条记录已记账！',[okCnt]));
    except
      CopyTo(QryA.SQL.Text + #13 + QryB.SQL.Text);
      ShowADOCError('记账失败！');
    end;
  finally
    QryA.Free;
    QryB.Free;
  end;
end;

end.
