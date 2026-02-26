inherited FrmScglViewMX: TFrmScglViewMX
  Caption = #26597#35810#29983#20135#31649#29702#26085#25253#26126#32454
  ClientHeight = 627
  ClientWidth = 1120
  Font.Name = 'Khmer UI'
  ExplicitWidth = 1136
  ExplicitHeight = 666
  PixelsPerInch = 96
  TextHeight = 17
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1120
    Height = 65
    Caption = #32483#29255#20837#24211#26126#32454#26597#35810
    Align = alTop
    Alignment = taRightJustify
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -21
    Font.Name = 'Khmer UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object cxRGrp: TcxRadioGroup
      Left = 2
      Top = 2
      Align = alLeft
      Caption = #24037#33402#21517#31216
      ParentFont = False
      Properties.Columns = 8
      Properties.Items = <
        item
          Caption = #32483#29255#25490#21333#25968
        end
        item
          Caption = #35009#21098
        end
        item
          Caption = #32541#32427
        end
        item
          Caption = #38450#23576#34955
        end
        item
          Caption = #26816#39564
        end
        item
          Caption = #21253#35013
        end>
      ItemIndex = 0
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -12
      Style.Font.Name = 'Khmer UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      OnClick = cxRGrpClick
      Height = 61
      Width = 663
    end
  end
  object PnlCond: TAutoPanel [1]
    Left = 0
    Top = 65
    Width = 1120
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -14
    Font.Name = 'Khmer UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 41
    object Label1: TLabel
      Left = 4
      Top = 11
      Width = 56
      Height = 19
      Caption = #24320#22987#26085#26399
    end
    object Label2: TLabel
      Left = 186
      Top = 11
      Width = 56
      Height = 19
      Caption = #32467#26463#26085#26399
    end
    object lbl1: TLabel
      Left = 369
      Top = 11
      Width = 58
      Height = 19
      Alignment = taRightJustify
      Caption = #35746'  '#21333'  '#21495
      Layout = tlCenter
    end
    object btnSeeBtn: TSpeedButton
      Left = 711
      Top = 6
      Width = 65
      Height = 30
      Cursor = crHandPoint
      Caption = #26597#35810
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
      OnClick = btnSeeBtnClick
    end
    object btnExportBtn: TSpeedButton
      Left = 866
      Top = 6
      Width = 65
      Height = 30
      Cursor = crHandPoint
      Caption = #23548#20986
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000241CED241CED
        241CED241CED241CED241CED241CED241CED241CED241CED241CED241CED241C
        ED241CED241CED241CED241CED241CED241CED241CEDEDEAE770584070504060
        483070504070504070504070504070504087625A977D70241CED241CED241CED
        241CEDE4E0DB805840C07870705040604030B06860B06870C07070C07070C078
        80C08080C08080A07060241CED241CEDE4E0DB805840C07870E0D8D0A0786090
        7860A08070D0B8B0D0D0C0E0D8D0F0E0E0E0E0E0C07880B06860241CEDDBD5CF
        805840C07870D098A0E0D8D0A07860E0D0C0E0D0C0A07860B09080E0D0D0F0E0
        E0F0E0E0C08080B07070241CED805840B07070D09890F0E8F0E0D8D0A07860E0
        C8C0F0E0E0F0E8E0D0C0B0A07860E0D8D0F0E8E0D08890C07870241CEDAC8181
        C07880F0F8F0F0E8F0E0D8D0A08060E0C8C0F0E0E0F0F8F0F0E8F0F0F8F09078
        60F0E8F0D09090C07880241CEDB58078C07880F0F8F0F0E8F0E0D8D0B08070E0
        C8C0F0E0E0F0F8F0F0E8F0F0F8F0907860F0E8E0D09090D08880241CEDC08880
        C08080F0F8F0F0E8F0E0D8D0B08870E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0A078
        60F0E8E0D098A0D08890241CEDC08880C08080F0F8F0F0E8F0E0D8D0C09880E0
        C8C0F0E0E0F0F8F0F0E8F0F0F8F0A08060F0E8E0D098A0D09090241CEDD09090
        C08080F0F8F0F0E8F0E0D8D0D09880E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0B080
        70F0E0E0D098A0D098A0241CEDD09890C08880F0F8F0F0E8F0E0D0C0E0B8B0E0
        C8B0F0E0E0F0F8F0F0E8F0F0F8F0C08870E098A0E0A8B0FEFBFB241CEDD0A0A0
        C08880F0F8F0F0E8E0E0C0B0241CEDECD2CDD0B0A0D0A090F0F0F0F0F8F0C090
        70241CED241CED241CED241CEDE0B0B0D09080F0F8F0F0E8E0E2B597241CED24
        1CED241CEDEDD7C9C0B0A0D0A090D0A890241CED241CED241CED241CED241CED
        D0A090F0F8F0E4BA9DF3E9E3241CED241CED241CED241CED241CED241CED241C
        ED241CED241CED241CED241CED241CED241CEDE0B090FAF0EB241CED241CED24
        1CED241CED241CED241CED241CED241CED241CED241CED241CED}
      OnClick = btnExportBtnClick
    end
    object btnExitBtn: TSpeedButton
      Left = 1009
      Top = 6
      Width = 65
      Height = 30
      Cursor = crHandPoint
      Caption = #36864#20986
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      OnClick = btnExitBtnClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 62
      Top = 7
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 245
      Top = 7
      TabOrder = 1
      Width = 121
    end
    object DDHBox: TcxButtonEdit
      Left = 428
      Top = 7
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 2
      Width = 261
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 106
    Width = 1120
    Height = 521
    Align = alClient
    TabOrder = 2
    ExplicitTop = 82
    ExplicitHeight = 545
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMX
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849' 0 '#34892
          Kind = skCount
          FieldName = #35746#21333#21495
          Column = View1DDH
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #25104#21697#25968#37327
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #38754#26009#20986#24211#25968#37327
        end
        item
          Kind = skSum
          FieldName = #36864#24211#25968#37327
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #25968#37327
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #25195#30721#20837#24211#25968#37327
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandMoving = False
      OptionsCustomize.BandSizing = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.CellEndEllipsis = True
      OptionsView.NoDataToDisplayInfoText = '<'#30446#21069#27809#26377#25968#25454#35760#24405'>'
      OptionsView.Footer = True
      OptionsView.GridLineColor = clGrayText
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 40
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 20
      Bands = <
        item
          Caption = #20135#21697#20449#24687
          FixedKind = fkLeft
        end
        item
          Caption = #29983#20135#20449#24687
          Tag = 1
        end>
      object View1LDuuid: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = 'LDuuid'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1DDH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 73
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1CPBH: TcxGridDBBandedColumn
        Tag = 99
        Caption = #20135#21697#32534#21495
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1HXZWMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 181
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1CPGG: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1KS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#27454#24335
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taRightJustify
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1LLYS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25289#38142#39068#33394
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taRightJustify
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1LLCC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25289#38142#23610#23544
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1SL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object View1XPDH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #32483#29255#21333#32791
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object View1XPJHS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #32483#29255#35745#21010#25968
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object msgPnl: TAutoPanel [3]
    Left = 364
    Top = 173
    Width = 461
    Height = 113
    Caption = #27491#22312#22788#29702#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Visible = False
    object lblMsg: TLabel
      Left = 2
      Top = 91
      Width = 457
      Height = 20
      Align = alBottom
      Alignment = taCenter
      Caption = '+'
      ExplicitWidth = 11
    end
  end
  inherited ClassTimer: TTimer
    Interval = 500
  end
  object cdsMX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT '#35746#21333#21495','#23458#25143#20135#21697#32534#21495','#33457#22411#20013#25991#21517#31216','#20135#21697#35268#26684','#20135#21697#27454#24335','#25289#38142#39068#33394','#25289#38142#23610#23544','#36861#36394#30721','#35746#21333#25968#37327','#32483#29255#21333#32791','#32483#29255#35745#21010#25968 +
        ','#20837#24211#26085#26399','#20837#24211#29255#25968','#32483#33457#21333#20215','#20837#24211#32483#33457#37329#39069' FROM '#29983#20135'_'#32483#29255#25968'View '
      'WHERE (1=1) '
      '  AND CONVERT(VARCHAR(8),'#20837#24211#26085#26399',112)>='#39'00000000'#39
      '  AND CONVERT(VARCHAR(8),'#20837#24211#26085#26399',112)<='#39'20251218'#39
      '  AND ISNULL('#20837#24211#29255#25968',0)<>0 '
      'ORDER BY '#35746#21333#21495','#20837#24211#26085#26399)
    Left = 80
    Top = 240
  end
  object dsMX: TDataSource
    DataSet = cdsMX
    Left = 128
    Top = 240
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 200
    Top = 240
  end
end
