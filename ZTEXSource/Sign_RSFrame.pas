unit Sign_RSFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ComCtrls, cxControls, cxContainer, cxListView, DB, ADODB;

type
  TFrameSignRS = class(TFrame)
    cxListView1: TcxListView;
  private
    { Private declarations }
  public
    { Public declarations }
    BllName, KeyNo:string;
    procedure LoadSignHistory(vBllName,vKeyNo:string);   //载入审批历史记录
  end;

implementation

uses
  Sv_Data, MyPublic, Values, Sign_unit;

{$R *.dfm}

{ TFrameSignRS }

procedure TFrameSignRS.LoadSignHistory(vBllName,vKeyNo:string);   //载入审批历史记录
var
  Qry:TADOQuery;
  hasSign:Boolean;
  Lv:Integer;
  Itm:TListItem;
begin
  BllName := vBllName;
  KeyNo := vKeyNo;
  cxListView1.Align := alClient;
  Qry:=CreateAdoQ();
  Qry.SQL.Add('SELECT 签审级别,当前主审人,是否已审,签审结论,签审日期,签审意见 ');
  Qry.SQL.Add('FROM 签审任务列表 ');
  Qry.SQL.Add('WHERE 单据名称=' + addYH(BllName) );
  Qry.SQL.Add('  AND 单据号码=' + addYH(KeyNo) );
  Qry.SQL.Add('  AND ISNULL(已删除,0)=0 ');
  Qry.SQL.Add('ORDER BY 签审级别 ASC,申请日期 ASC ');
  try
    cxListView1.Items.BeginUpdate;
    cxListView1.Items.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Lv := GetII(Qry,'签审级别');
      hasSign := GetBB(Qry,'是否已审');
      Itm := cxListView1.Items.Add;
      Itm.Caption := CnNum[Lv]+'级';
      Itm.SubItems.Add(GetSS(Qry,'当前主审人'));
      Itm.SubItems.Add(IIF(GetBB(Qry,'是否已审'),'√','-'));
      if hasSign then Begin
        Itm.SubItems.Add(GetSS(Qry,'签审结论'));
        Itm.SubItems.Add(FormatDateTime('mm-dd hh:nn',GetDD(Qry,'签审日期')));
        Itm.SubItems.Add(GetSS(Qry,'签审意见'));
      End;
      Qry.Next;
    end;
    Qry.Close;
  finally
    cxListView1.Items.EndUpdate;
    Qry.Free;
  end;
end;

end.
