object FrmExportSet: TFrmExportSet
  Left = 204
  Top = 173
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = #21333#25454#23548#20986
  ClientHeight = 245
  ClientWidth = 448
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
  object Label1: TLabel
    Left = 5
    Top = 194
    Width = 48
    Height = 12
    Caption = #23548#20986#30446#24405
  end
  object SpeedButton1: TSpeedButton
    Left = 334
    Top = 189
    Width = 17
    Height = 20
    Cursor = crHandPoint
    Glyph.Data = {
      96000000424D960000000000000076000000280000000A000000040000000100
      0400000000002000000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777700
      0000700700700700000070070070070000007777777777000000}
    OnClick = SpeedButton1Click
  end
  object Label2: TLabel
    Left = 5
    Top = 215
    Width = 48
    Height = 12
    Caption = #23548#20986#31867#22411
  end
  object Label3: TLabel
    Left = 370
    Top = 78
    Width = 64
    Height = 51
    Alignment = taCenter
    AutoSize = False
    Caption = #35831#27880#24847#36873#25321#35201#23548#20986#30340'  '#25991#20214#26684#24335'  '#31867#22411
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -12
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    WordWrap = True
  end
  object SpeedButton2: TSpeedButton
    Left = 362
    Top = 17
    Width = 83
    Height = 22
    Cursor = crHandPoint
    Caption = #37325#21629#21517
    Flat = True
  end
  object GroupBox1: TGroupBox
    Left = 6
    Top = 3
    Width = 347
    Height = 180
    Caption = #35201#23548#20986#30340#21333#25454
    TabOrder = 0
    object TPListBox: TCheckListBox
      Left = 2
      Top = 14
      Width = 343
      Height = 164
      Align = alClient
      Color = clMoneyGreen
      ItemHeight = 12
      TabOrder = 1
    end
    object ChkBox1: TCheckListBox
      Left = 2
      Top = 14
      Width = 343
      Height = 164
      Align = alClient
      ItemHeight = 12
      TabOrder = 0
    end
  end
  object DirBox: TEdit
    Left = 56
    Top = 189
    Width = 280
    Height = 20
    TabOrder = 4
  end
  object FilterBox: TComboBox
    Left = 56
    Top = 210
    Width = 298
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 5
  end
  object BitBtn1: TBitBtn
    Left = 363
    Top = 134
    Width = 77
    Height = 44
    Cursor = crHandPoint
    Caption = #30830#35748'(&O)'
    Default = True
    TabOrder = 2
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
    Layout = blGlyphTop
    NumGlyphs = 2
  end
  object BitBtn2: TBitBtn
    Left = 363
    Top = 187
    Width = 77
    Height = 44
    Cursor = crHandPoint
    Caption = #21462#28040'(&X)'
    TabOrder = 3
    Kind = bkCancel
    Layout = blGlyphTop
  end
  object ChkAll: TCheckBox
    Left = 376
    Top = 49
    Width = 54
    Height = 17
    Cursor = crHandPoint
    Caption = #20840#36873
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = #23435#20307
    Font.Style = [fsUnderline]
    ParentFont = False
    TabOrder = 1
    OnClick = ChkAllClick
  end
end
