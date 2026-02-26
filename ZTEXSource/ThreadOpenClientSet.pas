unit ThreadOpenClientSet;    //用线程打开数据集

interface

uses
  Windows, Forms, Classes, SysUtils, StdCtrls, cxCheckListBox, DB, ADODB,
  Dialogs, DateUtils, DBClient, Provider, AutoPnl, ComCtrls, SyncObjs, ExtCtrls,
  cxGridDBBandedTableView;

type
  TOpenDataThread = class(TThread)
  private
    CSet:TClientDataSet;
    MsgPnl:TAutoPanel;
    PBar:TProgressBar;
    SQLStr:string;
    View1:TcxGridDBBandedTableView;
  protected
    procedure Execute; override;
  public
    constructor Create(ASet:TClientDataSet;ASQLStr:string;AMsgPnl:TAutoPanel;APBar:TProgressBar;AView1:TcxGridDBBandedTableView);
  end;

  TOpenTimerThread = class(TThread)
  private
    FTimer:TTimer;
    Interval:Integer;
    CSet:TClientDataSet;
    MsgPnl:TAutoPanel;
    PBar:TProgressBar;
    SQLStr:string;
    View1:TcxGridDBBandedTableView;
    procedure MyFreshTimer(Sender: TObject);
  protected
    procedure Execute; override;
  public
    constructor Create(ASet:TClientDataSet;ASQLStr:string;AInterval:Integer;AMsgPnl:TAutoPanel;APBar:TProgressBar;AView1:TcxGridDBBandedTableView);
  end;


function OpenClientDataSet(ACSet:TClientDataSet;ASQLStr:string):Integer;  overload; //返回打开的记录数,-1表示打开失败
function OpenClientDataSet(ACSet:TClientDataSet;ASQLList:Tstrings):Integer;  overload; //返回打开的记录数,-1表示打开失败

procedure OpenClientByThread(ASet:TClientDataSet;ASQLStr:string;AInterval:Integer;AMsgPnl:TAutoPanel;APBar:TProgressBar;AView1:TcxGridDBBandedTableView);

Var
  LockOpenCDS:TCriticalSection;   //打开TClientDataset数据的锁
  ThdOpenisRuning:Boolean;        //打开数据的线程是否正在运行中


implementation

uses Sv_Data, MyPublic;


function OpenClientDataSet(ACSet:TClientDataSet;ASQLStr:string):Integer;  overload; //返回打开的记录数,-1表示打开失败
var
  Qry:TADOQuery;
  Pvd:TDataSetProvider;
begin
  LockOpenCDS.Acquire;   //打开TClientDataset数据的锁
  try
    Result:=-1;
    if ADOConnectFailed=False then Begin
      Qry:=CreateAdoQ();
      Pvd:=TDataSetProvider.Create(nil);
      try
        Pvd.DataSet:=Qry;
        Qry.SQL.Text:=ASQLStr;
        try
          Qry.Open;

          if ACSet.Active then ACSet.Close;

          ACSet.Data:=Pvd.Data;
          ACSet.Open;
//          ACSet.CommandText:=ASQLStr;
          Result:=ACSet.RecordCount;
        except on E: Exception do
          WriteLog(E.Message);
        end;
      finally
        Qry.Free;
        Pvd.Free;
      end;
    End;
  finally
    LockOpenCDS.Release;
  end;
end;

function OpenClientDataSet(ACSet:TClientDataSet;ASQLList:Tstrings):Integer;  overload; //返回打开的记录数,-1表示打开失败
begin
  Result:=OpenClientDataSet(ACSet,ASQLList.Text);
end;


{ TOpenTimerThread }

procedure OpenClientByThread(ASet:TClientDataSet;ASQLStr:string;AInterval:Integer;AMsgPnl:TAutoPanel;APBar:TProgressBar;AView1:TcxGridDBBandedTableView);
var
  TimerThd:TOpenTimerThread;
  TimHandle:THandle;
begin
  if AInterval<=0 then AInterval:=200;
  TimerThd:=TOpenTimerThread.Create(ASet,ASQLStr,AInterval,AMsgPnl,APBar,AView1);
  TimHandle:=TimerThd.Handle;
  TimerThd.FreeOnTerminate:=True;
  TimerThd.Resume;  //启动线程
  WaitForSingleObject(TimHandle, INFINITE);    //等待线程结束
end;

constructor TOpenTimerThread.Create(ASet: TClientDataSet; ASQLStr: string; AInterval: Integer; AMsgPnl: TAutoPanel; APBar: TProgressBar;AView1:TcxGridDBBandedTableView);
begin
  inherited Create(False);
  CSet:=ASet;
  SQLStr:=ASQLStr;
  Interval:=AInterval;
  MsgPnl:=AMsgPnl;
  PBar:=APBar;
  View1:=AView1;
  FTimer:=TTimer.Create(nil);
  FTimer.Interval:=AInterval;
  FTimer.OnTimer:=MyFreshTimer;
end;

procedure TOpenTimerThread.Execute;
var
  ThdOpen:TOpenDataThread;
//  ThdHandle:THandle;
begin
  inherited;
  FTimer.Enabled:=True;

//  OpenClientDataSet(CSet,SQLStr);
  ThdOpenisRuning:=True;
  
  ThdOpen:=TOpenDataThread.Create(CSet,SQLStr,MsgPnl,PBar,View1);
//  ThdHandle:=ThdOpen.Handle;
  ThdOpen.FreeOnTerminate:=True;
  ThdOpen.Resume; // 启动线程

  while ThdOpenisRuning=True do begin
    Sleep(100);
    PBar.Position:=PBar.Position+1;
    if PBar.Position=PBar.Max then PBar.Position:=10;
    PBar.Update;
//    Application.ProcessMessages;
  end;
//  WaitForSingleObject(ThdHandle, INFINITE);  //等待线程结束

//  if Assigned(MsgPnl) then MsgPnl.HidePnl(3000);
  
  FTimer.Free;
end;

procedure TOpenTimerThread.MyFreshTimer(Sender: TObject);
begin
  if Assigned(PBar) and Assigned(MsgPnl) and MsgPnl.Visible then begin
    PBar.Position:=PBar.Position+1;
    PBar.Update;
    if PBar.Position=PBar.Max then begin
      PBar.Position:=0;
    end;
  end;
end;

{ TOpenDataThread }

constructor TOpenDataThread.Create(ASet: TClientDataSet; ASQLStr: string; AMsgPnl: TAutoPanel; APBar: TProgressBar;AView1:TcxGridDBBandedTableView);
begin
  inherited Create(False);
  CSet:=ASet;
  SQLStr:=ASQLStr;
  MsgPnl:=AMsgPnl;
  PBar:=APBar;
  View1:=AView1;
end;

procedure TOpenDataThread.Execute;
begin
  inherited;
  ThdOpenisRuning:=True;  //线程正在运行中
  try
    OpenClientDataSet(CSet,SQLStr);  //打开数据集
  finally
    ThdOpenisRuning:=False;  //打开数据的线程已运行结束
  end;
end;


initialization
  LockOpenCDS:=TCriticalSection.Create;

finalization
  LockOpenCDS.Free;


end.
