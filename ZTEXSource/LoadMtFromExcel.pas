unit LoadMtFromExcel;

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls, Forms, ExtCtrls,
  Dialogs, IniFiles, ShellApi, StdCtrls, Registry, WinSock, Db, AdoDb, Clipbrd, jpeg,
  StrUtils, DateUtils, Xc12Utils5, XLSSheetData5, XLSReadWriteII5, AutoPnl,XLSDrawing5;

Var
  MtFldList: TStrings;  //字段列表
  MtCapList: TStrings;  //字段标题列表

  XLSmt: TXLSReadWriteII5;
  MtHeadRow: Integer = 0;   //默认标题行位于工作表的第1行
  MtMCcol: Integer = -1;     //物料名称名称所对应的列


procedure LoadMaterialFromExcel(sFile:string;sLx:string='';MsgPnl:TAutoPanel=nil);   //从Excel中导入物料编码数据和BOM表数据

implementation

uses Sv_Data,MyPublic,Values,Material_Code;

procedure GetMtHeadRow;  //根据标题数据的特征，获取标题行的位置
var
  Row,Col:Integer;
  sTxt:string;
begin
  MtHeadRow:=-1;
  for Row := 0 to XLSmt[0].LastRow do begin
    for Col := 0 to XLSmt[0].LastCol do begin
      sTxt:=Trim(XLSmt[0].AsString[Col, Row]);
      sTxt:=StringReplace(sTxt,'*','',[rfReplaceAll]);
      if SameText('物料名称',sTxt)=True then begin
        MtHeadRow:=Row;
        MtMCcol:=Col;
        Break;
      end;
    end;
    if MtHeadRow<>-1 then Break;
  end;
  if MtHeadRow=-1 then begin
    MessageError('Excel内容格式错误，未发现"物料名称"列,无法定位标题行！');
  end;
  MtFldList.Clear;
  for Col := 0 to XLSmt[0].LastCol do begin
    sTxt:=Trim(XLSmt[0].AsString[Col, MtHeadRow]);
    sTxt:=StringReplace(sTxt,'*','',[rfReplaceAll]);
    MtFldList.Add(sTxt);
  end;
end;

procedure LoadMaterialFromExcel(sFile:string;sLx:string='';MsgPnl:TAutoPanel=nil);   //从Excel中导入物料编码数据和BOM表数据
var
  Row,Col,RCnt,vLastRow:Integer;
  sTxt,sFld,sLB,stName,MD5,MTuuid,WlBM,Skus,Sku:string;
  TFld:TField;
  StartTick:Cardinal;
  UsedTick:Double;
  LoadMx,QSave,QBom:TADOQuery;
  Idx,WlCnt,BmCnt:Integer;
  MisSKU,sErrFld:string;

  procedure ShowMsg(sInfo:string);
  begin
    if Assigned(MsgPnl) then begin
      MsgPnl.ShowPnlCenter(sInfo);
      MsgPnl.Update;
    end;
  end;
begin
  if sFile='' then Exit;
  if FileExists(sFile)=False then Exit;
  StartTick:=GetTickCount;
  If Assigned(XLSmt) = False Then Begin
    XLSmt := TXLSReadWriteII5.Create(Application);
  End;
  ShowMsg('正在导入数据,请稍候...');
  LoadMx:=CreateAdoQ(ltBatchOptimistic);         //本数据集不保存
  QSave:=CreateAdoQ(ltOptimistic);  //本数据集用于保存
  QBom:=CreateAdoQ(ltOptimistic);
  try
    LoadMx.SQL.Text:='SELECT * FROM 物料编码库 WHERE ID=0';
    LoadMx.Open;
    XLSmt.Filename := sFile;
    XLSmt.Read;
    XLSmt.CalcDimensions;    //先应用一下计算公式
    GetMtHeadRow;  //根据标题数据的特征，获取标题行的位置
    if MtHeadRow=-1 then Exit;
    
    RCnt:=0;  //行计数
    stName:=XLSmt[0].Name;
    vLastRow:= XLSmt[0].LastRow;
    WlCnt:=0;  BmCnt:=0;
    for Row := MtHeadRow+1 to vLastRow do begin
      ShowMsg(Format('正在导入Sheet"%s"的第 %d 行数据,请稍候...',[stName,Row+1]));

      if MtMCcol<>-1 then begin
        sTxt:=Trim(XLSmt[0].AsString[MtMCcol, Row]); //获取物料名称列的文本
        if sTxt='' then begin
          ShowMsg(Format('第 %d 行产品名称为空白,数据将忽略!',[Row+1]));
          Continue;     //空产品名称的行忽略
        end;
      end;

      LoadMx.Append;
      for Col := 0 to XLSmt[0].LastCol do begin
        sTxt:=Trim(XLSmt[0].AsString[Col, Row]);
        if Col>=MtFldList.Count then Break;  //内容超出标题行列的范围
        sFld:=Trim(MtFldList.Strings[Col]);
        if sFld='' then Continue;
        TFld:=LoadMx.FindField(sFld);
        if TFld=nil then begin
          if (MyPos(sFld,sErrFld,',')=0) and (sFld>'') then begin
            sErrFld:=sErrFld+','+sFld;
            MessageConfirmation(Format('温馨提示:列"%s"未匹配到数据字段，请检查!',[sFld]));
          end;
          Continue;
        end;
        case TFld.DataType of
          ftFloat,ftCurrency,ftBCD:
            begin
              SampleData(LoadMx,sFld,StrToFloatDef(sTxt,0));
            end;
          else begin
            SampleData(LoadMx,sFld,sTxt);
          end;
        end;
      end;
      if LoadMx.State in [dsInsert,dsEdit] then LoadMx.Post;
      Inc(RCnt);
    end;

    //以上的数据已经导入到临时表中了,然后处理数据
    ShowMsg('正在存储物信息和BOM表信息......');
    MisSKU:='';
    LoadMx.First;
    while not LoadMx.Eof do begin
      sLB:=GetSS(LoadMx,'物料类别');
      if sLB='' then sLB:=sLx;
      sTxt:=GetSS(LoadMx,'颜色');
      if (sTxt='藏青色') OR (sTxt='炭灰色') then begin
        ShowMsg(sTxt);
      end;

      MD5:=GetWLMD5Code(LoadMx,sLB);   //根据面料类型(物料类别)生产该物料的MD5码
      MTuuid:=GetFldValue('物料编码库','MTuuid','MD5='+addYH(MD5));
      if MTuuid='' then begin
        MTuuid:=GetUUID;   //生成新的
        Inc(WlCnt);
      end;
      IF QSave.Active then QSave.Close;
      QSave.SQL.Text:='SELECT * FROM 物料编码库 WHERE MTuuid='+addYH(MTuuid);
      QSave.Open;
      if QSave.RecordCount=0 then begin
        QSave.Append;
        SampleData(QSave,'新建人',PUserName);
        SampleData(QSave,'新建日期',Now,True);
      end else begin
        SampleData(QSave,'更新人',PUserName);
        SampleData(QSave,'更新日期',Now,True);
      end;
      CopyRecord(LoadMx,QSave,'MTuuid,ID,新建人,新建日期,更新人,更新日期');
      if sLB='面料' then begin
        WlBM:=MakeWlBMforML(QSave);  //生成面料编码
      end else begin
        WlBM:=MakeWlBMforFL(QSave);  //生成辅料编码
      end;
      ShowMsg(Format('正在写入,请稍候...[%s]',[WlBM]));
      SampleData(QSave,'MTuuid',MTuuid);
      SampleData(QSave,'物料编码',WlBM);
      SampleData(QSave,'物料类别',sLB);
      if sLB='面料' then begin
        if GetSS(QSave,'产品规格')='' then begin
          SampleData(QSave,'产品规格',QSave,'克重');
        end;
      end;
      if QSave.State in [dsInsert,dsEdit] then QSave.Post;

      Skus:=GetSS(LoadMx,'SKU');
      Skus:=StringReplace(Skus,'\','/',[rfReplaceAll]);
      if Skus>'' then begin
        FList.Clear;
        SetStrToList(Skus,FList,'/');
        for Idx:=0 to FList.Count-1 do begin
          Sku:=FList.Strings[Idx];
          if Sku='' then Continue;
          ShowMsg(Format('正在处理SKU+BOM...[%s]',[Sku]));
          if FldValueExist('产品表','产品编号',Sku)=False then begin
            if Pos('/'+SKU+'/','/'+MisSKU+'/')=0 then begin
              if MisSKU>'' then MisSKU:=MisSKU+'/';
              MisSKU:=MisSKU+Sku;
            end;
          end;
          if QBom.Active then QBom.Close;
          QBom.SQL.Text:='SELECT * FROM BOM清单 WHERE SKU='+addYH(Sku)+' AND MTuuid='+addYH(MTuuid);
          QBom.Open;
          if QBom.RecordCount=0 then begin
            Inc(BmCnt);
            QBom.Append;
          end;
          CopyRecord(QSave,QBom,'ID,SKU');
          SampleData(QBom,'SKU',Sku);
          SampleData(QBom,'MTuuid',MTuuid);
          try
            if QBom.State in [dsInsert,dsEdit] then QBom.Post;
          except on E: Exception do
            begin
              CopyTo('SKU:'+Sku+' MTuuid:'+MTuuid);
              MessageError(E.Message);
            end;
          end;
        end;
      end;
      LoadMx.Next;
    end;
    LoadMx.Close;
    QSave.Close;
    QBom.Close;
  finally
    LoadMx.Free;;
    QSave.Free;
    QBom.Free;
  end;
  UsedTick:=(GetTickCount-StartTick)/1000;

  if Assigned(MsgPnl) and (RCnt>1) and (MtHeadRow>=0) then
     MsgPnl.ShowPnlCenter(Format('恭喜,《%s》共导入了 %d 行数据 %d个新物料 %d行新BOM记录！耗时 %.3f秒',[stName,RCnt,WLcnt,BMCnt,UsedTick]));
  if Assigned(MsgPnl) then MsgPnl.HidePnl(5000);  //2秒后关闭

  if MisSKU>'' then begin
    MessageError('以下SKU没有在商品资料库中注册:'+#13+MisSKU);
  end;
  if Assigned(MsgPnl) then MsgPnl.HidePnl();
end;

Initialization
  MtFldList := TStringList.Create;  //字段列表
  MtCapList := TStringList.Create;  //字段标题列表

Finalization
  If Assigned(MtFldList) Then MtFldList.Free;
  If Assigned(MtCapList) Then MtCapList.Free;

end.
