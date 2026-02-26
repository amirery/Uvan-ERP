inherited FrmAmzOdTrack: TFrmAmzOdTrack
  Caption = 'AMZ'#35746#21333#36319#36394
  ClientHeight = 506
  ClientWidth = 1172
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1188
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 12
  object MsgPnl: TAutoPanel [0]
    Left = 304
    Top = 184
    Width = 505
    Height = 121
    Caption = #27491#22312#36733#20837#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -19
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
    object PBar1: TProgressBar
      Left = 2
      Top = 110
      Width = 501
      Height = 9
      Align = alBottom
      TabOrder = 0
    end
  end
  object mxBar1: TmxOutlookBar [1]
    Left = 0
    Top = 0
    Width = 121
    Height = 506
    ActiveHeader = Header1
    Caption = 'mxOutlookBar'
    Align = alLeft
    BorderStyle = bsSingle
    ButtonDown = True
    Color = clBtnFace
    CommonStyle = True
    HeaderHeight = 22
    HeaderSettings.ButtonFont.Charset = DEFAULT_CHARSET
    HeaderSettings.ButtonFont.Color = clWindowText
    HeaderSettings.ButtonFont.Height = -11
    HeaderSettings.ButtonFont.Name = 'Tahoma'
    HeaderSettings.ButtonFont.Style = []
    HeaderSettings.HeaderColor = clBtnFace
    HeaderSettings.HeaderFont.Charset = DEFAULT_CHARSET
    HeaderSettings.HeaderFont.Color = clWindowText
    HeaderSettings.HeaderFont.Height = -11
    HeaderSettings.HeaderFont.Name = 'Tahoma'
    HeaderSettings.HeaderFont.Style = []
    HeaderSettings.HighlightFont.Charset = DEFAULT_CHARSET
    HeaderSettings.HighlightFont.Color = clWindowText
    HeaderSettings.HighlightFont.Height = -11
    HeaderSettings.HighlightFont.Name = 'Tahoma'
    HeaderSettings.HighlightFont.Style = []
    HeaderSettings.KeySupport = False
    HeaderSettings.LargeWidth = 80
    HeaderSettings.LargeHeight = 80
    HeaderSettings.SmallHeight = 20
    HeaderSettings.ViewStyle = vsNormal
    HeaderSettings.XPSettings.Border = clNavy
    HeaderSettings.XPSettings.Background = 14199984
    HeaderSettings.XPSettings.ButtonShadow = True
    HeaderSettings.XPSettings.Shadow = clBlack
    TabStop = True
    TabOrder = 0
    Version = '1.52'
    AlignInfo = 'alLeft'
    object Header1: TmxOutlookBarHeader
      Left = 0
      Top = 0
      Width = 117
      Height = 502
      AutoSort = True
      Caption = #35746#21333#36319#36394
      Color = clWhite
      CommonStyle = True
      FirstButtonTop = 5
      HeaderSettings.ButtonFont.Charset = DEFAULT_CHARSET
      HeaderSettings.ButtonFont.Color = clWindowText
      HeaderSettings.ButtonFont.Height = -11
      HeaderSettings.ButtonFont.Name = 'Tahoma'
      HeaderSettings.ButtonFont.Style = []
      HeaderSettings.HeaderColor = clBtnFace
      HeaderSettings.HeaderFont.Charset = DEFAULT_CHARSET
      HeaderSettings.HeaderFont.Color = clWindowText
      HeaderSettings.HeaderFont.Height = -11
      HeaderSettings.HeaderFont.Name = 'Tahoma'
      HeaderSettings.HeaderFont.Style = []
      HeaderSettings.HighlightFont.Charset = DEFAULT_CHARSET
      HeaderSettings.HighlightFont.Color = clWindowText
      HeaderSettings.HighlightFont.Height = -11
      HeaderSettings.HighlightFont.Name = 'Tahoma'
      HeaderSettings.HighlightFont.Style = []
      HeaderSettings.KeySupport = False
      HeaderSettings.LargeWidth = 60
      HeaderSettings.LargeHeight = 60
      HeaderSettings.SmallHeight = 20
      HeaderSettings.ViewStyle = vsNormal
      HeaderSettings.XPSettings.Border = clNavy
      HeaderSettings.XPSettings.Background = 14199984
      HeaderSettings.XPSettings.ButtonShadow = True
      HeaderSettings.XPSettings.Shadow = clBlack
      HeaderIndex = 0
      TabStop = True
      object mxBtnInvenTory: TOutlookButton
        Left = 18
        Top = 34
        Width = 80
        Height = 80
        Cursor = crHandPoint
        ButtonIndex = 0
        Caption = #35746#21333#24211#23384
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 0
        LargeImages = ImageList1
        SmallImages = ImageList1
        TabStop = True
        Transparent = True
        OnClick = mxBtnInvenToryClick
      end
      object mxBtnShip: TOutlookButton
        Tag = 1
        Left = 18
        Top = 116
        Width = 80
        Height = 80
        Cursor = crHandPoint
        ButtonIndex = 1
        Caption = #20986#36135#35745#21010
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        LargeImages = ImageList1
        SmallImages = ImageList1
        TabStop = True
        Transparent = True
        OnClick = mxBtnInvenToryClick
      end
      object BtnShipMx: TOutlookButton
        Tag = 2
        Left = 18
        Top = 198
        Width = 80
        Height = 80
        Cursor = crHandPoint
        ButtonIndex = 2
        Caption = #25490#21333#26126#32454
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 2
        LargeImages = ImageList1
        SmallImages = ImageList1
        TabStop = True
        Transparent = True
        OnClick = mxBtnInvenToryClick
      end
      object BtnSkuList: TOutlookButton
        Tag = 4
        Left = 18
        Top = 280
        Width = 80
        Height = 80
        Cursor = crHandPoint
        ButtonIndex = 3
        Caption = #35746#21333#35814#35272
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 3
        LargeImages = ImageList1
        SmallImages = ImageList1
        TabStop = True
        Transparent = True
        OnClick = mxBtnInvenToryClick
      end
      object BtnODSplit: TOutlookButton
        Tag = 3
        Left = 18
        Top = 362
        Width = 80
        Height = 80
        ButtonIndex = 4
        Caption = 'SKU'#28165#21333
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 4
        LargeImages = ImageList1
        SmallImages = ImageList1
        TabStop = True
        Transparent = True
        OnClick = mxBtnInvenToryClick
      end
    end
  end
  object cxPage1: TcxPageControl [2]
    Left = 121
    Top = 0
    Width = 1051
    Height = 506
    ActivePage = cxTabSheet4
    Align = alClient
    Style = 9
    TabOrder = 1
    TabPosition = tpBottom
    OnChange = cxPage1Change
    ClientRectBottom = 487
    ClientRectRight = 1051
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = #35746#21333#24211#23384
      ImageIndex = 0
      object PnlTitle1: TAutoPanel
        Left = 0
        Top = 0
        Width = 1051
        Height = 41
        Caption = #35746#21333#24211#23384
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -21
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object PnlTool1: TAutoPanel
        Left = 0
        Top = 41
        Width = 1051
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object Label7: TLabel
          Left = 224
          Top = 16
          Width = 42
          Height = 12
          Caption = #35746#21333#21495':'
        end
        object Label9: TLabel
          Left = 403
          Top = 16
          Width = 54
          Height = 12
          Caption = #25628#32034#20869#23481':'
        end
        object RB1: TcxRadioButton
          Left = 16
          Top = 13
          Width = 56
          Height = 17
          Cursor = crHandPoint
          Caption = #26377#24211#23384
          Checked = True
          TabOrder = 2
          TabStop = True
          OnClick = RB1Click
        end
        object RB2: TcxRadioButton
          Left = 78
          Top = 13
          Width = 56
          Height = 17
          Cursor = crHandPoint
          Caption = #26080#24211#23384
          TabOrder = 3
          OnClick = RB1Click
        end
        object RB3: TcxRadioButton
          Left = 140
          Top = 13
          Width = 56
          Height = 17
          Cursor = crHandPoint
          Caption = #19981#21306#20998
          TabOrder = 4
          OnClick = RB1Click
        end
        object BoxDDH: TcxButtonEdit
          Left = 271
          Top = 13
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = BoxDDHPropertiesButtonClick
          TabOrder = 5
          Width = 121
        end
        object BoxSee: TcxTextEdit
          Left = 459
          Top = 13
          TabOrder = 6
          Width = 246
        end
        object BtnSeeA: TBitBtn
          Left = 723
          Top = 10
          Width = 77
          Height = 25
          Cursor = crHandPoint
          Caption = #26597#35810
          TabOrder = 0
          OnClick = BtnSeeAClick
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
        end
        object BtnExportA: TBitBtn
          Left = 822
          Top = 10
          Width = 77
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20986
          TabOrder = 1
          OnClick = BtnExportAClick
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
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 82
        Width = 1051
        Height = 405
        Align = alClient
        TabOrder = 2
        ExplicitLeft = 2
        object View1: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = View1CellDblClick
          OnCustomDrawCell = View5CustomDrawCell
          OnFocusedItemChanged = View1FocusedItemChanged
          DataController.DataSource = dsKC
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsCustomize.BandHiding = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 36
          OptionsView.BandHeaders = False
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnPosChanged
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          Bands = <
            item
              Caption = 'SKU'
              FixedKind = fkLeft
            end
            item
              Caption = 'Info'
            end>
          object View1DDH: TcxGridDBBandedColumn
            DataBinding.FieldName = #35746#21333#21495
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View1JQ: TcxGridDBBandedColumn
            DataBinding.FieldName = #24037#21378#20132#26399
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View1FNSKU: TcxGridDBBandedColumn
            DataBinding.FieldName = 'FNSKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View1SKU: TcxGridDBBandedColumn
            DataBinding.FieldName = 'SKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View1MC: TcxGridDBBandedColumn
            DataBinding.FieldName = #20135#21697#20013#25991#21517#31216
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View1GG: TcxGridDBBandedColumn
            DataBinding.FieldName = #23610#23544
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View1MS: TcxGridDBBandedColumn
            DataBinding.FieldName = #38754#37096#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View1PS: TcxGridDBBandedColumn
            DataBinding.FieldName = #25340#25509#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View1DS: TcxGridDBBandedColumn
            DataBinding.FieldName = #22823#25187#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View1ZXS: TcxGridDBBandedColumn
            DataBinding.FieldName = #35013#31665#25968
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View1DJ: TcxGridDBBandedColumn
            DataBinding.FieldName = #19981#21547#31246#21333#20215
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View1KS: TcxGridDBBandedColumn
            DataBinding.FieldName = #25187#30524#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object View1ASIN: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ASIN'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object View1DDS: TcxGridDBBandedColumn
            DataBinding.FieldName = #35746#21333#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object View1TCE: TcxGridDBBandedColumn
            DataBinding.FieldName = #35843#24046#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object View1CHS: TcxGridDBBandedColumn
            DataBinding.FieldName = #24050#20986#36135#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
          object View1SYS: TcxGridDBBandedColumn
            DataBinding.FieldName = #21097#20313#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 11
            Position.RowIndex = 0
          end
        end
        object Lv1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #20986#36135#35745#21010
      ImageIndex = 1
      object PnlTitle2: TAutoPanel
        Left = 0
        Top = 0
        Width = 1051
        Height = 41
        Caption = #20986#36135#35745#21010
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -21
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object PnlTool2: TAutoPanel
        Left = 0
        Top = 41
        Width = 1051
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object BtnPLim: TBitBtn
          Left = 166
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20837#20986#36135#35745#21010
          TabOrder = 1
          OnClick = BtnPLimClick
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
        object BtnPLout: TBitBtn
          Left = 600
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20986
          TabOrder = 3
          OnClick = BtnPLoutClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777770000000000007770330770000330777033077000033077703307700003
            30777033000000033077703333333333307770330000000330777030FFFFFFF0
            30777030FCCCCFF030777030FFCCCFF030777037FCCCCFF000777077CCCFCFF0
            8077777CCC777700007777CCC77777777777777C777777777777}
        end
        object BtnPLSave: TBitBtn
          Left = 889
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #20445#23384#25968#25454
          TabOrder = 5
          OnClick = BtnPLSaveClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777770080000000800770330888887703077033088888770307703308888877
            0307703300000000030770333333333333077030000000003307703077777777
            0307703077777777030770307777777703077030777777770307703077777777
            0007703077777777070770000000000000077777777777777777}
        end
        object BtnPlPD: TBitBtn
          Left = 310
          Top = 10
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #20986#36135#25490#21333
          TabOrder = 6
          OnClick = BtnPlPDClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            20000000000000040000C40E0000C40E00000000000000000000FFFFFF008484
            84C4919191FF919191FF919191FF919191FF919191FF919191FF919191FF9191
            91FF919191FF919191FF919191FF919191FF8A8A8AE0FFFFFF00FFFFFF009595
            95FFBFBFBFFFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3
            C3FFC3C3C3FFC4C4C4FFC5C5C5FFC2C2C2FF959595FFFFFFFF00FFFFFF00BCBC
            BCFFEFEFEFF1FBFBFBFDFCFCFCFFFCFCFCFFFCFCFCFFF9F9F9FFF6F6F6FFECEC
            ECFFD8D8D8FFE0E0E0FFFFFFFFFFF7F7F7FFC7C7C7FFFFFFFF00FFFFFF00C9C9
            C9FFFBFBFBFDFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFF8F8F8FFF3F3F3FFEBEB
            EBFFDBDBDBFFFDFDFDFFE2E2E2FFFFFFFFFFCCCCCCFFFFFFFF0000000001C9C9
            C9FFFCFCFCFFFBFBFBFFFBFBFBFFFBFBFBFFAEAEAEFFF9F9F9FFBEBEBEFFE0E0
            E0FFDDDDDDFFFCFCFCFFFDFDFDFFE0E0E0FFCBCBCBFFFFFFFF0000000001C9C9
            C9FFFCFCFCFFFBFBFBFFFBFBFBFFFBFBFBFFAEAEAEFFFAFAFAFFE8E8E8FFBABA
            BAFFE0E0E0FFDFDFDFFFDDDDDDFFDBDBDBFFC7C7C7FF0000000100000001C9C9
            C9FFFCFCFCFFFBFBFBFFFCFCFCFFFCFCFCFFAEAEAEFFFAFAFAFFF8F8F8FFBCBC
            BCFFE5E5E5FFF6F6F6FFF3F3F3FFEFEFEFFFC8C8C8FF0000000100000001C9C9
            C9FFFCFCFCFFFCFCFCFFFCFCFCFFCBCBCBFFAFAFAFFFFBFBFBFFF9F9F9FFE8E8
            E8FFC2C2C2FFFBFBFBFFFAFAFAFFF8F8F8FFC8C8C8FF0000000100000001C9C9
            C9FFFCFCFCFFFCFCFCFFFCFCFCFFF5F5F5FFCBCBCBFFEEEEEEFFCACACAFFC7C7
            C7FFB8B8B8FFFFFFFFFFFEFEFEFFFCFCFCFFC9C9C9FF0000000100000001C9C9
            C9FFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFBFB
            FBFFF7F7F7FFF7F7F7FFFFFFFFFFFCFCFCFFC9C9C9FF00000001000000010000
            DCFF1313F3FF3B3BE9FF3333E8FF2D2DE7FF2828E3FF2323E1FF1E1EDFFF1B1B
            DDFF1717DCFF1414DBFF1111DCFF0404EDFF0000DCFF00000001000000010000
            DCFF0F0FEBFF2828BDFF1C1C98FF1F1FBCFF1E1EDDFF1B1BDFFF1616DEFF1212
            D7FF0D0DB5FF080892FF0606B4FF0101E6FF0000DCFF00000001000000010000
            DCFF0B0BDAFFA1A1AEFFE0E0E0FF9F9FAEFF1414CEFF1212E1FF0E0EE1FF0909
            CCFF9E9EAEFFE0E0E0FF9E9EAEFF0000D7FF0000DCFF00000001000000010000
            DCFF0707D2FFC4C4D6FFE3E3E3FFC4C4D5FF0303D0FF0202EDFF0202EDFF0101
            CFFFC5C5D6FFE3E3E3FFC4C4D6FF0000CFFF0000DCFF00000001FFFFFF000000
            DCFF0000C7FFB5B5CBFFE6E6E6FFB3B3C9FF0000C7FF0000DCFF0000DCFF0000
            C7FFB8B8CEFFE6E6E6FFB6B6CDFF0000C7FF0000DCFFFFFFFF00FFFFFF00FFFF
            FF000000000129292944919191CA262626480000000400000001000000010000
            00043232323C9B9B9BC72929294400000001FFFFFF00FFFFFF00}
        end
        object BtnPlDel: TBitBtn
          Left = 744
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #21024#38500#25968#25454
          TabOrder = 4
          OnClick = BtnPlDelClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFF99FFFFFFF99FFFF9999FFFFFF
            9FFFFFF999FFFFF9FFFFFFFF999FFF99FFFFFFFFF999999FFFFFFFFFFF9999FF
            FFFFFFFFFF9999FFFFFFFFFFF999999FFFFFFFF9999FFF99FFFFFF9999FFFFF9
            9FFFFF99FFFFFFFF99FFFFFFFFFFFFFFF9FFFFFFFFFFFFFFFFFF}
        end
        object BtnPDMx: TBitBtn
          Left = 455
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #26597#30475#25490#21333#26126#32454
          TabOrder = 2
          OnClick = BtnPDMxClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00874480FF833F
            7EFF7F387DFF7C337CFF792E7BFFC63A13FFC63712FFC43112FFC02E11FFC02A
            10FFBF270FFF7C4F25FF7A4A21FF77461EFF75421BFF733F19FF413DF3FF999B
            FEFF9698FEFF9395FEFF9193FEFFC94315FFE0935DFFDF8F59FFDF8D55FFDE8A
            51FFC02E11FFA2C99EFF9DC699FF98C395FF94C091FF276D2CFF4A47F5FF9EA0
            FEFF5B5EFEFF5659FEFF9597FEFFCD4C16FFE19763FFDA8041FFD97D3BFFDF8F
            58FFC63512FFA8CDA4FF77B071FF70AB6AFF9AC496FF2E7633FF5351F6FFA2A4
            FEFF6266FEFF5D61FEFF999BFEFFCF5518FFE39C6CFFDC864AFFDB8344FFE094
            5EFFC63C13FFAFD1ABFF80B77AFF79B273FFA0C89CFF35803CFF5B5BF8FFA8AA
            FEFF6B6FFEFF6569FEFF9EA0FEFFD1601AFFE5A274FFDE8C53FFDD894DFFE299
            66FFC94515FFB5D5B0FF8ABD83FF83B87DFFA7CDA3FF3D8B44FF6364FAFFACAF
            FEFF7276FEFF6D71FEFFA2A4FEFFD6691EFFE7A77BFFE0925CFFDF8F56FFE49E
            6EFFCD4E16FFBAD9B5FFB7D6B1FFB3D3AEFFAED1A9FF45964DFF6A6CFCFFB0B3
            FEFF797EFEFF7579FEFFA8AAFEFFD8742AFFE8AD83FFE29865FFE19560FFE5A3
            76FFCF5718FF60BC6CFF5CB667FF57B061FF52A85CFF4DA155FF7073FDFFB4B7
            FEFF8185FEFF7C81FEFFACAFFEFFD97B39FFEAB28AFFE49F6EFFE39C6AFFE7A8
            7DFFD1621AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007478FEFFB8BB
            FEFFB6B9FEFFB3B6FEFFB0B3FEFFDF8445FFECB792FFE6A578FFE6A273FFE9AD
            85FFD66B1EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007478FEFF7478
            FEFF7276FEFF6E71FDFF6A6CFCFFE18D52FFEDBB99FFE9AC81FFE7A87CFFEAB3
            8DFFD8742CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00E2925CFFEEC1A0FFEAB189FFE9AE85FFEDB7
            94FFDB7C3AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00E69B67FFF0C5A6FFECB691FFEBB38CFFEEBC
            9BFFDF8547FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00E8A070FFF2C8ACFFF0C6A8FFF0C5A6FFEFC2
            A2FFE18E53FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00EAA677FFE8A474FFE8A06EFFE69D6BFFE499
            65FFE2955EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        end
        object BtnFresh: TBitBtn
          Left = 21
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #21047#26032#25968#25454
          TabOrder = 0
          OnClick = BtnFreshClick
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
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 82
        Width = 1051
        Height = 405
        Align = alClient
        TabOrder = 2
        object View2: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View5CustomDrawCell
          OnFocusedItemChanged = View2FocusedItemChanged
          DataController.DataSource = dsShip
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsCustomize.BandHiding = True
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 36
          OptionsView.BandHeaders = False
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnPosChanged
          OnCustomDrawIndicatorCell = View2CustomDrawIndicatorCell
          Bands = <
            item
              Caption = 'SKU'
            end
            item
              Caption = 'Info'
            end>
          object View2PCH: TcxGridDBBandedColumn
            DataBinding.FieldName = #21457#36135#25209#27425
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View2HH: TcxGridDBBandedColumn
            DataBinding.FieldName = #34892#21495
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View2RQ: TcxGridDBBandedColumn
            DataBinding.FieldName = #20986#36135#26085#26399
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View2FNSKU: TcxGridDBBandedColumn
            DataBinding.FieldName = 'FNSKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View2SKU: TcxGridDBBandedColumn
            DataBinding.FieldName = 'SKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View2PM: TcxGridDBBandedColumn
            DataBinding.FieldName = #21697#21517
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View2XS: TcxGridDBBandedColumn
            DataBinding.FieldName = #31665#25968
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View2ZC: TcxGridDBBandedColumn
            DataBinding.FieldName = #26159#21542#22312#20179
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
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View2DXS: TcxGridDBBandedColumn
            DataBinding.FieldName = #21333#31665#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View2CHSL: TcxGridDBBandedColumn
            DataBinding.FieldName = #20986#36135#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View2FHR: TcxGridDBBandedColumn
            DataBinding.FieldName = #21457#36135#20154
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View2YPSL: TcxGridDBBandedColumn
            DataBinding.FieldName = #24050#21305#37197#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object View2SYSL: TcxGridDBBandedColumn
            DataBinding.FieldName = #21097#20313#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object View2WC: TcxGridDBBandedColumn
            DataBinding.FieldName = #21305#37197#23436#25104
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
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object View2GXSJ: TcxGridDBBandedColumn
            DataBinding.FieldName = #26356#26032#26102#38388
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object View2XQ: TcxGridDBBandedColumn
            DataBinding.FieldName = #20986#36135#35814#24773
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taRightJustify
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
          object View2BZ: TcxGridDBBandedColumn
            DataBinding.FieldName = #22791#27880
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taRightJustify
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 11
            Position.RowIndex = 0
          end
          object View2ID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 12
            Position.RowIndex = 0
          end
        end
        object Lv2: TcxGridLevel
          GridView = View2
        end
      end
      object PgtPanelShip: TPgtPanel
        Left = 504
        Top = 108
        Width = 440
        Height = 277
        Performance = kspNoBuffer
        Transparent = False
        Visible = False
        AnimateRoll = False
        BevelWidth = 1
        BorderWidth = 3
        ButtonCursor = crDefault
        ButtonKind = pbkHide
        Caption = #23548#20837#20986#36135#35745#21010
        Rolled = False
        ParentRoll = False
        ShowBevel = True
        ShowButton = True
        ShowCaption = True
        Button1Enabled = True
        Button2Enabled = True
        Button1Show = False
        Button2Show = False
        CaptionColor = clBtnFace
        TabOrder = 3
        NormalHeight = {00000000}
        object Label1: TLabel
          Left = 13
          Top = 55
          Width = 54
          Height = 12
          Caption = #25991#20214#21517#31216':'
        end
        object Label2: TLabel
          Left = 13
          Top = 30
          Width = 138
          Height = 12
          Caption = #35831#36873#25321#35201#23548#20837#30340#25991#20214#21517#31216':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 13
          Top = 79
          Width = 54
          Height = 12
          Caption = #24037#20316#34920#21517':'
        end
        object Label4: TLabel
          Left = 13
          Top = 203
          Width = 54
          Height = 12
          Caption = #20986#36135#26085#26399':'
        end
        object BoxFile: TcxButtonEdit
          Left = 72
          Top = 52
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = BoxFilePropertiesButtonClick
          TabOrder = 0
          Width = 345
        end
        object SheetListBox1: TcxCheckListBox
          Left = 72
          Top = 78
          Width = 345
          Height = 115
          Items = <>
          TabOrder = 1
        end
        object BitBtn1: TBitBtn
          Left = 96
          Top = 232
          Width = 105
          Height = 25
          Caption = #24320#22987#23548#20837
          TabOrder = 3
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
        object BitBtn2: TBitBtn
          Left = 264
          Top = 232
          Width = 105
          Height = 25
          Caption = #21462#28040'(&X)'
          TabOrder = 4
          OnClick = BitBtn2Click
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
        object BoxShipDate: TcxDateEdit
          Left = 72
          Top = 199
          TabOrder = 2
          Width = 345
        end
      end
      object PgtPanelPD: TPgtPanel
        Left = 102
        Top = 116
        Width = 291
        Height = 193
        Performance = kspNoBuffer
        Transparent = False
        Visible = False
        AnimateRoll = False
        BevelWidth = 1
        BorderWidth = 3
        ButtonCursor = crDefault
        ButtonKind = pbkHide
        Caption = #20986#36135#25490#21333
        Rolled = False
        ParentRoll = False
        ShowBevel = True
        ShowButton = True
        ShowCaption = True
        Button1Enabled = True
        Button2Enabled = True
        Button1Show = False
        Button2Show = False
        CaptionColor = clBtnFace
        TabOrder = 4
        NormalHeight = {00000000}
        object Label8: TLabel
          Left = 22
          Top = 79
          Width = 54
          Height = 12
          Cursor = crHandPoint
          Caption = #20986#36135#25209#27425':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 22
          Top = 53
          Width = 54
          Height = 12
          Caption = #24037#21378#20132#26399':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 21
          Top = 27
          Width = 216
          Height = 12
          Caption = #27880#24847','#21482#26377#31526#21512#24037#21378#20132#26399#30340#35746#21333#25165#20250#25490#21333'.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object BitBtn3: TBitBtn
          Left = 36
          Top = 152
          Width = 76
          Height = 25
          Caption = #25490#21333
          TabOrder = 2
          OnClick = BitBtn3Click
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
        object BitBtn4: TBitBtn
          Left = 175
          Top = 152
          Width = 76
          Height = 25
          Caption = #21462#28040'(&X)'
          TabOrder = 3
          OnClick = BitBtn4Click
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
        object BoxFacDate: TcxDateEdit
          Left = 81
          Top = 49
          TabOrder = 0
          Width = 191
        end
        object BoxBatchNos: TcxMemo
          Left = 81
          Top = 79
          TabOrder = 1
          Height = 51
          Width = 191
        end
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #25490#21333#26126#32454
      ImageIndex = 2
      object PnlTitle3: TAutoPanel
        Left = 0
        Top = 0
        Width = 1051
        Height = 41
        Caption = #25490#21333#26126#32454
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -21
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object PnlTool3: TAutoPanel
        Left = 0
        Top = 41
        Width = 1051
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object BtnSeeMX: TBitBtn
          Left = 219
          Top = 10
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #26597#35810
          TabOrder = 1
          OnClick = BtnSeeMXClick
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
        end
        object BitBtn5: TBitBtn
          Left = 724
          Top = 8
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20986
          TabOrder = 0
          OnClick = BitBtn5Click
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777770000000000007770330770000330777033077000033077703307700003
            30777033000000033077703333333333307770330000000330777030FFFFFFF0
            30777030FCCCCFF030777030FFCCCFF030777037FCCCCFF000777077CCCFCFF0
            8077777CCC777700007777CCC77777777777777C777777777777}
        end
      end
      object cxGrid3: TcxGrid
        Left = 0
        Top = 82
        Width = 1051
        Height = 405
        Align = alClient
        TabOrder = 2
        object View3: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          OnFocusedItemChanged = View3FocusedItemChanged
          DataController.DataSource = dsShipMX
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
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
          OptionsView.IndicatorWidth = 36
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnPosChanged
          OnCustomDrawIndicatorCell = View3CustomDrawIndicatorCell
          Bands = <
            item
              Caption = #20135#21697#20449#24687
              FixedKind = fkLeft
              Tag = 99
            end
            item
              Caption = #20986#36135#20449#24687
              Tag = 99
            end
            item
              Caption = '16540'
              Options.HoldOwnColumnsOnly = True
            end>
          object View3Shipuuid: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = 'Shipuuid'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View3PCH: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21457#36135#25209#27425
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View3Row: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #34892#21495
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View3RQ: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #20986#36135#26085#26399
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View3FNSKU: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = 'FNSKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View3SKU: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = 'SKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View3PM: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21697#21517
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object View3XS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #31665#25968
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View3ZC: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #26159#21542#22312#20179
            PropertiesClassName = 'TcxCheckBoxProperties'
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
              F0F0F0F0F0000000FFFFFF9F9F86577AB9577AB9D2D2B9FFFFFFFFFFFFFFFFFF
              000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
              FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000577AB9577AB94CB1224CB122
              577AB9CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              4CB1224CB1224CB1224CB1224CB122577AB9CACAB4FFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
              F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
              000000F0F0F0F0F0F00000004CB1224CB122FFFFFDFFFFFF4CB1224CB122577A
              B9CACAB4000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
              FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFCFCFEFFFFFF4CB1224CB122577AB9000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4CB1224CB122000000F0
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
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View3DXS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21333#31665#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View3CHSL: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #20986#36135#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View3FHR: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21457#36135#20154
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View3YPSL: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #24050#21305#37197#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View3SYSL: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21097#20313#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object View3WC: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21305#37197#23436#25104
            PropertiesClassName = 'TcxCheckBoxProperties'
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
              F0F0F0F0F0000000FFFFFF9F9F86577AB9577AB9D2D2B9FFFFFFFFFFFFFFFFFF
              000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
              FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000577AB9577AB94CB1224CB122
              577AB9CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              4CB1224CB1224CB1224CB1224CB122577AB9CACAB4FFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
              F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
              000000F0F0F0F0F0F00000004CB1224CB122FFFFFDFFFFFF4CB1224CB122577A
              B9CACAB4000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
              FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFCFCFEFFFFFF4CB1224CB122577AB9000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4CB1224CB122000000F0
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
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object View3XQ: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #20986#36135#35814#24773
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object View3BZ: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #22791#27880
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object View3Column1: TcxGridDBBandedColumn
            DataBinding.FieldName = 'DD16540XS'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View3Column2: TcxGridDBBandedColumn
            DataBinding.FieldName = 'DD16540SL'
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
        end
        object Lv3: TcxGridLevel
          GridView = View3
        end
      end
      object PgtPanelcxMX: TPgtPanel
        Left = 198
        Top = 116
        Width = 379
        Height = 197
        Performance = kspNoBuffer
        Transparent = False
        Visible = False
        AnimateRoll = False
        BevelWidth = 1
        BorderWidth = 3
        ButtonCursor = crDefault
        ButtonKind = pbkHide
        Caption = #25490#21333#26597#35810
        Rolled = False
        ParentRoll = False
        ShowBevel = True
        ShowButton = True
        ShowCaption = True
        Button1Enabled = True
        Button2Enabled = True
        Button1Show = False
        Button2Show = False
        CaptionColor = clBtnFace
        TabOrder = 3
        NormalHeight = {00000000}
        object Label10: TLabel
          Left = 22
          Top = 85
          Width = 54
          Height = 12
          Cursor = crHandPoint
          Caption = #20986#36135#25209#27425':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 22
          Top = 59
          Width = 54
          Height = 12
          Caption = #20986#36135#26085#26399':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label12: TLabel
          Left = 21
          Top = 33
          Width = 84
          Height = 12
          Caption = #35831#31579#36873#20986#36135#26085#26399
          Font.Charset = ANSI_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 203
          Top = 59
          Width = 42
          Height = 12
          Caption = #33267#26085#26399':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object BtnCxMX: TBitBtn
          Left = 80
          Top = 160
          Width = 76
          Height = 25
          Caption = #26597#35810
          TabOrder = 3
          OnClick = BtnCxMXClick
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
        object BitBtn6: TBitBtn
          Left = 219
          Top = 160
          Width = 76
          Height = 25
          Caption = #21462#28040'(&X)'
          TabOrder = 4
          OnClick = BitBtn6Click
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
        object BoxCHRQ1: TcxDateEdit
          Left = 81
          Top = 55
          Properties.OnCloseUp = BoxCHRQ1PropertiesCloseUp
          TabOrder = 0
          Width = 117
        end
        object BoxCHRQ2: TcxDateEdit
          Left = 247
          Top = 55
          Properties.OnCloseUp = BoxCHRQ2PropertiesCloseUp
          TabOrder = 1
          Width = 117
        end
        object cxPCHBox: TcxCheckListBox
          Left = 82
          Top = 81
          Width = 282
          Height = 67
          Items = <>
          TabOrder = 2
        end
      end
    end
    object cxTabSheet4: TcxTabSheet
      Caption = 'SKU'#28165#21333
      ImageIndex = 3
      object PnlTitle4: TAutoPanel
        Left = 0
        Top = 0
        Width = 1051
        Height = 41
        Caption = 'SKU'#28165#21333
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -21
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object PnlTool4: TAutoPanel
        Left = 0
        Top = 41
        Width = 1051
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object BtnSkuIm: TBitBtn
          Left = 161
          Top = 10
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20837'SKU'
          TabOrder = 0
          OnClick = BtnSkuImClick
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
        object BtnSkuout: TBitBtn
          Left = 469
          Top = 10
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20986'SKU'
          TabOrder = 1
          OnClick = BtnSkuoutClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777770000000000007770330770000330777033077000033077703307700003
            30777033000000033077703333333333307770330000000330777030FFFFFFF0
            30777030FCCCCFF030777030FFCCCFF030777037FCCCCFF000777077CCCFCFF0
            8077777CCC777700007777CCC77777777777777C777777777777}
        end
        object BtnSkuSave: TBitBtn
          Left = 777
          Top = 10
          Width = 113
          Height = 25
          Cursor = crHandPoint
          Caption = #20445#23384#25968#25454
          TabOrder = 2
          OnClick = BtnSkuSaveClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            7777770080000000800770330888887703077033088888770307703308888877
            0307703300000000030770333333333333077030000000003307703077777777
            0307703077777777030770307777777703077030777777770307703077777777
            0007703077777777070770000000000000077777777777777777}
        end
      end
      object cxGrid4: TcxGrid
        Left = 0
        Top = 82
        Width = 1051
        Height = 405
        Align = alClient
        TabOrder = 2
        object View4: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View4CustomDrawCell
          OnFocusedItemChanged = View4FocusedItemChanged
          DataController.DataSource = dsSKU
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#34892
              Kind = skCount
              FieldName = 'SKU'
              Column = View4SKU
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsCustomize.BandHiding = True
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 36
          OptionsView.BandHeaders = False
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnPosChanged
          OnCustomDrawIndicatorCell = View4CustomDrawIndicatorCell
          Bands = <
            item
              Caption = 'SKU'
              FixedKind = fkLeft
            end
            item
              Caption = 'Info'
            end>
          object View4FNSKU: TcxGridDBBandedColumn
            DataBinding.FieldName = 'FNSKU'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 128
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View4SKU: TcxGridDBBandedColumn
            DataBinding.FieldName = 'SKU'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 204
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View4Mc: TcxGridDBBandedColumn
            DataBinding.FieldName = #20135#21697#20013#25991#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View4GG: TcxGridDBBandedColumn
            DataBinding.FieldName = #23610#23544
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View4MS: TcxGridDBBandedColumn
            DataBinding.FieldName = #38754#37096#39068#33394
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View4PS: TcxGridDBBandedColumn
            DataBinding.FieldName = #25340#25509#39068#33394
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View4DS: TcxGridDBBandedColumn
            DataBinding.FieldName = #22823#25187#39068#33394
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View4ZXS: TcxGridDBBandedColumn
            DataBinding.FieldName = #35013#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View4DJ: TcxGridDBBandedColumn
            DataBinding.FieldName = #19981#21547#31246#21333#20215
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object View4KY: TcxGridDBBandedColumn
            DataBinding.FieldName = #25187#30524#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object View4BZ: TcxGridDBBandedColumn
            DataBinding.FieldName = #22791#27880
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object View4ASIN: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ASIN'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object View4SHEET: TcxGridDBBandedColumn
            DataBinding.FieldName = 'SHEET'#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
          object View4GX: TcxGridDBBandedColumn
            DataBinding.FieldName = #26356#26032#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 11
            Position.RowIndex = 0
          end
          object View4XJ: TcxGridDBBandedColumn
            DataBinding.FieldName = #26032#24314#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 12
            Position.RowIndex = 0
          end
          object View4ID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Options.Editing = False
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 13
            Position.RowIndex = 0
          end
        end
        object Lv4: TcxGridLevel
          GridView = View4
        end
      end
    end
    object cxTabSheet5: TcxTabSheet
      Caption = #35746#21333#35814#35272
      ImageIndex = 4
      object PnlTitle5: TAutoPanel
        Left = 0
        Top = 0
        Width = 1051
        Height = 41
        Caption = #35746#21333#21457#36135#25490#21333#19968#35272#34920
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -21
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object AutoPanel2: TAutoPanel
        Left = 0
        Top = 41
        Width = 1051
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object Label14: TLabel
          Left = 6
          Top = 15
          Width = 42
          Height = 12
          Caption = #35746#21333#21495':'
        end
        object BoxDDHE: TcxButtonEdit
          Left = 53
          Top = 12
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = BoxDDHEPropertiesButtonClick
          TabOrder = 2
          Width = 444
        end
        object BtnSeeE: TBitBtn
          Left = 503
          Top = 8
          Width = 77
          Height = 25
          Cursor = crHandPoint
          Caption = #26597#35810
          TabOrder = 0
          OnClick = BtnSeeEClick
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
        end
        object BtnExportE: TBitBtn
          Left = 822
          Top = 10
          Width = 77
          Height = 25
          Cursor = crHandPoint
          Caption = #23548#20986
          TabOrder = 1
          OnClick = BtnExportEClick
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
      end
      object cxGrid5: TcxGrid
        Left = 0
        Top = 82
        Width = 1051
        Height = 405
        Align = alClient
        TabOrder = 2
        object View5: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = View1CellDblClick
          OnCustomDrawCell = View5CustomDrawCell
          OnFocusedItemChanged = View1FocusedItemChanged
          DataController.DataSource = dsKCmx
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsCustomize.BandHiding = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 36
          OptionsView.BandHeaders = False
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnPosChanged
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          Bands = <
            item
              Caption = 'SKU'
              FixedKind = fkLeft
            end
            item
              Caption = 'Info'
            end
            item
              Caption = #26085#26399
            end>
          object View5DDH: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #35746#21333#21495
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View5JQ: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #24037#21378#20132#26399
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View5FNSKU: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = 'FNSKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View5SKU: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = 'SKU'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View5MC: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #20135#21697#20013#25991#21517#31216
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View5GG: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #23610#23544
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View5MS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #38754#37096#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View5PS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #25340#25509#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View5DS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #22823#25187#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View5ZXS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #35013#31665#25968
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View5DJ: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #19981#21547#31246#21333#20215
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View5KS: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #25187#30524#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object View5ASIN: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = 'ASIN'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object View5DDSL: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #35746#21333#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object View5YCSL: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #24050#20986#36135#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object View5SYSL: TcxGridDBBandedColumn
            Tag = 99
            DataBinding.FieldName = #21097#20313#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
        end
        object Lv5: TcxGridLevel
          GridView = View5
        end
      end
    end
  end
  inherited ClassTimer: TTimer
    Interval = 300
    Left = 8
    Top = 408
  end
  object ImageList1: TImageList
    Height = 64
    Width = 64
    Left = 24
    Top = 216
    Bitmap = {
      494C0101060010003C0040004000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000000100008000000001002000000000000000
      0200000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FCFCFC00F8F8F800F2F2F200ECEC
      EC00E9E9E900E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E9E9E900ECEC
      EC00F2F2F200F8F8F800FCFCFC00FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FCFCFC00F8F8F800F2F2F200ECEC
      EC00E9E9E900E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E9E9E900ECEC
      EC00F2F2F200F8F8F800FCFCFC00FEFEFE000000000000000000000000000000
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
      00000000000000000000FDFDFD00F8F8F800EDEDED00DFDFDF00D0D0D000C3C3
      C300BCBCBC00B8B8B800B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B8B8B800BCBCBC00C3C3
      C300D0D0D000DFDFDF00EDEDED00F8F8F800FDFDFD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F8F8F800EDEDED00DFDFDF00D0D0D000C3C3
      C300BCBCBC00B8B8B800B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B8B8B800BCBCBC00C3C3
      C300D0D0D000DFDFDF00EDEDED00F8F8F800FDFDFD0000000000000000000000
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
      000000000000FCFCFC00F3F3F300E2E2E200CACACA00AEAEAE00959595008181
      8100767676007171710070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700071717100767676008181
      810095959500AEAEAE00CACACA00E2E2E200F3F3F300FCFCFC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FCFCFC00F3F3F300E2E2E200CACACA00AEAEAE00959595008181
      8100767676007171710070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700071717100767676008181
      810095959500AEAEAE00CACACA00E2E2E200F3F3F300FCFCFC00000000000000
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
      0000FCFCFC00F2F2F200DBDBDB00B9B9B90093939300727272005B5B5B004B4B
      4B00444444004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000444444004B4B
      4B005B5B5B007272720093939300B9B9B900DBDBDB00F2F2F200FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F2F2F200DBDBDB00B9B9B90093939300727272005B5B5B004B4B
      4B00444444004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000444444004B4B
      4B005B5B5B007272720093939300B9B9B900DBDBDB00F2F2F200FCFCFC000000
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
      000000000000000000000000000000000000000000000000000000000000FDFD
      FD00F4F4F400DCDCDC00B3B3B300868686005F5F5F004E4E4E00676767009393
      9300A9A9A900ABABAB00AEAEAE00AFAFAF00B1B1B100B3B3B300B5B5B500B6B6
      B600B9B9B900B9B9B900BBBBBB00BDBDBD00BEBEBE00BEBEBE00BEBEBE00C0C0
      C000C0C0C000C0C0C000C1C1C100C1C1C100C1C1C100C0C0C000C0C0C000C0C0
      C000BEBEBE00BEBEBE00BEBEBE00BDBDBD00BBBBBB00B9B9B900B9B9B900B6B6
      B600B5B5B500B3B3B300B1B1B100AFAFAF00AEAEAE00ABABAB00A9A9A9009393
      9300676767004E4E4E005F5F5F0086868600B3B3B300DCDCDC00F4F4F400FDFD
      FD0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F4F4F400DCDCDC00B3B3B300868686005F5F5F004E4E4E00676767009393
      9300A9A9A900ABABAB00AEAEAE00AFAFAF00B1B1B100B3B3B300B5B5B500B6B6
      B600B9B9B900B9B9B900BBBBBB00BDBDBD00BEBEBE00BEBEBE00BEBEBE00C0C0
      C000C0C0C000C0C0C000C1C1C100C1C1C100C1C1C100C0C0C000C0C0C000C0C0
      C000BEBEBE00BEBEBE00BEBEBE00BDBDBD00BBBBBB00B9B9B900B9B9B900B6B6
      B600B5B5B500B3B3B300B1B1B100AFAFAF00AEAEAE00ABABAB00A9A9A9009393
      9300676767004E4E4E005F5F5F0086868600B3B3B300DCDCDC00F4F4F400FDFD
      FD00000000000000000000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000000000000F8F8
      F800E3E3E300BABABA0086868600595959006F6F6F00A1A1A100A4A4A400A7A7
      A700A9A9A900ABABAB00ACACAC00AFAFAF00B1B1B100B3B3B300B4B4B400B5B5
      B500B6B6B600B9B9B900BABABA00BABABA00BCBCBC00BDBDBD00BFBFBF00BFBF
      BF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000BFBF
      BF00BFBFBF00BDBDBD00BCBCBC00BABABA00BABABA00B9B9B900B6B6B600B5B5
      B500B4B4B400B3B3B300B1B1B100AFAFAF00ACACAC00ABABAB00A9A9A900A7A7
      A700A4A4A400A1A1A1006F6F6F005959590086868600BABABA00E3E3E300F8F8
      F80000000000000000000000000000000000000000000000000000000000F8F8
      F800E3E3E300BABABA0086868600595959006F6F6F00A1A1A100A4A4A400A7A7
      A700A9A9A900ABABAB00ACACAC00AFAFAF00B1B1B100B3B3B300B4B4B400B5B5
      B500B6B6B600B9B9B900BABABA00BABABA00BCBCBC00BDBDBD00BFBFBF00BFBF
      BF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000BFBF
      BF00BFBFBF00BDBDBD00BCBCBC00BABABA00BABABA00B9B9B900B6B6B600B5B5
      B500B4B4B400B3B3B300B1B1B100AFAFAF00ACACAC00ABABAB00A9A9A900A7A7
      A700A4A4A400A1A1A1006F6F6F005959590086868600BABABA00E3E3E300F8F8
      F800000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000FDFDFD00EEEE
      EE00CCCCCC00959595006262620086868600A0A0A000A2A2A200A4A4A400A8A8
      A800BEBEBE00CCCCCC00D4D4D400D8D8D800DADADA00DDDDDD00DEDEDE00E0E0
      E000E2E2E200E3E3E300E5E5E500E7E7E700E8E8E800EAEAEA00EAEAEA00EAEA
      EA00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00EAEA
      EA00EAEAEA00EAEAEA00E8E8E800E7E7E700E5E5E500E3E3E300E2E2E200E0E0
      E000DEDEDE00DDDDDD00DADADA00D8D8D800D4D4D400CCCCCC00BEBEBE00A8A8
      A800A4A4A400A2A2A200A0A0A000868686006262620095959500CBCBCB00EEEE
      EE00FDFDFD000000000000000000000000000000000000000000FDFDFD00EEEE
      EE00CCCCCC00959595006262620086868600A0A0A000A2A2A200A4A4A400A8A8
      A800BEBEBE00CCCCCC00D4D4D400D8D8D800DADADA00DDDDDD00DEDEDE00E0E0
      E000E2E2E200E3E3E300E5E5E500E7E7E700E8E8E800EAEAEA00EAEAEA00EAEA
      EA00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00EAEA
      EA00EAEAEA00EAEAEA00E8E8E800E7E7E700E5E5E500E3E3E300E2E2E200E0E0
      E000DEDEDE00DDDDDD00DADADA00D8D8D800D4D4D400CCCCCC00BEBEBE00A8A8
      A800A4A4A400A2A2A200A0A0A000868686006262620095959500CBCBCB00EEEE
      EE00FDFDFD000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000F9F9F900E1E1
      E100B1B1B10075757500858585009D9D9D009F9F9F00ADADAD00C4C4C400CECE
      CE00D0D0D000D3D3D300D6D6D600D7D7D700DADADA00DCDCDC00DDDDDD00E0E0
      E000E2E2E200E4E4E400E5E5E500E7E7E700E7E7E700E9E9E900EAEAEA00EAEA
      EA00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00EAEA
      EA00EAEAEA00E9E9E900E7E7E700E7E7E700E5E5E500E4E4E400E2E2E200E0E0
      E000DDDDDD00DCDCDC00DADADA00D7D7D700D6D6D600D3D3D300D0D0D000CECE
      CE00C4C4C400ADADAD009F9F9F009D9D9D008585850074747400B0B0B000E0E0
      E000F9F9F9000000000000000000000000000000000000000000F9F9F900E1E1
      E100B1B1B10075757500858585009D9D9D009F9F9F00ADADAD00C4C4C400CECE
      CE00D0D0D000D3D3D300D6D6D600D7D7D700DADADA00DCDCDC00DDDDDD00E0E0
      E000E2E2E200E4E4E400E5E5E500E7E7E700E7E7E700E9E9E900EAEAEA00EAEA
      EA00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00EAEA
      EA00EAEAEA00E9E9E900E7E7E700E7E7E700E5E5E500E4E4E400E2E2E200E0E0
      E000DDDDDD00DCDCDC00DADADA00D7D7D700D6D6D600D3D3D300D0D0D000CECE
      CE00C4C4C400ADADAD009F9F9F009D9D9D008585850074747400B0B0B000E0E0
      E000F9F9F9000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000F4F4F400D2D2
      D20098989800757575009A9A9A009C9C9C00B1B1B100C8C8C800C9C9C900C4C4
      C40052525200202020000C0C0C000F0F0F000F0F0F000E0E0E00121212001212
      12001515150018181800151515000E0E0E000A0A0A000A0A0A000B0B0B000707
      070007070700070707000B0B0B000E0E0E001212120016161600101010001616
      16001717170014141400121212000F0F0F000F0F0F000F0F0F00121212000C0C
      0C000C0C0C000C0C0C000C0C0C000B0B0B000B0B0B002121210052525200C4C4
      C400C9C9C900C8C8C800B1B1B1009C9C9C009A9A9A007575750097979700D1D1
      D100F3F3F3000000000000000000000000000000000000000000F4F4F400D2D2
      D20098989800757575009A9A9A009C9C9C00B1B1B100C8C8C800C9C9C900C4C4
      C40060606000252525000A0A0A000E0E0E000E0E0E000B0B0B000E0E0E000C0C
      0C000E0E0E000B0B0B000C0C0C000E0E0E000D0D0D000E0E0E000D0D0D000C0C
      0C000E0E0E000B0B0B000C0C0C000B0B0B000D0D0D000B0B0B000D0D0D000B0B
      0B000E0E0E000E0E0E000B0B0B000E0E0E000B0B0B000C0C0C000C0C0C000E0E
      0E000C0C0C000D0D0D000B0B0B000C0C0C000B0B0B00252525005F5F5F00C4C4
      C400C9C9C900C8C8C800B1B1B1009C9C9C009A9A9A007575750097979700D1D1
      D100F3F3F3000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000EEEEEE00C6C6
      C600838383009696960099999900AAAAAA00C3C3C300C5C5C500929292001818
      18000C0C0C000E0E0E00080808001F1F1F002727270022222200222222002B2B
      2B002D2D2D00151515000A0A0A000D0D0D001010100010101000101010000B0B
      0B00070707000B0B0B000A0A0A001A1A1A002323230026262600090909000808
      08001B1B1B002E2E2E0029292900222222002222220029292900191919000B0B
      0B000F0F0F0010101000101010000F0F0F000F0F0F000E0E0E000C0C0C001111
      11008C8C8C00C5C5C500C3C3C300AAAAAA00999999009696960082828200C5C5
      C500EEEEEE000000000000000000000000000000000000000000EEEEEE00C6C6
      C600838383009696960099999900AAAAAA00C3C3C300C5C5C500949494001C1C
      1C000E0E0E00101010000D0D0D000F0F0F00111111000F0F0F00121212001010
      10000E0E0E000E0E0E0012121200111111001212120011111100121212000F0F
      0F00121212001212120012121200111111001212120011111100121212001212
      1200101010000F0F0F001212120011111100121212000F0F0F00101010000E0E
      0E00111111000F0F0F0011111100101010000E0E0E00111111000D0D0D001A1A
      1A0091919100C5C5C500C3C3C300AAAAAA00999999009696960082828200C5C5
      C500EEEEEE000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000EAEAEA00BCBC
      BC007D7D7D0098989800A6A6A600B9B9B900C3C3C300808080000B0B0B000B0B
      0B000C0C0C00090909000D0D0D0012121200282828002A2A2A00313131002D2D
      2D000E0E0E000D0D0D0012121200121212001212120012121200121212001212
      120012121200121212000A0A0A00252525002B2B2B001D1D1D000D0D0D001212
      12000D0D0D0014141400323232003030300029292900272727000C0C0C000D0D
      0D000B0B0B000C0C0C0011111100121212001212120011111100101010000E0E
      0E000B0B0B0080808000C3C3C300B9B9B900A6A6A6009898980080808000BCBC
      BC00EAEAEA000000000000000000000000000000000000000000EAEAEA00BCBC
      BC007D7D7D0098989800A6A6A600B9B9B900C3C3C300848484000A0A0A000D0D
      0D00101010001212120014141400111111001616160011111100131313001212
      1200111111001010100013131300151515001515150010101000131313001414
      1400141414001414140014141400101010001313130012121200131313001212
      1200141414001212120012121200121212001515150010101000111111001515
      1500101010001616160016161600161616001616160011111100131313000E0E
      0E000C0C0C0085858500C3C3C300B9B9B900A6A6A6009898980080808000BCBC
      BC00EAEAEA000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E7E7E700B7B7
      B7008888880096969600ADADAD00C0C0C000B3B3B300101010000F0F0F000909
      0900292929002B2B2B001C1C1C002C2C2C002F2F2F002F2F2F002C2C2C000D0D
      0D00111111001515150015151500151515001515150015151500151515001515
      15001515150014141400101010002F2F2F003434340014141400131313001515
      150015151500101010001212120037373700353535002F2F2F00272727001F1F
      1F002D2D2D00222222000E0E0E00151515001414140014141400131313001111
      11000F0F0F0010101000B3B3B300C0C0C000ADADAD009696960088888800B7B7
      B700E7E7E7000000000000000000000000000000000000000000E7E7E700B7B7
      B7008888880096969600ADADAD00C0C0C000B3B3B300121212000D0D0D001414
      1400121212001717170016161600151515001818180017171700131313001212
      1200111111001515150013131300141414001414140014141400141414001111
      1100121212001414140012121200151515001010100015151500141414001212
      1200131313001010100012121200141414001515150016161600131313001616
      1600171717001717170017171700151515001818180017171700131313001010
      1000101010000F0F0F00B3B3B300C0C0C000ADADAD009696960088888800B7B7
      B700E7E7E7000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E5E5E500B5B5
      B50090909000A5A5A500B1B1B100BEBEBE004C4C4C000F0F0F00131313001919
      19003B3B3B003737370036363600363636003636360036363600353535001C1C
      1C0010101000171717001D1D1D00191919001616160016161600161616001616
      160015151500121212001919190036363600363636000D0D0D001D1D1D001919
      1900161616001616160010101000191919003F3F3F0038383800363636003636
      3600383838003939390013131300181818001616160016161600151515001313
      1300111111000E0E0E004C4C4C00BEBEBE00B1B1B100A5A5A50090909000B5B5
      B500E5E5E5000000000000000000000000000000000000000000E5E5E500B5B5
      B50090909000A5A5A500B1B1B100BEBEBE005252520010101000141414001313
      13001A1A1A00171717001B1B1B00161616001616160019191900151515001616
      1600131313001212120014141400101010001111110010101000121212001010
      10001212120010101000141414001414140010101000141414000F0F0F001111
      1100111111001313130011111100121212000F0F0F0012121200111111001313
      1300151515001212120015151500191919001818180016161600181818001717
      1700121212001010100059595900BEBEBE00B1B1B100A5A5A50090909000B5B5
      B500E5E5E5000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E5E5E500B1B1
      B10094949400A9A9A900B6B6B600BDBDBD001D1D1D00101010000E0E0E000F0F
      0F001D1D1D0040404000404040003F3F3F0043434300434343003D3D3D003D3D
      3D00292929000D0D0D000E0E0E001717170017171700141414000F0F0F000C0C
      0C000F0F0F000D0D0D00272727003D3D3D002B2B2B0010101000111111001717
      1700171717001717170017171700101010002A2A2A00454545003E3E3E004242
      42003B3B3B00151515000C0C0C00171717001717170017171700171717001515
      150013131300101010001D1D1D00BDBDBD00B6B6B600A9A9A90094949400B1B1
      B100E5E5E5000000000000000000000000000000000000000000E5E5E500B1B1
      B10094949400A9A9A900B6B6B600BDBDBD001E1E1E0011111100151515001A1A
      1A001C1C1C00181818001A1A1A001A1A1A001515150015151500111111001010
      1000111111000E0E0E00101010000E0E0E000E0E0E00101010000F0F0F000D0D
      0D0010101000101010000F0F0F000D0D0D000C0C0C000F0F0F00101010000E0E
      0E000E0E0E000E0E0E000C0C0C000F0F0F000E0E0E000E0E0E000D0D0D001111
      1100121212001414140016161600181818001919190019191900191919001616
      1600121212001010100024242400BDBDBD00B6B6B600A9A9A90094949400B1B1
      B100E5E5E5000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400AFAF
      AF0092929200ABABAB00B9B9B900BCBCBC00121212000A0A0A00090909000909
      09000F0F0F0032323200454545004B4B4B003C3C3C0033333300505050004848
      480045454500363636000D0D0D000A0A0A001111110019191900343434004343
      43004545450045454500454545004545450021212100090909000E0E0E000D0D
      0D00181818001818180018181800171717000F0F0F0046464600494949004545
      4500252525000A0A0A000A0A0A000B0B0B001818180018181800171717001616
      1600141414001111110011111100BCBCBC00B9B9B900ABABAB0092929200AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0092929200ABABAB00B9B9B900BCBCBC001313130010101000141414001A1A
      1A001B1B1B001C1C1C0016161600191919001515150018181800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001313130017171700171717001C1C1C001D1D1D00171717001616
      1600141414001010100013131300BCBCBC00B9B9B900ABABAB0092929200AFAF
      AF00E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400AFAF
      AF0093939300AEAEAE00B9B9B900BBBBBB000F0F0F000C0C0C00272727002E2E
      2E00262626004A4A4A004C4C4C00525252001B1B1B0012121200232323005252
      5200525252004C4C4C004545450018181800313131004C4C4C004C4C4C004C4C
      4C004C4C4C004C4C4C004C4C4C004C4C4C004A4A4A0022222200080808001212
      120019191900191919001919190019191900131313002B2B2B00525252004C4C
      4C00424242002424240030303000212121001919190019191900191919001818
      180016161600121212000F0F0F00BBBBBB00B9B9B900AEAEAE0093939300AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0093939300AEAEAE00B9B9B900BBBBBB001010100016161600151515001E1E
      1E00191919001D1D1D001E1E1E001C1C1C00191919001414140000000000C08E
      6500B3793800B1783600B1782C00AF7B4300B47E3000C6A89900CDAB9000D8C0
      AA00EEF1F900EFEFF000F5F4F600F1E6E000F4EBE500F2E8E100ECDFD500E5D2
      BF00E4D0BC00E8D8C800E9D9CC00E7D3C700E2CBBC00DDC3B200DCBBA900DEB8
      9E000000000015151500181818001B1B1B001B1B1B00191919001A1A1A001919
      1900141414001515150010101000BBBBBB00B9B9B900AEAEAE0093939300AFAF
      AF00E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400AFAF
      AF0094949400ADADAD00B8B8B800BABABA000F0F0F00111111004F4F4F005454
      5400545454005454540057575700505050000E0E0E0019191900131313001515
      15004B4B4B005D5D5D0054545400545454005454540054545400545454005454
      5400545454005454540054545400545454005454540054545400272727001212
      1200191919001919190019191900191919001818180014141400585858005555
      55005454540054545400545454003D3D3D001919190019191900191919001818
      180016161600131313000F0F0F00BABABA00B8B8B800ADADAD0094949400AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0094949400ADADAD00B8B8B800BABABA000F0F0F0016161600181818001A1A
      1A00191919001A1A1A001A1A1A0018181800191919001313130000000000BB85
      5200B7825300B4824E00C6AAB800B7834000BA8E7000C1987200C1996E00CDB1
      9C00D6BFB200D1AD8F00DABFA400EBDFD700F3EAE400F4EBE600F1E4DC00EFE1
      D500F4F3F000F3EAE600EDE2DF00E2CBBF00D6B99F00D1AC9A00C6904F00D0AA
      910000000000171717001A1A1A001C1C1C00191919001F1F1F00212121001F1F
      1F001B1B1B001616160010101000BABABA00B8B8B800ADADAD0094949400AFAF
      AF00E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400AFAF
      AF0093939300ACACAC00B8B8B800B9B9B9001010100013131300454545006262
      6200636363005D5D5D00606060003A3A3A00141414001B1B1B001B1B1B001616
      16000E0E0E0039393900626262005D5D5D005C5C5C005C5C5C005C5C5C005C5C
      5C005C5C5C005C5C5C005C5C5C005C5C5C005C5C5C005C5C5C00595959001717
      1700191919001B1B1B001B1B1B001B1B1B001B1B1B00111111004C4C4C005F5F
      5F005F5F5F00646464005E5E5E00383838001B1B1B001B1B1B001B1B1B001919
      1900171717001414140010101000B9B9B900B8B8B800ACACAC0093939300AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0093939300ACACAC00B8B8B800B9B9B90011111100131313001C1C1C001A1A
      1A00222222001A1A1A001F1F1F001B1B1B00161616001616160000000000BF8B
      6200BB875600B37E4800C1A07E00C0946B00BC8A4E00C0997400C7A78F00C8AB
      9500D0B6A100D9C3B600E7DBD600F2EEED00F6F1EB00FBF9F600FBF7F500F9F4
      EF00FCF9F600F8F3F300EBE4DF00DDCABA00D3B0A000C99D7200C5956D00C794
      5F00000000001313130019191900191919001D1D1D001E1E1E001B1B1B001E1E
      1E0017171700141414000E0E0E00B9B9B900B8B8B800ACACAC0093939300AFAF
      AF00E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400AFAF
      AF0094949400ACACAC00B7B7B700B8B8B8001111110015151500101010001111
      11005A5A5A006565650066666600292929001F1F1F00202020001C1C1C001C1C
      1C001B1B1B001111110052525200646464006464640064646400646464007474
      740094949400909090006C6C6C00646464006464640064646400646464003B3B
      3B00151515001C1C1C001C1C1C002020200024242400181818003C3C3C006666
      660066666600494949000F0F0F00151515001C1C1C001C1C1C001C1C1C001E1E
      1E00202020001818180011111100B8B8B800B7B7B700ACACAC0094949400AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0094949400ACACAC00B7B7B700B8B8B8000F0F0F00141414001A1A1A001C1C
      1C001F1F1F001D1D1D00212121001B1B1B001C1C1C001616160000000000DFC5
      B800B9886700AE4B0000BA773E00DADBEC00CAA07C00CCB6AD00C6A78F00C7A7
      8E00CFB49F00DAC2B100F2EEED00F6F2EF00F9F6F200FDF9F700FDFAF800FAF6
      F200F6F0EC00F0E9E600E3CDB900D9C0AC00CFA98800C9A17E00C2774200E1C2
      B200000000001616160018181800191919001C1C1C00202020001B1B1B001B1B
      1B001A1A1A001818180012121200B8B8B800B7B7B700ACACAC0094949400AFAF
      AF00E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400AFAF
      AF0092929200ABABAB00B6B6B600B7B7B70011111100151515000F0F0F000D0D
      0D00626262006C6C6C006D6D6D001B1B1B00131313001C1C1C001C1C1C001C1C
      1C001B1B1B00141414006B6B6B006C6C6C006C6C6C006C6C6C0074747400B3B3
      B300ACACAC00B4B4B400AEAEAE006D6D6D006C6C6C006C6C6C006C6C6C005B5B
      5B00111111001414140014141400141414000E0E0E0016161600313131006C6C
      6C006C6C6C004D4D4D000F0F0F00111111001C1C1C001C1C1C001C1C1C001B1B
      1B00121212001616160011111100B7B7B700B6B6B600ABABAB0092929200AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0092929200ABABAB00B6B6B600B7B7B70014141400191919001A1A1A001D1D
      1D001C1C1C001D1D1D00212121001B1B1B001C1C1C001717170000000000F7FB
      FE00F0F5F800E0E4E700CBA88900E3E6F400E7E1EA00CFB39900CAAC9500CBAB
      9300C88E5400EDF8FE00F4F5FA00EDE7E200F3EEE800F8F5F200FAF6F200F8F3
      EE00F3EEE800E8D6C700E0C9B700D9BAA700D0AB9000CA8A4100DFCABA00FCFE
      FF0000000000191919001A1A1A001B1B1B001E1E1E001E1E1E001D1D1D002222
      22001A1A1A001515150012121200B7B7B700B6B6B600ABABAB0092929200AFAF
      AF00E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B5B5B500B5B5B500111111001C1C1C005F5F5F007474
      74007474740074747400757575001212120011111100111111001D1D1D001D1D
      1D001A1A1A00212121007474740074747400747474007474740084848400AAAA
      AA005353530061616100B1B1B100767676007474740074747400747474007373
      73005B5B5B004B4B4B004B4B4B004949490048484800333333004A4A4A007474
      740074747400747474006F6F6F005C5C5C001D1D1D001D1D1D001D1D1D001010
      10000F0F0F000D0D0D0011111100B5B5B500B5B5B500AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B5B5B500B5B5B500151515001C1C1C001E1E1E001F1F
      1F00252525002121210024242400202020001B1B1B001616160000000000E6D9
      CA00E7DBD000DED4D200C1966700CFA47F00DFCFC400C9965A00CEA98400D3AF
      9400D5AF9300E1D1C500D6BB9D00D3AA7D00F3F5FC00FAF6F300F6F1ED00F3ED
      E600F3EBE400EBDBCC00EDE5E600E4DAD100D2906400D9B19300F8F6F900EFDF
      D80000000000161616001B1B1B001A1A1A001E1E1E0026262600242424001D1D
      1D001B1B1B001717170011111100B5B5B500B5B5B500AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B6B6B600B6B6B6001212120020202000808080008080
      80007F7F7F007D7D7D007C7C7C00151515000D0D0D00161616001E1E1E001E1E
      1E001C1C1C00212121007D7D7D007C7C7C007C7C7C007C7C7C006B6B6B00ADAD
      AD00B3B3B300B2B2B200A4A4A4006B6B6B007C7C7C007C7C7C007D7D7D008181
      81008383830084848400848484008484840083838300828282007F7F7F007D7D
      7D007D7D7D007F7F7F00808080007A7A7A001E1E1E001E1E1E001E1E1E001515
      15000C0C0C001111110012121200B6B6B600B6B6B600AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B6B6B600B6B6B60014141400181818001B1B1B002121
      210020202000272727001E1E1E001F1F1F001A1A1A001B1B1B0000000000EADC
      C900F4F4F600DCBBA700CFAC9200CD9D7400E9EAF000E7DEDF00E9EBF200E1BF
      A300EDF0F500EAE5E400D6BBA400DCCAC000F2F7FF00F8F4F000F6F2ED00F5EF
      EA00F7F0EB00F4EDE700F6EEE800F4EFEF00ECE4DD00F0EBF300F6F4FB00C77D
      310000000000191919001C1C1C00232323002525250020202000272727001E1E
      1E001B1B1B001C1C1C0015151500B6B6B600B6B6B600AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B5B5B500B5B5B500131313001B1B1B005A5A5A005959
      5900828282008484840083838300232323001C1C1C001F1F1F001F1F1F001F1F
      1F001E1E1E001515150082828200838383008383830083838300797979005D5D
      5D007E7E7E007A7A7A0059595900808080008383830083838300858585007272
      72000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F003D3D3D008585
      850085858500787878005A5A5A00535353001F1F1F001F1F1F001F1F1F001E1E
      1E001C1C1C001818180013131300B5B5B500B5B5B500AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B5B5B500B5B5B500151515001B1B1B00202020001F1F
      1F0025252500232323002727270022222200212121001B1B1B0000000000FFFC
      FB00FBF8F400F5F5F800F0ECF000DDC3AE00EBE3D800EADED500F2EAE600F1EB
      E700E7D9CC00E2D0C400D9BDA700D7BAA100DBB89D00F5F3F800F3ECE600F6F1
      EC00F6F1EE00F3F1F000E8D8CC00EADFD500EEE3DE00E2CCB500EAE9F500D9C2
      B60000000000171717001B1B1B00212121001F1F1F0028282800262626002323
      23001E1E1E001919190016161600B5B5B500B5B5B500AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B4B4B400B4B4B4001313130019191900141414001313
      13006E6E6E008B8B8B008B8B8B00373737001B1B1B0020202000202020002020
      20001717170024242400828282008B8B8B008B8B8B008B8B8B008B8B8B008282
      82006B6B6B006E6E6E00878787008B8B8B008B8B8B008B8B8B008F8F8F005151
      5100181818002020200020202000202020002020200018181800505050008B8B
      8B008C8C8C005454540016161600171717002020200020202000202020001F1F
      1F001D1D1D001919190013131300B4B4B400B4B4B400AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B4B4B400B4B4B400161616001C1C1C001D1D1D002121
      2100272727002929290026262600222222001E1E1E001B1B1B0000000000D6BE
      B100F9FFFF00FDFFFF00F5FAFF00F3F0F500F7F5F800EEE5E000EEE6E100EEE6
      DF00E2C5AA00DFC7B300DECAC100D4B49C00DBB19000F8FCFE00F6F0EC00F5F1
      ED00F0EAE800DEC2AD00DABCA200EBE8EE00F0EBED00E4D2C500D8B79600CFA8
      830000000000181818001E1E1E001F1F1F002828280026262600222222002525
      2500232323001D1D1D0016161600B4B4B400B4B4B400AAAAAA0092929200B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A8A8A800B4B4B400B4B4B400141414001C1C1C00141414003939
      39007D7D7D0091919100919191005555550019191900222222001E1E1E001717
      1700414141008C8C8C0091919100929292009292920091919100919191009191
      9100919191009191910091919100919191009191910094949400909090001C1C
      1C00202020002222220022222200222222002222220015151500737373009191
      9100919191006D6D6D0033333300181818002222220022222200222222002020
      20001D1D1D001919190014141400B4B4B400B4B4B400A8A8A80091919100B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A8A8A800B4B4B400B4B4B400131313001F1F1F00222222002525
      250026262600252525002525250023232300212121001919190000000000B47F
      4A00BD845100C38A5D00C58A6800E5EAE600D29C7900E1D0C000E3CDBC00F4EE
      ED00F3F4F900EBE4E300E3CAB200DBB18900E2C5A800F3F0F100F5F0EB00F4ED
      E800EBDED100E1D1C400DAC3B100DABFA500DFC6B000E7D7CC00E8E1E300DCBB
      A300000000001D1D1D0022222200202020002B2B2B002A2A2A00292929002121
      21001F1F1F002121210013131300B4B4B400B4B4B400A8A8A80091919100B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A9A9A900B3B3B300B3B3B300151515001A1A1A008F8F8F009898
      980098989800989898009898980083838300141414001B1B1B00181818006666
      660098989800989898009C9C9C007A7A7A009D9D9D009A9A9A00989898009898
      9800989898009898980098989800989898009B9B9B009E9E9E003B3B3B001A1A
      1A0023232300232323002323230023232300222222001B1B1B00979797009898
      9800989898009898980098989800747474002323230023232300232323002121
      21001E1E1E001B1B1B0015151500B3B3B300B3B3B300A9A9A90091919100B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A9A9A900B3B3B300B3B3B300191919001B1B1B00212121002222
      220025252500282828002727270025252500222222001D1D1D0000000000CCBD
      BA00D2BEAE00D7BCA700CCA38300C68D4600CA853B00E3D6D500E5D5C700F4F7
      FB00F9F8F700F5F0ED00ECDAC300F1F2F800F2EEEF00EEE4DC00F3EEE900F3EC
      E700EEEAEC00DFC4AA00D4B69F00DABEA700DFC4A700ECE3E300F2EAEB00E8D6
      CA000000000019191900222222002222220029292900262626002E2E2E002424
      2400282828002222220016161600B3B3B300B3B3B300A9A9A90091919100B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A8A8A800B2B2B200B3B3B300161616000E0E0E0089898900A5A5
      A500A4A4A400A3A3A3009F9F9F009E9E9E003535350029292900888888009E9E
      9E00A0A0A0009F9F9F003C3C3C000D0D0D005F5F5F00A4A4A400A3A3A300A0A0
      A0009E9E9E009E9E9E009E9E9E00A1A1A1009D9D9D003D3D3D00101010001414
      1400242424002424240024242400242424001B1B1B00545454009E9E9E00A0A0
      A000A3A3A300A4A4A400A4A4A400676767002424240024242400242424002222
      22001F1F1F001B1B1B0016161600B3B3B300B2B2B200A8A8A80091919100B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A8A8A800B2B2B200B3B3B3001818180020202000222222002929
      290027272700282828002D2D2D0024242400272727001D1D1D0000000000D0B1
      9300EEE6E300EFF5FF00E9EAFF00E5D5D300F2F9FF00F0E5DC00E5D3CF00E4C8
      B500F2F4ED00F6FFFF00F2F3FA00EFE6E400EAD9C500EFE9E700F6F1ED00F2EA
      E400F0E9E400E4C8B400DFC8B200E6D7D100E8DCD200E6DBD700ECE3DB00ECE2
      DB00000000001D1D1D0020202000252525002C2C2C002C2C2C002C2C2C002C2C
      2C00262626002323230018181800B3B3B300B2B2B200A8A8A80091919100B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B0B0
      B0008F8F8F00A7A7A700B1B1B100B1B1B1001616160013131300343434003737
      37001D1D1D0076767600A9A9A900A7A7A70090909000A2A2A200A7A7A700AAAA
      AA00A1A1A100353535000C0C0C00191919001A1A1A002E2E2E0074747400A1A1
      A100AEAEAE00ACACAC00A9A9A900A9A9A9002828280013131300111111001A1A
      1A00252525002525250025252500232323001D1D1D009D9D9D00A7A7A700AAAA
      AA0053535300202020003B3B3B00282828002525250025252500252525002323
      2300202020001C1C1C0016161600B1B1B100B1B1B100A7A7A7008F8F8F00B0B0
      B000E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B0008F8F8F00A7A7A700B1B1B100B1B1B1001616160023232300262626002E2E
      2E002B2B2B002A2A2A002A2A2A0023232300272727001C1C1C0000000000E8DE
      D900D7AD8B00C76C2500C6720200CB823800E5C7B800E8D9CF00D4A67200CBA1
      7D00CC9E6D00D1790000E8DFED00E3CBAF00DFC5B000E8DAD000EDE5E000EBE1
      D600EEE7E300E9E0DE00DFCCBB00DBC6B000DBC5B600DBC3A900E3D6CC00EAE2
      DE000000000022222200252525002D2D2D002E2E2E002C2C2C00282828002828
      2800242424001C1C1C001C1C1C00B1B1B100B1B1B100A7A7A7008F8F8F00B0B0
      B000E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B1B1B100B1B1B100171717001D1D1D001C1C1C001F1F
      1F001B1B1B0053535300AFAFAF00AFAFAF00AFAFAF00AFAFAF00B2B2B200A2A2
      A2002F2F2F001C1C1C00262626002626260026262600222222001A1A1A001515
      15001313130040404000B2B2B200AFAFAF004C4C4C001F1F1F00262626002626
      26002626260026262600262626001B1B1B0068686800AFAFAF00AFAFAF00ADAD
      AD00323232001B1B1B0020202000232323002626260026262600262626002424
      2400212121001D1D1D0017171700B1B1B100B1B1B100A7A7A70090909000B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B1B1B100B1B1B1001D1D1D001F1F1F00292929003030
      30002B2B2B00313131002A2A2A0029292900262626002020200000000000ECE7
      E800DFC1AF00D19F7C00CA987400C9785400F8FFFF00F8FEFF00DAA98500E4DD
      E900E9F2F400E4C2A800EBDED800E9D9CB00EBDDD600E6D5C600E4D3C500E4D6
      CC00E3D2C200DFCDBA00DCC5B100D9BFAA00D6BAA300D5B89E00E3D9D700DFCB
      BB000000000020202000272727002D2D2D002E2E2E002A2A2A00292929002929
      29002A2A2A002020200018181800B1B1B100B1B1B100A7A7A70090909000B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000B1B1B100171717001E1E1E00212121001A1A
      1A0076767600B8B8B800B8B8B800B8B8B800B8B8B800B9B9B9009F9F9F002727
      27001E1E1E002727270027272700272727002727270027272700272727002727
      27002727270015151500AEAEAE00B8B8B8008888880019191900272727002727
      270027272700272727001C1C1C0046464600B8B8B800B8B8B800B8B8B800B8B8
      B800B2B2B2005D5D5D001C1C1C00272727002727270027272700272727002525
      2500222222001E1E1E0017171700B1B1B100B0B0B000A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000B1B1B1001A1A1A001E1E1E00252525002929
      29002B2B2B002F2F2F00333333002B2B2B00272727001F1F1F0000000000F6F0
      EA00F2EDEC00F9FEFF00EFECE500F6FDFF00FBFAFA00F8F6F800EBDFD500E7CF
      BA00EDE0D500EEE6E100ECE0D500EADBCF00EBDDD300E9DCD200E6D6C900E0CC
      B900E1D0C000E1D1C500DCC4B400D5B79800CFB19300D0B09500D1B8A100CFB4
      9E000000000022222200282828002C2C2C002B2B2B002C2C2C00333333002F2F
      2F0029292900232323001D1D1D00B1B1B100B0B0B000A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000B1B1B100181818001E1E1E001E1E1E004040
      4000C1C1C100C3C3C300C4C4C400B9B9B900C2C2C200C0C0C000A5A5A5002020
      20001F1F1F002828280028282800282828002828280028282800282828003333
      3300393939002626260080808000C4C4C400C0C0C000262626002D2D2D002E2E
      2E00282828001D1D1D0035353500B8B8B800C0C0C000C2C2C200B8B8B800C4C4
      C400C2C2C200B8B8B80026262600262626002828280028282800282828002C2C
      2C002E2E2E002323230018181800B1B1B100B0B0B000A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000B1B1B1001B1B1B0021212100262626002A2A
      2A002C2C2C00363636002E2E2E002C2C2C002B2B2B002020200000000000F3E9
      E000F2EAE300F4EEE800F4ECE700F0E8E000F1E6DA00F5EEEA00F0E8E300EBDD
      D100EDE2DA00EEE6DF00EEE4DC00EEE4DB00ECE0D500EBE1D800EDE2D900E9DA
      CD00E8DBD100E8DDD500E6D6CE00DFCDC100DBC9B900D7BEAA00D6BEAA00D7C3
      B40000000000212121002C2C2C002D2D2D003333330034343400303030003333
      330027272700212121001A1A1A00B1B1B100B0B0B000A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000B0B0B000191919001F1F1F00242424001A1A
      1A0092929200838383003030300044444400C7C7C700C8C8C800C8C8C800AFAF
      AF003333330025252500353535003B3B3B004141410046464600484848004848
      48003F3F3F004545450060606000D2D2D200D0D0D00077777700414141004747
      47003D3D3D0062626200C6C6C600CCCCCC00CBCBCB00BEBEBE002B2B2B003D3D
      3D00989898006B6B6B001E1E1E00292929002929290029292900292929002828
      28001A1A1A001F1F1F0019191900B0B0B000B0B0B000A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000B0B0B0001A1A1A0024242400282828003535
      350034343400383838003131310030303000272727002727270000000000EFE1
      D400F0E1D600EFE2D500EFE1D500F0E3D600F0E4D800F0E4D800F0E5DA00F0E5
      DB00EFE2D500EEDFD000EDDECE00EDDECF00ECDDCE00EAD7C500E9D5BF00E9D5
      C200E6D4C100E5CFB600E3CCB300E0C7AB00DDC3A700DBC0A300D8BD9F00D9BD
      A20000000000252525002B2B2B002C2C2C002D2D2D00373737002F2F2F002C2C
      2C002F2F2F00282828001B1B1B00B0B0B000B0B0B000A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B0B0B000B0B0B0001919190020202000252525002323
      23001C1C1C001D1D1D00202020002F2F2F00C4C4C400D1D1D100D3D3D300D5D5
      D500CFCFCF00757575003A3A3A00424242004A4A4A004A4A4A004B4B4B003C3C
      3C003E3E3E003D3D3D003C3C3C00C9C9C900D8D8D800B2B2B2003E3E3E004141
      41008D8D8D00D7D7D700D7D7D700D7D7D700D7D7D700BDBDBD003F3F3F003939
      39002A2A2A0026262600292929002A2A2A002A2A2A002A2A2A002A2A2A001717
      1700171717001212120019191900B0B0B000B0B0B000A7A7A70090909000B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B0B0B000B0B0B00021212100292929002E2E2E003434
      3400313131003535350035353500313131002D2D2D002525250000000000F1E3
      D300F1E2D300F0E2D400F1E2D500F1E3D400F1E3D500F1E3D400F1E2D400F1E2
      D300F1E2D200F0E1D200EFDFD000EEDECD00EBDBC900EAD8C600E9D6C300E8D3
      BE00E6D0BB00E5CEB600E2CBB100E0C8AE00DDC5A900DBC2A300D8BC9D00D4B6
      940000000000272727002B2B2B002E2E2E003131310037373700323232003535
      35002F2F2F00212121001D1D1D00B0B0B000B0B0B000A7A7A70090909000B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B1B1B100B1B1B1001A1A1A0021212100262626002A2A
      2A002B2B2B00292929002C2C2C00C4C4C400DBDBDB00DEDEDE00DEDEDE00DDDD
      DD00DDDDDD00DDDDDD00C1C1C1006E6E6E003D3D3D0041414100474747003F3F
      3F003A3A3A0042424200454545009A9A9A00DEDEDE00DEDEDE008B8B8B00CECE
      CE00DEDEDE00DEDEDE00DFDFDF00DFDFDF00DFDFDF00DDDDDD00B2B2B2003B3B
      3B00484848004848480045454500393939002E2E2E002B2B2B002B2B2B001E1E
      1E0011111100171717001A1A1A00B1B1B100B1B1B100A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B1B1B100B1B1B10021212100232323002E2E2E003030
      30003939390032323200363636002C2C2C002A2A2A002929290000000000F3E0
      CC00F2E0CC00F2E0CD00F2E1CE00F1E1CE00F1E1CE00F1E1CE00F1E1CE00F1E1
      CE00F1E1CE00F2E0CD00F2E0CC00F0DEC900EFDBC400EDD7C000ECD4BB00E9D1
      B600E8CEB100E7CBAE00E4C7A800E1C4A000E0C19A00DEBD9D00DBB99600D8B5
      8F00000000002929290030303000313131003434340037373700333333002F2F
      2F002C2C2C00282828001D1D1D00B1B1B100B1B1B100A6A6A6008F8F8F00B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B1B1B100B1B1B1001B1B1B0022222200272727002B2B
      2B00313131003434340076767600E4E4E400E5E5E5009494940057575700D0D0
      D000E4E4E400E4E4E400E4E4E400E4E4E400DBDBDB00AEAEAE00818181007B7B
      7B006161610064646400818181009F9F9F00E5E5E500E5E5E500E4E4E400E4E4
      E400E4E4E400E5E5E500BDBDBD0051515100B6B6B600E6E6E600DFDFDF005A5A
      5A00484848004A4A4A004949490048484800474747003F3F3F00353535002B2B
      2B0027272700222222001B1B1B00B1B1B100B1B1B100A7A7A70090909000B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B1B1B100B1B1B100212121002B2B2B00313131003636
      36003C3C3C003A3A3A003535350030303000303030002B2B2B0000000000F4DB
      C000F3DBC100F4DBC200F3DAC200F1DAC100F1DAC100F2DBC100F3DCC100F2DB
      C200F3DAC100F3DAC100F3DAC100F1D9BF00F1D6BE00EFD3B700EDCFB300EBCB
      AA00E9C7A400E6C39C00E4C09500E2BB9000E0B78500DDB17700DCAC7200DAA9
      5F0000000000242424002D2D2D0036363600353535003D3D3D003B3B3B003A3A
      3A00333333002B2B2B001E1E1E00B1B1B100B1B1B100A7A7A70090909000B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10091919100A7A7A700B1B1B100B1B1B1001B1B1B00232323002B2B2B003D3D
      3D0047474700484848003E3E3E00838383007C7C7C004242420040404000C0C0
      C000E9E9E900EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEA
      EA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EBEBEB00EBEB
      EB00EBEBEB00EAEAEA009E9E9E0048484800414141009E9E9E00686868004444
      44004E4E4E004D4D4D004C4C4C004B4B4B004A4A4A0048484800474747004040
      40002E2E2E00232323001B1B1B00B1B1B100B1B1B100A7A7A70091919100B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10091919100A7A7A700B1B1B100B1B1B1001D1D1D002C2C2C002D2D2D003333
      33003B3B3B003535350036363600373737002E2E2E002727270000000000F4D3
      B200F3D3B300F3D3B400F2D2B300F1D2B400F0D1B300F1D1B200F2D2B300F2D2
      B200F2D2B200F1D2B200F1D1B100F0CFAF00EFCDAC00EECBA700EBC7A200E9C3
      9B00E8BF9500E5BB8D00E2B78400E0B27C00DEAD6B00DBA75E00DAA25300D99E
      370000000000252525003333330037373700333333003B3B3B003B3B3B003232
      32002C2C2C002D2D2D0022222200B1B1B100B1B1B100A7A7A70091919100B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10091919100A9A9A900B3B3B300B3B3B3001D1D1D00353535004D4D4D004C4C
      4C004A4A4A004C4C4C004D4D4D0046464600484848004C4C4C006A6A6A00EFEF
      EF00F0F0F000BBBBBB009F9F9F00E5E5E500F0F0F000F0F0F000F0F0F000F1F1
      F100F0F0F000F0F0F000F1F1F100F1F1F100F0F0F000F0F0F000D7D7D7009393
      9300D8D8D800F0F0F000E7E7E7004F4F4F004D4D4D00414141004A4A4A004E4E
      4E00454545003F3F3F004C4C4C00535353004949490040404000454545004747
      4700424242003535350020202000B3B3B300B3B3B300A9A9A90091919100B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10091919100A9A9A900B3B3B300B3B3B3001E1E1E002B2B2B00363636003A3A
      3A003F3F3F00373737003939390036363600353535002727270000000000F4CB
      A400F3CAA500F1C9A600F0C9A500F0C9A500EFC9A500EFC8A400EFC8A400EFC8
      A300EEC7A200EEC7A100EEC5A000EDC49E00ECC29E00EBC09700E8BE9300E7BB
      8D00E5B78700E3B37E00E1AE7400DFA96500DCA45D00DA9E4600D99A3B00D995
      2C0000000000292929002D2D2D0038383800383838003B3B3B003E3E3E003A3A
      3A00313131002B2B2B0022222200B3B3B300B3B3B300A9A9A90091919100B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10091919100A8A8A800B2B2B200B4B4B400323232003E3E3E003A3A3A004A4A
      4A004D4D4D004E4E4E004F4F4F00505050005252520047474700A6A6A600F4F4
      F400E6E6E6005353530043434300D0D0D000F4F4F400EAEAEA00AFAFAF00D0D0
      D000F4F4F400F4F4F400C0C0C000B7B7B700F5F5F500F4F4F400A8A8A8005050
      50006E6E6E00E8E8E800F5F5F500727272007C7C7C00B4B4B4004F4F4F004949
      4900B1B1B100F1F1F100878787004848480063636300A3A3A300666666004545
      4500444444003C3C3C0035353500B5B5B500B2B2B200A8A8A80091919100B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10091919100A8A8A800B2B2B200B3B3B300252525002E2E2E002E2E2E003939
      390037373700383838003737370032323200313131002A2A2A0000000000F2C3
      9500F0C39700EFC19600EDC09600EDC09500ECC09600ECBF9500EBBE9500EBBD
      9400EBBD9200EBBC9100EBBB8E00E9B98C00E9B88800E8B58500E5B38100E5B0
      7D00E3AD7A00E2AB7200DFA66500DDA25900DB9C4900D9973700D8912A00D78D
      2600000000002E2E2E002D2D2D003B3B3B003D3D3D003A3A3A00373737003A3A
      3A00383838002B2B2B001E1E1E00B3B3B300B2B2B200A8A8A80091919100B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10092929200A9A9A900B5B5B500BBBBBB003838380032323200393939003A3A
      3A004F4F4F0050505000525252005353530055555500525252004C4C4C008484
      84007A7A7A004444440042424200F2F2F200F9F9F900B4B4B400525252008F8F
      8F00F9F9F900F9F9F9006B6B6B0050505000DADADA00F9F9F900CCCCCC004545
      45004C4C4C00757575006262620046464600CBCBCB00ECECEC008B8B8B004949
      4900BCBCBC00EBEBEB00909090003B3B3B00A5A5A500EBEBEB009F9F9F004040
      40003B3B3B004242420031313100BBBBBB00B7B7B700A9A9A90092929200B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10092929200A9A9A900B3B3B300B3B3B3002222220028282800333333003D3D
      3D00434343003A3A3A003737370034343400373737002C2C2C0000000000F2BC
      8700EEBB8800EDB98700ECB88600EBB78600EAB68500E9B58400E8B58400E9B4
      8300E8B38000E7B27F00E6B07D00E6AF7A00E4AD7700E4AB7600E3A96F00E1A6
      6A00E1A46800DFA26100DD9F5D00DC994D00DA943200D8902000D68B1D00D786
      1B00000000002B2B2B00313131003A3A3A0038383800414141003F3F3F003F3F
      3F00333333002D2D2D001D1D1D00B3B3B300B3B3B300A9A9A90092929200B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10094949400AEAEAE00BDBDBD00BEBEBE003A3A3A0039393900353535004242
      42005252520053535300555555005656560057575700595959005A5A5A005454
      5400565656004F4F4F0053535300F7F7F700FCFCFC007A7A7A005B5B5B008686
      8600FCFCFC00FCFCFC005F5F5F0059595900A0A0A000FCFCFC00E4E4E4004747
      47009D9D9D00E4E4E4007D7D7D0053535300AAAAAA00E6E6E600C4C4C4008383
      8300CFCFCF00E5E5E500B6B6B60076767600D9D9D900E4E4E4007E7E7E004242
      420098989800DBDBDB006F6F6F00BEBEBE00BDBDBD00AFAFAF0094949400B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10094949400ABABAB00B5B5B500B5B5B5002626260029292900323232003F3F
      3F0044444400434343003F3F3F003D3D3D00363636002A2A2A0000000000F1B3
      7600EEB27700ECB17700EAB07600E8AE7600E7AD7400E6AC7400E5AB7300E5AB
      7200E5AA7300E4A96E00E3A66B00E2A56B00E1A36300DFA16100DE9F5D00DD9C
      5700DC9A5200DB974D00D9945200D9903C00D88D1100D7890300D6850B00D680
      0400000000002D2D2D0030303000383838003838380042424200404040004040
      4000343434002C2C2C0023232300B5B5B500B5B5B500ABABAB0094949400B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B10097979700B5B5B500BFBFBF00BFBFBF003C3C3C00454545004C4C4C005151
      510054545400565656005757570058585800595959005B5B5B005C5C5C005E5E
      5E005F5F5F006060600056565600545454008383830052525200616161007373
      7300DDDDDD00DDDDDD00565656006464640061616100747474004F4F4F005353
      53009A9A9A00E0E0E000D6D6D6007E7E7E00BFBFBF00E0E0E000E0E0E000DFDF
      DF00DFDFDF00DFDFDF00DFDFDF00DEDEDE00DEDEDE00DEDEDE00A5A5A5007C7C
      7C00DDDDDD00DCDCDC0064646400BFBFBF00BFBFBF00B5B5B50098989800B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10095959500ACACAC00B6B6B600B6B6B60020202000313131003C3C3C004343
      4300434343003D3D3D00444444003E3E3E00323232002F2F2F0000000000F1AB
      6200EDAA6700EAA96800E8A86600E5A66500E4A56300E2A46200E2A36200E2A2
      6100E1A15E00E09F5D00DD975000D8884100D7864000DA904700DB944500DA92
      4600D88F3800D78C1A00D68A0000D5870100D5830100D4800200D37C0500D478
      0500000000002D2D2D003B3B3B003C3C3C00424242003F3F3F00444444003D3D
      3D003B3B3B003434340026262600B6B6B600B6B6B600ACACAC0095959500B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B1B1
      B1009E9E9E00B6B6B600C0C0C000C0C0C0003E3E3E00474747004D4D4D005353
      53005757570058585800595959005B5B5B005C5C5C005E5E5E005F5F5F006060
      6000626262006262620064646400646464006060600067676700676767006060
      6000585858005959590061616100696969005D5D5D0073737300949494005B5B
      5B005D5D5D00D3D3D300DADADA00DADADA00DADADA00D9D9D900DADADA00DADA
      DA00DBDBDB00DADADA00DADADA00DADADA00D9D9D900D7D7D700D6D6D600D6D6
      D600D6D6D600BBBBBB0033333300C0C0C000C0C0C000B6B6B6009E9E9E00B1B1
      B100E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10095959500ADADAD00B7B7B700B7B7B70025252500353535003B3B3B004444
      44004141410045454500424242003E3E3E00373737003131310000000000F2A4
      5400EDA25400E9A15200E7A05400E59F5400E39D4F00E19C5000E09B5000DF98
      4E00DD954A00DA8C4100CE6A3100BC361900BA371600CC6C2000D6871E00D587
      0300D4860100D4840100D3800100D27E0200D1790300D0760600D1730900D170
      08000000000031313100383838003A3A3A00474747003E3E3E00404040004646
      46003F3F3F003535350024242400B7B7B700B7B7B700ADADAD0095959500B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B3B3
      B300A2A2A200B8B8B800C1C1C100C2C2C2004040400049494900505050005555
      5500595959005A5A5A005C5C5C00646464006B6B6B0067676700626262006363
      63006464640065656500666666006868680068686800696969006A6A6A007171
      710076767600717171006B6B6B006A6A6A0063636300D0D0D000D4D4D400A5A5
      A50091919100D1D1D100D4D4D400D4D4D400D4D4D400D4D4D400D0D0D0007C7C
      7C006868680067676700656565007B7B7B0098989800C3C3C300D1D1D100CFCF
      CF00CDCDCD00C6C6C60067676700C2C2C200C1C1C100B8B8B800A2A2A200B4B4
      B400E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10096969600AEAEAE00B8B8B800B8B8B80024242400373737003B3B3B004646
      46003F3F3F0049494900414141003D3D3D003C3C3C003333330000000000F29E
      1A00ED9C3600E99A3700E6984700E4985100E1964A00E0944300DE913900DB8C
      3C00D57E3500CB641E00B73D0A00726E6600B0ACA700BB480100CD6F0100D179
      0100D17D0200D17C0200CF790200CF750200CF720300CF6E0500CF6B0400CE68
      0300000000003838380037373700434343004A4A4A0042424200444444003F3F
      3F003C3C3C003434340026262600B8B8B800B8B8B800AEAEAE0096969600B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B7B7
      B700A3A3A300B9B9B900C2C2C200C3C3C300414141004A4A4A00525252005757
      57005B5B5B005C5C5C005E5E5E00606060005656560062626200646464006565
      65006666660068686800696969006A6A6A006B6B6B006C6C6C006C6C6C006D6D
      6D00636363006E6E6E006E6E6E00696969006363630091919100CFCFCF00CECE
      CE00CECECE00CECECE00D0D0D000AEAEAE0075757500CCCCCC00CBCBCB006E6E
      6E005E5E5E005E5E5E005C5C5C005858580051515100494949006C6C6C00B2B2
      B200C9C9C900C5C5C500BEBEBE00C3C3C300C2C2C200B9B9B900A3A3A300B5B5
      B500E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10097979700AFAFAF00B9B9B900B9B9B90028282800353535003C3C3C004040
      40004A4A4A00414141004141410041414100414141003737370000000000F498
      0100EF960100EA950200E6930300E4910200E08F0900DF8E1300DA860800D473
      0400CA5C0C00BE552D0099482600726E6600B0ACA700A5391500BB4A0700C560
      0300CC700200CE740200CD710200CD6E0200CC6B0200CC680200CC630200CB5F
      0200000000003636360042424200414141003F3F3F0041414100494949004343
      430040404000343434002A2A2A00B9B9B900B9B9B900AFAFAF0097979700B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E4E4E400B7B7
      B700A5A5A500BABABA00C3C3C300C4C4C400444444004D4D4D00545454005959
      59005D5D5D005F5F5F00606060004F4F4F005252520053535300666666006868
      68006A6A6A006B6B6B006C6C6C006D6D6D006E6E6E006E6E6E00707070005F5F
      5F006161610060606000666666007D7D7D006161610061616100B2B2B200C8C8
      C800C9C9C900C5C5C5007C7C7C005353530052525200A7A7A700C5C5C5009797
      97005A5A5A00656565006363630062626200606060005F5F5F00545454003D3D
      3D007B7B7B00C1C1C100B7B7B700C4C4C400C3C3C300BABABA00A5A5A500B4B4
      B400E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10098989800B0B0B000BABABA00BABABA0028282800353535003C3C3C004A4A
      4A00454545004D4D4D00444444004B4B4B004848480044444400000000000000
      000000000000000000000000000000000000000000000000000000000000F5ED
      EC00E8D7D200BE947700A86D3500B2773D00B2793F00BD926800DFCBBC00EFE6
      DF00000000000000000000000000000000000000000000000000000000000000
      000000000000444444004242420049494900484848004B4B4B004A4A4A003F3F
      3F00424242003838380027272700BABABA00BABABA00B0B0B00098989800B1B1
      B100E4E4E4000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E5E5E500B7B7
      B700A6A6A600BBBBBB00C5C5C500C5C5C500464646004E4E4E00565656005C5C
      5C005F5F5F006161610063636300585858004E4E4E005C5C5C00696969006B6B
      6B006C6C6C006D6D6D006E6E6E006F6F6F007171710072727200727272006868
      68005D5D5D006363630082828200C1C1C100B2B2B20099999900C1C1C100C2C2
      C200BABABA00707070006666660064646400545454007C7C7C00BFBFBF00B6B6
      B6005555550068686800666666006464640063636300616161005F5F5F004E4E
      4E003B3B3B0063636300AEAEAE00C5C5C500C5C5C500BBBBBB00A6A6A600B2B2
      B200E5E5E5000000000000000000000000000000000000000000E5E5E500B1B1
      B10099999900B1B1B100BBBBBB00BBBBBB0027272700313131003A3A3A004242
      4200444444004A4A4A004B4B4B00434343004A4A4A0045454500454545004040
      40003F3F3F003A3A3A00404040003E3E3E00424242003C3C3C0033333300674A
      3C0084573500B3773B00D0945400DA9F6300D99F6200CC925400926332006847
      26002E2E2E003C3C3C003D3D3D0039393900404040003A3A3A003B3B3B004242
      420045454500424242004A4A4A004D4D4D004E4E4E0046464600454545004141
      41003F3F3F003030300022222200BBBBBB00BBBBBB00B1B1B10099999900B2B2
      B200E5E5E5000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E6E6E600B8B8
      B800A7A7A700BDBDBD00C6C6C600C6C6C600474747004F4F4F00575757005D5D
      5D006060600062626200646464006666660067676700696969006B6B6B006C6C
      6C006E6E6E006F6F6F0070707000717171007272720073737300747474007575
      7500757575006F6F6F0083838300BABABA00BDBDBD00BBBBBB00BCBCBC00BABA
      BA00717171006969690072727200717171006F6F6F0060606000B5B5B500B7B7
      B700727272006363630067676700666666006464640062626200606060005D5D
      5D0051515100414141008B8B8B00C6C6C600C6C6C600BDBDBD00A7A7A700B4B4
      B400E6E6E6000000000000000000000000000000000000000000E6E6E600B3B3
      B3009A9A9A00B2B2B200BCBCBC00BCBCBC002727270039393900414141004C4C
      4C004D4D4D00515151004B4B4B00454545004B4B4B004C4C4C00414141004242
      4200474747004141410044444400474747004545450042424200363636008552
      2500A96B3100C6833C00CC7D2B00C66D0F00C66E1100CA7D2C00C6833C00A670
      37003B3B3B00494949004A4A4A00464646004242420049494900454545004848
      48004D4D4D004646460045454500434343004A4A4A004A4A4A00505050004747
      47003E3E3E003838380025252500BCBCBC00BCBCBC00B2B2B2009A9A9A00B3B3
      B300E6E6E6000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000E7E7E700BCBC
      BC00A9A9A900BEBEBE00C7C7C700C8C8C8004747470051515100595959005F5F
      5F00626262006464640066666600686868006A6A6A006C6C6C006D6D6D006E6E
      6E00707070007171710073737300747474007575750075757500777777007777
      770078787800727272006E6E6E0071717100AFAFAF00B7B7B700BABABA008383
      83006C6C6C00757575007575750074747400737373006363630096969600B2B2
      B2009090900056565600555555005A5A5A006262620064646400626262005656
      5600494949008D8D8D00A1A1A100C8C8C800C7C7C700BEBEBE00A9A9A900B8B8
      B800E7E7E7000000000000000000000000000000000000000000E7E7E700B6B6
      B6009C9C9C00B3B3B300BDBDBD00BDBDBD002A2A2A0038383800424242004B4B
      4B004F4F4F004F4F4F004949490049494900474747004B4B4B004F4F4F004A4A
      4A00464646004C4C4C00464646004F4F4F004D4D4D00505050003C3C3C00884B
      0D00AF651C00C9721800D16F0A00D97B1800D97A1600CE6D0900C9721800AF6D
      29003D3D3D0047474700454545004D4D4D004F4F4F00505050004D4D4D004F4F
      4F004B4B4B004E4E4E0047474700474747004C4C4C00494949004B4B4B004747
      4700424242003131310024242400BDBDBD00BDBDBD00B3B3B3009C9C9C00B6B6
      B600E7E7E7000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000EAEAEA00C1C1
      C100ADADAD00C1C1C100CBCBCB00C9C9C9004949490056565600656565006767
      67006464640066666600686868006A6A6A006B6B6B006D6D6D006F6F6F007171
      71007272720079797900828282007C7C7C007777770079797900797979007A7A
      7A0070707000808080007A7A7A0078787800B3B3B300B5B5B500A8A8A8006A6A
      6A0079797900797979007777770076767600717171006767670085858500ADAD
      AD00ACACAC00ACACAC00A5A5A5008B8B8B0062626200595959005A5A5A005252
      520091919100A3A3A3009A9A9A00C9C9C900CBCBCB00C1C1C100ADADAD00BDBD
      BD00EAEAEA000000000000000000000000000000000000000000EAEAEA00BCBC
      BC00A0A0A000B6B6B600C1C1C100BFBFBF002B2B2B0035353500454545004545
      45005252520051515100515151004F4F4F00535353004E4E4E00515151005151
      51004D4D4D004A4A4A005050500050505000545454004A4A4A00484848007853
      33009B5E2300CE6A0400E68E3100F5C08800F4BC8400E1892C00AD5D0A008956
      220044444400494949004E4E4E004D4D4D00515151004B4B4B004C4C4C004D4D
      4D004E4E4E00505050005252520053535300484848004A4A4A004C4C4C004141
      41003F3F3F00343434002F2F2F00BFBFBF00C1C1C100B6B6B600A0A0A000BCBC
      BC00EAEAEA000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000EFEFEF00C9C9
      C900AEAEAE00C4C4C400CFCFCF00CBCBCB0052525200515151004F4F4F006060
      600064646400676767006A6A6A006B6B6B006E6E6E006F6F6F00717171007272
      720075757500767676006C6C6C00787878007A7A7A007B7B7B007C7C7C007C7C
      7C006B6B6B00ACACAC00AFAFAF00AFAFAF00AFAFAF00B1B1B1007A7A7A007474
      74007C7C7C007B7B7B007A7A7A0076767600646464008E8E8E00A9A9A900A8A8
      A800A6A6A600A5A5A500A4A4A400A3A3A300A2A2A200747474005A5A5A009494
      94009D9D9D00A1A1A10075757500CBCBCB00CFCFCF00C4C4C400AFAFAF00C7C7
      C700EFEFEF000000000000000000000000000000000000000000EFEFEF00C7C7
      C700A1A1A100BABABA00C6C6C600C0C0C0003434340035353500414141004D4D
      4D00494949005050500054545400525252005353530056565600555555005151
      51004D4D4D004D4D4D005454540056565600494949004C4C4C004E4E4E006259
      530069523F00A1570E00E9943D00FCD1A300F9CC9D00BA7A3800704C2900604F
      3E004D4D4D005151510049494900545454004B4B4B00505050004C4C4C004A4A
      4A004B4B4B005151510054545400555555004A4A4A0051515100515151004A4A
      4A00424242003333330033333300C0C0C000C6C6C600BABABA00A1A1A100C7C7
      C700EFEFEF000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000F5F5F500D4D4
      D400B3B3B300C7C7C700D2D2D200CCCCCC0077777700424242004A4A4A004E4E
      4E0064646400686868006B6B6B006D6D6D006F6F6F0071717100737373007575
      7500767676006666660069696900696969007C7C7C007D7D7D007E7E7E007E7E
      7E006F6F6F0099999900ADADAD00AEAEAE00ABABAB00A6A6A600646464006E6E
      6E007E7E7E007D7D7D007C7C7C006F6F6F0089898900A5A5A500A4A4A400A3A3
      A300B1B1B100B9B9B900A9A9A9009E9E9E009D9D9D009C9C9C00959595009999
      99009B9B9B00656565006B6B6B00CCCCCC00D2D2D200C7C7C700B2B2B200D4D4
      D400F5F5F5000000000000000000000000000000000000000000F5F5F500D4D4
      D400A4A4A400BDBDBD00C9C9C900C1C1C100646464002E2E2E00343434003C3C
      3C004F4F4F0052525200565656005151510055555500505050004E4E4E005050
      5000565656004E4E4E005353530056565600545454004B4B4B00515151004B4B
      4A0053504E006B4E2F00B7753000E4AE7700C5986A00805F3C00524B44004E4C
      4B00565656004E4E4E00575757004A4A4A004A4A4A004F4F4F004A4A4A005353
      5300555555004B4B4B005656560054545400505050004A4A4A004B4B4B004545
      45003D3D3D002F2F2F0066666600C1C1C100C9C9C900BDBDBD00A4A4A400D4D4
      D400F5F5F5000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000FAFAFA00E3E3
      E300BDBDBD00D2D2D200D1D1D100CDCDCD00C5C5C50047474700434343005252
      520062626200676767006A6A6A006D6D6D006E6E6E0071717100737373007575
      7500767676006C6C6C00646464006F6F6F007C7C7C007D7D7D007E7E7E007F7F
      7F007A7A7A007373730073737300A8A8A800A8A8A80091919100656565007474
      74007E7E7E007D7D7D007979790071717100A0A0A0009F9F9F009E9E9E00AEAE
      AE00C9C9C900C9C9C900C8C8C8009E9E9E009797970095959500969696008D8D
      8D005555550047474700C5C5C500CDCDCD00D1D1D100D2D2D200BBBBBB00E3E3
      E300FAFAFA000000000000000000000000000000000000000000FAFAFA00E3E3
      E300B0B0B000CACACA00C8C8C800C2C2C200B7B7B7002D2D2D00303030003D3D
      3D003E3E3E00434343004A4A4A00484848004B4B4B004D4D4D00505050004A4A
      4A0049494900515151004F4F4F004C4C4C004C4C4C004A4A4A004B4B4B004C4C
      4C004E4E4E00494949004B4B4B0047474700505050004E4E4E00515151004B4B
      4B004C4C4C004E4E4E0048484800515151004949490050505000505050004F4F
      4F00505050004B4B4B0053535300505050004F4F4F004C4C4C00444444003939
      39002E2E2E0029292900B7B7B700C2C2C200C8C8C800CACACA00AEAEAE00E3E3
      E300FAFAFA000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000FDFDFD00F1F1
      F100CBCBCB00CDCDCD00D1D1D100D4D4D400CECECE00A3A3A300505050005858
      58005E5E5E0063636300676767006A6A6A006C6C6C006F6F6F00707070007272
      7200747474007575750077777700797979007A7A7A007B7B7B007C7C7C007B7B
      7B00737373007777770081818100A0A0A000A0A0A00086868600717171007070
      70006F6F6F006D6D6D006C6C6C00838383009B9B9B009999990099999900ACAC
      AC00C7C7C70084848400C5C5C50098989800909090008E8E8E008F8F8F006161
      61004B4B4B00A3A3A300CECECE00D4D4D400D1D1D100CDCDCD00CCCCCC00F1F1
      F100FDFDFD000000000000000000000000000000000000000000FDFDFD00F1F1
      F100C2C2C200C3C3C300C8C8C800CBCBCB00C2C2C2008E8E8E002B2B2B002F2F
      2F003B3B3B003F3F3F0047474700494949004242420045454500414141004747
      470041414100444444004B4B4B004040400047474700464646004A4A4A004949
      4900424242004646460047474700424242004646460041414100424242004949
      4900434343004B4B4B0044444400444444004B4B4B0047474700414141004A4A
      4A004B4B4B0048484800414141003E3E3E0045454500444444003A3A3A003030
      3000262626008E8E8E00C2C2C200CBCBCB00C8C8C800C3C3C300C2C2C200F1F1
      F100FDFDFD000000000000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000000000000FAFA
      FA00E4E4E400CCCCCC00D7D7D700DADADA00D1D1D100CFCFCF00B2B2B2005959
      5900595959005E5E5E006262620065656500686868006B6B6B006D6D6D006F6F
      6F007171710073737300747474007676760077777700797979007A7A7A007272
      7200858585009C9C9C009C9C9C009C9C9C009C9C9C0096969600929292009191
      9100909090008F8F8F008E8E8E00939393009595950095959500939393008D8D
      8D00B0B0B000BBBBBB00A7A7A700868686008A8A8A0088888800868686006666
      6600AAAAAA00CFCFCF00D1D1D100DADADA00D7D7D700CACACA00E5E5E500F9F9
      F90000000000000000000000000000000000000000000000000000000000FAFA
      FA00E3E3E300BEBEBE00CECECE00D2D2D200C6C6C600C3C3C3009D9D9D003535
      35002C2C2C00353535003C3C3C003D3D3D003B3B3B003C3C3C003D3D3D003737
      37004040400037373700393939004141410039393900404040003D3D3D003C3C
      3C003B3B3B003B3B3B00353535003B3B3B00383838003F3F3F003C3C3C003F3F
      3F003C3C3C0036363600404040003636360040404000383838003A3A3A003F3F
      3F003C3C3C003E3E3E003F3F3F003939390036363600323232002D2D2D003030
      30009D9D9D00C3C3C300C6C6C600D2D2D200CECECE00BDBDBD00E3E3E300F9F9
      F900000000000000000000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000000000000FDFD
      FD00F6F6F600D9D9D900D4D4D400DCDCDC00DCDCDC00D3D3D300D1D1D100CCCC
      CC0085858500666666005C5C5C00636363006A6A6A0069696900676767006969
      69006B6B6B006D6D6D006F6F6F00707070007272720074747400757575007373
      730082828200979797009D9D9D009B9B9B00999999008F8F8F00898989008989
      890088888800898989008F8F8F0093939300919191008E8E8E008D8D8D008B8B
      8B0085858500828282008282820085858500828282007B7B7B0083838300C9C9
      C900D1D1D100D3D3D300DCDCDC00DCDCDC00D4D4D400DBDBDB00F6F6F600FDFD
      FD0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F6F6F600D2D2D200CACACA00D4D4D400D4D4D400C7C7C700C4C4C400BDBD
      BD00696969003A3A3A0026262600282828002C2C2C0029292900292929002D2D
      2D002929290029292900292929002E2E2E002B2B2B00303030002F2F2F002A2A
      2A002E2E2E0027272700292929002D2D2D002D2D2D002A2A2A002C2C2C002D2D
      2D002E2E2E002D2D2D002C2C2C002A2A2A0027272700313131002D2D2D002929
      29002B2B2B002B2B2B002B2B2B002828280027272700414141006E6E6E00BDBD
      BD00C4C4C400C7C7C700D4D4D400D4D4D400CACACA00D1D1D100F6F6F600FDFD
      FD00000000000000000000000000000000000000000000000000000000000000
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
      0000FCFCFC00F4F4F400DBDBDB00D9D9D900E1E1E100E1E1E100D9D9D900D3D3
      D300D3D3D300D4D4D400D4D4D400D5D5D500D5D5D500D6D6D600D7D7D700D7D7
      D700D8D8D800D8D8D800D9D9D900D9D9D900DADADA00DADADA00DADADA00DBDB
      DB00DBDBDB00DCDCDC00DCDCDC00DCDCDC00DCDCDC00DCDCDC00DBDBDB00DBDB
      DB00DADADA00DADADA00DADADA00D9D9D900D9D9D900D8D8D800D8D8D800D7D7
      D700D7D7D700D6D6D600D5D5D500D5D5D500D4D4D400D4D4D400D3D3D300D3D3
      D300D9D9D900E1E1E100E1E1E100D9D9D900DCDCDC00F4F4F400FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F3F3F300D1D1D100CFCFCF00D9D9D900D9D9D900CECECE00C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500CECECE00D9D9D900D9D9D900CFCFCF00D1D1D100F3F3F300FCFCFC000000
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
      000000000000FDFDFD00F5F5F500E2E2E200E0E0E000DFDFDF00E9E9E900E7E7
      E700E2E2E200DCDCDC00D8D8D800D6D6D600D6D6D600D7D7D700D8D8D800D8D8
      D800D9D9D900D9D9D900DADADA00DADADA00DBDBDB00DBDBDB00DBDBDB00DCDC
      DC00DCDCDC00DDDDDD00DDDDDD00DDDDDD00DDDDDD00DDDDDD00DCDCDC00DCDC
      DC00DBDBDB00DBDBDB00DBDBDB00DADADA00DADADA00D9D9D900D9D9D900D8D8
      D800D8D8D800D7D7D700D6D6D600D6D6D600D8D8D800DCDCDC00E2E2E200E7E7
      E700E9E9E900DFDFDF00E0E0E000E2E2E200F5F5F500FDFDFD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFDFD00F4F4F400D9D9D900D4D4D400D6D6D600E3E3E300E0E0
      E000D9D9D900D0D0D000CACACA00C7C7C700C6C6C600C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C7C7C700CACACA00D0D0D000D9D9D900E0E0
      E000E3E3E300D6D6D600D4D4D400D9D9D900F4F4F400FDFDFD00000000000000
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
      00000000000000000000FEFEFE00FAFAFA00E9E9E900E6E6E600E3E3E300E3E3
      E300ECECEC00EDEDED00EDEDED00EDEDED00EDEDED00EEEEEE00EEEEEE00EEEE
      EE00EEEEEE00EEEEEE00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00F0F0
      F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0
      F000EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EEEEEE00EEEEEE00EEEE
      EE00EEEEEE00EEEEEE00EDEDED00EDEDED00EDEDED00EDEDED00ECECEC00E3E3
      E300E4E4E400E6E6E600EAEAEA00FAFAFA00FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFEFE00FAFAFA00E7E7E700DBDBDB00D9D9D900D9D9
      D900E5E5E500E7E7E700E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E7E7E700E5E5E500D9D9
      D900D9D9D900DBDBDB00E7E7E700FAFAFA00FEFEFE0000000000000000000000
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
      000000000000000000000000000000000000FDFDFD00F9F9F900EFEFEF00EBEB
      EB00ECECEC00ECECEC00EBEBEB00EAEAEA00EBEBEB00EBEBEB00EBEBEB00EBEB
      EB00EBEBEB00ECECEC00ECECEC00EDEDED00EDEDED00EDEDED00EDEDED00EDED
      ED00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EDED
      ED00EDEDED00EDEDED00EDEDED00EDEDED00ECECEC00ECECEC00EBEBEB00EBEB
      EB00EBEBEB00EBEBEB00EBEBEB00EBEBEB00EBEBEB00ECECEC00EBEBEB00EAEA
      EA00EEEEEE00F9F9F900FDFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00F9F9F900ECECEC00E5E5
      E500E2E2E200E2E2E200E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1
      E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1
      E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1
      E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1
      E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E2E2E200E2E2E200E5E5
      E500ECECEC00F9F9F900FDFDFD00000000000000000000000000000000000000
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
      0000000000000000000000000000FEFEFE00FCFCFC00F8F8F800F2F2F200ECEC
      EC00E9E9E900E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E9E9E900ECEC
      EC00F2F2F200F8F8F800FCFCFC00FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FDFDFD00FAFAFA00F2F2F200E7E7E700DCDC
      DC00D6D6D600D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2
      D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2
      D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2
      D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2
      D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D2D2D200D6D6D600DCDC
      DC00E7E7E700F2F2F200FAFAFA00FDFDFD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FCFCFC00F8F8F800F2F2F200ECEC
      EC00E9E9E900E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E9E9E900ECEC
      EC00F2F2F200F8F8F800FCFCFC00FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FCFCFC00F8F8F800F2F2F200ECEC
      EC00E9E9E900E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E9E9E900ECEC
      EC00F2F2F200F8F8F800FCFCFC00FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F8F8F800EDEDED00DFDFDF00D0D0D000C3C3
      C300BCBCBC00B8B8B800B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B8B8B800BCBCBC00C3C3
      C300D0D0D000DFDFDF00EDEDED00F8F8F800FDFDFD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FCFCFC00F2F2F200DDDDDD00C4C4C400ABABAB009898
      98008D8D8D008989890087878700878787008787870087878700878787008787
      8700878787008787870087878700878787008787870087878700878787008787
      8700878787008787870087878700878787008787870087878700878787008787
      8700878787008787870087878700878787008787870087878700878787008787
      87008787870087878700878787008787870087878700898989008D8D8D009898
      9800ABABAB00C4C4C400DDDDDD00F2F2F200FCFCFC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F8F8F800EDEDED00DFDFDF00D0D0D000C3C3
      C300BCBCBC00B8B8B800B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B8B8B800BCBCBC00C3C3
      C300D0D0D000DFDFDF00EDEDED00F8F8F800FDFDFD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F8F8F800EDEDED00DFDFDF00D0D0D000C3C3
      C300BCBCBC00B8B8B800B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7
      B700B7B7B700B7B7B700B7B7B700B7B7B700B7B7B700B8B8B800BCBCBC00C3C3
      C300D0D0D000DFDFDF00EDEDED00F8F8F800FDFDFD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FCFCFC00F3F3F300E2E2E200CACACA00AEAEAE00959595008181
      8100767676007171710070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700071717100767676008181
      810095959500AEAEAE00CACACA00E2E2E200F3F3F300FCFCFC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F8F8F800E8E8E800CACACA00A2A2A2007B7B7B005F5F5F004D4D
      4D00444444004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000444444004D4D
      4D005F5F5F007B7B7B00A2A2A200CACACA00E8E8E800F8F8F800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FCFCFC00F3F3F300E2E2E200CACACA00AEAEAE00959595008181
      8100767676007171710070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700071717100767676008181
      810095959500AEAEAE00CACACA00E2E2E200F3F3F300FCFCFC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FCFCFC00F3F3F300E2E2E200CACACA00AEAEAE00959595008181
      8100767676007171710070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700070707000707070007070
      7000707070007070700070707000707070007070700071717100767676008181
      810095959500AEAEAE00CACACA00E2E2E200F3F3F300FCFCFC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F2F2F200DBDBDB00B9B9B90093939300727272005B5B5B004B4B
      4B00444444004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000444444004B4B
      4B005B5B5B007272720093939300B9B9B900DBDBDB00F2F2F200FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FAFAFA00E5E5E500BCBCBC008A8A8A005D5D5D0041414100343434002E2E
      2E002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B
      2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B
      2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B
      2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B
      2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002B2B2B002E2E
      2E0034343400414141005D5D5D008A8A8A00BCBCBC00E5E5E500FAFAFA000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F2F2F200DBDBDB00B9B9B90093939300727272005B5B5B004B4B
      4B00444444004040400040404000404040004040400040404000404040004040
      400040404000404040004040400040404000404040004040400040404000383A
      4000272F4100152140001521400017223F00282F400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000444444004B4B
      4B005B5B5B007272720093939300B9B9B900DBDBDB00F2F2F200FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F2F2F200DBDBDB00B9B9B90093939300727272005B5B5B004B4B
      4B00444444004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000404040004040
      4000404040004040400040404000404040004040400040404000444444004B4B
      4B005B5B5B007272720093939300B9B9B900DBDBDB00F2F2F200FCFCFC000000
      000000000000000000000000000000000000000000000000000000000000FDFD
      FD00F4F4F400DCDCDC00B3B3B300868686005F5F5F004E4E4E00676767009393
      9300A9A9A900ABABAB00AEAEAE00AFAFAF00B1B1B100B3B3B300B5B5B500B6B6
      B600B9B9B900B9B9B900BBBBBB00BDBDBD00BEBEBE00BEBEBE00BEBEBE00C0C0
      C000C0C0C000C0C0C000C1C1C100C1C1C100C1C1C100C0C0C000C0C0C000C0C0
      C000BEBEBE00BEBEBE00BEBEBE00BDBDBD00BBBBBB00B9B9B900B9B9B900B6B6
      B600B5B5B500B3B3B300B1B1B100AFAFAF00AEAEAE00ABABAB00A9A9A9009393
      9300676767004E4E4E005F5F5F0086868600B3B3B300DCDCDC00F4F4F400FDFD
      FD0000000000000000000000000000000000000000000000000000000000FCFC
      FC00EAEAEA00BEBEBE00828282005050500036363600313131003D3D3D004848
      48004F4F4F004F4F4F0051515100515151005252520053535300545454005454
      5400565656005656560057575700585858005858580058585800585858005959
      590059595900595959005A5A5A005A5A5A005A5A5A0059595900595959005959
      5900585858005858580058585800585858005757570056565600565656005454
      540054545400535353005252520051515100515151004F4F4F004F4F4F004848
      48003D3D3D0031313100363636005050500082828200BEBEBE00EAEAEA00FCFC
      FC0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F4F4F400DCDCDC00B3B3B300868686005F5F5F003F484F00335B7C00317C
      C1003290D700114896000A2B620040A9E1003DA8E50000266A00257FC800145F
      A7002E8BCE0033A7E0003CA9E100298CCC003CABE20039A3DF0040B2E6002469
      98002D7EB0003EAEE4003DACE4003CA9E1001E588500328EC30037A1DC0044BA
      EB003BA7E10038A3DE003BA9DF002E90D4004AC0E90042B2E8003CA8E3003AA4
      E0003DA7E4003397DA003294D900389DDF00389FE1003596DB003291D900307B
      C0002E527400424B51005F5F5F0086868600B3B3B300DCDCDC00F4F4F400FDFD
      FD0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F4F4F400DCDCDC00B3B3B300868686005F5F5F0044444400404040004747
      47004B4B4B004C4C4C004D4D4D004E4E4E004E4E4E004F4F4F00505050005151
      5100525252005252520053535300545454005454540054545400545454005555
      5500555555005555550056565600565656005656560055555500555555005555
      5500545454005454540054545400545454005353530052525200525252005151
      5100505050004F4F4F004E4E4E004E4E4E004D4D4D004C4C4C004B4B4B004747
      470040404000444444005F5F5F0086868600B3B3B300DCDCDC00F4F4F400FDFD
      FD0000000000000000000000000000000000000000000000000000000000F8F8
      F800E3E3E300BABABA0086868600595959006F6F6F00A1A1A100A4A4A400A7A7
      A700A9A9A900ABABAB00ACACAC00AFAFAF00B1B1B100B3B3B300B4B4B400B5B5
      B500B6B6B600B9B9B900BABABA00BABABA00BCBCBC00BDBDBD00BFBFBF00BFBF
      BF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000BFBF
      BF00BFBFBF00BDBDBD00BCBCBC00BABABA00BABABA00B9B9B900B6B6B600B5B5
      B500B4B4B400B3B3B300B1B1B100AFAFAF00ACACAC00ABABAB00A9A9A900A7A7
      A700A4A4A400A1A1A1006F6F6F005959590086868600BABABA00E3E3E300F8F8
      F80000000000000000000000000000000000000000000000000000000000F2F2
      F200CBCBCB008B8B8B0051515100333333003D3D3D004B4B4B004B4B4B004D4D
      4D004E4E4E004F4F4F004F4F4F00505050005151510052525200535353005353
      5300545454005555550056565600565656005656560057575700585858005858
      5800585858005858580058585800585858005858580058585800585858005858
      5800585858005757570056565600565656005656560055555500545454005353
      5300535353005252520051515100505050004F4F4F004F4F4F004E4E4E004D4D
      4D004B4B4B004B4B4B003D3D3D0033333300515151008B8B8B00CBCBCB00F2F2
      F20000000000000000000000000000000000000000000000000000000000F8F8
      F800E3E3E300BABABA008686860055575900336185002E86D1003493DF003493
      DC00318DD6000E408D000B2E6E00399EDD003DA6E600022E7C002987D2001355
      9E00328FD0002E94D2003DAAE4002580C4003CAAE40039A2DF002F84B6001D54
      82003BA7DF003DACE2003DABE30024689800256B9C003CAAE30037A0DC0042B5
      E90037A0DE0038A1DF00379EDC002B86CF004EC3F00042B1E9003CA6E30039A1
      E0003DA6E6003499DC003291D600369ADD003598DB003494DB00318ED7003390
      D9002777C80040A7ED00356387005558590086868600BABABA00E3E3E300F8F8
      F80000000000000000000000000000000000000000000000000000000000F8F8
      F800E3E3E300BABABA0086868600565656004242420048484800484848004949
      49004A4A4A004B4B4B004C4C4C004D4D4D004E4E4E004E4E4E004F4F4F004F4F
      4F00505050005151510052525200525252005252520053535300545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005353530052525200525252005252520051515100505050004F4F
      4F004F4F4F004E4E4E004E4E4E004D4D4D004C4C4C004B4B4B004A4A4A004949
      49004848480048484800424242005656560086868600BABABA00E3E3E300F8F8
      F800000000000000000000000000000000000000000000000000FDFDFD00EEEE
      EE00CCCCCC00959595006262620086868600A0A0A000A2A2A200A4A4A400A8A8
      A800BEBEBE00CCCCCC00D4D4D400D8D8D800DADADA00DDDDDD00DEDEDE00E0E0
      E000E2E2E200E3E3E300E5E5E500E7E7E700ECECEC00FBFBFB00F3F3F300EAEA
      EA00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00EAEA
      EA00EAEAEA00EAEAEA00E8E8E800E7E7E700E5E5E500E3E3E300E2E2E200E0E0
      E000DEDEDE00DDDDDD00DADADA00D8D8D800D4D4D400CCCCCC00BEBEBE00A8A8
      A800A4A4A400A2A2A200A0A0A000868686006262620095959500CBCBCB00EEEE
      EE00FDFDFD000000000000000000000000000000000000000000FCFCFC00DFDF
      DF00A5A5A5005F5F5F003939390042424200494949004A4A4A004B4B4B004D4D
      4D00575757005C5C5C0061616100626262006363630065656500656565006666
      6600676767006767670068686800696969006A6A6A006B6B6B006B6B6B006A6A
      6A00696969006969690068686800686868006868680069696900696969006A6A
      6A006B6B6B006B6B6B006A6A6A00696969006868680067676700676767006666
      660065656500656565006363630062626200616161005C5C5C00575757004D4D
      4D004B4B4B004A4A4A004949490042424200393939005F5F5F00A3A3A300DFDF
      DF00FCFCFC000000000000000000000000000000000000000000FDFDFD00EEEE
      EE00CCCCCC0095959500595E63003070AB00328BDA002F86D400338EDA003592
      DB00379EDC001964A400135796004AB8E9004ABCEB001764A5003CABE0003098
      C8003DA6DF003EAFE0004ABCEC00349DD8004CBEED0046B7EA00245B840042A5
      D3004EBFEE004EBEEE003A92C1002969940049B9EC0049BBEC0043B4E90055C7
      F20045B8EA0046B5EA004BBAEB00319EDE0060D3F2004AB4DF0044AEDE003896
      C7004DC0ED0044B3E70041AEE50045B4E70043B1E50042AEE5003AA2DE003590
      DA002979CA0040A3EC003289DA003476B200595E630095959500CBCBCB00EEEE
      EE00FDFDFD000000000000000000000000000000000000000000FDFDFD00EEEE
      EE00CCCCCC00959595005C5C5C00434343004545450046464600474747004949
      490052525200575757005C5C5C005D5D5D005E5E5E005F5F5F00606060006161
      6100616161006262620063636300636363006464640065656500656565006565
      6500666666006666660066666600666666006666660066666600666666006565
      6500656565006565650064646400636363006363630062626200616161006161
      6100606060005F5F5F005E5E5E005D5D5D005C5C5C0057575700525252004949
      4900474747004646460045454500434343005C5C5C0095959500CBCBCB00EEEE
      EE00FDFDFD000000000000000000000000000000000000000000F9F9F900E1E1
      E100B1B1B10075757500858585009D9D9D009F9F9F00ADADAD00C4C4C400CECE
      CE00D0D0D000D3D3D300D6D6D600D7D7D700DADADA00DCDCDC00DDDDDD00E0E0
      E000E2E2E200E4E4E400E5E5E500E7E7E700CDD5CF001C4629007D8C8000E8E8
      E800ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00ECECEC00EAEA
      EA00EAEAEA00E9E9E900E7E7E700E7E7E700E5E5E500E4E4E400E2E2E200E0E0
      E000DDDDDD00DCDCDC00DADADA00D7D7D700D6D6D600D3D3D300D0D0D000CECE
      CE00C4C4C400ADADAD009F9F9F009D9D9D008585850074747400B0B0B000E0E0
      E000F9F9F9000000000000000000000000000000000000000000F3F3F300C7C7
      C7007F7F7F00434343004040400047474700484848004D4D4D00585858005C5C
      5C005D5D5D005F5F5F0060606000606060006262620062626200636363006565
      6500656565006666660067676700666666006565650064646400646464006262
      6200626262006161610060606000606060006060600061616100626262006262
      6200646464006464640065656500666666006767670066666600656565006565
      650063636300626262006262620060606000606060005F5F5F005D5D5D005C5C
      5C00585858004D4D4D00484848004747470040404000424242007E7E7E00C5C5
      C500F3F3F3000000000000000000000000000000000000000000F9F9F900E1E1
      E100B1B1B100717274003172AC002F88D800308BD8002F8AD30040B1E50040AF
      E4003AA5DE0018619E002889C20048B9EA0045B5E700105D9900339BD6003195
      CE00379EDB0043BBEB0048BCEC0037A2DC0049BBED003895C60028648E004ABD
      EC004ABDED0047B7E8001B4A75003D9CCB0047B8EB0049BDED0041B2E80054C7
      F10043B7E90042B2E80047B8EB002F9CDC00449BBE001E4F78001C4C7600225C
      89001E4E76002C77A500379AD00045B4E70041B1E50041B0E60041B0E6003EAB
      E3003092D6003FA6E800348FDC003189D9003478B20070717300B0B0B000E0E0
      E000F9F9F9000000000000000000000000000000000000000000F9F9F900E1E1
      E100B1B1B100737373004343430044444400454545004A4A4A00535353005757
      5700585858005A5A5A005B5B5B005B5B5B005D5D5D005D5D5D005E5E5E005F5F
      5F00606060006161610061616100626262006262620063636300636363006363
      6300646464006464640064646400646464006464640064646400646464006363
      6300636363006363630062626200626262006161610061616100606060005F5F
      5F005E5E5E005D5D5D005D5D5D005B5B5B005B5B5B005A5A5A00585858005757
      5700535353004A4A4A0045454500444444004343430072727200B0B0B000E0E0
      E000F9F9F9000000000000000000000000000000000000000000F4F4F400D2D2
      D20098989800757575009A9A9A009C9C9C00B1B1B100C8C8C800C9C9C900CDCD
      CD00CECECE00D1D1D100D2D2D200D5D5D500D8D8D800D9D9D900DCDCDC00DEDE
      DE00DFDFDF00E1E1E100E2E2E200E8E8E8001E4E2D0021573300F6F6F600E9E9
      E900E9E9E900E9E9E900E9E9E900E9E9E900E9E9E900E9E9E900E9E9E900E9E9
      E900E7E7E700E6E6E600E6E6E600E4E4E400E2E2E200E1E1E100DFDFDF00DEDE
      DE00DCDCDC00D9D9D900D8D8D800D5D5D500D2D2D200D1D1D100CECECE00CDCD
      CD00C9C9C900C8C8C800B1B1B1009C9C9C009A9A9A007575750097979700D1D1
      D100F3F3F3000000000000000000000000000000000000000000EAEAEA00AFAF
      AF00626262003E3E3E0045454500464646004E4E4E0059595900595959005B5B
      5B005C5C5C005D5D5D005D5D5D005F5F5F006060600060606000626262006262
      62006262620062626200616161005F5F5F005D5D5D005B5B5B00595959005656
      5600545454005252520051515100515151005151510052525200545454005656
      5600595959005B5B5B005D5D5D005F5F5F006161610062626200626262006262
      62006262620060606000606060005F5F5F005D5D5D005D5D5D005C5C5C005B5B
      5B0059595900595959004E4E4E0046464600454545003E3E3E0061616100ADAD
      AD00E8E8E8000000000000000000000000000000000000000000F4F4F400D2D2
      D200989898003A6489002F82D7002F85D800369BDF0039A4DF003DABE20042B3
      E800389DDB00135093002C92CB0049BAEC0044B5E9000E579300319AD6002384
      C5003295D70041BBEF0048BAEC0037A1DC0047B9EC00236290003C98C40046B8
      EB0049BCED003386B4002B73A10049BDED0047B7EB0048BBED0041B0E70051C6
      F1003FB1E80043B3E80040A9D800206397002F7299003FA2D200235C870044B5
      E80046B1E0002C79AA00194A78001F5581002E7EAF003CA5DC003CA9E2003CAA
      E3003397D9004AC3EE00389CE0003087DB003289DD003A64880097979700D1D1
      D100F3F3F3000000000000000000000000000000000000000000F4F4F400D2D2
      D200989898004B4B4B0042424200424242004B4B4B0054545400545454005656
      56005757570058585800585858005A5A5A005B5B5B005B5B5B005D5D5D005D5D
      5D005E5E5E005F5F5F005F5F5F00606060006161610061616100616161006262
      6200626262006262620062626200626262006262620062626200626262006262
      6200616161006161610061616100606060005F5F5F005F5F5F005E5E5E005D5D
      5D005D5D5D005B5B5B005B5B5B005A5A5A005858580058585800575757005656
      560054545400545454004B4B4B0042424200424242004B4B4B0097979700D1D1
      D100F3F3F3000000000000000000000000000000000000000000EEEEEE00C6C6
      C600838383009696960099999900AAAAAA00C3C3C300C5C5C500C8C8C800CACA
      CA00CCCCCC00CECECE00D0D0D000D2D2D200D4D4D400D6D6D600D9D9D900D9D9
      D900DCDCDC00DEDEDE00DFDFDF00BEC2BF0020522F00245E370051785E00E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6
      E600E4E4E400E4E4E400E2E2E200E1E1E100DFDFDF00DEDEDE00DCDCDC00DFDF
      DF00EBEBEB00E5E5E500F6F6F600E3E3E300F5F5F500F5F5F500DFDFDF00D0D0
      D000C8C8C800C5C5C500C3C3C300AAAAAA00999999009696960082828200C5C5
      C500EEEEEE000000000000000000000000000000000000000000DFDFDF009C9C
      9C004C4C4C0042424200444444004A4A4A005656560057575700585858005959
      59005A5A5A005B5B5B005C5C5C005D5D5D005D5D5D005F5F5F005F5F5F005E5E
      5E005D5D5D005B5B5B005757570054545400515151004D4D4D00494949004646
      460043434300414141003F3F3F003F3F3F003F3F3F0041414100434343004646
      4600494949004D4D4D005151510054545400575757005B5B5B005D5D5D005E5E
      5E005F5F5F005F5F5F005D5D5D005D5D5D005C5C5C005B5B5B005A5A5A005959
      59005858580057575700565656004A4A4A0044444400424242004B4B4B009B9B
      9B00DFDFDF000000000000000000000000000000000000000000EEEEEE00C6C6
      C600737B81003081D0003082D3003592DC003AA6E100379FDB0040AFE6003FAE
      E400379CD9000E438500288CC50046B6E90045B4E700115B93003198D4001D6A
      AA003494D60042BBE90048B8EB0038A1DC0047B3E400194470004EBDED004BBE
      ED0049BBEC001E507B0040A4D60049BAEC0047B8EB0046B8EB0040ACE50050C3
      F00045B5E900368FC100173E6900246FA50056CAF0003FA2D300245D870046B7
      E9004DC1EF0040B0E7003BA6E0003897CB00276B9B0018436F00225E8D003088
      BE003395D80048BBEC003CA7E3003591DD003187D9003081D100737A8100C5C5
      C500EEEEEE000000000000000000000000000000000000000000EEEEEE00C6C6
      C6007B7B7B00404040003F3F3F00464646005050500051515100525252005353
      5300535353005454540055555500565656005757570058585800595959005959
      59005A5A5A005B5B5B005B5B5B005C5C5C005D5D5D005D5D5D005D5D5D005E5E
      5E005E5E5E00656565006D6D6D006D6D6D00696969005E5E5E005E5E5E005E5E
      5E005D5D5D005D5D5D005D5D5D005C5C5C005B5B5B005B5B5B005A5A5A005959
      5900595959005858580057575700565656005555550054545400535353005353
      5300525252005151510050505000464646003F3F3F00404040007A7A7A00C5C5
      C500EEEEEE000000000000000000000000000000000000000000EAEAEA00BCBC
      BC007D7D7D0098989800A6A6A600B9B9B900C3C3C300C4C4C400C7C7C700C9C9
      C900CBCBCB00CECECE00CFCFCF00D2D2D200D3D3D300D6D6D600D7D7D700D8D8
      D800DBDBDB00DDDDDD00DEDEDE00DADBDB001F502F0026643B0057846700E6E7
      E700E3E4E400E4E5E500E4E4E400E4E4E400E4E4E400E4E4E400E3E3E300E3E3
      E300E3E3E300E3E3E300E1E1E100E0E0E000DEDEDE00DDDDDD00DBDBDB00B5B7
      B4006C7A6E00859187001A3A2100859589001C3F250019392100808A8200B8B9
      B800C7C7C700C4C4C400C3C3C300B9B9B900A6A6A6009898980080808000BCBC
      BC00EAEAEA000000000000000000000000000000000000000000D7D7D7008E8E
      8E00404040004242420049494900515151005454540055555500575757005757
      570058585800595959005A5A5A005B5B5B005C5C5C005C5C5C005A5A5A005858
      580055555500505050004A4A4A0045454500404040003A3A3A00393939004646
      4600575757005757570069696900696969006969690057575700575757004646
      4600393939003A3A3A0040404000454545004A4A4A0050505000555555005858
      58005A5A5A005C5C5C005C5C5C005B5B5B005A5A5A0059595900585858005757
      5700575757005555550054545400515151004949490042424200404040008E8E
      8E00D7D7D7000000000000000000000000000000000000000000EAEAEA00BCBC
      BC00486A85003086D2003592DB00369ADB003CAAE30037A1DC0040B0E50041B3
      E7003394D600104888002589BC0043B4E60047B9EA00136199002E98D2001D67
      A4002E8AD2003EBBEB0048BAEB0035A1DA003892BF00246492004ABDED0048BB
      EB003D9FCE002259840045B4E80047B9EA0046B6E90045B6E9003BA6E1004CBF
      EE002C7BAC0019446F003692C400309AD90054C4EF003C9BCB00245D870042B2
      E5004BC1EE0042B0E6003AA4DE0042B2E7003DA9E2003FACE300338ABD001F59
      8700246DA30045B7EB0039A3DE003AA2E2003695E1002E83CF00456C8C00BCBC
      BC00EAEAEA000000000000000000000000000000000000000000EAEAEA00BCBC
      BC00595959003D3D3D00434343004B4B4B004E4E4E004F4F4F00505050005151
      5100525252005353530053535300545454005555550056565600575757005757
      570058585800595959005A5A5A005A5A5A005B5B5B005B5B5B005F5F5F007A7A
      7A00959595009B9B9B00A1A1A10095959500A1A1A1009B9B9B00858585006666
      66005B5B5B005B5B5B005B5B5B005A5A5A005A5A5A0059595900585858005757
      5700575757005656560055555500545454005353530053535300525252005151
      5100505050004F4F4F004E4E4E004B4B4B00434343003D3D3D0056565600BCBC
      BC00EAEAEA000000000000000000000000000000000000000000E7E7E700B7B7
      B7008888880096969600ADADAD00C0C0C000C2C2C200C3C3C300C7C7C700C8C8
      C800CACACA00CCCCCC00CECECE00D1D1D100D2D2D200D5D5D500D6D6D600D8D8
      D800DADADA00DADADA00DCDCDC00DDDDDD005678610027693E00296D4200CEDC
      D600E1E4E400E1E2E200E2E3E300E3E3E300E2E2E200E2E2E200E2E2E200E0E0
      E000E0E0E000E0E0E000DFDFDF00DDDDDD00DCDCDC00DADADA00DADADA00B0B4
      B0003C4F3C007C887D0019371D007B8A7D001B3B1F0018361C0075807500A3A6
      A200C7C7C700C3C3C300C2C2C200C0C0C000ADADAD009696960088888800B7B7
      B700E7E7E7000000000000000000000000000000000000000000D1D1D1008787
      87003F3F3F00404040004A4A4A00525252005353530054545400555555005656
      5600575757005757570058585800595959005959590057575700545454004E4E
      4E0048484800414141003A3A3A003C3C3C0055555500737373008F8F8F009393
      9300939393009393930093939300939393009393930093939300939393009393
      93008F8F8F0073737300555555003C3C3C003A3A3A0041414100484848004E4E
      4E00545454005757570059595900595959005858580057575700575757005656
      5600555555005454540053535300525252004A4A4A00404040003F3F3F008787
      8700D1D1D1000000000000000000000000000000000000000000E7E7E700B7B7
      B7003271AB003083D2003595DC00399EDD003CA8E2003AA1DD0041AFE5003DAA
      E20039A1DC0013549300237DBC0041AEE40042B1E600136199002B89CC002284
      BF002376C9004CD3F50046B6E90035A0DA002A729E003181B10049BCEC0045B6
      E9002D7AA9002D7AA70043B3E80047B7EA0044B4E80042B2E80038A3DE002E77
      A4001A4C79003BA0D40041AFE600349BDA004EC2ED003997CA00225A860040AC
      E3004CC1EE002C7CAD003089C00042AFE60040AEE4003EABE2003CA8E1003698
      CF001744730046B7E9003EABE3003BA2E000389BE1002E7FCE003575AF00B7B7
      B700E7E7E7000000000000000000000000000000000000000000E7E7E700B7B7
      B700444444003B3B3B00444444004B4B4B004C4C4C004C4C4C004D4D4D004E4E
      4E004F4F4F004F4F4F0050505000515151005252520053535300535353005454
      54005555550055555500565656005656560057575700676767008F8F8F009F9F
      9F0079797900B7B7B7007E7E7E00BABABA007C7C7C00B2B2B2007D7D7D009898
      9800757575005757570057575700565656005656560055555500555555005454
      540053535300535353005252520051515100505050004F4F4F004F4F4F004E4E
      4E004D4D4D004C4C4C004C4C4C004B4B4B00444444003B3B3B0044444400B7B7
      B700E7E7E7000000000000000000000000000000000000000000E5E5E500B5B5
      B50090909000A5A5A500B1B1B100BEBEBE00C0C0C000C1C1C100C4C4C400C5C5
      C500C7C7C700CACACA00CCCCCC00CDCDCD00CFCFCF00D1D1D100D2D2D200D4D4
      D400D6D6D600D8D8D800D8D8D800DBDCDC004B6C540028693E002B774900327B
      5000DDE6E300F6F7F700DFE1E100DFE0E000DFDFDF00DFDFDF00DDDDDD00DDDD
      DD00DCDCDC00DCDCDC00DCDCDC00DBDBDB00D8D8D800D8D8D800D6D6D600D4D4
      D400D2D2D200D1D1D100CFCFCF00CDCDCD00CCCCCC00CACACA00C7C7C700C5C5
      C500C4C4C400C1C1C100C0C0C000BEBEBE00B1B1B100A5A5A50090909000B5B5
      B500E5E5E5000000000000000000000000000000000000000000CECECE008484
      84003F3F3F00454545004C4C4C00515151005252520052525200535353005454
      540054545400565656005757570055555500535353004F4F4F00494949004141
      410039393900414141006C6C6C00939393009494940094949400949494009494
      940094949400949494008D8D8D00808080009494940094949400949494009494
      9400949494009494940094949400939393006C6C6C0041414100393939004141
      4100494949004F4F4F0053535300555555005757570056565600545454005454
      5400535353005252520052525200515151004C4C4C00464646003F3F3F008484
      8400CECECE000000000000000000000000000000000000000000E5E5E500B5B5
      B500347BBF00318CD700389BDD003AA2DF003AA6E00038A1DD003DABE3003EAE
      E50037A0DC00176099002588C5003FAEE40045B6E9000B4D81002E8ECE001A76
      AD001C70C30052EAFB0044B3E80038A7E000225C87003998C90049BDED0045B8
      E900235F8C003591C20041B1E60043B5E90043B5E90041B2E60038A1D9001A47
      710038A0D9003FADE40041B1E70038A0DC004BBDEB003999CA00215986003CA9
      E200368FBB0023629000246899001E5381002E7EB0003BA7DE003BA9E20038A1
      DC00113766004BC2F0003DA9E4003EA8E500399CE000338FDE003078BE00B5B5
      B500E5E5E5000000000000000000000000000000000000000000E5E5E500B5B5
      B5003F3F3F003F3F3F0044444400494949004A4A4A004B4B4B004C4C4C004C4C
      4C004E4E4E00606060006F6F6F00777777007171710064646400525252005252
      5200535353005353530053535300545454006666660084848400ADADAD007979
      7900BDBDBD0087878700C1C1C10089898900C0C0C00085858500BABABA006F6F
      6F009C9C9C007777770055555500545454005353530053535300535353005252
      5200525252006464640071717100777777006F6F6F00606060004E4E4E004C4C
      4C004C4C4C004B4B4B004A4A4A0049494900444444003F3F3F003F3F3F00B5B5
      B500E5E5E5000000000000000000000000000000000000000000E5E5E500B1B1
      B10094949400A9A9A900B6B6B600BDBDBD00BFBFBF00C1C1C100C3C3C300C4C4
      C400C7C7C700C8C8C800CACACA00CBCBCB00CECECE00CFCFCF00D0D0D000D2D2
      D200D4D4D400D6D6D600D6D6D600D8D9D9004E6A570026643C002C7B4D002C81
      53002C7D4D0029714400F8F9F900DFE0E000DCDDDD00DCDCDC00DBDBDB00DBDB
      DB00DBDBDB00DADADA00DADADA00D8D8D800E5E5E500E5E5E500EDEDED00DEDE
      DE00F0F0F000DCDCDC00EDEDED00E9E9E900ECECEC00DDDDDD00EBEBEB00C4C4
      C400C3C3C300C1C1C100BFBFBF00C2C2C200EDEDED00D5D5D500BCBCBC00B1B1
      B100E5E5E5000000000000000000000000000000000000000000CECECE007E7E
      7E003F3F3F00484848004D4D4D00505050005151510052525200535353005454
      5400555555005555550054545400525252004D4D4D00464646003D3D3D003939
      3900656565009494940095959500959595009595950095959500989898009A9A
      9A009B9B9B0096969600454545004C4C4C006E6E6E009D9D9D009B9B9B009A9A
      9A00989898009595950095959500959595009595950094949400656565003939
      39003D3D3D00464646004D4D4D00525252005454540055555500555555005454
      5400535353005252520051515100505050004D4D4D00484848003F3F3F007E7E
      7E00CECECE000000000000000000000000000000000000000000E5E5E500ADAF
      B0002974C200338DD8003897DA003B9EDE003FACE5003CA8E1003CA7E2003FAD
      E60041B1E6001965A100227CB60040B0E60040AEE40008447600298AC8001467
      A1002372C30048D4F70042AEE5003AAAE2001D4D780040AADC0048BBEC0045B7
      E9001C4D78003DA2D60041AFE60044B4E80042B0E60042B0E500389CD4001C4B
      760041AFE4003CA3DB003289BA003699D60049B8E9003792C300215986003698
      CE00276792003DACE3003CA6E1003EAADF002B79AC001E53810024689800379B
      D100133A690043B0E0003DA9E40042AFE9003DA4E400328DD9002E80CF00ADAF
      B000E5E5E5000000000000000000000000000000000000000000E5E5E500B0B0
      B000373737003E3E3E0045454500464646004747470048484800494949004A4A
      4A006767670081818100A8A8A800C2C2C200A9A9A900838383006D6D6D005050
      50004F4F4F0050505000505050005555550077777700ABABAB0077777700BBBB
      BB0087878700BFBFBF0089898900BFBFBF0088888800BEBEBE0083838300B8B8
      B8006C6C6C0097979700616161005151510050505000505050004F4F4F005050
      50006C6C6C0083838300A9A9A900C2C2C200A8A8A80081818100676767004A4A
      4A0049494900484848004747470046464600454545003E3E3E0037373700B0B0
      B000E5E5E5000000000000000000000000000000000000000000E4E4E400AFAF
      AF0092929200ABABAB00B9B9B900BCBCBC00BFBFBF00C0C0C000C2C2C200C3C3
      C300C5C5C500C6C6C600C8C8C800CBCBCB00CBCBCB00CDCDCD00CECECE00D0D0
      D000D2D2D200D3D3D300D3D4D400D5D6D600CBD0CF00245F3A002C7B50002F87
      590030885800308352002B724500DDE4E000D9DADA00D9D9D900D9D9D900D9D9
      D900D9D9D900D7D7D700D6D6D600D7D7D7008EA38D0096AC97005E826100A2B2
      A3003D653D00A1B0A1004B714C00587B5A0052785500879C87004A6E4900C3C3
      C300C2C2C200C0C0C000BFBFBF00BCBFBD002F623F006C907800899E8F00AFAF
      AF00E4E4E4000000000000000000000000000000000000000000CCCCCC007979
      79003E3E3E00484848004E4E4E004F4F4F005050500050505000515151005252
      520053535300515151004F4F4F004A4A4A0042424200393939003F3F3F008888
      88009898980098989800989898009B9B9B009E9E9E00A1A1A100A4A4A400A6A6
      A600A8A8A8008C8C8C00515151007777770059595900A9A9A900A8A8A800A6A6
      A600A4A4A400A1A1A1009E9E9E00808080009191910098989800989898008888
      88003F3F3F0039393900424242004A4A4A004F4F4F0051515100535353005252
      52005151510050505000505050004F4F4F004E4E4E00484848003E3E3E007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A6AA
      AE00266FBA002F8AD6003698DB003493D7003699DB00379BDA00379DDC0044AF
      E6004CC3F1001D68A100237FBF003FACE4003CA8E200063C6A002889CA001C79
      B600237AC7003DBDE9003DA7E1003CB2E900194570003FABDE0047BAEB0044B4
      E90018436D003DA4DC003FADE40041B0E7003EA9E20040AEE5003697D2001A4A
      76002F83B9002972A30024669700174472002D78A6003081B5001E537F00205B
      8B0044B5E4003EACE4003AA2DF003EACE50038A1DD003EAAE300318BC2002159
      8C00154070002972A6003AA2E10045B3ED003DA3E400328FD8002C7BC700A5AA
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00363636003E3E3E0045454500454545004646460046464600474747005B5B
      5B0099999900D2D2D200E1E1E100E5E5E500E1E1E100D2D2D2009B9B9B006060
      60004D4D4D004E4E4E004E4E4E00626262009999990069696900B6B6B6007A7A
      7A00B9B9B9007B7B7B00B9B9B9007B7B7B00B9B9B9007B7B7B00B8B8B8007777
      7700B2B2B200606060007B7B7B004E4E4E004E4E4E004E4E4E004D4D4D006060
      60009A9A9A00D2D2D200E1E1E100E5E5E500E1E1E100D2D2D2009A9A9A005B5B
      5B0047474700464646004646460045454500454545003E3E3E0036363600ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0093939300AEAEAE00B9B9B900BBBBBB00BDBDBD00BEBEBE00C0C0C000C1C1
      C100C4C4C400C5C5C500C7C7C700C8C8C800C9C9C900CBCBCB00CDCDCD00CECE
      CE00CFCFCF00D1D1D100D1D2D200D3D4D400D4D7D700225A37002A7950002D87
      5D002F8A5D003188580030815000296C4200F3F4F400D7D8D800D7D7D700D7D7
      D700D5D5D500D5D5D500D4D4D400C6C9C6004C6D47001F4E1B00376134007B91
      7A0086998400798F76006D866B00798F77002B582700778D750032592B00C1C1
      C100C0C0C000BEBEBE00BDBDBD00A9BAAE002C6F43002C70440024593400ADAD
      AD00E4E4E4000000000000000000000000000000000000000000CCCCCC007979
      79003D3D3D00484848004D4D4D004D4D4D004E4E4E004F4F4F004F4F4F005050
      50004F4F4F004D4D4D004848480040404000363636004C4C4C00929292009A9A
      9A009A9A9A009D9D9D00A1A1A10098989800A9A9A900ADADAD00AFAFAF00B1B1
      B100B2B2B200949494004E4E4E005E5E5E008C8C8C00B3B3B300B2B2B200B1B1
      B100AFAFAF00ADADAD006E6E6E004F4F4F0046464600969696009A9A9A009A9A
      9A00929292004C4C4C003636360040404000484848004C4C4C004F4F4F005050
      50004F4F4F004F4F4F004E4E4E004D4D4D004D4D4D00484848003D3D3D007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A6AA
      AE002773C000318AD6003495D900328FD500379ADE00318DD300379BDB003293
      D90049B8EB001D68A4001E75B6003DA6E1003CA5E00004335E002784C8001F82
      C2002980C8003AAAE4003AA0DF003CB2E500163E670041AFE60046B7EA0041B0
      E700153C67003DA8E2003DA8E20041B0E7003DA8E2003EAAE4002F86BF002463
      9100266BA20041B0E60041ACE600389BD6002F7BAA00163F690017406C002260
      910042AFDF003FABE50039A1DF003FADE500369CDA003FAAE5003BA3E1003CA3
      E200297BC1001F558600297AB90046B3EE003AA2E400318AD6002B79C800A6AA
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00343434003D3D3D0042424200424242004343430044444400444444007A7A
      7A00CACACA00BFBFBF00505050001E1E1E0050505000C0C0C000CACACA007D7D
      7D004A4A4A004A4A4A004A4A4A00747474005B5B5B00ABABAB006C6C6C00B1B1
      B1006E6E6E00B1B1B1006E6E6E00B1B1B1006E6E6E00B1B1B1006E6E6E00B0B0
      B00069696900A0A0A000616161004B4B4B004A4A4A004A4A4A004A4A4A007D7D
      7D00CACACA00BFBFBF00505050001E1E1E0050505000C0C0C000CACACA007A7A
      7A0044444400444444004343430042424200424242003D3D3D0034343400ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0094949400ADADAD00B8B8B800BABABA00BCBCBC00BDBDBD00BFBFBF00C0C0
      C000C2C2C200C4C4C400C4C4C400C6C6C600C7C7C700C9C9C900CBCBCB00CCCC
      CC00CDCDCD00CECECE00D0D0D000D1D2D200D1D4D400406C51002A744D002D83
      5D002F875F0031875B00318456002F7A4D003A724E00D8DADA00D3D4D400D3D3
      D300D2D2D200D2D2D200D1D1D100D1D1D100D0D0D000CECECE00CDCDCD00CCCC
      CC00CBCBCB00C9C9C900C7C7C700C6C6C600C4C4C400C4C4C400C2C2C200C0C0
      C000BFBFBF00BDBDBD00C7C7C70027603A0030784A002F764900265C3800A7A9
      A700E4E4E4000000000000000000000000000000000000000000CCCCCC007979
      79003C3C3C00474747004B4B4B004C4C4C004D4D4D004D4D4D004E4E4E004D4D
      4D004B4B4B00474747003F3F3F0035353500585858009B9B9B009C9C9C009F9F
      9F00A3A3A300A8A8A800ADADAD0045454500B3B3B300B5B5B500B7B7B700B7B7
      B700B8B8B800B8B8B800585858005858580078787800B8B8B800B8B8B800B7B7
      B700B7B7B700B5B5B50094949400B0B0B0005A5A5A008B8B8B00A3A3A3009F9F
      9F009C9C9C009B9B9B0058585800353535003F3F3F00474747004B4B4B004D4D
      4D004E4E4E004D4D4D004D4D4D004C4C4C004B4B4B00474747003C3C3C007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A6AB
      AE002775C200308AD7003393DA003393D800379BDC003292D5003AA1DF003498
      D9003DA7E300175996001F75B90039A4E000379DDB00002E5E00247DC2001768
      A4002E89CD002478BA003599DA003EB8E90019456F003AA2DC0044B7EA0041B1
      E70016426D0039A2DA003AA6E1003FADE4003BA5DF002E81B500143C68003289
      BB003092D5003CA5E10041AFE60039A0DD002A72A100276B9B003DABE400318C
      C50029709D00216091002D81BA003DABE300379DDC003DA6E1003AA3DF00369B
      DC002E88CF001E5689002A7BB80043ADEC003FA5E6003390DA002A7BC800A6AA
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00323232003C3C3C0040404000414141004242420042424200434343009F9F
      9F00C6C6C600484848002C2C3000383840002C2C300044444400C6C6C600A0A0
      A00048484800484848004949490056565600929292005E5E5E00A5A5A5006161
      6100A5A5A50061616100A5A5A50061616100A5A5A50061616100A5A5A5006161
      6100A2A2A200595959008383830049494900494949004848480048484800A0A0
      A000C6C6C600484848002C2C3000383840002C2C300044444400C6C6C6009F9F
      9F0043434300424242004242420041414100404040003C3C3C0032323200ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0093939300ACACAC00B8B8B800B9B9B900BBBBBB00BCBCBC00BEBEBE00BFBF
      BF00C0C0C000C2C2C200C3C3C300C4C4C400C6C6C600C7C7C700C8C8C800C9C9
      C900CACACA00CBCBCB00CDCDCD00CECFCF00CFD0D0005F826D002C744A003085
      5900328A5D0031885B0030865A00318455002F7A4D00E4EBE800F3F3F300D6D6
      D600CFCFCF00CFCFCF00CFCFCF00CECECE00CDCDCD00CBCBCB00CACACA00C9C9
      C900C8C8C800C7C7C700C6C6C600C4C4C400C3C3C300C2C2C200C0C0C000BFBF
      BF00BEBEBE00BCBCBC00B1BAB3002C6C420033804F0030784A00275E3800A7A8
      A700E4E4E4000000000000000000000000000000000000000000CCCCCC007979
      79003C3C3C00454545004A4A4A004A4A4A004B4B4B004B4B4B004C4C4C004B4B
      4B00464646003F3F3F0035353500545454009F9F9F00A0A0A000A3A3A300A8A8
      A800ADADAD00B2B2B200B5B5B5006868680091919100B9B9B900BABABA00BABA
      BA00BABABA00BABABA00B2B2B20099999900BABABA00BABABA00BABABA00BABA
      BA00BABABA00B9B9B90071717100404040005E5E5E00B2B2B200ADADAD00A8A8
      A800A3A3A300A0A0A0009F9F9F0054545400353535003F3F3F00464646004B4B
      4B004B4B4B004B4B4B004B4B4B004A4A4A004A4A4A00454545003C3C3C007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A6AB
      AE002874C2002F88D5003392D9003593D9003696D9003392D6003CA4E200379A
      DB00389CDD00114890001E6CB0003BA3DF00389FDD0000224C00237BC2001660
      A400308BCF002D97CC003DA4DF003198D4001C4B76003CA0D50043B4E80042B1
      E700194976003798D20038A0DE003EABE3003189C000184472002F87C20042B0
      E6003396D7003AA4E0003AA0DC001F578A00215882003DA6DE003DA9E4003AA1
      DF0045B4EB00349AD9001D558700194674002970A400389AD400399FDD00379A
      DC002D85CB00153C69003491D5003DA3E5003A9EE2003491DB002C7CCA00A6AA
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00323232003A3A3A003E3E3E003E3E3E003F3F3F003F3F3F0040404000AAAA
      AA00B4B4B400242424005A5C65005D5F68005A5C650021212100B4B4B400AAAA
      AA004444440045454500454545006A6A6A004E4E4E0090909000585858009494
      9400585858009494940058585800949494005858580094949400585858009494
      940057575700888888004949490046464600454545004545450044444400AAAA
      AA00B4B4B400242424005A5C65005D5F68005A5C650021212100B4B4B400AAAA
      AA00404040003F3F3F003F3F3F003E3E3E003E3E3E003A3A3A0032323200ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0094949400ACACAC00B7B7B700B8B8B800B9B9B900BABABA00BBBBBB00BDBD
      BD00BEBEBE00C0C0C000C1C1C100C2C2C200C3C3C300C5C5C500C5C5C500C8C8
      C800C9C9C900CACACA00CACACA00CBCCCC00CCCECE0091AB9C002E764B003488
      5800348D5D00318B600030895E0032895C0033885800327F510035724B00D5DD
      D800CDCDCD00CDCDCD00CCCCCC00CBCBCB00CACACA00CACACA00C9C9C900C8C8
      C800C5C5C500C5C5C500C3C3C300C2C2C200C1C1C100C0C0C000BEBEBE00BDBD
      BD00BBBBBB00BABABA008AA593002F7448003482520030784B00275E3900A6A7
      A600E3E3E3000000000000000000000000000000000000000000CCCCCC007979
      79003B3B3B00444444004848480049494900494949004A4A4A00494949004646
      46004040400037373700434343009E9E9E00A3A3A300A6A6A600ABABAB00B0B0
      B000B5B5B500B8B8B800B9B9B9009999990062626200BBBBBB00BBBBBB00BBBB
      BB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BBBB
      BB00BBBBBB00BBBBBB008A8A8A005151510069696900B8B8B800B5B5B500B0B0
      B000ABABAB00A6A6A600A3A3A3009E9E9E004444440037373700404040004646
      4600494949004A4A4A00494949004949490048484800444444003B3B3B007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A6AA
      AD002875C1002F8BD5003291D700308ED4003294D8002F8ED3003AA2E2003599
      DA00389FDE0010488B001A6AB30037A0DD00369CDC00001B47001F75BA001464
      A7002E8BCF002889CA003CA7DF00298DCC001F5785003795C60045BAEA003EAF
      E500205B89002E87BD00369DDB003BA9E2001F5C8D002C80B600359CDA0041B3
      E700349AD800369CD400205A8B00143F6E003285B300215B8A00236090002E81
      B9003691C1001D5280002873AA00276FA1002D83BE00266A9E001F5B8F002B7C
      B8002A7AB9001D5082003393D6003BA3E200379ADD003391DB002B7BC700A6AA
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB0032323200393939003D3D3D003D3D3D003E3E3E003E3E3E003E3E3E009191
      9100A7A7A7003B3B3B006C707600B4BCC8006C70760039393900A7A7A7009292
      920043434300434343004343430044444400737373004A4A4A00848484004E4E
      4E00848484004E4E4E00848484004E4E4E00848484004E4E4E00848484004E4E
      4E00828282004646460064646400444444004343430043434300434343009292
      9200A7A7A7003B3B3B006C707600B4BCC8006C70760039393900A7A7A7009191
      91003E3E3E003E3E3E003E3E3E003D3D3D003D3D3D003939390032323200ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400AFAF
      AF0092929200ABABAB00B6B6B600B7B7B700B8B8B800B9B9B900BABABA00BCBC
      BC00BDBDBD00BEBEBE00C0C0C000C0C0C000C1C1C100C3C3C300C4C4C400C5C5
      C500C6C6C600C7C7C700C8C8C800C8C9C900E1E2E200A3BEAF0032805100368A
      5A00348F5F00308C64002E8B66002F8A6400338D6200358D5C00317D5000275F
      3900CACBCB00C9C9C900C9C9C900C8C8C800C8C8C800C7C7C700C6C6C600C5C5
      C500C4C4C400C3C3C300C1C1C100C0C0C000C0C0C000BEBEBE00BDBDBD00BCBC
      BC00BABABA00D4D5D50028603A0031784D003482540031784D00285F3A00A5A8
      A600E2E2E2000000000000000000000000000000000000000000CCCCCC007979
      79003A3A3A004343430047474700474747004848480047474700464646004141
      4100393939003535350094949400A6A6A600AAAAAA00AEAEAE00B3B3B300B8B8
      B800BABABA00BCBCBC0093939300636363004A4A4A008C8C8C00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD009C9C9C00A3A3A300BCBCBC00BABABA00B8B8
      B800B3B3B300AEAEAE00AAAAAA00A6A6A6009595950034343400393939004141
      41004646460047474700484848004747470047474700434343003A3A3A007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A6AA
      AD00276FBB002F8AD7003392D800318CD3003392D800308DD300399FE1003494
      D800389ADB0012498D001D6DB600389EDD00369ADB00001C52002175BE001459
      99003292D400267DC40039A0DD002B90D000266B9C002772A90046B9E90040B0
      E5002A76A800256DA000379FDD003BA6E0002F86BF00163F6B002976AF003FAD
      E5002F89C3001E5687003496D0001A4E80003DA6DA003FACE4003798D100266C
      A1001E517E003595CF003698D90023639700205D92003693CF003493D6002771
      AC00113563002A77B200328FD5003CA1E2003392D700308BD6002D7BC900A6AA
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB0030303000363636003A3A3A003B3B3B003B3B3B003C3C3C003C3C3C005A5A
      5A00A3A3A3008585850039393900202020003939390085858500A3A3A3005B5B
      5B0040404000404040004040400044444400393939006B6B6B00444444007373
      7300454545007373730045454500737373004545450073737300454545007272
      720041414100636363003C3C3C00404040004040400040404000404040005B5B
      5B00A3A3A3008585850039393900202020003939390085858500A3A3A3005A5A
      5A003C3C3C003C3C3C003B3B3B003B3B3B003A3A3A003636360030303000ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B5B5B500B5B5B500B7B7B700B8B8B800B9B9B900BABA
      BA00BCBCBC00BCBCBC00BEBEBE00BFBFBF00C0C0C000C1C1C100C2C2C200C3C3
      C300C4C4C400C5C5C500C6C6C600E3E3E30082A59000327C4F0036875800368D
      5D00338E6100308F66002D8E6C002C8A6B002E8B6700348E6100328355002C6C
      4300C8C9C900C7C7C700C7C7C700C6C6C600C6C6C600C5C5C500C4C4C400C3C3
      C300C2C2C200C1C1C100C0C0C000BFBFBF00BEBEBE00BCBCBC00BCBCBC00BABA
      BA00B9BABA006E7F720028633C00307A4E0034835600307A4E0028623B00A3A6
      A500E1E2E2000000000000000000000000000000000000000000CCCCCC007A7A
      7A00393939004242420046464600464646004747470046464600424242003C3C
      3C00323232006C6C6C00AAAAAA00ADADAD00B1B1B1009F9F9F00B2B2B200BCBC
      BC00BEBEBE00BFBFBF00B7B7B7009E9E9E009E9E9E00B7B7B700BFBFBF00BFBF
      BF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBF
      BF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BEBEBE00BCBC
      BC00BABABA00AEAEAE00A9A9A900ADADAD00AAAAAA006E6E6E00323232003C3C
      3C00424242004646460047474700464646004646460042424200393939007A7A
      7A00CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AE00276FBC002E86D4003394D9003290D8003393D9002F8BD300399EE1003290
      D500379CDD000E3D7C001A65B0003698D9003394D70000134C002176BE001459
      9E003292D300257CC200379EDC002B90D2002F85BA00215D8E0041AFE6003FAD
      E4003795CA001B518000359CDB0039A4E000359BDA00318DC4001E5A8E00215E
      8E001F598C003599D6002F86BE001D558900225E8B00266A9B002C7EB9003396
      D70023639400328ECB001C5388002977B1003490CE00266BA1001D558A00266E
      A90017477D00153F6F001B548F00389EE2003190D7002C83D1002A76C300A6AA
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB002F2F2F00353535003A3A3A003A3A3A003A3A3A003A3A3A003B3B3B003B3B
      3B00717171009A9A9A009090900088888800909090009A9A9A00727272003E3E
      3E003E3E3E003E3E3E003F3F3F003F3F3F0048484800333333005E5E5E003A3A
      3A00646464003B3B3B00656565003B3B3B00656565003B3B3B00646464003939
      39005A5A5A0032323200404040003F3F3F003F3F3F003E3E3E003E3E3E003E3E
      3E00727272009A9A9A009090900088888800909090009A9A9A00717171003B3B
      3B003B3B3B003A3A3A003A3A3A003A3A3A003A3A3A00353535002F2F2F00ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B6B6B600B6B6B600B7B7B700B8B8B800B9B9B900BABA
      BA00BBBBBB00BCBCBC00BDBDBD00BFBFBF00C0C0C000C0C0C000C1C1C100C1C1
      C100C2C2C200C3C3C300C3C3C30072957E0032794E0036875900368C5E003489
      5E0030886100318E66002E906E002C8A6E002D8A6B00328B640034875B003076
      4C00EDEEED00C6C6C600C5C5C500C4C4C400C3C3C300C3C3C300C2C2C200C1C1
      C100C1C1C100C0C0C000C0C0C000BFBFBF00BDBDBD00BCBCBC00BBBBBB00BABA
      BA00B9BABA00AAB0AD0029643E00327C520036885B00327C520029643E00A1A5
      A400E1E3E3000000000000000000000000000000000000000000CCCCCC007979
      79003838380040404000454545004545450045454500434343003E3E3E003636
      360040404000ACACAC00AFAFAF00B3B3B300808080005A5A5A0053535300B8B8
      B800C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C0C0
      C000A6A6A6007272720077777700B3B3B300AFAFAF00ACACAC00414141003636
      36003E3E3E004343430045454500454545004545450040404000383838007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AE00256BB9002E85D3003493D900328DD5003392D900308DD4003A9DE2003492
      D9003798DC000E3D8200175CA700379BDD00389BDC00000631002071BA001350
      9900318DD1002478C000379ADA002B8AD0003AA0DB0017406E003BA3DF003BA3
      DF0043B2E90018477600318EC900379DDC003192D60039A1DE002979B2001D53
      8500297AB700266EA7002B7CB5003190D4003EA4E000379AD4002A78B0001A4C
      8000184673001C5284003493D5003699DC002F8BD100399FE0002C7CBD001A49
      7C002874B6003493D500143B6C002C7BBF003391D9002E85D3002974C000A6AA
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB002D2D2D003333330037373700373737003838380038383800383838003939
      390039393900525252007A7A7A00939393007A7A7A00525252003B3B3B003B3B
      3B003B3B3B003C3C3C003C3C3C003C3C3C003C3C3C00414141002C2C2C004F4F
      4F00313131005454540032323200545454003232320053535300303030004C4C
      4C002B2B2B003C3C3C003C3C3C003C3C3C003C3C3C003C3C3C003B3B3B003B3B
      3B003B3B3B00525252007A7A7A00939393007A7A7A0052525200393939003939
      39003838380038383800383838003737370037373700333333002D2D2D00ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B5B5B500B5B5B500B6B6B600B7B7B700B8B8B800B9B9
      B900BABABA00BBBBBB00BCBCBC00BCBCBC00BDBDBD00BEBEBE00BEBEBE00BFBF
      BF00C0C0C000C1C1C100EBEBEB003070480037855500378B5D0034895E002F84
      60002D8461002F8C68002F916C002E8D6E002F8A680032876000338157002F73
      4A0026583600E8E8E800C3C3C300C2C2C200C2C2C200C1C1C100C0C0C000BFBF
      BF00BEBEBE00BEBEBE00BDBDBD00BCBCBC00BCBCBC00BBBBBB00BABABA00B9BA
      BA00B8BABA00B6BABA00447D5A0033855800368F6300338458002A6941009FA6
      A400DFE2E2000000000000000000000000000000000000000000CCCCCC007979
      7900373737003F3F3F00434343004343430043434300404040003A3A3A003030
      30007D7D7D00B2B2B200B5B5B500B9B9B9006B6B6B00858585005D5D5D00AAAA
      AA00C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3
      C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3
      C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3
      C3004C4C4C004B4B4B005B5B5B00B9B9B900B5B5B500B2B2B2007D7D7D003131
      31003A3A3A00404040004343430043434300434343003F3F3F00373737007979
      7900CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AE002167B700308AD600318DD700308DD6003392D9002F8CD400399CE1003597
      DB00328FD6000C3779001759A7003495D9003594D900001547001C69B4001354
      9C00308DD3002375C0003698D9002783CA003AA3E3001E578A002F84BC003395
      D7003FA9E500276FA80024659A003AA3E1003BA4DF003798D10018477600338C
      C3002872A80024689D002F83C0003698DA003DA4E000389BD70025689E002774
      B10021609400246CA6001E578B0022629B002772B600215D9300205D96003594
      D900318CD500379BDF002368A500205A94002F88D1003189D6002467B000A6AA
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB002C2C2C003333330036363600363636003737370037373700373737003838
      3800383838003838380038383800393939003939390039393900393939003A3A
      3A003A3A3A003A3A3A003A3A3A003A3A3A003B3B3B003B3B3B003B3B3B002727
      2700424242002828280046464600292929004646460027272700404040002B2B
      2B003B3B3B003B3B3B003B3B3B003A3A3A003A3A3A003A3A3A003A3A3A003A3A
      3A00393939003939390039393900393939003838380038383800383838003838
      38003737370037373700373737003636360036363600333333002C2C2C00ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00092929200AAAAAA00B4B4B400B4B4B400B5B5B500B6B6B600B7B7B700B7B7
      B700B9B9B900BABABA00BABABA00BABABA00BBBBBB00BCBCBC00BDBDBD00BEBE
      BE00BEBEBE00C9C9C9004A765800357A4E003A895B00378B5F00328660002D80
      61002B8064002F8A6900318E6B00318B670032855F002F7B53002D6F4600295F
      3A0020492A003C523D00C1C1C100C1C1C100C0C0C000BFBFBF00BEBEBE00BEBE
      BE00BDBDBD00BCBCBC00BBBBBB00BABABA00BABABA00BABABA00B9B9B900B7B8
      B800B7BABA00D1D4D40030794D00368E620036956A00348B5E002B6F45009DA7
      A600DDE2E2000000000000000000000000000000000000000000CCCCCC007878
      7800363636003E3E3E004242420042424200414141003D3D3D00353535003A3A
      3A00B4B4B400B7B7B700BABABA00BEBEBE008F8F8F005555550056565600C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500898989004444440086868600BEBEBE00BABABA00B7B7B700B4B4B4003838
      3800363636003D3D3D004141410042424200424242003E3E3E00363636007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A9AD
      AF002066B7002F87D600308AD600308DD5003390D900308CD6003696DD003392
      D900318DD6000A286E00195CB0003292D9002E88D100000031002376C2001454
      A1003595D8002473C0003696D7002A87D4003DA5E4003083BE001F5587003698
      D900389BDC00399DDC00184472002E82BD00379ADC002F86C0001D5183003082
      BC003999DA003B9FE0002B79B6001E588F00296C970026689B003598D8002E88
      C6001C4E81002E84C5003595DB003087C900164073002F84C2003594DB003695
      DC002E84CC00215E95001F5993002D80C600308AD300276EB20014376A00848B
      9600E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB002B2B2B003030300034343400343434003535350035353500353535003535
      3500363636003636360036363600363636003636360037373700373737003737
      3700373737003737370038383800383838003838380038383800383838003838
      3800303030003838380027272700373737002A2A2A0037373700353535003838
      3800383838003838380038383800383838003838380037373700373737003737
      3700373737003737370036363600363636003636360036363600363636003535
      35003535350035353500353535003434340034343400303030002B2B2B00ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A8A8A800B4B4B400B4B4B400B4B4B400B5B5B500B6B6B600B6B6
      B600B8B8B800B8B8B800B9B9B900B9B9B900BABABA00BBBBBB00BCBCBC00BDBD
      BD00BDBDBD009EA49F00295B370035794E003B8A5D00398C6200348764002E83
      66002D846800318B6B00348C660033845C002E724B00275F3A00204B2B001B3C
      20004E5E4D00BBBCBB00BFBFBF00BFBFBF00BEBEBE00BDBDBD00BDBDBD00BDBD
      BD00BCBCBC00BBBBBB00BABABA00B9B9B900B9B9B900B8B8B800B8B8B800B6B7
      B700CACCCC0093B3A4003685580037956B0035986F00349064002C724A009BA6
      A500DBE1E1000000000000000000000000000000000000000000CCCCCC007878
      7800353535003D3D3D0041414100414141003E3E3E003A3A3A00323232006C6C
      6C00BABABA00BCBCBC00BFBFBF00C2C2C2009A9A9A00565656005F5F5F00C7C7
      C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7
      C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7
      C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7
      C700C7C7C7005F5F5F0089898900C2C2C200BFBFBF00BCBCBC00BABABA006868
      6800323232003A3A3A003E3E3E0041414100414141003D3D3D00353535007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A8AC
      AF00256DBC003089D600328DD7003492DA003593DC00348FD8003796DC003593
      DB00399AE0000E3A7F001C64BC003798DB00389ADD00000016001B5EAD001654
      9C003A9CDD002067AD00318ACD002573BE00389BDC00379ADC001C4E7F003186
      C4003595D9003798DA003287BE001F588A003494D900379BDD002D7DB9001F57
      8A00143968001E568A002F7EB7002F87CA003080BA003791CA00286B9F00276A
      9D003A98D3002C7CB800226198002568A10017457900399CE0003695DD002C78
      B800143C6E0026669F00328ED700338FD8003390D9001A4B85002361A300535E
      7400E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB002A2A2A003030300033333300333333003434340034343400343434003434
      3400353535003535350035353500353535003535350036363600363636003636
      3600363636003636360036363600373737003737370037373700373737003737
      3700373737003737370037373700373737003737370037373700373737003737
      3700373737003737370037373700373737003636360036363600363636003636
      3600363636003636360035353500353535003535350035353500353535003434
      34003434340034343400343434003333330033333300303030002A2A2A00ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A9A9A900B3B3B300B3B3B300B4B4B400B5B5B500B6B6B600B6B6
      B600B7B7B700B7B7B700B8B8B800B8B8B800B8B8B800B9B9B900BABABA00BBBB
      BB00BCBCBC00B8B9B8002653310033744A003A875B003B8E6400368A66003287
      67003287670034876300338057002D6E4600235331002B4B30009DA5A000BDBE
      BE00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BCBCBC00BCBCBC00BCBCBC00BBBB
      BB00BABABA00B9B9B900B8B8B800B8B8B800B8B8B800B7B7B700B7B7B700B6B8
      B80087988D002F704700388C5F0037986E0034977100339266002D744B0099A7
      A500DAE1E1000000000000000000000000000000000000000000CCCCCC007878
      7800353535003D3D3D0040404000404040003E3E3E00383838002E2E2E009A9A
      9A00BFBFBF00C1C1C100C4C4C400C7C7C700C9C9C900B0B0B000C2C2C200CACA
      CA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACA
      CA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACA
      CA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACA
      CA00CACACA00C2C2C200C1C1C100C7C7C700C4C4C400C1C1C100BFBFBF009A9A
      9A002E2E2E00383838003E3E3E0040404000404040003D3D3D00353535007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A8AD
      AF00236EBD003189D8003490DB003493DB003999E0003797DF003798DE003390
      D8003696DD0012469000134D99003291D7003595DA00000025001A5EAD001249
      96003799DC002475C000399DDC002573BA003A9EE2003496DA002975B0001C50
      82003696DB003696DA003FA8E80022609600205D9600379BDD003698DC00379C
      DF00308DD2002977B5001D548A00123565001F5585001F568900328ED0003394
      DA003CA3E3003CA0E200348AC900184372001D5287003896D6001F588D001F56
      8C002872B5003A9DE3003694DD003899DF0022609A001F5692002A75C2002D3B
      5900E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00282828002E2E2E0031313100323232003232320032323200323232003232
      3200333333004141410048484800484848004848480048484800484848004949
      4900494949004949490049494900494949004949490049494900464646003434
      3400353535003535350035353500353535003535350035353500353535003434
      3400424242004949490049494900494949004949490049494900494949004949
      4900484848004848480048484800484848004848480045454500333333003232
      320032323200323232003232320032323200313131002E2E2E0028282800AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B00091919100A8A8A800B2B2B200B3B3B300B3B3B300B4B4B400B5B5B500B5B5
      B500B6B6B600B6B6B600B7B7B700B7B7B700B8B8B800B8B8B800B9B9B900B9B9
      B900BABABA00BBBBBB0060796600306B4400388256003C8B61003A8A63003788
      620034815C00327851002B66410023502D00A8AFAC00BCBEBE00BCBDBD00BBBB
      BB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BBBBBB00BABABA00B9B9
      B900B9B9B900B8B8B800C6C6C600BABABA00B9B9B900B6B6B600B6B6B600BCBE
      BE00AFB8B500347B5100398D610035936C0034947000349068002E754C0099A5
      A300DAE0E0000000000000000000000000000000000000000000CCCCCC007878
      7800353535003D3D3D00404040003F3F3F003D3D3D003636360037373700C0C0
      C000C3C3C300C6C6C600C8C8C800CACACA00CBCBCB00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CBCBCB00CACACA00C8C8C800C6C6C600C3C3C300C0C0
      C00035353500363636003D3D3D003F3F3F00404040003D3D3D00353535007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AE002970BD00318AD900318AD6002F88D300348FD800328DD7003593DD003491
      DA00328FD8000F3A8500134DA1003391D9003393DA0000001F001B5EAF001454
      A1003795DB00206CBC003898DA002575BE003695D8003BA1E3003697DD00215E
      9600286FAB003594D9003EA7E8003699DC001B4D830025679E003597DC00389B
      DF00318CD5003290D9003391D9002A83CC003589C300296EA700133866001B50
      85002468A400205A92001C4D7E002870AC0013376600163D6C00276AA3003999
      DF003692DA003C9EE4003794DD0024639D001B4D8300338CDA002F7CCB002D3B
      5900E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00282828002D2D2D0031313100313131003131310031313100313131004242
      42008A8A8A008F8F8F0089898A0089898A0089898A0089898A0089898A008989
      8A0089898A0089898A0089898A0089898A0089898A0089898A008B8B8C009393
      9300545454003333330033333300333333003333330033333300444444008B8B
      8B008F8F8F0089898A0089898A0089898A0089898A0089898A0089898A008989
      8A0089898A0089898A0089898A0089898A0089898A008B8B8C00929292005252
      520031313100313131003131310031313100313131002D2D2D0028282800AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B0008F8F8F00A7A7A700B1B1B100B1B1B100B2B2B200B3B3B300B3B3B300B3B3
      B300B4B4B400B4B4B400B5B5B500B6B6B600B6B6B600B6B6B600B7B7B700B7B7
      B700B8B8B800CECECE00C4C4C4002A5B380033714A00367A5100367C53003275
      4E002D694300265834001D432300495D4900B9BABA00B9BABA00B9B9B900B9B9
      B900B9B9B900B9B9B900B9B9B900B8B8B800B8B8B800B8B8B800B8B8B800B7B7
      B700B7B7B700D0D0D000BFCBC300E5E8E600EBECEB00F0F0F000D2D3D300D9E1
      DC00DBE5E00039855B00388A640033896900348E6C00358A64002E714A009AA5
      A300DBE0E0000000000000000000000000000000000000000000CCCCCC007878
      7800343434003C3C3C003F3F3F003E3E3E003B3B3B003434340054545400C5C5
      C500C7C7C700C9C9C900CCCCCC00CDCDCD00CECECE00CECECE00CECECE00CECE
      CE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECE
      CE00CECECE00CCCCCC00B7B7B700AFAFAF00B7B7B700CCCCCC00CECECE00CECE
      CE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECE
      CE00CECECE00CECECE00CECECE00CDCDCD00CBCBCB00C9C9C900C7C7C700C5C5
      C50054545400343434003B3B3B003E3E3E003F3F3F003C3C3C00343434007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A6AA
      AE00256AB7002F85D6002E85D1003089D3002F89D4002F88D4003494DC002E87
      D100308CD6000C347F00124699003391DB003290D800000016001A5BAB001454
      A700328DD5001F67BC003694D900267CCA002B82D2003FA5DF003A9FE2002D83
      C600133766002B7ABB003DA4E600379AE0002F8BD2001D5388001F5B95003594
      D9002E87D200318ED8003290D8002A83CD003E9EE1003798DF00399BE0002B7A
      BC0022649E00276FAD003493DC00399CE3003189D1003590D8003492DD00328E
      D900277BC8003A9CDF00215D97001C4F8500308CD5002F85D6002B77C6002D3B
      5900E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00272727002D2D2D002F2F2F002F2F2F002F2F2F002F2F2F00313131007B7B
      7C005353570048484C0048484C0048484C0048484C0048484C0048484C004848
      4C0048484C0048484C0048484C0048484C0048484C0048484C0048484C004D4D
      50007D7D7E003C3C3C00313131003131310031313100333333007C7C7C005353
      570048484C0048484C0048484C0048484C0048484C0048484C0048484C004848
      4C0048484C0048484C0048484C0048484C0048484C0048484C004D4D50007D7D
      7E003A3A3A002F2F2F002F2F2F002F2F2F002F2F2F002D2D2D0027272700AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10090909000A7A7A700B1B1B100B5B5B500C0C0C000CACACA00D4D4D400D6D6
      D600D4D4D400CCCCCC00C2C2C200B9B9B900B5B5B500B5B5B500B6B6B600B6B6
      B600E0E0E000849084009EA59F0020462600275532002A5E39002A5E39002656
      3200204A280073827600B8BABA00B8B9B900B8B9B900B8B8B800B8B8B800B8B8
      B800B8B8B800B8B8B800B8B8B800B7B7B700B7B7B700B7B7B700B7B7B700B6B6
      B600C3C3C3009AB2A20037774F003B7E55003B7E55003A7E530095B7A3003B81
      57003D895D003E8E6300388C650033876600378C6900388961002F7047009BA3
      A000DCE0E0000000000000000000000000000000000000000000CCCCCC007878
      7800333333003B3B3B003F3F3F003E3E3E0039393900323232006C6C6C00C9C9
      C900CACACA00CCCCCC00CECECE00CFCFCF00D0D0D000D0D0D000D0D0D000D0D0
      D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0
      D000CCCCCC00A0A0A0006C6C6C00575757006C6C6C009E9E9E00CCCCCC00D0D0
      D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0D000D0D0
      D000D0D0D000D0D0D000D0D0D000CFCFCF00B3B3B300BABABA00CACACA00C9C9
      C9006C6C6C0032323200393939003E3E3E003F3F3F003B3B3B00333333007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF00256AB8002D81D4002E86D400318AD6002D85D2002A7FCC003492DC002C84
      D1002D83D0000B2E770012469E00308BD700308BD500000025001B5FB4000C38
      8800308AD5001E64BA00338ED5002573C2002E87D4001454BA0044B6ED003595
      DD00266FB000143A6B00338CCE003494DD00318CD7003696DE001F5B97001C51
      8800236AAD002F8BD4002F88D300287CC9003696DB003799E2003695DE003494
      DD003291DA00328EDA00328DDA003391DB002C81D0003899DE003897E1003291
      DB002266AC001E548A00215D99003088D500308AD7002D80D3002467B1003E4B
      6500E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00272727002C2C2C002E2E2E002E2E2E002F2F2F002F2F2F003F3F3F005454
      580046464A004B4B4E0071717300959596009C9C9C009D9D9E009D9D9E009D9D
      9E009D9D9E009D9D9E009D9D9E009C9C9C0095959600717173004B4B4E004646
      4A0048484C005454550030303000303030003030300040404000545458004646
      4A004B4B4E0071717300959596009C9C9C009D9D9E009D9D9E009D9D9E009D9D
      9E009D9D9E009D9D9E009C9C9C0095959600717173004B4B4E0046464A004848
      4C00535354002F2F2F002F2F2F002E2E2E002E2E2E002C2C2C0027272700ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B0B0B000BABABA00C5C5C500CCCCCC00D2D2D200D1D1
      D100D2D2D200CDCDCD00C7C7C700BCBCBC00B3B3B300B4B4B400B4B4B400DEDE
      DE0059745C008D958D00989C9700979C97001A3B1B00365338004B644D004057
      4000808A8000B6B7B700B6B7B700B6B6B600B6B6B600B6B6B600B6B6B600B6B6
      B600B6B6B600B6B6B600B6B6B600B5B5B500B5B5B500B5B5B500B5B5B500C2C2
      C200C5D0C80038784F003F885C00428D6000428D6100418E6100418F61004192
      64004195670040956900398E680035886600398D68003A895F002F6E47009EA3
      A100DDDFDF000000000000000000000000000000000000000000CCCCCC007878
      7800333333003B3B3B003E3E3E003C3C3C00383838003131310082828200CDCD
      CD00CFCFCF00D1D1D100C0C0C000B8B8B800D3D3D300D3D3D300D3D3D300D3D3
      D300D3D3D300D3D3D300D3D3D300D3D3D300D3D3D300D3D3D300D3D3D300D3D3
      D300AFAFAF002B2B2B00676767009A9A9A00676767002B2B2B009C9C9C00B4B4
      B400B6B6B600BDBDBD00C2C2C200C8C8C800CECECE00D3D3D300D3D3D300D3D3
      D300D3D3D300D3D3D300D3D3D300A5A5A5005C5C5C005B5B5B00ABABAB00CDCD
      CD008282820031313100383838003C3C3C003E3E3E003B3B3B00333333007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF00276DBA002D80D2002E85D3002E83CF003087D5002C80CD003088D4002E85
      D1002D84D1000A266E00114699002F88D4002F89D40000002B001854A7000D3A
      8B002E85CF001C5FB600328AD300216BBE00267CCC002B7ECB00338DD6003797
      DD003390D9002263A0001A497B002F85CB002F86D2003697DF00338FD9002974
      B700164075001C538D002976BC002B7ECC003794D9003491D9003696DE003390
      D800338FDA00338ED800318CD800328ED9002A7ECB00348FDB003083C7001F59
      9400153E72002C79BC00328CD8002F86D4003089D8002B79C70014386D007079
      8900E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00252525002B2B2B002D2D2D002D2D2D002D2D2D002D2D2D00414141004444
      48004545490090909000C4C4C400D9D9D900DFDFDF00E0E0E000E0E0E000E0E0
      E000E0E0E000E0E0E000E0E0E000DFDFDF00D9D9D900C4C4C400909090004545
      490044444800515153002E2E2E002E2E2E002E2E2E0041414200444448004545
      490090909000C4C4C400D9D9D900DFDFDF00E0E0E000E0E0E000E0E0E000E0E0
      E000E0E0E000E0E0E000DFDFDF00D9D9D900C4C4C40090909000454549004444
      4800515153002D2D2D002D2D2D002D2D2D002D2D2D002B2B2B0025252500ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B1008F8F8F00A6A6A600B9B9B900C7C7C700C9C9C900C2C2C200BCBCBC00BBBB
      BB00BDBDBD00C4C4C400CBCBCB00CDCDCD00DBDBDB00E3E3E300F0F0F0005A76
      5F001E412100B4B4B400B6B6B600B5B5B500B2B3B200B5B5B500B6B6B600B7B7
      B700B7B7B700B7B7B700B8B8B800B9B9B900B8B8B800B7B7B700B7B7B700B7B7
      B700B5B5B500B5B5B500B5B5B500B5B5B500B5B5B500B4B4B400B4B4B4009BA2
      9C00306641003D7F5700438D6200448E6300448F650044926600449568004498
      6B00449A6E0041976D003A8F6C00368B6A003A8F6B003B886100326E48009EA3
      A100DEE0E0000000000000000000000000000000000000000000CCCCCC007878
      7800333333003A3A3A003D3D3D003B3B3B0037373700303030008C8C8C00D1D1
      D100D2D2D200C1C1C1005D5D5D005D5D5D00A7A7A700D5D5D500D5D5D500D5D5
      D500D5D5D500D5D5D500D5D5D500D5D5D500D5D5D500D5D5D500D5D5D500D6D6
      D6006C6C6C00686868009090C8003E3EBF009090C700686868002F2F2F004F4F
      4F005252520066666600727272008383830092929200A0A0A000A6A6A600B3B3
      B300C1C1C100CACACA00D5D5D500CCCCCC00C3C3C3008080800092929200D1D1
      D1008C8C8C0030303000373737003B3B3B003D3D3D003A3A3A00333333007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF00256AB6002D80D2002F86D4002D83D0002E85D2002B7FCC002F86D4002E87
      D1002C83D00009236E0012489E00308AD500338ED800000010001650A3000C38
      88002C82CE001858AF00318AD200216CBE002B82CE002D85D000308AD3003695
      DC003695DB00308AD300286FAB00143C6C002773B7003697E1002F8AD6003391
      DB002D84D0002264A400143E7200133A6E0023619A002B77B8002C7FC3002E85
      CB003493DD002E85CC002C7DC2002A74B7001C5491001841750017437800266D
      AC002B7DCA003591DE002F86D5002D83D2002770B60013376A001D529300A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00252525002A2A2A002C2C2C002C2C2C002C2C2C002D2D2D00404041004242
      460055555800BDBDBD00E2E2E200F5F5F500F9F9F900F9F9F900F9F9F900F9F9
      F900F9F9F900F9F9F900F9F9F900F9F9F900F5F5F500E2E2E200BDBDBD005959
      5C0047474B0055555600373737003A3A3A00373737004646470047474B005A5A
      5C00BDBDBD00E2E2E200F5F5F500F9F9F900F9F9F900F9F9F900F9F9F900F9F9
      F900F9F9F900F9F9F900F9F9F900F5F5F500E2E2E200BDBDBD00555558004242
      4600505051002D2D2D002C2C2C002C2C2C002C2C2C002A2A2A0025252500ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10094949400B0B0B000C7C7C700C9C9C900C3C3C300C9C9C900CBCBCB00CCCC
      CC00CBCBCB00CACACA00EBEBEB00E8EAE800A0B4A40057775D002B553200687F
      6B007B877B00B5B5B500B5B6B500BFBFBF00CFCFCF00D9D9D900BFBFBF00C0C0
      C000BFBFBF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000BFBFBF00BFBF
      BF00BFBFBF00BEBEBE00BCBCBC00BABABA00B8B8B800B6B6B600B4B4B4009EA3
      9E00326843003E815900458E6400449064004493660043986A00449B6D00449F
      7100439E73003F9B72003A937100388F70003A906F003B896200316F49009FA5
      A300DFE0E1000000000000000000000000000000000000000000CCCCCC007878
      780032323200393939003D3D3D003B3B3B00373737003030300096969600D4D4
      D400D5D5D500D6D6D6007A7A7A007070700070707000D7D7D700D7D7D700D7D7
      D700D7D7D700D8D8D800D9D9D900DADADA00DBDBDB00DCDCDC00DDDDDD00D7D7
      D700616161009B9B9B004747D6002626D9004747D6009B9B9B00343434003333
      330033333300303030002B2B2B00242424001E1E1E00191919002B2B2B005656
      56008C8C8C00AFAFAF00D7D7D700CECECE009F9F9F005E5E5E00CCCCCC00D4D4
      D4009696960030303000373737003B3B3B003D3D3D0039393900323232007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AC
      AF00266AB4002F83D6003089D300328CD7002F86D3002D83CD00318AD6002E85
      CF003087D30008216B001F67B9003590DB003490D90000000400144A9D000D37
      85002C82CD001755A9003188D100246FC4002B80D0002E84D000328CD7002C80
      CD003B9BE200328BD6003897E0002A74B50012356600286DAA00328DD7003592
      DD002C81CD002E85D0002F86D2002672BB002768A1001D538A0019477C00163F
      710012356400163E7100174479001C518800205E9D00338ACC003593DF003795
      DF002B7FCB003896E1003188D6002260A100123465002264AB002971BE00A6AA
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB00242424002A2A2A002C2C2C002C2C2C002C2C2C002C2C2C003F3F40003F3F
      430062626400CBCBCB00EDEDED00FBFBFB00FCFCFC00FCFCFC00FCFCFC00FCFC
      FC00FCFCFC00FCFCFC00FCFCFC00FDFDFD00FCFCFC00F0F0F000D3D3D3007979
      7B005C5C5F0069696A004D4D4D004D4D4D004D4D4D005D5D5E005C5C5F007979
      7B00D3D3D300F0F0F000FCFCFC00FDFDFD00FCFCFC00FCFCFC00FCFCFC00FCFC
      FC00FCFCFC00FCFCFC00FCFCFC00FBFBFB00EDEDED00CBCBCB00626264003F3F
      43004E4E4F002C2C2C002C2C2C002C2C2C002C2C2C002A2A2A0024242400ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100A4A4A400BDBDBD00C9C9C900C3C3C300C5C5C500C2C2C200BABABA00B7B7
      B700BBBBBB00E6E6E600759E82005487640055815F00A9B0A9003C603C008593
      8500BFBFBF00CDCDCD00C8C8C800BBBDBA008D958B00747F7000B8B9B700BCBD
      BC00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0
      C000C0C0C000C0C0C000BFBFBF00BFBFBF00BEBEBE00BEBEBE00BDBDBD00BBBB
      BB004472500042825A00448D6300439065004192670041966C00419E720040A1
      78003FA079003C9D78003A9875003A9474003C9372003C89630032704A00A0A7
      A400E0E1E1000000000000000000000000000000000000000000CCCCCC007878
      780032323200393939003C3C3C003B3B3B00373737003030300090909000D8D8
      D800D9D9D900BDBDBD00696969009898980072727200DBDBDB00DCDCDC00DDDD
      DD00DFDFDF00DFDFDF00DFDFDF00DFDFDF00DFDFDF00DFDFDF00DFDFDF00ADAD
      AD003E3E3E006F6F6F008C8CCA002F2FEB008C8CCA0072727200363636003535
      35004E4E4E00636363007979790099999900ADADAD00C3C3C300DFDFDF00DEDE
      DE00DCDCDC00DBDBDB00DADADA00AAAAAA005F5F5F005F5F5F00C6C6C600D8D8
      D8009090900030303000373737003B3B3B003C3C3C0039393900323232007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF00276CB7002E83D5003087D500328AD8002E85D2002C80CE00328BD9002C82
      D000318AD600000E400036A0EA003999E5002E84D300000000001854AB000C34
      85002E84D1001A55AB003289D2002169BE002C7FCF002D82CF00318BD7002D83
      D0003590D9003592DC00399AE3003591DC002A7AC20024609A00174376002A75
      B9002C82CE002F86D3002F87D400297CC9003992D9003896E0003490DC00338D
      D9003490DB00328CD8003189D700338FD9002C80CE003792DC003898E200348F
      DB002C80CD002C78BB00164175001D5591002B7BC4002E81D4002971BF00A6AA
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB0023232300282828002B2B2B002B2B2B002B2B2B002B2B2B003E3E3E003D3D
      400062626400CFCFCF00EFEFEF00FCFCFC00FCFCFC00FCFCFC00FCFCFC00FDFD
      FD00FDFDFD00FDFDFD00FDFDFD00FDFDFD00FDFDFD00F1F1F100D7D7D7007B7B
      7C005C5C5E0069696A004D4D4D004D4D4D004D4D4D005D5D5D005C5C5E007B7B
      7C00D7D7D700F1F1F100FDFDFD00FDFDFD00FDFDFD00FDFDFD00FDFDFD00FDFD
      FD00FCFCFC00FCFCFC00FCFCFC00FCFCFC00EFEFEF00CFCFCF00626264003D3D
      40004C4C4E002B2B2B002B2B2B002B2B2B002B2B2B002828280023232300ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100B0B0B000C5C5C500C2C2C200C8C8C800C2C2C200B4B4B400B1B2B200C4C5
      C500C7C8C800659377005E9874006C9C7D00C9CACA00D4D4D400C1C4C1008590
      8400B9BAB9009DA49D00A4AAA300A2A5A100BFBFBF00C0C0C000C0C0C000C0C0
      C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0
      C000C0C0C000C0C0C000BFBFBF00BFBFBF00BFBFBF00BFBFBF00BEBEBE00BDBD
      BD00476E4F0053866400589672004F966F0040906A003C936D003C9B76003A9C
      7B003A9D7D003A997B003A9777003C9474003F9471003E8A6300346F4900A2A7
      A500E1E2E2000000000000000000000000000000000000000000CCCCCC007878
      780031313100393939003C3C3C003B3B3B0037373700303030008A8A8A00DADA
      DA00DBDBDB00D2D2D2006262620071717100B5B5B500E1E1E100E1E1E100E1E1
      E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100CACACA005757
      5700393939003A3A3A00757575003E3EDC007575750057575700C3C3C300E2E2
      E200E2E2E200E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1E100E1E1
      E100E1E1E100E1E1E100E0E0E000DEDEDE00C0C0C000C9C9C900DBDBDB00DADA
      DA008A8A8A0030303000373737003B3B3B003C3C3C0039393900313131007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AC
      AF00266CB8002F85D700328AD7003188D5002E85D1002F87D400328FDB002E86
      D3003592D90003154A002986E1003A9BE200328BD60000001000164EA5000D38
      8D002E84D1001A57AB00328BD2002069BE002B81D0002C81CF00308BD7003088
      D400318AD5003992DA003C9DE500308DDB003088D4003A9AE3002C77BA001E51
      890018457C00246AAE002E84CE00297DCA003893D9003694DD003491DE00338D
      DA00338EDA00328DD900328BD8003490DB002D82CD003796DD00358ED9002973
      B60018447B001E5289002670B5002F85D2003189D6002E83D6002871BE00A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB0023232300282828002A2A2A002A2A2A002A2A2A002A2A2A003D3D3E003A3A
      3D0061616200CECECE00EEEEEE00FBFBFB00D5D5D500CACACA00FCFCFC00FCFC
      FC00FCFCFC00FCFCFC00EFEFEF00FCFCFC00FCFCFC00F1F1F100D6D6D6007B7B
      7C005B5B5E006A6A6A004F4F4F004F4F4F004F4F4F005E5E5F005B5B5E007B7B
      7C00D6D6D600F1F1F100F0F0F000F0F0F000F0F0F000F0F0F000FCFCFC00FCFC
      FC00FCFCFC00C9C9C900CACACA00FCFCFC00EFEFEF00CECECE00616162003A3A
      3D004B4B4C002A2A2A002A2A2A002A2A2A002A2A2A002828280023232300ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100BDBDBD00CACACA00BCBCBC00CBCBCB00BABABA00B1B2B2009B9C9C004C52
      4C0081958C004D8C680068A382007FB19300CFD1D100D9DADA00DBDBDB00BFBF
      C000BFBFBF00D9DEDA00B2B5B200BFBFBF00C0C0C000C0C0C000C0C0C000C0C0
      C000C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C0C0
      C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000BFBFBF00BFBFBF00BFBF
      BF005D7760004C795800568E6D00599A7900569E80004C9E7F00419E7C00389A
      7C003A9C7C003C9773003B906C003B8966003E8963003A7E580030674100A5A9
      A700E2E3E3000000000000000000000000000000000000000000CCCCCC007878
      780031313100383838003B3B3B003A3A3A00373737003131310076767600DEDE
      DE00E0E0E000E2E2E200DBDBDB00CBCBCB00E3E3E300E3E3E300E4E4E400E4E4
      E400E4E4E400E4E4E400E4E4E400E4E4E400E4E4E400DCDCDC007D7D7D003A3A
      3A003C3C3C0095959500929292004141DA0092929200DFDFDF00E4E4E400E4E4
      E400E4E4E400E4E4E400E4E4E400E4E4E400E4E4E400E4E4E400E4E4E400E4E4
      E400E4E4E400E3E3E300E3E3E300E4E4E400E4E4E400E3E3E300E0E0E000DEDE
      DE007676760031313100373737003A3A3A003B3B3B0038383800313131007878
      7800CCCCCC000000000000000000000000000000000000000000E4E4E400A7AC
      AF00276EB9003187D800328DD9003590DB002F88D3002F86D200338FDB002F88
      D5003998E10009266E001E5FC2003391DB00328CD70000001F001751A7000E3A
      90003089D5001854A7003389D000246FC4002B83D1002F86D200328CD600328A
      D500318AD6002980CF0043A9ED003998E1002F85D1003D9CE4003897E000399B
      E2002670B5001B5089001134640017467E002A6CA8002C78B9002E7FC6003086
      CE003590DC003083CD002C7BC2002A74B700225F9E001D528700133666001F56
      8E002770B5003999E400338FDC00308AD400348FDB002F83D6002B73C200A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ABAB
      AB0023232300282828002A2A2A002A2A2A002A2A2A002A2A2A003C3C3C003737
      3A0063636300D1D1D100EFEFEF00B0B0B00045454500474747006A6A6A00FBFB
      FB00FBFBFB00BDBDBD0045454500A6A6A600FBFBFB00F0F0F000D6D6D6007B7B
      7C005B5B5D006B6B6B00515151005252520051515100606060005B5B5D007B7B
      7C00D6D6D600C2C2C2004B4B4B004F4F4F004E4E4E004747470068686800FBFB
      FB0073737300434343004545450068686800E3E3E300D1D1D100666667003737
      3A0049494A002A2A2A002A2A2A002A2A2A002A2A2A002828280023232300ABAB
      AB00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100C0C0C000CACACA00BABABA00CCCCCC00B6B7B700B6B7B70055675A00635F
      5B004C6455005A99790067A9880087BEA400DBE4E000EFF1F100F5F5F500D6D7
      D700EBEBEB0053795A00C0C0C000C1C1C100C1C1C100C1C1C100C1C1C100C1C1
      C100C1C1C100C2C2C200C2C2C200C2C2C200C2C2C200C2C2C200C1C1C100C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C0C0C000C0C0C000C0C0C000BFBF
      BF00BEBEBE005C795F004F805D0056917100559B7C00539F820052A386004DA0
      8200419875003A87610035795100316F4800336E48002F663F0027573100A5A8
      A600E3E3E3000000000000000000000000000000000000000000CCCCCC007777
      770031313100383838003B3B3B003B3B3B0038383800323232005D5D5D00E3E3
      E300E5E5E500E6E6E600E6E6E600E6E6E600E5E5E500E5E5E500E6E6E600E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E4E4E400A5A5A500404040004B4B
      4B00BBBBBB00E6E6E600D9D9D9005252E600D9D9D900E6E6E600E6E6E600E6E6
      E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6E600E6E6
      E600E6E6E600E5E5E500E5E5E500E6E6E600E6E6E600E6E6E600E5E5E500E4E4
      E4005D5D5D0032323200383838003B3B3B003B3B3B0038383800313131007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A8AC
      AF00256EBA003186D7003087D5003694DF00328DD9002F89D4003796DF003491
      DA003796DE000B3182001959B9003595DF00338FDA0000003D001858AF000E3C
      9000318BD7001857AB003285CF002472C8002C85D3002F89D3003290D900328E
      D900308AD6002F88D2003694DE003EA2E700318BD600399BE300399AE1003B9D
      E4002D88D400308AD700318AD6002369AF00246099001E538B0019487E00153F
      710013366500163F720018477C001C5188001E5895002B79BB00389AE2003595
      E0002F89D5003A9CE400338FDC00328DD800348FDA002F85D6002B76C200A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA002222220027272700292929002929290029292900292929003E3E3E004444
      470070707200D3D3D300EFEFEF005B5B5B00525252006B6B6B0047474700A6A6
      A600FAFAFA00EEEEEE00484848006E6E6E00FAFAFA00EFEFEF00D5D5D5007B7B
      7D005A5A5D006A6A6C00525252005252520052525200606060005A5A5D007B7B
      7D00D5D5D500B6B6B6004D4D4D00505050004D4D4D004646460066666600EDED
      ED003D3D3D00656565005B5B5B00444444007A7A7A00D3D3D300707072004848
      4A004C4C4E00292929002929290029292900292929002727270022222200AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100BDBDBD00CCCCCC00BEBEBE00CDCDCD00BDBEBE00E4E8E60059816900817F
      7C005D7F6E00538E75006CB093008AC7AF0072AF9200AED3C300A0C8B400AFCA
      BC0077A3890090AE9A00D2D2D200C2C2C200C2C2C200C3C3C300C3C3C300C3C3
      C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3C300C3C3
      C300C3C3C300C3C3C300C2C2C200C2C2C200C2C2C200C2C2C200C1C1C100C1C1
      C100C1C1C100C0C2C1004A72530054866700579274005596770055997B005498
      7600508D6D003F7650002A5A340069827100244E2900224B27001E421E00A7A8
      A600E3E3E3000000000000000000000000000000000000000000CCCCCC007777
      770031313100383838003B3B3B003B3B3B003A3A3A004040400051515100E5E5
      E500E7E7E700E9E9E900E9E9E900E8E8E800D7D7D700E7E7E700C7C7C700E8E8
      E800E8E8E800E8E8E800E8E8E800E8E8E800C6C6C6005555550060606000D4D4
      D400E8E8E800E8E8E800DCDCDC005959E800DCDCDC00E8E8E800E8E8E800E8E8
      E800E8E8E800E8E8E800E8E8E800E8E8E800E8E8E800E8E8E800E8E8E800E8E8
      E800E7E7E700E7E7E700E8E8E800E8E8E800E9E9E900E9E9E900E7E7E700E5E5
      E5004E4E4E00444444003C3C3C003B3B3B003B3B3B0038383800313131007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A8AD
      AF00256BBB003086D700328DD8003491DB003591DD00348DD7003591DA003592
      DD003593DE000B2F82001A59BC003492DF00348FDC00000047001B5DB4001040
      9C00318BD7001754A9002975C5002678CA002B84D400308BD500328ED9002F8A
      D400318CD800308AD3003492DD003189D100399BE0003798E1003798E1003C9D
      E5002C85D300308AD700308AD5002B7FCD003795DC003898E1003491DC00338F
      D9003592DD003390DC003592DD003491DC002D83D3003797DF003A9CE3003895
      DF002F88D4003A9AE400328FDB00328DDA00328DDA003189D9002C76C400A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00212121002727270029292900292929002A2A2A0036363600515151004A4A
      4C006F6F7100D2D2D200BFBFBF0044444400A5A5A500F9F9F9005F5F5F007676
      7600F9F9F900F9F9F900787878004D4D4D00EDEDED00EFEFEF00D5D5D5007B7B
      7C005A5A5C006B6B6C00545454005454540054545400626262005A5A5C007B7B
      7C00D5D5D500EFEFEF006262620065656500E3E3E300EDEDED00F9F9F900F9F9
      F900BABABA00F9F9F900F9F9F9005D5D5D005A5A5A00D2D2D2006F6F71004A4A
      4C005C5C5D003B3B3B002C2C2C0029292900292929002727270021212100AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100B2B2B200C7C7C700C3C3C300CBCBCB00F4F4F40062987800618D75008685
      8400628A7B00528B78006CA897007FBCAB0077B5A1008DC6B2008CC1AD0068A2
      8400689F810065987800C0CFC400D2D2D200C3C4C400C3C4C400C4C4C400C4C4
      C400C4C4C400C4C4C400C4C4C400C4C4C400C4C4C400C4C4C400C4C4C400C4C4
      C400C4C4C400C3C3C300C3C3C300C3C3C300C3C3C300C2C2C200C2C2C200C2C2
      C200C1C1C100C1C2C200ADB5B00056836300558A690053896A00528868004D82
      60004978560096A79D00C4C7C700B6B9B900B2B5B500B5B7B70091929200AEAE
      AE00E1E1E1000000000000000000000000000000000000000000CCCCCC007777
      770030303000373737003A3A3A003E3E3E004D4D4D004E4E4E0049494900C2C2
      C200EAEAEA00EBEBEB00EBEBEB00C9C9C9008E8E8E00A8A8A8007F7F7F00A9A9
      A900EAEAEA00EAEAEA00EAEAEA00DDDDDD007D7D7D0083838300E4E4E400EAEA
      EA00EAEAEA00EAEAEA00DFDFDF006060EA00DFDFDF00EAEAEA00EAEAEA00EAEA
      EA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEAEA00EAEA
      EA00C9C9C900C8C8C800D9D9D900EBEBEB00EBEBEB00EBEBEB00EAEAEA00C2C2
      C200494949004E4E4E004F4F4F00414141003A3A3A0037373700303030007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A8AD
      AF002673BF003086D600338FDA003997E1003693DD003996E1003591DC00338C
      D9003692DD000B2E7C001D5CC2003793E0003692DE00000052002068BE001349
      A1003793DD001B57A9002C78C3002A7DD400308AD900318BD700328CD800318A
      D700318AD8003189D5003B9BE5003591DA003996DC003C9DE4003999E2003E9F
      E800308AD900318BD700328CD8002C7FCE003B99DE003A9CE4003797E0003A9A
      E2003796E1003693DC003895DF003794DF003087D5003793DF003B9CE6003896
      E1003188D5003B9BE5003693DF003692DE003490DB00328CDD002B77C600A6AB
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA002121210026262600282828002B2B2B003C3C3C0041414100525252004949
      4B0070707100D2D2D200B3B3B30046464600BDBDBD00F8F8F800777777006C6C
      6C00F9F9F900F9F9F900A6A6A6004E4E4E00BFBFBF00EEEEEE00D5D5D5007B7B
      7D0059595C006D6D6E005757570057575700575757006363640059595C007B7B
      7D00D5D5D500EEEEEE00A7A7A7004E4E4E009E9E9E00F9F9F900F9F9F900F9F9
      F900F9F9F900F8F8F800F8F8F8008E8E8E0045454500C7C7C700707071004949
      4B005C5C5D00414141003F3F3F002F2F2F00282828002626260021212100AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B100A5A5A500BFBFBF00CCCCCC00F4F4F40076A78A007BB2950072A08A009092
      9300749D8F006CA9990065968B0063938A006F9F970077AD9C007CB39D0069A1
      8500699D8000689A7C0064937400C3D1C700C4C5C500C3C5C500C4C5C500C4C5
      C500C4C4C400C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C4C4C400C4C4
      C400C4C4C400C4C4C400C4C4C400C4C4C400C3C3C300C3C3C300C3C3C300C2C2
      C200C1C1C100C1C1C100F3F3F300BDCEC300B7CBBF00A3B5AA00578162004D78
      5600446E4A00BDC0C000BFC6C100BCBFBF00DFE0E000BDC8C200B4B5B600A7A8
      A800DFDFE0000000000000000000000000000000000000000000CCCCCC007777
      770030303000373737003F3F3F004E4E4E00515151004F4F4F004C4C4C009494
      9400EEEEEE00EEEEEE00EEEEEE00CCCCCC009191910070707000ECECEC007272
      7200ECECEC00ECECEC00ECECEC00B8B8B800A7A7A700EDEDED00EDEDED00EDED
      ED00EDEDED00EDEDED00E3E3E3006868EC00E3E3E300EDEDED00EDEDED00EDED
      ED00EDEDED00EDEDED00EDEDED00EDEDED00EDEDED00ECECEC00ECECEC00DCDC
      DC007979790089898900B2B2B200EEEEEE00EEEEEE00EEEEEE00EEEEEE009191
      91004C4C4C004F4F4F0051515100505050004444440037373700303030007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A8AD
      AF00216BBD00328CDC003491D900399AE2003390DB003592DE003696DF003591
      DD003694DE000E348500195CB9003695DF003694DF00000652001D61B800144B
      AA003897E1001D5BB1002F7FCB00287BD0002E86D700338ED900328ED900338F
      DA00328DD9002E85D1003A9AE3003696DD00297FD10047AEEA003C9CE40040A2
      EA00338DDC00328EDA00338ED9002F85D1003996DD003796DE003997E1003591
      DC003798E1003694DD003592DC003593DE002F88D3003695DF003796E100389A
      E200318BD700399CE4003491DD003591DD003491DB00328CDE002B78C600A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA0020202000252525002D2D2D003E3E3E004141410042424200525252004848
      4A006B6B6C00C4C4C4009696960048484800B2B2B200E7E7E700949494004B4B
      4B00DDDDDD00E8E8E800C8C8C800505050008D8D8D00E0E0E000C9C9C9007878
      790059595B006D6D6E005757570058585800575757006464640059595B007878
      7900C9C9C900E0E0E000E8E8E8007777770051515100C9C9C900E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E7007474740045454500BBBBBB006B6B6C004848
      4A005C5C5D0042424200414141003F3F3F00333333002525250020202000AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10099999900B7B7B700D1D1D10074A082007AAC90008BBEA50092B8A600B1B6
      B80091B8AD007BB4A500669388006B9A8F006A978D00679685006BA38A006498
      7A0064937600659375006797780066957600F1F2F200C5C9C900C5C7C700C6C7
      C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C7C7C700C6C6
      C600C6C6C600C5C5C500C5C5C500C5C5C500C5C5C500C4C4C400C4C4C400C4C4
      C400C3C3C300C3C3C3004C6E4F00537C5C0057846300DFE6E100D8D9D900C0C2
      C200B4BAB800E2E3E30097AEA100D4D6D60085AC980065927700A1B8AC009EA3
      A100DBDCDD000000000000000000000000000000000000000000CCCCCC007777
      7700303030003E3E3E0050505000515151005353530052525200515151005B5B
      5B00EEEEEE00F0F0F000E0E0E0009B9B9B009393930073737300EEEEEE007575
      7500EEEEEE00EEEEEE00ECECEC00D7D7D700EEEEEE00EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF00E5E5E5006E6EEE00E5E5E500EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEE
      EE00D5D5D50094949400E7E7E700F0F0F000F1F1F100F0F0F000EEEEEE005B5B
      5B00515151005252520053535300515151005050500040404000303030007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A8AD
      B000307CC700348CDB003290DB003390DB00328FDB00328DD9003593DD00328D
      D8003491DC000B2F7C001754AA003898E1003592DD00000052001E65BE001249
      A1003593DC001E65C2002A7BC8002A82D4002881D400318CD7003290DC00318B
      D600328FDA003089D4003899E3003492DC002B80CD003B9ADF003DA0E40041A8
      EC002E8BDB003592DD00328FD8002D84CF003590DB003A9CE600399BE4003594
      DF003491DC003591DC003694DD00328DD8002D85D000399ADF003796DF003696
      E000328CD6003B9EE5003592DC003696DF003695DD00328BDD002C7BC800A6AB
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00202020002C2C2C003F3F3F00414141004242420044444400525253004646
      480067676800B9B9B9007B7B7B004A4A4A0096969600BCBCBC00808080004E4E
      4E00B5B5B500BEBEBE00BEBEBE006060600069696900BFBFBF00BFBFBF007575
      760059595B006D6D6E005A5A5A005A5A5A005A5A5A006565660059595B007575
      7600BFBFBF00BFBFBF00BFBFBF00999999005252520075757500BDBDBD00BCBC
      BC009797970088888800828282004B4B4B0054545400B6B6B600676768004646
      48005B5B5C004444440042424200414141003F3F3F002F2F2F0020202000AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B1B1
      B10097979700B5B5B500C6C6C60076A4860085B89C0082BA9D007CA492009D9E
      A3007FA596007FBCA50083BCAA007FB3A1006DA48F0069A28700689D8000A1BA
      AD00618C6F008AA79300A6BFB0006FA385006CA08100E3E9E700E9EDED00F1F3
      F300DEDFDF00C8C9C800C8C8C800C8C8C800C8C8C800C8C8C800C8C8C800C8C8
      C800C8C8C800C7C7C700C7C7C700C6C6C600C6C6C600C6C6C600C6C6C600C5C5
      C500C5C5C500C4C4C400687F67004D715100557D5E005A896900AAC3B300F0F2
      F200EDF0F0008AAF980097B6A800B1CDC3005B9B7C00549375003B775100A1A6
      A700DADBDC000000000000000000000000000000000000000000CCCCCC007777
      7700343434004C4C4C0051515100535353005454540054545400545454005050
      5000B3B3B300F3F3F300F3F3F300AFAFAF0096969600AFAFAF00878787009F9F
      9F00F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0
      F000F0F0F000F1F1F100E9E9E9007777F000E9E9E900F1F1F100F0F0F000F0F0
      F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0F000F0F0
      F000E0E0E000C8C8C8009E9E9E00F3F3F300F3F3F300F3F3F300B3B3B3005050
      500054545400545454005454540053535300515151004C4C4C00363636007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A8AD
      AF002C77C400348DDC00318BD8003592DD00338FDA00328CD8003592DC00338E
      D8003591DC000E388B001853A7003590D9003795DE0000065800206BC400134D
      A1003594DD001C62B8002A7BC7002D8AE2003291DC00328DD6003491DA00308A
      D500328DD8003089D3003896DE003796DD00318AD600348FD800308AD50044AC
      EE003594DE003998E0003593DB00318BD5003898DE003895DC003CA0E5003A9B
      E200399AE3003594DC003490DB003695DD002B7DCA003692DE003C9DE6003695
      DE003188D4003C9EE6003590DB003592DE003796DF00348BD9002D7AC600A7AB
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00242424003C3C3C0041414100424242004444440045454500545454004545
      47004747480048484A00484849004B4B4B004C4C4E004E4E50004E4E4F005050
      500052525300535355005454560054545400575757005656580058585A005858
      5A0059595A006F6F70005C5C5C005C5C5C005C5C5C006868680059595A005858
      5A0058585A005757590057575800555557005353530054545400525253005151
      530050505000515151004E4E4E00484848004545460048484A00474748004545
      47005C5C5D00454545004444440042424200414141003D3D3D0027272700AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B0009E9E9E00B6B7B700BFC0C1006697780082B59C008AB7AE00606ECA007376
      DE006270D10089BCBA008AC8B2007BBBA10070B093006EA98B006A9D7F0097AF
      9F00A5B5AA00D5DEDA00A3C4B20094BEAA0071AC8D006FA6880074A188006790
      720094A89700D5D6D500F1F1F100CDCDCD00CACACA00CACACA00C9C9C900C9C9
      C900C9C9C900C9C9C900C9C9C900C9C9C900C8C8C800C7C7C700C7C7C700C7C7
      C700C6C6C600C6C6C600C5C5C500C5C5C500CFCFCF005C8B6A005F9374006197
      780061987A00629B7C00B0CDC2005FA082005DA18600599A7E00488363009EA3
      A400D7D9DA000000000000000000000000000000000000000000CCCCCC007777
      7700414141004E4E4E0052525200545454005555550057575700565656005555
      55006A6A6A00F0F0F000F4F4F400F5F5F500E3E3E300F3F3F300D1D1D100F2F2
      F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2
      F200F2F2F200F2F2F200EAEAEA007D7DF100EAEAEA00F2F2F200F2F2F200F2F2
      F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200E1E1
      E1008888880090909000B0B0B000F5F5F500F4F4F400F0F0F0006A6A6A005555
      550056565600575757005555550054545400525252004E4E4E00424242007777
      7700CCCCCC000000000000000000000000000000000000000000E4E4E400A7AC
      AF00236DBB00338DDC00318CD8003594DC003593DB003490DA003694DD00338F
      DA003591DA000B2F79001754AD003694DD003490D900000B58001E65BA001857
      B9003797DF001B5EB400226FBF002E90E5003391DD003593DD003798E100338F
      DA00328ED900318BD600328DD7003794DE00318BD7003290DA003797DC0043AC
      EE003694DE003695DF003594DC00338DD8003896DD00399AE2003592DB003693
      DB00399AE0003796DD003B9EE5003594DE003089D3003D9EE3003DA0E7003BA0
      E7002D83CF003A9CE4003390DA00318CD8003390DA00328AD8002B76C300A7AB
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400AAAA
      AA00313131003D3D3D0041414100434343004444440046464600545455004343
      450066666700BBBBBB00858585004D4D4D0098989800BDBDBD00848484005252
      5200B7B7B700BFBFBF00BFBFBF00959595005A5A5A0090909000BDBDBD007676
      770058585A006F6F6F005E5E5E005E5E5E005E5E5E0069696A0058585A007676
      7700C1C1C100C0C0C000C0C0C000C0C0C0008F8F8F00575757008E8E8E00BEBE
      BE0068686800616161008181810095959500BBBBBB00BBBBBB00666667004343
      45005C5C5C00464646004444440043434300414141003D3D3D0032323200AAAA
      AA00E4E4E4000000000000000000000000000000000000000000E4E4E400B2B2
      B200A2A3A300C8C9CA00F0F2F20071A38A007BB499005B6FC6008489EC009196
      F2008990EF005A6DD40082C1AA0076B99D0073B2950072AC8E0098BCA800CFD8
      D300F1F2F10079A186006D9E820070A98E0073AD940075AC93008AB59F00C6D5
      CE00F1F2F200C0CBC20063806300C4C5C400CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CBCBCB00CBCBCB00CBCBCB00CBCBCB00CACACA00C9C9C900C9C9C900C9C9
      C900C8C8C800C8C8C800D4D4D400C7C7C700C2CBC4005C8666005C896B005C8D
      6E005C9073005C9476005D9779005B9A7D005C9D830058967C004F8565009DA3
      A300D8DADB000000000000000000000000000000000000000000CCCCCC007C7C
      7C00474747004F4F4F0053535300555555005757570058585800585858005757
      570055555500A8A8A800F6F6F600F6F6F600F6F6F600F6F6F600F5F5F500F4F4
      F400F3F3F300F4F4F400E4E4E400F4F4F400E4E4E400F4F4F400F4F4F400F4F4
      F400F4F4F400F4F4F400EDEDED008585F400EDEDED00F4F4F400F4F4F400F4F4
      F400F4F4F400F4F4F400F4F4F400F4F4F400F4F4F400F4F4F400F3F3F300F4F4
      F400E5E5E500D5D5D500F6F6F600F6F6F600F6F6F600A8A8A800555555005757
      570058585800585858005757570055555500535353004F4F4F00474747007B7B
      7B00CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF002A72C2003188D800328DD8003694DD003693DC003088D3003590DB00338D
      D8003794DD000E3488001448A1003390DA002F86D30000003D001F64BA001955
      B3003795DE001F68C0002A78C5002F8DED003490DE003693DC003A9AE4003590
      DC003694DE00338DD8003693DD003086D1003189D600338DD7002B81D40042A9
      ED003390DC00338FDB003691DB002F85D2003793DC003998E2003898E200338E
      DA003591DB002D81CE003A9ADF003894DC003591DA003490DD0041A7EB0048AD
      EE003591DC003CA0E7003694DF003592DD003694DE00348CDB002D78CA00A6AB
      AE00E4E4E4000000000000000000000000000000000000000000E4E4E400ADAD
      AD00383838003E3E3E0042424200444444004545450047474700555555004242
      440068686A00C3C3C300AAAAAA004F4F4F00B4B4B400E4E4E4007C7C7C005E5E
      5E00E5E5E500E5E5E500E5E5E500D3D3D3005F5F5F0088888800C9C9C9007878
      7A0058585A00707071006060600060606000606060006B6B6B0058585A007878
      7A00C9C9C900DFDFDF00E6E6E600E5E5E500B7B7B7005B5B5B0099999900E5E5
      E5007272720072727200E4E4E400E4E4E400DBDBDB00C3C3C30068686A004242
      44005B5B5C00474747004545450044444400424242003E3E3E0038383800ADAD
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400B5B5
      B500D7D8D800C0D2C8005D967800669F8600629F8500373BDA003A3CEF003A3C
      F2003D3FF2003E40E30063A597006CB0990072B1940072A889006B9C7E00A3BC
      AC00628B6C00638D6D00719E85006CA38D006FAA930075AD9600A5C9B8009BBD
      A900779D82009EB4A100A4AEA400CDCDCD00CDCDCD00CDCDCD00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CBCBCB00CBCBCB00CBCBCB00CACACA00C9C9
      C900C9C9C900C8C8C800C6CFC600DADADA0091A99600819D860074927A00547E
      5F0055856600588B6A00588B6B00568C6C00568F7200548D6D004D7E5D00A2A8
      A600DADDDD000000000000000000000000000000000000000000CCCCCC008181
      81004949490050505000545454005656560058585800595959005A5A5A005B5B
      5B005A5A5A005E5E5E00E1E1E100F8F8F800F8F8F800F8F8F800F7F7F700F7F7
      F700F6F6F600D6D6D6009F9F9F00F5F5F500A1A1A100D7D7D700F5F5F500F5F5
      F500F6F6F600F6F6F600F0F0F0008B8BF600F0F0F000F6F6F600F6F6F600F5F5
      F500F5F5F500F5F5F500F5F5F500E6E6E600F5F5F500F5F5F500F6F6F600F7F7
      F700F7F7F700F8F8F800F8F8F800F8F8F800E2E2E2005E5E5E005A5A5A005B5B
      5B005A5A5A005959590058585800565656005454540050505000494949007F7F
      7F00CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF002B76C400318AD8003390DA003694DD003492DC00318BD6003591DB00318C
      D6003695DD000D348800144BA100328DD7002E83D00000002B002068BA00164F
      A7003593DC001F67BC00276EC000309DED00328DDC003797DC003999E2003694
      DC003A9DE4003391DA003797E100338DD600338FD7003696DD003391DA003B9E
      E2003C9EE3003B9DE2003694DB002E84D0003894DC003A9AE3003695DF003491
      DC003593DC003492DD00318AD7002E85D000328DD6003595DC003EA2E8003FA5
      E9003391DB00399AE1003491DB003696DE003796E1003188D7002D79CB00A7AB
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B000393939003F3F3F0043434300454545004747470048484800555555004242
      43006B6B6C00D0D0D000C9C9C90050505000AAAAAA00F3F3F300777777007575
      7500F4F4F400E9E9E900EAEAEA00EAEAEA008080800072727200D5D5D5007B7B
      7C0059595A00727272006363630063636300636363006D6D6D0059595A007B7B
      7C00D5D5D500EBEBEB00ACACAC00F4F4F400A5A5A5005C5C5C00A0A0A000F3F3
      F3007676760077777700E9E9E900E8E8E800E9E9E900D0D0D0006B6B6C004242
      43005B5B5C00484848004747470045454500434343003F3F3F0039393900AFAF
      AF00E4E4E4000000000000000000000000000000000000000000E3E3E300B6B6
      B7007B9E86005D967700619F84005C9B86005A9A8800475ACE00949EF900A7B5
      FE00585EF8004D5CDD0061A7980068AD98006EAD94006DA28200669273005E85
      65005A7D5D00B1BFB700AABFB800689B85006DA4910072A7910074A38A00729C
      80006A8E710062816300CECECE00CECECE00CECECE00CECECE00CECECE00CECE
      CE00CDCDCD00CDCDCD00CDCDCD00CDCDCD00CCCCCC00CCCCCC00CCCCCC00CBCB
      CB00CACACA00CACACA0050714F00B1C0B2006D8D71007B927C00C6C7C700C3C6
      C600588462007D9D8800D0DAD50074988000588565004D7F5C0048765100A5AA
      A800DEDFE0000000000000000000000000000000000000000000CCCCCC008181
      8100494949005252520056565600585858005A5A5A005B5B5B005C5C5C005E5E
      5E005E5E5E005D5D5D0078787800F6F6F600FAFAFA00FAFAFA00FAFAFA00F9F9
      F900F8F8F800D8D8D800A0A0A000F7F7F700A2A2A200D9D9D900F7F7F700F7F7
      F700F7F7F700F7F7F700F1F1F1009292F700F1F1F100F7F7F700F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F70083838300F7F7F700F8F8F800F8F8F800F9F9
      F900FAFAFA00FAFAFA00FAFAFA00F6F6F600777777005D5D5D005E5E5E005E5E
      5E005C5C5C005B5B5B005A5A5A00585858005656560052525200494949007B7B
      7B00CCCCCC000000000000000000000000000000000000000000E4E4E400A7AB
      AF002973C400338DDC003390DB003696DF003391DA00328DD7003695DD003491
      DA003695DF000E388800164FA100328CD7002F88D30000002B00206BC0001653
      AD003696DF002475C4001E62B9003CB6F7003492DD00338FD700399AE2003797
      DF003899E1003696E0003491DB003491DA00348FD9003999DF003B9DE4003EA4
      E9003591D80042A9EB002F8AD9002F87D3003A99DD003C9EE4003696DF003491
      DC003593DD003390D9003694DD00328CD700338CD6003898DF003FA3E8003DA0
      E7003391DC003CA0E7003694DD003593DD003491DC00348FDD002D7BCE00A6AB
      AF00E4E4E4000000000000000000000000000000000000000000E4E4E400B0B0
      B000393939004040400043434300454545004747470049494900565656004040
      41006B6B6C00D0D0D000E9E9E90064646400606060008B8B8B00565656009595
      9500E9E9E9005A5A5A005F5F5F0063636300636363005F5F5F00CDCDCD007C7C
      7D0058585900727273006464640064646400646464006E6E6E00585859007C7C
      7D00D4D4D400E1E1E1005B5B5B0074747400606060005B5B5B00AAAAAA00F3F3
      F3007474740058585800585858005252520094949400D0D0D0006B6B6C004040
      41005B5B5C00494949004747470045454500434343004040400039393900ADAD
      AD00E4E4E4000000000000000000000000000000000000000000E4E4E400AFB1
      B00054876600639B7E0067A58B005FA08A005B9C8C00589393005269D3005A61
      EC00556CDA005B97A00063AA990067AE9A006DAB91006B9B7D0084A08900B7BF
      BA00CDCECE00CDD0D000C8D1D10080A692006F9F860073A18800719B80006B90
      74009BAB9D00CFCFD000CFCFD000CFD0D000CFD0D000D8D9D900CFD0D000CFD0
      D000CFD0D000CFCFCF00CECECE00CECECE00CECECE00CDCDCD00CDCDCD00CCCC
      CC00CCCCCC00CBCBCB00CBCBCB004E6D4A004C6C4800C9C9C900C8C8C800E7E7
      E700D3DDD500E3E7E40080A58C00DFE1E100BFC4C20060846700436D4800A6A8
      A700E1E1E2000000000000000000000000000000000000000000CECECE008080
      80004A4A4A005353530057575700595959005B5B5B005C5C5C005E5E5E006060
      600060606000616161006060600094949400F9F9F900FBFBFB00FBFBFB00FBFB
      FB00EAEAEA00ABABAB00A4A4A400C3C3C30095959500DADADA00F8F8F800F8F8
      F800F8F8F800F8F8F800E6E6E6009797F700D7D7D700DADADA00F8F8F800F8F8
      F800F8F8F800F8F8F800F8F8F80085858500F8F8F800F9F9F900FAFAFA00FBFB
      FB00FBFBFB00FBFBFB00F9F9F900949494006060600061616100606060006060
      60005E5E5E005C5C5C005B5B5B005959590057575700535353004A4A4A007878
      7800CECECE000000000000000000000000000000000000000000E5E5E500A7AB
      AF002771C200338DDC00318DD6003698E0003392DB00328DD7003696DF00318D
      D6003799E1000E3C8D001755AD003391DA00318CD600000031001F69BE00134F
      9E003898E0002786DE001E67BC003BAFF7003493DF003694DD00389BE100399B
      E2003A9EE4003799E2003491DB003694DD00318AD5003C9FE1003B9EE4003FA6
      EB003593DB0041AAEA003FA5E600308BD5003796DD003797DE003697E0003695
      DF003695DE003491DA003594DC003492DA00338DD800399BE1003CA0E5003DA3
      E6003390DB003DA3E8003796DE00389AE2003594DC003693E0002D7ECE00A7AC
      AF00E5E5E5000000000000000000000000000000000000000000E5E5E500B0B0
      B0003A3A3A00414141004444440046464600484848004A4A4A00575757003F3F
      3F006A6A6A00CFCFCF00E8E8E800AFAFAF0050505000535353005D5D5D00DDDD
      DD00E8E8E800585858005C5C5C005F5F5F005F5F5F005D5D5D00CCCCCC007C7C
      7C0058585900737373006666660067676700666666006F6F6F00585859007C7C
      7C00D5D5D500EAEAEA00828282005C5C5C005B5B5B0076767600E8E8E800F2F2
      F2007D7D7D0053535300535353004F4F4F0094949400CFCFCF006A6A6A003F3F
      3F005C5C5C004A4A4A00484848004646460044444400414141003B3B3B00ABAB
      AB00E5E5E5000000000000000000000000000000000000000000E6E6E600AFB2
      AF00578A6800659F81006BA98E0068A88E0064A8910060A491005A9E9000599F
      93005EA5970063A9970066AB98006BAC95006EA98D00EDEFEF00CDCFCF00CECF
      CF00CED0D000D9DCDC00CDD0CF00688F70006F9A7E0092B19D00E5E7E70098AA
      9B00D1D1D100D1D1D100D1D2D200D9DADA00F5F6F600D5DFD900D2D4D400D0D2
      D200D0D1D100D0D1D100D0D0D000CFCFCF00CFCFCF00CFCFCF00E0E0E000CECE
      CE00CDCDCD00CCCCCC00CCCCCC00CBCBCB00CBCBCB00CACACA00CACACA00718B
      7000557F5D00769C81005D8E6C0091AC9A00C6C7C800E7EAE900E8E9E900AEB0
      AF00E5E5E5000000000000000000000000000000000000000000D0D0D0008383
      83004B4B4B0054545400585858005A5A5A005B5B5B005E5E5E005F5F5F006161
      6100636363006464640063636300626262009C9C9C00FBFBFB00FCFCFC00FCFC
      FC00FBFBFB00BCBCBC00A5A5A500E3E3E30097979700DCDCDC00F9F9F900F9F9
      F900F9F9F900FAFAFA00898989009797F20091919100A8A8A800EBEBEB00F9F9
      F900F9F9F900FAFAFA00BDBDBD0087878700FBFBFB00FCFCFC00FBFBFB00FCFC
      FC00FCFCFC00FBFBFB009C9C9C00626262006363630064646400636363006161
      61005F5F5F005E5E5E005B5B5B005A5A5A0058585800545454004B4B4B007C7C
      7C00D0D0D0000000000000000000000000000000000000000000E6E6E600A8AD
      B1002873C300338BDA002E88D2003798DF003595DD00328DD5003594DB003390
      D8003797DE000E3C8800195BB0003291D800318CD500000031001F68BA00134D
      9E003390D800267CD2002063BA003EC2F9003490DE003797DE003899E0003492
      D9003A9EE2003798DE003A9DE1003A9CE1002E84CF003695DB003EA1E5003CA0
      E4003593D90042AAEB003696DB00318AD3003694DA003694DB003696DC003594
      DB003798DF003797DE003594DB003695DB00338FD7003A9BE1003A9CE1003A9B
      E100318DD5003DA3E7003594DB003BA0E4003799DE003490DD002B79CB00A8AD
      B000E6E6E6000000000000000000000000000000000000000000E6E6E600B2B2
      B2003D3D3D00424242004545450047474700494949004B4B4B00585858003E3E
      3E006A6A6A00CFCFCF00E8E8E800F1F1F100C5C5C500B0B0B000DCDCDC00F2F2
      F200F2F2F200C8C8C800BEBEBE00BFBFBF00BFBFBF00BABABA00D4D4D4007D7D
      7D0059595A00757575006969690069696900696969007272720059595A007D7D
      7D00D4D4D400EAEAEA00F2F2F200BFBFBF00B4B4B400E7E7E700F2F2F200F2F2
      F200DCDCDC00BCBCBC00BABABA00B9B9B900D2D2D200CFCFCF006A6A6A003E3E
      3E005B5B5C004B4B4B00494949004747470045454500424242003D3D3D00ADAD
      AD00E6E6E6000000000000000000000000000000000000000000E7E7E700B3B5
      B300548361006298790069A185006AA78A0069A88D0065A791005EA2920060A6
      970068AC9A006BAE96006BA98F006BA488006EA1830079A38700F5F5F500F2F2
      F200F4F5F500B6C1B800D2D3D300A8BAAD00E0E6E300DAE4DE00A8BEAC00ECED
      ED00D9D9DA00D2D3D300D3D4D400D8E3DD007FAD970080AF9900F1F2F200D9DB
      DB00D4D7D700D1D3D300D1D2D200D1D1D100D0D0D000EDEDED00AEBCAD00EDEE
      ED00CECECE00CECECE00CDCDCD00CCCCCC00CCCCCC00CBCBCB00CBCBCB00ADB5
      AC004E724E00557E5C005A876500A5BCAB00F4F4F400527F5C004B755100AEB1
      AE00E7E7E7000000000000000000000000000000000000000000D2D2D2008787
      87004C4C4C0055555500595959005B5B5B005C5C5C005F5F5F00606060006262
      620064646400666666006767670066666600666666008D8D8D00F2F2F200FDFD
      FD00FDFDFD00FDFDFD00EDEDED00FCFCFC00EEEEEE00FCFCFC00FCFCFC00FCFC
      FC00FCFCFC00FBFBFB008B8B8B00A3A3FB00B7B7B700CFCFCF00FCFCFC00FCFC
      FC00FCFCFC00FCFCFC00D6D6D60089898900FCFCFC00FDFDFD00FDFDFD00FDFD
      FD00F2F2F2008C8C8C0066666600676767006767670066666600646464006262
      6200606060005F5F5F005C5C5C005B5B5B0059595900555555004C4C4C008080
      8000D2D2D2000000000000000000000000000000000000000000E7E7E700ABB0
      B4002A77C800318AD9002F8BD8003492DC003390D900328DD6003493DB00328F
      D8003595DD000C337F001754A4003492DA00318BD500000041001D61B6001248
      9C003491DA002682D8002369BA0038B6F9003592DC003490D8003798DF003390
      D8003798DD003491D8003DA2E6003A9FE100318BD300338FD8003DA0E5003EA3
      E6003A9BE0003EA3E7003CA1E300328BD4003590D4003796DD003798DE003592
      DA003695DC003592DA003490DA003694DB003390D8003A9AE0003DA0E7003898
      DF00338FD8003CA1E6003594DE003EA3E8003798DE00328ADA002B7ACD00ABB0
      B300E7E7E7000000000000000000000000000000000000000000E7E7E700B5B5
      B5003D3D3D00424242004545450048484800494949004C4C4C00575757003D3D
      3D006A6A6A00CFCFCF00E8E8E800F1F1F100F1F1F100F1F1F100F2F2F200F2F2
      F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200EAEAEA00D5D5D5007D7D
      7D0059595A00757576006A6A6A006A6A6A006A6A6A007272720059595A007D7D
      7D00D5D5D500EAEAEA00F2F2F200F2F2F200F2F2F200F2F2F200F2F2F200F2F2
      F200F2F2F200F1F1F100F1F1F100F1F1F100E8E8E800CFCFCF006A6A6A003D3D
      3D005B5B5C004C4C4C00494949004848480045454500424242003D3D3D00B0B0
      B000E7E7E7000000000000000000000000000000000000000000EAEAEA00B7BA
      B7004C7751005989660061947200669D7B0069A2830068A68D0066A8940068AC
      98006FAE96006BA688006798780065927000679170006C9676006F977900799E
      820071977900D9DED900CED0CF00D5DBD70084A68C00769B7E0072957600889E
      8700C0C5C000D4D5D500E4E6E50081AD980089BBA70089BCAA0087B9A500DCE8
      E300EDF0EE00EFEFEF00E8E9E900D3D3D300D1D2D1007992770070896C006680
      6100D0D0D000CFCFCF00CFCFCF00CECECE00CECECE00CDCDCD00CDCDCD00CCCC
      CC00CCCCCC009EAA9D004F775200547F5A0056836000F2F2F2004A744E00B4B7
      B400EAEAEA000000000000000000000000000000000000000000D7D7D7008E8E
      8E004E4E4E00565656005C5C5C005B5B5B005E5E5E005F5F5F00616161006363
      63006565650067676700696969006A6A6A006A6A6A006A6A6A007D7D7D00E8E8
      E800FEFEFE00FEFEFE00FEFEFE00FDFDFD00FDFDFD00FDFDFD00FDFDFD00FDFD
      FD00FCFCFC00C2C2C2008E8E8E00A7A7FB00FAFAFA00A4A4A400E6E6E600FDFD
      FD00FDFDFD00FDFDFD00FDFDFD00EEEEEE00FEFEFE00FEFEFE00FEFEFE00E8E8
      E8007D7D7D006A6A6A006A6A6A006A6A6A006969690067676700656565006363
      6300616161005F5F5F005E5E5E005B5B5B005C5C5C00565656004E4E4E008787
      8700D7D7D7000000000000000000000000000000000000000000EAEAEA00B1B6
      BA002D7ED100318FDB003292D8003494DD003494DB003494DA003596DC003392
      D900379ADD000F408D001757A400399BDF003494DA0000001F002171C000134D
      9C003593DA002A8EE7002976BD0032A0F100389BDE003899DC003798DD003595
      DA00399CDF003898DD003B9FE3003DA1E4002D84CD003593DA003A9DDF003FA7
      E8003798DE003DA4E600328FD8002F89D300338FD5003A9CE0003593DA003695
      DA00389BDF003697DD003391D9003594DA003593D8003898DC003BA0E4003A9C
      E1003392D9003CA2E6003594DB0040A8EB003495DC002F89D5002C7CD000B0B5
      B900EAEAEA000000000000000000000000000000000000000000EAEAEA00BABA
      BA003D3D3D004343430048484800484848004A4A4A004D4D4D00595959003C3C
      3C0068686800CDCDCD00E6E6E600F0F0F000F1F1F100F1F1F100F1F1F100F1F1
      F100F1F1F100F1F1F100F1F1F100F2F2F200F1F1F100E8E8E800D3D3D3007E7E
      7E005A5A5A00777777006C6C6C006C6C6C006C6C6C00747474005A5A5A007E7E
      7E00D3D3D300E8E8E800F1F1F100F2F2F200F1F1F100F1F1F100F1F1F100F1F1
      F100F1F1F100F1F1F100F1F1F100F0F0F000E6E6E600CDCDCD00686868003C3C
      3C005C5C5C004D4D4D004A4A4A004848480048484800434343003D3D3D00B6B6
      B600EAEAEA000000000000000000000000000000000000000000EFEFEF00BFC1
      BE003F643C00486F4900527D5A006E987A0086AD95009BC2B4006CA88E006DAB
      90006DA487008BB29900B8C7BF00D9DDDB00BAC3BC008EA891006F927500DDE4
      DE00799C8100A7BDAC00F4F4F400AFC1B10073957700739477008AA18C00BDC4
      BD00D5D5D500D5D6D600B2C7BA0087B7A2008CC0AF008AC3B3008BC3B3008AC2
      B1008ABDAA00A1C5B600AFCABB00F6F6F600D6D7D700D3D3D300D3D3D300D2D2
      D200D2D2D200D1D1D100D0D0D000CFCFCF00CFCFCF00CECECE00CECECE00CDCD
      CD00CDCDCD00CCCCCC00B8BDB800476B4500496F4900466D460042673F00BDC0
      BD00EFEFEF000000000000000000000000000000000000000000E0E0E0009E9E
      9E0050505000575757005F5F5F005C5C5C005F5F5F0060606000626262006464
      640066666600676767006A6A6A006B6B6B006D6D6D006D6D6D006D6D6D007373
      7300BBBBBB00FBFBFB000000000000000000000000000000000000000000FEFE
      FE00FEFEFE00D9D9D90090909000A6A6F700A7A7A7009F9F9F00EFEFEF00FEFE
      FE000000000000000000000000000000000000000000FBFBFB00BBBBBB007373
      73006D6D6D006D6D6D006D6D6D006B6B6B006A6A6A0067676700666666006464
      640062626200606060005F5F5F005C5C5C005F5F5F0057575700505050009C9C
      9C00E0E0E0000000000000000000000000000000000000000000EFEFEF00C2C4
      C6003084D5003695DE003BA3DF003B9DE3003899DF00399CE1003798DC003594
      DB003798DF000B2F7C00134B9900399BE0003492D80000001B001D64B4001146
      96003490D7002782D8002871BE0032A8F3002D83D0003897DC003A9BDF003897
      DC003EA3E4003D9EE1003C9DE100399BDF003592D9003897DC003FA4E5003FA3
      E6003897DB0041A9EA00318FDC002F88D200348BD6003D9FE4003593D9003491
      D7003999DE003B9CE000399ADE003795DB003794DA003796DC003FA6E8003A9B
      E1003491D80041A8EA003797DF003FA5E80038A0DF003491DB002D7ED200C5C5
      C600EFEFEF000000000000000000000000000000000000000000EFEFEF00C6C6
      C60040404000444444004D4D4D00494949004C4C4C004E4E4E00595959003B3B
      3C0057575800C1C1C100DDDDDD00EBEBEB00EDEDED00EEEEEE00EEEEEE00EEEE
      EE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EDEDED00E1E1E100C9C9C9007070
      70005A5A5B00787879006F6F6F006F6F6F006F6F6F00757576005A5A5B007070
      7000C9C9C900E1E1E100EDEDED00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEE
      EE00EEEEEE00EEEEEE00EDEDED00EBEBEB00DDDDDD00C1C1C100575758003B3B
      3C005C5C5D004E4E4E004C4C4C00494949004D4D4D004444440041414100C6C6
      C600EFEFEF000000000000000000000000000000000000000000F5F5F500D4D4
      D400B3B3B300C7C7C700D2D3D3006E917200B5C9BD007DA88E00689C7C006A9C
      7E00669573006F947500CACFCB00ADBBAD00D0D3D000ABBAAB00DBDBDB00698C
      6C008EA490006C8D6E00708F70006A8A6A0096A99600BDC4BD00D6D6D600D6D6
      D600D6D6D600DFDFDF00B6CFC10093C2AE0090C6B6008DC8BA008CC9BC008CC9
      BC008EC8B8008EC3B0008CBDA50084B19600EDF1EF00DDDEDE00D4D4D400D3D3
      D300D3D3D300D2D2D200D1D1D100D1D1D100D0D0D000D0D0D000CFCFCF00CECE
      CE00CECECE00CDCDCD00CDCDCD00CCCCCC00D2D2D200A5AEA300919A8F00D2D3
      D200F5F5F5000000000000000000000000000000000000000000ECECEC00B2B2
      B2005353530059595900626262005D5D5D005F5F5F0061616100636363006565
      650067676700696969006B6B6B006D6D6D006F6F6F0070707000717171007171
      71007171710085858500C9C9C900FDFDFD000000000000000000000000000000
      00000000000000000000EFEFEF00B1B1FF00E1E1E100F0F0F000000000000000
      0000000000000000000000000000FDFDFD00C9C9C90085858500717171007171
      710071717100707070006F6F6F006D6D6D006B6B6B0069696900676767006565
      650063636300616161005F5F5F005D5D5D00616161005959590052525200B1B1
      B100ECECEC000000000000000000000000000000000000000000F5F5F500D4D4
      D400357FCD003798DF003DA7E0003A9DE200379ADF003799DE00389BE0003698
      DE00389CE1000E4093001454A7003597DD003391D90000003100206EBE00134B
      99002D85CF00247CD4002165B60035B1F5003293D900328DD2003B9EE1003A9B
      DD003DA1E2003798DB00389BDE003592D700318ED400399ADC003FA5E5003EA5
      E6003695D90045B2EE003395DD002E86D000348FD5003A9DE1003493D8003494
      D8003594D9003594D8003A9CE0003B9DDF003899DC003798DC003DA3E5003CA1
      E2003390D70042ABEA003A9CE0003BA0E4003DA9E1003494DB00337ECC00D4D4
      D400F5F5F5000000000000000000000000000000000000000000F5F5F500D4D4
      D4004E4E4E00454545004F4F4F004A4A4A004D4D4D004F4F4F00535353003B3B
      3B003E3E3E0099999900C7C7C700D6D6D600DBDBDB00DBDBDB00DCDCDC00DCDC
      DC00DDDDDD00DDDDDD00DDDDDD00DEDEDE00DADADA00CECECE00A7A7A7005C5C
      5C005B5B5B0073737300707070007171710070707000727272005B5B5B005C5C
      5C00A7A7A700CECECE00DADADA00DEDEDE00DDDDDD00DDDDDD00DDDDDD00DCDC
      DC00DCDCDC00DBDBDB00DBDBDB00D6D6D600C7C7C700999999003E3E3E003B3B
      3B00555555004F4F4F004D4D4D004A4A4A004F4F4F00454545004B4B4B00D4D4
      D400F5F5F5000000000000000000000000000000000000000000FAFAFA00E3E3
      E300BDBDBD00D2D2D200D1D1D1005A7B57006D8C6E0057805D005A8461005B84
      600059805B00CACFCB00D3D7D300A9B7A900C3C8C300AFBBAE00B9C0B7008096
      7E00BEC4BD00A7B4A600B9C1B800D6D6D600D7D7D700E9E9E900F7F7F700F4F4
      F400F7F7F700DDE7E1008FBBA60092C4B10092C8B9008ECABE0088C9BD0087C9
      BB0089C9B9008BC6B4008DC2AF008ABBA40080AA9000C1CCC300D5D5D500D4D4
      D400D4D4D400D3D3D300D2D2D200D2D2D200D1D1D100D1D1D100D0D0D000CFCF
      CF00CFCFCF00CECECE00CECECE00CDCDCD00D1D1D100D2D2D200BBBBBB00E3E3
      E300FAFAFA000000000000000000000000000000000000000000F5F5F500CBCB
      CB005757570061616100606060005E5E5E006060600062626200646464006666
      6600676767006A6A6A006C6C6C006E6E6E007070700072727200737373007575
      750075757500767676007676760080808000A9A9A900D5D5D500FAFAFA000000
      0000000000000000000000000000C2C2FF000000000000000000000000000000
      0000FAFAFA00D5D5D500A9A9A900808080007676760076767600757575007575
      75007373730072727200707070006E6E6E006C6C6C006A6A6A00676767006666
      66006464640062626200606060005E5E5E00606060006161610056565600CBCB
      CB00F5F5F5000000000000000000000000000000000000000000FAFAFA00E3E3
      E3004080C0003FADE4003AA5E0003799E0003697DE003698DE00379ADF003698
      DE00399DE200104390001A5FB6003698DF00318FD700000010002171C200134D
      9E00308AD400237CD200236CBA0033A1F1003492D9003798DA003898DB00399B
      DD00389ADE003798DC00389BDE00389BDB002D84CD0040A5E0003DA2E2003EA4
      E6003491D80042ADEA002C8AD7002D85CE003490D500399BE1003493DA003596
      DC003493DA003392D8003391D7003593D8003DA2E3003797DA003DA4E3003BA1
      E0002F8AD00043AFED00389CE000399DE1003EA9E1003AA3DD004282C000E3E3
      E300FAFAFA000000000000000000000000000000000000000000FAFAFA00E3E3
      E300646464004C4C4C004C4C4C004B4B4B004D4D4D004E4E4E004F4F4F003A3A
      3A003D3D3D0046464600787878009E9E9E00A3A3A300A7A7A700A7A7A700A9A9
      A900A9A9A900AAAAAA00ACACAC00ABABAB00A7A7A700898989005F5F5F005B5B
      5B005C5C5C006D6D6D00727272007272720072727200707070005C5C5C005B5B
      5B005F5F5F0089898900A7A7A700ABABAB00ACACAC00AAAAAA00A9A9A900A9A9
      A900A7A7A700A7A7A700A3A3A3009E9E9E0078787800464646003D3D3D003A3A
      3A004B4B4B004E4E4E004D4D4D004B4B4B004C4C4C004C4C4C0063636300E3E3
      E300FAFAFA000000000000000000000000000000000000000000FDFDFD00F1F1
      F100CBCBCB00CDCDCD00D1D1D100D4D4D40092A28F00879B8500B5BDB5009FAD
      9E00BBC2BB00C1C6C100A2B09F00AEB7AC00C0C5BF009BA99700C3C7C200D4D4
      D400CFD1CF00D5D5D500D6D6D600D6D6D600D5D5D5009AAB99007696780089A9
      900088AD94008CB49D0090BBA60093C3AF0092C7B7008BC8BA0085C5B90083C4
      B90084C3B70086C4B5008AC2B0008ABDA60082AF9600D2DCD500D5D5D500D4D4
      D400D4D4D400D4D4D400D2D2D200D2D2D200D1D1D100D1D1D100D0D0D000D0D0
      D000CFCFCF00CECECE00CECECE00D4D4D400D1D1D100CDCDCD00CCCCCC00F1F1
      F100FDFDFD000000000000000000000000000000000000000000FCFCFC00E3E3
      E3006D6D6D005C5C5C0061616100666666006060600063636300656565006666
      6600696969006B6B6B006D6D6D006F6F6F007171710072727200757575007676
      760078787800797979007A7A7A007A7A7A007B7B7B007B7B7B00808080009595
      9500B0B0B000B0B0B000CACACA00CACACA00CACACA00B0B0B000B0B0B0009595
      9500808080007B7B7B007B7B7B007A7A7A007A7A7A0079797900787878007676
      76007575750072727200717171006F6F6F006D6D6D006B6B6B00696969006666
      660065656500636363006060600066666600616161005B5B5B006E6E6E00E3E3
      E300FCFCFC000000000000000000000000000000000000000000FDFDFD00F1F1
      F1007098BB00399EE0003DA9E20041AFE5003698DD00389CE100389CE000379A
      DF00399DE3000E408D001A61B600369ADF003291D90000003100206CBE001454
      A4003292D700288CE2002570BD0034AEF300308DD6003799DA003A9DDE00399C
      DD00399DE0003698DB00389CDF00389CE0002D84CD003CA4DB003CA2E3003DA4
      E4003593D90042ACE900389FE2002E87D0003793D700399EE2003494DA003697
      DB003697DB003696DA00379ADD003492D7003DA2E200399CDF003A9FDF0042A9
      E400328FD20044B1ED003DA4E50043B5E8003DABE3003697DB00729ABD00F1F1
      F100FDFDFD000000000000000000000000000000000000000000FDFDFD00F1F1
      F10094949400484848004D4D4D00525252004D4D4D004F4F4F00525252004545
      45003D3D3D003F3F3F00424242004545450047474700494949004B4B4B004D4D
      4D005050500052525200545454005656560058585800595959005A5A5A005C5C
      5C00616161007272720074747400747474007474740073737300666666005C5C
      5C005A5A5A005959590058585800565656005454540052525200505050004D4D
      4D004B4B4B00494949004747470045454500424242003F3F3F003D3D3D003F3F
      3F00515151004F4F4F004D4D4D00525252004D4D4D004747470095959500F1F1
      F100FDFDFD00000000000000000000000000000000000000000000000000FAFA
      FA00E4E4E400CCCCCC00D7D7D700DADADA00D1D1D100CFCFCF00D0D0D000C5C8
      C400D1D1D100CBCCCA00AFB7AD00D3D3D300D3D3D300D5D5D500D5D5D500D5D5
      D500D6D6D600D7D7D700D7D7D700D7D7D700D8D8D800D8D8D800A2B2A200799A
      7D0083A48A0086AB910089B098008DB79F008DBEAB008ABFB00083BFB30082BF
      B30082BEB20084BCAF0085B9A80086B49E007EA78C0088A68D00F7F7F700D7D7
      D700D5D5D500D5D5D500D3D3D300D3D3D300D2D2D200D2D2D200D1D1D100D1D1
      D100D0D0D000CFCFCF00D1D1D100DADADA00D7D7D700CACACA00E5E5E500F9F9
      F90000000000000000000000000000000000000000000000000000000000F5F5
      F500BCBCBC0062626200656565006B6B6B006464640063636300656565006767
      67006A6A6A006B6B6B006E6E6E006F6F6F007171710074747400757575007777
      7700797979007B7B7B007C7C7C007D7D7D007E7E7E007F7F7F007F7F7F008080
      8000818181008181810081818100818181008181810081818100818181008080
      80007F7F7F007F7F7F007E7E7E007D7D7D007C7C7C007B7B7B00797979007777
      77007575750074747400717171006F6F6F006E6E6E006B6B6B006A6A6A006767
      67006565650063636300646464006B6B6B00656565005D5D5D00BFBFBF00F3F3
      F30000000000000000000000000000000000000000000000000000000000FAFA
      FA00D2D9DF003A97DA0043B1E40049B9E80039A0DE00389CDF00399CE000399C
      E100399CE1000E3D8B001C61B300399CE0003798DD00000037002372C4001453
      A100318CD3002987DC00236DBE0047CAF9003B9CE00040A5E3003C9EDF003796
      DA003DA0E2003796DA003B9FE100389CDF002E87D0003692D90041A9E9003B9E
      E100399ADD0044AFEC00349ADF003088D3003692D6003DA2E4003596DB003392
      D700389ADC003592D7003798DB003999DC003B9CDD003DA1E2003B9DDF003DA1
      E300348FD40044ADEB00389EDE004ABAEA0041ACE2003993D900D3D9DF00F9F9
      F90000000000000000000000000000000000000000000000000000000000FAFA
      FA00DADADA005757570052525200575757005050500050505000525252005454
      54004B4B4B004646460047474700494949004C4C4C004E4E4E00515151005353
      53005656560058585800595959005C5C5C005D5D5D005E5E5E00606060006767
      6700737373007575750075757500757575007575750075757500747474006969
      6900616161005E5E5E005D5D5D005C5C5C005959590058585800565656005353
      5300515151004E4E4E004C4C4C00494949004747470044444400494949005353
      5300525252005050500050505000575757005252520052525200DBDBDB00F9F9
      F90000000000000000000000000000000000000000000000000000000000FDFD
      FD00F6F6F600D9D9D900D4D4D400DCDCDC00DCDCDC00D3D3D300D1D1D100D2D2
      D200D2D2D200D3D3D300D3D3D300D4D4D400D4D4D400D5D5D500D6D6D600D7D7
      D700D7D7D700D7D7D700D8D8D800D8D8D800D9D9D900D9D9D900D9D9D900C5CB
      C500759274007897790080A0840080A4880085AE940086B6A10084B8A80083B9
      A90083B9A60083B5A00081AE98007CA58A0086A68C0096AB970064836000D3D4
      D200D6D6D600D5D5D500D4D4D400D4D4D400D3D3D300D3D3D300D2D2D200D2D2
      D200D1D1D100D3D3D300DCDCDC00DCDCDC00D4D4D400DBDBDB00F6F6F600FDFD
      FD0000000000000000000000000000000000000000000000000000000000FCFC
      FC00ECECEC0078787800666666006C6C6C006E6E6E0066666600666666006767
      67006A6A6A006C6C6C006E6E6E00707070007272720075757500767676007878
      78007A7A7A007C7C7C007D7D7D007F7F7F008080800081818100838383008383
      8300848484008585850085858500868686008585850085858500848484008383
      83008383830081818100808080007F7F7F007D7D7D007C7C7C007A7A7A007878
      7800767676007575750072727200707070006E6E6E006C6C6C006A6A6A006767
      670066666600666666006E6E6E006C6C6C00656565007E7E7E00ECECEC00FCFC
      FC0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F6F6F60078A6CB003EA7E0004BBCEA0047B8E7003BA5E000399EDF003A9F
      E1003CA2E4000F438B001D67B300399DDF003CA1E10000002B00277DCC001454
      A400318CD1002A87CC002372C10041B9F3003EA2E1003DA0DF003BA0E1003897
      DC003EA2E300399ADD003BA1E100399FDE00318BD30044A7E4003FA5E5003EA5
      E5003B9EDF003EA2E1003BA4E3002F87D1003692D5003CA0E100389ADF003799
      DD00399BDD003696D9003696D900399ADD003A9ADB003EA3E20040A8E6003EAA
      E8003088CF0047B5E70045B2E2004EBEEB0040AAE10077A4CB00F6F6F600FDFD
      FD0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F6F6F6009D9D9D0053535300585858005B5B5B0054545400535353005555
      5500585858005A5A5A005C5C5C005F5F5F006161610063636300656565006868
      68006A6A6A006B6B6B006D6D6D006F6F6F007070700072727200747474007474
      7400767676007676760077777700787878007777770076767600767676007474
      74007474740072727200707070006F6F6F006D6D6D006B6B6B006A6A6A006868
      68006565650063636300616161005F5F5F005C5C5C005A5A5A00585858005555
      550053535300545454005B5B5B005858580051515100A0A0A000F6F6F600FDFD
      FD00000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F4F4F400DBDBDB00D9D9D900E1E1E100E1E1E100D9D9D900D3D3
      D300D3D3D300D4D4D400D4D4D400D5D5D500D5D5D500D6D6D600D7D7D700D7D7
      D700D8D8D800D8D8D800D9D9D900D9D9D900DADADA00DADADA00DADADA00DBDB
      DB00DBDBDB00DCDCDC00DCDCDC00C7CFC90081A185007FA5880081AA910080AC
      920090B5A0007BA28400759B7C0071947300D8DADA00D8D9D900CFD1CF00D6D6
      D600D7D7D700D6D6D600D5D5D500D5D5D500D4D4D400D4D4D400D3D3D300D3D3
      D300D9D9D900E1E1E100E1E1E100D9D9D900DCDCDC00F4F4F400FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FAFAFA00E6E6E600727272006E6E6E0072727200747474006E6E6E006969
      69006A6A6A006D6D6D006F6F6F00717171007373730075757500777777007878
      78007B7B7B007C7C7C007E7E7E00808080008181810082828200838383008585
      8500868686008787870087878700878787008787870087878700868686008585
      8500838383008282820081818100808080007E7E7E007C7C7C007B7B7B007878
      7800777777007575750073737300717171006F6F6F006D6D6D006A6A6A006969
      69006E6E6E0074747400727272006D6D6D0074747400E6E6E600FAFAFA000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F0F2F2005399CA0047B6E8004BBDE9004CBEEB0043B0E500389B
      DF003DA3E5000F408B001E68BC00389ADE003EA4E400000031002578C4001760
      AA002D86CE002A80CA002274C5004BBBE5003DA1E2003B9DDE003DA2E2003897
      DB003B9FE100399BDF00399CE0003A9CDF00328DD30045ABE5003EA2E3003FA6
      E6003CA2E3003EA2E2003DA2DF00328BD300358FD2003FA5E500399BDE003897
      DB003A9CDE003797DB003899DC003897DB003C9FDF003EA2E00041A9E80043AD
      EA003AA0DA0057C8EF0046B4E30046B2E4005CA6D200F0F1F200FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FCFCFC00F2F2F20085858500595959005F5F5F00616161005B5B5B005656
      5600585858005B5B5B005D5D5D005F5F5F006262620064646400676767006868
      68006A6A6A006D6D6D006E6E6E00707070007272720073737300747474007676
      7600787878007878780079797900797979007979790078787800787878007676
      7600747474007373730072727200707070006E6E6E006D6D6D006A6A6A006868
      68006767670064646400626262005F5F5F005D5D5D005B5B5B00585858005656
      56005B5B5B00616161005F5F5F005A5A5A0087878700F2F2F200FCFCFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFDFD00F5F5F500E2E2E200E0E0E000DFDFDF00E9E9E900E7E7
      E700E2E2E200DCDCDC00D8D8D800D6D6D600D6D6D600D7D7D700D8D8D800D8D8
      D800D9D9D900D9D9D900DADADA00DADADA00DBDBDB00DBDBDB00DBDBDB00DCDC
      DC00DCDCDC00DDDDDD00DDDDDD00DDDEDE00DDDEDE00BDCAC10097B09A008AA7
      8D0096AF9800D9DCDC00CDD4D000B8C2B800DADADA00D9D9D900D9D9D900D8D8
      D800D8D8D800D7D7D700D6D6D600D6D6D600D8D8D800DCDCDC00E2E2E200E7E7
      E700E9E9E900DFDFDF00E0E0E000E2E2E200F5F5F500FDFDFD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FCFCFC00DEDEDE007878780079797900737373007E7E7E007E7E
      7E00797979007575750072727200727272007373730075757500777777007A7A
      7A007B7B7B007D7D7D007F7F7F00808080008282820083838300858585008686
      8600878787008888880088888800888888008888880088888800878787008686
      8600858585008383830082828200808080007F7F7F007D7D7D007B7B7B007A7A
      7A00777777007575750073737300727272007272720075757500797979007E7E
      7E007E7E7E0073737300797979007A7A7A00DEDEDE00FCFCFC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFDFD00E8EDF10063B0D80048B7E7004CBDEB0059CEF10052C6
      ED0050C2ED001E6DA400247FC2003A9FDE003FA6E500000137002372C200175F
      AA00287AC6002B7CC6002E82CD003CAAED003EA5E5003A9CDF003DA2E3003B9F
      E0003CA1E2003A9CDF003DA2E4003CA0E100308AD2003EA3DF0041A9E7003FA6
      E6003A9FE200389BDF003796DA003896DA00378FD30044ADEA003B9FE100389B
      DD003DA0E2003A9CDF003DA0E200399ADD0042AFE4004AB9E80052C3EC0064D5
      F5004ABEE90057C8EE0049B7E8005FAAD300E9EEF100FDFDFD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFDFD00EDEDED008C8C8C00676767005F5F5F006A6A6A006A6A
      6A00666666006262620060606000606060006161610064646400666666006868
      68006A6A6A006C6C6C006E6E6E00707070007272720074747400757575007777
      7700787878007979790079797900797979007979790079797900787878007777
      7700757575007474740072727200707070006E6E6E006C6C6C006A6A6A006868
      6800666666006464640061616100606060006060600062626200666666006A6A
      6A006A6A6A005F5F5F00666666008E8E8E00EDEDED00FDFDFD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFEFE00FAFAFA00E9E9E900E6E6E600E3E3E300E3E3
      E300ECECEC00EDEDED00EDEDED00EDEDED00EDEDED00EEEEEE00EEEEEE00EEEE
      EE00EEEEEE00EEEEEE00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00F0F0
      F000F0F0F000F0F0F000F0F0F000F0F0F000F0F1F100EFF0F000F0F0F000F0F0
      F000EFEFEF00EFF0F000EFF0F000EFEFEF00EFEFEF00EEEEEE00EEEEEE00EEEE
      EE00EEEEEE00EEEEEE00EDEDED00EDEDED00EDEDED00EDEDED00ECECEC00E3E3
      E300E4E4E400E6E6E600EAEAEA00FAFAFA00FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F5F5F5008B8B8B0080808000828282007D7D
      7D008484840087878700888888008B8B8B008B8B8B008D8D8D008F8F8F009090
      90009292920093939300959595009696960097979700999999009A9A9A009B9B
      9B009C9C9C009D9D9D009D9D9D009E9E9E009D9D9D009D9D9D009C9C9C009B9B
      9B009A9A9A009999990097979700969696009595950093939300929292009090
      90008F8F8F008D8D8D008B8B8B008B8B8B008888880087878700868686007E7E
      7E0082828200808080008B8B8B00F5F5F500FDFDFD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFEFE00FAFAFA008EC1DB0054BEE80050C2EC004DBE
      EA0060D5F40038A9D10047B8E1005BD0F10066D7F4002384AB0044BCE40043B6
      E1003BBDE60061C6E40057CAEC005ED3F30061D5F3005AD0F2005FD4F3005BD0
      F10060D5F3005CD1F2005CD1F20057CEF1004CC5EB006ADAF30061D5F3005FD4
      F40057CFF10056CDF00051CAED0056CBEE0054C8EB006CDDF7005BD2F3005BD0
      F10061D5F4005AD0F10062D6F40062D4F30062D5F40063D7F40067D9F6005AD1
      F20042AFE1006BD8F30090C3DE00FAFAFA00FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFEFE00FAFAFA00ADADAD00787878006F6F6F006969
      690070707000727272007575750077777700787878007B7B7B007D7D7D007E7E
      7E00808080008282820083838300868686008787870088888800898989008B8B
      8B008C8C8C008D8D8D008E8E8E008E8E8E008E8E8E008D8D8D008C8C8C008B8B
      8B00898989008888880087878700868686008383830082828200808080007E7E
      7E007D7D7D007B7B7B0078787800777777007575750072727200737373006B6B
      6B006F6F6F0077777700ADADAD00FAFAFA00FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00F9F9F900EFEFEF00EBEB
      EB00ECECEC00ECECEC00EBEBEB00EAEAEA00EBEBEB00EBEBEB00EBEBEB00EBEB
      EB00EBEBEB00ECECEC00ECECEC00EDEDED00EDEDED00EDEDED00EDEDED00EDED
      ED00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EDED
      ED00EDEDED00EDEDED00EDEDED00EDEDED00ECECEC00ECECEC00EBEBEB00EBEB
      EB00EBEBEB00EBEBEB00EBEBEB00EBEBEB00EBEBEB00ECECEC00EBEBEB00EAEA
      EA00EEEEEE00F9F9F900FDFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00E2E2E2008F8F8F008383
      8300909090008C8C8C008D8D8D008E8E8E008D8D8D008E8E8E00909090008F8F
      8F009191910092929200949494009494940096969600989898009B9B9B009C9C
      9C009D9D9D009D9D9D009E9E9E009E9E9E009E9E9E009D9D9D009D9D9D009C9C
      9C009B9B9B009999990097979700949494009494940092929200929292009292
      9200919191008E8E8E00909090008E8E8E008E8E8E008F8F8F00878787007E7E
      7E008E8E8E00E2E2E200FCFCFC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00EAF1F50095C8E20067BA
      DE0066C2E7003590B90041AAD70054C6EC0062D1F2001868870047B6E2003DAC
      D7002EAFDF0065C3E20048B7DE0054CCF50057C8EE0056C7ED005ACCF00053C5
      EB005ACDF00056C8EE0054C8EE0054C8ED0040B7E40068D7F0005DCFF0005ACC
      F00056C9EF0054C6EE004BBFE9004FC0E90048B0E1006DE4FB0056C7EF0055C8
      ED005BCDF00056C9ED0057C8EE005BCBEF0060CFF1005FC9EC0069C7E90079CC
      E8008CBED900ECF3F600FDFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00EFEFEF00B1B1B1009494
      940096969600838383007B7B7B007C7C7C007C7C7C007D7D7D007F7F7F007E7E
      7E008080800081818100838383008484840086868600888888008B8B8B008D8D
      8D008E8E8E008E8E8E008F8F8F008F8F8F008F8F8F008E8E8E008E8E8E008D8D
      8D008B8B8B008A8A8A0087878700848484008383830081818100818181008181
      81007F7F7F007D7D7D007E7E7E007D7D7D007D7D7D00848484008E8E8E009090
      9000B0B0B000EFEFEF00FDFDFD00000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000000010000800000000100010000000000001000000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      00000000000000000000000000000000FE000000000000FFFE000000000000FF
      00000000000000000000000000000000FC0000000000007FFC0000000000007F
      00000000000000000000000000000000F80000000000003FF80000000000003F
      00000000000000000000000000000000F00000000000001FF00000000000001F
      00000000000000000000000000000000E00000000000000FE00000000000000F
      00000000000000000000000000000000E00000000000000FE00000000000000F
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C0003FFFFFF80007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C000200000080007
      00000000000000000000000000000000C000000000000007C0003FE00FF80007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000C000000000000007C000000000000007
      00000000000000000000000000000000E00000000000000FE00000000000000F
      00000000000000000000000000000000E00000000000000FE00000000000000F
      00000000000000000000000000000000F00000000000001FF00000000000001F
      00000000000000000000000000000000F80000000000003FF80000000000003F
      00000000000000000000000000000000FC0000000000007FFC0000000000007F
      00000000000000000000000000000000FF000000000001FFFF000000000001FF
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE000000000000FFFE000000000000FF
      FE000000000000FFFE000000000000FFFC0000000000007FFC0000000000007F
      FC0000000000007FFC0000000000007FF80000000000003FF80000000000003F
      F80000000000003FF80000000000003FF00000000000001FF00000000000001F
      F00000000000001FF00000000000001FE00000000000000FE00000000000000F
      E00000000000000FE00000000000000FE00000000000000FE00000000000000F
      E00000000000000FE00000000000000FC000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007C000000000000007C00003E00F800007
      C000000000000007C000000000000007C000000000000007C00000FC3E000007
      C000000000000007C000000000000007C000000000000007C000001EF0000007
      C000000000000007C000000000000007C000000000000007C000000000000007
      C000000000000007C000000000000007E00000000000000FE00000000000000F
      E00000000000000FE00000000000000FE00000000000000FE00000000000000F
      E00000000000000FE00000000000000FF00000000000001FF00000000000001F
      F00000000000001FF00000000000001FF80000000000003FF80000000000003F
      F80000000000003FF80000000000003FFC0000000000007FFC0000000000007F
      FC0000000000007FFC0000000000007FFF000000000001FFFF000000000001FF
      FF000000000001FFFF000000000001FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '.Xlsx'
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xls*|'#25152#26377#25991#20214'(*.*)|*.*'
    Left = 40
    Top = 408
  end
  object cdsSKU: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsSKUAfterEdit
    AfterEdit = cdsSKUAfterEdit
    BeforePost = cdsSKUBeforePost
    AfterDelete = cdsSKUAfterEdit
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM AmzSKU ORDER BY SKU,ID')
    Left = 544
    Top = 408
  end
  object dsSKU: TDataSource
    DataSet = cdsSKU
    Left = 592
    Top = 408
  end
  object dsShip: TDataSource
    DataSet = cdsShip
    Left = 376
    Top = 408
  end
  object cdsShip: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = cdsShipAfterClose
    AfterInsert = cdsSKUAfterEdit
    AfterEdit = cdsSKUAfterEdit
    AfterDelete = cdsSKUAfterEdit
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 2000 * FROM AmzShip ORDER BY '#20986#36135#26085#26399' DESC,'#21457#36135#25209#27425','#34892#21495',ID')
    Left = 328
    Top = 408
  end
  object cdsKC: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = cdsShipAfterClose
    AfterInsert = cdsSKUAfterEdit
    AfterEdit = cdsSKUAfterEdit
    AfterDelete = cdsSKUAfterEdit
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 0 * FROM AMZOrderFullView ')
    Left = 224
    Top = 408
  end
  object dsKC: TDataSource
    DataSet = cdsKC
    Left = 272
    Top = 408
  end
  object dsShipMX: TDataSource
    DataSet = cdsShipMX
    Left = 488
    Top = 408
  end
  object cdsShipMX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsShipMXAfterOpen
    AfterClose = cdsShipAfterClose
    AfterInsert = cdsSKUAfterEdit
    AfterEdit = cdsSKUAfterEdit
    AfterDelete = cdsSKUAfterEdit
    Parameters = <>
    SQL.Strings = (
      'DBO.AMZ'#26597#35810#25209#27425#20986#36135#26126#32454)
    Left = 440
    Top = 408
  end
  object cdsKCmx: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsKCmxAfterOpen
    AfterClose = cdsShipAfterClose
    AfterInsert = cdsSKUAfterEdit
    AfterEdit = cdsSKUAfterEdit
    AfterDelete = cdsSKUAfterEdit
    Parameters = <>
    SQL.Strings = (
      'DBO.Amz'#35746#21333#21457#36135#19968#35272#34920' ')
    Left = 640
    Top = 408
  end
  object dsKCmx: TDataSource
    DataSet = cdsKCmx
    Left = 688
    Top = 408
  end
end
