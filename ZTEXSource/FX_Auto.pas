unit FX_Auto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxSpinEdit, StdCtrls, AutoGrpBox, ComCtrls, AutoPnl, Buttons,
  DB, ADODB, Math, ShellAPI,cxGridDBTableView;

type
  TFrmAutoFX = class(TFrmBase)
    AutoGrpBox1: TAutoGrpBox;
    Label1: TLabel;
    CKNumBox: TcxSpinEdit;
    Label2: TLabel;
    AutoPanel1: TAutoPanel;
    ProgressBar1: TProgressBar;
    FxBtn: TBitBtn;
    exitBtn: TBitBtn;
    chkShow: TCheckBox;
    procedure FxBtnClick(Sender: TObject);
    procedure exitBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chkShowClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CurDDH:string;
    FxSet:TADOQuery;
    View1:TcxGridDBTableView;
    MainTbl:string;
  end;

Type
  PPkgInfo = ^TPkgInfo;
  TPkgInfo = Packed Record
    PkgCK:Integer;  //仓库号
    PkgNo:Integer;  //箱号
    PkgSL:Integer;   //装箱数量/每箱
    InSL:Integer;    //已装箱数量,注:已装箱数量不能大于装箱数量
    isFull:Boolean;  //是否已装满
    PkgMx:string;    //已装箱明细,格式为 "100301":18;"100302":16 
  End;

var
  FrmAutoFX: TFrmAutoFX;
  PKList:TList;   //装箱列表

function AutoFxDlg(FFxSet:TADOQuery;sDDH:string;View:TcxGridDBTableView;vTbl:string):Boolean;  //自动分箱对话框
procedure AutoFxDataset(FxSet:TADOQuery;CurDDH:string;View:TcxGridDBTableView;vTbl:string;CKNum:Integer=5;ckShow:Boolean=True);  //自动分箱
procedure FreePKList;   //释放PKList占用的内存

implementation

{$R *.dfm}

uses Sv_Data,MyPublic,Values,Sel_PdtRptType, uAttach;

function AutoFxDlg(FFxSet:TADOQuery;sDDH:string;View:TcxGridDBTableView;vTbl:string):Boolean;  //自动分箱对话框
begin
  FrmAutoFX:=TFrmAutoFX.Create(Application);
  FrmAutoFX.CurDDH:=sDDH;
  FrmAutoFX.FxSet:=FFxSet;
  FrmAutoFX.View1:=View;
  FrmAutoFX.MainTbl:=vTbl;
  Result:=(FrmAutoFX.ShowModal=mrOk);
  FrmAutoFX.Free;
end;

procedure TFrmAutoFX.chkShowClick(Sender: TObject);
begin
  inherited;
  SetINI('配置','显示分箱结果',IIF(chkShow.Checked,'是','否'),'system.ini');
end;

procedure TFrmAutoFX.exitBtnClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmAutoFX.FormShow(Sender: TObject);
var
  sFCS:string;
begin
  inherited;
  sFCS:=GetINIDef('配置','分箱仓库数','system.ini','5');
  CKNumBox.Value:=StrToIntDef(sFCS,5);
  chkShow.Checked:=GetINIDef('配置','显示分箱结果','system.ini','是')='是';
end;

procedure TFrmAutoFX.FxBtnClick(Sender: TObject);
var
  CKNum:Integer;
begin
  inherited;
  FreePKList;
  CKNum:=toI(CKNumBox.Value);
  if CKNum<=0 then raise Exception.Create('仓库数必须大于0.');
  SetINI('配置','分箱仓库数',inttostr(CKNum),'system.ini');
  AutoFxDataset(FxSet,CurDDH,View1,MainTbl,CKNum,chkShow.Checked);  //自动分箱
  Close;
end;

procedure AllocateQuantity(ClSet:TADOQuery;CKNum:Integer); //平均分配数量至各仓库
var
  Idx,allSL,perSL:Integer;
  CFld:string;
begin
  allSL:=GetII(ClSet,'数量');
  if allSL=0 then allSL:=GetII(ClSet,'装箱数量');

  perSL:=Ceil(allSL/CKNum);
  for Idx:=1 to CKNum do begin
    CFld:=Format('仓%d数',[Idx]);
    if ClSet.FindField(CFld)=nil then raise Exception.Create(Format('平均分配数量至各仓库时未发现字段"%s"',[CFld]));
    if allSL>perSL then begin
      SampleData(ClSet,CFld,perSL);
      allSL:=allSL-perSL;
    end else begin
      SampleData(ClSet,CFld,allSL);
      allSL:=allSL-perSL;
    end;
  end;
  if ClSet.State in [dsInsert,dsEdit] then ClSet.Post;
end;

procedure GetFxLxToGList(FxSet,ClSet:TADOQuery;CurDDH,vTbl:string;CKNum:Integer);  //获取分箱类型toGList
var
  ZxSL,vSL:Double;
  Row,MxID:Integer;
  sZxsl:string;
begin
  GList.Clear;
  Row:=0;
  FxSet.First;
  while not FxSet.Eof do begin
    Inc(Row);
    MxID:=GetII(FxSet,'ID');
    vSL:=GetFF(FxSet,'数量');
    if vSL=0 then begin
      MessageInformation('订单数量为0,此行将忽略...');
      FxSet.Next;
      Continue;                        //      vSL:=GetFF(FxSet,'装箱数量');
    end;

    if MxID=0 then raise Exception.Create('明细ID=0,请先保存数据后并重新打开再计算!');
    ClSet.Append;
    SampleData(ClSet,'订单号',CurDDH);
    SampleData(ClSet,'MxID',MxID);
    SampleData(ClSet,'主表名',vTbl);
    SampleData(ClSet,'数量',vSL);
    SampleData(ClSet,'装箱数量',FxSet,'装箱数量');
    ZxSL:=GetFF(FxSet,'装箱数量');
    if ZxSL<=0 then raise Exception.Create(Format('第 %d 行的装箱数量<=0,异常!',[Row]));
    if ZxSL<>Ceil(ZxSL) then raise Exception.Create(Format('第 %d 行的装箱数量 %.2f不是一个整数,异常!',[Row,Zxsl]));
    sZxsl:=IntToStr(Ceil(ZxSL));
    if GList.IndexOf(sZxsl)=-1 then GList.Add(sZxsl);

    AllocateQuantity(ClSet,CKNum); //平均分配数量至各仓库
    if ClSet.State in [dsInsert,dsEdit] then ClSet.Post;
    FxSet.Next;
  end;
  FxSet.First;
end;

procedure FxBySingleZxSL(FxSet,CLSet:TADOQuery;CurDDH,sZxSL,CFld:String;Cdx:Integer);  //根据某一装箱数量类型进行分箱
var
  sFilter:string;
  MxID,ZxSL,cSL,aSL:Integer;
  Pkg:PPkgInfo;
  hasYW:Boolean;
begin
  ZxSL:=StrToIntDef(sZxSL,0);
  if ZxSL=0 then raise Exception.Create('数据异常,"装箱数量为0"!');

  sFilter:='装箱数量='+sZxSL;
  CLSet.Filtered:=False;
  CLSet.Filter:=sFilter;
  CLSet.Filtered:=True;
  CLSet.First;

  New(Pkg);               //先创建一个空箱
  Pkg.PkgCK:=Cdx;  //仓库号
  Pkg.PkgNo:=PKList.Count+1;  //箱号
  Pkg.PkgSL:=ZxSL;
  Pkg.InSL:=0;
  hasYW:=True;    //本箱还有空闲位
  while not CLSet.Eof do begin
    MxID:=GetII(CLSet,'MxID');
    cSL:=GetII(CLSet,CFld);
    if cSL=0 then begin
      CLSet.Next;
      Continue;
    end;
    while cSL>0 do begin
      if hasYW=False then begin
        New(Pkg);
        Pkg.PkgCK:=Cdx;  //仓库号
        Pkg.PkgNo:=PKList.Count+1;  //箱号
        Pkg.PkgSL:=ZxSL;
        Pkg.InSL:=0;
        if cSL>=ZxSL then begin
          Pkg.InSL:=ZxSL;
          Pkg.isFull:=True;
          Pkg.PkgMx:=Format('"%d":%d',[MxID,ZxSL]);
          cSL:=cSL-ZxSL;
          PKList.Add(Pkg);   //加入装箱列表
          hasYW:=False;
        end else begin
          Pkg.InSL:=cSL;
          Pkg.isFull:=False;
          Pkg.PkgMx:=Format('"%d":%d',[MxID,cSL]);
          cSL:=0;
          hasYW:=True;    //本箱还有空闲位
        end;
      end else begin
        if cSL>=(Pkg.PkgSL-Pkg.InSL) then begin
          aSL:=(Pkg.PkgSL-Pkg.InSL);
          cSL:=cSL-aSL;
          Pkg.InSL:=Pkg.PkgSL;
          if Pkg.PkgMx>'' then Pkg.PkgMx:=Pkg.PkgMx+';';
          Pkg.PkgMx:=Pkg.PkgMx+Format('"%d":%d',[MxID,aSL]);
          Pkg.isFull:=True;
          PKList.Add(Pkg);   //加入装箱列表
          hasYW:=False;
        end else begin
          Pkg.InSL:=Pkg.InSL+cSL;
          Pkg.isFull:=(Pkg.InSL=Pkg.PkgSL);
          if Pkg.PkgMx>'' then Pkg.PkgMx:=Pkg.PkgMx+';';
          Pkg.PkgMx:=Pkg.PkgMx+Format('"%d":%d',[MxID,cSL]);
          if Pkg.isFull then Begin
            PKList.Add(Pkg);   //加入装箱列表
          End;
          cSL:=0;
          hasYW:=not Pkg.isFull;
        end;
      end;
    end;
    CLSet.Next;
  end;
  if hasYW then begin  //如果最后一箱没有装满
    PKList.Add(Pkg);   //加入装箱列表
  end;
end;

procedure UpdateZxMxtoFxSet(FxSet,FxMx:TADOQuery;View:TcxGridDBTableView;vTbl:string);  //更新装箱明细至FxSet
var
  oldMxID,MxID,PkNo,IDSL:Integer;
  sZxMx,CpTM,sMxID,sCpTM:string;
begin
  View.BeginUpdate;
  try
    FxMx.Sort:='MxID,箱号';
    oldMxID:=0;
    sZxMx:='';
    FxMx.First;
    while not FxMx.Eof do begin
      MxID:=GetII(FxMx,'MxID');
      if MxID<>oldMxID then begin
        if (oldMxID>0) and (sZxMx>'') then begin
          if FxSet.Locate('ID',oldMxID,[])=True then begin
            SampleData(FxSet,'装箱明细',sZxMx);
            if FxSet.State in [dsInsert,dsEdit] then FxSet.Post;
            CPTM:=Getss(FxSet,'产品条码');
            if CPTM>'' then begin
              sMxID:=Format('"%d"',[oldMxID]);
              sCpTM:=Format('"%s"',[CPTM]);
              FList.Text:=StringReplace(FList.Text,sMxID,sCpTM,[rfReplaceAll]);  //mxID替换成产品条码
            end;
          end;
        end;
        oldMxID:=MxID;
        sZxMx:='';
      end;
      PkNo:=GetII(FxMx,'箱号');
      IDSL:=GetII(FxMx,'IDSL');
      if sZxMx<>'' then sZxMx:=sZxMx+',';
      sZxMx:=sZxMx+Format('%d#(%d)',[PkNo,IDSL]);
      FxMx.Next;
    end;
    if (oldMxID>0) and (sZxMx>'') then begin
      if FxSet.Locate('ID',oldMxID,[])=True then begin
        SampleData(FxSet,'装箱明细',sZxMx);
        if FxSet.State in [dsInsert,dsEdit] then FxSet.Post;
        CPTM:=Getss(FxSet,'产品条码');
        if CPTM>'' then begin
          sMxID:=Format('"%d"',[oldMxID]);
          sCpTM:=Format('"%s"',[CPTM]);
          FList.Text:=StringReplace(FList.Text,sMxID,sCpTM,[rfReplaceAll]);  //mxID替换成产品条码
        end;
      end;
    end;
    if FxSet.LockType=ltBatchOptimistic then begin
      SaveDataSet(FxSet);  //保存数据
    end;
    View.ShowColumnAfterFieldName('装箱明细','装箱数量');
  finally
    View.EndUpdate;
  end;
end;

procedure CalcPkgBoxIsFull(CurDDH:string);    //计算每箱是否满箱
var
  vXS:Integer;
begin
  vXS:=GetRecCount('S_分箱明细','DISTINCT 箱号','库号=1 AND 订单号='+AddYH(CurDDH));
  if vXS<=0 then begin
    MessageError('异常:分箱箱数为0,请检查!');
    Exit;
  end;
  DList.Clear;
  DList.Add('UPDATE S_分箱明细 ');
  DList.Add('  SET 本仓箱序=B.本仓箱序, ');
  DList.Add('      是否满箱=B.是否满箱 ');
  DList.Add('FROM S_分箱明细 A, ');
  DList.Add('  (SELECT 订单号,库号,箱号,装箱容量,SUM(ISNULL(IDSL,0)) AS 已装数量, ');
  DList.Add('    (CASE WHEN 装箱容量=SUM(ISNULL(IDSL,0)) THEN ''足箱'' ELSE ''-''+CAST(装箱容量-SUM(ISNULL(IDSL,0)) AS VARCHAR(10)) END) AS 是否满箱, ');
  DList.Add('    (CASE WHEN 箱号%#XS#=0 THEN #XS# else 箱号%#XS# END) AS 本仓箱序 ');
  DList.Add('	FROM S_分箱明细 ');
  DList.Add('	WHERE 订单号=''#DDH#'' ');
  DList.Add('	GROUP BY 订单号,库号,箱号,装箱容量) B ');
  DList.Add('WHERE A.订单号=B.订单号 AND A.库号=B.库号 AND A.箱号=B.箱号 ');
  DList.Add('  AND A.订单号=''#DDH#'' ');

  DList.Text:=StringReplace(DList.Text,'#XS#',IntToStr(vXS),[rfReplaceAll, rfIgnoreCase]);
  DList.Text:=StringReplace(DList.Text,'#DDH#',CurDDH,[rfReplaceAll, rfIgnoreCase]);

  RunSQL(DList);

end;

procedure AutoFxDataset(FxSet:TADOQuery;CurDDH:string;View:TcxGridDBTableView;vTbl:string;CKNum:Integer=5;ckShow:Boolean=True);  //自动分箱
var
  sZxSL,CFld,sLine,toDir,toFile,sMx,sMxID,sIDSL:string;
  Cdx,Idx,Jdx,Pat,oldCK:Integer;
  CLSet,FxMx:TADOQuery;  //克隆的数据集
  Pkg:PPkgInfo;
begin
  CLSet:=CreateAdoQ(ltOptimistic);
  FxMx:=CreateAdoQ(ltOptimistic);
  try
    RunSQL('DELETE FROM S_分箱数据 WHERE 订单号='+addYH(CurDDH));  //删除已有数据
    CLSet.SQL.Text:='SELECT * FROM S_分箱数据 WHERE ID=0 ';
    CLSet.Open;
    GetFxLxToGList(FxSet,CLSet,CurDDH,vTbl,CKNum);  //获取分箱类型toGList
    if GList.Count=0 then begin
      MessageError('没有正确的"装箱数量"数据,无法自动分箱!');
    end;
    for Cdx:=1 to CKNum do begin
      CFld:=Format('仓%d数',[Cdx]);
      for Idx:=0 to GList.Count-1 do begin
        sZxSL:=GList.Strings[Idx];
        FxBySingleZxSL(FxSet,CLSet,CurDDH,sZxSL,CFld,Cdx);  //根据某一装箱数量类型进行分箱
      end;
    end;
    //这里需要将数据写进FxMx
    RunSQL('DELETE FROM S_分箱明细 WHERE 订单号='+addYH(CurDDH));  //删除已有数据
    FxMx.SQL.Text:='SELECT * FROM S_分箱明细 WHERE ID=0';
    FxMx.Open;
    FList.Clear;
    oldCK:=1;
    for Idx:=0 to PKList.Count-1 do begin
      Pkg:=PKList[Idx];
      if Pkg.PkgCK<>oldCK then begin
        FList.Add('');
        oldCK:=Pkg.PkgCK;
      end;
      sLine:=Format('仓库:%d仓,箱号:%d#,装箱数:%d,已装数:%d,装箱明细:%s',[Pkg.PkgCK,Pkg.PkgNo,Pkg.PkgSL,Pkg.InSL,Pkg.PkgMx]);
      FList.Add(sLine);

      SetStrToList(Pkg.PkgMx,EList,';');
      for Jdx:=0 to EList.Count-1 do begin
        sMx:=EList.Strings[Jdx];
        Pat:=Pos(':',sMx);
        if Pat=0 then Continue;
        sMxID:=Copy(sMx,1,Pat-1);
        sMxID:=StringReplace(sMxID,'"','',[rfReplaceAll]);
        sIDSL:=Copy(sMx,Pat+1,Length(sMx));
        FxMx.Append;
        SampleData(FxMx,'订单号',CurDDH);
        SampleData(FxMx,'库号',Pkg.PkgCK);
        SampleData(FxMx,'箱号',Pkg.PkgNo);
        SampleData(FxMx,'装箱容量',Pkg.PkgSL);
        SampleData(FxMx,'MxID',sMxID);
        SampleData(FxMx,'IDSL',sIDSL);
        SampleData(FxMx,'主表名',vTbl);
        FxMx.Post;
      end;
    end;

    UpdateZxMxtoFxSet(FxSet,FxMx,View,vTbl);  //更新装箱明细至FxSet

    CalcPkgBoxIsFull(CurDDH);    //计算每箱是否满箱

    if FxMx.Active then FxMx.Close;
    FxMx.SQL.Clear;
    FxMx.SQL.Add('SELECT A.订单号,A.库号,A.箱号,A.装箱容量, ');     // ,A.MxID
    FxMx.SQL.Add('   B.花型中文名称,B.产品规格,B.颜色,B.产品条码, ');
    FxMx.SQL.Add('   A.IDSL AS 装箱数,是否满箱,本仓箱序 ');
    FxMx.SQL.Add('FROM S_分箱明细 A ');
    FxMx.SQL.Add('LEFT JOIN 生产传递单明细OkView B ON A.MxID=B.ID ');
    FxMx.SQL.Add('WHERE A.订单号='+addYH(CurDDH));
    FxMx.SQL.Add('ORDER BY A.库号,A.箱号 ');

    if SameText(vTbl,'AMZ订单')=True then begin
      FxMx.SQL.Text:=StringReplace(FxMx.SQL.Text,'生产传递单明细OkView','AMZ订单',[rfIgnoreCase]);
      FxMx.SQL.Text:=StringReplace(FxMx.SQL.Text,'B.产品规格','B.规格',[rfIgnoreCase]);
      FxMx.SQL.Text:=StringReplace(FxMx.SQL.Text,'B.产品条码','B.条形码',[rfIgnoreCase]);
    end;

    FxMx.Open;
    toDir:=ExtractFilePath(ParamStr(0))+'Temp\';
    if DirectoryExists(toDir)=False then MkDir(toDir);
    toFile:=toDir+CurDDH+'自动分箱Flist.Xlsx';
    if FileExists(toFile) then DeleteFile(toFile);
    ExportDataSetToExcel(FxMx,toFile,CurDDH+'自动分箱列表');

    AddFxAttachFile(vTbl,CurDDH,toFile);   //添加分箱附件文件

    if ckShow=True then begin
      ShellExecute(0, 'open', PChar(toFile), nil, nil, SW_SHOWNORMAL);
    end else begin
      MessageConfirmation(Format('恭喜,自动分箱已完成,箱数: %d 箱.',[PKList.Count]));
    end;
  finally
    CLSet.Free;
    FxMx.Free;
  end;
end;

procedure FreePKList;
var
  Idx:Integer;
  Pkg:PPkgInfo;
begin
  for Idx:=PKList.Count-1 downto 0 do begin
    Pkg:=PKList[Idx];
    Dispose(Pkg);
    PKList.Delete(Idx);
  end;
  PKList.Clear;
end;

initialization
  PKList:=TList.Create;

finalization
  FreePKList;

end.
