unit FHD_IMPort;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxButtonEdit, StdCtrls, Buttons, OleServer, ExcelXP,
  XLSSheetData5, XLSReadWriteII5, cxGraphics, cxDropDownEdit, DB, ADODB;

type
  TFrmFhdIMPort = class(TFrmBase)
    PnlTop: TAutoPanel;
    Label1: TLabel;
    FileBox: TcxButtonEdit;
    BtnRead: TBitBtn;
    PnlButtom: TAutoPanel;
    EApp1: TExcelApplication;
    PnlXls: TAutoPanel;
    oDlg1: TOpenDialog;
    MsgPnl: TAutoPanel;
    XLSR: TXLSReadWriteII5;
    Label2: TLabel;
    BoxSheet: TcxComboBox;
    BtnIMPort: TBitBtn;
    BtnCancel: TBitBtn;
    LblYS: TLabel;
    procedure BtnReadClick(Sender: TObject);
    procedure FileBoxPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormResize(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BoxSheetPropertiesCloseUp(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnIMPortClick(Sender: TObject);
  private
    { Private declarations }
    HeadFldList:TStrings;  //标题行字列列表
    procedure ShowExcelSheetName(sFile:string);   //显示Excel的工作表名称
    procedure ShowExcelFile(sFile:string);        //显示Excel文件
    Function GetSheetColorCount(stIdx:Integer;HeadRow:Integer=-1):Integer;  //获取工作表中的颜色的统计数
    procedure LoadXLStoFHD(stIdx:Integer);  //导入XLS至发货单
    function CheckSheetIsFHDMx(Sheet:TXLSWorksheet;var HeadRow:Integer):Boolean;  //检查工作表是否是发货单的明细数据
    procedure GetHeadInfo(Sheet:TXLSWorksheet;HeadRow:Integer;var Khmc,Shdz,Pp,Sqr,chRQ:string);  //获取标题部分的变量内容
    function MakeFhdDataByColor(Sheet:TXLSWorksheet;HeadRow:Integer;sColor,Khmc,Shdz,Pp,Sqr,chRQ:string):string;  //根据颜色生成新的发货单及明细数据
    procedure FreshHeadFldList(Sheet:TXLSWorksheet;HeadRow:Integer);  //刷新标题行字列列表
  public
    { Public declarations }
    ColorList:TStrings;
    EAppisOpen:Boolean;
    ExcelFile:string;   //打开的Excel文件名称
  end;

var
  FrmFhdIMPort: TFrmFhdIMPort;

function GetFHDIMPort():Boolean;

implementation

uses
  Sv_Data,MyPublic,Values;

{$R *.dfm}

function GetFHDIMPort():Boolean;
begin
  FrmFhdIMPort:=TFrmFhdIMPort.Create(Application.MainForm);
  Result:=FrmFhdIMPort.ShowModal=mrOk;
  FrmFhdIMPort.Free;
end;

procedure TFrmFhdIMPort.BoxSheetPropertiesCloseUp(Sender: TObject);
var
  stIdx:Integer;
begin
  inherited;
  stIdx:=BoxSheet.ItemIndex;
  GetSheetColorCount(stIdx); //获取工作表的颜色个数
end;

procedure TFrmFhdIMPort.BtnIMPortClick(Sender: TObject);
var
  stIdx:Integer;
begin
  inherited;
  stIdx:=BoxSheet.ItemIndex;
  if stIdx=-1 then begin
    MessageError('请先选择要导入的工作表!');
    Exit;
  end;
  LoadXLStoFHD(stIdx);  //导入XLS至发货单
  MsgPnl.ShowPnlCenter('导入已完成,稍候自动返回...');
  Msgpnl.HidePnl(800);
  ModalResult:=mrOk;
end;

procedure TFrmFhdIMPort.BtnReadClick(Sender: TObject);
var
  sFile:string;
begin
  inherited;
  sFile:=FileBox.Text;
  if sFile='' then begin
    MessageError('请先选择要打开的文件!');
    Exit;
  end;
  if FileExists(sFile)=False then begin
    MessageError(Format('文件不存在!%s',[sFile]));
    Exit;
  end;
  ShowExcelSheetName(sFile);     //显示Excel的工作表名称
  ShowExcelFile(sFile);   //显示Excel文件

end;

procedure TFrmFhdIMPort.FileBoxPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  sFile:string;
begin
  inherited;
  if oDlg1.Execute=False then Exit;
  sFile:=oDlg1.FileName;
  FileBox.Text:=sFile;
  BtnRead.Click;
end;

procedure TFrmFhdIMPort.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  if EAppisOpen=True then begin
    EApp1.Workbooks.Close(0);
    EApp1.Quit;
    EApp1.Disconnect;
    EAppisOpen:=False;
  end;
end;

procedure TFrmFhdIMPort.FormCreate(Sender: TObject);
begin
  inherited;
  ColorList:=TStringList.Create;
end;

procedure TFrmFhdIMPort.FormDestroy(Sender: TObject);
begin
  inherited;
  FreeAndNil(ColorList);
end;

procedure TFrmFhdIMPort.FormResize(Sender: TObject);
var
  toTop:Integer;
begin
  inherited;
  if EAppisOpen then begin
    toTop:=80*(-1);
    MoveWindow(EApp1.HWND,0,toTop,PnlXls.Width,PnlXls.Height-toTop,True);
  end;
end;

procedure TFrmFhdIMPort.ShowExcelFile(sFile: string);   //显示Excel文件
var
  toTop:Integer;
begin
  MsgPnl.ShowPnlCenter('正在打开 EXCEL 文件,请稍候......');
  LockWindowUpdate(Self.Handle);
  try
    ExcelFile:=sFile;   //打开的Excel文件名称
    if EAppisOpen=False then begin
      EApp1.Connect;
    end;

    while EApp1.Workbooks.Count>0 do begin
      EApp1.Workbooks.Close(0);
    end;

    EApp1.Workbooks.Open(sFile,EmptyParam,EmptyParam,EmptyParam,
         EmptyParam,EmptyParam,EmptyParam,EmptyParam,EmptyParam,EmptyParam,
         EmptyParam,EmptyParam,EmptyParam,EmptyParam,EmptyParam,0);   //打开工作簿：

    EApp1.Visible[0]:=True;
    Windows.SetParent(EApp1.HWND,PnlXls.Handle);
    toTop:=80*(-1);
    MoveWindow(EApp1.HWND,0,toTop,PnlXls.Width,PnlXls.Height-toTop,True);

    EAppisOpen:=True;   //ExcelAPP是否已经打开
    MsgPnl.ShowPnlCenter('打开 EXCEL 文件,已完成.');
  finally
    LockWindowUpdate(0);
    MsgPnl.ShowPnlCenter('打开 EXCEL 文件,已完成.');
    MsgPnl.HidePnl(300);
  end;
end;

procedure TFrmFhdIMPort.ShowExcelSheetName(sFile: string);     //显示Excel的工作表名称
var
  Idx:Integer;
begin
  XLSR.Filename:=sFile;
  XLSR.Read;
  XLSR.CalcDimensions;
  BoxSheet.Properties.Items.Clear;
  for Idx:=0 to XLSR.Count-1 do begin
    BoxSheet.Properties.Items.Add(XLSR.Sheets[Idx].Name);
  end;
  BoxSheet.ItemIndex:=-1;
end;

function TFrmFhdIMPort.GetSheetColorCount(stIdx:Integer;HeadRow:Integer): Integer;    //获取工作表中的颜色的统计数
var
  ysCnt:Integer;
  Row:Integer;
  Sheet:TXLSWorksheet;
  sColor:string;
begin
  Result:=0;
  if stIdx<0 then Exit;
  XLSR.Filename:=ExcelFile;
  XLSR.Read;
  XLSR.CalcDimensions;
  if stIdx>(XLSR.Count-1) then Exit;
  Sheet:=XLSR.Sheets[stIdx];
  ColorList.Clear;
  for Row:=HeadRow+1 to Sheet.LastRow-1 do begin
    try
      sColor:=IntToStr(Sheet.Cell[1,Row].CellColorRGB);
      if ColorList.IndexOf(sColor)=-1 then begin
        ColorList.Add(sColor);
      end;
    except
    end;
  end;
  ysCnt:=ColorList.Count;
  LblYS.Caption:=Format('共%d种颜色',[ysCnt]);
  LblYS.Hint:=ColorList.Text;
  Result:=ysCnt;
end;

procedure TFrmFhdIMPort.FreshHeadFldList(Sheet: TXLSWorksheet;HeadRow:Integer);      //刷新标题行字列列表
var
  Col:Integer;
  sTxt,sFld:string;
begin
  if Assigned(HeadFldList)=False then HeadFldList:=TStringList.Create;
  HeadFldList.Clear;
  if HeadRow=-1 then Exit;
  for Col:=0 to Sheet.LastCol-1 do begin
    sTxt:=Sheet.AsString[Col,HeadRow];
    sFld:=sTxt;
    if MyPos(sFld,'产品规格,规格',',')>0 then begin
      sFld:='产品规格';
    end else
    if MyPos(sFld,'条形码（FNSKU）,产品条码,条形码,FNSKU',',')>0 then begin
      sFld:='产品条码';
    end else
    if MyPos(sFld,'装箱数量,每箱数量,单箱数量,装箱数,单箱数',',')>0 then begin
      sFld:='装箱数量';
    end else
    if MyPos(sFld,'箱重(KGS),箱重,每箱重量,单件毛重',',')>0 then begin
      sFld:='箱重';
    end else
    if MyPos(sFld,'箱规,箱型尺寸',',')>0 then begin
      sFld:='箱规';
    end;
    HeadFldList.Add(sFld);
  end;
end;


function TFrmFhdIMPort.CheckSheetIsFHDMx(Sheet: TXLSWorksheet;var HeadRow:Integer): Boolean;   //检查工作表是否是发货单的明细数据
var
  Row,Col:Integer;
  sTxt:string;
begin
  HeadRow:=-1;
  for Row:=0 to Sheet.LastRow-1 do begin
    for Col:=0 to Sheet.LastCol-1 do begin
      sTxt:=Sheet.AsString[Col,Row];
      if MyPos(sTxt,'花型中文名称,规格,箱数,数量,单价,金额',',')>0 then begin
        HeadRow:=Row;
        Break;
      end;
    end;
    if HeadRow<>-1 then Break;
  end;
  Result:=HeadRow<>-1;
  FreshHeadFldList(Sheet,HeadRow);      //刷新标题行字列列表
  if HeadRow<>-1 then begin
    GetSheetColorCount(Sheet.Index,HeadRow); //重新获取工作表中的颜色的统计数
  end;
end;

procedure TFrmFhdIMPort.GetHeadInfo(Sheet:TXLSWorksheet;HeadRow:Integer;var Khmc,Shdz,Pp,Sqr,chRQ:string);  //获取标题部分的变量内容
var
  Row,Col:Integer;
  sTxt,rqFmt:string;
  aDate:TDateTime;
begin
  for Row:=0 to HeadRow do begin
    for Col:=0 to Sheet.LastCol-1 do begin
      sTxt:=Sheet.AsString[Col,Row];
      if sTxt='客户名称' then begin
        Khmc:=Sheet.AsString[Col+1,Row];
      end else
      if sTxt='收货地址' then begin
        Shdz:=Sheet.AsString[Col+1,Row];
      end else
      if sTxt='品牌' then begin
        Pp:=Sheet.AsString[Col+1,Row];
      end else
      if sTxt='申请人' then begin
        Sqr:=Sheet.AsString[Col+1,Row];
      end else
      if sTxt='出货日期' then begin
        chRQ:=Sheet.AsString[Col+1,Row];
        If chRQ>'' Then Begin
          try
            aDate := Sheet.AsDateTime[Col+1,Row];
            if aDate>0 then begin
              rqFmt:=Format('yyyy%smm%sdd',[DateSeparator,DateSeparator]);  //日期分隔符
              chRQ:=FormatDateTime(rqFmt, aDate);
            end;
          except
          end;
        end;
      end;
    end;
  end;
end;

procedure TFrmFhdIMPort.LoadXLStoFHD(stIdx: Integer);  //导入XLS至发货单
var
  HeadRow,Idx:Integer;
  Sheet:TXLSWorksheet;
  sColor,FhdNo:string;
  Khmc,Shdz,Pp,Sqr,chRQ:string;    //客户名称,收货地址,品牌,申请人,出货日期
begin
  if stIdx<0 then Exit;
  XLSR.Filename:=ExcelFile;
  XLSR.Read;
  XLSR.CalcDimensions;
  if stIdx>(XLSR.Count-1) then Exit;
  Sheet:=XLSR.Sheets[stIdx];
  if CheckSheetIsFHDMx(Sheet,HeadRow)=False then begin
    MessageError(Format('工作表"%s"不是装箱单/发货单的数据,未找到"花型中文名称"列!',[Sheet.Name]));
    Exit;
  end;
  GetHeadInfo(Sheet,HeadRow,Khmc,Shdz,Pp,Sqr,chRQ);  //获取标题部分的变量内容
  DList.Clear;
  for Idx:=0 to ColorList.Count-1 do begin
    sColor:=ColorList.Strings[Idx];
    FhdNo:=MakeFhdDataByColor(Sheet,HeadRow,sColor,Khmc,Shdz,Pp,Sqr,chRQ);  //根据颜色生成新的发货单及明细数据
    Dlist.Add(FhdNo);
  end;
  MessageConfirmation('恭喜,已生成以下发货单:'+#13+Dlist.Text);
end;

function TFrmFhdIMPort.MakeFhdDataByColor(Sheet: TXLSWorksheet;
  HeadRow: Integer; sColor, Khmc, Shdz, Pp, Sqr, chRQ: string): string;   //根据颜色生成新的发货单及明细数据
var
  QFH,QMx:TAdoQuery;
  sNo,sLe,Khjc:string;
  aRQ:TDateTime;
  Row,Col,vXH,mcCol,ggCol:Integer;
  CellColor,sTxt,sFld,sMc,sGG:string;
  zXS:Double; //总箱数
begin
  if ColorList.Count=0 then ColorList.Add('16777215');     //默认底色

  Khjc:=GetFldValue('客户表','客户简称','客户名称='+addYH(khMc)+' and 客户名称>SPACE(0) ');
  if Khjc='' then Khjc:=Khmc;
  QFH:=CreateAdoQ(ltOptimistic);
  QMx:=CreateAdoQ(ltOptimistic);
  try
    sLe:='FH'+FormatDatetime('yymm',Date);
    sNo:=GetNextMaxNo('发货单','发货单号',sLe,6);
    Result:=sNo;
    MsgPnl.ShowPnlCenter(Format('正在生成发货单"%s",请稍候...',[sNo]));
    
    QFH.SQL.Text:='SELECT * FROM 发货单 WHERE ID=0 ';
    QMx.SQL.Text:='SELECT * FROM 发货单明细 WHERE ID=0';
    QMx.SQL.Add('ORDER BY 发货单号,序号 ');
    QFH.Open;
    QMx.Open;
    QFH.Append;
    SampleData(QFH,'发货单号',sNo);
    SampleData(QFH,'日期',Date,True);
    SampleData(QFH,'客户简称',Khjc);
    SampleData(QFH,'客户名称',Khmc);
    SampleData(QFH,'收货地址',Shdz);
    SampleData(QFH,'品牌',Pp);
    SampleData(QFH,'业务员',Sqr);
    SampleData(QFH,'部门名称',Pbmmc);
    SampleData(QFH,'制单员名称',PuserName);
    SampleData(QFH,'公司抬头',DefaultCompany);
    SampleData(QFH,'签审状态','');
    try
      aRQ:=StrToDateDef(chRQ,Date);
      SampleData(QFH,'出货日期',aRQ);
    except
    end;
    if QFH.State in [dsInsert,dsEdit] then QFH.Post;

    mcCol:=HeadFldList.IndexOf('花型中文名称');
    ggCol:=HeadFldList.IndexOf('产品规格');
    //以下获取同一颜色的明细信息
    zXS:=0;
    vXH:=0;  //序号
    for Row:=HeadRow+1 to Sheet.LastRow-1 do begin
      MsgPnl.ShowPnlCenter(Format('正在读取"%s"的第 %d 行数据,请稍候...',[Sheet.Name,Row]));
      try
        CellColor:=IntToStr(Sheet.Cell[1,Row].CellColorRGB);
      except
        CellColor:=ColorList.Strings[0];
      end;
      if CellColor<>sColor then Continue;    //如果颜色不同,跳过

      if (mcCol<>-1) and (ggCol<>-1) then begin   //检查数据是否是空白行
        sMc:=Sheet.AsString[mcCol,Row];
        sGG:=Sheet.AsString[ggCol,Row];
        if (sMc='') and (sGG='') then Continue;   //空行,略过
      end;

      vXH:=vXH+1;
      QMx.Append;
      SampleData(QMx,'发货单号',sNo);
      SampleData(QMx,'序号',LeftWith0(vXH,4));
      for Col:=0 to Sheet.LastCol-1 do begin
        sFld:=HeadFldList[Col];
        if sFld='' then Exit;
        if QMx.FindField(sFld)=nil then begin
          MsgPnl.ShowPnlCenter(Format('未发现字段"%s"',[sFld]));
          Sleep(1000);
          Continue;
        end;
        sTxt:=Sheet.AsString[Col,Row];
        SampleData(QMx,sFld,sTxt);
      end;
      zXS:=zXS+GetFF(QMx,'箱数');

      SampleData(QMx,'CellColor',CellColor);
      if QMx.State in [dsInsert,dsEdit] then QMx.Post;
    end;
    SampleData(QFH,'出货箱数',zXS,2);
    if QFH.State in [dsInsert,dsEdit] then QFH.Post;
    
    MsgPnl.ShowPnlCenter(Format('发货单"%s"共生成"%d"行明细记录.',[sNo,vXH]));
    QFH.Close;
    QMx.Close;   
  finally
    MsgPnl.HidePnl(800);
    QFH.Free;
    QMx.Free;
  end;
end;

end.
