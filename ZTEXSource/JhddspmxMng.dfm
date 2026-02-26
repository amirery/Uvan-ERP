inherited FrmJhddspmxMng: TFrmJhddspmxMng
  Caption = #25315#36135#35746#21333#21830#21697#26126#32454#31649#29702
  ClientHeight = 770
  ClientWidth = 1271
  ExplicitWidth = 1287
  ExplicitHeight = 809
  PixelsPerInch = 96
  TextHeight = 12
  object pnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1271
    Height = 53
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 19
      Width = 24
      Height = 12
      Caption = #26085#26399
    end
    object Label2: TLabel
      Left = 162
      Top = 20
      Width = 12
      Height = 12
      Caption = #33267
    end
    object Label3: TLabel
      Left = 304
      Top = 19
      Width = 24
      Height = 12
      Caption = #29366#24577
    end
    object cxDateEdit1: TcxDateEdit
      Left = 36
      Top = 16
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      TabOrder = 6
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 179
      Top = 16
      Properties.OnCloseUp = cxDateEdit2PropertiesCloseUp
      TabOrder = 7
      Width = 121
    end
    object RBGrp1: TcxRadioGroup
      Left = 336
      Top = -1
      Properties.Columns = 3
      Properties.DefaultCaption = #22788#29702#20013
      Properties.Items = <
        item
          Caption = #22788#29702#20013
        end
        item
          Caption = #24050#23436#25104
        end
        item
          Caption = #20840#37096
        end>
      ItemIndex = 0
      TabOrder = 0
      OnClick = RBGrp1Click
      Height = 45
      Width = 193
    end
    object BtnSee: TBitBtn
      Left = 560
      Top = 7
      Width = 105
      Height = 39
      Cursor = crHandPoint
      Caption = #21047#26032
      TabOrder = 1
      OnClick = BtnSeeClick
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
    object BtnInPort: TBitBtn
      Left = 700
      Top = 8
      Width = 105
      Height = 39
      Cursor = crHandPoint
      Caption = 'Excel'#23548#20837
      TabOrder = 2
      OnClick = BtnInPortClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
    end
    object BtnPrint: TBitBtn
      Left = 840
      Top = 7
      Width = 105
      Height = 39
      Cursor = crHandPoint
      Caption = #25171#21360
      TabOrder = 3
      OnClick = BtnPrintClick
      Glyph.Data = {
        E6000000424DE6000000000000007600000028000000100000000E0000000100
        0400000000007000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333330000000000003330777777777777033088888888899703308888888888
        870333000000000000333330FCCCCCCF03333330FFFFFFFF03333330FCCCCCCF
        03333330FFFFFFFF03333330FCCCCCCF03333330FFFFFFFF0333333000000000
        03333333333333333333}
    end
    object BtnExport: TBitBtn
      Left = 980
      Top = 7
      Width = 105
      Height = 39
      Cursor = crHandPoint
      Caption = #23548#20986
      TabOrder = 4
      OnClick = BtnExportClick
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
    object BtnExit: TBitBtn
      Left = 1120
      Top = 7
      Width = 105
      Height = 39
      Cursor = crHandPoint
      Caption = #36864#20986
      TabOrder = 5
      OnClick = BtnExitClick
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
    Top = 53
    Width = 1271
    Height = 717
    Align = alClient
    PopupMenu = PopupMenu1
    TabOrder = 1
    object View1: TcxGridDBBandedTableView
      PopupMenu = PopupMenu1
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = View1CellDblClick
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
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
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      Bands = <
        item
          Caption = #22522#30784
        end
        item
          Caption = #35814#24773
        end>
      object View1DBBandedColumn2: TcxGridDBBandedColumn
        DataBinding.FieldName = #26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1DBBandedColumn3: TcxGridDBBandedColumn
        DataBinding.FieldName = #25315#36135#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1DBBandedColumn4: TcxGridDBBandedColumn
        DataBinding.FieldName = #21830#23478#22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1DBBandedColumn5: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1DBBandedColumn6: TcxGridDBBandedColumn
        DataBinding.FieldName = #21830#24215#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1DBBandedColumn7: TcxGridDBBandedColumn
        DataBinding.FieldName = #29992#25143#26165#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1DBBandedColumn8: TcxGridDBBandedColumn
        DataBinding.FieldName = #25910#36135#20154
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1DBBandedColumn9: TcxGridDBBandedColumn
        DataBinding.FieldName = #25163#26426#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1DBBandedColumn10: TcxGridDBBandedColumn
        DataBinding.FieldName = #30005#35805
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1Email: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Email'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1DBBandedColumn11: TcxGridDBBandedColumn
        DataBinding.FieldName = #20132#26131#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1DBBandedColumn12: TcxGridDBBandedColumn
        DataBinding.FieldName = #25903#20184#26041#24335
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1DBBandedColumn13: TcxGridDBBandedColumn
        DataBinding.FieldName = #24555#36882#26041#24335
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1DBBandedColumn14: TcxGridDBBandedColumn
        DataBinding.FieldName = #36816#36153
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object View1DBBandedColumn15: TcxGridDBBandedColumn
        DataBinding.FieldName = #37038#32534
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object View1DBBandedColumn16: TcxGridDBBandedColumn
        DataBinding.FieldName = #20854#20182#25240#25187
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object View1DBBandedColumn17: TcxGridDBBandedColumn
        DataBinding.FieldName = #21830#21697#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object View1DBBandedColumn18: TcxGridDBBandedColumn
        DataBinding.FieldName = #21830#21697#26465#24418#30721
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object View1DBBandedColumn19: TcxGridDBBandedColumn
        DataBinding.FieldName = #36135#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object View1DBBandedColumn20: TcxGridDBBandedColumn
        DataBinding.FieldName = #39068#33394#20195#30721
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object View1Column1: TcxGridDBBandedColumn
        DataBinding.FieldName = #39068#33394#21517#31216
        FooterAlignmentHorz = taRightJustify
        GroupSummaryAlignment = taRightJustify
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object View1DBBandedColumn21: TcxGridDBBandedColumn
        DataBinding.FieldName = #23610#30721#20195#30721
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object View1DBBandedColumn22: TcxGridDBBandedColumn
        DataBinding.FieldName = #23610#30721#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object View1DBBandedColumn23: TcxGridDBBandedColumn
        DataBinding.FieldName = #21333#20215
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object View1DBBandedColumn24: TcxGridDBBandedColumn
        DataBinding.FieldName = #26631#20934#20215
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object View1DBBandedColumn25: TcxGridDBBandedColumn
        DataBinding.FieldName = #22343#25674#37329#39069
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 20
        Position.RowIndex = 0
      end
      object View1DBBandedColumn26: TcxGridDBBandedColumn
        DataBinding.FieldName = #25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
      object View1DBBandedColumn27: TcxGridDBBandedColumn
        DataBinding.FieldName = #23458#25143#30041#35328
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 22
        Position.RowIndex = 0
      end
      object View1DBBandedColumn28: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 23
        Position.RowIndex = 0
      end
      object View1DBBandedColumn29: TcxGridDBBandedColumn
        DataBinding.FieldName = #22270#26696
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 24
        Position.RowIndex = 0
      end
      object View1DBBandedColumn30: TcxGridDBBandedColumn
        DataBinding.FieldName = #23610#23544
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 25
        Position.RowIndex = 0
      end
      object View1DBBandedColumn31: TcxGridDBBandedColumn
        DataBinding.FieldName = #24037#33402
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 26
        Position.RowIndex = 0
      end
      object View1DBBandedColumn32: TcxGridDBBandedColumn
        DataBinding.FieldName = #29289#27969#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 27
        Position.RowIndex = 0
      end
      object View1DBBandedColumn33: TcxGridDBBandedColumn
        DataBinding.FieldName = #36135#26550
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 28
        Position.RowIndex = 0
      end
      object View1ID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 29
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [2]
    Left = 404
    Top = 272
    Width = 401
    Height = 153
    BevelInner = bvLowered
    Caption = #27491#22312#23548#20837#25968#25454#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -19
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 65512
    Top = 768
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#25315#36135#35746#21333#21830#21697#26126#32454
      'WHERE ID=0'
      'ORDER BY '#25209#27425#21495' DESC,'#24207#21495' ASC')
    Left = 416
    Top = 368
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 456
    Top = 368
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 200
    Top = 288
  end
  object OpenDlg1: TOpenDialog
    DefaultExt = '.xlsx'
    Filter = 'Excel'#25991#20214'(*.xlsx)|*.xlsx;*.xls|'#25152#26377#25991#20214'(*.*)|*.*'
    Left = 192
    Top = 208
  end
  object PopupMenu1: TPopupMenu
    Left = 616
    Top = 160
    object MnuOK: TMenuItem
      Caption = #35774#32622#20026#12304#24050#23436#25104#12305'(&E)'
      ShortCut = 16453
      OnClick = MnuOKClick
    end
    object MnuNo: TMenuItem
      Caption = #35774#32622#20026#12304#22788#29702#20013#12305'(&R)'
      ShortCut = 16466
      OnClick = MnuNoClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object MnuDel: TMenuItem
      Caption = #21024#38500#36873#25321#30340#25968#25454#34892'(&D)'
      ShortCut = 16430
      OnClick = MnuDelClick
    end
  end
end
