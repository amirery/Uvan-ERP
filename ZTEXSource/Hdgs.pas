unit Hdgs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, DB, Mask, ExtCtrls, AutoPnl, ADODB, Grids,
  DBGridEh, Buttons, ActnList, DBActns;

type
  TFrmHdgs = class(TForm)
    Hdgs: TADOQuery;
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Hdgss: TDataSource;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    Label6: TLabel;
    DBEdit5: TDBEdit;
    Label7: TLabel;
    DBEdit6: TDBEdit;
    Label8: TLabel;
    DBEdit7: TDBEdit;
    Label9: TLabel;
    DBMemo2: TDBMemo;
    AutoPanel2: TAutoPanel;
    DBGridEh1: TDBGridEh;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    ActionList1: TActionList;
    DataSetPost1: TDataSetPost;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure HdgsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmHdgs: TFrmHdgs;

implementation

uses Sv_Data;

{$R *.dfm}

procedure TFrmHdgs.FormShow(Sender: TObject);
begin
  Hdgs.Open ;
end;

procedure TFrmHdgs.BitBtn1Click(Sender: TObject);
begin
  HdGs.Append ;
end;

procedure TFrmHdgs.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmHdgs.HdgsBeforePost(DataSet: TDataSet);
Var
  Bm:String;
begin
  Bm:=Trim(DataSet.FieldByName('±àÂë').AsString);
   

end;

end.
