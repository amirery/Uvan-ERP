inherited FrmDDScCTDEdtPH: TFrmDDScCTDEdtPH
  Caption = #35746#21333#29983#20135#20256#36882#34920#32534#36753
  ClientHeight = 630
  ClientWidth = 833
  OnShow = FormShow
  ExplicitWidth = 849
  ExplicitHeight = 669
  PixelsPerInch = 96
  TextHeight = 12
  inherited MsgPnl: TAutoPanel [0]
    TabOrder = 2
  end
  inherited AutoPanel1: TAutoPanel [1]
    Width = 833
    BevelInner = bvLowered
    BevelOuter = bvNone
    ExplicitWidth = 833
    inherited Label1: TLabel
      Left = 634
      Caption = #20256#36882#21333#21495':'
      ExplicitLeft = 634
    end
    object SetGridBtn: TSpeedButton [2]
      Left = 245
      Top = 9
      Width = 23
      Height = 22
      Hint = #35774#32622#23545#24212#20135#21697#31867#22411#34920#26684#26684#24335
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777077777777
        0777777077777777077777707777777707770000000000000000777077777777
        0777777077777777077777707777777707777770777777770777777077777777
        0777777077777777077777707777777707770000000000000000777077777777
        0777777077777777077777707777777707777770777777770777}
      ParentShowHint = False
      ShowHint = True
      OnClick = SetGridBtnClick
    end
    object LblHtLx: TLabel [3]
      Left = 53
      Top = 13
      Width = 48
      Height = 12
      Caption = #26684#24335#31867#22411
    end
    inherited TtlLbl: TcxLabel
      Left = 338
      Top = 4
      Caption = #35746#21333#29983#20135#20256#36882#34920
      Style.IsFontAssigned = True
      ExplicitLeft = 338
      ExplicitTop = 4
      ExplicitWidth = 158
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Left = 688
      Style.Color = clWhite
      OnDblClick = NoBoxDblClick
      ExplicitLeft = 688
      ExplicitWidth = 129
      ExplicitHeight = 20
      Width = 129
    end
    object GslxBox: TcxDBLookupComboBox
      Left = 106
      Top = 10
      DataBinding.DataField = #26684#24335#31867#22411
      DataBinding.DataSource = dsMain
      Properties.KeyFieldNames = #24207#21495
      Properties.ListColumns = <
        item
          Width = 40
          FieldName = #24207#21495
        end
        item
          Width = 100
          FieldName = #26684#24335#31867#22411
        end>
      Properties.ListFieldIndex = 1
      Properties.ListSource = dsGSLX
      Properties.OnCloseUp = GslxBoxPropertiesCloseUp
      Properties.OnValidate = CPLxBoxPropertiesValidate
      TabOrder = 2
      OnEnter = GslxBoxEnter
      Width = 134
    end
  end
  inherited AutoPanel2: TAutoPanel [2]
    Top = 558
    Width = 833
    Color = 16776176
    TabOrder = 5
    ExplicitTop = 558
    ExplicitWidth = 833
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited PrintBtn: TBitBtn
      OnMouseDown = PrintBtnMouseDown
    end
  end
  object cxPage1: TcxPageControl [3]
    Left = 0
    Top = 134
    Width = 833
    Height = 424
    ActivePage = cxSheet4
    Align = alClient
    Style = 8
    TabOrder = 3
    ClientRectBottom = 424
    ClientRectRight = 833
    ClientRectTop = 23
    object cxSheet1: TcxTabSheet
      Caption = #21046#21697#26126#32454
      ImageIndex = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 770
        Height = 260
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnFocusedItemChanged = View1FocusedItemChanged
          DataController.DataSource = dsDtl
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465#35760#24405
              Kind = skCount
              FieldName = #20135#21697#32534#21495
              Column = View1CPBH
            end
            item
              Format = '0'
              Kind = skSum
              FieldName = #25968#37327
              Column = View1SL
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #20928#37325
              Column = View1NetWeight
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #27611#37325
              Column = View1Cweght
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
          OptionsCustomize.DataRowSizing = True
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.CellAutoHeight = True
          OptionsView.DataRowHeight = 40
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
          object View1CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View1CPBHPropertiesButtonClick
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1MLYQ: TcxGridDBColumn
            Caption = #38754#26009'/'#37324#26009
            DataBinding.FieldName = #38754#26009#35201#27714
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 165
          end
          object View1CPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1CJCC: TcxGridDBColumn
            Caption = #35009#29255#23610#23544
            DataBinding.FieldName = #35009#21098#23610#23544
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1SL: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1TianCL: TcxGridDBColumn
            DataBinding.FieldName = #22635#20805#26009
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1TCLiang: TcxGridDBColumn
            Caption = #22635#20805#37327'('#20811')'
            DataBinding.FieldName = #22635#20805#37327
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1GX: TcxGridDBColumn
            DataBinding.FieldName = #26588#22411
            PropertiesClassName = 'TcxComboBoxProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
          end
          object View1HGSL: TcxGridDBColumn
            DataBinding.FieldName = #36135#26588#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
          end
          object View1LFS: TcxGridDBColumn
            DataBinding.FieldName = #31435#26041#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            HeaderGlyphAlignmentVert = vaBottom
            Width = 80
          end
          object View1MXMemo: TcxGridDBColumn
            DataBinding.FieldName = #22791#27880
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 171
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1UPCode: TcxGridDBColumn
            DataBinding.FieldName = 'UPC'#30721
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1COLOR: TcxGridDBColumn
            DataBinding.FieldName = #39068#33394
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1XB: TcxGridDBColumn
            DataBinding.FieldName = #27927#26631
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View1XBPropertiesButtonClick
            Properties.OnValidate = View1XBPropertiesValidate
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1XBT: TcxGridDBColumn
            DataBinding.FieldName = #27927#26631#22270
            PropertiesClassName = 'TcxImageProperties'
            Properties.Caption = '<'#27927#26631#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1FLB: TcxGridDBColumn
            DataBinding.FieldName = #27861#24459#26631
            PropertiesClassName = 'TcxImageProperties'
            Properties.Caption = '<'#27861#24459#26631#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
          end
          object View1sfdw: TcxGridDBColumn
            DataBinding.FieldName = #26159#21542#23450#20301
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Items.Strings = (
              ' /'
              #26159
              #21542)
            Visible = False
            Width = 70
          end
          object View1HXMC: TcxGridDBColumn
            DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1HXGT: TcxGridDBColumn
            DataBinding.FieldName = #33457#22411#31295#22270
            PropertiesClassName = 'TcxImageProperties'
            Properties.Caption = '<'#33457#22411#31295#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1HXBH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1TM: TcxGridDBColumn
            DataBinding.FieldName = #24425#21345#21450#26465#30721
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1DZ: TcxGridDBColumn
            DataBinding.FieldName = #34955#23376
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1ZXSL: TcxGridDBColumn
            DataBinding.FieldName = #35013#31665#25968#37327
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1JGT: TcxGridDBColumn
            DataBinding.FieldName = #20215#26684#36148
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1KKSL: TcxGridDBColumn
            DataBinding.FieldName = #25335#25187#25968#37327
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1DBCL: TcxGridDBColumn
            DataBinding.FieldName = #24213#36793#22788#29702
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1MF: TcxGridDBColumn
            DataBinding.FieldName = #38376#24133
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1KZ: TcxGridDBColumn
            DataBinding.FieldName = #20811#37325
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
          object View1MLLX: TcxGridDBColumn
            DataBinding.FieldName = #38754#26009#31867#22411
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
          object View1MLGG: TcxGridDBColumn
            DataBinding.FieldName = #38754#26009#35268#26684
            PropertiesClassName = 'TcxComboBoxProperties'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1YL: TcxGridDBColumn
            DataBinding.FieldName = #29992#26009
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1SH: TcxGridDBColumn
            DataBinding.FieldName = #25439#32791
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00%'
            Properties.EditFormat = '0.00%'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1SouLiu: TcxGridDBColumn
            DataBinding.FieldName = #32553#29575
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00%'
            Properties.EditFormat = '0.00%'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1BoxSize: TcxGridDBColumn
            DataBinding.FieldName = #32440#31665#23610#23544
            Visible = False
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1Cweght: TcxGridDBColumn
            DataBinding.FieldName = #27611#37325
            Visible = False
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1NetWeight: TcxGridDBColumn
            DataBinding.FieldName = #20928#37325
            Visible = False
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
      object AutoPanel4: TAutoPanel
        Tag = 99
        Left = 770
        Top = 0
        Width = 63
        Height = 260
        Align = alRight
        BevelInner = bvLowered
        TabOrder = 1
        DesignSize = (
          63
          260)
        object SpeedButton1: TSpeedButton
          Left = 6
          Top = 119
          Width = 53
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
          OnClick = UpRecBtnClick
        end
        object SpeedButton2: TSpeedButton
          Left = 6
          Top = 144
          Width = 53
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
          OnClick = DnRecBtnClick
        end
        object BitBtn4: TBitBtn
          Left = 4
          Top = 36
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #26032#22686
          TabOrder = 1
          OnClick = BitBtn4Click
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
            FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
        object BitBtn5: TBitBtn
          Left = 6
          Top = 93
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #21024#38500
          TabOrder = 3
          OnClick = BitBtn2Click
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF0000000000FF000000FF000000FF000000FF000000FF000000FF00
            0000FF000000FF00000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
        object InportBtn: TBitBtn
          Left = 4
          Top = 10
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #23548#20837
          TabOrder = 0
          OnClick = InportBtnClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            04000000000080000000000000000000000010000000100000000B070F000482
            8400CC04CC0004DCDC003F4134006A0C6A00B98C8B00C5C8C900BC0D0E00967C
            7E0083676600425A5600B8B7B5002E2F2B00DBEDF100BC292900CCCCCCCC7C7C
            7C7CCDC0000B7CC7C7C7CAC0225B777C7C7CCDC025DECC7777C7CA6025B7FFC9
            6C7CCDC05DE988FFF677CBC05A7766E7E7C7C4C0DECC77CCCC7CCB609CC7CC7C
            77C7CBC6E7777C7C7C7CCD7BD449777CC7C7CA6011D4EA6E777CCDC03314688F
            8CC7CAC033147FFC6C7CCDC00004ECC777C7CCCCCCCCC77C7C7C}
        end
        object CopyAndNewBtn: TBitBtn
          Left = 6
          Top = 62
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #22797#21046
          TabOrder = 2
          OnClick = CopyAndNewBtnClick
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
        end
      end
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 260
        Align = alBottom
        Caption = #24635#22791#27880
        TabOrder = 2
        Height = 141
        Width = 833
        object BoxXBTPic: TcxDBImage
          Left = 595
          Top = 17
          Align = alRight
          DataBinding.DataField = #27927#26631#22270
          DataBinding.DataSource = dsDtl
          Properties.Caption = '<'#27927#26631#22270'>'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          TabOrder = 2
          OnDblClick = BoxXBTPicDblClick
          Height = 122
          Width = 236
        end
        object BZMemo: TcxDBMemo
          Left = 2
          Top = 17
          Align = alClient
          DataBinding.DataField = #22791#27880
          DataBinding.DataSource = dsMain
          Properties.ScrollBars = ssVertical
          TabOrder = 0
          Height = 122
          Width = 357
        end
        object BoxHXGTPic: TcxDBImage
          Left = 359
          Top = 17
          Align = alRight
          DataBinding.DataField = #33457#22411#31295#22270
          DataBinding.DataSource = dsDtl
          Properties.Caption = '<'#33457#22411#31295#22270'>'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          TabOrder = 1
          OnDblClick = BoxXBTPicDblClick
          Height = 122
          Width = 236
        end
        object LblHXGT: TStaticText
          Left = 384
          Top = 24
          Width = 52
          Height = 16
          Caption = #33457#22411#31295#22270
          Color = clWhite
          ParentColor = False
          TabOrder = 3
        end
        object LblXBT: TStaticText
          Left = 616
          Top = 24
          Width = 40
          Height = 16
          Caption = #27927#26631#22270
          Color = clWhite
          ParentColor = False
          TabOrder = 4
        end
      end
    end
    object cxSheet2: TcxTabSheet
      Caption = #20135#21697#35201#27714
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 0
        Width = 833
        Height = 401
        Align = alClient
        TabOrder = 0
        object Bevel1: TBevel
          Left = 5
          Top = 634
          Width = 806
          Height = 9
          Shape = bsTopLine
        end
        object PnlZGYQJSL: TAutoPanel
          Left = 0
          Top = 0
          Width = 812
          Height = 231
          Caption = #20570#24037#35201#27714#21450#31034#20363
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object PnlE: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 227
            Cursor = crHandPoint
            Align = alLeft
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnDblClick = PnlEDblClick
            object LblYQ: TLabel
              Left = 26
              Top = 51
              Width = 64
              Height = 105
              Cursor = crHandPoint
              Alignment = taCenter
              Caption = #20135#21697#35201#27714#13#10'&&'#13#10#24037#33402#35201#27714#13#10'&&'#13#10#20570#24037#35201#27714
              OnClick = LblYQClick
            end
          end
          object BoxZGYQ: TcxDBMemo
            Left = 115
            Top = 2
            Align = alClient
            DataBinding.DataField = #20570#24037#35201#27714
            DataBinding.DataSource = dsMain
            Properties.ScrollBars = ssVertical
            TabOrder = 1
            Height = 227
            Width = 695
          end
        end
        object PnlXBT: TAutoPanel
          Left = 0
          Top = 231
          Width = 812
          Height = 178
          Caption = #27927#26631#22270
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 1
          object PnlF: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 174
            Align = alLeft
            Caption = #24037#33402#22270
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object BoxZGYQPic: TcxDBImage
            Left = 115
            Top = 2
            Align = alClient
            DataBinding.DataField = #20570#24037#35201#27714#31034#20363#22270
            DataBinding.DataSource = dsMain
            Properties.Caption = '<'#31034#33402#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            TabOrder = 1
            OnDblClick = BoxZGYQPicDblClick
            Height = 174
            Width = 695
          end
        end
      end
    end
    object cxSheet3: TcxTabSheet
      Caption = #21046#21697#35013#31665#21333
      ImageIndex = 4
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object AutoPanel3: TAutoPanel
        Tag = 99
        Left = 770
        Top = 0
        Width = 63
        Height = 401
        Align = alRight
        BevelInner = bvLowered
        TabOrder = 1
        DesignSize = (
          63
          401)
        object SpeedButton3: TSpeedButton
          Left = 6
          Top = 119
          Width = 53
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
          OnClick = SpeedButton3Click
        end
        object SpeedButton4: TSpeedButton
          Left = 6
          Top = 144
          Width = 53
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
          OnClick = SpeedButton4Click
        end
        object BtnPkNew: TBitBtn
          Left = 4
          Top = 36
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #26032#22686
          TabOrder = 1
          OnClick = BtnPkNewClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
            FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
        object BtnPcDel: TBitBtn
          Left = 6
          Top = 92
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #21024#38500
          TabOrder = 3
          OnClick = BtnPcDelClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF0000000000FF000000FF000000FF000000FF000000FF000000FF00
            0000FF000000FF00000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
        object BtnPkCopy: TBitBtn
          Left = 6
          Top = 62
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #22797#21046
          TabOrder = 2
          OnClick = BtnPkCopyClick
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
        end
        object BtnImPort2: TBitBtn
          Left = 4
          Top = 10
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #23548#20837
          TabOrder = 0
          OnClick = BtnImPort2Click
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            04000000000080000000000000000000000010000000100000000B070F000482
            8400CC04CC0004DCDC003F4134006A0C6A00B98C8B00C5C8C900BC0D0E00967C
            7E0083676600425A5600B8B7B5002E2F2B00DBEDF100BC292900CCCCCCCC7C7C
            7C7CCDC0000B7CC7C7C7CAC0225B777C7C7CCDC025DECC7777C7CA6025B7FFC9
            6C7CCDC05DE988FFF677CBC05A7766E7E7C7C4C0DECC77CCCC7CCB609CC7CC7C
            77C7CBC6E7777C7C7C7CCD7BD449777CC7C7CA6011D4EA6E777CCDC03314688F
            8CC7CAC033147FFC6C7CCDC00004ECC777C7CCCCCCCCC77C7C7C}
        end
      end
      object cxGrid5: TcxGrid
        Left = 0
        Top = 0
        Width = 770
        Height = 401
        Align = alClient
        TabOrder = 0
        object View5: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsPackList
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              FieldName = #20135#21697#32534#21495
              Column = View5CPBH
            end
            item
              Kind = skSum
              FieldName = #25968#37327
              Column = View5SL
            end
            item
              Kind = skSum
              FieldName = #20307#31215
              Column = View5CBM
            end
            item
              Kind = skSum
              FieldName = #31665#25968
              Column = View5XiangShu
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
          OptionsCustomize.DataRowSizing = True
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.CellAutoHeight = True
          OptionsView.DataRowHeight = 20
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OnColumnPosChanged = View5ColumnPosChanged
          OnColumnSizeChanged = View5ColumnSizeChanged
          object View5XH: TcxGridDBColumn
            DataBinding.FieldName = #24207#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 47
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View5CPBHPropertiesButtonClick
            Properties.OnValidate = View5CPBHPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 96
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5KHCPBH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View5CPBHPropertiesButtonClick
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View5CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 117
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5XiangHao: TcxGridDBColumn
            DataBinding.FieldName = #31665#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5Color: TcxGridDBColumn
            Caption = #33394#21495
            DataBinding.FieldName = #39068#33394
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5CPGG: TcxGridDBColumn
            Caption = #35268#26684
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 96
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5DXS: TcxGridDBColumn
            Caption = #27599#31665#25968#37327
            DataBinding.FieldName = #21333#31665#25968
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View5MxSLPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 55
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5XiangShu: TcxGridDBColumn
            DataBinding.FieldName = #31665#25968
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View5XiangShuPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 59
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5SL: TcxGridDBColumn
            Caption = #24635#25968
            DataBinding.FieldName = #25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View5SLPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5DJGW: TcxGridDBColumn
            Caption = #21333#20010#27611#37325
            DataBinding.FieldName = #21333#20214#27611#37325
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 67
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5DJNW: TcxGridDBColumn
            Caption = #21333#20010#20928#37325
            DataBinding.FieldName = #21333#20214#20928#37325
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 55
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5BoxSize: TcxGridDBColumn
            DataBinding.FieldName = #32440#31665#23610#23544
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View5BoxSizePropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 94
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5CBM: TcxGridDBColumn
            DataBinding.FieldName = #20307#31215
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 67
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View5Memo: TcxGridDBColumn
            DataBinding.FieldName = #35013#31665#22791#27880
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 110
            OnHeaderClick = View1HXBHHeaderClick
          end
        end
        object lvZXD: TcxGridLevel
          GridView = View5
        end
      end
    end
    object cxSheet4: TcxTabSheet
      Caption = #21407#36741#26009#23450#39069#21333
      ImageIndex = 5
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid6: TcxGrid
        Left = 0
        Top = 0
        Width = 760
        Height = 401
        Align = alClient
        TabOrder = 0
        object View6: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsDingED
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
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
          OptionsCustomize.DataRowSizing = True
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.CellAutoHeight = True
          OptionsView.DataRowHeight = 20
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OnColumnPosChanged = View6ColumnPosChanged
          OnColumnSizeChanged = View6ColumnSizeChanged
          object View6XH: TcxGridDBColumn
            DataBinding.FieldName = #24207#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View6CPBH: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View6CPBHPropertiesButtonClick
            Properties.OnValidate = View6CPBHPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6CPMC: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6CPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6KHCPBH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 90
          end
          object View6JLDW: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327#21333#20301
            PropertiesClassName = 'TcxComboBoxProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6DES: TcxGridDBColumn
            DataBinding.FieldName = #23450#39069#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6MF: TcxGridDBColumn
            DataBinding.FieldName = #38376#24133
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 89
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6KZ: TcxGridDBColumn
            DataBinding.FieldName = #20811#37325
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6SJDHRQ: TcxGridDBColumn
            DataBinding.FieldName = #23454#38469#21040#36135#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6SJJCRQ: TcxGridDBColumn
            DataBinding.FieldName = #23454#38469#36827#20179#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6SJCCSL: TcxGridDBColumn
            DataBinding.FieldName = #23454#38469#20986#20179#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6LYR: TcxGridDBColumn
            DataBinding.FieldName = #39046#29992#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6LYRQ: TcxGridDBColumn
            DataBinding.FieldName = #39046#29992#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6Price: TcxGridDBColumn
            DataBinding.FieldName = #21333#20215
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6JHRQ: TcxGridDBColumn
            DataBinding.FieldName = #39044#35745#36827#36135#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6GYS: TcxGridDBColumn
            DataBinding.FieldName = #20379#24212#21830
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View6GYSPropertiesButtonClick
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6SFS: TcxGridDBColumn
            DataBinding.FieldName = #23454#21457#25968
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View6Memo: TcxGridDBColumn
            DataBinding.FieldName = #23450#39069#22791#27880
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
        end
        object Lv6: TcxGridLevel
          GridView = View6
        end
      end
      object AutoPanel5: TAutoPanel
        Tag = 99
        Left = 760
        Top = 0
        Width = 73
        Height = 401
        Align = alRight
        BevelInner = bvLowered
        TabOrder = 1
        DesignSize = (
          73
          401)
        object SpeedButton5: TSpeedButton
          Left = 7
          Top = 167
          Width = 62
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
          OnClick = SpeedButton5Click
        end
        object SpeedButton6: TSpeedButton
          Left = 7
          Top = 192
          Width = 62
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
          OnClick = SpeedButton6Click
        end
        object BtnDENew: TBitBtn
          Left = 7
          Top = 87
          Width = 62
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #26032#22686
          TabOrder = 1
          OnClick = BtnDENewClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
            FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
        object BtnDEDel: TBitBtn
          Left = 7
          Top = 139
          Width = 62
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #21024#38500
          TabOrder = 3
          OnClick = BtnDEDelClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF0000000000FF000000FF000000FF000000FF000000FF000000FF00
            0000FF000000FF00000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
        object BtnDECopy: TBitBtn
          Left = 7
          Top = 113
          Width = 62
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #22797#21046
          TabOrder = 2
          OnClick = BtnDECopyClick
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
        end
        object BtnFromML: TBitBtn
          Left = 7
          Top = 26
          Width = 62
          Height = 20
          Hint = #20174#38754#26009#35745#21010#20013#23548#20837
          Anchors = [akTop, akRight]
          Caption = #23548#20837'1'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = BtnFromMLClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
            FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00000000000000000000000000000000000000FF00000000000000
            00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        end
      end
    end
    object cxTabAttach: TcxTabSheet
      Caption = #20256#36882#21333#38468#20214
      ImageIndex = 5
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object PnlAttach: TAutoPanel
        Left = 0
        Top = 0
        Width = 833
        Height = 401
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object pnlTool: TAutoPanel
          Left = 2
          Top = 2
          Width = 829
          Height = 36
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object btnaddattach: TSpeedButton
            Left = 14
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '+ '#28155#21152#25991#20214
            Flat = True
            OnClick = btnaddattachClick
          end
          object btndelattach: TSpeedButton
            Left = 104
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '- '#21024#38500#25991#20214
            Flat = True
            OnClick = btndelattachClick
          end
          object btndownattach: TSpeedButton
            Left = 195
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '~ '#19979#36733#25991#20214
            Flat = True
            OnClick = btndownattachClick
          end
        end
        object lstAttach: TListBox
          Left = 2
          Top = 38
          Width = 829
          Height = 361
          Align = alClient
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ItemHeight = 12
          TabOrder = 1
          OnDblClick = lstAttachDblClick
        end
      end
    end
  end
  object PnlHdr: TAutoPanel [4]
    Left = 0
    Top = 35
    Width = 833
    Height = 99
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 1
    object StaticText15: TLabel
      Left = 221
      Top = 6
      Width = 60
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #23458#25143#35746#21333#21495
      ParentBiDiMode = False
    end
    object StaticText16: TLabel
      Left = 467
      Top = 8
      Width = 36
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #19979#21333#20154
      ParentBiDiMode = False
    end
    object StaticText17: TLabel
      Left = 34
      Top = 29
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #20135#21697#21517#31216
      ParentBiDiMode = False
    end
    object StaticText18: TLabel
      Left = 467
      Top = 29
      Width = 36
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #24635#25968#37327
      ParentBiDiMode = False
    end
    object StaticText19: TLabel
      Left = 34
      Top = 51
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #19979#21333#26085#26399
      ParentBiDiMode = False
    end
    object StaticText20: TLabel
      Left = 455
      Top = 51
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #20132#36135#26085#26399
      ParentBiDiMode = False
    end
    object StaticText1: TLabel
      Left = 46
      Top = 6
      Width = 36
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #35746#21333#21495
      ParentBiDiMode = False
    end
    object StaticText2: TLabel
      Left = 58
      Top = 73
      Width = 24
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #27454#21495
      ParentBiDiMode = False
    end
    object StaticText3: TLabel
      Left = 455
      Top = 73
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #25968#37327#35201#27714
      ParentBiDiMode = False
    end
    object Label2: TLabel
      Left = 650
      Top = 9
      Width = 36
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #29702#21333#20154
      ParentBiDiMode = False
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 288
      Top = 5
      DataBinding.DataField = #23458#25143#35746#21333#21495
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 107
    end
    object XDRBox: TcxDBComboBox
      Left = 507
      Top = 5
      DataBinding.DataField = #19979#21333#20154
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 126
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 86
      Top = 27
      DataBinding.DataField = #20135#21697#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 309
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 507
      Top = 27
      DataBinding.DataField = #24635#25968#37327
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 309
    end
    object cxDBDateEdit3: TcxDBDateEdit
      Left = 86
      Top = 49
      DataBinding.DataField = #19979#21333#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 309
    end
    object cxDBDateEdit4: TcxDBDateEdit
      Left = 507
      Top = 49
      DataBinding.DataField = #20132#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 309
    end
    object DDHBox: TcxDBButtonEdit
      Left = 86
      Top = 5
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 0
      Width = 121
    end
    object cxDBMemo1: TcxDBMemo
      Left = 86
      Top = 72
      DataBinding.DataField = #38754#26009#35201#27714
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 20
      Width = 309
    end
    object cxDBMemo2: TcxDBMemo
      Left = 507
      Top = 72
      DataBinding.DataField = #25968#37327#35201#27714
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 9
      Height = 20
      Width = 309
    end
    object LDRYBox: TcxDBComboBox
      Left = 690
      Top = 6
      DataBinding.DataField = #29702#21333#20154#21592
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 126
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 594
    Width = 833
    TabOrder = 6
    ExplicitTop = 594
    ExplicitWidth = 833
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 3
    end
  end
  inherited FrameSignRS1: TFrameSignRS
    TabOrder = 4
  end
  inherited ClassTimer: TTimer
    Left = 338
    Top = 365
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    AfterInsert = cdsMainAfterInsert
    BeforePost = cdsMainBeforePost
    AfterDelete = cdsMainAfterDelete
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333' Where ID=0')
    Left = 154
    Top = 229
  end
  inherited dsMain: TDataSource
    Left = 154
    Top = 261
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsDtlBeforePost
    BeforeDelete = cdsDtlBeforeDelete
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333#26126#32454'  Where ID=0')
    Left = 186
    Top = 229
  end
  inherited dsDtl: TDataSource
    Left = 186
    Top = 261
  end
  inherited OpenTimer: TTimer
    Left = 370
    Top = 365
  end
  inherited POPMustInPut: TPopupMenu
    Left = 370
    Top = 333
    inherited BaseClearGridMnu: TMenuItem
      Visible = False
    end
    inherited BaseSaveGridMnu: TMenuItem
      Visible = False
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object StopBatchMnu: TMenuItem
      Caption = #31105#27490#25209#37327#22797#21046#25968#25454
      OnClick = StopBatchMnuClick
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object SetGridMnu: TMenuItem
      Caption = #35774#32622#34920#26684#26684#24335
      OnClick = SetGridMnuClick
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object ClearGridMnu: TMenuItem
      Caption = #28165#38500#21382#21490#34920#26684#26684#24335
      OnClick = ClearGridMnuClick
    end
    object LoadGridMnu: TMenuItem
      Caption = #24674#22797#24403#21069#34920#26684#26684#24335
      OnClick = LoadGridMnuClick
    end
    object SaveGridMnu: TMenuItem
      Caption = #20445#23384#24403#21069#34920#26684#26684#24335
      OnClick = SaveGridMnuClick
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object mnuHG: TMenuItem
      Caption = #26174#31034#36135#26588#25968#25454
      OnClick = mnuHGClick
    end
  end
  inherited cxMenu1: TcxGridPopupMenu
    Left = 370
    Top = 269
  end
  object RMHXMX: TRMDBDataSet
    Left = 434
    Top = 333
  end
  object PopPrnMenu1: TPopupMenu
    Left = 338
    Top = 333
    object N1: TMenuItem
      Caption = #25171#21360#24403#21069#34920#26684
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #36873#25321#27169#26495#25171#21360
      OnClick = N2Click
    end
  end
  object FlashTimer: TTimer
    Enabled = False
    Interval = 500
    OnTimer = FlashTimerTimer
    Left = 402
    Top = 365
  end
  object cdsGSLX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#24207#21495','#26684#24335#31867#22411' From F_'#20256#36882#21333#26684#24335#31867#22411
      'Order By '#24207#21495)
    Left = 122
    Top = 229
  end
  object dsGSLX: TDataSource
    DataSet = cdsGSLX
    Left = 122
    Top = 261
  end
  object OpenPicDlg: TOpenPictureDialog
    DefaultExt = '.Jpg'
    Filter = 'JPEG Image File (*.jpg)|*.jpg|JPEG Image File (*.jpeg)|*.jpeg'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 466
    Top = 301
  end
  object RmSXB: TRMDBDataSet
    Left = 402
    Top = 333
  end
  object dlgOpen1: TOpenDialog
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Left = 434
    Top = 301
  end
  object dlgSave1: TSaveDialog
    Left = 466
    Top = 333
  end
  object cdsPackList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    BeforePost = cdsPackListBeforePost
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsPackListNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333'_'#35013#31665#21333'  Where '#29983#20135#20256#36882#21333#21495'='#39'PH190209'#39' Order By '#24207#21495' ASC')
    Left = 546
    Top = 237
  end
  object dsPackList: TDataSource
    DataSet = cdsPackList
    Left = 546
    Top = 269
  end
  object cdsDingED: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsPackListNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333'_'#23450#39069#21333'  Where ID=0 Order By '#24207#21495' ASC')
    Left = 586
    Top = 237
  end
  object dsDingED: TDataSource
    DataSet = cdsDingED
    Left = 586
    Top = 269
  end
  object pm1Attach: TPopupMenu
    OnPopup = pm1AttachPopup
    Left = 170
    Top = 413
    object mniO1: TMenuItem
      Caption = #25171#24320#25991#20214'(&O)'
      OnClick = lstAttachDblClick
    end
    object mniN7: TMenuItem
      Caption = '-'
    end
    object mniS1: TMenuItem
      Caption = #38468#20214#21478#23384#20026'(&S)'
      OnClick = btndownattachClick
    end
    object mniN8: TMenuItem
      Caption = '-'
    end
    object mniD1: TMenuItem
      Caption = #21024#38500#25991#20214'(&D)'
      OnClick = mniD1Click
    end
  end
end
