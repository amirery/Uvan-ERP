object FrmTotalSet: TFrmTotalSet
  Left = 237
  Top = 216
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = #27719#24635#35774#32622
  ClientHeight = 210
  ClientWidth = 381
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 189
    Top = 60
    Width = 185
    Height = 72
    Caption = #27719#24635#20851#38190#23383
    TabOrder = 2
    object Bevel1: TBevel
      Left = 2
      Top = 15
      Width = 181
      Height = 28
      Align = alTop
      Shape = bsBottomLine
    end
    object Label1: TLabel
      Left = 8
      Top = 48
      Width = 36
      Height = 13
      Caption = #26085#26399#25353
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 151
      Top = 49
      Width = 24
      Height = 13
      Caption = #27719#24635
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ComboBox1: TComboBox
      Left = 8
      Top = 16
      Width = 170
      Height = 21
      Style = csDropDownList
      ImeName = 'US'
      ItemHeight = 13
      TabOrder = 0
      OnChange = ComboBox1Change
    end
    object Rb1: TRadioButton
      Left = 47
      Top = 48
      Width = 33
      Height = 17
      Caption = #24180
      TabOrder = 1
    end
    object Rb2: TRadioButton
      Left = 81
      Top = 48
      Width = 33
      Height = 17
      Caption = #26376
      Checked = True
      TabOrder = 2
      TabStop = True
    end
    object Rb3: TRadioButton
      Left = 115
      Top = 48
      Width = 33
      Height = 17
      Caption = #26085
      TabOrder = 3
    end
  end
  object GroupBox3: TGroupBox
    Left = 2
    Top = 4
    Width = 181
    Height = 192
    Caption = #21487#27719#24635#23383#27573
    TabOrder = 0
    object CheckListBox1: TCheckListBox
      Left = 6
      Top = 15
      Width = 168
      Height = 171
      ImeName = 'US'
      ItemHeight = 13
      TabOrder = 0
    end
  end
  object BitBtn1: TBitBtn
    Left = 192
    Top = 152
    Width = 79
    Height = 28
    Caption = #30830#35748
    TabOrder = 3
    OnClick = BitBtn1Click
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
    Left = 289
    Top = 152
    Width = 79
    Height = 28
    Caption = #21462#28040
    TabOrder = 4
    Kind = bkCancel
  end
  object GroupBox2: TGroupBox
    Left = 189
    Top = 4
    Width = 185
    Height = 53
    Caption = #27719#24635#25968#25454#28304
    TabOrder = 1
    object SouBox: TComboBox
      Left = 8
      Top = 21
      Width = 170
      Height = 21
      Style = csDropDownList
      ImeName = 'US'
      ItemHeight = 13
      TabOrder = 0
      OnChange = SouBoxChange
      Items.Strings = (
        '1'#12289#20027#34920#25968#25454
        '2'#12289#26126#32454#25968#25454)
    end
  end
end
