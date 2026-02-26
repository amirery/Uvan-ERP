Unit uShippingRecord;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, ComCtrls, ToolWin, StdCtrls, cxCheckBox, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ADODB,
  RM_dset, RM_dbset, RM_class, cxButtonEdit, cxBlobEdit, Buttons,
  cxGridCustomPopupMenu, cxGridPopupMenu;

Type
  TFrmShippingRecord = Class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    tbtnFilter: TToolButton;
    ToolButton2: TToolButton;
    ImageList1: TImageList;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    Label1: TLabel;
    GridDBTV: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid: TcxGrid;
    ADODataSet: TADODataSet;
    tBtnSave: TToolButton;
    DataSource: TDataSource;
    GridDBTVDJRQ: TcxGridDBColumn;
    GridDBTVHTH: TcxGridDBColumn;
    GridDBTVFPHM: TcxGridDBColumn;
    GridDBTVGX: TcxGridDBColumn;
    GridDBTVSL: TcxGridDBColumn;
    GridDBTVSXS: TcxGridDBColumn;
    GridDBTVDZ: TcxGridDBColumn;
    GridDBTVPJXS: TcxGridDBColumn;
    GridDBTVTG: TcxGridDBColumn;
    GridDBTVCQ: TcxGridDBColumn;
    GridDBTVMDG: TcxGridDBColumn;
    GridDBTVBZ: TcxGridDBColumn;
    GridDBTVDBColumn1: TcxGridDBColumn;
    GridDBTVDBColumn2: TcxGridDBColumn;
    Label2: TLabel;
    tbtnPrint: TToolButton;
    RMReport1: TRMReport;
    RMDBDataSet: TRMDBDataSet;
    GridDBTVDBColumn3: TcxGridDBColumn;
    GridDBTVDBColumn4: TcxGridDBColumn;
    GridDBTVDBColumn5: TcxGridDBColumn;
    GridMenu1: TcxGridPopupMenu;
    Procedure ToolButton2Click(Sender: TObject);
    Procedure tbtnFilterClick(Sender: TObject);
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure ADODataSetAfterEdit(DataSet: TDataSet);
    Procedure ADODataSetNewRecord(DataSet: TDataSet);
    Procedure tBtnSaveClick(Sender: TObject);
    Procedure tbtnPrintClick(Sender: TObject);
    Procedure ADODataSetAfterOpen(DataSet: TDataSet);
    Procedure ADODataSetBeforeClose(DataSet: TDataSet);
    Procedure GridDBTVHTHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure ADODataSetAfterDelete(DataSet: TDataSet);
    Procedure GridDBTVCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      Var ADone: Boolean);
    Procedure FormShow(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Var
  FrmShippingRecord: TFrmShippingRecord;

Implementation

Uses Sv_Data, uGSSelectMasterDetail, MyPublic, Values;

{$R *.dfm}

Procedure TFrmShippingRecord.ToolButton2Click(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmShippingRecord.tbtnFilterClick(Sender: TObject);
Const
  Select = 'select * from 装运记录';
Var
  MSQL, SQLWHEREDate, s: String;
  w: Word;
Begin
  If (tBtnSave.Enabled) Then Begin
    w := Application.MessageBox('数据已改变,是否保存?', pchar(Caption), MB_YESNOCANCEL + MB_ICONINFORMATION);
    Case w Of
      IDYES: Begin
          Try
            tBtnSave.Click;
          Except
            Raise;
            Exit;
          End;
        End;
      IDCANCEL: Exit;
      IDNo: tBtnSave.Enabled := False;
    End;
  End;

  tBtnSave.Enabled := False;

  Try
    Screen.Cursor := 1000;

    SqlWhereDate := ' Where 登记日期 >=''' + DateTostr(cxDateEdit1.Date) + ''' and 登记日期 <=''' + DateTostr(cxDateEdit2.Date) + '''';
    s := '';
    MSQL := Select + SQLWhereDate + s;

    With ADODataSet Do Begin
      Close;
      CommandText := MSqL;
      Open;
    End;

  Finally
    Screen.Cursor := crDefault;
  End;

End;

Procedure TFrmShippingRecord.FormClose(Sender: TObject;
  Var Action: TCloseAction);
Begin
  If FormStyle = fsMDIChild Then
    Action := cafree;

End;

Procedure TFrmShippingRecord.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Var
  w: word;
Begin
  If (tBtnSave.Enabled) Then Begin
    w := Application.MessageBox('数据已改变,是否保存?', pchar(Caption), MB_ICONQUESTION + MB_YESNOCANCEL);
    Case w Of
      MrYes: Begin
          tBtnSave.Click;
        End;
      MrCanCel: CanClose := False;
    End;
  End
  Else
    CanClose := True;

End;

Procedure TFrmShippingRecord.ADODataSetAfterEdit(DataSet: TDataSet);
Begin
  tbtnsave.Enabled := true;
End;

Procedure TFrmShippingRecord.ADODataSetNewRecord(DataSet: TDataSet);
Begin
  tbtnsave.Enabled := true;
  SetNull(DataSet);
  DataSet.Edit;
  DataSet.FieldByName('登记日期').AsDateTime := Date;
End;

Procedure TFrmShippingRecord.tBtnSaveClick(Sender: TObject);
Begin
  Try
    With ADODataSet Do Begin
      If State In [dsInsert, dsEdit] Then Post;

      Connection.BeginTrans;
      UpdateBatch;
      Connection.CommitTrans;
      tBtnSave.Enabled := False;

    End;
  Except
    ADODataSet.Connection.RollbackTrans;
    Raise;
  End;

End;

Procedure TFrmShippingRecord.tbtnPrintClick(Sender: TObject);
Var
  RMFile: String;
Begin
  RMFile := ExtractFilePath(Application.ExeName) + 'Report\装运记录.rmf';
  RmReport1.LoadFromFile(RMFile);
  RmReport1.ShowReport;

End;

Procedure TFrmShippingRecord.ADODataSetAfterOpen(DataSet: TDataSet);
Begin
  tbtnprint.Enabled := true;
End;

Procedure TFrmShippingRecord.ADODataSetBeforeClose(DataSet: TDataSet);
Begin
  tbtnprint.Enabled := False;

End;

Procedure TFrmShippingRecord.GridDBTVHTHPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
Var
  TT: TStrings;
  RS: String;
  Data1, Data2: TAdoQuery;

  Procedure SRImportInfo(ATS: String);
  Var
    TS: TStrings;
    i: integer;
    HTH, CPBH: String;
    IsFirst: Boolean;
  Begin
    TS := TstringList.Create;
    Try
      TS.Text := ATS;
      HTH := TS[0];
      With Data1 Do Begin
        Close;
        Sql.Clear;
        Sql.Add('Select * from 外销合同 ');
        Sql.Add(' Where 合同号=''' + HTH + '''');
        Open;
      End;

      IsFirst := True;
      For i := 1 To TS.Count - 1 Do Begin
        CPBH := TS[i];
        With Data2 Do Begin
          Close;
          Sql.Clear;
          Sql.Add('Select * from 外销合同明细 ');
          Sql.Add(' Where 合同号=''' + HTH + '''');
          Sql.Add(' AND  产品编号=''' + CPBH + '''');
          Open;
        End;

        With AdoDataSet Do Begin
          If IsFirst Then
            Edit
          Else
            Append;

          Edit;
          FieldbyName('合同号').AsString := HTH;
          FieldByName('工型').AsString := Data2.fieldbyname('产品编号').AsString;
          FieldByName('数量').AsInteger := Data2.fieldbyname('产品数量').AsInteger;
          FieldByName('实箱数').AsInteger := Data2.fieldbyname('包装件数').AsInteger;
          FieldByName('船期').Asstring := Data1.fieldbyname('装船时间').Asstring;
          FieldByName('目的港').AsString := Data1.fieldbyname('目的港口').AsString;
          Post;
          IsFirst := False;
        End;
      End;
    Finally
      Ts.Free;
    End;

  End;

Begin
  TT := TStringList.Create;
  Data1 := TAdoQuery.Create(Self);
  Data1.Connection := SvData.AdoC;
  Data2 := TAdoQuery.Create(Self);
  Data2.Connection := SvData.AdoC;
  Try
    RS := Z_GSMasterDetail(SvData.AdoC, '外销合同', '外销合同明细', '*', '*',
      '合同号', '产品编号', '');

    If (RS = '') Then exit;
    TT.Text := RS;
    If TT.Count = 0 Then exit;
    //导入合同内容
    //导入合同产品内容
    SRImportInfo(TT.Text);
  Finally
    TT.free;
    Data1.Free;
    Data2.Free;
  End;
End;

Procedure TFrmShippingRecord.ADODataSetAfterDelete(DataSet: TDataSet);
Begin
  tbtnsave.Enabled := true;

End;

Procedure TFrmShippingRecord.GridDBTVCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; Var ADone: Boolean);
Var
  i, Idx: Integer;
  v: Double;
Begin
  Idx := -1;
  For i := 0 To GridDBTV.ColumnCount - 1 Do Begin
    If GridDBTV.Columns[i].DataBinding.FieldName = '短溢装' Then Begin
      Idx := i;
      Break;
    End;
  End;
  If AViewInfo.Item.Index = Idx Then Begin
    Try
      If AViewInfo.Value = Null Then
        V := 0
      Else
        v := VarAsType(AViewInfo.Value, VarDouble);
      If V > 0 Then Begin
        ACanvas.Brush.Color := ClBlue;
        ACanvas.Font.Color := ClWhite;
      End
      Else Begin
        If V < 0 Then Begin
          ACanvas.Brush.Color := ClRed;
          ACanvas.Font.Color := ClWhite;
        End;
      End;
    Except
    End;
  End;
End;

Procedure TFrmShippingRecord.FormShow(Sender: TObject);
Begin
  GridDBTV.CustRestoreFromIni();
  cxDateEdit1.Date:=GoMonth(Date,BackMons);
  CxDateEdit2.Date := Date;
  tbtnFilter.Click;
End;

Procedure TFrmShippingRecord.FormDestroy(Sender: TObject);
Begin
  GridDBTV.CustSaveToIni();
End;

End.

