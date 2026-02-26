inherited FrmXSHTEdt: TFrmXSHTEdt
  Caption = #38144#21806#21512#21516#32534#36753
  ClientHeight = 579
  ClientWidth = 824
  OnShow = FormShow
  ExplicitWidth = 840
  ExplicitHeight = 618
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter [0]
    Left = 0
    Top = 370
    Width = 824
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitWidth = 78
  end
  inherited MsgPnl: TAutoPanel [1]
    TabOrder = 2
  end
  inherited AutoPanel1: TAutoPanel [2]
    Width = 824
    ExplicitWidth = 824
    inherited Label1: TLabel
      Left = 610
      Width = 48
      Caption = #21512' '#21516' '#21495
      ExplicitLeft = 610
      ExplicitWidth = 48
    end
    inherited QSImg: TImage
      Left = 35
      ExplicitLeft = 35
    end
    inherited TtlLbl: TcxLabel
      Left = 367
      Top = 4
      Caption = #38144#21806#21512#21516
      Style.IsFontAssigned = True
      ExplicitLeft = 367
      ExplicitTop = 4
      ExplicitWidth = 92
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Left = 663
      TabOrder = 2
      ExplicitLeft = 663
      ExplicitWidth = 130
      ExplicitHeight = 20
      Width = 130
    end
    object BoxHTLX: TcxDBComboBox
      Left = 238
      Top = 7
      DataBinding.DataField = #21512#21516#31867#22411
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 130
    end
  end
  inherited AutoPanel2: TAutoPanel [3]
    Top = 507
    Width = 824
    TabOrder = 6
    ExplicitTop = 507
    ExplicitWidth = 824
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited NewBtn: TBitBtn
      Top = 6
      TabOrder = 5
      ExplicitTop = 6
    end
    inherited SaveBtn: TBitBtn
      TabOrder = 1
    end
    inherited SaveAsBtn: TBitBtn
      TabOrder = 3
    end
    inherited ExitBtn: TBitBtn
      TabOrder = 4
    end
    inherited SubmitBtn: TBitBtn
      TabOrder = 2
    end
  end
  object PnlTop: TAutoPanel [4]
    Left = 0
    Top = 35
    Width = 824
    Height = 102
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 1
    object Label2: TLabel
      Left = 11
      Top = 9
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label3: TLabel
      Left = 11
      Top = 33
      Width = 48
      Height = 12
      Caption = #20080#26041#31616#31216
    end
    object Label4: TLabel
      Left = 212
      Top = 32
      Width = 48
      Height = 12
      Caption = #20080#25143#21517#31216
    end
    object Label5: TLabel
      Left = 610
      Top = 35
      Width = 48
      Height = 12
      Caption = #20080#26041#20195#34920
    end
    object Label6: TLabel
      Left = 212
      Top = 56
      Width = 48
      Height = 12
      Caption = #20080#26041#22320#22336
    end
    object Label7: TLabel
      Left = 11
      Top = 79
      Width = 48
      Height = 12
      Caption = #21334#26041#31616#31216
    end
    object Label8: TLabel
      Left = 212
      Top = 79
      Width = 48
      Height = 12
      Caption = #21334#26041#20195#34920
    end
    object Label9: TLabel
      Left = 610
      Top = 11
      Width = 48
      Height = 12
      Caption = #20132#36135#26085#26399
    end
    object Label10: TLabel
      Left = 411
      Top = 10
      Width = 48
      Height = 12
      Caption = #31614#35746#22320#22336
    end
    object Label11: TLabel
      Left = 212
      Top = 8
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label12: TLabel
      Left = 11
      Top = 56
      Width = 48
      Height = 12
      Caption = #20080#26041#30005#35805
    end
    object Label13: TLabel
      Left = 411
      Top = 79
      Width = 48
      Height = 12
      Caption = #21334#26041#30005#35805
    end
    object Label14: TLabel
      Left = 610
      Top = 57
      Width = 48
      Height = 12
      Caption = #38144#21806#24179#21488
    end
    object Label15: TLabel
      Left = 610
      Top = 81
      Width = 48
      Height = 12
      Caption = #19994' '#21153' '#21592
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 65
      Top = 5
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 130
    end
    object KHJCBox: TcxDBButtonEdit
      Left = 65
      Top = 29
      DataBinding.DataField = #20080#26041#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = GFJCBoxPropertiesButtonClick
      Properties.OnValidate = GFJCBoxPropertiesValidate
      TabOrder = 4
      Width = 130
    end
    object KHMCBox: TcxDBTextEdit
      Left = 266
      Top = 29
      DataBinding.DataField = #20080#26041#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 329
    end
    object KHDBBox: TcxDBTextEdit
      Left = 663
      Top = 29
      DataBinding.DataField = #20080#26041#20195#34920
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 130
    end
    object KHFaxBox: TcxDBTextEdit
      Left = 266
      Top = 52
      DataBinding.DataField = #20080#26041#22320#22336
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 329
    end
    object GSJCBox: TcxDBComboBox
      Left = 65
      Top = 76
      DataBinding.DataField = #21334#26041#31616#31216
      DataBinding.DataSource = dsMain
      Properties.OnValidate = XFJCBoxPropertiesValidate
      TabOrder = 10
      Width = 130
    end
    object GSDBBox: TcxDBComboBox
      Left = 266
      Top = 76
      DataBinding.DataField = #21334#26041#20195#34920
      DataBinding.DataSource = dsMain
      TabOrder = 11
      Width = 130
    end
    object JHRQBox: TcxDBDateEdit
      Left = 663
      Top = 5
      DataBinding.DataField = #20132#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 130
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 465
      Top = 5
      DataBinding.DataField = #31614#35746#22320#22336
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 130
    end
    object DDHBox: TcxDBButtonEdit
      Left = 266
      Top = 5
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 1
      Width = 130
    end
    object KHTexBox: TcxDBTextEdit
      Left = 65
      Top = 52
      DataBinding.DataField = #20080#26041#30005#35805
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 130
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 465
      Top = 76
      DataBinding.DataField = #21334#26041#30005#35805
      DataBinding.DataSource = dsMain
      TabOrder = 12
      Width = 130
    end
    object PTBox: TcxDBComboBox
      Left = 664
      Top = 52
      DataBinding.DataField = #38144#21806#24179#21488
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 130
    end
    object YWYBox: TcxDBComboBox
      Left = 664
      Top = 76
      DataBinding.DataField = #19994#21153#21592
      DataBinding.DataSource = dsMain
      TabOrder = 13
      Width = 130
    end
  end
  object PnlMx: TAutoPanel [5]
    Left = 0
    Top = 137
    Width = 824
    Height = 233
    AutoChildPosLeft = False
    AutoChildWidth = False
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 3
    object AutoPanel3: TAutoPanel
      Tag = 99
      Left = 751
      Top = 1
      Width = 72
      Height = 231
      Align = alRight
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 1
      object AppRecBtn: TSpeedButton
        Left = 4
        Top = 53
        Width = 65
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
        Left = 4
        Top = 74
        Width = 65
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
      object SortRecBtn: TSpeedButton
        Left = 4
        Top = 95
        Width = 65
        Height = 19
        Cursor = crHandPoint
        Hint = #23545#24403#21069#34920#30340#24207#21495#37325#26032#32452#21512
        Caption = #25490#24207
        Flat = True
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC00000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777700000007070000077777777700000007870555077777777700000007070
          5507777777777000000078705507747777777000000070705077444444777000
          0000787050777477777770000000707007777777777770000000787007777777
          7777700000007070777777777777700000007877777777777777700000007070
          0000777777777000000078703330774777777000000070703330744444777000
          0000787033307747777770000000707000007777777770000000777777777777
          777770000000}
        ParentShowHint = False
        ShowHint = True
        OnClick = SortRecBtnClick
      end
      object UpRecBtn: TSpeedButton
        Left = 4
        Top = 116
        Width = 65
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
        Left = 4
        Top = 137
        Width = 65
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
        Left = 4
        Top = 31
        Width = 65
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
        Visible = False
      end
      object btnFromExcel: TSpeedButton
        Left = 6
        Top = 6
        Width = 65
        Height = 19
        Cursor = crHandPoint
        Hint = #20174'Excel'#24341#20837#25968#25454
        Caption = #24341#20837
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
        OnClick = btnFromExcelClick
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 750
      Height = 231
      Align = alClient
      TabOrder = 0
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        OnFocusedItemChanged = View1FocusedItemChanged
        DataController.DataSource = dsDtl
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
            FieldName = #20135#21697#21517#31216
            Column = View1CPMC
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #25968#37327
            Column = View1SL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #37329#39069
            Column = View1JE
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsCustomize.DataRowSizing = True
        OptionsData.Appending = True
        OptionsSelection.CellMultiSelect = True
        OptionsView.NavigatorOffset = 10
        OptionsView.CellAutoHeight = True
        OptionsView.DataRowHeight = 20
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        OnColumnPosChanged = View1ColumnPosChanged
        OnColumnSizeChanged = View1ColumnPosChanged
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Styles.Content = SvData.cxStyle1
          Width = 40
          OnHeaderClick = View1XHHeaderClick
        end
        object View1CPBH: TcxGridDBColumn
          Caption = #20135#21697#32534#21495'(SKU)'
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPTM: TcxGridDBColumn
          Caption = #26465#24418#30721
          DataBinding.FieldName = #20135#21697#26465#30721
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1PMPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPMC: TcxGridDBColumn
          Caption = #33457#22411#20013#25991#21517#31216
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1PMPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Styles.Content = SvData.cxStyle1
          Width = 102
        end
        object View1Color: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          Caption = #35268#26684
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          Caption = #21333#20301
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZXSL: TcxGridDBColumn
          DataBinding.FieldName = #35013#31665#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1ZXSLPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XS: TcxGridDBColumn
          DataBinding.FieldName = #31665#25968
          PropertiesClassName = 'TcxTextEditProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1HSDJPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Properties.OnValidate = View1JEPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1LZM: TcxGridDBColumn
          DataBinding.FieldName = #27969#36716#30721
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  object GroupBox1: TGroupBox [6]
    Left = 0
    Top = 373
    Width = 824
    Height = 134
    Align = alClient
    Caption = #21512#21516#26465#27454'    ('#27880':'#21491#20987#40736#26631#21487#36733#20837#40664#35748#21512#21516#26465#27454')'
    TabOrder = 5
    OnMouseDown = GroupBox1MouseDown
    object TKMemo: TcxDBMemo
      Left = 2
      Top = 14
      Align = alClient
      DataBinding.DataField = #21512#21516#26465#27454
      DataBinding.DataSource = dsMain
      ParentFont = False
      PopupMenu = PopupMenu1
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = GB2312_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 118
      Width = 820
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 543
    Width = 824
    TabOrder = 7
    ExplicitTop = 543
    ExplicitWidth = 824
    inherited QSBtn: TBitBtn
      TabOrder = 1
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 2
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 3
    end
  end
  inherited FrameSignRS1: TFrameSignRS
    TabOrder = 4
  end
  inherited ClassTimer: TTimer
    Left = 462
    Top = 275
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * FROM '#38144#21806#21512#21516' Where ID=0')
    Left = 398
    Top = 243
  end
  inherited dsMain: TDataSource
    Left = 334
    Top = 275
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * from '#38144#21806#21512#21516#26126#32454' Where '#21512#21516#21495'='#39#39' ORDER BY '#24207#21495)
    Left = 366
    Top = 243
  end
  inherited dsDtl: TDataSource
    Left = 462
    Top = 243
  end
  inherited OpenTimer: TTimer
    Left = 22
    Top = 171
  end
  object PopupMenu1: TPopupMenu [15]
    Left = 430
    Top = 275
    object LoadTKMainMnu: TMenuItem
      Caption = #36733#20837#21512#21516#26465#27454'(&L)'
      object LoadTkMnu: TMenuItem
        Caption = #22383#24067'-'#21512#21516#26465#27454
        Hint = #22383#24067
        OnClick = LoadTkMnuClick
      end
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object SaveTKMnu: TMenuItem
      Caption = #20445#23384#20026#40664#35748#21512#21516#26465#27454'(&S)'
      OnClick = SaveTKMnuClick
    end
  end
  inherited POPMustInPut: TPopupMenu
    Left = 398
    Top = 275
    object StopBatchMnu: TMenuItem [1]
      Caption = #31105#27490#21333#20987#21015#26631#39064#25209#37327#22635#20889
      OnClick = StopBatchMnuClick
    end
    object N3: TMenuItem [2]
      Caption = '-'
    end
  end
  inherited cxMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    Left = 430
    Top = 243
  end
  inherited actlstPub1: TActionList
    Left = 334
    Top = 243
  end
  object dlgOpen1: TOpenDialog
    Filter = 'Excel'#25991#20214'(*.Xlsx)|*.xlsx;*.xls|'#25152#26377#25991#20214'(*.*)|*.*'
    FilterIndex = 0
    Left = 366
    Top = 275
  end
end
