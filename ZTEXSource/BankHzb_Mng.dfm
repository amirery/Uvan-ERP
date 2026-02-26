inherited FrmBankHzbMng: TFrmBankHzbMng
  Caption = #20986#32435#25253#21578#21333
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
    Caption = #20986#32435#25253#21578#21333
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
    Height = 42
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 11
      Top = 14
      Width = 48
      Height = 12
      Caption = #24320#22987#26085#26399
    end
    object Label2: TLabel
      Left = 168
      Top = 14
      Width = 48
      Height = 12
      Caption = #32456#27490#26085#26399
    end
    object BtnSee: TSpeedButton
      Left = 762
      Top = 6
      Width = 78
      Height = 31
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
    object BtnExport: TSpeedButton
      Left = 933
      Top = 6
      Width = 78
      Height = 31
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
      Left = 1018
      Top = 6
      Width = 78
      Height = 31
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
    object Label3: TLabel
      Left = 533
      Top = 18
      Width = 24
      Height = 12
      Caption = #26174#31034
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 326
      Top = 15
      Width = 48
      Height = 12
      Caption = #36134#25143#25260#22836
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object BtnMx: TSpeedButton
      Left = 847
      Top = 6
      Width = 78
      Height = 31
      Cursor = crHandPoint
      Caption = #26597#27969#27700#36134
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777777777777777770000000000000777000000000000077700000000000
        0077777777777777777777777777777777777000000000000077777777777777
        7777777777777777777770007700077000777777777777777777777777777777
        7777707070707070707777777777777777777777777777777777}
      OnClick = BtnMxClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 64
      Top = 10
      TabOrder = 0
      Width = 97
    end
    object cxDateEdit2: TcxDateEdit
      Left = 221
      Top = 10
      TabOrder = 1
      Width = 97
    end
    object Chk1: TcxCheckBox
      Tag = 1
      Left = 562
      Top = 14
      Cursor = crHandPoint
      Caption = #26399#21021
      State = cbsChecked
      TabOrder = 3
      OnClick = Chk1Click
      Width = 49
    end
    object Chk2: TcxCheckBox
      Tag = 2
      Left = 611
      Top = 15
      Cursor = crHandPoint
      Caption = #25910#20837
      State = cbsChecked
      TabOrder = 5
      OnClick = Chk1Click
      Width = 49
    end
    object Chk3: TcxCheckBox
      Tag = 3
      Left = 658
      Top = 14
      Cursor = crHandPoint
      Caption = #25903#20986
      State = cbsChecked
      TabOrder = 4
      OnClick = Chk1Click
      Width = 49
    end
    object Chk4: TcxCheckBox
      Tag = 4
      Left = 707
      Top = 15
      Cursor = crHandPoint
      Caption = #20313#39069
      State = cbsChecked
      TabOrder = 6
      OnClick = Chk1Click
      Width = 49
    end
    object BoxTT: TcxButtonEdit
      Left = 379
      Top = 11
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxTTPropertiesButtonClick
      TabOrder = 2
      Width = 134
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 83
    Width = 1102
    Height = 595
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = View1CellDblClick
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849' 0 '#26465
          Kind = skCount
          Column = View1MC
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = View1QC
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = View1IN
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = View1OUT
        end
        item
          Format = ',0.00'
          Kind = skSum
          Column = View1YE
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnMoving = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      object View1TT: TcxGridDBColumn
        DataBinding.FieldName = #36134#25143#25260#22836
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1BK: TcxGridDBColumn
        DataBinding.FieldName = #38134#34892#21517#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1MC: TcxGridDBColumn
        DataBinding.FieldName = #36134#25143#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 223
      end
      object View1QC: TcxGridDBColumn
        DataBinding.FieldName = #26399#21021
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1IN: TcxGridDBColumn
        DataBinding.FieldName = #25910#20837
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1OUT: TcxGridDBColumn
        DataBinding.FieldName = #25903#20986
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
      object View1YE: TcxGridDBColumn
        DataBinding.FieldName = #20313#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 120
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 320
    Top = 432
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
      'DBO.'#20986#32435#25253#21578#21333#26684#24335#20108)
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
