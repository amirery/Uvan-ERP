Unit Set_HtRight;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Buttons, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ADODB, Menus, DateUtils,
  CheckLst, cxMemo, cxDBEdit, AutoGrpBox, cxPC;

Type
  TFrmSetRight = Class(TForm)
    AutoPanel1: TAutoPanel;
    Label1: TLabel;
    QryList: TADOQuery;
    QryLists: TDataSource;
    PopupMenu1: TPopupMenu;
    t1: TMenuItem;
    CancelMnu: TMenuItem;
    AutoPanel2: TAutoPanel;
    N2: TMenuItem;
    SetMnu1: TMenuItem;
    setMnu2: TMenuItem;
    N3: TMenuItem;
    FreshMnu: TMenuItem;
    Timer1: TTimer;
    GroupBox1: TGroupBox;
    ChkBox1: TCheckListBox;
    Splitter1: TSplitter;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    AutoPanel3: TAutoPanel;
    AutoPanel4: TAutoPanel;
    Label2: TLabel;
    YWYBox1: TcxComboBox;
    Label3: TLabel;
    BMBox1: TcxTextEdit;
    cxPage1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    UseManGrp: TAutoGrpBox;
    AutoPanel5: TAutoPanel;
    ExitBtn: TBitBtn;
    Label4: TLabel;
    Label5: TLabel;
    YwyBox2: TcxComboBox;
    Label6: TLabel;
    BmBox2: TcxTextEdit;
    RunBtn: TBitBtn;
    cxMemo1: TcxMemo;
    AutoPanel6: TAutoPanel;
    Label7: TLabel;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    procedure ExitBtnClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RunBtnClick(Sender: TObject);
    procedure YWYBox1PropertiesChange(Sender: TObject);
    procedure YwyBox2PropertiesChange(Sender: TObject);
    procedure cxMemo1DblClick(Sender: TObject);
  Private
    { Private declarations }
    procedure FreshCanUseTbl; //刷新可维护使用人员表的列表
    procedure FreshCanYwyTbl; //刷新可维护业务员表的列表
    Procedure ChangYwyName;   //变更业务员名称
    procedure ChangUseMans;   //变更使用人员
    procedure ChangeUserRight(OldMan,toMan:string); //变更用户权限
  Public
    { Public declarations }
  End;

Var
  FrmSetRight: TFrmSetRight;

procedure UpdateOldBMMCtoNewBMMC(oldBmmc,NewBmmc:string);  //更新部门名称
procedure UpdateOldYWYtoNewYWY(oldYWY,NewYWY:string);  //更新业务员名称

procedure UpdateAllowUseBMMCS(oldBmmc,NewBmmc:string);  //更新使用部门名称
procedure UpdateAllowUseYWY(oldYWY,NewYWY:string);  //更新使用人员名单


Implementation

Uses MyPublic, Sv_Data, Values, Select_DEPT, UselYwy, Get_User;

{$R *.dfm}

Procedure TFrmSetRight.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

procedure TFrmSetRight.ExitBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmSetRight.FreshCanUseTbl; //刷新可维护使用人员的表的列表
var
  Qry:TADOQuery;
  Kdx:Integer;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''使用人员'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    ChkBox1.Items.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Kdx:=ChkBox1.Items.Add(Trim(Qry.FIeldByName('name').AsString));
      ChkBox1.Checked[Kdx]:=True;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSetRight.FreshCanYwyTbl; //刷新可维护业务员表的列表
var
  Qry:TADOQuery;
  Kdx:Integer;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''部门名称'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    ChkBox1.Items.Clear;
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Kdx:=ChkBox1.Items.Add(Trim(Qry.FIeldByName('name').AsString));
      ChkBox1.Checked[Kdx]:=True;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSetRight.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=False;
  FreshCanUseTbl; //刷亲朋可维护表的列表
end;

procedure TFrmSetRight.FormShow(Sender: TObject);
begin
  FreshComboBox(YWYBox1.Properties.Items,'用户表','姓名');
  YwyBox2.Properties.Items.Assign(YWYBox1.Properties.Items);
  YWYBox1.Properties.Items.Insert(0,'<不区分业务员>');
  cxPage1.HideTabs:=True;
  cxPage1.ActivePageIndex:=0;
  RadioButton1.Checked:=True;
end;

procedure TFrmSetRight.RadioButton1Click(Sender: TObject);
begin
  if RadioButton1.Checked then begin
    cxPage1.ActivePageIndex:=0 ;
    Label1.Caption:='数据使用人员分配';
    FreshCanUseTbl; //刷亲朋可维护表的列表
    If YWYBox1.Properties.Items.IndexOf('<不区分业务员>')=-1 then
      YWYBox1.Properties.Items.Insert(0,'<不区分业务员>');
  end else begin
    Label1.Caption:='变更业务员';
    cxPage1.ActivePageIndex:=1;
    FreshCanYwyTbl; //刷新可维护业务员表的列表
    If YWYBox1.Properties.Items.IndexOf('<不区分业务员>')<>-1 then
      YWYBox1.Properties.Items.Delete(YWYBox1.Properties.Items.IndexOf('<不区分业务员>'));
    YWYBox1.ItemIndex:=-1;
  end;
end;

procedure TFrmSetRight.YWYBox1PropertiesChange(Sender: TObject);
var
  Idx:Integer;
  Ywy,Bmmc:string;
begin
  Idx:=YWYBox1.ItemIndex;
  if Idx=-1 then Exit;
  Ywy:=YWYBox1.Properties.Items[Idx];
  Bmmc:=GetFldValue('用户表','部门名称','姓名='+addYH(Ywy));
  BMBox1.Text:=Bmmc;
end;

procedure TFrmSetRight.YwyBox2PropertiesChange(Sender: TObject);
var
  Idx:Integer;
  Ywy,Bmmc:string;
begin
  Idx:=YWYBox2.ItemIndex;
  if Idx=-1 then Exit;
  Ywy:=YWYBox2.Properties.Items[Idx];
  Bmmc:=GetFldValue('用户表','部门名称','姓名='+addYH(Ywy));
  BMBox2.Text:=Bmmc;
end;

procedure TFrmSetRight.cxMemo1DblClick(Sender: TObject);
var
  Ywy,ss,Defa:String;
begin
  Ywy:=Trim(YwyBox1.Text);
  Defa:='';
  if Pos('不区分业务员',Ywy)>0 then Ywy:='';
  if Ywy<>'' then
    Defa:=GetFldValue('用户表','使用人员','姓名='+addYH(Ywy));
  Defa:=Defa+cxMemo1.Text;
  ss:=GetMultiUser(Defa);
  if Ywy<>'' then
    ss:=ss+';'+Ywy+';';
  cxMemo1.Text:=ss;
end;

Procedure TFrmSetRight.ChangYwyName;   //变更业务员名称
var
  Qry:TADOQuery;
  OldBM,OldYWY:string;
  NewBM,NewYWY:string;
  Idx:Integer;
  Tbl:string;
begin
  OldBM:=Trim(BMBox1.Text);
  OldYWY:=Trim(YWYBox1.Text);
  NewBM:=Trim(BmBox2.Text);
  NewYWY:=Trim(YwyBox2.Text);
  if (OldBM='') then begin
    ShowMessage('请先选择要维护的业务员');
    Exit;
  end;
  if (NewYWY='') then begin
    ShowMessage('请先选择要要变更到的业务员名称');
    Exit;
  end;
  if MessageDlg('您确实想对选定的表变更业务员吗?',mtWarning,[mbYes,mbCancel],0)<>MrYes then begin
    Exit;
  end;

  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Clear;
  for Idx:=0 to ChkBox1.Items.Count-1 do begin
    if ChkBox1.Checked[Idx] then begin
      Tbl:=ChkBox1.Items[Idx];
      Qry.SQL.Add('Update '+Tbl);
      Qry.SQL.Add('  Set 部门名称='+addYH(NewBM)+',');
      Qry.SQL.Add('      业务员名称='+addYH(NewYWY));
      Qry.SQL.Add('  Where 业务员名称='+addYH(OldYWY)+';');
      Qry.SQL.Add(' ');
    end;
  end;
  if Qry.SQL.Count=0 then begin
    Qry.Free;
    ShowMessage('请选择要维护的表!');
    Exit;
  end;
  Screen.Cursor:=crSQLWait;
  RunBtn.Enabled:=False;
  try
    try
      Qry.ExecSQL;
      ChangeUserRight(OldYWY,NewYWY);
      ShowMessage('恭喜,恭喜:维护成功!');
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    end;
  finally
    RunBtn.Enabled:=True;
    Screen.Cursor:=crDefault;
    Qry.Free;
  end;
end;

procedure TFrmSetRight.ChangeUserRight(OldMan, toMan: string);
var
  Qry:TADOQuery;
  ss1,ss2:string;
  Pat:Integer;
begin
  if OldMan='' then Exit;
  if toMan='' then Exit;
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Select * From 用户数据权限表 ');
    Qry.SQL.Add('Where 编辑对象 Like '+ AddYH('%'+OldMan+'%') );
    Qry.SQL.Add('   Or 查看对象 Like '+ AddYH('%'+OldMan+'%') );
    try
      Qry.Open;
      Qry.First;
      while not Qry.Eof do begin
        ss1 := GetSS(Qry,'编辑对象');
        ss2 := GetSS(Qry,'查看对象');
        if Pat>0 then begin
          ss1 := Copy(ss1,1,Pat-1) + toMan + Copy(ss1,Pat+Length(OldMan),Length(ss1));
          SampleData(Qry,'编辑对象',ss1);
        end;
        Pat := Pos(OldMan,ss2);
        if Pat>0 then begin
          ss2 := Copy(ss2,1,Pat-1) + toMan + Copy(ss2,Pat+Length(OldMan),Length(ss2));
          SampleData(Qry,'查看对象',ss2);
        end;
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
        Qry.Next;
      end;
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Qry.Close;
    except
      ShowADOCError();
    end;
  finally
    Qry.Free;
  end;
end;

procedure TFrmSetRight.ChangUseMans;   //变更使用人员
var
  Ywy,Mans:string;
  Qry:TADOQuery;
  Idx:Integer;
  Tbl:string;
begin
  if YWYBox1.ItemIndex=-1 then begin
    ShowMessage('请先选择业务员!');
    Exit;
  end;
  Ywy:=Trim(YWYBox1.Text);
  if Pos('不区分业务员',Ywy)>0 then Ywy:='';
  Mans:=Trim(cxMemo1.Text);
  if MessageDlg('您确实想对选定的表进行使用人员维护吗?',mtWarning,[mbYes,mbCancel],0)<>MrYes then begin
    Exit;
  end;

  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Clear;
  for Idx:=0 to ChkBox1.Items.Count-1 do begin
    if ChkBox1.Checked[Idx] then begin
      Tbl:=ChkBox1.Items[Idx];
      Qry.SQL.Add('Update '+Tbl);
      if Rb1.Checked then begin
        Qry.SQL.Add('  Set 使用人员='+addYH(Mans)+'+'+addYH(';')+'+业务员名称+'+addYH(';'));
      end else begin
        Qry.SQL.Add('  Set 使用人员='+'使用人员+'+addYH(';')+'+'+addYH(Mans));
      end;
      if Ywy<>'' then begin
        Qry.SQL.Add('  Where 业务员名称='+addYH(YWY));
      end;
      Qry.SQL.Add('; ');
    end;
  end;
  if Qry.SQL.Count=0 then begin
    Qry.Free;
    ShowMessage('请选择要维护的表!');
    Exit;
  end;
  RunBtn.Enabled:=False;
  Screen.Cursor:=crSQLWait;
  try
    try
      Qry.ExecSQL;
      ShowMessage('恭喜,恭喜:维护成功!');
    except
      CopyTo(Qry.SQL.Text);
      ShowADOCError;
    end;
  finally
  RunBtn.Enabled:=True;
    Screen.Cursor:=crDefault;
    Qry.Free;
  end;
end;

procedure TFrmSetRight.RunBtnClick(Sender: TObject);
begin
  if RadioButton1.Checked then begin
     ChangUseMans;   //变更使用人员
  end else begin
     ChangYwyName;   //变更业务员名称
  end;
end;


procedure UpdateOldBMMCtoNewBMMC(oldBmmc,NewBmmc:string);  //更新部门名称
var
  Qry:TADOQuery;
  Kdx:Integer;
  tbl:string;
  tSQL:TStringList;
begin
  tSQL:=TStringList.Create;
  Qry:=TADOQuery.Create(nil);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''部门名称'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Tbl:=Trim(Qry.FIeldByName('name').AsString);
      tSQL.Clear;
      tSQL.Add('Update '+Tbl+' Set 部门名称='+addYH(NewBMMC));
      tSQL.Add('Where 部门名称='+addYH(oldBmmc)+';');
      Qry.Next;
    end;
    Qry.Close;
    if tSQL.Count>0 then begin
      RunSQL(tSQL.Text);
    end;
  finally
    tSQL.Free;
    Qry.Free;
  end;
end;


procedure UpdateOldYWYtoNewYWY(oldYWY,NewYWY:string);  //更新业务员名称
var
  Qry:TADOQuery;
  Kdx:Integer;
  tbl:string;
  tSQL:TStringList;
begin
  tSQL:=TStringList.Create;
  Qry:=TADOQuery.Create(nil);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''部门名称'')');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''业务员名称'')');
  Qry.SQL.Add('Order By name');
  try
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Tbl:=Trim(Qry.FIeldByName('name').AsString);
      tSQL.Clear;
      tSQL.Add('Update '+Tbl+' Set 业务员名称='+addYH(NewYWY));
      tSQL.Add('Where 业务员名称='+addYH(oldYWY)+';');
      Qry.Next;
    end;
    Qry.Close;
    if tSQL.Count>0 then begin
      RunSQL(tSQL.Text);
    end;

    tSQL.Clear;
    tSQL.Add('UPDATE 用户数据权限表 ');
    tSQL.Add(Format('  SET 查看对象=REPLACE(查看对象,'';%s;'','';%s;'') ',[oldYwy,NewYwy]));
    tSQL.Add(Format('WHERE CHARINDEX('';%s;'',查看对象,0)>0 ',[oldYWY]));

    tSQL.Add('UPDATE 用户数据权限表 ');
    tSQL.Add(Format('  SET 编辑对象=REPLACE(编辑对象,'';%s;'','';%s;'') ',[oldYwy,NewYwy]));
    tSQL.Add(Format('WHERE CHARINDEX('';%s;'',编辑对象,0)>0 ',[oldYWY]));

    tSQL.Add('UPDATE 用户数据权限表 ');
    tSQL.Add(Format('  SET 姓名=''%s'' ',[NewYWY]));
    tSQL.Add(Format('WHERE 姓名=''%s'' ',[OldYWY]));

    tSQL.Add('UPDATE 用户表 ');
    tSQL.Add(Format('  SET 姓名=''%s'' ',[NewYWY]));
    tSQL.Add(Format('WHERE 姓名=''%s'' ',[OldYWY]));

    tSQL.Add('UPDATE 用户表 ');
    tSQL.Add(Format('  SET 上级领导=''%s'' ',[NewYWY]));
    tSQL.Add(Format('WHERE 上级领导=''%s'' ',[OldYWY]));

    tSQL.Add('UPDATE S_Key ');
    tSQL.Add(Format('  SET 领用人员=''%s'' ',[NewYWY]));
    tSQL.Add(Format('WHERE 领用人员=''%s'' ',[OldYWY]));

    tSQL.Add('UPDATE S_Key ');
    tSQL.Add(Format('  SET 锁定用户名=''%s'' ',[NewYWY]));
    tSQL.Add(Format('WHERE 锁定用户名=''%s'' ',[OldYWY]));

    tSQL.Add('UPDATE S_Key ');
    tSQL.Add(Format('  SET 最后使用人=''%s'' ',[NewYWY]));
    tSQL.Add(Format('WHERE 最后使用人=''%s'' ',[OldYWY]));

    RunSQL(tSQL.Text);

  finally
    tSQL.Free;
    Qry.Free;
  end;
end;

procedure UpdateAllowUseBMMCS(oldBmmc,NewBmmc:string);  //更新使用部门名称
var
  Qry:TADOQuery;
  Kdx:Integer;
  tbl:string;
  tSQL:TStringList;
begin
  tSQL:=TStringList.Create;
  Qry:=TADOQuery.Create(nil);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select name,id,xtype from dbo.sysobjects';
  Qry.SQL.Add('Where xtype=''U''');
  Qry.SQL.Add('and id in (select distinct id from dbo.syscolumns where name=''使用部门'')');
  Qry.SQL.Add('Order By name');
  try
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      Tbl:=Trim(Qry.FIeldByName('name').AsString);
      tSQL.Clear;
      tSQL.Add('Update '+Tbl+' SET 使用部门=REPLACE(使用部门,'+ADDYH(';'+oldBmmc+';')+','+ADDYH(';'+NewBmmc+';')+') ');
      tSQL.Add('Where CHARINDEX('+ADDYH(';'+oldBmmc+';')+',使用部门)>0 ;');
      Qry.Next;
    end;
    Qry.Close;
    if tSQL.Count>0 then begin
      RunSQL(tSQL.Text);
    end;
  finally
    tSQL.Free;
    Qry.Free;
  end;
end;

procedure UpdateAllowUseYWY(oldYWY,NewYWY:string);  //更新使用人员名单
begin

end;



End.

