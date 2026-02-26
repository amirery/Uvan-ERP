inherited FrmDDScCTDEdt: TFrmDDScCTDEdt
  Caption = #35746#21333#29983#20135#20256#36882#34920#32534#36753
  ClientHeight = 544
  ClientWidth = 822
  Color = 16776176
  ExplicitWidth = 838
  ExplicitHeight = 582
  PixelsPerInch = 96
  TextHeight = 12
  inherited TTLPnl: TAutoPanel
    Width = 822
    ExplicitWidth = 822
    inherited TtlLbl: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 92
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 508
    Width = 822
    Color = 16776176
    TabOrder = 2
    ExplicitTop = 511
    ExplicitWidth = 822
  end
  object cxPage1: TcxPageControl [2]
    Left = 0
    Top = 35
    Width = 822
    Height = 473
    ActivePage = TabCL
    Align = alClient
    Style = 8
    TabOrder = 1
    TabPosition = tpBottom
    ExplicitHeight = 476
    ClientRectBottom = 450
    ClientRectRight = 822
    ClientRectTop = 0
    object TabKD: TcxTabSheet
      Caption = #38752#22443
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxPageKD: TcxPageControl
        Left = 0
        Top = 0
        Width = 822
        Height = 453
        ActivePage = TabBaseKD
        Align = alClient
        Style = 8
        TabOrder = 0
        ClientRectBottom = 453
        ClientRectRight = 822
        ClientRectTop = 23
        object TabBaseKD: TcxTabSheet
          Caption = #38752#22443#35746#21333#20449#24687
          ImageIndex = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object ScrollBox1: TScrollBox
            Left = 0
            Top = 0
            Width = 822
            Height = 430
            Align = alClient
            TabOrder = 0
            object Bevel1: TBevel
              Left = 0
              Top = 800
              Width = 780
              Height = 10
              Shape = bsTopLine
            end
            object EdtPnl: TAutoPanel
              Left = 0
              Top = 0
              Width = 801
              Height = 810
              Align = alTop
              BevelInner = bvLowered
              BevelOuter = bvNone
              TabOrder = 0
              object StaticText1: TStaticText
                Left = 16
                Top = 9
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #35746#21333#21495
                ParentBiDiMode = False
                TabOrder = 2
              end
              object cxDBTextEdit1: TcxDBTextEdit
                Left = 119
                Top = 8
                DataBinding.DataField = #35746#21333#21495
                DataBinding.DataSource = dsMain
                TabOrder = 0
                Width = 276
              end
              object StaticText2: TStaticText
                Left = 394
                Top = 9
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #19979#21333#20154
                ParentBiDiMode = False
                TabOrder = 3
              end
              object cxDBComboBox1: TcxDBComboBox
                Left = 497
                Top = 8
                DataBinding.DataField = #19979#21333#20154
                DataBinding.DataSource = dsMain
                TabOrder = 1
                Width = 276
              end
              object StaticText3: TStaticText
                Left = 16
                Top = 27
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20135#21697#21517#31216
                ParentBiDiMode = False
                TabOrder = 6
              end
              object cxDBTextEdit2: TcxDBTextEdit
                Left = 119
                Top = 26
                DataBinding.DataField = #20135#21697#21517#31216
                DataBinding.DataSource = dsMain
                TabOrder = 4
                Width = 276
              end
              object StaticText4: TStaticText
                Left = 394
                Top = 27
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #24635#25968#37327
                ParentBiDiMode = False
                TabOrder = 7
              end
              object cxDBTextEdit3: TcxDBTextEdit
                Left = 497
                Top = 26
                DataBinding.DataField = #24635#25968#37327
                DataBinding.DataSource = dsMain
                TabOrder = 5
                Width = 276
              end
              object StaticText5: TStaticText
                Left = 16
                Top = 45
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #19979#21333#26085#26399
                ParentBiDiMode = False
                TabOrder = 10
              end
              object StaticText6: TStaticText
                Left = 394
                Top = 45
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20132#36135#26085#26399
                ParentBiDiMode = False
                TabOrder = 11
              end
              object cxDBDateEdit1: TcxDBDateEdit
                Left = 119
                Top = 44
                DataBinding.DataField = #19979#21333#26085#26399
                DataBinding.DataSource = dsMain
                TabOrder = 8
                Width = 276
              end
              object cxDBDateEdit2: TcxDBDateEdit
                Left = 497
                Top = 44
                DataBinding.DataField = #20132#36135#26085#26399
                DataBinding.DataSource = dsMain
                TabOrder = 9
                Width = 276
              end
              object StaticText7: TStaticText
                Left = 16
                Top = 63
                Width = 105
                Height = 29
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #38754#26009#35201#27714
                ParentBiDiMode = False
                TabOrder = 12
              end
              object StaticText8: TStaticText
                Left = 16
                Top = 91
                Width = 105
                Height = 195
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #36741#26009#26126#32454
                FocusControl = cxDBMemo1
                ParentBiDiMode = False
                TabOrder = 15
              end
              object cxDBMemo1: TcxDBMemo
                Left = 119
                Top = 90
                DataBinding.DataField = #25104#21697#21152#24037#36741#26009
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 14
                Height = 195
                Width = 654
              end
              object StaticText11: TStaticText
                Left = 16
                Top = 284
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #25968#37327#35201#27714
                ParentBiDiMode = False
                TabOrder = 17
              end
              object cxDBTextEdit5: TcxDBTextEdit
                Left = 119
                Top = 283
                DataBinding.DataField = #25968#37327#35201#27714
                DataBinding.DataSource = dsMain
                TabOrder = 16
                Width = 654
              end
              object StaticText12: TStaticText
                Left = 16
                Top = 303
                Width = 105
                Height = 179
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20570#24037#35201#27714#21450#31034#20363
                FocusControl = cxDBMemo4
                ParentBiDiMode = False
                TabOrder = 19
              end
              object cxDBMemo4: TcxDBMemo
                Left = 119
                Top = 302
                DataBinding.DataField = #20570#24037#35201#27714#21450#31034#20363
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 18
                Height = 179
                Width = 654
              end
              object cxDBMemo13: TcxDBMemo
                Left = 120
                Top = 64
                DataBinding.DataField = #38754#26009#35201#27714
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 13
                Height = 27
                Width = 654
              end
            end
          end
        end
        object TabMXKD: TcxTabSheet
          Caption = #38752#22443#33457#22411#26126#32454
          ImageIndex = 1
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object cxGrid1: TcxGrid
            Left = 0
            Top = 0
            Width = 765
            Height = 430
            Align = alClient
            TabOrder = 0
            object View1: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              DataController.DataSource = dsDtl
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = #20849'0'#26465#35760#24405
                  Kind = skCount
                  Column = View1CPMC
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
              OptionsData.Appending = True
              OptionsView.NavigatorOffset = 10
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object View1XH: TcxGridDBColumn
                DataBinding.FieldName = #24207#21495
                PropertiesClassName = 'TcxTextEditProperties'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 40
              end
              object View1CPMC: TcxGridDBColumn
                DataBinding.FieldName = #20135#21697#21517#31216
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View1BHMC: TcxGridDBColumn
                Caption = #32534#21495#21644#21517#31216
                DataBinding.FieldName = #33457#22411#21517#31216
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View1HXGT: TcxGridDBColumn
                DataBinding.FieldName = #33457#22411#31295#22270
                PropertiesClassName = 'TcxImageProperties'
                Properties.GraphicClassName = 'TJPEGImage'
                Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
                Properties.Stretch = True
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View1SL: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View1SLDW: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327#21333#20301
                PropertiesClassName = 'TcxComboBoxProperties'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 70
              end
              object View1CC: TcxGridDBColumn
                DataBinding.FieldName = #23610#23544
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View1TM: TcxGridDBColumn
                DataBinding.FieldName = #26465#30721
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View1QTYQ: TcxGridDBColumn
                DataBinding.FieldName = #20854#20182#35201#27714
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 109
              end
            end
            object Level1: TcxGridLevel
              GridView = View1
            end
          end
          object AutoPanel7: TAutoPanel
            Left = 765
            Top = 0
            Width = 57
            Height = 430
            Align = alRight
            BevelInner = bvLowered
            TabOrder = 1
            DesignSize = (
              57
              427)
            object Bevel2: TBevel
              Left = 2
              Top = 2
              Width = 53
              Height = 107
              Align = alTop
              Shape = bsBottomLine
            end
            object BitBtn1: TBitBtn
              Left = 4
              Top = 3
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #26032#22686
              TabOrder = 0
              OnClick = BitBtn1Click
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
            object BitBtn2: TBitBtn
              Left = 4
              Top = 23
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #21024#38500
              TabOrder = 1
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
            object BitBtn3: TBitBtn
              Tag = 99
              Left = 4
              Top = 43
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #39318#26465
              TabOrder = 2
              OnClick = BitBtn3Click
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000000000000000000000000000FF00000000000000
                00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
                FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00}
            end
            object BitBtn6: TBitBtn
              Tag = 99
              Left = 4
              Top = 63
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #26411#26465
              TabOrder = 3
              OnClick = BitBtn6Click
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
                FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000000000000000000000000000FF00000000000000
                00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
            end
            object BitBtn7: TBitBtn
              Left = 4
              Top = 83
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #25490#24207
              TabOrder = 4
              Glyph.Data = {
                42020000424D4202000000000000420000002800000010000000100000000100
                1000030000000002000000000000000000000000000000000000007C0000E003
                00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1042FF7F1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7CFF7F1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7CFF7F1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7CFF7F1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7CFF7F1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7C1F7C1F7CFF7F1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1042104210421042104210421042FF7F1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C}
            end
            object ToRmbBtn: TBitBtn
              Left = 35
              Top = 146
              Width = 56
              Height = 18
              Hint = #26681#25454#32654#37329#19982#27719#29575#36716#25442'-'#33267'-'#20154#27665#24065
              Anchors = [akTop, akRight]
              Caption = 'ToRMB'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 8
              Visible = False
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
            end
            object ToUSDBtn: TBitBtn
              Left = 35
              Top = 127
              Width = 56
              Height = 19
              Hint = #26681#25454#20154#27665#24065#19982#27719#29575#36716'-'#25442#33267'-'#32654#37329
              Anchors = [akTop, akRight]
              Caption = 'ToUSD'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 7
              Visible = False
              Glyph.Data = {
                DE000000424DDE0000000000000076000000280000000D0000000D0000000100
                0400000000006800000000000000000000001000000010000000000000000000
                BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
                7000777777077777700077777700777770007777770607777000770000066077
                7000770666666607700077066666666070007706666666077000770000066077
                7000777777060777700077777700777770007777770777777000777777777777
                7000}
            end
            object inportBtn: TBitBtn
              Left = 35
              Top = 108
              Width = 56
              Height = 19
              Hint = #23548#20837#35810#20215#21333#25968#25454
              Anchors = [akTop, akRight]
              Caption = #23548#20837
              ParentShowHint = False
              ShowHint = True
              TabOrder = 5
              Visible = False
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000C40E0000C40E00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            end
            object cxDBImage2: TcxDBImage
              Left = 2
              Top = 109
              Align = alClient
              DataBinding.DataField = #33457#22411#31295#22270
              DataBinding.DataSource = dsDtl
              Properties.Caption = '<'#21442#32771#22270#29255'>'
              Properties.GraphicClassName = 'TJPEGImage'
              Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
              Properties.Stretch = True
              TabOrder = 6
              OnDblClick = cxDBImage2DblClick
              ExplicitHeight = 319
              Height = 316
              Width = 53
            end
          end
        end
        object cxTabSheet1: TcxTabSheet
          Caption = #21253#35013#35201#27714
          ImageIndex = 2
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object BZYQBox: TcxDBMemo
            Left = 0
            Top = 0
            Align = alClient
            DataBinding.DataField = #21253#35013#35201#27714
            DataBinding.DataSource = dsMain
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 427
            Width = 822
          end
        end
        object cxTabSheet2: TcxTabSheet
          Caption = #32541#32427#35201#27714
          ImageIndex = 3
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object FRYQBox: TcxDBMemo
            Left = 0
            Top = 0
            Align = alClient
            DataBinding.DataField = #32541#32427#35201#27714
            DataBinding.DataSource = dsMain
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 427
            Width = 822
          end
        end
      end
    end
    object TabYL: TcxTabSheet
      Caption = #28020#24088
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxPageYL: TcxPageControl
        Left = 0
        Top = 0
        Width = 822
        Height = 453
        ActivePage = cxTabSheet6
        Align = alClient
        Style = 8
        TabOrder = 0
        ClientRectBottom = 453
        ClientRectRight = 822
        ClientRectTop = 23
        object cxTabSheet6: TcxTabSheet
          Caption = #38752#22443#35746#21333#20449#24687
          ImageIndex = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object ScrollBox2: TScrollBox
            Left = 0
            Top = 0
            Width = 822
            Height = 430
            Align = alClient
            TabOrder = 0
            object Bevel3: TBevel
              Left = 0
              Top = 800
              Width = 780
              Height = 10
              Shape = bsTopLine
            end
            object AutoPanel3: TAutoPanel
              Left = 0
              Top = 0
              Width = 801
              Height = 810
              Align = alTop
              BevelInner = bvLowered
              BevelOuter = bvNone
              TabOrder = 0
              object StaticText15: TStaticText
                Left = 16
                Top = 9
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #35746#21333#21495
                ParentBiDiMode = False
                TabOrder = 2
              end
              object cxDBTextEdit8: TcxDBTextEdit
                Left = 119
                Top = 8
                DataBinding.DataField = #35746#21333#21495
                DataBinding.DataSource = dsMain
                TabOrder = 0
                Width = 276
              end
              object StaticText16: TStaticText
                Left = 394
                Top = 9
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #19979#21333#20154
                ParentBiDiMode = False
                TabOrder = 3
              end
              object cxDBComboBox2: TcxDBComboBox
                Left = 497
                Top = 8
                DataBinding.DataField = #19979#21333#20154
                DataBinding.DataSource = dsMain
                TabOrder = 1
                Width = 276
              end
              object StaticText17: TStaticText
                Left = 16
                Top = 27
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20135#21697#21517#31216
                ParentBiDiMode = False
                TabOrder = 6
              end
              object cxDBTextEdit9: TcxDBTextEdit
                Left = 119
                Top = 26
                DataBinding.DataField = #20135#21697#21517#31216
                DataBinding.DataSource = dsMain
                TabOrder = 4
                Width = 276
              end
              object StaticText18: TStaticText
                Left = 394
                Top = 27
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #24635#25968#37327
                ParentBiDiMode = False
                TabOrder = 7
              end
              object cxDBTextEdit10: TcxDBTextEdit
                Left = 497
                Top = 26
                DataBinding.DataField = #24635#25968#37327
                DataBinding.DataSource = dsMain
                TabOrder = 5
                Width = 276
              end
              object StaticText19: TStaticText
                Left = 16
                Top = 45
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #19979#21333#26085#26399
                ParentBiDiMode = False
                TabOrder = 10
              end
              object StaticText20: TStaticText
                Left = 394
                Top = 45
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20132#36135#26085#26399
                ParentBiDiMode = False
                TabOrder = 11
              end
              object cxDBDateEdit3: TcxDBDateEdit
                Left = 119
                Top = 44
                DataBinding.DataField = #19979#21333#26085#26399
                DataBinding.DataSource = dsMain
                TabOrder = 8
                Width = 276
              end
              object cxDBDateEdit4: TcxDBDateEdit
                Left = 497
                Top = 44
                DataBinding.DataField = #20132#36135#26085#26399
                DataBinding.DataSource = dsMain
                TabOrder = 9
                Width = 276
              end
              object StaticText21: TStaticText
                Left = 16
                Top = 62
                Width = 105
                Height = 36
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #38754#26009#35201#27714
                ParentBiDiMode = False
                TabOrder = 12
              end
              object StaticText22: TStaticText
                Left = 16
                Top = 97
                Width = 105
                Height = 152
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #25104#21697#21152#24037#38468#26009
                FocusControl = cxDBMemo5
                ParentBiDiMode = False
                TabOrder = 15
              end
              object cxDBMemo5: TcxDBMemo
                Left = 119
                Top = 96
                DataBinding.DataField = #25104#21697#21152#24037#36741#26009
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 14
                Height = 153
                Width = 654
              end
              object StaticText23: TStaticText
                Left = 16
                Top = 247
                Width = 105
                Height = 116
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #21253#35013#38468#26009
                FocusControl = cxDBMemo6
                ParentBiDiMode = False
                TabOrder = 17
              end
              object cxDBMemo6: TcxDBMemo
                Left = 119
                Top = 246
                DataBinding.DataField = #21253#35013#36741#26009
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 16
                Height = 115
                Width = 654
              end
              object StaticText25: TStaticText
                Left = 16
                Top = 361
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #25968#37327#35201#27714
                ParentBiDiMode = False
                TabOrder = 19
              end
              object cxDBTextEdit12: TcxDBTextEdit
                Left = 119
                Top = 360
                DataBinding.DataField = #25968#37327#35201#27714
                DataBinding.DataSource = dsMain
                TabOrder = 18
                Width = 654
              end
              object StaticText26: TStaticText
                Left = 16
                Top = 379
                Width = 105
                Height = 242
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20570#24037#35201#27714#21450#31034#20363
                FocusControl = cxDBMemo8
                ParentBiDiMode = False
                TabOrder = 22
              end
              object cxDBMemo8: TcxDBMemo
                Left = 119
                Top = 378
                DataBinding.DataField = #20570#24037#35201#27714#21450#31034#20363
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 20
                Height = 242
                Width = 328
              end
              object cxDBImage3: TcxDBImage
                Left = 445
                Top = 378
                DataBinding.DataField = #20570#24037#35201#27714#21450#31034#20363#22270
                DataBinding.DataSource = dsMain
                Properties.Caption = '<'#20570#24037#35201#27714#21450#31034#20363#22270'>'
                Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
                TabOrder = 21
                Height = 242
                Width = 328
              end
              object cxDBMemo2: TcxDBMemo
                Left = 119
                Top = 63
                DataBinding.DataField = #38754#26009#35201#27714
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 13
                Height = 34
                Width = 654
              end
            end
          end
        end
        object cxTabSheet7: TcxTabSheet
          Caption = #38752#22443#33457#22411#26126#32454
          ImageIndex = 1
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object AutoPanel4: TAutoPanel
            Left = 765
            Top = 0
            Width = 57
            Height = 430
            Align = alRight
            BevelInner = bvLowered
            TabOrder = 1
            DesignSize = (
              57
              427)
            object Bevel4: TBevel
              Left = 2
              Top = 2
              Width = 53
              Height = 107
              Align = alTop
              Shape = bsBottomLine
            end
            object BitBtn4: TBitBtn
              Left = 4
              Top = 3
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #26032#22686
              TabOrder = 0
              OnClick = BitBtn1Click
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
              Left = 4
              Top = 23
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #21024#38500
              TabOrder = 1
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
            object BitBtn8: TBitBtn
              Tag = 99
              Left = 4
              Top = 43
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #39318#26465
              TabOrder = 2
              OnClick = BitBtn3Click
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000000000000000000000000000FF00000000000000
                00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
                FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00}
            end
            object BitBtn9: TBitBtn
              Tag = 99
              Left = 4
              Top = 63
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #26411#26465
              TabOrder = 3
              OnClick = BitBtn6Click
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
                FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000000000000000000000000000FF00000000000000
                00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
            end
            object BitBtn10: TBitBtn
              Left = 4
              Top = 83
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #25490#24207
              TabOrder = 4
              Glyph.Data = {
                42020000424D4202000000000000420000002800000010000000100000000100
                1000030000000002000000000000000000000000000000000000007C0000E003
                00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1042FF7F1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7CFF7F1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7CFF7F1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7CFF7F1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7CFF7F1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7C1F7C1F7CFF7F1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1042104210421042104210421042FF7F1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C}
            end
            object BitBtn11: TBitBtn
              Left = 35
              Top = 146
              Width = 56
              Height = 18
              Hint = #26681#25454#32654#37329#19982#27719#29575#36716#25442'-'#33267'-'#20154#27665#24065
              Anchors = [akTop, akRight]
              Caption = 'ToRMB'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 8
              Visible = False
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
            end
            object BitBtn12: TBitBtn
              Left = 35
              Top = 127
              Width = 56
              Height = 19
              Hint = #26681#25454#20154#27665#24065#19982#27719#29575#36716'-'#25442#33267'-'#32654#37329
              Anchors = [akTop, akRight]
              Caption = 'ToUSD'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 7
              Visible = False
              Glyph.Data = {
                DE000000424DDE0000000000000076000000280000000D0000000D0000000100
                0400000000006800000000000000000000001000000010000000000000000000
                BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
                7000777777077777700077777700777770007777770607777000770000066077
                7000770666666607700077066666666070007706666666077000770000066077
                7000777777060777700077777700777770007777770777777000777777777777
                7000}
            end
            object BitBtn13: TBitBtn
              Left = 35
              Top = 108
              Width = 56
              Height = 19
              Hint = #23548#20837#35810#20215#21333#25968#25454
              Anchors = [akTop, akRight]
              Caption = #23548#20837
              ParentShowHint = False
              ShowHint = True
              TabOrder = 5
              Visible = False
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000C40E0000C40E00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            end
            object cxDBImage4: TcxDBImage
              Left = 2
              Top = 109
              Align = alClient
              DataBinding.DataField = #33457#22411#31295#22270
              DataBinding.DataSource = dsDtl
              Properties.Caption = '<'#21442#32771#22270#29255'>'
              Properties.GraphicClassName = 'TJPEGImage'
              Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
              Properties.Stretch = True
              TabOrder = 6
              OnDblClick = cxDBImage2DblClick
              ExplicitHeight = 319
              Height = 316
              Width = 53
            end
          end
          object cxGrid2: TcxGrid
            Left = 0
            Top = 0
            Width = 765
            Height = 427
            Align = alClient
            TabOrder = 0
            ExplicitHeight = 430
            object View2: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              DataController.DataSource = dsDtl
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = #20849'0'#26465#35760#24405
                  Kind = skCount
                end
                item
                  Format = '0'
                  Kind = skSum
                  FieldName = #20135#21697#25968#37327
                end
                item
                  Format = '0.00'
                  Kind = skSum
                  FieldName = #20928#37325
                end
                item
                  Format = '0.00'
                  Kind = skSum
                  FieldName = #27611#37325
                end
                item
                  Format = '0.00'
                  Kind = skSum
                  FieldName = #25910#36141#37329#39069
                end
                item
                  Format = '0.00'
                  Kind = skSum
                  FieldName = #24635#37329#39069
                end
                item
                  Format = '0'
                  Kind = skSum
                  FieldName = #26368#23569#35746#36141#25968#37327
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
              OptionsData.Appending = True
              OptionsView.NavigatorOffset = 10
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object View2XH: TcxGridDBColumn
                DataBinding.FieldName = #24207#21495
                PropertiesClassName = 'TcxTextEditProperties'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 40
              end
              object View2HXMC: TcxGridDBColumn
                DataBinding.FieldName = #33457#22411#21517#31216
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View2HXGT: TcxGridDBColumn
                DataBinding.FieldName = #33457#22411#31295#22270
                PropertiesClassName = 'TcxImageProperties'
                Properties.Caption = '<'#33457#22411#31295#22270'>'
                Properties.GraphicClassName = 'TJPEGImage'
                Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
                Properties.Stretch = True
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 100
              end
              object View2CC: TcxGridDBColumn
                Caption = #23610#23544'('#23485'X'#39640')'
                DataBinding.FieldName = #23610#23544
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View2HXBH: TcxGridDBColumn
                DataBinding.FieldName = #33457#22411#32534#21495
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
              object View2KKSL: TcxGridDBColumn
                DataBinding.FieldName = #25335#25187#25968#37327
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View2SBJCK: TcxGridDBColumn
                DataBinding.FieldName = #21830#26631#21450#24425#21345
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                Width = 80
              end
              object View2MXBZ: TcxGridDBColumn
                Caption = #22791#27880
                DataBinding.FieldName = #26126#32454#22791#27880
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
        object cxTabSheet3: TcxTabSheet
          Caption = #21253#35013#35201#27714
          ImageIndex = 2
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
        end
        object cxTabSheet4: TcxTabSheet
          Caption = #32541#32427#35201#27714
          ImageIndex = 3
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
        end
      end
    end
    object TabCL: TcxTabSheet
      Caption = #31383#24088
      ImageIndex = 2
      ExplicitHeight = 453
      object cxPageCL: TcxPageControl
        Left = 0
        Top = 0
        Width = 822
        Height = 450
        ActivePage = cxTabSheet8
        Align = alClient
        Style = 8
        TabOrder = 0
        ExplicitHeight = 453
        ClientRectBottom = 450
        ClientRectRight = 822
        ClientRectTop = 23
        object cxTabSheet8: TcxTabSheet
          Caption = #38752#22443#35746#21333#20449#24687
          ImageIndex = 0
          ExplicitHeight = 430
          object ScrollBox3: TScrollBox
            Left = 0
            Top = 0
            Width = 822
            Height = 427
            Align = alClient
            TabOrder = 0
            ExplicitHeight = 430
            object Bevel5: TBevel
              Left = 0
              Top = 800
              Width = 780
              Height = 10
              Shape = bsTopLine
            end
            object AutoPanel6: TAutoPanel
              Left = 0
              Top = 0
              Width = 801
              Height = 810
              Align = alTop
              BevelInner = bvLowered
              BevelOuter = bvNone
              TabOrder = 0
              object StaticText29: TStaticText
                Left = 16
                Top = 9
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #35746#21333#21495
                ParentBiDiMode = False
                TabOrder = 2
              end
              object cxDBTextEdit15: TcxDBTextEdit
                Left = 119
                Top = 8
                DataBinding.DataField = #35746#21333#21495
                DataBinding.DataSource = dsMain
                TabOrder = 0
                Width = 276
              end
              object StaticText30: TStaticText
                Left = 394
                Top = 9
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #19979#21333#20154
                ParentBiDiMode = False
                TabOrder = 3
              end
              object cxDBComboBox3: TcxDBComboBox
                Left = 497
                Top = 8
                DataBinding.DataField = #19979#21333#20154
                DataBinding.DataSource = dsMain
                TabOrder = 1
                Width = 276
              end
              object StaticText31: TStaticText
                Left = 16
                Top = 27
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20135#21697#21517#31216
                ParentBiDiMode = False
                TabOrder = 6
              end
              object cxDBTextEdit16: TcxDBTextEdit
                Left = 119
                Top = 26
                DataBinding.DataField = #20135#21697#21517#31216
                DataBinding.DataSource = dsMain
                TabOrder = 4
                Width = 276
              end
              object StaticText32: TStaticText
                Left = 394
                Top = 27
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #24635#25968#37327
                ParentBiDiMode = False
                TabOrder = 7
              end
              object cxDBTextEdit17: TcxDBTextEdit
                Left = 497
                Top = 26
                DataBinding.DataField = #24635#25968#37327
                DataBinding.DataSource = dsMain
                TabOrder = 5
                Width = 276
              end
              object StaticText33: TStaticText
                Left = 16
                Top = 45
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #19979#21333#26085#26399
                ParentBiDiMode = False
                TabOrder = 10
              end
              object StaticText34: TStaticText
                Left = 394
                Top = 45
                Width = 105
                Height = 19
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20132#36135#26085#26399
                ParentBiDiMode = False
                TabOrder = 11
              end
              object cxDBDateEdit5: TcxDBDateEdit
                Left = 119
                Top = 44
                DataBinding.DataField = #19979#21333#26085#26399
                DataBinding.DataSource = dsMain
                TabOrder = 8
                Width = 276
              end
              object cxDBDateEdit6: TcxDBDateEdit
                Left = 497
                Top = 44
                DataBinding.DataField = #20132#36135#26085#26399
                DataBinding.DataSource = dsMain
                TabOrder = 9
                Width = 276
              end
              object StaticText35: TStaticText
                Left = 16
                Top = 101
                Width = 105
                Height = 68
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #38754#26009#35201#27714
                ParentBiDiMode = False
                TabOrder = 19
              end
              object StaticText36: TStaticText
                Left = 16
                Top = 167
                Width = 105
                Height = 152
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #38468#26009#26126#32454
                FocusControl = cxDBMemo9
                ParentBiDiMode = False
                TabOrder = 20
              end
              object cxDBMemo9: TcxDBMemo
                Left = 119
                Top = 167
                DataBinding.DataField = #25104#21697#21152#24037#36741#26009
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 21
                Height = 151
                Width = 654
              end
              object StaticText39: TStaticText
                Left = 16
                Top = 82
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #25968#37327#35201#27714
                ParentBiDiMode = False
                TabOrder = 17
              end
              object cxDBTextEdit19: TcxDBTextEdit
                Left = 119
                Top = 81
                DataBinding.DataField = #25968#37327#35201#27714
                DataBinding.DataSource = dsMain
                TabOrder = 16
                Width = 654
              end
              object StaticText40: TStaticText
                Left = 16
                Top = 318
                Width = 105
                Height = 242
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #20570#24037#35201#27714#21450#31034#20363
                FocusControl = cxDBMemo12
                ParentBiDiMode = False
                TabOrder = 24
              end
              object cxDBMemo12: TcxDBMemo
                Left = 119
                Top = 317
                DataBinding.DataField = #20570#24037#35201#27714#21450#31034#20363
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 22
                Height = 242
                Width = 328
              end
              object cxDBImage5: TcxDBImage
                Left = 445
                Top = 317
                DataBinding.DataField = #20570#24037#35201#27714#21450#31034#20363#22270
                DataBinding.DataSource = dsMain
                Properties.Caption = '<'#20570#24037#35201#27714#21450#31034#20363#22270'>'
                Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
                TabOrder = 23
                Height = 242
                Width = 328
              end
              object StaticText41: TStaticText
                Left = 16
                Top = 63
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #33457#22411#21517#31216
                ParentBiDiMode = False
                TabOrder = 14
              end
              object cxDBTextEdit20: TcxDBTextEdit
                Left = 119
                Top = 62
                DataBinding.DataField = #33457#22411#21517#31216
                DataBinding.DataSource = dsMain
                TabOrder = 12
                Width = 276
              end
              object StaticText42: TStaticText
                Left = 394
                Top = 63
                Width = 105
                Height = 20
                Alignment = taRightJustify
                AutoSize = False
                BevelKind = bkSoft
                BiDiMode = bdLeftToRight
                Caption = #31181'   '#31867
                ParentBiDiMode = False
                TabOrder = 15
              end
              object cxDBTextEdit21: TcxDBTextEdit
                Left = 497
                Top = 62
                DataBinding.DataField = #31181#31867
                DataBinding.DataSource = dsMain
                TabOrder = 13
                Width = 276
              end
              object cxDBMemo14: TcxDBMemo
                Left = 119
                Top = 100
                DataBinding.DataField = #25104#21697#21152#24037#36741#26009
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 18
                Height = 68
                Width = 654
              end
            end
          end
        end
        object cxTabSheet9: TcxTabSheet
          Caption = #38752#22443#33457#22411#26126#32454
          ImageIndex = 1
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object AutoPanel8: TAutoPanel
            Left = 765
            Top = 0
            Width = 57
            Height = 430
            Align = alRight
            BevelInner = bvLowered
            TabOrder = 1
            DesignSize = (
              57
              427)
            object Bevel6: TBevel
              Left = 2
              Top = 2
              Width = 53
              Height = 107
              Align = alTop
              Shape = bsBottomLine
            end
            object BitBtn14: TBitBtn
              Left = 4
              Top = 3
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #26032#22686
              TabOrder = 0
              OnClick = BitBtn1Click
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
            object BitBtn15: TBitBtn
              Left = 4
              Top = 23
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #21024#38500
              TabOrder = 1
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
            object BitBtn16: TBitBtn
              Tag = 99
              Left = 4
              Top = 43
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #39318#26465
              TabOrder = 2
              OnClick = BitBtn3Click
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000000000000000000000000000FF00000000000000
                00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
                FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00}
            end
            object BitBtn17: TBitBtn
              Tag = 99
              Left = 4
              Top = 63
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #26411#26465
              TabOrder = 3
              OnClick = BitBtn6Click
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00800000008000000080000000800000008000000080000000800000008000
                0000800000008000000080000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000
                0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00000000000000FF000000FF000000FF000000FF000000
                FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000FF000000FF000000FF000000FF000000FF000000
                FF000000FF0000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00000000000000000000000000000000000000FF00000000000000
                00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000FF0000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
            end
            object BitBtn18: TBitBtn
              Left = 4
              Top = 83
              Width = 53
              Height = 20
              Anchors = [akTop, akRight]
              Caption = #25490#24207
              TabOrder = 4
              Glyph.Data = {
                42020000424D4202000000000000420000002800000010000000100000000100
                1000030000000002000000000000000000000000000000000000007C0000E003
                00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1042FF7F1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7CFF7F1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7CFF7F1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7CFF7F1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7CFF7F1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C10421F7C1F7C1F7C1F7C1F7C1F7CFF7F1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1042104210421042104210421042FF7F1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
                1F7C1F7C1F7C}
            end
            object BitBtn19: TBitBtn
              Left = 35
              Top = 146
              Width = 56
              Height = 18
              Hint = #26681#25454#32654#37329#19982#27719#29575#36716#25442'-'#33267'-'#20154#27665#24065
              Anchors = [akTop, akRight]
              Caption = 'ToRMB'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 8
              Visible = False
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
            end
            object BitBtn20: TBitBtn
              Left = 35
              Top = 127
              Width = 56
              Height = 19
              Hint = #26681#25454#20154#27665#24065#19982#27719#29575#36716'-'#25442#33267'-'#32654#37329
              Anchors = [akTop, akRight]
              Caption = 'ToUSD'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 7
              Visible = False
              Glyph.Data = {
                DE000000424DDE0000000000000076000000280000000D0000000D0000000100
                0400000000006800000000000000000000001000000010000000000000000000
                BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
                7000777777077777700077777700777770007777770607777000770000066077
                7000770666666607700077066666666070007706666666077000770000066077
                7000777777060777700077777700777770007777770777777000777777777777
                7000}
            end
            object BitBtn21: TBitBtn
              Left = 35
              Top = 108
              Width = 56
              Height = 19
              Hint = #23548#20837#35810#20215#21333#25968#25454
              Anchors = [akTop, akRight]
              Caption = #23548#20837
              ParentShowHint = False
              ShowHint = True
              TabOrder = 5
              Visible = False
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000C40E0000C40E00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
            end
            object cxDBImage6: TcxDBImage
              Left = 2
              Top = 109
              Align = alClient
              DataBinding.DataField = #33457#22411#31295#22270
              DataBinding.DataSource = dsDtl
              Properties.Caption = '<'#21442#32771#22270#29255'>'
              Properties.GraphicClassName = 'TJPEGImage'
              Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
              Properties.Stretch = True
              TabOrder = 6
              OnDblClick = cxDBImage2DblClick
              ExplicitHeight = 319
              Height = 316
              Width = 53
            end
          end
          object AutoPanel5: TAutoPanel
            Left = 0
            Top = 0
            Width = 765
            Height = 427
            Align = alClient
            BevelInner = bvLowered
            BevelOuter = bvNone
            Color = 16776176
            TabOrder = 0
            ExplicitHeight = 430
            object cxGrid3: TcxGrid
              Left = 1
              Top = 1
              Width = 763
              Height = 262
              Align = alClient
              TabOrder = 0
              object View3: TcxGridDBTableView
                NavigatorButtons.ConfirmDelete = False
                DataController.DataSource = dsDtl
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = #20849'0'#26465#35760#24405
                    Kind = skCount
                  end
                  item
                    Format = '0'
                    Kind = skSum
                    FieldName = #20135#21697#25968#37327
                  end
                  item
                    Format = '0.00'
                    Kind = skSum
                    FieldName = #20928#37325
                  end
                  item
                    Format = '0.00'
                    Kind = skSum
                    FieldName = #27611#37325
                  end
                  item
                    Format = '0.00'
                    Kind = skSum
                    FieldName = #25910#36141#37329#39069
                  end
                  item
                    Format = '0.00'
                    Kind = skSum
                    FieldName = #24635#37329#39069
                  end
                  item
                    Format = '0'
                    Kind = skSum
                    FieldName = #26368#23569#35746#36141#25968#37327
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
                OptionsData.Appending = True
                OptionsView.NavigatorOffset = 10
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                object View3XH: TcxGridDBColumn
                  DataBinding.FieldName = #24207#21495
                  PropertiesClassName = 'TcxTextEditProperties'
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 40
                end
                object View3CC: TcxGridDBColumn
                  DataBinding.FieldName = #23610#23544
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                end
                object View3Color1: TcxGridDBColumn
                  Caption = #34013#33394
                  DataBinding.FieldName = 'Color1'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.OnValidate = View3Color1PropertiesValidate
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                  OnHeaderClick = View3Color1HeaderClick
                end
                object View3Color2: TcxGridDBColumn
                  Caption = #31881#32418
                  DataBinding.FieldName = 'Color2'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.OnValidate = View3Color2PropertiesValidate
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                  OnHeaderClick = View3Color1HeaderClick
                end
                object View3Color3: TcxGridDBColumn
                  Caption = #32418#33394
                  DataBinding.FieldName = 'Color3'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.OnValidate = View3Color3PropertiesValidate
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                  OnHeaderClick = View3Color1HeaderClick
                end
                object View3Color4: TcxGridDBColumn
                  Caption = #21654#21857#33394
                  DataBinding.FieldName = 'Color4'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.OnValidate = View3Color4PropertiesValidate
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                  OnHeaderClick = View3Color1HeaderClick
                end
                object View3Color5: TcxGridDBColumn
                  Caption = #39068#33394#20116
                  DataBinding.FieldName = 'Color5'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.OnValidate = View3Color5PropertiesValidate
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                end
                object View3Color6: TcxGridDBColumn
                  Caption = #39068#33394#20845
                  DataBinding.FieldName = 'Color6'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.OnValidate = View3Color6PropertiesValidate
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                end
                object View3SL: TcxGridDBColumn
                  Caption = #24635#25968
                  DataBinding.FieldName = #25968#37327
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                end
                object View3SLDW: TcxGridDBColumn
                  DataBinding.FieldName = #25968#37327#21333#20301
                  PropertiesClassName = 'TcxComboBoxProperties'
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                end
                object View3SYMF: TcxGridDBColumn
                  DataBinding.FieldName = #20351#29992#38376#24133
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                end
                object View3YL: TcxGridDBColumn
                  DataBinding.FieldName = #29992#26009
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 80
                end
                object View3MxMemo: TcxGridDBColumn
                  DataBinding.FieldName = #26126#32454#22791#27880
                  HeaderAlignmentHorz = taCenter
                  HeaderAlignmentVert = vaCenter
                  Width = 120
                end
              end
              object Level3: TcxGridLevel
                GridView = View3
              end
            end
            object GroupBox1: TGroupBox
              Left = 1
              Top = 263
              Width = 763
              Height = 166
              Align = alBottom
              Caption = #22791#27880
              TabOrder = 1
              object cxDBMemo10: TcxDBMemo
                Left = 2
                Top = 14
                Align = alClient
                DataBinding.DataField = #22791#27880
                DataBinding.DataSource = dsMain
                Properties.ScrollBars = ssVertical
                TabOrder = 0
                Height = 150
                Width = 759
              end
            end
          end
        end
        object cxTabSheet5: TcxTabSheet
          Caption = #21253#35013#35201#27714
          ImageIndex = 2
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
        end
        object cxTabSheet10: TcxTabSheet
          Caption = #32541#32427#35201#27714
          ImageIndex = 3
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
        end
      end
    end
  end
  inherited cdsMain: TADOQuery
    AfterOpen = cdsMainAfterOpen
  end
  inherited POPMustInPut: TPopupMenu
    Left = 304
    Top = 296
  end
  object cdsHXMX: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 568
    Top = 384
  end
  object dsHXMX: TDataSource
    DataSet = cdsHXMX
    Left = 616
    Top = 384
  end
  object RMHXMX: TRMDBDataSet
    DataSet = cdsHXMX
    Left = 664
    Top = 384
  end
end
