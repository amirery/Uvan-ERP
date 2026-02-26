Unit Set_MustInput;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, RXCtrls, ExtCtrls, AutoPnl, ComCtrls, CheckLst, DB,
  ADODB, Buttons, BTOdeum, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxGraphics;

Type
  TFrmMustInput = Class(TForm)
    AutoPanel1: TAutoPanel;
    Image1: TImage;
    RxLabel1: TRxLabel;
    TblLbl: TRxLabel;
    PropLbl1: TLabel;
    AutoPanel2: TAutoPanel;
    AutoPanel3: TAutoPanel;
    Header1: THeaderControl;
    Chk1: TCheckListBox;
    Pnl: TAutoPanel;
    Chk2: TCheckListBox;
    Btn1: TSpeedButton;
    Btn2: TSpeedButton;
    Btn3: TSpeedButton;
    Btn4: TSpeedButton;
    OkBtn: TBitBtn;
    ExitBtn: TBitBtn;
    PropLbl: TLabel;
    TblBox: TcxComboBox;
    ApplyBtn: TBitBtn;
    Procedure FormShow(Sender: TObject);
    Procedure Header1SectionResize(HeaderControl: THeaderControl;
      Section: THeaderSection);
    Procedure Btn1Click(Sender: TObject);
    Procedure Btn2Click(Sender: TObject);
    Procedure Chk1Click(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure Btn3Click(Sender: TObject);
    Procedure Btn4Click(Sender: TObject);
    Procedure Chk1ClickCheck(Sender: TObject);
    Procedure Chk2ClickCheck(Sender: TObject);
    Procedure Chk2DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; Var Accept: Boolean);
    Procedure Chk2DragDrop(Sender, Source: TObject; X, Y: Integer);
    Procedure Chk1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; Var Accept: Boolean);
    Procedure Chk1DragDrop(Sender, Source: TObject; X, Y: Integer);
    Procedure OkBtnClick(Sender: TObject);
    Procedure FormResize(Sender: TObject);
    procedure TblBoxPropertiesChange(Sender: TObject);
    procedure ApplyBtnClick(Sender: TObject);
  Private
    { Private declarations }
    procedure SetLinkProp;   //分表列表
    Procedure ResetWidth; //重新设置宽度
    Procedure InitItem; //初始化列表
    Procedure FreshBtn; //刷新按钮状态
  Public
    { Public declarations }
    TblNotExist: Boolean; //数据表是不存在的!,此情况处理特殊情况
    FTblName: String; //设置的表
    FPropName: String; //属性名
    FExt: String; //扩展的表属性
  End;

Function CheckMustInput(aOwner: TForm; DbTblName: String; ChkDataSet: TDataSet; DefaFlds: String = ''): Boolean; //检查必须输入的值
Function SetMustFld(TblName: String; PropName: String = ''; Ext: String = ''; aTblNotExist: Boolean = False): Boolean; //设置必填字段
Function PropNameFormat(TblName: String; Ext: String = ''): String; //返回格式化的属性名
Procedure WarnMustInPut(aOwner: TForm; Fld: String); //警告必须输入数据
Function GetMustFlds(tblName:string;Ext:string=''):string;  //返回必填字段列表

Var
  FrmMustInput: TFrmMustInput;

Implementation

Uses Sv_Data, MyPublic, Set_Color;

{$R *.dfm}

Function SetMustFld(TblName: String; PropName: String = ''; Ext: String = ''; aTblNotExist: Boolean = False): Boolean; //设置必填字段
Begin
  With TFrmMustInput.Create(Application) Do Begin
    FTblName := TblName; //设置的表
    FPropName := PropName; //属性名
    TblNotExist := aTblNotExist; //数据表是否存在!,此情况处理特殊情况 ;默认是存在的
    FExt := Ext; //扩展的表属性
    Result := ShowModal = MrOK;
    Free;
  End;
End;

Function PropNameFormat(TblName: String; Ext: String = ''): String; //返回格式化的属性名
Var
  vs: String;
Begin
  TblName := Trim(TblName);
  Ext := Trim(Ext);
  Vs := '[' + TblName + ']必填字段';
  If Ext <> '' Then Vs := Vs + '-' + Ext;
  Result := Vs;
End;

Procedure WarnMustInPut(aOwner: TForm; Fld: String); //警告必须输入数据
Var
  i: Integer;
  Cmp: TComponent;
  Bt:TBTBeeper;
Begin
  Bt:=TBTBeeper.Create(Nil);
  Bt.PlayPresetSound(psOK);
  Bt.Free ;
  MessageError('您必须输入字段[' + Fld + ']的值');
  With aOwner Do Begin
    Cmp := Nil;
    For i := 0 To ComponentCount - 1 Do Begin
      If PropertyExist(Components[i], 'DataField') Then Begin
        cmp := Components[i];
        Break;
      End;
      If PropertyExist(Components[i], 'DataBinding.DataField') Then Begin
        cmp := Components[i];
        Break;
      End;
    End;
    If Assigned(Cmp) And (Cmp Is TWinControl) Then Begin
      If (Cmp As TWinControl).CanFocus Then
        (Cmp As TWinControl).SetFocus;
    End;
  End;
End;

Function CheckMustInput(aOwner: TForm; DbTblName: String; ChkDataSet: TDataSet; DefaFlds: String = ''): Boolean; //检查必须输入的值
Var
  KeyStr: String;
  MustFlds, Fld: String;
  List: TStrings;
  i: Integer;
Begin
  Result := False;
  KeyStr := PropNameFormat(DbTblName);
  //DefaFlds:='客户简称,客户名称,国别,客户电话,客户传真,客户联系人,业务员名称';
  MustFlds := Get_Prop(KeyStr, DefaFlds);
  List := TStringList.Create;
  Try
    SetStrtoList(MustFlds, List);
    For I := 0 To List.Count - 1 Do Begin
      Fld := List.Strings[i];
      With ChkDataSet Do Begin
        If (FindField(Fld) <> Nil) And (Trim(FieldByName(Fld).AsString) = '') Then Begin
          WarnMustInPut(aOwner, Fld); //警告必须输入数据
          Result := True;
          Break;
        End;
      End;
    End;
  Finally
    List.Free;
  End;
End;

Function GetMustFlds(tblName:string;Ext:string=''):string;  //返回必填字段列表
Var
  KeyStr: String;
  MustFlds: String;
Begin
  KeyStr := PropNameFormat(tblName,Ext);
  MustFlds := Get_Prop(KeyStr, '');
  Result := MustFlds;
End;

Procedure TFrmMustInput.ResetWidth; //重新设置宽度
Var
  AllWid: Integer;
Begin
  allWid := Header1.Width;
  AllWid := AllWid - Header1.Sections[0].Width - Header1.Sections[1].Width;
  Chk1.Width := Header1.Sections[0].Width + 1;
  Pnl.Width := Header1.Sections[1].Width - 2;
  Header1.Sections[2].Width := AllWid + 1;
End;

Procedure TFrmMustInput.FreshBtn; //刷新按钮状态
Begin
  Btn1.Enabled := Chk1.ItemIndex <> -1;
  Btn2.Enabled := Chk1.Items.Count > 0;
  Btn3.Enabled := Chk2.ItemIndex <> -1;
  Btn4.Enabled := Chk2.Items.Count > 0;
End;

procedure TFrmMustInput.SetLinkProp;   //分表列表
begin
  SetStrToList(FTblName,TblBox.Properties.Items);
  TblBox.ItemIndex:=0;
  FTblName:=TblBox.Properties.Items[0];
  FPropName := PropNameFormat(FTblName, FExt);
  PropLbl.Caption := FPropName;
end;

Procedure TFrmMustInput.FormShow(Sender: TObject);
Begin
  ResetWidth; //重新设置宽度
  SetLinkProp;   //分表列表
  InitItem; //初始化列表
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Header1SectionResize(HeaderControl: THeaderControl;
  Section: THeaderSection);
Begin
  ResetWidth; //重新设置宽度
End;

Procedure TFrmMustInput.InitItem; //初始化列表
Var
  I, Idx: Integer;
  Fld, Flds, S: String;
  Qry: TAdoQuery;
Begin
  Chk1.Items.Clear;
  Chk2.Items.Clear;
  Flds := Get_Prop(FPropName, '');
  Flds := ';' + Flds + ';';
  If Pos(',', Flds) > 0 Then Begin
    s := '';
    For i := 1 To Length(Flds) Do Begin
      If Flds[i] = ',' Then
        s := s + ';'
      Else
        s := s + Flds[i];
    End;
    Flds := s;
  End;
  If TblNotExist = False Then Begin //数据表是不存在的!,此情况处理特殊情况
    Qry := TAdoQuery.Create(Self);
    Try
      Qry.Connection := SvData.ADOC;
      Qry.SQL.Text := 'Select Top 0 * From ' + FTblName;
      Try
        With Qry Do Begin
          Open;
          For i := 0 To FieldCount - 1 Do Begin
            If Fields[i].DataType In
              [ftString, ftMemo, ftFmtMemo, ftWideString, ftFixedChar,
              ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency,
              ftBCD, ftFMTBcd, ftDate, ftDateTime] Then Begin
              Fld := Fields[i].FullName;
              If Pos(';' + Fld + ';', Flds) > 0 Then Begin
                Chk2.Items.Add(Fld);
                Idx := Chk2.Items.IndexOf(Fld);
                If Idx <> -1 Then
                  Chk2.Checked[Idx] := True;
              End
              Else Begin
                Chk1.Items.Add(Fld);
              End;
            End;
          End;
        End;
      Except
      End;
    Finally
      Qry.Free;
    End;
  End
  Else Begin
    SetStrtoList(Flds, Chk2.Items);
  End;
End;

Procedure TFrmMustInput.Chk1Click(Sender: TObject);
Begin
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Chk2Click(Sender: TObject);
Begin
  FreshBtn; //刷新按钮状态
End;

procedure TFrmMustInput.ApplyBtnClick(Sender: TObject);
Var
  i: Integer;
  Flds: String;
Begin
  Flds := '';
  For i := 0 To Chk2.Items.Count - 1 Do Begin
    If Flds <> '' Then Flds := Flds + ';';
    Flds := Flds + Chk2.Items[i];
  End;
  Set_Prop(FPropName, Flds);
end;

Procedure TFrmMustInput.Btn1Click(Sender: TObject);
Var
  Fld: String;
  Idx, Idx2: Integer;
Begin
  If Chk1.SelCount = 0 Then Exit;
  For Idx := 0 To Chk1.Items.Count - 1 Do Begin
    If Chk1.Selected[Idx] Then Begin
      Fld := Chk1.Items[Idx];
      Chk2.Items.Add(Fld);
      Idx2 := Chk2.Items.IndexOf(Fld);
      If Idx2 <> -1 Then
        Chk2.Checked[Idx2] := True;
    End;
  End;
  Chk1.DeleteSelected;
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Btn2Click(Sender: TObject);
Var
  Fld: String;
  Idx, Idx2: Integer;
Begin
  For Idx := 0 To Chk1.Items.Count - 1 Do Begin
    Fld := Chk1.Items[Idx];
    Chk2.Items.Add(Fld);
    Idx2 := Chk2.Items.IndexOf(Fld);
    If Idx2 <> -1 Then
      Chk2.Checked[Idx2] := True;
  End;
  Chk1.Clear;
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Btn3Click(Sender: TObject);
Var
  Fld: String;
  Idx: Integer;
Begin
  If Chk2.SelCount = 0 Then Exit;
  For Idx := 0 To Chk2.Items.Count - 1 Do Begin
    If Chk2.Selected[Idx] Then Begin
      Fld := Chk2.Items[Idx];
      Chk1.Items.Add(Fld);
    End;
  End;
  Chk2.DeleteSelected;
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Btn4Click(Sender: TObject);
Var
  Fld: String;
  Idx: Integer;
Begin
  For Idx := 0 To Chk2.Items.Count - 1 Do Begin
    Fld := Chk2.Items[Idx];
    Chk1.Items.Add(Fld);
  End;
  Chk2.Clear;
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Chk1ClickCheck(Sender: TObject);
Var
  Fld: String;
  Idx: Integer;
Begin
  If Chk1.ItemIndex = -1 Then Exit;
  Fld := Chk1.Items[Chk1.ItemIndex];
  Idx := Chk2.Items.Add(Fld);
  Chk2.Checked[Idx] := True;
  FreshBtn; //刷新按钮状态
  Chk1.Items.Delete(Chk1.ItemIndex);
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Chk2ClickCheck(Sender: TObject);
Var
  Fld: String;
Begin
  If Chk2.ItemIndex = -1 Then Exit;
  Fld := Chk2.Items[Chk2.ItemIndex];
  Chk1.Items.Add(Fld);
  Chk2.Items.Delete(Chk2.ItemIndex);
  FreshBtn; //刷新按钮状态
End;

Procedure TFrmMustInput.Chk2DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; Var Accept: Boolean);
Begin
  Accept := True;
End;

Procedure TFrmMustInput.Chk2DragDrop(Sender, Source: TObject; X,
  Y: Integer);
Begin
  Btn1.Click;
End;

Procedure TFrmMustInput.Chk1DragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; Var Accept: Boolean);
Begin
  Accept := True;
End;

Procedure TFrmMustInput.Chk1DragDrop(Sender, Source: TObject; X,
  Y: Integer);
Begin
  Btn3.Click;
End;

Procedure TFrmMustInput.OkBtnClick(Sender: TObject);
Var
  i: Integer;
  Flds: String;
Begin
  Flds := '';
  For i := 0 To Chk2.Items.Count - 1 Do Begin
    If Flds <> '' Then Flds := Flds + ';';
    Flds := Flds + Chk2.Items[i];
  End;
  Set_Prop(FPropName, Flds);
End;

Procedure TFrmMustInput.FormResize(Sender: TObject);
Begin
  ResetWidth; //重新设置宽度
End;

procedure TFrmMustInput.TblBoxPropertiesChange(Sender: TObject);
var
  Kdx:Integer;
begin
  Kdx:=TblBox.ItemIndex;
  FTblName:=TblBox.Properties.Items[Kdx];
  FPropName := PropNameFormat(FTblName, FExt);
  PropLbl.Caption := FPropName;
  InitItem; //初始化列表
  FreshBtn; //刷新按钮状态
end;

End.

