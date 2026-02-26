object FrmYFZKQCYE: TFrmYFZKQCYE
  Left = 90
  Top = 143
  Caption = #24212#20184#24080#27454#26399#21021#20313#39069
  ClientHeight = 604
  ClientWidth = 1049
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 1049
    Height = 36
    Align = alTop
    BevelInner = bvLowered
    Caption = #24212#20184#24080#27454#26399#21021#20313#39069
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 10
      Width = 56
      Height = 14
      Caption = #20250#35745#24180#24230
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 158
      Top = 10
      Width = 28
      Height = 14
      Caption = #26376#20221
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object SeeBtn: TSpeedButton
      Left = 274
      Top = 7
      Width = 103
      Height = 22
      Cursor = crHandPoint
      Caption = #21047#26032#25968#25454
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      ParentFont = False
      OnClick = SeeBtnClick
    end
    object BoxYea: TcxComboBox
      Left = 62
      Top = 8
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -14
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Text = #20250#35745#24180#24230
      Width = 84
    end
    object BoxMon: TcxComboBox
      Left = 184
      Top = 8
      ParentFont = False
      Properties.Items.Strings = (
        '01'#26376
        '02'#26376
        '03'#26376
        '04'#26376
        '05'#26376
        '06'#26376
        '07'#26376
        '08'#26376
        '09'#26376
        '10'#26376
        '11'#26376
        '12'#26376)
      Properties.OnCloseUp = BoxMonPropertiesCloseUp
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -14
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Text = #26376#20221
      Width = 84
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 36
    Width = 1049
    Height = 534
    Align = alClient
    TabOrder = 1
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      NavigatorButtons.First.Visible = False
      NavigatorButtons.PriorPage.Visible = False
      NavigatorButtons.NextPage.Visible = False
      NavigatorButtons.Last.Visible = False
      NavigatorButtons.Edit.Visible = False
      NavigatorButtons.Post.Visible = False
      NavigatorButtons.Refresh.Visible = False
      NavigatorButtons.GotoBookmark.Visible = True
      NavigatorButtons.Filter.Visible = False
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = #20849'0'#26465
          Kind = skCount
          FieldName = #24037#21378#21517#31216
        end
        item
          Format = #26399#21021#20313#39069#21512#35745':0.00'
          Kind = skSum
          FieldName = #26399#21021#20313#39069
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#26465#35760#24405
          Kind = skCount
          FieldName = #24037#21378#31616#31216
          Column = View1GCJC
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #26399#21021#20313#39069
          Column = View1QCYE
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #24212#20184#37329#39069
          Column = View1DBColumn3
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #24050#20184#37329#39069
          Column = View1DBColumn4
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #26399#26411#20313#39069
          Column = View1DBColumn5
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #26399#21021#26410#24320#31080#37329#39069
          Column = View1QCWKPJE
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #26412#26399#24050#24320#31080#37329#39069
          Column = View1DBColumn7
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #26399#26411#26410#24320#31080#37329#39069
          Column = View1DBColumn8
        end
        item
          Format = ',0.00;-,0.00'
          Kind = skSum
          FieldName = #24320#31080#26410#20184
          Column = View1Column1
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Appending = True
      OptionsView.Navigator = True
      OptionsView.NavigatorOffset = 10
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1YeaMon: TcxGridDBColumn
        DataBinding.FieldName = #24180#26376
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 70
      end
      object View1GCJC: TcxGridDBColumn
        DataBinding.FieldName = #24037#21378#31616#31216
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1GCJCPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 90
      end
      object View1QCYE: TcxGridDBColumn
        DataBinding.FieldName = #26399#21021#20313#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object View1DBColumn3: TcxGridDBColumn
        DataBinding.FieldName = #24212#20184#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = cxStyle1
        Width = 100
      end
      object View1DBColumn4: TcxGridDBColumn
        DataBinding.FieldName = #24050#20184#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = cxStyle1
        Width = 100
      end
      object View1DBColumn5: TcxGridDBColumn
        DataBinding.FieldName = #26399#26411#20313#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = cxStyle1
        Width = 100
      end
      object View1QCWKPJE: TcxGridDBColumn
        DataBinding.FieldName = #26399#21021#26410#24320#31080#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object View1DBColumn7: TcxGridDBColumn
        DataBinding.FieldName = #26412#26399#24050#24320#31080#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = cxStyle1
        Width = 100
      end
      object View1DBColumn8: TcxGridDBColumn
        DataBinding.FieldName = #26399#26411#26410#24320#31080#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = cxStyle1
        Width = 100
      end
      object View1Column1: TcxGridDBColumn
        DataBinding.FieldName = #24320#31080#26410#20184
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = cxStyle1
        Width = 100
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 570
    Width = 1049
    Height = 34
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object SaveBtn: TBitBtn
      Left = 156
      Top = 6
      Width = 97
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 1
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777770000000000007770330770000330777033077000033077703307700003
        30777033000000033077703333333333307770330000000330777030FFFFFFF0
        30777030FCCCCFF030777030FFCCCFF030777037FCCCCFF000777077CCCFCFF0
        8077777CCC777700007777CCC77777777777777C777777777777}
    end
    object ExitBtn: TBitBtn
      Left = 796
      Top = 6
      Width = 97
      Height = 25
      Cursor = crHandPoint
      Caption = #36864#20986'(&X)'
      TabOrder = 0
      OnClick = ExitBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        CCC66666666086666C666666608786666C666660877786666C66660777778CC6
        CC66660777778CC66C66660777738CC06666660777778C090666660777778099
        9906660777778C999996660777778CC960966607777F0CC6669666077F0CCCC6
        6696660F0CCCCCC6600666000000000660666666666666666666}
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterCancel = cdsMainAfterEdit
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#24212#20184#24080#27454#26399#21021#20313#39069#34920' '
      'Where '#24180#26376'='#39'201303'#39)
    Left = 240
    Top = 144
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 288
    Top = 144
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 336
    Top = 144
  end
  object OpenTimer: TTimer
    Interval = 220
    OnTimer = OpenTimerTimer
    Left = 136
    Top = 176
  end
  object cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientActiveCaption
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
    end
  end
end
