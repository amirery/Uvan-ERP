inherited FrmMLDGHTEdt: TFrmMLDGHTEdt
  Caption = #38754#26009#35746#36141#21512#21516#32534#36753
  ClientHeight = 605
  ClientWidth = 931
  OnShow = FormShow
  ExplicitWidth = 947
  ExplicitHeight = 643
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 931
    ExplicitWidth = 931
    inherited Label1: TLabel
      Left = 688
      Top = 11
      ExplicitLeft = 688
      ExplicitTop = 11
    end
    inherited TtlLbl: TcxLabel
      Left = 397
      Top = 4
      Caption = #38754#26009#35746#36141#21512#21516
      Style.IsFontAssigned = True
      ExplicitLeft = 397
      ExplicitTop = 4
      ExplicitWidth = 136
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      Left = 747
      Top = 7
      ExplicitLeft = 747
      ExplicitTop = 7
      ExplicitHeight = 21
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 569
    Width = 931
    TabOrder = 6
    ExplicitTop = 569
    ExplicitWidth = 931
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
    inherited SaveBtn: TBitBtn
      Left = 191
      ExplicitLeft = 191
    end
    inherited SaveAsBtn: TBitBtn
      Left = 337
      ExplicitLeft = 337
    end
    inherited DelBtn: TBitBtn
      Left = 483
      ExplicitLeft = 483
    end
    inherited PrintBtn: TBitBtn
      Left = 629
      ExplicitLeft = 629
    end
    inherited ExitBtn: TBitBtn
      Left = 775
      ExplicitLeft = 775
    end
  end
  object PnlTop: TAutoPanel [2]
    Left = 0
    Top = 35
    Width = 931
    Height = 49
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 5
    object Label2: TLabel
      Left = 16
      Top = 7
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label3: TLabel
      Left = 228
      Top = 7
      Width = 24
      Height = 12
      Caption = #26085#26399
    end
    object Label4: TLabel
      Left = 432
      Top = 7
      Width = 48
      Height = 12
      Caption = #20132#36135#26102#38388
    end
    object Label5: TLabel
      Left = 16
      Top = 32
      Width = 48
      Height = 12
      Caption = #20379#26041#31616#31216
    end
    object Label6: TLabel
      Left = 204
      Top = 33
      Width = 48
      Height = 12
      Caption = #20379#26041#21517#31216
    end
    object Label7: TLabel
      Left = 627
      Top = 30
      Width = 60
      Height = 12
      Caption = #20379#26041#32852#31995#20154
    end
    object Label9: TLabel
      Left = 627
      Top = 7
      Width = 48
      Height = 12
      Caption = #38656#26041#31616#31216
    end
    object Label10: TLabel
      Left = 775
      Top = 7
      Width = 60
      Height = 12
      Caption = #38656#26041#32852#31995#20154
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 260
      Top = 3
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 121
    end
    object GFJCBox: TcxDBButtonEdit
      Left = 70
      Top = 27
      DataBinding.DataField = #20379#26041#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = GFJCBoxPropertiesButtonClick
      Properties.OnValidate = GFJCBoxPropertiesValidate
      TabOrder = 5
      Width = 121
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 260
      Top = 27
      DataBinding.DataField = #20379#26041#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 353
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 689
      Top = 27
      DataBinding.DataField = #20379#26041#32852#31995#20154
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 229
    end
    object XFJCBox: TcxDBComboBox
      Left = 689
      Top = 3
      DataBinding.DataField = #38656#26041#31616#31216
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 77
    end
    object XFDBBox: TcxDBComboBox
      Left = 840
      Top = 3
      DataBinding.DataField = #38656#26041#32852#31995#20154
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 77
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 70
      Top = 3
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 121
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 492
      Top = 3
      DataBinding.DataField = #20132#36135#26102#38388
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
  end
  object GroupBox1: TGroupBox [3]
    Left = 0
    Top = 464
    Width = 931
    Height = 105
    Align = alBottom
    Caption = #27880#24847#20107#39033'('#22791#27880')'
    TabOrder = 3
    object cxDBMemo1: TcxDBMemo
      Left = 2
      Top = 14
      Align = alClient
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 0
      Height = 89
      Width = 927
    end
  end
  object PnlMx: TAutoPanel [4]
    Left = 0
    Top = 84
    Width = 931
    Height = 344
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 7
    ExplicitHeight = 380
    object AutoPanel3: TAutoPanel
      Tag = 99
      Left = 835
      Top = 1
      Width = 95
      Height = 378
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
        Caption = #22686#21152#19968#34892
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
        Top = 50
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
        Top = 71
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
        Top = 92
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
        Top = 113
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
      object SpeedButton1: TSpeedButton
        Tag = 102
        Left = 5
        Top = 28
        Width = 86
        Height = 19
        Cursor = crHandPoint
        Hint = #25253#20851#25968#25454#22797#21046#21040#20854#23427#25968#25454
        Caption = #22797#21046#19968#34892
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
        OnClick = SpeedButton1Click
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 834
      Height = 378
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
            Column = View1MC
          end
          item
            Kind = skSum
            FieldName = #25968#37327
            Column = View1SL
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
        OptionsView.NavigatorOffset = 10
        OptionsView.DataRowHeight = 120
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 40
        end
        object View1HXBH: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1HXBHPropertiesButtonClick
          Properties.OnValidate = View1HXBHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1MC: TcxGridDBColumn
          DataBinding.FieldName = #21517#31216
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 132
        end
        object View1HXTP: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#22270#29255
          PropertiesClassName = 'TcxImageProperties'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 256
        end
        object View1MF: TcxGridDBColumn
          DataBinding.FieldName = #38376#24133
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 60
        end
        object View1GG: TcxGridDBColumn
          DataBinding.FieldName = #35268#26684
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1YQ: TcxGridDBColumn
          DataBinding.FieldName = #35201#27714
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1HTH: TcxGridDBColumn
          DataBinding.FieldName = #21512#21516#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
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
  inherited PnlQs: TAutoPanel
    Top = 428
    Width = 931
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
    SQL.Strings = (
      'Select * From '#38754#26009#35746#36141#21512#21516' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#38754#26009#35746#36141#21512#21516#26126#32454' '
      'Where ID=0'
      'Order By '#21512#21516#21495','#24207#21495)
  end
end
