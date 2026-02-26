inherited FrmMLJDB: TFrmMLJDB
  Caption = #38754#26009#36827#24230#34920
  ClientHeight = 489
  ClientWidth = 963
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 979
  ExplicitHeight = 527
  PixelsPerInch = 96
  TextHeight = 12
  object pnl1: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 963
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Caption = #38754#26009#36827#24230#34920
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object btnAddRow: TSpeedButton
      Left = 664
      Top = 13
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Caption = #28155#21152#34892
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000121012009F95
        940051520400C4C3C300B9090900B7B6B600282724004B4E5200D3D4D400D05C
        5C00FCFEAC006C6A720037373C00DC423C00F6FAF900BC232400355155533333
        3333500000C85353535310EEE5683333333350333BC853535353500660785335
        353510EEE368333888885011176E111BBBBB576C6C13417672703888885F4D65
        AAA05888885F4D6C27205766C6B8F95BB7BB10111B6E1188888850EEE3683853
        5335506060C85533353351111153333533333383883335333353}
      ParentFont = False
      OnClick = btnAddRowClick
    end
    object btnDelRow: TSpeedButton
      Left = 764
      Top = 13
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Caption = #21024#38500#34892
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777711177
        77777011117B9B17777700393911B9B177777193939393931777771939093939
        3177719093009393917771303930093931777190939393939177771939193939
        3177771393919393917771B939393939B9171B939311119B9B17193911777719
        B9B1139177777771139171177777777771117777777777777777}
      ParentFont = False
      OnClick = btnDelRowClick
    end
    object btnSave: TSpeedButton
      Left = 864
      Top = 13
      Width = 73
      Height = 22
      Cursor = crHandPoint
      Caption = #20445#23384
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
      ParentFont = False
      OnClick = btnSaveClick
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 963
    Height = 448
    Align = alClient
    TabOrder = 1
    object BView1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OnLeftPosChanged = BView1LeftPosChanged
      Bands = <
        item
          Caption = '-'
          FixedKind = fkLeft
        end
        item
          Caption = #36827#24230#20449#24687
        end>
      object clmnRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #26085#26399
        PropertiesClassName = 'TcxDateEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object clmnGX: TcxGridDBBandedColumn
        DataBinding.FieldName = #24037#24207
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object clmnDDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = clmnDDHPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object clmnCPMC: TcxGridDBBandedColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = clmnCPMCPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object clmnColor: TcxGridDBBandedColumn
        DataBinding.FieldName = #39068#33394
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object clmnCPGG: TcxGridDBBandedColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object clmnMF: TcxGridDBBandedColumn
        DataBinding.FieldName = #38376#24133
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object clmnKZ: TcxGridDBBandedColumn
        DataBinding.FieldName = #20811#37325
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object clmnCM: TcxGridDBBandedColumn
        DataBinding.FieldName = #23610#30721
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object clmnSOULIU: TcxGridDBBandedColumn
        DataBinding.FieldName = #32553#29575
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object clmnJHYL: TcxGridDBBandedColumn
        DataBinding.FieldName = #35745#21010#29992#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object clmnJXZSL: TcxGridDBBandedColumn
        DataBinding.FieldName = #36827#34892#20013#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object clmnYWCRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #39044#23436#25104#26085#26399
        PropertiesClassName = 'TcxDateEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object clmnJCS: TcxGridDBBandedColumn
        DataBinding.FieldName = #36827#20179#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object clmnMEMO: TcxGridDBBandedColumn
        DataBinding.FieldName = #22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object clmnYWY: TcxGridDBBandedColumn
        DataBinding.FieldName = #19994#21153#21592
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object clmnGDY: TcxGridDBBandedColumn
        DataBinding.FieldName = #36319#21333#21592
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object clmnGXR: TcxGridDBBandedColumn
        DataBinding.FieldName = #26356#26032#20154
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Options.Editing = False
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object clmnGXSJ: TcxGridDBBandedColumn
        DataBinding.FieldName = #26356#26032#26102#38388
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Options.Editing = False
        VisibleForCustomization = False
        Width = 103
        Position.BandIndex = 1
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object clmnWC: TcxGridDBBandedColumn
        DataBinding.FieldName = #23436#25104
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Options.Editing = False
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = BView1
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    BeforePost = cdsMainBeforePost
    AfterPost = cdsMainAfterPost
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#38754#26009#36827#24230#34920' ORDER BY '#26356#26032#26102#38388' DESC,'#24207#21495' DESC,ID DESC'
      ' ')
    Left = 192
    Top = 208
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 192
    Top = 248
  end
  object tmrOpen: TTimer
    Interval = 300
    OnTimer = tmrOpenTimer
    Left = 80
    Top = 88
  end
end
