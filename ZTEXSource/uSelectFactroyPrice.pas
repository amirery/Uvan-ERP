Unit uSelectFactroyPrice;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, StdCtrls, Buttons, CheckLst, ExtCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxGridCustomPopupMenu,
  cxGridPopupMenu, ADODB, Menus, cxDataStorage, cxCurrencyEdit;

Type
  TFrmSelectFactroyPrice = Class(TForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    Panel1: TPanel;
    Panel2: TPanel;
    CheckList: TCheckListBox;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    adsChinaClient: TADODataSet;
    btnMoveRight: TButton;
    btnMoveRightAll: TButton;
    btnMoveLeft: TButton;
    btnMoveLeftAll: TButton;
    dsChinaClient: TDataSource;
    PopupMenu1: TPopupMenu;
    mnuItem1: TMenuItem;
    N2: TMenuItem;
    Label1: TLabel;
    Panel3: TPanel;
    GridChinaClient: TcxGrid;
    TVChinaClient: TcxGridDBTableView;
    LevelChinaClient: TcxGridLevel;
    Splitter1: TSplitter;
    GridFactory: TcxGrid;
    TVFactory: TcxGridDBTableView;
    LevelFactory: TcxGridLevel;
    Splitter2: TSplitter;
    adsFactory: TADODataSet;
    dsFactory: TDataSource;
    TVFactoryCPBH: TcxGridDBColumn;
    TVFactoryZWMC: TcxGridDBColumn;
    TVFactoryCJBH: TcxGridDBColumn;
    TVFactoryCJMC: TcxGridDBColumn;
    TVFactoryJGRQ: TcxGridDBColumn;
    TVFactoryCJJG: TcxGridDBColumn;
    TVFactoryBZ: TcxGridDBColumn;
    TVChinaClientCPBH: TcxGridDBColumn;
    TVChinaClientKHMC: TcxGridDBColumn;
    TVChinaClientJGRQ: TcxGridDBColumn;
    TVChinaClientRMBJG: TcxGridDBColumn;
    TVFactoryDBColumn1: TcxGridDBColumn;
    Procedure btnMoveRightClick(Sender: TObject);
    Procedure mnuItem1Click(Sender: TObject);
    Procedure N2Click(Sender: TObject);
    Procedure CheckListDblClick(Sender: TObject);
    Procedure btnMoveLeftAllClick(Sender: TObject);
    Procedure btnMoveLeftClick(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
  Private
    { Private declarations }
  Public
    { Public declarations }
    ACjBh, aCJMc: String;
  End;

Function SelectChinaProductPrice(Var Cjbh: String; Var CjMc: String; Const CPBH: String = ''; AOwner: TComponent = Nil): String;

Var
  FrmSelectFactroyPrice: TFrmSelectFactroyPrice;

Implementation

Uses Sv_Data;

{$R *.dfm}

Function SelectChinaProductPrice(Var Cjbh: String; Var CjMc: String; Const CPBH: String = ''; AOwner: TComponent = Nil): String;
Var
  NewForm: TFrmSelectFactroyPrice;
  i: integer;
Begin
  Result := '';
  NewForm := TFrmSelectFactroyPrice.Create(AOwner);
  Try
    With NewForm Do
    Begin
      ACjBh := CjBh;
      aCJMc := CjMc;
      adsFactory.Close;
      adsFactory.Parameters.ParamByName('cpbh').Value := CPBH;
      AdsFactory.Open;

      adsChinaClient.Close;
      AdsChinaClient.Parameters.ParamByName('cpbh').Value := CPBH;
      adsChinaClient.Open;

      If ShowModal = mrOK Then
      Begin
        For i := 0 To CheckList.Items.Count - 1 Do
          If CheckList.Checked[i] Then
            Result := CheckList.Items[i];
        CjBh := ACjBh;
        CjMc := ACjMc;
      End;
    End;
  Finally
    NewForm.Free;
  End;
End;

Procedure TFrmSelectFactroyPrice.btnMoveRightClick(Sender: TObject);
Var
  CurBH: String;
  i: integer;
Begin
  If (adsFactory.Active) And
    (adsFactory.RecNo > 0) Then
  Begin
    aCjBh := trim(adsFactory.fieldbyname('厂家编号').AsString);
    aCjMc := trim(adsFactory.fieldbyname('厂家名称').AsString);
    //     if adsFactory.fieldbyname('厂家价格').IsNull then exit;
    CurBH := trim(FloatToStr(adsFactory.fieldbyname('厂家价格').AsFloat));
    If (CheckList.Items.IndexOf(CurBH) = -1)
      And (trim(CurBH) <> '') Then
    Begin
      CheckList.Items.Clear;
      i := CheckList.Items.Add(CurBH);
      CheckList.Checked[i] := True;
      label1.Caption := '选择的产品价格: ' + CheckList.Items[0];
    End;
  End;
End;

Procedure TFrmSelectFactroyPrice.mnuItem1Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := True;

End;

Procedure TFrmSelectFactroyPrice.N2Click(Sender: TObject);
Var
  i: integer;
Begin
  For i := 0 To CheckList.Items.Count - 1 Do
    CheckList.Checked[i] := False;

End;

Procedure TFrmSelectFactroyPrice.CheckListDblClick(Sender: TObject);
Begin
  If CheckList.Items.Count > 0 Then
  Begin
    If (CheckList.ItemIndex > -1) And (CheckList.Checked[CheckList.ItemIndex] = False) Then
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;

End;

Procedure TFrmSelectFactroyPrice.btnMoveLeftAllClick(Sender: TObject);
Var
  CurBH: String;
  i: integer;
Begin
  If (adsChinaClient.Active) And
    (adsChinaClient.RecNo > 0) Then
  Begin
    If adsChinaClient.fieldbyname('人民币价格').IsNull Then
      exit;

    CurBH := trim(adsChinaClient.fieldbyname('人民币价格').AsString);
    If (CheckList.Items.IndexOf(CurBH) = -1)
      And (trim(CurBH) <> '') Then
    Begin
      CheckList.Items.Clear;
      i := CheckList.Items.Add(CurBH);
      CheckList.Checked[i] := True;
      label1.Caption := '选择的产品价格: ' + CheckList.Items[0];
    End;
  End;
End;

Procedure TFrmSelectFactroyPrice.btnMoveLeftClick(Sender: TObject);
Begin
  If CheckList.Items.Count > 0 Then
  Begin
    If (CheckList.ItemIndex > -1) Then // and (CheckList.Checked[CheckList.ItemIndex]=False )
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;
  ACjBH := '';
  ACjMc := '';
  label1.Caption := '选择的产品价格: ';

End;

Procedure TFrmSelectFactroyPrice.FormDestroy(Sender: TObject);
Begin
  // TVContractDetail.SaveToIni;
End;

Procedure TFrmSelectFactroyPrice.FormShow(Sender: TObject);
Begin
  //  TVContractDetail.RestoreFromIni;

End;

End.
