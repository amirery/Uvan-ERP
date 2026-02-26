Unit uExportProductSelect;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Buttons, StdCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ExtCtrls, ADODB, uSelectProduct, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDataStorage, cxButtonEdit;

Type
  TFrmExportProductSelect = Class(TForm)
    Panel3: TPanel;
    Splitter2: TSplitter;
    cxGridMaster: TcxGrid;
    TVMaster: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel2: TPanel;
    btnAppend: TButton;
    btnMoveRightAll: TButton;
    btnMoveLeft: TButton;
    btnMoveLeftAll: TButton;
    cxGridProduct: TcxGrid;
    TVSelectProduct: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDetail: TcxGrid;
    TVDetail: TcxGridDBTableView;
    cxGridDetailLevel3: TcxGridLevel;
    adqMaster: TADOQuery;
    adqDetail: TADOQuery;
    adqExProduct: TADOQuery;
    dsMaster: TDataSource;
    dsDetail: TDataSource;
    dsExProduct: TDataSource;
    TVMasterRKDH: TcxGridDBColumn;
    TVMasterRKRQ: TcxGridDBColumn;
    TVMasterFPH: TcxGridDBColumn;
    TVMasterNXHTH: TcxGridDBColumn;
    TVDetailCPBH: TcxGridDBColumn;
    TVDetailCPMC: TcxGridDBColumn;
    TVDetailSL: TcxGridDBColumn;
    TVDetailJS: TcxGridDBColumn;
    TVDetailBZ: TcxGridDBColumn;
    TVDetailDJMZ: TcxGridDBColumn;
    TVDetailMZ: TcxGridDBColumn;
    TVDetailDJJZ: TcxGridDBColumn;
    TVDetailJZ: TcxGridDBColumn;
    TVDetailNXHTH: TcxGridDBColumn;
    TVSelectProductCPBH: TcxGridDBColumn;
    TVSelectProductCPMC: TcxGridDBColumn;
    TVSelectProductSL: TcxGridDBColumn;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    Procedure btnMoveRightAllClick(Sender: TObject);
    Procedure btnMoveLeftClick(Sender: TObject);
    Procedure btnMoveLeftAllClick(Sender: TObject);
    Procedure FormCreate(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure adqMasterAfterScroll(DataSet: TDataSet);
    Procedure btnAppendClick(Sender: TObject);
    Procedure TVSelectProductCPBHPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure FormShow(Sender: TObject);
    Procedure TVSelectProductSLPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    Procedure TVSelectProductCPMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  Private
    { Private declarations }
  Public
    { Public declarations }
  End;

Procedure SelectBillProduct(Var DataSet: TAdoQuery; AOwner: TComponent = Nil; Number: String = '');

Var
  FrmExportProductSelect: TFrmExportProductSelect;

Implementation

Uses Sv_Data , MyPublic;

{$R *.dfm}

Procedure SelectBillProduct(Var DataSet: TAdoQuery; AOwner: TComponent = Nil; Number: String = '');
Var
  NewForm: TFrmExportProductSelect;
  i: integer;
  sqlstr: String;
Begin
  NewForm := TFrmExportProductSelect.Create(AOwner);
  Try
    With NewForm Do
    Begin
      // adqMaster.Close;
      // sqlstr:='Select 入库单号,入库日期,发票号,内销合同号 from 入库单 order by 入库单号 ';
      // AdqMaster.SQL.Text:=sqlstr;
     //  adqMaster.Open;
      If ShowModal = mrOK Then
      Begin
        DataSet.First;
        While Not DataSet.Eof Do
          DataSet.Delete;

        If adqExproduct.IsEmpty Then
          exit;
        adqExProduct.First;
        While Not adqExproduct.Eof Do
        Begin
          DataSet.Append;
          DataSet.FieldByName('产品编号').AsString := trim(adqExproduct.FieldByName('产品编号').AsString);
          DataSet.FieldByName('产品名称').AsString := trim(adqExproduct.FieldByName('产品名称').AsString);
          DataSet.FieldByName('数量').AsString := trim(adqExproduct.FieldByName('数量').AsString);
          DataSet.Post;
          adqExproduct.Next;
        End;
      End;
    End;
  Finally
    NewForm.Free;
  End;
End;

Procedure TFrmExportProductSelect.btnMoveRightAllClick(Sender: TObject);
Var
  i: integer;
  CurBH: String;
Begin
  Exit;
  If adqDetail.Active = False Then
    exit;
  If adqDetail.IsEmpty Then
    exit;
  If adqExProduct.Active = False Then
    exit;

  adqDetail.First;
  While Not adqDetail.Eof Do
  Begin
    CurBH := trim(adqDetail.FieldByName('产品编号').AsString);
    If Not adqExProduct.Locate('产品编号', CurBH, []) Then
    Begin
      adqExProduct.Append;
      adqExProduct.FieldByName('产品编号').AsString := AdqDetail.FieldByName('产品编号').AsString;
      adqExProduct.FieldByName('产品名称').AsString := AdqDetail.FieldByName('产品名称').AsString;
      adqExProduct.Post;
    End;
    adqDetail.Next;
  End;

End;

Procedure TFrmExportProductSelect.btnMoveLeftClick(Sender: TObject);
Begin
  If adqExProduct.Active = False Then
    exit;
  If adqExProduct.eof Then
    adqExProduct.Last;
  If adqExProduct.IsEmpty Then
    exit;
  adqExProduct.Delete;
End;

Procedure TFrmExportProductSelect.btnMoveLeftAllClick(Sender: TObject);
Begin
  Exit;
  With adqExProduct Do
  Begin
    If Active = False Then
      exit;
    DisableControls;
    First;
    While Not eof Do
      Delete;
    EnableControls;
  End;
End;

Procedure TFrmExportProductSelect.FormCreate(Sender: TObject);
Begin
  adqDetail.Prepared := true;
  adqExProduct.Open;
End;

Procedure TFrmExportProductSelect.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Begin
  adqDetail.Prepared := false;
End;

Procedure TFrmExportProductSelect.adqMasterAfterScroll(DataSet: TDataSet);
Begin
  adqDetail.Close;
  adqDetail.Parameters.ParamByName('RKD').Value := trim(DataSet.fieldbyname('入库单号').AsString);
  adqDetail.Open;
End;

Procedure TFrmExportProductSelect.btnAppendClick(Sender: TObject);
Var
  i: integer;
  CurBH: String;
Begin
  adqExProduct.Append;

  exit;
  If adqDetail.Active = False Then
    exit;
  If adqDetail.IsEmpty Then
    exit;
  If adqExProduct.Active = False Then
    exit;

  CurBH := trim(adqDetail.FieldByName('产品编号').AsString);
  With adqExProduct Do
  Begin
    If Locate('产品编号', CurBH, []) Then
      exit;
    Append;
    FieldByName('产品编号').AsString := trim(adqDetail.FieldByName('产品编号').AsString);
    FieldByName('产品名称').AsString := trim(adqDetail.FieldByName('产品名称').AsString);
    Post;
  End;
End;

Procedure TFrmExportProductSelect.TVSelectProductCPBHPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
Var
  TT: TStrings;
  SQLlike, FLDNAME: String;
  DataSet: TDataSet;
  Flag: Boolean;
  FldType: TFieldType;
  i: integer;
  adqTemp: TadoQuery;
Begin
  TT := ShowSelProduct(Self);
  If Assigned(TT) Then
  Begin
    If TT.Count > 0 Then
    Begin
      SQLlike := ZConvertSQLFmt(TT);

      adqTemp := TadoQuery.Create(Self);
      With adqTemp Do
      Begin
        Connection := SvData.AdoC;
        Close;
        Sql.Clear;
        Sql.Add(' Select * from ProductTable ');
        Sql.Add(' Where 产品编号 in ' + SQLlike);
        Sql.Add('  order by 产品名称,产品编号 ');
        Open;
        Flag := True;
        DataSet := TVSelectProduct.DataController.DataSet;
        While Not eof Do
        Begin
          If Flag Then
            DataSet.Edit
          Else
            DataSet.Append;

          For i := 0 To FieldCount - 1 Do
          Begin
            FLDNAME := fields[i].FullName;
            If (DataSet.FindField(FldName) <> Nil) Then
            Begin
              FldType := DataSet.FieldByName(FldName).DataType;
              If (FldType In [ftString, ftSmallint, ftInteger, ftWord,
                ftBoolean, ftFloat, ftCurrency, ftDate, ftTime, ftDateTime,
                  ftBytes, ftMemo, ftFmtMemo, ftWideString, ftFixedChar, ftLargeint]) Then
                //                    ftParadoxOle, ftDBaseOle, ftTypedBinary, ftCursor, ftBCD,
                //  ftADT, ftArray, ftReference, ftDataSet, ftOraBlob, ftOraClob,
                //   ftGraphic,ftBlob,ftAutoInc,ftVarBytes,ftUnknown,ftVariant, ftInterface, ftIDispatch, ftGuid, ftTimeStamp, ftFMTBcd)
                If Flag Then
                Begin //编辑的时候
                  If DataSet.FieldByName(FldName).IsNull Then
                    DataSet.FieldByName(FldName).Value := FieldByName(FldName).Value;
                End
                Else //新增的时候
                  DataSet.FieldByName(FldName).Value := FieldByName(FldName).Value;
            End;
          End;
          DataSet.Post;
          Flag := False;
          Next;
        End;
      End;
      If Assigned(AdqTemp) Then
        AdqTemp.Free;
    End;
    TT.Free;
  End;

End;

Procedure TFrmExportProductSelect.FormShow(Sender: TObject);
Begin
  btnAppend.Click;
End;

Procedure TFrmExportProductSelect.TVSelectProductSLPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
Begin
  showmessage('fff');
End;

Procedure TFrmExportProductSelect.TVSelectProductCPMCPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
Begin
  showmessage('fff');
End;

End.
