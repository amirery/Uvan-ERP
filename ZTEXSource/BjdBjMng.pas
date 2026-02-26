Unit BjdBjMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, RM_dset, RM_dbset, DB, ADODB, cxControls, Values ,
  cxSplitter, ExtCtrls, StdCtrls, Buttons, VirtualTrees, RXCtrls, AutoPnl,
  fcButton, fcImgBtn, fcShapeBtn, fcClearPanel, fcButtonGroup, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxMRUEdit, cxDropDownEdit, cxCurrencyEdit, cxButtonEdit, cxTextEdit,
  cxBlobEdit, cxCalendar, cxCheckBox, siComp, siLngLnk, Base_Frm, Menus;

Type
  TFrmBjdBjMng = Class(TFrmBase)
    AutoPanel1: TAutoPanel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    cxSplitter1: TcxSplitter;
    AutoPanel4: TAutoPanel;
    BmBtn: TSpeedButton;
    GbBtn: TSpeedButton;
    GysBtn: TSpeedButton;
    YeaBtn: TSpeedButton;
    Vst: TVirtualStringTree;
    RxLabel1: TRxLabel;
    Bevel1: TBevel;
    ListTbl: TADOQuery;
    ListTbls: TDataSource;
    RxLabel2: TRxLabel;
    MsgPnl: TPanel;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    EdtBtn: TBitBtn;
    ExtBtn: TBitBtn;
    View1BJDH: TcxGridDBColumn;
    View1YWLRRQ: TcxGridDBColumn;
    View1BMMC: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1GB: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1BJCP: TcxGridDBColumn;
    View1BJWB: TcxGridDBColumn;
    View1CGBM: TcxGridDBColumn;
    View1CGRY: TcxGridDBColumn;
    View1CGZXBJRQ: TcxGridDBColumn;
    View1YCTS: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    AllBtn: TSpeedButton;
    OutBtn: TSpeedButton;
    InBtn: TSpeedButton;
    siLangLinked1: TsiLangLinked;
    PopupMenu1: TPopupMenu;
    NowarnMnu: TMenuItem;
    Procedure FormCreate(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure BmBtnClick(Sender: TObject);
    Procedure VstGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType;
      Var CellText: WideString);
    Procedure VstCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
    Procedure VstHeaderClick(Sender: TVTHeader; Column: TColumnIndex;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    Procedure FormShow(Sender: TObject);
    Procedure VstChange(Sender: TBaseVirtualTree; Node: PVirtualNode);
    Procedure FormDestroy(Sender: TObject);
    procedure EdtBtnClick(Sender: TObject);
    procedure ExtBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure AllBtnClick(Sender: TObject);
    procedure NowarnMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
  Private
    { Private declarations }
    FSelSQL: String; //列表字段的代码
    FTyp: Integer; //分组的类型

    function GetViewCond(AddWhere:Boolean=True):String;  //返回查询的限制条件
    Procedure InitTree; //刷新树
    Procedure InitTreeByBm; //按部门分组     FTyp:=1
    Procedure InitTreeByGb; //按国别分组     FTyp:=2
    Procedure InitTreeByKH; //按供应商分组  FTyp:=3
    Procedure InitTreeByYea; //按年月分组    FTyp:=4

    Procedure OpenAllData; //打开所有的数据
    Procedure OpenBmData(BmMc, YhMc: String); //打开部门数据
    Procedure OpenGbData(Gb: String); //打开国别数据
    Procedure OpenKHData(KH: String); //打开客户数据
    Procedure OpenYeaData(Yea, Mon: String); //打开年度数据

  Public
    { Public declarations }
    FSta:TPutState;
  End;

Type
  PData = ^TData;
  TData = Packed Record
    Mc //名称
    : String;
  End;

Var
  FrmBjdBjMng: TFrmBjdBjMng;

Implementation

Uses MyPublic, Set_Color, Sv_Data, Sel_Tbl , bjd;

{$R *.dfm}


Procedure TFrmBjdBjMng.FormCreate(Sender: TObject);
Begin
  FSta:=psAuto;
  Vst.NodeDataSize := SizeOf(TData);
  FTyp := 1;
  FSelSQL := 'Select * From 报价档案';
  View1.CustRestoreFromIni();
End;

Procedure TFrmBjdBjMng.FormShow(Sender: TObject);
Var
  SaveTag: Integer;
Begin
  If GetIniDef('配置', '报价单报价列表状态', '', '打开') = '打开' Then
    cxSplitter1.OpenSplitter
  Else
    cxSplitter1.CloseSplitter;
  SaveTag := StrtoIntDef(GetIniDef('配置', '报价单报价管理列表', '', '1'), 1);
  If Not SaveTag In [1..4] Then SaveTag := 1;
  FTyp := SaveTag;
  Case Ftyp Of
    1: BmBtn.Down := True;
    2: GbBtn.Down := True;
    3: GysBtn.Down := True;
    4: YeaBtn.Down := True;
  End;
  InitTree; //刷新树
  EdtBtn.Enabled := AllowEdit; //允许点击编辑按钮
End;

Procedure TFrmBjdBjMng.InitTree; //刷新树
Var
  Fd: PVirtualNode;
Begin
  Case FTyp Of
    1: InitTreeByBm; //按部门分组
    2: InitTreeByGb; //按国别分组
    3: InitTreeByKH; //按客户分组
    4: InitTreeByYea; //按年月分组
    Else
      Exit;
  End;
  Fd := Vst.GetFirst;
  If Assigned(Fd) Then Begin
    Vst.Expanded[Fd] := True;
    Vst.Selected[Fd] := True;
    Vst.FocusedNode := Fd;
  End;
End;

function TFrmBjdBjMng.GetViewCond(AddWhere:Boolean=True):String;  //返回查询的限制条件
var
  KeyRqFld,MainTblName:String;
  EdtMans,ReadMans:String;
  CondList:TStrings;
begin

  GetFormEdtViewMans(Self,EdtMans,ReadMans);  //根据窗体类返回当前操作人员可编缉各查看的用户对象

  CondList := TStringList.Create;
  CondList.Add('(1=1)');
  try
    //加入查看权限
    if (IsManager=False) and (MyPos('所有人员',ReadMans,';')=0) then begin
      MainTblName :='报价单';
      CondList.Add(' and ((CHARINDEX('';''+业务员名称+'';'','+ AddYH(ReadMans)+')>0 )');
      if TblExistFld(MainTblName,'录入员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+录入员+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      if TblExistFld(MainTblName,'制单员名称')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+制单员名称+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      if TblExistFld(MainTblName,'操作员')=True then begin
        CondList.Add(' Or (CHARINDEX('';''+操作员+'';'','+ AddYH(ReadMans)+')>0 )');
      end;
      CondList.Add(')');
    end;
    //加入是否提交
//    if TblExistFld(MainTblName,'提交')=True then begin
//      if IsManager=False then begin
//        CondList.Add(' and (isnull(提交,0)=1 or 业务员名称='+addYH(PuserName)+')');
//      end;
//    end;
    //加入是否完成
//    if TblExistFld(MainTblName,'完成')=True then begin
//      case FShowType of
//        0: CondList.Add(' and isnull(完成,0)=0');
//        1: CondList.Add(' and isnull(完成,0)=1');
//      end;
//    end;
    case FSta of
      PsIn: CondList.Add(' and (ISNULL(报价完毕,0)=0)');   //未报价的
      psOut: CondList.Add(' and (ISNULL(报价完毕,0)=1)');   //未报价的
    end;

    If addWhere Then CondList.Insert(0,'Where ');
    Result := ' '+ CondList.Text;
  finally
    CondList.Free;
  end;
end;

Procedure TFrmBjdBjMng.InitTreeByBm; //按部门分组
Var
  Qry: TAdoQuery;
  Cond, OldBm, Bm, Yh: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;  //返回查询的限制条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '部门';
    Qry.SQL.Text := 'Select DISTINCT ISNULL(部门名称,'''') as 部门名称,ISNULL(业务员名称,'''') as 业务员名称 From 报价档案';
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 部门名称,业务员名称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有报价单';
    OldBm := '!@#$%^';
    Pd := Nil;
    While Not Qry.Eof Do Begin
      Bm := Trim(Qry.FieldByName('部门名称').AsString);
      Yh := Trim(Qry.FieldByName('业务员名称').AsString);
      If OldBm <> Bm Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := BM;
        OldBm := Bm;
      End;
      Nd := Vst.AddChild(Pd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Yh;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

Procedure TFrmBjdBjMng.InitTreeByGb; //按国别分组
Var
  Qry: TAdoQuery;
  Cond, Gb: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;  //返回查询的限制条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '国别';
    Qry.SQL.Text := 'Select DISTINCT 国别 From 报价档案';
    If Cond <> '' Then Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 国别');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有报价单';
    While Not Qry.Eof Do Begin
      Gb := Trim(Qry.FieldByName('国别').AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Gb;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

Procedure TFrmBjdBjMng.InitTreeByKH; //按客户分组
Var
  Qry: TAdoQuery;
  Cond, KH: String;
  Rd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;  //返回查询的限制条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '客户';
    Qry.SQL.Text := 'Select DISTINCT 客户简称 From 报价档案';
    Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 客户简称');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有报价单';
    While Not Qry.Eof Do Begin
      KH := Trim(Qry.FieldByName('客户简称').AsString);
      Nd := Vst.AddChild(Rd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := KH;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

Procedure TFrmBjdBjMng.InitTreeByYea; //按年月分组
Var
  Qry: TAdoQuery;
  Cond, OldYea, Yea, Mon: String;
  Rd, Pd, Nd: PVirtualNode;
  Data: PData;
Begin
  Cond := GetViewCond;  //返回查询的限制条件
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.ADOC;
  Vst.BeginUpdate;
  Try
    Vst.Header.Columns[0].Text := '年月';
    Qry.SQL.Text := 'Select DISTINCT Convert(VarChar(4),业务录入日期,112) As 年,SUBSTRING(Convert(VarChar(6),业务录入日期,112),5,2) As 月 From 报价档案';
    Qry.SQL.Add(Cond);
    Qry.SQL.Add('Order By 年 DESC,月 DESC');
    Qry.Open;
    Qry.First;
    Vst.Clear;
    Rd := Vst.AddChild(Nil);
    Data := Vst.GetNodeData(Rd);
    Data.Mc := '所有报价单';
    OldYea := '';
    Pd := Nil;
    While Not Qry.Eof Do Begin
      Yea := Trim(Qry.FieldByName('年').AsString);
      Mon := Trim(Qry.FieldByName('月').AsString);
      If OldYea <> Yea Then Begin
        PD := Vst.AddChild(Rd);
        Data := Vst.GetNodeData(Pd);
        Data.Mc := Yea;
        OldYea := Yea;
      End;
      Nd := Vst.AddChild(Pd);
      Data := Vst.GetNodeData(Nd);
      Data.Mc := Mon;
      Qry.Next;
    End;
    Qry.Close;
  Finally
    Qry.Free;
    Vst.EndUpdate;
  End;
End;

procedure TFrmBjdBjMng.NowarnMnuClick(Sender: TObject);
var
  Sets:string;
begin
  inherited;
  if NowarnMnu.Checked then
    Sets := '否'
  else
    Sets := '是';
  Set_Prop(PuserName+'需报价提醒',Sets);
end;

Procedure TFrmBjdBjMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMdiChild Then Action := CaFree;
End;

Procedure TFrmBjdBjMng.BmBtnClick(Sender: TObject);
Var
  aTag: Integer;
Begin
  aTag := (Sender As TSpeedButton).Tag;
  If Not (aTag In [1..4]) Then aTag := 1;
  FTyp := aTag;
  SetIni('配置', '报价单报价管理列表', IntToStr(FTyp), '');
  InitTree;
End;

Procedure TFrmBjdBjMng.VstGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  Var CellText: WideString);
Var
  Data: PData;
  Lv: Integer;
Begin
  If Not Assigned(Node) Then Exit;
  Data := Vst.GetNodeData(Node);
  Lv := Vst.GetNodeLevel(Node);
  CellText := Data.Mc;
  If Trim(CellText) = '' Then CellText := '<无名称>';
  If FTyp = 4 Then Begin
    Case Lv Of
      1: CellText := CellText + '年';
      2: CellText := CellText + '月';
    End;
  End;
End;

Procedure TFrmBjdBjMng.VstCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; Var Result: Integer);
Var
  Data1, Data2: PData;
Begin
  Data1 := Sender.GetNodeData(Node1);
  Data2 := Sender.GetNodeData(Node2);
  Case Column Of
    0: Result := CompareText(Data1.Mc, Data2.Mc);
  End;
End;

Procedure TFrmBjdBjMng.VstHeaderClick(Sender: TVTHeader;
  Column: TColumnIndex; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
Begin
  If Button = mbLeft Then Begin
    With Sender, Treeview Do Begin
      If SortColumn > NoColumn Then
        Columns[SortColumn].Options := Columns[SortColumn].Options + [coParentColor];
      If (SortColumn = NoColumn) Or (SortColumn <> Column) Then Begin
        SortColumn := Column;
        SortDirection := sdAscending;
      End
      Else
        If SortDirection = sdAscending Then
        SortDirection := sdDescending
      Else
        SortDirection := sdAscending;
      SortTree(SortColumn, SortDirection, False);
    End;
  End;
End;

Procedure TFrmBjdBjMng.OpenAllData; //打开所有的数据
Var
  Cond: String;
Begin
  Cond := GetViewCond;  //返回查询的限制条件
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    Add(Cond);
    Add('Order By ID DESC');
  end;
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBjdBjMng.OpenBmData(BmMc, YhMc: String); //打开部门数据
Var
  Cond: String;
Begin
  BmMc := Trim(BmMC);
  YhMc := Trim(YhMc);
  Cond := GetViewCond;  //返回查询的限制条件
  If (BmMc <> '-1') and (BmMc<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '部门名称=''' + Bmmc + '''';
  End else begin
    If BmMc='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL(部门名称,'''')=''''';
    end;
  end;
  If (YhMc <> '-1') and (YhMc<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '业务员名称=''' + Yhmc + '''';
  End else begin
    If YhMc='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + 'ISNULL(业务员名称,'''')=''''';
    end;
  end;
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    Add(Cond);
    Add('Order By ID DESC');
  end;
  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBjdBjMng.OpenGbData(Gb: String); //打开国别数据
Var
  Cond: String;
Begin
  GB := Trim(Gb);
  Cond := GetViewCond;  //返回查询的限制条件
  If Gb <> '' Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '国别=''' + GB + '''';
  End;
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    Add(Cond);
    Add('Order By ID DESC');
  end;

  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBjdBjMng.OpenKHData(KH: String); //打开客户数据
Var
  Cond: String;
Begin
  KH := Trim(KH);
  Cond := GetViewCond;  //返回查询的限制条件
  If KH <> '' Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + ' 客户简称=' + AddYH(KH);
  End;
  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
      Add(Cond);
    Add('Order By ID DESC ');
  end;

  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

Procedure TFrmBjdBjMng.OpenYeaData(Yea, Mon: String); //打开年度数据
Var
  Cond: String;
Begin
  Yea := Trim(Yea);
  Mon := Trim(Mon);
  Cond := GetViewCond;  //返回查询的限制条件
  If (Yea <> '-1') and (Yea<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(Convert(VarChar(4),业务录入日期,112)='+AddYH(Yea)+')';
  End else begin
    if Yea='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '((业务录入日期 IS NULL) Or  (Convert(VarChar(4),业务录入日期,112)='+AddYH(Yea)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),业务录入日期,112)=''1900''))';
    end;
  end;
  If (Mon <> '-1') and (Mon<>'') Then Begin
    Cond := Cond + ' And ';
    Cond := Cond + '(SUBSTRING(Convert(VarChar(6),业务录入日期,112),5,2)='+AddYH(Mon)+')';
  End Else begin
    If Mon='' then begin
      Cond := Cond + ' And ';
      Cond := Cond + '((业务录入日期 IS NULL) Or (SUBSTRING(Convert(VarChar(6),业务录入日期,112),5,2)='+AddYH(Mon)+'))';
      Cond := Cond + ' Or (Convert(VarChar(4),业务录入日期,112)=''1900''))';
    end;
  end;

  If ListTbl.Active Then ListTbl.Close;
  with ListTbl.SQL do begin
    Clear;
    Add(FSelSQL);
    If Cond<>'' then begin
      Add(Cond);
    end;
    Add('Order By ID DESC');
  end;

  Try
    ListTbl.Open;
  Except
    Copyto(ListTbl.SQl.Text);
    MessageError('不能打开数据!');
  End;
End;

procedure TFrmBjdBjMng.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  NowarnMnu.Checked := Get_Prop(PuserName+'需报价提醒')='是';
end;

Procedure TFrmBjdBjMng.VstChange(Sender: TBaseVirtualTree;
  Node: PVirtualNode);
Var
  Lv: Integer;
  Data: PData;
  BmMc, YhMc, Gb, ScCj, Yea, Mon: String;
  Pd: PVirtualNode;
Begin
  If Not Assigned(Node) Then Exit;
  Try
    Screen.Cursor := crSQLWait;
    MsgPnl.Visible := True;
    Application.ProcessMessages;
    Lv := Vst.GetNodeLevel(Node);
    Data := Vst.GetNodeData(Node);
    Case Lv Of
      0: OpenAllData; //打开所有的数据
      1: Begin
          Case FTyp Of
            1: Begin
                BmMc := Data.Mc;
                YhMc := '-1';
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            2: Begin
                Gb := Data.Mc;
                OpenGbData(Gb); //打开国别数据
              End;
            3: Begin
                Sccj := Data.Mc;
                OpenKHData(Sccj); //打开客户数据
              End;
            4: Begin
                Yea := Data.Mc;
                Mon := '-1';
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
          End;
        End;
      2: Begin
          Case FTyp Of
            1: Begin
                BmMc := '-1'; //因为系统中用户名唯一,所以无需判断部门
                YhMc := Data.Mc;
                OpenBmData(BmMc, YhMc); //打开部门数据
              End;
            4: Begin
                Mon := Data.Mc;
                Yea := '-1';
                Pd := Node.Parent;
                If Assigned(Pd) Then Begin
                  Data := Vst.GetNodeData(Pd);
                  Yea := Data.Mc;
                End;
                OpenYeaData(Yea, Mon); //打开年度数据
              End;
          End;
        End;
    End;
  Finally
    MsgPnl.Visible := False;
    Screen.Cursor := crDefault;
  End;
End;

Procedure TFrmBjdBjMng.FormDestroy(Sender: TObject);
Begin
  If cxSplitter1.State = ssOpened Then
    SetIni('配置', '报价单报价列表状态', '打开', '')
  Else
    SetIni('配置', '报价单报价列表状态', '关闭', '');
  View1.CustSaveToIni();
End;

procedure TFrmBjdBjMng.EdtBtnClick(Sender: TObject);
var
  Kdx:Integer;
  vv:Variant;
  BJDH:String;
begin
  If View1.DataController.Controller.SelectedRecordCount=0 then Exit;
  Kdx:=View1.GetItemIndex('报价单号');
  if Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then exit;
  BJDH:=VarAsType(vv,varString);
  OpenBjd(BJDH,ListTbl);
end;

procedure TFrmBjdBjMng.ExtBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmBjdBjMng.DelBtnClick(Sender: TObject);
Var
  Kdx:Integer;
  vv:Variant;
  w: word;
  Qry: TAdoQuery;
  DelNo: String;
  Lock:Boolean;
Begin
  If View1.DataController.Controller.SelectedRecordCount=0 then Exit;
  if View1.DataController.Controller.SelectedRecordCount>1 then Begin
    ShowMessage('删除单证时,只允许一张一张地删除!');
    Exit;
  end;
  Kdx:=View1.GetItemIndex('锁定');
  if Kdx=-1 then exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then vv:=False;
  Lock:=VarasType(vv,varBoolean);
  if Lock then Begin
    ShowMessage('当前单证已经锁定,不允许删除!');
    Exit;
  end;

  Kdx:=View1.GetItemIndex('报价单号');
  if Kdx=-1 then Exit;
  vv:=View1.DataController.Controller.SelectedRecords[0].Values[Kdx];
  if vartype(vv) in [varNull,varEmpty] then exit;
  DelNo:=VarAsType(vv,varString);

  If (Get_Prop('打印过的数据必须管理员删除', '是') = '是') And
    (GetHasPrint('报价档案', '报价单号', DELNO)) Then Begin
    ShowMessage('该单据已经被打印,如果要删除,请联系管理员删除!');
    Exit;
  End;
  w := Application.MessageBox(PansiChar('是否删除当前报价单报价?[' + DelNo + ']'), pchar(Caption), MB_YESNO + MB_ICONQUESTION);
  If w = idYes Then Begin
    Qry := TAdoQuery.Create(Self);
    Try
      Try
        Qry.Connection := SvData.ADOC;
        Qry.SQL.Text := '删除单张单证 ''' + DelNo + '''';
        Qry.ExecSQL;
        ListTbl.Delete;
        ShowMessage('单证[' + DelNo + ']已经删除!');
      Except
        Raise;
      End;
    Finally
      Qry.Free;
    End;
  End;
end;

procedure TFrmBjdBjMng.AllBtnClick(Sender: TObject);
begin
  case (Sender as TSpeedButton).Tag Of
    0: FSta:=psAuto;
    1: FSta:=psOut;
    2: FSta:=psIn;
  End;
  InitTree;
  If Assigned(Vst.FocusedNode) Then begin
    Vst.OnChange(Vst,Vst.FocusedNode);
  end;
end;

End.

