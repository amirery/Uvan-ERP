inherited FrmKckwAdj: TFrmKckwAdj
  Caption = #24211#23384#24211#20301#35843#25972
  ClientHeight = 437
  ClientWidth = 651
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 669
  ExplicitHeight = 478
  PixelsPerInch = 96
  TextHeight = 12
  object MsgPnl: TAutoPanel [0]
    Left = 160
    Top = 176
    Width = 334
    Height = 73
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
    OnDblClick = MsgPnlDblClick
  end
  object AutoGrpBox1: TAutoGrpBox [1]
    Left = 0
    Top = 41
    Width = 651
    Height = 85
    Align = alTop
    Caption = #20135#21697#20449#24687
    TabOrder = 1
    object LblLX: TLabel
      Left = 16
      Top = 24
      Width = 54
      Height = 12
      Caption = #27969' '#36716' '#30721':'
    end
    object Label2: TLabel
      Left = 232
      Top = 24
      Width = 54
      Height = 12
      Caption = #35746' '#21333' '#21495':'
    end
    object Label3: TLabel
      Left = 16
      Top = 50
      Width = 54
      Height = 12
      Caption = #20135#21697#21517#31216':'
    end
    object Label4: TLabel
      Left = 440
      Top = 24
      Width = 54
      Height = 12
      Caption = #39068'    '#33394':'
    end
    object Label5: TLabel
      Left = 440
      Top = 50
      Width = 54
      Height = 12
      Caption = #20135#21697#35268#26684':'
    end
    object BoxMTxt: TcxButtonEdit
      Left = 76
      Top = 21
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 0
      Text = 'BoxMTxt'
      Width = 141
    end
    object cxTextEdit1: TcxDBTextEdit
      Tag = 99
      Left = 288
      Top = 21
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMX
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 141
    end
    object cxTextEdit2: TcxDBTextEdit
      Tag = 99
      Left = 76
      Top = 47
      DataBinding.DataField = #20135#21697#21517#31216
      DataBinding.DataSource = dsMX
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 353
    end
    object cxTextEdit3: TcxDBTextEdit
      Tag = 99
      Left = 496
      Top = 21
      DataBinding.DataField = #39068#33394
      DataBinding.DataSource = dsMX
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 141
    end
    object cxTextEdit4: TcxDBTextEdit
      Tag = 99
      Left = 496
      Top = 47
      DataBinding.DataField = #20135#21697#35268#26684
      DataBinding.DataSource = dsMX
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 4
      Width = 141
    end
  end
  object AutoPanel1: TAutoPanel [2]
    Left = 0
    Top = 0
    Width = 651
    Height = 41
    Caption = #24211#23384#24211#20301#35843#25972
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label6: TLabel
      Left = 7
      Top = 17
      Width = 31
      Height = 20
      Caption = #27169#24335':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -14
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object SeeBtn: TSpeedButton
      Left = 552
      Top = 13
      Width = 85
      Height = 25
      Cursor = crHandPoint
      Caption = #21047#26032#25968#25454
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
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
      ParentFont = False
      OnClick = SeeBtnClick
    end
    object RB1: TRadioButton
      Left = 43
      Top = 20
      Width = 80
      Height = 17
      Cursor = crHandPoint
      Caption = #25353#27969#36716#30721
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -14
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
    end
    object RB2: TRadioButton
      Left = 129
      Top = 20
      Width = 80
      Height = 17
      Cursor = crHandPoint
      Caption = #25353#24211#20301
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -14
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object cxPage1: TcxPageControl [3]
    Left = 0
    Top = 126
    Width = 651
    Height = 311
    ActivePage = cxTabSheet1
    Align = alClient
    Style = 9
    TabOrder = 2
    OnChange = cxPage1Change
    ClientRectBottom = 311
    ClientRectRight = 651
    ClientRectTop = 19
    object cxTabSheet1: TcxTabSheet
      Caption = #24211#20301#35843#25972
      ImageIndex = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 651
        Height = 251
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsMX
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1LZM: TcxGridDBColumn
            DataBinding.FieldName = #27969#36716#30721
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Styles.Content = SvData.cxStyle1
            Width = 107
          end
          object View1DXS: TcxGridDBColumn
            DataBinding.FieldName = #35013#31665#25968#37327
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Styles.Content = SvData.cxStyle1
            Width = 80
          end
          object View1KW: TcxGridDBColumn
            Caption = #24403#21069#24211#20301
            DataBinding.FieldName = #24211#20301
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Styles.Content = SvData.cxStyle1
            Width = 80
          end
          object View1KCXS: TcxGridDBColumn
            DataBinding.FieldName = #24211#23384#31665#25968
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Styles.Content = SvData.cxStyle1
            Width = 80
          end
          object View1KCSL: TcxGridDBColumn
            DataBinding.FieldName = #24211#23384#25968#37327
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Styles.Content = SvData.cxStyle1
            Width = 80
          end
          object View1INKW: TcxGridDBColumn
            Caption = #31227#20837#24211#20301
            DataBinding.FieldName = 'IN'#24211#20301
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.OnValidate = View1INKWPropertiesValidate
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1INXS: TcxGridDBColumn
            Caption = #31227#20837#31665#25968
            DataBinding.FieldName = 'IN'#31665#25968
            PropertiesClassName = 'TcxTextEditProperties'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1INSL: TcxGridDBColumn
            Caption = #31227#20837#25968#37327
            DataBinding.FieldName = 'IN'#25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
        end
        object Lv1: TcxGridLevel
          GridView = View1
        end
      end
      object PnlBottom: TAutoPanel
        Left = 0
        Top = 251
        Width = 651
        Height = 41
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 1
        object SaveBtn: TBitBtn
          Left = 93
          Top = 6
          Width = 88
          Height = 28
          Cursor = crHandPoint
          Caption = #20445#23384'(&S)'
          Enabled = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = SaveBtnClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
            888888000000000000088033000000AA03088033000000AA03088033000000AA
            03088033000000000308803333333333330880330000000033088030BBBBBBBB
            03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
            00088030BBBBBBBB080880000000000000088888888888888888}
        end
        object ExitBtn: TBitBtn
          Tag = 99
          Left = 471
          Top = 6
          Width = 88
          Height = 28
          Cursor = crHandPoint
          Caption = #20851#38381'(&X)'
          TabOrder = 1
          OnClick = ExitBtnClick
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
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #21382#21490#35760#24405
      ImageIndex = 1
      object AutoPanel2: TAutoPanel
        Left = 0
        Top = 251
        Width = 651
        Height = 41
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 1
        ExplicitTop = 257
        object SaveBtn2: TBitBtn
          Left = 354
          Top = 6
          Width = 88
          Height = 28
          Cursor = crHandPoint
          Caption = #20445#23384'(&S)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = SaveBtn2Click
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
            888888000000000000088033000000AA03088033000000AA03088033000000AA
            03088033000000000308803333333333330880330000000033088030BBBBBBBB
            03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
            00088030BBBBBBBB080880000000000000088888888888888888}
        end
        object BitBtn2: TBitBtn
          Tag = 99
          Left = 499
          Top = 6
          Width = 88
          Height = 28
          Cursor = crHandPoint
          Caption = #20851#38381'(&X)'
          TabOrder = 3
          OnClick = ExitBtnClick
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
        object BitBtn1: TBitBtn
          Left = 63
          Top = 6
          Width = 88
          Height = 28
          Cursor = crHandPoint
          Caption = #22686#34892
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = BitBtn1Click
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
        object BitBtn3: TBitBtn
          Left = 208
          Top = 6
          Width = 88
          Height = 28
          Cursor = crHandPoint
          Caption = #21024#38500
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = BitBtn3Click
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFF99FFFFFFF99FFFF9999FFFFFF
            9FFFFFF999FFFFF9FFFFFFFF999FFF99FFFFFFFFF999999FFFFFFFFFFF9999FF
            FFFFFFFFFF9999FFFFFFFFFFF999999FFFFFFFF9999FFF99FFFFFF9999FFFFF9
            9FFFFF99FFFFFFFF99FFFFFFFFFFFFFFF9FFFFFFFFFFFFFFFFFF}
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 651
        Height = 251
        Align = alClient
        TabOrder = 0
        object View2: TcxGridDBBandedTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsHis
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.BandHeaders = False
          Bands = <
            item
              Caption = #22522#30784
              FixedKind = fkLeft
            end
            item
              Caption = #24211#23384
            end>
          object View2LZM: TcxGridDBBandedColumn
            DataBinding.FieldName = #27969#36716#30721
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 140
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View2RQ: TcxGridDBBandedColumn
            DataBinding.FieldName = #26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View2OUTKW: TcxGridDBBandedColumn
            DataBinding.FieldName = 'OUT'#24211#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object View2OUTXS: TcxGridDBBandedColumn
            DataBinding.FieldName = 'OUT'#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object View2OUTSL: TcxGridDBBandedColumn
            DataBinding.FieldName = 'OUT'#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object View2INKW: TcxGridDBBandedColumn
            DataBinding.FieldName = 'IN'#24211#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object View2INXS: TcxGridDBBandedColumn
            DataBinding.FieldName = 'IN'#31665#25968
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object View2INSL: TcxGridDBBandedColumn
            DataBinding.FieldName = 'IN'#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object View2BZ: TcxGridDBBandedColumn
            DataBinding.FieldName = #22791#27880
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
        end
        object Lv2: TcxGridLevel
          GridView = View2
        end
      end
    end
  end
  inherited ClassTimer: TTimer
    Left = 88
    Top = 248
  end
  object cdsMX: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterInsert = cdsMXAfterEdit
    AfterEdit = cdsMXAfterEdit
    Parameters = <>
    SQL.Strings = (
      'DBO.'#33719#21462#27969#36716#30721#24211#23384#26126#32454' '#39'7824101269738'#39','#39#39)
    Left = 152
    Top = 248
  end
  object dsMX: TDataSource
    DataSet = cdsMX
    Left = 192
    Top = 248
  end
  object cdsHis: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsHisAfterEdit
    AfterEdit = cdsHisAfterEdit
    AfterDelete = cdsHisAfterEdit
    OnNewRecord = cdsHisNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#20179#24211'_'#25104#21697#31227#24211#26126#32454
      'WHERE (1=1)'
      '  AND '#27969#36716#30721'='#39#39
      '  AND (OUT'#24211#20301'='#39#39' OR IN'#24211#20301'='#39#39')'
      'ORDER BY ID')
    Left = 368
    Top = 248
  end
  object dsHis: TDataSource
    DataSet = cdsHis
    Left = 408
    Top = 248
  end
end
