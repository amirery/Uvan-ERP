inherited FrmMaterialLibrary: TFrmMaterialLibrary
  Caption = #29289#26009#32534#30721#24211
  ClientHeight = 616
  ClientWidth = 969
  ExplicitWidth = 985
  ExplicitHeight = 655
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTool: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 969
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object cxTab1: TcxTabControl
      Left = 2
      Top = 2
      Width = 167
      Height = 37
      Align = alLeft
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      Images = cxImageList1
      ParentFont = False
      Style = 9
      TabIndex = 0
      TabOrder = 0
      Tabs.Strings = (
        #38754#26009
        #36741#26009)
      OnChange = cxTab1Change
      ClientRectBottom = 37
      ClientRectRight = 167
      ClientRectTop = 30
    end
    object AddBtn: TBitBtn
      Left = 243
      Top = 5
      Width = 100
      Height = 31
      Cursor = crHandPoint
      Caption = #26032#22686
      TabOrder = 1
      OnClick = AddBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000003000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
        B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
    end
    object DelBtn: TBitBtn
      Left = 601
      Top = 5
      Width = 100
      Height = 31
      Cursor = crHandPoint
      Caption = #21024#38500
      TabOrder = 3
      OnClick = DelBtnClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3FBF3F3F7FFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF7F7FBFFFFFFFFFFFFF7F7FBF
        0000DF0000DF3F3F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BF7F7F9FFFFFFFFFFFFFFFFFFF7F7FBF0000FF0000FF0000DF7F7F9FFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F7F7FBFFFFFFFFFFFFFFFFFFFFFFFFF
        3F3FDF0000FF0000FF3F3F7FBFBFBFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F3F3F
        7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000FF0000DF3F3F5FBF
        BFBFFFFFFFBFBFBF3F3F5F0000DF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF3F3FDF0000FF0000DF3F3F5F7F7F7F3F3F5F0000DF3F3FDFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000FF00
        00DF00007F0000DF3F3FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF7F7F7F0000DF0000FF0000FF0000DF7F7F9FFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F0000DF00
        00FF0000FF0000DF3F3F5FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF7F7F7F3F3F5F0000DF0000FF3F3FDFFFFFFF3F3FDF0000DF3F3F5FBFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3F7F00003F0000DF0000FF3F3FDFFF
        FFFFFFFFFFFFFFFF3F3FDF0000BF3F3F5FBFBFBFFFFFFFFFFFFFFFFFFF7F7F7F
        0000DF0000FF0000FF3F3FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000
        BF3F3F5FBFBFBFFFFFFFFFFFFF7F7FBF0000FF0000FF3F3FDFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF3F3F9F7F7F9FFFFFFFFFFFFFBFBFBF
        7F7FBF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object ExtBtn: TBitBtn
      Left = 780
      Top = 5
      Width = 100
      Height = 31
      Cursor = crHandPoint
      Caption = #20851#38381
      TabOrder = 4
      OnClick = ExtBtnClick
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
    object EdtBtn: TBitBtn
      Left = 422
      Top = 5
      Width = 100
      Height = 31
      Cursor = crHandPoint
      Caption = #32534#36753
      TabOrder = 2
      OnClick = EdtBtnClick
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDD0000000DDDDDDDDDDDDDDDDD0000000DD00000000000DDDD0000000DD0F
        FFFFFFFF0DDDD0000000DD0F0000000F0DDDD0000000DD0FFFFFFFFF0DD4D000
        0000DD0F00000FFF8D4DD0000000DD0FFFFFFF4F74DDD0000000DD0F00000F44
        4DDDD0000000DD0FFFFFFF444DDDD0000000DD0FF0000F4444DDD0000000DD0F
        FFFFFFFFDDDDD0000000DD0F0000000F0DDDD0000000DD0FFFFFFFFF0DDDD000
        0000DD00000000000DDDD0000000DDDDDDDDDDDDDDDDD0000000DDDDDDDDDDDD
        DDDDD0000000}
    end
    object OKBtn: TBitBtn
      Left = 601
      Top = 6
      Width = 100
      Height = 31
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      TabOrder = 5
      Visible = False
      OnClick = OKBtnClick
      Kind = bkOK
    end
  end
  object PnlMain: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 969
    Height = 575
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object cxGrid1: TcxGrid
      Left = 2
      Top = 2
      Width = 965
      Height = 571
      Align = alClient
      TabOrder = 0
      object ViewML: TcxGridDBBandedTableView
        PopupMenu = PopupMenu1
        OnDblClick = ViewMLDblClick
        NavigatorButtons.ConfirmDelete = False
        OnCustomDrawCell = ViewMLCustomDrawCell
        DataController.DataSource = dsML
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
        OptionsView.IndicatorWidth = 32
        OptionsView.BandHeaders = False
        OnColumnPosChanged = ViewMLColumnPosChanged
        OnColumnSizeChanged = ViewMLColumnSizeChanged
        Bands = <
          item
            Caption = #22522#30784
            FixedKind = fkLeft
          end
          item
            Caption = #20449#24687
          end>
        object ViewMLBM: TcxGridDBBandedColumn
          DataBinding.FieldName = #29289#26009#32534#30721
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 197
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object ViewMLMC: TcxGridDBBandedColumn
          DataBinding.FieldName = #29289#26009#21517#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 253
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object ViewMLMMC: TcxGridDBBandedColumn
          DataBinding.FieldName = #38754#26009#21517#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object ViewMLKZ: TcxGridDBBandedColumn
          DataBinding.FieldName = #20811#37325
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object ViewMLMF: TcxGridDBBandedColumn
          DataBinding.FieldName = #38376#24133
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object ViewMLGX: TcxGridDBBandedColumn
          DataBinding.FieldName = #24037#24207
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object ViewMLYS: TcxGridDBBandedColumn
          DataBinding.FieldName = #39068#33394
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object ViewMLHX: TcxGridDBBandedColumn
          DataBinding.FieldName = #33457#22411#32534#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object ViewMLCL: TcxGridDBBandedColumn
          DataBinding.FieldName = #22788#29702
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 6
          Position.RowIndex = 0
        end
        object ViewMLID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object ViewMLDH: TcxGridDBBandedColumn
          DataBinding.FieldName = #21333#32791
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object ViewMLDW: TcxGridDBBandedColumn
          DataBinding.FieldName = #29289#26009#21333#20301
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 9
          Position.RowIndex = 0
        end
        object ViewMLXJR: TcxGridDBBandedColumn
          DataBinding.FieldName = #26032#24314#20154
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
        object ViewMLXJRQ: TcxGridDBBandedColumn
          DataBinding.FieldName = #26032#24314#26085#26399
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
        object ViewMLZT: TcxGridDBBandedColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 12
          Position.RowIndex = 0
        end
      end
      object ViewFL: TcxGridDBBandedTableView
        PopupMenu = PopupMenu1
        OnDblClick = ViewFLDblClick
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsFL
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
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
        OptionsView.Indicator = True
        OptionsView.BandHeaders = False
        OnColumnPosChanged = ViewFLColumnPosChanged
        OnColumnSizeChanged = ViewFLColumnSizeChanged
        Bands = <
          item
            Caption = #22522#30784
          end
          item
            Caption = #20449#24687
          end>
        object ViewFLBM: TcxGridDBBandedColumn
          DataBinding.FieldName = #29289#26009#32534#30721
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 135
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object ViewFLDL: TcxGridDBBandedColumn
          DataBinding.FieldName = #36741#26009#22823#31867
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 122
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object ViewFLMC: TcxGridDBBandedColumn
          DataBinding.FieldName = #29289#26009#21517#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 218
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object ViewFLGG: TcxGridDBBandedColumn
          Caption = #29289#26009#35268#26684
          DataBinding.FieldName = #20135#21697#35268#26684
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
        object ViewFLCC: TcxGridDBBandedColumn
          DataBinding.FieldName = #22806#22411#23610#23544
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
        object ViewFLYS: TcxGridDBBandedColumn
          DataBinding.FieldName = #39068#33394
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
        object ViewFLCZ: TcxGridDBBandedColumn
          DataBinding.FieldName = #26448#36136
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
        object ViewFLGYS: TcxGridDBBandedColumn
          DataBinding.FieldName = #20379#24212#21830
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
        object ViewFLDH: TcxGridDBBandedColumn
          DataBinding.FieldName = #21333#32791
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object ViewFLDW: TcxGridDBBandedColumn
          DataBinding.FieldName = #29289#26009#21333#20301
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object ViewFLXJR: TcxGridDBBandedColumn
          DataBinding.FieldName = #26032#24314#20154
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
        object ViewFLXJRQ: TcxGridDBBandedColumn
          DataBinding.FieldName = #26032#24314#26085#26399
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
        object ViewFLBZ: TcxGridDBBandedColumn
          DataBinding.FieldName = #22791#27880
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
        object ViewFLURQ: TcxGridDBBandedColumn
          DataBinding.FieldName = #26356#26032#26085#26399
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 12
          Position.RowIndex = 0
        end
        object ViewFLID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 13
          Position.RowIndex = 0
        end
      end
      object Lv1: TcxGridLevel
        GridView = ViewML
      end
      object Lv2: TcxGridLevel
        GridView = ViewFL
      end
    end
  end
  object MsgPnl: TAutoPanel [2]
    Left = 243
    Top = 224
    Width = 511
    Height = 89
    Caption = #27491#22312#22788#29702#25968#25454','#35831#31245#20505'......'
    BevelInner = bvLowered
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
      Top = 77
      Width = 507
      Height = 10
      Align = alBottom
      TabOrder = 0
    end
  end
  inherited ClassTimer: TTimer
    Left = 56
    Top = 256
  end
  object cxImageList1: TcxImageList
    Height = 24
    Width = 24
    FormatVersion = 1
    DesignInfo = 12058672
    ImageInfo = <
      item
        Image.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000FFFEF400D4C8
          BE00DBCDC100D3C5B900CBBAAD00C0B0A000CDB8A900CCB8A700CCB6A400E2CC
          BA00DCC4B0009E867200B0988400BCA49000B39C86008A76640034251C000D01
          000024170F009F938900AE9D9400AA9A8E00C7B6A900D9C8BB00FFFEF400D4C8
          BE00DDCFC300D7C9BD00CDBDB000C1B1A100CCB9AA00CEBAA900D1BDAB00E6D0
          BE00C1AC9700CEB9A400CEB6A200947F6A00513A24002511000037281F004237
          2F003528200083776D00B2A29600CCBCAF00DFCEC100E4D4C400FFFEF400D1C7
          BD00DDD1C500DDCFC300D1C4B600C1B2A200CABAAA00CFBDAC00CFBBA900EFDB
          C900A18E7900A7947F006D5843003B281300200B000029180500120400002015
          0D000F0200004A3E3400D4C4B800E7D7CA00D5C5B500BCAC9B00FFFDF300CFC5
          BB00DAD1C400E0D4C800D5CABC00C2B5A500CABBAB00D0C0AF00DFCEBB00CAB9
          A600624F3A004B3A25002815000048372200392710001D0E00002F2115001107
          000015090000291B0F00BFAFA200B8A99900A69685009B8B7A00FFFDF300C9C0
          B600D5CDC000DFD6C900DACFC100C5B8A800CABDAD00D2C4B200E4D5C2007F70
          5D003D2C170032240E003A29140082745E0075654E004C3D2A001B0E00001408
          000034261A00100300004535280087786800B8A89700EDDECB00FFFEF300C0BA
          AF00CCC4B700DCD4C700DCD3C500C6BCAB00CBBEAE00D2C6B400D2C4B1005243
          300040321C0044362000392B150052442E005D4F38007B6D5A006D605200564A
          3E003D302200180B00002C1D0D00D5C7B500E5D6C300D2C3B000FFFDF200B7B3
          A800C1BBAE00D8D0C300DED5C700C7BFAE00CBC1B000D3C7B500CABCA9006456
          430042351F00473A24003D301A0031240E0032260E00625441002D201200473B
          2F004C3F3100322517001A0B00009D8F7D00E4D5C200EDDFC900FFFDF200B3AF
          A400BDB5A800D7CEC000E1D7C600CDC0B000CEC2B000D3C8B400C2B4A1009D90
          7A00554832004638210051442A006C5E42008D7F6300C5B69C00443623002E21
          110026190900160A0000211301004C3E2B00C3B5A200E6D9C300FFFBF200CEC8
          BD00BDB4A700D5C8B800E4D4C300DFCEBB00D0BFAC00D9CBB500B7AA9400C7BA
          A400988A73005A4C30005240210088755200BCA78100C0AD8800AC9E82003023
          0D001C0F0000231600001E1100001C0E0000B1A39000E8DDC900FFFEF500BAB4
          A900D3C7BB00C8B9A900ECDBC800E9D6C100DECBB600D8C7B200AB9D8700C4B7
          A100D3C7AF0074664A00534221004F3C1600B79F7500C2AC83007F6F52003E31
          17001D11000015090000241701006A5C4900D4C9B500D3C8B400FFFEF500A19B
          9000CFC4B600CBBDAB00EBD7C500F1DCC700E0CDB800DAC9B400BBAC9900E1D4
          BE00E3D6C0009F927800594A2A0053411C00715B3200412B070043331600291B
          04001A0D00003528120050422F008E806D00C5B9A700C7BBA900FFFCF3009791
          8600A99E9000D7C9B700DFCBB900F3DEC900DDC8B300C9B8A300B9AA9700A499
          8500988D7900BFB59D008D82640046371600392601003A2704002B1A00002012
          0000271A0400372A14003426130021130100372A1A005A4D3D00FFFEF300A59D
          90008F827200C4B5A200DCC7B200F4DFC900E6D1BC0093806B007E705D009589
          7700C0B6A400D7CFB800D3C8AD005C4E31006F5E3D007D6B4C00302107005F51
          3B009E8F7C00897A67007A6C5A002F210F00190C0000190C0000FFFFF700BFB7
          AA00A1948400A3948100D7C2AD00EFD8C200F7DFCB006A56440089796800D5C9
          B700E1DAC700C8C1AE00C6BBA500AA9F8400B4A6890072624500180800004A3C
          26009F907D00938471009F917F0051433100281B0B0016090000FFFFF400D9D0
          C200D0C2B000AD9C8700C3AC9600D9C2AC00EFD7C3008D796700CBBBAA00CBBE
          AE009D958400B4AC9B00ABA18F00C6BBA500CBBDA6006A5B41003C2E17003022
          0C00473825003E2F1C0052443200312311001C0D000028190900FFFDEE00E7DF
          CE00F1E3D100D2C1AC00A7907A00C4AC9400DAC2AC00D2BCAA00CBB9A800BCAF
          9F00CEC5B700DCD3C500D8D0BF00CFC5B300E3D6C00042341E00473923003325
          0F002A1B08001F1000002C1E0C003A2C1A002112020027180800FFFEED00D7D0
          BD00E7D9C600DCCAB300DCC4AC00B49C8400B9A18B009A857000AF9D8C00A798
          8800B4A99B00BCB3A5009B928400918776008A7C6900463923004F412B004133
          1D0034271100221500002E200D002A1C0900221402003E301E00FFF8E700BDB3
          A1009B8C79008F7A6400947C64009D846A00AE947C009C856F00C3AF9E00CABA
          AA00ADA09200A9A09300BDB2A4009D9382005B4F3D0020120000392A17004335
          1F003C2F19001E1100001D0F000020120000281A08005E503E00FFFFEE00A399
          87007B6D5700B09C8300C5AC9200B89D8300AE937900B3998100DFC7B500C6B4
          A300C4B4A700C8BDAF00B0A39500A99C8C00A19381005E503D00463825004234
          210030220F00211300002214010021130000382916009D8E7B00FBF4E300DAD0
          BE00C9BBA500C7B19800C7AC9200CAAD9200D5B89D00D4B99F00D2B9A500EAD6
          C400D6C6B600C7BAAA00CFBFB200C7B8A800C8BAA800CEC0AD00B8AA9800AA9C
          89009183710063554200382A17001507000045362300D0C1AE00FFFEED00DED4
          C200CEC0A900B9A48900CEB39800C4A68900D2B49700C9AC9100E3C8B300F2DD
          C800DAC8B700D6C8B600E8D8C800DECEBD00CEBFAC00C4B5A200D1C5B300C3B7
          A500B9AC9C00D4C8B600FFF1DF00E7D9C700BFAF9E00E6D6C500FFFFF200BEB4
          A200A89A8300AD987D00D4B99E00A7896C00B6967900C9AB9000FFE3CB00E4CD
          B700E4D0BE00F0E0CF00DECEBD00E3D2BF00E8D7C200B4A59200BFB2A200CDC3
          B200CCBFB100C6B9A900D4C5B500EADCCA00E8D8C700EFDFCE00F7F0DF00EDE3
          D100D8CAB300AA957A00AA8E7000A98A6B00D6B49600F5D5B800F7D9C000FFE9
          D300E9D3C100E2D1BE00F0DFCC00E9D8C500E8D5C000E7D6C300E0D3C300D4C9
          BB00786A5E0011040000CFBFB200ECDDCD00F3E3D300ECDCCC00FFFFEE00FFFA
          E800F5E7D000F4DFC400FFE3C500FFE2C300FCDABC00FFDFC200FFE9D000ECD1
          BC00ECD7C200F9E5D300E2D1BE00E9D8C300FFEDD800D7C6B100E9D9CC00CDC1
          B5009284780075675B00C8B8AB00DACABD00E7D7C700EFDFCF00}
        MaskColor = 16776948
      end
      item
        Image.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004614CBC68A62
          F3FFA583FFFF9B75FFFF9D77FFFFA681FFFFB08DFFFF8C64EBFF5828D3FF855C
          E8FFAE8BFEFFA782FFFF9E78FFFF9B75FFFFA583FFFF8960F3FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004715CC87754A
          E7FFA583FFFF9C77FFFF9C77FFFF9C77FFFFA07CFFFFA985FFFFAD8AFFFFAA86
          FFFFA17CFFFF9C77FFFF9C77FFFF9C77FFFFA684FFFF7045E4FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004715CC486032
          DAFFA380FFFF9D79FFFF9D78FFFFA27EFFFFB397FFFFC5AFFFFFC8B3FFFFC5AF
          FFFFB397FFFFA27EFFFF9D78FFFF9F7AFFFFA27FFFFF5929D6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004816CD094B1A
          CFFFA27EFEFFA481FFFFA27EFFFFBFA8FCFF968AB4FF747279FF6E6E6FFF7472
          79FF968AB4FFBFA8FCFFA380FFFFA784FFFF9D78FBFF4917CEFFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004917
          CEC38C66F3FFA280FFFFAB8CFFFF877AABFF585858FF585858FF585858FF5858
          58FF585858FF8578A7FFAC8CFFFFA380FFFF8259EEFF4917CEA5FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AF90FF004A18CF54501F
          D2FF9C77F7FFA685FFFFB294FFFF4D4A55FF414141FF414141FF414141FF4141
          41FF414141FF49474EFFB295FFFFA886FFFF9974F5FF4D1CD0FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004B19D0484F1DD2FF9973
          F3FFAE8CFFFFA886FFFFAA89FFFFAC8CFFFFAD8DFFFFAD8DFFFFAD8DFFFFAD8D
          FFFFAD8DFFFFAD8CFFFFAA89FFFFA887FFFFAE8EFFFF9974F4FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004C1AD1394D1BD2FF956FF1FFAF8E
          FFFFA888FFFFA786FFFFA786FFFFBAA0FFFFC7B2FFFFBAA0FFFFA786FFFFBAA0
          FFFFC7B2FFFFBAA0FFFFA786FFFFA786FFFFA988FFFFB08FFFFFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF004D1BD2244D1BD2A2906AEFFFB190FFFFAA89
          FFFFA887FFFFA887FFFFA887FFFFBCA2FFFF585858FFBCA2FFFFA887FFFFBCA2
          FFFF585858FFBCA2FFFFA887FFFFA887FFFFA887FFFFAB89FFFFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF004E1CD30F4E1CD3968861EBFFB292FFFFAB8BFFFFA988
          FFFFA988FFFFA988FFFFA988FFFFB193FFFF323232FFB193FFFFA988FFFFB193
          FFFF323232FFB193FFFFA988FFFFA988FFFFA988FFFFA988FFFFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF004F1DD4787D54E8FFC1A9FFFFD2C0FFFFD7C7FFFFD7C7
          FFFFD7C7FFFFD7C7FFFFCDB9FFFFB99FFFFFAD8DFFFFAA89FFFFAA89FFFFAA89
          FFFFAE8EFFFFB99DFFFFC6AFFFFFD7C7FFFFD7C7FFFFD7C7FFFFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00501ED50F501ED596501ED5FF501ED5FF501ED5FF501E
          D5FF501ED5FF501ED5FF501ED5FFA88BF6FFB396FFFFAA8AFFFFAA8AFFFFAA8A
          FFFFB295FFFFA889F8FF501ED5FF501ED5FF501ED5FF501ED5FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AF90FF00AF90FF00AF90
          FF00AF90FF00AF90FF00511FD65D7044E3FFB69AFFFFAE8EFFFFAC8BFFFFAD8D
          FFFFB497FFFF774CE6FF511FD657AF90FF00AF90FF00AF90FF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AF90FF00AF90FF00AF90
          FF00AF90FF00AF90FF00511FD6035220D6FFA686F9FFB396FFFFAC8CFFFFB395
          FFFFAB8BFCFF5220D6FF511FD603AF90FF00AF90FF00AF90FF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AF90FF00AF90FF00AF90
          FF00AF90FF00AF90FF00AF90FF005220D7727C52E8FFB89DFFFFAE8FFFFFB598
          FFFF845DEBFF5220D77BAF90FF00AF90FF00AF90FF00AF90FF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AF90FF00AF90FF00AF90
          FF00AF90FF00AF90FF00AF90FF005321D80C5827DAFFB194FDFFB89DFFFFB395
          FEFF5C2CDCFF5321D818AF90FF00AF90FF00AF90FF00AF90FF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AF90FF00AF90FF00AF90
          FF00AF90FF00AF90FF00AF90FF00AF90FF005321D8878660ECFFC6B1FFFF9571
          F2FF5321D8A5AF90FF00AF90FF00AF90FF00AF90FF00AF90FF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005422D91B5E2EDDFFC8B3FEFF6B3F
          E1FF5422D93CFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005523DA908660EAFF5523
          DA90FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005523DA065523DA6F5523
          DA06FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      end>
  end
  object cdsML: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMLAfterOpen
    Parameters = <>
    SQL.Strings = (
      'SELECT MTuuid,'#29289#26009#32534#30721','#29289#26009#21517#31216','#29289#26009#31867#21035','#21333#32791','#29289#26009#21333#20301','#38754#26009#21517#31216','#20811#37325','#38376#24133','
      '  '#24037#24207','#39068#33394','#33457#22411#32534#21495','#22788#29702','#36741#26009#22823#31867','#31614#23457#29366#24577','#26032#24314#20154','#26032#24314#26085#26399','#26356#26032#26085#26399','#26356#26032#20154',ID'
      'FROM '#29289#26009#32534#30721#24211
      'WHERE '#29289#26009#31867#21035'='#39#38754#26009#39
      'ORDER BY '#29289#26009#32534#30721' DESC,ID DESC')
    Left = 112
    Top = 80
  end
  object dsML: TDataSource
    DataSet = cdsML
    Left = 152
    Top = 80
  end
  object cdsFL: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsFLAfterOpen
    Parameters = <>
    SQL.Strings = (
      'SELECT MTuuid,'#29289#26009#32534#30721','#29289#26009#31867#21035','#36741#26009#22823#31867','#29289#26009#21517#31216','#20135#21697#35268#26684','#22806#22411#23610#23544','#39068#33394','#26448#36136','#21333#32791','
      '   '#29289#26009#21333#20301','#20379#24212#21830','#22791#27880','#31614#23457#29366#24577','#26032#24314#20154','#26032#24314#26085#26399','#26356#26032#26085#26399','#26356#26032#20154',ID'
      'FROM '#29289#26009#32534#30721#24211
      'WHERE '#29289#26009#31867#21035'='#39#36741#26009#39
      'ORDER BY '#29289#26009#32534#30721' DESC,ID DESC')
    Left = 112
    Top = 136
  end
  object dsFL: TDataSource
    DataSet = cdsFL
    Left = 152
    Top = 136
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 120
    Top = 256
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 248
    Top = 128
    object MnuF51: TMenuItem
      Caption = #21047#26032#25968#25454'(&F5)'
      ShortCut = 116
      OnClick = MnuF51Click
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object MnuExcel1: TMenuItem
      Caption = #20174'Excel'#23548#20837#29289#26009#24211#21644'BOM'#34920'(&I)'
      OnClick = MnuExcel1Click
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object mnuCopyAdd: TMenuItem
      Caption = #22797#21046#24182#26032#24314'(&N)'
      OnClick = mnuCopyAddClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object MnuDelSel: TMenuItem
      Caption = #21024#38500#25152#36873#35760#24405'(&D)'
      OnClick = MnuDelSelClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MnuRemake: TMenuItem
      Caption = #37325#26032#29983#25104#29289#26009#32534#30721#24182#21435#37325'(&R)'
      OnClick = MnuRemakeClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnureNew: TMenuItem
      Caption = #32500#25252#31354#30333#29289#26009#32534#30721'(&M)'
      OnClick = mnureNewClick
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object MnureAll: TMenuItem
      Caption = #37325#26032#29983#20135#25152#26377#30340'MD5'#30721'(&A)'
      OnClick = MnureAllClick
    end
  end
  object Dlg1: TOpenDialog
    DefaultExt = '.xlsx'
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xlsx;*.xls|'#25152#26377#25991#20214'(*.*)|*.*'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 336
    Top = 112
  end
end
