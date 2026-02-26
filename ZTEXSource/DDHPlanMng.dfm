inherited FrmDDHPlanMng: TFrmDDHPlanMng
  Caption = #29983#20135#35745#21010#31649#29702
  ClientHeight = 724
  ClientWidth = 1249
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1265
  ExplicitHeight = 763
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1249
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Caption = #32461#20852#32511#23736#23478#32442#26377#38480#20844#21496'6-7'#26376#20221#29983#20135#35745#21010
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
    Width = 1249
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
      Left = 195
      Top = 14
      Width = 48
      Height = 12
      Caption = #32467#26463#26085#26399
    end
    object BtnSee: TSpeedButton
      Left = 648
      Top = 6
      Width = 102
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
      Left = 973
      Top = 6
      Width = 102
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
      Left = 1122
      Top = 6
      Width = 102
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
    object BtnSave: TSpeedButton
      Left = 816
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #20445#23384'(^&S)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnSaveClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 64
      Top = 10
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      Properties.OnValidate = cxDateEdit1PropertiesValidate
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 248
      Top = 10
      Properties.OnCloseUp = cxDateEdit2PropertiesCloseUp
      Properties.OnValidate = cxDateEdit2PropertiesValidate
      TabOrder = 1
      Width = 121
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 83
    Width = 1249
    Height = 641
    Align = alClient
    TabOrder = 2
    ExplicitHeight = 544
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnFocusedItemChanged = View1FocusedItemChanged
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849' 0 '#26465
          Kind = skCount
          FieldName = #20135#21697#21517#31216
          Column = View1CPMC
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 30
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 36
      OptionsView.BandHeaderHeight = 25
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      Bands = <
        item
          Caption = #20449#24687
          Width = 668
        end
        item
          Caption = #29289#26009#40784#22871#26102#38388
        end
        item
          Caption = #22806#37319
        end
        item
          Caption = #35009#21098
        end
        item
          Caption = #32541#32427
        end
        item
          Caption = #21253#35013
        end
        item
          Caption = '-'
        end>
      object View1LY: TcxGridDBBandedColumn
        Caption = #37096#38376
        DataBinding.FieldName = #35746#21333#26469#28304
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 82
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1DDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 78
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1CPMC: TcxGridDBBandedColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 235
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1SL: TcxGridDBBandedColumn
        DataBinding.FieldName = #25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 67
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1XDRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #19979#21333#26085#26399
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 71
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1GCJQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #24037#21378#20132#26399
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 64
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1PSJQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #35780#23457#20132#26399
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 71
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1YWY: TcxGridDBBandedColumn
        Caption = #19994#21153#21592
        DataBinding.FieldName = #19994#21153#21592#21517#31216
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1PBSJ: TcxGridDBBandedColumn
        Caption = #22383#24067
        DataBinding.FieldName = #22383#24067#40784#22871#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1YRSJ: TcxGridDBBandedColumn
        Caption = #21360#26579
        DataBinding.FieldName = #21360#26579#40784#22871#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1FRSJ: TcxGridDBBandedColumn
        Caption = #32541#32427
        DataBinding.FieldName = #32541#32427#40784#22871#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1BZSJ: TcxGridDBBandedColumn
        Caption = #21253#35013
        DataBinding.FieldName = #21253#35013#40784#22871#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1WCSJ: TcxGridDBBandedColumn
        Caption = #23436#25104#26102#38388
        DataBinding.FieldName = #22806#37319#23436#25104#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1CJSXSJ: TcxGridDBBandedColumn
        Caption = #19978#32447#26102#38388
        DataBinding.FieldName = #35009#21098#19978#32447#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1CJWGSJ: TcxGridDBBandedColumn
        Caption = #23436#24037#26102#38388
        DataBinding.FieldName = #35009#21098#23436#24037#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1FRSXSJ: TcxGridDBBandedColumn
        Caption = #19978#32447#26102#38388
        DataBinding.FieldName = #32541#32427#19978#32447#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1FRWGSJ: TcxGridDBBandedColumn
        Caption = #23436#24037#26102#38388
        DataBinding.FieldName = #32541#32427#23436#24037#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1BZSXSJ: TcxGridDBBandedColumn
        Caption = #19978#32447#26102#38388
        DataBinding.FieldName = #21253#35013#19978#32447#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1BZWGSJ: TcxGridDBBandedColumn
        Caption = #23436#24037#26102#38388
        DataBinding.FieldName = #21253#35013#23436#24037#26102#38388
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1MEMO: TcxGridDBBandedColumn
        DataBinding.FieldName = #22791#27880
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 472
    Top = 320
    Width = 345
    Height = 137
    BevelInner = bvLowered
    Caption = #27491#22312#25171#24320#25968#25454#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #26999#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 64
    Top = 216
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterPost = cdsMainAfterPost
    Parameters = <>
    SQL.Strings = (
      
        'SELECT '#35746#21333#26469#28304','#35746#21333#21495','#20135#21697#21517#31216','#25968#37327','#19979#21333#26085#26399','#24037#21378#20132#26399','#19994#21153#21592#21517#31216','#35780#23457#20132#26399','#22383#24067#40784#22871#26102#38388','#21360#26579#40784#22871#26102#38388','#32541#32427#40784#22871#26102 +
        #38388','#21253#35013#40784#22871#26102#38388','#22806#37319#23436#25104#26102#38388','
      '   '#35009#21098#19978#32447#26102#38388','#35009#21098#23436#24037#26102#38388','#32541#32427#19978#32447#26102#38388','#32541#32427#23436#24037#26102#38388','#21253#35013#19978#32447#26102#38388','#21253#35013#23436#24037#26102#38388','#22791#27880
      'FROM '#35746#21333#21495#34920' '
      'WHERE (1=1)'
      '  AND CONVERT(VARCHAR(8),'#24037#21378#20132#26399',120)>='#39'2021-06-01'#39
      '  AND CONVERT(VARCHAR(8),'#24037#21378#20132#26399',120)<='#39'2021-07-31'#39' '
      '  AND '#24037#21378#20132#26399' like '#39'20%'#39
      'ORDER BY '#35746#21333#21495' DESC')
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
    Left = 120
    Top = 264
  end
end
