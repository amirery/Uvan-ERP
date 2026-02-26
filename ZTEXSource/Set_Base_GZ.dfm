inherited FrmSetBaseGZ: TFrmSetBaseGZ
  BorderStyle = bsDialog
  Caption = #22522#26412#24037#36164#30830#35748#65281
  ClientHeight = 254
  ClientWidth = 456
  Font.Height = -20
  Font.Name = #24494#36719#38597#40657
  OnShow = FormShow
  ExplicitWidth = 462
  ExplicitHeight = 283
  PixelsPerInch = 96
  TextHeight = 27
  object lblMsg: TLabel [0]
    Left = 25
    Top = 24
    Width = 410
    Height = 31
    Caption = #35831#30830#35748' 2022'#24180'02'#26376' '#30340#22522#26412#24037#36164#37329#39069#65281
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -24
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel [1]
    Left = 48
    Top = 109
    Width = 100
    Height = 27
    Caption = #22522#26412#24037#36164#65306
  end
  object Label3: TLabel [2]
    Left = 344
    Top = 109
    Width = 20
    Height = 27
    Caption = #20803
  end
  object Label1: TLabel [3]
    Left = 28
    Top = 68
    Width = 120
    Height = 27
    Caption = #24212#20986#21220#22825#25968#65306
  end
  object Label4: TLabel [4]
    Left = 344
    Top = 68
    Width = 20
    Height = 27
    Caption = #22825
  end
  object BoxWage: TcxCalcEdit [5]
    Left = 152
    Top = 107
    EditValue = 0.000000000000000000
    Properties.Alignment.Horz = taCenter
    Properties.Alignment.Vert = taVCenter
    TabOrder = 0
    Width = 177
  end
  object btn1: TBitBtn [6]
    Left = 48
    Top = 184
    Width = 129
    Height = 46
    Caption = #30830#35748'(&O)'
    Default = True
    TabOrder = 1
    OnClick = btn1Click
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
  object btn2: TBitBtn [7]
    Left = 256
    Top = 184
    Width = 129
    Height = 46
    Caption = #21462#28040'(&X)'
    TabOrder = 2
    Kind = bkCancel
  end
  object BoxCQTS: TcxCalcEdit [8]
    Left = 152
    Top = 66
    EditValue = 0.000000000000000000
    Properties.Alignment.Horz = taCenter
    Properties.Alignment.Vert = taVCenter
    TabOrder = 3
    Width = 177
  end
  inherited ClassTimer: TTimer
    Left = 24
    Top = 296
  end
end
