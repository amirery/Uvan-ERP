object FrmSeeDaily: TFrmSeeDaily
  Left = 82
  Top = 141
  Caption = #26085#24535#26597#30475#22120
  ClientHeight = 362
  ClientWidth = 668
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnKeyUp = FormKeyUp
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 668
    Height = 37
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Bevel1: TBevel
      Left = 2
      Top = 2
      Width = 383
      Height = 33
      Align = alLeft
      Shape = bsRightLine
    end
    object Label1: TLabel
      Left = 7
      Top = 12
      Width = 30
      Height = 12
      Caption = #26085#26399':'
    end
    object Label2: TLabel
      Left = 131
      Top = 12
      Width = 18
      Height = 12
      Caption = #33267':'
    end
    object Label3: TLabel
      Left = 245
      Top = 12
      Width = 42
      Height = 12
      Caption = #25805#20316#21592':'
    end
    object SeeBtn: TSpeedButton
      Left = 392
      Top = 8
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Caption = #21047#26032
      Flat = True
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777700000007777777777777777700000007777777777777777700000007700
        0000000000007000000077777777777777777000000077000000000000007000
        0000777777777777777770000000770000000000000070000000777777777777
        7777700000007700000000000000700000007777777777777777700000007700
        0000000000007000000077777777777777777000000077000000000000007000
        0000777777777777777770000000777777777777777770000000777777777777
        777770000000}
      OnClick = SeeBtnClick
    end
    object DelBtn: TSpeedButton
      Left = 484
      Top = 8
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Caption = #21024#38500
      Enabled = False
      Flat = True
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
      OnClick = DelBtnClick
    end
    object SpeedButton2: TSpeedButton
      Left = 576
      Top = 8
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Caption = #36864#20986
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      OnClick = SpeedButton2Click
    end
    object Date1: TcxDateEdit
      Left = 38
      Top = 8
      TabOrder = 0
      Width = 90
    end
    object Date2: TcxDateEdit
      Left = 149
      Top = 8
      TabOrder = 1
      Width = 90
    end
    object CxMan: TcxMRUEdit
      Left = 285
      Top = 8
      Properties.ShowEllipsis = False
      TabOrder = 2
      Width = 92
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 37
    Width = 668
    Height = 325
    Align = alClient
    TabOrder = 1
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = QryDailys
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1CZ: TcxGridDBColumn
        DataBinding.FieldName = #25805#20316
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 195
      end
      object View1RQ: TcxGridDBColumn
        DataBinding.FieldName = #26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1CZY: TcxGridDBColumn
        DataBinding.FieldName = #25805#20316#21592
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1B: TcxGridDBColumn
        DataBinding.FieldName = #34920
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object View1HM: TcxGridDBColumn
        DataBinding.FieldName = #21495#30721
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1JSJ: TcxGridDBColumn
        DataBinding.FieldName = #35745#31639#26426
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 67
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object QryDaily: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = QryDailyAfterOpen
    AfterClose = QryDailyAfterClose
    Parameters = <>
    SQL.Strings = (
      'Select * From '#25805#20316#26085#24535' Where ID=0 Order By '#26085#26399' Desc')
    Left = 128
    Top = 152
  end
  object QryDailys: TDataSource
    DataSet = QryDaily
    Left = 168
    Top = 152
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 256
    Top = 152
  end
  object OpenTimer1: TTimer
    Interval = 1500
    OnTimer = OpenTimer1Timer
    Left = 336
    Top = 152
  end
end
