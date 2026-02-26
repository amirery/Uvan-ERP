unit Data_Sync;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, cxControls, cxContainer, cxEdit, cxGroupBox, cxRadioGroup,
  ExtCtrls, cxCheckGroup, cxTextEdit, cxMemo, AutoPnl, StdCtrls, Buttons, Math,
  cxCheckBox, DB, ADODB;

type
  TMoveDirect=(MdCntoKm,MdKmtoCn,MDtoTest);

type
  TFrmDataSync = class(TFrmBase)
    cxRG1: TcxRadioGroup;
    cxCG1: TcxCheckGroup;
    cxGroupBox1: TcxGroupBox;
    cxMemo1: TcxMemo;
    PnlBottom: TAutoPanel;
    BtnStart: TBitBtn;
    BtnStop: TBitBtn;
    cxChkTest: TcxCheckBox;
    SpeedButton1: TSpeedButton;
    procedure cxCG1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BtnStartClick(Sender: TObject);
    procedure BtnStopClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
    function FindDDHItem(sDDH:string):TcxCheckGroupItem;  //搜索订单号返回Item
    procedure reCalcCxCG1Height;  //重新计算高度
  public
    { Public declarations }
  end;

var
  FrmDataSync: TFrmDataSync;

procedure SyncDataToServer(MvFx:TMoveDirect;DDHs:string;cxMemo:TcxMemo);   //同步数据
procedure SyncCPBToServer(MvFx:TMoveDirect;cxMemo:TcxMemo);   //同步产品表数据

implementation

uses
  Sv_Data, MyPublic, Values, Sel_DDH;

{$R *.dfm}

function TFrmDataSync.FindDDHItem(sDDH: string): TcxCheckGroupItem;   //搜索订单号返回Item
var
  Idx:Integer;
  Itm:TcxCheckGroupItem;
begin
  Result:=nil;
  for Idx:=0 to cxCG1.Properties.Items.Count-1 do begin
    Itm:=cxCG1.Properties.Items[Idx];
    if SameText(sDDH,Itm.Caption)=True then begin
      Result:=Itm;
      Break;
    end;
  end;
end;

procedure TFrmDataSync.FormCreate(Sender: TObject);
begin
  inherited;
  cxCG1.Properties.Items.Clear;
end;

procedure TFrmDataSync.reCalcCxCG1Height;     //重新计算高度
var
  vLine:Integer;
begin
  vLine:=Ceil(cxCG1.Properties.Items.Count div cxCG1.Properties.Columns);
  if vLine<1 then vLine:=1;
  cxCG1.Height:=64+vLine*40;
  Self.Update;
end;

procedure TFrmDataSync.BtnStartClick(Sender: TObject);
var
  DDHs:string;
  MvFx:TMoveDirect;
begin
  inherited;
  DDHs:=VarToStrDef(cxCG1.EditValue,'');
  if DDHs='' then begin
    MessageError('要同步,请先选择订单号!');
    Exit;
  end;
  if cxRG1.ItemIndex=0 then begin
    MvFx:=MdCntoKm;
  end else begin
    MvFx:=MdKmtoCn;
  end;
  if cxChkTest.Checked then MvFx:=MDtoTest;

  if MvFx=MDtoTest then begin
    if MessageYesCancel('当前是测试模式,确认要同步数据吗?')<>mrYes then Exit;
  end else begin
    if MessageYesCancel('模式:'+cxRg1.Properties.Items[cxRg1.ItemIndex].Caption+',确认要同步数据吗?')<>mrYes then Exit;
  end;
  cxMemo1.Style.Color:=clWhite;
  SyncDataToServer(MvFx,DDHs,cxMemo1);   //同步数据
end;

procedure TFrmDataSync.BtnStopClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmDataSync.SpeedButton1Click(Sender: TObject);
var
  MvFx:TMoveDirect;
begin
  inherited;
  if cxRG1.ItemIndex=0 then begin
    MvFx:=MdCntoKm;
  end else begin
    MvFx:=MdKmtoCn;
  end;
  if cxChkTest.Checked then MvFx:=MDtoTest;

  if MvFx=MDtoTest then begin
    if MessageYesCancel('当前是测试模式,确认要同步产品数据吗?')<>mrYes then Exit;
  end else begin
    if MessageYesCancel('模式:'+cxRg1.Properties.Items[cxRg1.ItemIndex].Caption+',确认要同步产品数据吗?')<>mrYes then Exit;
  end;
  cxMemo1.Style.Color:=clWhite;
  SyncCPBToServer(MvFx,cxMemo1);   //同步数据

end;

procedure TFrmDataSync.cxCG1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  DDHs,DDH,sValue:string;
  Idx:Integer;
  Itm:TcxCheckGroupItem;
begin
  inherited;
  if (Button=mbLeft) and (ssDouble in Shift) then begin   //如果是鼠标左键双击
    DDHs:=SelDDH(True);
    if DDHs='' then Exit;
    if cxCG1.Tag=0 then begin
      cxCG1.Clear;
      cxCG1.Tag:=1;
    end;
    DDHs:=StringReplace(DDHs,':','',[rfReplaceAll]);
    DDHs:=StringReplace(DDHs,',',';',[rfReplaceAll]);
    SetStrToList(DDHs,DList,';');
    for Idx:=0 to DList.Count-1 do begin
      DDH:=DList.Strings[Idx];
      Itm:=FindDDHItem(DDH);   //搜索订单号返回Item
      if Itm=nil then begin
        Itm:=cxCG1.Properties.Items.Add;
        Itm.Caption:=DDH;
        Itm.DisplayName:=DDH;
        sValue:=VarToStrDef(cxCG1.EditValue,'');
        if sValue='' then sValue:=':';
        if Length(sValue)>1 then sValue:=sValue+';';
        sValue:=sValue+DDH;
        cxCG1.EditValue:=sValue;
      end;
    end;
    reCalcCxCG1Height;  //重新计算高度
  end;
end;

procedure SetConStr(MvFx:TMoveDirect;cxMemo:TcxMemo;out ConStrA,ConStrB:string);
var
  svA,svB,dbA,dbB:string;
begin    //Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=True;User ID=sa;Initial Catalog=ZTEX;Data Source=115.239.172.254;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Encryption for Data=False;Tag with column collation when possible=False
  case MvFx of
    MdCntoKm:
      begin
        svA:='115.239.172.254';
        svB:='119.15.84.110';
        dbA:='ZTEX';
        dbB:='ZTEX';
      end;
    MdKmtoCn:
      begin
        svA:='119.15.84.110';
        svB:='115.239.172.254';
        dbA:='ZTEX';
        dbB:='ZTEX';
      end;
    MDtoTest:
      begin
        svA:='115.239.172.254';
        svB:='115.239.172.254';
        dbA:='ZTEX';
        dbB:='ZTEXtemp';
      end;
  end;
  ConStrA:='Provider=SQLOLEDB.1;Persist Security Info=True;User ID=sa;Password=ztex884821;';
  ConStrA:=ConStrA+'Data Source='+svA+';';     //服务器名称
  ConStrA:=ConStrA+'Initial Catalog='+dbA+';'; //数据库名

  ConStrB:='Provider=SQLOLEDB.1;Persist Security Info=True;User ID=sa;Password=ztex884821;';
  ConStrB:=ConStrB+'Data Source='+svB+';';     //服务器名称
  ConStrB:=ConStrB+'Initial Catalog='+dbB+';'; //数据库名
end;

procedure ConnectSrvAB(AdoA,AdoB:TADOConnection;cxMemo:TcxMemo);   //连接AB数据库
begin
  try
    AdoA.Connected:=True;
    cxMemo.Lines.Add('A服务器连接成功.');
    AdoB.Connected:=True;
    cxMemo.Lines.Add('B服务器连接成功.');
    cxMemo.Update;
  except on E: Exception do
    cxMemo.Lines.Add('错误:'+E.Message);
  end;
  cxMemo.Update;
end;

procedure SyncDDHData(AdoA,AdoB:TADOConnection;vList:TStringList;cxMemo:TcxMemo);    //同步订单号表
var
  DDHs,DDH:string;
  QryA,QryB:TADOQuery;
  Cnt:Integer;
begin
  QryA:=CreateAdoQ(AdoA);
  QryB:=CreateAdoQ(AdoB,ltOptimistic);
  try
    DDHs:=ListToArrayString(vList);
    QryA.SQL.Text:='SELECT * FROM 订单号表 WHERE 订单号 IN '+DDHs;
    QryB.SQL.Text:='SELECT * FROM 订单号表 WHERE 订单号 IN '+DDHs;
    try
      cxMemo.Lines.Add('正在同步订单号表数据');
      QryA.Open;
      QryB.Open;
      QryA.First;
      Cnt:=0;
      while not QryA.Eof do begin
        DDH:=GetSS(QryA,'订单号');
        cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步订单号[%s]的数据',[DDH]);
        cxMemo.Update;
        if QryB.Locate('订单号',DDH,[])=False then begin
          QryB.Append;
        end;
        CopyRecord(QryA,QryB,'ID',True);
        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        Inc(Cnt);
        QryA.Next;
      end;
      cxMemo.Lines.Add(Format('订单号表已同步 %d 行记录',[Cnt]));
    except on E: Exception do
      cxMemo.Lines.Add('同步订单号表错误:'+E.Message);
    end;
    cxMemo.Update;
  finally
    QryA.Free;
    QryB.Free;
  end;
end;

procedure SyncWxHTData(AdoA,AdoB:TADOConnection;vList:TStringList;cxMemo:TcxMemo);    //同步外销合同表
var
  DDHs,Hth,Mxuuid:string;
  QryA,QryAmx,QryB,QryBmx:TADOQuery;
  Cnt:Integer;
begin
  QryA:=CreateAdoQ(AdoA);
  QryAmx:=CreateAdoQ(AdoA);
  QryB:=CreateAdoQ(AdoB,ltOptimistic);
  QryBmx:=CreateAdoQ(AdoB,ltOptimistic);
  try
    DDHs:=ListToArrayString(vList);
    QryA.SQL.Text:='SELECT * FROM 外销合同 WHERE 订单号 IN '+DDHs;
    QryB.SQL.Text:='SELECT * FROM 外销合同 WHERE 订单号 IN '+DDHs;
    try
      cxMemo.Lines.Add('正在同步外销合同数据');
      QryA.Open;
      QryB.Open;
      QryA.First;
      Cnt:=0;
      while not QryA.Eof do begin
        Hth:=GetSS(QryA,'合同号');
        cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步合同号[%s]的数据',[Hth]);
        cxMemo.Update;
        if QryB.Locate('合同号',Hth,[])=False then begin
          QryB.Append;
        end;
        CopyRecord(QryA,QryB,'ID',True);
        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        if QryAmx.Active then QryAmx.Close;
        if QryBmx.Active then QryBmx.Close;
        QryAmx.SQL.Text:='SELECT * FROM 外销合同明细 WHERE 合同号='+AddYH(Hth);
        QryBmx.SQL.Text:='SELECT * FROM 外销合同明细 WHERE 合同号='+AddYH(Hth);
        QryAmx.Open;
        QryBmx.Open;
        QryAmx.First;
        while not QryAmx.Eof do begin
          Mxuuid:=GetSS(QryAmx,'htmxuuid');
          if QryBmx.Locate('htmxuuid',Mxuuid,[])=False then QryBmx.Append;
          CopyRecord(QryAmx,QryBmx,'ID');
          if QryBmx.State in [dsInsert,dsEdit] then QryBmx.Post;
          QryAmx.Next;
        end;
        QryBmx.First;
        while not QryBmx.Eof do begin
          Mxuuid:=GetSS(QryBmx,'htmxuuid');
          if QryAmx.Locate('htmxuuid',Mxuuid,[])=False then Begin
            QryBmx.Delete;
            Continue;
          End;
          QryBmx.Next;
        end;
        Inc(Cnt);
        QryA.Next;
      end;
      cxMemo.Lines.Add(Format('外销合同已同步 %d 个合同',[Cnt]));
    except on E: Exception do
      cxMemo.Lines.Add('同步外销合同错误:'+E.Message);
    end;
    cxMemo.Update;
  finally
    QryA.Free;
    QryB.Free;
  end;
end;

procedure SyncXsHTData(AdoA,AdoB:TADOConnection;vList:TStringList;cxMemo:TcxMemo);    //同步销售合同表
var
  DDHs,Hth,Mxuuid:string;
  QryA,QryAmx,QryB,QryBmx:TADOQuery;
  Cnt:Integer;
begin
  QryA:=CreateAdoQ(AdoA);
  QryAmx:=CreateAdoQ(AdoA);
  QryB:=CreateAdoQ(AdoB,ltOptimistic);
  QryBmx:=CreateAdoQ(AdoB,ltOptimistic);
  try
    DDHs:=ListToArrayString(vList);
    QryA.SQL.Text:='SELECT * FROM 销售合同 WHERE 订单号 IN '+DDHs;
    QryB.SQL.Text:='SELECT * FROM 销售合同 WHERE 订单号 IN '+DDHs;
    try
      cxMemo.Lines.Add('正在同步销售合同数据');
      QryA.Open;
      QryB.Open;
      QryA.First;
      Cnt:=0;
      while not QryA.Eof do begin
        Hth:=GetSS(QryA,'合同号');
        cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步销售合同合同号[%s]的数据',[Hth]);
        cxMemo.Update;
        if QryB.Locate('合同号',Hth,[])=False then begin
          QryB.Append;
        end;
        CopyRecord(QryA,QryB,'ID',True);
        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        if QryAmx.Active then QryAmx.Close;
        if QryBmx.Active then QryBmx.Close;
        QryAmx.SQL.Text:='SELECT * FROM 销售合同明细 WHERE 合同号='+AddYH(Hth);
        QryBmx.SQL.Text:='SELECT * FROM 销售合同明细 WHERE 合同号='+AddYH(Hth);
        QryAmx.Open;
        QryBmx.Open;
        QryAmx.First;
        while not QryAmx.Eof do begin
          Mxuuid:=GetSS(QryAmx,'htmxuuid');
          if QryBmx.Locate('htmxuuid',Mxuuid,[])=False then QryBmx.Append;
          CopyRecord(QryAmx,QryBmx,'ID');
          if QryBmx.State in [dsInsert,dsEdit] then QryBmx.Post;
          QryAmx.Next;
        end;
        QryBmx.First;
        while not QryBmx.Eof do begin
          Mxuuid:=GetSS(QryBmx,'htmxuuid');
          if QryAmx.Locate('htmxuuid',Mxuuid,[])=False then Begin
            QryBmx.Delete;
            Continue;
          End;
          QryBmx.Next;
        end;
        Inc(Cnt);
        QryA.Next;
      end;
      cxMemo.Lines.Add(Format('销售合同已同步 %d 个合同',[Cnt]));
    except on E: Exception do
      cxMemo.Lines.Add('同步销售合同错误:'+E.Message);
    end;
    cxMemo.Update;
  finally
    QryA.Free;
    QryB.Free;
  end;
end;

procedure SyncCgHTData(AdoA,AdoB:TADOConnection;vList:TStringList;cxMemo:TcxMemo);    //同步采购合同表
var
  DDHs,Hth:string;
  QryA,QryAmx,QryB,QryBmx:TADOQuery;
  Cnt:Integer;
begin
  QryA:=CreateAdoQ(AdoA);
  QryAmx:=CreateAdoQ(AdoA);
  QryB:=CreateAdoQ(AdoB,ltOptimistic);
  QryBmx:=CreateAdoQ(AdoB,ltOptimistic);
  try
    DDHs:=ListToArrayString(vList);
    QryA.SQL.Text:='SELECT * FROM 采购加工合同 WHERE 订单号 IN '+DDHs;
    QryB.SQL.Text:='SELECT * FROM 采购加工合同 WHERE 订单号 IN '+DDHs;
    try
      cxMemo.Lines.Add('正在同步采购加工合同数据');
      QryA.Open;
      QryB.Open;
      QryA.First;
      Cnt:=0;
      while not QryA.Eof do begin
        Hth:=GetSS(QryA,'合同号');
        cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步采购合同合同号[%s]的数据',[Hth]);
        cxMemo.Update;
        if QryB.Locate('合同号',Hth,[])=False then begin
          QryB.Append;
        end;
        CopyRecord(QryA,QryB,'ID',True);
        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        if QryAmx.Active then QryAmx.Close;
        if QryBmx.Active then QryBmx.Close;
        QryAmx.SQL.Text:='SELECT * FROM 采购加工合同明细 WHERE 合同号='+AddYH(Hth);
        QryBmx.SQL.Text:='SELECT * FROM 采购加工合同明细 WHERE 合同号='+AddYH(Hth);
        QryAmx.Open;
        QryBmx.Open;
        QryBmx.First;
        while not QryBmx.Eof do QryBmx.Delete;    //删除原有数据
        QryAmx.First;
        while not QryAmx.Eof do begin
          QryBmx.Append;
          CopyRecord(QryAmx,QryBmx,'ID');
          if QryBmx.State in [dsInsert,dsEdit] then QryBmx.Post;
          QryAmx.Next;
        end;
        Inc(Cnt);
        QryA.Next;
      end;
      cxMemo.Lines.Add(Format('采购合同已同步 %d 个合同',[Cnt]));
    except on E: Exception do
      cxMemo.Lines.Add('同步采购合同错误:'+E.Message);
    end;
    cxMemo.Update;
  finally
    QryA.Free;
    QryB.Free;
  end;
end;

procedure SyncCtdData(AdoA,AdoB:TADOConnection;vList:TStringList;cxMemo:TcxMemo);    //同步生产传递单表
var
  DDHs,Hth,Mxuuid:string;
  QryA,QryAmx,QryB,QryBmx:TADOQuery;
  Cnt:Integer;
begin
  QryA:=CreateAdoQ(AdoA);
  QryAmx:=CreateAdoQ(AdoA);
  QryB:=CreateAdoQ(AdoB,ltOptimistic);
  QryBmx:=CreateAdoQ(AdoB,ltOptimistic);
  try
    DDHs:=ListToArrayString(vList);
    QryA.SQL.Text:='SELECT * FROM 生产传递单 WHERE 订单号 IN '+DDHs;
    QryB.SQL.Text:='SELECT * FROM 生产传递单 WHERE 订单号 IN '+DDHs;
    try
      cxMemo.Lines.Add('正在同步生产传递单数据');
      QryA.Open;
      QryB.Open;
      QryA.First;
      Cnt:=0;
      while not QryA.Eof do begin
        Hth:=GetSS(QryA,'生产传递单号');
        cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步传递单号[%s]的数据',[Hth]);
        cxMemo.Update;
        if QryB.Locate('生产传递单号',Hth,[])=False then begin
          QryB.Append;
        end;
        CopyRecord(QryA,QryB,'ID',True);
        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        if QryAmx.Active then QryAmx.Close;
        if QryBmx.Active then QryBmx.Close;
        QryAmx.SQL.Text:='SELECT * FROM 生产传递单明细 WHERE 生产传递单号='+AddYH(Hth);
        QryBmx.SQL.Text:='SELECT * FROM 生产传递单明细 WHERE 生产传递单号='+AddYH(Hth);
        QryAmx.Open;
        QryBmx.Open;
        QryAmx.First;
        while not QryAmx.Eof do begin
          Mxuuid:=GetSS(QryAmx,'UUID');
          cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步传递单号明细[%s]的数据',[Mxuuid]);
          cxMemo.Update;
          if QryBmx.Locate('UUID',Mxuuid,[])=False then begin
            QryBmx.Append;
          end;
          CopyRecord(QryAmx,QryBmx,'ID',True);
          SampleData(QryBmx,'UUID',Mxuuid);
          try
            if QryBmx.State in [dsInsert,dsEdit] then QryBmx.Post;
          except on E: Exception do
            CopyTo(QryBmx.FieldByName('UUID').AsString);
          end;
          QryAmx.Next;
        end;
//        QryBmx.First;
//        while not QryBmx.Eof do begin
//          Mxuuid:=GetSS(QryBmx,'UUID');
//          if QryAmx.Locate('UUID',Mxuuid,[])=False then Begin
//            QryBmx.Delete;
//            Continue;
//          End;
//          QryBmx.Next;
//        end;
        Inc(Cnt);
        QryA.Next;
      end;
      cxMemo.Lines.Add(Format('生产传递单已同步 %d 个',[Cnt]));
    except on E: Exception do
      cxMemo.Lines.Add('同步生产传递单错误:'+E.Message);
    end;
    cxMemo.Update;
  finally
    QryA.Free;
    QryB.Free;
  end;
end;

procedure SyncCPBData(AdoA,AdoB:TADOConnection;cxMemo:TcxMemo);    //同步产品表的数据
var
  CPBH:string;
  Qry0,QryA,QryB:TADOQuery;
  Cnt,nCnt:Integer;
begin
  Qry0:=CreateAdoQ(AdoB);
  QryA:=CreateAdoQ(AdoA);
  QryB:=CreateAdoQ(AdoB,ltOptimistic);
  try
    Qry0.SQL.Text:='SELECT DISTINCT 产品编号 FROM 生产传递单明细 WHERE 产品编号>SPACE(0) ORDER BY 产品编号';
    try
      Cnt:=0; nCnt:=0;
      cxMemo.Lines.Add('正在同步产品表的数据');
      Qry0.Open;
      Qry0.First;
      while not Qry0.Eof do begin
        CPBH:=GetSS(Qry0,'产品编号');
        cxMemo.Lines[cxMemo.Lines.Count-1]:=Format('正在同步产品[%s]的数据',[CPBH]);
        cxMemo.Update;
        if QryA.Active then QryA.Close;
        if QryB.Active then QryB.Close;
        QryA.SQL.Text:='SELECT * FROM 产品表 WHERE 产品编号='+addYH(CPBH);
        QryB.SQL.Text:='SELECT * FROM 产品表 WHERE 产品编号='+addYH(CPBH);
        QryA.Open;
        QryB.Open;
        if QryA.IsEmpty then Continue;
        Inc(Cnt);
        if QryB.RecordCount=0 then begin
          Inc(nCnt);
          QryB.Append;
        end;
        CopyRecord(QryA,QryB,'ID');
        if QryB.State in [dsInsert,dsEdit] then QryB.Post;
        Qry0.Next;
      end;

      cxMemo.Lines.Add(Format('产品表已同步 %d 个产品,其中新产品 %d 个.',[Cnt,nCnt]));
    except on E: Exception do
      cxMemo.Lines.Add('同步产品表错误:'+E.Message);
    end;
    cxMemo.Update;
  finally
    Qry0.Free;
    QryA.Free;
    QryB.Free;
  end;
end;


procedure SyncDataToServer(MvFx:TMoveDirect;DDHs:string;cxMemo:TcxMemo);   //同步数据
var
  AdoA,AdoB:TADOConnection;
  ConStrA,ConStrB:string;
begin
  SetStrToList(DDHs,GList,';');
  if GList.Count=0 then Exit;
  AdoA:=TADOConnection.Create(SvData);
  AdoB:=TADOConnection.Create(SvData);
  try
    SetConStr(MvFx,cxMemo,ConStrA,ConStrB);  //设置数据库连接串
    AdoA.LoginPrompt:=False;
    AdoB.LoginPrompt:=False;
    AdoA.ConnectionString:=ConStrA;
    AdoB.ConnectionString:=ConStrB;
    ConnectSrvAB(AdoA,AdoB,cxMemo);   //连接AB数据库
    if AdoA.Connected=False then Exit;
    if AdoB.Connected=False then Exit;
    SyncDDHData(AdoA,AdoB,GList,cxMemo);    //同步订单号表
    SyncWxHTData(AdoA,AdoB,GList,cxMemo);    //同步外销合同表
    SyncXsHTData(AdoA,AdoB,GList,cxMemo);    //同步销售合同表
    SyncCgHTData(AdoA,AdoB,GList,cxMemo);    //同步采购合同表
    SyncCtdData(AdoA,AdoB,GList,cxMemo);    //同步生产传递单表
    SyncCPBData(AdoA,AdoB,cxMemo);    //同步产品表的数据
    cxMemo.Lines.Add('恭喜,恭喜,数据同步已完成.');
    cxMemo.Style.Color:=clLime;
    cxMemo.Update;
  finally
    AdoA.Free;
    AdoB.Free;
  end;
end;

procedure SyncCPBToServer(MvFx:TMoveDirect;cxMemo:TcxMemo);   //同步产品表数据
var
  AdoA,AdoB:TADOConnection;
  ConStrA,ConStrB:string;
begin
  AdoA:=TADOConnection.Create(SvData);
  AdoB:=TADOConnection.Create(SvData);
  try
    SetConStr(MvFx,cxMemo,ConStrA,ConStrB);  //设置数据库连接串
    AdoA.LoginPrompt:=False;
    AdoB.LoginPrompt:=False;
    AdoA.ConnectionString:=ConStrA;
    AdoB.ConnectionString:=ConStrB;
    ConnectSrvAB(AdoA,AdoB,cxMemo);   //连接AB数据库
    if AdoA.Connected=False then Exit;
    if AdoB.Connected=False then Exit;
    SyncCPBData(AdoA,AdoB,cxMemo);    //同步产品表的数据
    cxMemo.Style.Color:=clLime;
    cxMemo.Update;
  finally
    AdoA.Free;
    AdoB.Free;
  end;
end;

end.
