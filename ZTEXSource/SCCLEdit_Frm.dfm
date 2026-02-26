inherited FrmSCCLEdit: TFrmSCCLEdit
  ActiveControl = cxGrid1
  Caption = #26376#20135#37327#22635#25253
  ClientHeight = 494
  ClientWidth = 1323
  OnCloseQuery = FormCloseQuery
  OnDestroy = FormDestroy
  ExplicitWidth = 1339
  ExplicitHeight = 533
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1323
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 496
      Top = 7
      Width = 126
      Height = 28
      Caption = #26376#24230#20135#37327#22635#25253
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = #24494#36719#38597#40657
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BtnAddRow: TSpeedButton
      Left = 16
      Top = 10
      Width = 65
      Height = 22
      Cursor = crHandPoint
      Caption = '+'#22686#21152#34892
      Enabled = False
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      OnClick = BtnAddRowClick
    end
    object BtnDelRow: TSpeedButton
      Left = 96
      Top = 10
      Width = 65
      Height = 22
      Cursor = crHandPoint
      Caption = '-'#21024#38500#34892
      Enabled = False
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      OnClick = BtnDelRowClick
    end
    object BtnSave: TSpeedButton
      Left = 188
      Top = 10
      Width = 65
      Height = 22
      Cursor = crHandPoint
      Caption = #20445#23384
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777770000000000007770330770000330777033077000033077703307700003
        30777033000000033077703333333333307770330000000330777030FFFFFFF0
        30777030FCCCCFF030777030FFCCCFF030777037FCCCCFF000777077CCCFCFF0
        8077777CCC777700007777CCC77777777777777C777777777777}
      ParentFont = False
      OnClick = BtnSaveClick
    end
    object Label4: TLabel
      Left = 925
      Top = 15
      Width = 54
      Height = 12
      Caption = #25253#24037#21333#21495':'
    end
    object cxDBLabel1: TcxDBLabel
      Left = 985
      Top = 13
      DataBinding.DataField = #25253#24037#21333#21495
      DataBinding.DataSource = dsMain
      Height = 15
      Width = 121
    end
  end
  object AutoPanel1: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1323
    Height = 40
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 12
      Width = 54
      Height = 12
      Caption = #26085'    '#26399':'
    end
    object Label3: TLabel
      Left = 188
      Top = 12
      Width = 54
      Height = 12
      Caption = #29983#20135#37096#38376':'
    end
    object Label5: TLabel
      Left = 380
      Top = 13
      Width = 54
      Height = 12
      Caption = #25351#23450#20154#21592':'
    end
    object SeeBtn: TcxButton
      Left = 556
      Top = 8
      Width = 51
      Height = 25
      Cursor = crHandPoint
      Caption = #21047#26032
      TabOrder = 0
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
    object PrnBtn: TcxButton
      Left = 1024
      Top = 9
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #25253#34920
      TabOrder = 4
      OnClick = PrnBtnClick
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
    object BoxMan: TcxTextEdit
      Left = 432
      Top = 10
      Properties.OnValidate = BoxManPropertiesValidate
      Style.Color = clWhite
      TabOrder = 7
      Width = 121
    end
    object boxRQ: TcxDBDateEdit
      Left = 61
      Top = 10
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      Properties.OnCloseUp = boxRQPropertiesCloseUp
      TabOrder = 5
      Width = 120
    end
    object boxDept: TcxDBButtonEdit
      Left = 240
      Top = 10
      DataBinding.DataField = #29983#20135#37096#38376
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = boxDeptPropertiesButtonClick
      Properties.OnValidate = BoxDeptPropertiesValidate
      TabOrder = 6
      OnEnter = boxDeptEnter
      Width = 121
    end
    object cxButton1: TcxButton
      Left = 924
      Top = 9
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #23548#20986
      TabOrder = 3
      OnClick = cxButton1Click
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
    object BtnGetGJ: TcxButton
      Left = 820
      Top = 9
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #33719#21462#24037#20215
      TabOrder = 2
      OnClick = BtnGetGJClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF001225603F18317E8113266364000000360000003600000036000000360000
        0036155A2EA1196A36F5196B37FF196A36F5155A2EA100000020787878067474
        74212C4BA5FF355DAFFF2142ABFFDCDCDCFFD8D8D8FFD4D4D4FFD2D2D2FF729C
        81FF288C53FF64BA8DFF95D2B2FF64BA8DFF288C53FF155B2FA4CFCFCF2ECCCC
        CCF4C4C6CAFFC0C6CCFF2143ACFFFDFDFDFFFBFBFBFFF8F8F8FFF4F4F4FF2270
        3FFF62BA8BFF60BA87FFFFFFFFFF60B987FF67BC8FFF196A37F978787806B1B1
        B1606379B3FF618FBFFF2246AEFFFAFAFAFFFAFAFAFFF6F6F6FFF3F3F3FF317B
        4CFF9CD4B6FFFFFFFFFFFFFFFFFFFFFFFFFF95D2B2FF196B37FFCFCFCF2ECCCC
        CCF4C4C6CAFFC0C6CCFF2249AEFFFAFAFAFFFAFAFAFFF8F8F8FFF4F4F4FF498A
        62FF90D3B1FF92D6B1FFFFFFFFFF65BC8CFF67BC8FFF196A37F978787806B1B1
        B160647CB3FF6392C1FF234BAFFFF9F9F9FFF9F9F9FFF9F9F9FFF6F6F6FFA2C1
        ADFF61AB81FF95D4B4FFBAE6D0FF6ABB8FFF2D8F57FF155B2FA4CFCFCF2ECCCC
        CCF4C4C6CAFFC0C6CDFF234EB1FFFAFAFAFFF9F9F9FFF8F8F8FFF7F7F7FFF6F6
        F6FFACC8B6FF609975FF4F8E66FF498A61FF82A68FFF0303033878787806B1B1
        B160657FB5FF6494C2FF2451B2FFFAFAFAFFF8F8F8FFE09F73FFDD9D71FFDC9A
        6EFFDA996BFFD9986AFFD4936AFFEAEAEAFFECECECFF00000036CFCFCF2ECCCC
        CCF4C4C6CAFFC0C7CDFF2552B2FFFBFBFBFFFAFAFAFFF8F8F8FFF8F8F8FFF8F8
        F8FFF7F7F7FFF3F3F3FFF2F2F2FFF0F0F0FFEEEEEEF40000003378787806B1B1
        B1606682B5FF6596C3FF2555B4FFFAFAFAFFFAFAFAFFE0A276FFE0A076FFE0A0
        74FFDF9E73FFDC9C72FFDC9B6FFFF2F2F2FFF6F6F6FD00000036CFCFCF2ECCCC
        CCF4C4C6CAFFC0C7CDFF2656B5FFF9F9F9FFF9F9F9FFE1A378FFEAC0A3FFEAC0
        A2FFEABFA1FFEABEA0FFDF9E71FFF4F4F4FFF7F7F7FF0000003678787806B1B1
        B1606783B7FF6699C4FF2659B7FFF8F8F8FFF8F8F8FFE1A57AFFE1A378FFE1A3
        77FFE0A276FFE0A076FFE0A074FFF4F4F4FFFAFAFAFF00000036CFCFCF2ECCCC
        CCF4C4C7CAFFC0C7CDFF265BB7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7
        F7FFF5F5F5FFF5F5F5FFF5F5F5FFF3F3F3FFFAFAFAFF0000003678787806B1B1
        B1606787B9FF679AC5FF275EB8FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF5F5
        F5FFF4F4F4FFF4F4F4FFF4F4F4FFF2F2F2FFFBFBFBFF00000036CFCFCF2ECCCC
        CCF4C4C7CAFFC1C7CDFF275FB8FFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
        FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF00000036FFFFFF00CFCF
        CF48648BC2FF4978BEFF2861BAFF000000360000003600000036000000360000
        0036000000360000003600000036000000360000003600000020}
    end
    object BtnFreshGXData: TcxButton
      Left = 636
      Top = 9
      Width = 104
      Height = 25
      Cursor = crHandPoint
      Caption = #21047#26032#35013#26588#25968#25454
      TabOrder = 1
      Visible = False
      OnClick = BtnFreshGXDataClick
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
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 81
    Width = 1323
    Height = 413
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBBandedTableView
      PopupMenu = PopupMenu1
      OnDblClick = View1DblClick
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = View1CellDblClick
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsShow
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
          FieldName = #21512#35745#20135#37327
          Column = View1HJCL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #35746#21333#25968
          Column = View1DDS
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandMoving = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Bands = <
        item
          Caption = #35746#21333#19982#20135#21697#20449#24687
          FixedKind = fkLeft
        end
        item
          Caption = #25253#24037#20135#37327
        end>
      object View1XH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #24207#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 45
        OnHeaderClick = View1XHHeaderClick
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1DDH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1DDHPropertiesButtonClick
        Properties.OnValidate = View1DDHPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 91
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1CTDH: TcxGridDBBandedColumn
        Tag = 99
        Caption = #20256#36882#21333#21495
        DataBinding.FieldName = #29983#20135#20256#36882#21333#21495
        PropertiesClassName = 'TcxComboBoxProperties'
        OnGetPropertiesForEdit = View1CTDHGetPropertiesForEdit
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1KHCPBH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        PropertiesClassName = 'TcxComboBoxProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1CPBH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#32534#21495
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1CPBHPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1CPMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#21517#31216
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1CPGG: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#35268#26684
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1HXZWMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 112
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1DDS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#25968
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 56
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object View1SLDW: TcxGridDBBandedColumn
        Tag = 99
        Caption = #21333#20301
        DataBinding.FieldName = #35745#37327#21333#20301
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 49
        OnHeaderClick = View1PRICEHeaderClick
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object View1GUIX: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #26588#22411
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 47
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object View1HGSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #36135#26588#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 51
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object View1LFS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #31435#26041#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object View1GX: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #24037#24207
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 73
        OnHeaderClick = View1PRICEHeaderClick
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object View1GXMEMO: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #24037#24207#22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
        OnHeaderClick = View1PRICEHeaderClick
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object View1PRICE: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #24037#20215
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1PRICEPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 66
        OnHeaderClick = View1PRICEHeaderClick
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object View1FDGJ: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #28014#21160#24037#20215
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 70
        OnHeaderClick = View1PRICEHeaderClick
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object View1HJCL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #21512#35745#20135#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 71
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object View1LJCL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #32047#35745#20135#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        HeaderGlyphAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object View1EMP: TcxGridDBBandedColumn
        DataBinding.FieldName = #21592#24037
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1EMPPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 379
    Top = 184
    Width = 361
    Height = 113
    BevelInner = bvLowered
    Caption = #27491#22312#25171#24320#25968#25454','#35831#31245#20505'......'
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 3
  end
  inherited ClassTimer: TTimer
    Left = 80
    Top = 248
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * from '#29983#20135'_'#25253#24037#21333' Where '#25253#24037#21333#21495'='#39'2010001'#39' ')
    Left = 144
    Top = 168
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 144
    Top = 200
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 72
    Top = 144
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <
      item
        HitTypes = []
        Index = 0
      end>
    Left = 520
    Top = 120
  end
  object cdsShow: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsShowAfterOpen
    AfterClose = cdsShowAfterClose
    AfterInsert = cdsShowAfterEdit
    AfterEdit = cdsShowAfterEdit
    BeforePost = cdsShowBeforePost
    AfterPost = cdsShowAfterPost
    AfterDelete = cdsShowAfterEdit
    OnNewRecord = cdsShowNewRecord
    Parameters = <>
    SQL.Strings = (
      'DBO.'#29983#20135#25253#24037#21333#25968#25454#32534#36753#34920' '#39'2000004'#39','#39#25335#36793#26816#39564#39)
    Left = 144
    Top = 256
  end
  object dsShow: TDataSource
    DataSet = cdsShow
    Left = 144
    Top = 288
  end
  object cdsDtl: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnNewRecord = cdsDtlNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * from '#29983#20135'_'#25253#24037#20135#21697' Where '#25253#24037#21333#21495'='#39'2010001'#39' ')
    Left = 176
    Top = 168
  end
  object dsDtl: TDataSource
    DataSet = cdsDtl
    Left = 176
    Top = 200
  end
  object cdsEmpCL: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnNewRecord = cdsEmpCLNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * from '#29983#20135'_'#25253#24037#20135#21697#20135#37327' Where '#25253#24037#21333#21495'='#39'2010001'#39'  ')
    Left = 208
    Top = 168
  end
  object dsEmpCL: TDataSource
    DataSet = cdsEmpCL
    Left = 208
    Top = 200
  end
  object SaveTimer: TTimer
    Interval = 120000
    OnTimer = SaveTimerTimer
    Left = 72
    Top = 192
  end
  object PopupMenu1: TPopupMenu
    Left = 816
    Top = 168
    object mnuReName: TMenuItem
      Caption = #20462#25913#21592#24037#22995#21517
      OnClick = mnuReNameClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MnuDelete: TMenuItem
      Caption = #21024#38500#24403#21069#21592#24037
      OnClick = MnuDeleteClick
    end
  end
end
