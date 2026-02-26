Unit uSelectContractDetail;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit, DB,
  cxDBData, StdCtrls, Buttons, CheckLst, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB,
  Menus, cxDataStorage, cxSplitter, cxContainer, cxTextEdit, cxMemo, AutoPnl;

Type
  TFrmSelContractDetail = Class(TForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    Panel1: TPanel;
    Panel2: TPanel;
    CheckList: TCheckListBox;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    adsContractDetail: TADODataSet;
    btnMoveRight: TButton;
    btnMoveRightAll: TButton;
    btnMoveLeft: TButton;
    btnMoveLeftAll: TButton;
    dsContractDetail: TDataSource;
    PopupMenu1: TPopupMenu;
    mnuItem1: TMenuItem;
    N2: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    CheckList1: TCheckListBox;
    AutoPanel1: TAutoPanel;
    cxGrid: TcxGrid;
    TVContractDetail: TcxGridDBTableView;
    TVContractDetailHTH: TcxGridDBColumn;
    TVContractDetailXH: TcxGridDBColumn;
    TVContractDetailCPBH: TcxGridDBColumn;
    TVContractDetailCPMC: TcxGridDBColumn;
    TVContractDetailCPSL: TcxGridDBColumn;
    TVContractDetailCPDJ: TcxGridDBColumn;
    TVContractDetailZJE: TcxGridDBColumn;
    TVContractDetailSGDJ: TcxGridDBColumn;
    TVContractDetailSGJE: TcxGridDBColumn;
    TVContractDetailCPGG: TcxGridDBColumn;
    TVContractDetailBZJS: TcxGridDBColumn;
    TVContractDetailJSDW: TcxGridDBColumn;
    TVContractDetailID: TcxGridDBColumn;
    TVContractDetailSLDW: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxMemo1: TcxMemo;
    cxSplitter1: TcxSplitter;
    TVContractDetailCJBH: TcxGridDBColumn;
    Procedure btnMoveRightClick(Sender: TObject);
    Procedure mnuItem1Click(Sender: TObject);
    Procedure N2Click(Sender: TObject);
    Procedure CheckListDblClick(Sender: TObject);
    Procedure btnMoveLeftAllClick(Sender: TObject);
    Procedure btnMoveRightAllClick(Sender: TObject);
    Procedure btnMoveLeftClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure adsContractDetailAfterOpen(DataSet: TDataSet);
    Procedure TVContractDetailDataControllerFilterRecord(
      ADataController: TcxCustomDataController; ARecordIndex: Integer;
      Var Accept: Boolean);
  Private
    { Private declarations }
    IsAll: Boolean;
  Public
    { Public declarations }
    aCjbh: String;
    aContractNumber: String;
  End;

Function SelContractProduct(Var CJbh: String; ContractNumber: String; AOwner: TComponent = Nil): TStrings;
Function SelWx_NxProduct(Var CJbh: String; ContractNumber: String; AOwner: TComponent = Nil): TStrings;

Var
  FrmSelContractDetail: TFrmSelContractDetail;

Implementation

Uses Sv_Data, Values;

{$R *.dfm}

Function SelContractProduct(Var CJbh: String; ContractNumber: String; AOwner: TComponent = Nil): TStrings;
Var
  NewForm: TFrmSelContractDetail;
  FRString: TStrings;
  i: integer;
Begin
  Result := Nil;
  FRString := TStringList.Create;
  NewForm := TFrmSelContractDetail.Create(AOwner);
  Try
    With NewForm Do Begin
      ACjBh := CjBh; //赋予产品的厂家编号
      aContractNumber := ContractNumber;
      adsContractDetail.Close;
      adsContractDetail.CommandText := '外销单证余额 ' + AddYH(ContractNumber);
      adsContractDetail.Open;
      If ShowModal = mrOK Then Begin
        Cjbh := Trim(ACjbh);
        If IsAll = False Then Begin
          For i := 0 To CheckList1.Items.Count - 1 Do
            If CheckList1.Checked[i] Then
              FRString.Add(CheckList1.Items[i]);
        End
        Else Begin
          FRString.Clear;
          FRString.Add('ALLID');
        End;
        If FRString.Count > 0 Then
          Result := FRString;
      End;
    End;
  Finally
    NewForm.Free;
  End;
End;

Function SelWx_NxProduct(Var CJbh: String; ContractNumber: String; AOwner: TComponent = Nil): TStrings;
Var
  NewForm: TFrmSelContractDetail;
  FRString: TStrings;
  i: integer;
Begin
  Result := Nil;
  FRString := TStringList.Create;
  NewForm := TFrmSelContractDetail.Create(AOwner);
  Try
    With NewForm Do Begin
      ACjBh := CjBh; //赋予产品的厂家编号
      adsContractDetail.Close;
      adsContractDetail.CommandText := '合同余额 ''' + ContractNumber + ''',''''';
      adsContractDetail.Open;
      If ShowModal = mrOK Then Begin
        Cjbh := Trim(ACjbh);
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

Procedure TFrmSelContractDetail.btnMoveRightClick(Sender: TObject);
Var
  KdxId, KdxCpBH, KdxCJBh: Integer;
  CurBH, VCjbh, AID: String;
  i: integer;
Begin
  If TVContractDetail.DataController.Controller.SelectedRecordCount = 0 Then Exit;

  IsAll := False;
  KdxId := TVContractDetail.GetItemIndex('ID');
  KdxCpBH := TVContractDetail.GetItemIndex('产品编号');
  KdxCJBh := TVContractDetail.GetItemIndex('厂家编号');
  If (KdxId = -1) Or (KdxCpBH = -1) Or (KdxCJBh = -1) Then Exit;
  With TVContractDetail.DataController.Controller.SelectedRecords[0] Do Begin
    AID := VariantAsString(Values[KdxId]);
    CurBH := VariantAsString(Values[KdxCpBH]);
    VCjbh := VariantAsString(Values[KdxCpBH]);
  End;

  If ACjbh = '' Then aCjBh := VCjBh;
  If (CheckList1.Items.IndexOf(AId) = -1) And (trim(CurBH) <> '') Then Begin
    i := CheckList.Items.Add(CurBH + '   [' + AID + ']');
    CheckList.Checked[i] := True;
    i := CheckList1.Items.Add(AID);
    CheckList1.Checked[i] := True;
  End;
  label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);
End;

Procedure TFrmSelContractDetail.mnuItem1Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := True;
  For i := 0 To CheckList1.Items.Count - 1 Do
    CheckList1.Checked[i] := True;

End;

Procedure TFrmSelContractDetail.N2Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := False;
  For i := 0 To CheckList1.Items.Count - 1 Do
    CheckList1.Checked[i] := False;
End;

Procedure TFrmSelContractDetail.CheckListDblClick(Sender: TObject);
Begin
  If CheckList.Items.Count > 0 Then Begin
    If (CheckList.ItemIndex > -1) And (CheckList.Checked[CheckList.ItemIndex] = False) Then
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;
End;

Procedure TFrmSelContractDetail.btnMoveLeftAllClick(Sender: TObject);
Begin
  IsAll := False;
  aCjbh := '';
  CheckList.Items.Clear;
  CheckList1.Items.Clear;
  label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);
End;

Procedure TFrmSelContractDetail.btnMoveRightAllClick(Sender: TObject);
Var
  KdxId, KdxCpBH, KdxCJBh: Integer;
  CurBH, VCjbh, AID: String;
  Idx, i: integer;
Begin
  If TVContractDetail.DataController.RecordCount = 0 Then Exit;
  KdxId := TVContractDetail.GetItemIndex('ID');
  KdxCpBH := TVContractDetail.GetItemIndex('产品编号');
  KdxCJBh := TVContractDetail.GetItemIndex('厂家编号');
  If (KdxId = -1) Or (KdxCpBH = -1) Or (KdxCJBh = -1) Then Exit;
  IsAll := False;
  With TVContractDetail.DataController Do Begin
    If RecordCount > 80 Then IsAll := True;

    For Idx := 0 To RecordCount - 1 Do Begin
      AID := VariantAsString(Values[Idx, KdxId]);
      CurBH := VariantAsString(Values[Idx, KdxCpBH]);
      VCjbh := VariantAsString(Values[Idx, KdxCpBH]);
      If ACjbh = '' Then aCjBh := VCjBh;
      If (CheckList1.Items.IndexOf(AId) = -1) And (trim(CurBH) <> '') Then Begin
        i := CheckList.Items.Add(CurBH + '   [' + AID + ']');
        CheckList.Checked[i] := True;
        i := CheckList1.Items.Add(AID);
        CheckList1.Checked[i] := True;
      End;
    End;
    label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);
  End;
end;

Procedure TFrmSelContractDetail.btnMoveLeftClick(Sender: TObject);
Begin
  IsAll := False;
  If CheckList.Items.Count > 0 Then Begin
    If (CheckList.ItemIndex > -1) And (CheckList.Checked[CheckList.ItemIndex] = False) Then Begin
      CheckList1.Items.Delete(CheckList.ItemIndex);
      CheckList.Items.Delete(CheckList.ItemIndex);
    End;
  End;
  If CheckList.Items.Count = 0 Then
    ACjbh := '';
  label1.Caption := '选择产品共: ' + inttostr(CheckList.Items.Count);

End;

Procedure TFrmSelContractDetail.FormDestroy(Sender: TObject);
Begin
  TVContractDetail.CustSaveToIni()
End;

Procedure TFrmSelContractDetail.FormShow(Sender: TObject);
Var
  sM: String;
Begin
  TVContractDetail.RestoreFromIni;
  sm := GetFldValue('外销合同', '业务提示', '合同号=' + ADDYH(aContractNumber));
  cxMemo1.Text := sM;
End;

Procedure TFrmSelContractDetail.adsContractDetailAfterOpen(
  DataSet: TDataSet);
Begin
  label2.Caption := '共计产品: ' + inttostr(DataSet.recordCount);
End;

Procedure TFrmSelContractDetail.TVContractDetailDataControllerFilterRecord(
  ADataController: TcxCustomDataController; ARecordIndex: Integer;
  Var Accept: Boolean);
//var
//  Filts:string;
//  isFilt:Boolean;
Begin
  //  Filts:=Trim(ADataController.Filter.FilterText);
  //  isFilt:=ADataController.Filter.IsFiltering ;
  //  if adsContractDetail.Filtered<>isFilt then begin
  //    adsContractDetail.Filter:=Filts;
  //    adsContractDetail.Filtered:=isFilt;
  //  end;
  //  Accept:=True;
End;

End.

