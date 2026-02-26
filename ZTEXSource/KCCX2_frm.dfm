inherited FrmKccx2: TFrmKccx2
  Caption = #24211#23384#26597#35810
  ClientHeight = 746
  ClientWidth = 1172
  OnShow = FormShow
  ExplicitWidth = 1188
  ExplicitHeight = 785
  PixelsPerInch = 96
  TextHeight = 12
  object pnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1172
    Height = 109
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Bevel1: TBevel
      Left = -37
      Top = 8
      Width = 785
      Height = 28
      Shape = bsBottomLine
    end
    object Label1: TLabel
      Left = 10
      Top = 64
      Width = 48
      Height = 12
      Caption = #20135#21697#32534#21495
    end
    object Label4: TLabel
      Left = 192
      Top = 64
      Width = 48
      Height = 12
      Caption = #20135#21697#21517#31216
    end
    object Label6: TLabel
      Left = 373
      Top = 64
      Width = 48
      Height = 12
      Caption = #20135#21697#35268#26684
    end
    object Label7: TLabel
      Left = 373
      Top = 42
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label2: TLabel
      Left = 16
      Top = 11
      Width = 86
      Height = 19
      Caption = #20135#21697#31867#22411':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 10
      Top = 42
      Width = 48
      Height = 12
      Caption = #24320#22987#26085#26399
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 192
      Top = 42
      Width = 48
      Height = 12
      Caption = #25130#27490#26085#26399
    end
    object Label16: TLabel
      Left = 564
      Top = 43
      Width = 48
      Height = 12
      Caption = #24037#21378#31616#31216
    end
    object Label18: TLabel
      Left = 564
      Top = 64
      Width = 48
      Height = 12
      Caption = #39068'    '#33394
    end
    object Label15: TLabel
      Left = 10
      Top = 86
      Width = 48
      Height = 12
      Caption = #33457#22411#21517#31216
    end
    object lbl1: TLabel
      Left = 192
      Top = 86
      Width = 48
      Height = 12
      Hint = #29983#20135#35746#21333#21495
      Caption = #29983#20135#37096#38376
      ParentShowHint = False
      ShowHint = True
    end
    object Label17: TLabel
      Left = 373
      Top = 86
      Width = 48
      Height = 12
      Caption = #19994#21153#21517#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object btnClearbtn1: TSpeedButton
      Left = 618
      Top = 82
      Width = 121
      Height = 20
      Cursor = crHandPoint
      Caption = #28165#38500#26597#35810#26465#20214
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      OnClick = btnClearbtn1Click
    end
    object SetBtn: TSpeedButton
      Left = 664
      Top = 8
      Width = 71
      Height = 22
      Cursor = crHandPoint
      Caption = #21021#22987#35774#32622
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        040000000000800000000000000000000000100000001000000014101100299A
        990053535300CAC9CA00BD0708007CFAF900B24746002F2C2B00D08B8C00B6B4
        B40072737300B0333400C06B6B00F3F9F800740204007C8E9000999999999993
        93939000000000A3933990DDDDDDD22D9933F0D33939DA23393990D00770A2AD
        99399037D5D1002A933990D01A129F72AF3390D2027067B8E06C90D30D8BCCCC
        A8A4F0D3AF825555555490DD323655555554907200BC555555549FAAF204BBBB
        B6B43333336CC444444433333384444444443993939999999999}
      OnClick = SetBtnClick
    end
    object pnlTop2: TAutoPanel
      Left = 754
      Top = 2
      Width = 416
      Height = 105
      Align = alRight
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 0
      object SeeBtn: TBitBtn
        Left = 17
        Top = 12
        Width = 71
        Height = 81
        Cursor = crHandPoint
        Caption = #31435#21363#26597#35810
        TabOrder = 0
        OnClick = SeeBtnClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
          66666666600066660006666660A066660A066666600086680006666660A00000
          0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
          066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
          666660FF00000086666666006666666666666666666666666666}
        Layout = blGlyphTop
      end
      object PrintBtn: TBitBtn
        Left = 175
        Top = 12
        Width = 71
        Height = 81
        Cursor = crHandPoint
        Caption = #25171#21360#34920#26684
        TabOrder = 2
        OnClick = PrintBtnClick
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
        Layout = blGlyphTop
      end
      object exitBtn: TBitBtn
        Left = 333
        Top = 12
        Width = 71
        Height = 81
        Cursor = crHandPoint
        Caption = #36864#20986'(&X)'
        TabOrder = 4
        OnClick = exitBtnClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
          666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
          6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
          60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
          6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
        Layout = blGlyphTop
      end
      object JZBtn: TBitBtn
        Left = 254
        Top = 12
        Width = 71
        Height = 81
        Cursor = crHandPoint
        Caption = #26399#26411#32467#36716
        Enabled = False
        TabOrder = 3
        OnClick = JZBtnClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF8482848482848482848482848482848482848482
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000000000848284FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284000000000000FFFFFFFFFFFF000000
          FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000FFFFFFFFFFFF848284FF
          FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
          FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFF000000FFFFFF840000840000840000840000840000840000848284FF
          FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
          FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000848284CED3D684828484
          8284848284848284848284848284848284FFFFFF000000FFFFFFFFFFFF000000
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF848284848284848284848284FF
          FFFF848284848284FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF000000FFFFFFFFFFFF84000084000084000084000084000084000084
          0000840000840000840000840000840000840000840000FFFFFFFFFFFF840000
          8400008400008400008400008400008400008400008400008400008400008400
          00840000840000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        Layout = blGlyphTop
      end
      object ExportBtn: TBitBtn
        Left = 96
        Top = 12
        Width = 71
        Height = 81
        Cursor = crHandPoint
        Caption = #23548#20986#25968#25454
        TabOrder = 1
        OnClick = ExportBtnClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF8482848482848482848482848482848482848482
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000000000848284FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284000000000000FFFFFFFFFFFF000000
          FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000FFFFFFFFFFFF848284FF
          FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
          FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFF000000FFFFFF840000840000840000840000840000840000848284FF
          FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
          FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
          84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000848284CED3D684828484
          8284848284848284848284848284848284FFFFFF000000FFFFFFFFFFFF000000
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF848284848284848284848284FF
          FFFF848284848284FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF000000FFFFFFFFFFFF84000084000084000084000084000084000084
          0000840000840000840000840000840000840000840000FFFFFFFFFFFF840000
          8400008400008400008400008400008400008400008400008400008400008400
          00840000840000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        Layout = blGlyphTop
      end
    end
    object BoxCPBH: TcxButtonEdit
      Left = 62
      Top = 60
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxCPBHPropertiesButtonClick
      TabOrder = 10
      Width = 121
    end
    object BoxCPMC: TcxTextEdit
      Left = 246
      Top = 60
      TabOrder = 11
      Width = 121
    end
    object CPGGBox: TcxComboBox
      Left = 430
      Top = 60
      TabOrder = 12
      Width = 121
    end
    object cxRB1: TcxRadioButton
      Tag = 1
      Left = 126
      Top = 7
      Width = 57
      Height = 25
      Cursor = crHandPoint
      Caption = #38754#26009
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 1
      TabStop = True
      OnClick = cxRB1Click
    end
    object cxRadioButton1: TcxRadioButton
      Tag = 2
      Left = 208
      Top = 7
      Width = 57
      Height = 25
      Cursor = crHandPoint
      Caption = #36741#26009
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 2
      OnClick = cxRB1Click
    end
    object cxRadioButton2: TcxRadioButton
      Tag = 3
      Left = 291
      Top = 7
      Width = 76
      Height = 25
      Cursor = crHandPoint
      Caption = #21322#25104#21697
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 3
      OnClick = cxRB1Click
    end
    object cxRadioButton3: TcxRadioButton
      Tag = 4
      Left = 392
      Top = 7
      Width = 57
      Height = 25
      Cursor = crHandPoint
      Caption = #25104#21697
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 4
      OnClick = cxRB1Click
    end
    object cxDateEdit1: TcxDateEdit
      Left = 62
      Top = 38
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      TabOrder = 6
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 246
      Top = 38
      TabOrder = 7
      Width = 121
    end
    object DDHBox: TcxButtonEdit
      Left = 430
      Top = 38
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 8
      Width = 121
    end
    object BoxGCJC: TcxButtonEdit
      Left = 618
      Top = 38
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxGCJCPropertiesButtonClick
      TabOrder = 9
      Width = 121
    end
    object chkdy0: TcxCheckBox
      Left = 558
      Top = 10
      Cursor = crHandPoint
      Caption = #20165#20313#39069'<>0'
      ParentFont = False
      Properties.Glyph.Data = {
        46050000424D46050000000000003600000028000000240000000C0000000100
        18000000000010050000130B0000130B00000000000000000000F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F01B1B1B0000000000000000000000000000000000000000
        00000000222222F0F0F0F0F0F01B1B1B00000000000000000000000000000000
        00000000000000001B1B1BF0F0F0F0F0F0222222000000000000000000000000
        000000000000000000000000141414F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
        FFFFB7B7B1DEDED8FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
        F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
        F0F0F0F0F0000000FFFFFF9F9F860202840E0E72D2D2B9FFFFFFFFFFFFFFFFFF
        000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
        FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000B7B7AC02027E0202FF0202F7
        1A1A64CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
        FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
        4949C90202FF7474FC4848FB0202F41A1A64CACAB4FFFFFF000000F0F0F0F0F0
        F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
        F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
        000000F0F0F0F0F0F00000008282FF5858F5FFFFFDFFFFFF3434FE0202FC0B0B
        62D6D6C9000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
        FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
        FFFCFCFEFFFFFF4040FF0202F65353AC000000F0F0F0F0F0F0000000FFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
        F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2929F26161FF000000F0
        F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        505050F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F02A2A2A0000000000000000
        00000000000000000000000000000000323232F0F0F0F0F0F000000000000000
        00000000000000000000000000000000000000002A2A2AF0F0F0F0F0F0000000
        000000000000000000000000000000000000000000000000232323F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0}
      Properties.GlyphCount = 3
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 5
      Width = 78
    end
    object BoxColor: TcxTextEdit
      Left = 618
      Top = 60
      TabOrder = 13
      Width = 121
    end
    object BoxHXMC: TcxTextEdit
      Left = 62
      Top = 82
      TabOrder = 14
      Width = 121
    end
    object BoxSCBM: TcxTextEdit
      Left = 246
      Top = 82
      TabOrder = 15
      Width = 121
    end
    object boxYWY: TcxTextEdit
      Left = 430
      Top = 82
      TabOrder = 16
      Width = 121
    end
  end
  object cxPage1: TcxPageControl [1]
    Left = 0
    Top = 109
    Width = 1172
    Height = 637
    ActivePage = cxTabSheet1
    Align = alClient
    Style = 9
    TabOrder = 1
    ClientRectBottom = 637
    ClientRectRight = 1172
    ClientRectTop = 19
    object cxTabSheet1: TcxTabSheet
      Caption = #38754#26009
      ImageIndex = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 1172
        Height = 618
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View1CustomDrawCell
          DataController.DataSource = dsML
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 20
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnSizeChanged
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View1CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 180
          end
          object View1CPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 150
          end
          object View1QCPS: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#21305#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1QCSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1BQRKPS: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#21305#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1BQRKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1CIPIN: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#27425#21697
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1BQCKPS: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#21305#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1BQCKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1CIPOUT: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#27425#21697
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1QMPS: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#21305#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1QMSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
        end
        object Lv1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #36741#26009
      ImageIndex = 1
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 1172
        Height = 618
        Align = alClient
        TabOrder = 0
        object View2: TcxGridDBTableView
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View1CustomDrawCell
          DataController.DataSource = dsFL
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 20
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnSizeChanged
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View2CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View2CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 180
          end
          object View2CPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 150
          end
          object View2QCSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View2BQRKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View2BQCKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View2QMSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
        end
        object Lv2: TcxGridLevel
          GridView = View2
        end
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #21322#25104#21697
      ImageIndex = 2
      object cxGrid3: TcxGrid
        Left = 0
        Top = 0
        Width = 1172
        Height = 618
        Align = alClient
        TabOrder = 0
        object View3: TcxGridDBTableView
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View1CustomDrawCell
          DataController.DataSource = dsBCP
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 20
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnSizeChanged
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View3WFGC: TcxGridDBColumn
            DataBinding.FieldName = #22806#21457#24037#21378
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 180
          end
          object View3CPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 122
          end
          object View3QCXS: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3QCSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3BQRKXS: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3BQRKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3BQCKXS: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3BQCKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3QMXS: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View3QMSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
        end
        object Lv3: TcxGridLevel
          GridView = View3
        end
      end
    end
    object cxTabSheet4: TcxTabSheet
      Caption = #25104#21697
      ImageIndex = 3
      object cxGrid4: TcxGrid
        Left = 0
        Top = 0
        Width = 1172
        Height = 618
        Align = alClient
        TabOrder = 0
        object View4: TcxGridDBTableView
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View1CustomDrawCell
          DataController.DataSource = dsCP
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 20
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnSizeChanged
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View4CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 180
          end
          object View4CPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 130
          end
          object View4QCXS: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4QCSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4BQRKXS: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4BQRKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20837#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4BQCKXS: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4BQCKSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#20986#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4QMXS: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View4QMSL: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
        end
        object Lv4: TcxGridLevel
          GridView = View4
        end
      end
    end
  end
  object msgPnl: TAutoPanel [2]
    Left = 368
    Top = 416
    Width = 305
    Height = 105
    BevelInner = bvLowered
    Color = clLime
    TabOrder = 2
    Visible = False
    object lblMsg: TLabel
      Left = 8
      Top = 24
      Width = 260
      Height = 20
      Caption = #27491#22312#32467#36716#25968#25454#65292#35831#31245#20505#12290#12290#12290
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object PBAR: TProgressBar
      Left = 8
      Top = 72
      Width = 289
      Height = 17
      Position = 30
      TabOrder = 0
    end
  end
  inherited ClassTimer: TTimer
    Left = 574
    Top = 332
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 542
    Top = 332
  end
  object cdsML: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.KCCX2_ML')
    Left = 446
    Top = 332
  end
  object dsML: TDataSource
    DataSet = cdsML
    Left = 478
    Top = 332
  end
  object cxMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 606
    Top = 332
  end
  object cdsFL: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.KCCX2_FL')
    Left = 446
    Top = 364
  end
  object dsFL: TDataSource
    DataSet = cdsFL
    Left = 478
    Top = 364
  end
  object cdsBCP: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.KCCX2_BCP')
    Left = 446
    Top = 396
  end
  object dsBCP: TDataSource
    DataSet = cdsBCP
    Left = 478
    Top = 396
  end
  object cdsCP: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.KCCX2_CP')
    Left = 446
    Top = 428
  end
  object dsCP: TDataSource
    DataSet = cdsCP
    Left = 478
    Top = 428
  end
end
