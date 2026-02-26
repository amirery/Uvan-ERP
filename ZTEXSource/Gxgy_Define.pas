unit Gxgy_Define;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, AutoGrpBox, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, ExtCtrls, AutoPnl, DB, cxCheckListBox, ADODB, Buttons, Menus, cxMemo,
  cxLookAndFeelPainters;

type
  TFrmGxgyDefine = class(TForm)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    PnlBottom: TAutoPanel;
    dsSCSL: TDataSource;
    OpenTimer: TTimer;
    PopupMenu1: TPopupMenu;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    MnuRefresh: TMenuItem;
    N1: TMenuItem;
    MnuDefa: TMenuItem;
    MsgPnl: TAutoPanel;
    N2: TMenuItem;
    MnuSaveGX: TMenuItem;
    PnlMain: TAutoPanel;
    GxGrp: TAutoGrpBox;
    GxListBox2: TListBox;
    AutoGrpBox2: TAutoGrpBox;
    GxListBox1: TListBox;
    PnlTool: TAutoPanel;
    BtntoR1: TSpeedButton;
    BtntoR2: TSpeedButton;
    BtntoL1: TSpeedButton;
    BtntoL2: TSpeedButton;
    LblHi: TLabel;
    BtntoRA: TSpeedButton;
    Label9: TLabel;
    BtnAll: TBitBtn;
    procedure OpenTimerTimer(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure MnuRefreshClick(Sender: TObject);
    procedure MnuDefaClick(Sender: TObject);
    procedure GxmcCheckBoxClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
    procedure GxmcCheckBoxDblClick(Sender: TObject);
    procedure BtntoR1Click(Sender: TObject);
    procedure BtntoR2Click(Sender: TObject);
    procedure GxListBox1Click(Sender: TObject);
    procedure BtntoL1Click(Sender: TObject);
    procedure BtntoL2Click(Sender: TObject);
    procedure GxListBox2DragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure GxListBox2DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure GxListBox1DragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure GxListBox1DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure MnuSaveGXClick(Sender: TObject);
    procedure GxListBox2Click(Sender: TObject);
    procedure GxListBox2DblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure PnlToolClick(Sender: TObject);
    procedure BtntoRAClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BtnAllClick(Sender: TObject);
  private
    { Private declarations }
    CTRLisDown:Boolean;      //CTRL键是否已按下
    KeyDnStr:string;         //按键的字符串
    procedure FreshListBox;  //刷新列表
    procedure FreshDefGX;     //刷新传递过来的默认的工序
    procedure GetHasSelectItems;  //获取已经选择的项目
    function FindSelectedGX1(sGX:string):Integer;  //查找已选择的工序,返回已找到的 ItemIndex
    function FindSelectedGX2(sGX:string):Integer;  //查找已选择的工序,返回已找到的 ItemIndex
    procedure ReIndexGxListBox1(toIdx:Integer=-1);  //给GxListBox1重新编号
    procedure ReIndexGxListBox2(toIdx:Integer=-1);  //给GxListBox2重新编号
    procedure FindAndGotoItem(FindStr:string;Level:Integer=0);  //发现并且定位到对应的条目,允许模糊匹配
    function GetRealItem(sItem:string):string;  //返回真正的ITEM
  public
    { Public declarations }
    cdsTask:TDataSet;
    DefaGX:string;
    ApplyAll:Boolean;
    rsGXstr:string;  //返回的工序列表
  end;

var
  FrmGxgyDefine: TFrmGxgyDefine;

function GetGXgyDefine(vTask:TDataSet;vDefaGX:string;out vApplyAll:Boolean):string;   //获取工序工艺定义

implementation

{$R *.dfm}

uses Sv_Data,MyPublic,Values;

function GetGXgyDefine(vTask:TDataSet;vDefaGX:string;out vApplyAll:Boolean):string;   //获取工序工艺定义
begin
  Result:='';
  FrmGxgyDefine:=TFrmGxgyDefine.Create(Application.MainForm);
  FrmGxgyDefine.cdsTask:=vTask;
  FrmGxgyDefine.DefaGX:=vDefaGX;
  FrmGxgyDefine.ApplyAll:=vApplyAll;
  if FrmGxgyDefine.ShowModal=mrOk then begin
    vApplyAll:=FrmGxgyDefine.ApplyAll;
    Result:=FrmGxgyDefine.rsGXstr;
  end;
  FrmGxgyDefine.Free;
end;

{ TFrmGxgyDefine }

procedure TFrmGxgyDefine.BtnAllClick(Sender: TObject);
begin
  GetHasSelectItems;  //获取已经选择的项目
  if rsGXstr='' then begin
    MessageError('请至少要选择一个以上的工序!');
    Exit;
  end;
  if MessageYesCancel('当前工艺确认要应用本订单所有产品吗?')<>mrYes then Exit;
  ApplyAll:=True;
  ModalResult:=mrOk;
end;

procedure TFrmGxgyDefine.BtnOKClick(Sender: TObject);
begin
  GetHasSelectItems;  //获取已经选择的项目
  if rsGXstr='' then begin
    MessageError('请至少要选择一个以上的工序!');
    Exit;
  end;
  ApplyAll:=False;
  ModalResult:=mrOk;
end;

procedure TFrmGxgyDefine.BtntoL1Click(Sender: TObject);
begin
  GxListBox2.Items.BeginUpdate;
  try
    GxListBox2.DeleteSelected;

    ReIndexGxListBox2;   //给GxListBox2重新编号

  finally
    GxListBox2.Items.EndUpdate;
  end;
end;

procedure TFrmGxgyDefine.BtntoL2Click(Sender: TObject);
begin
  GxListBox2.Items.BeginUpdate;
  try
    GxListBox2.Clear;
  finally
    GxListBox2.Items.EndUpdate;
  end;
end;

procedure TFrmGxgyDefine.BtntoR1Click(Sender: TObject);
var
  Idx,Cnt,Pat:Integer;
  sItem,sTxt:string;
begin
  GxListBox2.Items.BeginUpdate;
  try
    for Idx:=0 to GxListBox1.Items.Count-1 do begin
      if GxListBox1.Selected[Idx] then begin
        sItem:=GxListBox1.Items[Idx];
        Pat:=Pos(':',sItem);
        sItem:=Copy(sItem,Pat+1,Length(sItem));

        if FindSelectedGX2(sItem)=-1 then begin   //查找已选择的工序,返回已找到的 ItemIndex
          Cnt:=GxListBox2.Items.Count+1;
          sTxt:=Format('%s:%s',[LeftWith0(Cnt,2),sItem]);
          GxListBox2.Items.Add(sTxt);
        end;
      end;
    end;
  finally
    GxListBox2.Items.EndUpdate;
  end;
end;

procedure TFrmGxgyDefine.BtntoR2Click(Sender: TObject);
var
  Idx,Cnt,Pat:Integer;
  sItem,sTxt:string;
begin
  GxListBox2.Items.BeginUpdate;
  try
    for Idx:=0 to GxListBox1.Items.Count-1 do begin
      sItem:=GxListBox1.Items[Idx];
      Pat:=Pos(':',sItem);
      sItem:=Copy(sItem,Pat+1,Length(sItem));
      if FindSelectedGX2(sItem)=-1 then begin   //查找已选择的工序,返回已找到的 ItemIndex
        Cnt:=GxListBox2.Items.Count+1;
        sTxt:=Format('%s:%s',[LeftWith0(Cnt,2),sItem]);
        GxListBox2.Items.Add(sTxt);
      end;
    end;
  finally
    GxListBox2.Items.EndUpdate;
  end;
end;

procedure TFrmGxgyDefine.BtntoRAClick(Sender: TObject);
var
  suItem,toItem:string;
  suIdx,toIdx:Integer;
begin
  suIdx:=GxListBox1.ItemIndex;
  toIdx:=GxListBox2.ItemIndex;
  if suIdx=-1 then begin
    MessageError('请先在左侧选择一个工序.');
    Exit;
  end;
  if toIdx=-1 then begin
    MessageError('请先在右侧选择一个目标工序.');
    Exit;
  end;
  suItem:=GxListBox1.Items[suIdx];
  toItem:=GxListBox2.Items[toIdx];
  if Pos(suItem,toItem)>0 then begin
    MsgPnl.ShowPnlCenter('工序已存在!');
    MsgPnl.HidePnl(1000);
    Exit;
  end;
  GxListBox2.Items.BeginUpdate;
  try
    toItem:=Format('%s、%s',[toItem,suItem]);
    GxListBox2.Items[toIdx]:=toItem;
  finally
    GxListBox2.Items.EndUpdate;
  end;
end;

function TFrmGxgyDefine.FindSelectedGX1(sGX: string):Integer;   //查找已选择的工序,返回已找到的 ItemIndex
var
  Idx,Kdx,Pat:Integer;
  sItem:string;
begin
  Pat:=Pos(':',sGX);
  if Pat>0 then begin
    sGX:=Copy(sGX,Pat+1,Length(sGX));
  end;
  Kdx:=-1;
  for Idx:=0 to GxListBox1.Items.Count-1 do begin
    sItem:=GxListBox1.Items[Idx];
    Pat:=Pos(':',sItem);
    if Pat>0 then begin
      sItem:=Copy(sItem,Pat+1,Length(sItem));
    end;
    if sGX=sItem then begin
      Kdx:=Idx;
      Break;
    end;
  end;
  Result:=Kdx;
end;

function TFrmGxgyDefine.FindSelectedGX2(sGX: string):Integer;   //查找已选择的工序,返回已找到的 ItemIndex
var
  Idx,Kdx,Pat:Integer;
  sItem:string;
begin
  Pat:=Pos(':',sGX);
  if Pat>0 then begin
    sGX:=Copy(sGX,Pat+1,Length(sGX));
  end;
  Kdx:=-1;
  for Idx:=0 to GxListBox2.Items.Count-1 do begin
    sItem:=GxListBox2.Items[Idx];
    Pat:=Pos(':',sItem);
    if Pat>0 then begin
      sItem:=Copy(sItem,Pat+1,Length(sItem));
    end;
    if sGX=sItem then begin
      Kdx:=Idx;
      Break;
    end;
  end;
  Result:=Kdx;
end;

procedure TFrmGxgyDefine.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  sOld:string;
begin
  CTRLisDown:=ssCtrl in Shift;   //CTRL键是否已按下
  sOld:=KeyDnStr;
  case Key of
    65..90:KeyDnStr:=KeyDnStr+Char(Key);               //大写字母A-Z
    97..122:KeyDnStr:=KeyDnStr+UpperCase(Char(Key));   //小写写字母a-z
    48..57:KeyDnStr:=KeyDnStr+Char(Key);               //数字0-9
    VK_SPACE: ;
    else begin
      KeyDnStr:='';
      GxListBox1.Tag:=0;
    end;
  end;
  if KeyDnStr>'' then begin
    if Key<>VK_SPACE then begin
      FindAndGotoItem(KeyDnStr);  //发现并且定位到对应的条目,允许模糊匹配
    end else begin
      GxListBox1.Tag:=GxListBox1.Tag+1;
      FindAndGotoItem(KeyDnStr,GxListBox1.Tag);  //发现并且定位到对应的条目,允许模糊匹配
    end;
  end;
end;

procedure TFrmGxgyDefine.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  CTRLisDown:=False;   //CTRL键是否已按下
end;

procedure TFrmGxgyDefine.FreshDefGX;    //刷新传递过来的默认的工序
var
  Idx:Integer;
  sItem:string;
begin
  if DefaGX='' then begin
    DefaGX:=Get_Prop('生产默认工序');
    GxGrp.Caption:='生产默认工序';
  end else begin
    GxGrp.Caption:='当前已选择的工序';
  end;
  DefaGX:=StringReplace(DefaGX,'->',';',[rfReplaceAll]);
  SetStrToList(DefaGX,DList,';');

  GxListBox2.Items.BeginUpdate;
  try
    for Idx:=0 to DList.Count-1 do begin
      sItem:=DList.Strings[Idx];
      sItem:=Format('%s:%s',[LeftWith0(Idx+1,2),sItem]);
      GxListBox2.Items.Add(sItem);
    end;
  finally
    GxListBox2.Items.EndUpdate;
  end;
end;

procedure TFrmGxgyDefine.FreshListBox;   //刷新列表
var
  Qry:TADOQuery;
  sBH,sGX:string;
begin
  Qry:=CreateAdoQ();
  GxListBox1.Items.BeginUpdate;
  try
    GxListBox1.Items.Clear;
    Qry.SQL.Add('SELECT 工序编号,工序名称 FROM  F_车间工序 ');
    Qry.SQL.Add('WHERE 计件=1 ');
    Qry.SQL.Add('  AND ISNULL(禁用,0)=0 ');
    Qry.SQL.Add('ORDER BY 工序编号 ');
    Qry.Open;
    Qry.First;
    while not Qry.Eof do begin
      sBH:=GetSS(Qry,'工序编号');
      sGX:=GetSS(Qry,'工序名称');
      GxListBox1.Items.Add(Format('%s:%s',[sBH,sGX]));
      Qry.Next;
    end;
    Qry.Close;
  finally
    GxListBox1.Items.EndUpdate;
    Qry.Free;
  end;
end;

procedure TFrmGxgyDefine.GetHasSelectItems;    //获取已经选择的项目
var
  Idx,Pat:Integer;
  sGX:string;
begin
  rsGXstr:='';
  for Idx:=0 to GxListBox2.Items.Count-1 do begin
    sGX:=GxListBox2.Items.Strings[Idx];
    Pat:=Pos(':',sGX);
    if Pat>0 then begin
      sGX:=Copy(sGX,Pat+1,Length(sGX));
    end;
    if rsGXstr>'' then rsGXstr:=rsGXstr+'->';
    rsGXstr:=rsGXstr+sGX;
  end;
end;

function TFrmGxgyDefine.GetRealItem(sItem: string): string;  //返回真正的ITEM
var
  Pat:Integer;
begin
  Pat:=Pos(':',sItem);
  if Pat>0 then begin
    System.Delete(sItem,1,Pat);
  end;
  Result:=sItem;
end;

procedure TFrmGxgyDefine.GxListBox1Click(Sender: TObject);
var
  Kdx:Integer;
  sItem:string;
begin
  Exit;
  KeyDnStr:='';
  GxListBox1.Tag:=0;
  Kdx:=GxListBox1.ItemIndex;
  if Kdx=-1 then Exit;
  sItem:=GxListBox1.Items[Kdx];
  Kdx:=FindSelectedGX2(sItem);
  if Kdx<>-1 then begin
    GxListBox2.ClearSelection;
    GxListBox2.ItemIndex:=Kdx;
    GxListBox2.Selected[Kdx]:=True;
  end else begin
    GxListBox2.ClearSelection;
    GxListBox2.ItemIndex:=Kdx;
  end;
end;

procedure TFrmGxgyDefine.GxListBox1DragDrop(Sender, Source: TObject; X, Y: Integer);
var
  suIdx,toIdx:Integer;
  sItem:string;
begin
  if Sender=Source then begin  //本列表内拖动
    TListBox(Sender).Items.BeginUpdate;
    try
      suIdx:=TListBox(Source).ItemIndex;
      toIdx:=TListBox(Sender).ItemAtPos(Point(X, Y), True);
      if (toIdx<>-1) and (suIdx<>-1) then begin
        DList.Assign(TListBox(Sender).Items);
        sItem:=DList.Strings[suIdx];
        if suIdx<toIdx then begin
          DList.Insert(toIdx,sItem);
          DList.Delete(suIdx);
          TListBox(Sender).Items.Assign(DList);
        end else begin
          DList.Delete(suIdx);
          DList.Insert(toIdx,sItem);
          TListBox(Sender).Items.Assign(DList);
        end;
        toIdx:=DList.IndexOf(sItem);
        ReIndexGxListBox1(toIdx);  //给GxListBox1重新编号
        MnuSaveGX.Enabled:=True;
      end;
    finally
      TListBox(Sender).Items.EndUpdate;
    end;
  end else begin
    TListBox(Source).Items.BeginUpdate;
    try
      suIdx:=TListBox(Source).ItemIndex;
      if (suIdx<>-1) then begin
        TListBox(Source).Items.Delete(suIdx);
        if suIdx>(TListBox(Source).Items.Count-1) then begin
          suIdx:=TListBox(Source).Items.Count-1;
        end;
        ReIndexGxListBox2(suIdx);  //给GxListBox2重新编号
      end;
    finally
      TListBox(Source).Items.EndUpdate;
    end;
  end;
end;

procedure TFrmGxgyDefine.GxListBox1DragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept:=True;
end;

procedure TFrmGxgyDefine.GxListBox2Click(Sender: TObject);
var
  Kdx:Integer;
  sItem:string;
begin
  KeyDnStr:='';
  GxListBox1.Tag:=0;
  Kdx:=GxListBox2.ItemIndex;
  if Kdx=-1 then Exit;
  sItem:=GxListBox2.Items[Kdx];
  Kdx:=FindSelectedGX1(sItem);
  if Kdx<>-1 then begin
    GxListBox1.ClearSelection;
    GxListBox1.ItemIndex:=Kdx;
    GxListBox1.Selected[Kdx]:=True;
  end else begin
    GxListBox1.ClearSelection;
    GxListBox1.ItemIndex:=Kdx;
  end;
end;

procedure TFrmGxgyDefine.GxListBox2DblClick(Sender: TObject);
begin
  BtntoL1.Click;
end;

procedure TFrmGxgyDefine.GxListBox2DragDrop(Sender, Source: TObject; X, Y: Integer);
var
  suIdx,toIdx,Kdx:Integer;
  suItem,toItem:string;
begin
  if Sender=Source then begin  //本列表内拖动
    TListBox(Sender).Items.BeginUpdate;
    try
      suIdx:=TListBox(Source).ItemIndex;
      toIdx:=TListBox(Sender).ItemAtPos(Point(X, Y), True);
      if (toIdx<>-1) and (suIdx<>-1) then begin
        if CTRLisDown=False then begin   //如果CTRL键没有按下
          DList.Assign(TListBox(Sender).Items);
          suItem:=DList.Strings[suIdx];
          if suIdx<toIdx then begin
            DList.Insert(toIdx,suItem);
            DList.Delete(suIdx);
            TListBox(Sender).Items.Assign(DList);
          end else begin
            DList.Delete(suIdx);
            DList.Insert(toIdx,suItem);
            TListBox(Sender).Items.Assign(DList);
          end;
          toIdx:=DList.IndexOf(suItem);
          ReIndexGxListBox2(toIdx);  //给GxListBox2重新编号
        end else begin
          suItem:=GetRealItem(TListBox(Sender).Items[suIdx]);  //返回真正的ITEM
          toItem:=TListBox(Sender).Items[toIdx];
          if Pos(suItem,toItem)=0 then begin
            toItem:=Format('%s、%s',[toItem,suItem]);
            TListBox(Sender).Items[toIdx]:=toItem;
            TListBox(Sender).Items.Delete(suIdx);   //删除原项
            ReIndexGxListBox2(toIdx);  //给GxListBox2重新编号
          end;
        end;
      end;
    finally
      TListBox(Sender).Items.EndUpdate;
    end;
  end else begin    //GxListBox1 -> GxListBox2
    TListBox(Sender).Items.BeginUpdate;
    try
      suIdx:=TListBox(Source).ItemIndex;
      toIdx:=TListBox(Sender).ItemAtPos(Point(X, Y), True);
      if toIdx=-1 then toIdx:=0;
      if (suIdx<>-1) then begin
        if CTRLisDown=False then begin   //如果CTRL键没有按下
          suItem:=TListBox(Source).Items[suIdx];
          Kdx:=FindSelectedGX2(suItem);
          if Kdx=-1 then begin  //不存在,没有重复
            TListBox(Sender).Items.Insert(toIdx,suItem);
            ReIndexGxListBox2(toIdx);  //给GxListBox2重新编号
          end else begin
            TListBox(Sender).ItemIndex:=Kdx;
            TListBox(Sender).Selected[Kdx]:=True;
          end;
        end else begin
          suItem:=GetRealItem(TListBox(Source).Items[suIdx]);  //返回真正的ITEM
          toItem:=TListBox(Sender).Items[toIdx];
          if Pos(suItem,toItem)=0 then begin
            toItem:=Format('%s、%s',[toItem,suItem]);
            TListBox(Sender).Items[toIdx]:=toItem;
          end;
        end;
      end;
    finally
      TListBox(Sender).Items.EndUpdate;
    end;
  end;
end;

procedure TFrmGxgyDefine.GxListBox2DragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept:=True;
end;

procedure TFrmGxgyDefine.GxmcCheckBoxClickCheck(Sender: TObject; AIndex: Integer; APrevState, ANewState: TcxCheckBoxState);
begin
  GetHasSelectItems;    //获取已经选择的项目
end;

procedure TFrmGxgyDefine.GxmcCheckBoxDblClick(Sender: TObject);
begin
  GetHasSelectItems;    //获取已经选择的项目
end;

procedure TFrmGxgyDefine.MnuDefaClick(Sender: TObject);
begin
  GetHasSelectItems;    //获取已经选择的项目
  if rsGXstr='' then begin
    MessageError('请至少要选择一个以上的工序!');
    Exit;
  end;
  if MessageYesCancel('确认要设置"生产默认工序"为:"'+rsGXstr+'"吗?')<>mrYes then Exit;
  Set_Prop('生产默认工序',rsGXstr);
  MsgPnl.ShowPnlCenter('OK,已默认为:'+rsGXstr);
  MsgPnl.HidePnl(3000);
end;

procedure TFrmGxgyDefine.MnuRefreshClick(Sender: TObject);
begin
  FreshListBox;   //刷新列表
end;

procedure TFrmGxgyDefine.MnuSaveGXClick(Sender: TObject);
var
  Qry:TADOQuery;
  Idx,Pat:Integer;
  sItem:string;
begin
  if MessageYesCancel('确认要保存当前工序的排列顺序吗?')<>mrYes then Exit;
  Qry:=CreateAdoQ();
  try
    Qry.SQL.Add('SELECT 工序编号,工序名称 FROM F_车间工序 ');
    Qry.SQL.Add('ORDER BY 工序编号 ');
    Qry.Open;
    for Idx:=0 to GxListBox1.Items.Count-1 do begin
      sItem:=GxListBox1.Items[Idx];
      Pat:=Pos(':',sItem);
      if Pat>0 then begin
        sItem:=Copy(sItem,Pat+1,Length(sItem));
      end;
      if Qry.Locate('工序名称',sItem,[])=True then begin
        SampleData(Qry,'工序编号',LeftWith0(Idx+1,2));
        if Qry.State in [dsInsert,dsEdit] then Qry.Post;
      end else begin
        MessageError(Format('更新异常,不能定位工序名称"%s",请检查!',[sItem]));
      end;
    end;
    SaveDataSet(Qry);  //保存数据
  finally
    Qry.Free;
  end;
end;

procedure TFrmGxgyDefine.OpenTimerTimer(Sender: TObject);
begin
  OpenTimer.Enabled:=False;
  dsSCSL.DataSet:=cdsTask;
  FreshListBox;   //刷新列表
  FreshDefGX;  //刷新默认的工序
  GetHasSelectItems;    //获取已经选择的项目
end;

procedure TFrmGxgyDefine.PnlToolClick(Sender: TObject);
begin
  KeyDnStr:='';
  GxListBox1.Tag:=0;
end;

procedure TFrmGxgyDefine.ReIndexGxListBox1(toIdx: Integer);
var
  Idx,Pat:Integer;
  sItem,sTxt:string;
begin
  for Idx:=0 to GxListBox1.Items.Count-1 do begin
    sItem:=GxListBox1.Items[Idx];
    Pat:=Pos(':',sItem);
    if Pat>0 then begin
      sItem:=Copy(sItem,Pat+1,Length(sItem));
    end;
    sTxt:=Format('%s:%s',[LeftWith0(Idx+1,2),sItem]);
    GxListBox1.Items[Idx]:=sTxt;
  end;
  if toIdx<GxListBox1.items.Count then begin
    GxListBox1.ClearSelection;
    GxListBox1.ItemIndex:=toIdx;
    if toIdx<>-1 then begin
      GxListBox1.Selected[toIdx]:=True;
    end;
  end;
end;

procedure TFrmGxgyDefine.ReIndexGxListBox2(toIdx:Integer);   //给GxListBox2重新编号
var
  Idx,Pat:Integer;
  sItem,sTxt:string;
begin
  for Idx:=0 to GxListBox2.Items.Count-1 do begin
    sItem:=GxListBox2.Items[Idx];
    Pat:=Pos(':',sItem);
    if Pat>0 then begin
      sItem:=Copy(sItem,Pat+1,Length(sItem));
    end;
    sTxt:=Format('%s:%s',[LeftWith0(Idx+1,2),sItem]);
    GxListBox2.Items[Idx]:=sTxt;
  end;
  if toIdx<GxListBox2.items.Count then begin
    GxListBox2.ClearSelection;
    GxListBox2.ItemIndex:=toIdx;
    if toIdx<>-1 then begin
      GxListBox2.Selected[toIdx]:=True;
    end;
  end;
end;

procedure TFrmGxgyDefine.FindAndGotoItem(FindStr:string;Level:Integer=0);  //发现并且定位到对应的条目,允许模糊匹配
var
  Idx,FLv:Integer;
  sTxt,sPY:string;
begin
  if FindStr='' then Exit;
  FindStr:=UpperCase(FindStr);
  FLv:=0;
  for Idx:=0 to GxListBox1.Items.Count-1 do begin
    sTxt:=GxListBox1.Items.Strings[Idx];
    sPY:=SearchPY(sTxt);
    if (Pos(FindStr,sPY)>0) OR (Pos(FindStr,sTxt)>0) then begin
      GxListBox1.ItemIndex:=Idx;
      GxListBox1.Selected[Idx]:=True;
      if GxListBox1.CanFocus then GxListBox1.SetFocus;
      if FLv=Level then begin
        Break;
      end;
      FLv:=FLv+1;
    end;
  end;
end;

end.
