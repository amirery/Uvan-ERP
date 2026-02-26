Unit uProduct;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGridEh, ComCtrls, ExtCtrls, fcTreeView, ImgList,
  ToolWin, ActnList, DBActns, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxEdit, DB, cxDBData, ADODB, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, uAddCategory, DBGrids, StdCtrls,
  Buttons, cxGridCustomPopupMenu, cxGridPopupMenu, Menus, cxDataStorage,
  cxCurrencyEdit;

Type
  TFrmProduct = Class(TForm)
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    tvCategory: TfcTreeView;
    Splitter1: TSplitter;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ActionList1: TActionList;
    ActAddDir: TAction;
    ActDelDir: TAction;
    ActAddPro: TAction;
    ActDelPro: TAction;
    DataSetFirst1: TDataSetFirst;
    DataSetPrior1: TDataSetPrior;
    DataSetNext1: TDataSetNext;
    DataSetLast1: TDataSetLast;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    ToolButton10: TToolButton;
    dsProduct: TDataSource;
    adsProduct: TADODataSet;
    ActAddSubDir: TAction;
    ToolButton12: TToolButton;
    adqQuery: TADOQuery;
    ActSave: TAction;
    ToolButton11: TToolButton;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    Panel1: TPanel;
    GridProduct: TcxGrid;
    GridProductDBTableView1: TcxGridDBTableView;
    GridProductLevel1: TcxGridLevel;
    adsPrice: TADODataSet;
    dsPrice: TDataSource;
    Splitter2: TSplitter;
    ActAddPrice: TAction;
    ActDelPrice: TAction;
    ToolButton15: TToolButton;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    PanelWait: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    SBtnByStand: TSpeedButton;
    SBtnByCustom: TSpeedButton;
    Bevel1: TBevel;
    cxGridPopupMenu: TcxGridPopupMenu;
    cxGridPopupMenu2: TcxGridPopupMenu;
    adqtemp: TADOQuery;
    Panel3: TPanel;
    GridPrice: TcxGrid;
    GridPriceDBTableView1: TcxGridDBTableView;
    GridPriceDBTableView1DBColumn: TcxGridDBColumn;
    GridPriceDBTableView1DBColumn1: TcxGridDBColumn;
    GridPriceDBTableView1DBColumn2: TcxGridDBColumn;
    GridPriceDBTableView1DBColumn3: TcxGridDBColumn;
    GridPriceDBTableView1DBColumn4: TcxGridDBColumn;
    GridPriceDBTableView1DBColumn5: TcxGridDBColumn;
    GridPriceDBTableView1DBColumn6: TcxGridDBColumn;
    GridPriceLevel1: TcxGridLevel;
    chkShowPrice: TCheckBox;
    PopupMenu1: TPopupMenu;
    mnuRename: TMenuItem;
    GridPriceDBTableView1DBColumn7: TcxGridDBColumn;
    N2: TMenuItem;
    N3: TMenuItem;
    adsExecSQL: TADODataSet;
    GridProductDBTableView1CPBH: TcxGridDBColumn;
    GridProductDBTableView1CPMC: TcxGridDBColumn;
    GridProductDBTableView1ZWMC: TcxGridDBColumn;
    GridProductDBTableView1XL: TcxGridDBColumn;
    GridProductDBTableView1CPGG: TcxGridDBColumn;
    GridProductDBTableView1GL: TcxGridDBColumn;
    GridProductDBTableView1DY: TcxGridDBColumn;
    GridProductDBTableView1TZ: TcxGridDBColumn;
    GridProductDBTableView1DJMZ: TcxGridDBColumn;
    GridProductDBTableView1DJJZ: TcxGridDBColumn;
    GridProductDBTableView1C: TcxGridDBColumn;
    GridProductDBTableView1K: TcxGridDBColumn;
    GridProductDBTableView1G: TcxGridDBColumn;
    GridProductDBTableView1WXCC: TcxGridDBColumn;
    GridProductDBTableView1SLDW: TcxGridDBColumn;
    GridProductDBTableView1DXS: TcxGridDBColumn;
    GridProductDBTableView1CZGSL20: TcxGridDBColumn;
    GridProductDBTableView1CZGSL40: TcxGridDBColumn;
    GridProductDBTableView1CZGSH40: TcxGridDBColumn;
    GridProductDBTableView1RZ: TcxGridDBColumn;
    GridProductDBTableView1HGBM: TcxGridDBColumn;
    GridProductDBTableView1CPTM: TcxGridDBColumn;
    GridProductDBTableView1WXTM: TcxGridDBColumn;
    GridProductDBTableView1DJTJ: TcxGridDBColumn;
    GridProductDBTableView1LB: TcxGridDBColumn;
    GridProductDBTableView1LB2: TcxGridDBColumn;
    GridProductDBTableView1BZ: TcxGridDBColumn;
    GridProductDBTableView1HOEM: TcxGridDBColumn;
    GridProductDBTableView1KHH: TcxGridDBColumn;
    GridProductDBTableView1CJH1: TcxGridDBColumn;
    GridProductDBTableView1CJH2: TcxGridDBColumn;
    GridProductDBTableView1CJH3: TcxGridDBColumn;
    N1: TMenuItem;
    PgtReNameMnu: TMenuItem;
    ImagesTools: TImageList;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormShow(Sender: TObject);
    Procedure ActAddDirExecute(Sender: TObject);
    Procedure ActAddSubDirExecute(Sender: TObject);
    Procedure ActDelDirExecute(Sender: TObject);
    Procedure ToolButton14Click(Sender: TObject);
    Procedure tvCategoryChange(TreeView: TfcCustomTreeView;
      Node: TfcTreeNode);
    Procedure tvCategoryChanging(TreeView: TfcCustomTreeView;
      Node: TfcTreeNode; Var AllowChange: Boolean);
    Procedure FormCreate(Sender: TObject);
    Procedure adsProductAfterEdit(DataSet: TDataSet);
    Procedure adsProductAfterDelete(DataSet: TDataSet);
    Procedure adsProductNewRecord(DataSet: TDataSet);
    Procedure adsProductAfterClose(DataSet: TDataSet);
    Procedure ActSaveExecute(Sender: TObject);
    Procedure ActAddProExecute(Sender: TObject);
    Procedure ActDelProExecute(Sender: TObject);
    Procedure ActAddPriceExecute(Sender: TObject);
    Procedure ActDelPriceExecute(Sender: TObject);
    Procedure GridProductDBTableView1DblClick(Sender: TObject);
    Procedure FormCloseQuery(Sender: TObject; Var CanClose: Boolean);
    Procedure adsPriceNewRecord(DataSet: TDataSet);
    Procedure adsPriceAfterOpen(DataSet: TDataSet);
    Procedure adsPriceAfterClose(DataSet: TDataSet);
    Procedure GridPriceDBTableView1DblClick(Sender: TObject);
    Procedure tvCategoryExit(Sender: TObject);
    Procedure adsPriceBeforePost(DataSet: TDataSet);
    Procedure adsProductBeforePost(DataSet: TDataSet);
    Procedure SBtnByStandClick(Sender: TObject);
    Procedure SBtnByCustomClick(Sender: TObject);
    Procedure adsProductAfterOpen(DataSet: TDataSet);
    Procedure chkShowPriceClick(Sender: TObject);
    Procedure mnuRenameClick(Sender: TObject);
    Procedure tvCategoryDblClick(TreeView: TfcCustomTreeView;
      Node: TfcTreeNode; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);
    Procedure N3Click(Sender: TObject);
    Procedure PgtReNameMnuClick(Sender: TObject);
    Procedure PopupMenu1Popup(Sender: TObject);
  Private
    { Private declarations }
    FModifiedData: integer; //  Allow  Modified Data
    FCategoryMode: integer; //类别显示模式

    Procedure AddCategoryName(CName: String); //增加类别名称
    Procedure DelCategoryName(CName: String); //删除类别名称

    Procedure ShowProductEditDlg(ModiData: integer = 1; Moditype: integer = 0); //打开编辑产品对话框
    Procedure ShowProductPriceDlg(ModiData: integer = 1; Moditype: integer = 0); //打开编辑产品价格对话框

    Procedure adsProductAfterScroll11(DataSet: TDataSet);
    Procedure RefreshTree(CategoryMode: integer = 0); //刷新树,根据类别类型(0===类别,1===自定义类别)

    Procedure CngLbName(Node: TFcTreeNode; Level: Integer; alevelTxt: String);
    Procedure ChangLbToNewLb(OldPath, NewPath: String);
  Public
    { Public declarations }
  End;

Var
  FrmProduct: TFrmProduct;

Function OpenProductForm(CanModiData: integer = 1; AOwner: TComponent = Nil): String; //返回错误信息

Implementation

Uses Sv_Data, uProductEdit, uProductPrice, Values, Select_DEPT,
  MyPublic, MyDialog;

{$R *.dfm}

Function OpenProductForm(CanModiData: integer = 1; AOwner: TComponent = Nil): String; //返回错误信息
Var
  i: integer;
  NewForm: TFrmProduct;
Begin
  NewForm := TFrmProduct.Create(AOwner);
  Try
    With NewForm Do Begin
      FModifiedData := CanModiData;
      If CanModiData = 0 Then Begin
        For i := 0 To ActionList1.ActionCount - 1 Do Begin
          If ActionList1.Actions[i].Category = 'EditTBS' Then
            (ActionList1.Actions[i] As TAction).Enabled := False;
        End;
      End;
      FormStyle := fsMDIChild;
      WindowState := wsMaximized;
      Show;
    End
  Except
    Raise;
  End;
End;

Procedure TFrmProduct.ShowProductPriceDlg(ModiData: integer = 1; Moditype: integer = 0); //打开编辑产品价格对话框
Var
  NewForm: TFrmProductPrice;
Begin
  NewForm := TFrmProductPrice.Create(Self);
  Try
    With NewForm Do Begin
      dsPriceEdit.DataSet := Self.adsPrice;
      If ModiData = 0 Then Begin
        BtnOk.Enabled := False;
        SetControlsReadOnly;
      End;
      If Moditype = 2 Then
      Else
        If Moditype = 1 Then
        Self.adsPrice.Append;

      If ShowModal = mrOk Then Begin
        If (Self.adsPrice.State = dsInsert) Or
          (Self.adsPrice.State = dsEdit) Then
          Self.adsPrice.Post;
      End
      Else
        Self.adsPrice.Cancel;
    End;
  Finally
    NewForm.Free;
  End;
End;

Procedure TFrmProduct.ShowProductEditDlg(ModiData: integer = 1; Moditype: integer = 0); //打开编辑产品对话框
Var
  NewForm: TFrmProductEdit;
Begin
  NewForm := TFrmProductEdit.Create(Self);
  Try
    With NewForm Do Begin
      PageControl1.ActivePageIndex := 0;
      dsEditProduct.DataSet := Self.adsProduct;
      If ModiData = 0 Then Begin
        BtnImportImg.Enabled := False;
        BtnOk.Enabled := False;
        SetControlsReadOnly;
      End;
      If Moditype = 2 Then Begin
        // Self.adsProduct.Edit
      End
      Else
        If Moditype = 1 Then
        Self.adsProduct.Append;

      If ShowModal = mrOk Then Begin
        If (Self.adsProduct.State = dsInsert) Or
          (Self.adsProduct.State = dsEdit) Then
          Self.adsProduct.Post;
      End
      Else
        Self.adsProduct.Cancel;
    End;
  Finally
    NewForm.Free;
  End;
End;

Procedure TFrmProduct.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  Action := cafree;
End;

Procedure TFrmProduct.RefreshTree(CategoryMode: integer = 0); //刷新树,根据类别类型(0===类别,1===自定义类别)
Begin
  FCategoryMode := CategoryMode;

  If AdsProduct.Active Then
    AdsProduct.Close;

  With adqQuery Do Begin
    Close;
    Sql.Clear;
    Sql.Add('Select Distinct 类别名称 from 产品类别');
    If CategoryMode = 1 Then
      Sql.Add(' where 是否自定义=1')
    Else
      Sql.Add(' where (是否自定义=0) or (是否自定义 is Null) '); //默认标准类型

    If Not IsAdmin Then
      Sql.add(' And (使用部门 like ''%;' + Pbmmc + ';%'')');
    SQL.Add('Order By 类别名称');

    Open;

    tvCategory.Items.Clear;
    tvCategory.Items.BeginUpdate;
    While Not eof Do Begin
      tvCategory.Items.CreateNodeByPath(Nil, Fields[0].Asstring,
        Fields[0].Asstring, 9, 10);
      Next;
    End;
    tvCategory.Items.EndUpdate;
  End;
  If tvCateGory.Items.Count > 0 Then
    tvCateGory.Selected := tvCategory.Items[0];

End;

Procedure TFrmProduct.FormShow(Sender: TObject);
Begin
  PanelWait.Left := (Screen.Width - PanelWait.Width) Div 2;
  PanelWait.Top := (Screen.Height - PanelWait.Height) Div 3;

  AdsPrice.Prepared := True;
  AdqTemp.Prepared := True;

  N3.Visible := IsAdmin;

  SBtnByStand.Click;
End;

Procedure TFrmProduct.ActAddDirExecute(Sender: TObject);
Var
  ParNode, NewNode, SelNode: Tfctreenode;
  NewCategory, ppPath: String;
Begin
  SelNode := tvCategory.Selected;
  If SelNode <> Nil Then
    ParNode := tvCategory.Selected.Parent
  Else
    ParNode := Nil;

  If ParNode = Nil Then
    ppPath := ''
  Else
    ppPath := ParNode.Path;

  NewCategory := ShowAddCategory(ppPath, self);

  If NewCategory <> '' Then Begin
    NewNode := tvCategory.Items.CreateNodeByPath(Nil, NewCategory,
      NewCategory, 9, 10);
    tvCategory.Selected := NewNode;
    AddCategoryName(NewCategory);
  End;
End;

Procedure TFrmProduct.AddCategoryName(CName: String); //增加类别名称
Var
  Category: String;
Begin
  If Copy(CName, length(CName), 1) = '\' Then
    Category := Copy(CName, 1, length(CName) - 1)
  Else
    Category := CName;

  With adqQuery Do Begin
    Close;
    Sql.Clear;
    If FCategoryMode = 0 Then
      Sql.Add('Insert 产品类别(类别名称,使用部门) Values(''' + Category + ''','';' + Pbmmc + ';'')')
    Else
      Sql.Add('Insert 产品类别(类别名称,使用部门,是否自定义) Values(''' + Category + ''',''' + Pbmmc + ';'',1)');
    Try
      ExecSQL;
    Except
      Raise;
    End;
  End;

End;

Procedure TFrmProduct.DelCategoryName(CName: String); //删除类别名称
Var
  Category: String;
Begin
  If Copy(CName, length(CName), 1) = '\' Then
    Category := Copy(CName, 1, length(CName) - 1)
  Else
    Category := CName;

  With adqQuery Do Begin
    Close;
    Sql.Clear;
    Sql.Add('Delete 产品类别 where ( (类别名称 like ''' + Category + '\%'') or ');
    Sql.Add('(类别名称=''' + Category + ''')  )');
    If FCategoryMode = 1 Then
      Sql.Add(' And (是否自定义=1) ');

    Try
      ExecSQL;
    Except
      Raise;
    End;
  End;

End;

Procedure TFrmProduct.ActAddSubDirExecute(Sender: TObject);
Var
  CurNode, NewNode: Tfctreenode;
  NewCategory, ppPath: String;
Begin
  If tvCategory.Selected <> Nil Then Begin
    CurNode := tvCategory.Selected;
    If CurNode = Nil Then
      ppPath := ''
    Else
      ppPath := CurNode.Path;

    NewCategory := ShowAddCategory(ppPath, self);

    If NewCategory <> '' Then Begin
      NewNode := tvCategory.Items.CreateNodeByPath(Nil, NewCategory,
        NewCategory, 9, 10);
      tvCategory.Selected := NewNode;
      AddCategoryName(NewCategory);
    End;
  End;

End;

Procedure TFrmProduct.ActDelDirExecute(Sender: TObject);
Var
  CurNode: TfcTreeNode;
  CName, SqlStr: String;
  w: word;
Begin
  If tvCategory.Selected <> Nil Then Begin
    w := Application.MessageBox('是否删除当前产品类别?' + #13 + '警告:如果选择"是",那么对应的子类及相关产品信息都将被删除.', pchar(Caption), MB_YESNO + MB_ICONQUESTION);
    Case w Of
      idyes: ;
      idNo: Exit;
    End;

    CurNode := tvCategory.Selected;
    CName := CurNode.Path;
    tvCategory.Items.Delete(CurNode);
    DelCategoryName(CName);

    If Copy(CName, length(CName), 1) = '\' Then
      CName := Copy(CName, 1, length(Cname) - 1);

    //删除相关的厂家价格信息
    With AdqQuery Do Begin
      SqlStr := 'Delete 厂家价格 ';
      SqlStr := SqlStr + 'where 产品编号 in ( Select 产品编号 from 产品表 ';
      If FCategoryMode = 0 Then
        SqlStr := SqlStr + ' Where (类别 =''' + CName + ''') or (类别 like ''' + CName + '\%'')  )'
      Else
        SqlStr := SqlStr + ' Where (类别2 =''' + CName + ''') or (类别2 like ''' + CName + '\%'')  )';
      Close;
      Sql.Clear;
      Sql.Add(SqlStr);
      ExecSql;
    End;
    //删除产品信息
    With AdqQuery Do Begin
      SqlStr := 'Delete 产品表 ';
      If FCategoryMode = 0 Then
        SqlStr := SqlStr + ' Where (类别 =''' + CName + ''') or (类别 like ''' + CName + '\%'')'
      Else
        SqlStr := SqlStr + ' Where (类别2 =''' + CName + ''') or (类别2 like ''' + CName + '\%'')';

      Close;
      Sql.Clear;
      Sql.Add(SqlStr);
      ExecSql;
    End;
  End;
End;

Procedure TFrmProduct.ToolButton14Click(Sender: TObject);
Begin
  Close;
End;

Procedure TFrmProduct.tvCategoryChange(TreeView: TfcCustomTreeView;
  Node: TfcTreeNode);
Var
  SqlStr: String;
  sPath: String;
  OldCur: TCursor;
  UseBM: String;
Begin
  If Node = Nil Then exit;
  sPath := trim(Node.Path);
  If Copy(sPath, length(sPath), 1) = '\' Then
    sPath := Copy(sPath, 1, length(sPath) - 1);

  OldCur := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  Try

    PanelWait.Visible := True;
    Application.ProcessMessages;
    PanelWait.Refresh;
    With adsProduct Do Begin
      Close;
      SqlStr := 'Select * from 产品表 ';
      If IsAdmin Then
        UseBM := ''
      Else
        UseBM := ';' + Pbmmc + ';';

      If FCategoryMode = 0 Then
        SqlStr := SqlStr + ' Where ((类别 =''' + sPath + ''') or (类别 like ''' + sPath + '\%''))'
      Else
        SqlStr := SqlStr + ' Where ((类别2 =''' + sPath + ''') or (类别2 like ''' + sPath + '\%'')';

      If UseBM <> '' Then
        SqlStr := SqlStr + ' and (使用部门 like ''%' + UseBM + '%'')';

      CommandText := SqlStr;
      Application.ProcessMessages;
      Open;
    End;
  Finally
    PanelWait.Visible := False;
    Screen.Cursor := OldCur;
  End;
End;

Procedure TFrmProduct.tvCategoryChanging(TreeView: TfcCustomTreeView;
  Node: TfcTreeNode; Var AllowChange: Boolean);
Var
  w: word;
Begin
  adsProduct.AfterScroll := Nil;

  If AdsProduct.Active = False Then exit;
  If (AdsProduct.State = dsInsert) Or (AdsProduct.State = dsEdit) Then AdsProduct.Post;
  Exit;

  If ActSave.Enabled = False Then exit;
  w := Application.MessageBox('数据已经改变,是否保存?', pchar(Caption), MB_YESNOCANCEL + MB_ICONQUESTION);
  Case w Of
    idyes: ActSave.Execute;
    idNo: ;
    idCancel: Begin
        AllowChange := False;
        Exit;
      End;
  End;
  AllowChange := True;

End;

Procedure TFrmProduct.FormCreate(Sender: TObject);
Begin
  FModifiedData := 1;
  FCategoryMode := 0; //
End;

Procedure TFrmProduct.adsProductAfterEdit(DataSet: TDataSet);
Begin
  If FModifiedData = 1 Then Begin
    ActSave.Enabled := True;
  End;
End;

Procedure TFrmProduct.adsProductAfterDelete(DataSet: TDataSet);
Begin
  If FModifiedData = 1 Then Begin
    ActSave.Enabled := True;
  End;

End;

Procedure TFrmProduct.adsProductNewRecord(DataSet: TDataSet);
Var
  category: String;
Begin
  If FModifiedData = 1 Then Begin
    ActSave.Enabled := True;
  End;

  With DataSet Do Begin
    Edit;
    category := trim(tvCategory.Selected.Path);
    If copy(category, length(category), 1) = '\' Then
      category := copy(category, 1, length(category) - 1);
    If FCategoryMode = 0 Then
      FieldByname('类别').AsString := Category
    Else
      FieldByname('类别2').AsString := Category;

    FieldByname('使用部门').AsString := ';' + Pbmmc + ';';
  End;

End;

Procedure TFrmProduct.adsProductAfterClose(DataSet: TDataSet);
Begin
  ActSave.Enabled := False;
  ActAddPro.Enabled := False;
  ActDelPro.Enabled := False;
  AdsPrice.Close;

  ActAddPrice.Enabled := False;
  ActDelPrice.Enabled := False;
End;

Procedure TFrmProduct.ActSaveExecute(Sender: TObject);
Begin
  Try
    With adsProduct Do Begin
      If (State = dsInsert) Or (State = dsEdit) Then Post;
      {   Connection.BeginTrans;
         UpdateBatch;
         Connection.CommitTrans;
         }
    End;
    ActSave.Enabled := False;
  Except
    Raise;
    //  AdsProduct.Connection.RollbackTrans;
      {
      Showmessage('保存数据失败!'
      adsProduct.FilterGroup := fgConflictingRecords;
      AdsProduct.Connection.RollbackTrans;
      }
  End;
End;

Procedure TFrmProduct.ActAddProExecute(Sender: TObject);
Begin
  ShowProductEditDlg(FModifiedData, 1);
End;

Procedure TFrmProduct.ActDelProExecute(Sender: TObject);
Var
  w: word;
  SqlStr: String;
Begin
  With AdsProduct Do Begin
    If RecordCount = 0 Then exit;
    w := Application.MessageBox('是否删除当前产品信息?', pchar(Caption), MB_YESNO + MB_ICONQUESTION);
    Case w Of
      idyes: Begin
          With AdqQuery Do Begin
            SqlStr := 'Delete 厂家价格 ';
            SqlStr := SqlStr + ' Where 产品编号=''' + Self.AdsProduct.FieldByname('产品编号').asstring + '''';
            Close;
            Sql.Clear;
            Sql.Add(SqlStr);
            ExecSql;
          End;
          Delete;
        End;
      idNo: Exit;
    End;
  End;
End;

Procedure TFrmProduct.ActAddPriceExecute(Sender: TObject);
Begin
  If Not chkShowPrice.Checked Then exit;
  ShowProductPriceDlg(FModifiedData, 1);
End;

Procedure TFrmProduct.ActDelPriceExecute(Sender: TObject);
Var
  w: word;
Begin
  If Not chkShowPrice.Checked Then exit;
  With adsPrice Do Begin
    If RecordCount = 0 Then exit;
    w := Application.MessageBox('是否删除当前产品价格信息?', pchar(Caption), MB_YESNO + MB_ICONQUESTION);
    Case w Of
      idyes: Delete;
      idNo: Exit;
    End;
  End;

End;

Procedure TFrmProduct.GridProductDBTableView1DblClick(Sender: TObject);
Begin
  If (AdsProduct.Active) Then
    If (AdsProduct.RecordCount > 0) Then
      ShowProductEditDlg(FModifiedData, 2);
End;

Procedure TFrmProduct.FormCloseQuery(Sender: TObject;
  Var CanClose: Boolean);
Var
  w: word;
Begin
  If AdsProduct.Active = False Then exit;
  If (AdsProduct.State = dsInsert) Or (AdsProduct.State = dsEdit) Then AdsProduct.Post;
  AdsPrice.Prepared := False;
  AdqTemp.Prepared := False;

  Exit;

  If ActSave.Enabled = False Then exit;
  w := Application.MessageBox('数据已经改变,是否保存?', pchar(Caption), MB_YESNOCANCEL + MB_ICONQUESTION);
  Case w Of
    idyes: ActSave.Execute;
    idNo: ;
    idCancel: Begin
        CanClose := False;
        Exit;
      End;
  End;
  Canclose := True;
  If Visible Then Self.Visible := False;
End;

Procedure TFrmProduct.adsPriceNewRecord(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('产品编号').AsString := AdsProduct.FieldByName('产品编号').AsString;
    FieldByName('中文名称').AsString := AdsProduct.FieldByName('中文名称').AsString;
  End;
End;

Procedure TFrmProduct.adsPriceAfterOpen(DataSet: TDataSet);
Begin
  ActAddPrice.Enabled := True;
  ActDelPrice.Enabled := True;
End;

Procedure TFrmProduct.adsPriceAfterClose(DataSet: TDataSet);
Begin
  ActAddPrice.Enabled := False;
  ActDelPrice.Enabled := False;

End;

Procedure TFrmProduct.GridPriceDBTableView1DblClick(Sender: TObject);
Begin
  If (AdsPrice.Active) Then
    If (AdsPrice.RecordCount > 0) Then
      ShowProductPriceDlg(FModifiedData, 2);

End;

Procedure TFrmProduct.adsProductAfterScroll11(DataSet: TDataSet);
Begin
  If Not chkShowPrice.Checked Then exit; //2003-06-24
  AdsPrice.Close;
  If (DataSet.RecordCount = 0) Or (DataSet.Active = False) Then Exit;
  AdsPrice.Parameters.ParamByName('CPBH').Value := DataSet.FieldByName('产品编号').AsString;
  AdsPrice.Open;

End;

Procedure TFrmProduct.tvCategoryExit(Sender: TObject);
Begin
  If (AdsProduct.Active) = False Then exit;
  AdsProduct.AfterScroll := adsProductAfterScroll11;
  If (AdsProduct.RecNo <= 1) Then
    adsProductAfterScroll11(AdsProduct);

End;

Procedure TFrmProduct.adsPriceBeforePost(DataSet: TDataSet);
Begin
  With DataSet Do Begin
    Edit;
    FieldByName('产品编号').AsString := AdsProduct.FieldByName('产品编号').AsString;
    FieldByName('中文名称').AsString := AdsProduct.FieldByName('中文名称').AsString;
  End;

End;

Procedure TFrmProduct.adsProductBeforePost(DataSet: TDataSet);
//var   Oldbh,NewBH:string;

Function ProductBHS: String;
  Var
    i: integer;
    R: String;
  Begin
    R := ';';
    For i := 0 To High(CPUniqueFields) Do
      R := R + adsProduct.fieldbyname(CPUniqueFields[i]).AsString + ';';
    Result := R;
  End;
Begin
  With DataSet Do Begin
    Edit;
    FieldByname('编号列表').AsString := ProductBHS;
  End;

  {
  if DataSet.fieldbyname('产品编号').OldValue =null then OldBh:='';
  Oldbh:=DataSet.fieldbyname('产品编号').OldValue;
  NewBH:=DataSet.fieldbyname('产品编号').AsString;
  if trim(OldBH)=trim(NewBH) then exit;
  }
  If Not chkShowPrice.Checked Then Begin
    {  adqtemp.Close;
      adqtemp.Parameters.ParamByName('CPNewBH').Value:=NewBH;
      adqtemp.Parameters.ParamByName('CPOldBH').Value:=OldBH;
      adqtemp.Parameters.ParamByName('CPMC').Value:=AdsProduct.FieldByName('中文名称').AsString;
      adqtemp.ExecSql;
      }
    exit;
  End;

  With adsPrice Do Begin
    If Active = false Then exit;
    DisableControls;
    First;
    While Not eof Do Begin
      Edit;
      FieldByName('产品编号').AsString := AdsProduct.FieldByName('产品编号').AsString;
      FieldByName('中文名称').AsString := AdsProduct.FieldByName('中文名称').AsString;
      Post;
      Next;
    End;
    EnableControls;
  End;
End;

Procedure TFrmProduct.SBtnByStandClick(Sender: TObject);
Begin
  RefreshTree;
End;

Procedure TFrmProduct.SBtnByCustomClick(Sender: TObject);
Begin
  RefreshTree(1);
End;

Procedure TFrmProduct.adsProductAfterOpen(DataSet: TDataSet);
Begin
  ActAddPro.Enabled := True;
  ActDelPro.Enabled := True;
End;

Procedure TFrmProduct.chkShowPriceClick(Sender: TObject);
Begin
  If chkShowPrice.Checked Then
    adsProductAfterScroll11(AdsProduct)
  Else
    AdsPrice.Close;

End;

Procedure TFrmProduct.mnuRenameClick(Sender: TObject);
Var
  NewName, OldName: String;
  ClickedOK: Boolean;
  SelNode: Tfctreenode;
  curPath, OldPath, cPath, NewPath, SSqL: String;
  i, p: integer;
Begin
  SelNode := tvCategory.Selected;
  If SelNode = Nil Then exit;
  OldName := trim(SelNode.Text);
  NewName := OldName;
  curPath := SelNode.Path;

  If Copy(CurPath, length(CurPath), 1) = '\' Then
    CurPath := Copy(CurPath, 1, length(CurPath) - 1);
  OldPath := CurPath;

  ClickedOK := InputQuery('类别重命名', '原类别:' + OldName, NewName);
  If ClickedOK Then Begin
    If (UpperCase(OldName) = UpperCase(NewName))
      Or (trim(NewName) = '') Then exit;
    NewName := trim(NewName);
    SelNode.Text := NewName;
    p := 0;
    For i := 1 To length(curPath) Do
      If curPath[i] = '\' Then p := i;
    If p = 0 Then
      SelNode.Path := NewName
    Else
      SelNode.Path := Copy(curPath, 1, p) + NewName;

    CurPath := SelNode.Path;

    Showmessage(SelNode.Text + #13 + SelNode.Path + #13 + CurPath);

    With adsExecSQL Do Begin
      Close;
      SSqL := 'Select 产品编号,产品类别 from 产品表 where ( (类别名称 like ''' + CurPath + '\%'') or ';
      SSql := SSql + '(类别名称=''' + CurPath + ''')  )';
      If FCategoryMode = 1 Then
        SSql := SSql + ' And (是否自定义=1) ';
      CommandText := SSql;
      Try
        Open;
        While Not eof Do Begin
          cPath := Fields[1].AsString;
          //               p:=0;
          p := pos(cPath, OldPath);
          If p > 0 Then Begin
            Edit;
            If cpath = oldpath Then
              Fields[1].AsString := CurPath
            Else Begin
              NewPath := CurPath + '\' + Copy(cPath, p + length(OldPath) + 1, length(cPath));
              Fields[1].AsString := NewPath;
            End;
            Post;
          End;
        End;
      Except
        Raise;
      End;
    End;
    With AdsExecSQL Do Begin
      Try
        Connection.BeginTrans;
        UpdateBatch;
        Connection.CommitTrans;
      Except
        Connection.RollbackTrans;
        Raise;
        Exit;
      End;
    End;

    SBtnByStand.Click;
    tvCategory.Selected := SelNode;
  End;

End;

Procedure TFrmProduct.tvCategoryDblClick(TreeView: TfcCustomTreeView;
  Node: TfcTreeNode; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
Begin
  //   if Node<>nil then  showmessage(Node.Text+#13+Node.Path);
End;

Procedure TFrmProduct.N3Click(Sender: TObject);
Var
  R: String;
  UsedDept: String;
  SelectNode: TfcTreeNode;
  Category: String;
Begin
  SelectNode := tvCategory.Selected;
  If SelectNode = Nil Then exit;
  Category := SelectNode.Path;
  If Copy(Category, length(Category), 1) = '\' Then
    Category := Copy(Category, 1, length(Category) - 1);

  UsedDept := GetFldValue('产品类别', '使用部门', '类别名称=''' + Category + '''');
  R := SelectDept(Self, UsedDept);
  If (R = '') Or (R = UsedDept) Then exit;
  With adqtemp Do Begin
    Close;
    Sql.Add(' Update 产品类别 Set 使用部门=''' + R + '''');
    Sql.Add(' Where ((类别名称 =''' + Category + ''') or (类别名称 like ''' + Category + '\%''))');
    ExecSql;
  End;

  With adqtemp Do Begin
    Close;
    Sql.Add(' Update 产品表 Set 使用部门=''' + R + '''');
    If FCategoryMode = 0 Then
      Sql.Add(' Where ((类别 =''' + Category + ''') or (类别 like ''' + Category + '\%''))')
    Else
      Sql.Add(' Where ((类别2 =''' + Category + ''') or (类别2 like ''' + Category + '\%''))');

    ExecSql;
  End;

End;

Procedure TFrmProduct.PopupMenu1Popup(Sender: TObject);
Begin
  PgtReNameMnu.Enabled := tvCategory.Selected <> Nil;
End;

Procedure TFrmProduct.ChangLbToNewLb(OldPath, NewPath: String);
Var
  Qry: TAdoQuery;
  aOldPath: String;
Begin
  Qry := TAdoQuery.Create(Self);
  Qry.Connection := SvData.AdoC;
  Qry.LockType := ltBatchOptimistic;
  If Copy(OldPath, Length(OldPath), 1) = '\' Then
    aOldPath := Copy(OldPath, 1, Length(OldPath) - 1)
  Else
    aOldPath := aOldPath + '\';
  Try
    Qry.SQL.Clear;
    Qry.SQL.Add('Update 产品类别');
    Qry.SQL.Add('Set 类别名称=''' + NewPath + '''');
    Qry.SQL.Add('Where 类别名称=''' + OldPath + '''');
    Qry.SQL.Add(' Or 类别名称=''' + aOldPath + '''');
    Qry.SQL.Add('');

    Qry.SQL.Add('Update 产品表');
    Qry.SQL.Add('Set 类别=''' + NewPath + '''');
    Qry.SQL.Add('Where 类别=''' + OldPath + '''');
    Qry.SQL.Add(' Or 类别=''' + aOldPath + '''');
    Qry.SQL.Add('');

    Qry.ExecSQL;

    If Qry.Active Then Qry.Close;

  Finally
    Qry.Free;
  End;

End;

Procedure TFrmProduct.CngLbName(Node: TFcTreeNode; Level: Integer; alevelTxt: String);
Var
  i: Integer;
  List: TStringList;
  OldPath, NewPath: String;
  child: TFcTreeNode;
Begin
  List := TStringList.Create;
  Try
    OldPath := Node.Path;
    SetStrToList(OldPath, List);
    If List.Count > Level Then
      List.Strings[Level] := ALevelTxt;
    NewPath := '';
    For i := 0 To List.Count - 1 Do Begin
      If Trim(NewPath) <> '' Then NewPath := NewPath + '\';
      NewPath := NewPath + List.Strings[i];
    End;
    ChangLbToNewLb(OldPath, NewPath);

    Node.Path := NewPath;
    For i := 0 To Node.Count - 1 Do Begin
      Child := Node.Item[i];
      CngLbName(Child, Level, alevelTxt);
    End;
  Finally
    List.Free;
  End;
End;

Procedure TFrmProduct.PgtReNameMnuClick(Sender: TObject);
Var
  OldTxt, NewTxt: String;
Begin
  If tvCategory.Selected = Nil Then Exit;
  OldTxt := tvCategory.Selected.Text;
  NewTxt := '';
  If MyInputQuery('修改类别', '原类别:' + OldTxt, NewTxt) = False Then Exit;
  If (Trim(OldTxt) = Trim(NewTxt)) Or (Trim(NewTxt) = '') Then Exit;
  tvCategory.Selected.Text := NewTxt;
  cngLbName(tvCategory.Selected, tvCategory.Selected.Level, NewTxt);
  tvCategory.OnChange(tvCategory, tvCategory.Selected);
End;

End.

