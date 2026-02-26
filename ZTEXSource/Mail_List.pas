unit Mail_List;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, AutoGrpBox, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxPC, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxDBEdit, ExtCtrls, AutoPnl, cxSplitter;

type
  TFrmMailList = class(TForm)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    MailIn: TADOQuery;
    MailIns: TDataSource;
    MailOut: TADOQuery;
    MailOuts: TDataSource;
    KhInfo: TADOQuery;
    KhInfos: TDataSource;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    AutoPanel1: TAutoPanel;
    cxPage: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxTabSheet2: TcxTabSheet;
    cxGrid2: TcxGrid;
    View2: TcxGridDBTableView;
    Level2: TcxGridLevel;
    cxTab1: TcxTabControl;
    cxSplitter1: TcxSplitter;
    View1YJID: TcxGridDBColumn;
    View1ZT: TcxGridDBColumn;
    View1JJR: TcxGridDBColumn;
    View1SJR: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View2YJID: TcxGridDBColumn;
    View2ZT: TcxGridDBColumn;
    View2JJR: TcxGridDBColumn;
    View2SJR: TcxGridDBColumn;
    View2RQ: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cxTab1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FKhJc:String;  //客户简称
    Procedure OpenData(KhJc:String='');  //打开客户邮件数据
  end;

var
  FrmMailList: TFrmMailList;

Procedure OpenMailData(KhJc:String='';MdiChild:Boolean=False);

implementation

uses MyPublic, Set_Color, Sv_Data, Values;

{$R *.dfm}

Procedure OpenMailData(KhJc:String='';MdiChild:Boolean=False);
Begin
  FrmMailList:=TFrmMailList.Create(Application);
  With FrmMailList Do Begin
    FKhJc:=KhJc;
    OpenData(KhJc);
    If MdiChild Then Begin
      ShowMdiForm(FrmMailList,Application.MainForm);
    End Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

Procedure TFrmMailList.OpenData(KhJc:String='');  //打开客户邮件数据
Var
  Cond:String;
Begin
  Cond:='((客户简称='+ADDYH(KhJc)+') OR (客户编号='+ADDYH(KHJC)+'))';
  With KhInfo Do Begin
    If Active Then Close ;
    SQL.Clear ;
    SQL.Text := 'Select 客户简称,客户名称,电子邮件 From 客户表';
    SQL.Add('Where '+Cond);
  End;
  With MailIn Do Begin    //收到的邮件
    If Active Then Close ;
    SQL.Clear ;
    SQL.Text := 'Select 邮件ID,主题,FROM地址 As 寄件人,TO地址 as 收件人,接收时间 As 日期 From 邮件收件箱 ';
    SQL.Add('Where FROM地址 In (Select 邮件地址 From 邮件地址管理 Where '+Cond+')');
  End;
  With MailOut Do Begin     //发出的邮件
    If Active Then Close ;
    SQL.Clear ;
    SQL.Text := 'Select 邮件ID,主题,FROM地址 As 寄件人,TO地址 as 收件人,发送时间 As 日期 From 邮件发件箱';
    SQL.Add('Where TO地址 In (Select 邮件地址 From 邮件地址管理 Where '+Cond+')');
  End;
  Try
    MailIn.Open ;
    MailOut.Open ;
    KhInfo.Open ;
  Except
    ShowADOCError;   //显示ADOC的错误
  End;
End;

procedure TFrmMailList.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then Action:=CaFree;
end;

procedure TFrmMailList.FormShow(Sender: TObject);
begin
  CxTab1.TabIndex:=0;
  CxPage.ActivePageIndex := 0 ;
  CxPage.HideTabs := True;
end;

procedure TFrmMailList.cxTab1Change(Sender: TObject);
begin
  CxPage.ActivePageIndex := CxTab1.TabIndex ;
end;

end.
