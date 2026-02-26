inherited FrmSelQSMan: TFrmSelQSMan
  BorderStyle = bsDialog
  Caption = #35774#32622#31614#23457#20154
  ClientHeight = 421
  ClientWidth = 629
  ExplicitWidth = 635
  ExplicitHeight = 450
  PixelsPerInch = 96
  TextHeight = 12
  object LblNote: TLabel [0]
    Left = 8
    Top = 373
    Width = 72
    Height = 34
    Caption = #8712#8712#65306#21253#21547#13#10#65281#8712#65306#19981#21253#21547
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -12
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
  end
  object AutoGrpBox1: TAutoGrpBox [1]
    Left = 20
    Top = 8
    Width = 589
    Height = 360
    Caption = #35774#32622#31614#23457#20154
    TabOrder = 0
    object Label1: TLabel
      Left = 95
      Top = 16
      Width = 120
      Height = 12
      Caption = '------'#23457#25209#39046#23548'------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 334
      Top = 16
      Width = 48
      Height = 12
      Caption = '--'#26465#20214'--'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 388
      Top = 16
      Width = 192
      Height = 12
      Caption = '-----------'#20915#31574#20540'---------------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 2
      Top = 328
      Width = 585
      Height = 6
      Align = alBottom
      Shape = bsBottomLine
      ExplicitTop = 309
      ExplicitWidth = 497
    end
    object LblMsg: TLabel
      Left = 2
      Top = 334
      Width = 585
      Height = 24
      Align = alBottom
      Alignment = taCenter
      AutoSize = False
      Caption = #24352#19977
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      OnClick = LblMsgClick
      ExplicitLeft = 3
      ExplicitTop = 336
    end
    object lbl1: TLabel
      Left = 221
      Top = 16
      Width = 108
      Height = 12
      Caption = '-----'#20915#31574#23383#27573'-----'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object CHk1: TcxCheckBox
      Left = 15
      Top = 35
      Caption = #31614#23457#20154#20026#65306
      State = cbsChecked
      TabOrder = 0
      Width = 81
    end
    object Mc1: TcxComboBox
      Left = 95
      Top = 35
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 1
      Width = 120
    end
    object Tj1: TcxComboBox
      Left = 334
      Top = 35
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 3
      Width = 48
    end
    object Je1: TcxTextEdit
      Left = 388
      Top = 35
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 4
      Width = 189
    end
    object CHk2: TcxCheckBox
      Left = 15
      Top = 64
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 5
      Width = 81
    end
    object Mc2: TcxComboBox
      Left = 95
      Top = 64
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 6
      Width = 120
    end
    object Tj2: TcxComboBox
      Left = 334
      Top = 64
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 8
      Width = 48
    end
    object Je2: TcxTextEdit
      Left = 388
      Top = 64
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 9
      Width = 189
    end
    object CHk3: TcxCheckBox
      Left = 15
      Top = 92
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 10
      Width = 81
    end
    object Mc3: TcxComboBox
      Left = 95
      Top = 92
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 11
      Width = 120
    end
    object Tj3: TcxComboBox
      Left = 334
      Top = 92
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 13
      Width = 48
    end
    object Je3: TcxTextEdit
      Left = 388
      Top = 92
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 14
      Width = 189
    end
    object Fld1: TcxComboBox
      Left = 221
      Top = 35
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 2
      Width = 107
    end
    object Fld2: TcxComboBox
      Left = 221
      Top = 64
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 7
      Width = 107
    end
    object Fld3: TcxComboBox
      Left = 221
      Top = 92
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 12
      Width = 107
    end
    object CHk4: TcxCheckBox
      Left = 15
      Top = 120
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 15
      Width = 81
    end
    object Mc4: TcxComboBox
      Left = 95
      Top = 120
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 16
      Width = 120
    end
    object Tj4: TcxComboBox
      Left = 334
      Top = 120
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 18
      Width = 48
    end
    object Je4: TcxTextEdit
      Left = 388
      Top = 120
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 19
      Width = 189
    end
    object Fld4: TcxComboBox
      Left = 221
      Top = 120
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 17
      Width = 107
    end
    object CHk5: TcxCheckBox
      Left = 15
      Top = 149
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 20
      Width = 81
    end
    object Mc5: TcxComboBox
      Left = 95
      Top = 149
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 21
      Width = 120
    end
    object Tj5: TcxComboBox
      Left = 334
      Top = 149
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 23
      Width = 48
    end
    object Je5: TcxTextEdit
      Left = 388
      Top = 149
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 24
      Width = 189
    end
    object Fld5: TcxComboBox
      Left = 221
      Top = 149
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 22
      Width = 107
    end
    object CHk6: TcxCheckBox
      Left = 15
      Top = 177
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 25
      Width = 81
    end
    object Mc6: TcxComboBox
      Left = 95
      Top = 177
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 26
      Width = 120
    end
    object Tj6: TcxComboBox
      Left = 334
      Top = 177
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 28
      Width = 48
    end
    object Je6: TcxTextEdit
      Left = 388
      Top = 177
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 29
      Width = 189
    end
    object CHk7: TcxCheckBox
      Left = 15
      Top = 206
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 30
      Width = 81
    end
    object Mc7: TcxComboBox
      Left = 95
      Top = 206
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 31
      Width = 120
    end
    object Tj7: TcxComboBox
      Left = 334
      Top = 206
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 33
      Width = 48
    end
    object Je7: TcxTextEdit
      Left = 388
      Top = 206
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 34
      Width = 189
    end
    object CHk8: TcxCheckBox
      Left = 15
      Top = 234
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 35
      Width = 81
    end
    object Mc8: TcxComboBox
      Left = 95
      Top = 234
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 36
      Width = 120
    end
    object Tj8: TcxComboBox
      Left = 334
      Top = 234
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 38
      Width = 48
    end
    object Je8: TcxTextEdit
      Left = 388
      Top = 234
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 39
      Width = 189
    end
    object Fld6: TcxComboBox
      Left = 221
      Top = 177
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      Properties.OnCloseUp = Mc1PropertiesCloseUp
      TabOrder = 27
      Width = 107
    end
    object Fld7: TcxComboBox
      Left = 221
      Top = 206
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 32
      Width = 107
    end
    object Fld8: TcxComboBox
      Left = 221
      Top = 234
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 37
      Width = 107
    end
    object CHk9: TcxCheckBox
      Left = 15
      Top = 262
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 40
      Width = 81
    end
    object Mc9: TcxComboBox
      Left = 95
      Top = 262
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 41
      Width = 120
    end
    object Tj9: TcxComboBox
      Left = 334
      Top = 262
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 43
      Width = 48
    end
    object Je9: TcxTextEdit
      Left = 388
      Top = 262
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 44
      Width = 189
    end
    object Fld9: TcxComboBox
      Left = 221
      Top = 262
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 42
      Width = 107
    end
    object CHk10: TcxCheckBox
      Left = 15
      Top = 291
      Caption = #31614#23457#20154#20026#65306
      TabOrder = 45
      Width = 81
    end
    object Mc10: TcxComboBox
      Left = 95
      Top = 291
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 46
      Width = 120
    end
    object Tj10: TcxComboBox
      Left = 334
      Top = 291
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<='
        '!='
        #8712#8712
        '!'#8712)
      TabOrder = 48
      Width = 48
    end
    object Je10: TcxTextEdit
      Left = 388
      Top = 291
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnValidate = Je1PropertiesValidate
      TabOrder = 49
      Width = 189
    end
    object Fld10: TcxComboBox
      Left = 221
      Top = 291
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.Items.Strings = (
        '--'
        '>'
        '>='
        '='
        '<'
        '<=')
      TabOrder = 47
      Width = 107
    end
  end
  object BitBtn1: TBitBtn [2]
    Left = 138
    Top = 374
    Width = 97
    Height = 33
    Cursor = crHandPoint
    Caption = #30830#35748'(&O)'
    Default = True
    TabOrder = 1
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
  object BitBtn2: TBitBtn [3]
    Left = 385
    Top = 374
    Width = 97
    Height = 33
    Cursor = crHandPoint
    Caption = #21462#28040'(&X)'
    TabOrder = 2
    Kind = bkCancel
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 65520
    Top = 240
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 65528
    Top = 216
  end
end
