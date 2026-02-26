unit FClientEditFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, ADODB, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxMRUEdit, cxDBEdit, StdCtrls,
  dxPageControl, Mask, DBCtrls, DbHstEdit, Buttons, cxPC, cxGraphics;

type
  TFmFClientEdit = class(TFrame)
    AutoPanel1: TAutoPanel;
    Clients: TDataSource;
    Label1: TLabel;
    GbBox: TcxDBMRUEdit;
    CityBox: TcxDBMRUEdit;
    Label3: TLabel;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    DBEdit3: TDBEdit;
    dxPage: TdxPageControl;
    dxTabSheet1: TdxTabSheet;
    dxTabSheet2: TdxTabSheet;
    dxTabSheet3: TdxTabSheet;
    AutoPanel3: TAutoPanel;
    Label6: TLabel;
    DBEdit4: TDBEdit;
    Label7: TLabel;
    DBEdit5: TDBEdit;
    Label8: TLabel;
    DBEdit6: TDBEdit;
    Label9: TLabel;
    DBEdit7: TDBEdit;
    Label10: TLabel;
    DBEdit8: TDBEdit;
    Label11: TLabel;
    DBEdit9: TDBEdit;
    Label12: TLabel;
    DBEdit10: TDBEdit;
    Label15: TLabel;
    DBEdit11: TDBEdit;
    Label13: TLabel;
    DBMemo1: TDBMemo;
    Label14: TLabel;
    DBMemo2: TDBMemo;
    Label16: TLabel;
    DBMemo3: TDBMemo;
    AutoPanel4: TAutoPanel;
    Label17: TLabel;
    DBEdit12: TDBEdit;
    Label18: TLabel;
    DBEdit13: TDBEdit;
    Label19: TLabel;
    DBMemo4: TDBMemo;
    Label20: TLabel;
    DBEdit14: TDBEdit;
    Label21: TLabel;
    DBEdit15: TDBEdit;
    Label22: TLabel;
    DBEdit16: TDBEdit;
    Label23: TLabel;
    DBEdit17: TDBEdit;
    AutoPanel2: TAutoPanel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    sbtnSelectUseDept: TSpeedButton;
    DBMemo5: TDBMemo;
    DBHstEdit1: TDBHstEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    Label29: TLabel;
    DBMemo6: TDBMemo;
    Label30: TLabel;
    DBMemo7: TDBMemo;
    sbtnCopyDown: TSpeedButton;
    SpeedButton1: TSpeedButton;
    Label31: TLabel;
    SpeedButton2: TSpeedButton;
    DBMemo8: TDBMemo;
    procedure FrameStartDock(Sender: TObject;
      var DragObject: TDragDockObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses Sv_data;

{$R *.dfm}

procedure TFmFClientEdit.FrameStartDock(Sender: TObject;
  var DragObject: TDragDockObject);
begin
  DxPage.ActivePageIndex := 0 ;
end;

end.
