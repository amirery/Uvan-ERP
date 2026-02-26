inherited FrmMLJGDEdt: TFrmMLJGDEdt
  Caption = #38754#26009#21152#24037#21333#32534#36753
  ClientHeight = 564
  ClientWidth = 807
  OnShow = FormShow
  ExplicitWidth = 823
  ExplicitHeight = 602
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 807
    ExplicitWidth = 807
    inherited TtlLbl: TcxLabel
      Left = 325
      Caption = #38754#26009#21152#24037#21333#32534#36753
      Style.IsFontAssigned = True
      ExplicitLeft = 325
      ExplicitWidth = 158
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 21
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 528
    Width = 807
    ExplicitTop = 528
    ExplicitWidth = 807
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  object AutoPanel3: TAutoPanel [2]
    Left = 0
    Top = 35
    Width = 807
    Height = 119
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 5
    object Label2: TLabel
      Left = 25
      Top = 8
      Width = 36
      Height = 12
      Caption = #35746#21333#21495
    end
    object Label3: TLabel
      Left = 237
      Top = 8
      Width = 24
      Height = 12
      Caption = #26085#26399
    end
    object Label4: TLabel
      Left = 436
      Top = 8
      Width = 24
      Height = 12
      Caption = #20132#26399
    end
    object Label5: TLabel
      Left = 614
      Top = 6
      Width = 48
      Height = 12
      Caption = #21253#35013#26041#24335
    end
    object Label6: TLabel
      Left = 13
      Top = 53
      Width = 48
      Height = 12
      Caption = #21697#36136#35201#27714
    end
    object Label7: TLabel
      Left = 412
      Top = 53
      Width = 48
      Height = 12
      Caption = #20215#26684#26465#27454
    end
    object Label8: TLabel
      Left = 614
      Top = 52
      Width = 48
      Height = 12
      Caption = #36816#36755#26041#24335
    end
    object Label9: TLabel
      Left = 13
      Top = 74
      Width = 48
      Height = 12
      Caption = #27880#24847#20107#39033
    end
    object Label10: TLabel
      Left = 412
      Top = 75
      Width = 48
      Height = 12
      Caption = #20854#20182#20107#39033
    end
    object Label11: TLabel
      Left = 13
      Top = 94
      Width = 48
      Height = 24
      Caption = #36865#36135#22320#22336#13#10#32852#31995#20154
    end
    object Label12: TLabel
      Left = 12
      Top = 30
      Width = 48
      Height = 12
      Caption = #21152#24037#21333#20301
    end
    object Label13: TLabel
      Left = 412
      Top = 30
      Width = 48
      Height = 12
      Caption = #32852#31995#30005#35805
    end
    object Label14: TLabel
      Left = 616
      Top = 30
      Width = 48
      Height = 12
      Caption = #20844#21496#25260#22836
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 64
      Top = 4
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 136
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 266
      Top = 4
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 136
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 463
      Top = 4
      DataBinding.DataField = #20132#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 136
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 665
      Top = 4
      DataBinding.DataField = #21253#35013#26041#24335
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 136
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 64
      Top = 49
      DataBinding.DataField = #21697#36136#35201#27714
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 338
    end
    object JJTKBox: TcxDBComboBox
      Left = 463
      Top = 49
      DataBinding.DataField = #20215#26684#26465#27454
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 136
    end
    object YSFSBox: TcxDBComboBox
      Left = 665
      Top = 48
      DataBinding.DataField = #36816#36755#26041#24335
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 136
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 64
      Top = 71
      DataBinding.DataField = #27880#24847#20107#39033
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 338
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 463
      Top = 72
      DataBinding.DataField = #20854#20182
      DataBinding.DataSource = dsMain
      TabOrder = 11
      Width = 338
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 64
      Top = 94
      DataBinding.DataField = #36865#36135#22320#22336#32852#31995#20154
      DataBinding.DataSource = dsMain
      TabOrder = 12
      Width = 737
    end
    object JGDWBox: TcxDBButtonEdit
      Left = 64
      Top = 26
      DataBinding.DataField = #21152#24037#21333#20301
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = cxDBButtonEdit1PropertiesButtonClick
      Properties.OnValidate = JGDWBoxPropertiesValidate
      TabOrder = 4
      Width = 338
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 463
      Top = 26
      DataBinding.DataField = #21152#24037#21333#20301#30005#35805
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 136
    end
    object GSTTBox: TcxDBComboBox
      Left = 665
      Top = 26
      DataBinding.DataField = #20844#21496#25260#22836
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 136
    end
  end
  object PnlMx: TAutoPanel [3]
    Left = 0
    Top = 154
    Width = 807
    Height = 338
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 6
    ExplicitHeight = 374
    object AutoPanel4: TAutoPanel
      Tag = 99
      Left = 711
      Top = 1
      Width = 95
      Height = 372
      Align = alRight
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 1
      object AppRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 6
        Width = 86
        Height = 19
        Cursor = crHandPoint
        Hint = #25253#20851#25968#25454#22797#21046#21040#20854#23427#25968#25454
        Caption = #22686#21152#19968#34892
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
        Tag = 102
        Left = 4
        Top = 50
        Width = 86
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
        Tag = 102
        Left = 4
        Top = 71
        Width = 86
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
        Tag = 102
        Left = 4
        Top = 92
        Width = 86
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
      end
      object DnRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 113
        Width = 86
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
      end
      object SpeedButton1: TSpeedButton
        Tag = 102
        Left = 5
        Top = 28
        Width = 86
        Height = 19
        Cursor = crHandPoint
        Hint = #25253#20851#25968#25454#22797#21046#21040#20854#23427#25968#25454
        Caption = #22797#21046#19968#34892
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
        OnClick = SpeedButton1Click
      end
      object cxDBImage1: TcxDBImage
        Left = 1
        Top = 168
        Align = alBottom
        DataBinding.DataField = #33457#22411#22270#29255
        DataBinding.DataSource = dsDtl
        Properties.Caption = '<'#33457#22411#22270#29255'>'
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        Properties.Stretch = True
        TabOrder = 0
        Height = 203
        Width = 93
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 710
      Height = 336
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 372
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsDtl
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
            Column = View1JGNY
          end
          item
            Kind = skSum
            FieldName = #25968#37327
            Column = View1SL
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
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 40
        end
        object View1JGNY: TcxGridDBColumn
          DataBinding.FieldName = #21152#24037#20869#23481
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 123
        end
        object View1HXBH: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1HXBHPropertiesButtonClick
          Properties.OnValidate = View1HXBHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MLGG: TcxGridDBColumn
          DataBinding.FieldName = #38754#26009#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 107
        end
        object View1HXMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1HXTP: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#22270#29255
          PropertiesClassName = 'TcxImageProperties'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 146
        end
        object View1HXYS: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 88
        end
        object View1BCPMF: TcxGridDBColumn
          DataBinding.FieldName = #21322#25104#21697#38376#24133
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1CPMF: TcxGridDBColumn
          DataBinding.FieldName = #25104#21697#38376#24133
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1SLFDFW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#28014#21160#33539#22260
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1MXBZ: TcxGridDBColumn
          DataBinding.FieldName = #26126#32454#22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1JGDH: TcxGridDBColumn
          DataBinding.FieldName = #21152#24037#21333#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 492
    Width = 807
    inherited QSBtn: TBitBtn
      TabOrder = 0
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 1
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 2
    end
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#38754#26009#21152#24037#21333#26126#32454
      'Where ID=0'
      'Order By '#24207#21495)
  end
end
