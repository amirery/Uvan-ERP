inherited FrmKmMLMng: TFrmKmMLMng
  Caption = #26604#22484#23528#38754#26009#36319#36394
  ClientHeight = 557
  ClientWidth = 1271
  ExplicitWidth = 1287
  ExplicitHeight = 596
  PixelsPerInch = 96
  TextHeight = 12
  object PnlHead: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1271
    Height = 36
    Caption = #26604#22484#23528#38754#26009#36319#36394#34920
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object cxTab1: TcxTabControl [1]
    Left = 0
    Top = 537
    Width = 1271
    Height = 20
    Cursor = crHandPoint
    Align = alBottom
    Style = 10
    TabIndex = 0
    TabOrder = 4
    TabPosition = tpBottom
    Tabs.Strings = (
      #24179#26825#32466
      #22797#21512#24067
      #37324#24067)
    OnChange = cxTab1Change
    ClientRectBottom = 2
    ClientRectRight = 1271
    ClientRectTop = 0
  end
  object PnlTool: TAutoPanel [2]
    Left = 0
    Top = 36
    Width = 1271
    Height = 41
    AutoChildPosLeft = False
    AutoChildWidth = False
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object BtnSee: TBitBtn
      Left = 32
      Top = 6
      Width = 84
      Height = 29
      Cursor = crHandPoint
      Caption = #21047#26032#25968#25454
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    object BtnLoadExcel: TBitBtn
      Left = 160
      Top = 6
      Width = 84
      Height = 29
      Cursor = crHandPoint
      Hint = #23548#20837#26604#22484#23528#38754#26009#35745#21010
      Caption = #23548#20837#35745#21010
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BtnLoadExcelClick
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
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 77
    Width = 1271
    Height = 460
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = View1CellDblClick
      OnFocusedItemChanged = View1FocusedItemChanged
      DataController.DataSource = dsMLTJ
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnMoving = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandsQuickCustomization = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Bands = <
        item
          Caption = #21697#21517
          FixedKind = fkLeft
          Tag = 100
          Width = 89
        end
        item
          Caption = #39068#33394
          FixedKind = fkLeft
          Position.BandIndex = 0
          Position.ColIndex = 0
        end
        item
          Caption = #38376#24133
          FixedKind = fkLeft
          Position.BandIndex = 1
          Position.ColIndex = 0
        end
        item
          Caption = #20811#37325
          FixedKind = fkLeft
          Position.BandIndex = 2
          Position.ColIndex = 0
        end
        item
          Caption = #35745#21010#21512#35745#25968
          FixedKind = fkLeft
          Position.BandIndex = 3
          Position.ColIndex = 0
        end
        item
          Caption = #21021#22987#25968
          FixedKind = fkLeft
          Position.BandIndex = 4
          Position.ColIndex = 0
        end
        item
          Caption = #32047#35745#20837#24211#25968
          FixedKind = fkLeft
          Position.BandIndex = 5
          Position.ColIndex = 0
        end
        item
          Caption = #32047#35745#20986#24211#25968
          FixedKind = fkLeft
          Position.BandIndex = 6
          Position.ColIndex = 0
        end
        item
          Caption = #24211#23384#25968
          FixedKind = fkLeft
          Position.BandIndex = 7
          Position.ColIndex = 0
        end>
      object View1DDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [4]
    Left = 336
    Top = 192
    Width = 449
    Height = 145
    Caption = #27491#22312#22788#29702#25968#25454','#35831#31245#20505'......'
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -24
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
    object PBar1: TProgressBar
      Left = 2
      Top = 132
      Width = 445
      Height = 11
      Align = alBottom
      TabOrder = 0
    end
  end
  inherited ClassTimer: TTimer
    Left = 0
    Top = 0
  end
  object OpenTimer1: TTimer
    Interval = 400
    OnTimer = OpenTimer1Timer
    Left = 64
    Top = 8
  end
  object cdsMLTJ: TADOQuery
    Connection = SvData.ADOC
    Parameters = <>
    Left = 136
    Top = 288
  end
  object dsMLTJ: TDataSource
    DataSet = cdsMLTJ
    Left = 176
    Top = 288
  end
end
