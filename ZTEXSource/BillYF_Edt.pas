unit BillYF_Edt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseDtlEdt_Frm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, Menus, ADODB, ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, Buttons, StdCtrls, cxMaskEdit, cxButtonEdit, cxContainer, cxLabel,
  AutoPnl, cxDBEdit, cxDropDownEdit, cxCalendar, cxCurrencyEdit,
  cxDBLookupComboBox, cxMRUEdit, TypePublic, Sign_RSFrame, ComCtrls, ActnList, StdActns, cxListView, AutoGrpBox;

type
  TFrmBillYFEdt = class(TFrmBaseDtlEdt)
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DDHBox: TcxComboBox;
    FPRQBox: TcxDBDateEdit;
    KHJCBox: TcxDBTextEdit;
    YWYBox: TcxDBTextEdit;
    View1FYMC: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    View1HDMC: TcxGridDBColumn;
    View1RQ: TcxGridDBColumn;
    View1KTDH: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure cdsMainNewRecord(DataSet: TDataSet);
    procedure OpenTimerTimer(Sender: TObject);
    procedure View1FYMCPropertiesButtonClick(Sender: TObject);
    procedure cdsDtlAfterOpen(DataSet: TDataSet);
    procedure DDHBoxPropertiesEditValueChanged(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure cdsDtlNewRecord(DataSet: TDataSet);
    procedure AppRecBtnClick(Sender: TObject);
    procedure DDHBoxPropertiesCloseUp(Sender: TObject);
    procedure DDHBoxPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
    procedure ValidDDH(sDDH:string);
    procedure ReWriteDDHInfo(DDH:string);  //重新更新订单号相关信息
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
    procedure OnReWriteDtlKey; override;   //在重写明细主键时执行的事务
  end;

var
  FrmBillYFEdt: TFrmBillYFEdt;

procedure OpenBillYFEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);

implementation

uses Sv_Data, MyPublic, Sel_Tbl, Values, DateUtils;

{$R *.dfm}

procedure OpenBillYFEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; aBllState:TBllState = btEdit);
begin
  FrmBillYFEdt := TFrmBillYFEdt.Create(Application.MainForm);
  FrmBillYFEdt.OpenNo := sOpenNO;
  FrmBillYFEdt.BllState := aBllState;
  FrmBillYFEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmBillYFEdt, Application.MainForm);
end;

procedure TFrmBillYFEdt.AppRecBtnClick(Sender: TObject);
var
  vDate:TDateTime;
  vHDMC:string;
begin
  vDate := cdsDtl.FieldByName('日期').AsDateTime;
  vHDMC := GetSS(cdsDtl,'货代名称');
  inherited;
  if YearOf(vDate)<1910 then vDate := cdsMain.FieldByName('发票日期').AsDateTime;
  if vHDMC='' then vHDMC := GetSS(cdsMain,'货代名称');
  SampleData(cdsDtl,'日期',vDate,True);
  SampleData(cdsDtl,'货代名称',vHDMC);
end;

procedure TFrmBillYFEdt.cdsDtlAfterOpen(DataSet: TDataSet);
begin
  inherited;
  DDHBox.Text := GetSS(cdsDtl,'订单号');
end;

procedure TFrmBillYFEdt.cdsDtlNewRecord(DataSet: TDataSet);
var
  DDH,Ywy:string;
begin
  inherited;
  SampleData(cdsDtl,'货代名称',cdsMain,'货代名称');
  SampleData(cdsDtl,'部门名称',Pbmmc);
  SampleData(cdsDtl,'业务员名称',PuserName);

  DDH:= GetSS(cdsMain,'订单号');
  Ywy := GetFldValue('订单号表','业务员名称','订单号='+addYH(DDH));
  SampleData(cdsDtl,'订单号',DDH);
  SampleData(cdsDtl,'业务员',YWY);
end;

procedure TFrmBillYFEdt.cdsMainNewRecord(DataSet: TDataSet);
begin
//  inherited;

end;

procedure TFrmBillYFEdt.DDHBoxPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  ValidDDH(DDHBOx.Text);
end;

procedure TFrmBillYFEdt.DDHBoxPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  Modi := True;
  ValidDDH('');
end;

procedure TFrmBillYFEdt.DDHBoxPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  DDH:string;
begin
  inherited;
  DDH := VarToStr(DisplayValue);
  ValidDDH(DDH);
end;

procedure TFrmBillYFEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl:='发票费用汇总View';  //主表名
  DtlTbl:='发票费用明细';  //明细表名
  KeyFld:='发票号';  //主表主键字段名
end;

procedure TFrmBillYFEdt.OnReWriteDtlKey;
begin
  inherited;
  SampleData(cdsDtl,'订单号',DDHBox.Text);
end;

procedure TFrmBillYFEdt.OpenData(sOpenNo: string);
begin
  if SameText('ZTEX',DefaDataBase)=False then begin
    if Trim(sOpenNo)='' then begin
      sOpenNo := GetNextMaxNo('发票费用明细','发票号','FP'+formatDatetime('yymm',Date),4);
    end;
  end;
  inherited;
  if SameText('ZTEX',DefaDataBase) then begin
    FreshComboBox(DDHBox.Properties.Items,'明细数据一','合同号','发票号='+addYH(sOpenNo));
    if Trim(DDHBox.Text)='' then begin
      Case DDHBox.Properties.Items.Count of
        0:;
        else begin
          DDHBox.Text := DDHBox.Properties.Items.Strings[0];
        end;
      End;
    end;
  end;
end;

procedure TFrmBillYFEdt.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(View1.GetColumnByFieldName('费用名称'),'F_费用项目','费用名称');
  FreshComboBox(View1.GetColumnByFieldName('货代名称'),'客户表','客户简称');
  FreshComboBox(DDHBox.Properties.LookupItems,'订单号表','订单号');
  if SameText('ZTEX',DefaDataBase)=True then begin
    FreshComboBox(View1.GetColumnByFieldName('货代名称'),'F_贷代公司','货代名称');
  end else begin
    FreshComboBox(View1.GetColumnByFieldName('货代名称'),'客户表','客户简称');
  end;

  View1KTDH.Visible := SameText(DefaDataBase,'JHMDATA');

  ValidDDH('');
end;

procedure TFrmBillYFEdt.ReWriteDDHInfo(DDH: string);
var
  Ywy:string;
  oldModi:Boolean;
begin
  if DDH='' then Exit;
  oldModi := Modi;
  Ywy := GetFldValue('订单号表','业务员名称','订单号='+addYH(DDH));
  cdsDtl.First;
  while not cdsDtl.Eof do begin
    SampleData(cdsDtl,'订单号',DDH);
    SampleData(cdsDtl,'业务员',Ywy);
    if cdsDtl.State in [dsInsert,dsEdit] then cdsDtl.Post;
    cdsDtl.Next;
  end;
  cdsDtl.First;
  Modi := oldModi;
end;

procedure TFrmBillYFEdt.SaveBtnClick(Sender: TObject);
var
  DDH:string;
begin
  DDH:= Trim(DDHBox.Text);
  if DDH='' then begin
    raise Exception.Create('要保存数据,必须输入订单号');
    Exit;
  end;
  ReWriteDDHInfo(DDH);  //重新更新订单号相关信息
  inherited;
end;

procedure TFrmBillYFEdt.ValidDDH(sDDH: string);
var
  Qry:TADOQuery;
begin
  if SameText('ZTEX',DefaDataBase)=True then Exit;
  if sDDH='' then begin
    if cdsDtl.Active then sDDH := GetSS(cdsDtl,'订单号');
  end;
  if sDDH='' then Exit;
  Qry := CreateAdoQ();
  try
    Qry.SQL.Text := 'Select * From 订单号表';
    Qry.SQL.Add('Where 订单号='+addYH(sDDH));
    Qry.Open;
//    if Qry.RecordCount>0 then begin
//      oldModi := Modi;
//      SampleData(cdsMain,'发票日期',Qry,'日期');
//      SampleData(cdsMain,'客户简称',Qry);
//      SampleData(cdsMain,'业务员名称',Qry);
//      Modi := oldModi;
//    end;
  finally
    Qry.Free;
  end;

end;

procedure TFrmBillYFEdt.View1FYMCPropertiesButtonClick(Sender: TObject);
var
  vDate:TDateTime;
  FYS,HDMC:String;
  sLst:TStrings;
  Idx:Integer;
  Mark:TBookmark;
begin
  inherited;
  HDMC := GetSS(cdsDtl,'货代名称');
  vDate := cdsDtl.FieldByName('日期').AsDateTime;
  FYS := SelTbl('F_费用项目','费用名称','','','*',True);
  if FYS='' then Exit;
  sLst := TStringList.Create;
  try
    Mark := cdsDtl.GetBookmark;
    SetStrToList(FYS,sLst,',');
    for Idx := 0 to sLst.Count - 1 do begin
      if Idx>0 then cdsDtl.Append;
      SampleData(cdsDtl,'费用名称',sLst.Strings[Idx]);
      SampleData(cdsDtl,'货代名称',HDMC);
      SampleData(cdsDtl,'日期',vDate,True);
    end;
    if cdsDtl.BookmarkValid(Mark) and (cdsDtl.RecordCount>0) then begin
      cdsDtl.GotoBookmark(Mark);
    end else begin
      cdsDtl.First;
    end;
  finally
    cdsDtl.FreeBookmark(Mark);
    sLst.Free;
  end;
end;

end.
