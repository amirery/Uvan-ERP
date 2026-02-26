inherited FrmQCYEInit: TFrmQCYEInit
  BorderStyle = bsDialog
  Caption = #26399#21021#20313#39069#21021#22987
  ClientHeight = 213
  ClientWidth = 459
  ExplicitWidth = 465
  ExplicitHeight = 241
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel [0]
    Left = 16
    Top = 24
    Width = 112
    Height = 22
    Caption = #35831#36755#20837#26399#21021#20313#39069
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
  end
  object StaticText1: TStaticText [1]
    Left = 24
    Top = 68
    Width = 121
    Height = 21
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = #20844#21496
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object StaticText2: TStaticText [2]
    Left = 145
    Top = 68
    Width = 121
    Height = 21
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = #24180#26376
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object StaticText3: TStaticText [3]
    Left = 266
    Top = 68
    Width = 178
    Height = 21
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = #26399#21021#20313#39069
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object BoxYe: TcxCurrencyEdit [4]
    Left = 266
    Top = 96
    Properties.DisplayFormat = ',0.00;-,0.00'
    TabOrder = 5
    Width = 178
  end
  object BoxGS: TcxTextEdit [5]
    Left = 24
    Top = 96
    TabOrder = 3
    Text = 'BoxGS'
    Width = 121
  end
  object BoxMon: TcxTextEdit [6]
    Left = 145
    Top = 96
    TabOrder = 4
    Text = 'BoxMon'
    Width = 121
  end
  object BitBtn1: TBitBtn [7]
    Left = 80
    Top = 152
    Width = 121
    Height = 33
    Cursor = crHandPoint
    Caption = #30830#35748'(&O)'
    Default = True
    TabOrder = 6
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
  object BitBtn2: TBitBtn [8]
    Left = 266
    Top = 152
    Width = 121
    Height = 33
    Cursor = crHandPoint
    Caption = #21462#28040'(&X)'
    TabOrder = 7
    Kind = bkCancel
  end
end
