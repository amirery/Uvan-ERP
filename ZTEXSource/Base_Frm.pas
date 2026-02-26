unit Base_Frm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Grids, DBGrids, StdCtrls, Mask, DBCtrls, cxGraphics,
  cxCurrencyEdit, cxDBEdit, cxDropDownEdit, cxMaskEdit,
  cxButtonEdit, cxControls, cxContainer, cxEdit, cxTextEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, AutoGrpBox,
  cxGridBandedTableView, cxGridDBBandedTableView, DBGridEh, ExtCtrls;

type
  TFrmBase = class(TForm)
    ClassTimer: TTimer;
    procedure ClassTimerTimer(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    function GetManType:Integer;   //根据 PManType 变型获取 ManType 的值
    procedure SetManType(const Value:Integer);
    procedure GetLimitFlds(var LimitFldList:TStrings;TblType:Integer=0);  //获取主表/从表(表格)的限制字段
  public
    { Public declarations }
    FGridMustSave:Boolean;   //表格格式是否修改,必须保存 
    CtrlisDown:Boolean;   //CTRL键是否按下
    ShiftisDown:Boolean;  //SHIFT键是否按下
    property ManType:Integer read GetManType write SetManType;
    procedure HideDBField;      //隐藏无权查看的数据字段,调用HideMainDBField 和 HideGridDbField 方法
    procedure HideMainDBField;  //隐藏主表的数据字段
    function HideGridColumns(sCmp:TComponent;LmtFlds:TStrings):Boolean;  //隐藏表格字段(根据限制字段列表) //主要应用于主表列表窗口
    procedure HideGridDbField;  //隐藏从表(表格)的数据字段
    procedure RegisterFormClass(MTbl:string='');  //在数据库中注册窗体类和窗口标题
    function AddKhJcLimitCond(oldCond:string;KhKeyFld:string='客户简称'):string;   //加入限制客户简称的限制条件
    function AllowAccessBill(TblName,KeyFld,KeyValue:string;KhjcFld:string='客户简称'):Boolean;  //在客户限制的条件下是否允许访问该单据

    procedure ShowMustFld(MTbl,DTbl:string;Ext:string='');   virtual;     //用蓝色字体显示主从表必填字段
    procedure ShowMainMustFld(MTbl:string;Ext:string='');   virtual;     //用蓝色字体显示主表必填字段
    procedure ShowDtlMustFld(DTbl:string;Ext:string='');   virtual;     //用蓝色字体显示从表表格必填字段
    procedure ControlsApplyFontSize; virtual;    //控件应用字体尺寸,主要是调整TLabel的宽度
    function FindLabelMatchedEdit(Lbl:TLabel;AutoRePostion:Boolean=True):TWinControl;  virtual;    //寻找Label相配的文本编辑框
  end;

Const
  ManTypes: Array[0..7] Of String = (
    '内部员工',   {0}
    '供应商',      {1}
    '高级供应商',  {2}
    '国外客户',    {3}
    '高级国外客户', {4}
    '公司代理',     {5}
    '高级公司代理',  {6}
    '高级合作伙伴'  {7}
    );

var
  FrmBase: TFrmBase;

implementation

uses Sv_Data, MyPublic, Values, Set_MustInput;

{$R *.dfm}

{ TFrmBase }

function TFrmBase.AllowAccessBill(TblName,KeyFld,KeyValue:string;KhjcFld:string='客户简称'): Boolean;
var
  Qry:TADOQuery;
  sKhJc:string;
  allowIT:Boolean;
  sList:TStringList;
  Idx:Integer;
begin
  if ManType=0 then begin  //内容员工
    Result:=True;
    Exit;
  end;
  if KhjcFld='' then KhjcFld:='客户简称';
  sList:=TStringList.Create;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='Select '+KhjcFld+' From '+TblName;
  Qry.SQL.Add('Where '+KeyFld+'='+addYH(KeyValue));
  try
    try
      Qry.Open;
      sKhJc:=Trim(Qry.Fields[0].AsString);
      allowIT := (sKhJc='');
      if sKhJc<>'' then begin
        SetStrToList(PKHJCStrs,sList);
        for Idx := 0 to sList.Count - 1 do begin
          if SameText(sKhJc,sList.Strings[Idx]) then begin
            allowIT:=True;
            Break;
          end;
        end;
      end;
      Result:=allowIT;
      if allowIT=False then begin
        MessageWarning('您无权访问该客户相关的数据('+sKhjc+')');
      end;
    except
      Result:=False;
      GetException(True);
    end;
  finally
    sList.Free;
    Qry.Free;
  end;

end;

procedure TFrmBase.ClassTimerTimer(Sender: TObject);
begin
  if SameText(ClassName,'TFrmBase')=True then Exit;
  (Sender as TTimer).Enabled := False;
  RegisterFormClass;  //在数据库中注册窗体类和窗口标题
  HideDBField;  //隐藏无权查看的数据字段,调用HideMainDBField 和 HideGridDbField 方法
  ControlsApplyFontSize;   //控件应用字体尺寸,主要是调整TLabel的宽度
end;

function TFrmBase.FindLabelMatchedEdit(Lbl:TLabel;AutoRePostion:Boolean=True): TWinControl;    //寻找Label相配的文本编辑框
var
  Idx,toLeft,xWid:Integer;
  Rect:TRect;
  Obj:TControl;
  PCtl,Ctl:TWinControl;
begin
  Result:=nil;
  SetRect(Rect,Lbl.Left,Lbl.Top-8,Lbl.Left+Lbl.Width+30,Lbl.Top+Lbl.Height+3);
  PCtl:=Lbl.Parent;
  if Assigned(PCtl)=False then Exit;
  for Idx:=0 to PCtl.ControlCount-1 do begin
    Obj:=PCtl.Controls[Idx];
    if not (Obj is TWinControl) then Continue;
    Ctl:=Obj as TWinControl;
    if (Ctl.Left>=Rect.Left) and (Ctl.Left<=Rect.Right) and
       (Ctl.Top>=Rect.Top) and (Ctl.Top<=Rect.Bottom) then begin
      Result:=Ctl;
      if AutoRePostion=True then begin
        Lbl.AutoSize:=False;
        Lbl.Font.Size:=Self.Font.Size;
        Lbl.AutoSize:=True;
        toLeft:=Lbl.Left+Lbl.Width+8;
        xWid:=toLeft-Ctl.Left;
        Ctl.Left:=toLeft;
        Ctl.Width:=Ctl.Width-xWid;
      end;
      Break;
    end;
  end;
end;

procedure TFrmBase.ControlsApplyFontSize;   //控件应用字体尺寸,主要是调整TLabel的宽度
var
  Idx:Integer;
  Cmp:TComponent;
  Lbl:TLabel;
begin
  for Idx:=0 to Self.ComponentCount-1 do begin
    Cmp:=Self.Components[Idx];
    if Cmp is TLabel then begin
      Lbl:=Cmp as TLabel;
      Lbl.AutoSize:=False;
      Lbl.Font.Size:=Self.Font.Size;
      Lbl.AutoSize:=True;
      FindLabelMatchedEdit(Lbl,True);    //寻找Label相配的文本编辑框
    end else
    if Cmp is TcxCustomTextEdit then begin
      TcxCustomTextEdit(Cmp).Style.Font.Size:=Self.Font.Size;
    end else
    if Cmp is TGroupBox then begin
      TGroupBox(Cmp).Font.Size:=Self.Font.Size;
    end else
    if Cmp is TAutoGrpBox then begin
      TAutoGrpBox(Cmp).Font.Size:=Self.Font.Size;
    end;
  end;
end;

procedure TFrmBase.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Self.FormStyle=fsMDIChild then Action := caFree;
end;

procedure TFrmBase.FormCreate(Sender: TObject);
begin
  Screen.Cursors[crHandPoint] := LoadCursor(0, IDC_HAND);
  if SysFontSize>9 then begin
    Self.Font.Size:=SysFontSize;
  end;
end;

procedure TFrmBase.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Idx:Integer;
  sCmp:TComponent;
  ds:TDataSource;
  dt:TDataSet;
begin
  CtrlisDown := ssCtrl in Shift;
  ShiftisDown := ssShift in Shift;
  if Key=VK_F4 then begin
    for Idx := 0 to ComponentCount - 1 do begin
      sCmp:=Components[Idx];
      ds:=nil;
      if sCmp is TcxGridDBTableView then begin
        ds:=(sCmp as TcxGridDBTableView).DataController.DataSource;
      end else
      if sCmp is TcxGridDBBandedTableView then begin
        ds:=(sCmp as TcxGridDBBandedTableView).DataController.DataSource;
      end;
      if Assigned(ds) and Assigned(ds.DataSet) then begin
        dt:=ds.DataSet;
        if dt is TADOQuery then begin
          CopyTo((dt as TADOQuery).SQL.Text);
          MessageWarning((dt as TADOQuery).SQL.Text);
        end else
        if dt is TADODataSet then begin
          CopyTo((dt as TADODataSet).CommandText);
          MessageWarning((dt as TADODataSet).CommandText);
        end;
      end;
    end;
  end;
end;

procedure TFrmBase.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  CtrlisDown := False;
  ShiftisDown := False;
end;

procedure TFrmBase.RegisterFormClass(MTbl:string);   //在数据库中注册窗体类和窗口标题
var
  Qry:TADOQuery;
  sCaption:string;
begin
  Qry:=TADOQuery.Create(Self);
  Qry.Connection:= SvData.ADOC;
  Qry.SQL.Text := 'Select * From 窗体类别表';
  Qry.SQL.Add('Where 窗体类别='+addYH(ClassName));
  try
    try
      sCaption := Caption;
      if Pos(':',sCaption)>0 then begin
        sCaption:=Copy(sCaption,1,Pos(':',sCaption)-1);
      end;
      Qry.Open;
      if Qry.RecordCount=0 then begin
        Qry.Append;
        SampleData(Qry,'窗体类别',ClassName);
        SampleData(Qry,'单据名称',sCaption);
      end;
      SampleData(Qry,'单据名称',sCaption);
      if MTbl<>'' then
        SampleData(Qry,'主表表名',MTbl);
      if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      Qry.CheckBrowseMode;
    except
      MessageError(GetException);
    end;
  finally
    Qry.Free;
  end; 
end;

procedure TFrmBase.GetLimitFlds(var LimitFldList: TStrings;TblType:Integer=0);  //获取主表/从表(表格)的限制字段
var
  Qry:TADOQuery;
  ReadFld,sFlds:string;
begin
  if Assigned(LimitFldList)=False then begin
    LimitFldList:=TStringList.Create;
  end;
  case TblType of
    0: ReadFld :='主表限制字段';
    1: ReadFld :='表格限制字段';
    else begin
      ReadFld :='表格限制字段';
      MessageError('未知的字段定义');
    end;
  end;
  Qry:=TADOQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select '+ReadFld+' From 单据权限表 ';
  Qry.SQL.Add('Where 人员类型='+addYH(PManType));
  Qry.SQL.Add('and 窗体类别='+addYH(ClassName));
  Qry.SQL.Add('and isnull(启用,0)=1');
  try
    try
      Qry.Open;
      if Qry.RecordCount>0 then begin
        sFlds:=Trim(Qry.Fields[0].AsString);
        SetStrToList(sFlds,LimitFldList);
      end;
      Qry.Close;
    except
      CopyTo(Qry.SQL.Text);
      GetException(True);
    end;
  finally
    Qry.Free;
  end;
end;

function TFrmBase.GetManType: Integer;  //根据 PManType 变型获取 ManType 的值
var
  Idx:Integer;
begin
  Result:=-1;
  for Idx := Low(ManTypes) to High(ManTypes) do begin
    if SameText(PManType,ManTypes[Idx]) then begin
      Result:=Idx;
      Break;
    end;
  end;
end;

procedure TFrmBase.SetManType(const Value: Integer);
begin
  if GetManType=Value then Exit;
  if Value in [Low(ManTypes)..High(ManTypes)] then begin
    PManType := ManTypes[Value];
  end;
end;

procedure TFrmBase.HideDBField;  //隐藏无权查看的数据字段,调用HideMainDBField 和 HideGridDbField 方法
begin
  HideMainDBField;  //隐藏主表的数据字段
  HideGridDbField;   //隐藏表格的数据字段
end;

procedure TFrmBase.HideMainDBField;  //隐藏主表的数据字段
var
  LmtFlds:TStrings;
  Idx:Integer;
  sCmp:TComponent;
  sFld:string;
  ReLoop:Boolean;
begin
  LmtFlds:=TStringList.Create;
  GetLimitFlds(LmtFlds,0);  //获取主表/从表(表格)的限制字段
  if Assigned(LmtFlds)=False then Exit;
  if LmtFlds.Count=0 then begin
    LmtFlds.Free;
    Exit;
  end;
  try
    ReLoop:=False;
    while True do Begin
      for Idx := 0 to ComponentCount - 1 do begin
        ReLoop:=False;
        sCmp:=Components[Idx];
        if sCmp is TDBEdit then begin
          sFld:= (sCmp as TDBEdit).DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TDBEdit).Enabled := False;
            (sCmp as TDBEdit).Color := clBtnFace;
            (sCmp as TDBEdit).ReadOnly := True;
            (sCmp as TDBEdit).PasswordChar := '*';
          end;
        end else
        if sCmp is TcxDBTextEdit then begin
          sFld:= (sCmp as TcxDBTextEdit).DataBinding.DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TcxDBTextEdit).Enabled := False;
            (sCmp as TcxDBTextEdit).Style.Color := clBtnFace;
            (sCmp as TcxDBTextEdit).Properties.ReadOnly := True;
            (sCmp as TcxDBTextEdit).Properties.PasswordChar := '*';
            (sCmp as TcxDBTextEdit).Properties.EchoMode := eemPassword;
          end;
        end else
        if sCmp is TcxDBSpinEdit then begin
          sFld:= (sCmp as TcxDBSpinEdit).DataBinding.DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TcxDBSpinEdit).Enabled := False;
            (sCmp as TcxDBSpinEdit).Style.Color := clBtnFace;
            (sCmp as TcxDBSpinEdit).Properties.ReadOnly := True;
            (sCmp as TcxDBSpinEdit).Properties.PasswordChar := '*';
            (sCmp as TcxDBSpinEdit).Properties.EchoMode := eemPassword;
          end;
        end else
        if sCmp is TcxDBButtonEdit then begin
          sFld:= (sCmp as TcxDBButtonEdit).DataBinding.DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TcxDBButtonEdit).Enabled := False;
            (sCmp as TcxDBButtonEdit).Style.Color := clBtnFace;
            (sCmp as TcxDBButtonEdit).Properties.ReadOnly := True;
            (sCmp as TcxDBButtonEdit).Properties.PasswordChar := '*';
            (sCmp as TcxDBButtonEdit).Properties.EchoMode := eemPassword;
          end;
        end else
        if sCmp is TcxDBComboBox then begin
          sFld:= (sCmp as TcxDBComboBox).DataBinding.DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TcxDBComboBox).Enabled := False;
            (sCmp as TcxDBComboBox).Style.Color := clBtnFace;
            (sCmp as TcxDBComboBox).Properties.ReadOnly := True;
            (sCmp as TcxDBComboBox).Properties.PasswordChar := '*';
            (sCmp as TcxDBComboBox).Properties.EchoMode := eemPassword;
          end;
        end else
        if sCmp is TDBComboBox then begin
          sFld:= (sCmp as TDBComboBox).DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TDBComboBox).Enabled := False;
            (sCmp as TDBComboBox).Color := clBtnFace;
            (sCmp as TDBComboBox).ReadOnly := True;
            (sCmp as TDBComboBox).DataField := '';
          end;
        end else
        if sCmp is TDBMemo then begin
          sFld:= (sCmp as TDBMemo).DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TDBMemo).Enabled := False;
            (sCmp as TDBMemo).Color := clBtnFace;
            (sCmp as TDBMemo).ReadOnly := True;
            (sCmp as TDBMemo).DataField := '';
          end;
        end else
        if sCmp is TcxDBCurrencyEdit then begin
          sFld:= (sCmp as TcxDBCurrencyEdit).DataBinding.DataField;
          if LmtFlds.IndexOf(sFld)<>-1 then begin
            (sCmp as TcxDBCurrencyEdit).Enabled := False;
            (sCmp as TcxDBCurrencyEdit).Style.Color := clBtnFace;
            (sCmp as TcxDBCurrencyEdit).Properties.ReadOnly := True;
            (sCmp as TcxDBCurrencyEdit).Properties.PasswordChar := '*';
            (sCmp as TcxDBCurrencyEdit).Properties.EchoMode := eemPassword;
          end;
        end else begin
          ReLoop := HideGridColumns(sCmp,LmtFlds); //隐藏表格字段(根据限制字段列表) //主要应用于主表列表窗口
          if ReLoop then Break;
        end;
      end;
      if ReLoop=False then Break;
    End;
  finally
    if Assigned(LmtFlds) then LmtFlds.Free;
  end;
end;

Function TFrmBase.HideGridColumns(sCmp: TComponent; LmtFlds: TStrings):Boolean; //隐藏表格字段(根据限制字段列表) //主要应用于主表列表窗口
var
  Idx:Integer;
  Fld:string;
  ReLoop:Boolean;
begin
  ReLoop:=False;
  Result:=ReLoop;
  if Assigned(LmtFlds)=False then Exit;
  if LmtFlds.Count=0 then begin
    Exit;
  end;

  if sCmp is TcxGridDBTableView then begin
    with (sCmp as TcxGridDBTableView) do begin
      for Idx := ColumnCount -1 downto 0 do begin
        Fld:=Columns[Idx].DataBinding.FieldName;
        if LmtFlds.IndexOf(Fld)<>-1 then begin
          ReLoop:=True;
          Columns[Idx].Free;
        end;
      end;
    end;
  end else
  if sCmp is TcxGridDBBandedTableView then begin
    with (sCmp as TcxGridDBBandedTableView) do begin
      for Idx := ColumnCount -1 downto 0 do begin
        Fld:=Columns[Idx].DataBinding.FieldName;
        if LmtFlds.IndexOf(Fld)<>-1 then begin
          ReLoop:=True;
          Columns[Idx].Free;
        end;
      end;
    end;
  end else
  if sCmp is TDBGrid then begin
    with (sCmp as TDBGrid) do begin
      for Idx := Columns.Count-1 downto 0 do begin
        Fld:=Columns[Idx].FieldName;
        if LmtFlds.IndexOf(Fld)<>-1 then begin
          ReLoop:=True;
          Columns.Delete(Idx);
        end;
      end;
    end;
  end else
  if sCmp is TDBGridEh then begin
    with (sCmp as TDBGridEh) do begin
      for Idx := Columns.Count-1 downto 0 do begin
        Fld:=Columns[Idx].FieldName;
        if LmtFlds.IndexOf(Fld)<>-1 then begin
          ReLoop:=True;
          Columns.Delete(Idx);
        end;
      end;
    end;
  end;
  Result := ReLoop;
end;

procedure TFrmBase.HideGridDbField;   //隐藏表格的数据字段
var
  LmtFlds:TStrings;
  Jdx:Integer;
  sCmp:TComponent;
  ReLoop:Boolean;
begin
  LmtFlds:=TStringList.Create;
  GetLimitFlds(LmtFlds,1);  //获取主表/从表(表格)的限制字段
  if Assigned(LmtFlds)=False then Exit;
  if LmtFlds.Count=0 then begin
    LmtFlds.Free;
    Exit;
  end;

  try
    while True do begin
      ReLoop:=False;
      for Jdx := 0 to ComponentCount - 1 do begin
        sCmp:=Components[Jdx];
        ReLoop:= HideGridColumns(sCmp,LmtFlds); //隐藏表格字段(根据限制字段列表)
        if ReLoop then Break;
      end;
      if ReLoop=False then Break;
    end;
  finally
    if Assigned(LmtFlds) then LmtFlds.Free;
  end;
end;

function TFrmBase.AddKhJcLimitCond(oldCond:string;KhKeyFld:string='客户简称'):string;   //加入限制客户简称的限制条件
begin
  if IsManager or IsAdmin then begin   //管理员不限制
    if Trim(oldCond)='.' then oldCond := '';
    Result := oldCond;
    Exit;
  end;
  case ManType of
    0:;  //是内部用户,不加条件
    7: begin
      if oldCond<>'' then begin
        if Trim(oldCond)='.' then oldCond := '';
        if oldCond<>'' then oldCond := oldCond+' and ';
      end;
      oldCond := oldCond + 'CHARINDEX('';''+业务员名称+'';'','+ AddYH(PReadMans)+')>0 ';
    end
    else begin
      if oldCond<>'' then begin
        if Trim(oldCond)='.' then oldCond := '';
        if oldCond<>'' then oldCond := oldCond+' and ';
      end;

      if Trim(KhKeyFld)='' then KhKeyFld := '客户简称';
      oldCond := oldCond + KhKeyFld+' in '+ PKhjcList ;
    end;
  end;
  if Trim(oldCond)='.' then oldCond := '';
  Result := oldCond;
end;

procedure TFrmBase.ShowMustFld(MTbl,DTbl:string;Ext:string='');   //用蓝色字体显示主从表必填字段
begin
  ShowMainMustFld(MTbl,Ext);   //用蓝色字体显示主表必填字段
  ShowDtlMustFld(DTbl,Ext);  //用蓝色字体显示从表表格必填字段
end;


procedure TFrmBase.ShowMainMustFld(MTbl:string;Ext:string='');   //用蓝色字体显示主表必填字段
var
  MustFlds,sCap:string;  //必填字段列表
  Idx:Integer;
  Cmp:TComponent;
  Lbl:TLabel;
begin
  if MTbl='' then Exit;
  MustFlds:=GetMustFlds(MTbl,Ext);
  if MustFlds>'' then begin
    MustFlds:=StringReplace(MustFlds,',',';',[rfReplaceAll])+';';
    for Idx := 0 to Self.ComponentCount-1 do begin
      Cmp:=Self.Components[Idx];
      if Cmp is TLabel then begin
        Lbl:=Cmp as TLabel;
        sCap:=Lbl.Caption;
        sCap:=StringReplace(sCap,':','',[rfReplaceAll]);   //删除英文冒号
        sCap:=StringReplace(sCap,'：','',[rfReplaceAll]);   //删除中文冒号
        sCap:=StringReplace(sCap,' ','',[rfReplaceAll]);    //删除空格
        if (MyPos(sCap,MustFlds,';')>0) then begin  //如果标题=必填字段
          Lbl.Font.Color := clBlue;
          MustFlds:=StringReplace(MustFlds,sCap+';','',[rfReplaceAll]);
          if (MustFlds=';')  or (MustFlds=';;') or (MustFlds=';;;') or (MustFlds=';;;;') then Break;
        end else
        if (MyPos(Lbl.Hint,MustFlds,';')>0) then begin  //如果Hint=必填字段
          sCap:=Lbl.Hint;
          Lbl.Font.Color := clBlue;
          MustFlds:=StringReplace(MustFlds,sCap+';','',[rfReplaceAll]);
          if (MustFlds=';')  or (MustFlds=';;') or (MustFlds=';;;') or (MustFlds=';;;;') then Break;
        end;
      end;
    end;
  end;
end;

procedure TFrmBase.ShowDtlMustFld(DTbl:string;Ext:string='');  //用蓝色字体显示从表表格必填字段
var
  Cmp:TComponent;
  View:TcxGridTableView;
  MustFlds:string;
begin
  if DTbl='' then Exit;
  Cmp := Self.FindComponent('View1');
  if Assigned(Cmp)=False then Exit;
  if not (Cmp is TcxGridTableView) then Exit;

  View:=Cmp as TcxGridTableView;
  MustFlds:=GetMustFlds(DTbl,Ext);
  if MustFlds='' then Exit;
  if View is TcxGridDBTableView then begin
    TcxGridDBTableView(View).ShowMustField(MustFlds);
  end else begin
    TcxGridDBBandedTableView(View).ShowMustField(MustFlds);
  end;
end;

end.
