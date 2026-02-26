inherited FrmBankAccMng: TFrmBankAccMng
  Caption = #38134#34892#27969#27700#36134#26597#35810
  ClientHeight = 678
  ClientWidth = 1102
  ExplicitWidth = 1118
  ExplicitHeight = 717
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1102
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Caption = #38134#34892#27969#27700#36134
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = #26999#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object PnlTop: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1102
    Height = 64
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 11
      Top = 39
      Width = 48
      Height = 12
      Caption = #24320#22987#26085#26399
    end
    object Label2: TLabel
      Left = 195
      Top = 39
      Width = 48
      Height = 12
      Caption = #32456#27490#26085#26399
    end
    object Label3: TLabel
      Left = 384
      Top = 39
      Width = 24
      Height = 12
      Caption = #25628#32034
    end
    object BtnSee: TSpeedButton
      Left = 680
      Top = 7
      Width = 87
      Height = 51
      Cursor = crHandPoint
      Caption = #31435#21363#26597#35810
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnSeeClick
    end
    object BtnPrint: TSpeedButton
      Left = 786
      Top = 7
      Width = 87
      Height = 51
      Cursor = crHandPoint
      Caption = #25171#21360'(&P)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnPrintClick
    end
    object BtnExport: TSpeedButton
      Left = 892
      Top = 7
      Width = 87
      Height = 51
      Cursor = crHandPoint
      Caption = #23548#20986'(&E)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnExportClick
    end
    object BtnExit: TSpeedButton
      Left = 998
      Top = 7
      Width = 87
      Height = 51
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnExitClick
    end
    object Label4: TLabel
      Left = 11
      Top = 11
      Width = 48
      Height = 12
      Caption = #36134#25143#25260#22836
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 195
      Top = 11
      Width = 48
      Height = 12
      Caption = #38134#34892#21517#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object cxDateEdit1: TcxDateEdit
      Left = 64
      Top = 35
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      TabOrder = 2
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 248
      Top = 35
      TabOrder = 3
      Width = 121
    end
    object BoxTxt: TcxTextEdit
      Left = 416
      Top = 35
      TabOrder = 4
      Width = 249
    end
    object BoxTT: TcxButtonEdit
      Left = 64
      Top = 8
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxTTPropertiesButtonClick
      TabOrder = 0
      Width = 121
    end
    object BoxBK: TcxButtonEdit
      Left = 248
      Top = 8
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxTTPropertiesButtonClick
      TabOrder = 1
      Width = 121
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 105
    Width = 1102
    Height = 573
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      OnDblClick = View1DblClick
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
          FieldName = #25688#35201
          Column = View1ZY
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = #26412#26399#25910#20837
          Column = View1IN
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = #26412#26399#25903#20986
          Column = View1OUT
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsBehavior.PullFocusing = True
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.NavigatorOffset = 10
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 36
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      object View1Day: TcxGridDBColumn
        Caption = #26085#26399
        DataBinding.FieldName = #26085
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 57
      end
      object View1ZY: TcxGridDBColumn
        DataBinding.FieldName = #25688#35201
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 269
      end
      object View1IN: TcxGridDBColumn
        DataBinding.FieldName = #26412#26399#25910#20837
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1OUT: TcxGridDBColumn
        DataBinding.FieldName = #26412#26399#25903#20986
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1YE: TcxGridDBColumn
        DataBinding.FieldName = #26399#26411#20313#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1BB: TcxGridDBColumn
        DataBinding.FieldName = #24065#21035
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1LY: TcxGridDBColumn
        DataBinding.FieldName = #26469#28304
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1BH: TcxGridDBColumn
        DataBinding.FieldName = #21333#25454#32534#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1RQ: TcxGridDBColumn
        DataBinding.FieldName = #26085#26399
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 312
    Top = 264
    Width = 425
    Height = 129
    BevelInner = bvLowered
    Caption = #27491#22312#26597#35810#25968#25454#20013#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  inherited ClassTimer: TTimer
    Enabled = False
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.'#29616#37329#27969#27700#36134)
    Left = 208
    Top = 224
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 248
    Top = 224
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 208
    Top = 168
  end
end
