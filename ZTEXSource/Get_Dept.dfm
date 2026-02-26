object FrmGetDept: TFrmGetDept
  Left = 220
  Top = 159
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #36873#25321#37096#38376
  ClientHeight = 205
  ClientWidth = 200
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
    Top = 168
    Width = 200
    Height = 37
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 10
      Top = 7
      Width = 73
      Height = 25
      Caption = #30830#35748
      Default = True
      TabOrder = 0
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
      Left = 116
      Top = 7
      Width = 73
      Height = 25
      Caption = #21462#28040
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object ListMc: TCheckListBox
    Left = 0
    Top = 29
    Width = 200
    Height = 75
    OnClickCheck = ListMcClickCheck
    Align = alClient
    ItemHeight = 12
    TabOrder = 1
    OnClick = ListMcClick
  end
  object ListBh: TCheckListBox
    Left = 0
    Top = 104
    Width = 200
    Height = 64
    Align = alBottom
    ItemHeight = 12
    TabOrder = 2
    Visible = False
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 0
    Width = 200
    Height = 29
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 3
    object Rb1: TRadioButton
      Left = 12
      Top = 7
      Width = 77
      Height = 17
      Caption = #25353#37096#38376#32534#21495
      TabOrder = 0
    end
    object Rb2: TRadioButton
      Left = 100
      Top = 7
      Width = 77
      Height = 17
      Caption = #25353#37096#38376#21517#31216
      Checked = True
      TabOrder = 1
      TabStop = True
    end
  end
end
