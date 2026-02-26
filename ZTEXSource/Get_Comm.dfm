object FrmGetComm: TFrmGetComm
  Left = 166
  Top = 170
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #36873#25321#20135#21697
  ClientHeight = 183
  ClientWidth = 358
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 358
    Height = 28
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Rb1: TRadioButton
      Left = 12
      Top = 7
      Width = 83
      Height = 17
      Caption = #25353#20135#21697#32534#21495
      TabOrder = 0
      OnClick = Rb1Click
    end
    object Rb2: TRadioButton
      Tag = 1
      Left = 116
      Top = 7
      Width = 83
      Height = 17
      Caption = #25353#20135#21697#21517#31216
      Checked = True
      TabOrder = 1
      TabStop = True
      OnClick = Rb1Click
    end
    object Rb3: TRadioButton
      Tag = 2
      Left = 220
      Top = 7
      Width = 83
      Height = 17
      Caption = #25353#20013#25991#21517#31216
      TabOrder = 2
      OnClick = Rb1Click
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 28
    Width = 358
    Height = 33
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object MLbl: TLabel
      Left = 10
      Top = 10
      Width = 54
      Height = 12
      Caption = #20135#21697#32534#21495':'
    end
    object CpBox: TcxMRUEdit
      Left = 63
      Top = 7
      Width = 289
      Height = 20
      ItemIndex = -1
      Properties.AutoSelect = False
      Properties.DropDownSizeable = True
      Properties.OnButtonClick = CpBoxPropertiesButtonClick
      Properties.OnChange = CjListBoxPropertiesChange
      TabOrder = 0
    end
  end
  object Memo1: TMemo
    Left = 0
    Top = 61
    Width = 358
    Height = 86
    Align = alClient
    Color = clBtnFace
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 2
  end
  object AutoPanel3: TAutoPanel
    Left = 0
    Top = 147
    Width = 358
    Height = 36
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object OkBtn: TBitBtn
      Left = 55
      Top = 6
      Width = 85
      Height = 25
      Cursor = crHandPoint
      Caption = #30830#35748
      TabOrder = 0
      OnClick = OkBtnClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 214
      Top = 6
      Width = 85
      Height = 25
      Cursor = crHandPoint
      Caption = #21462#28040
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
