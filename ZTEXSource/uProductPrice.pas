unit uProductPrice;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, rxToolEdit, RXDBCtrl, DBCtrls, Mask, DB, ADODB;

type
  TFrmProductPrice = class(TForm)
    adsPrice_Temp: TADODataSet;
    dsPriceEdit: TDataSource;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBMemo1: TDBMemo;
    DBDateEdit1: TDBDateEdit;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    DBCBoxFID: TDBComboBox;
    BtnSelectFactory: TBitBtn;
    Label8: TLabel;
    DBEdit5: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure DBCBoxFIDChange(Sender: TObject);
    procedure BtnSelectFactoryClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
     procedure SetControlsReadOnly;

  end;

var
  FrmProductPrice: TFrmProductPrice;

implementation

uses Sv_Data , SelClient;

{$R *.dfm}

procedure TFrmProductPrice.SetControlsReadOnly;
var i:integer;
begin
   BtnOk.Enabled:=False;
   DBDateEdit1.Enabled:=False;
   for i:=0 to ComponentCount-1 do begin
      if (Components[i] is TDBEdit) then begin
         (Components[i] As TDBEdit).ReadOnly:=True;
         (Components[i] As TDBEdit).Color:=clBtnFace;
      end;

      if (Components[i] is TDBMemo) then begin
         (Components[i] As TDBMemo).ReadOnly:=True;
         (Components[i] As TDBMemo).Color:=clBtnFace;
      end;

      if (Components[i] is TDBCombobox) then begin
         (Components[i] As TDBCombobox).ReadOnly:=True;
         (Components[i] As TDBCombobox).Color:=clBtnFace;
      end;
   end;

end;

procedure TFrmProductPrice.FormCreate(Sender: TObject);
begin
  FreshComboBox(DBCBoxFID.items,'客户表','客户编号',' (国别=''中国'') And (ISNULL(删除,0)=0) ');
end;

procedure TFrmProductPrice.DBCBoxFIDChange(Sender: TObject);
begin
    if BtnOk.Enabled then begin
       with DBCBoxFID.DataSource.DataSet do begin
          if Active=False then exit;
          Edit;
          FieldByName('厂家名称').AsString:=GetFldValue('客户表' ,'客户名称',' 客户编号='''+trim(DBCBoxFID.Text)+'''');
       end;
    end;

end;

procedure TFrmProductPrice.BtnSelectFactoryClick(Sender: TObject);
var GV:String;
begin
   if Not BtnOk.Enabled then exit;
   GV:=Trim(MySelClient(True));
       with DBCBoxFID.DataSource.DataSet do begin
          if Active=False then exit;
          Edit;
          FieldByName('厂家编号').AsString:=GV;
          FieldByName('厂家名称').AsString:=GetFldValue('客户表' ,'客户名称',' 客户编号='''+trim(DBCBoxFID.Text)+'''');
       end;

end;

end.
