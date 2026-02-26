unit uProductPriceView;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  ExtCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid,
  StdCtrls, Buttons, ADODB, MyEdit, Pgt_controls, PgtPanel, Mask, DBCtrls,
  cxDataStorage, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TFrmProductPriceView = class(TForm)
    Panel1: TPanel;
    adqProduct: TADOQuery;
    dsProduct: TDataSource;
    Panel2: TPanel;
    PgtPanel1: TPgtPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    PgtPanel2: TPgtPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    PgtPanel3: TPgtPanel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    PgtPanel4: TPgtPanel;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    ADOQuery3: TADOQuery;
    ADOQuery4: TADOQuery;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    cxGrid1DBTableView1DBColumn: TcxGridDBColumn;
    cxGrid1DBTableView1DBColumn1: TcxGridDBColumn;
    cxGrid1DBTableView1DBColumn2: TcxGridDBColumn;
    cxGrid1DBTableView1DBColumn3: TcxGridDBColumn;
    cxGrid1DBTableView1DBColumn4: TcxGridDBColumn;
    cxGrid1DBTableView1DBColumn5: TcxGridDBColumn;
    cxGrid1DBTableView1DBColumn6: TcxGridDBColumn;
    cxGridDBTableView1DBColumn: TcxGridDBColumn;
    cxGridDBTableView1DBColumn1: TcxGridDBColumn;
    cxGridDBTableView1DBColumn2: TcxGridDBColumn;
    cxGridDBTableView1DBColumn4: TcxGridDBColumn;
    cxGridDBTableView1DBColumn5: TcxGridDBColumn;
    cxGridDBTableView1DBColumn6: TcxGridDBColumn;
    cxGridDBTableView1DBColumn7: TcxGridDBColumn;
    cxGridDBTableView1DBColumn8: TcxGridDBColumn;
    cxGridDBTableView1DBColumn9: TcxGridDBColumn;
    cxGridDBTableView2DBColumn: TcxGridDBColumn;
    cxGridDBTableView2DBColumn2: TcxGridDBColumn;
    cxGridDBTableView2DBColumn4: TcxGridDBColumn;
    cxGridDBTableView2DBColumn17: TcxGridDBColumn;
    cxGridDBTableView2DBColumn18: TcxGridDBColumn;
    cxGridDBTableView2DBColumn19: TcxGridDBColumn;
    cxGridDBTableView3DBColumn: TcxGridDBColumn;
    cxGridDBTableView3DBColumn6: TcxGridDBColumn;
    cxGridDBTableView3DBColumn8: TcxGridDBColumn;
    cxGridDBTableView3DBColumn9: TcxGridDBColumn;
    cxGridDBTableView3DBColumn14: TcxGridDBColumn;
    cxGridDBTableView3DBColumn15: TcxGridDBColumn;
    cxGridDBTableView3DBColumn16: TcxGridDBColumn;
    cxGridDBTableView3DBColumn17: TcxGridDBColumn;
    cxGridDBTableView3DBColumn18: TcxGridDBColumn;
    cxGridDBTableView3DBColumn19: TcxGridDBColumn;
    cxGridDBTableView2DBColumn1: TcxGridDBColumn;
    Splitter2: TSplitter;
    Splitter3: TSplitter;
    Splitter4: TSplitter;
    Panel3: TPanel;
    adqProductDSDesigner: TStringField;
    adqProductOEM: TStringField;
    adqProductDSDesigner2: TStringField;
    adqProductDSDesigner1: TStringField;
    adqProductDSDesigner22: TStringField;
    adqProductDSDesigner3: TStringField;
    adqProductDSDesigner4: TStringField;
    adqProductDSDesigner5: TStringField;
    adqProductDSDesigner6: TStringField;
    adqProductDSDesigner7: TStringField;
    adqProductDSDesigner8: TStringField;
    adqProductDSDesigner9: TStringField;
    adqProductDSDesigner10: TStringField;
    adqProductDSDesigner11: TFloatField;
    adqProductDSDesigner12: TFloatField;
    adqProductDSDesigner13: TFloatField;
    adqProductDSDesigner14: TStringField;
    adqProductDSDesigner23: TStringField;
    adqProductDSDesigner15: TMemoField;
    adqProductDSDesigner16: TBlobField;
    adqProductID: TAutoIncField;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    Label3: TLabel;
    DBEdit2: TDBEdit;
    SBtnProductInfo: TSpeedButton;
    Panel4: TPanel;
    sbtnExit: TSpeedButton;
    sbtnFind: TSpeedButton;
    BtnSelectProduct: TBitBtn;
    EditPID: TMyEdit;
    Label1: TLabel;
    adqtemp: TADOQuery;
    PopupMenu: TcxGridPopupMenu;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbtnFindClick(Sender: TObject);
    procedure BtnSelectProductClick(Sender: TObject);
    procedure sbtnExitClick(Sender: TObject);
    procedure EditPIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PgtPanel1DblClick(Sender: TObject);
    procedure SBtnProductInfoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmProductPriceView: TFrmProductPriceView;

implementation

uses Sv_Data, uSelectProduct, uProductEdit, uZMJPublic, Values;

{$R *.dfm}

procedure TFrmProductPriceView.FormCreate(Sender: TObject);
begin
    adqProduct.Prepared:=True;
    AdoQuery1.Prepared:=True;
    AdoQuery2.Prepared:=True;
    AdoQuery3.Prepared:=True;
    AdoQuery4.Prepared:=True;
end;

procedure TFrmProductPriceView.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
    adqProduct.Prepared:=False;
    AdoQuery1.Prepared:=False;
    AdoQuery2.Prepared:=False;
    AdoQuery3.Prepared:=False;
    AdoQuery4.Prepared:=False;

    Action:=cafree;

end;

procedure TFrmProductPriceView.sbtnFindClick(Sender: TObject);
var ss:string;
   procedure SearchProductPrice(adoQry:TAdoQuery);
   begin
      with adoQry do begin
          close;
          Parameters.ParamByName('PID').Value :=trim(EditPID.Text);
          Open;
      end;
   end;
begin
   if  trim(EditPID.Text)='' then exit;

   //
   if Not ZIsManager then begin
      ss:='';
      SS:=ZGetSomeOneValue(SvDAta.AdoC,'ProductTable','产品编号',' (产品编号='''+trim(EditPID.Text)+''')  And (使用部门 like ''%;'+Pbmmc+';%'')');
      if ss='' then begin
         Showmessage('您无权查看产品 ['+trim(EditPID.Text)+'] 的资料,或者些产品不存在!');
         Exit;
      end
   end;
   //


   with adqProduct  do begin
       Close;
       Parameters.ParamByName('PID').Value :=trim(EditPID.Text);
       Open;
   end;
   SearchProductPrice(AdoQuery1);
   SearchProductPrice(AdoQuery2);
   SearchProductPrice(AdoQuery3);
   SearchProductPrice(AdoQuery4);


end;

procedure TFrmProductPriceView.BtnSelectProductClick(Sender: TObject);
var TT:TStrings;
begin
  TT:=ShowSelProduct(Self);
  if Assigned(TT) then begin
     if TT.Count>0 then
        EditPID.Text:=TT[0];
     TT.Free;
  end;
end;

procedure TFrmProductPriceView.sbtnExitClick(Sender: TObject);
begin
   Close;
end;

procedure TFrmProductPriceView.EditPIDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key=13 then begin
      SBtnFind.Click;
      Key:=0;
   end;
end;



procedure TFrmProductPriceView.PgtPanel1DblClick(Sender: TObject);
var i:integer;
begin
   for i:=0 to ComponentCount-1 do begin
       if Components[i] is TPgtPanel then
          if Components[i].Name <> (Sender as  TPgtPanel).Name then begin
             (Components[i] as TPgtPanel).Height:=22;
             (Sender as  TPgtPanel).Height:=Panel2.Height-(22*3+3*3);
          end;
   end;

end;

procedure TFrmProductPriceView.SBtnProductInfoClick(Sender: TObject);
var NewForm:TFrmProductEdit;
begin
  if adqProduct.Active then begin
     if adqProduct.RecordCount<>1 then exit;
//****************
begin
   NewForm:=TFrmProductEdit.Create(Self);
   try
      with NewForm do begin
         PageControl1.ActivePageIndex:=0;
         dsEditProduct.DataSet:=Self.adqProduct;
         BtnImportImg.Enabled:=False;
         BtnOk.Enabled:=False;
         SetControlsReadOnly;
         ShowModal;
      end;
   finally
      NewForm.Free;
   end;
end;
//****************

  end;
end;

end.
