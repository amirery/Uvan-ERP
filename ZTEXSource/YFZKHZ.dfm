inherited FrmYfzkHz: TFrmYfzkHz
  Caption = #24212#20184#36134#27454#27719#24635#34920
  ClientHeight = 593
  ClientWidth = 1085
  WindowState = wsMaximized
  ExplicitWidth = 1101
  ExplicitHeight = 632
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1085
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Caption = #24212#20184#36134#27454#27719#24635#34920
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object cxTab1: TcxTabControl
      Left = 6
      Top = 6
      Width = 201
      Height = 29
      Cursor = crHandPoint
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #24494#36719#38597#40657' Light'
      Font.Style = []
      ParentFont = False
      Style = 9
      TabIndex = 0
      TabOrder = 0
      Tabs.Strings = (
        #30452#25509#27719#24635
        #25353#36134#26399#27719#24635)
      OnChange = cxTab1Change
      ClientRectBottom = 29
      ClientRectRight = 201
      ClientRectTop = 27
    end
  end
  object cxPage1: TcxPageControl [1]
    Left = 0
    Top = 41
    Width = 1085
    Height = 552
    ActivePage = cxTabSheet1
    Align = alClient
    TabOrder = 1
    OnChange = cxPage1Change
    ClientRectBottom = 548
    ClientRectLeft = 4
    ClientRectRight = 1081
    ClientRectTop = 24
    object cxTabSheet1: TcxTabSheet
      Caption = #30452#25509#27719#24635
      ImageIndex = 0
      object PnlHdr: TAutoPanel
        Left = 0
        Top = 0
        Width = 1077
        Height = 41
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Bevel1: TBevel
          Left = 2
          Top = 2
          Width = 345
          Height = 37
          Align = alLeft
          Shape = bsRightLine
        end
        object SeeBtn: TSpeedButton
          Left = 274
          Top = 11
          Width = 57
          Height = 22
          Cursor = crHandPoint
          Caption = #21047#26032
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
            66666666600066660006666660A066660A066666600086680006666660A00000
            0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
            066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
            666660FF00000086666666006666666666666666666666666666}
          OnClick = SeeBtnClick
        end
        object BtnInit: TSpeedButton
          Left = 388
          Top = 8
          Width = 105
          Height = 26
          Cursor = crHandPoint
          Caption = #26597#30475#26399#21021#20313#39069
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
          OnClick = BtnInitClick
        end
        object BtnJZ: TSpeedButton
          Left = 621
          Top = 8
          Width = 105
          Height = 26
          Cursor = crHandPoint
          Caption = #32467#36716#26412#26399#25968#25454
          Enabled = False
          Glyph.Data = {
            DE000000424DDE0000000000000076000000280000000D0000000D0000000100
            0400000000006800000000000000000000001000000000000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777077777
            7000777770607777700077770666077770007770660660777000770660606607
            7000700006660000700077706666607770007706666666077000700006660000
            7000777706660777700077770666077770007777066607777000777700000777
            7000}
          OnClick = BtnJZClick
        end
        object BtnUnJZ: TSpeedButton
          Left = 737
          Top = 8
          Width = 105
          Height = 26
          Cursor = crHandPoint
          Caption = #21462#28040#26412#26399#32467#36716
          Enabled = False
          Glyph.Data = {
            DE000000424DDE0000000000000076000000280000000D0000000D0000000100
            0400000000006800000000000000000000001000000000000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777700000777
            7000777706660777700077770666077770007777066607777000700006660000
            7000770666666607700077706666607770007000066600007000770660606607
            7000777066066077700077770666077770007777706077777000777777077777
            7000}
          OnClick = BtnUnJZClick
        end
        object BtnPrint: TSpeedButton
          Left = 854
          Top = 8
          Width = 105
          Height = 26
          Cursor = crHandPoint
          Caption = #25171#21360#27719#24635#34920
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
          OnClick = BtnPrintClick
        end
        object ExitBtn: TSpeedButton
          Left = 970
          Top = 8
          Width = 105
          Height = 26
          Cursor = crHandPoint
          Caption = #20851#38381
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
            666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
            6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
            60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
            6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
          OnClick = ExitBtnClick
        end
        object Label2: TLabel
          Left = 8
          Top = 15
          Width = 48
          Height = 12
          Caption = #20250#35745#24180#24230
        end
        object Label1: TLabel
          Left = 158
          Top = 16
          Width = 24
          Height = 12
          Caption = #26376#20221
        end
        object BtnCalc: TSpeedButton
          Left = 504
          Top = 8
          Width = 105
          Height = 26
          Cursor = crHandPoint
          Caption = #35745#31639#26412#26399#25910#25903
          Enabled = False
          Glyph.Data = {
            72020000424D720200000000000036000000280000000E0000000D0000000100
            1800000000003C02000000000000000000000000000000000000CED3D6CED3D6
            CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3
            D6CED3D6FFFFCED3D6CED3D6848284000000CED3D6848284000000CED3D68482
            84000000CED3D6848284000000CED3D67400CED3D6CED3D6FFFFFF000000CED3
            D6FFFFFF000000CED3D6FFFFFF000000CED3D6FFFFFF000000CED3D60000CED3
            D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CE
            D3D6CED3D6CED3D60000CED3D6CED3D6848284000000CED3D6848284000000CE
            D3D6848284000000CED3D6848284000000CED3D60000CED3D6CED3D6FFFFFF00
            0000CED3D6FFFFFF000000CED3D6FFFFFF000000CED3D6FFFFFF000000CED3D6
            0000CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6
            CED3D6CED3D6CED3D6CED3D60000CED3D6CED3D6848284000000CED3D6848284
            000000CED3D6848284000000CED3D6848284000000CED3D60000CED3D6CED3D6
            FFFFFF000000CED3D6FFFFFF000000CED3D6FFFFFF000000CED3D6FFFFFF0000
            00CED3D60000CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3D6CED3
            D6CED3D6CED3D6CED3D6CED3D6CED3D6000031F3E731F3E731F3E731F3E731F3
            E731F3E731F3E731F3E731F3E731F3E731F3E731F3E731F3E731F3E7000031F3
            E731F3E731F3E731F3E731F3E731F3E731F3E731F3E731F3E731F3E731F3E731
            F3E731F3E731F3E7000031F3E731F3E731F3E731F3E731F3E731F3E731F3E731
            F3E731F3E731F3E731F3E731F3E731F3E731F3E70000}
          OnClick = BtnCalcClick
        end
        object BoxYea: TcxComboBox
          Left = 62
          Top = 12
          TabOrder = 0
          Text = #20250#35745#24180#24230
          Width = 84
        end
        object BoxMon: TcxComboBox
          Left = 184
          Top = 12
          Properties.Items.Strings = (
            '<'#20840#24180'>'
            '01'#26376
            '02'#26376
            '03'#26376
            '04'#26376
            '05'#26376
            '06'#26376
            '07'#26376
            '08'#26376
            '09'#26376
            '10'#26376
            '11'#26376
            '12'#26376)
          Properties.OnCloseUp = BoxMonPropertiesCloseUp
          TabOrder = 1
          Text = #26376#20221
          Width = 84
        end
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 41
        Width = 1077
        Height = 483
        Align = alClient
        TabOrder = 1
        object View1: TcxGridDBTableView
          PopupMenu = PopupMenu1
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View1CustomDrawCell
          OnFocusedRecordChanged = View1FocusedRecordChanged
          DataController.DataSource = dsMain
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#34892
              Kind = skCount
              FieldName = #24037#21378#31616#31216
              Column = View1GCJC
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26399#21021#20313#39069
              Column = View1QCYE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26412#26399#24050#20184#37329#39069
              Column = View1BQYFJE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26412#26399#24212#20184#37329#39069
              Column = View1BQFKJE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26399#26411#20313#39069
              Column = View1QMYE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26399#21021#26410#24320#31080#37329#39069
              Column = View1QCWKPJE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26412#26399#24050#24320#31080#37329#39069
              Column = View1BQYKPJE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #26399#26411#26410#24320#31080#37329#39069
              Column = View1QMWKPJE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #24320#31080#26410#20184
              Column = View1KPWF
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsBehavior.PullFocusing = True
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1GCJC: TcxGridDBColumn
            DataBinding.FieldName = #24037#21378#31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 220
          end
          object View1KHLX: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#31867#22411
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 90
          end
          object View1QCYE: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#20313#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1BQYFJE: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#24212#20184#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1BQFKJE: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#24050#20184#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1QMYE: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#20313#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1QCWKPJE: TcxGridDBColumn
            DataBinding.FieldName = #26399#21021#26410#24320#31080#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1BQYKPJE: TcxGridDBColumn
            DataBinding.FieldName = #26412#26399#24050#24320#31080#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1QMWKPJE: TcxGridDBColumn
            DataBinding.FieldName = #26399#26411#26410#24320#31080#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
          object View1KPWF: TcxGridDBColumn
            DataBinding.FieldName = #24320#31080#26410#20184
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 120
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #25353#36134#26399#27719#24635
      ImageIndex = 1
      object AutoPanel1: TAutoPanel
        Left = 0
        Top = 0
        Width = 1077
        Height = 33
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        Visible = False
        object seeBtn2: TSpeedButton
          Left = 26
          Top = 5
          Width = 103
          Height = 22
          Cursor = crHandPoint
          Caption = #21047#26032#25968#25454
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
            66666666600066660006666660A066660A066666600086680006666660A00000
            0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
            066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
            666660FF00000086666666006666666666666666666666666666}
          OnClick = seeBtn2Click
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 33
        Width = 1077
        Height = 491
        Align = alClient
        TabOrder = 1
        object View2: TcxGridDBTableView
          PopupMenu = PopupMenu1
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = View1CustomDrawCell
          OnFocusedRecordChanged = View1FocusedRecordChanged
          DataController.DataSource = dsYFZ
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = #39044#20184#27454
              Column = View2YFK
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'Je120'
              Column = View2Je120
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'Je120over'
              Column = View2Je120over
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'Je30'
              Column = View2Je30
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'Je60'
              Column = View2Je60
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'Je90'
              Column = View2Je90
            end
            item
              Format = ',0.00'
              Kind = skSum
              FieldName = 'JeAll'
              Column = View2JeAll
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsBehavior.PullFocusing = True
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View2JSDW: TcxGridDBColumn
            Caption = #20379#24212#21830#21517#31216
            DataBinding.FieldName = #32467#31639#21333#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 150
          end
          object View2YFK: TcxGridDBColumn
            DataBinding.FieldName = #39044#20184#27454
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2KPRQ: TcxGridDBColumn
            DataBinding.FieldName = #24320#31080#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2Je30: TcxGridDBColumn
            Caption = '0'#65374'30'#22825
            DataBinding.FieldName = 'Je30'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2Je60: TcxGridDBColumn
            Caption = '30'#65374'60'#22825
            DataBinding.FieldName = 'Je60'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2Je90: TcxGridDBColumn
            Caption = '60'#65374'90'#22825
            DataBinding.FieldName = 'Je90'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2Je120: TcxGridDBColumn
            Caption = '90'#65374'120'#22825
            DataBinding.FieldName = 'Je120'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2Je120over: TcxGridDBColumn
            Caption = '120'#22825#20197#19978
            DataBinding.FieldName = 'Je120over'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View2JeAll: TcxGridDBColumn
            DataBinding.FieldName = 'JeAll'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
        end
        object Lv2: TcxGridLevel
          GridView = View2
        end
      end
    end
  end
  object MsgPnl: TAutoPanel [2]
    Left = 328
    Top = 248
    Width = 321
    Height = 129
    BevelInner = bvLowered
    Caption = #27491#22312#22788#29702#25968#25454#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    TabOrder = 2
    Visible = False
    object pbar1: TProgressBar
      Left = 2
      Top = 110
      Width = 317
      Height = 17
      Align = alBottom
      Position = 40
      TabOrder = 0
      ExplicitLeft = 88
      ExplicitTop = 104
      ExplicitWidth = 150
    end
  end
  inherited ClassTimer: TTimer
    Left = 488
    Top = 184
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    AfterClose = cdsMainAfterClose
    Parameters = <>
    SQL.Strings = (
      'dbo.'#24212#20184#24080#27454#27719#24635#26597#35810' '#39'201301'#39)
    Left = 288
    Top = 136
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 336
    Top = 136
  end
  object cxMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 400
    Top = 136
  end
  object OpenTimer: TTimer
    Interval = 220
    OnTimer = OpenTimerTimer
    Left = 136
    Top = 176
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 376
    Top = 280
    object nStopMnu: TMenuItem
      Caption = #20572#29992#35813#24037#21378
      OnClick = nStopMnuClick
    end
    object nOkMnu: TMenuItem
      Caption = #21551#29992#35813#24037#21378
      OnClick = nOkMnuClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object nExportMnu: TMenuItem
      Caption = #23548#20986#34920#26684#25968#25454
      OnClick = nExportMnuClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object nShowAll: TMenuItem
      Caption = #26174#31034#20572#29992#30340#24037#21378
      OnClick = nShowAllClick
    end
  end
  object cdsYFZ: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.'#24212#20184#36134#27454#20998#36134#26399' ')
    Left = 288
    Top = 200
  end
  object dsYFZ: TDataSource
    DataSet = cdsYFZ
    Left = 336
    Top = 200
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid2
    PopupMenus = <>
    Left = 400
    Top = 192
  end
end
