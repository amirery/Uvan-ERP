object FrmProgress: TFrmProgress
  Left = 296
  Top = 193
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = #20449#24687
  ClientHeight = 116
  ClientWidth = 350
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
  object Label1: TLabel
    Left = 0
    Top = 18
    Width = 350
    Height = 17
    Alignment = taCenter
    AutoSize = False
    Caption = '0/0'
    Font.Charset = GB2312_CHARSET
    Font.Color = clBlue
    Font.Height = -14
    Font.Name = #23435#20307
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object ProgressBar1: TProgressBar
    Left = 32
    Top = 40
    Width = 289
    Height = 16
    TabOrder = 1
  end
  object BtnCancel: TBitBtn
    Left = 137
    Top = 76
    Width = 75
    Height = 25
    Caption = #21462#28040'(&C)'
    TabOrder = 0
    OnClick = BtnCancelClick
    Glyph.Data = {
      E6000000424DE60000000000000076000000280000000E0000000E0000000100
      04000000000070000000C40E0000C40E00001000000000000000000000000000
      8000008000000080800080000000800080008080000080808000C0C0C0000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      0F00880F8888888888008000F8888880F8008000F888880F880088000F88800F
      8800888000F800F88800888800000F88880088888000F8888800888800000F88
      8800888000F80F88880080000F88800F88000000F8888800F80000F888888880
      0F008888888888888800}
  end
  object ExcelApp: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 304
    Top = 72
  end
  object ExcelSheet: TExcelWorksheet
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    Left = 8
  end
  object ExcelBook: TExcelWorkbook
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    Left = 232
    Top = 8
  end
end
