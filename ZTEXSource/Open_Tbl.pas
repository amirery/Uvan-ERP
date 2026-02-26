unit Open_Tbl;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ExtCtrls, AutoPnl, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, ADODB,
  cxGridCustomPopupMenu, cxGridPopupMenu, TypePublic;

type
  TFrmOpenTbl = class(TForm)
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    Pnl: TAutoPanel;
    AutoPanel1: TAutoPanel;
    BitBtn1: TBitBtn;
    QryList: TADOQuery;
    QryLists: TDataSource;
    OpenBTn: TBitBtn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure QryListAfterOpen(DataSet: TDataSet);
    procedure OpenBTnClick(Sender: TObject);
  private
    { Private declarations }
    FHasOpen:Boolean;
  public
    { Public declarations }
    FTblName:String;
    FCond:String;
    FFldList:String;
    FMDIChild:Boolean;
  end;

Procedure OpenTbl(TblName:String;Cond:String='';FldList:String='*';MDIChild:Boolean=True);  //打开表的数据

var
  FrmOpenTbl: TFrmOpenTbl;

implementation

uses MyPublic, Sv_Data, Values, uBillInput, Post, InMoney, OutMoney, uJCDGL,
  Sample;

{$R *.dfm}

Procedure OpenTbl(TblName:String;Cond:String='';FldList:String='*';MDIChild:Boolean=True);  //打开表的数据
Begin
  FrmOpenTbl:=TFrmOpenTbl.Create(Application);
  With FrmOpenTbl Do Begin
    FTblName:=TblName;
    FCond:=Cond;
    FFldList:=FldList;
    FMDIChild:=MdiChild;
    If MdiChild Then ShowMdiForm(FrmOpenTbl)
    Else Begin
      ShowModal;
      Free;
    End;
  End;
End;

procedure TFrmOpenTbl.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then AcTion:=CaFree ;
end;

procedure TFrmOpenTbl.BitBtn1Click(Sender: TObject);
begin
  If FormStyle=FsMdiChild Then ModalResult:=MrOK
  Else Close;
end;

procedure TFrmOpenTbl.FormShow(Sender: TObject);
Var
  aFldList:String;
begin
  Pnl.Caption := '['+FTblName+'] 清单列表';
  Pnl.Hint := FCond; 
  If FHasOpen=False Then Begin
    aFldList:=Trim(FFldList);
    If aFldList='*' Then aFldList:=Get_Prop(FTblname+'-显示字段',aFldList);
    If QryList.Active Then QryList.Close ;
    QryList.SQL.Clear ;
    QryList.SQL.Text :='Select '+aFldList+' From '+FTblName;
    ReplaceSQLSet(QryList,FCond);
    QryList.Open ;
    View1.LoadGridSet(FTblName);
    FHasOpen:=True;
  End;
end;

procedure TFrmOpenTbl.FormDestroy(Sender: TObject);
begin
  If QryList.Active Then View1.SaveGridSet(FTblName);
end;

procedure TFrmOpenTbl.QryListAfterOpen(DataSet: TDataSet);
begin
  OpenBtn.Enabled := DataSet.RecordCount>0;
end;

procedure TFrmOpenTbl.OpenBTnClick(Sender: TObject);
Var
  No:String;
begin
  If QryList.Active =False Then Exit;
  If FTblName='信用证条款' Then Begin
    No:=Trim(QryList.FieldByName('发票号').AsString);
    OpenBill(No,Nil,False,False);
  End;
  If FTblName='样品表' Then Begin
    No:=Trim(QryList.FieldByName('样品单号').AsString);
    OpenSimple(NO,psAuto,True,False);
  End;
  If FTblName='收款记录' Then Begin
    No:=Trim(QryList.FieldByName('收款编号').AsString);
    OpenInMoney(NO,nil,btReadOnly,False);
  End;
  If FTblName='付款记录' Then Begin
    No:=Trim(QryList.FieldByName('付款编号').AsString);
    OpenOutMoney(NO,btReadOnly,False);
  End;
  If FTblName='入库单' Then Begin
    No:=Trim(QryList.FieldByName('入库单号').AsString);
    OpenJcd(NO,btReadOnly,False);
  End;
end;

end.
