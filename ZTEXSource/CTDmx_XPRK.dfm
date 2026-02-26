inherited FrmCtdmxXPRK: TFrmCtdmxXPRK
  BorderStyle = bsDialog
  Caption = #29983#20135#35760#24405
  ClientHeight = 527
  ClientWidth = 856
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 862
  ExplicitHeight = 556
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 856
    Height = 33
    Caption = #32483#29255#20837#24211
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object AutoPanel2: TAutoPanel [1]
    Left = 0
    Top = 33
    Width = 856
    Height = 64
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 15
      Top = 15
      Width = 36
      Height = 12
      Caption = #35746#21333#21495
    end
    object Label2: TLabel
      Left = 183
      Top = 15
      Width = 48
      Height = 12
      Caption = #33457#22411#21517#31216
    end
    object Label3: TLabel
      Left = 183
      Top = 39
      Width = 48
      Height = 12
      Caption = #20135#21697#35268#26684
    end
    object BtnAddRow: TSpeedButton
      Left = 553
      Top = 36
      Width = 49
      Height = 22
      Cursor = crHandPoint
      Caption = '+'#22686#34892
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = BtnAddRowClick
    end
    object BtnDelRow: TSpeedButton
      Left = 608
      Top = 36
      Width = 49
      Height = 22
      Cursor = crHandPoint
      Caption = '-'#21024#34892
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = BtnDelRowClick
    end
    object btn1: TSpeedButton
      Left = 479
      Top = 36
      Width = 49
      Height = 22
      Cursor = crHandPoint
      Caption = #36873#25321
      Font.Charset = ANSI_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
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
      ParentFont = False
      OnClick = btn1Click
    end
    object Label4: TLabel
      Left = 479
      Top = 13
      Width = 24
      Height = 12
      Caption = #39068#33394
    end
    object btnRQ: TSpeedButton
      Left = 663
      Top = 36
      Width = 69
      Height = 22
      Cursor = crHandPoint
      Caption = #25913#26085#26399
      Font.Charset = ANSI_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF8482848482848482848482848482848482848482
        84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000000000848284FF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284000000000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000FFFFFFFFFFFF848284FF
        FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
        FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFF000000FFFFFF840000840000840000840000840000840000848284FF
        FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
        FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000848284CED3D684828484
        8284848284848284848284848284848284FFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF848284848284848284848284FF
        FFFF848284848284FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF84000084000084000084000084000084000084
        0000840000840000840000840000840000840000840000FFFFFFFFFFFF840000
        8400008400008400008400008400008400008400008400008400008400008400
        00840000840000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      ParentFont = False
      OnClick = btnRQClick
    end
    object Label5: TLabel
      Left = 15
      Top = 41
      Width = 36
      Height = 12
      Caption = #32483#29255#25968
    end
    object Label6: TLabel
      Left = 679
      Top = 15
      Width = 36
      Height = 12
      Caption = #35746#21333#25968
    end
    object DDHBox: TcxTextEdit
      Left = 56
      Top = 12
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 122
    end
    object HXZWMCBOX: TcxTextEdit
      Left = 237
      Top = 12
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 217
    end
    object CPGGBox: TcxTextEdit
      Left = 237
      Top = 38
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 5
      Width = 217
    end
    object ColorBox: TcxTextEdit
      Left = 509
      Top = 10
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 148
    end
    object XPSBox: TcxTextEdit
      Left = 56
      Top = 38
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 4
      Width = 122
    end
    object ddsBox: TcxTextEdit
      Left = 720
      Top = 10
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 122
    end
  end
  object PnlTool: TAutoPanel [2]
    Left = 0
    Top = 486
    Width = 856
    Height = 41
    AutoChildWidth = False
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 5
    object SaveBtn: TBitBtn
      Left = 383
      Top = 6
      Width = 71
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 473
      Top = 8
      Width = 71
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 3
      OnClick = ExitBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C2104210421042104210421041F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C210421046003EF3BEE37EE37EE37E70221042104
        1F7C1F7C1F7C1F7C1F7C21046003F143F13FF03FEF3BEF3BEF3BEE37ED33E702
        21041F7C1F7C1F7C21046003F347F24760032104210421042104E002EE37EE37
        E70221041F7C1F7C2104F54FF44BC01121041F7C1F7C1F7C1F7C2104C011EF3B
        EE3721041F7C21046003F54F600321041F7C1F7C210421041F7C1F7C2104E002
        EF3BE70221042104F753F65321041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F03FEF3B21042104F857F75721041F7C1F7C2104F17FF17F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F243F13F210421046003F857E00221041F7C1F7C210421041F7C1F7C21044002
        F347600321041F7C2104F857F757E00221041F7C1F7C1F7C1F7C2104C011F44B
        F34721041F7C1F7C21046003F857F757E00221041F7C1F7C21044002F54FF54F
        600321041F7C1F7C1F7C21046003F857F85721041F7C1F7C2104F653F6536003
        21041F7C1F7C1F7C1F7C1F7C21042104F85721041F7C1F7C2104F75721042104
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C210421041F7C1F7C210421041F7C1F7C
        1F7C1F7C1F7C}
    end
    object btnToPrev: TBitBtn
      Left = 29
      Top = 8
      Width = 71
      Height = 25
      Cursor = crHandPoint
      Hint = #20445#23384#24182#20999#25442#33267#19978#19968#20010#35268#26684
      Caption = #12298#12298
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnToPrevClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object btnToNext: TBitBtn
      Left = 106
      Top = 8
      Width = 71
      Height = 25
      Cursor = crHandPoint
      Hint = #20445#23384#24182#20999#25442#33267#19979#19968#20010#35268#26684
      Caption = #12299#12299
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnToNextClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
  end
  object GrpCust: TAutoGrpBox [3]
    Left = 0
    Top = 97
    Width = 856
    Height = 255
    Align = alClient
    Caption = #20154#24037#24405#20837
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 2
      Top = 14
      Width = 852
      Height = 239
      Align = alClient
      TabOrder = 0
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.DataSource = dsDtl
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View1Date: TcxGridDBColumn
          DataBinding.FieldName = #20837#24211#26085#26399
          PropertiesClassName = 'TcxDateEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1TEAM: TcxGridDBColumn
          DataBinding.FieldName = #23567#32452
          PropertiesClassName = 'TcxComboBoxProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #20837#24211#29255#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 85
        end
        object View1CPS: TcxGridDBColumn
          Caption = #27425#21697#25968
          DataBinding.FieldName = #23436#25104#27425#21697#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1CPSPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MAN: TcxGridDBColumn
          DataBinding.FieldName = #32463#21150#20154
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 129
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 70
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  object GrpSMdata: TAutoGrpBox [4]
    Left = 0
    Top = 360
    Width = 856
    Height = 126
    Align = alBottom
    Caption = #25195#30721#25968#25454
    TabOrder = 3
    object cxGrid2: TcxGrid
      Left = 2
      Top = 14
      Width = 852
      Height = 110
      Align = alClient
      TabOrder = 0
      object View2: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.DataSource = dsSM
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View2GX: TcxGridDBColumn
          DataBinding.FieldName = #24037#24207#21517#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View2RQ: TcxGridDBColumn
          DataBinding.FieldName = #29983#20135#26085#26399
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View2SL: TcxGridDBColumn
          DataBinding.FieldName = #25253#24037#25968#37327
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View2RY: TcxGridDBColumn
          DataBinding.FieldName = #29983#20135#20154#21592
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
      end
      object Lv2: TcxGridLevel
        GridView = View2
      end
    end
  end
  object cxSplitter1: TcxSplitter [5]
    Left = 0
    Top = 352
    Width = 856
    Height = 8
    HotZoneClassName = 'TcxSimpleStyle'
    AlignSplitter = salBottom
    Control = GrpSMdata
    ExplicitWidth = 8
  end
  inherited ClassTimer: TTimer
    Left = 88
    Top = 152
  end
  object cdsDtl: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsDtlAfterEdit
    AfterEdit = cdsDtlAfterEdit
    AfterDelete = cdsDtlAfterEdit
    OnNewRecord = cdsDtlNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#29983#20135'_'#32483#29255#25968' WHERE LDuuid='#39#39' ORDER BY '#20837#24211#26085#26399',ID')
    Left = 136
    Top = 192
  end
  object dsDtl: TDataSource
    DataSet = cdsDtl
    Left = 184
    Top = 192
  end
  object OpenTimer: TTimer
    Interval = 200
    OnTimer = OpenTimerTimer
    Left = 40
    Top = 152
  end
  object cdsSM: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsDtlAfterEdit
    AfterEdit = cdsDtlAfterEdit
    AfterDelete = cdsDtlAfterEdit
    OnNewRecord = cdsDtlNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT '#24037#24207#21517#31216','#29983#20135#26085#26399','#25253#24037#25968#37327','#29983#20135#20154#21592'  '
      'FROM '#29983#20135#20256#36882#21333#26126#32454'_'#29983#20135
      'WHERE LDUUID='#39#39
      'AND '#24037#24207#21517#31216'='#39#39' '
      'ORDER BY Edit_Date DESC')
    Left = 128
    Top = 408
  end
  object dsSM: TDataSource
    DataSet = cdsSM
    Left = 176
    Top = 408
  end
end
