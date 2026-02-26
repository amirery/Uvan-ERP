object FrmHTZFMng: TFrmHTZFMng
  Left = 33
  Top = 105
  Caption = #21512#21516#20316#24223#31649#29702
  ClientHeight = 421
  ClientWidth = 749
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 0
    Top = 285
    Width = 749
    Height = 3
    Cursor = crVSplit
    Align = alBottom
    ExplicitTop = 293
  end
  object TopPnl: TAutoPanel
    Left = 0
    Top = 0
    Width = 749
    Height = 37
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 311
      Top = 9
      Width = 126
      Height = 20
      Caption = #21512#21516#20316#24223#31649#29702
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -20
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object TopPnl2: TAutoPanel
    Left = 0
    Top = 37
    Width = 749
    Height = 37
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Bevel1: TBevel
      Left = 2
      Top = 2
      Width = 303
      Height = 33
      Align = alLeft
      Shape = bsRightLine
    end
    object Label2: TLabel
      Left = 8
      Top = 13
      Width = 48
      Height = 12
      Caption = #21512#21516#31867#22411
    end
    object HtLxBox: TcxComboBox
      Left = 58
      Top = 9
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        #22806#38144#21512#21516
        #37319#36141#21512#21516)
      Properties.OnCloseUp = HtLxBoxPropertiesCloseUp
      Properties.OnValidate = HtLxBoxPropertiesValidate
      TabOrder = 4
      Width = 111
    end
    object cxRB1: TcxRadioButton
      Left = 176
      Top = 11
      Width = 52
      Height = 17
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #26410#20316#24223
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 5
      TabStop = True
      OnClick = cxRB1Click
    end
    object cxRB2: TcxRadioButton
      Left = 240
      Top = 11
      Width = 52
      Height = 17
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #24050#20316#24223
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 6
      OnClick = cxRB2Click
    end
    object ZFBtn: TBitBtn
      Left = 315
      Top = 5
      Width = 93
      Height = 27
      Cursor = crHandPoint
      Caption = #20316#24223'(&F)'
      TabOrder = 0
      OnClick = ZFBtnClick
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777000000070000000000777777000000070FFFFFFFF0777777000000070FF
        FFFFFF0777777000000070F000000F0777777000000070F0FBFB000777777000
        000070F0BFBF0F0007777000000070F000000F0770077000000070FF0FF44444
        44444000000070FF0FF4FBFBFBFB4000000070FFF0F4BFBFBFBF4000000070FF
        F0F4FBFBFBFB4000000070000004BFBFBFBF4000000077777704444444444000
        000077777774F444444440000000777777744444444440000000777777777777
        777770000000}
    end
    object HYBtn: TBitBtn
      Left = 424
      Top = 5
      Width = 93
      Height = 27
      Cursor = crHandPoint
      Caption = #36824#21407'(&R)'
      TabOrder = 1
      OnClick = HYBtnClick
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777787777777
        7777700000007777087777777777700000007777008777777777700000007777
        0F08777777777000000077770FF0888888887000000077000FFF000000087000
        0000770FFFFFFFFFFF0870000000770F000000000F0870000000770FFFFFFFFF
        FF0870000000770F000000000F0870000000770FFFFFFFFFFF0870000000770F
        000000000F0870000000770FFFFFFFFFFF0870000000770F000000000F087000
        0000770FFFFFFFFFFF0870000000770000000000000770000000777777777777
        777770000000}
    end
    object ViewBtn: TBitBtn
      Left = 534
      Top = 5
      Width = 93
      Height = 27
      Cursor = crHandPoint
      Caption = #26597#30475#21512#21516'(&V)'
      TabOrder = 2
      OnClick = ViewBtnClick
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777000000070000000000777777000000070FFFFFFFF0777777000000070FF
        FFFFFF0777777000000070F000000F0777777000000070F0FBFB000777777000
        000070F0BFBF0F0007777000000070F000000F0770077000000070FF0FF44444
        44444000000070FF0FF4FBFBFBFB4000000070FFF0F4BFBFBFBF4000000070FF
        F0F4FBFBFBFB4000000070000004BFBFBFBF4000000077777704444444444000
        000077777774F444444440000000777777744444444440000000777777777777
        777770000000}
    end
    object ExitBtn: TBitBtn
      Left = 643
      Top = 5
      Width = 93
      Height = 27
      Cursor = crHandPoint
      Caption = #36864#20986'(&X)'
      TabOrder = 3
      OnClick = ExitBtnClick
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777787777777
        7777700000007777087777777777700000007777008777777777700000007777
        0F08777777777000000077770FF0888888887000000077000FFF000000087000
        0000770FFFFFFFFFFF0870000000770F000000000F0870000000770FFFFFFFFF
        FF0870000000770F000000000F0870000000770FFFFFFFFFFF0870000000770F
        000000000F0870000000770FFFFFFFFFFF0870000000770F000000000F087000
        0000770FFFFFFFFFFF0870000000770000000000000770000000777777777777
        777770000000}
    end
  end
  object cxPage1: TcxPageControl
    Left = 0
    Top = 74
    Width = 749
    Height = 211
    ActivePage = cxTabSheet2
    Align = alClient
    BiDiMode = bdLeftToRight
    Options = [pcoTopToBottomText]
    ParentBiDiMode = False
    TabOrder = 2
    TabPosition = tpLeft
    ExplicitHeight = 219
    ClientRectBottom = 207
    ClientRectLeft = 24
    ClientRectRight = 745
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = #22806#38144#21512#21516
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 726
        Height = 219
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
          DataController.DataSource = WxhtLists
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465
              Kind = skCount
              Column = View1HTH
            end
            item
              Kind = skSum
              FieldName = #21512#35745#25968#37327
              Column = View1HJJS
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = View1HJJE
            end
            item
              Format = '$0.00'
              Kind = skSum
              FieldName = #25910#27454#37329#39069
              Column = View1SKJE
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #38144#21806#27611#21033
              Column = View1XSML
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
          OptionsView.Navigator = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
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
          object View1KHJC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1KHMC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 170
          end
          object View1HJJS: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1WBBB: TcxGridDBColumn
            DataBinding.FieldName = #22806#24065#24065#21035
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
          object View1SKJE: TcxGridDBColumn
            DataBinding.FieldName = #25910#27454#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1XSML: TcxGridDBColumn
            DataBinding.FieldName = #38144#21806#27611#21033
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
          object View1QYGK: TcxGridDBColumn
            DataBinding.FieldName = #36215#36816#28207#21475
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1MDGK: TcxGridDBColumn
            DataBinding.FieldName = #30446#30340#28207#21475
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1ZCSJ: TcxGridDBColumn
            DataBinding.FieldName = #35013#33337#26102#38388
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
          object View1GB: TcxGridDBColumn
            DataBinding.FieldName = #22269#21035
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
      Caption = #37319#36141#21512#21516
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 726
        Height = 219
        Align = alClient
        TabOrder = 0
        object View2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          NavigatorButtons.Insert.Visible = False
          NavigatorButtons.Delete.Visible = False
          NavigatorButtons.Edit.Visible = False
          NavigatorButtons.Post.Visible = False
          NavigatorButtons.Cancel.Visible = False
          NavigatorButtons.Refresh.Visible = False
          DataController.DataSource = SGhtLists
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465#35760#24405
              Kind = skCount
              Column = cxGridDBColumn1
            end
            item
              Kind = skSum
              FieldName = #21512#35745#25968#37327
              Column = View1HJSL
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #21512#35745#37329#39069
              Column = cxGridDBColumn5
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #20445#38505#36153#39069
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #20844#21496#36153#29992
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #28023#36816#36816#36153
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #21512#35745#20214#25968
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #21512#35745#37325#37327
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #23458#25143#20323#37329
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #20854#20182#36153#29992
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #25910#36141#37329#39069
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #38144#21806#27611#21033
            end
            item
              Format = #65509'0.00'
              Kind = skSum
              FieldName = #20184#27454#37329#39069
              Column = View1FKJE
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
          OptionsView.Navigator = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn1: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#32534#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 119
          end
          object cxGridDBColumn2: TcxGridDBColumn
            DataBinding.FieldName = #31614#35746#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1WXHTH: TcxGridDBColumn
            DataBinding.FieldName = #22806#38144#21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 93
          end
          object cxGridDBColumn3: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 74
          end
          object cxGridDBColumn4: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 132
          end
          object View1HJSL: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#25968#37327
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 90
          end
          object View1BB: TcxGridDBColumn
            DataBinding.FieldName = #24065#21035
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 50
          end
          object cxGridDBColumn5: TcxGridDBColumn
            DataBinding.FieldName = #21512#35745#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 90
          end
          object View1FKJE: TcxGridDBColumn
            DataBinding.FieldName = #20184#27454#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00'
            Width = 86
          end
          object View1JHSJ: TcxGridDBColumn
            DataBinding.FieldName = #20132#36135#26102#38388
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 91
          end
          object View1JHSJYQ: TcxGridDBColumn
            DataBinding.FieldName = #20132#36135#26102#38388#35201#27714
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 112
          end
          object View1CHRQ: TcxGridDBColumn
            DataBinding.FieldName = #20986#36135#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 87
          end
          object cxGridDBColumn6: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 98
          end
          object cxGridDBColumn7: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1KHBH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#32534#21495
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1KHLXR: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#32852#31995#20154
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1KHDZ: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#22320#22336
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1KHDH: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#30005#35805
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1KHCZ: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#20256#30495
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1DZYJ: TcxGridDBColumn
            DataBinding.FieldName = #30005#23376#37038#20214
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1BGSMC: TcxGridDBColumn
            DataBinding.FieldName = #26412#20844#21496#21517#31216
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1BZ: TcxGridDBColumn
            DataBinding.FieldName = #22791#27880
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1BGSKHX: TcxGridDBColumn
            DataBinding.FieldName = #26412#20844#21496#24320#25143#34892
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1BMBH: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#32534#21495
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1YWYBH: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#32534#21495
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1SPJL: TcxGridDBColumn
            DataBinding.FieldName = #23457#25209#32463#29702
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZGQM: TcxGridDBColumn
            DataBinding.FieldName = #20027#31649#31614#21517
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZGRQ: TcxGridDBColumn
            DataBinding.FieldName = #20027#31649#26085#26399
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZGYJ: TcxGridDBColumn
            DataBinding.FieldName = #20027#31649#24847#35265
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZGSH: TcxGridDBColumn
            DataBinding.FieldName = #20027#31649#23457#26680
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1JLQM: TcxGridDBColumn
            DataBinding.FieldName = #32463#29702#31614#21517
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1JLRQ: TcxGridDBColumn
            DataBinding.FieldName = #32463#29702#26085#26399
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1JLYJ: TcxGridDBColumn
            DataBinding.FieldName = #32463#29702#24847#35265
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1JLSH: TcxGridDBColumn
            DataBinding.FieldName = #32463#29702#23457#26680
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZJLQM: TcxGridDBColumn
            DataBinding.FieldName = #24635#32463#29702#31614#21517
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZJLRQ: TcxGridDBColumn
            DataBinding.FieldName = #24635#32463#29702#26085#26399
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZJLYJ: TcxGridDBColumn
            DataBinding.FieldName = #24635#32463#29702#24847#35265
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZJLSH: TcxGridDBColumn
            DataBinding.FieldName = #24635#32463#29702#23457#26680
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1SYRY: TcxGridDBColumn
            DataBinding.FieldName = #20351#29992#20154#21592
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
        end
        object Level2: TcxGridLevel
          GridView = View2
        end
      end
    end
  end
  object ButtomPbl: TAutoPanel
    Left = 0
    Top = 288
    Width = 749
    Height = 133
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    ExplicitTop = 296
    object cxGrid3: TcxGrid
      Left = 2
      Top = 2
      Width = 745
      Height = 129
      Align = alClient
      TabOrder = 0
      object View3: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            Column = cxGridDBColumn8
          end
          item
            Kind = skSum
            FieldName = #21512#35745#25968#37327
            Column = cxGridDBColumn12
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21512#35745#37329#39069
            Column = cxGridDBColumn14
          end
          item
            Format = '$0.00'
            Kind = skSum
            FieldName = #25910#27454#37329#39069
            Column = cxGridDBColumn15
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #38144#21806#27611#21033
            Column = cxGridDBColumn16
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
        OptionsView.Navigator = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #21512#21516#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn11: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 170
        end
        object cxGridDBColumn12: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn13: TcxGridDBColumn
          DataBinding.FieldName = #22806#24065#24065#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn14: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn15: TcxGridDBColumn
          DataBinding.FieldName = #25910#27454#37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn16: TcxGridDBColumn
          DataBinding.FieldName = #38144#21806#27611#21033
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn17: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn18: TcxGridDBColumn
          DataBinding.FieldName = #36215#36816#28207#21475
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn19: TcxGridDBColumn
          DataBinding.FieldName = #30446#30340#28207#21475
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn20: TcxGridDBColumn
          DataBinding.FieldName = #35013#33337#26102#38388
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn21: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn22: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object cxGridDBColumn23: TcxGridDBColumn
          DataBinding.FieldName = #22269#21035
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
  object WxhtList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'Select '#21512#21516#21495','#26085#26399','#22269#21035','#23458#25143#31616#31216','#23458#25143#21517#31216','#21512#35745#25968#37327','#22806#24065#24065#21035','#21512#35745#37329#39069','#25910#27454#37329#39069','#38144#21806#27611#21033','#23458#25143#35746#21333#21495','#36215#36816#28207#21475','#30446 +
        #30340#28207#21475','#35013#33337#26102#38388','#37096#38376#21517#31216','#19994#21153#21592#21517#31216' From '#22806#38144#21512#21516' Where '#21512#21516#21495'='#39#39)
    Left = 273
    Top = 128
  end
  object SGhtList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select * From '#36141#38144#21512#21516' Where '#21512#21516#32534#21495'='#39#39)
    Left = 273
    Top = 176
  end
  object SGhtLists: TDataSource
    DataSet = SGhtList
    Left = 322
    Top = 176
  end
  object WxhtLists: TDataSource
    DataSet = WxhtList
    Left = 322
    Top = 128
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 375
    Top = 130
  end
end
