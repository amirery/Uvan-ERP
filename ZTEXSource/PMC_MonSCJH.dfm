inherited FrmPMCmonSCJH: TFrmPMCmonSCJH
  Caption = 'PMC '#26376#29983#20135#35745#21010#34920
  ClientHeight = 664
  ClientWidth = 1216
  OnShow = FormShow
  ExplicitWidth = 1232
  ExplicitHeight = 703
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1216
    Height = 41
    Caption = 'PMC '#26376#29983#20135#35745#21010#34920'(9'#26376#20221')'
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object PnlTool: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1216
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 8
      Top = 15
      Width = 48
      Height = 12
      Caption = #26085#26399' '#20174':'
    end
    object Label2: TLabel
      Left = 194
      Top = 15
      Width = 18
      Height = 12
      Caption = #33267':'
    end
    object lblDDH: TLabel
      Left = 352
      Top = 15
      Width = 42
      Height = 12
      Caption = #35746#21333#21495':'
    end
    object cxDateEdit1: TcxDateEdit
      Left = 60
      Top = 11
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      TabOrder = 3
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 218
      Top = 11
      Properties.OnCloseUp = cxDateEdit2PropertiesCloseUp
      TabOrder = 4
      Width = 121
    end
    object SeeBtn: TBitBtn
      Left = 547
      Top = 4
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #26597#35810'/'#21047#26032
      TabOrder = 0
      OnClick = SeeBtnClick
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
    object BtnExport: TBitBtn
      Left = 811
      Top = 6
      Width = 126
      Height = 31
      Cursor = crHandPoint
      Caption = #23548#20986#33267'Excel'
      TabOrder = 1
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
    object BtnExit: TBitBtn
      Left = 1027
      Top = 6
      Width = 126
      Height = 31
      Cursor = crHandPoint
      Caption = #20851#38381
      TabOrder = 2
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
    object BoxDDH: TcxButtonEdit
      Left = 400
      Top = 11
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxDDHPropertiesButtonClick
      TabOrder = 5
      Width = 121
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 82
    Width = 1216
    Height = 414
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      OnEditing = View1Editing
      OnFocusedItemChanged = View1FocusedItemChanged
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
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 38
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 36
      OptionsView.BandHeaderHeight = 26
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      Bands = <
        item
          Caption = #35746#21333
          FixedKind = fkLeft
          Tag = 99
        end
        item
          Caption = '0'#26376#20221
          Tag = 99
        end>
      object View1DDH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Options.CellMerging = True
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1CPMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#21517#31216
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1KHMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #23458#25143#21517#31216
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1CPLB: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#31867#21035
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1DDSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1scSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #23454#38469#29983#20135#25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 90
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1JQ: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35780#23457#20132#26399
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1SL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25968#37327
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1FAC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #24037#21378
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.Items.Strings = (
          #20869
          #22806)
        Properties.OnValidate = View1FACPropertiesValidate
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object View1GX: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #29942#39048#24037#24207
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.OnValidate = View1GXPropertiesValidate
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object View1ST: TcxGridDBBandedColumn
        Tag = 99
        Caption = #29983#20135'ST'#13#10'('#20998#38047')'
        DataBinding.FieldName = #29983#20135'ST'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.OnValidate = View1STPropertiesValidate
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object View1SQJY: TcxGridDBBandedColumn
        Tag = 99
        Caption = #19978#26376#32467#20313
        DataBinding.FieldName = #19978#26399#32467#20313
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object ViewDay01: TcxGridDBBandedColumn
        Caption = '1'#21495
        DataBinding.FieldName = 'D1001'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.OnValidate = ViewDay01PropertiesValidate
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1HJ: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #24635#35745
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1ID: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = 'ID'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 296
    Top = 200
    Width = 417
    Height = 113
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = GB2312_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  object cxGrid2: TcxGrid [4]
    Left = 0
    Top = 504
    Width = 1216
    Height = 160
    Align = alBottom
    TabOrder = 5
    object View2: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View2CustomDrawCell
      OnEditing = View2Editing
      OnFocusedItemChanged = View2FocusedItemChanged
      DataController.DataSource = dsFix
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 38
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 36
      OptionsView.BandHeaderHeight = 26
      OptionsView.BandHeaders = False
      Bands = <
        item
          Caption = #35746#21333
          FixedKind = fkLeft
          Tag = 99
        end
        item
          Caption = '0'#26376#20221
          Tag = 99
        end>
    end
    object Lv2: TcxGridLevel
      GridView = View2
    end
  end
  object cxSplitter1: TcxSplitter [5]
    Left = 0
    Top = 496
    Width = 1216
    Height = 8
    HotZoneClassName = 'TcxSimpleStyle'
    AlignSplitter = salBottom
    Control = cxGrid2
  end
  inherited ClassTimer: TTimer
    Interval = 300
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = cdsMainBeforePost
    CommandTimeout = 0
    Parameters = <>
    SQL.Strings = (
      'DBO.PMC'#26376#29983#20135#35745#21010#34920' '#39'20241001'#39','#39'20241031'#39','#39#39)
    Left = 385
    Top = 269
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 449
    Top = 269
  end
  object cdsFix: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = cdsMainBeforePost
    CommandTimeout = 0
    Parameters = <>
    SQL.Strings = (
      'DBO.PMC'#26376#29983#20135#35745#21010#34920' '#39'20241001'#39','#39'20241031'#39','#39#39)
    Left = 393
    Top = 573
  end
  object dsFix: TDataSource
    DataSet = cdsFix
    Left = 457
    Top = 573
  end
end
