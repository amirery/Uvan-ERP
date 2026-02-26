object FrmOpenTbl: TFrmOpenTbl
  Left = 130
  Top = 163
  Caption = #28165#21333#21015#34920
  ClientHeight = 314
  ClientWidth = 531
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object cxGrid1: TcxGrid
    Left = 0
    Top = 23
    Width = 531
    Height = 258
    Align = alClient
    TabOrder = 0
    ExplicitHeight = 266
    object View1: TcxGridDBTableView
      OnDblClick = OpenBTnClick
      NavigatorButtons.ConfirmDelete = False
      NavigatorButtons.First.Visible = False
      NavigatorButtons.Last.Visible = False
      NavigatorButtons.Insert.Visible = False
      NavigatorButtons.Delete.Visible = False
      NavigatorButtons.Edit.Visible = False
      NavigatorButtons.Post.Visible = False
      NavigatorButtons.Cancel.Visible = False
      NavigatorButtons.Refresh.Visible = False
      DataController.DataSource = QryLists
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Navigator = True
      OptionsView.NavigatorOffset = 10
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object Pnl: TAutoPanel
    Left = 0
    Top = 0
    Width = 531
    Height = 23
    Align = alTop
    Alignment = taLeftJustify
    BevelInner = bvLowered
    BevelOuter = bvNone
    Caption = #28165#21333#21015#34920
    Color = clGray
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 281
    Width = 531
    Height = 33
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    ExplicitTop = 289
    object BitBtn1: TBitBtn
      Left = 408
      Top = 4
      Width = 89
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381'(&C)'
      TabOrder = 0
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
    object OpenBTn: TBitBtn
      Left = 48
      Top = 5
      Width = 81
      Height = 25
      Cursor = crHandPoint
      Caption = #25171#24320'(O)'
      Enabled = False
      TabOrder = 1
      OnClick = OpenBTnClick
      Glyph.Data = {
        5A010000424D5A01000000000000760000002800000013000000130000000100
        040000000000E400000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        8888888000008888888888888888888000008800000000000000888000008800
        BFBFBBFBFBF08880000088070BFBFFBFBFBF08800000880B0FBFBBFBFBFB0880
        000088070BFBFFBFBFBF08800000880B70BFBBFBFBFBF08000008807B0FBFFBF
        BFBFB0800000880B700000000000008000008807B7B7BAEA0B08088000008800
        0B7B80AEA0800880000088888000880AEA0A08800000888888888880AEAE0880
        00008888888888880AEA08800000888888888880AEAE08800000888888888800
        000008800000888888888888888888800000888888888888888888800000}
    end
  end
  object QryList: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterOpen = QryListAfterOpen
    Parameters = <>
    Left = 136
    Top = 96
  end
  object QryLists: TDataSource
    DataSet = QryList
    Left = 176
    Top = 96
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 80
    Top = 72
  end
end
