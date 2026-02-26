inherited FrmFLCGEdt: TFrmFLCGEdt
  Caption = #36741#26009#37319#36141#32534#36753
  ClientHeight = 566
  ClientWidth = 887
  OnShow = FormShow
  ExplicitWidth = 903
  ExplicitHeight = 604
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 887
    ExplicitWidth = 887
    inherited Label1: TLabel
      Left = 651
      ExplicitLeft = 651
    end
    object Label8: TLabel [2]
      Left = 44
      Top = 12
      Width = 24
      Height = 12
      Caption = #25260#22836
    end
    inherited TtlLbl: TcxLabel
      Left = 342
      Caption = #36741#26009#37319#36141#34920
      Style.IsFontAssigned = True
      ExplicitLeft = 342
      ExplicitWidth = 114
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      Left = 711
      TabOrder = 2
      ExplicitLeft = 711
      ExplicitHeight = 21
    end
    object TTBox: TcxDBComboBox
      Left = 74
      Top = 8
      DataBinding.DataField = #26412#20844#21496#25260#22836
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 99
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 530
    Width = 887
    TabOrder = 6
    ExplicitTop = 530
    ExplicitWidth = 887
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  object TopPnl: TAutoPanel [2]
    Left = 0
    Top = 35
    Width = 887
    Height = 72
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 5
    object Label2: TLabel
      Left = 16
      Top = 8
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label3: TLabel
      Left = 242
      Top = 8
      Width = 48
      Height = 12
      Caption = #19979#21333#26085#26399
    end
    object Label4: TLabel
      Left = 16
      Top = 30
      Width = 48
      Height = 12
      Caption = #36865#36135#22320#28857
    end
    object Label5: TLabel
      Left = 463
      Top = 8
      Width = 48
      Height = 12
      Caption = #20132#36135#26085#26399
    end
    object Label6: TLabel
      Left = 683
      Top = 8
      Width = 48
      Height = 12
      Caption = #19979' '#21333' '#20154
    end
    object Label7: TLabel
      Left = 463
      Top = 30
      Width = 48
      Height = 12
      Caption = #29983#20135#21333#20301
    end
    object Label9: TLabel
      Left = 16
      Top = 52
      Width = 48
      Height = 12
      Caption = #32852' '#31995' '#20154
    end
    object Label10: TLabel
      Left = 464
      Top = 52
      Width = 48
      Height = 12
      Caption = #32852#31995#30005#35805
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 293
      Top = 4
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 145
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 515
      Top = 4
      DataBinding.DataField = #20132#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 145
    end
    object XDRBox: TcxDBComboBox
      Left = 736
      Top = 4
      DataBinding.DataField = #19979#21333#20154
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 145
    end
    object SHDDBox: TcxDBComboBox
      Left = 72
      Top = 26
      DataBinding.DataField = #36865#36135#22320#28857
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 366
    end
    object SCDWBox: TcxDBButtonEdit
      Left = 515
      Top = 26
      DataBinding.DataField = #29983#20135#21333#20301
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = SCDWBoxPropertiesButtonClick
      Properties.OnValidate = SCDWBoxPropertiesValidate
      TabOrder = 5
      Width = 366
    end
    object LXRBox: TcxDBTextEdit
      Left = 72
      Top = 48
      DataBinding.DataField = #32852#31995#20154
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 366
    end
    object lXDHBox: TcxDBTextEdit
      Left = 515
      Top = 48
      DataBinding.DataField = #32852#31995#30005#35805
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 366
    end
    object DDHBox: TcxDBButtonEdit
      Left = 72
      Top = 4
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
      Width = 145
    end
  end
  object AutoPanel3: TAutoPanel [3]
    Left = 0
    Top = 107
    Width = 887
    Height = 255
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 7
    ExplicitHeight = 291
    object AutoPanel4: TAutoPanel
      Tag = 99
      Left = 790
      Top = 2
      Width = 95
      Height = 287
      Align = alRight
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 1
      object AppRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 6
        Width = 86
        Height = 19
        Cursor = crHandPoint
        Hint = #25253#20851#25968#25454#22797#21046#21040#20854#23427#25968#25454
        Caption = #22686#21152
        Flat = True
        Glyph.Data = {
          82020000424DB602000000000000B60000002800000010000000100000000100
          1000030000000002000000000000000000001000000000000000007C0000E003
          00001F0000000000000000008000008000000080800080000000800080008080
          0000C0C0C000808080000000FF0000FF000000FFFF00FF000000FF00FF00FFFF
          0000FFFFFF001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C00000000000000000000E07FE07F0000000000000000
          00001F7C1F7C1F7C1F7C0000E07FE07FE07FE07FE07FE07FE07FE07FE07FE07F
          00001F7C1F7C1F7C1F7C0000E07FE07FE07FE07FE07FE07FE07FE07FE07FE07F
          00001F7C1F7C1F7C1F7C00000000000000000000E07FE07F0000000000000000
          00001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C}
        ParentShowHint = False
        ShowHint = True
        OnClick = AppRecBtnClick
      end
      object DelRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 27
        Width = 86
        Height = 19
        Cursor = crHandPoint
        Caption = #21024#38500
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000003000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDD000000000000DDDD0CCCCCCCCCC0DDDD0CCCCCCCCC
          C0DDDD000000000000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
        OnClick = DelRecBtnClick
      end
      object SortRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 48
        Width = 86
        Height = 19
        Cursor = crHandPoint
        Hint = #23545#24403#21069#34920#30340#24207#21495#37325#26032#32452#21512
        Caption = #25490#24207
        Flat = True
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC00000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777700000007070000077777777700000007870555077777777700000007070
          5507777777777000000078705507747777777000000070705077444444777000
          0000787050777477777770000000707007777777777770000000787007777777
          7777700000007070777777777777700000007877777777777777700000007070
          0000777777777000000078703330774777777000000070703330744444777000
          0000787033307747777770000000707000007777777770000000777777777777
          777770000000}
        ParentShowHint = False
        ShowHint = True
        OnClick = SortRecBtnClick
      end
      object UpRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 69
        Width = 86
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
      end
      object DnRecBtn: TSpeedButton
        Tag = 102
        Left = 4
        Top = 90
        Width = 86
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
      end
    end
    object cxGrid1: TcxGrid
      Left = 2
      Top = 2
      Width = 788
      Height = 287
      Align = alClient
      TabOrder = 0
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsDtl
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
            Column = View1CPMC
          end
          item
            Kind = skSum
            FieldName = #25968#37327
            Column = View1SL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #24635#37329#39069
            Column = View1ZJE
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
        OptionsData.Appending = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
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
          Width = 101
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 119
        end
        object View1GG: TcxGridDBColumn
          Caption = #35268#26684
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 145
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DJPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 94
        end
        object View1ZJE: TcxGridDBColumn
          DataBinding.FieldName = #24635#37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 122
        end
        object View1ZLYQ: TcxGridDBColumn
          DataBinding.FieldName = #36136#37327#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 285
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CGBH: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141#32534#21495
          Visible = False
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
  object pnlBtm: TAutoPanel [4]
    Left = 0
    Top = 362
    Width = 887
    Height = 132
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    ExplicitTop = 398
    object Splitter1: TSplitter
      Left = 654
      Top = 2
      Width = 2
      Height = 128
      Align = alRight
      ExplicitLeft = 701
    end
    object GroupBox1: TGroupBox
      Left = 2
      Top = 2
      Width = 652
      Height = 128
      Align = alClient
      Caption = #22791#27880
      TabOrder = 0
      object cxDBMemo1: TcxDBMemo
        Left = 2
        Top = 14
        Align = alClient
        DataBinding.DataField = #22791#27880
        DataBinding.DataSource = dsMain
        Properties.ScrollBars = ssVertical
        TabOrder = 0
        Height = 112
        Width = 648
      end
    end
    object GroupBox2: TGroupBox
      Left = 656
      Top = 2
      Width = 229
      Height = 128
      Align = alRight
      Caption = '<<--  '#21487#36873#22791#27880#26465#30446
      TabOrder = 1
      object ChkMemoItm: TcxCheckListBox
        Left = 2
        Top = 14
        Width = 225
        Height = 112
        Align = alClient
        Items = <>
        TabOrder = 0
        OnClickCheck = ChkMemoItmClickCheck
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 494
    Width = 887
    inherited QSBtn: TBitBtn
      TabOrder = 0
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 1
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 2
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'select * From '#36741#26009#37319#36141' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'select * From '#36741#26009#37319#36141#26126#32454' Where ID=0')
  end
end
