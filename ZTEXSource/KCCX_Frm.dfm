inherited FrmKCCx: TFrmKCCx
  Caption = #24211#23384#26597#35810
  ClientHeight = 627
  ClientWidth = 971
  ExplicitWidth = 987
  ExplicitHeight = 665
  PixelsPerInch = 96
  TextHeight = 12
  object MsgPnl: TAutoPanel [0]
    Left = 354
    Top = 216
    Width = 374
    Height = 113
    BevelInner = bvLowered
    Color = clLime
    TabOrder = 1
    Visible = False
    OnDblClick = MsgPnlDblClick
    object Label11: TLabel
      Left = 32
      Top = 24
      Width = 233
      Height = 21
      Caption = #27491#22312#26597#35810#25968#25454','#35831#31245#20505'...'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -21
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
    end
    object pBar: TProgressBar
      Left = 12
      Top = 72
      Width = 353
      Height = 17
      Position = 30
      TabOrder = 0
    end
  end
  object PnlMain: TAutoPanel [1]
    Left = 0
    Top = 0
    Width = 971
    Height = 627
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object CondGrp: TGroupBox
      Left = 1
      Top = 72
      Width = 969
      Height = 114
      Cursor = crHandPoint
      Align = alTop
      Caption = #26597#35810#26465#20214
      TabOrder = 0
      OnDblClick = CondGrpDblClick
      object PnlCond: TAutoPanel
        Left = 2
        Top = 14
        Width = 965
        Height = 98
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitLeft = 1
        ExplicitTop = 16
        object Label1: TLabel
          Left = 2
          Top = 6
          Width = 48
          Height = 12
          Caption = #20174' '#26085' '#26399
        end
        object Label2: TLabel
          Left = 188
          Top = 6
          Width = 36
          Height = 12
          Caption = #33267#26085#26399
        end
        object Label4: TLabel
          Left = 364
          Top = 6
          Width = 48
          Height = 12
          Caption = #20379' '#24212' '#21830
        end
        object Label5: TLabel
          Left = 2
          Top = 30
          Width = 48
          Height = 12
          Caption = #20135#21697#21517#31216
        end
        object Label6: TLabel
          Left = 364
          Top = 29
          Width = 48
          Height = 12
          Caption = #20135#21697#35268#26684
        end
        object Label7: TLabel
          Left = 2
          Top = 53
          Width = 48
          Height = 12
          Caption = #35746' '#21333' '#21495
        end
        object Label8: TLabel
          Left = 180
          Top = 53
          Width = 48
          Height = 12
          Caption = #38376'    '#24133
        end
        object Label9: TLabel
          Left = 364
          Top = 53
          Width = 48
          Height = 12
          Caption = #20135#21697#31867#22411
        end
        object Label10: TLabel
          Left = 546
          Top = 53
          Width = 48
          Height = 12
          Caption = #39068'    '#33394
        end
        object Label3: TLabel
          Left = 2
          Top = 76
          Width = 48
          Height = 12
          Caption = #20135#21697#32534#21495
        end
        object Label12: TLabel
          Left = 180
          Top = 76
          Width = 48
          Height = 12
          Caption = #33457#22411#21517#31216
        end
        object Label_15: TLabel
          Left = 364
          Top = 77
          Width = 48
          Height = 12
          Caption = #24037'    '#24207
        end
        object Label_16: TLabel
          Left = 546
          Top = 77
          Width = 48
          Height = 12
          Caption = #24211'    '#23384
        end
        object Label15: TLabel
          Left = 751
          Top = 53
          Width = 48
          Height = 12
          Caption = #22791'    '#27880
        end
        object LabelCK: TLabel
          Left = 751
          Top = 6
          Width = 48
          Height = 12
          Caption = #20179'    '#24211
        end
        object cxDate1: TcxDateEdit
          Left = 53
          Top = 3
          TabOrder = 0
          Width = 121
        end
        object cxDate2: TcxDateEdit
          Left = 232
          Top = 3
          TabOrder = 1
          Width = 121
        end
        object GYSBox: TcxButtonEdit
          Left = 416
          Top = 3
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = GYSBoxPropertiesButtonClick
          TabOrder = 2
          Width = 328
        end
        object CPMCBox: TcxComboBox
          Left = 53
          Top = 27
          TabOrder = 4
          Width = 300
        end
        object CPGGBox: TcxComboBox
          Left = 416
          Top = 26
          TabOrder = 3
          Width = 328
        end
        object DDHBox: TcxTextEdit
          Left = 53
          Top = 50
          TabOrder = 5
          Width = 121
        end
        object MFBox: TcxTextEdit
          Left = 232
          Top = 50
          TabOrder = 6
          Width = 121
        end
        object ColorBox: TcxTextEdit
          Left = 600
          Top = 50
          TabOrder = 8
          Width = 145
        end
        object CPLxBox: TcxComboBox
          Left = 416
          Top = 50
          TabOrder = 7
          Width = 121
        end
        object CPBHBox: TcxComboBox
          Left = 52
          Top = 74
          TabOrder = 9
          Width = 121
        end
        object HXMCBox: TcxComboBox
          Left = 232
          Top = 74
          TabOrder = 10
          Width = 121
        end
        object GxBox: TcxComboBox
          Left = 416
          Top = 74
          TabOrder = 11
          Width = 121
        end
        object KcBox: TcxComboBox
          Left = 600
          Top = 74
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Items.Strings = (
            #25152#26377#21333#25454
            #24211#23384#21333#25454
            #38750#24211#23384#21333#25454)
          TabOrder = 12
          Width = 145
        end
        object BzBox: TcxTextEdit
          Left = 805
          Top = 50
          TabOrder = 13
          Width = 145
        end
        object CKBox: TcxLookupComboBox
          Left = 805
          Top = 3
          Properties.KeyFieldNames = #32534#30721
          Properties.ListColumns = <
            item
              FieldName = #20179#24211#21517#31216
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsStock
          TabOrder = 14
          Width = 145
        end
      end
    end
    object PnlSee: TAutoPanel
      Left = 1
      Top = 186
      Width = 969
      Height = 41
      Align = alTop
      BevelInner = bvLowered
      Color = clMoneyGreen
      TabOrder = 1
      object SeeBtn: TBitBtn
        Left = 182
        Top = 6
        Width = 105
        Height = 29
        Cursor = crHandPoint
        Caption = #31435#21363#26597#35810
        TabOrder = 0
        OnClick = SeeBtnClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
          66666666600066660006666660A066660A066666600086680006666660A00000
          0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
          066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
          666660FF00000086666666006666666666666666666666666666}
      end
      object PrintBtn: TBitBtn
        Left = 460
        Top = 6
        Width = 105
        Height = 29
        Cursor = crHandPoint
        Caption = #25171#21360#34920#26684
        TabOrder = 1
        OnClick = PrintBtnClick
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
      end
      object exitBtn: TBitBtn
        Left = 744
        Top = 6
        Width = 105
        Height = 29
        Cursor = crHandPoint
        Caption = #36864#20986'(&X)'
        TabOrder = 2
        OnClick = exitBtnClick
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
    object TopPnl1: TAutoPanel
      Left = 1
      Top = 1
      Width = 969
      Height = 41
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 2
      object Label13: TLabel
        Left = 325
        Top = 11
        Width = 91
        Height = 19
        Caption = #26597#35810#27169#24335':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #23435#20307
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 4
        Top = 11
        Width = 91
        Height = 19
        Caption = #20135#21697#31867#22411':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #23435#20307
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RbHzb: TRadioButton
        Left = 422
        Top = 12
        Width = 113
        Height = 17
        Cursor = crHandPoint
        Caption = #24211#23384#27719#24635#34920
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        TabStop = True
        OnClick = RbHzbClick
      end
      object RbMxz: TRadioButton
        Tag = 1
        Left = 565
        Top = 12
        Width = 113
        Height = 17
        Cursor = crHandPoint
        Caption = #24211#23384#26126#32454#36134
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = RbHzbClick
      end
      object SeeLxBox: TcxComboBox
        Left = 101
        Top = 8
        ParentFont = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          #36741#26009
          #38754#26009
          #25104#21697
          #21322#25104#21697
          #32593#36141#21830#21697)
        Style.Font.Charset = ANSI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = #23435#20307
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Text = #36741#26009
        Width = 209
      end
    end
    object TopPnl2: TAutoPanel
      Left = 1
      Top = 42
      Width = 969
      Height = 30
      Align = alTop
      BevelInner = bvLowered
      Color = 16776176
      TabOrder = 3
      object Label14: TLabel
        Left = 16
        Top = 9
        Width = 72
        Height = 12
        Caption = #27719#24635#20851#38190#23383':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpeedButton1: TSpeedButton
        Left = 902
        Top = 6
        Width = 56
        Height = 19
        Caption = #35774#20026#40664#35748
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = SpeedButton1Click
      end
      object Chk1: TCheckBox
        Left = 188
        Top = 7
        Width = 67
        Height = 17
        Cursor = crHandPoint
        Caption = #24037#21378#31616#31216
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object Chk2: TCheckBox
        Left = 257
        Top = 7
        Width = 69
        Height = 17
        Cursor = crHandPoint
        Caption = #20135#21697#31867#22411
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        State = cbChecked
        TabOrder = 1
      end
      object Chk4: TCheckBox
        Left = 404
        Top = 7
        Width = 74
        Height = 17
        Cursor = crHandPoint
        Caption = #20135#21697#21517#31216
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        State = cbChecked
        TabOrder = 2
      end
      object Chk5: TCheckBox
        Left = 480
        Top = 7
        Width = 74
        Height = 17
        Cursor = crHandPoint
        Caption = #20135#21697#35268#26684
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object Chk3: TCheckBox
        Left = 328
        Top = 7
        Width = 74
        Height = 17
        Cursor = crHandPoint
        Caption = #20135#21697#32534#21495
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object Chk6: TCheckBox
        Left = 556
        Top = 7
        Width = 50
        Height = 17
        Cursor = crHandPoint
        Caption = #38376#24133
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object Chk7: TCheckBox
        Left = 608
        Top = 7
        Width = 50
        Height = 17
        Cursor = crHandPoint
        Caption = #30721#23610
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object Chk8: TCheckBox
        Left = 660
        Top = 7
        Width = 50
        Height = 17
        Cursor = crHandPoint
        Caption = #39068#33394
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object Chk9: TCheckBox
        Left = 141
        Top = 7
        Width = 45
        Height = 17
        Cursor = crHandPoint
        Caption = #24211#23384
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object Chk10: TCheckBox
        Left = 712
        Top = 7
        Width = 45
        Height = 17
        Cursor = crHandPoint
        Caption = #24037#24207
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 9
      end
      object Chk11: TCheckBox
        Left = 759
        Top = 7
        Width = 45
        Height = 17
        Cursor = crHandPoint
        Caption = #22791#27880
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 10
      end
      object Chk12: TCheckBox
        Left = 90
        Top = 7
        Width = 45
        Height = 17
        Cursor = crHandPoint
        Caption = #20179#24211
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 11
      end
    end
    object cxPage1: TcxPageControl
      Left = 1
      Top = 227
      Width = 969
      Height = 399
      ActivePage = cxTabSheet1
      Align = alClient
      TabOrder = 4
      OnChange = cxPage1Change
      ClientRectBottom = 395
      ClientRectLeft = 4
      ClientRectRight = 965
      ClientRectTop = 24
      object cxTabSheet1: TcxTabSheet
        Caption = #24211#23384#27719#24635#34920
        ImageIndex = 0
        object cxGrid1: TcxGrid
          Left = 0
          Top = 0
          Width = 961
          Height = 371
          Align = alClient
          TabOrder = 0
          object View1: TcxGridDBTableView
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.Insert.Visible = False
            NavigatorButtons.Delete.Visible = False
            NavigatorButtons.Edit.Visible = False
            NavigatorButtons.Post.Visible = False
            NavigatorButtons.Cancel.Visible = False
            NavigatorButtons.Refresh.Visible = False
            DataController.DataSource = dsHzb
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #20849'0'#26465
                Kind = skCount
                Column = View1CPMC
              end
              item
                Kind = skSum
                FieldName = #26399#21021#25968#37327
                Column = View1QCSL
              end
              item
                Format = '0.00'
                Kind = skSum
                FieldName = #26399#21021#37329#39069
                Column = View1QCJE
              end
              item
                Kind = skSum
                FieldName = #20837#24211#25968#37327
                Column = View1RKSL
              end
              item
                Format = '0.00'
                Kind = skSum
                FieldName = #20837#24211#37329#39069
                Column = View1RKJE
              end
              item
                Kind = skSum
                FieldName = #26399#26411#25968#37327
                Column = View1QMSL
              end
              item
                Format = '0.00'
                Kind = skSum
                FieldName = #26399#26411#37329#39069
                Column = View1QMJE
              end
              item
                Kind = skSum
                FieldName = #26399#21021#21305#25968
                Column = View1QCPS
              end
              item
                Kind = skSum
                FieldName = #20837#24211#21305#25968
                Column = View1RKPS
              end
              item
                Kind = skSum
                FieldName = #20986#24211#21305#25968
                Column = View1CKPS
              end
              item
                Kind = skSum
                FieldName = #26399#26411#21305#25968
                Column = View1QMPS
              end
              item
                Kind = skSum
                FieldName = #20986#24211#25968#37327
                Column = View1CKSL
              end
              item
                Kind = skSum
                FieldName = #20986#24211#37329#39069
                Column = View1CKJE
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.NavigatorHints = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.NavigatorOffset = 10
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object View1BZM: TcxGridDBColumn
              DataBinding.FieldName = #26631#35782#30721
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1CK: TcxGridDBColumn
              DataBinding.FieldName = #20179#24211
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 70
            end
            object View1GYS: TcxGridDBColumn
              DataBinding.FieldName = #24037#21378#31616#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1KC: TcxGridDBColumn
              DataBinding.FieldName = #24211#23384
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
              Width = 60
            end
            object View1GX: TcxGridDBColumn
              DataBinding.FieldName = #24037#24207
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View1CPLX: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#31867#22411
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1CPBH: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#32534#21495
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1CPMC: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#21517#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1CPGG: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#35268#26684
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1MF: TcxGridDBColumn
              DataBinding.FieldName = #38376#24133
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1MC: TcxGridDBColumn
              DataBinding.FieldName = #30721#23610
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1YS: TcxGridDBColumn
              DataBinding.FieldName = #39068#33394
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1BZ: TcxGridDBColumn
              DataBinding.FieldName = #22791#27880
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1QCPS: TcxGridDBColumn
              DataBinding.FieldName = #26399#21021#21305#25968
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View1QCSL: TcxGridDBColumn
              DataBinding.FieldName = #26399#21021#25968#37327
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1QCJE: TcxGridDBColumn
              DataBinding.FieldName = #26399#21021#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1RKPS: TcxGridDBColumn
              DataBinding.FieldName = #20837#24211#21305#25968
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View1RKSL: TcxGridDBColumn
              DataBinding.FieldName = #20837#24211#25968#37327
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1RKJE: TcxGridDBColumn
              DataBinding.FieldName = #20837#24211#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1CKPS: TcxGridDBColumn
              DataBinding.FieldName = #20986#24211#21305#25968
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View1CKSL: TcxGridDBColumn
              DataBinding.FieldName = #20986#24211#25968#37327
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1CKJE: TcxGridDBColumn
              DataBinding.FieldName = #20986#24211#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1QMPS: TcxGridDBColumn
              DataBinding.FieldName = #26399#26411#21305#25968
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View1QMSL: TcxGridDBColumn
              DataBinding.FieldName = #26399#26411#25968#37327
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View1QMJE: TcxGridDBColumn
              DataBinding.FieldName = #26399#26411#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
          end
          object Level1: TcxGridLevel
            GridView = View1
          end
        end
      end
      object cxTabSheet2: TcxTabSheet
        Caption = #24211#23384#26126#32454#34920
        ImageIndex = 1
        object cxGrid2: TcxGrid
          Left = 0
          Top = 0
          Width = 961
          Height = 371
          Align = alClient
          TabOrder = 0
          object View2: TcxGridDBTableView
            OnDblClick = View2DblClick
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.Insert.Visible = False
            NavigatorButtons.Delete.Visible = False
            NavigatorButtons.Edit.Visible = False
            NavigatorButtons.Post.Visible = False
            NavigatorButtons.Cancel.Visible = False
            NavigatorButtons.Refresh.Visible = False
            OnCustomDrawCell = View2CustomDrawCell
            OnFocusedItemChanged = View2FocusedItemChanged
            DataController.DataSource = dsMain
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #20849'0'#26465
                Kind = skCount
                Column = View2RDH
              end
              item
                Kind = skSum
                FieldName = #36827#24211#25968
                Column = View2JKS
              end
              item
                Kind = skSum
                FieldName = #20986#24211#25968
                Column = View2CKS
              end
              item
                Kind = skSum
                FieldName = #27425#21697#25968#37327
              end
              item
                Kind = skSum
                FieldName = #26029#37329#25968#37327
              end
              item
                Kind = skSum
                FieldName = #27491#21697#25968#37327
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.NavigatorHints = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnSorting = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.NavigatorOffset = 10
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object View2LX: TcxGridDBColumn
              DataBinding.FieldName = #31867#22411
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 40
            end
            object View2RDH: TcxGridDBColumn
              DataBinding.FieldName = #20837#24211#21333#21495
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2CDH: TcxGridDBColumn
              DataBinding.FieldName = #20986#24211#21333#21495
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2RQ: TcxGridDBColumn
              DataBinding.FieldName = #26085#26399
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2DDH: TcxGridDBColumn
              DataBinding.FieldName = #35746#21333#21495
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2GX: TcxGridDBColumn
              DataBinding.FieldName = #24037#24207
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2GCJC: TcxGridDBColumn
              DataBinding.FieldName = #24037#21378#31616#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2CPLX: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#31867#22411
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 100
            end
            object View2CPLB: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#31867#21035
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
            object View2PS: TcxGridDBColumn
              DataBinding.FieldName = #21305#25968
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2MF: TcxGridDBColumn
              DataBinding.FieldName = #38376#24133
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2MC: TcxGridDBColumn
              DataBinding.FieldName = #30721#23610
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2COLOR: TcxGridDBColumn
              DataBinding.FieldName = #39068#33394
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2JKS: TcxGridDBColumn
              DataBinding.FieldName = #36827#24211#25968
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2CKS: TcxGridDBColumn
              DataBinding.FieldName = #20986#24211#25968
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
            object View2JCSL: TcxGridDBColumn
              DataBinding.FieldName = #32467#23384#25968#37327
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2JCJE: TcxGridDBColumn
              DataBinding.FieldName = #32467#23384#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2Memo: TcxGridDBColumn
              DataBinding.FieldName = #22791#27880
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 150
            end
            object View2MXID: TcxGridDBColumn
              DataBinding.FieldName = 'MXID'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Options.Editing = False
              Width = 70
            end
          end
          object Level2: TcxGridLevel
            GridView = View2
          end
        end
      end
    end
  end
  inherited ClassTimer: TTimer
    Left = 224
    Top = 304
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterOpen = cdsMainAfterOpen
    Parameters = <>
    SQL.Strings = (
      'Select *,0 as '#32467#23384#25968#37327',0 as '#32467#23384#37329#39069' From '#24211#23384#27969#27700#34920'View'
      'Where 1=2')
    Left = 344
    Top = 200
  end
  object OpenTimer1: TTimer
    Interval = 200
    OnTimer = OpenTimer1Timer
    Left = 80
    Top = 296
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 400
    Top = 200
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 504
    Top = 184
  end
  object cdsPic: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select *,0 as '#32467#23384#25968#37327',0 as '#32467#23384#37329#39069' From '#24211#23384#27969#27700#34920'View'
      'Where 1=2')
    Left = 56
    Top = 448
  end
  object cdsHzb: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    Parameters = <>
    SQL.Strings = (
      'Select top 0 *  From '#24211#23384#27719#24635#34920)
    Left = 336
    Top = 368
  end
  object dsHzb: TDataSource
    DataSet = cdsHzb
    Left = 392
    Top = 368
  end
  object cdsStock: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#32534#30721','#20179#24211#21517#31216' from F_'#20179#24211#21015#34920)
    Left = 680
    Top = 360
  end
  object dsStock: TDataSource
    DataSet = cdsStock
    Left = 712
    Top = 360
  end
end
