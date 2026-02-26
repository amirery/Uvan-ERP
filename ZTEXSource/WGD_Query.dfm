inherited FrmWGDQuery: TFrmWGDQuery
  Caption = #23436#24037#25968#25454#32479#35745#26597#35810
  ClientHeight = 625
  ClientWidth = 1113
  OnDestroy = FormDestroy
  ExplicitWidth = 1129
  ExplicitHeight = 663
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTTl: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1113
    Height = 48
    AutoChildPosLeft = False
    AutoChildWidth = False
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    Caption = #23436#24037#25968#25454#32479#35745#26597#35810
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = #23435#20307
    Font.Style = [fsBold]
    ParentFont = False
    PopupMenu = GridSaveMenu
    TabOrder = 0
    object Label2: TLabel
      Left = 3
      Top = 5
      Width = 66
      Height = 12
      Caption = #27719#24635#20851#38190#23383':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Chk1: TCheckBox
      Left = 73
      Top = 8
      Width = 88
      Height = 17
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #23458#25143#20135#21697#32534#21495
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      OnClick = Chk1Click
    end
    object Chk2: TCheckBox
      Left = 167
      Top = 8
      Width = 90
      Height = 17
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #33457#22411#20013#25991#21517#31216
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      State = cbChecked
      TabOrder = 1
      OnClick = Chk1Click
    end
    object Chk5: TCheckBox
      Left = 167
      Top = 26
      Width = 90
      Height = 18
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #20135#21697#35268#26684
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      State = cbChecked
      TabOrder = 4
      OnClick = Chk1Click
    end
    object Chk4: TCheckBox
      Left = 73
      Top = 26
      Width = 88
      Height = 18
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #20135#21697#21517#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 3
      OnClick = Chk1Click
    end
    object Chk3: TCheckBox
      Left = 3
      Top = 26
      Width = 64
      Height = 18
      Cursor = crHandPoint
      Alignment = taLeftJustify
      Caption = #32479#35745#21697#21517
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      State = cbChecked
      TabOrder = 2
      OnClick = Chk1Click
    end
  end
  object PnlHdr: TAutoPanel [1]
    Left = 0
    Top = 48
    Width = 1113
    Height = 33
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 10
      Width = 42
      Height = 12
      Caption = #35746#21333#21495':'
    end
    object SeeBtn: TcxButton
      Left = 513
      Top = 6
      Width = 105
      Height = 23
      Cursor = crHandPoint
      Caption = #26597#35810
      TabOrder = 1
      OnClick = SeeBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000000000000000000010000000100000000E0F0C00C29B
        5C00AD9B9200EAD7A3009F593800745B5000FCFDF900FCFE0400F8F3AD00B832
        1700F9DC6000D8B961009A762E00B07B68003B322400DDB99200666666666666
        666666666666666665566255C55C555659466F6663333FE597D661FCF8A31C59
        7D6664C8A422D497D6666C8A4668634D56666AABF66333F5466666B16888BF84
        25666661833833841C666666D3F3363BC1666666DF8866DAC166666660D550B0
        A466666662C2C2C24E6666666606060606666666666666666666}
    end
    object cxButton2: TcxButton
      Left = 638
      Top = 6
      Width = 105
      Height = 23
      Cursor = crHandPoint
      Caption = #27719#24635
      TabOrder = 2
      OnClick = cxButton2Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000BE0B0B009096
        9600F802ED00C8CDD0005C595B003C393B00ECF4F300BAA9AA00CC2A1E00DC7E
        840078757400E75E5E00E48E9400CF383A00D6DADA00BBB6B700222222222222
        222222222222222222222008888888888802286336633663368220655A355F15
        5E82206FF36FF63FF682286441E44374468220611FE11EF11E82206AAFEAAEFA
        A682206AA7EAA37AAE822861136116E1168220DBBBD9BDBBBD0220F00DC009B0
        0782208000800800080222222222222222222222222222222222}
    end
    object cxButton3: TcxButton
      Left = 763
      Top = 6
      Width = 105
      Height = 23
      Cursor = crHandPoint
      Caption = #25171#21360
      TabOrder = 3
      OnClick = cxButton3Click
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00C89561FDCA9865FFCA9765FFCA9765FFCA9765FFCA9764FFC997
        64FFC99764FFCA9865FFC89461FDFFFFFF00FFFFFF00FFFFFF00636363995D5D
        5DD2585858FFC79561FFF9F7F6FFF9F1ECFFF9F1EBFFF8F0E9FFF7EDE6FFF4EA
        E1FFF2E8DEFFFAF8F6FFC79461FF242424FF232323D12323237A6A6A6AFDA7A7
        A7FFB5B5B5FF818181FFAFACAAFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0
        BDFFC5C0BDFFADAAA8FF2C2C2CFFB5B5B5FF9B9B9BFF232323FF707070FFB5B5
        B5FFB5B5B5FF959595FF818181FF818181FF797979FF6E6E6EFF616161FF5252
        52FF434343FF424242FF6E6E6EFFB5B5B5FFB5B5B5FF252525FF757575FFBBBB
        BBFFBBBBBBFF8D8D8DFFD4D4D4FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9
        B9FFB9B9B9FFD3D3D3FF838383FFBBBBBBFFBBBBBBFF2A2A2AFF7A7A7AFFD7D7
        D7FFD7D7D7FF979797FFD8D8D8FFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
        BFFFBFBFBFFFD7D7D7FF8E8E8EFFD7D7D7FFD7D7D7FF3F3F3FFF7E7E7EFFF9F9
        F9FFF9F9F9FFABABABFFDFDFDFFFCBCBCBFFCBCBCBFFCBCBCBFFCBCBCBFFCBCB
        CBFFCBCBCBFFDFDFDFFFA3A3A3FFF9F9F9FFF9F9F9FF616161FF818181F9FCFC
        FCFFFCFCFCFFCBCBCBFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
        F2FFF2F2F2FFF2F2F2FFC6C6C6FFFCFCFCFFFCFCFCFF707070FE818181D2D2D2
        D2FFE8E8E8FF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D
        7DFF7D7D7DFF7D7D7DFF7D7D7DFFE8E8E8FFC4C4C4FF565656DC818181459A9A
        9AFFCCCCCCFFC78B4EFFF9F4EDFFFEE8D8FFFEE8D7FFFDE5D3FFFCE4D1FFFAE0
        C7FFF9DDC3FFFAF4EDFFC7854AFFC3C3C3FF747474FF47474745FFFFFF008181
        8163818181F3C5894CFFF9F4EFFFFEE7D7FFFDE7D5FFFCE6D2FFFBE1CCFFF8DC
        C2FFF6DABDFFFAF4EFFFC48348FF595959F353535363FFFFFF00FFFFFF00FFFF
        FF0081818109C5894BF9F9F4F0FFFCE6D3FFFDE7D3FFFBE3CDFFFAE0C8FFF5D6
        BBFFF3D4B5FFF8F4F0FFC38246F960606009FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894BF7F9F5F1FFFCE3CFFFFCE4CFFFFAE1CAFFF9DDC4FFF4E9
        DFFFF7F2ECFFF5EFE9FFC27E45FBFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894CF6F9F5F1FFFCE3CDFFFBE3CDFFF9E0C8FFF8DCC2FFFDFB
        F8FFFCE6CDFFE2B684FFBF7942A6FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C48649FAF7F2ECFFF8F4EEFFF8F3EDFFF8F3EDFFF8F2ECFFF2E6
        D7FFE2B27DFFDA9163F6B46B3E07FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C17D4460C88B4DBBC88C4FFEC88C4FFFC88D4FF7C98C4FF7C589
        4CFEC4763B94FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
    object cxButton4: TcxButton
      Left = 888
      Top = 6
      Width = 105
      Height = 23
      Cursor = crHandPoint
      Caption = #36864#20986
      TabOrder = 4
      OnClick = cxButton4Click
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
    object DDHBox: TcxLookupComboBox
      Left = 64
      Top = 6
      Properties.DropDownAutoSize = True
      Properties.KeyFieldNames = #35746#21333#21495
      Properties.ListColumns = <
        item
          Width = 70
          FieldName = #35746#21333#21495
        end
        item
          Width = 80
          FieldName = #23458#25143#35746#21333#21495
        end
        item
          Width = 80
          FieldName = #23458#25143#31616#31216
        end
        item
          Width = 100
          FieldName = #20135#21697#21517#31216
        end
        item
          Width = 90
          FieldName = #25968#37327
        end>
      Properties.ListSource = dsDDH
      Properties.OnCloseUp = DDHBoxPropertiesCloseUp
      TabOrder = 0
      Width = 161
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 81
    Width = 1113
    Height = 544
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skSum
          FieldName = #23436#24037#25968#37327
          DisplayText = #23436#24037#25968#37327
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = #37329#39069
        end>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsBehavior.PullFocusing = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object View1sKey: TcxGridDBColumn
        DataBinding.FieldName = #20851#38190#23383
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 300
      end
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1KHCPBH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1TJPM: TcxGridDBColumn
        DataBinding.FieldName = #32479#35745#21697#21517
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1CPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1HXZWMC: TcxGridDBColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1CPGG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1DDSL: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1CJS: TcxGridDBColumn
        DataBinding.FieldName = #35009#21098#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1FRS: TcxGridDBColumn
        DataBinding.FieldName = #32541#32427#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1JYS: TcxGridDBColumn
        DataBinding.FieldName = #26816#39564#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1JYCPS: TcxGridDBColumn
        DataBinding.FieldName = #26816#39564#27425#21697#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1KKS: TcxGridDBColumn
        DataBinding.FieldName = #25335#25187#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1KKCPS: TcxGridDBColumn
        DataBinding.FieldName = #25335#25187#27425#21697#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1BZS: TcxGridDBColumn
        DataBinding.FieldName = #21253#35013#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1DXS: TcxGridDBColumn
        DataBinding.FieldName = #25171#31665#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1KCS: TcxGridDBColumn
        DataBinding.FieldName = #24211#23384#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1MEMO: TcxGridDBColumn
        DataBinding.FieldName = #22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1BIEZHI: TcxGridDBColumn
        DataBinding.FieldName = #26631#24535
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 70
      end
      object View1sKey2: TcxGridDBColumn
        DataBinding.FieldName = #20851#38190#23383'2'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select top 0 * From '#23436#24037#24037#24207#27719#24635#34920)
    Left = 216
    Top = 240
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 264
    Top = 240
  end
  object OpenTimer1: TTimer
    Interval = 200
    OnTimer = OpenTimer1Timer
    Left = 136
    Top = 176
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 296
    Top = 120
  end
  object GridSaveMenu: TPopupMenu
    Left = 184
    Top = 112
    object SaveGridStyleMnu: TMenuItem
      Caption = #20445#23384#34920#26684#26684#24335'(&S)'
      OnClick = SaveGridStyleMnuClick
    end
    object LoadGridStyleMnu: TMenuItem
      Caption = #24674#22797#34920#26684#26684#24335'(&R)'
      OnClick = LoadGridStyleMnuClick
    end
    object GridSplitN1: TMenuItem
      Caption = '-'
    end
    object ReCreateStyleMnu: TMenuItem
      Caption = #37325#24314#34920#26684#26684#24335'(&C)'
      OnClick = ReCreateStyleMnuClick
    end
    object ClearGridStyleMnu: TMenuItem
      Caption = #28165#38500#34920#26684#26684#24335'(&L)'
      OnClick = ClearGridStyleMnuClick
    end
  end
  object cdsDDH: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#35746#21333#21495','#23458#25143#35746#21333#21495','#23458#25143#31616#31216','#20135#21697#21517#31216','#25968#37327' From '#35746#21333#21495#34920' '
      'Order By '#35746#21333#21495' ')
    Left = 88
    Top = 280
  end
  object dsDDH: TDataSource
    DataSet = cdsDDH
    Left = 136
    Top = 280
  end
end
