inherited FrmDscpKC: TFrmDscpKC
  Caption = #30005#21830#25104#21697#24211#23384
  ClientHeight = 713
  ClientWidth = 1281
  OnCloseQuery = FormCloseQuery
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 1297
  ExplicitHeight = 752
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1281
    Height = 39
    Align = alTop
    BevelInner = bvLowered
    Caption = #30005#21830#25104#21697#24211#23384
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object PnlCond: TAutoPanel [1]
    Left = 0
    Top = 39
    Width = 1281
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitLeft = 208
    ExplicitTop = 96
    ExplicitWidth = 185
    object SeeBtn: TSpeedButton
      Left = 487
      Top = 6
      Width = 90
      Height = 29
      Cursor = crHandPoint
      Caption = #21047#26032#25968#25454
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = SeeBtnClick
    end
    object AddRecBtn: TSpeedButton
      Tag = 102
      Left = 10
      Top = 16
      Width = 68
      Height = 19
      Cursor = crHandPoint
      Hint = #22312#24403#21069#34892#19979#19968#34892#22686#21152#19968#34892#35760#24405
      Caption = #22686#21152
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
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
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = AddRecBtnClick
    end
    object DelRecBtn: TSpeedButton
      Tag = 102
      Left = 88
      Top = 16
      Width = 68
      Height = 19
      Cursor = crHandPoint
      Caption = #21024#38500
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000003000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDD000000000000DDDD0CCCCCCCCCC0DDDD0CCCCCCCCC
        C0DDDD000000000000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
      ParentFont = False
      OnClick = DelRecBtnClick
    end
    object UpRecBtn: TSpeedButton
      Tag = 102
      Left = 166
      Top = 16
      Width = 68
      Height = 19
      Cursor = crHandPoint
      Hint = #31227#21160#24403#21069#34892#25968#25454
      Caption = #31227#21160
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00286E2D03256929AAFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF002D7533C0296F2ED2FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0038833EB9569D5EFF53995AFF2A712FFF266B2BFF2366
        27FF206223C01D5E2040FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF0042924AE960A768FF8DCD97FF8ACB94FF87CA91FF84C98EFF81C8
        8CFF60A768FF206324CC1D5F2140FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0043944BBB62A96AFF5DA465FF35803BFF317A36FF5197
        58FF82C88DFF5BA163FF21642599FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF004EA25709499C520245954CC2408F47D2FFFFFF00FFFFFF00327B
        38C22D7533FF296F2EFF256A2AE0FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0046974EACFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF0050A65903FFFFFF00FFFFFF0042924AAC3D8C
        4503FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF0061BD6CE05DB868FF5AB364FF56AD5FC2FFFFFF00FFFFFF00489A50D24394
        4BC23F8D46023A874109FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF0065C270998ECF97FFAAD9B1FF7AC383FF57AF61FF52A95CFF6FB778FF6BB3
        74FF45954CBBFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF0068C6734065C371CC94D29CFFABDAB2FFA8D9AFFFA5D8ADFFA2D6AAFF9FD5
        A7FF6CB474FF46974EDCFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF0068C7744066C472C063C06FFF60BC6BFF5DB767FF79C282FF75BE
        7EFF50A659B9FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005DB868D25AB3
        64C0FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0062BE6DAA5EB9
        6903FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = UpRecBtnClick
    end
    object ExportBtn: TSpeedButton
      Left = 711
      Top = 6
      Width = 90
      Height = 29
      Cursor = crHandPoint
      Caption = #23548#20986
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
      OnClick = ExportBtnClick
    end
    object ExitBtn: TSpeedButton
      Left = 1159
      Top = 6
      Width = 90
      Height = 29
      Cursor = crHandPoint
      Caption = #20851#38381
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      OnClick = ExitBtnClick
    end
    object PrnBtn: TSpeedButton
      Left = 935
      Top = 6
      Width = 90
      Height = 29
      Cursor = crHandPoint
      Caption = #25171#21360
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
      OnClick = PrnBtnClick
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 80
    Width = 1281
    Height = 633
    Align = alClient
    TabOrder = 2
    ExplicitLeft = 120
    ExplicitTop = 152
    ExplicitWidth = 250
    ExplicitHeight = 200
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CopyCaptionsToClipboard = False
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
      OptionsView.Indicator = True
      OptionsView.BandHeaders = False
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnPosChanged
      Bands = <
        item
          Caption = #22522#30784#20449#24687
          FixedKind = fkLeft
        end
        item
          Caption = #24211#23384#20449#24687
        end>
      object View1Line: TcxGridDBBandedColumn
        DataBinding.FieldName = #34892#21495
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 51
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1MC: TcxGridDBBandedColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 139
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1GG: TcxGridDBBandedColumn
        DataBinding.FieldName = #35268#26684
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 116
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1TM: TcxGridDBBandedColumn
        DataBinding.FieldName = #26465#24418#30721
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 133
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1ZXSL: TcxGridDBBandedColumn
        DataBinding.FieldName = #35013#31665#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1ZXSLPropertiesValidate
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
      object View1XS: TcxGridDBBandedColumn
        DataBinding.FieldName = #31665#25968
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1XSPropertiesValidate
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1SLPropertiesValidate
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
      object View1GW: TcxGridDBBandedColumn
        DataBinding.FieldName = #31665#37325
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1ZGW: TcxGridDBBandedColumn
        DataBinding.FieldName = #24635#31665#37325
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1XG: TcxGridDBBandedColumn
        DataBinding.FieldName = #31665#35268
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1XGPropertiesValidate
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
      object View1TJ: TcxGridDBBandedColumn
        DataBinding.FieldName = #20307#31215
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1DDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1YWY: TcxGridDBBandedColumn
        DataBinding.FieldName = #19994#21153#21592
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1KH: TcxGridDBBandedColumn
        DataBinding.FieldName = #23458#25143
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1YS: TcxGridDBBandedColumn
        DataBinding.FieldName = #39068#33394
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1KW: TcxGridDBBandedColumn
        DataBinding.FieldName = #24211#20301
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1JCXS: TcxGridDBBandedColumn
        DataBinding.FieldName = #36827#20179#31665#25968
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1JCXSPropertiesValidate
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
      object View1JCRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #36827#20179#26085#26399
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1CCXS: TcxGridDBBandedColumn
        DataBinding.FieldName = #20986#20179#31665#25968
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1CCXSPropertiesValidate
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
      object View1CCRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #20986#20179#26085#26399
        PropertiesClassName = 'TcxTextEditProperties'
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
      object View1JY: TcxGridDBBandedColumn
        DataBinding.FieldName = #32467#20313
        PropertiesClassName = 'TcxTextEditProperties'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object View1ZDY: TcxGridDBBandedColumn
        DataBinding.FieldName = #21046#21333#21592
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object View1ZDRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #21046#21333#26085#26399
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object View1XGR: TcxGridDBBandedColumn
        DataBinding.FieldName = #20462#25913#20154
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object View1XGRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #20462#25913#26085#26399
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 20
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
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 408
    Top = 208
    Width = 545
    Height = 145
    BevelInner = bvLowered
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'......'
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object PBar1: TProgressBar
      Left = 2
      Top = 126
      Width = 541
      Height = 17
      Align = alBottom
      TabOrder = 0
      ExplicitLeft = 136
      ExplicitTop = 120
      ExplicitWidth = 150
    end
  end
  inherited ClassTimer: TTimer
    Left = 16
    Top = 144
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterOpen = cdsMainAfterOpen
    BeforePost = cdsMainBeforePost
    OnNewRecord = cdsMainNewRecord
    OnFetchProgress = cdsMainFetchProgress
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#30005#21830#25104#21697#24211#23384#34920
      'ORDER BY '#34892#21495)
    Left = 323
    Top = 246
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 355
    Top = 246
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 104
    Top = 144
  end
  object PMExport: TPopupMenu
    Left = 800
    Top = 112
    object MnuGridEp: TMenuItem
      Caption = #23548#20986#34920#26684#26684#24335
      OnClick = MnuGridEpClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object MnuXDEp: TMenuItem
      Caption = #23548#20986#24211#23384#36755#20986#26684#24335
      OnClick = MnuXDEpClick
    end
  end
  object dlgSave1: TSaveDialog
    DefaultExt = 'Xlsx'
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xls*'
    Left = 240
    Top = 160
  end
end
