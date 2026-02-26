Unit uGSSelectMasterDetail;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxEdit,
  DB, cxDBData, StdCtrls, Buttons, CheckLst, ExtCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxGridCustomPopupMenu,
  cxGridPopupMenu, ADODB, Menus, cxDataStorage, cxCurrencyEdit, cxSplitter;

Type
  TFrmSelectMasterDetail = Class(TForm)
    cxGridPopupMenu: TcxGridPopupMenu;
    Panel1: TPanel;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    AdsDetail: TADODataSet;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    Panel3: TPanel;
    GridDetail: TcxGrid;
    TVDetail: TcxGridDBTableView;
    LevelDetail: TcxGridLevel;
    GridMaster: TcxGrid;
    TVMaster: TcxGridDBTableView;
    LevelMaster: TcxGridLevel;
    AdsMaster: TADODataSet;
    dsMaster: TDataSource;
    dsDetail: TDataSource;
    cxSplitter2: TcxSplitter;
    Panel4: TPanel;
    PanelMK: TPanel;
    STMaster: TStaticText;
    PanelDK: TPanel;
    CheckList: TListBox;
    Panel2: TPanel;
    btnMoveRight: TButton;
    btnMoveLeft: TButton;
    Button1: TButton;
    Button2: TButton;
    Procedure btnMoveRightClick(Sender: TObject);
    Procedure N1Click(Sender: TObject);
    Procedure N2Click(Sender: TObject);
    Procedure FormDestroy(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure AdsMasterAfterScroll(DataSet: TDataSet);
    procedure ListBox1DblClick(Sender: TObject);
    procedure btnMoveLeftClick(Sender: TObject);
  Private
    { Private declarations }
    FMasterKey:String;
    FDetailKey:String;
    FSQL:String;
    FDetailConstSQL:String;
    FDateField:String;
    FMasterTBl:String;
    FDetailTbl:string;
  Public
    { Public declarations }
  End;

         //给出连接对象,主表名，从表名,主表字段列表,从表字段列表,
         //主表键，从表键，主表条件,主表日期字段,返回得到字段的多个值 TStringList.text; 第0项是主表返回的值
function Z_GSMasterDetail(Const Connecter:TADOConnection;Const MMTblName,DTblName,MFNames,DFNames:String;
                          Const KeyMFName,KeyDFname:String;
                          MasterCondition:String='';MDateField:String=''):String;

Var
  FrmSelectMasterDetail: TFrmSelectMasterDetail;

Implementation

Uses Sv_Data;

{$R *.dfm}

         //给出连接对象,主表名，从表名,主表字段列表,从表字段列表,
         //主表键，从表键，主表条件,主表日期字段,返回得到字段的多个值 TStringList.text; 第0项是主表返回的值
function Z_GSMasterDetail(Const Connecter:TADOConnection;Const MMTblName,DTblName,MFNames,DFNames:String;
                          Const KeyMFName,KeyDFname:String;
                          MasterCondition:String='';MDateField:String=''):String;
var GSForm:TFrmSelectMasterDetail;
    Str,FldName:String;
    i:integer;
    cxColumn:TcxGridDBColumn;
    TT:TStrings;
begin
   Result:='';
   GSForm:=TFrmSelectMasterDetail.Create(nil);
   TT:=TStringList.Create;
   try
      Str:='';


      with GSForm do begin
         FMasterKey:=KeyMFName;
         FDetailKey:=KeyDFName;
         FDateField:=MDateField;
         FMasterTbl:=MMTblName;
         FDetailTbl:=DTblName;
         
         with AdsMaster do begin
            Connection:=Connecter;
            Close;
            if MFNames='*' then
               Str:='select * from ['+MMTblName+']'
            else
               Str:='Select '+MFNames+' From ['+MMTblName+']';
            if MasterCondition<>'' then
               Str:=Str+' Where '+MasterCondition;
            CommandText:=Str;
            Open;
         end;

         FSQL:=Str;

         //LabelKey.Caption:=FKeyField;
         PanelMK.Caption:=FMasterKey;
         PanelDK.Caption:=FDetailKey;

         for i:=0 to AdsMaster.Fields.Count-1 do begin
             FldName:=uppercase(AdsMaster.fields[i].FullName);
             If (AdsMaster.Fields[i].DataType<>ftGuid) then begin //(FldName<>'ID') and
                cxColumn:=TVMaster.CreateColumn;
                cxColumn.DataBinding.FieldName:=FldName;
                cxColumn.Width:=100;
             End;
         end;


         //设置从表
         with AdsDetail do begin
            Connection:=Connecter;
            Close;
            if DFNames='*' then begin
               Str:='select top 0 * from ['+Dtblname+']';
               FDetailConstSQL:='select  * from ['+Dtblname+']';
            end
            else begin
               Str:='Select Top 0 '+DFNames+' From ['+Dtblname+']';
               FDetailConstSQL:='Select '+DFNames+' From ['+Dtblname+']';
            end;
            CommandText:=Str;
            Open;
         end;

         for i:=0 to AdsDetail.Fields.Count-1 do begin
             FldName:=uppercase(AdsDetail.fields[i].FullName);
             If (AdsDetail.Fields[i].DataType<>ftGuid) then begin //(FldName<>'ID') and
                cxColumn:=TVDetail.CreateColumn;
                cxColumn.DataBinding.FieldName:=FldName;
                cxColumn.Width:=100;
             End;
         end;


         if ShowModal=mrOk then begin
            if (AdsMaster.Active) and  (AdsMaster.RecordCount>0) then
                TT.Add(AdsMaster.fieldbyname(KeyMFName).AsString);
            if (AdsDetail.Active) then begin
               AdsDetail.First;
               while not AdsDetail.eof do begin
                  TT.Add(AdsDetail.fieldbyname(KeyDFName).AsString);
                  AdsDetail.Next;
               end;
            end ;
            Result:=TT.Text;
         end
         else
            Result:='';
      end;
   finally
      TT.Free;
      GSForm.Free;
   end;

end;

Procedure TFrmSelectMasterDetail.btnMoveRightClick(Sender: TObject);
Var
  CurBH: String;
  i: integer;
Begin
  If (AdsDetail.Active) And (AdsDetail.RecNo > 0) Then
  Begin
    CurBH := trim(AdsDetail.fieldbyname(FDetailKey).Asstring );
    If (CheckList.Items.IndexOf(CurBH) = -1) And (trim(CurBH) <> '') Then
    Begin
      CheckList.Items.Clear;
      i := CheckList.Items.Add(CurBH);
     // CheckList.Checked[i] := True;
    End;
  End;
End;

Procedure TFrmSelectMasterDetail.N1Click(Sender: TObject);
Var
  i: integer;
  CurBH:String;
Begin
  with AdsDetail do begin
     First;
     while not eof do begin
        CurBH := trim(AdsDetail.fieldbyname(FDetailKey).Asstring );
        If (CheckList.Items.IndexOf(CurBH) = -1) And (trim(CurBH) <> '') Then
        Begin
          i := CheckList.Items.Add(CurBH);
         // CheckList.Checked[i] := True;
        End;
        Next;
     end;
  end;

End;

Procedure TFrmSelectMasterDetail.N2Click(Sender: TObject);
Begin
  while CheckList.Items.Count>0 do
      CheckList.items.Delete(0);

End;

Procedure TFrmSelectMasterDetail.FormDestroy(Sender: TObject);
Begin
  // TVContractDetail.SaveToIni;
End;

Procedure TFrmSelectMasterDetail.FormShow(Sender: TObject);
var ss:String;
begin
//   STMaster.Caption:='';
   if Not AdsDetail.IsEmpty then begin
      STMaster.Caption:=Trim(AdsDetail.fieldbyname(FMasterKey).AsString );
      with AdsDetail do begin
         Close;
         if FDetailConstSQL<>'' then begin
            ss:= FDetailConstSQL+' where '+FMasterKey+'='''+
                       AdsDetail.fieldByname(FMasterKey).AsString +'''';
            CommandText:= ss;
            Open;
         end;
      end;
   end;

End;

procedure TFrmSelectMasterDetail.FormCreate(Sender: TObject);
begin
   FMasterKey:='';
   FDetailKey:='';
   FDateField:='';
   FMasterTbl:='';
   FDetailTbl:='';

   FDetailConstSQL:='';
end;

procedure TFrmSelectMasterDetail.AdsMasterAfterScroll(DataSet: TDataSet);
var ss:String;
begin

   N2.Click;
   if Not DataSet.IsEmpty then begin
      STMaster.Caption:=Trim(DataSet.fieldbyname(FMasterKey).AsString );
      with AdsDetail do begin
         Close;
         if FDetailConstSQL<>'' then begin
            ss:= FDetailConstSQL+' where '+FMasterKey+'='''+
                       DataSet.fieldByname(FMasterKey).AsString +'''';
            CommandText:= ss;
            Open;
         end;
      end;
   end;

end;

procedure TFrmSelectMasterDetail.ListBox1DblClick(Sender: TObject);
begin
  If CheckList.Items.Count > 0 Then
  Begin
    If (CheckList.ItemIndex > -1)  Then
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;

end;

procedure TFrmSelectMasterDetail.btnMoveLeftClick(Sender: TObject);
begin
  If CheckList.Items.Count > 0 Then
  Begin
    If (CheckList.ItemIndex > -1)  Then
      CheckList.Items.Delete(CheckList.ItemIndex);
  End;

end;

End.
