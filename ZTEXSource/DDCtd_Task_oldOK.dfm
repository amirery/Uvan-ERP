inherited FrmCtdTask: TFrmCtdTask
  Caption = #35746#21333#29983#20135#20219#21153#34920
  ClientHeight = 754
  ClientWidth = 1245
  OnActivate = FormActivate
  OnDeactivate = FormDeactivate
  OnShow = FormShow
  ExplicitWidth = 1261
  ExplicitHeight = 793
  PixelsPerInch = 96
  TextHeight = 12
  object edtPanel: TPgtPanel [0]
    Left = 666
    Top = 142
    Width = 391
    Height = 297
    Performance = kspNoBuffer
    Transparent = False
    Visible = False
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkHide
    Color = clBtnFace
    Caption = #20462#25913#20135#37327
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = True
    ShowCaption = True
    OnHide = edtPanelHide
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = False
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 3
    NormalHeight = {00000000}
    object LblCL: TLabel
      Left = 154
      Top = 36
      Width = 80
      Height = 27
      Caption = #26412#21253#25968#37327
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object LblOld: TLabel
      Left = 23
      Top = 83
      Width = 62
      Height = 21
      Caption = #21407' '#25968' '#37327':'
    end
    object LblNew: TLabel
      Left = 200
      Top = 83
      Width = 62
      Height = 21
      Caption = #26032' '#25968' '#37327':'
    end
    object LblscMan: TLabel
      Left = 23
      Top = 188
      Width = 68
      Height = 21
      Cursor = crHandPoint
      Caption = #29983#20135#20154#21592':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = LblscManClick
    end
    object Label8: TLabel
      Left = 23
      Top = 118
      Width = 68
      Height = 21
      Caption = #20462#25913#21407#22240':'
    end
    object BoxOld: TcxTextEdit
      Left = 93
      Top = 80
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 94
    end
    object BoxNew: TcxTextEdit
      Left = 268
      Top = 80
      TabOrder = 1
      Width = 94
    end
    object BtnOK: TBitBtn
      Left = 72
      Top = 235
      Width = 89
      Height = 33
      Cursor = crHandPoint
      Caption = #30830#35748
      TabOrder = 9
      OnClick = BtnOKClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000130B0000130B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        A00000A00000A00000A00000FFFFFFFFFFFFFFFFFFA00000A00000FFFFFFFFFF
        FFFFFFFFA00000A00000FFFFFFA00000A00000FFFFFFFFFFFFA00000A00000FF
        FFFFFFFFFFA00000A00000FFFFFFFFFFFFFFFFFFA00000A00000A00000A00000
        FFFFFFFFFFFFFFFFFFFFFFFFA00000A00000FFFFFFA00000A00000FFFFFFFFFF
        FFA00000A00000FFFFFFA00000A00000FFFFFFFFFFFFFFFFFFFFFFFFA00000A0
        0000FFFFFFA00000A00000FFFFFFFFFFFFA00000A00000FFFFFFA00000A00000
        FFFFFFFFFFFFFFFFFFFFFFFFA00000A00000FFFFFFA00000A00000A00000A000
        00A00000A00000FFFFFFA00000A00000FFFFFFFFFFFFFFFFFFFFFFFFA00000A0
        0000FFFFFFA00000A00000A00000A00000A00000FFFFFFFFFFFFA00000A00000
        FFFFFFFFFFFFFFFFFFFFFFFFA00000A00000FFFFFFA00000A00000FFFFFFA000
        00A00000FFFFFFFFFFFFFFFFFFA00000A00000FFFFFFFFFFFFA00000A00000FF
        FFFFFFFFFFA00000A00000FFFFFFFFFFFFA00000A00000FFFFFFFFFFFFFFFFFF
        A00000A00000A00000A00000FFFFFFFFFFFFFFFFFFA00000A00000FFFFFFFFFF
        FFFFFFFFA00000A00000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object btnCancel2: TBitBtn
      Left = 232
      Top = 235
      Width = 89
      Height = 33
      Cursor = crHandPoint
      Cancel = True
      Caption = #21462#28040
      TabOrder = 10
      OnClick = btnCancel2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BoxMan: TcxComboBox
      Left = 93
      Top = 185
      Properties.OnCloseUp = BoxManPropertiesCloseUp
      TabOrder = 8
      Width = 270
    end
    object BoxYY: TcxTextEdit
      Left = 93
      Top = 115
      TabOrder = 2
      OnEnter = BoxYYEnter
      Width = 270
    end
    object cxChk1: TcxCheckBox
      Left = 19
      Top = 150
      Cursor = crHandPoint
      Caption = #25968#37327#19981#20934
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 3
      OnClick = cxChk1Click
      Width = 88
    end
    object cxChk2: TcxCheckBox
      Left = 107
      Top = 150
      Cursor = crHandPoint
      Caption = #25277#19997
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 4
      OnClick = cxChk1Click
      Width = 56
    end
    object cxChk3: TcxCheckBox
      Left = 163
      Top = 150
      Cursor = crHandPoint
      Caption = #33039#27745
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 5
      OnClick = cxChk1Click
      Width = 56
    end
    object cxChk4: TcxCheckBox
      Left = 219
      Top = 150
      Cursor = crHandPoint
      Caption = #30772#27934
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 6
      OnClick = cxChk1Click
      Width = 56
    end
    object cxChk5: TcxCheckBox
      Left = 275
      Top = 150
      Cursor = crHandPoint
      Caption = #26412#24037#24207#20570#22351
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 7
      OnClick = cxChk1Click
      Width = 106
    end
  end
  object MsgPnl: TAutoPanel [1]
    Left = 621
    Top = 224
    Width = 361
    Height = 105
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    Visible = False
    object pBar: TProgressBar
      Left = 2
      Top = 96
      Width = 357
      Height = 7
      Align = alBottom
      TabOrder = 0
    end
  end
  object PnlTop: TAutoPanel [2]
    Left = 0
    Top = 0
    Width = 1245
    Height = 53
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 33
      Width = 42
      Height = 12
      Caption = #35746#21333#21495':'
    end
    object Label2: TLabel
      Left = 16
      Top = 8
      Width = 42
      Height = 12
      Caption = #26085#26399#20174':'
    end
    object Label3: TLabel
      Left = 165
      Top = 8
      Width = 12
      Height = 12
      Caption = '->'
    end
    object Label4: TLabel
      Left = 287
      Top = 8
      Width = 18
      Height = 36
      Caption = #29983#13#10#20135#13#10#30721':'
    end
    object BoxDDH: TcxButtonEdit
      Left = 61
      Top = 29
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxDDHPropertiesButtonClick
      Properties.OnValidate = BoxDDHPropertiesValidate
      TabOrder = 11
      Width = 220
    end
    object BtnExport: TBitBtn
      Left = 1060
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Caption = #23548#20986'(&E)'
      TabOrder = 9
      OnClick = BtnExportClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
    end
    object BtnPrnBar: TBitBtn
      Left = 594
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Caption = #25171#21360#30721#21333
      TabOrder = 4
      OnClick = BtnPrnBarClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        6666660000000000066660EEEEEEEEE0A0660000000000000A060EEEEEEBBBEE
        00060EAAAEE888EE0A060000000000000AA00EEAAEEEEEE070A0600AA0000007
        0700660AAA777770707066607AA000700006666077AA77770666AAA607AA0007
        0666AA6607AA777770666AA66AA00000006666AAAA6666666666}
    end
    object BtnunLock: TBitBtn
      Left = 873
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Caption = #35299#38145#25171#21360
      Enabled = False
      TabOrder = 7
      OnClick = BtnunLockClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777777777777777778000000000008777866666666666877708777777777
        8077768777777777867770877780877780777687778687778677708777808777
        8077768777868777867770877780877780777687778687778677708777000777
        8077768777666777867770877777777780777687777777778677708777777777
        8077768777777777867778000000000008777866666666666877777070777070
        7777777676777676777777707087807077777776768786767777777087000780
        7777777687666786777777770877780777777777687778677777777770000077
        7777777776666677777777777777777777777777777777777777}
      NumGlyphs = 2
    end
    object BtnExit: TBitBtn
      Left = 1153
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 10
      OnClick = BtnExitClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
    end
    object BtnAdjust: TBitBtn
      Left = 780
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Caption = #35843#25972#20135#37327
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = BtnAdjustClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003580
        3CFF307935FF2B7130FF266B2AFFFFFFFF00FFFFFF00FFFFFF00A97151A9C38E
        68FFC08B66FFBE8864FFBB8561FFB9835FFFB47E5CFFB27C5AFFB17B58FF3D8B
        44FF81C587FF7CC282FF2C7432FFA97151FFA97151A9FFFFFF00C8926CFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4596
        4DFF88C990FF82C68AFF448D4AFFD1E1D2FFA97251FFFFFFFF00CA946EFFFFFF
        FFFFFFFFFFFFFFFFFEFFFFFFFDFFFEFEFDFFFEFEFCFF84C58AFF57AB61FF6AB4
        73FF90CE97FF8ACB91FF6AB070FF3B8442FF52773DFFFFFFFF00CC976FFFFFFF
        FFFFFFFFFCFFFFFFFDFFFEFEFCFFFEFEFCFFFEFEFBFFF9FBF7FF70BD78FF71BC
        7BFF96D29FFF91CF99FF61AA69FF5A9C60FFA97553FFFFFFFF00D19C73FFFFFF
        FFFFFEFEFCFFFEFEFCFFFEFEFCFFFDFDFBFFFDFDFBFFFDFDFAFFFDFDF8FF78C1
        80FF73BE7CFF6EB978FF6CAF71FFFFFFFFFFB07A58FFFFFFFF00D49E75FFFFFF
        FFFFFEFEFCFFFDFDFBFFFDFDFCFFFDFDFBFFFDFDF9FFFCFCF8FFFBF9F7FFFBF9
        F5FF7EC485FF7DC083FFFBF5F2FFFFFFFFFFB27C5AFFFFFFFF00D5A076FFFFFF
        FFFFFDFDFCFFFDFDFBFFFDFDFAFFFCFCF9FFFCFBF7FFFBF9F5FFFBF8F4FFFBF7
        F3FFFBF5F2FFFAF3EFFFF8F2ECFFFFFFFFFFB57E5CFFFFFFFF00D8A279FFFFFF
        FFFFFDFDFAFFFCFCFAFFFCFBF9FFFBFAF6FFFBF8F5FFFBF7F4FFFBF6F1FFF8F4
        EEFFF7F2EBFFF7F0EAFFF6ECE8FFFFFFFFFFB7815EFFFFFFFF00D9A379FFFFFF
        FFFFFCFBF9FFFCFBF8FFFBF9F7FFFBF7F4FFFAF7F2FFF9F5F0FFF7F3EDFFF6EF
        EAFFF5EBE7FFF3EAE4FFF2E7DEFFFFFFFFFFBA8560FFFFFFFF00DBA47AFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBD8763FFFFFFFF00DCA77BFFDCA7
        7BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA7
        7BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFC08B66FFFFFFFF00DDAC85FDE8B9
        92FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B9
        92FFE8B992FFE8B992FFE8B992FFE8B992FFC1906FFDFFFFFF00A971516BDDB1
        8DF4DCA77BFFDCA67AFFDAA47AFFD8A279FFD5A076FFD49E75FFD29D73FFCF9A
        72FFCE9970FFCB966FFFC9946CFFC49A7AF4A971516BFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
    object cxDateEdit1: TcxDateEdit
      Left = 61
      Top = 5
      TabOrder = 2
      Width = 100
    end
    object cxDateEdit2: TcxDateEdit
      Left = 181
      Top = 5
      TabOrder = 3
      Width = 100
    end
    object BoxSCM: TcxTextEdit
      Left = 299
      Top = 3
      AutoSize = False
      Properties.OnValidate = BoxSCMPropertiesValidate
      TabOrder = 0
      OnDblClick = BoxSCMDblClick
      OnEnter = BoxSCMEnter
      OnKeyDown = BoxSCMKeyDown
      Height = 44
      Width = 220
    end
    object BtnSee: TcxButton
      Left = 525
      Top = 3
      Width = 57
      Height = 44
      Cursor = crDrag
      Caption = #26597#35810
      TabOrder = 1
      OnClick = BtnSeeClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C000000001F7C1F7C1F7C1F7C1F7C000000001F7C
        1F7C1F7C1F7C1F7C1F7C0000FF7FFF7F00001F7C1F7C1F7C0000FF7FFF7F0000
        1F7C1F7C1F7C1F7C0000FF7FFF7F0000000000001F7C0000FF7FFF7F00000000
        00001F7C1F7C1F7C0000FF7FFF7F0000000000001F7C0000FF7FFF7F00000000
        00001F7C1F7C1F7C0000FF7FFF7F0000000000001F7C0000FF7FFF7F00000000
        00001F7C1F7C1F7C0000FF7FFF7FFF7FFF7F00001F7C0000FF7FFF7FFF7FFF7F
        00001F7C1F7C1F7C1F7C0000FF7FFF7F00001F7C1F7C1F7C0000FF7FFF7F0000
        1F7C1F7C1F7C1F7C1F7C1F7C000000001F7C1F7C1F7C1F7C1F7C000000001F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C0000000000000000
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C}
      Layout = blGlyphTop
    end
    object SMPrnBtn: TBitBtn
      Left = 687
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Hint = #25195#30721#25171#21360#29983#20135#30721
      Caption = #25195#30721#25171#21360
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = SMPrnBtnClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00C89561FDCA9865FFCA9765FFCA9765FFCA9765FFCA9764FFC997
        64FFC99764FFCA9865FFC89461FDFFFFFF00FFFFFF00FFFFFF00636363995D5D
        5DD2585858FFC79561FFF9F7F6FFF9F1ECFFF9F1EBFFF8F0E9FFF7EDE6FFF4EA
        E1FFF2E8DEFFFAF8F6FFC79461FF242424FF232323D12323237A6A6A6AFDA7A7
        A7FFB5B5B5FF818181FFAFACAAFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0
        BDFFC5C0BDFFADAAA8FF2C2C2CFFB5B5B5FF9B9B9BFF232323FF707070FFB5B5
        B5FFB5B5B5FF959595FF818181FF818181FF797979FF6E6E6EFF616161FF5252
        52FF434343FF424242FF6E6E6EFFB5B5B5FFB5B5B5FF252525FF757575FFBBBB
        BBFFBBBBBBFF8D8D8DFFD4D4D4FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9
        B9FFB9B9B9FFD3D3D3FF838383FFBBBBBBFFBBBBBBFF2A2A2AFF7A7A7AFFD7D7
        D7FFD7D7D7FF979797FFD8D8D8FFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
        BFFFBFBFBFFFD7D7D7FF8E8E8EFFD7D7D7FFD7D7D7FF3F3F3FFF7E7E7EFFF9F9
        F9FFF9F9F9FFABABABFFDFDFDFFFCBCBCBFFCBCBCBFFCBCBCBFFCBCBCBFFCBCB
        CBFFCBCBCBFFDFDFDFFFA3A3A3FFF9F9F9FFF9F9F9FF616161FF818181F9FCFC
        FCFFFCFCFCFFCBCBCBFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
        F2FFF2F2F2FFF2F2F2FFC6C6C6FFFCFCFCFFFCFCFCFF707070FE818181D2D2D2
        D2FFE8E8E8FF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D
        7DFF7D7D7DFF7D7D7DFF7D7D7DFFE8E8E8FFC4C4C4FF565656DC818181459A9A
        9AFFCCCCCCFFC78B4EFFF9F4EDFFFEE8D8FFFEE8D7FFFDE5D3FFFCE4D1FFFAE0
        C7FFF9DDC3FFFAF4EDFFC7854AFFC3C3C3FF747474FF47474745FFFFFF008181
        8163818181F3C5894CFFF9F4EFFFFEE7D7FFFDE7D5FFFCE6D2FFFBE1CCFFF8DC
        C2FFF6DABDFFFAF4EFFFC48348FF595959F353535363FFFFFF00FFFFFF00FFFF
        FF0081818109C5894BF9F9F4F0FFFCE6D3FFFDE7D3FFFBE3CDFFFAE0C8FFF5D6
        BBFFF3D4B5FFF8F4F0FFC38246F960606009FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894BF7F9F5F1FFFCE3CFFFFCE4CFFFFAE1CAFFF9DDC4FFF4E9
        DFFFF7F2ECFFF5EFE9FFC27E45FBFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894CF6F9F5F1FFFCE3CDFFFBE3CDFFF9E0C8FFF8DCC2FFFDFB
        F8FFFCE6CDFFE2B684FFBF7942A6FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C48649FAF7F2ECFFF8F4EEFFF8F3EDFFF8F3EDFFF8F2ECFFF2E6
        D7FFE2B27DFFDA9163F6B46B3E07FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C17D4460C88B4DBBC88C4FFEC88C4FFFC88D4FF7C98C4FF7C589
        4CFEC4763B94FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
    object BtnSMLog: TBitBtn
      Left = 967
      Top = 8
      Width = 78
      Height = 37
      Cursor = crHandPoint
      Caption = #25195#30721#25253#34920
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = BtnSMLogClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A97151A9C38E
        68FFC08B66FFBE8864FFBB8561FFB9835FFFB47E5CFFB27C5AFFB17B58FFAE79
        57FFAD7656FFAB7554FFA97353FFA97151FFA97151A9FFFFFF00C8926CFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA97251FFFFFFFF00CA946EFFFFFF
        FFFFEBB060FFFFFFFFFFB2B2B2FFAEAEAEFFA5A5A5FFFEFAF7FFA2A2A2FFFEFA
        F7FF989898FF959595FF919191FFFFFFFFFFAA7353FFFFFFFF00CC976FFFFFFF
        FFFFFEFDFBFFFEFCFBFFFEFBF9FFFEFBF9FFFEFAF7FFFEFAF7FFFEFAF7FFFEFA
        F7FFFDF8F4FFFCF6F3FFFCF6F3FFFFFFFFFFAC7554FFFFFFFF00D19C73FFFFFF
        FFFFEFB462FFFFFFFFFFB5B5B5FFB3B3B3FFABABABFFFEFAF7FFA8A8A8FFFDF8
        F5FFA2A2A2FF9E9E9EFF9B9B9BFFFFFFFFFFB07A58FFFFFFFF00D49E75FFFFFF
        FFFFFEFCFAFFFEFBF9FFFEFAF8FFFEFAF8FFFEFAF6FFFEFAF7FFFCF7F4FFFCF7
        F2FFFCF6F0FFFCF5EFFFFCF4EEFFFFFFFFFFB27C5AFFFFFFFF00D5A076FFFFFF
        FFFFF3B663FFFFFFFFFFBABABAFFB8B8B8FFB2B2B2FFFEFAF7FFAFAFAFFFFCF6
        F0FFA9A9A9FFA7A7A7FFA5A5A5FFFFFFFFFFB57E5CFFFFFFFF00D8A279FFFFFF
        FFFFFEFAF8FFFEFAF7FFFEFAF6FFFDF8F6FFFCF7F2FFFEFAF7FFFCF6F0FFFCF5
        EFFFFBF3ECFFFAF1EAFFFAF0E8FFFFFFFFFFB7815EFFFFFFFF00D9A379FFFFFF
        FFFFF6B965FFFFFFFFFFBDBDBDFFBBBBBBFFB7B7B7FFFEFAF7FFB5B5B5FFFCF3
        EDFFB1B1B1FFB0B0B0FFADADADFFFFFFFFFFBA8560FFFFFFFF00DBA47AFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBD8763FFFFFFFF00DCA77BFFDCA7
        7BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA7
        7BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFC08B66FFFFFFFF00DDAC85FDE8B9
        92FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B9
        92FFE8B992FFE8B992FFE8B992FFE8B992FFC1906FFDFFFFFF00A971516BDDB1
        8DF4DCA77BFFDCA67AFFDAA47AFFD8A279FFD5A076FFD49E75FFD29D73FFCF9A
        72FFCE9970FFCB966FFFC9946CFFC49A7AF4A971516BFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
  end
  object cxTab1: TcxTabControl [3]
    Left = 0
    Top = 53
    Width = 1245
    Height = 21
    Align = alTop
    Style = 9
    TabIndex = 0
    TabOrder = 1
    Tabs.Strings = (
      #25152#26377#35746#21333)
    OnChange = cxTab1Change
    OnDblClick = cxTab1DblClick
    ClientRectBottom = 21
    ClientRectRight = 1245
    ClientRectTop = 19
  end
  object PnlMain: TAutoPanel [4]
    Left = 0
    Top = 74
    Width = 1245
    Height = 680
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 2
      Top = 2
      Width = 877
      Height = 430
      Align = alClient
      PopupMenu = PopupMenu1
      TabOrder = 0
      object View1: TcxGridDBBandedTableView
        NavigatorButtons.ConfirmDelete = False
        OnCellDblClick = View1CellDblClick
        OnCustomDrawCell = View1CustomDrawCell
        OnEditing = View1Editing
        OnFocusedItemChanged = View1FocusedItemChanged
        OnFocusedRecordChanged = View1FocusedRecordChanged
        DataController.DataSource = dsMain
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#34892
            Kind = skCount
            FieldName = #35746#21333#21495
            Column = View1DDH
            DisplayText = '12345'
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.HeaderEndEllipsis = True
        OptionsView.HeaderHeight = 40
        OptionsView.Indicator = True
        OptionsView.IndicatorWidth = 36
        OptionsView.BandHeaderHeight = 20
        OptionsView.BandHeaderLineCount = 3
        OptionsView.BandHeaders = False
        OnColumnPosChanged = View1ColumnPosChanged
        OnColumnSizeChanged = View1ColumnPosChanged
        OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
        Bands = <
          item
            Caption = #20135#21697#20449#24687
            FixedKind = fkLeft
          end
          item
            Caption = #29983#20135#20449#24687
          end>
        object View1UUID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'UUID'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object View1DDH: TcxGridDBBandedColumn
          DataBinding.FieldName = #35746#21333#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 72
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object View1RQ: TcxGridDBBandedColumn
          DataBinding.FieldName = #26085#26399
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object View1Fac: TcxGridDBBandedColumn
          Caption = #24037#21378
          DataBinding.FieldName = #29983#20135#24037#21378
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 48
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object View1BH: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object View1TM: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#26465#30721
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 98
          Position.BandIndex = 0
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object View1MC: TcxGridDBBandedColumn
          DataBinding.FieldName = #20013#25991#21517#31216
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 6
          Position.RowIndex = 0
        end
        object View1GG: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object View1CJCC: TcxGridDBBandedColumn
          DataBinding.FieldName = #35009#21098#23610#23544
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle1
          Width = 70
          Position.BandIndex = 0
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object View1HX: TcxGridDBBandedColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 9
          Position.RowIndex = 0
        end
        object View1YS: TcxGridDBBandedColumn
          DataBinding.FieldName = #39068#33394
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 0
          Position.ColIndex = 10
          Position.RowIndex = 0
        end
        object View1SL: TcxGridDBBandedColumn
          Caption = #35746#21333#25968#37327
          DataBinding.FieldName = #25968#37327
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 74
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object View1SCSL: TcxGridDBBandedColumn
          DataBinding.FieldName = #29983#20135#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle13
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object View1DW: TcxGridDBBandedColumn
          Caption = #21333#20301
          DataBinding.FieldName = #25968#37327#21333#20301
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 40
          Position.BandIndex = 1
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object View1DXS: TcxGridDBBandedColumn
          DataBinding.FieldName = #21333#31665#25968
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 45
          Position.BandIndex = 1
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object View1MBS: TcxGridDBBandedColumn
          DataBinding.FieldName = #27599#21253#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1MBSPropertiesValidate
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle11
          Width = 38
          OnHeaderClick = View1MBSHeaderClick
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object View1BS: TcxGridDBBandedColumn
          Caption = #21253#25968
          DataBinding.FieldName = 'BAGS'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 52
          Position.BandIndex = 1
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object View1TMS: TcxGridDBBandedColumn
          DataBinding.FieldName = #26465#30721#25968
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 52
          Position.BandIndex = 1
          Position.ColIndex = 6
          Position.RowIndex = 0
        end
        object View1DYS: TcxGridDBBandedColumn
          DataBinding.FieldName = #25171#21360#25968
          PropertiesClassName = 'TcxTextEditProperties'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 58
          Position.BandIndex = 1
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object View1XD: TcxGridDBBandedColumn
          DataBinding.FieldName = #19979#21333#20154
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 9
          Position.RowIndex = 0
        end
        object View1GCJQ: TcxGridDBBandedColumn
          DataBinding.FieldName = #24037#21378#20132#36135#26085#26399
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 10
          Position.RowIndex = 0
        end
        object View1MF: TcxGridDBBandedColumn
          DataBinding.FieldName = #38376#24133
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 11
          Position.RowIndex = 0
        end
        object View1KZ: TcxGridDBBandedColumn
          DataBinding.FieldName = #20811#37325
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 12
          Position.RowIndex = 0
        end
        object View1ID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object View1SCGX: TcxGridDBBandedColumn
          DataBinding.FieldName = #29983#20135#24037#24207
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 13
          Position.RowIndex = 0
        end
      end
      object Lv1: TcxGridLevel
        GridView = View1
      end
    end
    object PnlBottom: TAutoPanel
      Left = 2
      Top = 440
      Width = 1241
      Height = 238
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 4
      object GrpSCMBox1: TAutoGrpBox
        Left = 2
        Top = 2
        Width = 875
        Height = 234
        Align = alClient
        Caption = #20851#32852#30340#29983#20135#30721
        TabOrder = 0
        OnDblClick = GrpSCMBox1DblClick
        object cxGrid2: TcxGrid
          Left = 2
          Top = 14
          Width = 871
          Height = 218
          Align = alClient
          PopupMenu = PopupMenu2
          TabOrder = 0
          object View2: TcxGridDBBandedTableView
            PopupMenu = PopupMenu2
            NavigatorButtons.ConfirmDelete = False
            OnCellDblClick = View2CellDblClick
            OnCustomDrawCell = View2CustomDrawCell
            OnFocusedItemChanged = View2FocusedItemChanged
            OnFocusedRecordChanged = View2FocusedRecordChanged
            DataController.DataSource = dsSCM
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #20849' 0 '#34892
                Kind = skCount
                FieldName = #29983#20135#30721
                Column = View2SCM
              end
              item
                Format = '0'
                Kind = skSum
                FieldName = #26412#21253#25968#37327
                Column = View2BBSL
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.BandHeaders = False
            OnColumnPosChanged = View2ColumnPosChanged
            OnColumnSizeChanged = View2ColumnSizeChanged
            Bands = <
              item
                Caption = 'FIX'
                FixedKind = fkLeft
              end
              item
                Caption = 'INFO'
              end>
            object View2BH: TcxGridDBBandedColumn
              Tag = 99
              DataBinding.FieldName = #32534#21495
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Alignment.Vert = taVCenter
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 36
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object View2SCM: TcxGridDBBandedColumn
              Tag = 99
              DataBinding.FieldName = #29983#20135#30721
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 150
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object View2BBSL: TcxGridDBBandedColumn
              Tag = 99
              DataBinding.FieldName = #26412#21253#25968#37327
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 58
              Position.BandIndex = 0
              Position.ColIndex = 2
              Position.RowIndex = 0
            end
            object View2MBSL: TcxGridDBBandedColumn
              Tag = 99
              DataBinding.FieldName = #27599#21253#25968#37327
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 59
              Position.BandIndex = 0
              Position.ColIndex = 3
              Position.RowIndex = 0
            end
            object View2DY: TcxGridDBBandedColumn
              Tag = 99
              DataBinding.FieldName = #25171#21360
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Glyph.Data = {
                36090000424D3609000000000000360000002800000030000000100000000100
                18000000000000090000C40E0000C40E00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FFFFFFFFFFFF00000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000000000FF00
                0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFF0000000000FF0000FF0000FF000000FFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000000000FF0000FF0000FF00
                00FF0000FF000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFF0000FF0000FF0000FFFFFFFF0000FF0000FF0000FF000000FFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000FF0000FFFFFFFFFFFFFFFF
                FFFF0000FF0000FF0000FF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
                00FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FFFFFFFFFFFF00000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
              Properties.GlyphCount = 3
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 50
              Position.BandIndex = 0
              Position.ColIndex = 4
              Position.RowIndex = 0
            end
            object View2CS: TcxGridDBBandedColumn
              Tag = 99
              Caption = #27425#25968
              DataBinding.FieldName = #25171#21360#27425#25968
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 40
              Position.BandIndex = 0
              Position.ColIndex = 5
              Position.RowIndex = 0
            end
            object View2SID: TcxGridDBBandedColumn
              Tag = 99
              DataBinding.FieldName = 'SID'
              Visible = False
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 40
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
          end
          object Lv2: TcxGridLevel
            GridView = View2
          end
        end
      end
      object PnlBRight: TAutoPanel
        Left = 885
        Top = 2
        Width = 354
        Height = 234
        Align = alRight
        BevelInner = bvLowered
        TabOrder = 2
        object GrpGXBox1: TAutoGrpBox
          Left = 2
          Top = 2
          Width = 350
          Height = 125
          Align = alClient
          Caption = #29983#20135#24037#24207'  ('#21452#20987#20462#25913')'
          TabOrder = 0
          OnDblClick = GrpSCMBox1DblClick
          object BoxSCGX: TcxDBMemo
            Left = 2
            Top = 14
            Align = alClient
            DataBinding.DataField = #29983#20135#24037#24207
            DataBinding.DataSource = dsMain
            Properties.ReadOnly = True
            Properties.ScrollBars = ssVertical
            Style.Color = clBtnFace
            TabOrder = 0
            OnDblClick = BoxSCGXDblClick
            Height = 109
            Width = 346
          end
        end
        object GrpEdtLog: TAutoGrpBox
          Left = 2
          Top = 127
          Width = 350
          Height = 105
          Align = alBottom
          Caption = #20462#25913#26085#24535
          TabOrder = 1
          OnDblClick = GrpSCMBox1DblClick
          object cxLogMemo: TcxMemo
            Left = 2
            Top = 14
            Align = alClient
            Properties.ReadOnly = True
            Properties.ScrollBars = ssBoth
            Style.Color = clBtnFace
            TabOrder = 0
            Height = 89
            Width = 346
          end
        end
      end
      object cxSplitterB: TcxSplitter
        Left = 877
        Top = 2
        Width = 8
        Height = 234
        HotZoneClassName = 'TcxSimpleStyle'
        AlignSplitter = salRight
        Control = PnlBRight
      end
    end
    object cxSplitterA: TcxSplitter
      Left = 2
      Top = 432
      Width = 1241
      Height = 8
      HotZoneClassName = 'TcxSimpleStyle'
      AlignSplitter = salBottom
      Control = PnlBottom
    end
    object PnlAGrp: TAutoGrpBox
      Left = 887
      Top = 2
      Width = 356
      Height = 430
      Align = alRight
      Caption = #26368#26032#25195#30721#20449#24687
      TabOrder = 2
      object PnlcTop: TAutoPanel
        Left = 2
        Top = 14
        Width = 352
        Height = 34
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object SpeedButton1: TSpeedButton
          Left = 6
          Top = 8
          Width = 112
          Height = 22
          Cursor = crHandPoint
          Caption = #31435#21363#21047#26032#25195#30721#25968#25454
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = SpeedButton1Click
        end
        object cxChkAuto: TcxCheckBox
          Left = 129
          Top = 7
          Cursor = crHandPoint
          Caption = '('#27599' 3 '#31186')'#33258#21160#21047#26032
          ParentFont = False
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clBlue
          Style.Font.Height = -12
          Style.Font.Name = #23435#20307
          Style.Font.Style = [fsUnderline]
          Style.IsFontAssigned = True
          TabOrder = 0
          OnClick = cxChkAutoClick
          Width = 127
        end
        object cxChkDay: TcxCheckBox
          Left = 257
          Top = 7
          Cursor = crHandPoint
          Caption = #26174#31034#20840#22825#35760#24405
          ParentFont = False
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clBlue
          Style.Font.Height = -12
          Style.Font.Name = #23435#20307
          Style.Font.Style = [fsUnderline]
          Style.IsFontAssigned = True
          TabOrder = 1
          OnClick = cxChkDayClick
          Width = 96
        end
      end
      object cxGrid3: TcxGrid
        Left = 2
        Top = 48
        Width = 352
        Height = 380
        Align = alClient
        TabOrder = 1
        object View3: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View3CustomDrawCell
          DataController.DataSource = dsLog
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849' 0 '#34892
              Kind = skCount
              FieldName = #29983#20135#30721
            end
            item
              Format = '0'
              Kind = skSum
              FieldName = #26412#21253#25968#37327
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.GroupByBox = False
          OptionsView.BandHeaders = False
          OnColumnPosChanged = View3ColumnPosChanged
          OnColumnSizeChanged = View3ColumnSizeChanged
          Bands = <
            item
              Caption = 'FIX'
              FixedKind = fkLeft
            end
            item
              Caption = 'INFO'
            end>
          object View3RQ: TcxGridDBBandedColumn
            DataBinding.FieldName = #25195#30721#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 113
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View3ZT: TcxGridDBBandedColumn
            DataBinding.FieldName = #22788#29702#29366#24577
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 200
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View3Man: TcxGridDBBandedColumn
            DataBinding.FieldName = #25195#30721#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View3SCM: TcxGridDBBandedColumn
            DataBinding.FieldName = #29983#20135#30721
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 112
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View3DDH: TcxGridDBBandedColumn
            DataBinding.FieldName = #35746#21333#21495
            Visible = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View3ID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 112
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
        end
        object Lv3: TcxGridLevel
          GridView = View3
        end
      end
    end
    object cxSplitterC: TcxSplitter
      Left = 879
      Top = 2
      Width = 8
      Height = 430
      HotZoneClassName = 'TcxSimpleStyle'
      AlignSplitter = salRight
      Control = PnlAGrp
    end
  end
  object PrnPanel: TPgtPanel [5]
    Left = 91
    Top = 174
    Width = 433
    Height = 268
    Performance = kspNoBuffer
    Transparent = False
    Visible = False
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkHide
    Color = clBtnFace
    Caption = #25171#21360#26465#30721#21333
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = True
    ShowCaption = True
    OnHide = PrnPanelHide
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = False
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 4
    NormalHeight = {00000000}
    object LblTMS: TLabel
      Left = 66
      Top = 40
      Width = 273
      Height = 27
      Caption = #26412#27425#20849#26377' 0 '#20010#26465#30721','#24050#25171#21360' 0 '#20010
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 69
      Top = 92
      Width = 105
      Height = 21
      Caption = #25171#21360#26465#30721#21495': '#20174
    end
    object Label6: TLabel
      Left = 251
      Top = 92
      Width = 16
      Height = 21
      Caption = #33267
    end
    object Label7: TLabel
      Left = 344
      Top = 92
      Width = 16
      Height = 21
      Caption = #21495
    end
    object Label9: TLabel
      Left = 66
      Top = 132
      Width = 68
      Height = 21
      Caption = #25171#21360#26684#24335':'
    end
    object BoxMin: TcxTextEdit
      Left = 184
      Top = 89
      TabOrder = 0
      Width = 57
    end
    object BoxMax: TcxTextEdit
      Left = 277
      Top = 89
      TabOrder = 1
      Width = 57
    end
    object BtnPrn: TBitBtn
      Left = 85
      Top = 216
      Width = 89
      Height = 33
      Cursor = crHandPoint
      Caption = #25171#21360
      TabOrder = 6
      OnClick = BtnPrnClick
      Glyph.Data = {
        E6000000424DE6000000000000007600000028000000100000000E0000000100
        0400000000007000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333330000000000003330777777777777033088888888899703308888888888
        870333000000000000333330FCCCCCCF03333330FFFFFFFF03333330FCCCCCCF
        03333330FFFFFFFF03333330FCCCCCCF03333330FFFFFFFF0333333000000000
        03333333333333333333}
    end
    object btnCancel: TBitBtn
      Left = 264
      Top = 216
      Width = 89
      Height = 33
      Cursor = crHandPoint
      Cancel = True
      Caption = #21462#28040
      TabOrder = 7
      OnClick = btnCancelClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object cxRb1: TcxRadioButton
      Left = 145
      Top = 135
      Width = 126
      Height = 17
      Cursor = crHandPoint
      Caption = #29983#20135#30721#26684#24335'A'
      Checked = True
      TabOrder = 2
      TabStop = True
    end
    object cxRb2: TcxRadioButton
      Left = 277
      Top = 135
      Width = 124
      Height = 17
      Cursor = crHandPoint
      Caption = #29983#20135#30721#26684#24335'B'
      TabOrder = 3
    end
    object ChkSHowPrnDlg: TcxCheckBox
      Left = 22
      Top = 168
      Caption = #25171#21360#21069#26174#31034#25171#21360#26426#23545#35805#26694'('#40664#35748#19981#26174#31034')'
      TabOrder = 4
      OnClick = ChkSHowPrnDlgClick
      Width = 289
    end
    object chkReView: TcxCheckBox
      Left = 317
      Top = 168
      Caption = #25171#21360#39044#35272
      TabOrder = 5
      OnClick = ChkSHowPrnDlgClick
      Width = 89
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    OnCalcFields = cdsMainCalcFields
    OnFetchProgress = cdsMainFetchProgress
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#29983#20135'_'#29983#20135#20219#21153'View'
      'ORDER BY '#26085#26399' DESC,'#35746#21333#21495','#24207#21495)
    Left = 168
    Top = 216
    object cdsMainBAGS: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'BAGS'
      Calculated = True
    end
    object cdsMainUUID: TStringField
      FieldName = 'UUID'
      Size = 50
    end
    object cdsMainStringField2: TStringField
      FieldName = #29983#20135#20256#36882#21333#21495
      Size = 30
    end
    object cdsMainStringField3: TStringField
      FieldName = #24207#21495
      Size = 10
    end
    object cdsMainStringField4: TStringField
      FieldName = #35746#21333#21495
      Size = 50
    end
    object cdsMainDateTimeField: TDateTimeField
      FieldName = #26085#26399
    end
    object cdsMainStringField5: TStringField
      FieldName = #29983#20135#24037#21378
      Size = 50
    end
    object cdsMainStringField6: TStringField
      FieldName = #20135#21697#32534#21495
      Size = 32
    end
    object cdsMainStringField7: TStringField
      FieldName = #20135#21697#26465#30721
      Size = 50
    end
    object cdsMainStringField8: TStringField
      FieldName = #20013#25991#21517#31216
      Size = 180
    end
    object cdsMainStringField9: TStringField
      FieldName = #20135#21697#35268#26684
      Size = 180
    end
    object cdsMainStringField10: TStringField
      FieldName = #33457#22411#20013#25991#21517#31216
      Size = 80
    end
    object cdsMainStringField11: TStringField
      FieldName = #39068#33394
      Size = 100
    end
    object cdsMainStringField12: TStringField
      FieldName = #38376#24133
      Size = 50
    end
    object cdsMainStringField13: TStringField
      FieldName = #20811#37325
      Size = 50
    end
    object cdsMainFloatField: TFloatField
      FieldName = #25968#37327
    end
    object cdsMainStringField14: TStringField
      FieldName = #25968#37327#21333#20301
      Size = 10
    end
    object cdsMainFloatField2: TFloatField
      FieldName = #21333#31665#25968
    end
    object cdsMainIntegerField: TIntegerField
      FieldName = #27599#21253#25968#37327
    end
    object cdsMainID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object cdsMainStringField16: TStringField
      FieldName = #19979#21333#20154
      Size = 30
    end
    object cdsMainDateTimeField3: TDateTimeField
      FieldName = #24037#21378#20132#36135#26085#26399
    end
    object cdsMainIntegerField2: TIntegerField
      FieldName = #26465#30721#25968
    end
    object cdsMainFloatField3: TFloatField
      FieldName = #21253#25968
      ReadOnly = True
    end
    object cdsMainFloatField4: TFloatField
      FieldName = #29983#20135#25968#37327
    end
    object cdsMainStringField: TStringField
      FieldName = #29983#20135#24037#24207
      Size = 200
    end
    object cdsMainIntegerField3: TIntegerField
      FieldName = #25171#21360#25968
    end
    object cdsMainStringField15: TStringField
      FieldName = #35009#21098#23610#23544
      Size = 250
    end
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 208
    Top = 216
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 56
    Top = 152
  end
  object dlgSave1: TSaveDialog
    DefaultExt = 'Xlsx'
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xls*'
    Left = 240
    Top = 160
  end
  object RMReport1: TRMReport
    SaveReportOptions.UseRegistry = True
    SaveReportOptions.RegistryPath = 'ReportMachine\ReportSettings\'
    InitialZoom = pzDefault
    ModifyPrepared = False
    PreviewButtons = [pbZoom, pbLoad, pbSave, pbPrint, pbFind, pbPageSetup, pbExit, pbSaveToXLS, pbMailTo]
    Left = 640
    Top = 280
    ReportForm = {2B000000}
  end
  object RMBarCodeObject1: TRMBarCodeObject
    Left = 676
    Top = 276
  end
  object RMDADOComponents1: TRMDADOComponents
    Left = 716
    Top = 276
  end
  object RMDialogControls1: TRMDialogControls
    Left = 756
    Top = 276
  end
  object RMRTFExport1: TRMRTFExport
    ShowDialog = False
    ExportImageFormat = ifJPG
    Left = 684
    Top = 316
  end
  object RMPDFExport1: TRMPDFExport
    ShowDialog = False
    PixelFormat = pf8bit
    ExportImageFormat = ifJPG
    Left = 716
    Top = 316
  end
  object RMXLSExport1: TRMXLSExport
    ShowDialog = False
    ShowExcel = False
    ShowAfterExport = False
    MultiSheet = False
    Left = 644
    Top = 316
  end
  object cdsSCM: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = cdsSCMAfterClose
    Parameters = <>
    SQL.Strings = (
      'DBO.'#29983#20135#30721#25253#24037#24773#20917' '#39'52EE6C53820E43DCBFDFB1985794543A'#39)
    Left = 200
    Top = 592
  end
  object dsSCM: TDataSource
    DataSet = cdsSCM
    Left = 240
    Top = 592
  end
  object ClickTimer: TTimer
    Enabled = False
    Interval = 300
    OnTimer = ClickTimerTimer
    Left = 120
    Top = 312
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 184
    Top = 168
    object MneTop200: TMenuItem
      Caption = #26174#31034#21069' &200 '#34892#25968#25454
      Hint = 'TOP 200'
      OnClick = MneTop200Click
    end
    object MneTop10: TMenuItem
      Caption = #26174#31034#21069' &10% '#30340#25968#25454
      Hint = 'TOP 10 PERCENT'
      OnClick = MneTop200Click
    end
    object MneTop50: TMenuItem
      Caption = #26174#31034#21069' &50% '#30340#25968#25454
      Hint = 'TOP 50 PERCENT'
      OnClick = MneTop200Click
    end
    object mneN1: TMenuItem
      Caption = '-'
    end
    object MneTop100: TMenuItem
      Caption = #26174#31034#25152#26377#25968#25454#34892'(&A)'
      Hint = 'TOP 100 PERCENT'
      OnClick = MneTop200Click
    end
  end
  object PopupMenu2: TPopupMenu
    OnPopup = PopupMenu2Popup
    Left = 304
    Top = 584
    object MnuFresh: TMenuItem
      Caption = #21047#26032#29983#20135#30721#25968#25454'(&R)'
      OnClick = MnuFreshClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object MnuChangeMbsl: TMenuItem
      Caption = #20174#32534#21495'"8"'#24320#22987#20462#25913#27599#21253#25968#37327#20026'xxx'
      ShortCut = 117
      OnClick = MnuChangeMbslClick
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object mnuAddSCM: TMenuItem
      Caption = #28155#21152#19968#20010#29983#20135#30721'(&A)'
      OnClick = mnuAddSCMClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MnuUnLockAll: TMenuItem
      Caption = #35299#38145#24403#21069#25152#26377#26465#30721#30340#25171#21360#29366#24577'(&U)'
      OnClick = MnuUnLockAllClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnuEdtFld: TMenuItem
      Caption = #32534#36753'"'#26412#21253#25968#37327'"'
      OnClick = mnuEdtFldClick
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object mnuAutoFresh: TMenuItem
      Caption = #27599#38548' n '#31186#33258#21160#21047#26032#29983#20135#30721#25968#25454
      OnClick = mnuAutoFreshClick
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object mnudelScm: TMenuItem
      Caption = #21024#38500#36873#25321#30340#29983#20135#30721'(&D)'
      OnClick = mnudelScmClick
    end
  end
  object cdsLog: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT TOP 200 SUBSTRING(CONVERT(varchar(19),ScanDate,120),6,14)' +
        ' as '#25195#30721#26102#38388',SCM,'
      
        ' DealMsg AS '#22788#29702#29366#24577',EmpXM AS '#25195#30721#20154',OrderNo AS '#35746#21333#21495',QRCode,ID FROM '#29983#20135'_'#25195 +
        #30721#24050#22788#29702
      'ORDER BY ID DESC')
    Left = 1056
    Top = 232
  end
  object dsLog: TDataSource
    DataSet = cdsLog
    Left = 1096
    Top = 232
  end
  object OpenLogTimer: TTimer
    Tag = -1
    Interval = 400
    OnTimer = OpenLogTimerTimer
    Left = 960
    Top = 224
  end
  object reOpenScmTimer: TTimer
    Tag = -1
    Enabled = False
    Interval = 301
    OnTimer = reOpenScmTimerTimer
    Left = 376
    Top = 592
  end
end
