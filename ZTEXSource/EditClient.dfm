object FrmClientEdit: TFrmClientEdit
  Left = 131
  Top = 117
  Caption = #32534#36753#23458#25143#36164#26009
  ClientHeight = 508
  ClientWidth = 532
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel5: TAutoPanel
    Left = 0
    Top = 471
    Width = 532
    Height = 37
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object LockBtn: TSpeedButton
      Tag = 99
      Left = 66
      Top = 7
      Width = 75
      Height = 25
      AllowAllUp = True
      GroupIndex = 8
      Down = True
      Caption = #23457#25209#36890#36807
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777780000000000087770877777777780777087778087778077708777808777
        8077708777808777807770877700077780777087777777778077708777777777
        8077780000000000087777707077707077777770708780707777777087000780
        7777777708777807777777777000007777777777777777777777}
      OnClick = LockBtnClick
    end
    object UnLockBtn: TSpeedButton
      Tag = 99
      Left = 147
      Top = 7
      Width = 75
      Height = 25
      AllowAllUp = True
      GroupIndex = 8
      Caption = #25764#28040#23457#25209
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777777777777777777777777777777777777777777777777777777777700
        7007778007777700700778080077770070077007700000000000700770000000
        0000780800777777777777800777777777777777777777777777777777777777
        7777777777777777777777777777777777777777777777777777}
      OnClick = UnLockBtnClick
    end
    object SaveBtn: TBitBtn
      Left = 275
      Top = 7
      Width = 85
      Height = 25
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 0
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 419
      Top = 8
      Width = 85
      Height = 25
      Caption = #36864#20986'(&X)'
      TabOrder = 2
      OnClick = ExitBtnClick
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
    object BoxDelChk: TcxDBCheckBox
      Left = 8
      Top = 8
      Cursor = crHandPoint
      Caption = #21024#38500
      DataBinding.DataField = #21024#38500
      DataBinding.DataSource = Clients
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
      TabOrder = 1
      Visible = False
      Width = 48
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 532
    Height = 53
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 165
      Top = 9
      Width = 48
      Height = 12
      Caption = #23458#25143#22269#21035
    end
    object Label3: TLabel
      Left = 361
      Top = 8
      Width = 24
      Height = 12
      Caption = #22478#24066
    end
    object Label2: TLabel
      Left = 8
      Top = 8
      Width = 48
      Height = 12
      Caption = #23458#25143#32534#21495
      FocusControl = DBEdit1
    end
    object Label4: TLabel
      Left = 8
      Top = 32
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label5: TLabel
      Left = 165
      Top = 32
      Width = 48
      Height = 12
      Caption = #23458#25143#21517#31216
    end
    object KhjcBox: TcxDBTextEdit
      Left = 60
      Top = 28
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = Clients
      Properties.OnValidate = KhjcBoxPropertiesValidate
      Style.BorderStyle = ebs3D
      TabOrder = 3
      Width = 97
    end
    object GbBox: TcxDBMRUEdit
      Left = 215
      Top = 5
      DataBinding.DataField = #22269#21035
      DataBinding.DataSource = Clients
      Properties.DropDownListStyle = lsEditFixedList
      Properties.DropDownSizeable = True
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 1
      Width = 135
    end
    object CityBox: TcxDBMRUEdit
      Left = 391
      Top = 5
      DataBinding.DataField = #22478#24066
      DataBinding.DataSource = Clients
      Properties.DropDownSizeable = True
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 135
    end
    object DBEdit1: TcxDBTextEdit
      Tag = 99
      Left = 60
      Top = 5
      TabStop = False
      DataBinding.DataField = #23458#25143#32534#21495
      DataBinding.DataSource = Clients
      TabOrder = 0
      Width = 97
    end
    object KhmcBox: TcxDBTextEdit
      Left = 215
      Top = 28
      DataBinding.DataField = #23458#25143#21517#31216
      DataBinding.DataSource = Clients
      Properties.OnValidate = KhmcBoxPropertiesValidate
      Style.BorderStyle = ebs3D
      TabOrder = 4
      Width = 311
    end
  end
  object dxPage: TdxPageControl
    Left = 0
    Top = 53
    Width = 532
    Height = 418
    ActivePage = dxTabSheet1
    Align = alClient
    Style = 1
    TabOrder = 1
    OnChange = dxPageChange
    ClientRectBottom = 414
    ClientRectLeft = 4
    ClientRectRight = 528
    ClientRectTop = 24
    object dxTabSheet1: TdxTabSheet
      Caption = #32852#31995#26041#24335
      ImageIndex = 0
      PageControl = dxPage
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object AutoPanel3: TAutoPanel
        Left = 0
        Top = 0
        Width = 524
        Height = 390
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object Label6: TLabel
          Left = 8
          Top = 36
          Width = 48
          Height = 12
          Caption = #23458#25143#30005#35805
          FocusControl = DBEdit4
        end
        object Label7: TLabel
          Left = 8
          Top = 58
          Width = 48
          Height = 12
          Caption = #23458#25143#20256#30495
          FocusControl = DBEdit5
        end
        object Label8: TLabel
          Left = 8
          Top = 82
          Width = 48
          Height = 12
          Caption = #23458#25143#37038#32534
          FocusControl = DBEdit6
        end
        object Label9: TLabel
          Left = 172
          Top = 81
          Width = 48
          Height = 12
          Caption = #31227#21160#30005#35805
          FocusControl = DBEdit7
        end
        object Label15: TLabel
          Left = 8
          Top = 102
          Width = 96
          Height = 12
          Caption = #30005#23376#37038#20214'/QQ/'#24494#20449
        end
        object Label13: TLabel
          Left = 8
          Top = 124
          Width = 48
          Height = 12
          Caption = #23458#25143#22320#22336
          FocusControl = DBMemo1
        end
        object Label14: TLabel
          Left = 8
          Top = 167
          Width = 48
          Height = 12
          Caption = #26679#21697#22320#22336
          FocusControl = DBMemo2
        end
        object Label16: TLabel
          Left = 8
          Top = 207
          Width = 48
          Height = 12
          Caption = #32852#31995#20154#21517
          FocusControl = DBMemo3
        end
        object sbtnCopyDown: TSpeedButton
          Left = 7
          Top = 140
          Width = 21
          Height = 21
          Flat = True
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000003000000040204000402
            FC00FC02FC000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000020202020202
            0000000202020202020202020202020200010002020202020202020202020202
            0001000202020202020202020202020200010002020202020202020202020202
            0001000202020202020202020202020200010002020202020202020202000000
            0001000000000202020202020200010101010101010002020202020202020001
            0101010100020202020202020202000101010101000202020202020202020200
            0101010002020202020202020202020001010100020202020202020202020202
            0001000202020202020202020202020200010002020202020202020202020202
            0200020202020202020202020202020202000202020202020202}
          OnClick = sbtnCopyDownClick
        end
        object SpeedButton1: TSpeedButton
          Left = 31
          Top = 140
          Width = 21
          Height = 21
          Flat = True
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000003000000040204000402
            FC00FC02FC000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000020202020202
            0200020202020202020202020202020202000202020202020202020202020202
            0001000202020202020202020202020200010002020202020202020202020200
            0101010002020202020202020202020001010100020202020202020202020001
            0101010100020202020202020202000101010101000202020202020202000101
            0101010101000202020202020200000000010000000002020202020202020202
            0001000202020202020202020202020200010002020202020202020202020202
            0001000202020202020202020202020200010002020202020202020202020202
            0001000202020202020202020202020200000002020202020202}
          OnClick = SpeedButton1Click
        end
        object Label33: TLabel
          Left = 342
          Top = 36
          Width = 48
          Height = 12
          Caption = #24320' '#21457' '#20154
        end
        object Label35: TLabel
          Left = 342
          Top = 58
          Width = 48
          Height = 12
          Caption = #24320#21457#29366#24577
        end
        object Label27: TLabel
          Left = 170
          Top = 12
          Width = 12
          Height = 12
          Caption = #22825
        end
        object Label26: TLabel
          Left = 8
          Top = 12
          Width = 48
          Height = 12
          Caption = #22238#27454#22825#25968
          Font.Charset = ANSI_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label25: TLabel
          Left = 193
          Top = 12
          Width = 48
          Height = 12
          Caption = #25918#24080#37329#39069
          Font.Charset = GB2312_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label10: TLabel
          Left = 8
          Top = 256
          Width = 48
          Height = 12
          Caption = #23458#25143#20135#21697
          FocusControl = DBMemo6
        end
        object DBEdit4: TcxDBTextEdit
          Left = 62
          Top = 32
          DataBinding.DataField = #23458#25143#30005#35805
          DataBinding.DataSource = Clients
          TabOrder = 2
          Width = 278
        end
        object DBEdit5: TcxDBTextEdit
          Left = 62
          Top = 55
          DataBinding.DataField = #23458#25143#20256#30495
          DataBinding.DataSource = Clients
          TabOrder = 5
          Width = 278
        end
        object DBEdit6: TcxDBTextEdit
          Left = 62
          Top = 78
          DataBinding.DataField = #23458#25143#37038#32534
          DataBinding.DataSource = Clients
          TabOrder = 6
          Width = 104
        end
        object DBEdit7: TcxDBTextEdit
          Left = 224
          Top = 78
          DataBinding.DataField = #31227#21160#30005#35805
          DataBinding.DataSource = Clients
          TabOrder = 7
          Width = 299
        end
        object DBMemo1: TDBMemo
          Left = 62
          Top = 123
          Width = 461
          Height = 41
          DataField = #23458#25143#22320#22336
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ScrollBars = ssVertical
          TabOrder = 9
        end
        object DBMemo2: TDBMemo
          Left = 62
          Top = 166
          Width = 461
          Height = 41
          DataField = #26679#21697#22320#22336
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          TabOrder = 10
        end
        object DBMemo3: TDBMemo
          Left = 62
          Top = 208
          Width = 461
          Height = 41
          DataField = #23458#25143#32852#31995#20154
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ScrollBars = ssVertical
          TabOrder = 11
        end
        object DBEdit11: TcxDBTextEdit
          Left = 110
          Top = 100
          DataBinding.DataField = #30005#23376#37038#20214
          DataBinding.DataSource = Clients
          TabOrder = 8
          Width = 413
        end
        object KfrBox: TcxDBComboBox
          Left = 392
          Top = 32
          DataBinding.DataField = #24320#21457#20154
          DataBinding.DataSource = Clients
          Style.BorderStyle = ebs3D
          TabOrder = 3
          Width = 131
        end
        object KFztBox: TcxDBComboBox
          Left = 392
          Top = 54
          DataBinding.DataField = #24320#21457#29366#24577
          DataBinding.DataSource = Clients
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            #27491#24335
            #24847#21521)
          Style.BorderStyle = ebs3D
          TabOrder = 4
          Width = 131
        end
        object BoxHKTS: TcxDBTextEdit
          Left = 62
          Top = 7
          DataBinding.DataField = #22238#27454#22825#25968
          DataBinding.DataSource = Clients
          Properties.OnValidate = DBEdit18PropertiesValidate
          TabOrder = 0
          Width = 104
        end
        object DBEdit19: TcxDBTextEdit
          Left = 251
          Top = 8
          DataBinding.DataField = #25918#24080#37329#39069
          DataBinding.DataSource = Clients
          TabOrder = 1
          Width = 135
        end
        object DBMemo6: TDBMemo
          Left = 62
          Top = 255
          Width = 461
          Height = 114
          DataField = #23458#25143#20135#21697
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ScrollBars = ssVertical
          TabOrder = 12
        end
      end
    end
    object dxTabSheet2: TdxTabSheet
      Caption = #38134#34892#24080#25143
      ImageIndex = 1
      PageControl = dxPage
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object AutoPanel4: TAutoPanel
        Left = 0
        Top = 0
        Width = 524
        Height = 390
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object Label17: TLabel
          Left = 8
          Top = 8
          Width = 48
          Height = 12
          Caption = #24320#25143#38134#34892
          FocusControl = DBEdit12
        end
        object Label18: TLabel
          Left = 8
          Top = 32
          Width = 48
          Height = 12
          Caption = #38134#34892#24080#21495
          FocusControl = DBEdit13
        end
        object Label19: TLabel
          Left = 8
          Top = 56
          Width = 48
          Height = 24
          Caption = #24320#35777#25176#25910#34892
          FocusControl = DBMemo4
          WordWrap = True
        end
        object Label20: TLabel
          Left = 8
          Top = 93
          Width = 48
          Height = 12
          Caption = #21040#20184#24080#21495
          FocusControl = DBEdit14
        end
        object Label21: TLabel
          Left = 8
          Top = 115
          Width = 54
          Height = 12
          Caption = #21040#20184#24080#21495'2'
          FocusControl = DBEdit15
        end
        object Label22: TLabel
          Left = 8
          Top = 138
          Width = 54
          Height = 12
          Caption = #21040#20184#24080#21495'3'
          FocusControl = DBEdit16
        end
        object Label23: TLabel
          Left = 8
          Top = 161
          Width = 54
          Height = 12
          Caption = #21040#20184#24080#21495'4'
          FocusControl = DBEdit17
        end
        object DBEdit12: TcxDBTextEdit
          Left = 65
          Top = 5
          DataBinding.DataField = #24320#25143#38134#34892
          DataBinding.DataSource = Clients
          TabOrder = 0
          Width = 458
        end
        object DBEdit13: TcxDBTextEdit
          Left = 65
          Top = 28
          DataBinding.DataField = #38134#34892#24080#21495
          DataBinding.DataSource = Clients
          TabOrder = 1
          Width = 458
        end
        object DBMemo4: TDBMemo
          Left = 65
          Top = 51
          Width = 458
          Height = 38
          DataField = #24320#35777#25176#25910#34892
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ScrollBars = ssVertical
          TabOrder = 2
        end
        object DBEdit14: TcxDBTextEdit
          Left = 65
          Top = 91
          DataBinding.DataField = #21040#20184#24080#21495
          DataBinding.DataSource = Clients
          TabOrder = 3
          Width = 458
        end
        object DBEdit15: TcxDBTextEdit
          Left = 65
          Top = 113
          DataBinding.DataField = #21040#20184#24080#21495'2'
          DataBinding.DataSource = Clients
          TabOrder = 4
          Width = 458
        end
        object DBEdit16: TcxDBTextEdit
          Left = 65
          Top = 136
          DataBinding.DataField = #21040#20184#24080#21495'3'
          DataBinding.DataSource = Clients
          TabOrder = 5
          Width = 458
        end
        object DBEdit17: TcxDBTextEdit
          Left = 65
          Top = 159
          DataBinding.DataField = #21040#20184#24080#21495'4'
          DataBinding.DataSource = Clients
          TabOrder = 6
          Width = 458
        end
      end
    end
    object dxTabSheet3: TdxTabSheet
      Caption = #26435#38480#19982#22791#27880
      ImageIndex = 2
      PageControl = dxPage
      object AutoPanel2: TAutoPanel
        Left = 0
        Top = 0
        Width = 524
        Height = 390
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object Label24: TLabel
          Left = 7
          Top = 13
          Width = 48
          Height = 12
          Caption = #27880' '#20876' '#20154
        end
        object Label28: TLabel
          Left = 7
          Top = 35
          Width = 48
          Height = 12
          Caption = #20351#29992#37096#38376
        end
        object sbtnSelectUseDept: TSpeedButton
          Left = 499
          Top = 33
          Width = 23
          Height = 33
          Flat = True
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000000000
            0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000
            007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FFFF
            FFFFFFFFFFFFFFFFFFFF00000000FFFF000000007F7F007F7F007F7F007F7F00
            7F7F007F7F007F7F007F7F007F7F000000FFFFFFFFFFFFFFFFFF000000FFFFFF
            00FFFF000000007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F
            7F000000FFFFFFFFFFFF00000000FFFFFFFFFF00FFFF000000007F7F007F7F00
            7F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FFFFFF000000FFFFFF
            00FFFFFFFFFF00FFFF0000000000000000000000000000000000000000000000
            0000000000000000000000000000FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00
            FFFFFFFFFF00FFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF
            00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF000000FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFF00FFFF00000000000000000000
            0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000
            000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
            00000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000FFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000
            00FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          OnClick = sbtnSelectUseDeptClick
        end
        object Label30: TLabel
          Left = 7
          Top = 127
          Width = 48
          Height = 12
          Caption = #23458#25143#22791#27880
          FocusControl = DBMemo7
        end
        object Label31: TLabel
          Left = 7
          Top = 72
          Width = 48
          Height = 12
          Caption = #20351#29992#20154#21592
        end
        object SpeedButton2: TSpeedButton
          Tag = 1
          Left = 499
          Top = 71
          Width = 23
          Height = 49
          Flat = True
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000000000
            0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000
            007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FFFF
            FFFFFFFFFFFFFFFFFFFF00000000FFFF000000007F7F007F7F007F7F007F7F00
            7F7F007F7F007F7F007F7F007F7F000000FFFFFFFFFFFFFFFFFF000000FFFFFF
            00FFFF000000007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F
            7F000000FFFFFFFFFFFF00000000FFFFFFFFFF00FFFF000000007F7F007F7F00
            7F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FFFFFF000000FFFFFF
            00FFFFFFFFFF00FFFF0000000000000000000000000000000000000000000000
            0000000000000000000000000000FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00
            FFFFFFFFFF00FFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF
            00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF000000FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFF00FFFF00000000000000000000
            0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000
            000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
            00000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000FFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000
            00FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          OnClick = sbtnSelectUseDeptClick
        end
        object DBMemo5: TDBMemo
          Tag = 99
          Left = 59
          Top = 33
          Width = 438
          Height = 35
          Color = clBtnFace
          DataField = #20351#29992#37096#38376
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 1
        end
        object DBHstEdit1: TDBHstEdit
          Tag = 99
          Left = 59
          Top = 9
          Width = 101
          Height = 20
          Color = clBtnFace
          DataField = #27880#20876#20154
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ReadOnly = True
          TabOrder = 0
        end
        object DBMemo7: TDBMemo
          Left = 59
          Top = 127
          Width = 463
          Height = 143
          DataField = #22791#27880
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ScrollBars = ssVertical
          TabOrder = 3
        end
        object DBMemo8: TDBMemo
          Tag = 99
          Left = 58
          Top = 70
          Width = 438
          Height = 51
          Color = clBtnFace
          DataField = #20351#29992#20154#21592
          DataSource = Clients
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 2
        end
      end
    end
    object cxTabSheet1: TcxTabSheet
      Caption = #19994#21153#24448#26469#36164#26009
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid1: TcxGrid
        Tag = 99
        Left = 0
        Top = 27
        Width = 524
        Height = 363
        Align = alClient
        TabOrder = 1
        object View1: TcxGridDBTableView
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          NavigatorButtons.First.Visible = False
          NavigatorButtons.Last.Visible = False
          NavigatorButtons.Insert.Visible = False
          NavigatorButtons.Delete.Visible = False
          NavigatorButtons.Edit.Visible = False
          NavigatorButtons.Post.Visible = False
          NavigatorButtons.Cancel.Visible = False
          NavigatorButtons.Refresh.Visible = False
          DataController.DataSource = Wxhts
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              FieldName = #21512#21516#21495
              Column = View1HTH
            end
            item
              Format = '$0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = View1HJJE
            end
            item
              Format = '$0.00'
              Kind = skSum
              FieldName = #25910#27454#37329#39069
              Column = View1SKJE
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Navigator = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1KHMC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1HTH: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1RQ: TcxGridDBColumn
            DataBinding.FieldName = #26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1ZCSJ: TcxGridDBColumn
            DataBinding.FieldName = #35013#33337#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1HJJE: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1SKRQ: TcxGridDBColumn
            DataBinding.FieldName = #25910#27454#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1SKJE: TcxGridDBColumn
            DataBinding.FieldName = #25910#27454#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$0.00'
            Properties.EditFormat = '0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1YWYMC: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
      object AutoPanel6: TAutoPanel
        Left = 0
        Top = 0
        Width = 524
        Height = 27
        Align = alTop
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clGray
        TabOrder = 0
        object Label32: TLabel
          Left = 5
          Top = 14
          Width = 96
          Height = 12
          Caption = #8595#22806#38144#21512#21516#28165#21333#8595
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object SpeedButton3: TSpeedButton
          Tag = 99
          Left = 289
          Top = 4
          Width = 104
          Height = 22
          Cursor = crHandPoint
          Caption = #21333#35777#28165#21333
          Glyph.Data = {
            42010000424D4201000000000000760000002800000011000000110000000100
            040000000000CC00000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777700000007777777777777777700000007777777777777777700000007700
            0000000000007000000077777777777777777000000077000000000000007000
            0000777777777777777770000000770000000000000070000000777777777777
            7777700000007700000000000000700000007777777777777777700000007700
            0000000000007000000077777777777777777000000077000000000000007000
            0000777777777777777770000000777777777777777770000000777777777777
            777770000000}
          OnClick = SpeedButton3Click
        end
        object SpeedButton4: TSpeedButton
          Tag = 99
          Left = 401
          Top = 4
          Width = 104
          Height = 22
          Cursor = crHandPoint
          Caption = #23492#26679#28165#21333
          Glyph.Data = {
            42010000424D4201000000000000760000002800000011000000110000000100
            040000000000CC00000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777700000007777777777777777700000007777777777777777700000007700
            0000000000007000000077777777777777777000000077000000000000007000
            0000777777777777777770000000770000000000000070000000777777777777
            7777700000007700000000000000700000007777777777777777700000007700
            0000000000007000000077777777777777777000000077000000000000007000
            0000777777777777777770000000777777777777777770000000777777777777
            777770000000}
          OnClick = SpeedButton4Click
        end
        object SpeedButton5: TSpeedButton
          Tag = 99
          Left = 176
          Top = 4
          Width = 104
          Height = 22
          Cursor = crHandPoint
          Caption = #25910#27454#28165#21333
          Glyph.Data = {
            42010000424D4201000000000000760000002800000011000000110000000100
            040000000000CC00000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777700000007777777777777777700000007777777777777777700000007700
            0000000000007000000077777777777777777000000077000000000000007000
            0000777777777777777770000000770000000000000070000000777777777777
            7777700000007700000000000000700000007777777777777777700000007700
            0000000000007000000077777777777777777000000077000000000000007000
            0000777777777777777770000000777777777777777770000000777777777777
            777770000000}
          OnClick = SpeedButton5Click
        end
      end
    end
    object cxTabAttach: TcxTabSheet
      Caption = #38468#20214
      ImageIndex = 4
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlPnlAttach: TAutoPanel
        Left = 0
        Top = 0
        Width = 524
        Height = 390
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object pnlTool: TAutoPanel
          Left = 2
          Top = 2
          Width = 520
          Height = 36
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object btnaddattach: TSpeedButton
            Left = 14
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '+ '#28155#21152#25991#20214
            Flat = True
            OnClick = btnaddattachClick
          end
          object btndelattach: TSpeedButton
            Left = 104
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '- '#21024#38500#25991#20214
            Flat = True
            OnClick = btndelattachClick
          end
          object btndownattach: TSpeedButton
            Left = 195
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '~ '#19979#36733#25991#20214
            Flat = True
            OnClick = btndownattachClick
          end
        end
        object lstAttach: TListBox
          Left = 2
          Top = 38
          Width = 520
          Height = 350
          Align = alClient
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ItemHeight = 12
          TabOrder = 1
          OnDblClick = lstAttachDblClick
        end
      end
    end
  end
  object Clients: TDataSource
    DataSet = cdsClient
    OnDataChange = ClientsDataChange
    Left = 188
    Top = 236
  end
  object BT: TBTBeeper
    Left = 124
    Top = 236
  end
  object ActionList1: TActionList
    Left = 60
    Top = 236
    object EditCut1: TEditCut
      Category = 'Edit'
      Caption = #21098#20999'(&U)'
      Hint = 'Cut|Cuts the selection and puts it on the Clipboard'
      ImageIndex = 0
      ShortCut = 16472
    end
    object EditCopy1: TEditCopy
      Category = 'Edit'
      Caption = #22797#21046'(&C)'
      Hint = 'Copy|Copies the selection and puts it on the Clipboard'
      ImageIndex = 1
      ShortCut = 16451
    end
    object EditPaste1: TEditPaste
      Category = 'Edit'
      Caption = #31896#36148'(&P)'
      Hint = 'Paste|Inserts Clipboard contents'
      ImageIndex = 2
      ShortCut = 16470
    end
    object EditSelectAll1: TEditSelectAll
      Category = 'Edit'
      Caption = #36873#25321#25152#26377'(&A)'
      Hint = 'Select All|Selects the entire document'
      ShortCut = 16449
    end
    object EditUndo1: TEditUndo
      Category = 'Edit'
      Caption = #25764#28040'(&U)'
      Hint = 'Undo|Reverts the last action'
      ImageIndex = 3
      ShortCut = 16474
    end
    object EditDelete1: TEditDelete
      Category = 'Edit'
      Caption = #21024#38500'(&D)'
      Hint = 'Delete|Erases the selection'
      ImageIndex = 5
      ShortCut = 46
    end
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 220
    Top = 236
    object U1: TMenuItem
      Action = EditCut1
    end
    object C1: TMenuItem
      Action = EditCopy1
    end
    object P1: TMenuItem
      Action = EditPaste1
    end
    object D1: TMenuItem
      Action = EditDelete1
    end
    object U2: TMenuItem
      Action = EditUndo1
    end
    object A1: TMenuItem
      Action = EditSelectAll1
    end
    object Mspc: TMenuItem
      Caption = '-'
    end
    object MustMnu: TMenuItem
      Caption = #35774#32622#24517#22635#23383#27573'(&M)'
      OnClick = MustMnuClick
    end
  end
  object WxHt: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'Select '#23458#25143#21517#31216','#21512#21516#21495','#26085#26399','#35013#33337#26102#38388','#21512#35745#37329#39069','#25910#27454#26085#26399','#25910#27454#37329#39069','#37096#38376#21517#31216','#19994#21153#21592#21517#31216' From '#22806#38144#21512#21516' Wher' +
        'e '#23458#25143#21517#31216'='#39#39)
    Left = 92
    Top = 236
  end
  object Wxhts: TDataSource
    DataSet = WxHt
    Left = 156
    Top = 236
  end
  object cdsClient: TADOQuery
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select top 1 * from '#23458#25143#34920)
    Left = 184
    Top = 296
  end
end
