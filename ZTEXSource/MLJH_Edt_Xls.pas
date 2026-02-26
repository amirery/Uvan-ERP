unit MLJH_Edt_Xls;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, BaseEdtXls_Frm, Menus, StdActns, ActnList, ImgList, DB, ADODB,
  ExtCtrls, cxSSheet, StdCtrls, TB97Tlbr, TB97Ctls, TB97, Buttons, cxTextEdit,
  cxMaskEdit, cxButtonEdit, cxControls, cxContainer, cxEdit, cxLabel, AutoPnl,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TFrmMLJHEdt = class(TFrmBaseEdtXls)
    topPnl: TAutoPanel;
    Label2: TLabel;
    DDHBox: TcxDBTextEdit;
    Label3: TLabel;
    RQBox: TcxDBDateEdit;
    N1: TMenuItem;
    SaveAsDefaMnu: TMenuItem;
    LDExcelL1: TMenuItem;
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SaveAsDefaMnuClick(Sender: TObject);
    procedure pmSheetPopupPopup(Sender: TObject);
    procedure LDExcelL1Click(Sender: TObject);
    procedure cxSpreadBookSheetPopupMenu(Sender: TObject; X, Y: Integer);
  private
    { Private declarations }
    Procedure LoadDefaultData;  //装载默认内容
    procedure SaveAsDefaultData; //保存为默认内容
  public
    { Public declarations }
    procedure OpenData(sOpenNo:string); override;   //打开数据
  end;

var
  FrmMLJHEdt: TFrmMLJHEdt;

procedure OpenMLJHEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; OnLyView: Boolean = False);

implementation

uses
  Sv_Data, Values, MyPublic;

{$R *.dfm}

procedure OpenMLJHEdt(sOpenNo:string;ALinkTbl: TDataSet = Nil; OnLyView: Boolean = False);
begin
  FrmMLJHEdt := TFrmMLJHEdt.Create(Application.MainForm);
  FrmMLJHEdt.OpenNo := sOpenNO;
  FrmMLJHEdt.OnLyView := OnLyView;
  FrmMLJHEdt.LinkTbl := ALinkTbl;
  ShowMdiForm(FrmMLJHEdt, Application.MainForm);
end;

procedure TFrmMLJHEdt.cxSpreadBookSheetPopupMenu(Sender: TObject; X,
  Y: Integer);
begin
  inherited;
  ShowMessage(IntToStr(X)+','+Inttostr(Y));
end;

procedure TFrmMLJHEdt.FormCreate(Sender: TObject);
begin
  inherited;
  MainTbl := '面料计划' ; //主表名
  DtlTbl := '' ;  //明细表名
  KeyFld := '计划号' ;  //主表主键字段名
end;

procedure TFrmMLJHEdt.OpenData(sOpenNo: string);
var
  Strm:TMemoryStream;
begin
  inherited;
  if cdsMain.Active=False then Exit;
  if cdsMain.FieldByName('计划内容').IsNull then begin
    LoadDefaultData;  //装载默认内容
    Exit;
  end;
  Strm := TMemoryStream.Create;
  try
    TBlobField(cdsMain.FieldByName('计划内容')).SaveToStream(Strm);
    Strm.Position := 0 ;
    cxSpreadBook.LoadFromStream(Strm);
    cxSpreadBook.OnSetSelection(cxSpreadBook,cxSpreadBook.ActiveSheet);
    Modi := False;
  finally
    Strm.Free;
  end;
end;

procedure TFrmMLJHEdt.pmSheetPopupPopup(Sender: TObject);
begin
  inherited;
  actDeleteCells.Enabled := cdsMain.Active;
  actInsertCells.Enabled := cdsMain.Active;
  pmiDelete.Enabled := cdsMain.Active;
  pmiInsert.Enabled := cdsMain.Active;
  SaveAsDefaMnu.Enabled := cdsMain.Active and IsManager;
end;

procedure TFrmMLJHEdt.SaveBtnClick(Sender: TObject);
var
  Strm:TMemoryStream;
begin
   if cdsMain.Active=False then raise Exception.Create('数据集没有打开!');
   Strm := TMemoryStream.Create;
   try
     cxSpreadBook.SaveToStream(Strm);
     Strm.Position := 0;
     if not (cdsMain.State in [dsInsert,dsEdit]) then cdsMain.Edit;
     TBlobField(cdsMain.FieldByName('计划内容')).LoadFromStream(Strm);
     if cdsMain.State in [dsInsert,dsEdit] then cdsMain.Post;
   finally
     Strm.Free;
   end;
   inherited;  //继承以前的保存方法
end;

procedure TFrmMLJHEdt.SaveAsDefaMnuClick(Sender: TObject);
begin
  inherited;
  SaveAsDefaultData;   //保存为默认内容
end;

procedure TFrmMLJHEdt.LDExcelL1Click(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  if OpenDialog.Execute=False then Exit;
  sFile := OpenDialog.FileName;
  cxSpreadBook.LoadFromFile(sFile);
end;

procedure TFrmMLJHEdt.LoadDefaultData;  //装载默认内容
var
  Qry:TADOQuery;
  Strm:TMemoryStream;
begin
  Strm := TMemoryStream.Create;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * from S_默认条款或内容 ');
    Qry.SQL.Add('Where 主表名=' + AddYH(MainTbl) );
    Qry.Open;
    if Qry.IsEmpty=False then begin
      if Qry.FieldByName('默认内容').IsNull=False then begin
        TBlobField(Qry.FieldByName('默认内容')).SaveToStream(Strm);
        Strm.Position := 0;
        cxSpreadBook.LoadFromStream(Strm);
        cxSpreadBook.OnSetSelection(cxSpreadBook,cxSpreadBook.ActiveSheet);
      end;
    end;
  finally
    Strm.Free;
    Qry.Free;
  end;
end;

procedure TFrmMLJHEdt.SaveAsDefaultData;   //保存为默认内容
var
  Qry:TADOQuery;
  Strm:TMemoryStream;
begin
  Strm := TMemoryStream.Create;
  Qry := TADOQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * from S_默认条款或内容 ');
    Qry.SQL.Add('Where 主表名=' + AddYH(MainTbl) );
    Qry.Open;
    if Qry.IsEmpty then begin
      Qry.Append;
      SampleData(Qry,'主表名',MainTbl);
      SampleData(Qry,'最新修改人',PuserName);
      SampleData(Qry,'最新修改日期',Now);
      Qry.Post;
    end;
    cxSpreadBook.SaveToStream(Strm);
    Strm.Position := 0;
    if Not (Qry.State in [dsInsert,dsEdit]) then Qry.Edit;
    TBlobField(Qry.FieldByName('默认内容')).LoadFromStream(Strm);
    if Qry.State in [dsInsert,dsEdit] then Qry.Post;
    Qry.Close;
  finally
    Strm.Free;
    Qry.Free;
  end;
end;

end.
