unit SaveThread;

interface

Uses
  Windows, Forms, Classes, Graphics, ExtCtrls, Buttons,
  SysUtils, Sv_Data, Dialogs, ComCtrls, Messages,
  DB,ADODB, SaveProgressThread;

type
  TMyNotifyEvent = procedure(Sender: TObject;isSaveOk:Boolean) of object;

  PTblList = ^TTblList; //POP3帐户列表
  TTblList = Packed Record
    Tbl1:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl2:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl3:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl4:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl5:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl6:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl7:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
    Tbl8:TCustomADODataSet;  //要保存的表 TAdoDataSet 或 TAdoQuery
  End;


Type
  TSaveThread = Class(TThread)
  Private
    FOnTerminate:TMyNotifyEvent;
    saveBtn:TbitBtn;
    Tbl1:TADODataSet;
    Tbl2:TADODataSet;
    Tbl3:TADODataSet;
    Tbl4:TADODataSet;
    Tbl5:TADODataSet;
    Tbl6:TADODataSet;
    Tbl7:TADODataSet;
    Tbl8:TADODataSet;
    procedure CallTerminate;
    procedure DelOneBill(DelNo: string);
  Protected
    Procedure execute; Override;
  Public
    Constructor Create(aOnTerminate:TMyNotifyEvent;asaveBtn:TbitBtn;aTbl1,aTbl2,aTbl3,aTbl4,aTbl5,aTbl6,aTbl7,aTbl8:TADODataSet); Virtual;
    procedure DoTerminate; override;
  End;

var
  SaveOK:Boolean;

implementation

procedure TSaveThread.CallTerminate;
begin
  if Assigned(FOnTerminate) then FOnTerminate(Self,SaveOK);
end;

procedure TSaveThread.DoTerminate;
begin
  Synchronize(CallTerminate);
end;

Constructor TSaveThread.Create(aOnTerminate:TMyNotifyEvent;asaveBtn:TbitBtn;aTbl1,aTbl2,aTbl3,aTbl4,aTbl5,aTbl6,aTbl7,aTbl8:TADODataSet);
begin
  SaveOK:=False;
  saveBtn:=asaveBtn;
  Tbl1:=aTbl1;
  Tbl2:=aTbl2;
  Tbl3:=aTbl3;
  Tbl4:=aTbl4;
  Tbl5:=aTbl5;
  Tbl6:=aTbl6;
  Tbl7:=aTbl7;
  Tbl8:=aTbl8;
  FOnTerminate:=aOnTerminate;
  FreeOnTerminate := True;
  Inherited Create(False);
end;

procedure TSaveThread.DelOneBill(DelNo: string);
  //删除一个单证数据  //Add By Pgt
var
  Qry: TAdoQuery;
begin
  Qry := TAdoQuery.Create(nil);
  try
    Qry.Connection := SvData.ADOC;;
    Qry.SQL.Text := '删除单张单证 ''' + DelNo + '''';
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

Procedure TSaveThread.Execute;
var
  DelNo:string;
begin
  try
    SvData.ADOC.BeginTrans;
    try
      if Assigned(Tbl1) and (Tbl1.Active) then begin
        Tbl1.UpdateBatch();
      end;
      if Assigned(Tbl2) and (Tbl2.Active) then begin
        Tbl2.UpdateBatch();
      end;
      if Assigned(Tbl3) and (Tbl3.Active) then begin
        Tbl3.UpdateBatch();
      end;
      if Assigned(Tbl4) and (Tbl4.Active) then begin
        Tbl4.UpdateBatch();
      end;
      if Assigned(Tbl5) and (Tbl5.Active) then begin
        Tbl5.UpdateBatch();
      end;
      if Assigned(Tbl6) and (Tbl6.Active) then begin
        Tbl6.UpdateBatch();
      end;
      if Assigned(Tbl7) and (Tbl7.Active) then begin
        Tbl7.UpdateBatch();
      end;
      if Assigned(Tbl8) and (Tbl8.Active) then begin
        Tbl8.UpdateBatch();
      end;
      SvData.ADOC.CommitTrans;
      SaveOK:=True;
      saveBtn.Enabled:=False;
      EndSaveProssThread:=True;
    except
      SvData.ADOC.RollbackTrans;
//      if Tbl1.FindField('发票号')<>nil then begin
//        DelNo:=Trim(Tbl1.FieldByName('发票号').AsString);
//        DelOneBill(DelNo);
//      end;
      if SaveAgain(Tbl1) and
         SaveAgain(Tbl2) and
         SaveAgain(Tbl3) and
         SaveAgain(Tbl4) and
         SaveAgain(Tbl5) and
         SaveAgain(Tbl6) and
         SaveAgain(Tbl7) and
         SaveAgain(Tbl8) then begin
           SaveOK:=True;
           saveBtn.Enabled:=False;
      end else begin
        EndSaveProssThread:=True;
        SaveOK:=False;
      end;
    end;
  finally
    EndSaveProssThread:=True;
  end;
end;

end.
