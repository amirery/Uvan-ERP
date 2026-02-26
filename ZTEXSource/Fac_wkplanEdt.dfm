inherited FrmFacwkplanedt: TFrmFacwkplanedt
  Caption = 'FrmFacwkplanedt'
  ClientHeight = 539
  ClientWidth = 809
  Font.Name = 'Khmer UI'
  ExplicitWidth = 825
  ExplicitHeight = 578
  PixelsPerInch = 96
  TextHeight = 17
  inherited AutoPanel1: TAutoPanel
    Width = 809
    Font.Name = 'Khmer UI'
    ParentFont = False
    ExplicitWidth = 809
    inherited Label1: TLabel
      Width = 55
      Height = 17
      ExplicitWidth = 55
      ExplicitHeight = 17
    end
    inherited TtlLbl: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 25
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 467
    Width = 809
    ExplicitTop = 607
    ExplicitWidth = 809
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited SaveBtn: TBitBtn
      Top = 4
      ExplicitTop = 4
    end
    inherited DelBtn: TBitBtn
      Top = 5
      ExplicitTop = 5
    end
    inherited PrintBtn: TBitBtn
      Top = 5
      ExplicitTop = 5
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 503
    Width = 809
    ExplicitTop = 643
    ExplicitWidth = 809
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  object PnlHdr: TAutoPanel [5]
    Left = 0
    Top = 35
    Width = 809
    Height = 38
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 5
    object LblWkDate: TLabel
      Left = 30
      Top = 13
      Width = 55
      Height = 17
      Caption = #35745#21010#26085#26399':'
    end
    object WkDateEdit1: TcxDateEdit
      Left = 86
      Top = 9
      Properties.OnCloseUp = WkDateEdit1PropertiesCloseUp
      TabOrder = 0
      Width = 121
    end
  end
  object PnlWork: TAutoPanel [6]
    Left = 0
    Top = 73
    Width = 809
    Height = 394
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 6
    ExplicitHeight = 534
    object PnlTool: TAutoPanel
      Tag = 99
      Left = 726
      Top = 2
      Width = 81
      Height = 390
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 0
      ExplicitHeight = 530
      object AppRecBtn: TSpeedButton
        Left = 6
        Top = 36
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #25253#20851#25968#25454#22797#21046#21040#20854#23427#25968#25454
        Caption = #22686#21152
        Flat = True
        Glyph.Data = {
          82020000424DB602000000000000B60000002800000010000000100000000100
          1000030000000002000000000000000000001000000000000000007C0000E003
          00001F0000000000000000008000008000000080800080000000800080008080
          0000C0C0C000808080000000FF0000FF000000FFFF00FF000000FF00FF00FFFF
          0000FFFFFF001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C00000000000000000000E07FE07F0000000000000000
          00001F7C1F7C1F7C1F7C0000E07FE07FE07FE07FE07FE07FE07FE07FE07FE07F
          00001F7C1F7C1F7C1F7C0000E07FE07FE07FE07FE07FE07FE07FE07FE07FE07F
          00001F7C1F7C1F7C1F7C00000000000000000000E07FE07F0000000000000000
          00001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C}
        ParentShowHint = False
        ShowHint = True
        OnClick = AppRecBtnClick
      end
      object DelRecBtn: TSpeedButton
        Left = 6
        Top = 57
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Caption = #21024#38500
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000003000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDD000000000000DDDD0CCCCCCCCCC0DDDD0CCCCCCCCC
          C0DDDD000000000000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
        OnClick = DelRecBtnClick
      end
      object UpRecBtn: TSpeedButton
        Left = 6
        Top = 82
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #23558#24403#21069#35760#24405#19978#31227
        Caption = #19978#31227
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          777777777777777777777777777777777777774CCCC777CCCCC7774CCCC777CC
          CCC77748000C7C00006777740000C00006777777460000086777777774600006
          7777777777460067777777777774667777777777777747777777777777774777
          7777777777777777777777777777777777777777777777777777}
        ParentShowHint = False
        ShowHint = True
        OnClick = UpRecBtnClick
      end
      object DnRecBtn: TSpeedButton
        Left = 5
        Top = 102
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #23558#24403#21069#35760#24405#19979#31227
        Caption = #19979#31227
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          04000000000080000000C40E0000C40E00001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777777777777777777777777777777777777777477777777777777747777
          7777777777664777777777777600647777777777600006477777777680000064
          77777760000C00004777760000C7C00084777CCCCC777CCCC4777CCCCC777CCC
          C477777777777777777777777777777777777777777777777777}
        ParentShowHint = False
        ShowHint = True
        OnClick = DnRecBtnClick
      end
      object InportRecBtn: TSpeedButton
        Left = 6
        Top = 11
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #20174#20854#20182#21333#25454#23548#20837#25968#25454
        Caption = #23548#20837
        Flat = True
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000EDEAE700705840007050400060483000705040007050
          400070504000705040007050400087625A00977D7000B29C9100000000000000
          000000000000E4E0DB0080584000C07870007050400060403000B0686000B068
          7000C0707000C0707000C0788000C0808000C0808000A0706000000000000000
          0000E4E0DB0080584000C0787000E0D8D000A078600090786000A0807000D0B8
          B000D0D0C000E0D8D000F0E0E000E0E0E000C0788000B068600000000000DBD5
          CF0080584000C0787000D098A000E0D8D000A0786000E0D0C000E0D0C000A078
          6000B0908000E0D0D000F0E0E000F0E0E000C0808000B0707000000000008058
          4000B0707000D0989000F0E8F000E0D8D000A0786000E0C8C000F0E0E000F0E8
          E000D0C0B000A0786000E0D8D000F0E8E000D0889000C078700000000000AC81
          8100C0788000F0F8F000F0E8F000E0D8D000A0806000E0C8C000F0E0E000F0F8
          F000F0E8F000F0F8F00090786000F0E8F000D0909000C078800000000000B580
          7800C0788000F0F8F000F0E8F000E0D8D000B0807000E0C8C000F0E0E000F0F8
          F000F0E8F000F0F8F00090786000F0E8E000D0909000D088800000000000C088
          8000C0808000F0F8F000F0E8F000E0D8D000B0887000E0C8C000F0E0E000F0F8
          F000F0E8F000F0F8F000A0786000F0E8E000D098A000D088900000000000C088
          8000C0808000F0F8F000F0E8F000E0D8D000C0988000E0C8C000F0E0E000F0F8
          F000F0E8F000F0F8F000A0806000F0E8E000D098A000D090900000000000D090
          9000C0808000F0F8F000F0E8F000E0D8D000D0988000E0C8C000F0E0E000F0F8
          F000F0E8F000F0F8F000B0807000F0E0E000D098A000D098A00000000000D098
          9000C0888000F0F8F000F0E8F000E0D0C000E0B8B000E0C8B000F0E0E000F0F8
          F000F0E8F000F0F8F000C0887000E098A000E0A8B000FEFBFB0000000000D0A0
          A000C0888000F0F8F000F0E8E000E0C0B00000000000ECD2CD00D0B0A000D0A0
          9000F0F0F000F0F8F000C090700000000000000000000000000000000000E0B0
          B000D0908000F0F8F000F0E8E000E2B59700000000000000000000000000EDD7
          C900C0B0A000D0A09000D0A89000000000000000000000000000000000000000
          0000D0A09000F0F8F000E4BA9D00F3E9E3000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000E0B09000FAF0EB00000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        ParentShowHint = False
        ShowHint = True
        OnClick = InportRecBtnClick
      end
      object btnExport: TSpeedButton
        Left = 6
        Top = 335
        Width = 72
        Height = 51
        Cursor = crHandPoint
        Caption = #23548#20986
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
          000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
          0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
          080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
    end
    object cxGrid1: TcxGrid
      Left = 2
      Top = 2
      Width = 724
      Height = 390
      Align = alClient
      TabOrder = 1
      ExplicitHeight = 530
      object View1: TcxGridDBBandedTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsMain
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        OptionsView.BandHeaders = False
        OnColumnPosChanged = View1ColumnPosChanged
        OnColumnSizeChanged = View1ColumnSizeChanged
        Bands = <
          item
            Caption = 'SKU'
            FixedKind = fkLeft
          end
          item
            Caption = #20449#24687
          end>
        object View1XH: TcxGridDBBandedColumn
          DataBinding.FieldName = #39033#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 40
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object View1DDH: TcxGridDBBandedColumn
          DataBinding.FieldName = #35746#21333#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1DDHPropertiesButtonClick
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
        object View1XZ: TcxGridDBBandedColumn
          DataBinding.FieldName = #23567#32452
          PropertiesClassName = 'TcxComboBoxProperties'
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
          Caption = 'SKU'
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1SKUPropertiesButtonClick
          Properties.OnValidate = View1SKUPropertiesValidate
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
          DataBinding.FieldName = #20013#25991#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1MCPropertiesButtonClick
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 160
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object View1KS: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#27454#24335
          PropertiesClassName = 'TcxComboBoxProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object View1TM: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#26465#30721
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
        object View1SL: TcxGridDBBandedColumn
          DataBinding.FieldName = #25968#37327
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
        object View1CL: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#37327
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
        object View1JHS: TcxGridDBBandedColumn
          DataBinding.FieldName = #35745#21010#32483#29255#25968
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object View1LJS: TcxGridDBBandedColumn
          DataBinding.FieldName = #32483#29255#32047#35745#23436#25104#25968
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object View1PCS: TcxGridDBBandedColumn
          DataBinding.FieldName = #24403#22825#32483#29255#25490#20135#25968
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
        object View1DayWCS: TcxGridDBBandedColumn
          DataBinding.FieldName = #24403#22825#26816#39564#23436#25104#25968
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object View1GG: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object View1YS: TcxGridDBBandedColumn
          DataBinding.FieldName = #39068#33394
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 9
          Position.RowIndex = 0
        end
        object View1LLYS: TcxGridDBBandedColumn
          DataBinding.FieldName = #25289#38142#39068#33394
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
        object View1SB: TcxGridDBBandedColumn
          DataBinding.FieldName = #21830#26631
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
        object View1SB2: TcxGridDBBandedColumn
          DataBinding.FieldName = #21830#26631'2'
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
        object View1SB3: TcxGridDBBandedColumn
          DataBinding.FieldName = #21830#26631'3'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 13
          Position.RowIndex = 0
        end
        object View1SB4: TcxGridDBBandedColumn
          DataBinding.FieldName = #21830#26631'4'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 14
          Position.RowIndex = 0
        end
        object View1XIANH: TcxGridDBBandedColumn
          DataBinding.FieldName = #32447#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
          Position.BandIndex = 1
          Position.ColIndex = 15
          Position.RowIndex = 0
        end
        object View1ID: TcxGridDBBandedColumn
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
          Position.ColIndex = 16
          Position.RowIndex = 0
        end
      end
      object Lv1: TcxGridLevel
        GridView = View1
      end
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    AfterInsert = cdsMainAfterEdit
    AfterDelete = cdsMainAfterEdit
    SQL.Strings = (
      'SELECT A.*,B.'#32483#29255#25968' AS '#35745#21010#32483#29255#25968',B.'#20837#24211#32483#29255#25968' AS '#32483#29255#32047#35745#23436#25104#25968',C.'#24403#22825#26816#39564#23436#25104#25968' '
      'FROM J_'#36710#38388#24037#20316#26085#35745#21010' A'
      'LEFT JOIN '#29983#20135#20256#36882#21333#26126#32454#32483#29255'View B ON B.LDuuid=A.LDuuid'
      'LEFT JOIN '#29983#20135'_'#32483#29255#27599#26085#25968'View C ON C.LDuuid=A.LDuuid AND C.'#20837#24211#26085#26399'=A.'#26085#26399
      'WHERE A.'#25209#27425#21495'='#39'20250617'#39
      'ORDER BY A.'#39033#21495)
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.xlsx'
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xls;*.xlsx|'#25152#26377#25991#20214'(*.*)|*.*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 528
    Top = 272
  end
end
