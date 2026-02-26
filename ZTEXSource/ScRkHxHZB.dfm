inherited FrmScRkHxHZB: TFrmScRkHxHZB
  Caption = #35746#21333#29983#20135#20837#24211#27719#24635#34920
  ClientHeight = 612
  ClientWidth = 1208
  ExplicitWidth = 1224
  ExplicitHeight = 651
  PixelsPerInch = 96
  TextHeight = 12
  object TopPnl: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1208
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitWidth = 1147
    object lbl1: TLabel
      Left = 92
      Top = 11
      Width = 66
      Height = 12
      Caption = #19979#21333#26085#26399#36215':'
    end
    object lbl2: TLabel
      Left = 92
      Top = 35
      Width = 66
      Height = 12
      Caption = #19979#21333#26085#26399#27490':'
    end
    object lbl3: TLabel
      Left = 280
      Top = 11
      Width = 54
      Height = 12
      Caption = #35746' '#21333' '#21495':'
    end
    object lbl4: TLabel
      Left = 280
      Top = 35
      Width = 54
      Height = 12
      Caption = #20135#21697#26465#30721':'
    end
    object lbl5: TLabel
      Left = 458
      Top = 35
      Width = 54
      Height = 12
      Caption = #36135#21697#32534#30721':'
    end
    object lbl6: TLabel
      Left = 636
      Top = 11
      Width = 54
      Height = 12
      Caption = #36135#21697#21517#31216':'
    end
    object lbl7: TLabel
      Left = 636
      Top = 35
      Width = 54
      Height = 12
      Caption = #36135#21697#39068#33394':'
    end
    object lbl8: TLabel
      Left = 814
      Top = 35
      Width = 54
      Height = 12
      Caption = #36135#21697#23610#23544':'
    end
    object lbl9: TLabel
      Left = 992
      Top = 16
      Width = 24
      Height = 24
      Cursor = crHandPoint
      Caption = #28165#38500#13#10#26465#20214
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = lbl9Click
    end
    object RBGrp1: TcxRadioGroup
      Left = 2
      Top = 2
      Align = alLeft
      Caption = #27719#24635#31867#22411
      Properties.DefaultCaption = #22788#29702#20013
      Properties.Items = <
        item
          Caption = #20135#21697#26465#30721
        end
        item
          Caption = #29983#20135'ID'
        end>
      ItemIndex = 0
      TabOrder = 0
      OnClick = RBGrp1Click
      Height = 53
      Width = 87
    end
    object cxDateEdit1: TcxDateEdit
      Left = 156
      Top = 7
      TabOrder = 4
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 156
      Top = 32
      TabOrder = 7
      Width = 121
    end
    object BoxDDH: TcxButtonEdit
      Left = 333
      Top = 7
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxDDHPropertiesButtonClick
      TabOrder = 5
      Width = 299
    end
    object BoxTM: TcxTextEdit
      Left = 333
      Top = 32
      TabOrder = 8
      Width = 121
    end
    object BoxBM: TcxTextEdit
      Left = 511
      Top = 32
      TabOrder = 9
      Width = 121
    end
    object BoxMC: TcxTextEdit
      Left = 689
      Top = 7
      TabOrder = 6
      Width = 299
    end
    object BoxYS: TcxTextEdit
      Left = 689
      Top = 32
      TabOrder = 10
      Width = 121
    end
    object BoxCC: TcxTextEdit
      Left = 867
      Top = 32
      TabOrder = 11
      Width = 121
    end
    object btnSee: TBitBtn
      Left = 1024
      Top = 7
      Width = 54
      Height = 44
      Cursor = crHandPoint
      Caption = #21047#26032
      TabOrder = 1
      OnClick = btnSeeClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000241CED241CED
        241CED241CED241CED241CED241CED241CED241CED241CED241CED241CED241C
        ED241CED241CED241CED241CED241CED241CED241CEDEDEAE770584070504060
        483070504070504070504070504070504087625A977D70241CED241CED241CED
        241CEDE4E0DB805840C07870705040604030B06860B06870C07070C07070C078
        80C08080C08080A07060241CED241CEDE4E0DB805840C07870E0D8D0A0786090
        7860A08070D0B8B0D0D0C0E0D8D0F0E0E0E0E0E0C07880B06860241CEDDBD5CF
        805840C07870D098A0E0D8D0A07860E0D0C0E0D0C0A07860B09080E0D0D0F0E0
        E0F0E0E0C08080B07070241CED805840B07070D09890F0E8F0E0D8D0A07860E0
        C8C0F0E0E0F0E8E0D0C0B0A07860E0D8D0F0E8E0D08890C07870241CEDAC8181
        C07880F0F8F0F0E8F0E0D8D0A08060E0C8C0F0E0E0F0F8F0F0E8F0F0F8F09078
        60F0E8F0D09090C07880241CEDB58078C07880F0F8F0F0E8F0E0D8D0B08070E0
        C8C0F0E0E0F0F8F0F0E8F0F0F8F0907860F0E8E0D09090D08880241CEDC08880
        C08080F0F8F0F0E8F0E0D8D0B08870E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0A078
        60F0E8E0D098A0D08890241CEDC08880C08080F0F8F0F0E8F0E0D8D0C09880E0
        C8C0F0E0E0F0F8F0F0E8F0F0F8F0A08060F0E8E0D098A0D09090241CEDD09090
        C08080F0F8F0F0E8F0E0D8D0D09880E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0B080
        70F0E0E0D098A0D098A0241CEDD09890C08880F0F8F0F0E8F0E0D0C0E0B8B0E0
        C8B0F0E0E0F0F8F0F0E8F0F0F8F0C08870E098A0E0A8B0FEFBFB241CEDD0A0A0
        C08880F0F8F0F0E8E0E0C0B0241CEDECD2CDD0B0A0D0A090F0F0F0F0F8F0C090
        70241CED241CED241CED241CEDE0B0B0D09080F0F8F0F0E8E0E2B597241CED24
        1CED241CEDEDD7C9C0B0A0D0A090D0A890241CED241CED241CED241CED241CED
        D0A090F0F8F0E4BA9DF3E9E3241CED241CED241CED241CED241CED241CED241C
        ED241CED241CED241CED241CED241CED241CEDE0B090FAF0EB241CED241CED24
        1CED241CED241CED241CED241CED241CED241CED241CED241CED}
    end
    object btnExport: TBitBtn
      Left = 1086
      Top = 7
      Width = 54
      Height = 44
      Cursor = crHandPoint
      Caption = #23548#20986
      TabOrder = 2
      OnClick = btnExportClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000719FD708719F
        D76E719FD7B36999D1DD5C90C8F44E86BEFD3F7BB3FF2F70A8FF21669EFD145D
        95F4007C25FE037B1EFF096070810C578F08FFFFFF00FFFFFF00719FD7C487B7
        E0FF95C6E6FF9BCDE9FF9CCDE9FF99C7E7FF95C1E4FF8EB8E0FF89B0DDFF81A7
        D7FF058431FF43A15FFF077B2EFF0A5E78CDFFFFFF00FFFFFF00719FD7C498B9
        D4FFC5C7C4FFECD8C7FFF6EBE3FFFAF5F1FF229752FF1C9149FF168F43FF108B
        3BFF3A9F5EFF80C196FF46A362FF017A27F90079192AFFFFFF00D3BBA72AE6C3
        A5FFEFD6C0FFFBF2EAFFFEFCFAFFFFFEFDFF299B5BFF90CAA9FF8DC8A5FF8AC6
        A1FF88C59EFF6AB685FF82C297FF48A566FF007D21EA00791B30FFFFFF00E7C2
        A0B9EDD3BBFFFAF0E5FFFDF9F5FFFEFCFAFF319F63FF94CDADFF6FBA8EFF6BB8
        89FF66B685FF61B380FF67B582FF83C298FF3CA05CFF007F25FCFFFFFF00FFFF
        FF00E8C3A3B0E9C8ACFEF7EADEFFFEFAF7FF37A36BFF96CEB0FF94CDADFF91CB
        AAFF90CBA8FF74BC90FF8AC7A1FF46A568FF078735FD01832D0FFFFFFF00FFFF
        FF00FFFFFF00E9C5A63AEACBB0E1F3E2D2FF3DA56FFF39A46EFF34A168FF309D
        61FF55AF7CFF91CBAAFF4FAB74FF178F45FD118B3D0CFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00E9C6A8C7F4E3D0FFF3DFCDFFDEB492C3FFFF
        FF00319F63F55AB381FF289857FF1F954F09FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00EAC6A6C3F4E1CEFFF3DFCCFFE1B895C2FFFF
        FF0037A36BF5319F65FF2D9D5F09FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00F1CFB038F0CFB1DDF3DDC9FFFAEEE2FFF9EBDEFFEDD0B6FFE1B9
        96DBDEB59238FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00F6D6B9AFF5D6B9FEF9ECE0FFFDF8F4FFFBF0E6FFF8E7D7FFF9EBDEFFF2DA
        C5FFE2B997FEDFB593AEFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FADB
        BEB8F9E3CDFFFBF3ECFFFEFAF7FFFEFBF8FFFCF5EDFFF7E6D5FFF6E1CCFFF9EC
        DFFFF9EBDDFFEBCEB4FFDFB694B8FFFFFF00FFFFFF00FFFFFF00E1D2C52AC0C5
        CDFF9AB7DCFF7DA6D5FF6395CAFF4F87BEFF3F7BB3FF2F70A8FF23679FFF1E63
        98FF2C6B9AFF5383A7FF88949AFFB7A5942AFFFFFF00FFFFFF007AA3D6D187B7
        E0FF95C6E6FF9BCDE9FF9CCDE9FF99C7E7FF95C1E4FF8EB8E0FF89B0DDFF81A7
        D7FF739BCFFF5D8CC2FF3E78AEFF195D90D1FFFFFF00FFFFFF00719FD7C487B7
        E0FF95C6E6FF9DCFEAFFA1D3ECFFA0D1EBFF9BCAE8FF96C2E5FF8FBAE2FF87B1
        DDFF79A3D4FF6190C4FF3E78AEFF0C578FC4FFFFFF00FFFFFF00719FD708719F
        D76E719FD7B3719FD7DD719FD7F4719FD7FD6999D1FF5C90C8FF4E86BEFD3F7B
        B3F42F70A8DD21669EB3145D956E0C578F08FFFFFF00FFFFFF00}
    end
    object btnExit: TBitBtn
      Left = 1148
      Top = 7
      Width = 54
      Height = 44
      Cursor = crHandPoint
      Caption = #36864#20986
      TabOrder = 3
      OnClick = btnExitClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 57
    Width = 1208
    Height = 555
    Align = alClient
    TabOrder = 1
    ExplicitLeft = -82
    ExplicitTop = -29
    ExplicitWidth = 1271
    ExplicitHeight = 717
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
          FieldName = #35746#21333#21495
          Column = View1DDH
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #35745#21010#25968
          Column = View1JHS
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #25104#21697#20837#24211#25968#37327
          Column = View1RKSL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #26410#23436#25104#25968
          Column = View1WCCS
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #35009#21098#25968
          Column = View1CJS
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandMoving = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsSelection.CellMultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 36
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnSizeChanged
      Bands = <
        item
          Caption = #22522#30784
        end
        item
          Caption = #35814#24773
        end>
      object View1XDRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #19979#21333#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1DDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1TM: TcxGridDBBandedColumn
        DataBinding.FieldName = #20135#21697#26465#30721
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1BM: TcxGridDBBandedColumn
        DataBinding.FieldName = #36135#21697#32534#30721
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1MC: TcxGridDBBandedColumn
        DataBinding.FieldName = #36135#21697#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1CC: TcxGridDBBandedColumn
        DataBinding.FieldName = #23610#23544
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1YS: TcxGridDBBandedColumn
        DataBinding.FieldName = #39068#33394
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1DW: TcxGridDBBandedColumn
        DataBinding.FieldName = #21333#20301
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1JHS: TcxGridDBBandedColumn
        DataBinding.FieldName = #35745#21010#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1RKSL: TcxGridDBBandedColumn
        DataBinding.FieldName = #25104#21697#20837#24211#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1WCCS: TcxGridDBBandedColumn
        DataBinding.FieldName = #26410#23436#25104#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1CJS: TcxGridDBBandedColumn
        DataBinding.FieldName = #35009#21098#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1ID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object msgPnl: TAutoPanel [2]
    Left = 344
    Top = 320
    Width = 305
    Height = 105
    BevelInner = bvLowered
    Color = clLime
    TabOrder = 2
    Visible = False
    object lblMsg: TLabel
      Left = 8
      Top = 24
      Width = 260
      Height = 20
      Caption = #27491#22312#26597#35810#25968#25454#65292#35831#31245#20505#12290#12290#12290
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object pbPBAR: TProgressBar
      Left = 8
      Top = 72
      Width = 289
      Height = 17
      Position = 30
      TabOrder = 0
    end
  end
  inherited ClassTimer: TTimer
    Left = 612
    Top = 330
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT A.'#19979#21333#26085#26399',A.'#35746#21333#21495',A.'#23458#25143#20135#21697#32534#21495' as '#36135#21697#32534#30721',A.'#20135#21697#21517#31216' as '#36135#21697#21517#31216',A.'#20135#21697#35268#26684' as '#23610#23544 +
        ',A.'#39068#33394',A.'#25968#37327#21333#20301' as '#21333#20301',A.'#25968#37327' as '#35745#21010#25968',A.'#20135#21697#26465#30721','
      
        '       A.'#20837#24211#25968#37327' as '#25104#21697#20837#24211#25968#37327',ISNULL(A.'#25968#37327',0)-ISNULL(A.'#20837#24211#25968#37327',0) as '#26410#23436#25104#25968',' +
        'A.'#35009#21098#25968',A.ID'
      'FROM '#29983#20135#20256#36882#21333#26126#32454'View A'
      'WHERE (1=2)'
      'ORDER BY A.'#19979#21333#26085#26399',A.'#35746#21333#21495',A.'#20135#21697#26465#30721)
    Left = 548
    Top = 330
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 580
    Top = 330
  end
end
