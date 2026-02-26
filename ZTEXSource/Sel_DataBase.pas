unit Sel_DataBase;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, cxControls, cxContainer, cxEdit, cxGroupBox, cxRadioGroup,
  ExtCtrls, StdCtrls, Buttons, DB, ADODB;

type
  TFrmSelDB = class(TFrmBase)
    RdGrp: TcxRadioGroup;
    btn1: TBitBtn;
    btn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CurDbName:string;
    procedure FreshDbNameList;   //刷新数据库列表
  end;

var
  FrmSelDB: TFrmSelDB;

function SelDataBase():string;  //切换数据库，返回切换后的数据库名称

implementation

uses
  Sv_Data, MyPublic, Values, Config_sv, Login;

{$R *.dfm}

function SelDataBase():string;  //切换数据库，返回切换后的数据库名称
begin
  FrmSelDB := TFrmSelDB.Create(Application.MainForm);
  FrmSelDB.ShowModal;
  Result := FrmSelDB.CurDbName;
  FrmSelDB.Free;
end;

{ TFrmSelDB }

procedure TFrmSelDB.btn1Click(Sender: TObject);
var
  Kdx:Integer;
  sDB,sConn,oldDB,NewDB:string;
  isOK:Boolean;
begin
  inherited;
  Kdx := RdGrp.ItemIndex;
  if Kdx=-1 then begin
    MessageError('要切换数据库，请先选择目标数据库！');
    Exit;
  end;
  CurDbName := GetConnDBName(SvData.ADOC.ConnectionString);   //返回连接的数据库名称
  sDB := RdGrp.Properties.Items.Items[Kdx].Caption;
  if sDB=CurDbName then begin  //如果没换数据库
    ModalResult := mrOk;
    Exit;
  end;
  sConn := SvData.ADOC.ConnectionString;
  oldDB:= Format('Initial Catalog=%s;',[CurDbName]);
  NewDB:= Format('Initial Catalog=%s;',[sDB]);
  if Pos(oldDB,sConn)<=0 then begin
    MessageError(Format('错误：服务器连接串中未发现“%s”,请联系管理员检查！',[oldDB]));
    Exit;
  end;
  sConn := StringReplace(sConn,oldDB,NewDB,[rfIgnoreCase]);
  isOK:=False;
  try
    if SvData.ADOC.Connected then SvData.ADOC.Close;
    SvData.ADOC.ConnectionString := sConn;
    SvData.ADOC.Connected := True;
    isOK :=True;
    CurDbName := GetConnDBName(SvData.ADOC.ConnectionString);   //返回连接的数据库名称
    GetUserLogInfo(PuserName);  //获取用户的登录信息
    MessageInformation(Format('恭喜！已切换至数据库“%s”。',[sDB]));
  except on E: Exception do
    MessageError('错误：'+E.Message);
  end;
  if isOK then begin
    ModalResult := mrOk;
  end;
end;

procedure TFrmSelDB.FormShow(Sender: TObject);
begin
  inherited;
  FreshDbNameList;    //刷新数据库列表
end;

procedure TFrmSelDB.FreshDbNameList;    //刷新数据库列表
var
  Qry:TADOQuery;
  DName,thisDB:string;
  Idx:Integer;
  Itm:TcxRadioGroupItem;
begin
  thisDB := Copy(GetConnDBName(SvData.ADOC.ConnectionString),1,4);
  Qry := TADOQuery.Create(Self);
  try
    RdGrp.Properties.Items.Clear;
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('SELECT name FROM sys.databases ');
    Qry.SQL.Add('Where name like '+AddYH(Copy(thisDB,1,2)+'%') );
    Qry.SQL.Add('ORDER BY name ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      DName := GetSS(Qry,'name');
      Itm := RdGrp.Properties.Items.Add;
      Itm.Caption := DName;
      Qry.Next;
    end;
    Qry.Close;
    thisDB := GetConnDBName(SvData.ADOC.ConnectionString);
    for Idx := 0 to RdGrp.Properties.Items.Count - 1 do begin
      if SameText(thisDB,RdGrp.Properties.Items.Items[Idx].Caption)=True then begin
        RdGrp.ItemIndex := Idx;
        Break;
      end;
    end;
    CurDbName := thisDB;
  finally
    Qry.Free;
  end;
end;

end.
