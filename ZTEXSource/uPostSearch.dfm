object FrmPostSearch: TFrmPostSearch
  Left = 84
  Top = 135
  Caption = #23492#26679#36164#26009#26597#35810
  ClientHeight = 366
  ClientWidth = 603
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 0
    Top = 181
    Width = 603
    Height = 3
    Cursor = crVSplit
    Align = alBottom
    ExplicitTop = 189
  end
  object PgtPanel1: TPgtPanel
    Left = 0
    Top = 35
    Width = 603
    Height = 146
    Performance = kspNoBuffer
    Transparent = False
    Align = alClient
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkRoll
    Color = clBtnFace
    Caption = #23492#26679#21333#21015#34920
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = False
    ShowCaption = True
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = False
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 1
    ExplicitHeight = 154
    NormalHeight = {00000000}
    object cxGrid: TcxGrid
      Left = 4
      Top = 24
      Width = 595
      Height = 118
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 126
      object View1: TcxGridDBTableView
        OnDblClick = View1DblClick
        NavigatorButtons.ConfirmDelete = False
        OnCellClick = View1CellClick
        DataController.DataSource = PostInfos
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
            FieldName = #37038#23492#21333#21495
            Column = View1YJDH
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
            FieldName = #37038#23492#21333#21495
            Column = View1YJDH
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        object View1YJDH: TcxGridDBColumn
          DataBinding.FieldName = #37038#23492#21333#21495
          Width = 100
        end
        object View1YJGS: TcxGridDBColumn
          DataBinding.FieldName = #37038#23492#20844#21496
          Width = 122
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          Width = 100
        end
        object View1SJRMC: TcxGridDBColumn
          DataBinding.FieldName = #25910#20214#20154#21517#31216
          Width = 115
        end
        object View1SJRGS: TcxGridDBColumn
          DataBinding.FieldName = #25910#20214#20154#20844#21496
          Width = 100
        end
        object View1JJRMC: TcxGridDBColumn
          DataBinding.FieldName = #23492#20214#20154#21517#31216
          Width = 87
        end
        object View1LRY: TcxGridDBColumn
          DataBinding.FieldName = #24405#20837#21592
          Width = 80
        end
      end
      object GridLevel: TcxGridLevel
        GridView = View1
      end
    end
  end
  object Panel2: TAutoPanel
    Left = 0
    Top = 0
    Width = 603
    Height = 35
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 0
    DesignSize = (
      603
      35)
    object MainBtn: TSpeedButton
      Left = 8
      Top = 7
      Width = 110
      Height = 22
      Cursor = crHandPoint
      AllowAllUp = True
      GroupIndex = 78
      Caption = #23450#20041#20027#34920#26597#35810#26465#20214
      ParentShowHint = False
      ShowHint = True
      OnMouseUp = MainBtnMouseUp
    end
    object SubBtn: TSpeedButton
      Left = 123
      Top = 7
      Width = 110
      Height = 22
      Cursor = crHandPoint
      AllowAllUp = True
      GroupIndex = 79
      Caption = #23450#20041#26679#21697#26597#35810#26465#20214
      ParentShowHint = False
      ShowHint = True
      OnMouseUp = SubBtnMouseUp
    end
    object ClearBtn: TSpeedButton
      Left = 240
      Top = 7
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Hint = #23558#25152#26377#35774#23450#30340#26465#20214#28165#38500
      Caption = #28165#38500#26465#20214
      Enabled = False
      Glyph.Data = {
        EE000000424DEE0000000000000076000000280000000F0000000F0000000100
        0400000000007800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDD0DDDDDDDDDDDDDDD0D000000D000000D0DDDDDDDDDDDDDDD0D000000D0000
        00D0DDDDDDDDDDDDDDD0D000000D000000D0DDDDDDDDDDDDDDD0D000000D0000
        00D0DDDDDDDDDDDDDDD0D000000D000000D0DDDDDDDDDDDDDDD0D000000D0000
        00D0DDDDDDDDDDDDDDD0DDDDDDDDDDDDDDD0}
      ParentShowHint = False
      ShowHint = True
      OnClick = ClearBtnClick
    end
    object BtnFind: TBitBtn
      Left = 361
      Top = 4
      Width = 93
      Height = 27
      Cursor = crHandPoint
      Anchors = [akTop]
      Caption = #25191#34892#26597#35810'(&S)'
      TabOrder = 0
      OnClick = BtnFindClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F000000EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01
        EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01
        EF01EF01EF01EF0100000000000000000000EF01EF01EF01EF01EF0100000000
        000000000000EF010000E07F000000000000EF01EF01EF01EF01EF010000FF7F
        000000000000EF010000FF7F000000000000EF01EF01EF01EF01EF010000E07F
        000000000000EF010000000000000000000000000000EF010000000000000000
        000000000000EF0100000000E07F000000000000000000000000E07F00000000
        000000000000EF0100000000FF7F000000000000EF0100000000FF7F00000000
        000000000000EF0100000000E07F000000000000EF0100000000E07F00000000
        000000000000EF01EF0100000000000000000000000000000000000000000000
        00000000EF01EF01EF01EF010000E07F000000000000EF010000E07F00000000
        0000EF01EF01EF01EF01EF0100000000000000000000EF010000000000000000
        0000EF01EF01EF01EF01EF01EF01000000000000EF01EF01EF01000000000000
        EF01EF01EF01EF01EF01EF01EF010000E07F0000EF01EF01EF010000E07F0000
        EF01EF01EF01EF01EF01EF01EF01000000000000EF01EF01EF01000000000000
        EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01EF01
        EF01EF01EF01}
    end
    object BtnClose: TBitBtn
      Left = 484
      Top = 4
      Width = 93
      Height = 27
      Cursor = crHandPoint
      Anchors = [akTop]
      Cancel = True
      Caption = #20851#38381'(&C)'
      TabOrder = 1
      OnClick = BtnCloseClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C2104210421042104210421041F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C210421046003EF3BEE37EE37EE37E70221042104
        1F7C1F7C1F7C1F7C1F7C21046003F143F13FF03FEF3BEF3BEF3BEE37ED33E702
        21041F7C1F7C1F7C21046003F347F24760032104210421042104E002EE37EE37
        E70221041F7C1F7C2104F54FF44BC01121041F7C1F7C1F7C1F7C2104C011EF3B
        EE3721041F7C21046003F54F600321041F7C1F7C210421041F7C1F7C2104E002
        EF3BE70221042104F753F65321041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F03FEF3B21042104F857F75721041F7C1F7C2104F17FF17F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F243F13F210421046003F857E00221041F7C1F7C210421041F7C1F7C21044002
        F347600321041F7C2104F857F757E00221041F7C1F7C1F7C1F7C2104C011F44B
        F34721041F7C1F7C21046003F857F757E00221041F7C1F7C21044002F54FF54F
        600321041F7C1F7C1F7C21046003F857F85721041F7C1F7C2104F653F6536003
        21041F7C1F7C1F7C1F7C1F7C21042104F85721041F7C1F7C2104F75721042104
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C210421041F7C1F7C210421041F7C1F7C
        1F7C1F7C1F7C}
    end
  end
  object PgtPanel2: TPgtPanel
    Left = 0
    Top = 184
    Width = 603
    Height = 182
    Performance = kspNoBuffer
    Transparent = False
    Align = alBottom
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkRoll
    Color = clBtnFace
    Caption = #26679#21697#23492#36865#28165#21333
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = True
    ShowCaption = True
    Button1Enabled = True
    Button2Enabled = True
    OnCaptionClick = PgtPanel2CaptionClick
    Button1Show = False
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 2
    ExplicitTop = 192
    NormalHeight = {00000000}
    object cxGrid2: TcxGrid
      Left = 4
      Top = 24
      Width = 595
      Height = 154
      Align = alClient
      TabOrder = 0
      object View2: TcxGridDBTableView
        OnDblClick = View2DblClick
        NavigatorButtons.ConfirmDelete = False
        OnCellClick = View2CellClick
        DataController.DataSource = PostMXs
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = #20849' 0 '#26465#35760#24405
            Kind = skCount
            Column = View2CPBH
          end
          item
            Kind = skSum
            FieldName = #25968#37327
            Column = View2SL
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849' 0 '#26465#35760#24405
            Kind = skCount
            Column = View2CPBH
          end
          item
            Kind = skSum
            FieldName = #25968#37327
            Column = View2SL
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        object View2YJDH: TcxGridDBColumn
          DataBinding.FieldName = #37038#23492#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2ZL: TcxGridDBColumn
          DataBinding.FieldName = #37325#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2BZ: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level2: TcxGridLevel
        GridView = View2
      end
    end
  end
  object PostInfos: TDataSource
    DataSet = PostInfo
    Left = 252
    Top = 77
  end
  object PostInfo: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * From '#26679#21697#34920)
    Left = 208
    Top = 77
  end
  object PostMX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * From '#26679#21697#26126#32454)
    Left = 208
    Top = 133
  end
  object PostMXs: TDataSource
    DataSet = PostMX
    Left = 252
    Top = 133
  end
  object Timer1: TTimer
    Interval = 500
    OnTimer = Timer1Timer
    Left = 104
    Top = 99
  end
  object GridMenu: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 336
    Top = 107
  end
end
