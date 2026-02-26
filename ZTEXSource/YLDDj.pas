unit YLDDj;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, Mask, rxToolEdit, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  DBCtrls, Buttons, RXDBCtrl;

type
  TFrmYLDNew = class(TForm)
    YLD: TADOQuery;
    Label1: TLabel;
    YLDs: TDataSource;
    YldBox: TComboEdit;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    Label3: TLabel;
    DBEdit2: TDBEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    AddBtn: TBitBtn;
    SaveBtn: TBitBtn;
    DelBtn: TBitBtn;
    ExitBtn: TBitBtn;
    procedure YLDAfterEdit(DataSet: TDataSet);
    procedure AddBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure YldBoxButtonClick(Sender: TObject);
    procedure YldBoxExit(Sender: TObject);
    procedure RxDBComboEdit1ButtonClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure YLDNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    Procedure OpenTbl(OpenNo:String);
  public
    { Public declarations }
  end;

var
  FrmYLDNew: TFrmYLDNew;

implementation

uses MyPublic, Sv_Data, Values, Sel_Tbl, Set_Color;

{$R *.dfm}

Procedure TFrmYLDNew.OpenTbl(OpenNo:String);
Begin
  If SaveBtn.Enabled Then Begin
    Case MessageDlg('数据已经修改,您想保存数据吗?',mtWarning,MbYesNoCancel,0) Of
      MrYes: SaveBtn.Click ;
      MrCancel: Exit;
    End;
  End;
  ReplaceSQLSet(Yld,'预录单号='''+OpenNo+'''');
  If Trim(YldBox.Text)<>OpenNO Then Begin
    YldBox.Text:=OpenNo;
    YldBox.Modified := False ;
  End;
  Try
    Yld.Open;
    DelBtn.Enabled:=(Yld.RecordCount>0) And AllowDel;     //允许点击删除按钮;
    If (Yld.RecordCount=0) And (Trim(OpenNO)<>'') Then Begin
      Yld.Append ;
      Yld.FieldByName('预录单号').AsString := OpenNO ;
      SaveBtn.Enabled:=True;
    End;
  Except
  End;

End;

procedure TFrmYLDNew.YLDAfterEdit(DataSet: TDataSet);
begin
  SaveBtn.Enabled:=True And AllowEdit;    //允许点击编辑按钮;
end;

procedure TFrmYLDNew.AddBtnClick(Sender: TObject);
Var
  NewNo,DefaLeft:String;
begin
  DefaLeft:='YLD'+FormatDateTime('yy',Date);
  NewNo:=GetNextMaxNO('预录单登记表','预录单号',DefaLeft,XhLen);
  OpenTbl(NewNo);
end;

procedure TFrmYLDNew.FormShow(Sender: TObject);
Var
  Cond:String;
begin
  Cond:='';
  If StopDate<>'' Then
    Cond:='收到日期>='''+StopDate+'''';
//  FreshComboBox(YldBox.Items,'预录单登记表','预录单号',Cond);
  If Not AllowEdit Then  //允许点击编辑按钮
    SetColor(Self,False);
  AddBtn.Enabled:=AllowNew;     //允许点击新建按钮
  DelBtn.Enabled:=AllowDel;     //允许点击删除按钮
  SaveBtn.Enabled:=False ;
  AddBtn.Click;
end;

procedure TFrmYLDNew.YldBoxButtonClick(Sender: TObject);
Var
  Cond,AddCond,OpenNO:String;
begin
  Cond:='';
  If StopDate<>'' Then
    Cond:='收到日期>='''+StopDate+'''';
  AddCond:='';
  Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
    1: AddCond := ' 部门编号=''' + PBmmc + ''' Or 经办人='''+PUserName+'''';
    2: AddCond := ' (使用人员 Like ''%;' + PUserId + ';%'' Or 业务员编号=''' + PUserId + ''') Or 经办人='''+PUserName+'''';
  End;
  If (Cond<>'') And (AddCond<>'') Then Cond:=Cond+' and ';
  Cond:=Cond+AddCond;

  OpenNo:= SelTbl('预录单登记表','预录单号',Cond,'收到日期');
  If OpenNO<>'' then
    OpenTbl(OpenNO);
end;

procedure TFrmYLDNew.YldBoxExit(Sender: TObject);
Var
  OpenNo:String;
begin
 If Not YldBox.Modified Then Exit;
 YldBox.Modified := False ;
 OpenNo:=Trim(YldBox.Text);
 OpenTbl(OpenNo); 
end;

procedure TFrmYLDNew.RxDBComboEdit1ButtonClick(Sender: TObject);
Var
  Jbr:String;
begin
  Jbr:=SelTbl('用户表','姓名');
  If Jbr<>'' Then Begin
    Yld.Edit ;
    Yld.FieldByName('经办人').AsString := Jbr ;
  End;
end;

procedure TFrmYLDNew.SaveBtnClick(Sender: TObject);
begin
  If Yld.State in [dsInsert,dsEdit] Then Yld.Post ;
  SaveBtn.Enabled:=False ;
  DelBtn.Enabled:=True And AllowDel;     //允许点击删除按钮;
end;

procedure TFrmYLDNew.DelBtnClick(Sender: TObject);
Var
  NowNo:String;
  Qry:TAdoQuery;
begin
  NowNo:=Trim(YldBox.Text);
  If NowNo='' Then Exit;
  If MessageDlg('您确实想删除预录单号['+NowNo+']吗?',mtConfirmation,[MbYes,MbCancel],0)<>MrYes Then
    Exit;
  Qry:=TAdoQuery.Create(Self);
  Try
    Qry.Connection := SvData.Adoc ;
    Qry.SQL.Text := 'Delete From 预录单登记表';
    Qry.SQL.Add('Where 预录单号='''+NowNO+'''');
    Qry.ExecSQL ;
    ShowMessage('预录单号['+NowNo+']已经删除!');
    SaveBtn.Enabled := False ;
    OpenTbl('');
  Finally
    Qry.Free ;
  End;
end;

procedure TFrmYLDNew.ExitBtnClick(Sender: TObject);
begin
  Close ;
end;

procedure TFrmYLDNew.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then Action := CaFree ;
end;

procedure TFrmYLDNew.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  If SaveBtn.Enabled Then Begin
    Case MessageDlg('数据已经修改,您想保存数据吗?',mtWarning,MbYesNoCancel,0) Of
      MrYes: SaveBtn.Click ;
      MrCancel: CanClose:=False;
    End;
  End;
end;

procedure TFrmYLDNew.YLDNewRecord(DataSet: TDataSet);
begin
  With DataSet Do Begin
    FieldByName('部门编号').AsString := PBmBh ;
    FieldByName('部门名称').AsString := PBmMc ;
    FieldByName('业务员编号').AsString := PUserId ;
    FieldByName('业务员名称').AsString := PUserName ;
  End;
end;

end.
