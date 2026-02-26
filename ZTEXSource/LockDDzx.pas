unit LockDDzx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Pgt_Controls, PgtPanel, StdCtrls, ExtCtrls, AutoPnl, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Buttons, ADODB, siComp, siLngLnk;

type
  TFrmDDzxLock = class(TForm)
    leftPnl: TPgtPanel;
    ListBox1: TListBox;
    Splitter1: TSplitter;
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    LockBtn: TSpeedButton;
    unLockBtn: TSpeedButton;
    LockTbl: TADOQuery;
    LockTbls: TDataSource;
    LcokorUnBtn: TBitBtn;
    BitBtn1: TBitBtn;
    siLangLinked1: TsiLangLinked;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ListBox1Click(Sender: TObject);
    procedure LockBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure LcokorUnBtnClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FisLock:Boolean;
    FKeyTbl:string;
    procedure setIsLock(const Value:Boolean);
    procedure SetTblSQLText(KeyTbl:string);  //设置表查询的SQL语句
  public
    { Public declarations }
    property isLOCK:Boolean read FisLock Write SetisLock;
  end;

var
  FrmDDzxLock: TFrmDDzxLock;

implementation

uses MyPublic, Sv_Data, Values;

{$R *.dfm}

procedure TFrmDDzxLock.setIsLock(const Value:Boolean);
begin
  if Value then begin
    LcokorUnBtn.Caption:='解锁数据';
    LcokorUnBtn.Glyph.Assign(unLockBtn.Glyph);
    if lockBtn.Down=False then LockBtn.Down:=True;
    LockBtn.Font.Color:=clBlue;
    unLockBtn.Font.Color:=clBlack;
  end else begin
    LcokorUnBtn.Caption:='锁定数据';
    LcokorUnBtn.Glyph.Assign(LockBtn.Glyph);
    if unlockBtn.Down=False then unLockBtn.Down:=True;
    LockBtn.Font.Color:=clBlack;
    unLockBtn.Font.Color:=clBlue;
  end;
  if fIsLock=Value then exit;
  FisLock:=Value;
end;

procedure TFrmDDzxLock.FormCreate(Sender: TObject);
begin
  isLock:=False;
end;

procedure TFrmDDzxLock.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_F4 then begin
    CopyTo(LockTbl.SQL.Text);
    ShowMessage(LockTbl.SQL.Text);
  end;
end;

procedure TFrmDDzxLock.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if FormStyle=fsMdiChild then Action:=caFree;
end;

procedure TFrmDDzxLock.SetTblSQLText(KeyTbl:string);  //设置表查询的SQL语句
var
  Qry:TADOQuery;
  FldList:TStrings;
  Idx:Integer;
  sName,Flds,KeyFld,Cond:string;
begin
  if KeyTbl='' then Exit;
  KeyFld:='';
  FKeyTbl:=KeyTbl;
  FldList:=TStringList.Create;
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection:=SvData.ADOC;
    Qry.LockType:=ltBatchOptimistic;
    Qry.SQL.Text:='select name,xtype,id From dbo.syscolumns';
    Qry.SQL.Add(' where id in (Select id from dbo.sysobjects where name='+addYH(KeyTbl)+')');
    Qry.SQL.Add('order by colorder');
    try
      Qry.Open;
      Qry.First;
      Idx:=0;
      while not Qry.Eof do begin
        Inc(Idx);
        sName:=Trim(Qry.Fields[0].AsString);
        if Idx=1 then KeyFld:=sName;
        if SameText(sName,'ID') then sName:=UpperCase(sName);
        FldList.Add(sName);
        Qry.Next;
        if Idx>6 then Break;
      end;
      if (FldList.IndexOf('业务员名称')=-1) and Qry.Locate('name','业务员名称',[]) then begin
        FldList.Add('业务员名称');
      end;
      if (FldList.IndexOf('部门名称')=-1) and Qry.Locate('name','部门名称',[]) then begin
        FldList.Add('部门名称');
      end;
      if (FldList.IndexOf('锁定')=-1) and Qry.Locate('name','锁定',[]) then begin
        FldList.Add('锁定');
      end;
      Idx:=FldList.IndexOf('ID');
      if Idx<>-1 then FldList.Delete(Idx);
      if Qry.Locate('name','ID',[]) then begin
        FldList.Add('ID');
      end;
      Flds:='';
      for Idx:=0 to FldList.Count-1 do begin
        if Flds<>'' then Flds:=Flds+',';
        Flds:=Flds+FldList.Strings[Idx];
      end;
      if Flds<>'' then begin
        if LockTbl.Active then LockTbl.Close;
        LockTbl.SQL.Clear;
        LockTbl.SQL.Text:='Select '+Flds+' From '+KeyTbl;
        LockTbl.SQL.Add('Where isNULL(锁定,0)='+IIF(isLock,'1','0'));

        Case ViewDataType Of //查询数据的级别: 0:全部;1:部门;2;业务员级
          1: Cond := Cond+' ((部门名称=' + AddYH(PBmmc) + ')';
          2: Cond := Cond+' ((业务员名称=' + AddYH(PUserName) + ')';
          else
            Cond := '((1=1)';
        End;
        Cond:=Cond+' Or (CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 )';
        Cond:=Cond+' Or (charindex(业务员名称,dbo.GetViewUsers('+addYH(PuserName)+'))>0 )';
        Cond:=Cond+' Or (charindex(业务员名称,dbo.GetEditUsers('+addYH(PuserName)+'))>0 )';
        cond:=Cond+')';
        LockTbl.SQL.Add(' and '+Cond);

        if KeyFld<>'' then begin
          LockTbl.SQL.Add('Order By '+KeyFld);
        end;
      end;
      Qry.Close;
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError('不能执行查询:');
    end;
  finally
    FldList.Free;
    Qry.Free;
  end;
end;

procedure TFrmDDzxLock.ListBox1Click(Sender: TObject);
var
  sTbl:string;
begin
  if ListBox1.ItemIndex=-1 then Exit;
  sTbl:=ListBox1.Items[ListBox1.ItemIndex];
  SetTblSQLText(sTbl);  //设置表查询的SQL语句
  try
    LockTbl.Open;
    View1.ClearItems;
    View1.CreateDefaultColumn(True);
  except
  end;
end;

procedure TFrmDDzxLock.LockBtnClick(Sender: TObject);
var
  TranSQL:string;
begin
  isLock:=LockBtn.Down;
  TranSQL:='ISNULL(锁定,0)='+IIF(IsLock,'1','0');
  ReplaceSQLset(LockTbl,TranSQL);
  try
    LockTbl.Open;
  except
    ShowAdocError;
  end;
end;

procedure TFrmDDzxLock.FormShow(Sender: TObject);
begin
  ListBox1.ItemIndex:=0;
  ListBox1.OnClick(ListBox1);
end;

procedure TFrmDDzxLock.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmDDzxLock.LcokorUnBtnClick(Sender: TObject);
var
  IDs,ID,KeyFld:string;
  Idx,Kdx,Cnt:Integer;
  Qry:TADOQuery;
begin
//  if IsManager=False then begin
//    ShowMessage('警告:只有系统管理员或总经理身份才能锁/解锁数据的权限!');
//    Exit;
//  end;
  if FKeyTbl='' then Exit;
  Cnt:=View1.Controller.SelectedRowCount;
  if Cnt=0 then begin
    Showmessage('要操作数据,请先选择行!');
    Exit;
  end;
  if MessageDlg('您确实想'+iif(isLOCK,'解锁','锁定')+'选择的'+inttostr(Cnt)+'条记录吗?',mtWarning,[mbYes,mbCancel],0)<>Mryes then Exit;
  KeyFld:='ID';
  Kdx:=View1.GetItemIndex('ID');
  if Kdx=-1 then begin
    Kdx:=0;
    KeyFld:=View1.Columns[0].DataBinding.FieldName;
  end;
  IDs:='';
  for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    ID:=VariantAsString(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if IDs<>'' then IDs:=IDs+',';
    IDs:=IDs+addYH(ID);
  end;
  if IDs='' then Exit;
  IDs:='('+Ids+')';
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Update '+FKeyTbl;
  Qry.SQL.Add('  Set 锁定='+IIf(FisLock,'0','1'));
  Qry.SQL.Add('Where '+KeyFld+' in '+IDS);
  try
    try
      Qry.ExecSQL;
      Cnt:=View1.Controller.SelectedRowCount;
      Kdx:=View1.GetItemIndex('锁定');
      if Kdx<>-1 then begin
        for Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
          View1.Controller.SelectedRows[Idx].Values[Kdx]:=not FisLock;
        end;
      end;
      ShowMessage('恭喜:共有 '+Inttostr(Cnt)+' 条记录已经'+IIF(FisLock,'解锁','锁定'));
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmDDzxLock.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Kdx:Integer;
  aLock:Boolean;
begin
  Kdx:=View1.GetItemIndex('锁定');
  if Kdx=-1 then Exit;
  aLock:=VariantAsBoolean(AViewInfo.GridRecord.Values[Kdx]);
  if aLock then begin
    ACanvas.Brush.Color:=clMoneyGreen;
  end;
end;

end.
