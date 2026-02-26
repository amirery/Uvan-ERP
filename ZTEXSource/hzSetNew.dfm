object FrmHzSetNew: TFrmHzSetNew
  Left = 143
  Top = 171
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = #27719#24635#35774#32622
  ClientHeight = 225
  ClientWidth = 381
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object GroupBox1: TGroupBox
    Left = 3
    Top = 3
    Width = 185
    Height = 218
    Caption = #21487#27719#24635#23383#27573
    TabOrder = 0
    object ChkList: TCheckListBox
      Left = 2
      Top = 14
      Width = 181
      Height = 202
      Align = alClient
      ItemHeight = 12
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 192
    Top = 2
    Width = 185
    Height = 113
    Caption = #27719#24635#20851#38190#23383
    TabOrder = 1
    object ChkList2: TCheckListBox
      Left = 2
      Top = 14
      Width = 181
      Height = 97
      OnClickCheck = ChkList2ClickCheck
      Align = alClient
      ItemHeight = 12
      TabOrder = 0
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 192
    Top = 118
    Width = 185
    Height = 59
    BevelInner = bvLowered
    TabOrder = 2
    object FldLbl: TLabel
      Left = 2
      Top = 2
      Width = 72
      Height = 12
      Align = alClient
      Caption = #27719#24635#23383#27573#21015#34920
      WordWrap = True
    end
  end
  object OkBtn: TBitBtn
    Left = 203
    Top = 189
    Width = 75
    Height = 25
    Caption = #30830#35748
    Default = True
    TabOrder = 3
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
  object ExitBtn: TBitBtn
    Left = 291
    Top = 189
    Width = 75
    Height = 25
    Caption = #21462#28040
    TabOrder = 4
    Kind = bkCancel
  end
end
