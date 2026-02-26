inherited FrmWeekPlanMng: TFrmWeekPlanMng
  Caption = #21608#29983#20135#35745#21010
  ClientHeight = 681
  ClientWidth = 1353
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1369
  ExplicitHeight = 720
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1353
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Caption = #35009#21098#21608#29983#20135#35745#21010
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = #26999#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1249
    object cxTab1: TcxTabControl
      Left = 2
      Top = 2
      Width = 207
      Height = 37
      Align = alLeft
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = #26999#20307
      Font.Style = [fsBold]
      ParentFont = False
      Style = 9
      TabIndex = 0
      TabOrder = 0
      Tabs.Strings = (
        #35009#21098
        #32541#32427
        #21253#35013)
      OnChange = cxTab1Change
      ClientRectBottom = 37
      ClientRectRight = 207
      ClientRectTop = 27
    end
  end
  object PnlTop: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1353
    Height = 42
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitWidth = 1249
    object Label1: TLabel
      Left = 180
      Top = 14
      Width = 48
      Height = 12
      Caption = #36215#22987#26085#26399
    end
    object Label2: TLabel
      Left = 364
      Top = 14
      Width = 48
      Height = 12
      Caption = #32467#26463#26085#26399
    end
    object BtnSee: TSpeedButton
      Tag = 99
      Left = 795
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #31435#21363#21047#26032
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnSeeClick
    end
    object BtnExport: TSpeedButton
      Tag = 99
      Left = 1019
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #23548#20986'(&E)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnExportClick
    end
    object BtnExit: TSpeedButton
      Tag = 99
      Left = 1131
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnExitClick
    end
    object BtnSave: TSpeedButton
      Tag = 99
      Left = 907
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #20445#23384'(^&S)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnSaveClick
    end
    object BtnAdd: TSpeedButton
      Left = 571
      Top = 14
      Width = 57
      Height = 22
      Cursor = crHandPoint
      Caption = #28155#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000003000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
        B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
      ParentFont = False
      OnClick = BtnAddClick
    end
    object BtnInsert: TSpeedButton
      Left = 635
      Top = 14
      Width = 57
      Height = 22
      Cursor = crHandPoint
      Caption = #25554#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FF000000000000000000000000FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
        FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
        FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        00000000000000000000000000000000FFFF00FFFF0000000000000000000000
        00000000FF00FFFF00FFFF00FFFF00FF00000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF000000FF00FFFF00FF000000000000
        00000000FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF000000FF00FFFF00FF00000000FFFF00000000000000000000000000000000
        FFFF00FFFF000000000000000000000000000000FF00FFFF00FF00000000FFFF
        00FFFF00FFFF00FFFF00FFFF00000000FFFF00FFFF00000000FFFF00FFFF0000
        00FF00FFFF00FFFF00FF00000000000000000000000000000000FFFF00000000
        FFFF00FFFF000000000000000000000000FF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
        0000000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00000000FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
        0000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      OnClick = BtnInsertClick
    end
    object BtnDel: TSpeedButton
      Left = 699
      Top = 14
      Width = 57
      Height = 22
      Cursor = crHandPoint
      Caption = #21024#38500
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFF99FFFFFFF99FFFF9999FFFFFF
        9FFFFFF999FFFFF9FFFFFFFF999FFF99FFFFFFFFF999999FFFFFFFFFFF9999FF
        FFFFFFFFFF9999FFFFFFFFFFF999999FFFFFFFF9999FFF99FFFFFF9999FFFFF9
        9FFFFF99FFFFFFFF99FFFFFFFFFFFFFFF9FFFFFFFFFFFFFFFFFF}
      ParentFont = False
      OnClick = BtnDelClick
    end
    object Label3: TLabel
      Left = 64
      Top = 15
      Width = 36
      Height = 12
      Caption = #24180'  '#31532
    end
    object Label4: TLabel
      Left = 150
      Top = 15
      Width = 12
      Height = 12
      Caption = #21608
    end
    object cxDateEdit1: TcxDateEdit
      Tag = 99
      Left = 233
      Top = 10
      Properties.ReadOnly = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      Properties.OnValidate = cxDateEdit1PropertiesValidate
      Style.Color = clWindow
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Tag = 99
      Left = 417
      Top = 10
      Properties.ReadOnly = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.OnCloseUp = cxDateEdit2PropertiesCloseUp
      Properties.OnValidate = cxDateEdit2PropertiesValidate
      Style.Color = clWindow
      TabOrder = 1
      Width = 121
    end
    object BoxYea: TcxSpinEdit
      Tag = 99
      Left = 8
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnChange = BoxYeaPropertiesChange
      TabOrder = 2
      Value = 2021
      Width = 49
    end
    object BoxWk: TcxSpinEdit
      Tag = 99
      Left = 106
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnChange = BoxWkPropertiesChange
      TabOrder = 3
      Value = 5
      Width = 39
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 83
    Width = 1353
    Height = 598
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1249
    ExplicitHeight = 544
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      OnFocusedItemChanged = View1FocusedItemChanged
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
          FieldName = #20135#21697#21517#31216
          Column = View1DDH
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day1
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day2
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day3
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day4
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day5
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day6
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1Day7
        end>
      DataController.Summary.SummaryGroups = <>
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
      OptionsView.HeaderHeight = 25
      OptionsView.Indicator = True
      OptionsView.BandHeaderHeight = 30
      Styles.Header = SvData.cxStyle11
      Styles.BandHeader = SvData.cxStyle11
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      Bands = <
        item
          Caption = #21830#21697#20449#24687
        end
        item
          Caption = #31532' 0 '#21608#29983#20135#35745#21010
        end>
      object View1XH: TcxGridDBBandedColumn
        DataBinding.FieldName = #39033#21495
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1GRP: TcxGridDBBandedColumn
        DataBinding.FieldName = #32452#21035
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1DDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1DDHPropertiesButtonClick
        Properties.OnValidate = View1DDHPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1MC: TcxGridDBBandedColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1HXPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 113
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1GG: TcxGridDBBandedColumn
        Caption = #20135#21697#23610#23544
        DataBinding.FieldName = #20135#21697#35268#26684
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1HXPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 131
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1HX: TcxGridDBBandedColumn
        Caption = #33457#22411
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1HXPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 146
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1SL: TcxGridDBBandedColumn
        Caption = #35746#21333#25968#37327
        DataBinding.FieldName = #25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1RQ: TcxGridDBBandedColumn
        Caption = #35746#21333#20132#26399
        DataBinding.FieldName = #20132#36135#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1Day1: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#19968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1Day2: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#20108
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1Day3: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#19977
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1Day4: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#22235
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1Day5: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#20116
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1Day6: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#20845
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1Day7: TcxGridDBBandedColumn
        DataBinding.FieldName = #26143#26399#26085
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1WkHJ: TcxGridDBBandedColumn
        DataBinding.FieldName = #21608#21512#35745
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1MEMO: TcxGridDBBandedColumn
        DataBinding.FieldName = #22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
        Position.BandIndex = 1
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 472
    Top = 320
    Width = 345
    Height = 137
    BevelInner = bvLowered
    Caption = #27491#22312#25171#24320#25968#25454#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #26999#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 64
    Top = 216
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    BeforePost = cdsMainBeforePost
    AfterPost = cdsMainAfterPost
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#21608#29983#20135#35745#21010
      'WHERE '#21608'=1'
      '  AND '#31867#22411'='#39#35009#21098#39
      'ORDER By '#39033#21495)
    Left = 208
    Top = 224
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 248
    Top = 224
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 120
    Top = 264
  end
end
