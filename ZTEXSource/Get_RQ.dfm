object FrmGetRq: TFrmGetRq
  Left = 266
  Top = 208
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #26085#26399#33539#22260
  ClientHeight = 120
  ClientWidth = 227
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 227
    Height = 81
    Align = alTop
    Caption = #26085#26399#33539#22260
    TabOrder = 0
    object CheckBox1: TCheckBox
      Left = 13
      Top = 22
      Width = 73
      Height = 17
      Cursor = crHandPoint
      Caption = #36215#22987#26085#26399':'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = CheckBox1Click
    end
    object cxDateEdit1: TcxDateEdit
      Left = 91
      Top = 20
      TabOrder = 0
      Width = 121
    end
    object CheckBox2: TCheckBox
      Left = 13
      Top = 46
      Width = 73
      Height = 17
      Cursor = crHandPoint
      Caption = #32456#27490#26085#26399':'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = CheckBox2Click
    end
    object cxDateEdit2: TcxDateEdit
      Left = 91
      Top = 44
      TabOrder = 2
      Width = 121
    end
  end
  object OkBtn: TBitBtn
    Left = 24
    Top = 88
    Width = 75
    Height = 25
    Cursor = crHandPoint
    Caption = #30830#35748
    TabOrder = 1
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
    Left = 128
    Top = 88
    Width = 75
    Height = 25
    Cursor = crHandPoint
    Caption = #21462#28040
    TabOrder = 2
    Kind = bkCancel
  end
end
