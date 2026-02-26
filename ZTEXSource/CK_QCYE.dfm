inherited FrmCkQcYE: TFrmCkQcYE
  ActiveControl = cxGrid1
  Caption = #20179#24211'_'#26399#21021#20313#39069#34920
  ClientHeight = 645
  ClientWidth = 1110
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1126
  ExplicitHeight = 684
  PixelsPerInch = 96
  TextHeight = 12
  object pnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1110
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitLeft = 160
    ExplicitTop = 24
    ExplicitWidth = 185
    object Bevel1: TBevel
      Left = 2
      Top = 2
      Width = 223
      Height = 37
      Align = alLeft
      Shape = bsRightLine
    end
    object Label1: TLabel
      Left = 16
      Top = 14
      Width = 54
      Height = 12
      Caption = #24211#23384#24180#26376':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Btn1: TSpeedButton
      Left = 72
      Top = 11
      Width = 23
      Height = 20
      Cursor = crHandPoint
      Flat = True
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7000777777077777700077777007777770007777060777777000777066000007
        7000770666666607700070666666660770007706666666077000777066000007
        7000777706077777700077777007777770007777770777777000777777777777
        7000}
      OnClick = Btn1Click
    end
    object Btn2: TSpeedButton
      Left = 193
      Top = 11
      Width = 23
      Height = 20
      Cursor = crHandPoint
      Flat = True
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7000777777077777700077777700777770007777770607777000770000066077
        7000770666666607700077066666666070007706666666077000770000066077
        7000777777060777700077777700777770007777770777777000777777777777
        7000}
      OnClick = Btn2Click
    end
    object lblTitle: TLabel
      Left = 392
      Top = 8
      Width = 179
      Height = 21
      Caption = #26399#21021#20313#39069'-'#25152#26377#31867#22411
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -21
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object BtnSave: TSpeedButton
      Left = 922
      Top = 9
      Width = 72
      Height = 24
      Cursor = crHandPoint
      Caption = #20445#23384
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777770080000000800770330888887703077033088888770307703308888877
        0307703300000000030770333333333333077030000000003307703077777777
        0307703077777777030770307777777703077030777777770307703077777777
        0007703077777777070770000000000000077777777777777777}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = BtnSaveClick
    end
    object BtnAdd: TSpeedButton
      Left = 762
      Top = 9
      Width = 72
      Height = 24
      Cursor = crHandPoint
      Caption = #22686#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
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
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = BtnAddClick
    end
    object BtnDel: TSpeedButton
      Left = 842
      Top = 9
      Width = 72
      Height = 24
      Cursor = crHandPoint
      Caption = #21024#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000003000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDD000000000000DDDD0CCCCCCCCCC0DDDD0CCCCCCCCC
        C0DDDD000000000000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
      ParentFont = False
      OnClick = BtnDelClick
    end
    object BtnClose: TSpeedButton
      Left = 1002
      Top = 9
      Width = 72
      Height = 24
      Cursor = crHandPoint
      Caption = #20851#38381
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = BtnCloseClick
    end
    object BtnInit: TSpeedButton
      Left = 231
      Top = 11
      Width = 74
      Height = 24
      Cursor = crHandPoint
      Caption = #19968#38190#21021#22987
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
        00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
        00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF0000000000000000000000000000000000000000000000
        00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = BtnInitClick
    end
    object BoxMon: TcxComboBox
      Left = 95
      Top = 11
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 98
    end
  end
  object pnlMain: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1110
    Height = 604
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitLeft = 80
    ExplicitTop = 104
    ExplicitWidth = 185
    ExplicitHeight = 41
    object cxListBox1: TcxListBox
      Left = 2
      Top = 2
      Width = 223
      Height = 600
      Align = alLeft
      ItemHeight = 21
      Items.Strings = (
        #25152#26377#31867#22411
        '>'#38754#26009
        '>'#36741#26009
        '>'#21322#25104#21697
        '>'#25104#21697)
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -21
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      OnClick = cxListBox1Click
    end
    object cxGrid1: TcxGrid
      Left = 227
      Top = 2
      Width = 881
      Height = 600
      Align = alClient
      TabOrder = 1
      ExplicitLeft = 296
      ExplicitTop = 56
      ExplicitWidth = 250
      ExplicitHeight = 200
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsMain
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '0'
            Kind = skSum
            FieldName = #26399#21021#20214#25968
            Column = View1QCJS
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #26399#21021#25968#37327
            Column = View1QCSL
          end
          item
            Format = #20849' 0 '#26465
            Kind = skCount
            FieldName = #20135#21697#32534#21495
            Column = View1CPBH
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Appending = True
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        OnColumnPosChanged = View1ColumnPosChanged
        OnColumnSizeChanged = View1ColumnPosChanged
        object View1CPLX: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#31867#22411
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            #38754#26009
            #36741#26009
            #21322#25104#21697
            #25104#21697)
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 81
        end
        object View1YEA: TcxGridDBColumn
          DataBinding.FieldName = #24180#26376
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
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
          HeaderGlyphAlignmentHorz = taCenter
          Width = 115
        end
        object View1ZWMC: TcxGridDBColumn
          DataBinding.FieldName = #20013#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 162
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle2
          Width = 142
        end
        object View1QCJS: TcxGridDBColumn
          Caption = #26399#21021#31665'/'#21305#25968
          DataBinding.FieldName = #26399#21021#20214#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1QCSL: TcxGridDBColumn
          DataBinding.FieldName = #26399#21021#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
      end
      object Lv1: TcxGridLevel
        GridView = View1
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 225
      Top = 2
      Width = 2
      Height = 600
    end
  end
  inherited ClassTimer: TTimer
    Left = 304
    Top = 280
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterPost = cdsMainAfterPost
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT *FROM '#20179#24211'_'#26399#21021#20313#39069#34920' YE '
      'WHERE '#24180#26376'='#39'202105'#39
      'ORDER BY '#20135#21697#31867#22411','#20013#25991#21517#31216','#20135#21697#35268#26684)
    Left = 360
    Top = 168
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 400
    Top = 168
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 360
    Top = 280
  end
end
