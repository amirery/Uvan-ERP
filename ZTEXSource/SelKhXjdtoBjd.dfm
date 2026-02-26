object FrmSelKhXjdtoBjd: TFrmSelKhXjdtoBjd
  Left = 109
  Top = 136
  BorderStyle = bsSingle
  Caption = #36873#25321#23458#25143#35810#20215#21333
  ClientHeight = 348
  ClientWidth = 609
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object PgtPanel1: TPgtPanel
    Left = 0
    Top = 0
    Width = 145
    Height = 348
    Performance = kspNoBuffer
    Transparent = False
    Align = alLeft
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkRoll
    Color = clBtnFace
    Caption = #21487#29992#23458#25143#35810#20215#21333
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = False
    ShowCaption = True
    Button1Hint = #26597#25214#23458#25143#35810#20215#21333
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = True
    Button1Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      0400000000008000000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
      66666666600066660006666660A066660A066666600086680006666660A00000
      0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
      066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
      666660FF00000086666666006666666666666666666666666666}
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 0
    NormalHeight = {00000000}
    object NoChk: TCheckListBox
      Left = 4
      Top = 24
      Width = 137
      Height = 288
      OnClickCheck = NoChkClickCheck
      Align = alClient
      ItemHeight = 12
      TabOrder = 0
    end
    object AutoPanel3: TAutoPanel
      Left = 4
      Top = 312
      Width = 137
      Height = 32
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 1
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 145
    Top = 0
    Width = 464
    Height = 348
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object cxGrid1: TcxGrid
      Left = 2
      Top = 2
      Width = 460
      Height = 311
      Align = alClient
      TabOrder = 0
      object View1: TcxGridDBTableView
        PopupMenu = pm1
        OnDblClick = View1DblClick
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = WxPLists
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            FieldName = #35810#20215#21333#21495
            Column = View1ZJDH
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #20135#21697#25968#37327
            Column = View1CPSL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #37329#39069
            Column = View1JE
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        Preview.Place = ppTop
        object View1ZZ: TcxGridDBColumn
          DataBinding.FieldName = #36873#25321
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.DisplayUnchecked = #21542
          Properties.Glyph.Data = {
            B6060000424DB606000000000000B60000002800000030000000100000000100
            1000030000000006000000000000000000001000000000000000007C0000E003
            00001F0000000000000000008000008000000080800080000000800080008080
            000080808000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF
            0000FFFFFF00FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7FFF7F000000000000000000000000000000000000000000000000
            00000000FF7FFF7F000000000000000000000000000000000000000000000000
            00000000FF7FFF7F000000000000000000000000000000000000000000000000
            00000000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7F0000007C0000FF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7F0000007C007C007C0000FF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7F0000007C007C007C007C007C0000FF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7F007C007C007CFF7F007C007C007C0000FF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7F007C007CFF7FFF7FFF7F007C007C007C0000FF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7F007C007C007C0000
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F007C007C007C
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F007C007C
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7F0000FF7FFF7F000018631863186318631863186318631863186318631863
            18630000FF7FFF7F000000000000000000000000000000000000000000000000
            00000000FF7FFF7F000000000000000000000000000000000000000000000000
            00000000FF7FFF7F000000000000000000000000000000000000000000000000
            00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7F}
          Properties.GlyphCount = 3
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Options.Moving = False
          Options.Sorting = False
        end
        object View1ZJDH: TcxGridDBColumn
          DataBinding.FieldName = #35810#20215#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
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
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPBZ: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21253#35013
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPSL: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPDJ: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPTZ: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#29305#24449
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZS: TcxGridDBColumn
          DataBinding.FieldName = #35777#20070
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
    object AutoPanel2: TAutoPanel
      Left = 2
      Top = 313
      Width = 460
      Height = 33
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 1
      object OkBtn: TBitBtn
        Left = 247
        Top = 4
        Width = 75
        Height = 25
        Cursor = crHandPoint
        Caption = #30830#35748'(&O)'
        TabOrder = 0
        OnClick = OkBtnClick
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333388F3333333333000033334224333333333333
          338338F3333333330000333422224333333333333833338F3333333300003342
          222224333333333383333338F3333333000034222A22224333333338F338F333
          8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
          33333338F83338F338F33333000033A33333A222433333338333338F338F3333
          0000333333333A222433333333333338F338F33300003333333333A222433333
          333333338F338F33000033333333333A222433333333333338F338F300003333
          33333333A222433333333333338F338F00003333333333333A22433333333333
          3338F38F000033333333333333A223333333333333338F830000333333333333
          333A333333333333333338330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
      end
      object ExitBtn: TBitBtn
        Left = 343
        Top = 4
        Width = 75
        Height = 25
        Cursor = crHandPoint
        Caption = #21462#28040'(&X)'
        TabOrder = 1
        Kind = bkCancel
      end
    end
  end
  object WxPList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = WxPListCalcFields
    Parameters = <>
    SQL.Strings = (
      
        'Select '#35810#20215#21333#21495','#24207#21495','#20135#21697#32534#21495','#20135#21697#21517#31216','#20135#21697#35268#26684','#20135#21697#21253#35013','#20135#21697#25968#37327','#20135#21697#21333#20215','#37329#39069','#20135#21697#29305#24449','#35777#20070',ID From ' +
        #23458#25143#35810#20215#21333#26126#32454' Where '#35810#20215#21333#21495'='#39#39' Order By '#35810#20215#21333#21495','#24207#21495)
    Left = 217
    Top = 88
    object WxPListField: TBooleanField
      FieldKind = fkCalculated
      FieldName = #36873#25321
      Calculated = True
    end
    object WxPListDSDesigner: TStringField
      FieldName = #35810#20215#21333#21495
      Size = 30
    end
    object WxPListDSDesigner2: TStringField
      FieldName = #24207#21495
      Size = 4
    end
    object WxPListDSDesigner3: TStringField
      FieldName = #20135#21697#32534#21495
      Size = 50
    end
    object WxPListDSDesigner4: TMemoField
      FieldName = #20135#21697#21517#31216
      BlobType = ftMemo
    end
    object WxPListDSDesigner5: TMemoField
      FieldName = #20135#21697#35268#26684
      BlobType = ftMemo
    end
    object WxPListDSDesigner6: TMemoField
      FieldName = #20135#21697#21253#35013
      BlobType = ftMemo
    end
    object WxPListDSDesigner7: TFloatField
      FieldName = #20135#21697#25968#37327
    end
    object WxPListDSDesigner8: TFloatField
      FieldName = #20135#21697#21333#20215
    end
    object WxPListDSDesigner9: TBCDField
      FieldName = #37329#39069
      Precision = 19
    end
    object WxPListDSDesigner10: TMemoField
      FieldName = #20135#21697#29305#24449
      BlobType = ftMemo
    end
    object WxPListDSDesigner11: TMemoField
      FieldName = #35777#20070
      BlobType = ftMemo
    end
    object WxPListID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
  end
  object WxPLists: TDataSource
    DataSet = WxPList
    Left = 281
    Top = 88
  end
  object pm1: TPopupMenu
    OnPopup = pm1Popup
    Left = 305
    Top = 152
    object SelAllmnu: TMenuItem
      Caption = #20840#37096#36873#25321'(&A)'
      ShortCut = 16449
      OnClick = SelAllmnuClick
    end
    object DelAllMnu: TMenuItem
      Caption = #21462#28040#25152#26377#36873#25321'(&D)'
      OnClick = DelAllMnuClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
  end
  object GridMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 361
    Top = 112
  end
end
