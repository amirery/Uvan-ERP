object FrmHtEcho: TFrmHtEcho
  Left = 134
  Top = 105
  BorderStyle = bsSingle
  Caption = #21333#25454#26597#35810
  ClientHeight = 440
  ClientWidth = 612
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 612
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 7
      Top = 13
      Width = 54
      Height = 12
      Caption = #24050#30693#39033#30446':'
    end
    object Label2: TLabel
      Left = 195
      Top = 14
      Width = 54
      Height = 12
      Caption = #24050#30693#21495#30721':'
    end
    object CxEdit1: TcxMRUEdit
      Left = 61
      Top = 10
      Properties.DropDownListStyle = lsEditFixedList
      Properties.DropDownRows = 12
      Properties.DropDownSizeable = True
      Properties.LookupItems.Strings = (
        #22806#38144#21512#21516#21495
        #37319#36141#21512#21516#21495
        #22806#38144#21457#31080#21495
        #23458#25143#35746#21333#21495
        #20837#24211#21333#21495)
      Properties.ShowEllipsis = False
      Properties.OnChange = CxEdit1PropertiesChange
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 127
    end
    object cxEdit2: TcxMRUEdit
      Left = 252
      Top = 10
      Properties.DropDownRows = 12
      Properties.DropDownSizeable = True
      Properties.LookupItems.Strings = (
        #20869#38144#21512#21516#21495
        #22806#38144#21512#21516#21495
        #22806#38144#21457#31080#21495
        #23458#25143#35746#21333#21495
        #23458#25143#31616#31216
        #23458#25143#21517#31216
        #36215#36816#28207#21475
        #30446#30340#28207#21475
        #24037#21378#31616#31216
        #24037#21378#21517#31216
        #26680#38144#21333#21495
        #20449#29992#35777#21495
        #20135#21697#21517#31216)
      Properties.ShowEllipsis = False
      Style.Color = clInfoBk
      TabOrder = 2
      OnKeyPress = cxEdit2KeyPress
      Width = 182
    end
    object SeeBtn: TBitBtn
      Left = 444
      Top = 8
      Width = 109
      Height = 25
      Cursor = crHandPoint
      Caption = #31435#21363#26597#35810
      TabOrder = 0
      OnClick = SeeBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C000000001F7C
        1F7C1F7C1F7C000000000000000000000000000000000000007C004000000000
        000000001F7C0000FF7FFF7FFF7FFF7F0000FF7FFF7F007CFF7F00400000FF7F
        FF7F00001F7C0000FF7FFF7F0000000000000000007CFF7F00400000FF7FFF7F
        FF7F00001F7C0000FF7F000010421F7C104210420000004000001F7C1F7CFF7F
        FF7F00001F7C0000000010421F7CFF031042FF7F10420000FF7FFF7FFF7FFF7F
        FF7F00001F7C000000001F7CFF031F7C10421F7CFF7F00001F7C1F7C1F7C1F7C
        FF7F00001F7C00000000FF03FF7FFF031042FF031F7C0000FF7FFF7FFF7FFF7F
        FF7F00001F7C000000001042FF7FFF7F10421F7C104200001F7C1F7C1F7C1F7C
        FF7F00001F7C0000FF7F00001042FF03104210420000FF7FFF7FFF7FFF7FFF7F
        FF7F00001F7C0000FF7F1F7C00000000000000001F7C1F7C1F7C1F7C1F7CFF7F
        FF7F00001F7C0000FF7FFF7FFF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7F
        FF7F00001F7C1000100010001000100010001000100010001000100010001000
        100010001F7C1000100010001000100010001000100010001000100010001000
        100010001F7C1000100010001000100010001000100010001000100010001000
        100010001F7C}
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 41
    Width = 612
    Height = 399
    ActivePage = cxTabSheet2
    Align = alClient
    TabOrder = 1
    ClientRectBottom = 395
    ClientRectLeft = 4
    ClientRectRight = 608
    ClientRectTop = 24
    object cxTabSheet1: TcxTabSheet
      Caption = #22806#38144#21512#21516#21015#34920
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 376
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = WxLists
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              FieldName = #21512#21516#21495
              Column = View1HTH
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = View1HJJE
            end
            item
              Format = '0'
              Kind = skSum
              FieldName = #21512#35745#25968#37327
              Column = View1HJSL
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #25910#27454#37329#39069
              Column = View1SKJE
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 30
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View1HTH: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1RQ: TcxGridDBColumn
            DataBinding.FieldName = #26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1GB: TcxGridDBColumn
            DataBinding.FieldName = #22269#21035
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1KHMC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 134
          end
          object View1KHDDH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#35746#21333#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1YWYMC: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1HJSL: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1HJJE: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#37329#39069
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1JGTK: TcxGridDBColumn
            DataBinding.FieldName = #20215#26684#26465#27454
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1SKRQ: TcxGridDBColumn
            DataBinding.FieldName = #25910#27454#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1SKJE: TcxGridDBColumn
            DataBinding.FieldName = #25910#27454#37329#39069
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #37319#36141#21512#21516#21015#34920
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 376
        Align = alClient
        TabOrder = 0
        object View2: TcxGridDBTableView
          OnDblClick = View2DblClick
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = NxLists
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              FieldName = #21512#21516#32534#21495
              Column = View2HTBH
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = View2HJJE
            end
            item
              Format = '0'
              Kind = skSum
              FieldName = #21512#35745#25968#37327
              Column = View2HJSL
            end
            item
              Format = #65509'0.00;'#65509'-0.00'
              Kind = skSum
              FieldName = #20154#27665#24065#37329#39069
              Column = View2RMBJE
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #20184#27454#37329#39069
              Column = View2FKJE
            end
            item
              Format = '0'
              Kind = skSum
              FieldName = #20837#24211#25968#37327
              Column = View2RKSL
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #20837#24211#37329#39069
              Column = View2RKJE
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 30
          Styles.Background = SvData.cxStyle1
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View2HTBH: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2QDSJ: TcxGridDBColumn
            DataBinding.FieldName = #31614#35746#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2WXHTH: TcxGridDBColumn
            DataBinding.FieldName = #22806#38144#21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2KHJC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2YWYMC: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2HJSL: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2RKSL: TcxGridDBColumn
            DataBinding.FieldName = #20837#24211#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2BB: TcxGridDBColumn
            DataBinding.FieldName = #24065#21035
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
          end
          object View2HJJE: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#37329#39069
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2RKJE: TcxGridDBColumn
            DataBinding.FieldName = #20837#24211#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2RMBJE: TcxGridDBColumn
            DataBinding.FieldName = #20154#27665#24065#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = #65509'0.00;'#65509'-0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
          end
          object View2FKRQ: TcxGridDBColumn
            DataBinding.FieldName = #20184#27454#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
          object View2FKBB: TcxGridDBColumn
            DataBinding.FieldName = #25903#20184#24065#21035
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
          object View2FKJE: TcxGridDBColumn
            DataBinding.FieldName = #20184#27454#37329#39069
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 70
          end
        end
        object Level2: TcxGridLevel
          GridView = View2
        end
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #21333#35777#21015#34920
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid3: TcxGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 376
        Align = alClient
        TabOrder = 0
        object View3: TcxGridDBTableView
          OnDblClick = View3DblClick
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = DzLists
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              FieldName = #21457#31080#21495
              Column = View3FPH
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = View3HJJE
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 30
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View3FPH: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3FPRQ: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3HTH: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3KHMC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3YWYMC: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3ZDYMC: TcxGridDBColumn
            DataBinding.FieldName = #21046#21333#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3MYGB: TcxGridDBColumn
            DataBinding.FieldName = #36152#26131#22269#21035
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View3BB: TcxGridDBColumn
            DataBinding.FieldName = #24065#21046
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View3HJJE: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
        end
        object Level3: TcxGridLevel
          GridView = View3
        end
      end
    end
    object cxTabSheet4: TcxTabSheet
      Caption = #20837#24211#21333#21015#34920
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid4: TcxGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 376
        Align = alClient
        TabOrder = 0
        object View4: TcxGridDBTableView
          OnDblClick = View4DblClick
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = RkdLists
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              FieldName = #20837#24211#21333#21495
              Column = View4RKDH
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = View4HJJE
            end
            item
              Format = '0'
              Kind = skSum
              FieldName = #21512#35745#25968#37327
              Column = View4HJSL
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OptionsView.IndicatorWidth = 30
          Styles.Background = SvData.cxStyle1
          OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
          object View4RKDH: TcxGridDBColumn
            DataBinding.FieldName = #20837#24211#21333#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4FPH: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4WXHTH: TcxGridDBColumn
            DataBinding.FieldName = #22806#38144#21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4NXHTH: TcxGridDBColumn
            DataBinding.FieldName = #20869#38144#21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4JCBH: TcxGridDBColumn
            DataBinding.FieldName = #36827#20179#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4RKRQ: TcxGridDBColumn
            DataBinding.FieldName = #20837#24211#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4CKMC: TcxGridDBColumn
            DataBinding.FieldName = #20179#24211#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4GCMC: TcxGridDBColumn
            DataBinding.FieldName = #24037#21378#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4KPDW: TcxGridDBColumn
            DataBinding.FieldName = #24320#31080#21333#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4HJSL: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4HJJE: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#37329#39069
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View4CZYMC: TcxGridDBColumn
            DataBinding.FieldName = #25805#20316#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
        end
        object Level4: TcxGridLevel
          GridView = View4
        end
      end
    end
  end
  object WxList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = WxListAfterOpen
    Parameters = <>
    SQL.Strings = (
      
        'Select '#21512#21516#21495','#26085#26399','#22269#21035','#23458#25143#21517#31216','#20215#26684#26465#27454','#23458#25143#35746#21333#21495','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#21512#35745#25968#37327','#21512#35745#37329#39069','#25910#27454#26085#26399','#25910#27454#37329#39069' ' +
        'From '#22806#38144#21512#21516' Where ID=0 Order by '#21512#21516#21495' Desc')
    Left = 80
    Top = 80
  end
  object WxLists: TDataSource
    DataSet = WxList
    Left = 112
    Top = 80
  end
  object NxList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = NxListAfterOpen
    Parameters = <>
    SQL.Strings = (
      
        'Select '#21512#21516#32534#21495','#31614#35746#26102#38388','#22806#38144#21512#21516#21495','#23458#25143#31616#31216','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#21512#35745#25968#37327','#24065#21035','#21512#35745#37329#39069','#27719#29575','#20154#27665#24065#37329#39069','#20184#27454#26085 +
        #26399','#25903#20184#24065#21035','#20184#27454#37329#39069','#20837#24211#25968#37327','#20837#24211#37329#39069' From '#36141#38144#21512#21516' Where Id=0 Order by '#21512#21516#32534#21495' DESC')
    Left = 144
    Top = 80
  end
  object NxLists: TDataSource
    DataSet = NxList
    Left = 176
    Top = 80
  end
  object DzList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = DzListAfterOpen
    Parameters = <>
    SQL.Strings = (
      
        'Select '#21457#31080#21495','#21457#31080#26085#26399','#21512#21516#21495','#23458#25143#21517#31216','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#21046#21333#21592#21517#31216','#36152#26131#22269#21035','#24065#21046','#21512#35745#37329#39069' From '#20449#29992#35777#26465 +
        #27454' Where ID=0 Order By '#21457#31080#21495' DESC')
    Left = 208
    Top = 80
  end
  object DzLists: TDataSource
    DataSet = DzList
    Left = 240
    Top = 80
  end
  object RKDList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = RKDListAfterOpen
    Parameters = <>
    SQL.Strings = (
      
        'Select '#20837#24211#21333#21495','#21457#31080#21495','#22806#38144#21512#21516#21495','#20869#38144#21512#21516#21495','#36827#20179#32534#21495','#20837#24211#26085#26399','#20179#24211#21517#31216','#24037#21378#21517#31216','#24320#31080#21333#20301','#21512#35745#25968#37327','#21512#35745#37329#39069','#37096 +
        #38376#21517#31216','#25805#20316#21592#21517#31216' from '#20837#24211#21333' Where ID=0 Order By '#20837#24211#21333#21495' DESC')
    Left = 304
    Top = 80
  end
  object RkdLists: TDataSource
    DataSet = RKDList
    Left = 336
    Top = 80
  end
end
