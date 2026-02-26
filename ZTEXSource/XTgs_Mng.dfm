inherited FrmXTgsMng: TFrmXTgsMng
  Cursor = crHandPoint
  Caption = #31665#36148#26684#24335
  ClientHeight = 670
  ClientWidth = 1089
  Font.Name = 'Khmer UI'
  OnDestroy = FormDestroy
  ExplicitWidth = 1105
  ExplicitHeight = 709
  PixelsPerInch = 96
  TextHeight = 17
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1089
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitTop = -6
    ExplicitWidth = 1187
    object TntLabel1: TTntLabel
      Left = 14
      Top = 11
      Width = 52
      Height = 17
      Caption = #31665#36148#31649#29702
    end
    object TntLabel2: TTntLabel
      Left = 248
      Top = 20
      Width = 47
      Height = 17
      Cursor = crHandPoint
      Caption = '+'#22686#21152#34892
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = 'Khmer UI'
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = TntLabel2Click
    end
    object TntLabel3: TTntLabel
      Left = 312
      Top = 20
      Width = 44
      Height = 17
      Cursor = crHandPoint
      Caption = '-'#21024#38500#34892
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = 'Khmer UI'
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = TntLabel3Click
    end
    object BtnImport: TTntButton
      Left = 736
      Top = 10
      Width = 89
      Height = 25
      Cursor = crHandPoint
      Caption = #23548#20837'Excel'
      TabOrder = 0
      OnClick = BtnImportClick
    end
    object BtnPrn: TTntButton
      Left = 848
      Top = 10
      Width = 89
      Height = 25
      Cursor = crHandPoint
      Caption = #25171#21360#39044#35272
      TabOrder = 1
      OnClick = BtnPrnClick
    end
    object BtnClose: TTntButton
      Left = 968
      Top = 10
      Width = 89
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381
      TabOrder = 2
      OnClick = BtnCloseClick
    end
    object TntButton1: TTntButton
      Left = 632
      Top = 10
      Width = 41
      Height = 25
      Cursor = crHandPoint
      Caption = #26597#35810
      TabOrder = 3
      OnClick = TntButton1Click
    end
    object TntPOBox: TTntLabeledEdit
      Left = 503
      Top = 10
      Width = 121
      Height = 25
      EditLabel.Width = 65
      EditLabel.Height = 17
      EditLabel.Caption = 'PO Number:'
      LabelPosition = lpLeft
      TabOrder = 4
    end
  end
  object cxPage1: TcxPageControl [1]
    Left = 0
    Top = 41
    Width = 1089
    Height = 629
    ActivePage = cxTabSheet1
    Align = alClient
    Style = 9
    TabOrder = 1
    OnChange = cxPage1Change
    ExplicitTop = 43
    ClientRectBottom = 629
    ClientRectRight = 1089
    ClientRectTop = 24
    object cxTabSheet1: TcxTabSheet
      Caption = #24120#35268#31665#36148
      ImageIndex = 0
      ExplicitLeft = 5
      ExplicitTop = 29
      ExplicitWidth = 1179
      ExplicitHeight = 597
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 1089
        Height = 605
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 24
        ExplicitTop = 40
        ExplicitWidth = 250
        ExplicitHeight = 200
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsXT1
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OnColumnPosChanged = View1ColumnPosChanged
          OnColumnSizeChanged = View1ColumnSizeChanged
          object View1PONumber: TcxGridDBColumn
            Caption = 'PO Number'
            DataBinding.FieldName = 'PONumber'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 100
          end
          object View1ProductCode: TcxGridDBColumn
            Caption = 'Product Code'
            DataBinding.FieldName = 'ProductCode'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 100
          end
          object View1DESC: TcxGridDBColumn
            DataBinding.FieldName = 'DESC'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 260
          end
          object View1Qty: TcxGridDBColumn
            DataBinding.FieldName = 'Qty'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 100
          end
          object View1Weight: TcxGridDBColumn
            DataBinding.FieldName = 'Weight'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 100
          end
          object View1DBColumn: TcxGridDBColumn
            DataBinding.FieldName = #26465#30721#25968#23383
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 100
          end
          object View1ID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 100
          end
        end
        object Lv1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'Von Mar '#31665#36148
      ImageIndex = 1
      ExplicitLeft = 4
      ExplicitTop = 28
      ExplicitWidth = 1179
      ExplicitHeight = 597
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 1089
        Height = 605
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 24
        ExplicitTop = 40
        ExplicitWidth = 250
        ExplicitHeight = 200
        object View2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsXT2
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OnColumnPosChanged = View2ColumnPosChanged
          OnColumnSizeChanged = View2ColumnSizeChanged
          object View2SentFrom: TcxGridDBColumn
            Caption = 'Sent From'
            DataBinding.FieldName = 'SentFrom'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 120
          end
          object View2PONumber: TcxGridDBColumn
            Caption = 'PO Number'
            DataBinding.FieldName = 'PONumber'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 120
          end
          object View2Dept: TcxGridDBColumn
            DataBinding.FieldName = 'Dept'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 120
          end
          object View2Stores: TcxGridDBColumn
            DataBinding.FieldName = 'Stores'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 120
          end
          object View2Carton: TcxGridDBColumn
            DataBinding.FieldName = 'Carton'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 120
          end
          object View2ID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 120
          end
        end
        object Lv2: TcxGridLevel
          GridView = View2
        end
      end
    end
  end
  object MsgPnl: TAutoPanel [2]
    Left = 312
    Top = 256
    Width = 409
    Height = 73
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'......'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = 'Khmer UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  inherited ClassTimer: TTimer
    Left = 56
    Top = 552
  end
  object cdsXT1: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#29983#20135'_'#31665#36148#26684#24335'1'
      'WHERE PONumber='#39#39
      'ORDER BY PONumber,ID')
    Left = 112
    Top = 184
  end
  object dsXT1: TDataSource
    DataSet = cdsXT1
    Left = 152
    Top = 184
  end
  object cdsXT2: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#29983#20135'_'#31665#36148#26684#24335'2'
      'WHERE PONumber='#39#39
      'ORDER BY PONumber,ID')
    Left = 112
    Top = 240
  end
  object dsXT2: TDataSource
    DataSet = cdsXT2
    Left = 152
    Top = 240
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 168
    Top = 136
  end
  object XLSR: TXLSReadWriteII5
    ComponentVersion = '6.00.47'
    Version = xvExcel2007
    DirectRead = False
    DirectWrite = False
    Left = 104
    Top = 312
  end
  object ODlg1: TOpenDialog
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xlsx;*.xls|'#25152#26377#25991#20214'(*.*)|*.*'
    Left = 152
    Top = 312
  end
  object RMXT1: TRMDBDataSet
    DataSet = cdsXT1
    Left = 200
    Top = 184
  end
  object RMXT2: TRMDBDataSet
    DataSet = cdsXT2
    Left = 200
    Top = 240
  end
end
