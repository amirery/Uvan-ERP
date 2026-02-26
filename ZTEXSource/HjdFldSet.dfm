inherited FrmHjdFldSet: TFrmHjdFldSet
  BorderStyle = bsDialog
  Caption = #26680#20215#21333#20869#23481#35774#32622
  ClientHeight = 449
  ClientWidth = 738
  OnCloseQuery = FormCloseQuery
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 744
  ExplicitHeight = 478
  PixelsPerInch = 96
  TextHeight = 12
  object pnlMain: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 738
    Height = 404
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object PnlLeft: TAutoPanel
      Left = 2
      Top = 2
      Width = 351
      Height = 400
      Align = alLeft
      BevelInner = bvLowered
      TabOrder = 0
      object AutoPanel2: TAutoPanel
        Left = 2
        Top = 2
        Width = 347
        Height = 41
        Align = alTop
        Alignment = taLeftJustify
        BevelInner = bvLowered
        Caption = '  '#34920#26684#21306#19968
        TabOrder = 0
        object btn1: TSpeedButton
          Left = 203
          Top = 10
          Width = 57
          Height = 22
          Cursor = crHandPoint
          Caption = #22686#21152
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000003000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
            DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
            DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
            B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
            DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          ParentFont = False
          OnClick = btn1Click
        end
        object btn2: TSpeedButton
          Left = 272
          Top = 10
          Width = 57
          Height = 22
          Cursor = crHandPoint
          Caption = #21024#38500
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFF99FFFFFFF99FFFF9999FFFFFF
            9FFFFFF999FFFFF9FFFFFFFF999FFF99FFFFFFFFF999999FFFFFFFFFFF9999FF
            FFFFFFFFFF9999FFFFFFFFFFF999999FFFFFFFF9999FFF99FFFFFF9999FFFFF9
            9FFFFF99FFFFFFFF99FFFFFFFFFFFFFFF9FFFFFFFFFFFFFFFFFF}
          ParentFont = False
          OnClick = btn2Click
        end
        object chkShowDel: TcxCheckBox
          Left = 88
          Top = 10
          Caption = #26174#31034#24050#21024#38500
          ParentFont = False
          Properties.Alignment = taRightJustify
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clMaroon
          Style.Font.Height = -12
          Style.Font.Name = #23435#20307
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
          OnClick = chkShowDelClick
          Width = 89
        end
      end
      object cxGrid1: TcxGrid
        Left = 2
        Top = 43
        Width = 347
        Height = 355
        Align = alClient
        TabOrder = 1
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnEditing = View1Editing
          DataController.DataSource = dsMain1
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsView.GroupByBox = False
          object View1XH: TcxGridDBColumn
            Caption = #24207#21495
            DataBinding.FieldName = #20301#32622#24207#21495
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 40
          end
          object View1FldName: TcxGridDBColumn
            DataBinding.FieldName = #23383#27573#21517#31216
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 84
          end
          object View1FldType: TcxGridDBColumn
            DataBinding.FieldName = #23383#27573#31867#22411
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              #23383#31526#20018
              #25968#23383)
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 57
          end
          object View1BoxType: TcxGridDBColumn
            Caption = #36755#20837#26694
            DataBinding.FieldName = #36755#20837#26694#31867#22411
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              #25991#26412#26694
              #25968#23383#26694
              #30334#20998#27604
              #19979#25289#26694
              #25353#38062#26694)
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 61
          end
          object View1Color: TcxGridDBColumn
            DataBinding.FieldName = #26174#31034#26684#24335
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Items.Strings = (
              ''
              ',0.00%;-,0.00%'
              ',0.00;-,0.00'
              '0%'
              '0.00%'
              '0.00'#31859
              '0.00'#20803'/'#20844#26020
              '0.00'#20803'/'#31859
              '0.0'#31859
              '0'#20811'/'#24179#26041#21400#31859
              #20803)
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 67
          end
          object View1Dis: TcxGridDBColumn
            DataBinding.FieldName = #31105#29992
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              46050000424D46050000000000003600000028000000240000000C0000000100
              18000000000010050000130B0000130B00000000000000000000F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F01B1B1B0000000000000000000000000000000000000000
              00000000222222F0F0F0F0F0F01B1B1B00000000000000000000000000000000
              00000000000000001B1B1BF0F0F0F0F0F0222222000000000000000000000000
              000000000000000000000000141414F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFB7B7B1DEDED8FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
              F0F0F0F0F0000000FFFFFF9F9F860202840E0E72D2D2B9FFFFFFFFFFFFFFFFFF
              000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
              FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000B7B7AC02027E0202FF0202F7
              1A1A64CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              4949C90202FF7474FC4848FB0202F41A1A64CACAB4FFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
              F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
              000000F0F0F0F0F0F00000008282FF5858F5FFFFFDFFFFFF3434FE0202FC0B0B
              62D6D6C9000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
              FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFCFCFEFFFFFF4040FF0202F65353AC000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2929F26161FF000000F0
              F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              505050F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F02A2A2A0000000000000000
              00000000000000000000000000000000323232F0F0F0F0F0F000000000000000
              00000000000000000000000000000000000000002A2A2AF0F0F0F0F0F0000000
              000000000000000000000000000000000000000000000000232323F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 42
          end
        end
        object Lv1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object PnlRight: TAutoPanel
      Left = 385
      Top = 2
      Width = 351
      Height = 400
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 1
      object AutoPanel4: TAutoPanel
        Left = 2
        Top = 2
        Width = 347
        Height = 41
        Align = alTop
        Alignment = taLeftJustify
        BevelInner = bvLowered
        Caption = '  '#34920#26684#21306#20108
        TabOrder = 0
        object btn3: TSpeedButton
          Left = 203
          Top = 10
          Width = 57
          Height = 22
          Cursor = crHandPoint
          Caption = #22686#21152
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000003000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
            DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
            DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
            B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
            DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          ParentFont = False
          OnClick = btn3Click
        end
        object btn4: TSpeedButton
          Left = 272
          Top = 10
          Width = 57
          Height = 22
          Cursor = crHandPoint
          Caption = #21024#38500
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFF99FFFFFFF99FFFF9999FFFFFF
            9FFFFFF999FFFFF9FFFFFFFF999FFF99FFFFFFFFF999999FFFFFFFFFFF9999FF
            FFFFFFFFFF9999FFFFFFFFFFF999999FFFFFFFF9999FFF99FFFFFF9999FFFFF9
            9FFFFF99FFFFFFFF99FFFFFFFFFFFFFFF9FFFFFFFFFFFFFFFFFF}
          ParentFont = False
          OnClick = btn4Click
        end
      end
      object cxGrid2: TcxGrid
        Left = 2
        Top = 43
        Width = 347
        Height = 355
        Align = alClient
        TabOrder = 1
        object View2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnEditing = View2Editing
          DataController.DataSource = dsMain2
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsView.GroupByBox = False
          object View2XH: TcxGridDBColumn
            Caption = #24207#21495
            DataBinding.FieldName = #20301#32622#24207#21495
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 40
          end
          object View2FldName: TcxGridDBColumn
            DataBinding.FieldName = #23383#27573#21517#31216
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 84
          end
          object View2FldType: TcxGridDBColumn
            DataBinding.FieldName = #23383#27573#31867#22411
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              #23383#31526#20018
              #25968#23383)
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 58
          end
          object View2BoxType: TcxGridDBColumn
            Caption = #36755#20837#26694
            DataBinding.FieldName = #36755#20837#26694#31867#22411
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              #25991#26412#26694
              #25968#23383#26694
              #30334#20998#27604
              #19979#25289#26694
              #25353#38062#26694)
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 61
          end
          object View2Color: TcxGridDBColumn
            DataBinding.FieldName = #26174#31034#26684#24335
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Items.Strings = (
              ''
              ',0.00%;-,0.00%'
              ',0.00;-,0.00'
              '0%'
              '0.00%'
              '0.00'#31859
              '0.00'#20803'/'#20844#26020
              '0.00'#20803'/'#31859
              '0.0'#31859
              '0'#20811'/'#24179#26041#21400#31859
              #20803)
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 58
          end
          object View2Dis: TcxGridDBColumn
            DataBinding.FieldName = #31105#29992
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              46050000424D46050000000000003600000028000000240000000C0000000100
              18000000000010050000130B0000130B00000000000000000000F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F01B1B1B0000000000000000000000000000000000000000
              00000000222222F0F0F0F0F0F01B1B1B00000000000000000000000000000000
              00000000000000001B1B1BF0F0F0F0F0F0222222000000000000000000000000
              000000000000000000000000141414F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFB7B7B1DEDED8FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
              F0F0F0F0F0000000FFFFFF9F9F860202840E0E72D2D2B9FFFFFFFFFFFFFFFFFF
              000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
              FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000B7B7AC02027E0202FF0202F7
              1A1A64CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              4949C90202FF7474FC4848FB0202F41A1A64CACAB4FFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
              F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
              000000F0F0F0F0F0F00000008282FF5858F5FFFFFDFFFFFF3434FE0202FC0B0B
              62D6D6C9000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
              FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
              FFFCFCFEFFFFFF4040FF0202F65353AC000000F0F0F0F0F0F0000000FFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
              F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2929F26161FF000000F0
              F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              505050F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F02A2A2A0000000000000000
              00000000000000000000000000000000323232F0F0F0F0F0F000000000000000
              00000000000000000000000000000000000000002A2A2AF0F0F0F0F0F0000000
              000000000000000000000000000000000000000000000000232323F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
              F0F0F0F0F0F0F0F0F0F0}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Filtering = False
            Width = 42
          end
        end
        object Lv2: TcxGridLevel
          GridView = View2
        end
      end
    end
  end
  object AutoPanel1: TAutoPanel [1]
    Left = 0
    Top = 404
    Width = 738
    Height = 45
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object BtnApply: TBitBtn
      Left = 120
      Top = 6
      Width = 105
      Height = 33
      Cursor = crHandPoint
      Caption = #24212#29992#25152#26377'(&A)'
      TabOrder = 0
      OnClick = BtnApplyClick
      Glyph.Data = {
        F2010000424DF201000000000000760000002800000024000000130000000100
        0400000000007C01000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333334433333
        3333333333388F3333333333000033334224333333333333338338F333333333
        0000333422224333333333333833338F33333333000033422222243333333333
        83333338F3333333000034222A22224333333338F33F33338F33333300003222
        A2A2224333333338F383F3338F33333300003A2A222A222433333338F8333F33
        38F33333000034A22222A22243333338833333F3338F333300004222A2222A22
        2433338F338F333F3338F3330000222A3A2224A22243338F3838F338F3338F33
        0000A2A333A2224A2224338F83338F338F3338F300003A33333A2224A2224338
        333338F338F3338F000033333333A2224A2243333333338F338F338F00003333
        33333A2224A2233333333338F338F83300003333333333A2224A333333333333
        8F338F33000033333333333A222433333333333338F338F30000333333333333
        A224333333333333338F38F300003333333333333A223333333333333338F8F3
        000033333333333333A3333333333333333383330000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 472
      Top = 6
      Width = 105
      Height = 33
      Cursor = crHandPoint
      Caption = #25552#20132'(&O)'
      TabOrder = 1
      OnClick = BitBtn2Click
      Kind = bkOK
    end
    object BitBtn3: TBitBtn
      Left = 611
      Top = 6
      Width = 105
      Height = 33
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      TabOrder = 2
      OnClick = BitBtn3Click
      Kind = bkCancel
    end
    object BitBtn1: TBitBtn
      Left = 9
      Top = 6
      Width = 72
      Height = 33
      Cursor = crHandPoint
      Caption = #21047#26032'(&R)'
      TabOrder = 3
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  inherited ClassTimer: TTimer
    Left = 64
    Top = 136
  end
  object cdsMain1: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMain1AfterEdit
    AfterEdit = cdsMain1AfterEdit
    AfterDelete = cdsMain1AfterEdit
    Parameters = <>
    SQL.Strings = (
      'Select * from '#26680#20215#21333#23383#27573' '
      'Where '#34920#26684#21495'=1'
      '  and isnull('#24050#21024#38500',0)=0'
      'Order By '#20301#32622#24207#21495)
    Left = 120
    Top = 104
  end
  object cdsMain2: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMain1AfterEdit
    AfterEdit = cdsMain1AfterEdit
    AfterDelete = cdsMain1AfterEdit
    Parameters = <>
    SQL.Strings = (
      'Select * from '#26680#20215#21333#23383#27573' '
      'Where '#34920#26684#21495'= 2'
      '  and isnull('#24050#21024#38500',0)=0'
      'Order By '#20301#32622#24207#21495)
    Left = 536
    Top = 104
  end
  object dsMain1: TDataSource
    DataSet = cdsMain1
    Left = 120
    Top = 136
  end
  object dsMain2: TDataSource
    DataSet = cdsMain2
    Left = 536
    Top = 136
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 64
    Top = 96
  end
end
