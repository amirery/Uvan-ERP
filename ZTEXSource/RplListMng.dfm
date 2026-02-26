object FrmRptList: TFrmRptList
  Left = 147
  Top = 137
  BorderStyle = bsSingle
  Caption = #25253#34920#21015#34920#31649#29702#22120
  ClientHeight = 321
  ClientWidth = 540
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object cxGrid1: TcxGrid
    Left = 0
    Top = 0
    Width = 355
    Height = 321
    Align = alClient
    TabOrder = 0
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = RptLists
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnMoving = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 18
      OptionsData.Appending = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1ZJM: TcxGridDBColumn
        DataBinding.FieldName = #20027#38190#21517
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 91
      end
      object View1BBLB: TcxGridDBColumn
        DataBinding.FieldName = #25253#34920#21015#34920
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 222
      end
      object View1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 355
    Top = 0
    Width = 185
    Height = 321
    Align = alRight
    BevelInner = bvLowered
    TabOrder = 1
    object AutoPanel2: TAutoPanel
      Left = 2
      Top = 2
      Width = 181
      Height = 34
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object Label1: TLabel
        Left = 5
        Top = 11
        Width = 42
        Height = 12
        Caption = #20027#38190#21517':'
      end
      object NameBox: TcxDBTextEdit
        Left = 46
        Top = 8
        DataBinding.DataField = #20027#38190#21517
        DataBinding.DataSource = RptLists
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 0
        OnDblClick = NameBoxDblClick
        Width = 128
      end
    end
    object ListBox1: TListBox
      Left = 2
      Top = 36
      Width = 181
      Height = 216
      Align = alClient
      ItemHeight = 12
      TabOrder = 1
    end
    object AutoPanel3: TAutoPanel
      Left = 2
      Top = 252
      Width = 181
      Height = 31
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 2
      object SpeedButton1: TSpeedButton
        Left = 2
        Top = 5
        Width = 17
        Height = 22
        Cursor = crDrag
        Hint = #21521#19978#31227#21160
        Flat = True
        Glyph.Data = {
          DE000000424DDE0000000000000076000000280000000D0000000D0000000100
          0400000000006800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7000777777777777700077770000077770007777066607777000777706660777
          7000777706660777700070000666000070007706666666077000777066666077
          7000777706660777700077777060777770007777770777777000777777777777
          7000}
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 19
        Top = 5
        Width = 17
        Height = 22
        Cursor = crDrag
        Hint = #21521#19979#31227#21160
        Flat = True
        Glyph.Data = {
          DE000000424DDE0000000000000076000000280000000D0000000D0000000100
          0400000000006800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7000777777777777700077777707777770007777706077777000777706660777
          7000777066666077700077066666660770007000066600007000777706660777
          7000777706660777700077770666077770007777000007777000777777777777
          7000}
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton2Click
      end
      object SpeedButton3: TSpeedButton
        Left = 36
        Top = 5
        Width = 53
        Height = 22
        Cursor = crDrag
        Hint = #21152#20837#25991#20214
        Caption = '+'#25991#20214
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
        OnClick = SpeedButton3Click
      end
      object SpeedButton4: TSpeedButton
        Left = 89
        Top = 5
        Width = 53
        Height = 22
        Cursor = crDrag
        Hint = #21152#20837#25991#20214
        Caption = '+'#25991#23383
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000003000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
          DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
          B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
          DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton4Click
      end
      object DelBtn: TSpeedButton
        Left = 142
        Top = 5
        Width = 34
        Height = 22
        Cursor = crDrag
        Hint = #21152#20837#25991#20214
        Flat = True
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC00000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          777770000000777777777777777770000000777777777777770F700000007777
          0F777777777770000000777000F7777770F770000000777000F777770F777000
          00007777000F77700F777000000077777000F700F7777000000077777700000F
          7777700000007777777000F777777000000077777700000F7777700000007777
          7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
          00007700F7777777700F70000000777777777777777770000000777777777777
          777770000000}
        ParentShowHint = False
        ShowHint = True
        OnClick = DelBtnClick
      end
    end
    object AutoPanel4: TAutoPanel
      Left = 2
      Top = 283
      Width = 181
      Height = 36
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 3
      object SaveBtn: TBitBtn
        Left = 10
        Top = 6
        Width = 73
        Height = 25
        Cursor = crHandPoint
        Caption = #20445#23384'(&S)'
        Enabled = False
        TabOrder = 0
        OnClick = SaveBtnClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777770000000000007770330770000330777033077000033077703307700003
          30777033000000033077703333333333307770330000000330777030FFFFFFF0
          30777030FCCCCFF030777030FFCCCFF030777037FCCCCFF000777077CCCFCFF0
          8077777CCC777700007777CCC77777777777777C777777777777}
      end
      object ExitBtn: TBitBtn
        Left = 100
        Top = 6
        Width = 73
        Height = 25
        Cursor = crHandPoint
        Caption = #36864#20986'(&X)'
        TabOrder = 1
        OnClick = ExitBtnClick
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
    end
  end
  object RptList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = RptListAfterEdit
    AfterScroll = RptListAfterScroll
    Parameters = <>
    SQL.Strings = (
      'Select * From '#25171#21360#25253#34920#21015#34920' Order By '#20027#38190#21517)
    Left = 168
    Top = 128
  end
  object RptLists: TDataSource
    DataSet = RptList
    Left = 208
    Top = 128
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '.RMF'
    Filter = 'RMF'#25253#34920#27169#26495#25991#20214'|*.RMF'
    Left = 395
    Top = 120
  end
end
