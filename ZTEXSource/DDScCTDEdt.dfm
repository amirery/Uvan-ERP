inherited FrmDDScCTDEdt: TFrmDDScCTDEdt
  Caption = #35746#21333#29983#20135#20256#36882#34920#32534#36753
  ClientHeight = 630
  ClientWidth = 833
  OnShow = FormShow
  ExplicitWidth = 849
  ExplicitHeight = 669
  PixelsPerInch = 96
  TextHeight = 12
  inherited MsgPnl: TAutoPanel [0]
    Width = 373
    Height = 104
    TabOrder = 2
    ExplicitWidth = 373
    ExplicitHeight = 104
    object pbar1: TProgressBar
      Left = 2
      Top = 85
      Width = 369
      Height = 17
      Align = alBottom
      Position = 1
      TabOrder = 0
    end
  end
  inherited FrameSignRS1: TFrameSignRS [1]
    TabOrder = 4
  end
  inherited AutoPanel1: TAutoPanel [2]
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
      Left = 309
      Top = 7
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
      Left = 117
      Top = 11
      Width = 48
      Height = 12
      Caption = #26684#24335#31867#22411
    end
    inherited QSImg: TImage
      Width = 74
      ExplicitWidth = 74
    end
    inherited TtlLbl: TcxLabel
      Left = 402
      Caption = #35746#21333#29983#20135#20256#36882#34920
      Style.IsFontAssigned = True
      ExplicitLeft = 402
      ExplicitWidth = 158
    end
    inherited NoBox: TcxButtonEdit
      Left = 688
      Style.Color = clWhite
      TabOrder = 2
      OnDblClick = NoBoxDblClick
      ExplicitLeft = 688
      ExplicitWidth = 129
      Width = 129
    end
    object GslxBox: TcxDBLookupComboBox
      Left = 170
      Top = 8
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
      TabOrder = 1
      OnEnter = GslxBoxEnter
      Width = 134
    end
  end
  inherited AutoPanel2: TAutoPanel [3]
    Top = 558
    Width = 833
    TabOrder = 5
    ExplicitTop = 558
    ExplicitWidth = 833
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited SaveBtn: TBitBtn
      Top = 6
      TabOrder = 7
      ExplicitTop = 6
    end
    inherited SaveAsBtn: TBitBtn
      TabOrder = 3
    end
    inherited DelBtn: TBitBtn
      Top = 5
      TabOrder = 4
      ExplicitTop = 5
    end
    inherited PrintBtn: TBitBtn
      Left = 580
      Top = 5
      TabOrder = 5
      ExplicitLeft = 580
      ExplicitTop = 5
    end
    inherited ExitBtn: TBitBtn
      TabOrder = 6
    end
    inherited SubmitBtn: TBitBtn
      Left = 256
      TabOrder = 2
      ExplicitLeft = 256
    end
  end
  object cxPage1: TcxPageControl [4]
    Left = 0
    Top = 174
    Width = 833
    Height = 384
    ActivePage = cxSheet1
    Align = alClient
    Style = 8
    TabOrder = 3
    OnChange = cxPage1Change
    ClientRectBottom = 384
    ClientRectRight = 833
    ClientRectTop = 23
    object cxSheet1: TcxTabSheet
      Caption = #35746#21333#21830#21697#26126#32454
      ImageIndex = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 770
        Height = 220
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          PopupMenu = POPMustInPut
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = View1CellDblClick
          OnFocusedItemChanged = View1FocusedItemChanged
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
          OptionsCustomize.DataRowSizing = True
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.CellAutoHeight = True
          OptionsView.DataRowHeight = 40
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OnColumnPosChanged = View1ColumnPosChanged
          object View1LZM: TcxGridDBColumn
            DataBinding.FieldName = #27969#36716#30721
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Styles.Content = SvData.cxStyle1
            Width = 80
          end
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
            Properties.OnValidate = View1CPBHPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1CPTM: TcxGridDBColumn
            Caption = #26465#24418#30721
            DataBinding.FieldName = #20135#21697#26465#30721
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1CPTMPropertiesValidate
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 90
          end
          object View1CPGG: TcxGridDBColumn
            Caption = #35268#26684
            DataBinding.FieldName = #20135#21697#35268#26684
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1HXBH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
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
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1HXMC: TcxGridDBColumn
            DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1CJcc: TcxGridDBColumn
            DataBinding.FieldName = #35009#21098#23610#23544
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                Default = True
                Kind = bkEllipsis
              end>
            Properties.OnButtonClick = View1CJccPropertiesButtonClick
            Properties.OnValidate = View1CJccPropertiesValidate
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1GBKD: TcxGridDBColumn
            DataBinding.FieldName = #21106#36793#23485#24230
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaBottom
            HeaderGlyphAlignmentHorz = taCenter
            Width = 70
          end
          object View1HXPic: TcxGridDBColumn
            DataBinding.FieldName = #33457#22411#31295#22270
            PropertiesClassName = 'TcxImageProperties'
            Properties.CustomFilter = '*.jpg|*.jpg'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.GraphicTransparency = gtTransparent
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiCustom, pmiZoom]
            Properties.PopupMenuLayout.CustomMenuItemCaption = #36873#25321#33457#22411#31295#22270
            Properties.Proportional = False
            Properties.ReadOnly = False
            Properties.ShowFocusRect = False
            Properties.Stretch = True
            Properties.OnCustomClick = View1HXPicPropertiesCustomClick
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            MinWidth = 80
            Width = 80
          end
          object View1SL: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1SLPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1SLDW: TcxGridDBColumn
            Caption = #21333#20301
            DataBinding.FieldName = #25968#37327#21333#20301
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1SLDWPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1ZXSL: TcxGridDBColumn
            DataBinding.FieldName = #35013#31665#25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1ZXSLPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1FZH: TcxGridDBColumn
            DataBinding.FieldName = #28151#35013#21495
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 60
          end
          object View1XS: TcxGridDBColumn
            DataBinding.FieldName = #31665#25968
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1XSPropertiesValidate
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1FHGB: TcxGridDBColumn
            DataBinding.FieldName = #21457#36135#22269#21035
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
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
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1XBT: TcxGridDBColumn
            DataBinding.FieldName = #27927#26631#22270
            PropertiesClassName = 'TcxImageProperties'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1FLB: TcxGridDBColumn
            DataBinding.FieldName = #27861#24459#26631
            PropertiesClassName = 'TcxImageProperties'
            Properties.Caption = '<'#27861#24459#26631#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
          end
          object View1YWGJ: TcxGridDBColumn
            DataBinding.FieldName = #25346#38057
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1TM: TcxGridDBColumn
            Caption = #24425#21345
            DataBinding.FieldName = #24425#21345#21450#26465#30721
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1DZ: TcxGridDBColumn
            Caption = #34955#23376#23610#23544
            DataBinding.FieldName = #34955#23376
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1JGT: TcxGridDBColumn
            DataBinding.FieldName = #20215#26684#36148
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1CBCC: TcxGridDBColumn
            DataBinding.FieldName = #34924#26495#23610#23544
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1KKSL: TcxGridDBColumn
            DataBinding.FieldName = #25335#25187#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1MF: TcxGridDBColumn
            DataBinding.FieldName = #38376#24133
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1KZ: TcxGridDBColumn
            DataBinding.FieldName = #20811#37325
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
          object View1COLOR: TcxGridDBColumn
            DataBinding.FieldName = #39068#33394
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1MXBZ: TcxGridDBColumn
            DataBinding.FieldName = #22791#27880
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 171
            OnHeaderClick = View1HXBHHeaderClick
          end
          object View1MLLX: TcxGridDBColumn
            DataBinding.FieldName = #38754#26009#31867#22411
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
          object View1MLGG: TcxGridDBColumn
            DataBinding.FieldName = #38754#26009#35268#26684
            PropertiesClassName = 'TcxComboBoxProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1YL: TcxGridDBColumn
            DataBinding.FieldName = #29992#26009
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1SH: TcxGridDBColumn
            DataBinding.FieldName = #25439#32791
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00%'
            Properties.EditFormat = '0.00%'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1SouLiu: TcxGridDBColumn
            DataBinding.FieldName = #32553#29575
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00%'
            Properties.EditFormat = '0.00%'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1sfdw: TcxGridDBColumn
            DataBinding.FieldName = #26159#21542#23450#20301
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Items.Strings = (
              ' /'
              #26159
              #21542)
            Width = 70
          end
          object View1BoxSize: TcxGridDBColumn
            DataBinding.FieldName = #32440#31665#23610#23544
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1Cweght: TcxGridDBColumn
            DataBinding.FieldName = #27611#37325
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1NetWeight: TcxGridDBColumn
            DataBinding.FieldName = #20928#37325
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1GY: TcxGridDBColumn
            DataBinding.FieldName = #24037#33402
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1MBYS: TcxGridDBColumn
            DataBinding.FieldName = #38754#24067#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1PJYS: TcxGridDBColumn
            DataBinding.FieldName = #25340#25509#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1DKSL: TcxGridDBColumn
            DataBinding.FieldName = #22823#25187#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1DKYS: TcxGridDBColumn
            DataBinding.FieldName = #22823#25187#39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1KYSL: TcxGridDBColumn
            DataBinding.FieldName = #25187#30524#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1KS: TcxGridDBColumn
            DataBinding.FieldName = #27454#24335
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1GJHDKS: TcxGridDBColumn
            DataBinding.FieldName = #25346#38057#25110#25171#23380#25968
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1DjYL: TcxGridDBColumn
            DataBinding.FieldName = #21333#20214#29992#26009
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1DjYLPropertiesValidate
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
          end
          object View1ID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 60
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
        Height = 220
        Align = alRight
        BevelInner = bvLowered
        TabOrder = 1
        DesignSize = (
          63
          220)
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
        object FxBtn: TSpeedButton
          Tag = 99
          Left = 6
          Top = 169
          Width = 53
          Height = 19
          Cursor = crHandPoint
          Caption = #20998#31665
          Flat = True
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            04000000000080000000000000000000000010000000100000000A020400BE82
            8200C0C5C60041464700C9E5E400BE0A0A00BCA7A700C4D2D100BC373600BC6F
            6F0029262600BC494700BBB6B500BC9A9C00C01615001C181800CCCC22227227
            2CCCC00F7CC666662F00C00F415EE5E55000CAF379842772430FC7474187CCCC
            C7E22C191B87C222225626588EB7C2C2C75676E44187CC2CC2E6265229844777
            74EC76E2715B8BB8BB56265226999E899B9C7CE4C2774B947447CA0342724B97
            23AAC000EEEEE5927F00C00F6DD6D6C27F00CCCC2222222C2CCC}
          ParentShowHint = False
          ShowHint = True
          OnMouseUp = FxBtnMouseUp
        end
        object BitBtn4: TBitBtn
          Left = 4
          Top = 36
          Width = 53
          Height = 20
          Anchors = [akTop, akRight]
          Caption = #26032#22686
          TabOrder = 1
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
          Left = 6
          Top = 92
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
          Left = 6
          Top = 12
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
        Top = 220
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
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiCustom, pmiZoom]
          Properties.PopupMenuLayout.CustomMenuItemCaption = #36873#25321#33457#22411#31295#22270
          Properties.Stretch = True
          Properties.OnCustomClick = View1HXPicPropertiesCustomClick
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
      Caption = #35814#32454#35201#27714
      ImageIndex = 1
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 0
        Width = 833
        Height = 361
        Align = alClient
        TabOrder = 0
        object Bevel1: TBevel
          Left = 5
          Top = 638
          Width = 806
          Height = 9
          Shape = bsTopLine
        end
        object PnlZGYQJSL: TAutoPanel
          Left = 0
          Top = 451
          Width = 812
          Height = 182
          Caption = #20570#24037#35201#27714#21450#31034#20363
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 3
          object Splitter3: TSplitter
            Left = 623
            Top = 2
            Width = 2
            Height = 178
            Align = alRight
            ExplicitLeft = 636
            ExplicitHeight = 157
          end
          object PnlE: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 178
            Align = alLeft
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object LblYQ: TLabel
              Left = 26
              Top = 51
              Width = 64
              Height = 63
              Alignment = taCenter
              Caption = #20135#21697#35201#27714#13#10'&&'#13#10#32541#21046#24037#33402
            end
          end
          object Panel4: TPanel
            Left = 625
            Top = 2
            Width = 185
            Height = 178
            Align = alRight
            Caption = #20570#24037#31034#20363#22270
            TabOrder = 2
            object BoxZGYQPic: TcxDBImage
              Left = 1
              Top = 1
              Align = alClient
              DataBinding.DataField = #20570#24037#35201#27714#31034#20363#22270
              DataBinding.DataSource = dsMain
              Properties.Caption = '<'#20570#24037#31034#20363#22270'>'
              Properties.GraphicClassName = 'TJPEGImage'
              Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
              Properties.Stretch = True
              TabOrder = 0
              OnDblClick = BoxZGYQPicDblClick
              Height = 176
              Width = 183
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
            Height = 178
            Width = 508
          end
        end
        object PnlHLMX: TAutoPanel
          Left = 0
          Top = 0
          Width = 812
          Height = 161
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object PnlB: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 157
            Align = alLeft
            Caption = #36741#26009#26126#32454
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object btnMax: TSpeedButton
              Tag = 99
              Left = 35
              Top = 8
              Width = 72
              Height = 22
              Cursor = crHandPoint
              AllowAllUp = True
              GroupIndex = 66
              Caption = #25918#22823#34920#26684#12299
              Flat = True
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlue
              Font.Height = -12
              Font.Name = #24494#36719#38597#40657
              Font.Style = [fsUnderline]
              ParentFont = False
              OnClick = btnMaxClick
            end
          end
          object cxGridFL: TcxGrid
            Left = 304
            Top = 2
            Width = 506
            Height = 157
            Align = alRight
            TabOrder = 2
            object vFLMX: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              NavigatorButtons.First.Visible = False
              NavigatorButtons.PriorPage.Visible = False
              NavigatorButtons.Prior.Visible = False
              NavigatorButtons.Next.Visible = False
              NavigatorButtons.NextPage.Visible = False
              NavigatorButtons.Last.Visible = False
              NavigatorButtons.Insert.Visible = True
              NavigatorButtons.Append.Visible = False
              NavigatorButtons.Edit.Visible = False
              NavigatorButtons.Refresh.Visible = False
              NavigatorButtons.SaveBookmark.Visible = False
              NavigatorButtons.GotoBookmark.Visible = False
              NavigatorButtons.Filter.Visible = False
              DataController.DataSource = dsFLMx
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = #20849'0'#26465#35760#24405
                  Kind = skCount
                  FieldName = #36741#26009#22270
                  Column = vFLPIC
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
              OptionsView.Navigator = True
              OptionsView.NavigatorOffset = 10
              OptionsView.CellAutoHeight = True
              OptionsView.DataRowHeight = 40
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object vFLPIC: TcxGridDBColumn
                DataBinding.FieldName = #36741#26009#22270
                PropertiesClassName = 'TcxImageProperties'
                Properties.Caption = '<'#36741#26009#22270'>'
                Properties.CustomFilter = '*.jpg'
                Properties.GraphicClassName = 'TJPEGImage'
                Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
                Properties.Stretch = True
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 70
              end
              object vCPMC: TcxGridDBColumn
                Caption = #36741#26009#21517#31216
                DataBinding.FieldName = #20135#21697#21517#31216
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.OnButtonClick = vCPMCPropertiesButtonClick
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 150
              end
              object vCPGG: TcxGridDBColumn
                DataBinding.FieldName = #20135#21697#35268#26684
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 94
              end
              object vGYYQ: TcxGridDBColumn
                DataBinding.FieldName = #24037#33402#35201#27714
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
              object vSL: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
              object vSLDW: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327#21333#20301
                PropertiesClassName = 'TcxComboBoxProperties'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
              object vGYS: TcxGridDBColumn
                Caption = #20379#24212#21830
                DataBinding.FieldName = #20379#24212#21830#31616#31216
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.OnButtonClick = vGYSPropertiesButtonClick
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
              object vJHDCDATE: TcxGridDBColumn
                DataBinding.FieldName = #35745#21010#21040#21378#26102#38388
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
              object vMEMO: TcxGridDBColumn
                DataBinding.FieldName = #22791#27880
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
              object vCPBH: TcxGridDBColumn
                DataBinding.FieldName = #20135#21697#32534#21495
                Visible = False
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                HeaderGlyphAlignmentVert = vaBottom
                Styles.Header = SvData.cxStyle14
                Width = 80
              end
            end
            object LV2: TcxGridLevel
              GridView = vFLMX
            end
          end
          object cxDBMemoFLMX: TcxDBMemo
            Left = 115
            Top = 2
            Align = alClient
            DataBinding.DataField = #36741#26009#26126#32454
            DataBinding.DataSource = dsMain
            Properties.ScrollBars = ssVertical
            TabOrder = 1
            Height = 157
            Width = 189
          end
        end
        object PnlBZYQ: TAutoPanel
          Left = 0
          Top = 161
          Width = 812
          Height = 108
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 1
          object spl1: TSplitter
            Left = 621
            Top = 2
            Width = 2
            Height = 104
            Align = alRight
            ExplicitLeft = 507
            ExplicitTop = 6
          end
          object PnlD: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 104
            Align = alLeft
            Caption = #21253#35013#35201#27714
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object BoxBZYQ: TcxDBMemo
            Left = 115
            Top = 2
            Align = alClient
            DataBinding.DataField = #21253#35013#35201#27714
            DataBinding.DataSource = dsMain
            Properties.ScrollBars = ssVertical
            TabOrder = 1
            Height = 104
            Width = 506
          end
          object cxDBImage1: TcxDBImage
            Left = 623
            Top = 2
            Align = alRight
            DataBinding.DataField = #21253#35013#35201#27714#22270
            DataBinding.DataSource = dsMain
            Properties.Caption = '<'#21253#35013#35201#27714#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            TabOrder = 2
            OnDblClick = BoxZGYQPicDblClick
            Height = 104
            Width = 187
          end
        end
        object PnlXBT: TAutoPanel
          Left = 0
          Top = 633
          Width = 812
          Height = 108
          Caption = #27927#26631#22270
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 4
          object PnlF: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 104
            Align = alLeft
            Caption = #36741#26009#22270'/'#27927#26631#22270
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object ImgXBT: TcxDBImage
            Left = 115
            Top = 2
            Align = alClient
            DataBinding.DataField = #27927#26631#22270
            DataBinding.DataSource = dsMain
            Properties.Caption = '<'#27927#26631#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            TabOrder = 1
            OnDblClick = BoxZGYQPicDblClick
            Height = 104
            Width = 595
          end
          object Panel8: TPanel
            Left = 710
            Top = 2
            Width = 100
            Height = 104
            Align = alRight
            TabOrder = 2
            object addPicBtn: TSpeedButton
              Left = 5
              Top = 5
              Width = 88
              Height = 22
              Cursor = crHandPoint
              Caption = #23548#20837#22270#29255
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
              OnClick = addPicBtnClick
            end
            object Add2PicBtn: TSpeedButton
              Left = 5
              Top = 29
              Width = 88
              Height = 22
              Cursor = crHandPoint
              Caption = #36861#21152#22270#29255
              Flat = True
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
              OnClick = Add2PicBtnClick
            end
            object Del2PicBtn: TSpeedButton
              Left = 5
              Top = 53
              Width = 88
              Height = 22
              Cursor = crHandPoint
              Caption = #21024#38500#22270#29255
              Flat = True
              Glyph.Data = {
                F6000000424DF600000000000000760000002800000010000000100000000100
                0400000000008000000000000000000000001000000000000000000000000000
                8000008000000080800080000000800080008080000080808000C0C0C0000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
                888888888888888880F88880F8888888888888000F8888880F8888000F888880
                F888888000F88800F8888888000F800F88888888800000F88888888888000F88
                88888888800000F888888888000F80F88888880000F88800F88880000F888880
                0F88800F8888888800F888888888888888888888888888888888}
              OnClick = Del2PicBtnClick
            end
          end
        end
        object PnlXM: TAutoPanel
          Left = 0
          Top = 269
          Width = 812
          Height = 182
          AutoChildWidth = False
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 2
          object spl2: TSplitter
            Left = 621
            Top = 2
            Width = 2
            Height = 178
            Align = alRight
            ExplicitLeft = 507
            ExplicitTop = 6
            ExplicitHeight = 104
          end
          object pnl4: TPanel
            Left = 2
            Top = 2
            Width = 113
            Height = 178
            Align = alLeft
            Caption = #31665#21787
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = #24494#36719#38597#40657
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object cxDBMemo7: TcxDBMemo
            Left = 115
            Top = 2
            Align = alClient
            DataBinding.DataField = #31665#21787
            DataBinding.DataSource = dsMain
            Properties.ScrollBars = ssVertical
            TabOrder = 1
            Height = 178
            Width = 506
          end
          object cxDBImage2: TcxDBImage
            Left = 623
            Top = 2
            Align = alRight
            DataBinding.DataField = #31665#21787#22270
            DataBinding.DataSource = dsMain
            Properties.Caption = '<'#31665#21787#22270'>'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            TabOrder = 2
            OnDblClick = BoxZGYQPicDblClick
            Height = 178
            Width = 187
          end
        end
      end
    end
    object cxTabSheet1: TcxTabSheet
      Caption = #38754#26009#26126#32454
      ImageIndex = 3
      object pnl1: TPanel
        Left = 0
        Top = 0
        Width = 113
        Height = 154
        Align = alLeft
        Caption = #38754#26009#26126#32454
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -16
        Font.Name = #24494#36719#38597#40657
        Font.Style = [fsUnderline]
        ParentFont = False
        TabOrder = 0
        OnClick = pnl1Click
      end
      object mlmxMemo: TcxDBMemo
        Left = 113
        Top = 0
        Align = alClient
        DataBinding.DataField = #38754#26009#26126#32454
        DataBinding.DataSource = dsMain
        Properties.ScrollBars = ssVertical
        TabOrder = 1
        Height = 154
        Width = 720
      end
      object PnlOther: TAutoPanel
        Left = 0
        Top = 154
        Width = 833
        Height = 207
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 2
        object pnl2: TPanel
          Left = 2
          Top = 2
          Width = 113
          Height = 100
          Caption = #25104#21697#38754#26009#35201#27714
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #24494#36719#38597#40657
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object cxDBMemo5: TcxDBMemo
          Left = 115
          Top = 2
          DataBinding.DataField = #25104#21697#35201#27714
          DataBinding.DataSource = dsMain
          Properties.ScrollBars = ssVertical
          TabOrder = 1
          Height = 100
          Width = 716
        end
        object pnl3: TPanel
          Left = 2
          Top = 102
          Width = 113
          Height = 100
          Caption = #22383#24067#35201#27714
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #24494#36719#38597#40657
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object cxDBMemo3: TcxDBMemo
          Left = 582
          Top = 102
          DataBinding.DataField = #22383#24067#25968#37327
          DataBinding.DataSource = dsMain
          Properties.ScrollBars = ssVertical
          TabOrder = 5
          Height = 100
          Width = 249
        end
        object cxDBMemo6: TcxDBMemo
          Left = 115
          Top = 102
          DataBinding.DataField = #22383#24067#35201#27714
          DataBinding.DataSource = dsMain
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 100
          Width = 358
        end
        object Panel1: TPanel
          Left = 473
          Top = 102
          Width = 113
          Height = 100
          Caption = #22383#24067#25968#37327#35201#27714
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #24494#36719#38597#40657
          Font.Style = []
          ParentFont = False
          TabOrder = 4
        end
      end
    end
    object cxTabAttach: TcxTabSheet
      Caption = #38468#20214
      ImageIndex = 4
      object PnlAttach: TAutoPanel
        Left = 0
        Top = 0
        Width = 833
        Height = 361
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
          Height = 321
          Align = alClient
          ItemHeight = 12
          TabOrder = 1
          OnDblClick = lstAttachDblClick
        end
      end
    end
    object cxTabBOM: TcxTabSheet
      Caption = 'BOM'#28165#21333
      ImageIndex = 4
      object PnlBomTool: TAutoPanel
        Left = 0
        Top = 0
        Width = 833
        Height = 35
        Caption = #26597#30475'BOM'#28165#21333#21069#35831#20808#20445#23384#25968#25454
        Align = alTop
        Alignment = taLeftJustify
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object SeeBomBtn: TSpeedButton
          Tag = 99
          Left = 264
          Top = 7
          Width = 94
          Height = 22
          Caption = #21047#26032#25968#25454
          Flat = True
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            20000000000000040000C40E0000C40E00000000000000000000FFFFFF00C79A
            6C4AC79A6CC6FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE3FFFF
            FF00C79A6C7CC79A6CD2FFFFFF00C79A6C73C79A6C88FFFFFF00C79A6C65FFFF
            FF00C79A6C84C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C7DC79A6C77C79A6C77C79A
            6CE1FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C79FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C84FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6CE1FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A
            6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C84C79A6CB6C79A6C6AC79A
            6CD9FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A
            6C86C79A6CE5FFFFFF00C79A6C86C79A6CE2FFFFFF00C79A6C49FFFFFF00C79A
            6C5BC79A6CD9FFFFFF00C79A6C86C79A6CE5FFFFFF00C79A6C86C79A6CE5FFFF
            FF00C79A6C86C79A6CE5FFFFFF00C79A6C78C79A6C82FFFFFF00}
          OnClick = SeeBomBtnClick
        end
        object SpeedButton3: TSpeedButton
          Tag = 99
          Left = 472
          Top = 7
          Width = 94
          Height = 22
          Caption = #23548#20986'BOM'
          Flat = True
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
            DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
            000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
            0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
            080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
          OnClick = SpeedButton3Click
        end
        object BtnEdtBOM: TSpeedButton
          Tag = 99
          Left = 654
          Top = 7
          Width = 94
          Height = 22
          Caption = #32534#36753'BOM'
          Flat = True
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000C40E0000C40E00000000000000000000FF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000FF00FFFF00FF00000080800080808080808080800080808080
            8080808000808080808080808000808080808080808000000000FF00FF000000
            8080800000000000000000000000000000000000000000000000000000000000
            00000000000000000000FF00FF000000808000000000FFFFFFFFFFFFFFFFFFFF
            FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000000000FF00FF000000
            808080000000FFFFFF800000800000FFFFFF000000000000FFFFFF8000008000
            00FFFFFF000000000000FF00FF000000808000000000FFFFFFFFFFFFFFFFFFFF
            FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000000000FF00FF000000
            808080000000FFFFFF800000800000FFFFFF000000000000FFFFFF8000008000
            00FFFFFF000000000000FF00FF000000808000000000FFFFFFFFFFFFFFFFFFFF
            FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000000000FF00FF000000
            808080000000FFFFFF800000800000FFFFFF000000000000FFFFFF8000008000
            00FFFFFF000000000000FF00FF000000808000000000FFFFFFFFFFFFFFFFFFFF
            FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000000000FF00FF000000
            8080800000000000000000000000000000000000000000000000000000000000
            00000000000000000000FF00FF00000080800080808080800080808080800080
            8000808080808000808000808080808000808080808000000000FF00FFFF00FF
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
          OnClick = BtnEdtBOMClick
        end
      end
      object cxGBom: TcxGrid
        Left = 0
        Top = 35
        Width = 833
        Height = 326
        Align = alClient
        TabOrder = 1
        object ViewBom: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = ViewBomCustomDrawCell
          DataController.DataSource = dsBom
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#34892
              Kind = skCount
              FieldName = #29289#26009#32534#30721
              Column = BomBM
            end
            item
              Format = '0.000'
              Kind = skSum
              FieldName = #24635#29992#26009
              Column = BomZYL
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.CellEndEllipsis = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object BomSKU: TcxGridDBColumn
            DataBinding.FieldName = 'SKU'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.CellMerging = True
            Width = 80
          end
          object BomLB: TcxGridDBColumn
            DataBinding.FieldName = #29289#26009#31867#21035
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.CellMerging = True
            Width = 80
          end
          object BomBM: TcxGridDBColumn
            DataBinding.FieldName = #29289#26009#32534#30721
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomMC: TcxGridDBColumn
            DataBinding.FieldName = #29289#26009#21517#31216
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 150
          end
          object BomGX: TcxGridDBColumn
            DataBinding.FieldName = #24037#24207
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomDH: TcxGridDBColumn
            DataBinding.FieldName = #21333#32791
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomDW: TcxGridDBColumn
            DataBinding.FieldName = #29289#26009#21333#20301
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomSL: TcxGridDBColumn
            DataBinding.FieldName = #35746#21333#25968#37327
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomZYL: TcxGridDBColumn
            DataBinding.FieldName = #24635#29992#26009
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DecimalPlaces = 3
            Properties.DisplayFormat = '0.000'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomMTuuid: TcxGridDBColumn
            DataBinding.FieldName = 'MTuuid'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomYS: TcxGridDBColumn
            DataBinding.FieldName = #39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomMF: TcxGridDBColumn
            DataBinding.FieldName = #38376#24133
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomKZ: TcxGridDBColumn
            DataBinding.FieldName = #20811#37325
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomWXCC: TcxGridDBColumn
            DataBinding.FieldName = #22806#22411#23610#23544
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomCPGG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomMLMC: TcxGridDBColumn
            DataBinding.FieldName = #38754#26009#21517#31216
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomCL: TcxGridDBColumn
            DataBinding.FieldName = #22788#29702
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object BomWLBZ: TcxGridDBColumn
            DataBinding.FieldName = #29289#26009#22791#27880
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
        end
        object LvBom: TcxGridLevel
          GridView = ViewBom
        end
      end
    end
  end
  object PnlHdr: TAutoPanel [5]
    Left = 0
    Top = 35
    Width = 833
    Height = 139
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 1
    object StaticText15: TLabel
      Left = 221
      Top = 7
      Width = 60
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #23458#25143#35746#21333#21495
      ParentBiDiMode = False
    end
    object StaticText16: TLabel
      Left = 441
      Top = 8
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #19979' '#21333' '#20154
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
      Left = 441
      Top = 29
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #24635' '#25968' '#37327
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
      Left = 222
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
      Left = 34
      Top = 76
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #38754#26009#35201#27714
      ParentBiDiMode = False
    end
    object Label2: TLabel
      Left = 629
      Top = 9
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #29702' '#21333' '#20154
      ParentBiDiMode = False
    end
    object Label3: TLabel
      Left = 441
      Top = 51
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #32986#24067#26085#26399
      ParentBiDiMode = False
    end
    object Label4: TLabel
      Left = 629
      Top = 51
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #33394#32986#26085#26399
      ParentBiDiMode = False
    end
    object Label5: TLabel
      Left = 441
      Top = 75
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #36741#26009#26085#26399
      ParentBiDiMode = False
    end
    object LabMB: TLabel
      Left = 441
      Top = 121
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #38754'    '#24067
      ParentBiDiMode = False
    end
    object LabPJ: TLabel
      Left = 34
      Top = 120
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #25340#25509#26448#26009
      ParentBiDiMode = False
    end
    object LabNL: TLabel
      Left = 644
      Top = 120
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #20869'    '#24088
      ParentBiDiMode = False
    end
    object Label9: TLabel
      Left = 629
      Top = 74
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #39564#36135#26085#26399
      ParentBiDiMode = False
    end
    object LblZZM: TLabel
      Left = 441
      Top = 98
      Width = 48
      Height = 12
      BiDiMode = bdLeftToRight
      Caption = #36861' '#36394' '#30721
      ParentBiDiMode = False
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 288
      Top = 5
      DataBinding.DataField = #23458#25143#35746#21333#21495
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 121
    end
    object XDRBox: TcxDBComboBox
      Left = 493
      Top = 5
      DataBinding.DataField = #19979#21333#20154
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
    object MCBox: TcxDBTextEdit
      Left = 86
      Top = 27
      DataBinding.DataField = #20135#21697#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 323
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 493
      Top = 27
      DataBinding.DataField = #24635#25968#37327
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 323
    end
    object xdrqBox: TcxDBDateEdit
      Left = 86
      Top = 49
      DataBinding.DataField = #19979#21333#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 121
    end
    object jhrqBox: TcxDBDateEdit
      Left = 288
      Top = 49
      DataBinding.DataField = #20132#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 121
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
      Top = 73
      DataBinding.DataField = #38754#26009#35201#27714
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 12
      Height = 42
      Width = 323
    end
    object LDRYBox: TcxDBComboBox
      Left = 695
      Top = 6
      DataBinding.DataField = #29702#21333#20154#21592
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 121
    end
    object pbrqBox: TcxDBDateEdit
      Left = 493
      Top = 49
      DataBinding.DataField = #32986#24067#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 121
    end
    object sprqBox: TcxDBDateEdit
      Left = 695
      Top = 49
      DataBinding.DataField = #33394#32986#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 121
    end
    object flrqBox: TcxDBDateEdit
      Left = 493
      Top = 72
      DataBinding.DataField = #36741#26009#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 121
    end
    object BoxMB: TcxDBTextEdit
      Left = 493
      Top = 118
      DataBinding.DataField = #38754#24067
      DataBinding.DataSource = dsMain
      TabOrder = 15
      Width = 121
    end
    object BoxPJ: TcxDBTextEdit
      Left = 86
      Top = 118
      DataBinding.DataField = #25340#25509#26448#26009
      DataBinding.DataSource = dsMain
      TabOrder = 14
      Width = 323
    end
    object BoxNL: TcxDBTextEdit
      Left = 696
      Top = 118
      DataBinding.DataField = #20869#24088
      DataBinding.DataSource = dsMain
      TabOrder = 16
      Width = 121
    end
    object yhrqBox: TcxDBDateEdit
      Left = 695
      Top = 72
      DataBinding.DataField = #39564#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 11
      Width = 121
    end
    object ZZMBox: TcxDBTextEdit
      Left = 493
      Top = 95
      DataBinding.DataField = #36861#36394#30721
      DataBinding.DataSource = dsMain
      TabOrder = 13
      Width = 121
    end
  end
  inherited PnlQs: TAutoPanel [6]
    Top = 594
    Width = 833
    TabOrder = 6
    ExplicitTop = 594
    ExplicitWidth = 833
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsMainBeforePost
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsDtlBeforePost
    BeforeDelete = cdsDtlBeforeDelete
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333#26126#32454'  Where ID=0')
  end
  inherited POPMustInPut: TPopupMenu
    Left = 304
    Top = 296
    object mnuYmx: TMenuItem [0]
      Caption = #23548#20837'"'#20122#39532#36874#35746#21333#21512#21516'"'#20869#23481
      OnClick = mnuYmxClick
    end
    object N9: TMenuItem [1]
      Caption = '-'
    end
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
    object mnuAddAllCC: TMenuItem
      Caption = #23558#25152#26377#23610#23544#21152#20837#35009#21098#23610#23544#34920
      OnClick = mnuAddAllCCClick
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object mnuSelCjcc: TMenuItem
      Caption = #36873#25321'<'#35009#21098#23610#23544#29992#26009#34920'>'
      OnClick = mnuSelCjccClick
    end
    object N8: TMenuItem
      Caption = '-'
    end
    object mnuExcel1: TMenuItem
      Caption = #23548#20986#33267'&Excel'
      OnClick = mnuExcel1Click
    end
  end
  object cdsHXMX: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select Top 0'
      '       '#23458#25143#20135#21697#32534#21495' as '#23458#25143#20135#21697#32534#21495'1,'#33457#22411#20013#25991#21517#31216' as '#33457#22411#20013#25991#21517#31216'1,'#33457#22411#31295#22270' as '#33457#22411#31295#22270'1,'
      '       '#23458#25143#20135#21697#32534#21495' as '#23458#25143#20135#21697#32534#21495'2,'#33457#22411#20013#25991#21517#31216' as '#33457#22411#20013#25991#21517#31216'2,'#33457#22411#31295#22270' as '#33457#22411#31295#22270'2,'
      '       '#23458#25143#20135#21697#32534#21495' as '#23458#25143#20135#21697#32534#21495'3,'#33457#22411#20013#25991#21517#31216' as '#33457#22411#20013#25991#21517#31216'3,'#33457#22411#31295#22270' as '#33457#22411#31295#22270'3'
      'From '#29983#20135#20256#36882#21333#26126#32454)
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
  object PopPrnMenu1: TPopupMenu
    Left = 568
    Top = 456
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
    Left = 184
    Top = 208
  end
  object cdsGSLX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#24207#21495','#26684#24335#31867#22411' From F_'#20256#36882#21333#26684#24335#31867#22411
      'Where ISNULL('#31105#29992',0)=0'
      'Order By '#24207#21495)
    Left = 88
    Top = 304
  end
  object dsGSLX: TDataSource
    DataSet = cdsGSLX
    Left = 120
    Top = 304
  end
  object OpenPicDlg: TOpenPictureDialog
    DefaultExt = '.Jpg'
    Filter = 'JPEG Image File (*.jpg)|*.jpg|JPEG Image File (*.jpeg)|*.jpeg'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 568
    Top = 416
  end
  object cdsSXB: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select Top 0'
      '       '#23458#25143#20135#21697#32534#21495' as '#23458#25143#20135#21697#32534#21495'1,'#27927#26631' as '#27927#26631'1,'#27927#26631#22270' as '#27927#26631#22270'1,'
      '       '#23458#25143#20135#21697#32534#21495' as '#23458#25143#20135#21697#32534#21495'2,'#27927#26631' as '#27927#26631'2,'#27927#26631#22270' as '#27927#26631#22270'2,'
      '       '#23458#25143#20135#21697#32534#21495' as '#23458#25143#20135#21697#32534#21495'3,'#27927#26631' as '#27927#26631'3,'#27927#26631#22270' as '#27927#26631#22270'3'
      'From '#29983#20135#20256#36882#21333#26126#32454)
    Left = 624
    Top = 520
  end
  object dsSXB: TDataSource
    DataSet = cdsSXB
    Left = 672
    Top = 520
  end
  object RmSXB: TRMDBDataSet
    DataSet = cdsSXB
    Left = 720
    Top = 520
  end
  object dlgOpen1: TOpenDialog
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xlsx|'#25152#26377#25991#20214'(*.*)|*.*'
    Left = 400
    Top = 336
  end
  object dlgSave1: TSaveDialog
    Left = 480
    Top = 352
  end
  object cdsFLMx: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsFLMxNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#29983#20135#20256#36882#21333#26126#32454'_'#36741#26009'  Where ID=0 Order By '#24207#21495' ASC')
    Left = 288
    Top = 216
  end
  object dsFLMx: TDataSource
    DataSet = cdsFLMx
    Left = 336
    Top = 216
  end
  object cdsBom: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.'#33719#21462#35746#21333'BOM'#28165#21333' '#39'15115-1'#39)
    Left = 96
    Top = 416
  end
  object dsBom: TDataSource
    DataSet = cdsBom
    Left = 128
    Top = 416
  end
  object PMenuFX: TPopupMenu
    Left = 536
    Top = 272
    object mnuOpenFx: TMenuItem
      Caption = #25171#24320#20998#31665#25968#25454'(&O)'
      OnClick = mnuOpenFxClick
    end
    object N10: TMenuItem
      Caption = '-'
    end
    object mnuNewFx: TMenuItem
      Caption = #37325#26032#24320#22987#20998#31665'(&F)'
      OnClick = mnuNewFxClick
    end
  end
end
