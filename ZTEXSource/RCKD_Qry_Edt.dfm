inherited FrmRCKDQryEdt: TFrmRCKDQryEdt
  Caption = #20837#24211#21333#32534#36753#26597#35810
  ClientHeight = 781
  ClientWidth = 1244
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1260
  ExplicitHeight = 820
  PixelsPerInch = 96
  TextHeight = 12
  object MsgPnl: TAutoPanel [0]
    Left = 371
    Top = 432
    Width = 497
    Height = 153
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'....'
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
  end
  object PnlTop1: TAutoPanel [1]
    Left = 0
    Top = 0
    Width = 1244
    Height = 49
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object lblMain: TLabel
      Left = 620
      Top = 11
      Width = 147
      Height = 28
      Caption = #20837#24211#21333#32534#36753#26597#35810
    end
    object RbGrp1: TcxRadioGroup
      Left = 2
      Top = 2
      Align = alLeft
      Caption = #20135#21697#31867#22411
      ParentFont = False
      Properties.Columns = 3
      Properties.Items = <
        item
          Caption = #21407#26448#26009
        end
        item
          Caption = #25104#21697
        end
        item
          Caption = #21322#25104#21697
        end>
      ItemIndex = 0
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 0
      OnClick = RbGrp1Click
      Height = 45
      Width = 189
    end
    object RbGrp2: TcxRadioGroup
      Left = 191
      Top = 2
      Align = alLeft
      Caption = #21333#25454#31867#22411
      ParentFont = False
      Properties.Columns = 3
      Properties.Items = <
        item
          Caption = #20837#24211#21333
        end
        item
          Caption = #20986#24211#21333
        end
        item
          Caption = #20840#37096
        end>
      ItemIndex = 0
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 1
      OnClick = RbGrp2Click
      Height = 45
      Width = 189
    end
  end
  object PnlHdr: TAutoPanel [2]
    Left = 0
    Top = 49
    Width = 1244
    Height = 80
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 9
      Width = 48
      Height = 12
      Caption = #26085#26399'  '#20174
    end
    object Label2: TLabel
      Left = 208
      Top = 9
      Width = 48
      Height = 12
      Caption = #33267'  '#26085#26399
    end
    object Label3: TLabel
      Left = 400
      Top = 9
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label4: TLabel
      Left = 592
      Top = 9
      Width = 48
      Height = 12
      Caption = #24037#21378#31616#31216
    end
    object Label5: TLabel
      Left = 208
      Top = 32
      Width = 48
      Height = 12
      Caption = #20135#21697#21517#31216
    end
    object Label6: TLabel
      Left = 400
      Top = 56
      Width = 48
      Height = 12
      Caption = #25152#23646#24037#24207
    end
    object SeeBtn: TSpeedButton
      Left = 982
      Top = 14
      Width = 51
      Height = 51
      Cursor = crHandPoint
      Caption = #26597#35810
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
      Layout = blGlyphTop
      OnClick = SeeBtnClick
    end
    object ExitBtn: TSpeedButton
      Left = 1170
      Top = 14
      Width = 51
      Height = 51
      Cursor = crHandPoint
      Caption = #36864#20986
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      Layout = blGlyphTop
      OnClick = ExitBtnClick
    end
    object Label8: TLabel
      Left = 400
      Top = 31
      Width = 48
      Height = 12
      Caption = #20135#21697#35268#26684
    end
    object Label9: TLabel
      Left = 16
      Top = 55
      Width = 48
      Height = 12
      Caption = #38376'    '#24133
    end
    object Label10: TLabel
      Left = 208
      Top = 55
      Width = 48
      Height = 12
      Caption = #39068'    '#33394
    end
    object Label11: TLabel
      Left = 592
      Top = 31
      Width = 48
      Height = 12
      Caption = #21046#21333#37096#38376
    end
    object Label12: TLabel
      Left = 592
      Top = 56
      Width = 48
      Height = 12
      Caption = #22791'    '#27880
    end
    object PrintBtn: TSpeedButton
      Left = 1111
      Top = 14
      Width = 51
      Height = 51
      Cursor = crHandPoint
      Caption = #25171#21360
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00C89561FDCA9865FFCA9765FFCA9765FFCA9765FFCA9764FFC997
        64FFC99764FFCA9865FFC89461FDFFFFFF00FFFFFF00FFFFFF00636363995D5D
        5DD2585858FFC79561FFF9F7F6FFF9F1ECFFF9F1EBFFF8F0E9FFF7EDE6FFF4EA
        E1FFF2E8DEFFFAF8F6FFC79461FF242424FF232323D12323237A6A6A6AFDA7A7
        A7FFB5B5B5FF818181FFAFACAAFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0
        BDFFC5C0BDFFADAAA8FF2C2C2CFFB5B5B5FF9B9B9BFF232323FF707070FFB5B5
        B5FFB5B5B5FF959595FF818181FF818181FF797979FF6E6E6EFF616161FF5252
        52FF434343FF424242FF6E6E6EFFB5B5B5FFB5B5B5FF252525FF757575FFBBBB
        BBFFBBBBBBFF8D8D8DFFD4D4D4FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9
        B9FFB9B9B9FFD3D3D3FF838383FFBBBBBBFFBBBBBBFF2A2A2AFF7A7A7AFFD7D7
        D7FFD7D7D7FF979797FFD8D8D8FFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
        BFFFBFBFBFFFD7D7D7FF8E8E8EFFD7D7D7FFD7D7D7FF3F3F3FFF7E7E7EFFF9F9
        F9FFF9F9F9FFABABABFFDFDFDFFFCBCBCBFFCBCBCBFFCBCBCBFFCBCBCBFFCBCB
        CBFFCBCBCBFFDFDFDFFFA3A3A3FFF9F9F9FFF9F9F9FF616161FF818181F9FCFC
        FCFFFCFCFCFFCBCBCBFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
        F2FFF2F2F2FFF2F2F2FFC6C6C6FFFCFCFCFFFCFCFCFF707070FE818181D2D2D2
        D2FFE8E8E8FF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D
        7DFF7D7D7DFF7D7D7DFF7D7D7DFFE8E8E8FFC4C4C4FF565656DC818181459A9A
        9AFFCCCCCCFFC78B4EFFF9F4EDFFFEE8D8FFFEE8D7FFFDE5D3FFFCE4D1FFFAE0
        C7FFF9DDC3FFFAF4EDFFC7854AFFC3C3C3FF747474FF47474745FFFFFF008181
        8163818181F3C5894CFFF9F4EFFFFEE7D7FFFDE7D5FFFCE6D2FFFBE1CCFFF8DC
        C2FFF6DABDFFFAF4EFFFC48348FF595959F353535363FFFFFF00FFFFFF00FFFF
        FF0081818109C5894BF9F9F4F0FFFCE6D3FFFDE7D3FFFBE3CDFFFAE0C8FFF5D6
        BBFFF3D4B5FFF8F4F0FFC38246F960606009FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894BF7F9F5F1FFFCE3CFFFFCE4CFFFFAE1CAFFF9DDC4FFF4E9
        DFFFF7F2ECFFF5EFE9FFC27E45FBFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894CF6F9F5F1FFFCE3CDFFFBE3CDFFF9E0C8FFF8DCC2FFFDFB
        F8FFFCE6CDFFE2B684FFBF7942A6FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C48649FAF7F2ECFFF8F4EEFFF8F3EDFFF8F3EDFFF8F2ECFFF2E6
        D7FFE2B27DFFDA9163F6B46B3E07FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C17D4460C88B4DBBC88C4FFEC88C4FFFC88D4FF7C98C4FF7C589
        4CFEC4763B94FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      Layout = blGlyphTop
      OnClick = PrintBtnClick
    end
    object lbl2: TLabel
      Left = 784
      Top = 9
      Width = 52
      Height = 12
      Caption = #20179#24211#21517#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 16
      Top = 32
      Width = 48
      Height = 12
      Caption = #20135#21697#32534#21495
    end
    object ExportBtn: TSpeedButton
      Left = 1052
      Top = 14
      Width = 51
      Height = 51
      Cursor = crHandPoint
      Caption = #23548#20986
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
      Layout = blGlyphTop
      OnClick = ExportBtnClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 68
      Top = 5
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 260
      Top = 5
      TabOrder = 1
      Width = 121
    end
    object GCJCBox: TcxComboBox
      Left = 644
      Top = 5
      TabOrder = 3
      Width = 121
    end
    object WGGXBox: TcxComboBox
      Left = 452
      Top = 52
      TabOrder = 12
      Width = 121
    end
    object CPGGBox: TcxTextEdit
      Left = 452
      Top = 28
      TabOrder = 8
      Width = 121
    end
    object MFBox: TcxTextEdit
      Left = 68
      Top = 52
      TabOrder = 10
      Width = 121
    end
    object YSBox: TcxTextEdit
      Left = 260
      Top = 52
      TabOrder = 11
      Width = 121
    end
    object BZBox: TcxTextEdit
      Left = 644
      Top = 52
      TabOrder = 13
      Width = 317
    end
    object ZDBMBox: TcxComboBox
      Left = 644
      Top = 29
      TabOrder = 9
      Width = 121
    end
    object CKMCBox: TcxComboBox
      Tag = 99
      Left = 840
      Top = 5
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 4
      Width = 121
    end
    object CPBHBox: TcxButtonEdit
      Left = 68
      Top = 28
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = CPBHBoxPropertiesButtonClick
      TabOrder = 6
      Width = 121
    end
    object DDHBox: TcxButtonEdit
      Left = 452
      Top = 5
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 2
      Width = 121
    end
    object CPMCBox: TcxTextEdit
      Left = 260
      Top = 28
      TabOrder = 7
      Width = 121
    end
    object LLCHK: TcxCheckBox
      Left = 784
      Top = 27
      Caption = #21487#39046#26009#29366#24577
      TabOrder = 5
      Width = 84
    end
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 129
    Width = 1244
    Height = 652
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
          FieldName = #20837#24211#24207#21495
        end
        item
          Kind = skSum
          FieldName = #25968#37327
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = #21547#31246#37329#39069
        end
        item
          Kind = skSum
          FieldName = #32467#31639#25968#37327
        end
        item
          Format = #20849' 0 '#34892
          Kind = skCount
          Column = View1MC
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1SL
        end
        item
          Format = '0'
          Kind = skSum
          Column = View1JSSL
        end
        item
          Format = '0.00'
          Kind = skSum
          Column = View1HSJE
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #31665#25968
          Column = View1XS
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.NavigatorOffset = 10
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 36
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      object View1FX: TcxGridDBColumn
        DataBinding.FieldName = #26041#21521
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1LX: TcxGridDBColumn
        DataBinding.FieldName = #31867#22411
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1HP: TcxGridDBColumn
        DataBinding.FieldName = #36135#21697#31867#22411
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1DJH: TcxGridDBColumn
        DataBinding.FieldName = #21333#25454#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1XH: TcxGridDBColumn
        DataBinding.FieldName = #24207#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 49
      end
      object View1RQ: TcxGridDBColumn
        DataBinding.FieldName = #26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1CP: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#31867#22411
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1CKM: TcxGridDBColumn
        DataBinding.FieldName = #20179#24211#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1JCRQ: TcxGridDBColumn
        DataBinding.FieldName = #36827#20986#20179#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1QXDDH: TcxGridDBColumn
        DataBinding.FieldName = #21435#21521#35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1GC: TcxGridDBColumn
        DataBinding.FieldName = #24037#21378#31616#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1GX: TcxGridDBColumn
        DataBinding.FieldName = #24037#24207
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object CPBH: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#32534#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1MC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 166
      end
      object View1GG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1HX: TcxGridDBColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1CC: TcxGridDBColumn
        DataBinding.FieldName = #22806#22411#23610#23544
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1MF: TcxGridDBColumn
        DataBinding.FieldName = #38376#24133
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1YS: TcxGridDBColumn
        DataBinding.FieldName = #39068#33394
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1PS: TcxGridDBColumn
        DataBinding.FieldName = #21305#25968
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1DW: TcxGridDBColumn
        DataBinding.FieldName = #25968#37327#21333#20301
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1JJFS: TcxGridDBColumn
        DataBinding.FieldName = #35745#20215#26041#24335
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1SL: TcxGridDBColumn
        Caption = #25968#37327'('#21547#27425#21697')'
        DataBinding.FieldName = #25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = View1SLPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 98
      end
      object View1XS: TcxGridDBColumn
        DataBinding.FieldName = #31665#25968
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1ZXSL: TcxGridDBColumn
        DataBinding.FieldName = #35013#31665#25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1KW: TcxGridDBColumn
        DataBinding.FieldName = #24211#20301
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1CLC: TcxGridDBColumn
        DataBinding.FieldName = #27425#21697#25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1MChi: TcxGridDBColumn
        DataBinding.FieldName = #30721#23610
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
      end
      object View1JSSL: TcxGridDBColumn
        DataBinding.FieldName = #32467#31639#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = View1JSSLPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1HSDJ: TcxGridDBColumn
        DataBinding.FieldName = #21547#31246#21333#20215
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = View1HSDJPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 84
      end
      object View1HSJE: TcxGridDBColumn
        DataBinding.FieldName = #21547#31246#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        Properties.OnValidate = View1HSJEPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 96
      end
      object View1KHH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1KHHPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 91
      end
      object View1BZ: TcxGridDBColumn
        DataBinding.FieldName = #22791#27880
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1BZPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 217
      end
      object View1QSZT: TcxGridDBColumn
        DataBinding.FieldName = #31614#23457#29366#24577
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1BM: TcxGridDBColumn
        DataBinding.FieldName = #37096#38376#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1YWY: TcxGridDBColumn
        DataBinding.FieldName = #19994#21153#21592#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1TJ: TcxGridDBColumn
        DataBinding.FieldName = #25552#20132
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1TT: TcxGridDBColumn
        DataBinding.FieldName = #20844#21496#25260#22836
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1CFQ: TcxGridDBColumn
        DataBinding.FieldName = #23384#25918#21306
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1ZL: TcxGridDBColumn
        DataBinding.FieldName = #37325#37327
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1ZX: TcxGridDBColumn
        DataBinding.FieldName = #32440#31665#23610#23544
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1MT: TcxGridDBColumn
        DataBinding.FieldName = #21787#22836
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1BZZL: TcxGridDBColumn
        DataBinding.FieldName = #21253#35013#37325#37327
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  inherited ClassTimer: TTimer
    Left = 725
    Top = 392
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 20 * FROM '#20837#20986#24211#21333#26126#32454'VIEW'
      'ORDER BY '#36135#21697#31867#22411','#26085#26399','#31867#22411' DESC')
    Left = 533
    Top = 392
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 565
    Top = 392
  end
  object OpenTimer: TTimer
    Interval = 220
    OnTimer = OpenTimerTimer
    Left = 693
    Top = 392
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <
      item
        GridView = View1
        HitTypes = []
        Index = 0
      end>
    Left = 597
    Top = 392
  end
end
