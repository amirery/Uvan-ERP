object FrmPost: TFrmPost
  Left = 40
  Top = 99
  BorderStyle = bsSingle
  Caption = #37038#23492#20449#24687
  ClientHeight = 406
  ClientWidth = 724
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label15: TLabel
    Left = 248
    Top = 48
    Width = 42
    Height = 12
    Caption = 'Label15'
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 724
    Height = 45
    Align = alTop
    Caption = #37038#23492#20027#20449#24687
    TabOrder = 0
    object AutoPanel1: TAutoPanel
      Left = 2
      Top = 14
      Width = 720
      Height = 29
      Align = alClient
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 0
      object Label1: TLabel
        Left = 7
        Top = 7
        Width = 54
        Height = 12
        Caption = #37038#23492#32534#21495':'
      end
      object Label2: TLabel
        Left = 365
        Top = 7
        Width = 54
        Height = 12
        Caption = #37038#36882#20844#21496':'
      end
      object Label3: TLabel
        Left = 179
        Top = 7
        Width = 54
        Height = 12
        Caption = #37038#23492#26085#26399':'
      end
      object ComboEdit1: TComboEdit
        Tag = 99
        Left = 61
        Top = 4
        Width = 116
        Height = 21
        ButtonHint = #21333#20987#36873#25321#24050#32463#23492#36865#37038#20214#32534#21495
        GlyphKind = gkEllipsis
        ButtonWidth = 18
        NumGlyphs = 1
        TabOrder = 1
        OnButtonClick = ComboEdit1ButtonClick
        OnExit = ComboEdit1Exit
      end
      object DBComboBox1: TDBComboBox
        Left = 421
        Top = 3
        Width = 292
        Height = 20
        DataField = #37038#23492#20844#21496
        DataSource = PostInfos
        ItemHeight = 12
        Items.Strings = (
          #32852#37030#24555#36882
          'EMS'#37038#23492
          'DHL'#37038#23492)
        TabOrder = 0
        OnEnter = DBComboBox1Enter
        OnExit = DBComboBox1Exit
      end
      object DBDateEdit1: TDBDateEdit
        Left = 235
        Top = 4
        Width = 121
        Height = 21
        DataField = #26085#26399
        DataSource = PostInfos
        NumGlyphs = 2
        TabOrder = 2
        YearDigits = dyFour
      end
    end
  end
  object Panel1: TAutoPanel
    Left = 0
    Top = 370
    Width = 724
    Height = 36
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 3
    object SaveBtn: TBitBtn
      Left = 12
      Top = 6
      Width = 77
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 0
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        8888880000000000000880330000008803088033000000880308803300000088
        0308803300000000030880333333333333088033000000003308803088888888
        0308803088888888030880308888888803088030888888880308803088888888
        0008803088888888080880000000000000088888888888888888}
    end
    object DelBtn: TBitBtn
      Left = 121
      Top = 6
      Width = 77
      Height = 25
      Cursor = crHandPoint
      Caption = #21024#38500'(&D)'
      TabOrder = 1
      OnClick = DelBtnClick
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
    object PrintBtn: TBitBtn
      Tag = 99
      Left = 231
      Top = 6
      Width = 77
      Height = 25
      Cursor = crHandPoint
      Caption = #25171#21360'(&P)'
      TabOrder = 2
      OnClick = PrintBtnClick
      Glyph.Data = {
        EE030000424DEE03000000000000360000002800000012000000110000000100
        180000000000B803000000000000000000000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF4902BFBFBFBFBFBFBFBFBF0000000000
        00000000000000000000000000000000000000000000000000000000BFBFBFBF
        BFBFBFBFBFBFBFBFFE00BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFBFBFBFBFBFBF
        2F02BFBFBF000000000000000000000000000000000000000000000000000000
        000000000000000000000000BFBFBF000000BFBFBFBFBFBFA602BFBFBF000000
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFBFBFBFBFBF
        BF000000000000000000BFBFBFBFBFBFE201BFBFBF000000BFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBF7F7F7F7F7F7F7F7F7FBFBFBFBFBFBF000000BFBFBF00
        0000BFBFBFBFBFBF0600BFBFBF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000BFBFBFBFBFBF000000BFBFBF
        7301BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBF000000BFBFBF000000BFBFBF000000BFBFBF1902BFBFBFBFBFBF
        000000000000000000000000000000000000000000000000000000000000BFBF
        BF000000BFBFBF000000000000BFBFBFAC01BFBFBFBFBFBFBFBFBF000000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF000000BF
        BFBF000000BFBFBF8002BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF00000000
        0000000000000000000000FFFFFF000000000000000000000000BFBFBFBFBFBF
        D301BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000000000000000FFFF
        FF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBFBFBFBF
        A602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF9101}
    end
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 341
      Top = 6
      Width = 77
      Height = 25
      Cursor = crHandPoint
      Caption = #36864#20986'(&X)'
      TabOrder = 3
      OnClick = ExitBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C2104210421042104210421041F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C210421046003EF3BEE37EE37EE37E70221042104
        1F7C1F7C1F7C1F7C1F7C21046003F143F13FF03FEF3BEF3BEF3BEE37ED33E702
        21041F7C1F7C1F7C21046003F347F24760032104210421042104E002EE37EE37
        E70221041F7C1F7C2104F54FF44BC01121041F7C1F7C1F7C1F7C2104C011EF3B
        EE3721041F7C21046003F54F600321041F7C1F7C210421041F7C1F7C2104E002
        EF3BE70221042104F753F65321041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F03FEF3B21042104F857F75721041F7C1F7C2104F17FF17F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F243F13F210421046003F857E00221041F7C1F7C210421041F7C1F7C21044002
        F347600321041F7C2104F857F757E00221041F7C1F7C1F7C1F7C2104C011F44B
        F34721041F7C1F7C21046003F857F757E00221041F7C1F7C21044002F54FF54F
        600321041F7C1F7C1F7C21046003F857F85721041F7C1F7C2104F653F6536003
        21041F7C1F7C1F7C1F7C1F7C21042104F85721041F7C1F7C2104F75721042104
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C210421041F7C1F7C210421041F7C1F7C
        1F7C1F7C1F7C}
    end
  end
  object Page: TPageControl
    Left = 0
    Top = 45
    Width = 724
    Height = 325
    ActivePage = TabSheet2
    Align = alClient
    Images = ImageList1
    Style = tsFlatButtons
    TabOrder = 1
    object TabSheet2: TTabSheet
      Caption = #26679#21697#36164#26009
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel2: TAutoPanel
        Left = 0
        Top = 0
        Width = 716
        Height = 131
        Align = alTop
        BevelInner = bvSpace
        BevelOuter = bvLowered
        TabOrder = 0
        object Label7: TLabel
          Left = 8
          Top = 8
          Width = 54
          Height = 12
          Caption = #20135#21697#32534#21495':'
        end
        object Label8: TLabel
          Left = 180
          Top = 9
          Width = 54
          Height = 12
          Caption = #26679#21697#35268#26684':'
        end
        object Label9: TLabel
          Left = 8
          Top = 32
          Width = 54
          Height = 12
          Caption = #26679#21697#21517#31216':'
        end
        object Label10: TLabel
          Left = 8
          Top = 55
          Width = 54
          Height = 12
          Caption = #23492#36865#25968#37327':'
        end
        object Label11: TLabel
          Left = 180
          Top = 56
          Width = 30
          Height = 12
          Caption = #25209#21495':'
        end
        object Label12: TLabel
          Left = 312
          Top = 56
          Width = 30
          Height = 12
          Caption = #37325#37327':'
        end
        object Label13: TLabel
          Left = 8
          Top = 75
          Width = 54
          Height = 12
          Caption = #26679#21697#22791#27880':'
        end
        object Label14: TLabel
          Left = 421
          Top = 8
          Width = 30
          Height = 12
          Caption = #22270#29255':'
        end
        object RxDBComboEdit1: TRxDBComboEdit
          Left = 63
          Top = 4
          Width = 114
          Height = 21
          DataField = #20135#21697#32534#21495
          DataSource = PostMxs
          GlyphKind = gkEllipsis
          ButtonWidth = 18
          NumGlyphs = 1
          TabOrder = 0
          OnButtonClick = RxDBComboEdit1ButtonClick
          OnExit = RxDBComboEdit1Exit
        end
        object DBEdit4: TDBEdit
          Left = 233
          Top = 5
          Width = 182
          Height = 20
          DataField = #20135#21697#35268#26684
          DataSource = PostMxs
          TabOrder = 1
        end
        object DBEdit5: TDBEdit
          Left = 63
          Top = 28
          Width = 352
          Height = 20
          DataField = #20135#21697#21517#31216
          DataSource = PostMxs
          TabOrder = 3
        end
        object DBEdit6: TDBEdit
          Left = 63
          Top = 51
          Width = 114
          Height = 20
          DataField = #25968#37327
          DataSource = PostMxs
          TabOrder = 4
        end
        object DBEdit7: TDBEdit
          Left = 209
          Top = 52
          Width = 101
          Height = 20
          DataField = #25968#37327#21333#20301
          DataSource = PostMxs
          TabOrder = 6
          OnExit = DBEdit7Exit
        end
        object DBEdit14: TDBEdit
          Left = 344
          Top = 51
          Width = 71
          Height = 20
          DataField = #37325#37327
          DataSource = PostMxs
          TabOrder = 5
        end
        object DBMemo2: TDBMemo
          Left = 63
          Top = 74
          Width = 352
          Height = 32
          DataField = #22791#27880
          DataSource = PostMxs
          TabOrder = 7
          OnDblClick = DBMemo2DblClick
        end
        object DBNavigator1: TDBNavigator
          Left = 38
          Top = 108
          Width = 350
          Height = 21
          DataSource = PostMxs
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost]
          TabOrder = 8
        end
        object cxDBImage1: TcxDBImage
          Left = 456
          Top = 5
          DataBinding.DataField = #22270#29255
          DataBinding.DataSource = PostMxs
          Properties.Caption = #26679#21697#22270#29255
          Properties.CustomFilter = 'JPG'#22270#29255'|*.JPG'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          Style.BorderStyle = ebs3D
          Style.HotTrack = False
          TabOrder = 2
          Height = 123
          Width = 249
        end
      end
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 131
        Width = 716
        Height = 162
        FixGridlinecolor = clGray
        Gridlinecolor = clGray
        FooterDisplayStyle = False
        ShowBmp = False
        UseMenu = True
        RowTwoColor = clCream
        CurDeciNumber = 2
        CurShowNegativeFont = True
        CurShowNegativeColor = False
        CurShowNegativeSign = False
        CurDeciSeparatColor = clRed
        CurrencySymBol = #65509
        CurrencySymBolAlained = False
        CurGridLineColor = clSilver
        CurGridLineWidth = 1
        CurKilobitColor = clGreen
        CurrencyFont.Charset = DEFAULT_CHARSET
        CurrencyFont.Color = clWindowText
        CurrencyFont.Height = -11
        CurrencyFont.Name = 'MS Sans Serif'
        CurrencyFont.Style = []
        CurNegativeFont.Charset = DEFAULT_CHARSET
        CurNegativeFont.Color = clRed
        CurNegativeFont.Height = -11
        CurNegativeFont.Name = 'MS Sans Serif'
        CurNegativeFont.Style = []
        CurNegativeColor = clRed
        CurTextLayout = tlCenter
        CurZeroEmpty = True
        Align = alClient
        DataSource = PostMxs
        DrawMemoText = True
        FooterColor = clWindow
        FooterFont.Charset = ANSI_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -12
        FooterFont.Name = #23435#20307
        FooterFont.Style = []
        FooterRowCount = 1
        OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghEnterAsTab, dghDblClickOptimizeColWidth]
        SumList.Active = True
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #23435#20307
        TitleFont.Style = []
        Columns = <
          item
            EditButtons = <>
            FieldName = #37038#23492#21333#21495
            Footers = <>
            Title.Alignment = taCenter
            Visible = False
            Width = 60
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #20135#21697#32534#21495
            Footer.Value = '%d'#20010#26679#21697
            Footer.ValueType = fvtCount
            Footers = <>
            Title.Alignment = taCenter
            Width = 67
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #20135#21697#21517#31216
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #26679#21697#21517#31216
            Width = 82
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #20135#21697#35268#26684
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #26679#21697#35268#26684
            Width = 108
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #25968#37327
            Footer.FieldName = #25968#37327
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Width = 61
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #25968#37327#21333#20301
            Footers = <>
            Title.Alignment = taCenter
            Width = 60
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #21333#20215
            Footers = <>
            Title.Alignment = taCenter
            Width = 75
            DisplayNullIfZero = False
            IsCurrency = False
          end
          item
            EditButtons = <>
            FieldName = #37325#37327
            Footer.FieldName = #37325#37327
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Width = 60
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end
          item
            EditButtons = <>
            FieldName = #22791#27880
            Footers = <>
            Title.Alignment = taCenter
            Width = 163
            DisplayNullIfZero = False
            IsCurrency = False
            CurSymbol = #65509
          end>
      end
    end
    object TabSheet1: TTabSheet
      Caption = #25910#23492#20154#36164#26009
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object GroupBox2: TGroupBox
        Left = 0
        Top = 0
        Width = 716
        Height = 85
        Align = alTop
        Caption = #25910#23492#20154#20449#24687
        TabOrder = 0
        object AutoPanel2: TAutoPanel
          Left = 2
          Top = 14
          Width = 712
          Height = 69
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          TabOrder = 0
          object Label25: TLabel
            Left = 337
            Top = 9
            Width = 30
            Height = 12
            Caption = #22995#21517':'
          end
          object Label26: TLabel
            Left = 456
            Top = 9
            Width = 30
            Height = 12
            Caption = #22478#24066':'
          end
          object Label27: TLabel
            Left = 573
            Top = 9
            Width = 30
            Height = 12
            Caption = #22269#23478':'
          end
          object Label29: TLabel
            Left = 6
            Top = 33
            Width = 30
            Height = 12
            Caption = #22320#22336':'
          end
          object Label30: TLabel
            Left = 337
            Top = 32
            Width = 30
            Height = 12
            Caption = #37038#32534':'
          end
          object Label31: TLabel
            Left = 456
            Top = 33
            Width = 30
            Height = 12
            Caption = #30005#35805':'
          end
          object Label28: TLabel
            Left = 6
            Top = 11
            Width = 30
            Height = 12
            Caption = #20844#21496':'
          end
          object DBEdit3: TDBHstEdit
            Left = 369
            Top = 6
            Width = 83
            Height = 20
            DataField = #25910#20214#20154#21517#31216
            DataSource = PostInfos
            TabOrder = 2
          end
          object DBEdit12: TDBHstEdit
            Left = 485
            Top = 6
            Width = 83
            Height = 20
            DataField = #25910#20214#20154#22478#24066
            DataSource = PostInfos
            TabOrder = 3
          end
          object DBEdit13: TDBHstEdit
            Left = 603
            Top = 5
            Width = 100
            Height = 20
            DataField = #25910#20214#20154#22269#23478
            DataSource = PostInfos
            TabOrder = 0
          end
          object DBMemo4: TDBMemo
            Left = 38
            Top = 29
            Width = 299
            Height = 33
            DataField = #25910#20214#20154#22320#22336
            DataSource = PostInfos
            ScrollBars = ssVertical
            TabOrder = 6
            OnDblClick = DBMemo4DblClick
          end
          object DBEdit15: TDBHstEdit
            Left = 369
            Top = 28
            Width = 83
            Height = 20
            DataField = #25910#20214#20154#37038#32534
            DataSource = PostInfos
            TabOrder = 4
          end
          object DBEdit16: TDBHstEdit
            Left = 485
            Top = 28
            Width = 218
            Height = 20
            DataField = #25910#20214#20154#30005#35805
            DataSource = PostInfos
            TabOrder = 5
          end
          object RxDBComboEdit2: TRxDBComboEdit
            Left = 38
            Top = 6
            Width = 299
            Height = 21
            DataField = #25910#20214#20154#20844#21496
            DataSource = PostInfos
            GlyphKind = gkEllipsis
            ButtonWidth = 18
            NumGlyphs = 1
            TabOrder = 1
            OnButtonClick = RxDBComboEdit2ButtonClick
            OnExit = RxDBComboEdit2Exit
          end
        end
      end
      object GroupBox4: TGroupBox
        Left = 0
        Top = 85
        Width = 716
        Height = 85
        Align = alTop
        Caption = #36135#29289#20449#24687
        TabOrder = 1
        object AutoPanel3: TAutoPanel
          Left = 2
          Top = 14
          Width = 712
          Height = 69
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          TabOrder = 0
          object Label18: TLabel
            Left = 6
            Top = 3
            Width = 36
            Height = 12
            Caption = #38271'(CM)'
          end
          object Label19: TLabel
            Left = 83
            Top = 3
            Width = 12
            Height = 12
            Caption = #23485
          end
          object Label20: TLabel
            Left = 139
            Top = 3
            Width = 12
            Height = 12
            Caption = #39640
          end
          object Label21: TLabel
            Left = 192
            Top = 3
            Width = 48
            Height = 12
            Caption = #20307#31215'(M3)'
          end
          object Label22: TLabel
            Left = 301
            Top = 3
            Width = 36
            Height = 12
            Caption = #24635#37325#37327
          end
          object Label23: TLabel
            Left = 410
            Top = 3
            Width = 12
            Height = 12
            Caption = 'KG'
          end
          object Label6: TLabel
            Left = 3
            Top = 26
            Width = 30
            Height = 36
            Caption = #25551#36848':'#13#10'Ship'#13#10'per:'
            WordWrap = True
          end
          object DBEdit8: TDBHstEdit
            Left = 40
            Top = 0
            Width = 42
            Height = 20
            DataField = #38271
            DataSource = PostInfos
            TabOrder = 0
          end
          object DBEdit9: TDBHstEdit
            Left = 96
            Top = 0
            Width = 40
            Height = 20
            DataField = #23485
            DataSource = PostInfos
            TabOrder = 1
          end
          object DBEdit10: TDBHstEdit
            Left = 151
            Top = 0
            Width = 40
            Height = 20
            DataField = #39640
            DataSource = PostInfos
            TabOrder = 2
          end
          object DBEdit11: TDBHstEdit
            Left = 238
            Top = 0
            Width = 62
            Height = 20
            DataField = #20307#31215
            DataSource = PostInfos
            TabOrder = 3
          end
          object DBEdit2: TDBHstEdit
            Left = 338
            Top = 0
            Width = 73
            Height = 20
            DataField = #24635#37325#37327
            DataSource = PostInfos
            TabOrder = 4
          end
          object DBMemo1: TDBMemo
            Left = 40
            Top = 23
            Width = 382
            Height = 43
            DataField = #25551#36848
            DataSource = PostInfos
            ScrollBars = ssVertical
            TabOrder = 5
            OnDblClick = DBMemo1DblClick
          end
        end
      end
      object GroupBox3: TGroupBox
        Left = 0
        Top = 170
        Width = 716
        Height = 61
        Align = alTop
        Caption = #23492#20214#20154#20449#24687
        TabOrder = 2
        object AutoPanel4: TAutoPanel
          Left = 2
          Top = 14
          Width = 712
          Height = 45
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          TabOrder = 0
          object Label24: TLabel
            Left = 7
            Top = 2
            Width = 54
            Height = 12
            Caption = #20844#21496#21517#31216':'
          end
          object Label4: TLabel
            Left = 7
            Top = 25
            Width = 54
            Height = 12
            Caption = #23492#20214#20154#21517':'
          end
          object Label5: TLabel
            Left = 192
            Top = 26
            Width = 54
            Height = 12
            Caption = #32852#31995#30005#35805':'
          end
          object DBComboBox5: TDBComboBox
            Left = 62
            Top = 0
            Width = 359
            Height = 20
            DataField = #23492#20214#20154#20844#21496
            DataSource = PostInfos
            ItemHeight = 12
            TabOrder = 0
          end
          object DBComboBox2: TDBComboBox
            Left = 63
            Top = 22
            Width = 121
            Height = 20
            DataField = #23492#20214#20154#21517#31216
            DataSource = PostInfos
            ItemHeight = 12
            TabOrder = 1
          end
          object DBEdit1: TDBHstEdit
            Left = 245
            Top = 23
            Width = 177
            Height = 20
            DataField = #23492#20214#20154#30005#35805
            DataSource = PostInfos
            TabOrder = 2
          end
        end
      end
    end
  end
  object Panel3: TAutoPanel
    Left = 328
    Top = 45
    Width = 395
    Height = 30
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 2
    object Label16: TLabel
      Left = 8
      Top = 8
      Width = 48
      Height = 12
      Caption = #25910#23492#31867#22411
    end
    object GroupBox5: TGroupBox
      Left = 194
      Top = 1
      Width = 200
      Height = 28
      Align = alRight
      Caption = #23492#26679#30830#35748#20449#24687
      TabOrder = 0
      object DBCheckBox1: TDBCheckBox
        Left = 4
        Top = 12
        Width = 45
        Height = 14
        Alignment = taLeftJustify
        Caption = #30830#35748':'
        Ctl3D = False
        DataField = #30830#35748#26631#24535
        DataSource = PostInfos
        Enabled = False
        ParentCtl3D = False
        TabOrder = 2
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
      object DBEdit17: TDBEdit
        Left = 52
        Top = 11
        Width = 77
        Height = 15
        BorderStyle = bsNone
        Color = clBtnFace
        Ctl3D = False
        DataField = #30830#35748#20154
        DataSource = PostInfos
        Enabled = False
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit18: TDBEdit
        Left = 136
        Top = 11
        Width = 89
        Height = 15
        BorderStyle = bsNone
        Color = clBtnFace
        Ctl3D = False
        DataField = #30830#35748#26085#26399
        DataSource = PostInfos
        Enabled = False
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 1
      end
    end
    object cxDBComboBox1: TcxDBComboBox
      Left = 61
      Top = 6
      DataBinding.DataField = #25910#23492#31867#22411
      DataBinding.DataSource = PostInfos
      Properties.Items.Strings = (
        #23492#20986
        #25910#21040)
      TabOrder = 1
      Width = 121
    end
  end
  object PostInfo: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = PostInfoAfterEdit
    OnNewRecord = PostInfoNewRecord
    CommandText = 'Select * from '#26679#21697#34920' Where '#37038#23492#21333#21495'='#39#39
    CommandTimeout = 0
    Parameters = <>
    Left = 160
    Top = 277
  end
  object PostInfos: TDataSource
    DataSet = PostInfo
    Left = 208
    Top = 277
  end
  object RMPostInfo: TRMDBDataSet
    DataSet = PostInfo
    Left = 256
    Top = 277
  end
  object PostMx: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = PostMxAfterOpen
    AfterEdit = PostInfoAfterEdit
    BeforePost = PostMxBeforePost
    OnNewRecord = PostMxNewRecord
    CommandText = 'Select * from '#26679#21697#26126#32454' Where '#37038#23492#21333#21495'='#39#39
    CommandTimeout = 0
    Parameters = <>
    Left = 160
    Top = 325
  end
  object PostMxs: TDataSource
    DataSet = PostMx
    Left = 208
    Top = 325
  end
  object RMPostMx: TRMDBDataSet
    DataSet = PostMx
    Left = 256
    Top = 325
  end
  object ImageList1: TImageList
    Left = 112
    Top = 136
    Bitmap = {
      494C010102000400080010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      00000000000000000000000000000000000000000000BDBDBD007B7B7B007B00
      00007B00000039000000390000007B393900BDBDBD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD00BD000000BD00
      00007B3939009C9C9C005A5A5A007B3939000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF000000000000FFFF000000000000FFFF000000
      00000000000000000000CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000393939009C9C
      9C00DEDEDE00BDBDBD0039393900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000FFFF000000000000FFFF000000000000FF
      FF00000000000084840000000000CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000393939000000
      0000DEDEDE009C9C9C005A5A5A005A5A5A007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF000000000000FFFF000000000000FFFF000000
      0000000000000084840000000000CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00000000000000
      000029292900DEDEDE00DEDEDE00CECECE0000005A000000BD0000009C004A4A
      8C0000007B003939390000000000000000000000000000000000000000000000
      000000000000000000000000000000FFFF000000000000FFFF000000000000FF
      FF00000000000084840000000000CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C9C9C00DEDEDE00DEDEDE00DEDEDE005A5A5A0039397B00EFEFEF00BDBD
      BD005A5A5A000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000ADADAD00DEDEDE00DEDEDE00EFADAD005A5A5A00BDBDBD00000000005A5A
      5A0039393900BDBDBD0000000000000000000000000000000000000000000000
      000000000000CED6D60000000000CED6D600CED6D600CED6D600CED6D600CED6
      D600000000000000000000000000CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000029292900DEDEDE006B6B6B000000000029292900DEDEDE00DEDE
      DE00DEDEDE005A5A5A0000000000000000000000000000000000000000000000
      0000CED6D600CED6D600CED6D600000000000000000000000000000000000000
      000000000000CED6D600CED6D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000039393900000000000000
      0000000000000000000029292900DEDEDE005A5A5A0000000000ADADAD000000
      0000000000005A5A5A00BDBDBD00000000000000000000000000000000000000
      000000000000CED6D60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD00000000000000
      000000000000000000000000000000000000000000005A5A5A00000000000000
      000000000000DEDEDE006B6B6B00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000BDBDBD003939
      39000000000000000000000000000000000000000000000000006B6B6B00EFEF
      EF00BD7B7B006B6B6B00BDBDBD00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FF00000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7B7B00000000000000000000000000000000002929
      2900EFEFEF00ADADAD00BDBDBD00000000000000000000000000FF000000FF00
      0000FF0000000000000000000000000000000000000000FF0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000292929006B6B6B0000000000000000000000000000000000FF000000FF00
      0000FF000000000000000000000000000000000000000000000000FF00000000
      0000000000000000000000008400000084000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000BDBDBD000000000000000000000000000000
      0000000000000000000039393900000000000000000000000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      0000000000000000000000008400000084000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B007B7B7B007B7B
      7B007B7B7B00BDBDBD0000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00807FF8000000000080FFF95000000000
      C1FFFAA000000000C007F950000000008003FAA0000000008007F80000000000
      8023F000000000008003E000000000008019F1F8000000008039FBCF00000000
      C001C70F00000000FC0182A800000000FE01830800000000FE0183C800000000
      FF83C7F800000000FFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
end
