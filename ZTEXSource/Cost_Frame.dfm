object CostFrame: TCostFrame
  Left = 0
  Top = 0
  Width = 857
  Height = 368
  TabOrder = 0
  object sBar1: TStatusBar
    Left = 0
    Top = 349
    Width = 857
    Height = 19
    Panels = <>
    ExplicitWidth = 565
  end
  object cxGridCB1: TcxGrid
    Left = 0
    Top = 33
    Width = 857
    Height = 316
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 565
    object ViewCb1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMF
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OnColumnPosChanged = ViewCb1ColumnPosChanged
      OnColumnSizeChanged = ViewCb1ColumnPosChanged
      object ViewCb1RQ: TcxGridDBColumn
        DataBinding.FieldName = #26085#26399
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1LX: TcxGridDBColumn
        DataBinding.FieldName = #31867#22411
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1CRK: TcxGridDBColumn
        DataBinding.FieldName = #20986#20837#24211
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1DW: TcxGridDBColumn
        DataBinding.FieldName = #21333#20301
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object ViewCb1BDDH: TcxGridDBColumn
        DataBinding.FieldName = #32465#23450#35746#21333#21495
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1RDDH: TcxGridDBColumn
        DataBinding.FieldName = #23436#25972#35746#21333#21495
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1PM: TcxGridDBColumn
        DataBinding.FieldName = #21697#21517
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1MF: TcxGridDBColumn
        DataBinding.FieldName = #38376#24133
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1HX: TcxGridDBColumn
        DataBinding.FieldName = #39068#33394#25110#33457#22411
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object ViewCb1PS: TcxGridDBColumn
        DataBinding.FieldName = #20986#24211#21305#25968
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 55
      end
      object ViewCb1MS: TcxGridDBColumn
        DataBinding.FieldName = #20986#24211#31859#25968
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 59
      end
      object ViewCb1DJ: TcxGridDBColumn
        DataBinding.FieldName = #21333#20215
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = ViewCb1DJPropertiesValidate
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 63
      end
      object ViewCb1JE: TcxGridDBColumn
        DataBinding.FieldName = #37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object ViewCb1BZ: TcxGridDBColumn
        DataBinding.FieldName = #22791#27880
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object ViewCb1YBD: TcxGridDBColumn
        DataBinding.FieldName = #24050#32465#23450
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 55
      end
      object ViewCb1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
    end
    object Lvcb: TcxGridLevel
      GridView = ViewCb1
    end
  end
  object PnlHead: TAutoPanel
    Left = 0
    Top = 0
    Width = 857
    Height = 33
    Align = alTop
    BevelInner = bvLowered
    PopupMenu = FramPopupMenu1
    TabOrder = 0
    ExplicitTop = -6
    object BtnreGet: TBitBtn
      Left = 13
      Top = 4
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #21047#26032
      TabOrder = 0
      OnClick = BtnreGetClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF005A5A5A065A5A5A06FFFFFF00FFFFFF00FFFF
        FF009A9A9AFF939393FF8D8D8DFF868686FF808080FF7A7A7AFF747474FF6F6F
        6FFF6A6A6AFF656565FF616161FF626262FF5B5B5BB3FFFFFF00FFFFFF00FFFF
        FF00A1A1A1FB9B9B9B08949494288E8E8E1387878739818181147B7B7B397575
        7513707070346B6B6B18666666306262625B5E5E5EC4FFFFFF00FFFFFF00AFAF
        AF52B1B1B1FFA3A3A352ABABABFF96969659A5A5A5FF898989599A9A9AFF7C7C
        7C59909090FF7171715C848484FF67676760636363DF5F5F5F12FFFFFF00B7B7
        B7B8B1B1B11AAAAAAA08A4A4A42E9D9D9D1597979733909090118A8A8A328484
        84117E7E7E2F787878167272722B6D6D6D19686868F964646448FFFFFF00BEBE
        BEF1BFBFBFFFB2B2B252BABABAFFA5A5A55DB0B0B0FF98989857A6A6A6FF8B8B
        8B57999999FF7F7F7F5A8F8F8FFF7373735DA2A2A2FF69696978C9C9C923CACA
        CAFFBFBFBF1AB9B9B908B3B3B332ADADAD18A6A6A62EA0A0A00F9A9A9A309393
        93108D8D8D2A868686128080802A7A7A7A19818181FF6F6F6FB5CFCFCF94E4E4
        E4FFCBCBCBFFC0C0C052C7C7C7FFB4B4B4C7BCBCBCFFA8A8A857B2B2B2FF9B9B
        9B55A5A5A5FF8E8E8E9B9A9A9AFF8181815BA9A9A9FF757575E3D3D3D398CFCF
        CFD6CBCBCBD6C6C6C6DCC1C1C1FEEDEDEDFFACA399F80CB851FF33A653FFC1C1
        C1FF9B9186F6D3D3D3FF8F8F8FF5898989D6828282D67C7C7CC1FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00C6C2BDA8C0A485FF25BD69FF64C594FF5FBF87FF3097
        41F1B59163FFA68C72FF96918D94FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00CEA26D2E3BC081FF70C89FFFACD8BDFF9FD1B0FF55B4
        76FF589D4DFFB08B5EFF98714B2EFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0045C08EFF7CCBA9FFAFDAC1FF92CDABFF80C49CFF93CA
        A6FF4BAB6AFF0C8324EBFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF004BBB8BF042B67FF06AC097FFA4D4B8FF9ACDADFF41AA
        6AFF088D31F3018324ECFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003BB179FFA2D4B8FF99CFAFFF1798
        49FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003EAD79FBA0D3B8FF99CEB0FF1C98
        4DFDFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0042AC78FF3BA971FF2CA060FF229B
        55FDFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
    object BtnSave: TBitBtn
      Left = 701
      Top = 4
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384
      Enabled = False
      TabOrder = 1
      OnClick = BtnSaveClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        C0C0C00000000000008080800000000000000000000000000000000000000000
        00808080000000000000FFFFFFFFFFFF00000000808000808000000080808080
        8080808080808080808080C0C0C0C0C0C0000000008080000000C0C0C0000000
        0000008080800000000000000000000000000000000000000000008080800000
        0000000000808000000000000000808000808000000080808080808080808080
        8080808080C0C0C0C0C0C0000000008080000000008080000000000000008080
        008080000000808080808080808080808080808080C0C0C0C0C0C00000000080
        8000000000808000000000000000808000808000000080808080808080808080
        8080808080C0C0C0C0C0C0000000008080000000008080000000000000008080
        0080800000000000000000000000000000000000000000000000000000000080
        8000000000808000000000000000808000808000808000808000808000808000
        8080008080008080008080008080008080000000008080000000000000008080
        0000000000000000000000000000000000000000000000000000000080800080
        80000000008080000000000000008080000000C0C0C0C0C0C0C0C0C0C0C0C0C0
        C0C0C0C0C0C0C0C0C0C0C0000000008080000000008080000000000000008080
        000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000000080
        80000000008080000000000000008080000000C0C0C0C0C0C0C0C0C0C0C0C0C0
        C0C0C0C0C0C0C0C0C0C0C0000000008080000000000000000000000000008080
        000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000000080
        80000000C0C0C0000000000000008080000000C0C0C0C0C0C0C0C0C0C0C0C0C0
        C0C0C0C0C0C0C0C0C0C0C0000000000000000000000000000000000000008080
        000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0
        C0000000FFFFFFFFFFFF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000FFFFFFFFFFFF}
    end
  end
  object cdsMF: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterClose = cdsMFAfterClose
    AfterInsert = cdsMFAfterEdit
    AfterEdit = cdsMFAfterEdit
    AfterPost = cdsMFAfterPost
    OnNewRecord = cdsMFNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#38754#26009#20986#20837#24211#25253#34920' '
      'WHERE ID=0'
      'ORDER BY ID')
    Left = 192
    Top = 184
  end
  object dsMF: TDataSource
    DataSet = cdsMF
    Left = 232
    Top = 184
  end
  object FramPopupMenu1: TPopupMenu
    Left = 112
    Top = 8
    object MnuC1: TMenuItem
      Caption = #28165#38500#34920#26684#26684#24335'(&C)'
      OnClick = MnuC1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MnuS1: TMenuItem
      Caption = #20445#23384#34920#26684#26684#24335'(&S)'
      OnClick = MnuS1Click
    end
  end
end
