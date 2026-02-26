unit PrnEmpCode;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxGraphics, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, DB, ADODB;

type
  TFrmEmpCode = class(TFrmBase)
    PnlTop: TAutoPanel;
    PnlMain: TAutoPanel;
    Label1: TLabel;
    BoxFac: TcxComboBox;
    Label2: TLabel;
    BoxDept: TcxComboBox;
    Label3: TLabel;
    BoxGx: TcxComboBox;
    Label4: TLabel;
    BoxXM: TcxComboBox;
    PnlBottom: TAutoPanel;
    RptBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    procedure ClassTimerTimer(Sender: TObject);
    procedure RptBtnClick(Sender: TObject);
    procedure ExitBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEmpCode: TFrmEmpCode;

function GetMaxEmpM12(sLeft:string=''):string;  //获取员工码的前12位的最大码
procedure MakeEmpBarCode(PnlTop:TAutoPanel=nil);  //生成员工码,如果员工码为空的话
procedure reMakeEmpBarCode(MsgPnl:TAutoPanel=nil);  //重新生成员工码,没有码的生成,无效的删除

function GetMaxGxM12(sLeft:string=''):string;  //获取工序码的前12位的最大码
procedure MakeGxBarCode(PnlTop:TAutoPanel=nil);  //生成工序码,如果工序码为空的话

procedure PrintEmpCode; //打印员工码

implementation

uses
  Sv_Data,MyPublic,Values,PreviewForm,Ean13unit;

{$R *.dfm}

function GetMaxEmpM12(sLeft:string=''):string;  //获取员工码的前12位的最大码
var
  EMP:TADOQuery;
  SCM,sNum:string;
  NumLen:Integer;
begin
  if sLeft='' then begin
    sLeft:='86'+FormatDatetime('yy',Date);
  end else
  if Length(sLeft)<=2 then begin
    sLeft:=sLeft+FormatDatetime('yy',Date);
  end;
  numLen:=12-Length(sLeft);
  EMP:=CreateAdoQ();
  try
    EMP.SQL.Add('SELECT MAX(SUBSTRING(ISNULL(员工码,SPACE(0)),1,12)) as 员工码 FROM F_员工码表');
    EMP.SQL.Add('WHERE 员工码 LIKE '+AddYH(sLeft+'%'));
    EMP.Open;
    SCM:=GetSS(EMP,'员工码');
    if Length(SCM)>=Length(sLeft) then begin
      sNum:=Copy(SCM,Length(sLeft)+1,NumLen);
    end else begin
      sNum:='';
    end;
    if Length(sNum)<NumLen then begin
      sNum:=sNum+'111111111111';   //12个1
      sNum:=Copy(sNum,1,NumLen-1)+'0';
    end;
    SCM:=Copy(sLeft+sNum,1,12);
    Result:=SCM;
    EMP.Close;
  finally
    EMP.Free;
  end;
end;

function GetMaxGxM12(sLeft:string=''):string;  //获取工序码的前12位的最大码
var
  EMP:TADOQuery;
  SCM,sNum:string;
  NumLen:Integer;
begin
  if sLeft='' then begin
    sLeft:='88'+FormatDatetime('yy',Date);
  end else
  if Length(sLeft)<=2 then begin
    sLeft:=sLeft+FormatDatetime('yy',Date);
  end;
  numLen:=12-Length(sLeft);
  EMP:=CreateAdoQ();
  try
    EMP.SQL.Add('SELECT MAX(SUBSTRING(ISNULL(工序码,SPACE(0)),1,12)) as 工序码 FROM F_车间工序');
    EMP.SQL.Add('WHERE 工序码 LIKE '+AddYH(sLeft+'%'));
    EMP.Open;
    SCM:=GetSS(EMP,'工序码');
    if Length(SCM)>=Length(sLeft) then begin
      sNum:=Copy(SCM,Length(sLeft)+1,NumLen);
    end else begin
      sNum:='';
    end;
    if Length(sNum)<NumLen then begin
      sNum:=sNum+'111111111111';   //12个1
      sNum:=Copy(sNum,1,NumLen-1)+'0';
    end;
    SCM:=Copy(sLeft+sNum,1,12);
    Result:=SCM;
    EMP.Close;
  finally
    EMP.Free;
  end;
end;

procedure MakeEmpBarCode(PnlTop:TAutoPanel=nil);  //生成员工码,如果员工码为空的话
var
  Qep,Qmm:TADOQuery;
  sLeft,sTM,sNum,Jym,empM:string;
  vNum:Int64;
  Gxs,sGX,sXM:string;
  Idx:Integer;
begin
  Qmm:=CreateAdoQ(ltOptimistic);
  Qep:=CreateAdoQ(ltOptimistic);
  try
    if Assigned(PnlTop) Then PnlTop.Caption:='正在生成员工码...';
    Qmm.SQL.Text:='SELECT * FROM F_员工码表 ORDER BY 员工码';
    Qep.SQL.Add('SELECT * FROM dbo.F_车间员工表 ');
    Qep.SQL.Add('WHERE ISNULL(有码,0)=0 ');
    Qep.SQL.Add('ORDER BY 编码,ID ');
    Qep.Open;
    if Qep.RecordCount>0 then begin
      Qmm.Open;    //打开员工码表

      sTM:=GetMaxEmpM12();  //获取员工码的前12位的最大码
      sLeft:=Copy(sTM,1,3);
      sNum:=Copy(sTM,4,9);
      vNum:=StrToInt64Def(sNum,0);

      Qep.First;
      while not Qep.Eof do begin
        if Assigned(PnlTop) Then begin
          PnlTop.Caption:='正在生成员工码...'+Getss(Qep,'员工姓名');
          PnlTop.Update;
        end;
        sXM:=GetSS(Qep,'员工姓名');
        Gxs:=GetSS(Qep,'工序');
        Gxs:=StringReplace(Gxs,'、',';',[rfReplaceAll]);
        Gxs:=StringReplace(Gxs,',',';',[rfReplaceAll]);
        Gxs:=StringReplace(Gxs,'/',';',[rfReplaceAll]);
        SetStrToList(Gxs,DList,';');
        for Idx:=0 to DList.Count-1 do begin
          sGx:=DList.Strings[Idx];
          if Qmm.Locate('员工姓名;工序',VarArrayOf([sXM,sGx]),[loCaseInsensitive])=True then begin
            Continue;   //已存在
          end;

          vNum:=vNum+1;
          sTM:=sLeft+LeftWith0(vNum,9);
          Jym:=GetCode12Ean3JYM(sTM);  //生成前12位数字的Ean13检验码
          empM:=sTM+Jym;   //正式码

          Qmm.Append;
          CopyRecord(Qep,Qmm,'工序,ID');   //先复制
          SampleData(Qmm,'员工码',empM);
          SampleData(Qmm,'工序',sGX);
          if Qmm.State in [dsInsert,dsEdit] then Qmm.Post;
        end;
        SampleData(Qep,'有码',True);
        if Qep.State in [dsInsert,dsEdit] then Qep.Post;
        Qep.Next;
      end;
    end;
  finally
    Qep.Free;
    Qmm.Free;
  end;
end;

procedure reMakeEmpBarCode(MsgPnl:TAutoPanel=nil);  //重新生成员工码,没有码的生成,无效的删除
var
  Qep,Qmm:TADOQuery;
  sLeft,sTM,sNum,Jym,empM:string;
  vNum:Int64;
  Gxs,sGX,sXM:string;
  Idx,DelCnt:Integer;
begin
  if TblExistFld('F_员工码表','删除')=False then begin
    RunSQL('ALTER TABLE F_员工码表 ADD 删除 bit null');
  end;
  RunSQL('UPDATE F_员工码表 SET 删除=1 ');

  Qmm:=CreateAdoQ(ltOptimistic);
  Qep:=CreateAdoQ(ltOptimistic);
  try
    if Assigned(MsgPnl) Then MsgPnl.Caption:='正在生成员工码...';
    Qmm.SQL.Text:='SELECT * FROM F_员工码表 ORDER BY 员工码';
    Qep.SQL.Add('SELECT * FROM F_车间员工表 ');
    Qep.SQL.Add('WHERE (1=1) ');
    Qep.SQL.Add('ORDER BY 编码,ID ');
    Qep.Open;
    Qmm.Open;

    sTM:=GetMaxEmpM12();  //获取员工码的前12位的最大码
    sLeft:=Copy(sTM,1,3);
    sNum:=Copy(sTM,4,9);
    vNum:=StrToInt64Def(sNum,0);

    Qep.First;
    while not Qep.Eof do begin
      if Assigned(MsgPnl) Then begin
        MsgPnl.Caption:='正在生成员工码...'+Getss(Qep,'员工姓名');
        MsgPnl.Update;
      end;
      sXM:=GetSS(Qep,'员工姓名');
      Gxs:=GetSS(Qep,'工序');
      Gxs:=StringReplace(Gxs,'、',';',[rfReplaceAll]);
      Gxs:=StringReplace(Gxs,',',';',[rfReplaceAll]);
      Gxs:=StringReplace(Gxs,'/',';',[rfReplaceAll]);
      SetStrToList(Gxs,DList,';');
      for Idx:=0 to DList.Count-1 do begin
        sGx:=DList.Strings[Idx];
        if Qmm.Locate('员工姓名;工序',VarArrayOf([sXM,sGx]),[loCaseInsensitive])=True then begin
          CopyRecord(Qep,Qmm,'ID,员工姓名,工序'); //重新同步数据
          SampleData(Qmm,'删除',False);
          SampleData(Qmm,'检验标识',Qep,'检验标识');
          if Qmm.State in [dsInsert,dsEdit] then Qmm.Post;
          Continue;   //已存在
        end;

        vNum:=vNum+1;
        sTM:=sLeft+LeftWith0(vNum,9);
        Jym:=GetCode12Ean3JYM(sTM);  //生成前12位数字的Ean13检验码
        empM:=sTM+Jym;   //正式码

        Qmm.Append;
        CopyRecord(Qep,Qmm,'工序,ID');   //先复制
        SampleData(Qmm,'员工码',empM);
        SampleData(Qmm,'工序',sGX);
        SampleData(Qmm,'删除',False);
        SampleData(Qmm,'检验标识',Qep,'检验标识');
        if Qmm.State in [dsInsert,dsEdit] then Qmm.Post;
      end;
      SampleData(Qep,'有码',True);
      if Qep.State in [dsInsert,dsEdit] then Qep.Post;
      Qep.Next;
    end;
    DelCnt:=RunSQL('DELETE F_员工码表 WHERE 删除=1 ');
    if DelCnt>0 then begin
      if Assigned(MsgPnl) Then begin
         MsgPnl.ShowPnlCenter(Format('删除了 %d 条历史员工码.',[DelCnt]));
         Sleep(500);
      end;
    end;
    if Assigned(MsgPnl) Then MsgPnl.ShowPnlCenter('恭喜,重新生成员工码完成,没有码的生成,无效的删除.');
  finally
    Qep.Free;
    Qmm.Free;
  end;
end;

procedure MakeGxBarCode(PnlTop:TAutoPanel=nil);  //生成工序码,如果工序码为空的话
var
  Qep:TADOQuery;
  sLeft,sTM,sNum,Jym,empM:string;
  vNum:Int64;
begin
  Qep:=CreateAdoQ(ltOptimistic);
  try
    if Assigned(PnlTop) Then PnlTop.Caption:='正在生成工序码...';
    Qep.SQL.Add('SELECT * FROM F_车间工序 ');
    Qep.SQL.Add('WHERE ISNULL(工序码,SPACE(0))=SPACE(0) ');
    Qep.SQL.Add('ORDER BY 编码,ID ');
    Qep.Open;
    if Qep.RecordCount>0 then begin
      sTM:=GetMaxGxM12();  //获取工序码的前12位的最大码
      sLeft:=Copy(sTM,1,3);
      sNum:=Copy(sTM,4,9);
      vNum:=StrToInt64Def(sNum,0);

      Qep.First;
      while not Qep.Eof do begin
        if Assigned(PnlTop) Then PnlTop.Caption:='正在生成工序码...'+Getss(Qep,'工序名称');
        if Assigned(PnlTop) Then PnlTop.Update;
        vNum:=vNum+1;
        sTM:=sLeft+LeftWith0(vNum,9);
        Jym:=GetCode12Ean3JYM(sTM);  //生成前12位数字的Ean13检验码
        empM:=sTM+Jym;   //正式码
        SampleData(Qep,'工序码',empM);
        if Qep.State in [dsInsert,dsEdit] then Qep.Post;
        Qep.Next;
      end;
    end;
    Qep.Close;
  finally
    Qep.Free;
  end;
end;

procedure PrintEmpCode; //打印员工码
var
  Frm:TForm;
begin
  Frm:=TFrmEmpCode.Create(Application);
  Frm.ShowModal;
  Frm.Free;
end;

procedure TFrmEmpCode.ClassTimerTimer(Sender: TObject);
begin
  inherited;
  FreshComboBox(BoxFac,'F_车间员工表','工厂');
  FreshComboBox(BoxDept,'F_车间员工表','所属部门');
  FreshComboBox(BoxGx,'F_车间员工表','工序');
  FreshComboBox(BoxXM,'F_车间员工表','员工姓名');
end;

procedure TFrmEmpCode.ExitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;


procedure TFrmEmpCode.RptBtnClick(Sender: TObject);
var
  sRpt:string;
begin
  inherited;
  MakeEmpBarCode;  //生成员工码,如果员工码为空的话
  PnlTop.Caption:='打印车间员工码';
  AddPrnTask('员工码工厂',BoxFac.Text);
  AddPrnTask('员工码部门',BoxDept.Text);
  AddPrnTask('员工码工序',BoxGX.Text);
  AddPrnTask('员工码姓名',BoxXM.Text);

  sRpt:='车间员工码';

  ViewReport(Self,sRpt,sRpt,'');

end;

end.
