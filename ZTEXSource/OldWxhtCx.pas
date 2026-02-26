unit OldWxhtCx;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ExtCtrls, RxGIF, Buttons, ComCtrls,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit, DB,
  cxDBData, ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxExportGrid4Link,
  cxGridCustomPopupMenu, cxGridPopupMenu, Menus, cxDataStorage,
  cxCurrencyEdit, cxButtonEdit, cxCalc, cxDropDownEdit, cxCalendar, cxMemo,
  Easysize, cxSplitter, AutoPnl, rxToolEdit;

type
  TFrmWxHtCx = class(TForm)
    Panel1: TAutoPanel;
    Rb2: TRadioButton;
    RB3: TRadioButton;
    Rb4: TRadioButton;
    Rb5: TRadioButton;
    Rb6: TRadioButton;
    Rb7: TRadioButton;
    Rb1: TRadioButton;
    Rb8: TRadioButton;
    Bevel1: TBevel;
    Panel2: TAutoPanel;
    Label2: TLabel;
    DateEdit1: TDateEdit;
    DateEdit2: TDateEdit;
    CheckBox1: TCheckBox;
    GrpBox1: TGroupBox;
    TxtBox: TComboBox;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    MainView1: TcxGridDBTableView;
    MainLevel: TcxGridLevel;
    cxGrid1: TcxGrid;
    CxMain: TADOQuery;
    CxQryS: TDataSource;
    MainView1DBColumn: TcxGridDBColumn;
    MainView1DBColumn1: TcxGridDBColumn;
    MainView1DBColumn2: TcxGridDBColumn;
    MainView1DBColumn4: TcxGridDBColumn;
    MainView1DBColumn6: TcxGridDBColumn;
    MainView1DBColumn7: TcxGridDBColumn;
    MainView1DBColumn8: TcxGridDBColumn;
    MainView1DBColumn9: TcxGridDBColumn;
    MainView1DBColumn10: TcxGridDBColumn;
    MainView1DBColumn11: TcxGridDBColumn;
    MainView1USD1: TcxGridDBColumn;
    MainView1RMB1: TcxGridDBColumn;
    MainView1DBColumn24: TcxGridDBColumn;
    MainView1DBColumn34: TcxGridDBColumn;
    MainView1DBColumn49: TcxGridDBColumn;
    MainView1DBColumn51: TcxGridDBColumn;
    MainView1OK: TcxGridDBColumn;
    CxPopup: TcxGridPopupMenu;
    CxDetail: TADOQuery;
    CxDetailS: TDataSource;
    Splitter1: TSplitter;
    SPView1: TcxGridDBTableView;
    SpLevel: TcxGridLevel;
    cxGrid2: TcxGrid;
    SPView1DBColumn: TcxGridDBColumn;
    SPView1DBColumn2: TcxGridDBColumn;
    SPView1DBColumn7: TcxGridDBColumn;
    SPView1DBColumn8: TcxGridDBColumn;
    SPView1DBColumn9: TcxGridDBColumn;
    SPView1DBColumn10: TcxGridDBColumn;
    SPView1DBColumn11: TcxGridDBColumn;
    SPView1DBColumn12: TcxGridDBColumn;
    SPView1DBColumn13: TcxGridDBColumn;
    SPView1DBColumn14: TcxGridDBColumn;
    SPView1DBColumn15: TcxGridDBColumn;
    SPView1DBColumn16: TcxGridDBColumn;
    SPView1DBColumn17: TcxGridDBColumn;
    SPView1DBColumn19: TcxGridDBColumn;
    SPView1DBColumn21: TcxGridDBColumn;
    SPView1DBColumn23: TcxGridDBColumn;
    SPView1DBColumn24: TcxGridDBColumn;
    SPView1DBColumn25: TcxGridDBColumn;
    MainView1DBColumn3: TcxGridDBColumn;
    MainView1DBColumn5: TcxGridDBColumn;
    MainView1DBColumn12: TcxGridDBColumn;
    cxGrid3: TcxGrid;
    MainView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGrid4: TcxGrid;
    SPView2: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    MainView2DBColumn: TcxGridDBColumn;
    MainView2DBColumn1: TcxGridDBColumn;
    MainView2DBColumn2: TcxGridDBColumn;
    MainView2DBColumn4: TcxGridDBColumn;
    MainView2DBColumn7: TcxGridDBColumn;
    MainView2DBColumn8: TcxGridDBColumn;
    MainView2DBColumn9: TcxGridDBColumn;
    MainView2DBColumn10: TcxGridDBColumn;
    MainView2DBColumn11: TcxGridDBColumn;
    MainView2DBColumn12: TcxGridDBColumn;
    MainView2DBColumn13: TcxGridDBColumn;
    MainView2DBColumn27: TcxGridDBColumn;
    MainView2DBColumn28: TcxGridDBColumn;
    MainView2DBColumn36: TcxGridDBColumn;
    MainView2DBColumn44: TcxGridDBColumn;
    MainView2DBColumn45: TcxGridDBColumn;
    MainView2DBColumn46: TcxGridDBColumn;
    MainView2DBColumn47: TcxGridDBColumn;
    MainView2OK: TcxGridDBColumn;
    SPView2DBColumn: TcxGridDBColumn;
    SPView2DBColumn2: TcxGridDBColumn;
    SPView2DBColumn7: TcxGridDBColumn;
    SPView2DBColumn9: TcxGridDBColumn;
    SPView2DBColumn10: TcxGridDBColumn;
    SPView2DBColumn11: TcxGridDBColumn;
    SPView2DBColumn12: TcxGridDBColumn;
    SPView2DBColumn14: TcxGridDBColumn;
    SPView2DBColumn15: TcxGridDBColumn;
    SPView2DBColumn16: TcxGridDBColumn;
    SPView2DBColumn17: TcxGridDBColumn;
    SPView2DBColumn19: TcxGridDBColumn;
    SPView2DBColumn21: TcxGridDBColumn;
    SPView2DBColumn23: TcxGridDBColumn;
    SPView2DBColumn24: TcxGridDBColumn;
    SPView2DBColumn25: TcxGridDBColumn;
    cxGrid5: TcxGrid;
    MainView3: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    cxGrid6: TcxGrid;
    SPView3: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    MainView3DBColumn: TcxGridDBColumn;
    MainView3DBColumn1: TcxGridDBColumn;
    MainView3DBColumn2: TcxGridDBColumn;
    MainView3DBColumn5: TcxGridDBColumn;
    MainView3DBColumn6: TcxGridDBColumn;
    MainView3DBColumn7: TcxGridDBColumn;
    MainView3DBColumn31: TcxGridDBColumn;
    MainView3DBColumn32: TcxGridDBColumn;
    MainView3DBColumn73: TcxGridDBColumn;
    MainView3DBColumn84: TcxGridDBColumn;
    MainView3DBColumn96: TcxGridDBColumn;
    MainView3DBColumn99: TcxGridDBColumn;
    MainView3DBColumn100: TcxGridDBColumn;
    MainView3DBColumn108: TcxGridDBColumn;
    MainView3DBColumn111: TcxGridDBColumn;
    MainView3DBColumn112: TcxGridDBColumn;
    MainView3DBColumn117: TcxGridDBColumn;
    MainView3DBColumn118: TcxGridDBColumn;
    MainView3DBColumn119: TcxGridDBColumn;
    MainView3DBColumn120: TcxGridDBColumn;
    MainView3DBColumn127: TcxGridDBColumn;
    SPView3DBColumn: TcxGridDBColumn;
    SPView3DBColumn3: TcxGridDBColumn;
    SPView3DBColumn4: TcxGridDBColumn;
    SPView3DBColumn6: TcxGridDBColumn;
    SPView3DBColumn8: TcxGridDBColumn;
    SPView3DBColumn9: TcxGridDBColumn;
    SPView3DBColumn10: TcxGridDBColumn;
    SPView3DBColumn12: TcxGridDBColumn;
    SPView3DBColumn13: TcxGridDBColumn;
    SPView3DBColumn14: TcxGridDBColumn;
    SPView3DBColumn15: TcxGridDBColumn;
    SPView3DBColumn16: TcxGridDBColumn;
    SPView3DBColumn21: TcxGridDBColumn;
    SPView3DBColumn22: TcxGridDBColumn;
    SPView3DBColumn23: TcxGridDBColumn;
    SPView3DBColumn24: TcxGridDBColumn;
    SPView3DBColumn25: TcxGridDBColumn;
    SPView3DBColumn26: TcxGridDBColumn;
    MainView3DBColumn3: TcxGridDBColumn;
    Panel3: TAutoPanel;
    SeeBtn: TBitBtn;
    PrintBtn: TBitBtn;
    TotalBtn: TBitBtn;
    SPView1DBColumn1: TcxGridDBColumn;
    SPView2DBColumn1: TcxGridDBColumn;
    SPView3DBColumn1: TcxGridDBColumn;
    FormResizer1: TFormResizer;
    cxSplitter1: TcxSplitter;
    cxSplitter2: TcxSplitter;
    cxSplitter3: TcxSplitter;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Rb1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure SeeBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1Click(Sender: TObject);
    procedure cxGrid1MouseEnter(Sender: TObject);
    procedure PrintBtnClick(Sender: TObject);
    procedure TotalBtnClick(Sender: TObject);
    procedure MainView1DblClick(Sender: TObject);
    procedure MainView2DblClick(Sender: TObject);
    procedure MainView3DblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    FDataType:Integer;   //查询的数据类型
    FRadioType:Integer;  //检查的按钮的类型
    CustCond:String;     //用户自定义的条件
    Procedure SetDataType(Const Value:Integer);   //查询的数据类型
    Procedure SetRadioType(Const Value:Integer);  //检查的按钮的类型
    Function DoubleYH(Sous:String):String;      //对引号重复

    Procedure SearchWxht  ;  //查询外销合同
    Procedure SearchNxht  ;  //查询内销合同
    Procedure SearchBill  ;  //查询单证数据
  public
    { Public declarations }
    CxLevel:Integer;     //查询人员的级别  1:业务员级;2部门经理级;3总经理级
    MainTbl,DetailTbl:String;
    Property DataType:Integer Read FDataType Write SetDataType ;   //查询的数据类型
    Property RadioType:Integer Read FRadioType Write SetRadioType ;  //检查的按钮的类型
  end;

var
  FrmWxHtCx: TFrmWxHtCx;

implementation

uses MyPublic, Sv_Data, Values, PrnGridSet, Total , CustomCondition,
  Set_Color, MyDialog , WxHt, Trade_GN;

{$R *.dfm}

Procedure TFrmWxHtCx.SetDataType(Const Value:Integer) ;   //查询的数据类型
Begin
  If FDataType=Value Then Exit;
  FDataType := Value ;
  Case Value Of
    1: Begin
         MainTbl:='外销合同';
         DetailTbl:='外销合同明细';
         Caption :='外销合同查询';
       End;
    2: Begin
         MainTbl:='购销合同';
         DetailTbl:='购销合同明细';
         Caption :='购销合同查询';

       End;
     3: Begin
         MainTbl:='单证数据';
         DetailTbl:='明细数据一';
         Caption :='出口明细单查询';
       End;
  End;
  Case CxLevel of
    1: Caption := Caption+'(业务员级)' ;
    2: Caption := Caption+'(部门经理级)' ;
    3: Caption := Caption+'(总经理级)' ;
  End;
End;

Procedure TFrmWxHtCx.SetRadioType(Const Value:Integer);  //检查的按钮的类型
Var
  s:String;
Begin
  If FRadioType=Value Then Exit;
  FRadioType := Value;
  txtBox.Enabled := True ;
  TxtBox.Items.Clear ;
  GrpBox1.Visible := False ;
  Case Value Of
    1: Begin  //日期
         GrpBox1.Visible := False ;
       End;
    2: Begin  //客户
         GrpBox1.Visible := True ;
         GrpBox1.Caption := '客户名称';
         If DataType=2 Then FreshComBoBox(TxtBox,'客户表','客户名称','国别=''中国''')
         Else Begin
           Case CxLevel Of
             1:FreshComBoBox(TxtBox,'客户表','客户名称','使用人员 Like ''%;'+PuserName+';%'' AND 国别<>''中国'' AND 国别<>''CHINA''');
             2:FreshComBoBox(TxtBox,'客户表','客户名称','使用部门 Like ''%;'+Pbmmc+';%'' AND 国别<>''中国'' AND 国别<>''CHINA''');
             3:FreshComBoBox(TxtBox,'客户表','客户名称','国别<>''中国'' AND 国别<>''CHINA''');
           End;
         End;
         TxtBox.Items.Insert(0,'[所有客户]');
       End;
    3: Begin    //部门
         GrpBox1.Visible := True ;
         GrpBox1.Caption := '部门名称';
         FreshComBoBox(TxtBox,'部门表','部门名称','');
         TxtBox.Items.Insert(0,'[所有部门]');
         Case CxLevel Of
           1,2: Begin
               TxtBox.ItemIndex := TxtBox.Items.IndexOf(PBmmc);
               TxtBox.Enabled := False ;
             End;
           3:Begin
               TxtBox.ItemIndex := 0;
               TxtBox.Enabled := True ;
             End;
         End;
       End;
    4: Begin     //业务员
         GrpBox1.Visible := True ;
         GrpBox1.Caption := '业务员名称';
         Case CxLevel Of
           1: TxtBox.Items.Add(PUserName);
           2: FreshComBoBox(TxtBox,'用户表','姓名','部门编号='''+PBmBh+'''');
           3: FreshComBoBox(TxtBox,'用户表','姓名');
         End;
         If CxLevel<>1 Then TxtBox.Items.Insert(0,'[所有人员]');
         TxtBox.ItemIndex := 0 ;
       End;
    5: Begin     //大类
         GrpBox1.Visible := True ;
         GrpBox1.Caption := '产品类别';
         FreshComBoBox(TxtBox,'产品表','类别');
         TxtBox.Items.Insert(0,'[所有类别]');
         TxtBox.ItemIndex := 0 ;
       End;
    6: Begin     //产品
         GrpBox1.Visible := True ;
         GrpBox1.Caption := '产品名称';
         If DataType<>2 Then FreshComBoBox(TxtBox,'类别','产品名称')
         Else FreshComBoBox(TxtBox,'产品表','中文名称');
         TxtBox.Items.Insert(0,'[所有产品]');
         TxtBox.ItemIndex := 0 ;
       End;
    7: Begin     //按国家查询
         GrpBox1.Visible := True ;
         GrpBox1.Caption := '按国家查询';
         FreshComBoBox(TxtBox,'F_地区国别','英文名');
         TxtBox.Items.Insert(0,'[所有国家]');
         TxtBox.ItemIndex := 0 ;
       End;
    8: Begin
         S:='';
         Case DataType Of
           1: S:=GetQueryCondition(SvData.ADOC,'外销合同');
           2: S:=GetQueryCondition(SvData.ADOC,'购销合同');
           3: S:=GetQueryCondition(SvData.ADOC,'信用证条款');
         End;
         if S='' then Exit;
         if S<>'MrCancel' then CustCond := S
         Else CustCond:='';
       End;
  End;
  If TxtBox.ItemIndex = -1 Then TxtBox.ItemIndex := 0 ;

End;
procedure TFrmWxHtCx.FormCreate(Sender: TObject);
begin
  FormResizer1.InitializeForm ;
  DataType:=1;  //默认查询的数据是外销合同
  RadioType:=1;
  Rb1.Checked := True ;
end;

procedure TFrmWxHtCx.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  If FormStyle=FsMdiChild Then Action := CaFree ;
end;

procedure TFrmWxHtCx.Rb1Click(Sender: TObject);
begin
  RadioType := (Sender as TRadioButton).Tag ;
end;

procedure TFrmWxHtCx.CheckBox1Click(Sender: TObject);
begin
  SetColor(DateEdit1,CheckBox1.Checked) ;
  SetColor(DateEdit2,CheckBox1.Checked) ;
end;

procedure TFrmWxHtCx.FormShow(Sender: TObject);
Var
  i:Integer;
begin
  For i:=0 To PageControl1.PageCount -1 Do
    PageControl1.Pages[i].TabVisible := False ;
  PageControl1.ActivePageIndex := DataType-1 ;
  Rb7.Enabled := DataType<>2 ; 
  DateEdit1.Date := YearFirstDay(Date);
  DateEdit2.Date := MonEndDay(Date);
  Case DataType Of
    1: Begin
         RestoreGridViewFromSv(MainView1,'统计查询'+MainView1.Name);
         RestoreGridViewFromSv(SpView1,'统计查询'+SpView1.Name);
       End;
    2: Begin
         RestoreGridViewFromSv(MainView2,'统计查询'+MainView2.Name);
         RestoreGridViewFromSv(SpView2,'统计查询'+SpView2.Name);
       End;
    3: Begin
         RestoreGridViewFromSv(MainView3,'统计查询'+MainView3.Name);
         RestoreGridViewFromSv(SpView3,'统计查询'+SpView3.Name);
       End;
  End;
end;

Function TFrmWxHtCx.DoubleYH(Sous:String):String;      //对引号重复
Var
  i:Integer;
  s:String;
Begin
  s:='';
  For i:=1 to Length(Sous) Do Begin
    If Sous[i]='''' Then
      s:=s+Sous[i]+''''
    Else
      s:=s+Sous[i];
  End;
  Result := S ;
End;

procedure TFrmWxHtCx.SeeBtnClick(Sender: TObject);
Begin
  Try
    SeeBtn.Enabled := False ;
//    ShowMsg('正在执行查询,请稍候...');
    PageControl1.ActivePageIndex := DataType-1;
    Case DataType Of
      1: SearchWxht  ;  //查询外销合同
      2: SearchNxht  ;  //查询内销合同
      3: SearchBill  ;  //查询单证数据
    End;
    PrintBtn.Enabled := Not CxMain.IsEmpty  ;
    TotalBtn.Enabled := Not CxMain.IsEmpty  ;
  Finally
    SeeBtn.Enabled := True ;
//    FreeMsg ;
  End;
end;


procedure TFrmWxHtCx.cxGrid1Click(Sender: TObject);
begin
  If CxPopup.Grid <> (Sender As TCxGrid) Then
    CxPopup.GRid := (Sender As TCxGrid);
end;

procedure TFrmWxHtCx.cxGrid1MouseEnter(Sender: TObject);
begin
  If CxPopup.Grid <> (Sender As TCxGrid) Then
    CxPopup.GRid := (Sender As TCxGrid);
end;

Procedure TFrmWxHtCx.SearchWxht  ;  //查询外销合同
Var
  DateStr,TranSQL,WhereSQL,MxWhereSQL,RunSQL:String;
  Txt,Txt0:String;
begin
  TranSQL:='';
  Txt:=Trim(TxtBox.Text);
  If TxtBox.Items.IndexOf(Txt)<>-1 Then
    TxtBox.ItemIndex := TxtBox.Items.IndexOf(Txt);
//  If TxtBox.ItemIndex = 0 Then Txt:='';
  If CxMain.Active Then CxMain.Close ;
  CxMain.SQL.Clear ;
  DateStr:='日期>='''+DateEdit1.Text+''' And 日期<='''+DateEdit2.Text+' 23:59:59''';
  If CheckBox1.Checked Then CxMain.SQL.Add('AND '+DateStr);
  Case RadioType Of
    1:Begin
        Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
      End;
    2: Begin    //客户
         Case ManType Of
           3: Begin   //总经理人员
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:= 'AND 客户编号 In (Select 客户编号 From 国外客户 Where 客户名称 Like ''%'+Txt+'%'')';
              End;
           2: Begin  //部门经理人员
                TranSQL:= 'AND 客户编号 In (Select 客户编号 From 国外客户 Where 使用部门 Like ''%;'+Pbmmc+';%''';
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:=TranSQL+' And 客户名称 Like ''%'+Txt+'%''';
                TranSQL:=TranSQL+')';
              End;
           Else Begin   //个人级业务人员
                TranSQL:= 'AND 客户编号 In (Select 客户编号 From 国外客户 Where 使用人员 Like ''%;'+PuserName+';%''';
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:=TranSQL+' And 客户名称 Like ''%'+Txt+'%''';
                TranSQL:=TranSQL+')';
              End;
         End;
       End;
    3: Begin    //部门
         Case ManType Of
           3: Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
              End;
           2: Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
                TranSQL:= ' AND 部门编号='''+PbmBh+'''';
              End;
           Else Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
                TranSQL:= TranSQL+' AND 业务员编号='''+PuserId+'''';
              End;
         End;
       End;
    4: Begin    //业务员
         Txt:=Trim(TxtBox.Text);
         If Pos('[所有',Txt)=0 Then Begin
           TranSQL:= 'AND 业务员编号 In (Select 编号 From 用户表 Where 姓名 Like ''%'+Txt+'%'' Or 编号=''+PuserId+'')';
         End Else Begin
           TranSQL:= 'AND (业务员名称 In '+PManList+' Or 业务员名称='''+PuserName+''')' ;
         End;
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    5: Begin      //大类
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 合同号 In (Select 合同号 From 外销合同明细 Where 产品编号 In (Select 产品编号 From 商品表 Where 类别目录 Like ''%'+Txt+'%''))';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    6: Begin      //产品名称
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 合同号 In (Select 合同号 From 外销合同明细 Where 产品编号 In (Select 产品编号 From 商品表 Where 英文名称 Like ''%'+Txt+'%''))';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    7: Begin     //贸易国别
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 贸易国别 Like ''%'+Txt+'%''';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    8: Begin
         CustCond:=Trim(CustCond);
         If CustCond<>'' Then
           TranSQL:='AND '+CustCond;
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
  End;
  TranSQL:=Trim(TranSQL);
  If Not CheckBox1.Checked Then Begin
    If Pos('AND ',UpperCase(TranSQL))=1 Then Delete(TranSQL,1,4);
  End Else Begin
    If (Pos('AND ',UpperCase(TranSQL))=0) And (Trim(TranSQL)<>'') Then
      TranSQL:='AND '+TranSQL ;
  End;
  If TranSQL<>'' Then CxMain.SQL.Add(TranSQL);
  If CxMain.SQL.Count > 0 Then Begin
    Txt0:=CxMain.SQL.Strings[0];
    CxMain.SQL.Delete(0);
    If Pos('AND ',UpperCase(Txt0))=1 Then Delete(Txt0,1,4);
    Txt0:=' Where '+Txt0;
    CxMain.SQL.Insert(0,Txt0);
  End;
  WhereSQL:= Trim(CxMain.SQL.Text) ;
  MxWhereSQL := Trim(CxMain.SQL.Text) ;
  WhereSQL:=''''+DoubleYH(WhereSQL)+'''';
  CxMain.SQL.Clear ;
  RunSQL := 'RunSQL 1,1,'+WhereSQL+','+'''''';
  CxMain.SQL.Text :=RunSQL;
  Try
    CxMain.Open ;
  Except
    Copyto(CxMain.SQL.Text);
    MyShowMsg('主表不能执行查询!,请检查!',10);
  End;

  MxWhereSQL := '';
  Case RadioType Of  //如果是查询产品
    5: MxWhereSQL :=' Where 产品编号 In (Select 产品编号 From 商品表 Where 类别目录 Like ''%'+Txt+'%'')';
    6: MxWhereSQL :=' Where 产品编号 In (Select 产品编号 From 商品表 Where 英文名称 Like ''%'+Txt+'%'')';
  End;
  MxWhereSQL:=''''+DoubleYH(MxWhereSQL)+'''';
  If CxDetail.Active Then CxDetail.Close ;
  CxDetail.SQL.Clear ;
  RunSQL:='RunSQL 1,2,'+WhereSQL+','+MxWhereSQL;
  CXDetail.SQL.Text := RunSQL ;
  Try
    CxDetail.Open;
  Except
    //Copyto(CxDetail.SQL.Text);
    MyShowMsg('明细不能执行查询!,请检查!',10);
  End;
End;

Procedure TFrmWxHtCx.SearchNxht  ;  //查询内销合同
Var
  DateStr,TranSQL,WhereSQL,MxWhereSQL,RunSQL:String;
  Txt,Txt0:String;
begin
  Txt:=Trim(TxtBox.Text);
  If TxtBox.ItemIndex = 0 Then Txt:='';
  If CxMain.Active Then CxMain.Close ;
  CxMain.SQL.Clear ;
  DateStr:='日期>='''+DateEdit1.Text+''' And 日期<='''+DateEdit2.Text+' 23:59:59''';
  If CheckBox1.Checked Then CxMain.SQL.Add('AND '+DateStr);
  Case RadioType Of
    1:Begin
        Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
      End;
    2: Begin    //客户
        //Case ManType Of
        //   3: Begin   //总经理人员
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:= 'AND 客户编号 In (Select 厂商编号 From 厂商资料 Where 厂商名称 Like ''%'+Txt+'%'')';

         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' and 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' and 业务员编号='''+PUserId+'''';
             End;
         End;

        {      End;
           2: Begin  //部门经理人员
                TranSQL:= 'AND 客户编号 In (Select 厂商编号 From 厂商资料 Where 使用部门 Like ''%;'+Pbmmc+';%''';
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:=TranSQL+' And 客户名称 Like ''%'+Txt+'%''';
                TranSQL:=TranSQL+')';
              End;
           Else Begin   //个人级业务人员
                TranSQL:= 'AND 客户编号 In (Select 厂商编号 From 厂商资料 Where 使用人员 Like ''%;'+PuserName+';%''';
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:=TranSQL+' And 客户名称 Like ''%'+Txt+'%''';
                TranSQL:=TranSQL+')';
              End;

         End; }
       End;
    3: Begin    //部门
         Case ManType Of
           3: Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
              End;
           2: Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
                TranSQL:= ' AND 部门编号='''+PbmBh+'''';
              End;
           Else Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
                TranSQL:= TranSQL+' AND 业务员编号='''+PuserId+'''';
              End;
         End;
       End;
    4: Begin    //业务员
         Txt:=Trim(TxtBox.Text);
         If Pos('[所有',Txt)=0 Then Begin
           TranSQL:= 'AND 业务员编号 In (Select 编号 From 员工表 Where 姓名 Like ''%'+Txt+'%'' Or 编号=''+PuserId+'')';
         End Else Begin
           TranSQL:= 'AND (业务员名称 In '+PManList+' Or 业务员名称='''+PuserName+''')' ;
         End;
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    5: Begin      //大类
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 合同号 In (Select 合同号 From 购销合同明细 Where 产品编号 In (Select 产品编号 From 商品表 Where 类别目录 Like ''%'+Txt+'%''))';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    6: Begin      //产品名称
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 合同号 In (Select 合同号 From 购销合同明细 Where 产品编号 In (Select 产品编号 From 商品表 Where 英文名称 Like ''%'+Txt+'%''))';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    7: Begin     //贸易国别
      //   If TxtBox.ItemIndex <> 0 Then
      //   TranSQL:= 'AND 贸易国别 Like ''%'+Txt+'%''';
       End;
    8: Begin
         CustCond:=Trim(CustCond);
         If CustCond<>'' Then
           TranSQL:='AND '+CustCond;
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
  End;
  TranSQL:=Trim(TranSQL);
  If Not CheckBox1.Checked Then Begin
    If Pos('AND ',UpperCase(TranSQL))=1 Then Delete(TranSQL,1,4);
  End Else Begin
    If (Pos('AND ',UpperCase(TranSQL))=0) And (Trim(TranSQL)<>'') Then
      TranSQL:='AND '+TranSQL ;
  End;
  If TranSQL<>'' Then CxMain.SQL.Add(TranSQL);
  If CxMain.SQL.Count > 0 Then Begin
    Txt0:=CxMain.SQL.Strings[0];
    CxMain.SQL.Delete(0);
    If Pos('AND ',UpperCase(Txt0))=1 Then Delete(Txt0,1,4);
    Txt0:=' Where '+Txt0;
    CxMain.SQL.Insert(0,Txt0);
  End;
  WhereSQL:= Trim(CxMain.SQL.Text) ;
  MxWhereSQL := Trim(CxMain.SQL.Text) ;
  WhereSQL:=''''+DoubleYH(WhereSQL)+'''';
  CxMain.SQL.Clear ;
  RunSQL := 'RunSQL 2,1,'+WhereSQL+','+'''''';
  CxMain.SQL.Text :=RunSQL;
  Try
    CxMain.Open ;
    Copyto(CxMain.SQL.Text);
  Except
    Copyto(CxMain.SQL.Text);
    MyShowMsg('主表不能执行查询!,请检查!',10);
  End;

  MxWhereSQL := '';
  Case RadioType Of  //如果是查询产品
    5: MxWhereSQL :=' Where 产品编号 In (Select 产品编号 From 商品表 Where 类别目录 Like ''%'+Txt+'%'')';
    6: MxWhereSQL :=' Where 产品编号 In (Select 产品编号 From 商品表 Where 英文名称 Like ''%'+Txt+'%'')';
  End;
  MxWhereSQL:=''''+DoubleYH(MxWhereSQL)+'''';
  If CxDetail.Active Then CxDetail.Close ;
  CxDetail.SQL.Clear ;
  RunSQL:='RunSQL 2,2,'+WhereSQL+','+MxWhereSQL;
  CXDetail.SQL.Text := RunSQL ;
  Try
    CxDetail.Open;
  Except
    //Copyto(CxDetail.SQL.Text);
    MyShowMsg('明细不能执行查询!,请检查!',10);
  End;
End;

Procedure TFrmWxHtCx.SearchBill  ;  //查询单证数据
Var
  DateStr,TranSQL,WhereSQL,MxWhereSQL,RunSQL:String;
  Txt,Txt0:String;
begin
  Txt:=Trim(TxtBox.Text);
  If TxtBox.ItemIndex = 0 Then Txt:='';
  If CxMain.Active Then CxMain.Close ;
  CxMain.SQL.Clear ;
  DateStr:='提单日期>='''+DateEdit1.Text+''' And 提单日期<='''+DateEdit2.Text+' 23:59:59''';
  If CheckBox1.Checked Then CxMain.SQL.Add('AND '+DateStr);
  Case RadioType Of
    1:Begin
        Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
      End;
    2: Begin    //客户
         Case ManType Of
           3: Begin   //总经理人员
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:= 'AND 客户编号 In (Select 客户编号 From 国外客户 Where 客户名称 Like ''%'+Txt+'%'')';
              End;
           2: Begin  //部门经理人员
                TranSQL:= 'AND 客户编号 In (Select 客户编号 From 国外客户 Where 使用部门 Like ''%;'+Pbmmc+';%''';
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:=TranSQL+' And 客户名称 Like ''%'+Txt+'%''';
                TranSQL:=TranSQL+')';
              End;
           Else Begin   //个人级业务人员
                TranSQL:= 'AND 客户编号 In (Select 客户编号 From 国外客户 Where 使用人员 Like ''%;'+PuserName+';%''';
                If TxtBox.ItemIndex <> 0 Then
                  TranSQL:=TranSQL+' And 客户名称 Like ''%'+Txt+'%''';
                TranSQL:=TranSQL+')';
              End;
         End;
       End;
    3: Begin    //部门
         Case ManType Of
           3: Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
              End;
           2: Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
                TranSQL:= ' AND 部门编号='''+PbmBh+'''';
              End;
           Else Begin
                If TxtBox.ItemIndex <> 0 Then
                TranSQL:= 'AND 部门编号 In (Select 编号 From 部门表 Where 名称 Like ''%'+Txt+'%'')';
                TranSQL:= TranSQL+' AND 业务员编号='''+PuserId+'''';
              End;
         End;
       End;
    4: Begin    //业务员
         Txt:=Trim(TxtBox.Text);
         If Pos('[所有',Txt)=0 Then Begin
           TranSQL:= 'AND 业务员编号 In (Select 编号 From 员工表 Where 姓名 Like ''%'+Txt+'%'' Or 编号=''+PuserId+'')';
         End Else Begin
           TranSQL:= 'AND (业务员名称 In '+PManList+' Or 业务员名称='''+PuserName+''')' ;
         End;
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    5: Begin      //大类
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 发票号 In (Select 发票号 From 明细数据一 Where 产品编号 In (Select 产品编号 From 商品表 Where 类别目录 Like ''%'+Txt+'%''))';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    6: Begin      //产品名称
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 发票号 In (Select 发票号 From 明细数据一 Where 产品编号 In (Select 产品编号 From 商品表 Where 英文名称 Like ''%'+Txt+'%''))';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    7: Begin     //贸易国别
         If TxtBox.ItemIndex <> 0 Then
         TranSQL:= 'AND 贸易国别 Like ''%'+Txt+'%''';
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
    8: Begin
         CustCond:=Trim(CustCond);
         If CustCond<>'' Then
           TranSQL:='AND '+CustCond;
         Case ManType Of
           3:;
           2: Begin
                TranSQL:=TranSQL+' And 部门编号='''+PBmbh+'''';
              End;
           Else Begin
               TranSQL:=TranSQL+' And 业务员编号='''+PUserId+'''';
             End;
         End;
       End;
  End;
  TranSQL:=Trim(TranSQL);
  If Not CheckBox1.Checked Then Begin
    If Pos('AND ',UpperCase(TranSQL))=1 Then Delete(TranSQL,1,4);
  End Else Begin
    If (Pos('AND ',UpperCase(TranSQL))=0) And (Trim(TranSQL)<>'') Then
      TranSQL:='AND '+TranSQL ;
  End;
  If TranSQL<>'' Then CxMain.SQL.Add(TranSQL);
  If CxMain.SQL.Count > 0 Then Begin
    Txt0:=CxMain.SQL.Strings[0];
    CxMain.SQL.Delete(0);
    If Pos('AND ',UpperCase(Txt0))=1 Then Delete(Txt0,1,4);
    Txt0:=' Where '+Txt0;
    CxMain.SQL.Insert(0,Txt0);
  End;
  WhereSQL:= Trim(CxMain.SQL.Text) ;
  MxWhereSQL := Trim(CxMain.SQL.Text) ;
  WhereSQL:=''''+DoubleYH(WhereSQL)+'''';
  CxMain.SQL.Clear ;
  RunSQL := 'RunSQL 3,1,'+WhereSQL+','+'''''';
  CxMain.SQL.Text :=RunSQL;
  Try
    CxMain.Open ;
  Except
    Copyto(CxMain.SQL.Text);
    MyShowMsg('主表不能执行查询!,请检查!',10);
  End;

  MxWhereSQL := '';
  Case RadioType Of  //如果是查询产品
    5: MxWhereSQL :=' Where 产品编号 In (Select 产品编号 From 商品表 Where 类别目录 Like ''%'+Txt+'%'')';
    6: MxWhereSQL :=' Where 产品编号 In (Select 产品编号 From 商品表 Where 英文名称 Like ''%'+Txt+'%'')';
  End;
  MxWhereSQL:=''''+DoubleYH(MxWhereSQL)+'''';
  If CxDetail.Active Then CxDetail.Close ;
  CxDetail.SQL.Clear ;
  RunSQL:='RunSQL 3,2,'+WhereSQL+','+MxWhereSQL;
  CXDetail.SQL.Text := RunSQL ;
  Try
    CxDetail.Open;
  Except
    //Copyto(CxDetail.SQL.Text);
    MyShowMsg('明细不能执行查询!,请检查!',10);
  End;
End;

procedure TFrmWxHtCx.PrintBtnClick(Sender: TObject);
Var
  FrmPrnSet:TFrmPrnSet;
begin
  FrmPrnSet:=TFrmPrnSet.Create(Self);
  Case PageControl1.ActivePageIndex Of
    0:Begin
        FrmPrnSet.MainView := MainView1 ;
        FrmPrnSet.DetailView := SpView1 ;
      End;
    1:Begin
        FrmPrnSet.MainView := MainView2 ;
        FrmPrnSet.DetailView := SpView2 ;
      End;
    2:Begin
        FrmPrnSet.MainView := MainView3 ;
        FrmPrnSet.DetailView := SpView3 ;
      End;
    Else Exit;
  End;
  Case DataType Of
    1: FrmPrnSet.MainTitle :='外销合同查询一览表';
    2: FrmPrnSet.MainTitle :='内销合同查询一览表';
    3: FrmPrnSet.MainTitle :='出口明细单查询一览表';
  End;
  If CheckBox1.Checked Then
    FrmPrnSet.SubTitle :='日期:'+FormatDateTime('yyyy"-"mm"-"dd "至"',DateEdit1.Date)+FormatDateTime('yyyy"-"mm"-"dd',DateEdit2.Date);
  Case RadioType Of
    2: FrmPrnSet.SubTitle := FrmPrnSet.SubTitle+' 客户='+TxtBox.Text ;
    3: FrmPrnSet.SubTitle := FrmPrnSet.SubTitle+' 部门='+TxtBox.Text ;
    4: FrmPrnSet.SubTitle := FrmPrnSet.SubTitle+' 业务员='+TxtBox.Text ;
    5: FrmPrnSet.SubTitle := FrmPrnSet.SubTitle+' 大类='+TxtBox.Text ;
    6: FrmPrnSet.SubTitle := FrmPrnSet.SubTitle+' 产品='+TxtBox.Text ;
    7: FrmPrnSet.SubTitle := FrmPrnSet.SubTitle+' 国别='+TxtBox.Text ;
  End;
  FrmPrnSet.ShowModal ;
  FrmPrnSet.Free ;
  
end;

procedure TFrmWxHtCx.TotalBtnClick(Sender: TObject);
begin
  FrmTotal:=TFrmTotal.Create(Self);
  FrmTotal.DataKeyStr := PageControl1.ActivePage.Caption ;
  If CheckBox1.Checked Then
    FrmTotal.RqStr :='日期:'+FormatDateTime('yyyy"-"mm"-"dd "至"',DateEdit1.Date)+FormatDateTime('yyyy"-"mm"-"dd',DateEdit2.Date);
  FrmTotal.MainSet := CxMain;
  FrmTotal.DetailSet := CxDetail ;
  FrmTotal.DataSet := CxMain ;
  FrmTotal.FormStyle := FsMdiChild ;
  FrmTotal.Show ;
end;

procedure TFrmWxHtCx.MainView1DblClick(Sender: TObject);
Var
  Hth:String;
begin
  If Not CxMain.Active Then Exit ;
  If CxMain.FindField('合同号')=Nil Then Exit;
  Hth:=Trim(CxMain.FieldByName('合同号').AsString);
  If Hth='' Then Exit;
  OpenWxht(Hth,False,True);

end;

procedure TFrmWxHtCx.MainView2DblClick(Sender: TObject);
Var
  Hth:String;
begin
  If Not CxMain.Active Then Exit ;
  If CxMain.FindField('合同号')=Nil Then Exit;
  Hth:=Trim(CxMain.FieldByName('合同号').AsString);
  If Hth='' Then Exit;
  OpenSGht(Hth,False,True);
end;

procedure TFrmWxHtCx.MainView3DblClick(Sender: TObject);
Var
  Fph:String;
begin
  If Not CxMain.Active Then Exit ;
  If CxMain.FindField('发票号')=Nil Then Exit;
  Fph:=Trim(CxMain.FieldByName('发票号').AsString);
  If Fph='' Then Exit;
  try
   // ZOpenBillForm(Fph);
  finally

  end;
end;

procedure TFrmWxHtCx.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  Case DataType Of
    1: Begin
         SaveGridViewToSv(MainView1,'统计查询'+MainView1.Name);
         SaveGridViewToSv(SpView1,'统计查询'+SpView1.Name);
       End;
    2: Begin
         SaveGridViewToSv(MainView2,'统计查询'+MainView2.Name);
         SaveGridViewToSv(SpView2,'统计查询'+SpView2.Name);
       End;
    3: Begin
         SaveGridViewToSv(MainView3,'统计查询'+MainView3.Name);
         SaveGridViewToSv(SpView3,'统计查询'+SpView3.Name);
       End;
  End;
end;

procedure TFrmWxHtCx.FormResize(Sender: TObject);
begin
  FormResizer1.RePositonAll ;
end;

end.
