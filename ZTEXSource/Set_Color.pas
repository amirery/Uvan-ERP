Unit Set_Color;

Interface

Uses
  Windows, TypInfo, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, StdCtrls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxGridDBBandedTableView ;

Function PropertyExist(Instance: TPersistent; Const PropName: String): Boolean; //返回控件是否包含属性
Function GetPropKind(Instance: TPersistent; Const PropName: String): TTypeKind; //获取属性的类型
Procedure SetColor(Control: TControl; CanModi: Boolean;OnlyTag:Integer=-1;SetCxGrid:Boolean=True);

Implementation

uses
  cxDBEdit;

Function PropertyExist(Instance: TPersistent; Const PropName: String): Boolean; //返回控件是否包含属性
Var
  PropInfo: PPropInfo;
Begin
  PropInfo := TypInfo.GetPropInfo(Instance.ClassInfo, PropName);
  Result := (PropInfo <> Nil) And (PropInfo^.PropType^.Kind <> tkUnknown);
End;

Function GetPropKind(Instance: TPersistent; Const PropName: String): TTypeKind; //获取属性的类型
Var
  PropInfo: PPropInfo;
Begin
  Result := tkUnknown;
  PropInfo := TypInfo.GetPropInfo(Instance.ClassInfo, PropName);
  If (PropInfo <> Nil) Then
    Result := PropInfo^.PropType^.Kind;
End;

Procedure SetColor(Control: TControl; CanModi: Boolean;OnlyTag:Integer=-1;SetCxGrid:Boolean=True);
Var
  Win: TWinControl;
  Kind: TTypeKind; //获取属性的类型
  NewColor: TColor;
  CanReadOnly: Boolean;

  Procedure MYSetCxGrid(Grid:TCxGrid;SetModi:Boolean);
  Var
    View:TcxGridDBTableView;
    View2:TcxGridDBBandedTableView;
  Begin
    Grid.Enabled := True ;
    If Not Assigned(Grid.Views[0]) Then Exit;
    If (Grid.Views[0] Is TcxGridDBTableView) Then begin
      View:= (Grid.Views[0] as TcxGridDBTableView);
      View.OptionsData.Editing := SetModi ;
      View.OptionsData.Deleting := SetModi ;
      View.OptionsData.Inserting := SetModi ;
    end;
    If (Grid.Views[0] Is TcxGridDBBandedTableView) Then begin
      View2:= (Grid.Views[0] as TcxGridDBBandedTableView);
      View2.OptionsData.Editing := SetModi ;
      View2.OptionsData.Deleting := SetModi ;
      View2.OptionsData.Inserting := SetModi ;
    end;
  End;

  Procedure SetAcceptControl(AccObj: TWinControl);
  Var
    K: Integer;
  Begin
    If (csAcceptsControls In AccObj.ControlStyle) Or (csOpaque In Control.ControlStyle) Then Begin
      Kind := GetPropKind(AccObj, 'ReadOnLy');
      If (Kind = tkEnumeration) Then Begin
        SetPropValue(AccObj, 'ReadOnLy', Not CanModi);
        Kind := GetPropKind(AccObj, 'Color');
        If (Kind = tkInteger) And (Not (AccObj Is TButtonControl)) Then
          SetPropValue(AccObj, 'Color', NewColor);
        If UpperCase(Control.ClassName) = UpperCase('TcxGrid') Then Begin
          MySetCxGrid(Control as TCxGrid, CanModi);
        End;
      End;
      For k := 0 To AccObj.ControlCount - 1 Do Begin
        SetColor(AccObj.Controls[k], CanModi, OnlyTag );
      End;
    End;
  End;

Begin
  If CanModi Then
    NewColor := ClWhite
  Else
    NewColor := ClBtnFace;

  If (csAcceptsControls In Control.ControlStyle) Or (csOpaque In Control.ControlStyle) Then Begin
    If Control Is TWinControl Then Begin
      Win := Control As TWinControl;
      SetAcceptControl(Win);
    End;
  End
  Else Begin
    If (csAcceptsControls In Control.ControlStyle) Or (csOpaque In Control.ControlStyle) Then Begin
      If Control Is TWinControl Then Begin
        Win := Control As TWinControl;
        SetAcceptControl(Win);
      End;
    End
    Else Begin
      If Control.Tag In [99..199] Then Exit;
      If OnlyTag<>-1 Then
        If Control.Tag<>OnLyTag Then Exit;
      Kind := GetPropKind(Control, 'Color');
      If (Kind = tkInteger) And (Not (Control Is TButtonControl)) Then Begin
        SetPropValue(Control, 'Color', NewColor);
      End;

      if Control is TcxDBDateEdit then begin
        TcxDBDateEdit(Control).Style.Color := NewColor;
        TcxDBDateEdit(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBButtonEdit then begin
        TcxDBButtonEdit(Control).Style.Color := NewColor;
        TcxDBButtonEdit(Control).Properties.ReadOnly := not CanModi;
        if CanModi=False then begin
//          TcxDBButtonEdit(Control).Properties.OnButtonClick := nil;
        end;
      end else
      if Control is TcxDBTextEdit then begin
        TcxDBTextEdit(Control).Style.Color := NewColor;
        TcxDBTextEdit(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBComboBox then begin
        TcxDBComboBox(Control).Style.Color := NewColor;
        TcxDBComboBox(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBCheckBox then begin
        //TcxDBCheckBox(Control).Style.Color := NewColor;
        TcxDBCheckBox(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBMemo then begin
        TcxDBMemo(Control).Style.Color := NewColor;
        TcxDBMemo(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBMRUEdit then begin
        TcxDBMRUEdit(Control).Style.Color := NewColor;
        TcxDBMRUEdit(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBSpinEdit then begin
        TcxDBSpinEdit(Control).Style.Color := NewColor;
        TcxDBSpinEdit(Control).Properties.ReadOnly := not CanModi;
      end else
     if Control is TcxDBImage then begin
        TcxDBImage(Control).Style.Color := NewColor;
        TcxDBImage(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBBlobEdit then begin
        TcxDBBlobEdit(Control).Style.Color := NewColor;
        TcxDBBlobEdit(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBCalcEdit then begin
        TcxDBCalcEdit(Control).Style.Color := NewColor;
        TcxDBCalcEdit(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBImageComboBox then begin
        TcxDBImageComboBox(Control).Style.Color := NewColor;
        TcxDBImageComboBox(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBListBox then begin
        TcxDBListBox(Control).Style.Color := NewColor;
        TcxDBListBox(Control).ReadOnly := not CanModi;
      end else
      if Control is TcxDBPopupEdit then begin
        TcxDBPopupEdit(Control).Style.Color := NewColor;
        TcxDBPopupEdit(Control).Properties.ReadOnly := not CanModi;
      end else
      if Control is TcxDBCurrencyEdit then begin
        TcxDBCurrencyEdit(Control).Style.Color := NewColor;
        TcxDBCurrencyEdit(Control).Properties.ReadOnly := not CanModi;
      end else begin
        Kind := GetPropKind(Control, 'KeyItems');
        CanReadOnly := Kind = tkUnknown;
        Kind := GetPropKind(Control, 'ReadOnLy');
        If (Kind = tkEnumeration) And CanReadOnly Then Begin
          SetPropValue(Control, 'ReadOnLy', Not CanModi);
        End
        Else Begin
          Kind := GetPropKind(Control, 'Enabled');
          If Kind = tkEnumeration Then
            SetPropValue(Control, 'Enabled', CanModi);
          If UpperCase(Control.ClassName) = UpperCase('TcxGrid') Then Begin
            MySetCxGrid(Control as TCxGrid, CanModi);
          End;
        End;
      end;
    End;
  End;
End;

End.

