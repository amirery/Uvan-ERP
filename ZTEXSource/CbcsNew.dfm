inherited FrmCbCsNew: TFrmCbCsNew
  Caption = #35746#21333#25104#26412
  ClientHeight = 651
  ClientWidth = 1018
  OnShow = FormShow
  ExplicitWidth = 1034
  ExplicitHeight = 690
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter [0]
    Left = 209
    Top = 0
    Height = 651
    OnMoved = Splitter1Moved
    ExplicitLeft = 280
    ExplicitTop = 144
    ExplicitHeight = 100
  end
  object PnlLeft: TAutoPanel [1]
    Left = 0
    Top = 0
    Width = 209
    Height = 651
    Align = alLeft
    BevelInner = bvLowered
    TabOrder = 0
    object AutoPanel2: TAutoPanel
      Left = 2
      Top = 2
      Width = 205
      Height = 64
      Align = alTop
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 0
      object Label14: TLabel
        Left = 2
        Top = 5
        Width = 54
        Height = 12
        Caption = #36215#22987#26085#26399':'
      end
      object btnBtn: TSpeedButton
        Left = 182
        Top = 3
        Width = 21
        Height = 37
        Cursor = crHandPoint
        Hint = #24212#29992#26085#26399#33539#22260
        Caption = 'Go'
        Flat = True
        ParentShowHint = False
        ShowHint = True
        OnClick = btnBtnClick
      end
      object Label2: TLabel
        Left = 2
        Top = 25
        Width = 54
        Height = 12
        Caption = #32456#27490#26085#26399':'
      end
      object Label1: TLabel
        Left = 2
        Top = 46
        Width = 54
        Height = 12
        Caption = #21457#31080#21495#30721':'
      end
      object GoBtn: TSpeedButton
        Left = 182
        Top = 43
        Width = 21
        Height = 20
        Caption = 'GO'
        Flat = True
        ParentShowHint = False
        ShowHint = True
        OnClick = GoBtnClick
      end
      object cxDateEdit1: TcxDateEdit
        Left = 54
        Top = 2
        TabOrder = 0
        Width = 127
      end
      object cxDateEdit2: TcxDateEdit
        Left = 54
        Top = 22
        TabOrder = 1
        Width = 127
      end
      object FphBox: TcxMRUEdit
        Left = 54
        Top = 42
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnCloseUp = FphBoxPropertiesCloseUp
        TabOrder = 2
        Width = 127
      end
    end
    object cxGrid1: TcxGrid
      Left = 2
      Top = 66
      Width = 205
      Height = 424
      Align = alClient
      PopupMenu = View1PopMenu
      TabOrder = 1
      OnEnter = cxGrid1Enter
      object View1: TcxGridDBTableView
        PopupMenu = View1PopMenu
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = False
        NavigatorButtons.PriorPage.Visible = False
        NavigatorButtons.NextPage.Visible = False
        NavigatorButtons.Last.Visible = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        NavigatorButtons.SaveBookmark.Visible = False
        NavigatorButtons.GotoBookmark.Visible = False
        NavigatorButtons.Filter.Visible = False
        OnFocusedRecordChanged = View1FocusedRecordChanged
        DataController.DataSource = dsBllList
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #27611#21033#28070
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #20195#29702#20844#21496#27611#21033
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
            FieldName = #35746#21333#21495
            Column = View1DDH
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.ImmediateEditor = False
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Navigator = True
        OptionsView.NavigatorOffset = 20
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHDDH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHJC: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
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
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GCJQ: TcxGridDBColumn
          DataBinding.FieldName = #24037#21378#20132#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JGDW: TcxGridDBColumn
          DataBinding.FieldName = #21152#24037#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
    object AutoGrpBox1: TAutoGrpBox
      Left = 2
      Top = 490
      Width = 205
      Height = 159
      Align = alBottom
      Caption = #25104#26412#20449#24687
      TabOrder = 2
      object lbl1: TLabel
        Left = 3
        Top = 24
        Width = 60
        Height = 12
        Caption = #35746#21333#24635#25104#26412
        FocusControl = dbedt1
      end
      object lbl2: TLabel
        Left = 3
        Top = 46
        Width = 48
        Height = 12
        Caption = #38754#26009#25104#26412
        FocusControl = dbedt2
      end
      object lbl3: TLabel
        Left = 3
        Top = 69
        Width = 48
        Height = 12
        Caption = #36741#26009#25104#26412
        FocusControl = dbedt3
      end
      object lbl4: TLabel
        Left = 3
        Top = 91
        Width = 72
        Height = 12
        Caption = #25104#21697#21152#24037#25104#26412
        FocusControl = dbedt4
      end
      object lbl5: TLabel
        Left = 3
        Top = 114
        Width = 48
        Height = 12
        Caption = #36816#36153#37329#39069
        FocusControl = dbedt5
      end
      object lbl6: TLabel
        Left = 3
        Top = 136
        Width = 48
        Height = 12
        Caption = #36153#29992#37329#39069
        FocusControl = dbedt6
      end
      object dbedt1: TDBEdit
        Left = 77
        Top = 24
        Width = 124
        Height = 20
        Color = clBtnFace
        DataField = #35746#21333#24635#25104#26412
        DataSource = dsTTL
        ReadOnly = True
        TabOrder = 0
      end
      object dbedt2: TDBEdit
        Left = 77
        Top = 46
        Width = 124
        Height = 20
        Color = clBtnFace
        DataField = #38754#26009#25104#26412
        DataSource = dsTTL
        ReadOnly = True
        TabOrder = 1
      end
      object dbedt3: TDBEdit
        Left = 77
        Top = 68
        Width = 124
        Height = 20
        Color = clBtnFace
        DataField = #36741#26009#25104#26412
        DataSource = dsTTL
        ReadOnly = True
        TabOrder = 2
      end
      object dbedt4: TDBEdit
        Left = 77
        Top = 90
        Width = 124
        Height = 20
        Color = clBtnFace
        DataField = #25104#21697#21152#24037#25104#26412
        DataSource = dsTTL
        ReadOnly = True
        TabOrder = 3
      end
      object dbedt5: TDBEdit
        Left = 77
        Top = 112
        Width = 124
        Height = 20
        Color = clBtnFace
        DataField = #36816#36153#37329#39069
        DataSource = dsTTL
        ReadOnly = True
        TabOrder = 4
      end
      object dbedt6: TDBEdit
        Left = 77
        Top = 134
        Width = 124
        Height = 20
        Color = clBtnFace
        DataField = #36153#29992#37329#39069
        DataSource = dsTTL
        ReadOnly = True
        TabOrder = 5
      end
    end
  end
  object PnlMain: TAutoPanel [2]
    Left = 212
    Top = 0
    Width = 806
    Height = 651
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object PnlTTL: TAutoPanel
      Left = 2
      Top = 2
      Width = 802
      Height = 41
      Align = alTop
      BevelInner = bvLowered
      Caption = '9256'#35746#21333#25104#26412#26126#32454
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = #24188#22278
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object PnlBtm: TAutoPanel
      Left = 2
      Top = 608
      Width = 802
      Height = 41
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 2
      object PrintBtn: TBitBtn
        Tag = 99
        Left = 562
        Top = 6
        Width = 91
        Height = 25
        Cursor = crHandPoint
        Caption = #25171#21360'(&P)'
        TabOrder = 0
        OnClick = PrintBtnClick
        Glyph.Data = {
          EE030000424DEE03000000000000360000002800000012000000110000000100
          180000000000B803000000000000000000000000000000000000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF4902BFBFBFBFBFBFBFBFBF0000000000
          00000000000000000000000000000000000000000000000000000000BFBFBFBF
          BFBFBFBFBFBFBFBFFE00BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFBFBFBFBFBFBF
          2F02BFBFBF000000000000000000000000000000000000000000000000000000
          000000000000000000000000BFBFBF000000BFBFBFBFBFBFA602BFBFBF000000
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBF
          BF000000000000000000BFBFBFBFBFBFE201BFBFBF000000BFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBFBF000000BFBFBF00
          0000BFBFBFBFBFBF0600BFBFBF00000000000000000000000000000000000000
          0000000000000000000000000000000000000000BFBFBFBFBFBF000000BFBFBF
          7301BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBF000000BFBFBF000000BFBFBF000000BFBFBF1902BFBFBFBFBFBF
          000000000000000000000000000000000000000000000000000000000000BFBF
          BF000000BFBFBF000000000000BFBFBFAC01BFBFBFBFBFBFBFBFBF000000FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF000000BF
          BFBF000000BFBFBF8002BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF00000000
          0000000000000000000000FFFFFF000000000000000000000000BFBFBFBFBFBF
          D301BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000000000000000FFFF
          FF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
          BFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
          0000000000000000000000000000000000000000000000BFBFBFBFBFBFBFBFBF
          A602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF9101}
      end
      object ExitBtn: TBitBtn
        Tag = 99
        Left = 675
        Top = 6
        Width = 91
        Height = 25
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
    object cxPage1: TcxPageControl
      Left = 2
      Top = 43
      Width = 802
      Height = 565
      ActivePage = cxTabSheet2
      Align = alClient
      Style = 9
      TabOrder = 1
      ClientRectBottom = 565
      ClientRectRight = 802
      ClientRectTop = 19
      object cxTabSheet1: TcxTabSheet
        Caption = #35746#21333#25104#26412#26126#32454
        ImageIndex = 1
        object cxGrid2: TcxGrid
          Left = 0
          Top = 0
          Width = 802
          Height = 546
          Align = alClient
          PopupMenu = View1PopMenu
          TabOrder = 0
          OnEnter = cxGrid2Enter
          object View2: TcxGridDBTableView
            PopupMenu = View1PopMenu
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.First.Visible = False
            NavigatorButtons.PriorPage.Visible = False
            NavigatorButtons.NextPage.Visible = False
            NavigatorButtons.Last.Visible = False
            NavigatorButtons.Insert.Visible = False
            NavigatorButtons.Delete.Visible = False
            NavigatorButtons.Edit.Visible = False
            NavigatorButtons.Post.Visible = False
            NavigatorButtons.Cancel.Visible = False
            NavigatorButtons.Refresh.Visible = False
            NavigatorButtons.SaveBookmark.Visible = False
            NavigatorButtons.GotoBookmark.Visible = False
            NavigatorButtons.Filter.Visible = False
            OnCustomDrawCell = View2CustomDrawCell
            DataController.DataSource = dsMLCB
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = #23567#35745
                Kind = skCount
                Position = spFooter
                FieldName = #20135#21697#21517#31216
                Column = View2CPMC
              end
              item
                Kind = skSum
                Position = spFooter
                FieldName = #25968#37327
                Column = View2SL
              end
              item
                Format = '0.00'
                Kind = skSum
                Position = spFooter
                FieldName = #21547#31246#37329#39069
                Column = View2HSJE
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #20849'0'#26465
                Kind = skCount
                FieldName = #35746#21333#21495
                Column = View2CPMC
              end
              item
                Kind = skSum
                FieldName = #25968#37327
                Column = View2SL
                DisplayText = #24635#25968#37327
              end
              item
                Format = '0.00'
                Kind = skSum
                FieldName = #21547#31246#37329#39069
                Column = View2HSJE
                DisplayText = #24635#37329#39069
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.ImmediateEditor = False
            OptionsBehavior.NavigatorHints = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.Navigator = True
            OptionsView.NavigatorOffset = 20
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.GroupSummaryLayout = gslAlignWithColumnsAndDistribute
            object View2CPLX: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#31867#22411
              GroupIndex = 0
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              SortIndex = 0
              SortOrder = soDescending
              Width = 80
            end
            object View2DDH: TcxGridDBColumn
              DataBinding.FieldName = #35746#21333#21495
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
            object View2MF: TcxGridDBColumn
              DataBinding.FieldName = #38376#24133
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
            object View2HSDJ: TcxGridDBColumn
              DataBinding.FieldName = #21547#31246#21333#20215
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2HSJE: TcxGridDBColumn
              DataBinding.FieldName = #21547#31246#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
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
            object View2RKDH: TcxGridDBColumn
              DataBinding.FieldName = #20837#24211#21333#21495
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View2XH: TcxGridDBColumn
              DataBinding.FieldName = #24207#21495
              Visible = False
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
      object cxTabSheet2: TcxTabSheet
        Caption = #20854#20182#36153#29992#26126#32454
        ImageIndex = 4
        object cxGrid3: TcxGrid
          Left = 0
          Top = 0
          Width = 802
          Height = 546
          Align = alClient
          PopupMenu = View1PopMenu
          TabOrder = 0
          OnEnter = cxGrid2Enter
          object View3: TcxGridDBTableView
            PopupMenu = View1PopMenu
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.First.Visible = False
            NavigatorButtons.PriorPage.Visible = False
            NavigatorButtons.NextPage.Visible = False
            NavigatorButtons.Last.Visible = False
            NavigatorButtons.Insert.Visible = False
            NavigatorButtons.Delete.Visible = False
            NavigatorButtons.Edit.Visible = False
            NavigatorButtons.Post.Visible = False
            NavigatorButtons.Cancel.Visible = False
            NavigatorButtons.Refresh.Visible = False
            NavigatorButtons.SaveBookmark.Visible = False
            NavigatorButtons.GotoBookmark.Visible = False
            NavigatorButtons.Filter.Visible = False
            OnCustomDrawCell = View2CustomDrawCell
            DataController.DataSource = dsFY
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = #23567#35745
                Kind = skCount
                Position = spFooter
                FieldName = #20135#21697#21517#31216
              end
              item
                Kind = skSum
                Position = spFooter
                FieldName = #25968#37327
              end
              item
                Format = '0.00'
                Kind = skSum
                Position = spFooter
                FieldName = #21547#31246#37329#39069
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #20849'0'#26465
                Kind = skCount
                FieldName = #25688#35201
                Column = View3ZY
              end
              item
                Format = '0.00'
                Kind = skSum
                FieldName = #37329#39069
                Column = View3JE
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.ImmediateEditor = False
            OptionsBehavior.NavigatorHints = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.Navigator = True
            OptionsView.NavigatorOffset = 20
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.GroupSummaryLayout = gslAlignWithColumnsAndDistribute
            object View3Cate: TcxGridDBColumn
              DataBinding.FieldName = #22823#31867
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View3ZY: TcxGridDBColumn
              DataBinding.FieldName = #25688#35201
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 176
            end
            object View3RQ: TcxGridDBColumn
              DataBinding.FieldName = #26085#26399
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View3BB: TcxGridDBColumn
              DataBinding.FieldName = #24065#21035
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 80
            end
            object View3JE: TcxGridDBColumn
              DataBinding.FieldName = #37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0.00;-,0.00'
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 99
            end
            object View3JSDW: TcxGridDBColumn
              DataBinding.FieldName = #32467#31639#21333#20301
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              Width = 247
            end
          end
          object Level3: TcxGridLevel
            GridView = View3
          end
        end
      end
    end
  end
  object cdsBllList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#35746#21333#21495','#23458#25143#35746#21333#21495','#23458#25143#31616#31216','#20135#21697#21517#31216','#25968#37327','#24037#21378#20132#26399','#21152#24037#21333#20301' From '#35746#21333#21495#34920' Where ID=0')
    Left = 56
    Top = 192
  end
  object dsBllList: TDataSource
    DataSet = cdsBllList
    Left = 88
    Top = 192
  end
  object OpenTimer1: TTimer
    Interval = 200
    OnTimer = OpenTimer1Timer
    Left = 144
    Top = 168
  end
  object View1PopMenu: TPopupMenu
    Left = 48
    Top = 96
    object SetGridMnu: TMenuItem
      Caption = #35774#32622#34920#26684#26684#24335
      OnClick = SetGridMnuClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object LoadGridMnu: TMenuItem
      Caption = #23548#20837#34920#26684#26684#24335
      OnClick = LoadGridMnuClick
    end
    object saveGridMnu: TMenuItem
      Caption = #20445#23384#34920#26684#26684#24335
      OnClick = saveGridMnuClick
    end
  end
  object cdsMLCB: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#35746#21333#21495','#20135#21697#21517#31216','#38376#24133','#25968#37327','#21547#31246#21333#20215','#21547#31246#37329#39069','#24037#24207','#24037#21378#31616#31216','#20837#24211#21333#21495','#24207#21495' '
      'From '#20837#24211#21333#26126#32454
      'Where '#35746#21333#21495'='#39'9521'#39)
    Left = 296
    Top = 192
  end
  object dsMLCB: TDataSource
    DataSet = cdsMLCB
    Left = 328
    Top = 192
  end
  object RMMLCB: TRMDBDataSet
    DataSet = cdsMLCB
    Left = 296
    Top = 232
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 424
    Top = 160
  end
  object cdsFY: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#39#36816#36153#39' as '#22823#31867','#36153#29992#21517#31216' as '#25688#35201','#26085#26399','#39'RMB'#39' as '#24065#21035','#37329#39069','#36135#20195#21517#31216' as '#32467#31639#21333#20301'  '
      'From '#21457#31080#36153#29992#26126#32454
      'Where '#35746#21333#21495'='#39'9512'#39
      'UNION ALL'
      'Select '#39#36153#29992#39' as '#22823#31867','#25688#35201','#26085#26399','#25903#20184#24065#21035' as '#24065#21035','#25903#20184#37329#39069' as '#37329#39069','#39046#27454#21333#20301' as '#32467#31639#21333#20301
      'From '#39046#27454#25253#38144
      'Where '#35746#21333#21495'='#39'9370'#39)
    Left = 440
    Top = 200
  end
  object dsFY: TDataSource
    DataSet = cdsFY
    Left = 472
    Top = 200
  end
  object RMFY: TRMDBDataSet
    DataSet = cdsFY
    Left = 440
    Top = 240
  end
  object cdsTTL: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select top 1 * From '#35746#21333#24635#25104#26412#27719#24635'View ')
    Left = 280
    Top = 104
  end
  object dsTTL: TDataSource
    DataSet = cdsTTL
    Left = 312
    Top = 104
  end
  object RMTTL: TRMDBDataSet
    DataSet = cdsTTL
    Left = 280
    Top = 144
  end
end
