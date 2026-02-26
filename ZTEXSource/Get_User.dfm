object FrmGetUser: TFrmGetUser
  Left = 220
  Top = 159
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #36873#25321#19994#21153#21592
  ClientHeight = 289
  ClientWidth = 405
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyUp = FormKeyUp
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 252
    Width = 405
    Height = 37
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 66
      Top = 6
      Width = 101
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
      Left = 236
      Top = 6
      Width = 101
      Height = 25
      Caption = #21462#28040
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object ListMc: TCheckListBox
    Left = 0
    Top = 29
    Width = 405
    Height = 159
    OnClickCheck = ListMcClickCheck
    Align = alClient
    Columns = 3
    ItemHeight = 12
    PopupMenu = PopupMenu1
    TabOrder = 1
    OnClick = ListMcClick
  end
  object ListBh: TCheckListBox
    Left = 0
    Top = 188
    Width = 405
    Height = 64
    Align = alBottom
    Columns = 3
    ItemHeight = 12
    TabOrder = 2
    Visible = False
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 0
    Width = 405
    Height = 29
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Rb1: TRadioButton
      Left = 12
      Top = 7
      Width = 77
      Height = 17
      Caption = #25353#32534#21495
      TabOrder = 0
    end
    object Rb2: TRadioButton
      Left = 100
      Top = 7
      Width = 77
      Height = 17
      Caption = #25353#22995#21517
      Checked = True
      TabOrder = 1
      TabStop = True
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 56
    Top = 48
    object SelAllMnu: TMenuItem
      Caption = #36873#25321#25152#26377'(&A)'
      OnClick = SelAllMnuClick
    end
    object F1: TMenuItem
      Caption = #21453#21521#36873#25321'(&F)'
      OnClick = F1Click
    end
    object C1: TMenuItem
      Caption = #21462#28040#36873#25321'(&C)'
      OnClick = C1Click
    end
  end
end
