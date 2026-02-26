unit Material_Code;      //物料编码

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit,
  Buttons, TypePublic, DB, ADODB;

function GetMLMCBH(cdsWL:TDataSet;sFld:string):string; //获取面料名称的编码,默认为拼音首字母
function GetMLKZBH(cdsWL:TDataSet;sFld:string):string; //获取克重的编码,默认为拼音首字母
function GetMLMFBH(cdsWL:TDataSet;sFld:string):string; //获取门幅的编码,默认为拼音首字母
function GetMLGXBH(cdsWL:TDataSet;sFld:string):string; //获取工序的编码,默认为拼音首字母
function GetMLYSBH(cdsWL:TDataSet;sFld:string):string; //获取颜色的编码,默认为拼音首字母
function GetMLCLBH(cdsWL:TDataSet;sFld:string):string; //获取处理的编码,默认为拼音首字母
function GetMLHXBH(cdsWL:TDataSet;sFld:string):string; //获取花型的编码,从面料花型库中获取

function MakeWlBMforML(cdsWL:TDataSet): string;   //生成面料编码
function MakeWlBMforFL(cdsWL:TDataSet): string;   //生成辅料编码

function GetWLMD5Code(cdsWL:TDataSet;Wllb:string='面料'):string;   //根据面料类型(物料类别)生产该物料的MD5码

implementation

uses
  Sv_Data, MyPublic, Values;

function GetMLMCBH(cdsWL:TDataSet;sFld:string):string; //获取面料名称的编码,默认为拼音首字母
var
  sMC,sBH,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    sBH:='0';
    Result:=sBH;
    Exit;
  end;
  sBH:=GetFldValue('F_面料名称','编码','面料名称='+AddYH(sMC)+' AND 编码>SPACE(0)');
  if sBH='' then begin    //不存在编号
    sBH:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=sBH
      else vBH:=Format('%s%d',[sBH,Idx]);
      if FldValueExist('F_面料名称','编码',vBH)=False then begin
        sBH:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    DSQL.Add('INSERT INTO F_面料名称 (编码,面料名称) ');
    DSQL.Add('VALUES (''#BH#'',''#MC#'')');
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',sBH,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=sBH;
end;

function GetMLKZBH(cdsWL:TDataSet;sFld:string):string; //获取克重的编码,默认为拼音首字母
var
  sMC,sBH,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    sBH:='0';
    Result:=sBH;
    Exit;
  end;
  sBH:=GetFldValue('F_克重','编码','克重='+AddYH(sMC)+' AND 编码>SPACE(0)');
  if sBH='' then begin    //不存在编号
    sBH:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=sBH
      else vBH:=Format('%s%d',[sBH,Idx]);
      if FldValueExist('F_克重','编码',vBH)=False then begin
        sBH:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    DSQL.Add('INSERT INTO F_克重 (编码,克重) ');
    DSQL.Add('VALUES (''#BH#'',''#MC#'')');
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',sBH,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=sBH;
end;

function GetMLMFBH(cdsWL:TDataSet;sFld:string):string; //获取门幅的编码,默认为拼音首字母
var
  sMC,sBH,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    sBH:='0';
    Result:=sBH;
    Exit;
  end;
  sBH:=GetFldValue('F_门幅','编码','门幅='+AddYH(sMC)+' AND 编码>SPACE(0)');
  if sBH='' then begin    //不存在编号
    sBH:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=sBH
      else vBH:=Format('%s%d',[sBH,Idx]);
      if FldValueExist('F_门幅','编码',vBH)=False then begin
        sBH:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    DSQL.Add('INSERT INTO F_门幅 (编码,门幅) ');
    DSQL.Add('VALUES (''#BH#'',''#MC#'')');
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',sBH,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=sBH;
end;

function GetMLGXBH(cdsWL:TDataSet;sFld:string):string; //获取工序的编码,默认为拼音首字母
var
  sMC,Pym,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    Pym:='0';
    Result:=Pym;
    Exit;
  end;
  Pym:=GetFldValue('F_面料工序','拼音码','工序名称='+AddYH(sMC));
  if Pym='' then begin    //不存在编号
    Pym:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=Pym
      else vBH:=Format('%s%d',[Pym,Idx]);
      if FldValueExist('F_面料工序','拼音码',vBH)=False then begin
        Pym:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    if FldValueExist('F_面料工序','工序名称',sMC)=True then begin
      DSQL.Add('UPDATE F_面料工序 SET 拼音码=''#BH#'' ');
      DSQL.Add('WHERE 工序名称=''#MC#'' ');
    end else begin
      DSQL.Add('INSERT INTO F_面料工序 (工序编号,拼音码,工序名称) ');
      DSQL.Add('VALUES (''#BH#'',''#BH#'',''#MC#'')');
    end;
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',Pym,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=Pym;
end;

function GetMLYSBH(cdsWL:TDataSet;sFld:string):string; //获取颜色的编码,默认为拼音首字母
var
  sMC,sBH,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    sBH:='0';
    Result:=sBH;
    Exit;
  end;
  sBH:=GetFldValue('F_颜色','编码','颜色='+AddYH(sMC)+' AND 编码>SPACE(0)');
  if sBH='' then begin    //不存在编号
    sBH:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=sBH
      else vBH:=Format('%s%d',[sBH,Idx]);
      if FldValueExist('F_颜色','编码',vBH)=False then begin
        sBH:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    DSQL.Add('INSERT INTO F_颜色 (编码,颜色) ');
    DSQL.Add('VALUES (''#BH#'',''#MC#'')');
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',sBH,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=sBH;
end;

function GetMLCLBH(cdsWL:TDataSet;sFld:string):string; //获取处理的编码,默认为拼音首字母
var
  sMC,sBH,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    sBH:='0';
    Result:=sBH;
    Exit;
  end;
  sBH:=GetFldValue('F_处理','编码','处理='+AddYH(sMC)+' AND 编码>SPACE(0)');
  if sBH='' then begin    //不存在编号
    sBH:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=sBH
      else vBH:=Format('%s%d',[sBH,Idx]);
      if FldValueExist('F_处理','编码',vBH)=False then begin
        sBH:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    DSQL.Add('INSERT INTO F_处理 (编码,处理) ');
    DSQL.Add('VALUES (''#BH#'',''#MC#'')');
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',sBH,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=sBH;
end;

function GetMLHXBH(cdsWL:TDataSet;sFld:string):string; //获取花型的编码,从面料花型库中获取
var
  sBH:string;
begin
  sBH:=GetSS(cdsWL,sFld);
  if sBH='' then begin
    sBH:='0';
  end;
  Result:=sBH;
end;

function GetFLDLBH(cdsWL:TDataSet;sFld:string):string; //获取辅料大类的编码,默认为拼音首字母
var
  sMC,sBH,vBH:string;
  Idx:Integer;
begin
  sMC:=GetSS(cdsWL,sFld);
  if sMC='' then begin
    sBH:='NOFL';
    Result:=sBH;
    Exit;
  end;
  sBH:=GetFldValue('F_辅料大类','编码','辅料大类='+AddYH(sMC)+' AND 编码>SPACE(0)');
  if sBH='' then begin    //不存在编号
    sBH:=SearchPY(sMC);   //拼音首字母
    for Idx:=1 to 999 do begin
      if Idx=1 then vBH:=sBH
      else vBH:=Format('%s%d',[sBH,Idx]);
      if FldValueExist('F_辅料大类','编码',vBH)=False then begin
        sBH:=vBH;
        Break;
      end;
    end;
    DSQL.Clear;
    DSQL.Add('INSERT INTO F_辅料大类 (编码,辅料大类) ');
    DSQL.Add('VALUES (''#BH#'',''#MC#'')');
    DSQL.Text:=StringReplace(DSQL.Text,'#BH#',sBH,[rfReplaceAll]);
    DSQL.Text:=StringReplace(DSQL.Text,'#MC#',sMC,[rfReplaceAll]);
    RunSQL(DSQL);
  end;
  Result:=sBH;
end;


function GetWLMD5Code(cdsWL:TDataSet;Wllb:string='面料'):string;   //根据面料类型(物料类别)生产该物料的MD5码
var
  sTxt,sMD5:string;
begin
  if Wllb='' then Wllb:=GetSS(cdsWL,'物料类别');
  if Wllb='' then Wllb:='面料';
  sTxt:='';
  if Wllb='面料' then begin
    sTxt:=sTxt+GetSS(cdsWL,'物料名称')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'面料名称')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'克重')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'门幅')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'工序')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'颜色')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'花型编号')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'处理')+'|';
    sMD5:=GetMD5Code(sTxt);
  end else begin
    sTxt:=sTxt+GetSS(cdsWL,'物料名称')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'产品规格')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'颜色')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'外型尺寸')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'材质')+'|';
    sTxt:=sTxt+GetSS(cdsWL,'备注')+'|';
    sMD5:=GetMD5Code(sTxt);
  end;
  SampleData(cdsWL,'MD5',sMD5);
  Result:=sMD5;
end;

//========================================================================

function MakeWlBMforML(cdsWL:TDataSet): string;   //生成面料编码
var
  WlBM,Cond:string;
  MLBH,KZBH,MFBH,GXBH,YSBH,HXBH,CLBH:string;
begin
//  GetWLMD5Code(cdsWL,'面料');   //根据面料类型生产该类的MD5码
  MLBH:=GetMLMCBH(cdsWL,'面料名称');  //获取面料名称的编号
  KZBH:=GetMLKZBH(cdsWL,'克重');      //获取克重的编号
  MFBH:=GetMLMFBH(cdsWL,'门幅');      //获取门幅的编号
  GXBH:=GetMLGXBH(cdsWL,'工序');      //获取工序的编号
  YSBH:=GetMLYSBH(cdsWL,'颜色');      //获取颜色的编号
  HXBH:=GetMLHXBH(cdsWL,'花型编号');  //获取花型编号
  CLBH:=GetMLCLBH(cdsWL,'处理');      //获取处理的编号
  WlBM:=Format('%s-%s%s-%s-%s-%s-%s',[MLBH,KZBH,MFBH,GXBH,YSBH,HXBH,CLBH]);
  WlBM:=StringReplace(WlBM,'%','',[rfReplaceAll]);
  WlBM:=StringReplace(WlBM,'''','',[rfReplaceAll]);

  Cond:=Format('ID<>%d',[GetII(cdsWL,'ID')]);
  if FldValueExist('物料编码库','物料编码',WlBM,Cond)=True then begin
    WlBM:=GetNextMaxNo('物料编码库','物料编码',WlBM,2);
  end;

  Result:=WlBM;
end;

function MakeWlBMforFL(cdsWL:TDataSet): string;   //生成辅料编码
var
  WlBM:string;
  FLBH:string;
begin
//  GetWLMD5Code(cdsWL,'辅料');   //根据类型生产该类的MD5码
  FLBH:=GetFLDLBH(cdsWL,'辅料大类');  //获取辅料大类的编号
  if FLBH='' then FLBH:='NOFL';
  WlBM:=GetNextMaxNo('物料编码库','物料编码',FLBH,4);
  Result:=WlBM;
end;

end.
