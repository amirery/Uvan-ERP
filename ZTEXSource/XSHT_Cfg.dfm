inherited FrmXSHTCfg: TFrmXSHTCfg
  BorderStyle = bsDialog
  Caption = #35774#32622#38144#21806#24179#21488#19982#19994#21153#21592
  ClientHeight = 211
  ClientWidth = 369
  ExplicitWidth = 375
  PixelsPerInch = 96
  TextHeight = 12
  object AutoGrpBox1: TAutoGrpBox [0]
    Left = 19
    Top = 50
    Width = 329
    Height = 49
    Caption = #36873#25321#38144#21806#24179#21488
    TabOrder = 1
    object Label1: TLabel
      Left = 64
      Top = 24
      Width = 54
      Height = 12
      Caption = #38144#21806#24179#21488':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object PTBox: TcxComboBox
      Left = 118
      Top = 21
      TabOrder = 0
      Width = 121
    end
  end
  object AutoGrpBox2: TAutoGrpBox [1]
    Left = 19
    Top = 105
    Width = 329
    Height = 49
    Caption = #36873#25321#38144#21806#20154#21592
    TabOrder = 2
    object Label2: TLabel
      Left = 64
      Top = 24
      Width = 54
      Height = 12
      Caption = #38144#21806#20154#21592':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object YWYBox: TcxComboBox
      Left = 118
      Top = 21
      TabOrder = 0
      Width = 121
    end
  end
  object PnlCnt: TAutoPanel [2]
    Left = 19
    Top = 3
    Width = 329
    Height = 41
    Caption = #35774#32622' 0 '#26465#35760#24405#30340#38144#21806#24179#21488#19982#19994#21153#21592
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object BtnOK: TBitBtn [3]
    Left = 56
    Top = 168
    Width = 97
    Height = 35
    Cursor = crHandPoint
    Caption = #30830#35748'(&O)'
    Default = True
    TabOrder = 3
    OnClick = BtnOKClick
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
  object BtnExit: TBitBtn [4]
    Left = 216
    Top = 168
    Width = 97
    Height = 35
    Cursor = crHandPoint
    Caption = #21462#28040'(&X)'
    TabOrder = 4
    Kind = bkCancel
  end
  inherited ClassTimer: TTimer
    Left = 0
    Top = 48
  end
end
