unit BjdInport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxSplitter, VirtualTrees, Pgt_Controls, PgtPanel;

type
  TFrmBjdInport = class(TForm)
    cxSplitter1: TcxSplitter;
    PgtPanel1: TPgtPanel;
    Vst: TVirtualStringTree;
  private
    { Private declarations }
  public
    { Public declarations }
    Khmc:String;   //附属的客户名称
  end;

var
  FrmBjdInport: TFrmBjdInport;

implementation

{$R *.dfm}

end.
