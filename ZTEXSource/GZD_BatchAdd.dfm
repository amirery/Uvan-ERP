inherited FrmGZBatchAdd: TFrmGZBatchAdd
  Caption = #24037#36164#39033#25209#37327#22686#21152
  ClientHeight = 388
  ClientWidth = 415
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 431
  ExplicitHeight = 426
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 415
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 54
      Height = 12
      Caption = #20462#25913#20869#23481':'
    end
    object Label2: TLabel
      Left = 216
      Top = 15
      Width = 54
      Height = 12
      Caption = #20462#25913#26041#24335':'
    end
    object BoxEdtFld: TcxComboBox
      Left = 75
      Top = 12
      Properties.DropDownListStyle = lsEditFixedList
      Properties.OnCloseUp = BoxEdtFldPropertiesCloseUp
      Properties.OnValidate = BoxEdtFldPropertiesValidate
      TabOrder = 0
      Width = 121
    end
    object BoxMode: TcxComboBox
      Left = 275
      Top = 12
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        #35206#30422#21407#26377#25968#20540
        #22312#21407#20540#19978#22686#21152)
      TabOrder = 1
      Width = 121
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 415
    Height = 306
    Align = alClient
    TabOrder = 1
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsAdd
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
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
      OptionsSelection.MultiSelect = True
      OptionsView.NavigatorOffset = 10
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1XM: TcxGridDBColumn
        DataBinding.FieldName = #22995#21517
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1XMPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 151
      end
      object View1JE: TcxGridDBColumn
        DataBinding.FieldName = #22522#26412#24037#36164
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 130
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object AutoPanel2: TAutoPanel [2]
    Left = 0
    Top = 347
    Width = 415
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object SpeedButton1: TSpeedButton
      Left = 13
      Top = 8
      Width = 55
      Height = 26
      Cursor = crHandPoint
      Caption = '+'#22686#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TSpeedButton
      Left = 74
      Top = 8
      Width = 55
      Height = 26
      Cursor = crHandPoint
      Caption = '+'#21024#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      OnClick = SpeedButton2Click
    end
    object BitBtn1: TBitBtn
      Left = 229
      Top = 8
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      Default = True
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 321
      Top = 8
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Cancel = True
      Caption = #21462#28040'(&X)'
      ModalResult = 2
      TabOrder = 1
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object cdsAdd: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#22995#21517','#22522#26412#24037#36164' From '#24037#36164#34920#26126#32454' Where ID=0')
    Left = 56
    Top = 112
  end
  object dsAdd: TDataSource
    DataSet = cdsAdd
    Left = 104
    Top = 112
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 56
    Top = 176
  end
end
