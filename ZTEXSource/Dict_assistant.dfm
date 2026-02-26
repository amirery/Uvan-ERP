object FrmDictassistant: TFrmDictassistant
  Left = 25
  Top = 132
  Caption = #36741#21161#20195#30721#24211#31649#29702
  ClientHeight = 579
  ClientWidth = 915
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyUp = FormKeyUp
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 182
    Top = 0
    Height = 579
    ExplicitLeft = 200
    ExplicitHeight = 390
  end
  object PnlMain: TAutoPanel
    Left = 185
    Top = 0
    Width = 730
    Height = 579
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object cxPage1: TcxPageControl
      Left = 2
      Top = 2
      Width = 726
      Height = 575
      ActivePage = cxTabSheet1
      Align = alClient
      Style = 8
      TabOrder = 0
      OnChange = cxPage1Change
      ClientRectBottom = 575
      ClientRectRight = 726
      ClientRectTop = 23
      object cxTabSheet1: TcxTabSheet
        Caption = #25968#25454#32534#36753
        ImageIndex = 0
        object MMoSplitter: TSplitter
          Left = 0
          Top = 369
          Width = 726
          Height = 2
          Cursor = crVSplit
          Align = alBottom
          Visible = False
          ExplicitLeft = -3
          ExplicitTop = 377
          ExplicitWidth = 542
        end
        object cxGrid1: TcxGrid
          Left = 0
          Top = 0
          Width = 726
          Height = 369
          Align = alClient
          PopupMenu = PM2
          TabOrder = 0
          object View1: TcxGridDBBandedTableView
            NavigatorButtons.ConfirmDelete = False
            OnFocusedItemChanged = View1FocusedItemChanged
            DataController.DataSource = Dictionarys
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsSelection.MultiSelect = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            OptionsView.IndicatorWidth = 36
            OptionsView.BandHeaders = False
            OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
            Bands = <
              item
                Caption = #22266#23450#21015
                FixedKind = fkLeft
              end
              item
                Caption = #21487#21160#21015
              end>
            object View1SelEdtFld: TcxGridDBBandedColumn
              PropertiesClassName = 'TcxButtonEditProperties'
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
          end
          object Level1: TcxGridLevel
            GridView = View1
          end
        end
        object BoxGrp: TGroupBox
          Left = 0
          Top = 371
          Width = 726
          Height = 144
          Align = alBottom
          Caption = #22791#27880#32534#36753
          TabOrder = 1
          Visible = False
          object BoxMemo: TcxDBMemo
            Left = 2
            Top = 14
            Align = alClient
            DataBinding.DataSource = Dictionarys
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 128
            Width = 722
          end
        end
        object AutoPanel2: TAutoPanel
          Left = 0
          Top = 515
          Width = 726
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 2
          object AddBtn: TBitBtn
            Left = 29
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #26032#22686
            TabOrder = 0
            OnClick = AddBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          end
          object DelBtn: TBitBtn
            Left = 133
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21024#38500
            TabOrder = 1
            OnClick = DelBtnClick
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777770000000777777777777777770000000777777777777770F700000007777
              0F777777777770000000777000F7777770F770000000777000F777770F777000
              00007777000F77700F777000000077777000F700F7777000000077777700000F
              7777700000007777777000F777777000000077777700000F7777700000007777
              7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
              00007700F7777777700F70000000777777777777777770000000777777777777
              777770000000}
          end
          object ClearBtn: TBitBtn
            Left = 238
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #28165#31354
            TabOrder = 2
            OnClick = ClearBtnClick
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777700000007777777777777777700000007777777777777777700000007777
              7447774477777000000077777744744777777000000077777774447777777000
              0000770070774777007770000000707707777770770770000000707707777770
              7777700000007077077177707707700000007700077117770077700000007777
              7717717777777000000077777117717777777000000077771771177777777000
              0000777177777777777770000000777777777777777770000000777777777777
              777770000000}
          end
          object ExitBtn: TBitBtn
            Left = 447
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 4
            OnClick = ExitBtnClick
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
          object SaveBtn: TBitBtn
            Left = 342
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetPost1
            Caption = #20445#23384
            TabOrder = 3
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777770080000000800770330888887703077033088888770307703308888877
              0307703300000000030770333333333333077030000000003307703077777777
              0307703077777777030770307777777703077030777777770307703077777777
              0007703077777777070770000000000000077777777777777777}
          end
          object WHBtn: TBitBtn
            Left = 548
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #32500#25252#25253#34920
            TabOrder = 5
            OnClick = WHBtnClick
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              1800000000000003000000000000000000000000000000000000241CED241CED
              241CED241CED241CED241CED241CED241CED241CED241CED241CED241CED241C
              ED241CED241CED241CED241CED241CED241CED241CEDEDEAE770584070504060
              483070504070504070504070504070504087625A977D70241CED241CED241CED
              241CEDE4E0DB805840C07870705040604030B06860B06870C07070C07070C078
              80C08080C08080A07060241CED241CEDE4E0DB805840C07870E0D8D0A0786090
              7860A08070D0B8B0D0D0C0E0D8D0F0E0E0E0E0E0C07880B06860241CEDDBD5CF
              805840C07870D098A0E0D8D0A07860E0D0C0E0D0C0A07860B09080E0D0D0F0E0
              E0F0E0E0C08080B07070241CED805840B07070D09890F0E8F0E0D8D0A07860E0
              C8C0F0E0E0F0E8E0D0C0B0A07860E0D8D0F0E8E0D08890C07870241CEDAC8181
              C07880F0F8F0F0E8F0E0D8D0A08060E0C8C0F0E0E0F0F8F0F0E8F0F0F8F09078
              60F0E8F0D09090C07880241CEDB58078C07880F0F8F0F0E8F0E0D8D0B08070E0
              C8C0F0E0E0F0F8F0F0E8F0F0F8F0907860F0E8E0D09090D08880241CEDC08880
              C08080F0F8F0F0E8F0E0D8D0B08870E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0A078
              60F0E8E0D098A0D08890241CEDC08880C08080F0F8F0F0E8F0E0D8D0C09880E0
              C8C0F0E0E0F0F8F0F0E8F0F0F8F0A08060F0E8E0D098A0D09090241CEDD09090
              C08080F0F8F0F0E8F0E0D8D0D09880E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0B080
              70F0E0E0D098A0D098A0241CEDD09890C08880F0F8F0F0E8F0E0D0C0E0B8B0E0
              C8B0F0E0E0F0F8F0F0E8F0F0F8F0C08870E098A0E0A8B0FEFBFB241CEDD0A0A0
              C08880F0F8F0F0E8E0E0C0B0241CEDECD2CDD0B0A0D0A090F0F0F0F0F8F0C090
              70241CED241CED241CED241CEDE0B0B0D09080F0F8F0F0E8E0E2B597241CED24
              1CED241CEDEDD7C9C0B0A0D0A090D0A890241CED241CED241CED241CED241CED
              D0A090F0F8F0E4BA9DF3E9E3241CED241CED241CED241CED241CED241CED241C
              ED241CED241CED241CED241CED241CED241CEDE0B090FAF0EB241CED241CED24
              1CED241CED241CED241CED241CED241CED241CED241CED241CED}
          end
        end
      end
      object cxTabSheet2: TcxTabSheet
        Caption = #30465#20221#22478#24066
        ImageIndex = 1
        object Splitter2: TSplitter
          Left = 185
          Top = 0
          Height = 515
          ExplicitLeft = 248
          ExplicitTop = 208
          ExplicitHeight = 100
        end
        object dbTree: TdxDBTreeView
          Left = 0
          Top = 0
          Width = 185
          Height = 515
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ShowNodeHint = True
          DataSource = dsSFCity
          DisplayField = #20013#25991#21517#31216
          KeyField = #22478#24066'ID'
          ListField = #20013#25991#21517#31216
          ParentField = #25152#23646'ID'
          RootValue = Null
          SeparatedSt = ' - '
          RaiseOnError = True
          Indent = 19
          OnChange = dbTreeChange
          Align = alLeft
          ParentColor = False
          Options = [trDBCanDelete, trDBConfirmDelete, trCanDBNavigate, trSmartRecordCopy, trCheckHasChildren]
          SelectedIndex = -1
          TabOrder = 0
          Images = ImageList2
        end
        object AutoPanel1: TAutoPanel
          Left = 0
          Top = 515
          Width = 726
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 2
          object BitBtn1: TBitBtn
            Left = 27
            Top = 8
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21152#30465#20221
            TabOrder = 1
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
          object BitBtn2: TBitBtn
            Left = 278
            Top = 8
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetDelete1
            Caption = #21024#38500
            TabOrder = 2
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777770000000777777777777777770000000777777777777770F700000007777
              0F777777777770000000777000F7777770F770000000777000F777770F777000
              00007777000F77700F777000000077777000F700F7777000000077777700000F
              7777700000007777777000F777777000000077777700000F7777700000007777
              7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
              00007700F7777777700F70000000777777777777777770000000777777777777
              777770000000}
          end
          object BitBtn4: TBitBtn
            Left = 528
            Top = 8
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 4
            OnClick = ExitBtnClick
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
          object BitBtn5: TBitBtn
            Left = 403
            Top = 8
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetPost1
            Caption = #20445#23384
            TabOrder = 3
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777770080000000800770330888887703077033088888770307703308888877
              0307703300000000030770333333333333077030000000003307703077777777
              0307703077777777030770307777777703077030777777770307703077777777
              0007703077777777070770000000000000077777777777777777}
          end
          object BitBtn3: TBitBtn
            Left = 152
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21152#22478#24066
            TabOrder = 0
            OnClick = BitBtn3Click
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          end
        end
        object cxGrid2: TcxGrid
          Left = 188
          Top = 0
          Width = 538
          Height = 515
          Align = alClient
          TabOrder = 1
          object View2: TcxGridDBTableView
            NavigatorButtons.ConfirmDelete = False
            DataController.DataSource = Dictionarys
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
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.GroupByBox = False
            object View2ID: TcxGridDBColumn
              DataBinding.FieldName = #22478#24066'ID'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2ID1: TcxGridDBColumn
              DataBinding.FieldName = #25152#23646'ID'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2JM: TcxGridDBColumn
              DataBinding.FieldName = #31616#30721
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2ZWMC: TcxGridDBColumn
              DataBinding.FieldName = #20013#25991#21517#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 125
            end
            object View2PYMC: TcxGridDBColumn
              DataBinding.FieldName = #25340#38899#21517#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 109
            end
            object View2CSYB: TcxGridDBColumn
              DataBinding.FieldName = #22478#24066#37038#32534
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 96
            end
          end
          object Level2: TcxGridLevel
            GridView = View2
          end
        end
      end
      object cxTabSheet3: TcxTabSheet
        Caption = #29983#20135#37096#38376'_'#21592#24037
        ImageIndex = 2
        object leftPnl3: TAutoPanel
          Left = 0
          Top = 41
          Width = 185
          Height = 511
          Align = alLeft
          BevelInner = bvLowered
          TabOrder = 1
          object ListBox1: TListBox
            Left = 2
            Top = 2
            Width = 181
            Height = 507
            Align = alClient
            ItemHeight = 12
            TabOrder = 0
            OnClick = ListBox1Click
          end
        end
        object topPnl3: TAutoPanel
          Left = 0
          Top = 0
          Width = 726
          Height = 41
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object Label1: TLabel
            Left = 8
            Top = 15
            Width = 30
            Height = 12
            Caption = #24180#26376':'
          end
          object SeeBtn3: TSpeedButton
            Left = 184
            Top = 10
            Width = 89
            Height = 22
            Cursor = crHandPoint
            Caption = #21047#26032#25968#25454
            Flat = True
            OnClick = SeeBtn3Click
          end
          object SpeedButton2: TSpeedButton
            Left = 296
            Top = 11
            Width = 81
            Height = 22
            Cursor = crHandPoint
            Caption = #32487#25215#19978#26376#25968#25454
            Flat = True
            OnClick = SpeedButton2Click
          end
          object SpeedButton3: TSpeedButton
            Left = 400
            Top = 10
            Width = 81
            Height = 22
            Cursor = crHandPoint
            Caption = #28155#21152#19968#34892
            Flat = True
            OnClick = SpeedButton3Click
          end
          object SpeedButton4: TSpeedButton
            Left = 504
            Top = 10
            Width = 81
            Height = 22
            Cursor = crHandPoint
            Action = DataSetDelete1
            Caption = #21024#38500#19968#34892
            Flat = True
          end
          object SpeedButton5: TSpeedButton
            Left = 608
            Top = 10
            Width = 81
            Height = 22
            Cursor = crHandPoint
            Action = DataSetPost1
            Flat = True
          end
          object BoxYeaMon: TcxComboBox
            Left = 48
            Top = 11
            Properties.OnCloseUp = BoxYeaMonPropertiesCloseUp
            TabOrder = 0
            Text = 'BoxYeaMon'
            Width = 121
          end
        end
        object cxGrid3: TcxGrid
          Left = 185
          Top = 41
          Width = 541
          Height = 511
          Align = alClient
          TabOrder = 2
          object View3: TcxGridDBBandedTableView
            NavigatorButtons.ConfirmDelete = False
            DataController.DataSource = Dictionarys
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsSelection.MultiSelect = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            OptionsView.IndicatorWidth = 36
            OptionsView.BandHeaders = False
            OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
            Bands = <
              item
                Caption = #22266#23450#21015
                FixedKind = fkLeft
              end
              item
                Caption = #21487#21160#21015
              end>
            object View3DBBandedColumn: TcxGridDBBandedColumn
              DataBinding.FieldName = #24180#26376
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object View3DBBandedColumn2: TcxGridDBBandedColumn
              DataBinding.FieldName = #32534#30721
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object View3DBBandedColumn1: TcxGridDBBandedColumn
              DataBinding.FieldName = #29983#20135#37096#38376
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object View3DBBandedColumn3: TcxGridDBBandedColumn
              DataBinding.FieldName = #21592#24037#22995#21517
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 2
              Position.RowIndex = 0
            end
            object View3DBBandedColumn4: TcxGridDBBandedColumn
              DataBinding.FieldName = #20020#26102#24037
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 3
              Position.RowIndex = 0
            end
          end
          object Lv3: TcxGridLevel
            GridView = View3
          end
        end
      end
      object cxTabSheet4: TcxTabSheet
        Caption = #24211#20301#26465#24418#30721
        ImageIndex = 3
        object AutoPanel4: TAutoPanel
          Left = 0
          Top = 515
          Width = 726
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 1
          object btnAdd100: TBitBtn
            Left = 8
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #38543#26426#29983#25104'n'#20010
            TabOrder = 0
            OnClick = btnAdd100Click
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
          object btn2: TBitBtn
            Left = 242
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21024#38500
            TabOrder = 2
            OnClick = btn2Click
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777770000000777777777777777770000000777777777777770F700000007777
              0F777777777770000000777000F7777770F770000000777000F777770F777000
              00007777000F77700F777000000077777000F700F7777000000077777700000F
              7777700000007777777000F777777000000077777700000F7777700000007777
              7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
              00007700F7777777700F70000000777777777777777770000000777777777777
              777770000000}
          end
          object btn3: TBitBtn
            Left = 592
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 5
            OnClick = ExitBtnClick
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
          object btn4: TBitBtn
            Left = 358
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetPost1
            Caption = #20445#23384
            TabOrder = 3
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777770080000000800770330888887703077033088888770307703308888877
              0307703300000000030770333333333333077030000000003307703077777777
              0307703077777777030770307777777703077030777777770307703077777777
              0007703077777777070770000000000000077777777777777777}
          end
          object btn5: TBitBtn
            Left = 125
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21152#34892
            TabOrder = 1
            OnClick = btn5Click
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          end
          object btnPrn: TBitBtn
            Left = 475
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #25171#21360#26465#30721
            TabOrder = 4
            OnClick = btnPrnClick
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
        end
        object cxGrid4: TcxGrid
          Left = 0
          Top = 0
          Width = 726
          Height = 515
          Align = alClient
          PopupMenu = PM2
          TabOrder = 0
          object View4: TcxGridDBTableView
            PopupMenu = PM2
            NavigatorButtons.ConfirmDelete = False
            DataController.DataSource = Dictionarys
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
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            OptionsView.IndicatorWidth = 36
            OnCustomDrawIndicatorCell = View4CustomDrawIndicatorCell
            object View4DBColumn: TcxGridDBColumn
              DataBinding.FieldName = #24211#20301#26465#30721
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 150
            end
            object View4DBColumn1: TcxGridDBColumn
              DataBinding.FieldName = #24211#20301#21517#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 150
            end
            object View4DBColumn2: TcxGridDBColumn
              DataBinding.FieldName = #20179#24211#21517#31216
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 150
            end
            object View4DBColumn3: TcxGridDBColumn
              DataBinding.FieldName = #22791#27880
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 150
            end
            object View4ID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 150
            end
          end
          object LV4: TcxGridLevel
            GridView = View4
          end
        end
      end
      object cxTabSheet5: TcxTabSheet
        Caption = #20135#21697#26465#30721#34920
        ImageIndex = 4
        object cxGrid5: TcxGrid
          Left = 0
          Top = 0
          Width = 726
          Height = 515
          Align = alClient
          TabOrder = 0
          object View5: TcxGridDBBandedTableView
            NavigatorButtons.ConfirmDelete = False
            OnFocusedRecordChanged = View5FocusedRecordChanged
            DataController.DataSource = Dictionarys
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #20849'0'#34892
                Kind = skCount
                FieldName = #20135#21697#26465#30721
                Column = View5TM
              end
              item
                Format = '0'
                Kind = skSum
                FieldName = #21021#22987#31665#25968
                Column = View5XS
              end
              item
                Format = '0'
                Kind = skSum
                FieldName = #21021#22987#25968#37327
                Column = View5SL
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsSelection.MultiSelect = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.BandHeaders = False
            Bands = <
              item
                Caption = #22522#30784
                FixedKind = fkLeft
              end
              item
                Caption = #38468#21152
              end>
            object View5TM: TcxGridDBBandedColumn
              DataBinding.FieldName = #20135#21697#26465#30721
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object View5BM: TcxGridDBBandedColumn
              DataBinding.FieldName = #36135#21697#32534#30721
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object View5MC: TcxGridDBBandedColumn
              DataBinding.FieldName = #36135#21697#21517#31216
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 180
              Position.BandIndex = 0
              Position.ColIndex = 2
              Position.RowIndex = 0
            end
            object View5YS: TcxGridDBBandedColumn
              DataBinding.FieldName = #39068#33394
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object View5CC: TcxGridDBBandedColumn
              DataBinding.FieldName = #23610#23544
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object View5GY: TcxGridDBBandedColumn
              DataBinding.FieldName = #24037#33402
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 2
              Position.RowIndex = 0
            end
            object View5XG: TcxGridDBBandedColumn
              DataBinding.FieldName = #31665#35268
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 3
              Position.RowIndex = 0
            end
            object View5XS: TcxGridDBBandedColumn
              DataBinding.FieldName = #21021#22987#31665#25968
              PropertiesClassName = 'TcxButtonEditProperties'
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Properties.ReadOnly = True
              Properties.OnButtonClick = View5XSPropertiesButtonClick
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 4
              Position.RowIndex = 0
            end
            object View5SL: TcxGridDBBandedColumn
              DataBinding.FieldName = #21021#22987#25968#37327
              PropertiesClassName = 'TcxButtonEditProperties'
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Properties.ReadOnly = True
              Properties.OnButtonClick = View5SLPropertiesButtonClick
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 5
              Position.RowIndex = 0
            end
            object View5ID: TcxGridDBBandedColumn
              DataBinding.FieldName = 'ID'
              Visible = False
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 100
              Position.BandIndex = 1
              Position.ColIndex = 6
              Position.RowIndex = 0
            end
          end
          object Lv5: TcxGridLevel
            GridView = View5
          end
        end
        object AutoPanel5: TAutoPanel
          Left = 0
          Top = 515
          Width = 726
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 2
          object btn1: TBitBtn
            Left = 29
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #26032#22686
            TabOrder = 0
            OnClick = AddBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          end
          object btn6: TBitBtn
            Left = 169
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetDelete1
            Caption = #21024#38500
            TabOrder = 1
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777770000000777777777777777770000000777777777777770F700000007777
              0F777777777770000000777000F7777770F770000000777000F777770F777000
              00007777000F77700F777000000077777000F700F7777000000077777700000F
              7777700000007777777000F777777000000077777700000F7777700000007777
              7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
              00007700F7777777700F70000000777777777777777770000000777777777777
              777770000000}
          end
          object btn7: TBitBtn
            Left = 310
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #28165#31354
            TabOrder = 2
            OnClick = ClearBtnClick
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777700000007777777777777777700000007777777777777777700000007777
              7447774477777000000077777744744777777000000077777774447777777000
              0000770070774777007770000000707707777770770770000000707707777770
              7777700000007077077177707707700000007700077117770077700000007777
              7717717777777000000077777117717777777000000077771771177777777000
              0000777177777777777770000000777777777777777770000000777777777777
              777770000000}
          end
          object btn8: TBitBtn
            Left = 591
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 4
            OnClick = ExitBtnClick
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
          object btn9: TBitBtn
            Left = 451
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetPost1
            Caption = #20445#23384
            TabOrder = 3
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777770080000000800770330888887703077033088888770307703308888877
              0307703300000000030770333333333333077030000000003307703077777777
              0307703077777777030770307777777703077030777777770307703077777777
              0007703077777777070770000000000000077777777777777777}
          end
        end
        object PgtPanel1: TPgtPanel
          Left = 310
          Top = 160
          Width = 419
          Height = 273
          Performance = kspNoBuffer
          Transparent = False
          Visible = False
          AnimateRoll = False
          BevelWidth = 1
          BorderWidth = 3
          ButtonCursor = crDefault
          ButtonKind = pbkHide
          Caption = #26465#30721' 1234567890123 '#30340#21021#22987#24211#23384
          Rolled = False
          ParentRoll = False
          ShowBevel = True
          ShowButton = True
          ShowCaption = True
          OnHide = PgtPanel1Hide
          Button1Enabled = True
          Button2Enabled = True
          Button1Show = False
          Button2Show = False
          CaptionColor = clBtnFace
          TabOrder = 1
          NormalHeight = {00000000}
          object AutoPanel6: TAutoPanel
            Left = 4
            Top = 232
            Width = 411
            Height = 37
            Align = alBottom
            BevelInner = bvLowered
            TabOrder = 1
            object btnTMQCNew: TBitBtn
              Left = 29
              Top = 6
              Width = 64
              Height = 25
              Cursor = crHandPoint
              Caption = #22686#34892
              TabOrder = 0
              OnClick = btnTMQCNewClick
              Glyph.Data = {
                F6000000424DF600000000000000760000002800000010000000100000000100
                0400000000008000000000000000000000001000000003000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
                DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
                DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
                B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
                DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
            end
            object btn11: TBitBtn
              Left = 132
              Top = 6
              Width = 64
              Height = 25
              Cursor = crHandPoint
              Caption = #21024#38500
              TabOrder = 1
              OnClick = btn11Click
              Glyph.Data = {
                42010000424D4201000000000000760000002800000011000000110000000100
                040000000000CC00000000000000000000001000000010000000000000000000
                BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
                777770000000777777777777777770000000777777777777770F700000007777
                0F777777777770000000777000F7777770F770000000777000F777770F777000
                00007777000F77700F777000000077777000F700F7777000000077777700000F
                7777700000007777777000F777777000000077777700000F7777700000007777
                7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
                00007700F7777777700F70000000777777777777777770000000777777777777
                777770000000}
            end
            object btn13: TBitBtn
              Left = 339
              Top = 6
              Width = 64
              Height = 25
              Cursor = crHandPoint
              Caption = #20851#38381
              TabOrder = 3
              OnClick = btn13Click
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
            object btnTmQCSave: TBitBtn
              Left = 236
              Top = 6
              Width = 64
              Height = 25
              Cursor = crHandPoint
              Caption = #20445#23384
              TabOrder = 2
              OnClick = btnTmQCSaveClick
              Glyph.Data = {
                F6000000424DF600000000000000760000002800000010000000100000000100
                0400000000008000000000000000000000001000000010000000000000000000
                BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
                7777770080000000800770330888887703077033088888770307703308888877
                0307703300000000030770333333333333077030000000003307703077777777
                0307703077777777030770307777777703077030777777770307703077777777
                0007703077777777070770000000000000077777777777777777}
            end
          end
          object cxGrid6: TcxGrid
            Left = 4
            Top = 24
            Width = 411
            Height = 208
            Align = alClient
            TabOrder = 0
            object View6: TcxGridDBBandedTableView
              NavigatorButtons.ConfirmDelete = False
              DataController.DataSource = dsTMQC
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = #20849'0'#34892
                  Kind = skCount
                  FieldName = #20135#21697#26465#30721
                  Column = View6TM
                end
                item
                  Format = '0'
                  Kind = skSum
                  FieldName = #21021#22987#31665#25968
                  Column = View6XS
                end
                item
                  Format = '0'
                  Kind = skSum
                  FieldName = #21021#22987#25968#37327
                  Column = View6SL
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.BandHeaders = False
              Bands = <
                item
                  Caption = #22522#30784
                  FixedKind = fkLeft
                end
                item
                  Caption = #38468#21152
                end>
              object View6TM: TcxGridDBBandedColumn
                DataBinding.FieldName = #20135#21697#26465#30721
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 109
                Position.BandIndex = 0
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object View6RQ: TcxGridDBBandedColumn
                DataBinding.FieldName = #26085#26399
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 85
                Position.BandIndex = 1
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object View6MC: TcxGridDBBandedColumn
                DataBinding.FieldName = #24211#20301#21517#31216
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 72
                Position.BandIndex = 1
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object View6XS: TcxGridDBBandedColumn
                DataBinding.FieldName = #21021#22987#31665#25968
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 56
                Position.BandIndex = 1
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
              object View6SL: TcxGridDBBandedColumn
                DataBinding.FieldName = #21021#22987#25968#37327
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 70
                Position.BandIndex = 1
                Position.ColIndex = 3
                Position.RowIndex = 0
              end
              object View6ID: TcxGridDBBandedColumn
                DataBinding.FieldName = 'ID'
                Visible = False
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 1
                Position.ColIndex = 4
                Position.RowIndex = 0
              end
            end
            object Lv6: TcxGridLevel
              GridView = View6
            end
          end
        end
      end
      object cxTabSheet6: TcxTabSheet
        Caption = #20135#21697#27454#24335
        ImageIndex = 5
        object AutoPanel7: TAutoPanel
          Left = 0
          Top = 515
          Width = 726
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 0
          object BitBtn6: TBitBtn
            Left = 29
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #26032#22686
            TabOrder = 0
            OnClick = AddBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          end
          object BitBtn7: TBitBtn
            Left = 216
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetDelete1
            Caption = #21024#38500
            TabOrder = 1
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777770000000777777777777777770000000777777777777770F700000007777
              0F777777777770000000777000F7777770F770000000777000F777770F777000
              00007777000F77700F777000000077777000F700F7777000000077777700000F
              7777700000007777777000F777777000000077777700000F7777700000007777
              7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
              00007700F7777777700F70000000777777777777777770000000777777777777
              777770000000}
          end
          object BitBtn9: TBitBtn
            Left = 591
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 3
            OnClick = ExitBtnClick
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
          object BitBtn10: TBitBtn
            Left = 404
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetPost1
            Caption = #20445#23384
            TabOrder = 2
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777770080000000800770330888887703077033088888770307703308888877
              0307703300000000030770333333333333077030000000003307703077777777
              0307703077777777030770307777777703077030777777770307703077777777
              0007703077777777070770000000000000077777777777777777}
          end
        end
        object TntDBGrid1: TTntDBGrid
          Left = 0
          Top = 0
          Width = 726
          Height = 515
          Align = alClient
          DataSource = Dictionarys
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Khmer UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = #23435#20307
          TitleFont.Style = []
          Columns = <
            item
              Alignment = taCenter
              Expanded = False
              FieldName = #32534#30721
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = #25340#38899#30721
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = #20135#21697#27454#24335
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = #20135#21697#27454#24335#26604#25991
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = #20135#21697#27454#24335#33521#25991
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = #32483#29255#25968
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'SKU'#21516#27493
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 80
              Visible = True
            end
            item
              Expanded = False
              FieldName = #22791#27880
              Title.Alignment = taCenter
              Title.Font.Charset = ANSI_CHARSET
              Title.Font.Color = clWindowText
              Title.Font.Height = -12
              Title.Font.Name = 'Khmer UI'
              Title.Font.Style = []
              Width = 200
              Visible = True
            end>
        end
      end
      object cxTabSheet7: TcxTabSheet
        Caption = 'AGV'#24211#20301#34920
        ImageIndex = 6
        object cxGrid7: TcxGrid
          Left = 0
          Top = 0
          Width = 726
          Height = 515
          Align = alClient
          PopupMenu = PM2
          TabOrder = 0
          object View7: TcxGridDBTableView
            PopupMenu = PM2
            NavigatorButtons.ConfirmDelete = False
            DataController.DataSource = Dictionarys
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
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            OptionsView.IndicatorWidth = 36
            OnCustomDrawIndicatorCell = View4CustomDrawIndicatorCell
            object View7KWM: TcxGridDBColumn
              DataBinding.FieldName = #24211#20301#30721
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7KWMC: TcxGridDBColumn
              DataBinding.FieldName = #24211#20301#21517
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7AREA: TcxGridDBColumn
              DataBinding.FieldName = #24211#21306
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7KQ: TcxGridDBColumn
              DataBinding.FieldName = #24211#21306#21517#31216
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7P: TcxGridDBColumn
              DataBinding.FieldName = #25490
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7L: TcxGridDBColumn
              DataBinding.FieldName = #21015
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7C: TcxGridDBColumn
              DataBinding.FieldName = #23618
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7FX: TcxGridDBColumn
              DataBinding.FieldName = #36827#21449#26041#21521
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7XG: TcxGridDBColumn
              DataBinding.FieldName = #38480#39640
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7HWH: TcxGridDBColumn
              DataBinding.FieldName = #36135#20301#21495
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7DIS: TcxGridDBColumn
              DataBinding.FieldName = #31105#29992
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7MEMO: TcxGridDBColumn
              DataBinding.FieldName = #22791#27880
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
            object View7ID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              Visible = False
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 80
            end
          end
          object Lv7: TcxGridLevel
            GridView = View7
          end
        end
        object AutoPanel8: TAutoPanel
          Left = 0
          Top = 515
          Width = 726
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 1
          object BitBtn11: TBitBtn
            Left = 245
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21024#38500
            TabOrder = 1
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777770000000777777777777777770000000777777777777770F700000007777
              0F777777777770000000777000F7777770F770000000777000F777770F777000
              00007777000F77700F777000000077777000F700F7777000000077777700000F
              7777700000007777777000F777777000000077777700000F7777700000007777
              7000F70F7777700000007770000F77700F7770000000770000F7777700F77000
              00007700F7777777700F70000000777777777777777770000000777777777777
              777770000000}
          end
          object BitBtn12: TBitBtn
            Left = 592
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 4
            OnClick = ExitBtnClick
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
          object BitBtn13: TBitBtn
            Left = 354
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Action = DataSetPost1
            Caption = #20445#23384
            TabOrder = 2
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777770080000000800770330888887703077033088888770307703308888877
              0307703300000000030770333333333333077030000000003307703077777777
              0307703077777777030770307777777703077030777777770307703077777777
              0007703077777777070770000000000000077777777777777777}
          end
          object BitBtn14: TBitBtn
            Left = 125
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #21152#34892
            TabOrder = 0
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          end
          object BitBtn15: TBitBtn
            Left = 475
            Top = 6
            Width = 91
            Height = 25
            Cursor = crHandPoint
            Caption = #25171#21360#24211#20301#30721
            TabOrder = 3
            OnClick = BitBtn15Click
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
        end
      end
    end
  end
  object AutoGrpBox1: TAutoGrpBox
    Left = 0
    Top = 0
    Width = 182
    Height = 579
    Align = alLeft
    Caption = #36741#21161#20195#30721#34920
    TabOrder = 0
    object Vst: TVirtualStringTree
      Left = 2
      Top = 41
      Width = 178
      Height = 536
      Align = alClient
      Header.AutoSizeIndex = -1
      Header.DefaultHeight = 17
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'MS Sans Serif'
      Header.Font.Style = []
      Header.MainColumn = -1
      Header.Options = [hoColumnResize, hoDrag]
      Images = ImageList1
      PopupMenu = PM1
      TabOrder = 1
      OnChange = VstChange
      OnGetCursor = VstGetCursor
      OnGetText = VstGetText
      OnGetImageIndex = VstGetImageIndex
      OnGetNodeDataSize = VstGetNodeDataSize
      Columns = <>
    end
    object AutoPanel3: TAutoPanel
      Left = 2
      Top = 14
      Width = 178
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      BevelOuter = bvLowered
      TabOrder = 0
      object SeeBtn: TSpeedButton
        Left = 153
        Top = 3
        Width = 23
        Height = 22
        Flat = True
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF0C10FF0C10FF0C10FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C10FF0C10FF0C
          10FFFFFFFFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFFFFFFFF0C10FFFFFFFF
          FFFFFFFFFFFF0C10FFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFF0C10FFFFFF
          FFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFF0C10FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF0C10FFFFFFFF0C10FFFFFFFFFFFFFFFFFFFF0C10FF0C10FF0C10FF
          FFFFFF0C10FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C10FFFFFFFF0C10FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF0C10FFFFFFFF0C10FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFF0C10FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFF0C10
          FFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFFFFFFFF0C10FFFFFFFFFFFFFFFF
          FFFF0C10FFFFFFFFFFFFFFFFFFFFFFFFFF0C10FF0C10FF0C10FF0C10FFFFFFFF
          FFFFFFFFFFFFFFFFFF0C10FF0C10FF0C10FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        OnClick = SeeBtnClick
      end
      object BoxSee: TcxTextEdit
        Left = 5
        Top = 4
        TabOrder = 0
        OnKeyDown = BoxSeeKeyDown
        Width = 145
      end
    end
  end
  object MsgPnl: TAutoPanel
    Left = 376
    Top = 209
    Width = 321
    Height = 65
    Caption = #27491#22312#32500#25252#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object ImageList1: TImageList
    Left = 56
    Top = 144
    Bitmap = {
      494C010102000400880010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF0000FF
      FF00C6C6C60000000000000000008400000000000000FFFF0000008400000000
      0000FF00FF000000FF0000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF0000FFFF000000000000000000840000000000000000FF0000848400000000
      00000000FF00FF00FF0000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00C6C6C60000000000000000008400000000000000FFFF0000008400000000
      0000FF00FF000000FF0000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00C6C6C60000000000FF0000008400000000000000FFFF0000008400000000
      00000000FF00FF00FF0000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF00FFFF
      FF0000FFFF0000000000FF000000840000000000000000FF0000008400000000
      00000000FF00FF00FF0000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF0000FF
      FF00C6C6C60000000000FF0000008400000000000000FFFF0000848400000000
      0000FF00FF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF00FFFF
      FF0000FFFF000000000000000000840000000000000000FF0000008400000000
      00000000FF000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6C6C60000000000000000008400000000000000FFFF0000848400000000
      0000FF00FF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00C6C6C60000000000000000008400000000000000FFFF0000848400000000
      0000FF00FF000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF00FFFF
      FF0000FFFF000000000000000000840000000000000000FF0000008400000000
      00000000FF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6C6C60000000000FF000000840000000000000000000000000000000000
      0000FF00FF000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF00FFFF
      FF0000FFFF000000000000000000000000000000000000000000000000000000
      00000000FF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFF00000000C003C00100000000
      8001800000000000800180000000000080018000000000008001800000000000
      8001800000000000800180000000000080018000000000008001800000000000
      8001800000000000800180000000000080018000000000008061C00100000000
      FFF3FFFF00000000FFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object Dictionary: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM F_AGV'#24211#20301#34920' '
      'ORDER BY '#24211#20301#30721' ,ID')
    Left = 243
    Top = 151
  end
  object Dictionarys: TDataSource
    DataSet = Dictionary
    Left = 300
    Top = 151
  end
  object ActionList1: TActionList
    Left = 355
    Top = 72
    object DataSetPost1: TDataSetPost
      Category = 'Dataset'
      Caption = #20445#23384
      Enabled = False
      DataSource = Dictionarys
    end
    object DataSetDelete1: TDataSetDelete
      Category = 'Dataset'
      Caption = #21024#38500
      Enabled = False
      DataSource = Dictionarys
    end
  end
  object PM1: TPopupMenu
    Left = 67
    Top = 216
    object whMnu1: TMenuItem
      Caption = #32500#25252#29983#20135#32479#35745#25253#34920'(&R)'
      OnClick = whMnu1Click
    end
  end
  object cdsSFCity: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#22478#24066'ID,'#25152#23646'ID,'#20013#25991#21517#31216' From F_'#30465#20221#22478#24066' '
      'Where '#25152#23646'ID=0'
      'Order By '#20013#25991#21517#31216)
    Left = 251
    Top = 303
  end
  object dsSFCity: TDataSource
    DataSet = cdsSFCity
    Left = 308
    Top = 303
  end
  object ImageList2: TImageList
    Left = 312
    Top = 232
    Bitmap = {
      494C010102000500880010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BC9D870094603D009360
      3C00925F3B00925E3A00915D3900905D3800905C38008F5B37008F5A36008E5A
      3500AF8A71000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EDEAE7007058400070504000604830007050400070504000705040007050
      40007050400087625A00977D700000000000000000009F735400CCAB8500D1AF
      8900D2B08800D1AD8500D0AA8100CFA77F00CEA47B00CDA17A00CB9F7700C799
      710093613E008E7D710000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E4E0
      DB0080584000C07870007050400060403000B0686000B0687000C0707000C070
      7000C0788000C0808000C0808000A070600000000000A0745500CAA98500A378
      5400C69A6700C4986200C2945E00C1905A00C08C5600BE895300BF885500C99D
      750093623F006751400000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E4E0DB008058
      4000C0787000E0D8D000A078600090786000A0807000D0B8B000D0D0C000E0D8
      D000F0E0E000E0E0E000C0788000B068600000000000A0745600CBAC8800A67E
      5700C99F6E00C79D6900C6996600C3976100C2925C00C18F5900C18E5B00CAA1
      780094624000573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DBD5CF0080584000C078
      7000D098A000E0D8D000A0786000E0D0C000E0D0C000A0786000B0908000E0D0
      D000F0E0E000F0E0E000C0808000B070700000000000A1755700CEB08E00AA85
      5B00CBA47500CAA27100C89E6B00C69B6800C5996300C2945E00C4946100CCA5
      7D0094634100573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000080584000B0707000D098
      9000F0E8F000E0D8D000A0786000E0C8C000F0E0E000F0E8E000D0C0B000A078
      6000E0D8D000F0E8E000D0889000C078700000000000A2765800D0B49200AF8B
      6000CEA97C00CCA67700CBA37400C9A06E00C79D6A00C69A6600C69B6800CDA8
      820095644200573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AC818100C0788000F0F8
      F000F0E8F000E0D8D000A0806000E0C8C000F0E0E000F0F8F000F0E8F000F0F8
      F00090786000F0E8F000D0909000C078800000000000A3775900D2B79600B492
      6500D1AE8300CFAB7F00CDA87A00CBA57600CAA27100C89E6D00C89F6D00D0AE
      860096654400573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B5807800C0788000F0F8
      F000F0E8F000E0D8D000B0807000E0C8C000F0E0E000F0F8F000F0E8F000F0F8
      F00090786000F0E8E000D0909000D088800000000000A3785A00D5BB9B00B89A
      6900D4B38A00D2AF8700D0AD8200CFAA7D00CDA67800CBA47400CCA47500D2B1
      8A0097674500573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0888000C0808000F0F8
      F000F0E8F000E0D8D000B0887000E0C8C000F0E0E000F0F8F000F0E8F000F0F8
      F000A0786000F0E8E000D098A000D088900000000000A4795B00D7BF9F00BD9F
      6F00D4B59000CBAD8800C7A88100C6A57D00C4A17A00C5A17600CBA77B00D4B4
      900098684600573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0888000C0808000F0F8
      F000F0E8F000E0D8D000C0988000E0C8C000F0E0E000F0F8F000F0E8F000F0F8
      F000A0806000F0E8E000D098A000D090900000000000A57A5C00D9C2A400C1A4
      7200D2B89400F5EDE400F4ECE200F4ECE100F4EBE000F3EADF00CBA97F00D6B8
      960099694700573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0909000C0808000F0F8
      F000F0E8F000E0D8D000D0988000E0C8C000F0E0E000F0F8F000F0E8F000F0F8
      F000B0807000F0E0E000D098A000D098A00000000000A57A5D00DBC5A600C6A7
      7600D9BF9B00D1B79300CBB08E00CAAE8A00C8AB8700CBAB8300D1B08700D8BB
      9B00996A4800573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0989000C0888000F0F8
      F000F0E8F000E0D0C000E0B8B000E0C8B000F0E0E000F0F8F000F0E8F000F0F8
      F000C0887000E098A000E0A8B000FEFBFB0000000000A67B5E00DDC8A900D4BD
      9500E6D4B900E6D1B600E4D0B500E3CEB300E2CBB000E0C9AD00DFC7A900DABF
      A0009A6B4A00573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0A0A000C0888000F0F8
      F000F0E8E000E0C0B00000000000ECD2CD00D0B0A000D0A09000F0F0F000F0F8
      F000C090700000000000000000000000000000000000A67C5F00D9C2A500B591
      7000AB805F00A97E5E00A97E5E00A87D5C00A87C5B00A77B5A00A67959009C6B
      490096644100573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0B0B000D0908000F0F8
      F000F0E8E000E2B59700000000000000000000000000EDD7C900C0B0A000D0A0
      9000D0A8900000000000000000000000000000000000AD876B00BA977800D8C5
      B900E8DED700E7DDD600E6DCD600E4DBD400E3DAD300E2D8D100E1D7D000EBE7
      E500EFEFEF00573E2A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D0A09000F0F8
      F000E4BA9D00F3E9E30000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C5AA98009B6C4A00BB97
      7800AC826200AC816100AB806000AB7F5F00AA7F5E00A87E5D00A87C5C009D6D
      4C0097664300885C3C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E0B0
      9000FAF0EB000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000EDE5DF00AB836700B18C
      72009D6C4B009C6C4A009C6B49009B6A49009B6A48009A694700996846009867
      4500936443009270550000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFF800700000000F001800300000000
      E000800300000000C00080030000000080008003000000008000800300000000
      8000800300000000800080030000000080008003000000008000800300000000
      8000800300000000800080030000000082078003000000008387800300000000
      C3FF800300000000E7FF80030000000000000000000000000000000000000000
      000000000000}
  end
  object cdsTMQC: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterInsert = cdsTMQCAfterEdit
    AfterEdit = cdsTMQCAfterEdit
    AfterPost = cdsTMQCAfterPost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#20135#21697#26465#30721#34920#21021#22987#24211#23384
      'WHERE '#20135#21697#26465#30721'='#39#39
      '  ORDER BY '#20135#21697#26465#30721','#26085#26399)
    Left = 363
    Top = 343
  end
  object dsTMQC: TDataSource
    DataSet = cdsTMQC
    Left = 396
    Top = 343
  end
  object PM2: TPopupMenu
    OnPopup = PM2Popup
    Left = 464
    Top = 224
    object MnuIns: TMenuItem
      Caption = #25554#20837#34892
      ShortCut = 16429
      OnClick = MnuInsClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MnuAdd1: TMenuItem
      Caption = #20174#27492#34892#24320#22987#32534#30721'+1'
      OnClick = MnuAdd1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object MnuWHEmpCode: TMenuItem
      Caption = #37325#26032#32500#25252#36710#38388#21592#24037#30721'(&W)'
      OnClick = MnuWHEmpCodeClick
    end
  end
end
