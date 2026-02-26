unit Sel_Bank;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, StdCtrls, AutoGrpBox, ExtCtrls, Buttons, cxControls, cxContainer, cxListBox, DB, ADODB;

type
  TFrmSelBank = class(TFrmBase)
    Grp1: TAutoGrpBox;
    BtnOk: TBitBtn;
    BtnExit: TBitBtn;
    cxListBox1: TcxListBox;
    OpenTimer: TTimer;
    BtnSet: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure OpenTimerTimer(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure cxListBox1DblClick(Sender: TObject);
    procedure BtnSetClick(Sender: TObject);
  private
    { Private declarations }
    FIDList:TStrings;
    procedure FreshListBox;  //刷新银行列表
  public
    { Public declarations }
    initBK:string;
    sZHTT,sYHMC:string;
  end;

var
  FrmSelBank: TFrmSelBank;

function SelBank(var ZHTT,YHMC:string):Boolean;  //选择银行(账户抬头，银行名称)

implementation

uses
  Sv_Data, MyPublic, Values, Dict_assistant;

{$R *.dfm}

function SelBank(var ZHTT,YHMC:string):Boolean;  //选择银行(账户抬头，银行名称)
begin
  Result := False;
  FrmSelBank := TFrmSelBank.Create(Application.MainForm);
  FrmSelBank.initBK := Format('%s|%s',[ZHTT,YHMC]);
  if FrmSelBank.ShowModal=mrOk then begin
    ZHTT := FrmSelBank.sZHTT;
    YHMC := FrmSelBank.sYHMC;
    Result := True;
  end;
  FrmSelBank.Free;
end;


{ TFrmSelBank }

procedure TFrmSelBank.BtnOkClick(Sender: TObject);
var
  Kdx,Pat:Integer;
  sID:string;
begin
  inherited;
  Kdx := cxListBox1.ItemIndex;
  if Kdx=-1 then begin
    MessageError('请先选择一个银行!');
    Exit;
  end;
  sID := FIDList.Strings[Kdx];
  if Pos('√',sID)>0 then  begin
    MessageError('请具体选择至一个银行!');
    Exit;
  end;
  Pat := Pos('|',sID);
  if Pat<=0 then begin
    MessageError(Format('意外："%s"中未包含|分隔字符,无法定位!',[sID]));
    Exit;
  end;
  sZHTT := Copy(sID,1,Pat-1);
  sYHMC := Copy(sID,Pat+1,Length(sID));
  ModalResult := mrOk;
end;

procedure TFrmSelBank.BtnSetClick(Sender: TObject);
begin
  inherited;
  OpenDict('开户银行');
  FreshListBox;  //刷新银行列表
end;

procedure TFrmSelBank.cxListBox1DblClick(Sender: TObject);
begin
  inherited;
  BtnOk.Click;
end;

procedure TFrmSelBank.FormCreate(Sender: TObject);
begin
  inherited;
  FIDList:=TStringList.Create;
end;

procedure TFrmSelBank.FormDestroy(Sender: TObject);
begin
  if Assigned(FIDList) then FreeAndNil(FIDList);
  inherited;
end;

procedure TFrmSelBank.FormResize(Sender: TObject);
begin
  inherited;
  Grp1.Width := Self.Width - ((Grp1.Left+8)*2);
  Grp1.Height := Self.Height - 123;
  BtnOk.Top := Self.Height - 84;
  BtnExit.Top := BtnOk.Top;
  BtnExit.Left := Self.Width - 207;
  BtnSet.Top := Self.Height - 69;
end;

procedure TFrmSelBank.FreshListBox; //刷新银行列表
var
  Qry:TADOQuery;
  oldTT,sTT,sBK,sID:string;
  toIdx:Integer;
begin
  Qry := CreateAdoQ();
  cxListBox1.Items.BeginUpdate;
  try
    Qry.SQL.Add('SELECT 账户抬头,银行名称,银行账号,ID FROM dbo.F_开户银行 ');
    Qry.SQL.Add('WHERE 账户抬头>SPACE(0) and 银行名称>SPACE(0) ');
    Qry.SQL.Add('ORDER BY 账户抬头,银行名称 ');
    oldTT := '!@#$';
    Qry.Open;
    Qry.First;
    FIDList.Clear;
    cxListBox1.Items.Clear;
    while not Qry.Eof do begin
      sTT := GetSS(Qry,'账户抬头');
      sBK := GetSS(Qry,'银行名称');
      sID := Format('%s|%s',[sTT,sBK]);
      if SameText(sTT,oldTT)=False then begin
        oldTT:=sTT;
        FIDList.Add('√ '+sID);
        cxListBox1.Items.Add(sTT);
      end;
      FIDList.Add(sID);
      cxListBox1.Items.Add('  ┗'+sBK);
      Qry.Next;
    end;
    toIdx := FIDList.IndexOf(initBK);
    if toIdx<0 then begin
      cxListBox1.ItemIndex:=0;
    end else begin
      cxListBox1.ItemIndex:=toIdx;
    end;
    Qry.Close;
  finally
    cxListBox1.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmSelBank.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  FreshListBox; //刷新银行列表
end;

end.
