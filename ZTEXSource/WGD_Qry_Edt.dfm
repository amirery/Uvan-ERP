inherited FrmWGDQryEdt: TFrmWGDQryEdt
  Caption = #23436#24037#21333#32534#36753#26597#35810
  ClientHeight = 601
  ClientWidth = 1017
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1033
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1017
    Height = 49
    Caption = #23436#24037#21333#32534#36753#26597#35810
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object PnlHdr: TAutoPanel [1]
    Left = 0
    Top = 49
    Width = 1017
    Height = 58
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 13
      Width = 48
      Height = 12
      Caption = #26085#26399'  '#20174
    end
    object Label2: TLabel
      Left = 200
      Top = 13
      Width = 48
      Height = 12
      Caption = #33267'  '#26085#26399
    end
    object Label3: TLabel
      Left = 392
      Top = 13
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label4: TLabel
      Left = 592
      Top = 13
      Width = 48
      Height = 12
      Caption = #32479#35745#21697#21517
    end
    object Label5: TLabel
      Left = 16
      Top = 37
      Width = 48
      Height = 12
      Caption = #20135#21697#21517#31216
    end
    object Label6: TLabel
      Left = 200
      Top = 37
      Width = 48
      Height = 12
      Caption = #23436#24037#24037#24207
    end
    object Label8: TLabel
      Left = 392
      Top = 37
      Width = 48
      Height = 12
      Caption = #23436#24037#20154#21592
    end
    object SeeBtn: TSpeedButton
      Left = 789
      Top = 7
      Width = 51
      Height = 44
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
    object saveBtn: TSpeedButton
      Left = 861
      Top = 7
      Width = 51
      Height = 44
      Cursor = crHandPoint
      Caption = #20445#23384
      Enabled = False
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777770080000000800770330888887703077033088888770307703308888877
        0307703300000000030770333333333333077030000000003307703077777777
        0307703077777777030770307777777703077030777777770307703077777777
        0007703077777777070770000000000000077777777777777777}
      Layout = blGlyphTop
      OnClick = saveBtnClick
    end
    object ExitBtn: TSpeedButton
      Left = 933
      Top = 7
      Width = 51
      Height = 44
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
    object cxDateEdit1: TcxDateEdit
      Left = 70
      Top = 9
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 262
      Top = 9
      TabOrder = 1
      Width = 121
    end
    object TJMCBox: TcxComboBox
      Left = 646
      Top = 9
      TabOrder = 3
      Width = 121
    end
    object CPMCBox: TcxComboBox
      Left = 70
      Top = 33
      TabOrder = 4
      Width = 121
    end
    object WGGXBox: TcxComboBox
      Left = 262
      Top = 33
      TabOrder = 5
      Width = 121
    end
    object WGRYBox: TcxComboBox
      Left = 454
      Top = 33
      TabOrder = 6
      Width = 121
    end
    object FldBox: TcxComboBox
      Left = 579
      Top = 33
      Properties.OnCloseUp = FldBoxPropertiesCloseUp
      Style.Color = clBtnFace
      TabOrder = 7
      Width = 65
    end
    object FldValueBox: TcxComboBox
      Left = 646
      Top = 33
      TabOrder = 8
      Width = 121
    end
    object DDHBox: TcxLookupComboBox
      Left = 454
      Top = 9
      Properties.DropDownAutoSize = True
      Properties.KeyFieldNames = #35746#21333#21495
      Properties.ListColumns = <
        item
          Width = 70
          FieldName = #35746#21333#21495
        end
        item
          Width = 80
          FieldName = #23458#25143#35746#21333#21495
        end
        item
          Width = 80
          FieldName = #23458#25143#31616#31216
        end
        item
          Width = 100
          FieldName = #20135#21697#21517#31216
        end
        item
          Width = 90
          FieldName = #25968#37327
        end>
      Properties.ListSource = dsDDH
      Properties.OnCloseUp = DDHBoxPropertiesCloseUp
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 2
      Width = 121
    end
  end
  object HdrGrid: TcxDBVerticalGrid [2]
    Left = 773
    Top = 107
    Width = 244
    Height = 494
    Align = alRight
    LookAndFeel.Kind = lfUltraFlat
    OptionsView.RowHeaderWidth = 80
    OptionsBehavior.GoToNextCellOnEnter = True
    OptionsBehavior.GoToNextCellOnTab = True
    OptionsData.Editing = False
    OptionsData.Inserting = False
    Styles.Background = SvData.cxStyle1
    TabOrder = 3
    DataController.DataSource = dsMain
    object RowWGDH: TcxDBEditorRow
      Properties.EditPropertiesClassName = 'TcxTextEditProperties'
      Properties.EditProperties.ReadOnly = True
      Properties.DataBinding.FieldName = #23436#24037#21333#21495
      Styles.Header = SvData.cxStyle1
      Styles.Content = SvData.cxStyle1
    end
    object RowRQ: TcxDBEditorRow
      Properties.EditPropertiesClassName = 'TcxDateEditProperties'
      Properties.EditProperties.ReadOnly = True
      Properties.EditProperties.ShowTime = False
      Properties.DataBinding.FieldName = #26085#26399
      Styles.Header = SvData.cxStyle1
      Styles.Content = SvData.cxStyle1
    end
    object RowZDY: TcxDBEditorRow
      Properties.Caption = #21046#21333#21592
      Properties.DataBinding.FieldName = #19994#21153#21592#21517#31216
      Styles.Header = SvData.cxStyle1
      Styles.Content = SvData.cxStyle1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 248
    Top = 208
    Width = 241
    Height = 49
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'....'
    BevelInner = bvLowered
    Color = clLime
    TabOrder = 4
    Visible = False
  end
  object cxGrid1: TcxGrid [4]
    Left = 0
    Top = 107
    Width = 773
    Height = 494
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      OnDblClick = View1DblClick
      NavigatorButtons.ConfirmDelete = False
      OnFocusedRecordChanged = View1FocusedRecordChanged
      DataController.DataSource = dsDtl
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skSum
          FieldName = #23436#24037#25968#37327
          Column = View1WGSL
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
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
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
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1DDHPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1GX: TcxGridDBColumn
        DataBinding.FieldName = #24037#24207
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.ReadOnly = True
        Properties.OnCloseUp = View1GXPropertiesCloseUp
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1KHCPBH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.OnCloseUp = View1KHCPBHPropertiesCloseUp
        Properties.OnPopup = View1KHCPBHPropertiesPopup
        Properties.OnValidate = View1KHCPBHPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 107
      end
      object View1CPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        PropertiesClassName = 'TcxMRUEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle1
        Width = 113
      end
      object View1TJPM: TcxGridDBColumn
        DataBinding.FieldName = #32479#35745#21697#21517
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 118
      end
      object View1CPGG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1HXZWMC: TcxGridDBColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.OnCloseUp = View1HXZWMCPropertiesCloseUp
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1WGBM: TcxGridDBColumn
        DataBinding.FieldName = #23436#24037#37096#38376
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.OnCloseUp = View1WGBMPropertiesCloseUp
        Properties.OnValidate = View1WGBMPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1WGRY: TcxGridDBColumn
        DataBinding.FieldName = #23436#24037#20154#21592
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1WGSL: TcxGridDBColumn
        DataBinding.FieldName = #23436#24037#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1WGSLPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1GJ: TcxGridDBColumn
        DataBinding.FieldName = #24037#20215
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 70
      end
      object View1SLDW: TcxGridDBColumn
        DataBinding.FieldName = #25968#37327#21333#20301
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 288
    Top = 136
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 336
    Top = 136
  end
  object cdsDtl: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsDtlAfterOpen
    AfterEdit = cdsDtlAfterEdit
    Parameters = <>
    SQL.Strings = (
      'Select * From '#23436#24037#21333#26126#32454' Where ID=0')
    Left = 288
    Top = 176
  end
  object dsDtl: TDataSource
    DataSet = cdsDtl
    Left = 336
    Top = 176
  end
  object OpenTimer: TTimer
    Interval = 220
    OnTimer = OpenTimerTimer
    Left = 136
    Top = 176
  end
  object cdsDDH: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#35746#21333#21495','#23458#25143#35746#21333#21495','#23458#25143#31616#31216','#20135#21697#21517#31216','#25968#37327' From '#35746#21333#21495#34920' '
      'Order By '#35746#21333#21495' ')
    Left = 88
    Top = 280
  end
  object dsDDH: TDataSource
    DataSet = cdsDDH
    Left = 136
    Top = 280
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 400
    Top = 200
  end
end
