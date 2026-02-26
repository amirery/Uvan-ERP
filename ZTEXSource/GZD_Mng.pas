unit GZD_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseMng_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, siComp, siLngLnk, ADODB, ExtCtrls, cxSplitter, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, Buttons, cxImage,
  cxDBEdit, VirtualTrees, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, RXCtrls, AutoPnl, TypePublic, cxCheckBox;

type
  TFrmGZDMng = class(TFrmBaseMng)
    View1DBColumn: TcxGridDBColumn;
    View1DBColumn1: TcxGridDBColumn;
    View1DBColumn2: TcxGridDBColumn;
    View1DBColumn3: TcxGridDBColumn;
    View1DBColumn4: TcxGridDBColumn;
    View1DBColumn5: TcxGridDBColumn;
    View1DBColumn6: TcxGridDBColumn;
    View1DBColumn7: TcxGridDBColumn;
    View1DBColumn8: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    N2: TMenuItem;
    mnuLock: TMenuItem;
    mnuunLock: TMenuItem;
    View1Column1: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure mnuLockClick(Sender: TObject);
    procedure mnuunLockClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OpenBll(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit); override;  //打开单据
  end;

var
  FrmGZDMng: TFrmGZDMng;

implementation

uses GZD_Edt, Sv_Data, MyPublic, Values, Get_Pswd;

{$R *.dfm}

procedure TFrmGZDMng.AddBtnClick(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmGZDMng.DelBtnClick(Sender: TObject);
begin
  if GetBB(BllLst,'财务锁定') then begin
    MessageWarning('数据已经被财务锁定，禁止删除！');
    Exit;
  end;
  inherited;
end;

procedure TFrmGZDMng.FormCreate(Sender: TObject);
begin
  inherited;
  BackMons := -6;
  MainTblName:='工资表主表';   //主表名称
  KeyField:='工资单号';   //主键关键字段
  RQFldName:='生成日期';     //日期字段
  LBFldName:='';     //类别字段名称;默认为"类别"
  KHJCFldName:='';   //客户的字段名;默认"客户简称"
  GCJCFldName:='';   //工厂简称字段名
  LstFields:='工资单号,开始日期,终止日期,生成日期,计件工资总额,应付工资总额,财务锁定,提交,部门名称,业务员名称';  //列表的字段
  DelTblList:='工资表主表;工资表明细';  //删除时所渗及的表,用;分隔
  RealMainTbl:='工资表主表';  //真正的对应主表

  BllSet := BllLst;
  BllName := MainTblName;
  BllKeyFld := KeyField;
end;

procedure TFrmGZDMng.mnuLockClick(Sender: TObject);
var
  GZDH:string;
begin
  inherited;
  GZDH:=GetSS(BllLst,'工资单号');
  if MessageYesCancel(Format('确认要锁定[%s]吗？',[GZDH]))<>mrYes then Exit;
  DSQL.Text := 'UPDATE 工资表主表 SET 财务锁定=1 Where 工资单号='+AddYH(GZDH);
  try
    RunSQL(DSQL.Text);
    SampleData(BllLst,'财务锁定',True);
  except
    CopyTo(DSQL.Text);
    ShowADOCError();
  end;

end;

procedure TFrmGZDMng.mnuunLockClick(Sender: TObject);
var
  GZDH,sName:string;
begin
  inherited;
  GZDH  := GetSS(BllLst,'工资单号');
  sName := GetSS(BllLst,'业务员名称');
  if MessageYesCancel(Format('确认要解锁[%s]吗？',[GZDH]))<>mrYes then Exit;

  if ChkPswd(sName)=False then Exit;

  DSQL.Text := 'UPDATE 工资表主表 SET 财务锁定=0 Where 工资单号='+AddYH(GZDH);
  try
    RunSQL(DSQL.Text);
    SampleData(BllLst,'财务锁定',False);
  except
    CopyTo(DSQL.Text);
    ShowADOCError();
  end;

end;


procedure TFrmGZDMng.OpenBll(sOpenNo: string; ALinkTbl: TDataSet;
  aBllState:TBllState);
begin
  inherited;
  OpenGZDEdt(sOpenNo,ALinkTbl,aBllState);
end;

end.
