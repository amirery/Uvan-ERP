//表格格式保存的相关单元

unit Grid_Style;

interface

Uses Classes, SysUtils, Messages, Forms, DB, ADODB, cxClasses, cxGridTableView, cxGridDBTableView,
     cxGridBandedTableView, cxGridDBBandedTableView;


procedure LoadGridStyle(FrmClassName,ViewName:string;View:TcxGridTableView;ForceShowFld:string=''); overload;  //保存表格格式
procedure LoadGridStyle(View:TcxGridTableView;sKey:string=''); overload;  //引入表格格式
procedure SaveGridStyle(FrmClassName,ViewName:string;View:TcxGridTableView); overload;  //保存表格格式
procedure SaveGridStyle(View:TcxGridTableView;sKey:string=''); overload;   //保存表格格式
procedure ClearGridStyle(FrmClassName,ViewName:string;View:TcxGridTableView); overload;  //清除表格格式
procedure ClearGridStyle(View:TcxGridTableView); overload;  //清除表格格式
procedure CreateGridStyle(View:TcxGridTableView); overload; //根据数据重建表格格式

implementation

//TcxCustomGridTableView
uses
  Sv_Data, MyPublic, Values;

procedure LoadGridStyle(FrmClassName,ViewName:string;View:TcxGridTableView;ForceShowFld:string=''); overload;  //保存表格格式
var
  Dt:TDataSet;
  Qry:TADOQuery;
  FldName,ColCaption:string;
  Idx, ColIndex,ColWidth,BandIndex:Integer;
  ColVisible:Boolean;
  Cloumn:TcxGridDBColumn;
  Cloumn2:TcxGridDBBandedColumn;
begin
  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From S_表格格式 ';
  Qry.SQL.Add('Where 1=1 ');
  Qry.SQL.Add('  and FrmClassName='+addYH(FrmClassName));
  Qry.SQL.Add('  and ViewName='+addYH(ViewName));
  Qry.SQL.Add('Order By ColIndex ');
  try
    Qry.Open;
    if Qry.RecordCount>0 then begin
      //先删除表格中无效的列
      if View is TcxGridDBTableView then begin
        With View as TcxGridDBTableView do begin
          Dt := DataController.DataSet;
          for Idx := ColumnCount -1 downto 0 do begin
            Columns[Idx].Visible := False;
          end;
        end;
      end else begin
        With View as TcxGridDBBandedTableView do begin
          Dt := DataController.DataSet;
          for Idx := ColumnCount -1 downto 0 do begin
            Columns[Idx].Visible := False;
          end;
        end;
      end;
    end;
    if (ForceShowFld>'') and Assigned(Dt) and Dt.Active then begin    //强制加入强制显示字段
      SetStrToList(ForceShowFld,DSQL,',');
      for Idx := 0 to DSQL.Count - 1 do Begin
        FldName := DSQL[Idx];
        if (FldName<>'') and (Dt.FindField(FldName)<>nil) then begin
          if Qry.Locate('FldName',FldName,[])=False then Begin
            Qry.Append;
            SampleData(Qry,'FrmClassName',FrmClassName);
            SampleData(Qry,'ViewName',ViewName);
            SampleData(Qry,'FldName',FldName);
            SampleData(Qry,'ColCaption',FldName);
            SampleData(Qry,'ColIndex',Idx+2);
            SampleData(Qry,'ColWidth',80);
            SampleData(Qry,'ColVisible',True);
            SampleData(Qry,'BandIndex',1);
            if Qry.State in [dsInsert,dsEdit] then Qry.Post;
          End else begin
            SampleData(Qry,'ColVisible',True);
            if Qry.State in [dsInsert,dsEdit] then Qry.Post;
          end;
        end;
      End;
    end;

    Qry.First;
    while Not Qry.Eof Do begin
      FldName := Trim(Qry.FieldByName('FldName').AsString);
      ColCaption := Trim(Qry.FieldByName('ColCaption').AsString);
      if SameText(FldName,'部门名称') then ColCaption:='制单部门';
      if SameText(FldName,'业务员名称') then ColCaption:='制单人员';
      
      ColIndex := Qry.FieldByName('ColIndex').AsInteger;
      ColWidth := Qry.FieldByName('ColWidth').AsInteger;
      ColVisible := Qry.FieldByName('ColVisible').AsBoolean;
      BandIndex := Qry.FieldByName('BandIndex').AsInteger;
      if Assigned(Dt) and (Dt.Active) then begin
        if Assigned(Dt.FindField(FldName))=False then begin  //如果数据集中不存在该列,直接跳过
          Qry.Next;
          Continue;
        end;
      end;
      if MyPos(FldName,ForceShowFld,',')>0 then begin
        ColVisible := True;
        ColIndex:=2;
      end;
      if View is TcxGridDBTableView then begin
        Cloumn := (View as TcxGridDBTableView).GetColumnByFieldName(FldName);
        if Assigned(Cloumn)=False then begin
          Cloumn := (View as TcxGridDBTableView).CreateColumn;
          Cloumn.DataBinding.FieldName := FldName;
          Cloumn.HeaderAlignmentHorz := taCenter;
          Cloumn.HeaderAlignmentVert := vaCenter;
          Cloumn.Caption := FldName;
        end;
        Cloumn.Index := ColIndex;
        if ColCaption<>'' then Cloumn.Caption := ColCaption;
        if ColWidth>0 then Cloumn.Width := ColWidth;
        Cloumn.Visible := ColVisible;
      end else
      if View is TcxGridDBBandedTableView then begin
        Cloumn2 := (View as TcxGridDBBandedTableView).GetColumnByFieldName(FldName);
        if Assigned(Cloumn2)=False then begin
          Cloumn2 := (View as TcxGridDBBandedTableView).CreateColumn;
          Cloumn2.DataBinding.FieldName := FldName;
          Cloumn2.HeaderAlignmentHorz := taCenter;
          Cloumn2.HeaderAlignmentVert := vaCenter;
          Cloumn2.Caption := FldName;
        end;
        Cloumn2.Position.BandIndex := BandIndex ;
        Cloumn2.Index := ColIndex;
        if ColCaption<>'' then Cloumn2.Caption := ColCaption;
        if ColWidth>0 then Cloumn2.Width := ColWidth;
        Cloumn2.Visible := ColVisible;
      end;
      Qry.Next;
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure LoadGridStyle(View:TcxGridTableView;sKey:string='');   //引入表格格式
var
  aOwner:TComponent;
  FrmClassName,ViewName:string;
begin
  if Assigned(View)=False then Exit;
  FrmClassName := '';
  aOwner := View.Owner ;
  while Assigned(aOwner) do begin
    if aOwner is TForm then begin
      FrmClassName := (aOwner as TForm).ClassName;
      Break;
    end else begin
      aOwner := aOwner.Owner;
    end;
  end;
  if FrmClassName='' then begin
    raise Exception.Create('不能访问表空的窗体类!');
  end;
  ViewName := View.Name;
  if sKey<>'' then ViewName := ViewName +'-'+ sKey;
  LoadGridStyle(FrmClassName,ViewName, View);   //载入表格格式
end;

procedure SaveGridStyle(FrmClassName,ViewName:string;View:TcxGridTableView);   //保存表格格式
var
  Qry:TADOQuery;
  Idx,BandIndex:Integer;
  sFld:string;
  FldLst:TStrings;
begin
  FldLst := TStringList.Create;
  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Select * From S_表格格式 ';
  Qry.SQL.Add('Where 1=1 ');
  Qry.SQL.Add('  and FrmClassName='+addYH(FrmClassName));
  Qry.SQL.Add('  and ViewName='+addYH(ViewName));
  Qry.SQL.Add('Order By ColIndex ');
  try
    Qry.Open;
    Qry.First;
    While not Qry.Eof do Qry.Delete;
    for Idx:=0 to View.ColumnCount-1 do begin
      BandIndex := 0 ;
      if View is TcxGridDBTableView then begin
        sFld := (View as TcxGridDBTableView).Columns[Idx].DataBinding.FieldName ;
      end else
      if View is TcxGridDBBandedTableView then begin
        sFld := (View as TcxGridDBBandedTableView).Columns[Idx].DataBinding.FieldName ;
        BandIndex := (View as TcxGridDBBandedTableView).Columns[Idx].Position.BandIndex;
      end else begin
        MessageError('不支持的表格类型');
        Break;
      end;
      if FldLst.IndexOf(sFld)<>-1 then Continue;
      FldLst.Add(sFld);
      Qry.Append;
      SampleData(Qry,'FrmClassName',FrmClassName);
      SampleData(Qry,'ViewName',ViewName);
      SampleData(Qry,'FldName',sFld);
      SampleData(Qry,'ColIndex',Idx);
      SampleData(Qry,'ColCaption',View.Columns[Idx].Caption);
      SampleData(Qry,'ColVisible',View.Columns[Idx].Visible);
      SampleData(Qry,'ColWidth',View.Columns[Idx].Width);
      SampleData(Qry,'BandIndex',BandIndex);
      Qry.CheckBrowseMode;
    end;
    Qry.Close;
  finally
    FldLst.Free;
    Qry.Free;
  end;
end;

procedure SaveGridStyle(View:TcxGridTableView;sKey:string='');   //保存表格格式
var
  aOwner:TComponent;
  FrmClassName,ViewName:string;
begin
  if Assigned(View)=False then Exit;
  FrmClassName := '';
  aOwner := View.Owner ;
  while Assigned(aOwner) do begin
    if aOwner is TForm then begin
      FrmClassName := (aOwner as TForm).ClassName;
      Break;
    end else begin
      aOwner := aOwner.Owner;
    end;
  end;
  if FrmClassName='' then begin
    raise Exception.Create('不能访问表空的窗体类!');
  end;
  ViewName := View.Name;
  if sKey<>'' then ViewName := ViewName +'-'+ sKey;

  SaveGridStyle(FrmClassName,ViewName, View);   //保存表格格式
end;

procedure ClearGridStyle(FrmClassName,ViewName:string;View:TcxGridTableView);  //清除表格格式
var
  Qry:TADOQuery;
begin
  Qry := TADOQuery.Create(nil);
  Qry.Connection := SvData.ADOC;
  Qry.SQL.Text := 'Delete From S_表格格式 ';
  Qry.SQL.Add('Where 1=1 ');
  Qry.SQL.Add('  and FrmClassName='+addYH(FrmClassName));
  Qry.SQL.Add('  and ViewName='+addYH(ViewName));
  try
    Qry.ExecSQL;
    if Assigned(View) then View.ClearItems;
    MessageInformation('清除表格格式成功.');
  finally
    Qry.Free;
  end;
end;

procedure ClearGridStyle(View:TcxGridTableView);  //清除表格格式
var
  aOwner:TComponent;
  FrmClassName,ViewName:string;
begin
  if Assigned(View)=False then Exit;
  FrmClassName := '';
  aOwner := View.Owner ;
  while Assigned(aOwner) do begin
    if aOwner is TForm then begin
      FrmClassName := (aOwner as TForm).ClassName;
      Break;
    end else begin
      aOwner := aOwner.Owner;
    end;
  end;
  if FrmClassName='' then begin
    raise Exception.Create('不能访问表空的窗体类!');
  end;
  ViewName := View.Name;
  ClearGridStyle(FrmClassName,ViewName, View);   //清除表格格式
end;

procedure CreateGridStyle(View:TcxGridTableView);  //根据数据重建表格格式
var
  Dset:TDataSet;
  Idx:Integer;
  Fld:String;
  Cln:TcxGridDBColumn;
  Cln2:TcxGridDBBandedColumn;
  ViewA:TcxGridDBTableView;
  ViewB:TcxGridDBBandedTableView;
begin
  if View is TcxGridDBTableView then begin
    Dset := (View as TcxGridDBTableView).DataController.DataSet;
  end else
  if View is TcxGridDBBandedTableView then begin
    Dset := (View as TcxGridDBBandedTableView).DataController.DataSet;
  end;
  if Assigned(Dset)=False then Exit;
  if Dset.Active=False then Exit;

  View.BeginUpdate;
  try
    if View is TcxGridDBTableView then begin
      ViewA := (View as TcxGridDBTableView);
      //先删除无效的列
      for Idx := ViewA.ColumnCount -1 downto 0 do begin
        Fld := ViewA.Columns[Idx].DataBinding.FieldName ;
        if Assigned(Dset.FindField(Fld))=False then begin
          ViewA.Columns[Idx].Free;
        end;
      end;
      //再增加没有的列
      for Idx := 0 to Dset.FieldCount - 1 do begin
        Fld := Dset.Fields[Idx].FieldName;
        if SameText(Fld,'ID') then Continue;
        if Assigned(ViewA.GetColumnByFieldName(Fld))=False then begin //如果没有发现字段列
          Cln := ViewA.CreateColumn;
          Cln.DataBinding.FieldName := Fld;
          Cln.Caption := Fld;
          Cln.HeaderAlignmentHorz := taCenter;
          Cln.HeaderAlignmentVert := vaCenter;
          Cln.Width := 80 ;
          Cln.Visible := True;
        end;
      end;
    end else
    if View is TcxGridDBBandedTableView then begin
      ViewB := (View as TcxGridDBBandedTableView);
      //先删除无效的列
      for Idx := ViewB.ColumnCount -1 downto 0 do begin
        Fld := ViewB.Columns[Idx].DataBinding.FieldName ;
        if Assigned(Dset.FindField(Fld))=False then begin
          ViewB.Columns[Idx].Free;
        end;
      end;
      //再增加没有的列
      for Idx := 0 to Dset.FieldCount - 1 do begin
        Fld := Dset.Fields[Idx].FieldName;
        if SameText(Fld,'ID') then Continue;
        if Assigned(ViewB.GetColumnByFieldName(Fld))=False then begin //如果没有发现字段列
          Cln2 := ViewB.CreateColumn;
          Cln2.DataBinding.FieldName := Fld;
          Cln2.Caption := Fld;
          Cln2.HeaderAlignmentHorz := taCenter;
          Cln2.HeaderAlignmentVert := vaCenter;
          Cln2.Width := 80 ;
          Cln2.Visible := True;
        end;
      end;
    end;
  finally
    View.EndUpdate;
  end;
end;

end.
