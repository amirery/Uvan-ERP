unit Msg_Center;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxTextEdit, Menus, cxCheckBox, cxBlobEdit, TypePublic;

type
  TFrmMsgCenter = class(TFrmBase)
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cdsMsg: TADOQuery;
    dsMsg: TDataSource;
    View1XSLX: TcxGridDBColumn;
    View1XSTxt: TcxGridDBColumn;
    View1FXR: TcxGridDBColumn;
    View1FSSJ: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    OpenTimer: TTimer;
    PopupMenu1: TPopupMenu;
    HasReadMnu: TMenuItem;
    UnReadMnu: TMenuItem;
    N3: TMenuItem;
    SendMsgMnu: TMenuItem;
    View1HasRead: TcxGridDBColumn;
    N1: TMenuItem;
    freshMnu: TMenuItem;
    FreshTimer: TTimer;
    View1DJHM: TcxGridDBColumn;
    N2: TMenuItem;
    mnuOnlyLLD: TMenuItem;
    View1DJMC: TcxGridDBColumn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure HasReadMnuClick(Sender: TObject);
    procedure UnReadMnuClick(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure freshMnuClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FreshTimerTimer(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure mnuOnlyLLDClick(Sender: TObject);
  private
    { Private declarations }
    OldIDs:string;
    OpenIDs:TStrings;
    NewIDs:TStrings;
    ShowTag:Integer;
    procedure OpenData;
  public
    { Public declarations }
    ParentWin:TWinControl;   //父窗口控件
    OnlyLLD:Boolean;      //是否仅显示（未领料）领料料单消息)
  end;

var
  FrmMsgCenter: TFrmMsgCenter;

procedure LoadMsgCenter(PWin:TWinControl;ForceShow:Boolean=False;vOnlyLLD:Boolean=False);   //装载消息中心(父窗口控件；是否强制显示；是否仅显示（未领料）领料料单消息)


implementation

uses Sv_Data, Values, MyPublic, DDScCTDEdt, MLJH_Edt, FLJH_Edt, DsetOpr, CKDEdt_Frm, Wxht;

{$R *.dfm}

function GetLLDMsgCount():Integer;   //获取领料单消息的统计个数
var
  msgCnt:Integer;
  Qry:TADOQuery;
begin
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('Select Count(1) as 统计数 from S_消息中心 M ');
    Qry.SQL.Add('LEFT JOIN 出库单 C ON C.出库单号=M.单据号码 ');
    Qry.SQL.Add('Where 消息内容 like ''%提交领料单%'' ');
    Qry.SQL.Add('  and C.单据状态=''领料'' ');
    Qry.SQL.Add('  and M.收信人=' + addYH(PUserName) );

    Qry.Open;
    msgCnt := Qry.Fields[0].AsInteger;
    Result := msgCnt;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure LoadMsgCenter(PWin:TWinControl;ForceShow:Boolean=False;vOnlyLLD:Boolean=False);   //装载消息中心(父窗口控件；是否强制显示；是否仅显示（未领料）领料料单消息)
var
  msgCnt:Integer;
begin
  if Pos('仓库',PBMMC)>0 then begin
    vOnlyLLD := True;    //仓库人员强制仅显示领料单消息
  end;
  if ForceShow=False then begin   //如果不是强制显示，则检查是否有未读消息，如没有，则不显示面板
    if vOnlyLLD=False then begin
      msgCnt := GetRecCount('S_消息中心','单据号码','ISNULL(是否已读,0)=0 and 收信人='+addYH(PUserName));
    end else begin
      msgCnt := GetLLDMsgCount();   //获取领料单消息的统计个数
    end;
    if MsgCnt =0 then Exit;
  end;

  LockWindowUpdate(Application.MainForm.Handle);
  try
    FrmMsgCenter := TFrmMsgCenter.Create(Application);
    FrmMsgCenter.ParentWin := PWin;
    FrmMsgCenter.OnlyLLD := vOnlyLLD;
    FrmMsgCenter.BorderStyle := bsNone;
    FrmMsgCenter.Parent := PWin;
    FrmMsgCenter.Visible := True;
    FrmMsgCenter.Align := alClient;
    FrmMsgCenter.Show;
    FrmMsgCenter.Update;
    if PWin.Visible=False then begin
      PWin.Visible := True;
      PWin.BringToFront;
    end;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmMsgCenter.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  OpenData;
end;

procedure TFrmMsgCenter.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  mnuOnlyLLD.Checked := OnlyLLD;
end;

procedure TFrmMsgCenter.UnReadMnuClick(Sender: TObject);
var
  Kdx,Idx:Integer;
  ID,IDs:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  Kdx := View1.GetItemIndex('ID');
  if Kdx=-1 then Exit;
  IDs := '';
  for Idx := 0 to View1.Controller.SelectedRowCount -1 do begin
    ID := VarToStrDef(View1.Controller.SelectedRows[Idx].Values[Kdx],'0');
    if IDs<>'' then IDs := IDs+',';
    IDs := IDs + AddYH(ID);
  end;
  if IDs='' then Exit;
  IDs := '('+IDs+')';
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Update S_消息中心');
    Qry.SQL.Add('  Set 是否已读=0 ');
    Qry.SQL.Add('Where ID In '+IDS );
    Qry.ExecSQL;
    Kdx := View1.GetItemIndex('是否已读');
    if Kdx<>-1 then begin
      for Idx := 0 to View1.Controller.SelectedRowCount -1 do begin
        View1.Controller.SelectedRows[Idx].Values[Kdx] := False;
      end;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmMsgCenter.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  ID:string;
begin
  inherited;
  Kdx := View1.GetItemIndex('是否已读');
  if Kdx<>-1 then Begin
    if toB(AViewInfo.GridRecord.Values[Kdx]) =False then begin
      ACanvas.Font.Color := clBlue;
      ACanvas.Font.Style := [fsUnderline];
    end else begin
      ACanvas.Font.Color := clBlack;
      ACanvas.Font.Style := [];
    end;
  End;
  Kdx := View1.GetItemIndex('ID');
  if Kdx<>-1 then begin
    ID := VarToStrDef(AViewInfo.GridRecord.Values[Kdx],'');
    if NewIDs.IndexOf(ID)<>-1 then begin
      ACanvas.Brush.Color := clYellow;
    end;
  end;
end;

procedure TFrmMsgCenter.View1DblClick(Sender: TObject);
var
  DjMC,DJBH,sID:string;
begin
  inherited;
  DjMC := GetSS(cdsMsg,'单据名称');
  DJBH := GetSS(cdsMsg,'单据号码');
  sID  := GetSS(cdsMsg,'ID');
  RunSQL('UPDATE S_消息中心 SET 是否已读=1,读取时间=GETDATE() WHERE ID='+sID);
  DsetOpr.SampleData(cdsMsg,'是否已读',True);
  if cdsMsg.State in [dsInsert,dsEdit] then cdsMsg.Post;
  if (DJMC='') or (DJBH='') then Exit;
  if SameText('生产传递单',DjMC)=True then begin
    OpenDDScCTDEdt(DJBH,nil,btReadOnly);  //打开生产传递单
  end else
  if SameText('面料计划',DjMC)=True then begin
    OpenMLJHEdt(DJBH,nil,btReadOnly);  //打开面料计划
  end else
  if SameText('辅料计划主表',DjMC)=True then begin
    OpenFLJHEdt(DJBH,nil,btReadOnly);  //打开辅料计划
  end else
  if SameText('出库单',DjMC)=True then begin
    OpenCKDEdt(DJBH,nil,btForceEdit);  //打开出库单,强制可编辑
  end else
  if SameText('外销合同',DjMC)=True then begin
    OpenWxht(DJBH,nil,btReadOnly);  //打开外销合同
  end;
end;

procedure TFrmMsgCenter.FormCreate(Sender: TObject);
begin
  inherited;
  OpenIDs := TStringList.Create;
  NewIDs  := TStringList.Create;
end;

procedure TFrmMsgCenter.FormDestroy(Sender: TObject);
begin
  OpenIDs.Free;
  NewIDs.Free;
  inherited;
end;

procedure TFrmMsgCenter.freshMnuClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmMsgCenter.HasReadMnuClick(Sender: TObject);
var
  Kdx,Idx:Integer;
  ID,IDs:string;
  Qry:TADOQuery;
begin
  inherited;
  if View1.Controller.SelectedRowCount=0 then Exit;
  Kdx := View1.GetItemIndex('ID');
  if Kdx=-1 then Exit;
  IDs := '';
  for Idx := 0 to View1.Controller.SelectedRowCount -1 do begin
    ID := VarToStrDef(View1.Controller.SelectedRows[Idx].Values[Kdx],'0');
    if IDs<>'' then IDs := IDs+',';
    IDs := IDs + AddYH(ID);
  end;
  if IDs='' then Exit;
  IDs := '('+IDs+')';
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Update S_消息中心');
    Qry.SQL.Add('  Set 是否已读=1 ');
    Qry.SQL.Add('Where ID In '+IDS );
    Qry.ExecSQL;
    Kdx := View1.GetItemIndex('是否已读');
    if Kdx<>-1 then begin
      for Idx := 0 to View1.Controller.SelectedRowCount -1 do begin
        View1.Controller.SelectedRows[Idx].Values[Kdx] := True;
      end;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmMsgCenter.mnuOnlyLLDClick(Sender: TObject);
begin
  inherited;
  OnlyLLD := not OnlyLLD;
  OpenData;
end;

procedure TFrmMsgCenter.OpenData;
begin
  if cdsMsg.Active then cdsMsg.Close;
  cdsMsg.SQL.Clear;
  if OnlyLLD=False then Begin     //所有消息
    cdsMsg.SQL.Add('Select top 100 消息类型,消息内容,消息备注,发信人,发送时间,是否已读,单据名称,单据号码,ID From S_消息中心 ');
    cdsMsg.SQL.Add('Where (1=1) ');
    cdsMsg.SQL.Add('  and 收信人='+addYH(PUserName));
    cdsMsg.SQL.Add('  and ISNULL(是否已读,0)=0 ');
    cdsMsg.SQL.Add('Order By 发送时间 DESC ');
  End else begin    //仅查看领料单消息
    cdsMsg.SQL.Add('Select top 100 M.* from S_消息中心 M ');
    cdsMsg.SQL.Add('LEFT JOIN 出库单 C ON C.出库单号=M.单据号码 ');
    cdsMsg.SQL.Add('Where 消息内容 like ''%提交领料单%'' ');
    cdsMsg.SQL.Add('  and C.单据状态=''领料'' ');
//    cdsMsg.SQL.Add('  and ISNULL(是否已读,0)=0 ');
    cdsMsg.SQL.Add('  and M.收信人='+addYH(PUserName) );
  end;
  try
    cdsMsg.Open;
    OpenIDs.Clear;
    cdsMsg.DisableControls;
    cdsMsg.First;
    while not cdsMsg.Eof do begin
      OpenIDs.Add(GetSS(cdsMsg,'ID'));
      cdsMsg.Next;
    end;
    cdsMsg.First;
    cdsMsg.EnableControls;
//    if cdsMsg.RecordCount=0 then begin
//      if Assigned(ParentWin) and (ShowTag=0) then begin
//        if ParentWin is TForm then begin
//          (ParentWin as TForm).Close;
//        end else begin
//          ParentWin.Visible := False;
//        end;
//      end;
//    end else begin
//      if FreshTimer.Tag <> 0 then begin
//         if Assigned(ParentWin) then begin
//           ParentWin.Visible := True;   //强制显示提醒
//         end;
//      end;
//    end;
    ShowTag := ShowTag + 1;
    FreshTimer.Tag := 0 ;
    FreshTimer.Enabled := True;
  except
    CopyTo(cdsMsg.SQL.Text);
    ShowADOCError();
  end;
end;

procedure TFrmMsgCenter.FreshTimerTimer(Sender: TObject);
var
  Qry:TADOQuery;
  Ids:String;
  Idx:Integer;
begin
  inherited;
  Ids:='';
  for Idx := 0 to OpenIDs.Count - 1 do begin
    if Ids<>'' then Ids := Ids +',';
    Ids := Ids + AddYH(OpenIDs.Strings[Idx]);
  end;
  if Ids='' then Ids := AddYH('0');
  Ids := '('+Ids+')';
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    if OnlyLLD=False then begin
      Qry.SQL.Add('Select ID From S_消息中心' );
      Qry.SQL.Add('Where (1=1) ');
      Qry.SQL.Add('  and 收信人='+addYH(PUserName));
      Qry.SQL.Add('  and ISNULL(是否已读,0)=0 ');
      Qry.SQL.Add('  and not ID in '+ IDs);
    end else begin
      Qry.SQL.Add('Select M.ID from S_消息中心 M ');
      Qry.SQL.Add('LEFT JOIN 出库单 C ON C.出库单号=M.单据号码 ');
      Qry.SQL.Add('Where 消息内容 like ''%提交领料单%'' ');
      Qry.SQL.Add('  and C.单据状态=''领料'' ');
      Qry.SQL.Add('  and M.收信人='+addYH(PUserName));
      Qry.SQL.Add('  and ISNULL(是否已读,0)=0' );
      Qry.SQL.Add('  and not ID in '+ IDs);
    end;
    Qry.Open;
    if Qry.RecordCount>0 then begin
      NewIDs.Clear;
      Qry.First;
      while not Qry.Eof do begin
        NewIDs.Add(GetSS(Qry,'ID'));
        Qry.Next;
      end;
      FreshTimer.Tag := 1;
      if OldIDs<>NewIDs.Text then begin
        OldIDs := NewIDs.Text;  //记忆上次查询的IDS
        OpenData;  //重新刷新数据
      end;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

end.
