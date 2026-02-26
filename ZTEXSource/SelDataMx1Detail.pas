Unit SelDataMx1Detail;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit, DB,
  cxDBData, StdCtrls, Buttons, CheckLst, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB,
  Menus, cxDataStorage, cxSplitter, cxContainer, cxTextEdit, cxMemo, AutoPnl;

Type
  TFrmSelDataMx1Detail = Class(TForm)
    cxGridMenu1: TcxGridPopupMenu;
    Panel1: TPanel;
    Panel2: TPanel;
    CheckList: TCheckListBox;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    adsMxdata: TADODataSet;
    btnMoveRight: TButton;
    btnMoveRightAll: TButton;
    btnMoveLeft: TButton;
    btnMoveLeftAll: TButton;
    adsMxdatas: TDataSource;
    PopupMenu1: TPopupMenu;
    mnuItem1: TMenuItem;
    N2: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    CheckList1: TCheckListBox;
    AutoPanel1: TAutoPanel;
    cxGrid: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxMemo1: TcxMemo;
    cxSplitter1: TcxSplitter;
    View1FPH: TcxGridDBColumn;
    View1HTH: TcxGridDBColumn;
    View1XH: TcxGridDBColumn;
    View1CPBH: TcxGridDBColumn;
    View1HGBM: TcxGridDBColumn;
    View1CPMC: TcxGridDBColumn;
    View1ZWMC: TcxGridDBColumn;
    View1CPGG: TcxGridDBColumn;
    View1SL: TcxGridDBColumn;
    View1SLDW: TcxGridDBColumn;
    View1DJ: TcxGridDBColumn;
    View1SGDJ: TcxGridDBColumn;
    View1SGJE: TcxGridDBColumn;
    View1JE: TcxGridDBColumn;
    View1BZFS: TcxGridDBColumn;
    View1JS: TcxGridDBColumn;
    View1JSDW: TcxGridDBColumn;
    View1XH2: TcxGridDBColumn;
    View1ID: TcxGridDBColumn;
    Procedure btnMoveRightClick(Sender: TObject);
    Procedure mnuItem1Click(Sender: TObject);
    Procedure N2Click(Sender: TObject);
    Procedure CheckListDblClick(Sender: TObject);
    Procedure btnMoveLeftAllClick(Sender: TObject);
    Procedure btnMoveRightAllClick(Sender: TObject);
    Procedure btnMoveLeftClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure adsMxdataAfterOpen(DataSet: TDataSet);
  Private
    { Private declarations }
    IsAll: Boolean;
  Public
    { Public declarations }
    aFpNo: String;
  End;

Function SelWx_DataMx1(FpNo: String; AOwner: TComponent = Nil): TStrings;

Var
  FrmSelDataMx1Detail: TFrmSelDataMx1Detail;

Implementation

Uses Sv_Data, Values;

{$R *.dfm}

Function SelWx_DataMx1(FpNo: String; AOwner: TComponent = Nil): TStrings;
Var
  NewForm: TFrmSelDataMx1Detail;
  FRString: TStrings;
  i: integer;
Begin
  Result := Nil;
  FRString := TStringList.Create;
  NewForm := TFrmSelDataMx1Detail.Create(AOwner);
  Try
    With NewForm Do Begin
      aFpNo:=FpNo;
      adsMxdata.Close;
      adsMxdata.CommandText := 'Select * From 明细数据一 Where 发票号='+addYH(FpNo);
      adsMxdata.Open;
      If ShowModal = mrOK Then Begin
        For i := 0 To CheckList1.Items.Count - 1 Do
          If CheckList1.Checked[i] Then
            FRString.Add(CheckList1.Items[i]);
        If FRString.Count > 0 Then
          Result := FRString;
      End;
    End;
  Finally
    NewForm.Free;
  End;
End;

Procedure TFrmSelDataMx1Detail.btnMoveRightClick(Sender: TObject);
Var
  KdxId, KdxCpBH: Integer;
  CurBH, VCjbh, AID: String;
  i: integer;
Begin
  If View1.DataController.Controller.SelectedRecordCount = 0 Then Exit;

  IsAll := False;
  KdxId := View1.GetItemIndex('ID');
  KdxCpBH := View1.GetItemIndex('产品编号');
  If (KdxId = -1) Or (KdxCpBH = -1) Then Exit;
  With View1.DataController.Controller.SelectedRecords[0] Do Begin
    AID := VariantAsString(Values[KdxId]);
    CurBH := VariantAsString(Values[KdxCpBH]);
  End;

  If (CheckList1.Items.IndexOf(AId) = -1) And (trim(CurBH) <> '') Then Begin
    i := CheckList.Items.Add(CurBH + '   [' + AID + ']');
    CheckList.Checked[i] := True;
    i := CheckList1.Items.Add(AID);
    CheckList1.Checked[i] := True;
  End;
  label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);
End;

Procedure TFrmSelDataMx1Detail.mnuItem1Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := True;
  For i := 0 To CheckList1.Items.Count - 1 Do
    CheckList1.Checked[i] := True;
End;

Procedure TFrmSelDataMx1Detail.N2Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := False;
  For i := 0 To CheckList1.Items.Count - 1 Do
    CheckList1.Checked[i] := False;
End;

Procedure TFrmSelDataMx1Detail.CheckListDblClick(Sender: TObject);
Begin
  If CheckList.Items.Count > 0 Then Begin
    If (CheckList.ItemIndex > -1) And (CheckList.Checked[CheckList.ItemIndex] = False) Then
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;
End;

Procedure TFrmSelDataMx1Detail.btnMoveLeftAllClick(Sender: TObject);
Begin
  IsAll := False;
  CheckList.Items.Clear;
  CheckList1.Items.Clear;
  label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);
End;

Procedure TFrmSelDataMx1Detail.btnMoveRightAllClick(Sender: TObject);
Var
  KdxId, KdxCpBH : Integer;
  CurBH, VCjbh, AID: String;
  Idx, i: integer;
Begin
  If View1.DataController.RecordCount = 0 Then Exit;
  KdxId := View1.GetItemIndex('ID');
  KdxCpBH := View1.GetItemIndex('产品编号');
  If (KdxId = -1) Or (KdxCpBH = -1) Then Exit;
  IsAll := False;
  With View1.DataController Do Begin
    If RecordCount > 80 Then IsAll := True;

    For Idx := 0 To RecordCount - 1 Do Begin
      AID := VariantAsString(Values[Idx, KdxId]);
      CurBH := VariantAsString(Values[Idx, KdxCpBH]);
      If (CheckList1.Items.IndexOf(AId) = -1) And (trim(CurBH) <> '') Then Begin
        i := CheckList.Items.Add(CurBH + '   [' + AID + ']');
        CheckList.Checked[i] := True;
        i := CheckList1.Items.Add(AID);
        CheckList1.Checked[i] := True;
      End;
    End;
    label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);
  End;
End;

Procedure TFrmSelDataMx1Detail.btnMoveLeftClick(Sender: TObject);
Begin
  IsAll := False;
  If CheckList.Items.Count > 0 Then Begin
    If (CheckList.ItemIndex > -1) And (CheckList.Checked[CheckList.ItemIndex] = False) Then Begin
      CheckList1.Items.Delete(CheckList.ItemIndex);
      CheckList.Items.Delete(CheckList.ItemIndex);
    End;
  End;
  If CheckList.Items.Count = 0 Then
    label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);

End;

Procedure TFrmSelDataMx1Detail.FormDestroy(Sender: TObject);
Begin
  View1.CustSaveToIni();
End;

Procedure TFrmSelDataMx1Detail.FormShow(Sender: TObject);
Var
  sM: String;
Begin
  View1.RestoreFromIni;
  sm := GetFldValue('信用证条款', '备注', '发票号=' + ADDYH(aFpNo));
  cxMemo1.Text := sM;
End;

Procedure TFrmSelDataMx1Detail.adsMxdataAfterOpen(
  DataSet: TDataSet);
Begin
  label2.Caption := '共计产品: ' + inttostr(DataSet.recordCount);
End;

End.

