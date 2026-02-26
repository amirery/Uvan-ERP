object FmFClientEdit: TFmFClientEdit
  Left = 0
  Top = 0
  Width = 532
  Height = 354
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  TabStop = True
  OnStartDock = FrameStartDock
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
      FocusControl = DBEdit2
    end
    object Label5: TLabel
      Left = 164
      Top = 32
      Width = 48
      Height = 12
      Caption = #23458#25143#21517#31216
      FocusControl = DBEdit3
    end
    object GbBox: TcxDBMRUEdit
      Left = 215
      Top = 5
      DataBinding.DataField = #22269#21035
      DataBinding.DataSource = Clients
      Properties.DropDownListStyle = lsEditFixedList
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
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 135
    end
    object DBEdit1: TDBEdit
      Tag = 99
      Left = 60
      Top = 5
      Width = 97
      Height = 20
      TabStop = False
      Color = clBtnFace
      DataField = #23458#25143#32534#21495
      DataSource = Clients
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 60
      Top = 28
      Width = 97
      Height = 20
      DataField = #23458#25143#31616#31216
      DataSource = Clients
      TabOrder = 4
    end
    object DBEdit3: TDBEdit
      Left = 216
      Top = 27
      Width = 310
      Height = 20
      DataField = #23458#25143#21517#31216
      DataSource = Clients
      TabOrder = 3
    end
  end
  object dxPage: TdxPageControl
    Left = 0
    Top = 53
    Width = 532
    Height = 301
    ActivePage = dxTabSheet3
    Align = alClient
    Style = 1
    TabOrder = 1
    ClientRectBottom = 297
    ClientRectLeft = 2
    ClientRectRight = 528
    ClientRectTop = 22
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
        Width = 528
        Height = 277
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object Label6: TLabel
          Left = 8
          Top = 9
          Width = 48
          Height = 12
          Caption = #23458#25143#30005#35805
          FocusControl = DBEdit4
        end
        object Label7: TLabel
          Left = 8
          Top = 31
          Width = 48
          Height = 12
          Caption = #23458#25143#20256#30495
          FocusControl = DBEdit5
        end
        object Label8: TLabel
          Left = 8
          Top = 55
          Width = 48
          Height = 12
          Caption = #23458#25143#37038#32534
          FocusControl = DBEdit6
        end
        object Label9: TLabel
          Left = 172
          Top = 54
          Width = 48
          Height = 12
          Caption = #31227#21160#30005#35805
          FocusControl = DBEdit7
        end
        object Label10: TLabel
          Left = 8
          Top = 77
          Width = 48
          Height = 12
          Caption = #23458#25143#32593#22336
          FocusControl = DBEdit8
        end
        object Label11: TLabel
          Left = 8
          Top = 101
          Width = 48
          Height = 12
          Caption = #27861#20154#20195#34920
          FocusControl = DBEdit9
        end
        object Label12: TLabel
          Left = 270
          Top = 100
          Width = 48
          Height = 12
          Caption = #22996#25176#20154#21517
          FocusControl = DBEdit10
        end
        object Label15: TLabel
          Left = 8
          Top = 122
          Width = 48
          Height = 12
          Caption = #30005#23376#37038#20214
          FocusControl = DBEdit11
        end
        object Label13: TLabel
          Left = 8
          Top = 144
          Width = 48
          Height = 12
          Caption = #23458#25143#22320#22336
          FocusControl = DBMemo1
        end
        object Label14: TLabel
          Left = 8
          Top = 187
          Width = 48
          Height = 12
          Caption = #26679#21697#22320#22336
          FocusControl = DBMemo2
        end
        object Label16: TLabel
          Left = 8
          Top = 227
          Width = 48
          Height = 12
          Caption = #32852#31995#20154#21517
          FocusControl = DBMemo3
        end
        object sbtnCopyDown: TSpeedButton
          Left = 7
          Top = 160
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
        end
        object SpeedButton1: TSpeedButton
          Left = 31
          Top = 160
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
        end
        object DBEdit4: TDBEdit
          Left = 62
          Top = 5
          Width = 461
          Height = 20
          DataField = #23458#25143#30005#35805
          DataSource = Clients
          TabOrder = 0
        end
        object DBEdit5: TDBEdit
          Left = 62
          Top = 28
          Width = 461
          Height = 20
          DataField = #23458#25143#20256#30495
          DataSource = Clients
          TabOrder = 1
        end
        object DBEdit6: TDBEdit
          Left = 62
          Top = 51
          Width = 104
          Height = 20
          DataField = #23458#25143#37038#32534
          DataSource = Clients
          TabOrder = 2
        end
        object DBEdit7: TDBEdit
          Left = 224
          Top = 51
          Width = 299
          Height = 20
          DataField = #31227#21160#30005#35805
          DataSource = Clients
          TabOrder = 3
        end
        object DBEdit8: TDBEdit
          Left = 62
          Top = 74
          Width = 461
          Height = 20
          DataField = #23458#25143#32593#22336
          DataSource = Clients
          TabOrder = 4
        end
        object DBEdit9: TDBEdit
          Left = 62
          Top = 97
          Width = 203
          Height = 20
          DataField = #27861#23450#20195#34920#20154
          DataSource = Clients
          TabOrder = 5
        end
        object DBEdit10: TDBEdit
          Left = 320
          Top = 97
          Width = 203
          Height = 20
          DataField = #22996#25176#20195#29702#20154
          DataSource = Clients
          TabOrder = 6
        end
        object DBEdit11: TDBEdit
          Left = 62
          Top = 120
          Width = 461
          Height = 20
          DataField = #30005#23376#37038#20214
          DataSource = Clients
          TabOrder = 7
        end
        object DBMemo1: TDBMemo
          Left = 62
          Top = 143
          Width = 461
          Height = 41
          DataField = #23458#25143#22320#22336
          DataSource = Clients
          ScrollBars = ssVertical
          TabOrder = 8
        end
        object DBMemo2: TDBMemo
          Left = 62
          Top = 186
          Width = 461
          Height = 41
          DataField = #26679#21697#22320#22336
          DataSource = Clients
          TabOrder = 9
        end
        object DBMemo3: TDBMemo
          Left = 62
          Top = 228
          Width = 461
          Height = 41
          DataField = #23458#25143#32852#31995#20154
          DataSource = Clients
          ScrollBars = ssVertical
          TabOrder = 10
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
        Width = 528
        Height = 277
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
        object DBEdit12: TDBEdit
          Left = 65
          Top = 5
          Width = 458
          Height = 20
          DataField = #24320#25143#38134#34892
          DataSource = Clients
          TabOrder = 0
        end
        object DBEdit13: TDBEdit
          Left = 65
          Top = 28
          Width = 458
          Height = 20
          DataField = #38134#34892#24080#21495
          DataSource = Clients
          TabOrder = 1
        end
        object DBMemo4: TDBMemo
          Left = 65
          Top = 51
          Width = 458
          Height = 38
          DataField = #24320#35777#25176#25910#34892
          DataSource = Clients
          ScrollBars = ssVertical
          TabOrder = 2
        end
        object DBEdit14: TDBEdit
          Left = 65
          Top = 91
          Width = 458
          Height = 20
          DataField = #21040#20184#24080#21495
          DataSource = Clients
          TabOrder = 3
        end
        object DBEdit15: TDBEdit
          Left = 65
          Top = 113
          Width = 458
          Height = 20
          DataField = #21040#20184#24080#21495'2'
          DataSource = Clients
          TabOrder = 4
        end
        object DBEdit16: TDBEdit
          Left = 65
          Top = 136
          Width = 458
          Height = 20
          DataField = #21040#20184#24080#21495'3'
          DataSource = Clients
          TabOrder = 5
        end
        object DBEdit17: TDBEdit
          Left = 65
          Top = 159
          Width = 458
          Height = 20
          DataField = #21040#20184#24080#21495'4'
          DataSource = Clients
          TabOrder = 6
        end
      end
    end
    object dxTabSheet3: TdxTabSheet
      Caption = #26435#38480#19982#22791#27880
      ImageIndex = 2
      PageControl = dxPage
      ExplicitWidth = 528
      ExplicitHeight = 277
      object AutoPanel2: TAutoPanel
        Left = 0
        Top = 0
        Width = 526
        Height = 275
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        ExplicitWidth = 528
        ExplicitHeight = 277
        object Label24: TLabel
          Left = 7
          Top = 13
          Width = 48
          Height = 12
          Caption = #27880' '#20876' '#20154
        end
        object Label25: TLabel
          Left = 328
          Top = 13
          Width = 60
          Height = 12
          Caption = #25918#24080#37329#39069#65306
          Font.Charset = GB2312_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label26: TLabel
          Left = 165
          Top = 12
          Width = 54
          Height = 12
          Caption = #22238#27454#22825#25968':'
        end
        object Label27: TLabel
          Left = 272
          Top = 14
          Width = 12
          Height = 12
          Caption = #22825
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
        end
        object Label29: TLabel
          Left = 8
          Top = 127
          Width = 48
          Height = 12
          Caption = #32463#33829#39033#30446
          FocusControl = DBMemo6
        end
        object Label30: TLabel
          Left = 7
          Top = 185
          Width = 48
          Height = 12
          Caption = #23458#25143#22791#27880
          FocusControl = DBMemo7
        end
        object Label31: TLabel
          Left = 7
          Top = 71
          Width = 48
          Height = 12
          Caption = #20351#29992#20154#21592
        end
        object SpeedButton2: TSpeedButton
          Left = 499
          Top = 70
          Width = 23
          Height = 52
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
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 3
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
          ReadOnly = True
          TabOrder = 1
        end
        object DBEdit18: TDBEdit
          Left = 219
          Top = 9
          Width = 101
          Height = 20
          DataField = #22238#27454#22825#25968
          DataSource = Clients
          TabOrder = 2
        end
        object DBEdit19: TDBEdit
          Left = 386
          Top = 8
          Width = 135
          Height = 20
          DataField = #25918#24080#37329#39069
          DataSource = Clients
          TabOrder = 0
        end
        object DBMemo6: TDBMemo
          Left = 59
          Top = 126
          Width = 463
          Height = 55
          DataField = #32463#33829#39033#30446
          DataSource = Clients
          ScrollBars = ssVertical
          TabOrder = 5
        end
        object DBMemo7: TDBMemo
          Left = 59
          Top = 183
          Width = 463
          Height = 57
          DataField = #22791#27880
          DataSource = Clients
          ScrollBars = ssVertical
          TabOrder = 6
        end
        object DBMemo8: TDBMemo
          Tag = 99
          Left = 59
          Top = 70
          Width = 438
          Height = 53
          Color = clBtnFace
          DataField = #20351#29992#20154#21592
          DataSource = Clients
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 4
        end
      end
    end
  end
  object Clients: TDataSource
    Left = 104
    Top = 280
  end
end
